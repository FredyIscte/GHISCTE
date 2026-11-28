package pt.iscte.mestrado.classroomscheduler.repositorio;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import pt.iscte.mestrado.classroomscheduler.Entidades.Turma;
import pt.iscte.mestrado.classroomscheduler.Entidades.Utilizador;

import java.util.List;
import java.util.Optional;

@Repository
public interface TurmaRepository
        extends JpaRepository<Turma, Integer> {
    Optional<Turma> findById(Integer id);
    Optional<Turma> findByUnidadeCurricularId(Integer id);
    List<Turma> findByUnidadeCurricularCursoIdAndUnidadeCurricularAnoCurricularAndUnidadeCurricularSemestre(
            Integer idCurso,
            Integer ano,
            Integer semestre);
}
