package pt.iscte.mestrado.classroomscheduler.mappers;

import pt.iscte.mestrado.classroomscheduler.Entidades.Turma;
import pt.iscte.mestrado.classroomscheduler.dto.TurmaDTO;

import java.util.stream.Collectors;

public class TurmaMapper {

    public static TurmaDTO toDTO(Turma entity) {

        if (entity == null) {
            return null;
        }

        TurmaDTO dto = new TurmaDTO();

        dto.setId(entity.getId());
        dto.setCodigoTurma(entity.getCodigoTurma());
        dto.setAnoLetivo(entity.getAnoLetivo());
        dto.setNumeroAlunos(entity.getNumeroAlunos());

        dto.setUnidadeCurricular(
                UnidadeCurricularMapper.toDTO(
                        entity.getUnidadeCurricular()));

        if (entity.getAlunos() != null) {

            dto.setAlunos(
                    entity.getAlunos()
                            .stream()
                            .map(UtilizadorMapper::toDTO)
                            .collect(Collectors.toSet())
            );
        }

        return dto;
    }

    public static Turma toEntity(TurmaDTO dto) {

        if (dto == null) {
            return null;
        }

        Turma entity = new Turma();

        entity.setId(dto.getId());
        entity.setCodigoTurma(dto.getCodigoTurma());
        entity.setAnoLetivo(dto.getAnoLetivo());
        entity.setNumeroAlunos(dto.getNumeroAlunos());

        entity.setUnidadeCurricular(
                UnidadeCurricularMapper.toEntity(
                        dto.getUnidadeCurricular()));

        return entity;
    }
}
