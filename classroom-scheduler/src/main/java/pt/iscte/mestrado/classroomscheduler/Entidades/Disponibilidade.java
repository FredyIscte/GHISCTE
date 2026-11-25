package pt.iscte.mestrado.classroomscheduler.Entidades;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.LocalTime;

/**
 * <p>Entidade que representa a tabela  disponibilidade  </p>
 *
 * <p>Utiliza anotações Lombok para gerar automaticamente getters, setters, construtores e outros métodos padrão.</p>
 */
@Entity
@Table(name = "disponibilidade")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class Disponibilidade {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @ManyToOne
    @JoinColumn(name = "id_utilizador")
    private Utilizador professor;

    @Column(name = "dia_semana")
    private String diaSemana;

    private LocalTime horaInicio;

    private LocalTime horaFim;
}
