package pt.iscte.mestrado.classroomscheduler.Entidades;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.JoinTable;
import jakarta.persistence.ManyToMany;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.HashSet;
import java.util.Set;
/**
 * <p>Entidade que representa a tabela  sala  </p>
 *
 * <p>Utiliza anotações Lombok para gerar automaticamente getters, setters, construtores e outros métodos padrão.</p>
 */
@Entity
@Table(name = "sala")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class Sala {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_sala")
    private Integer id;

    @Column(unique = true)
    private String codigo;

    private String edificio;

    private Integer capacidade;

    @Column(name = "tipo_sala")
    private String tipoSala;

    private String descricao;

    @ManyToMany
    @JoinTable(
            name = "sala_caracteristica",
            joinColumns = @JoinColumn(name = "id_sala"),
            inverseJoinColumns = @JoinColumn(name = "id_caracteristica")
    )
    private Set<Caracteristica> caracteristicas = new HashSet<>();
}

