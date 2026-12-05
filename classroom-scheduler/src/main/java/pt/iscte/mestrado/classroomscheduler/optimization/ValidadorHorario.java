package pt.iscte.mestrado.classroomscheduler.optimization;

import org.springframework.stereotype.Component;
import pt.iscte.mestrado.classroomscheduler.dto.CaracteristicaDTO;
import pt.iscte.mestrado.classroomscheduler.dto.HorarioDTO;
import pt.iscte.mestrado.classroomscheduler.dto.PreferenciaDTO;
import pt.iscte.mestrado.classroomscheduler.dto.SalaDTO;
import pt.iscte.mestrado.classroomscheduler.dto.UnidadeCurricularDTO;
import pt.iscte.mestrado.classroomscheduler.dto.UtilizadorDTO;
import pt.iscte.mestrado.classroomscheduler.service.interfaces.HorarioServiceI;
import pt.iscte.mestrado.classroomscheduler.service.interfaces.UtilizadorServiceI;

import java.lang.reflect.Array;
import java.time.Duration;
import java.time.LocalTime;
import java.util.*;
import java.util.stream.Collectors;

/**
 * Responsável por validar regras rígidas e calcular
 * as penalizações associadas às preferências.
 */
@Component
public class ValidadorHorario {
    private final HorarioServiceI horarioService;
    private final UtilizadorServiceI utilizadorService;

    /**
     * Como as horas de início são sempre inteiras entre 09:00 e 22:00,
     * esta é a hora mínima de funcionamento permitida.
     */
    private static final LocalTime INICIO_FUNCIONAMENTO = LocalTime.of(9, 0);

    /**
     * Hora máxima de funcionamento permitida.
     */
    private static final LocalTime FIM_FUNCIONAMENTO = LocalTime.of(22, 0);

    /**
     * Limite do período da manhã para o primeiro ano.
     */
    private static final LocalTime FIM_MANHA = LocalTime.of(12, 30);

    /**
     * Início do período da tarde para segundo e terceiro anos.
     */
    private static final LocalTime INICIO_TARDE = LocalTime.of(13, 0);

    /**
     * Limite do período da tarde para segundo e terceiro anos.
     */
    private static final LocalTime FIM_TARDE = LocalTime.of(18, 30);

    /**
     * Início do período noturno.
     */
    private static final LocalTime INICIO_NOITE = LocalTime.of(18, 0);

    public ValidadorHorario(HorarioServiceI horarioService, UtilizadorServiceI utilizadorService) {
        this.horarioService = horarioService;
        this.utilizadorService = utilizadorService;
    }

    /**
     * Conta todas as violações rígidas existentes numa solução.
     *
     * Uma solução válida deve devolver zero.
     *
     * @param horarios horários produzidos pelo algoritmo
     * @return número total de violações
     */
    public double contarViolacoesRestritas(List<HorarioDTO> horarios) {
        return detalharViolacoesRestritas(horarios).values().stream().mapToDouble(Double::doubleValue).sum();
    }

    public Map<String, Double> detalharViolacoesRestritas(List<HorarioDTO> horarios) {
        Map<String, Double> detalhes = new LinkedHashMap<>();
        detalhes.put("Professor habilitado", 0.0);
        detalhes.put("Disponibilidade do professor", 0.0);
        detalhes.put("Disponibilidade da sala", 0.0);
        detalhes.put("Capacidade da sala", 0.0);
        detalhes.put("Características da sala", 0.0);
        detalhes.put("Período por ano curricular", 0.0);
        detalhes.put("Conflitos entre anos diferentes", 0.0);
        detalhes.put("Sobreposições do mesmo ano", 0.0);

        for (int indice = 0; indice < horarios.size(); indice++) {
            HorarioDTO horario = horarios.get(indice);
            if (!professorPodeLecionarUC(horario, horario.getProfessor())) {
                detalhes.merge("Professor habilitado", 1.0, Double::sum);
            }
            if (!professorDisponivel(horario, horario.getProfessor())) {
                detalhes.merge("Disponibilidade do professor", 1.0, Double::sum);
            }
            if (!salaDisponivel(horario, true)) {
                detalhes.merge("Disponibilidade da sala", 1.0, Double::sum);
            }
            if (!capacidadeSalaValida(horario)) {
                detalhes.merge("Capacidade da sala", 1.0, Double::sum);
            }
            if (!salaTemCaracteristicasNecessarias(horario)) {
                detalhes.merge("Características da sala", 1.0, Double::sum);
            }
            if (!periodoPermitidoPorAnoCurricular(horario)) {
                detalhes.merge("Período por ano curricular", 1.0, Double::sum);
            }
            for (int outroIndice = indice + 1; outroIndice < horarios.size(); outroIndice++) {
                HorarioDTO outroHorario = horarios.get(outroIndice);
                Integer ano = horario.getTurma().getUnidadeCurricular().getAnoCurricular();
                Integer outroAno = outroHorario.getTurma().getUnidadeCurricular().getAnoCurricular();
                if (!ano.equals(outroAno) && sobrepoe(horario, outroHorario)) {
                    detalhes.merge("Conflitos entre anos diferentes", contarConflitos(horario, outroHorario), Double::sum);
                } else if (sobrepoe(horario, outroHorario)) {
                    detalhes.merge("Sobreposições do mesmo ano", 1000.0, Double::sum);
                }
            }
        }
        return detalhes;
    }

    /**
     * Calcula penalizações relacionadas com preferências docentes.
     *
     * Quanto menor o valor, melhor a solução.
     *
     * @param horarios horários produzidos pelo algoritmo
     * @return valor total de penalização
     */
    public double calcularPenalizacaoPreferencias(List<HorarioDTO> horarios) {
        return detalharPenalizacaoPreferencias(horarios).values().stream().mapToDouble(Double::doubleValue).sum();
    }

    public Map<String, Double> detalharPenalizacaoPreferencias(List<HorarioDTO> horarios) {
        Map<String, Double> detalhes = new LinkedHashMap<>();
        detalhes.put("Período preferido", 0.0);
        detalhes.put("Máximo de horas por dia", 0.0);
        detalhes.put("Máximo de horas consecutivas", 0.0);
        detalhes.put("Buracos no horário", 0.0);
        detalhes.put("Concentração de aulas", 0.0);
        Map<Integer, List<HorarioDTO>> horariosPorProfessor = horarios.stream()
                .collect(Collectors.groupingBy(horario -> horario.getProfessor().getId()));

        for (List<HorarioDTO> horariosProfessor : horariosPorProfessor.values()) {
            PreferenciaDTO preferencia = horariosProfessor.get(0).getProfessor().getPreferencia();
            if (preferencia == null) {
                continue;
            }
            detalhes.merge("Período preferido", penalizarPeriodoPreferido(horariosProfessor, preferencia), Double::sum);
            detalhes.merge("Máximo de horas por dia", penalizarMaximoHorasDia(horariosProfessor, preferencia), Double::sum);
            detalhes.merge("Máximo de horas consecutivas", penalizarMaximoHorasConsecutivas(horariosProfessor, preferencia), Double::sum);
            detalhes.merge("Buracos no horário", penalizarBuracosHorario(horariosProfessor, preferencia), Double::sum);
            detalhes.merge("Concentração de aulas", penalizarConcentracaoAulas(horariosProfessor, preferencia), Double::sum);
        }
        return detalhes;
    }

    public List<String> violacoesPreferencias(List<HorarioDTO> horarios) {
        List<String> mensagens = new ArrayList<>();
        Map<Integer, List<HorarioDTO>> horariosPorProfessor = horarios.stream()
                .collect(Collectors.groupingBy(horario -> horario.getProfessor().getId(), LinkedHashMap::new, Collectors.toList()));

        for (List<HorarioDTO> horariosProfessor : horariosPorProfessor.values()) {
            UtilizadorDTO professor = horariosProfessor.get(0).getProfessor();
            PreferenciaDTO preferencia = professor.getPreferencia();
            if (preferencia == null) {
                continue;
            }
            String nome = professor.getNome() != null ? professor.getNome() : "Professor " + professor.getId();
            List<String> periodos = new ArrayList<>();
            if (Boolean.TRUE.equals(preferencia.getPrefereManha())) periodos.add("manhã");
            if (Boolean.TRUE.equals(preferencia.getPrefereTarde())) periodos.add("tarde");
            if (Boolean.TRUE.equals(preferencia.getPrefereNoite())) periodos.add("noite");
            for (HorarioDTO horario : horariosProfessor) {
                if (penalizarPeriodoPreferido(List.of(horario), preferencia) > 0) {
                    mensagens.add(nome + ": prefere lecionar no período da " + String.join(", ", periodos)
                            + "; a aula " + descreverAula(horario) + " não respeita essa preferência.");
                }
            }
            Map<String, List<HorarioDTO>> horariosPorDia = horariosProfessor.stream()
                    .collect(Collectors.groupingBy(HorarioDTO::getDiaSemana, LinkedHashMap::new, Collectors.toList()));
            for (Map.Entry<String, List<HorarioDTO>> entrada : horariosPorDia.entrySet()) {
                List<HorarioDTO> horariosDia = entrada.getValue().stream()
                        .sorted(Comparator.comparing(HorarioDTO::getHoraInicio)).toList();
                String aulas = horariosDia.stream().map(this::descreverAula).collect(Collectors.joining(", "));
                if (penalizarMaximoHorasDia(horariosDia, preferencia) > 0) {
                    mensagens.add(nome + ": a preferência de máximo de " + preferencia.getMaxHorasDia()
                            + " horas por dia foi ultrapassada em " + entrada.getKey() + ": " + aulas + ".");
                }
                if (penalizarMaximoHorasConsecutivas(horariosDia, preferencia) > 0) {
                    mensagens.add(nome + ": a preferência de máximo de " + preferencia.getMaxHorasConsecutivas()
                            + " horas consecutivas foi ultrapassada em " + entrada.getKey() + ": " + aulas + ".");
                }
                for (int indice = 0; indice + 1 < horariosDia.size(); indice++) {
                    HorarioDTO anterior = horariosDia.get(indice);
                    HorarioDTO seguinte = horariosDia.get(indice + 1);
                    if (penalizarBuracosHorario(List.of(anterior, seguinte), preferencia) > 0) {
                        mensagens.add(nome + ": prefere evitar buracos no horário; em " + entrada.getKey()
                                + " existe um intervalo entre " + descreverAula(anterior) + " e " + descreverAula(seguinte) + ".");
                    }
                }
            }
            if (penalizarConcentracaoAulas(horariosProfessor, preferencia) > 0) {
                String aulas = horariosProfessor.stream().map(this::descreverAula).collect(Collectors.joining(", "));
                mensagens.add(nome + ": prefere concentrar as aulas, mas estas estão distribuídas por vários dias: " + aulas + ".");
            }
        }
        return mensagens;
    }

    private String descreverAula(HorarioDTO horario) {
        String uc = horario.getTurma() != null && horario.getTurma().getUnidadeCurricular() != null
                && horario.getTurma().getUnidadeCurricular().getNome() != null
                ? horario.getTurma().getUnidadeCurricular().getNome() : "UC não identificada";
        return uc + " (" + horario.getDiaSemana() + ", " + horario.getHoraInicio() + "–" + horario.getHoraFim() + ")";
    }

    /**
     * Calcula o desperdício de capacidade.
     *
     * Exemplo:
     * - sala com capacidade 50;
     * - turma com 30 alunos;
     * - desperdício = 20.
     *
     * @param horarios horários produzidos pelo algoritmo
     * @return total de lugares desperdiçados
     */
    public double calcularDesperdicioCapacidade(List<HorarioDTO> horarios) {
        return horarios.stream()
                .mapToDouble(horario -> {
                    Integer capacidade = horario.getSala().getCapacidade();
                    Integer alunos = horario.getTurma().getNumeroAlunos();

                    if (capacidade == null
                            || alunos == null
                            || capacidade < alunos) {
                        return 0.0;
                    }

                    return capacidade - alunos;
                })
                .sum();
    }

    /**
     * Valida todas as regras aplicáveis a um horário individual.
     */
    private double contarViolacoesIndividuais(HorarioDTO horario) {
        double violacoes = 0.0;



        return violacoes;
    }

    /**
     * Verifica conflitos entre dois horários.
     */
    private double contarConflitos(
            HorarioDTO primeiro,
            HorarioDTO segundo
    ) {
        double violacoes = 0.0;

        /*
         * O mesmo professor não pode lecionar duas turmas
         * ao mesmo tempo.
         */
        if (Objects.equals(
                primeiro.getProfessor().getId(),
                segundo.getProfessor().getId()
        )) {
            violacoes++;
        }

        /*
         * A mesma sala não pode receber duas turmas
         * no mesmo período.
         */
        if (Objects.equals(
                primeiro.getSala().getId(),
                segundo.getSala().getId()
        )) {
            violacoes++;
        }

        return violacoes;
    }

    /**
     * Verifica se dois horários se sobrepõem.
     */
    private boolean sobrepoe(
            HorarioDTO primeiro,
            HorarioDTO segundo
    ) {
        /*
         * Se os dias forem diferentes, não existe sobreposição.
         */
        if (!primeiro.getDiaSemana().equalsIgnoreCase(segundo.getDiaSemana())) {
            return false;
        }

        /*
         * Regra de interseção de intervalos:
         *
         * inicioA < fimB && inicioB < fimA
         */
        return primeiro.getHoraInicio().isBefore(segundo.getHoraFim())
                && segundo.getHoraInicio().isBefore(primeiro.getHoraFim());
    }

    /**
     * Verifica se o professor pode lecionar a UC.
     */
    private boolean professorPodeLecionarUC(HorarioDTO horario, UtilizadorDTO professor) {

        UnidadeCurricularDTO uc = horario.getTurma()
                .getUnidadeCurricular();

        if (professor == null || uc == null) {
            return false;
        }

        /*
         * Primeiro verifica a lista de professores da própria UC.
         */
        if (uc.getProfessores() != null
                && !uc.getProfessores().isEmpty()) {

            return uc.getProfessores().stream()
                    .anyMatch(professorUC ->
                            Objects.equals(
                                    professorUC.getId(),
                                    professor.getId()
                            )
                    );
        }

        /*
         * Caso a UC não tenha a lista preenchida,
         * verifica as UCs existentes no professor.
         *
         * O DTO original usa Set sem tipo genérico,
         * por isso é necessário validar os objetos.
         */
        if (professor.getUCs() == null) {
            return false;
        }

        return professor.getUCs().stream()
                .filter(Objects::nonNull)
                .anyMatch(item -> {
                    if (!(item instanceof UnidadeCurricularDTO)) {
                        return false;
                    }

                    UnidadeCurricularDTO ucProfessor =
                            (UnidadeCurricularDTO) item;

                    return Objects.equals(
                            ucProfessor.getId(),
                            uc.getId()
                    );
                });
    }

    /**
     * Verifica se o professor está disponível durante toda a aula.
     */
    private boolean professorDisponivel(HorarioDTO horario, UtilizadorDTO utilizador) {


        if (utilizador.getDisponibilidades() == null
                || utilizador.getDisponibilidades().isEmpty()) {
            return false;
        }

        return utilizador
                .getDisponibilidades()
                .stream()
                .anyMatch(disponibilidade ->
                        disponibilidade.getDiaSemana().equalsIgnoreCase(horario.getDiaSemana())
                                && !disponibilidade.getHoraInicio()
                                .isAfter(horario.getHoraInicio())
                                && !disponibilidade.getHoraFim()
                                .isBefore(horario.getHoraFim())
                );
    }
/*
    /**
     * Verifica se a sala está disponível durante toda a aula.
     */
    private boolean salaDisponivel(HorarioDTO horario, Boolean validarCurso) {
        SalaDTO sala = horario.getSala();
        List<Integer> salasOC = horarioService.findSalasOcupadas(horario, validarCurso);

        return !salasOC.contains(sala.getId());
    }

    /**
     * Verifica se a sala possui capacidade suficiente.
     */
    private boolean capacidadeSalaValida(HorarioDTO horario) {
        Integer numeroAlunos = horario.getTurma().getNumeroAlunos();
        Integer capacidadeSala = horario.getSala().getCapacidade();

        if (numeroAlunos == null || capacidadeSala == null) {
            return false;
        }

        return capacidadeSala >= numeroAlunos;
    }

    /**
     * Verifica se a sala possui todas as características
     * obrigatórias da UC.
     */
    private boolean salaTemCaracteristicasNecessarias(
            HorarioDTO horario
    ) {
        Set<CaracteristicaDTO> caracteristicasNecessarias =
                horario.getTurma()
                        .getUnidadeCurricular()
                        .getCaracteristicas();

        Set<CaracteristicaDTO> caracteristicasSala =
                horario.getSala()
                        .getCaracteristicas();

        /*
         * Se a UC não exigir características, qualquer sala
         * passa nesta regra.
         */
        if (caracteristicasNecessarias == null
                || caracteristicasNecessarias.isEmpty()) {
            return true;
        }

        if (caracteristicasSala == null
                || caracteristicasSala.isEmpty()) {
            return false;
        }

        Set<String> codigosSala = caracteristicasSala.stream()
                .map(CaracteristicaDTO::getCodigo)
                .filter(Objects::nonNull)
                .collect(Collectors.toSet());

        return caracteristicasNecessarias.stream()
                .map(CaracteristicaDTO::getCodigo)
                .allMatch(codigosSala::contains);
    }


    /**
     * Verifica o período permitido por ano curricular.
     *
     * 1.º ano:
     * - início e fim entre 08:00 e 12:30.
     *
     * 2.º e 3.º anos:
     * - início e fim entre 13:00 e 17:30.
     */
    private boolean periodoPermitidoPorAnoCurricular(
            HorarioDTO horario
    ) {
        Integer anoCurricular = horario.getTurma()
                .getUnidadeCurricular()
                .getAnoCurricular();

        if (anoCurricular == null) {
            return false;
        }

        /*
         * Primeiro ano: manhã.
         */
        if (anoCurricular == 1) {
            return !horario.getHoraInicio()
                    .isBefore(LocalTime.of(8, 0))
                    && !horario.getHoraFim()
                    .isAfter(FIM_MANHA);
        }

        /*
         * Segundo e terceiro anos: tarde.
         */
        else {
            return !horario.getHoraInicio()
                    .isBefore(INICIO_TARDE)
                    && !horario.getHoraFim()
                    .isAfter(FIM_TARDE);
        }
    }

    /**
     * Penaliza aulas fora do período preferido pelo professor.
     */
    private double penalizarPeriodoPreferido(
            List<HorarioDTO> horarios,
            PreferenciaDTO preferencia
    ) {
        boolean temPreferencia =
                Boolean.TRUE.equals(preferencia.getPrefereManha())
                        || Boolean.TRUE.equals(preferencia.getPrefereTarde())
                        || Boolean.TRUE.equals(preferencia.getPrefereNoite());

        if (!temPreferencia) {
            return 0.0;
        }

        double penalizacao = 0.0;

        for (HorarioDTO horario : horarios) {
            LocalTime inicio = horario.getHoraInicio();

            boolean manha = inicio.isBefore(FIM_MANHA);

            boolean tarde = !inicio.isBefore(INICIO_TARDE)
                    && inicio.isBefore(INICIO_NOITE);

            boolean noite = !inicio.isBefore(INICIO_NOITE);

            boolean horarioPreferido =
                    (manha && Boolean.TRUE.equals(preferencia.getPrefereManha()))
                            || (tarde && Boolean.TRUE.equals(preferencia.getPrefereTarde()))
                            || (noite && Boolean.TRUE.equals(preferencia.getPrefereNoite()));

            if (!horarioPreferido) {
                penalizacao += 5.0;
            }
        }

        return penalizacao;
    }

    /**
     * Penaliza professores que ultrapassam o máximo
     * de horas diárias indicado nas preferências.
     */
    private double penalizarMaximoHorasDia(
            List<HorarioDTO> horarios,
            PreferenciaDTO preferencia
    ) {
        if (preferencia.getMaxHorasDia() == null) {
            return 0.0;
        }

        Map<Object, List<HorarioDTO>> horariosPorDia =
                horarios.stream()
                        .collect(Collectors.groupingBy(
                                HorarioDTO::getDiaSemana
                        ));

        double penalizacao = 0.0;

        for (List<HorarioDTO> horariosDia : horariosPorDia.values()) {
            long minutosTotais = horariosDia.stream()
                    .mapToLong(horario -> Duration.between(
                            horario.getHoraInicio(),
                            horario.getHoraFim()
                    ).toMinutes())
                    .sum();

            double horasTotais = minutosTotais / 60.0;

            if (horasTotais > preferencia.getMaxHorasDia()) {
                penalizacao += (
                        horasTotais - preferencia.getMaxHorasDia()
                ) * 10.0;
            }
        }

        return penalizacao;
    }

    /**
     * Penaliza períodos consecutivos superiores ao máximo indicado.
     */
    private double penalizarMaximoHorasConsecutivas(
            List<HorarioDTO> horarios,
            PreferenciaDTO preferencia
    ) {
        if (preferencia.getMaxHorasConsecutivas() == null) {
            return 0.0;
        }

        Map<Object, List<HorarioDTO>> horariosPorDia =
                horarios.stream()
                        .collect(Collectors.groupingBy(
                                HorarioDTO::getDiaSemana
                        ));

        double penalizacao = 0.0;

        for (List<HorarioDTO> horariosDia : horariosPorDia.values()) {
            List<HorarioDTO> ordenados = horariosDia.stream()
                    .sorted(Comparator.comparing(HorarioDTO::getHoraInicio))
                    .toList();

            LocalTime inicioConsecutivo = null;
            LocalTime fimConsecutivo = null;

            for (HorarioDTO horario : ordenados) {
                if (inicioConsecutivo == null) {
                    inicioConsecutivo = horario.getHoraInicio();
                    fimConsecutivo = horario.getHoraFim();
                    continue;
                }

                /*
                 * Se o novo horário inicia antes ou exatamente
                 * quando o anterior termina, as aulas são consecutivas.
                 */
                if (!horario.getHoraInicio().isAfter(fimConsecutivo)) {
                    if (horario.getHoraFim().isAfter(fimConsecutivo)) {
                        fimConsecutivo = horario.getHoraFim();
                    }
                } else {
                    penalizacao += calcularExcessoConsecutivo(
                            inicioConsecutivo,
                            fimConsecutivo,
                            preferencia.getMaxHorasConsecutivas()
                    );

                    inicioConsecutivo = horario.getHoraInicio();
                    fimConsecutivo = horario.getHoraFim();
                }
            }

            if (inicioConsecutivo != null) {
                penalizacao += calcularExcessoConsecutivo(
                        inicioConsecutivo,
                        fimConsecutivo,
                        preferencia.getMaxHorasConsecutivas()
                );
            }
        }

        return penalizacao;
    }

    /**
     * Calcula a penalização de horas consecutivas.
     */
    private double calcularExcessoConsecutivo(
            LocalTime inicio,
            LocalTime fim,
            Integer maxHorasConsecutivas
    ) {
        double horasConsecutivas =
                Duration.between(inicio, fim).toMinutes() / 60.0;

        if (horasConsecutivas <= maxHorasConsecutivas) {
            return 0.0;
        }

        return (horasConsecutivas - maxHorasConsecutivas) * 10.0;
    }

    /**
     * Penaliza intervalos livres entre aulas quando o professor
     * prefere evitar buracos no horário.
     */
    private double penalizarBuracosHorario(
            List<HorarioDTO> horarios,
            PreferenciaDTO preferencia
    ) {
        if (!Boolean.TRUE.equals(preferencia.getEvitarBuracosHorario())) {
            return 0.0;
        }

        Map<Object, List<HorarioDTO>> horariosPorDia =
                horarios.stream()
                        .collect(Collectors.groupingBy(
                                HorarioDTO::getDiaSemana
                        ));

        double penalizacao = 0.0;

        for (List<HorarioDTO> horariosDia : horariosPorDia.values()) {
            List<HorarioDTO> ordenados = horariosDia.stream()
                    .sorted(Comparator.comparing(HorarioDTO::getHoraInicio))
                    .toList();

            for (int i = 0; i < ordenados.size() - 1; i++) {
                LocalTime fimAtual = ordenados.get(i).getHoraFim();

                LocalTime inicioSeguinte = ordenados.get(i + 1)
                        .getHoraInicio();

                long minutosBuraco = Duration.between(
                        fimAtual,
                        inicioSeguinte
                ).toMinutes();

                if (minutosBuraco > 0) {
                    penalizacao += minutosBuraco / 30.0;
                }
            }
        }

        return penalizacao;
    }

    /**
     * Penaliza professores cujas aulas estão distribuídas
     * por muitos dias, caso prefiram concentrar aulas.
     */
    private double penalizarConcentracaoAulas(
            List<HorarioDTO> horarios,
            PreferenciaDTO preferencia
    ) {
        if (!Boolean.TRUE.equals(preferencia.getConcentrarAulas())) {
            return 0.0;
        }

        long numeroDias = horarios.stream()
                .map(HorarioDTO::getDiaSemana)
                .distinct()
                .count();

        return Math.max(0, numeroDias - 1) * 3.0;
    }

    public List<String> violacoesRestritas(List<HorarioDTO> horarios) {

        List<String> violacoesRestritas = new ArrayList<>();


        /*
         * Valida cada horário individualmente.
         */
        for (int i = 0; i < horarios.size(); i++) {

            HorarioDTO horario = horarios.get(i);

            violacoesRestritas.addAll(violacoesRestritas(horario, true));

            for (int j = i + 1; j < horarios.size(); j++) {

                HorarioDTO horario2 = horarios.get(j);
                /*
                 * Se os intervalos não se cruzam, não há conflito.
                 */
                Integer anoCurricular1 = horario.getTurma()
                        .getUnidadeCurricular()
                        .getAnoCurricular();
                Integer anoCurricular2 = horario2.getTurma()
                        .getUnidadeCurricular()
                        .getAnoCurricular();

                Integer semestre1 = horario.getTurma()
                        .getUnidadeCurricular()
                        .getSemestre();
                Integer semestre2 = horario2.getTurma()
                        .getUnidadeCurricular()
                        .getSemestre();

                /*
                 * Se os dias forem diferentes, não existe sobreposição.
                 */
                if (!anoCurricular1.equals(anoCurricular2) && semestre1.equals(semestre2) && sobrepoe(horario, horario2)) {
                    if (Objects.equals(
                            horario.getProfessor().getId(),
                            horario2.getProfessor().getId()
                    )) {
                        violacoesRestritas.add("A UC " + horario.getTurma().getUnidadeCurricular().getNome()
                                + "e a UC " + horario2.getTurma().getUnidadeCurricular().getNome() +
                                "estão sobrepostas e têm o mesmo professor");
                    }

                    /*
                     * A mesma sala não pode receber duas turmas
                     * no mesmo período.
                     */
                    if (Objects.equals(
                            horario.getSala().getId(),
                            horario2.getSala().getId()
                    )) {
                        violacoesRestritas.add("A UC " + horario.getTurma().getUnidadeCurricular().getNome()
                                + "e a UC " + horario2.getTurma().getUnidadeCurricular().getNome() +
                                "estão sobrepostas e têm a mesma sala");
                    }

                }
                else if (semestre1.equals(semestre2) && sobrepoe(horario, horario2)) {
                    violacoesRestritas.add("A UC " + horario.getTurma().getUnidadeCurricular().getNome()
                            + "e a UC " + horario2.getTurma().getUnidadeCurricular().getNome() +
                            " estão sobrepostas. São do mesmo ano curicular");
                }
            }
        }

        return violacoesRestritas;
    }
    public List<String> violacoesRestritas(HorarioDTO horario, Boolean validarcurso) {

        List<String> violacoesRestritas = new ArrayList<>();

            UtilizadorDTO utilizador = utilizadorService.obterUtilizador(horario.getProfessor().getId());

            if (!professorPodeLecionarUC(horario, utilizador)) {
                violacoesRestritas.add(horario.getProfessor().getNome() + " não pode lecionar a UC" + horario.getTurma().getUnidadeCurricular().getNome());
            }

            if (!professorDisponivel(horario, utilizador)) {
                violacoesRestritas.add(horario.getProfessor().getNome() + " não tem disponibilida nesse horario para lecionar a UC " + horario.getTurma().getUnidadeCurricular().getNome());

            }

            if (!salaDisponivel(horario, validarcurso)) {
                violacoesRestritas.add("A sala " + horario.getSala().getDescricao() + " não tem disponibilida nesse horario para lecionar a UC" + horario.getTurma().getUnidadeCurricular().getNome());
            }

            if (!capacidadeSalaValida(horario)) {
                violacoesRestritas.add("A sala " + horario.getSala().getDescricao() + " não tem capacidade para a UC " + horario.getTurma().getUnidadeCurricular().getNome());
            }

            if (!salaTemCaracteristicasNecessarias(horario)) {
                violacoesRestritas.add("A sala " + horario.getSala().getDescricao() + " não tem caracteristicas necessarias para a UC " + horario.getTurma().getUnidadeCurricular().getNome());
            }


            if (!periodoPermitidoPorAnoCurricular(horario)) {
                violacoesRestritas.add("O horario atribuido a UC " + horario.getTurma().getUnidadeCurricular().getNome()
                        + " do " + horario.getTurma().getUnidadeCurricular().getAnoCurricular() +
                        "º ano não se encontra de acordo com as regras da instituição");
            }

        return violacoesRestritas;
    }
}
