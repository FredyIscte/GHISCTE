package pt.iscte.mestrado.classroomscheduler.controler;

import org.springframework.http.CacheControl;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.server.ResponseStatusException;
import pt.iscte.mestrado.classroomscheduler.dto.HorarioDTO;
import pt.iscte.mestrado.classroomscheduler.dto.PesquisaHorarioVersaoDTO;
import pt.iscte.mestrado.classroomscheduler.service.GeracaoAssincronaService;
import pt.iscte.mestrado.classroomscheduler.service.GeracaoAssincronaService.Estado;
import pt.iscte.mestrado.classroomscheduler.service.GeracaoAssincronaService.Tarefa;

import java.net.URI;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import java.util.concurrent.RejectedExecutionException;

@RestController
@RequestMapping("/consulta/geracoes")
public class GeracaoHorarioControler {
    private final GeracaoAssincronaService service;

    public GeracaoHorarioControler(GeracaoAssincronaService service) {
        this.service = service;
    }

    @PostMapping
    public ResponseEntity<Map<String, UUID>> iniciar(@RequestBody PesquisaHorarioVersaoDTO filtro) {
        if (filtro.getIdCurso() == null || filtro.getIdCurso() <= 0 ||
                filtro.getAnoCurricular() == null || filtro.getAnoCurricular() <= 0 ||
                filtro.getSemestre() == null || (filtro.getSemestre() != 1 && filtro.getSemestre() != 2)) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Curso, ano e semestre válidos são obrigatórios.");
        }
        try {
            UUID id = service.iniciar(filtro);
            return ResponseEntity.accepted().location(URI.create("/consulta/geracoes/" + id))
                    .body(Map.of("id", id));
        } catch (RejectedExecutionException excecao) {
            throw new ResponseStatusException(HttpStatus.SERVICE_UNAVAILABLE, "Existem demasiadas gerações em curso.");
        }
    }

    @GetMapping("/{id}")
    public ResponseEntity<Map<String, Estado>> consultar(@PathVariable UUID id) {
        Tarefa tarefa = obterTarefa(id);
        return ResponseEntity.ok().cacheControl(CacheControl.noStore()).body(Map.of("estado", tarefa.getEstado()));
    }

    @GetMapping("/{id}/resultado")
    public ResponseEntity<List<HorarioDTO>> resultado(@PathVariable UUID id) {
        Tarefa tarefa = obterTarefa(id);
        if (tarefa.getEstado() != Estado.CONCLUIDO) {
            throw new ResponseStatusException(HttpStatus.CONFLICT, "A geração não está concluída.");
        }
        return ResponseEntity.ok().cacheControl(CacheControl.noStore()).body(tarefa.getResultado());
    }

    private Tarefa obterTarefa(UUID id) {
        Tarefa tarefa = service.consultar(id);
        if (tarefa == null) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Geração não encontrada ou expirada.");
        }
        return tarefa;
    }
}
