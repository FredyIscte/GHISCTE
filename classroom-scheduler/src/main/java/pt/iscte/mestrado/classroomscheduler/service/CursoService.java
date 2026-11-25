package pt.iscte.mestrado.classroomscheduler.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import pt.iscte.mestrado.classroomscheduler.Entidades.Curso;
import pt.iscte.mestrado.classroomscheduler.dto.CursoDTO;
import pt.iscte.mestrado.classroomscheduler.dto.vo.CursoVO;
import pt.iscte.mestrado.classroomscheduler.dto.vo.UtilizadorVO;
import pt.iscte.mestrado.classroomscheduler.mappers.CursoMapper;
import pt.iscte.mestrado.classroomscheduler.mappers.HorarioMapper;
import pt.iscte.mestrado.classroomscheduler.repositorio.CursoRepository;
import pt.iscte.mestrado.classroomscheduler.service.interfaces.CursoServiceI;

import java.util.List;
@Service
@RequiredArgsConstructor
public class CursoService implements CursoServiceI {

    private final CursoRepository cursoRepository;

    @Override
    public List<CursoVO> ObterCurso(Integer idUtilizador){
        List<CursoVO> cursos = cursoRepository.findByProfessorResponsavelId(idUtilizador)
                .stream()
                .map(curso -> new CursoVO(
                        curso.getId(),
                        curso.getDescricao()))
                .toList();

        return cursos;
    }
}
