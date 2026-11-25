package pt.iscte.mestrado.classroomscheduler.dto;


import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import pt.iscte.mestrado.classroomscheduler.Entidades.Caracteristica;

import java.time.LocalTime;
import java.util.HashSet;
import java.util.Set;
/**
 * <p>Data Transfer Object (DTO) que representa filtro de pesquisa de sala </p>
 *
 * <p>Utiliza anotações Lombok ({@code @Data}, {@code @NoArgsConstructor}, {@code @AllArgsConstructor})
 * para gerar automaticamente getters, setters, construtores e outros métodos padrão.</p>
 */
@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
@Builder
public class PesquisaSalaDTO {

    private Integer idHorario;
    private String diaSemana;
    private LocalTime horaInicio;
    private LocalTime horaFim;
    private Integer numeroAlunos;
    private Set<Caracteristica> ucCaracteristicas;

}
