package pt.iscte.mestrado.classroomscheduler.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import pt.iscte.mestrado.classroomscheduler.Entidades.Turma;
import pt.iscte.mestrado.classroomscheduler.enums.EstadoEnum;
import pt.iscte.mestrado.classroomscheduler.enums.TipoUtilizadorEnum;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Set;

/**
 * <p>Data Transfer Object (DTO) que representa um tilizador</p>
 *
 * <p>Utiliza anotações Lombok ({@code @Data}, {@code @NoArgsConstructor}, {@code @AllArgsConstructor})
 * para gerar automaticamente getters, setters, construtores e outros métodos padrão.</p>
 */

@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
@Builder

public class UtilizadorDTO{
        private Integer id;
        private String nome;
        private String email;
        private Integer numero;
        private TipoUtilizadorEnum tipoUtilizador;
        private EstadoEnum estado;
        private LocalDateTime dataEstado;
        //
        private Set<TurmaDTO> turmas;
        ///aulas que pode lecionar
        private List<UnidadeCurricularDTO> UCs;
        private PreferenciaDTO preferencia;
        private List<DisponibilidadeDTO> disponibilidades;
}