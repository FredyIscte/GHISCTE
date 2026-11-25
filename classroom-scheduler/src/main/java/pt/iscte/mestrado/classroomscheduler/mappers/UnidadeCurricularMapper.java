package pt.iscte.mestrado.classroomscheduler.mappers;

import pt.iscte.mestrado.classroomscheduler.Entidades.Disponibilidade;
import pt.iscte.mestrado.classroomscheduler.Entidades.UnidadeCurricular;
import pt.iscte.mestrado.classroomscheduler.dto.DisponibilidadeDTO;
import pt.iscte.mestrado.classroomscheduler.dto.UnidadeCurricularDTO;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

public class UnidadeCurricularMapper {

    public static List<UnidadeCurricularDTO> toDTO(List<UnidadeCurricular> entities) {
        if (entities == null || entities.isEmpty()) {
            return new ArrayList<>();
        }

        return entities.stream()
                .map(UnidadeCurricularMapper::toDTO)
                .collect(Collectors.toList());
    }

    public static UnidadeCurricularDTO toDTO(
            UnidadeCurricular entity) {

        if (entity == null) {
            return null;
        }

        UnidadeCurricularDTO dto =
                new UnidadeCurricularDTO();

        dto.setId(entity.getId());
        dto.setCodigo(entity.getCodigo());
        dto.setNome(entity.getNome());
        dto.setEcts(entity.getEcts());
        dto.setSemestre(entity.getSemestre());
        dto.setAnoCurricular(entity.getAnoCurricular());

        dto.setCurso(
                CursoMapper.toDTO(entity.getCurso()));

        dto.setProfessorResponsavel(
                UtilizadorMapper.toDTO(
                        entity.getProfessorResponsavel()));
        dto.setHorasPorsemana(entity.getHorasPorsemana());

        if (entity.getCaracteristicas() != null) {

            dto.setCaracteristicas(
                    entity.getCaracteristicas()
                            .stream()
                            .map(CaracteristicaMapper::toDTO)
                            .collect(Collectors.toSet())
            );
        }

        dto.setProfessores(
                entity.getProfessores().stream().map(UtilizadorMapper::toDTO).toList()
        );

        return dto;
    }

    public static List<UnidadeCurricular> toEntity(List<UnidadeCurricularDTO> entities) {
        if (entities == null || entities.isEmpty()) {
            return new ArrayList<>();
        }

        return entities.stream()
                .map(UnidadeCurricularMapper::toEntity)
                .collect(Collectors.toList());
    }


    public static UnidadeCurricular toEntity(
            UnidadeCurricularDTO dto) {

        if (dto == null) {
            return null;
        }

        UnidadeCurricular entity =
                new UnidadeCurricular();

        entity.setId(dto.getId());
        entity.setCodigo(dto.getCodigo());
        entity.setNome(dto.getNome());
        entity.setEcts(dto.getEcts());
        entity.setSemestre(dto.getSemestre());
        entity.setAnoCurricular(dto.getAnoCurricular());

        entity.setCurso(
                CursoMapper.toEntity(dto.getCurso()));

        entity.setProfessorResponsavel(
                UtilizadorMapper.toEntity(
                        dto.getProfessorResponsavel()));

        if (dto.getCaracteristicas() != null) {

            entity.setCaracteristicas(
                    dto.getCaracteristicas()
                            .stream()
                            .map(CaracteristicaMapper::toEntity)
                            .collect(Collectors.toSet())
            );
        }

        return entity;
    }
}
