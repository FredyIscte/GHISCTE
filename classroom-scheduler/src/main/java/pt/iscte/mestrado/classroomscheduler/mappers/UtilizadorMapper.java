package pt.iscte.mestrado.classroomscheduler.mappers;

import pt.iscte.mestrado.classroomscheduler.Entidades.Utilizador;
import pt.iscte.mestrado.classroomscheduler.dto.UtilizadorDTO;

public class UtilizadorMapper {

    public static UtilizadorDTO toDTO(Utilizador entity) {

        if (entity == null) {
            return null;
        }

        UtilizadorDTO dto = new UtilizadorDTO();

        dto.setId(entity.getId());
        dto.setNome(entity.getNome());
        dto.setEmail(entity.getEmail());
        dto.setNumero(entity.getNumero());
        dto.setTipoUtilizador(entity.getTipoUtilizador());
        dto.setEstado(entity.getEstado());
        dto.setPreferencia(PreferenciaMapper.toDTO(entity.getPreferencia()));
        dto.setDisponibilidades(DisponibilidadeMapper.toDTO(entity.getDisponibilidades()));
        //dto.setUCs(UnidadeCurricularMapper.toDTO(entity.getUnidadesCurriculares()));

        return dto;
    }

    public static Utilizador toEntity(UtilizadorDTO dto) {

        if (dto == null) {
            return null;
        }

        Utilizador entity = new Utilizador();

        entity.setId(dto.getId());
        entity.setNome(dto.getNome());
        entity.setEmail(dto.getEmail());
        entity.setNumero(dto.getNumero());
        entity.setTipoUtilizador(dto.getTipoUtilizador());
        entity.setEstado(dto.getEstado());
        entity.setPreferencia(PreferenciaMapper.toEntity(dto.getPreferencia()));
        entity.setDisponibilidades(DisponibilidadeMapper.toEntity(dto.getDisponibilidades()));
        entity.setUnidadesCurriculares(UnidadeCurricularMapper.toEntity(dto.getUCs()));

        return entity;
    }
}