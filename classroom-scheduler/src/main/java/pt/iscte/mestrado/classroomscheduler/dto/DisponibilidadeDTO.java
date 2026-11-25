package pt.iscte.mestrado.classroomscheduler.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.LocalTime;

/**
 * <p>Data Transfer Object (DTO) que representa 1 disponibilidade </p>
 *
 * <p>Utiliza anotações Lombok ({@code @Data}, {@code @NoArgsConstructor}, {@code @AllArgsConstructor})
 * para gerar automaticamente getters, setters, construtores e outros métodos padrão.</p>
 */

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class DisponibilidadeDTO {
    private Integer id;
    private Integer idUtilizador;
    private String diaSemana;
    private LocalTime horaInicio;
    private LocalTime horaFim;
}
