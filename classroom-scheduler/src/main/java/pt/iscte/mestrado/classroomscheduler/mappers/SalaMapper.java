package pt.iscte.mestrado.classroomscheduler.mappers;

import pt.iscte.mestrado.classroomscheduler.Entidades.Sala;
import pt.iscte.mestrado.classroomscheduler.dto.SalaDTO;

import java.util.stream.Collectors;

public class SalaMapper {

    public static SalaDTO toDTO(Sala entity) {

        if (entity == null) {
            return null;
        }

        SalaDTO dto = new SalaDTO();

        dto.setId(entity.getId());
        dto.setCodigo(entity.getCodigo());
        dto.setEdificio(entity.getEdificio());
        dto.setCapacidade(entity.getCapacidade());
        dto.setTipoSala(entity.getTipoSala());
        dto.setDescricao(entity.getDescricao());

        if (entity.getCaracteristicas() != null) {

            dto.setCaracteristicas(
                    entity.getCaracteristicas()
                            .stream()
                            .map(CaracteristicaMapper::toDTO)
                            .collect(Collectors.toSet())
            );
        }

        return dto;
    }

    public static Sala toEntity(SalaDTO dto) {

        if (dto == null) {
            return null;
        }

        Sala entity = new Sala();

        entity.setId(dto.getId());
        entity.setCodigo(dto.getCodigo());
        entity.setEdificio(dto.getEdificio());
        entity.setCapacidade(dto.getCapacidade());
        entity.setTipoSala(dto.getTipoSala());
        entity.setDescricao(dto.getDescricao());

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
