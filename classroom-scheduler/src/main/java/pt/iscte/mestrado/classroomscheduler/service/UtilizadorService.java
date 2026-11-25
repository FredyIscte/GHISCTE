package pt.iscte.mestrado.classroomscheduler.service;

import jakarta.persistence.EntityManager;
import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;
import pt.iscte.mestrado.classroomscheduler.Entidades.Disponibilidade;
import pt.iscte.mestrado.classroomscheduler.Entidades.Preferencia;
import pt.iscte.mestrado.classroomscheduler.Entidades.UnidadeCurricular;
import pt.iscte.mestrado.classroomscheduler.Entidades.Utilizador;
import pt.iscte.mestrado.classroomscheduler.dto.DisponibilidadeDTO;
import pt.iscte.mestrado.classroomscheduler.dto.PreferenciaDTO;
import pt.iscte.mestrado.classroomscheduler.dto.UnidadeCurricularDTO;
import pt.iscte.mestrado.classroomscheduler.dto.UtilizadorDTO;
import pt.iscte.mestrado.classroomscheduler.dto.vo.UtilizadorVO;
import pt.iscte.mestrado.classroomscheduler.mappers.DisponibilidadeMapper;
import pt.iscte.mestrado.classroomscheduler.mappers.PreferenciaMapper;
import pt.iscte.mestrado.classroomscheduler.mappers.UnidadeCurricularMapper;
import pt.iscte.mestrado.classroomscheduler.mappers.UtilizadorMapper;
import pt.iscte.mestrado.classroomscheduler.repositorio.UnidadeCurricularRepository;
import pt.iscte.mestrado.classroomscheduler.repositorio.UtilizadorRepository;
import pt.iscte.mestrado.classroomscheduler.service.interfaces.UtilizadorServiceI;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

@Service
@RequiredArgsConstructor
public class UtilizadorService implements UtilizadorServiceI {

    private final UtilizadorRepository utilizadorRepository;
    private final EntityManager entityManager;
    private final UnidadeCurricularRepository unidadeCurricularRepository;

    @Override
    public List<UtilizadorVO> obterTodos(){

        List<UtilizadorVO> utilizadores =  utilizadorRepository.findAll()
                .stream()
                .map(utilizador -> new UtilizadorVO(
                        utilizador.getId(),
                        utilizador.getNome(),
                        utilizador.getTipoUtilizador().name(),
                        utilizador.getEmail(),
                        utilizador.getNumero(),
                        UnidadeCurricularMapper.toDTO(utilizador.getUnidadesCurriculares()),
                        PreferenciaMapper.toDTO(utilizador.getPreferencia()),
                        DisponibilidadeMapper.toDTO(utilizador.getDisponibilidades())
                ))
                .toList();

        return utilizadores;
        }
    @Override
    public UtilizadorDTO obterUtilizador(Integer idUtilizador){

        Utilizador utilizador =  utilizadorRepository
                                    .findById(idUtilizador)
                                    .orElseThrow();

        return UtilizadorMapper.toDTO(utilizador);
    }

    @Override
    @Transactional
    public void atualizarDados(UtilizadorVO dados) {
        Utilizador utilizador = utilizadorRepository.findById(dados.getId())
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND,
                        "Utilizador não encontrado."
                ));

        utilizador.setNome(dados.getNome().trim());
        utilizador.setEmail(dados.getEmail().trim());
        utilizador.setNumero(dados.getNumero());

        atualizarUcs(utilizador, dados.getUCs());
        atualizarPreferencia(utilizador, dados.getPreferencia());
        atualizarDisponibilidades(utilizador, dados.getDisponibilidades());
    }

    private void atualizarUcs(
            Utilizador utilizador,
            List<UnidadeCurricularDTO> ucsRecebidas
    ) {
        Set<Integer> idsUnicos = new HashSet<>();

        for (UnidadeCurricularDTO uc : ucsRecebidas) {
            if (uc != null && uc.getId() != null) {
                idsUnicos.add(uc.getId());
            }
        }

        List<UnidadeCurricular> ucs = new ArrayList<>(unidadeCurricularRepository.findAllById(idsUnicos));


        utilizador.getUnidadesCurriculares().clear();
        //entityManager.flush();
        utilizador.getUnidadesCurriculares().addAll(ucs);
    }

    private void atualizarPreferencia(
            Utilizador utilizador,
            PreferenciaDTO dados
    ) {
        /*
         * Se não existir uma preferência no pedido, mantém-se a atual.
         * O formulário não oferece uma opção para apagar a preferência.
         */
        if (dados == null) {
            return;
        }

        Preferencia preferencia = utilizador.getPreferencia();

        if (preferencia == null) {
            preferencia = new Preferencia();
            preferencia.setProfessor(utilizador);
            utilizador.setPreferencia(preferencia);
        }

        preferencia.setPrefereManha(dados.getPrefereManha());
        preferencia.setPrefereTarde(dados.getPrefereTarde());
        preferencia.setPrefereNoite(dados.getPrefereNoite());
        preferencia.setMaxHorasDia(dados.getMaxHorasDia());
        preferencia.setMaxHorasConsecutivas(
                dados.getMaxHorasConsecutivas()
        );
        preferencia.setEvitarBuracosHorario(
                dados.getEvitarBuracosHorario()
        );
        preferencia.setConcentrarAulas(dados.getConcentrarAulas());
    }

    private void atualizarDisponibilidades(
            Utilizador utilizador,
            List<DisponibilidadeDTO> disponibilidadesRecebidas
    ) {


        // Com orphanRemoval = true, as disponibilidades são apagadas.
        utilizador.getDisponibilidades().clear();

        /*
         * Executa as remoções antes de adicionar os novos registos,
         * evitando conflitos com eventuais restrições de unicidade.
         */
        //entityManager.flush();

        for (DisponibilidadeDTO dados : disponibilidadesRecebidas) {
            Disponibilidade disponibilidade = new Disponibilidade();

            disponibilidade.setProfessor(utilizador);
            disponibilidade.setDiaSemana(dados.getDiaSemana());
            disponibilidade.setHoraInicio(dados.getHoraInicio());
            disponibilidade.setHoraFim(dados.getHoraFim());

            utilizador.getDisponibilidades().add(disponibilidade);
        }
    }

}
