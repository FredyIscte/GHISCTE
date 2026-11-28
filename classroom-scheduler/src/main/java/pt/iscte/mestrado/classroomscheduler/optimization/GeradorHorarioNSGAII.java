package pt.iscte.mestrado.classroomscheduler.optimization;

import org.springframework.stereotype.Service;
import org.uma.jmetal.algorithm.Algorithm;
import org.uma.jmetal.solution.integersolution.IntegerSolution;
import pt.iscte.mestrado.classroomscheduler.dto.HorarioDTO;
import pt.iscte.mestrado.classroomscheduler.dto.PedidoGeracaoHorarioDTO;
import pt.iscte.mestrado.classroomscheduler.dto.PesquisaHorarioVersaoDTO;
import pt.iscte.mestrado.classroomscheduler.enums.EstadoEnum;
import pt.iscte.mestrado.classroomscheduler.optimization.problem.GeracaoHorarioTurmasIntegerProblem;
import pt.iscte.mestrado.classroomscheduler.optimization.problem.factory.GeracaoHorarioProblemFactory;
import pt.iscte.mestrado.classroomscheduler.service.TurmaService;
import pt.iscte.mestrado.classroomscheduler.service.interfaces.SalaServiceI;
import pt.iscte.mestrado.classroomscheduler.service.interfaces.TurmaServiceI;

import java.time.LocalDateTime;
import java.util.Comparator;
import java.util.List;

/**
 * Serviço principal para executar a geração automática de horários.
 */
@Service
public class GeradorHorarioNSGAII {

    private final TurmaServiceI turmaService;
    private final SalaServiceI salaService;
    private final ValidadorHorario validadorHorario;

    public GeradorHorarioNSGAII(TurmaServiceI turmaService, SalaServiceI salaService, ValidadorHorario validadorHorario) {
        this.turmaService = turmaService;
        this.salaService = salaService;
        this.validadorHorario = validadorHorario;
    }

    /**
     * Executa o NSGA-II e devolve uma lista de horários válidos.
     *
     * @param filtro id do curso
     * @return um HorarioDTO por turma
     */


    public List<HorarioDTO> gerar(PesquisaHorarioVersaoDTO filtro) {


        PedidoGeracaoHorarioDTO pedido = new PedidoGeracaoHorarioDTO();
        pedido.setTurmas(turmaService.getTurmaIdCurso(filtro));
        pedido.setSalas(salaService.procurarSalas());


        /*
         * O problema é necessário para descodificar a solução final.
         */
        GeracaoHorarioTurmasIntegerProblem problem =
                new GeracaoHorarioTurmasIntegerProblem(pedido, validadorHorario);

        /*
         * Cria o algoritmo configurado.
         */
        Algorithm<List<IntegerSolution>> algoritmo =
                GeracaoHorarioProblemFactory.criar(problem);

        /*
         * Executa o NSGA-II.
         */
        algoritmo.run();

        List<IntegerSolution> populacaoFinal = algoritmo.result();

        /*
         * Descodifica a solução final.
         */
        List<HorarioDTO> horarios =
                problem.descodificarSolucao(populacaoFinal.get(0));


        return horarios;
    }




}