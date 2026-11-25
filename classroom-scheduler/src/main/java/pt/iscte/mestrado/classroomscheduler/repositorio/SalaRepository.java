package pt.iscte.mestrado.classroomscheduler.repositorio;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import pt.iscte.mestrado.classroomscheduler.Entidades.Caracteristica;
import pt.iscte.mestrado.classroomscheduler.Entidades.Sala;

import java.util.List;
import java.util.Set;

@Repository
public interface SalaRepository
        extends JpaRepository<Sala, Integer> {
    @Query("""
        SELECT DISTINCT s
        FROM Sala s
        JOIN s.caracteristicas sc
        WHERE sc IN :caracteristicas
        AND s.capacidade >= :numeroAlunos
    """)
    List<Sala> findSalasCompativeis(
            @Param("caracteristicas")
            Set<Caracteristica> caracteristicas,
            @Param("numeroAlunos")
            Integer numeroAlunos);
}
