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

/**
 * <p>Entidade que representa a tabela  curso  </p>
 *
 * <p>Utiliza anotações Lombok para gerar automaticamente getters, setters, construtores e outros métodos padrão.</p>
 */
@Entity
@Table(name = "curso")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class Curso {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_curso")
    private Integer id;

    @Column(unique = true, nullable = false)
    private String codigo;

    private String descricao;

    @ManyToOne
    @JoinColumn(name = "id_professor_responsavel")
    private Utilizador professorResponsavel;
}
