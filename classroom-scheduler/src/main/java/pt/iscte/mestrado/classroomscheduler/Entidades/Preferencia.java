package pt.iscte.mestrado.classroomscheduler.Entidades;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.OneToOne;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/**
 * <p>Entidade que representa a tabela preferencia </p>
 *
 * <p>Utiliza anotações Lombok para gerar automaticamente getters, setters, construtores e outros métodos padrão.</p>
 */
@Entity
@Table(name = "preferencia")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class Preferencia {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @OneToOne
    @JoinColumn(name = "id_utilizador", unique = true)
    private Utilizador professor;

    private Boolean prefereManha;

    private Boolean prefereTarde;

    private Boolean prefereNoite;

    private Integer maxHorasDia;

    private Integer maxHorasConsecutivas;

    private Boolean evitarBuracosHorario;

    private Boolean concentrarAulas;
}
