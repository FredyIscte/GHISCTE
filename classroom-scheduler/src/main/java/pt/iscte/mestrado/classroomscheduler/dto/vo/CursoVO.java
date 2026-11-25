package pt.iscte.mestrado.classroomscheduler.dto.vo;


import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import pt.iscte.mestrado.classroomscheduler.dto.UtilizadorDTO;

@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
@Builder
public class CursoVO {

    private Integer id;
    private String descricao;
}
