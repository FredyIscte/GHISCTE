package pt.iscte.mestrado.classroomscheduler.repositorio;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import pt.iscte.mestrado.classroomscheduler.Entidades.Curso;
import pt.iscte.mestrado.classroomscheduler.Entidades.Horario;

import java.util.List;

@Repository
public interface CursoRepository
        extends JpaRepository<Curso, Integer> {

    List<Curso> findByProfessorResponsavelId(Integer idUtilizador);
}
