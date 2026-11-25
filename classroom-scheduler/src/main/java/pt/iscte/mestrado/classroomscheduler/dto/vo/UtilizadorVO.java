package pt.iscte.mestrado.classroomscheduler.dto.vo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import pt.iscte.mestrado.classroomscheduler.dto.DisponibilidadeDTO;
import pt.iscte.mestrado.classroomscheduler.dto.PreferenciaDTO;
import pt.iscte.mestrado.classroomscheduler.dto.UnidadeCurricularDTO;

import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class UtilizadorVO {

    private Integer id;
    private String nome;
    private String tipo;
    private String email;
    private Integer numero;
    private List<UnidadeCurricularDTO> UCs;
    private PreferenciaDTO preferencia;
    private List<DisponibilidadeDTO> disponibilidades;
}
