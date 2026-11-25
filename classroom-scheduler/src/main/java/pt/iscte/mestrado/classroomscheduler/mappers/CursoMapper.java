package pt.iscte.mestrado.classroomscheduler.mappers;

import pt.iscte.mestrado.classroomscheduler.Entidades.Curso;
import pt.iscte.mestrado.classroomscheduler.dto.CursoDTO;

public class CursoMapper {
    /**
     * Converte uma entidade Curso para o respetivo DTO.
     * @param entity
     * @return CursoDTO
     */
    public static CursoDTO toDTO(Curso entity) {

        if (entity == null) {
            return null;
        }

        CursoDTO dto = new CursoDTO();

        dto.setId(entity.getId());
        dto.setCodigo(entity.getCodigo());
        dto.setDescricao(entity.getDescricao());

        dto.setProfessorResponsavel(
                UtilizadorMapper.toDTO(
                        entity.getProfessorResponsavel()
                )
        );

        return dto;
    }
    /**
     * Converte um DTO CursoDTO para a respetiva entidade.
     *
     * @param dto DTO Curso a converter.
     * @return Entidade correspondente ou null caso o DTO seja null.
     */

    public static Curso toEntity(CursoDTO dto) {

        if (dto == null) {
            return null;
        }

        Curso entity = new Curso();

        entity.setId(dto.getId());
        entity.setCodigo(dto.getCodigo());
        entity.setDescricao(dto.getDescricao());

        entity.setProfessorResponsavel(
                UtilizadorMapper.toEntity(
                        dto.getProfessorResponsavel()
                )
        );

        return entity;
    }
}