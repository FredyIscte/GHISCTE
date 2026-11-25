package pt.iscte.mestrado.classroomscheduler.repositorio;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import pt.iscte.mestrado.classroomscheduler.Entidades.Caracteristica;
@Repository
public interface CaracteristicaRepository
        extends JpaRepository<Caracteristica, Integer> {
}
