package pt.iscte.mestrado.classroomscheduler.service.interfaces;

import pt.iscte.mestrado.classroomscheduler.Entidades.Horario;
import pt.iscte.mestrado.classroomscheduler.dto.HorarioDTO;
import pt.iscte.mestrado.classroomscheduler.dto.PesquisaHorarioVersaoDTO;

import java.util.List;

public interface HorarioServiceI {

    List<HorarioDTO> pesquisarPorCurso(PesquisaHorarioVersaoDTO filtro);
    List<HorarioDTO> pesquisarPorCursoVersao(Integer idCurso, Integer ano, Integer semestre, Integer versao);

    List<HorarioDTO> pesquisarPorUC(Integer idUC);

    List<Integer> pesquisarVersaoUC(PesquisaHorarioVersaoDTO filtro);

    List<HorarioDTO> pesquisarPorUtilizador(Integer idProfessor);

    List<HorarioDTO> pesquisarPorUtilizadorPorSemestre(PesquisaHorarioVersaoDTO filtro);

    List<Integer> findSalasOcupadas(HorarioDTO horario, Boolean validarCurso);

    void atualizar(HorarioDTO horarioDTO);

    void gravarHorarios(List<HorarioDTO> horariosDTOS);

    void ativarVersao(PesquisaHorarioVersaoDTO filtro);
}
