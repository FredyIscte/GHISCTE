package pt.iscte.mestrado.classroomscheduler.service.interfaces;

import pt.iscte.mestrado.classroomscheduler.dto.PesquisaHorarioVersaoDTO;
import pt.iscte.mestrado.classroomscheduler.dto.TurmaDTO;

import java.util.List;

public interface TurmaServiceI {
    List<TurmaDTO> getTurmaIdCurso(PesquisaHorarioVersaoDTO filtro);
}
