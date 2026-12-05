package pt.iscte.mestrado.classroomscheduler.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import pt.iscte.mestrado.classroomscheduler.Entidades.Caracteristica;
import pt.iscte.mestrado.classroomscheduler.Entidades.Horario;
import pt.iscte.mestrado.classroomscheduler.Entidades.Sala;
import pt.iscte.mestrado.classroomscheduler.Entidades.UnidadeCurricular;
import pt.iscte.mestrado.classroomscheduler.dto.PesquisaSalaDTO;
import pt.iscte.mestrado.classroomscheduler.dto.SalaDTO;
import pt.iscte.mestrado.classroomscheduler.dto.vo.CursoVO;
import pt.iscte.mestrado.classroomscheduler.dto.vo.SalaVO;
import pt.iscte.mestrado.classroomscheduler.mappers.SalaMapper;
import pt.iscte.mestrado.classroomscheduler.repositorio.CursoRepository;
import pt.iscte.mestrado.classroomscheduler.repositorio.HorarioRepository;
import pt.iscte.mestrado.classroomscheduler.repositorio.SalaRepository;
import pt.iscte.mestrado.classroomscheduler.service.interfaces.CursoServiceI;
import pt.iscte.mestrado.classroomscheduler.service.interfaces.SalaServiceI;

import java.time.LocalTime;
import java.util.List;
import java.util.Set;

@Service
@RequiredArgsConstructor
public class SalaService implements SalaServiceI {

    private final SalaRepository salaRepository;
    private final HorarioRepository horarioRepository;

    @Override
    public List<SalaDTO> procurarSalasDisponiveis(PesquisaSalaDTO dto) {


        Set<Caracteristica> caracteristicas =
                dto.getUcCaracteristicas();

        List<Sala> salasCompativeis =
                salaRepository.findSalasCompativeis(
                        caracteristicas, dto.getNumeroAlunos());

        return salasCompativeis.stream().map(SalaMapper::toDTO).toList();
    }

    @Override
    @Transactional(readOnly = true)
    public List<SalaDTO> procurarSalas() {
        List<Sala> salas = salaRepository.findAll();
        return salas.stream().map(SalaMapper::toDTO).toList();
    }
}
