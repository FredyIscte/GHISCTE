package pt.iscte.mestrado.classroomscheduler.optimization.problem.factory;

import org.uma.jmetal.algorithm.Algorithm;
import org.uma.jmetal.algorithm.multiobjective.nsgaii.NSGAII;
import org.uma.jmetal.algorithm.multiobjective.nsgaii.NSGAIIBuilder;
import org.uma.jmetal.operator.crossover.impl.IntegerSBXCrossover;
import org.uma.jmetal.operator.mutation.impl.IntegerPolynomialMutation;
import org.uma.jmetal.operator.selection.impl.BinaryTournamentSelection;
import org.uma.jmetal.solution.integersolution.IntegerSolution;
import org.uma.jmetal.util.comparator.RankingAndCrowdingDistanceComparator;
import org.uma.jmetal.util.comparator.dominanceComparator.impl.DominanceWithConstraintsComparator;
import pt.iscte.mestrado.classroomscheduler.optimization.problem.GeracaoHorarioTurmasIntegerProblem;

import java.util.List;

/**
 * Factory responsável por criar o NSGA-II.
 */
public final class GeracaoHorarioProblemFactory {

    private static final double CROSSOVER_PROBABILITY = 0.90;

    private static final double CROSSOVER_DISTRIBUTION_INDEX = 15.0;

    private static final double MUTATION_DISTRIBUTION_INDEX = 20.0;

    private static final int POPULACAO_PADRAO = 40;

    private static final int AVALIACOES_PADRAO = 20_000;

    private GeracaoHorarioProblemFactory() {
        /*
         * Classe utilitária. Não deve ser instanciada.
         */
    }

    /**
     * Cria e configura o algoritmo NSGA-II.
     *
     * @param problem dados da geração de horários
     * @return algoritmo configurado
     */
    public static Algorithm<List<IntegerSolution>> criar(
            GeracaoHorarioTurmasIntegerProblem problem
    ) {


        /*
         * Em média, uma variável deve sofrer mutação
         * em cada solução.
         */
        double probabilidadeMutacao =
                1.0 / Math.max(1, problem.numberOfVariables());

        int populacao = POPULACAO_PADRAO;
        int avaliacoes = AVALIACOES_PADRAO;



        IntegerSBXCrossover crossover =
                new IntegerSBXCrossover(
                        CROSSOVER_PROBABILITY,
                        CROSSOVER_DISTRIBUTION_INDEX
                );

        IntegerPolynomialMutation mutation =
                new IntegerPolynomialMutation(
                        probabilidadeMutacao,
                        MUTATION_DISTRIBUTION_INDEX
                );

        NSGAII<IntegerSolution> algoritmo = new NSGAIIBuilder<>(
                problem,
                crossover,
                mutation,
                populacao
        )
                .setDominanceComparator(
                        new DominanceWithConstraintsComparator<IntegerSolution>()
                )
                .setSelectionOperator(
                        new BinaryTournamentSelection<>(
                                new RankingAndCrowdingDistanceComparator<>()
                        )
                )
                .setMaxEvaluations(avaliacoes)
                .build();

        return algoritmo;
    }
}
