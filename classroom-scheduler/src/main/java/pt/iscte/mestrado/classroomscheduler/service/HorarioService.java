package pt.iscte.mestrado.classroomscheduler.service;

import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import pt.iscte.mestrado.classroomscheduler.Entidades.Horario;
import pt.iscte.mestrado.classroomscheduler.dto.HorarioDTO;
import pt.iscte.mestrado.classroomscheduler.dto.PesquisaHorarioVersaoDTO;
import pt.iscte.mestrado.classroomscheduler.enums.EstadoEnum;
import pt.iscte.mestrado.classroomscheduler.mappers.HorarioMapper;
import pt.iscte.mestrado.classroomscheduler.repositorio.HorarioRepository;
import pt.iscte.mestrado.classroomscheduler.repositorio.SalaRepository;
import pt.iscte.mestrado.classroomscheduler.repositorio.TurmaRepository;
import pt.iscte.mestrado.classroomscheduler.repositorio.UtilizadorRepository;
import pt.iscte.mestrado.classroomscheduler.service.interfaces.HorarioServiceI;

import java.time.LocalDateTime;
import java.util.List;

@Service
@RequiredArgsConstructor
public class HorarioService implements HorarioServiceI {

    private final HorarioRepository horarioRepository;
    private final TurmaRepository turmaRepository;
    private final SalaRepository salaRepository;
    private final UtilizadorRepository utilizadorRepository;


    @Override
    public List<HorarioDTO> pesquisarPorCurso(PesquisaHorarioVersaoDTO filtro) {

        List<Horario> horarios =
                horarioRepository.findByTurmaUnidadeCurricularCursoIdAndTurmaUnidadeCurricularAnoCurricularAndTurmaUnidadeCurricularSemestreAndEstado(
                        filtro.getIdCurso(), filtro.getAnoCurricular(), filtro.getSemestre(), EstadoEnum.ATIVO);

        return horarios.stream()
                .map(HorarioMapper::toDTO)
                .toList();
    }

    @Override
    public List<HorarioDTO> pesquisarPorCursoVersao(Integer idCurso, Integer ano, Integer semestre, Integer versao) {

        List<Horario> horarios =
                horarioRepository.findByTurmaUnidadeCurricularCursoIdAndTurmaUnidadeCurricularAnoCurricularAndTurmaUnidadeCurricularSemestreAndVersao(
                        idCurso, ano, semestre, versao);

        return horarios.stream()
                .map(HorarioMapper::toDTO)
                .toList();
    }

    @Override
    public List<HorarioDTO> pesquisarPorUC(Integer idUC) {

        List<Horario> horarios =
                horarioRepository.findByTurmaUnidadeCurricularIdAndEstado(idUC, EstadoEnum.ATIVO);

        return horarios.stream()
                .map(HorarioMapper::toDTO)
                .toList();
    }

    @Override
    public List<Integer> pesquisarVersaoUC(PesquisaHorarioVersaoDTO filtro) {

        List<Integer> versoes =
                horarioRepository.findVersaoPorUc(filtro.getIdCurso(), filtro.getAnoCurricular(), filtro.getSemestre());

        return versoes;
    }

    @Override
    public List<HorarioDTO> pesquisarPorUtilizador(Integer idUtilizador) {
        List<Horario> horarios =
                horarioRepository.findHorariosByUtilizadorAndEstado(idUtilizador, EstadoEnum.ATIVO);

        return horarios.stream()
                .map(HorarioMapper::toDTO)
                .toList();
    }

    @Override
    public List<HorarioDTO> pesquisarPorUtilizadorPorSemestre(PesquisaHorarioVersaoDTO filtro) {

        List<Horario> horarios =
                horarioRepository.findHorariosByUtilizadorAndEstadoAndSemestre(filtro.getIdUtilizador(), filtro.getSemestre(), EstadoEnum.ATIVO);

        return horarios.stream()
                .map(HorarioMapper::toDTO)
                .toList();

    }

    @Override
    public List<Integer> findSalasOcupadas(HorarioDTO horario, Boolean validarCurso){

        if(validarCurso)
            return horarioRepository.findSalasOcupadasSC(horario.getDiaSemana(), horario.getHoraInicio(),
                horario.getHoraFim(), horario.getTurma().getUnidadeCurricular().getCurso().getId());

        return horarioRepository.findSalasOcupadasSH(horario.getDiaSemana(), horario.getHoraInicio(),
                horario.getHoraFim(), horario.getId());

    }


    @Override
    @Transactional
    public void atualizar(HorarioDTO dto) {

        Integer idC= dto.getTurma().getUnidadeCurricular().getCurso().getId();
        Integer ano = dto.getTurma().getUnidadeCurricular().getAnoCurricular();
        Integer semestre = dto.getTurma().getUnidadeCurricular().getSemestre();

        List<Horario> horariosAtivos  = horarioRepository.findByTurmaUnidadeCurricularCursoIdAndTurmaUnidadeCurricularAnoCurricularAndTurmaUnidadeCurricularSemestreAndEstado(
                idC, ano, semestre, EstadoEnum.ATIVO);

        Integer maiorVersao = horarioRepository.findVersaoPorUc(idC, ano, semestre).stream()
                .max(Integer::compareTo)
                .orElse(0);
        Integer novaVersao = gerarNovaVersao(maiorVersao);

        for(Horario horarioAtual : horariosAtivos ){
            // Inativa o horário antigo
            horarioAtual.setEstado(EstadoEnum.INATIVO);
            horarioAtual.setDataEstado(LocalDateTime.now());
            horarioRepository.save(horarioAtual);


            if(!horarioAtual.getTurma().getId().equals(dto.getTurma().getId())){

                Horario novoHorario = new Horario();
                novoHorario.setTurma(horarioAtual.getTurma());
                novoHorario.setSala(horarioAtual.getSala());
                novoHorario.setDiaSemana(horarioAtual.getDiaSemana());
                novoHorario.setHoraInicio(horarioAtual.getHoraInicio());
                novoHorario.setHoraFim(horarioAtual.getHoraFim());
                novoHorario.setProfessorResponsavel(
                        horarioAtual.getProfessorResponsavel());

                novoHorario.setEstado(EstadoEnum.ATIVO);
                novoHorario.setDataCriacao(LocalDateTime.now());
                novoHorario.setDataEstado(LocalDateTime.now());
                novoHorario.setVersao(novaVersao);

                horarioRepository.save(novoHorario);


            } else{
                // Inserir o horário novo recebido no DTO
                Horario horarioNovo = new Horario();

                horarioNovo.setTurma(turmaRepository
                        .findById(dto.getTurma().getId())
                        .orElseThrow());

                horarioNovo.setSala(salaRepository
                        .findById(dto.getSala().getId())
                        .orElseThrow());

                horarioNovo.setDiaSemana(dto.getDiaSemana());
                horarioNovo.setHoraInicio(dto.getHoraInicio());
                horarioNovo.setHoraFim(dto.getHoraFim());
                horarioNovo.setProfessorResponsavel(
                        utilizadorRepository.findById(
                                        dto.getProfessor().getId())
                                .orElseThrow());

                horarioNovo.setEstado(EstadoEnum.ATIVO);
                horarioNovo.setDataCriacao(LocalDateTime.now());
                horarioNovo.setDataEstado(LocalDateTime.now());
                horarioNovo.setVersao(novaVersao);

                horarioRepository.save(horarioNovo);
            }

        }

    }

    @Override
    @Transactional
    public void gravarHorarios(List<HorarioDTO> horariosDTOS) {

        Integer idC = horariosDTOS.get(0).getTurma().getUnidadeCurricular().getCurso().getId();
        Integer ano = horariosDTOS.get(0).getTurma().getUnidadeCurricular().getAnoCurricular();
        Integer semestre = horariosDTOS.get(0).getTurma().getUnidadeCurricular().getSemestre();

        List<Horario> horariosAtivos  = horarioRepository.findByTurmaUnidadeCurricularCursoIdAndTurmaUnidadeCurricularAnoCurricularAndTurmaUnidadeCurricularSemestreAndEstado(
                idC, ano, semestre, EstadoEnum.ATIVO);


        Integer maiorVersao = horarioRepository.findVersaoPorUc(idC, ano, semestre).stream()
                .max(Integer::compareTo)
                .orElse(0);

        Integer novaVersao = gerarNovaVersao(maiorVersao);

        for(Horario horarioAtual : horariosAtivos ) {
            // Inativa o horário antigo
            horarioAtual.setEstado(EstadoEnum.INATIVO);
            horarioAtual.setDataEstado(LocalDateTime.now());
            horarioRepository.save(horarioAtual);
        }

        for(HorarioDTO dto: horariosDTOS){
            Horario horarioNovo = new Horario();

            horarioNovo.setTurma(turmaRepository
                    .findById(dto.getTurma().getId())
                    .orElseThrow());

            horarioNovo.setSala(salaRepository
                    .findById(dto.getSala().getId())
                    .orElseThrow());

            horarioNovo.setDiaSemana(dto.getDiaSemana());
            horarioNovo.setHoraInicio(dto.getHoraInicio());
            horarioNovo.setHoraFim(dto.getHoraFim());
            horarioNovo.setProfessorResponsavel(
                    utilizadorRepository.findById(
                                    dto.getProfessor().getId())
                            .orElseThrow());

            horarioNovo.setEstado(EstadoEnum.ATIVO);
            horarioNovo.setDataCriacao(LocalDateTime.now());
            horarioNovo.setDataEstado(LocalDateTime.now());
            horarioNovo.setVersao(novaVersao);

            horarioRepository.save(horarioNovo);
        }

    }

    private Integer gerarNovaVersao(Integer versaoAtual) {
        return versaoAtual + 1;
    }

    @Override
    @Transactional
    public void ativarVersao(PesquisaHorarioVersaoDTO filtro) {


        List<Horario> horariosAtivos  = horarioRepository.findByTurmaUnidadeCurricularCursoIdAndTurmaUnidadeCurricularAnoCurricularAndTurmaUnidadeCurricularSemestreAndEstado(
                filtro.getIdCurso(), filtro.getAnoCurricular(), filtro.getSemestre(), EstadoEnum.ATIVO);

        List<Horario> horariosPorAtivar = horarioRepository.findByTurmaUnidadeCurricularCursoIdAndTurmaUnidadeCurricularAnoCurricularAndTurmaUnidadeCurricularSemestreAndVersao(
                filtro.getIdCurso(), filtro.getAnoCurricular(), filtro.getSemestre(), filtro.getVersao1());

        for(Horario horarioAtual : horariosAtivos ) {
            // Inativa o horário
            horarioAtual.setEstado(EstadoEnum.INATIVO);
            horarioAtual.setDataEstado(LocalDateTime.now());
            horarioRepository.save(horarioAtual);
        }

        for(Horario horario : horariosPorAtivar ) {
            // Ativar o horário
            horario.setEstado(EstadoEnum.ATIVO);
            horario.setDataEstado(LocalDateTime.now());
            horarioRepository.save(horario);
        }



    }


}
