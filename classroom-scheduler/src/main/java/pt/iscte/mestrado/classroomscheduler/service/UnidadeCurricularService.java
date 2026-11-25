package pt.iscte.mestrado.classroomscheduler.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import pt.iscte.mestrado.classroomscheduler.dto.vo.UnidadeCurricularVO;
import pt.iscte.mestrado.classroomscheduler.mappers.CursoMapper;
import pt.iscte.mestrado.classroomscheduler.repositorio.UnidadeCurricularRepository;
import pt.iscte.mestrado.classroomscheduler.service.interfaces.UnidadeCurricularServiceI;

import java.util.List;
@Service
@RequiredArgsConstructor
public class UnidadeCurricularService implements UnidadeCurricularServiceI {

    public final UnidadeCurricularRepository unidadeCurricularRepository;

    @Override
    public List<UnidadeCurricularVO> ObterUC(Integer idUtilizador){
        List<UnidadeCurricularVO> unidadeC = unidadeCurricularRepository.findByProfessorResponsavelId(idUtilizador)
                .stream()
                .map(unidadeCurricular -> new UnidadeCurricularVO(
                        unidadeCurricular.getId(),
                        unidadeCurricular.getNome(),
                        null))
                .toList();
        return unidadeC;
    }

    @Override
    public List<UnidadeCurricularVO> ObterTodos(){
        List<UnidadeCurricularVO> unidadeC = unidadeCurricularRepository.findAll()
                .stream()
                .map(unidadeCurricular -> new UnidadeCurricularVO(
                        unidadeCurricular.getId(),
                        unidadeCurricular.getNome(),
                        CursoMapper.toDTO(unidadeCurricular.getCurso())))
                .toList();
        return unidadeC;
    }
}
