package pt.iscte.mestrado.classroomscheduler.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import pt.iscte.mestrado.classroomscheduler.enums.EstadoEnum;

import java.util.List;
import java.util.Set;

/**
 * <p>Data Transfer Object (DTO) que representa uma Turma </p>
 *
 * <p>Utiliza anotações Lombok ({@code @Data}, {@code @NoArgsConstructor}, {@code @AllArgsConstructor})
 * para gerar automaticamente getters, setters, construtores e outros métodos padrão.</p>
 */

@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
@Builder

public class TurmaDTO {
    private Integer id;
    private String codigoTurma;
    private String anoLetivo;
    private Integer numeroAlunos;
    private UnidadeCurricularDTO unidadeCurricular;
    private Set<UtilizadorDTO> alunos;
    private List<HorarioDTO> horarios;

    public HorarioDTO getHorario() {
        if (horarios == null) {
            return null;
        }
        return horarios.stream()
                .filter(horario -> EstadoEnum.ATIVO.equals(horario.getEstado()))
                .findFirst()
                .orElse(null);
    }
}
