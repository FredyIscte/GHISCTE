let cursosCarregados = false;
let ucsCarregadas = false;

let utilizadoresMap = {};

// Horários atualmente apresentados na tabela do curso.
let horarios = [];
let horariosComparacao1 = [];
let horarios2 = [];
//
let horarioEmEdicao = null;
let indiceHorarioEmEdicao = null;
let origemTabela = null;

// Permite ignorar respostas antigas ao mudar de curso.
let pedidoHorarioCurso = 0;
let pedidoComparacao = 0;
let temporizadorGeracao = null;
let pedidoGeracao = null;
let controlosBloqueadosGeracao = [];

// Utilizador atualmente apresentado no modal.
let utilizadorEmEdicao = null;

// Será preenchida futuramente através de uma chamada ao backend.
let ucsObterAll = [];

$(document).ready(function () {
    bloquearTabsProfessor();
    carregarUtilizadores();
    preencherTabela('#tabelaHorarioPessoal', []);
    preencherTabela('#tabelaHorarioCurso', []);
    preencherTabelaComparacao('#tabelaHorarioComparacao1', []);
    preencherTabelaComparacao('#tabelaHorarioComparacao2', []);
/*
    $('#editDiaSemana').change(carregarSalasDisponiveis);
    $('#editHoraInicio').change(carregarSalasDisponiveis);
    $('#editHoraFim').change(carregarSalasDisponiveis);
*/
    /*
     * Edição de um horário existente.
     */
    $(document).on('click', '.btnEditarHorario', function () {


        horarioEmEdicao = $(this).data('horario');
        origemTabela = $(this).data('origem-tabela');
        indiceHorarioEmEdicao = $(this).data('indice-horario');

        $('#resultadoValidacaoHP').empty();

        if (origemTabela === '#tabelaHorarioCurso') {
            $('#editProf').prop('disabled', false);
        } else {
            $('#editProf').prop('disabled', true);
        }

        $('#horarioId').val($(this).data('id'));
        $('#editDiaSemana').val($(this).data('dia'));
        $('#editHoraInicio').val($(this).data('inicio'));
        $('#editHoraFim').val($(this).data('fim'));

        $('#editSala').data(
            'salaAtualId',
            $(this).data('sala-id')
        );

        const salaProfId = $(this).data('professor-id')
        const professores= $(this).data('professores');
        const select = $('#editProf');
        select.empty();
        $.each(professores, function (index, prof) {
            select.append(
                $('<option>')
                    .val(prof.id)
                    .text(prof.nome)
                    .data('professor', prof)
            );
        });

        if (salaProfId) {
            select.val(salaProfId);
        }

        const pedido = {
            idHorario: $('#horarioId').val(),
            diaSemana: $('#editDiaSemana').val(),
            horaInicio: $('#editHoraInicio').val(),
            horaFim: $('#editHoraFim').val(),
            numeroAlunos: $(this).data('numero-alunos'),
            ucCaracteristicas: $(this).data('caracteristicas'),
        };

        carregarSalasDisponiveis(pedido, origemTabela);

        bootstrap.Modal.getOrCreateInstance(
            document.getElementById('editarHorarioModal')
        ).show();
    });

    $('#btnGuardarHorario').click(function () {
        submeterAlteracaoHorario();
    });

    /*
     * Seleção de utilizador.
     */
    $('#utilizadorSelect').change(function () {
        const idUtilizador = $(this).val();

        $('#btnDadosUtilizador').prop('disabled', true);
        $('#semestreSelectPessoal').prop('disabled', true);

        // Invalida pedidos anteriores do horário do curso.
        cancelarConsultaGeracao();

        $('#acoesHorarioCurso').addClass('d-none');
        $('#resultadoValidacao').empty();

        $('#btnGuardarNovoHorario').prop('disabled', true);
        $('#btnValidarHorario').prop('disabled', true);

        $('#anoSelect').prop('disabled', true);
        $('#anoSelect').val('');
        $('#semestreSelect').prop('disabled', true);
        $('#semestreSelect').val('');
        preencherTabela('#tabelaHorarioCurso', []);
        $('#btnValidarHorarioComparacao').prop('disabled', true);
        $('#btnAtivarVersao1').prop('disabled', true);
        $('#btnAtivarVersao2').prop('disabled', true);
        $('#resultadovalidacaoComparacao1').empty();
        $('#resultadovalidacaoComparacao2').empty();
        preencherTabelaComparacao('#tabelaHorarioComparacao1', []);
        preencherTabelaComparacao('#tabelaHorarioComparacao2', []);
        $('#anoSelectComparacao').prop('disabled', true);
        $('#anoSelectComparacao').val('');
        $('#semestreSelectComparacao').prop('disabled', true);
        $('#semestreSelectComparacao').val('');

        $('#versaoSelect1').prop('disabled', true);
        $('#versaoSelect1').val('');
        $('#versaoSelect2').prop('disabled', true);
        $('#versaoSelect2').val('');

        cursosCarregados = false;
        ucsCarregadas = false;

        if (!idUtilizador) {
            bloquearTabsProfessor();
            preencherTabela('#tabelaHorarioPessoal', []);
            return;
        }

        const utilizador = utilizadoresMap[idUtilizador];

        if (
            utilizador &&
            utilizador.tipo &&
            utilizador.tipo.toUpperCase() === 'PROFESSOR'
        ) {
            desbloquearTabsProfessor();
            $('#btnDadosUtilizador').prop('disabled', false);
        } else {
            bloquearTabsProfessor();
            $('#btnDadosUtilizador').prop('disabled', true);
        }

        const tabPessoal = document.getElementById('pessoal-tab');

        if (tabPessoal) {
            bootstrap.Tab.getOrCreateInstance(tabPessoal).show();
        }

        $('#resultado').text(
            'Utilizador selecionado: ' + idUtilizador
        );

        carregarHorarioPessoal(idUtilizador);
    });

    /*
     * Dados do utilizador.
     */
    $('#btnDadosUtilizador').click(function () {
        abrirDadosUtilizador();
    });

    $('#btnValidarHorarioComparacao').click(function () {
        validarHorarioComparacao();
    });
    $('#btnAtivarVersao1').click(function () {
        const idCurso = $('#cursoSelectComparacao').val();
        const versao1 = $('#versaoSelect1').val();
        const ano = $('#anoSelectComparacao').val();
        const semestre = $('#semestreSelectComparacao').val();
        ativarHorario(idCurso, ano, semestre, versao1);
    });
    $('#btnAtivarVersao2').click(function () {
        const idCurso = $('#cursoSelectComparacao').val();
        const versao2 = $('#versaoSelect2').val();
        const ano = $('#anoSelectComparacao').val();
        const semestre = $('#semestreSelectComparacao').val();
        ativarHorario(idCurso, ano, semestre, versao2);
    });

    $('#dadosNome').on('input', function () {
        if (!utilizadorEmEdicao) {
            return;
        }

        utilizadorEmEdicao.nome = $(this).val();

        $('#utilizadorSelect option:selected').text(
            utilizadorEmEdicao.nome
        );
    });

    $('#dadosEmail').on('input', function () {
        if (utilizadorEmEdicao) {
            utilizadorEmEdicao.email = $(this).val();
        }
    });

    $('#dadosNumero').on('input', function () {
        if (!utilizadorEmEdicao) {
            return;
        }

        const valor = $(this).val();

        if (valor === '') {
            utilizadorEmEdicao.numero = null;
            return;
        }

        const numero = Number(valor);

        if (Number.isInteger(numero)) {
            utilizadorEmEdicao.numero = numero;
        }
    });

    /*
     * Preferências booleanas.
     */
    $('#prefManha').change(function () {
        if (utilizadorEmEdicao) {
            obterOuCriarPreferencia().prefereManha = this.checked;
        }
    });

    $('#prefTarde').change(function () {
        if (utilizadorEmEdicao) {
            obterOuCriarPreferencia().prefereTarde = this.checked;
        }
    });

    $('#prefNoite').change(function () {
        if (utilizadorEmEdicao) {
            obterOuCriarPreferencia().prefereNoite = this.checked;
        }
    });

    $('#prefEvitarBuracos').change(function () {
        if (utilizadorEmEdicao) {
            obterOuCriarPreferencia().evitarBuracosHorario = this.checked;
        }
    });

    $('#prefConcentrarAulas').change(function () {
        if (utilizadorEmEdicao) {
            obterOuCriarPreferencia().concentrarAulas = this.checked;
        }
    });

    /*
     * Preferências numéricas.
     */
    $('#prefMaxHorasDia').on('input', function () {
        if (!utilizadorEmEdicao) {
            return;
        }

        const valor = $(this).val();
        const preferencia = obterOuCriarPreferencia();

        if (valor === '') {
            preferencia.maxHorasDia = null;
            return;
        }

        const numero = Number(valor);

        if (Number.isInteger(numero) && numero >= 0) {
            preferencia.maxHorasDia = numero;
        }
    });

    $('#prefMaxHorasConsecutivas').on('input', function () {
        if (!utilizadorEmEdicao) {
            return;
        }

        const valor = $(this).val();
        const preferencia = obterOuCriarPreferencia();

        if (valor === '') {
            preferencia.maxHorasConsecutivas = null;
            return;
        }

        const numero = Number(valor);

        if (Number.isInteger(numero) && numero >= 0) {
            preferencia.maxHorasConsecutivas = numero;
        }
    });

    /*
     * UCs do utilizador.
     */
    $('#btnAdicionarUC').click(function () {
        adicionarUC();
    });

    $('#tabelaDadosUCs').on('click', '.btnRemoverUC', function () {
        if (!utilizadorEmEdicao) {
            return;
        }

        const indice = Number($(this).attr('data-indice'));
        const ucs = obterUCsUtilizador(utilizadorEmEdicao);

        ucs.splice(indice, 1);

        preencherTabelaUCsUtilizador();
        preencherListaUCsDisponiveis();
    });

    /*
     * Disponibilidades do utilizador.
     */
    $('#btnAdicionarDisponibilidade').click(function () {
        adicionarDisponibilidade();
    });

    $('#tabelaDadosDisponibilidades').on(
        'click',
        '.btnRemoverDisponibilidade',
        function () {
            if (!utilizadorEmEdicao) {
                return;
            }

            const indice = Number($(this).attr('data-indice'));

            utilizadorEmEdicao.disponibilidades.splice(indice, 1);

            preencherTabelaDisponibilidades();
        }
    );


    $('#formDadosUtilizador').on('submit', function (event) {
        event.preventDefault();
        submeterDadosUtilizador();
    });

    /*
     * Separadores.
     */
    $('#pessoal-tab').on('shown.bs.tab', function () {
        const idUtilizador = $('#utilizadorSelect').val();
        $('#semestreSelectPessoal').val('');

        if (idUtilizador) {
            carregarHorarioPessoal(idUtilizador);
        }
    });

    $('#curso-tab').on('hidden.bs.tab', function () {
        cancelarConsultaGeracao();
    });

    $('#curso-tab').on('shown.bs.tab', function () {

        const idUtilizador = $('#utilizadorSelect').val();
        $('#acoesHorarioCurso').addClass('d-none');
        $('#resultadoValidacao').empty();

        $('#btnGuardarNovoHorario').prop('disabled', true);
        $('#btnValidarHorario').prop('disabled', true);

        $('#cursoSelect').val('');
        $('#anoSelect').prop('disabled', true);
        $('#anoSelect').val('');
        $('#semestreSelect').prop('disabled', true);
        $('#semestreSelect').val('');
        preencherTabela('#tabelaHorarioCurso', []);

        if (idUtilizador && !cursosCarregados) {
            carregarCursos(idUtilizador);
        }
    });

    $('#comparacao-tab').on('shown.bs.tab', function () {
        pedidoComparacao++;
        $('#comparacaoMetricas').addClass('d-none');
        $('#btnValidarHorarioComparacao').text('Validar');

        const idUtilizador = $('#utilizadorSelect').val();

        $('#cursoSelect').val('');
        $('#btnValidarHorarioComparacao').prop('disabled', true);
        $('#btnAtivarVersao1').prop('disabled', true);
        $('#btnAtivarVersao2').prop('disabled', true);
        $('#resultadovalidacaoComparacao1').empty();
        $('#resultadovalidacaoComparacao2').empty();
        preencherTabelaComparacao('#tabelaHorarioComparacao1', []);
        preencherTabelaComparacao('#tabelaHorarioComparacao2', []);
        $('#cursoSelectComparacao').val('');
        $('#anoSelectComparacao').prop('disabled', true);
        $('#anoSelectComparacao').val('');
        $('#semestreSelectComparacao').prop('disabled', true);
        $('#semestreSelectComparacao').val('');

        $('#versaoSelect1').prop('disabled', true);
        $('#versaoSelect1').val('');
        $('#versaoSelect2').prop('disabled', true);
        $('#versaoSelect2').val('');

        if (idUtilizador && !cursosCarregados) {
            carregarCursos(idUtilizador);
        }
    });

    /*
     * Horário do curso.
     */
    $('#cursoSelect').change(function () {
        cancelarConsultaGeracao();
        const idCurso = $(this).val();
        preencherTabela('#tabelaHorarioCurso', []);

        $('#acoesHorarioCurso').addClass('d-none');
        $('#btnGuardarNovoHorario').prop('disabled', true);
        $('#btnValidarHorario').prop('disabled', true);
        $('#resultadoValidacao').empty();
        $('#anoSelect').prop('disabled', true);
        $('#anoSelect').val('');
        $('#semestreSelect').prop('disabled', true);
        $('#semestreSelect').val('');

        if (idCurso) {
            $('#anoSelect').prop('disabled', false);
        }

    });
    $('#anoSelect').change(function () {
        cancelarConsultaGeracao();
        const ano = $(this).val();
        preencherTabela('#tabelaHorarioCurso', []);

        $('#acoesHorarioCurso').addClass('d-none');
        $('#btnGuardarNovoHorario').prop('disabled', true);
        $('#btnValidarHorario').prop('disabled', true);
        $('#resultadoValidacao').empty();
        $('#semestreSelect').prop('disabled', true);
        $('#semestreSelect').val('');

        if (ano) {
            $('#semestreSelect').prop('disabled', false);
        }
    });
    $('#semestreSelect').change(function () {
        const idCurso = $('#cursoSelect').val();
        const ano = $('#anoSelect').val();
        const semestre = $(this).val();

        cancelarConsultaGeracao();

        $('#acoesHorarioCurso').addClass('d-none');
        $('#btnGuardarNovoHorario').prop('disabled', true);
        $('#btnValidarHorario').prop('disabled', true);
        $('#resultadoValidacao').empty();

        preencherTabela('#tabelaHorarioCurso', []);
        if(semestre){
            carregarHorarioCurso(idCurso, semestre, ano);
        }


    });

    $('#cursoSelectComparacao, #anoSelectComparacao, #semestreSelectComparacao, #versaoSelect1, #versaoSelect2').change(function () {
        pedidoComparacao++;
        $('#comparacaoMetricas').addClass('d-none');
        $('#btnValidarHorarioComparacao').text('Validar');
    });

    $('#cursoSelectComparacao').change(function () {

        $('#btnValidarHorarioComparacao').prop('disabled', true);
        $('#btnAtivarVersao1').prop('disabled', true);
        $('#btnAtivarVersao2').prop('disabled', true);
        $('#resultadovalidacaoComparacao1').empty();
        $('#resultadovalidacaoComparacao2').empty();
        preencherTabelaComparacao('#tabelaHorarioComparacao1', []);
        preencherTabelaComparacao('#tabelaHorarioComparacao2', []);
        $('#anoSelectComparacao').prop('disabled', true);
        $('#anoSelectComparacao').val('');
        $('#semestreSelectComparacao').prop('disabled', true);
        $('#semestreSelectComparacao').val('');

        $('#versaoSelect1').prop('disabled', true);
        $('#versaoSelect1').val('');
        $('#versaoSelect2').prop('disabled', true);
        $('#versaoSelect2').val('');

        const idCurso = $(this).val();
        if (idCurso) {
            $('#anoSelectComparacao').prop('disabled', false);

        }

    });

    $('#anoSelectComparacao').change(function () {
        const ano = $(this).val();
        $('#btnValidarHorarioComparacao').prop('disabled', true);
        $('#btnAtivarVersao1').prop('disabled', true);
        $('#btnAtivarVersao2').prop('disabled', true);
        $('#resultadovalidacaoComparacao1').empty();
        $('#resultadovalidacaoComparacao2').empty();
        preencherTabelaComparacao('#tabelaHorarioComparacao1', []);
        preencherTabelaComparacao('#tabelaHorarioComparacao2', []);
        $('#semestreSelectComparacao').prop('disabled', true);
        $('#semestreSelectComparacao').val('');
        $('#versaoSelect1').prop('disabled', true);
        $('#versaoSelect1').val('');
        $('#versaoSelect2').prop('disabled', true);
        $('#versaoSelect2').val('');


        if (ano) {
            $('#semestreSelectComparacao').prop('disabled', false);
        }
    });

    $('#semestreSelectComparacao').change(function () {
        const idCurso = $('#cursoSelectComparacao').val();
        const ano = $('#anoSelectComparacao').val();
        const semestre = $(this).val();

        $('#btnValidarHorarioComparacao').prop('disabled', true);
        $('#btnAtivarVersao1').prop('disabled', true);
        $('#btnAtivarVersao2').prop('disabled', true);
        $('#resultadovalidacaoComparacao1').empty();
        $('#resultadovalidacaoComparacao2').empty();
        preencherTabelaComparacao('#tabelaHorarioComparacao1', []);
        preencherTabelaComparacao('#tabelaHorarioComparacao2', []);
        $('#versaoSelect1').prop('disabled', true);
        $('#versaoSelect1').val('');
        $('#versaoSelect2').prop('disabled', true);
        $('#versaoSelect2').val('');


        if(semestre){
            carregarVersoes(idCurso, ano, semestre);
        }

    });

    $('#versaoSelect1').change(function () {
        const idCurso = $('#cursoSelectComparacao').val();
        const versao1 = $('#versaoSelect1').val();
        const versao2 = $('#versaoSelect2').val();
        const ano = $('#anoSelectComparacao').val();
        const semestre = $('#semestreSelectComparacao').val();

        $('#btnValidarHorarioComparacao').prop('disabled', true);
        $('#btnAtivarVersao1').prop('disabled', true);
        $('#btnAtivarVersao2').prop('disabled', true);
        $('#resultadovalidacaoComparacao1').empty();
        $('#resultadovalidacaoComparacao2').empty();
        preencherTabelaComparacao('#tabelaHorarioComparacao1', []);
        preencherTabelaComparacao('#tabelaHorarioComparacao2', []);

        if (versao1 && versao2) {
            carregarVerHorarioCurso(idCurso, semestre, ano, versao1, versao2);
        }
    });

    $('#versaoSelect2').change(function () {
        const idCurso = $('#cursoSelectComparacao').val();
        const versao1 = $('#versaoSelect1').val();
        const versao2 = $('#versaoSelect2').val();
        const ano = $('#anoSelectComparacao').val();
        const semestre = $('#semestreSelectComparacao').val();

        $('#btnValidarHorarioComparacao').prop('disabled', true);
        $('#btnAtivarVersao1').prop('disabled', true);
        $('#btnAtivarVersao2').prop('disabled', true);
        $('#resultadovalidacaoComparacao1').empty();
        $('#resultadovalidacaoComparacao2').empty();
        preencherTabelaComparacao('#tabelaHorarioComparacao1', []);
        preencherTabelaComparacao('#tabelaHorarioComparacao2', []);

        if (idCurso && versao1 && versao2) {
            carregarVerHorarioCurso(idCurso, semestre, ano, versao1, versao2);
        }
    });



    $('#semestreSelectPessoal').change(function () {
        carregarHorario();

    });

    $('#btnGerarHorario').click(function () {
        const idCurso = $('#cursoSelect').val();
        const semestre = $('#semestreSelect').val();
        const ano = $('#anoSelect').val();

        if (idCurso && semestre && ano) {
            carregarHorarioCurso(idCurso, semestre, ano, true);
        }
    });

    $('#btnValidarHorario').click(function () {
        validarHorarioCurso('/consulta/Validarhorario');
    });

    $('#btnGuardarNovoHorario').click(function () {
        validarHorarioCurso('/consulta/gravarHorarios');
    });

});




/*
 * Carregamento dos utilizadores.
 */
function carregarUtilizadores() {
    $.ajax({
        url: '/consulta/utilizadores',
        type: 'GET',
        dataType: 'json',

        success: function (utilizadores) {
            const select = $('#utilizadorSelect');

            select.empty();

            select.append(
                $('<option>')
                    .val('')
                    .text('Selecione um utilizador')
            );

            $.each(utilizadores, function (index, utilizador) {
                utilizadoresMap[utilizador.id] = utilizador;

                select.append(
                    $('<option>')
                        .val(utilizador.id)
                        .text(utilizador.nome)
                );
            });
        },

        error: function () {
            alert('Erro ao carregar utilizadores.');
        }
    });
}

/*
 * Horário pessoal.
 */
function carregarHorarioPessoal(idUtilizador) {
    $.ajax({
        url: '/consulta/horarios/' + idUtilizador,
        type: 'GET',
        dataType: 'json',

        success: function (horarios) {
            if ($('#utilizadorSelect').val() !== String(idUtilizador)) {
                return;
            }

            preencherTabela('#tabelaHorarioPessoal', horarios);

            $('#semestreSelectPessoal').prop('disabled', false);
        },

        error: function () {
            alert('Erro ao carregar horário pessoal.');
        }
    });
}

/*
 * Horário pessoal.
 */
function carregarHorarioPessoalPorSemestre(idUtilizador, semestre) {

    const pedido = {
        idUtilizador: idUtilizador,
        semestre: semestre
    };

    $.ajax({
        url: '/consulta/horariosSemestre',
        type: 'POST',
        contentType: 'application/json',
        dataType: 'json',
        data: JSON.stringify(pedido),

        success: function (horarios) {
            if ($('#utilizadorSelect').val() !== String(idUtilizador)) {
                return;
            }

            preencherTabela('#tabelaHorarioPessoal', horarios);

            $('#semestreSelectPessoal').prop('disabled', false);
        },

        error: function () {
            alert('Erro ao carregar horário pessoal.');
        }
    });
}

/*
 * Cursos do utilizador.
 */
function carregarCursos(idUtilizador) {
    $.ajax({
        url: '/consulta/cursos/' + idUtilizador,
        type: 'GET',
        dataType: 'json',

        success: function (cursos) {

            const select = $('#cursoSelect');
            const select2 = $('#cursoSelectComparacao');

            select.empty();

            select.append(
                $('<option>')
                    .val('')
                    .text('Selecione um curso')
            );

            select2.empty();

            select2.append(
                $('<option>')
                    .val('')
                    .text('Selecione um curso')
            );

            $.each(cursos, function (index, curso) {
                select.append(
                    $('<option>')
                        .val(curso.id)
                        .text(curso.descricao)
                );
                select2.append(
                    $('<option>')
                        .val(curso.id)
                        .text(curso.descricao)
                );
            });

            cursosCarregados = true;
        },

        error: function () {
            alert('Erro ao carregar cursos.');
        }
    });
}

/*
 * versões do horario.
 */
function carregarVersoes(idCurso, ano, semestre) {

    const pedido = {
        idCurso: idCurso,
        semestre: semestre,
        anoCurricular: ano
    };

    $.ajax({
        url: '/consulta/versoes',
        type: 'POST',
        contentType: 'application/json',
        dataType: 'json',
        data: JSON.stringify(pedido),

        success: function (versoes) {
            if ($('#cursoSelectComparacao').val() !== String(idCurso) ||
                $('#anoSelectComparacao').val() !== String(ano) ||
                $('#semestreSelectComparacao').val() !== String(semestre)) {
                return;
            }

            const select = $('#versaoSelect1');
            const select2 = $('#versaoSelect2');

            select.empty();
            select.prop('disabled', false);

            select.append(
                $('<option>')
                    .val('')
                    .text('Selecione uma versão')
            );

            select2.empty();
            select2.prop('disabled', false);
            select2.append(
                $('<option>')
                    .val('')
                    .text('Selecione uma versão')
            );

            $.each(versoes, function (index, versao) {
                select.append(
                    $('<option>')
                        .val(versao)
                        .text(versao)
                );
                select2.append(
                    $('<option>')
                        .val(versao)
                        .text(versao)
                );
            });

        },

        error: function () {
            alert('Erro ao carregar cursos.');
        }
    });
}


/*
 * Consulta ou geração de horários do curso.
 */
function desbloquearControlosGeracao() {
    controlosBloqueadosGeracao.forEach(function (controlo) {
        $(controlo.elemento).prop('disabled', controlo.desativado);
    });
    controlosBloqueadosGeracao = [];
}

function cancelarConsultaGeracao() {
    pedidoHorarioCurso++;
    clearTimeout(temporizadorGeracao);
    temporizadorGeracao = null;
    if (pedidoGeracao) {
        pedidoGeracao.abort();
        pedidoGeracao = null;
    }
    desbloquearControlosGeracao();
    $('#loadingHorario').addClass('d-none');
    $('#tabelaHorarioCurso .btnEditarHorario').prop('disabled', false);
}

function carregarHorarioCurso(idCurso, semestre, ano, gerarNovo = false) {
    cancelarConsultaGeracao();
    const pedidoAtual = pedidoHorarioCurso;
    const utilizador = $('#utilizadorSelect').val();
    const pedido = { idCurso: idCurso, semestre: semestre, anoCurricular: ano };
    const guardarEstavaAtivo = !$('#btnGuardarNovoHorario').prop('disabled');
    let falhasConsulta = 0;

    function pedidoValido() {
        return pedidoAtual === pedidoHorarioCurso &&
            $('#utilizadorSelect').val() === utilizador &&
            $('#cursoSelect').val() === String(idCurso) &&
            $('#anoSelect').val() === String(ano) &&
            $('#semestreSelect').val() === String(semestre);
    }

    function terminar(mensagem) {
        if (!pedidoValido()) {
            return;
        }
        clearTimeout(temporizadorGeracao);
        temporizadorGeracao = null;
        pedidoGeracao = null;
        desbloquearControlosGeracao();
        $('#loadingHorario').addClass('d-none');
        $('#acoesHorarioCurso').removeClass('d-none');
        $('#btnGerarHorario').prop('disabled', false);
        $('#btnValidarHorario').prop('disabled', !horarios || horarios.length === 0);
        $('#tabelaHorarioCurso .btnEditarHorario').prop('disabled', false);
        if (mensagem) {
            $('#btnGuardarNovoHorario').prop('disabled', !guardarEstavaAtivo);
            $('#resultadoValidacao').empty().append(
                $('<div>').addClass('alert alert-danger').text(mensagem)
            );
        }
    }

    function apresentarResultado(resultado) {
        if (!pedidoValido()) {
            return;
        }
        if (!Array.isArray(resultado)) {
            terminar('A resposta não contém uma lista de horários.');
            return;
        }
        preencherTabela('#tabelaHorarioCurso', resultado);
        terminar();
        if (gerarNovo && resultado.length > 0) {
            $('#btnGuardarNovoHorario').prop('disabled', false);
            validarHorarioCurso('/consulta/Validarhorario');
        } else if (gerarNovo) {
            $('#resultadoValidacao').append(
                $('<div>').addClass('alert alert-warning').text('Não foi gerado nenhum horário.')
            );
        }
    }

    function consultarGeracao(id, resultado) {
        if (!pedidoValido()) {
            return;
        }
        pedidoGeracao = $.ajax({
            url: '/consulta/geracoes/' + encodeURIComponent(id) + (resultado ? '/resultado' : ''),
            type: 'GET',
            dataType: 'json',
            cache: false,
            timeout: 15000,
            success: function (resposta) {
                if (!pedidoValido()) {
                    return;
                }
                falhasConsulta = 0;
                if (resultado) {
                    apresentarResultado(resposta);
                } else if (resposta.estado === 'CONCLUIDO') {
                    consultarGeracao(id, true);
                } else if (resposta.estado === 'PENDENTE' || resposta.estado === 'EM_EXECUCAO') {
                    temporizadorGeracao = setTimeout(function () { consultarGeracao(id, false); }, 3000);
                } else if (resposta.estado === 'FALHOU') {
                    terminar('Não foi possível gerar o horário. Consulte os registos do servidor.');
                } else {
                    terminar('O servidor devolveu um estado de geração desconhecido.');
                }
            },
            error: function (resposta, estado) {
                if (!pedidoValido() || estado === 'abort') {
                    return;
                }
                if ((resposta.status === 0 || resposta.status >= 500) && ++falhasConsulta <= 3) {
                    temporizadorGeracao = setTimeout(function () { consultarGeracao(id, resultado); }, 3000);
                } else {
                    terminar(resposta.status === 404
                        ? 'A geração não foi encontrada ou expirou.'
                        : 'Não foi possível consultar a geração do horário.');
                }
            }
        });
    }

    let controlos = $('#btnDadosUtilizador');
    if (gerarNovo) {
        controlos = controlos.add('#utilizadorSelect, #horarioTabs button, #cursoSelect, #anoSelect, #semestreSelect, .btnEditarHorario');
    }
    controlos.each(function () {
        controlosBloqueadosGeracao.push({ elemento: this, desativado: $(this).prop('disabled') });
        $(this).prop('disabled', true);
    });
    $('#btnGerarHorario, #btnGuardarNovoHorario, #btnValidarHorario').prop('disabled', true);
    $('#tabelaHorarioCurso .btnEditarHorario').prop('disabled', true);
    $('#resultadoValidacao').empty();
    if (gerarNovo) {
        $('#loadingHorario').removeClass('d-none');
    }
    pedidoGeracao = $.ajax({
        url: gerarNovo ? '/consulta/geracoes' : '/consulta/horariosCurso',
        type: 'POST',
        contentType: 'application/json',
        dataType: 'json',
        timeout: 15000,
        data: JSON.stringify(pedido),
        success: function (resposta) {
            if (!pedidoValido()) {
                return;
            }
            if (!gerarNovo) {
                apresentarResultado(resposta);
            } else if (resposta && resposta.id) {
                consultarGeracao(resposta.id, false);
            } else {
                terminar('O servidor não devolveu o identificador da geração.');
            }
        },
        error: function (resposta, estado) {
            if (!pedidoValido() || estado === 'abort') {
                return;
            }
            if (gerarNovo && resposta.status === 503) {
                terminar('Existem demasiadas gerações em curso. Tente novamente mais tarde.');
            } else if (gerarNovo && resposta.status === 0) {
                terminar('Não foi possível confirmar o início da geração. Verifique a ligação antes de tentar novamente.');
            } else {
                terminar(gerarNovo ? 'Erro ao iniciar a geração do horário.' : 'Erro ao carregar os horários do curso.');
            }
        }
    });
}

/*
 * Preenchimento das tabelas de horários.
 */
function preencherTabela(idTabela, horariosnovo) {

    if (idTabela === '#tabelaHorarioCurso') {
        horarios = horariosnovo;
    }


    const tbody = $(idTabela + ' tbody');

    tbody.empty();

    if (!horariosnovo || horariosnovo.length === 0) {
        tbody.append(
            $('<tr>').append(
                $('<td>')
                    .attr('colspan', 7)
                    .addClass('text-center')
                    .text('Sem horários')
            )
        );

        return;
    }

    $.each(horariosnovo, function (index, horario) {
        const linha = $('<tr>');

        linha.append(
            $('<td>').text(horario.turma.unidadeCurricular.nome)
        );

        linha.append($('<td>').text(horario.diaSemana));
        linha.append($('<td>').text(horario.horaInicio));
        linha.append($('<td>').text(horario.horaFim));
        linha.append($('<td>').text(horario.sala.codigo));
        linha.append($('<td>').text(horario.professor.nome));

        const colunaAcoes = $('<td>');

        // Um horário gerado e ainda não guardado pode não ter ID.

            const idUtilizador = $('#utilizadorSelect').val();
            const utilizador = utilizadoresMap[idUtilizador];

            const ehProfessor =
                utilizador &&
                utilizador.tipo &&
                utilizador.tipo.toUpperCase() === 'PROFESSOR';

            // No horário pessoal, apenas o professor pode editar.
            let podeEditar =
                idTabela !== '#tabelaHorarioPessoal' || ehProfessor;

            podeEditar = podeEditar && idTabela !== '#tabelaHorarioComparacao2' && idTabela !== '#tabelaHorarioComparacao1';

            const botaoEditar = $('<button>')
                .attr('type', 'button')
                .addClass('btn btn-sm btn-primary btnEditarHorario')
                .text('Editar')
                .prop('disabled', !podeEditar)
                .data('id', horario.id)
                .data('dia', horario.diaSemana)
                .data('inicio', horario.horaInicio)
                .data('fim', horario.horaFim)
                .data('sala-id', horario.sala.id)
                .data('numero-alunos', horario.turma.numeroAlunos)
                .data('caracteristicas', horario.turma.unidadeCurricular.caracteristicas)
                .data('professor-id', horario.professor.id)
                .data('professores', horario.turma.unidadeCurricular.professores)
                .data('origem-tabela', idTabela)
                .data('horario', horario)
                .data('indice-horario', index);

            colunaAcoes.append(botaoEditar);


        linha.append(colunaAcoes);
        tbody.append(linha);
    });
}

function preencherTabelaComparacao(idTabela, horariosnovo) {
    if(idTabela === '#tabelaHorarioComparacao1'){
        horariosComparacao1 = horariosnovo;
    } else{
        horarios2 = horariosnovo
    }



    const tbody = $(idTabela + ' tbody');

    tbody.empty();

    if (!horariosnovo || horariosnovo.length === 0) {
        tbody.append(
            $('<tr>').append(
                $('<td>')
                    .attr('colspan', 6)
                    .addClass('text-center')
                    .text('Sem horários')
            )
        );

        return;
    }

    $.each(horariosnovo, function (index, horario) {
        const linha = $('<tr>');

        linha.append(
            $('<td>').text(horario.turma.unidadeCurricular.nome)
        );

        linha.append($('<td>').text(horario.diaSemana));
        linha.append($('<td>').text(horario.horaInicio));
        linha.append($('<td>').text(horario.horaFim));
        linha.append($('<td>').text(horario.sala.codigo));
        linha.append($('<td>').text(horario.professor.nome));


        tbody.append(linha);
    });
}

/*
 * Validação do horário do curso.
 */
function validarHorarioCurso(url) {
    if (!horarios || horarios.length === 0) {
        alert('Não existem horários para validar.');
        return;
    }

    const idCurso = $('#cursoSelect').val();
    const horariosEnviados = horarios;

    const guardarEstavaAtivo =
        !$('#btnGuardarNovoHorario').prop('disabled');

    $('#resultadoValidacao').empty();

    $('#btnValidarHorario')
        .prop('disabled', true)
        .text('A validar...');

    $('#btnGerarHorario').prop('disabled', true);
    $('#btnGuardarNovoHorario').prop('disabled', true);
    $('#cursoSelect').prop('disabled', true);
    $('#utilizadorSelect').prop('disabled', true);

    $.ajax({
        url: url,
        type: 'POST',
        contentType: 'application/json',
        dataType: 'json',
        data: JSON.stringify(horariosEnviados),

        success: function (validacao) {
            if (
                $('#cursoSelect').val() !== idCurso ||
                horarios !== horariosEnviados
            ) {
                return;
            }
            const resultado = $('#resultadoValidacao');
            apresentarResultadoValidacao(validacao, url, resultado);
        },

        error: function () {
            if (
                $('#cursoSelect').val() !== idCurso ||
                horarios !== horariosEnviados
            ) {
                return;
            }

            $('#resultadoValidacao').append(
                $('<div>')
                    .addClass('alert alert-danger')
                    .text('Ocorreu um erro ao validar o horário.')
            );
        },

        complete: function () {
            $('#cursoSelect').prop('disabled', false);
            $('#utilizadorSelect').prop('disabled', false);

            $('#btnValidarHorario').text('Validar');

            if (
                $('#cursoSelect').val() === idCurso &&
                horarios === horariosEnviados
            ) {
                $('#btnValidarHorario').prop('disabled', false);
                $('#btnGerarHorario').prop('disabled', false);

                $('#btnGuardarNovoHorario')
                    .prop('disabled', !guardarEstavaAtivo);
            }
        }
    });
}

function apresentarResultadoValidacao(validacao, url, resultado) {


    resultado.empty();

    const restritas = validacao.validacoesRestritas;

    const preferencias = validacao.penalizacaoPreferencias;

    if(url === '/consulta/gravarHorarios'){
        if(restritas.length > 0 || preferencias.length > 0){
            resultado.append(
                $('<div>')
                    .addClass('alert alert-warning')
                    .text('Horários guardados com violações as regras')
            );
        } else {
            resultado.append(
                $('<div>')
                    .addClass('alert alert-success')
                    .text('Horários guardados com sucesso')
            );
        }


    }

    if (restritas.length > 0) {

        adicionarListaValidacao(
            resultado,
            'alert-danger',
            'Violações das regras obrigatórias:',
            restritas
        );
    }
    else{
        adicionarListaValidacao(
            resultado,
            'alert-success',
            'Regras obrigatórias validadas com sucesso',
            restritas
        );
    }


    if (preferencias.length > 0) {
        adicionarListaValidacao(
            resultado,
            'alert-warning',
            'Avisos sobre preferências:',
            preferencias
        );
    }
    else {
        adicionarListaValidacao(
            resultado,
            'alert-success',
            'Preferências validadas com sucesso',
            preferencias
        );
    }
}

function adicionarListaValidacao(destino, classe, titulo, mensagens) {
    const caixa = $('<div>').addClass('alert ' + classe);
    const lista = $('<ul>').addClass('mb-0');

    caixa.append($('<strong>').text(titulo));

    mensagens.forEach(function (mensagem) {
        lista.append($('<li>').text(mensagem));
    });

    caixa.append(lista);
    destino.append(caixa);
}

/*
 * Ativação e bloqueio dos separadores de professor.
 */
function bloquearTabsProfessor() {
    $('#curso-tab').addClass('disabled');
    $('#comparacao-tab').addClass('disabled');

    $('#curso-tab')
        .attr('aria-disabled', 'true')
        .css('pointer-events', 'none');

    $('#comparacao-tab')
        .attr('aria-disabled', 'true')
        .css('pointer-events', 'none');
}

function desbloquearTabsProfessor() {
    $('#curso-tab').removeClass('disabled');
    $('#comparacao-tab').removeClass('disabled');

    $('#curso-tab')
        .removeAttr('aria-disabled')
        .css('pointer-events', '');

    $('#comparacao-tab')
        .removeAttr('aria-disabled')
        .css('pointer-events', '');
}

/*
 * Atualização de um horário existente.
 */
function submeterAlteracaoHorario() {

    const salaSelecionada = $('#editSala option:selected').data('sala');
    const professorSelecionado = $('#editProf option:selected').data('professor');

    const [h1, m1] = horarioEmEdicao.horaInicio.split(':').map(Number);
    const [h2, m2] = horarioEmEdicao.horaFim.split(':').map(Number);

    const duracaoMinutos = (h2 * 60 + m2) - (h1 * 60 + m1);

    const [novoH, novoM] = $('#editHoraInicio').val().split(':').map(Number);

    const fimEmMinutos = (novoH * 60 + novoM) + duracaoMinutos;

    const novaHoraFim =
        String(Math.floor(fimEmMinutos / 60)).padStart(2, '0') +
        ':' +
        String(fimEmMinutos % 60).padStart(2, '0');

    const horario = {
        ...horarioEmEdicao,
        diaSemana: $('#editDiaSemana').val(),
        horaInicio: $('#editHoraInicio').val(),
        horaFim: novaHoraFim,
        sala: salaSelecionada,
        professor: professorSelecionado
    };

    if (origemTabela === '#tabelaHorarioCurso') {
        horarios = horarios.map(function (item, indice) {
            return indice === indiceHorarioEmEdicao ? horario : item;
        });
        preencherTabela('#tabelaHorarioCurso', horarios);

        // A validação anterior já não corresponde à lista alterada.
        $('#resultadoValidacao').empty();
        $('#btnValidarHorario').prop('disabled', horarios.length === 0);

        horarioEmEdicao = null;
        indiceHorarioEmEdicao = null;

        bootstrap.Modal.getInstance(
            document.getElementById('editarHorarioModal')).hide();

        $('#btnGuardarNovoHorario').prop('disabled', false);

        return;
    } else{
        $.ajax({
            url: '/consulta/alterarHorario',
            type: 'POST',
            contentType: 'application/json',
            data: JSON.stringify(horario),

            success: function (validacao) {

                const restritas = validacao?.validacoesRestritas;
                const preferencias = validacao?.penalizacaoPreferencias;
                const resultado = $('#resultadoValidacaoHP');
                resultado.empty();
                if (restritas?.length > 0) {
                    adicionarListaValidacao(
                        resultado,
                        'alert-danger',
                        'Violações das regras obrigatórias:',
                        restritas
                    );
                    if (preferencias?.length > 0) {
                        adicionarListaValidacao(resultado, 'alert-warning', 'Avisos sobre preferências:', preferencias);
                    }
                } else {
                    bootstrap.Modal.getInstance(
                        document.getElementById('editarHorarioModal')
                    ).hide();
                    carregarHorario();
                    const destino = $('#resultadoValidacaoHP').empty();
                    destino.append($('<div>').addClass('alert alert-success').text('Horário atualizado com sucesso.'));
                    if (preferencias?.length > 0) {
                        adicionarListaValidacao(destino, 'alert-warning', 'Avisos sobre preferências:', preferencias);
                    }
                }


            },

            error: function () {
                alert('Erro ao atualizar horário.');
            }
        });
    }

}

/*
 * Salas disponíveis para editar um horário.
 */
function carregarSalasDisponiveis(pedido, origemTabela) {
    let url= '/consulta/salas-disponiveis';
    if (origemTabela === '#tabelaHorarioCurso') {
        url = '/consulta/salas'
    }


    $.ajax({
        url: url,
        type: 'POST',
        contentType: 'application/json',
        data: JSON.stringify(pedido),

        success: function (salas) {
            const select = $('#editSala');
            const salaAtualId = select.data('salaAtualId');

            select.empty();

            $.each(salas, function (index, sala) {
                select.append(
                    $('<option>')
                        .val(sala.id)
                        .text(sala.codigo)
                        .data('sala', sala)
                );
            });

            if (salaAtualId) {
                select.val(salaAtualId);
            }
        },

        error: function () {
            alert('Erro ao carregar salas disponíveis.');
        }
    });
}

/*
 * Obtém a lista de UCs do utilizador, preservando o nome
 * da propriedade recebido no JSON.
 */
function obterUCsUtilizador(utilizador) {
    if (Array.isArray(utilizador.ucs)) {
        return utilizador.ucs;
    }

    if (Array.isArray(utilizador.UCs)) {
        return utilizador.UCs;
    }

    if (Array.isArray(utilizador.uCs)) {
        return utilizador.uCs;
    }

    if ('UCs' in utilizador) {
        utilizador.UCs = [];
        return utilizador.UCs;
    }

    if ('uCs' in utilizador) {
        utilizador.uCs = [];
        return utilizador.uCs;
    }

    utilizador.ucs = [];

    return utilizador.ucs;
}

/*
 * Cria a preferência apenas se o utilizador alterar
 * algum campo e ainda não existir uma preferência.
 */
function obterOuCriarPreferencia() {
    if (!utilizadorEmEdicao.preferencia) {
        utilizadorEmEdicao.preferencia = {
            id: null,
            prefereManha: null,
            prefereTarde: null,
            prefereNoite: null,
            maxHorasDia: null,
            maxHorasConsecutivas: null,
            evitarBuracosHorario: null,
            concentrarAulas: null
        };
    }

    return utilizadorEmEdicao.preferencia;
}

/*
 * Abre o modal com os dados do utilizador selecionado.
 */
function abrirDadosUtilizador() {
    const idUtilizador = $('#utilizadorSelect').val();

    utilizadorEmEdicao = utilizadoresMap[idUtilizador];

    if (!utilizadorEmEdicao) {
        alert('Selecione um utilizador.');
        return;
    }

    if (!Array.isArray(utilizadorEmEdicao.disponibilidades)) {
        utilizadorEmEdicao.disponibilidades = [];
    }

    const preferencia = utilizadorEmEdicao.preferencia || {};

    $('#dadosNome').val(utilizadorEmEdicao.nome || '');
    $('#dadosEmail').val(utilizadorEmEdicao.email || '');
    $('#dadosNumero').val(utilizadorEmEdicao.numero ?? '');

    $('#prefManha').prop(
        'checked',
        preferencia.prefereManha === true
    );

    $('#prefTarde').prop(
        'checked',
        preferencia.prefereTarde === true
    );

    $('#prefNoite').prop(
        'checked',
        preferencia.prefereNoite === true
    );

    $('#prefEvitarBuracos').prop(
        'checked',
        preferencia.evitarBuracosHorario === true
    );

    $('#prefConcentrarAulas').prop(
        'checked',
        preferencia.concentrarAulas === true
    );

    $('#prefMaxHorasDia').val(
        preferencia.maxHorasDia ?? ''
    );

    $('#prefMaxHorasConsecutivas').val(
        preferencia.maxHorasConsecutivas ?? ''
    );

    $('#novoDiaDisponibilidade').val('');
    $('#novoInicioDisponibilidade').val('');
    $('#novoFimDisponibilidade').val('');
    $('#mensagemDadosUtilizador').empty();

    preencherTabelaUCsUtilizador();
    carregarTodasUCs()
    preencherListaUCsDisponiveis();
    preencherTabelaDisponibilidades();

    bootstrap.Modal.getOrCreateInstance(
        document.getElementById('dadosUtilizadorModal')
    ).show();
}

/*
 * Tabela das UCs atribuídas ao utilizador.
 */
function preencherTabelaUCsUtilizador() {
    const tbody = $('#tabelaDadosUCs tbody');
    const ucs = obterUCsUtilizador(utilizadorEmEdicao);

    tbody.empty();

    if (ucs.length === 0) {
        tbody.append(
            $('<tr>').append(
                $('<td>')
                    .attr('colspan', 3)
                    .addClass('text-center')
                    .text('Sem unidades curriculares.')
            )
        );

        return;
    }

    ucs.forEach(function (uc, indice) {
        const nomeCurso = uc.curso
            ? (uc.curso.descricao || uc.curso.nome || '')
            : '';

        const botaoRemover = $('<button>')
            .attr('type', 'button')
            .attr('data-indice', indice)
            .addClass('btn btn-sm btn-outline-danger btnRemoverUC')
            .text('Remover');

        tbody.append(
            $('<tr>')
                .append($('<td>').text(uc.nome || ''))
                .append($('<td>').text(nomeCurso))
                .append($('<td>').append(botaoRemover))
        );
    });
}

/*
 * Preenche a dropdown com as UCs existentes em ucsObterAll,
 * excluindo as que já estão atribuídas ao utilizador.
 */
function preencherListaUCsDisponiveis() {
    const select = $('#novaUCDados');
    const ucsUtilizador = obterUCsUtilizador(utilizadorEmEdicao);

    const idsAdicionados = new Set(
        ucsUtilizador.map(uc => String(uc.id))
    );

    select.empty();

    select.append(
        $('<option>')
            .val('')
            .text('Selecione uma UC')
    );

    ucsObterAll.forEach(function (uc) {
        if (uc.id == null || idsAdicionados.has(String(uc.id))) {
            return;
        }

        const nomeCurso = uc.curso
            ? (uc.curso.descricao || uc.curso.nome || '')
            : '';

        const descricao = nomeCurso
            ? uc.nome + ' — ' + nomeCurso
            : uc.nome;

        select.append(
            $('<option>')
                .val(uc.id)
                .text(descricao)
        );
    });
}

/*
 * Adiciona uma UC completa à lista do utilizador em edição.
 */
function adicionarUC() {
    if (!utilizadorEmEdicao) {
        return;
    }

    const idUC = $('#novaUCDados').val();

    if (!idUC) {
        return;
    }

    const uc = ucsObterAll.find(
        item => String(item.id) === String(idUC)
    );

    if (!uc) {
        apresentarMensagemDados(
            'warning',
            'A unidade curricular selecionada não foi encontrada.'
        );

        return;
    }

    const ucsUtilizador = obterUCsUtilizador(utilizadorEmEdicao);

    const jaExiste = ucsUtilizador.some(
        item => String(item.id) === String(uc.id)
    );

    if (jaExiste) {
        apresentarMensagemDados(
            'warning',
            'Esta unidade curricular já está na lista.'
        );

        return;
    }

    ucsUtilizador.push(uc);

    $('#mensagemDadosUtilizador').empty();

    preencherTabelaUCsUtilizador();
    preencherListaUCsDisponiveis();
}

/*
 * Tabela das disponibilidades do utilizador.
 */
function preencherTabelaDisponibilidades() {
    const tbody = $('#tabelaDadosDisponibilidades tbody');
    const disponibilidades = utilizadorEmEdicao.disponibilidades;

    tbody.empty();

    if (disponibilidades.length === 0) {
        tbody.append(
            $('<tr>').append(
                $('<td>')
                    .attr('colspan', 4)
                    .addClass('text-center')
                    .text('Sem disponibilidades.')
            )
        );

        return;
    }

    disponibilidades.forEach(function (disponibilidade, indice) {
        const botaoRemover = $('<button>')
            .attr('type', 'button')
            .attr('data-indice', indice)
            .addClass(
                'btn btn-sm btn-outline-danger btnRemoverDisponibilidade'
            )
            .text('Remover');

        tbody.append(
            $('<tr>')
                .append(
                    $('<td>').text(disponibilidade.diaSemana || '')
                )
                .append(
                    $('<td>').text(disponibilidade.horaInicio || '')
                )
                .append(
                    $('<td>').text(disponibilidade.horaFim || '')
                )
                .append(
                    $('<td>').append(botaoRemover)
                )
        );
    });
}

/*
 * Adiciona uma disponibilidade ao utilizador em edição.
 */
function adicionarDisponibilidade() {
    if (!utilizadorEmEdicao) {
        return;
    }

    const dia = $('#novoDiaDisponibilidade').val();
    const inicio = $('#novoInicioDisponibilidade').val();
    const fim = $('#novoFimDisponibilidade').val();

    if (!dia || !inicio || !fim) {
        apresentarMensagemDados(
            'warning',
            'Preencha o dia, a hora de início e a hora de fim.'
        );

        return;
    }

    if (inicio >= fim) {
        apresentarMensagemDados(
            'warning',
            'A hora de início deve ser anterior à hora de fim.'
        );

        return;
    }

    // Campos correspondentes ao DisponibilidadeDTO.
    const disponibilidade = {
        id: null,
        idUtilizador: utilizadorEmEdicao.id,
        diaSemana: dia,
        horaInicio: inicio,
        horaFim: fim
    };

    utilizadorEmEdicao.disponibilidades.push(disponibilidade);

    $('#novoDiaDisponibilidade').val('');
    $('#novoInicioDisponibilidade').val('');
    $('#novoFimDisponibilidade').val('');
    $('#mensagemDadosUtilizador').empty();

    preencherTabelaDisponibilidades();
}

/*
 * Mensagens apresentadas dentro do modal do utilizador.
 */
function apresentarMensagemDados(tipo, mensagem) {
    $('#mensagemDadosUtilizador')
        .empty()
        .append(
            $('<div>')
                .addClass('alert alert-' + tipo)
                .text(mensagem)
        );
}

/*
 * Obtém todas as UCs para o modal de dados do utilizador.
 * O endpoint corresponde ao método obterUCs() do controlador.
 */
function carregarTodasUCs() {
    ucsObterAll = [];

    $.ajax({
        url: '/consulta/unidadeCurricular',
        type: 'POST',
        dataType: 'json',

        success: function (ucs) {

            ucsObterAll = ucs;
            preencherListaUCsDisponiveis();
        },

        error: function () {

            apresentarMensagemDados(
                'danger',
                'Erro ao carregar as unidades curriculares.'
            );
        }
    });
}

function submeterDadosUtilizador() {
    if (!utilizadorEmEdicao || utilizadorEmEdicao.id == null) {
        apresentarMensagemDados(
            'warning',
            'Não existe um utilizador selecionado.'
        );
        return;
    }

    const utilizador = utilizadorEmEdicao;
    const botao = $('#btnSubmeterDadosUtilizador');

    $('#mensagemDadosUtilizador').empty();
    botao.prop('disabled', true).text('A guardar...');

    $.ajax({
        url: '/consulta/atualizarUtilizadores',
        type: 'POST',
        contentType: 'application/json',
        data: JSON.stringify(utilizador),

        success: function () {

            utilizadorEmEdicao = null;

            bootstrap.Modal.getInstance(
                document.getElementById('dadosUtilizadorModal')
                ).hide();

            //carregarUtilizadores();

        },

        error: function () {
            if (utilizadorEmEdicao !== utilizador) {
                return;
            }

            apresentarMensagemDados(
                'danger',
                'Não foi possível guardar as alterações.'
            );
        },

        complete: function () {
            botao.prop('disabled', false).text('Submeter alterações');
        }
    });
}

function carregarVerHorarioCurso(idCurso, semestre, ano, versao1, versao2) {
    const pedidoAtual = pedidoComparacao;
    const pedido = {
        idCurso: idCurso,
        semestre: semestre,
        anoCurricular: ano,
        versao1: versao1,
        versao2: versao2
    };

    $('#resultadoValidacao').empty();

    $.ajax({
        url: '/consulta/horariosVersao',
        type: 'POST',
        contentType: 'application/json',
        dataType: 'json',
        data: JSON.stringify(pedido),

        success: function (resposta) {
            if (pedidoAtual !== pedidoComparacao) {
                return;
            }

            preencherTabelaComparacao('#tabelaHorarioComparacao1', resposta.horario1);
            preencherTabelaComparacao('#tabelaHorarioComparacao2', resposta.horario2);

            $('#btnValidarHorarioComparacao').prop('disabled', false);
            $('#btnAtivarVersao1').prop('disabled', false);
            $('#btnAtivarVersao2').prop('disabled', false);


        },

        error: function () {
            if (pedidoAtual === pedidoComparacao) {
                alert('Erro ao carregar os horários do curso.');
            }
        },

    });
}

function validarHorarioComparacao() {
    const pedidoAtual = ++pedidoComparacao;
    const versao1 = $('#versaoSelect1').val();
    const versao2 = $('#versaoSelect2').val();
    const url = '/consulta/Validarhorario';
    $('#resultadovalidacaoComparacao1, #resultadovalidacaoComparacao2').empty();
    $('#comparacaoMetricas').addClass('d-none');
    $('#btnValidarHorarioComparacao').prop('disabled', true).text('A validar...');

    const enviarValidacao = function (lista) {
        return $.ajax({
            url: url,
            type: 'POST',
            contentType: 'application/json',
            dataType: 'json',
            data: JSON.stringify(lista)
        });
    };

    $.when(enviarValidacao(horariosComparacao1), enviarValidacao(horarios2))
        .done(function (primeira, segunda) {
            if (pedidoAtual !== pedidoComparacao) {
                return;
            }
            apresentarResultadoValidacao(primeira[0], url, $('#resultadovalidacaoComparacao1'));
            apresentarResultadoValidacao(segunda[0], url, $('#resultadovalidacaoComparacao2'));
            apresentarGraficoComparacao(primeira[0], segunda[0], versao1, versao2);
        })
        .fail(function () {
            if (pedidoAtual === pedidoComparacao) {
                $('#resultadovalidacaoComparacao1').append(
                    $('<div>').addClass('alert alert-danger').text('Não foi possível comparar as versões.')
                );
            }
        })
        .always(function () {
            if (pedidoAtual === pedidoComparacao) {
                $('#btnValidarHorarioComparacao').prop('disabled', false).text('Validar');
            }
        });
}

function apresentarGraficoComparacao(primeira, segunda, versao1, versao2) {
    const restricoes1 = primeira.detalhesRestricoes;
    const restricoes2 = segunda.detalhesRestricoes;
    const preferencias1 = primeira.detalhesPreferencias;
    const preferencias2 = segunda.detalhesPreferencias;
    if (!restricoes1 || !restricoes2 || !preferencias1 || !preferencias2) {
        $('#resultadovalidacaoComparacao1').append(
            $('<div>').addClass('alert alert-danger').text('Os detalhes da comparação não estão disponíveis.')
        );
        return;
    }

    const soma = function (valores) {
        return Object.values(valores).reduce(function (total, valor) { return total + valor; }, 0);
    };
    const metricas = [];
    Object.keys(restricoes1).forEach(function (nome) {
        metricas.push({ nome: 'Restrição: ' + nome, valores: [restricoes1[nome], restricoes2[nome]] });
    });
    Object.keys(preferencias1).forEach(function (nome) {
        metricas.push({ nome: 'Preferência: ' + nome, valores: [preferencias1[nome], preferencias2[nome]] });
    });

    $('#cabecalhoVersao1').text('Versão ' + versao1);
    $('#cabecalhoVersao2').text('Versão ' + versao2);
    $('#legendaComparacao').empty()
        .append($('<span>').css('color', '#0d6efd').text('■ Versão ' + versao1))
        .append(document.createTextNode('    '))
        .append($('<span>').css('color', '#dc3545').text('■ Versão ' + versao2));
    const corpo = $('#tabelaMetricasComparacao').empty();
    metricas.forEach(function (metrica, indice) {
        corpo.append($('<tr>')
            .append($('<th>').attr('scope', 'row').text((indice + 1) + '. ' + metrica.nome))
            .append($('<td>').text(metrica.valores[0].toLocaleString('pt-PT', { maximumFractionDigits: 2 })))
            .append($('<td>').text(metrica.valores[1].toLocaleString('pt-PT', { maximumFractionDigits: 2 }))));
    });

    const canvas = document.getElementById('graficoComparacao');
    canvas.height = Math.max(540, metricas.length * 24 + 40);
    const contexto = canvas.getContext('2d');
    contexto.clearRect(0, 0, canvas.width, canvas.height);

    const margemEsquerda = 180;
    const margemDireita = 20;
    const margemTopo = 20;
    const margemFundo = 20;
    const larguraGrafico = canvas.width - margemEsquerda - margemDireita;
    const alturaGrafico = canvas.height - margemTopo - margemFundo;
    
    const maximo = Math.max(...metricas.flatMap(m => m.valores));
    const escalaHorizontal = larguraGrafico / (maximo > 0 ? maximo : 1);
    
    const alturaLinha = alturaGrafico / metricas.length;
    const alturaBarraCada = Math.max((alturaLinha - 6) / 2, 8);
    const espacamento = 2;

    contexto.fillStyle = '#212529';
    contexto.font = '11px sans-serif';
    contexto.textAlign = 'right';
    contexto.textBaseline = 'middle';

    metricas.forEach(function (metrica, indice) {
        const yCentro = margemTopo + indice * alturaLinha + alturaLinha / 2;
        contexto.fillText(metrica.nome, margemEsquerda - 8, yCentro, 170);
    });

    const cores = ['#0d6efd', '#dc3545'];
    contexto.textAlign = 'left';
    contexto.font = '10px sans-serif';

    metricas.forEach(function (metrica, indice) {
        const yCentro = margemTopo + indice * alturaLinha + alturaLinha / 2;

        cores.forEach(function (cor, versaoIdx) {
            const valor = metrica.valores[versaoIdx];
            const largura = valor * escalaHorizontal;
            
            let yBarra;
            if (versaoIdx === 0) {
                yBarra = yCentro - alturaBarraCada - espacamento;
            } else {
                yBarra = yCentro + espacamento;
            }

            contexto.fillStyle = cor;
            contexto.fillRect(margemEsquerda, yBarra, largura, alturaBarraCada);

            contexto.strokeStyle = cor;
            contexto.lineWidth = 1;
            contexto.strokeRect(margemEsquerda, yBarra, largura, alturaBarraCada);

            if (largura > 40) {
                contexto.fillStyle = '#ffffff';
                contexto.font = 'bold 10px sans-serif';
                contexto.fillText(valor.toLocaleString('pt-PT', { maximumFractionDigits: 2 }), margemEsquerda + largura - 4, yBarra + alturaBarraCada / 2);
            }
        });
    });

    $('#comparacaoMetricas').removeClass('d-none');
}

function validar(url, horariosEnviados, resultado) {

    $.ajax({
        url: url,
        type: 'POST',
        contentType: 'application/json',
        dataType: 'json',
        data: JSON.stringify(horariosEnviados),

        success: function (validacao) {

            apresentarResultadoValidacao(validacao, url, resultado);
        },

        error: function () {

            $('#resultadoValidacao').append(
                $('<div>')
                    .addClass('alert alert-danger')
                    .text('Ocorreu um erro ao validar o horário.')
            );
        },
    });
}

function ativarHorario(idCurso, ano, semestre, versao) {
    const pedido = {
        idCurso: idCurso,
        anoCurricular: ano,
        semestre: semestre,
        versao1: versao
    };



    $('#resultadoValidacao').empty();

    $.ajax({
        url: '/consulta/ativarHorario',
        type: 'POST',
        contentType: 'application/json',
        dataType: 'json',
        data: JSON.stringify(pedido),

        success: function () {

            alert('Horario ativado.');

        },

        error: function () {

            alert('Erro ao ativar horario.');

        },

    });
}

function carregarHorario() {
    const semestre = $('#semestreSelectPessoal').val();
    const idUtilizador = $('#utilizadorSelect').val()


    if (!semestre) {
        carregarHorarioPessoal(idUtilizador);
    } else {
        carregarHorarioPessoalPorSemestre(idUtilizador, semestre);
    }
}
