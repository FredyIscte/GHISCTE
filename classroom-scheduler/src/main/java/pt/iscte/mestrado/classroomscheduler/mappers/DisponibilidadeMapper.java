package pt.iscte.mestrado.classroomscheduler.mappers;

import org.apache.catalina.mapper.Mapper;
import pt.iscte.mestrado.classroomscheduler.Entidades.Disponibilidade;
import pt.iscte.mestrado.classroomscheduler.dto.DisponibilidadeDTO;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

public class DisponibilidadeMapper {
    /**
     * converter uma lista de entidades em uma lista de dtos
     * @param entities
     * @return
     */
    public static List<DisponibilidadeDTO> toDTO(List<Disponibilidade> entities) {
        if (entities == null || entities.isEmpty()) {
            return new ArrayList<>();
        }

        return entities.stream()
                .map(DisponibilidadeMapper::toDTO)
                .collect(Collectors.toList());
    }

    /**
     * converte uma entidades em um dto
     * @param entity
     * @return DisponibilidadeDTO
     */

    public static DisponibilidadeDTO toDTO(Disponibilidade entity) {

        if (entity == null) {
            return null;
        }

        DisponibilidadeDTO dto = new DisponibilidadeDTO();

        dto.setId(entity.getId());
        dto.setDiaSemana(entity.getDiaSemana());
        dto.setHoraInicio(entity.getHoraInicio());
        dto.setHoraFim(entity.getHoraFim());

        return dto;
    }

    /**
     * converte uma lista de DTOS em uma lista de entidades
     * @param dtos
     * @return List<Disponibilidade>
     */
    public static List<Disponibilidade> toEntity(
            List<DisponibilidadeDTO> dtos) {

        if (dtos == null || dtos.isEmpty()) {
            return new ArrayList<>();
        }

        return dtos.stream()
                .map(DisponibilidadeMapper::toEntity)
                .collect(Collectors.toList());
    }

    /**
     * converte um dto em uma entidades
     * @param dto
     * @return Disponibilidade
     */
    public static Disponibilidade toEntity(DisponibilidadeDTO dto) {

        if (dto == null) {
            return null;
        }

        Disponibilidade entity = new Disponibilidade();

        entity.setId(dto.getId());
        entity.setDiaSemana(dto.getDiaSemana());
        entity.setHoraInicio(dto.getHoraInicio());
        entity.setHoraFim(dto.getHoraFim());

        return entity;
    }


}
