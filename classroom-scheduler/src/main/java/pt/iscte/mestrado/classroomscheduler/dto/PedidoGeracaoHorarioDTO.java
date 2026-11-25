package pt.iscte.mestrado.classroomscheduler.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.List;

/**
 * <p>Data Transfer Object (DTO) que representa um pedido de horario </p>
 *
 * <p>Utiliza anotações Lombok ({@code @Data}, {@code @NoArgsConstructor}, {@code @AllArgsConstructor})
 * para gerar automaticamente getters, setters, construtores e outros métodos padrão.</p>
 */
    @AllArgsConstructor
    @NoArgsConstructor
    @Getter
    @Setter
    @Builder
    public class PedidoGeracaoHorarioDTO {

        /**
         * Turmas que devem receber um horário.
         *
         * Cada turma recebe apenas um HorarioDTO ativo.
         */
        private List<TurmaDTO> turmas;

        /**
         * Salas disponíveis para serem escolhidas pelo algoritmo.
         */
        private List<SalaDTO> salas;


    }
