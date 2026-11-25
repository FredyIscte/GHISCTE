package pt.iscte.mestrado.classroomscheduler.Entidades;

import jakarta.persistence.CascadeType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.JoinTable;
import jakarta.persistence.ManyToMany;
import jakarta.persistence.OneToMany;
import jakarta.persistence.OneToOne;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import pt.iscte.mestrado.classroomscheduler.enums.EstadoEnum;
import pt.iscte.mestrado.classroomscheduler.enums.TipoUtilizadorEnum;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
/**
 * <p>Entidade que representa a tabela utilizador</p>
 *
 * <p>Utiliza anotações Lombok para gerar automaticamente getters, setters, construtores e outros métodos padrão.</p>
 */
@Entity
@Table(name = "utilizador")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class Utilizador {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_utilizador")
    private Integer id;

    private String nome;

    @Column(unique = true)
    private String email;

    private Integer numero;

    @Enumerated(EnumType.STRING)
    @Column(name = "tipo_utilizador")
    private TipoUtilizadorEnum tipoUtilizador;

    @Enumerated(EnumType.STRING)
    private EstadoEnum estado;

    @Column(name = "data_estado")
    private LocalDateTime dataEstado;

    @ManyToMany
    @JoinTable(
            name = "utilizador_turma",
            joinColumns = @JoinColumn(name = "id_utilizador"),
            inverseJoinColumns = @JoinColumn(name = "id_turma")
    )
    private Set<Turma> turmas = new HashSet<>();

    @ManyToMany
    @JoinTable(
            name = "utilizador_uc",
            joinColumns = @JoinColumn(name = "id_utilizador"),
            inverseJoinColumns = @JoinColumn(name = "id_uc")
    )
    private List<UnidadeCurricular> unidadesCurriculares = new ArrayList<>();

    @OneToOne(mappedBy = "professor", cascade = CascadeType.ALL)
    private Preferencia preferencia;

    @OneToMany(mappedBy = "professor", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<Disponibilidade> disponibilidades = new ArrayList<>();
}