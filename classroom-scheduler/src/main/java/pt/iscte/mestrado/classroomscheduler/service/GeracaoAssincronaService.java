package pt.iscte.mestrado.classroomscheduler.service;

import jakarta.annotation.PreDestroy;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import pt.iscte.mestrado.classroomscheduler.dto.HorarioDTO;
import pt.iscte.mestrado.classroomscheduler.dto.PesquisaHorarioVersaoDTO;
import pt.iscte.mestrado.classroomscheduler.optimization.GeradorHorarioNSGAII;

import java.time.Duration;
import java.time.Instant;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

@Service
public class GeracaoAssincronaService {
    private static final Logger LOGGER = LoggerFactory.getLogger(GeracaoAssincronaService.class);
    private static final Duration RETENCAO = Duration.ofHours(1);
    private static final int MAXIMO_TAREFAS = 100;

    private final GeradorHorarioNSGAII gerador;
    private final Map<UUID, Tarefa> tarefas = new ConcurrentHashMap<>();
    private final ThreadPoolExecutor executor = new ThreadPoolExecutor(
            1, 1, 0, TimeUnit.SECONDS, new ArrayBlockingQueue<>(10));

    public GeracaoAssincronaService(GeradorHorarioNSGAII gerador) {
        this.gerador = gerador;
    }

    public synchronized UUID iniciar(PesquisaHorarioVersaoDTO filtro) {
        limparExpiradas();
        if (tarefas.size() >= MAXIMO_TAREFAS) {
            throw new RejectedExecutionException("Limite de gerações atingido");
        }
        UUID id = UUID.randomUUID();
        Tarefa tarefa = new Tarefa();
        tarefas.put(id, tarefa);
        try {
            executor.execute(() -> executar(id, tarefa, filtro));
        } catch (RejectedExecutionException excecao) {
            tarefas.remove(id);
            throw excecao;
        }
        return id;
    }

    public Tarefa consultar(UUID id) {
        limparExpiradas();
        return tarefas.get(id);
    }

    private void executar(UUID id, Tarefa tarefa, PesquisaHorarioVersaoDTO filtro) {
        tarefa.estado = Estado.EM_EXECUCAO;
        try {
            tarefa.resultado = List.copyOf(gerador.gerar(filtro));
            tarefa.terminadaEm = Instant.now();
            tarefa.estado = Estado.CONCLUIDO;
        } catch (Exception excecao) {
            LOGGER.error("Falha na geração de horário {}", id, excecao);
            tarefa.terminadaEm = Instant.now();
            tarefa.estado = Estado.FALHOU;
        }
    }

    private void limparExpiradas() {
        Instant limite = Instant.now().minus(RETENCAO);
        tarefas.entrySet().removeIf(entrada -> {
            Instant terminadaEm = entrada.getValue().terminadaEm;
            return terminadaEm != null && terminadaEm.isBefore(limite);
        });
    }

    @PreDestroy
    public void encerrar() {
        executor.shutdownNow();
    }

    public enum Estado {
        PENDENTE, EM_EXECUCAO, CONCLUIDO, FALHOU
    }

    public static class Tarefa {
        private volatile Estado estado = Estado.PENDENTE;
        private volatile List<HorarioDTO> resultado;
        private volatile Instant terminadaEm;

        public Estado getEstado() {
            return estado;
        }

        public List<HorarioDTO> getResultado() {
            return resultado;
        }
    }
}
