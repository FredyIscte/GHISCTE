package pt.iscte.mestrado.classroomscheduler.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.List;
import java.util.Set;

/**
 * <p>Data Transfer Object (DTO) que representa uma unidade curricular </p>
 *
 * <p>Utiliza anotações Lombok ({@code @Data}, {@code @NoArgsConstructor}, {@code @AllArgsConstructor})
 * para gerar automaticamente getters, setters, construtores e outros métodos padrão.</p>
 */

@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
@Builder
public class UnidadeCurricularDTO {
    private Integer id;
    private String codigo;
    private String nome;
    private Integer ects;
    private Integer semestre;
    private Integer anoCurricular;
    private UtilizadorDTO professorResponsavel;
    private CursoDTO curso;
    private Set<CaracteristicaDTO> caracteristicas;
    private List<UtilizadorDTO> professores;
    private Integer horasPorsemana;
}
