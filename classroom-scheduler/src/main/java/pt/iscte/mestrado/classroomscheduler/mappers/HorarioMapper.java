package pt.iscte.mestrado.classroomscheduler.mappers;

import pt.iscte.mestrado.classroomscheduler.Entidades.Horario;
import pt.iscte.mestrado.classroomscheduler.dto.HorarioDTO;

public class HorarioMapper {

    public static HorarioDTO toDTO(
            Horario entity) {

        if (entity == null) {
            return null;
        }

        HorarioDTO dto = new HorarioDTO();

        dto.setId(entity.getId());

        dto.setTurma(
                TurmaMapper.toDTO(
                        entity.getTurma()));

        dto.setSala(
                SalaMapper.toDTO(
                        entity.getSala()));

        dto.setDiaSemana(entity.getDiaSemana());
        dto.setHoraInicio(entity.getHoraInicio());
        dto.setEstado(entity.getEstado());
        dto.setDataCriacao(entity.getDataCriacao());
        dto.setDataEstado(entity.getDataEstado());
        dto.setProfessor(
                UtilizadorMapper.toDTO(entity.getProfessorResponsavel())
        );

        return dto;
    }

    public static Horario toEntity(
            HorarioDTO dto) {

        if (dto == null) {
            return null;
        }

        Horario entity = new Horario();

        entity.setId(dto.getId());


        entity.setDiaSemana(dto.getDiaSemana());
        entity.setHoraInicio(dto.getHoraInicio());
        entity.setEstado(dto.getEstado());
        entity.setDataCriacao(dto.getDataCriacao());
        entity.setDataEstado(dto.getDataEstado());

        return entity;
    }
}