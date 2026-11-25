package pt.iscte.mestrado.classroomscheduler.service.interfaces;

import pt.iscte.mestrado.classroomscheduler.dto.vo.CursoVO;
import pt.iscte.mestrado.classroomscheduler.dto.vo.UnidadeCurricularVO;

import java.util.List;

public interface UnidadeCurricularServiceI {
    List<UnidadeCurricularVO> ObterUC(Integer idUtilizador);

    List<UnidadeCurricularVO> ObterTodos();
}
