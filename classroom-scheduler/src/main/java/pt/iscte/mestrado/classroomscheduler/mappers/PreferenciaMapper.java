package pt.iscte.mestrado.classroomscheduler.mappers;

import pt.iscte.mestrado.classroomscheduler.Entidades.Preferencia;
import pt.iscte.mestrado.classroomscheduler.dto.PreferenciaDTO;

import java.util.HashSet;
import java.util.stream.Collectors;

public class PreferenciaMapper {
    public static PreferenciaDTO toDTO(Preferencia entity) {

        if (entity == null) {
            return null;
        }

        PreferenciaDTO dto = new PreferenciaDTO();

        dto.setId(entity.getId());
        dto.setPrefereManha(entity.getPrefereManha());
        dto.setPrefereTarde(entity.getPrefereTarde());
        dto.setPrefereNoite(entity.getPrefereNoite());
        dto.setMaxHorasDia(entity.getMaxHorasDia());
        dto.setMaxHorasConsecutivas(entity.getMaxHorasConsecutivas());
        dto.setEvitarBuracosHorario(entity.getEvitarBuracosHorario());
        dto.setConcentrarAulas(entity.getConcentrarAulas());

        return dto;
    }

    public static Preferencia toEntity(PreferenciaDTO dto) {

        if (dto == null) {
            return null;
        }

        Preferencia entity = new Preferencia();

        entity.setId(dto.getId());
        entity.setPrefereManha(dto.getPrefereManha());
        entity.setPrefereTarde(dto.getPrefereTarde());
        entity.setPrefereNoite(dto.getPrefereNoite());
        entity.setMaxHorasDia(dto.getMaxHorasDia());
        entity.setMaxHorasConsecutivas(dto.getMaxHorasConsecutivas());
        entity.setEvitarBuracosHorario(dto.getEvitarBuracosHorario());
        entity.setConcentrarAulas(dto.getConcentrarAulas());

        return entity;
    }
}
