package pt.iscte.mestrado.classroomscheduler.service.interfaces;

import pt.iscte.mestrado.classroomscheduler.dto.CursoDTO;
import pt.iscte.mestrado.classroomscheduler.dto.HorarioDTO;
import pt.iscte.mestrado.classroomscheduler.dto.vo.CursoVO;

import java.util.List;

public interface CursoServiceI {
    List<CursoVO> ObterCurso(Integer idUtilizador);
}
