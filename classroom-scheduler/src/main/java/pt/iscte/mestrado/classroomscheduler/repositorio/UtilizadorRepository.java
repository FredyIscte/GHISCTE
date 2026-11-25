package pt.iscte.mestrado.classroomscheduler.repositorio;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;
import pt.iscte.mestrado.classroomscheduler.Entidades.Utilizador;

import java.util.Optional;
@Repository
public interface UtilizadorRepository
        extends JpaRepository<Utilizador, Integer> {

    Optional<Utilizador> findById(Integer id);


}
