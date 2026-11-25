package pt.iscte.mestrado.classroomscheduler.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import pt.iscte.mestrado.classroomscheduler.Entidades.Turma;
import pt.iscte.mestrado.classroomscheduler.dto.TurmaDTO;
import pt.iscte.mestrado.classroomscheduler.mappers.TurmaMapper;
import pt.iscte.mestrado.classroomscheduler.repositorio.TurmaRepository;
import pt.iscte.mestrado.classroomscheduler.service.interfaces.TurmaServiceI;

import java.util.List;

@Service
@RequiredArgsConstructor
public class TurmaService implements TurmaServiceI {
    private final TurmaRepository turmaRepository;

    @Override
    public List<TurmaDTO> getTurmaIdCurso(Integer idC){
        List<Turma> turmas = turmaRepository.findByUnidadeCurricularCursoId(idC);

        return turmas.stream().map(TurmaMapper::toDTO).toList();
    }
}
