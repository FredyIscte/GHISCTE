package pt.iscte.mestrado.classroomscheduler.Entidades;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.JoinTable;
import jakarta.persistence.ManyToMany;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
/**
 * <p>Entidade que representa a tabela  unidade_curricular  </p>
 *
 * <p>Utiliza anotações Lombok para gerar automaticamente getters, setters, construtores e outros métodos padrão.</p>
 */
@Entity
@Table(name = "unidade_curricular")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class UnidadeCurricular {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_uc")
    private Integer id;

    @Column(unique = true)
    private String codigo;

    private String nome;

    private Integer ects;

    private Integer semestre;

    @Column(name = "ano_curricular")
    private Integer anoCurricular;

    @ManyToOne
    @JoinColumn(name = "id_professor_responsavel")
    private Utilizador professorResponsavel;

    @ManyToOne
    @JoinColumn(name = "id_curso")
    private Curso curso;

    @ManyToMany
    @JoinTable(
            name = "uc_caracteristica",
            joinColumns = @JoinColumn(name = "id_uc"),
            inverseJoinColumns = @JoinColumn(name = "id_caracteristica")
    )
    private Set<Caracteristica> caracteristicas = new HashSet<>();

    @ManyToMany(mappedBy = "unidadesCurriculares")
    private List<Utilizador> professores = new ArrayList<>();

    @Column(name = "horas_semana")
    private Integer horasPorsemana;
}
