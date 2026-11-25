package pt.iscte.mestrado.classroomscheduler.Entidades;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToMany;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.OneToMany;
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
 * <p>Entidade que representa a tabela  turma  </p>
 *
 * <p>Utiliza anotações Lombok para gerar automaticamente getters, setters, construtores e outros métodos padrão.</p>
 */
@Entity
@Table(name = "turma")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class Turma {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_turma")
    private Integer id;

    @Column(name = "codigo_turma")
    private String codigoTurma;

    @Column(name = "ano_letivo")
    private String anoLetivo;

    @Column(name = "numero_alunos")
    private Integer numeroAlunos;

    @ManyToOne
    @JoinColumn(name = "id_uc")
    private UnidadeCurricular unidadeCurricular;

    @ManyToMany(mappedBy = "turmas")
    private List<Utilizador> alunos = new ArrayList<>();

    @OneToMany(mappedBy = "turma")
    private List<Horario> horarios = new ArrayList<>();
}
