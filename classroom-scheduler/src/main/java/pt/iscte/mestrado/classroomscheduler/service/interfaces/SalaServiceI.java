package pt.iscte.mestrado.classroomscheduler.service.interfaces;

import pt.iscte.mestrado.classroomscheduler.dto.PesquisaSalaDTO;
import pt.iscte.mestrado.classroomscheduler.dto.SalaDTO;
import pt.iscte.mestrado.classroomscheduler.dto.vo.SalaVO;

import java.time.LocalTime;
import java.util.List;

public interface SalaServiceI {

    List<SalaDTO> procurarSalasDisponiveis(PesquisaSalaDTO dto);

    List<SalaDTO> procurarSalas();

}
