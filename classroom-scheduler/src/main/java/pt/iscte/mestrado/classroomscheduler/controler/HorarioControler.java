package pt.iscte.mestrado.classroomscheduler.controler;

import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import pt.iscte.mestrado.classroomscheduler.dto.HorarioDTO;
import pt.iscte.mestrado.classroomscheduler.dto.PesquisaHorarioVersaoDTO;
import pt.iscte.mestrado.classroomscheduler.dto.PesquisaSalaDTO;
import pt.iscte.mestrado.classroomscheduler.dto.SalaDTO;
import pt.iscte.mestrado.classroomscheduler.dto.vo.*;
import pt.iscte.mestrado.classroomscheduler.optimization.GeradorHorarioNSGAII;
import pt.iscte.mestrado.classroomscheduler.optimization.ValidadorHorario;
import pt.iscte.mestrado.classroomscheduler.service.UnidadeCurricularService;
import pt.iscte.mestrado.classroomscheduler.service.interfaces.CursoServiceI;
import pt.iscte.mestrado.classroomscheduler.service.interfaces.HorarioServiceI;
import pt.iscte.mestrado.classroomscheduler.service.interfaces.SalaServiceI;
import pt.iscte.mestrado.classroomscheduler.service.interfaces.UnidadeCurricularServiceI;
import pt.iscte.mestrado.classroomscheduler.service.interfaces.UtilizadorServiceI;

import java.util.List;

/**
 * <p>Controlador RESTful (Spring Boot) responsável por expor o serviço.</p>
 *
 * <p>Define o endpoint principal para receber os dados de entrada</p>
 *
 */
@RestController
@RequestMapping("/consulta")
@RequiredArgsConstructor
public class HorarioControler {
    private final UtilizadorServiceI utilizadorService;
    private final HorarioServiceI horarioService;
    private final CursoServiceI cursoService;
    private final UnidadeCurricularServiceI unidadeCurricularService;
    private final SalaServiceI salaService;
    private final GeradorHorarioNSGAII geradorHorarioNSGAII;
    private final ValidadorHorario validadorHorario;


    /**
     * <p>Endpoint Get para retornar a lista de utilizadores.</p>
     * @return uma lista de Utilizadores List<UtilizadorVO>
     */
    @GetMapping("/utilizadores")
    public List<UtilizadorVO> obterUtilizadores() {
        return utilizadorService.obterTodos();
    }

    /**
     * <p>Endpoint Get para retornar a lista de cursos</p>
     * @param idUtilizador
     * @return lista de cursos
     */
    @GetMapping("/cursos/{idUtilizador}")
    public List<CursoVO> obterCurso(@PathVariable Integer idUtilizador) {
        return cursoService.ObterCurso(idUtilizador);
    }

    /**
     * <p>Endpoint Get para retornar a lista de Ucs</p>
     * @param idUtilizador
     * @return
     */
    @GetMapping("/unidadeCurricular/{idUtilizador}")
    public List<UnidadeCurricularVO> obterUC(@PathVariable Integer idUtilizador) {
        return unidadeCurricularService.ObterUC(idUtilizador);
    }

    /**
     * <p>Endpoint Post para retornar a lista de todas as unidades curriculares</p>
     * @return lista de unidades curriculares
     */
    @PostMapping("/unidadeCurricular")
    public List<UnidadeCurricularVO> obterUCs() {
        return unidadeCurricularService.ObterTodos();
    }

    /**
     * <p>Endpoint Get para retornar a lista de horarios de um utilizador</p>
     * @param idUtilizador
     * @return
     */
    @GetMapping("/horarios/{idUtilizador}")
    public List<HorarioDTO> obterHorariosPorUtilizador(@PathVariable Integer idUtilizador) {

        return horarioService.pesquisarPorUtilizador(idUtilizador);
    }

    /**
     * <p>Endpoint Post para retornar a lista de horarios de um utilizador filtrado pelo semestre</p>
     * @param filtro - Filtrar pelo semestre
     * @return lista de horarios List<HorarioDTO>
     */
    @PostMapping("/horariosSemestre")
    public List<HorarioDTO> obterHorariosPorUtilizadorPorSemestre(@RequestBody PesquisaHorarioVersaoDTO filtro) {

        return horarioService.pesquisarPorUtilizadorPorSemestre(filtro);
    }

    /**
     * <p>Endpoint Post para retornar a lista de horarios filtrado pelo curso</p>
     * @param filtro
     * @return
     */

    @PostMapping("/horariosCurso")
    public List<HorarioDTO> obterHorariosPorCurso(@RequestBody PesquisaHorarioVersaoDTO filtro) {

        return horarioService.pesquisarPorCurso(filtro);

    }

    /**
     * <p>Endpoint Post para retornar a lista de versões dos horarios</p>
     * @param filtro
     * @return
     */

    @PostMapping("/versoes")
    public List<Integer> obterVersoesPorUC(@RequestBody PesquisaHorarioVersaoDTO filtro) {

        return horarioService.pesquisarVersaoUC(filtro);
    }

    /**
     * <p>Endpoint Post para retornar a lista de salas disponiveis</p>
     * @param dto - filtro
     * @return lista de slas disponiveis
     */
    @PostMapping("/salas-disponiveis")
    public List<SalaDTO> obterSalasDisponiveis(
            @RequestBody PesquisaSalaDTO dto) {

        return salaService.procurarSalasDisponiveis(dto);
    }

    /**
     * Gera automaticamente horários para um curso utilizando o algoritmo NSGA-II.
     *
     * @param filtro Dados do curso para o qual os horários serão gerados.
     * @return Lista de horários gerados.
     */
    @PostMapping("/gerarHorariosCurso")
    public List<HorarioDTO> gerarHorariosPorCurso(@RequestBody PesquisaHorarioVersaoDTO filtro) {
        return geradorHorarioNSGAII.gerar(filtro);
    }

    /**
     * Obtém a lista de salas disponíveis.
     *
     * @param dto Critérios de pesquisa de salas.
     * @return Lista de salas.
     */
    @PostMapping("/salas")
    public List<SalaDTO> obterSalas(
            @RequestBody PesquisaSalaDTO dto) {

        return salaService.procurarSalas();
    }

    /**
     * Obtém duas versões de horários de um curso para comparação.
     *
     * @param filtro Contém os parâmetros de pesquisa e as versões a comparar.
     * @return Objeto com os horários das duas versões preenchidos.
     */
    @PostMapping("/horariosVersao")
    public PesquisaHorarioVersaoDTO obterHorariosV(
            @RequestBody PesquisaHorarioVersaoDTO filtro) {
        List<HorarioDTO> horario1;
        List<HorarioDTO> horario2;

        horario1 = horarioService.pesquisarPorCursoVersao(filtro.getIdCurso(), filtro.getAnoCurricular(),
                filtro.getSemestre(), filtro.getVersao1());
        horario2 = horarioService.pesquisarPorCursoVersao(filtro.getIdCurso(), filtro.getAnoCurricular(),
                filtro.getSemestre(), filtro.getVersao2());

        filtro.setHorario1(horario1);
        filtro.setHorario2(horario2);

        return filtro;
    }

    /**
     * Valida um conjunto de horários, verificando violações de restrições.
     *
     * @param horariosDTOS Lista de horários a validar.
     * @return Resultado da validação.
     */
    @PostMapping("/Validarhorario")
    public ValidacaoDTO validarHorario(@RequestBody List<HorarioDTO> horariosDTOS) {

        ValidacaoDTO validacao = new ValidacaoDTO();
        validacao.setValidacoesRestritas(validadorHorario.violacoesRestritas(horariosDTOS));
        validacao.setPenalizacaoPreferencias(validadorHorario.violacoesPreferencias(horariosDTOS));
        validacao.setDetalhesRestricoes(validadorHorario.detalharViolacoesRestritas(horariosDTOS));
        validacao.setDetalhesPreferencias(validadorHorario.detalharPenalizacaoPreferencias(horariosDTOS));
        return validacao;
    }

    /**
     * Grava um conjunto de horários e devolve o resultado da validação.
     *
     * @param horariosDTOS Lista de horários a gravar.
     * @return Resultado da validação efetuada.
     */
    @PostMapping("/gravarHorarios")
    public ValidacaoDTO gravarHorarios(@RequestBody List<HorarioDTO> horariosDTOS) {

        ValidacaoDTO validacao = new ValidacaoDTO();
        validacao.setValidacoesRestritas(validadorHorario.violacoesRestritas(horariosDTOS));
        validacao.setPenalizacaoPreferencias(validadorHorario.violacoesPreferencias(horariosDTOS));

        horarioService.gravarHorarios(horariosDTOS);

        return validacao;

    }

    /**
     * Atualiza os dados de um utilizador.
     *
     * @param dados Dados atualizados do utilizador.
     * @return Resposta sem conteúdo após atualização.
     */
    @PostMapping("/atualizarUtilizadores")
    public ResponseEntity<Void> atualizarDadosUtilizador(
            @RequestBody UtilizadorVO dados
    ) {
        utilizadorService.atualizarDados(dados);

        return ResponseEntity.noContent().build();
    }

    /**
     * Altera um horário após validação das restrições definidas.
     *
     * @param horario Horário com os novos dados.
     * @return Resultado da validação efetuada.
     */
    @PostMapping("/alterarHorario")
    public ValidacaoDTO alterarHorario(@RequestBody HorarioDTO horario) {

        ValidacaoDTO validacao = new ValidacaoDTO();
        validacao.setValidacoesRestritas(validadorHorario.violacoesRestritas(horario, false));
        validacao.setPenalizacaoPreferencias(validadorHorario.violacoesPreferencias(List.of(horario)));
        if(validacao.getValidacoesRestritas().isEmpty()){
            horarioService.atualizar(horario);
        }
        return validacao;
    }

    /**
     * Ativa uma versão específica de horário para um curso.
     *
     * @param filtro Dados que identificam a versão a ativar.
     * @return Resposta sem conteúdo após ativação.
     */
    @PostMapping("/ativarHorario")
    public ResponseEntity<Void> ativarHorario(
            @RequestBody PesquisaHorarioVersaoDTO filtro
    ) {
        horarioService.ativarVersao(filtro);

        return ResponseEntity.noContent().build();
    }


}
