package pt.iscte.mestrado.classroomscheduler.dto.vo;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import pt.iscte.mestrado.classroomscheduler.dto.CaracteristicaDTO;
import pt.iscte.mestrado.classroomscheduler.dto.CursoDTO;
import pt.iscte.mestrado.classroomscheduler.dto.UtilizadorDTO;

import java.util.Set;

@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
@Builder
public class UnidadeCurricularVO {
    private Integer id;
    private String nome;
    private CursoDTO curso;
}
