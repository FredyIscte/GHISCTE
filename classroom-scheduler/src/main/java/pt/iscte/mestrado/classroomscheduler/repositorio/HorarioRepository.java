package pt.iscte.mestrado.classroomscheduler.repositorio;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import pt.iscte.mestrado.classroomscheduler.Entidades.Horario;
import pt.iscte.mestrado.classroomscheduler.enums.EstadoEnum;

import java.time.LocalTime;
import java.util.List;

@Repository
public interface HorarioRepository
        extends JpaRepository<Horario, Integer> {

    List<Horario> findByTurmaUnidadeCurricularCursoIdAndTurmaUnidadeCurricularAnoCurricularAndTurmaUnidadeCurricularSemestreAndEstado(
            Integer idCurso,
            Integer ano,
            Integer semestre,
            EstadoEnum estado);
    List<Horario> findByTurmaUnidadeCurricularCursoIdAndTurmaUnidadeCurricularAnoCurricularAndTurmaUnidadeCurricularSemestreAndVersao(
            Integer idCurso,
            Integer ano,
            Integer semestre,
            Integer versao);

    List<Horario> findByTurmaUnidadeCurricularIdAndEstado(
            Integer idUc,
            EstadoEnum estado);

    @Query("""
    SELECT DISTINCT h
    FROM Horario h
    JOIN h.turma t
    LEFT JOIN t.alunos a
    WHERE h.estado = :estado AND (a.id = :idUtilizador
                OR h.professorResponsavel.id = :idUtilizador
                )
      
""")
    List<Horario> findHorariosByUtilizadorAndEstado(
            @Param("idUtilizador") Integer idUtilizador,
            @Param("estado") EstadoEnum estado);

    @Query("""
    SELECT DISTINCT h
    FROM Horario h
    JOIN h.turma t
    LEFT JOIN t.alunos a
    WHERE h.estado = :estado AND (a.id = :idUtilizador
                OR h.professorResponsavel.id = :idUtilizador
                )
                And t.unidadeCurricular.semestre = :semestre
      
""")
    List<Horario> findHorariosByUtilizadorAndEstadoAndSemestre(
            @Param("idUtilizador") Integer idUtilizador,
            @Param("semestre") Integer semestre,
            @Param("estado") EstadoEnum estado);


    @Query("""
    SELECT h.sala.id
    FROM Horario h
    WHERE h.diaSemana = :diaSemana
      AND h.estado = pt.iscte.mestrado.classroomscheduler.enums.EstadoEnum.ATIVO
      AND h.horaInicio < :horaFim
      AND :horaInicio < h.horaFim
      AND h.turma.unidadeCurricular.curso.id <> :idCurso
""")
    List<Integer> findSalasOcupadasSC(
            @Param("diaSemana") String diaSemana,
            @Param("horaInicio") LocalTime horaInicio,
            @Param("horaFim") LocalTime horaFim,
            @Param("idCurso") Integer idCurso);

    @Query("""
    SELECT h.sala.id
    FROM Horario h
    WHERE h.diaSemana = :diaSemana
      AND h.estado = pt.iscte.mestrado.classroomscheduler.enums.EstadoEnum.ATIVO
      AND h.horaInicio < :horaFim
      AND :horaInicio < h.horaFim
      AND h.id <> :idCurso
""")
    List<Integer> findSalasOcupadasSH(
            @Param("diaSemana") String diaSemana,
            @Param("horaInicio") LocalTime horaInicio,
            @Param("horaFim") LocalTime horaFim,
            @Param("idCurso") Integer idCurso);

    @Query("""
    SELECT DISTINCT h.versao
    FROM Horario h
    WHERE h.turma.unidadeCurricular.curso.id = :idCurso
    AND h.turma.unidadeCurricular.anoCurricular = :anoCurricular
    AND h.turma.unidadeCurricular.semestre = :semestre
      
""")
    List<Integer> findVersaoPorUc(
            @Param("idCurso") Integer idCurso,
            @Param("anoCurricular") Integer anoCurricular,
            @Param("semestre") Integer semestre);


}
