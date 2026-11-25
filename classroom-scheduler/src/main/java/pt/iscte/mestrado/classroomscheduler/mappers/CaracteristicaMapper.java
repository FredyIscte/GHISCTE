package pt.iscte.mestrado.classroomscheduler.mappers;

import pt.iscte.mestrado.classroomscheduler.Entidades.Caracteristica;
import pt.iscte.mestrado.classroomscheduler.dto.CaracteristicaDTO;

public class CaracteristicaMapper {

    /**
     * Converte uma entidade Caracteristica para o respetivo DTO.
     *
     * @param entity Entidade Caracteristica a converter.
     * @return DTO correspondente ou null caso a entidade seja null.
     */
    public static CaracteristicaDTO toDTO(Caracteristica entity) {

        if (entity == null) {
            return null;
        }

        CaracteristicaDTO dto = new CaracteristicaDTO();

        dto.setId(entity.getId());
        dto.setCodigo(entity.getCodigo());
        dto.setDescricao(entity.getDescricao());

        return dto;
    }
    /**
     * Converte um DTO Caracteristica para a respetiva entidade.
     *
     * @param dto DTO Caracteristica a converter.
     * @return Entidade correspondente ou null caso o DTO seja null.
     */
    public static Caracteristica toEntity(CaracteristicaDTO dto) {

        if (dto == null) {
            return null;
        }

        Caracteristica entity = new Caracteristica();

        entity.setId(dto.getId());
        entity.setCodigo(dto.getCodigo());
        entity.setDescricao(dto.getDescricao());

        return entity;
    }
}
