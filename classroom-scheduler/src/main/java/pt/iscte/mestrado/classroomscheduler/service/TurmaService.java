package pt.iscte.mestrado.classroomscheduler.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import pt.iscte.mestrado.classroomscheduler.Entidades.Turma;
import pt.iscte.mestrado.classroomscheduler.dto.PesquisaHorarioVersaoDTO;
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
    @Transactional(readOnly = true)
    public List<TurmaDTO> getTurmaIdCurso(PesquisaHorarioVersaoDTO filtro){
        List<Turma> turmas = turmaRepository.findByUnidadeCurricularCursoIdAndUnidadeCurricularAnoCurricularAndUnidadeCurricularSemestre(
                filtro.getIdCurso(), filtro.getAnoCurricular(), filtro.getSemestre());

        return turmas.stream().map(TurmaMapper::toDTO).toList();
    }
}
