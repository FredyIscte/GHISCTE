package pt.iscte.mestrado.classroomscheduler.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import pt.iscte.mestrado.classroomscheduler.enums.EstadoEnum;

import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.Set;

/**
 * <p>Data Transfer Object (DTO) que representa um horario </p>
 *
 * <p>Utiliza anotações Lombok ({@code @Data}, {@code @NoArgsConstructor}, {@code @AllArgsConstructor})
 * para gerar automaticamente getters, setters, construtores e outros métodos padrão.</p>
 */

@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
@Builder
public class HorarioDTO {
    private Integer id;
    private TurmaDTO turma;
    private SalaDTO sala;
    private String diaSemana;
    private LocalTime horaInicio;
    private LocalTime horaFim;
    private EstadoEnum estado;
    private LocalDateTime dataCriacao;
    private LocalDateTime dataEstado;
    private UtilizadorDTO professor;

    public void setHoraInicio(LocalTime horaInicio) {
        this.horaInicio = horaInicio;
        if(turma!=null)
            this.horaFim = horaInicio.plusHours(turma.getUnidadeCurricular().getHorasPorsemana());

    }
    public void setHoraFim(LocalTime horaFim) {
        if(this.horaFim == null){
            this.horaFim = horaFim;
        }

    }
}
