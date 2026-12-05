package pt.iscte.mestrado.classroomscheduler.dto.vo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class ValidacaoDTO {

    List<String> validacoesRestritas = new ArrayList<>();
    List<String> penalizacaoPreferencias = new ArrayList<>();
    Map<String, Double> detalhesRestricoes;
    Map<String, Double> detalhesPreferencias;
}
