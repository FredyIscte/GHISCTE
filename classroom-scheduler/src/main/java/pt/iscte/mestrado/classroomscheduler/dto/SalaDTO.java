package pt.iscte.mestrado.classroomscheduler.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.Set;

/**
 * <p>Data Transfer Object (DTO) que representa uma sala  </p>
 *
 * <p>Utiliza anotações Lombok ({@code @Data}, {@code @NoArgsConstructor}, {@code @AllArgsConstructor})
 * para gerar automaticamente getters, setters, construtores e outros métodos padrão.</p>
 */

@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
@Builder
public class SalaDTO {
    private Integer id;
    private String codigo;
    private String edificio;
    private Integer capacidade;
    private String tipoSala;
    private String descricao;
    private Set<CaracteristicaDTO> caracteristicas;
}
