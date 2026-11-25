package pt.iscte.mestrado.classroomscheduler.optimization.problem;

import ch.qos.logback.classic.spi.ILoggingEvent;
import lombok.extern.slf4j.Slf4j;
import org.uma.jmetal.problem.integerproblem.impl.AbstractIntegerProblem;
import org.uma.jmetal.solution.integersolution.IntegerSolution;
import pt.iscte.mestrado.classroomscheduler.dto.HorarioDTO;
import pt.iscte.mestrado.classroomscheduler.dto.PedidoGeracaoHorarioDTO;
import pt.iscte.mestrado.classroomscheduler.dto.SalaDTO;
import pt.iscte.mestrado.classroomscheduler.dto.TurmaDTO;
import pt.iscte.mestrado.classroomscheduler.dto.UtilizadorDTO;
import pt.iscte.mestrado.classroomscheduler.enums.DiaSemanaEnum;
import pt.iscte.mestrado.classroomscheduler.optimization.ValidadorHorario;

import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.List;

/**
 * Problema inteiro para a geração de horários.
 *
 * Cada turma possui quatro variáveis:
 *
 * [ professor, sala, diaSemana, horaInicio ]
 */
@Slf4j
public class GeracaoHorarioTurmasIntegerProblem extends AbstractIntegerProblem {

    /**
     * Dias que podem ser atribuídos às turmas.
     */
    public static final List<DiaSemanaEnum> DIAS_SEMANA = List.of(
            DiaSemanaEnum.SEGUNDA,
            DiaSemanaEnum.TERCA,
            DiaSemanaEnum.QUARTA,
            DiaSemanaEnum.QUINTA,
            DiaSemanaEnum.SEXTA
    );

    private final PedidoGeracaoHorarioDTO pedido;

    private final ValidadorHorario validadorHorario;

    public GeracaoHorarioTurmasIntegerProblem(
            PedidoGeracaoHorarioDTO pedido,
            ValidadorHorario validadorHorario
    ) {
        this.pedido = pedido;
        this.validadorHorario = validadorHorario;

        /*
         * Objetivo 0:
         * número de violações de regras rígidas.
         *
         * Objetivo 1:
         * penalização por preferências não respeitadas.
         *
         * Objetivo 2:
         * desperdício de capacidade das salas.
         */
        numberOfObjectives(2);

        numberOfConstraints(1);

        configurarLimitesVariaveis();
    }

    /**
     * Define os limites do cromossoma.
     *
     * Cada turma possui quatro valores:
     *
     * professor: índice entre 0 e total de professores - 1;
     * sala: índice entre 0 e total de salas - 1;
     * dia: índice entre 0 e 4;
     * hora: valor inteiro entre 9 e 22.
     */
    private void configurarLimitesVariaveis() {
        List<Integer> limitesInferiores = new ArrayList<>();
        List<Integer> limitesSuperiores = new ArrayList<>();

        int limiteSala = pedido.getSalas().size() - 1;
        int limiteDia = DIAS_SEMANA.size() - 1;
        int horaInicio;
        int horaInicioMaximo;

        for (int i = 0; i < pedido.getTurmas().size(); i++) {
            TurmaDTO turma = pedido.getTurmas().get(i);

            limitesInferiores.add(0);
            limitesSuperiores.add(turma.getUnidadeCurricular()
                                                            .getProfessores().size()- 1);

            limitesInferiores.add(0);
            limitesSuperiores.add(limiteSala);

            limitesInferiores.add(0);
            limitesSuperiores.add(limiteDia);
            if (turma.getUnidadeCurricular().getAnoCurricular() == 1){
                horaInicio=8;
                horaInicioMaximo=11;
            } else{
                horaInicio=13;
                horaInicioMaximo=17;
            }
            limitesInferiores.add(horaInicio);
            limitesSuperiores.add(horaInicioMaximo);
        }

        variableBounds(limitesInferiores, limitesSuperiores);
    }

    /**
     * Avalia uma solução candidata.
     */
    @Override
    public IntegerSolution evaluate(IntegerSolution solution) {

        log.info("A avaliar uma solução de horário.");
        List<HorarioDTO> horarios = descodificarSolucao(solution);



        /*
         * Restrição 0:
         * todas as regras obrigatórias devem ser respeitadas quando possivel
         */
        solution.constraints()[0] = -validadorHorario.contarViolacoesRestritas(horarios);

        /*
         * Objetivo 1:
         * menor penalização significa maior respeito pelas preferências.
         */
        solution.objectives()[0] =
                validadorHorario.calcularPenalizacaoPreferencias(horarios);

        /*
         * Objetivo 2:
         * minimizar salas demasiado grandes para as turmas.
         */
        solution.objectives()[1] =
                validadorHorario.calcularDesperdicioCapacidade(horarios);

        return solution;
    }

    /**
     * Converte uma solução inteira do NSGA-II diretamente
     * numa lista de HorarioDTO.
     *
     * @param solution solução codificada pelo algoritmo
     * @return um HorarioDTO por turma
     */
    public List<HorarioDTO> descodificarSolucao(
            IntegerSolution solution
    ) {
        List<HorarioDTO> horarios = new ArrayList<>();

        List<Integer> variaveis = solution.variables();

        for (int indiceTurma = 0;
             indiceTurma < pedido.getTurmas().size();
             indiceTurma++) {

            /*
             * Cada turma ocupa quatro posições consecutivas.
             */
            int indiceBase = indiceTurma * 4;

            int indiceProfessor = variaveis.get(indiceBase);
            int indiceSala = variaveis.get(indiceBase + 1);
            int indiceDia = variaveis.get(indiceBase + 2);
            int horaInicioInteira = variaveis.get(indiceBase + 3);

            TurmaDTO turma = pedido.getTurmas().get(indiceTurma);

            UtilizadorDTO professor = turma.getUnidadeCurricular().getProfessores().get(indiceProfessor);

            SalaDTO sala = pedido.getSalas()
                    .get(indiceSala);

            DiaSemanaEnum diaSemana = DIAS_SEMANA.get(indiceDia);

            /*
             * Garante uma hora exata:
             *
             * 9  -> 09:00
             * 10 -> 10:00
             * ...
             * 22 -> 22:00
             */
            LocalTime horaInicio = LocalTime.of(horaInicioInteira, 0);

            /*
             * O próprio HorarioDTO calcula automaticamente horaFim.
             */
            HorarioDTO horario = HorarioDTO.builder()
                    .turma(turma)
                    .professor(professor)
                    .sala(sala)
                    .diaSemana(diaSemana.name())
                    .horaInicio(horaInicio)
                    .dataCriacao(LocalDateTime.now())
                    .dataEstado(LocalDateTime.now())
                    .build();
            horario.setHoraInicio(horaInicio);

            horarios.add(horario);
        }

        return horarios;
    }
}
