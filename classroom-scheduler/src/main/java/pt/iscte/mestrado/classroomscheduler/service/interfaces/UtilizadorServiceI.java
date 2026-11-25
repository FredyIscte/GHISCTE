package pt.iscte.mestrado.classroomscheduler.service.interfaces;

import pt.iscte.mestrado.classroomscheduler.dto.UtilizadorDTO;
import pt.iscte.mestrado.classroomscheduler.dto.vo.UtilizadorVO;

import java.util.List;

public interface UtilizadorServiceI {

    List<UtilizadorVO> obterTodos();

    UtilizadorDTO obterUtilizador(Integer idUtilizador);

    void atualizarDados(UtilizadorVO dados
    );
}
