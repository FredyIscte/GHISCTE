package pt.iscte.mestrado.classroomscheduler.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
/**
 * <p>Data Transfer Object (DTO) que representa as preferencias de um utilizador  </p>
 *
 * <p>Utiliza anotações Lombok ({@code @Data}, {@code @NoArgsConstructor}, {@code @AllArgsConstructor})
 * para gerar automaticamente getters, setters, construtores e outros métodos padrão.</p>
 */

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class PreferenciaDTO {

    private Integer id;
    private Boolean prefereManha;
    private Boolean prefereTarde;
    private Boolean prefereNoite;
    private Integer maxHorasDia;
    private Integer maxHorasConsecutivas;
    private Boolean evitarBuracosHorario;
    private Boolean concentrarAulas;
}
