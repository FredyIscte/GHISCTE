package pt.iscte.mestrado.classroomscheduler.repositorio;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import pt.iscte.mestrado.classroomscheduler.Entidades.Curso;
import pt.iscte.mestrado.classroomscheduler.Entidades.UnidadeCurricular;

import java.util.List;

@Repository
public interface UnidadeCurricularRepository
        extends JpaRepository<UnidadeCurricular, Integer> {

    List<UnidadeCurricular> findByProfessorResponsavelId(Integer idUtilizador);
}
