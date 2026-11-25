package pt.iscte.mestrado.classroomscheduler.dto;


import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import pt.iscte.mestrado.classroomscheduler.Entidades.Caracteristica;

import java.time.LocalTime;
import java.util.List;
import java.util.Set;

/**
 * <p>Data Transfer Object (DTO) que representa filtro de pesquisa </p>
 *
 * <p>Utiliza anotações Lombok ({@code @Data}, {@code @NoArgsConstructor}, {@code @AllArgsConstructor})
 * para gerar automaticamente getters, setters, construtores e outros métodos padrão.</p>
 */

@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
@Builder
public class PesquisaHorarioVersaoDTO {

    private Integer idCurso;
    private Integer idUtilizador;
    private Integer semestre;
    private Integer anoCurricular;
    private Integer versao1;
    private Integer versao2;
    private List<HorarioDTO> horario1;
    private List<HorarioDTO> horario2;

}
