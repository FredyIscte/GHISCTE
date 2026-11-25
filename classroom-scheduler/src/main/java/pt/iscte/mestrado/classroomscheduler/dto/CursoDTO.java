package pt.iscte.mestrado.classroomscheduler.dto;


import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/**
 * <p>Data Transfer Object (DTO) que representa um curso </p>
 *
 * <p>Utiliza anotações Lombok ({@code @Data}, {@code @NoArgsConstructor}, {@code @AllArgsConstructor})
 * para gerar automaticamente getters, setters, construtores e outros métodos padrão.</p>
 */

@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
@Builder
public class CursoDTO{

    private Integer id;
    private String codigo;
    private String descricao;
    private UtilizadorDTO professorResponsavel;
}
