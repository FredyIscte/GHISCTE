
 // ================================
// 1) VARIÁVEIS GLOBAIS
// ================================

// Dados lidos dos CSV
let dadosAulas = null;
let dadosSalas = null;

// Estado do UI (variáveis, objetivos, restrições, atribuições)
const uiState = {
  variaveis: [],
  funcoes: [],
  restricoes: [],
  salasAtribuidas: []
};

// Slider de intervalo (noUiSlider) + labels
let rangeSlider = null; // instância do noUiSlider
const labelMin  = document.getElementById("rangeMinLabel");
const labelMax  = document.getElementById("rangeMaxLabel");

const MAX_AULAS_DROPDOWN = 100;  // número máximo de aulas a mostrar na dropdownconst
const RESULTS_PER_PAGE = 10; //Número de aulas/linhas por página na tabela de resultados



// ================================
// 2) FUNÇÕES AUXILIARES GERAIS
// ================================

// Lê um ficheiro CSV com PapaParse e devolve os dados via callback
function lerCSV(inputFile, callback) {
  const file = inputFile.files[0];
  if (!file) {
    callback(null);
    return;
  }
  Papa.parse(file, {
    header: true,
    dynamicTyping: true,
    skipEmptyLines: true,
    complete: (res) => callback(res.data),
    error: (err) => {
      alert("Erro a ler CSV: " + err.message);
      callback(null);
    }
  });
}

// Mostra uma mini tabela (5 linhas) para pré-visualizar dados
function mostrarTabela(divId, linhas) {
  const div = document.getElementById(divId);
  if (!linhas || !linhas.length) {
    div.textContent = "(sem dados)";
    return;
  }

  const sample = linhas.slice(0, 5);
  const cols = Object.keys(sample[0]);

  let html = "<table border='1' cellpadding='6' style='border-collapse:collapse;'>";
  html += "<thead><tr>";
  cols.forEach(c => html += `<th>${c}</th>`);
  html += "</tr></thead><tbody>";

  sample.forEach(row => {
    html += "<tr>";
    cols.forEach(c => html += `<td>${row[c] ?? ""}</td>`);
    html += "</tr>";
  });

  html += "</tbody></table>";
  div.innerHTML = html;
}

// Detetar automaticamente colunas de características no CSV de salas
// (X/1/0/vazio)
function detectarColunasCaracteristicas(rows) {
  if (!Array.isArray(rows) || rows.length === 0) return [];

  // Colunas base que não são características
  const knownBase = new Set([
    "Edifício","Nome_sala","Capacidade_Normal","Capacidade_Exame","Nº_características",
    "Edificio","NomeSala","CapacidadeNormal","CapacidadeExame","NumCaracteristicas"
  ]);

  const cols = Object.keys(rows[0] || {});
  return cols.filter(c => {
    if (knownBase.has(c)) return false;
    const sample = rows
      .slice(0, Math.min(50, rows.length))
      .map(r => String((r[c] ?? "")).trim().toUpperCase());
    const ratioOk =
      sample.filter(v => v === "X" || v === "1" || v === "0" || v === "").length /
      sample.length;
    return ratioOk >= 0.8;
  });
}

// Ativar botões de Download/Send apenas quando Aulas e Salas estiverem carregados
function checkReady() {
  const ready = Array.isArray(dadosAulas) && dadosAulas.length > 0 &&
                Array.isArray(dadosSalas) && dadosSalas.length > 0;

  const btnDownload = document.getElementById("btnDownload");
  const btnSend = document.getElementById("btnSend");

  if (btnDownload) btnDownload.disabled = !ready;
  if (btnSend) btnSend.disabled = !ready;
}

// Preencher dropdown de Aulas (excluindo as já atribuídas)
function preencherDropdownAulas() {
  const sel = document.getElementById("selectAula");
  if (!sel || !Array.isArray(dadosAulas)) return;

  const usadas = new Set(uiState.salasAtribuidas.map(at => at.aulaIndex));
  sel.innerHTML = '<option value="">-- selecione uma aula --</option>';

  let count = 0;

  for (let idx = 0; idx < dadosAulas.length; idx++) {
    if (usadas.has(idx)) continue;     

    const a = dadosAulas[idx];
    const opt = document.createElement("option");
    const label = `${idx} - ${a["Unidade de execução"] ?? ""} | ${a["Dia"] ?? ""}`;
    opt.value = idx;
    opt.textContent = label;
    sel.appendChild(opt);

    count++;
    if (count >= MAX_AULAS_DROPDOWN) break; 
  }

  
}


// Preencher dropdown de Salas (excluindo as já atribuídas)
function preencherDropdownSalas() {
  const sel = document.getElementById("selectSala");
  if (!sel || !Array.isArray(dadosSalas)) return;

  const usadas = new Set(uiState.salasAtribuidas.map(at => at.salaIndex));
  sel.innerHTML = '<option value="">-- selecione uma sala --</option>';

  dadosSalas.forEach((s, idx) => {
    if (usadas.has(idx)) return;
    const opt = document.createElement("option");
    const label = `${idx} - ${s["Nome_sala"] ?? ""}`;
    opt.value = idx;
    opt.textContent = label;
    sel.appendChild(opt);
  });
}

// ================================
// 3) SLIDER DE INTERVALO (noUiSlider)
// ================================

function inicializarSliderSalasDuplo() {
  const el = document.getElementById("rangeSlider");
  if (!el || !Array.isArray(dadosSalas)) return;

  const max = Math.max(0, dadosSalas.length);

  // Se já existia um slider, destrói-o antes de recriar
  if (rangeSlider && rangeSlider.destroy) {
    rangeSlider.destroy();
  }

  noUiSlider.create(el, {
    start: [1, max],
    connect: true,
    step: 1,
    range: {
      min: 0,
      max: max
    },
    tooltips: true,
    format: {
      to: value => Math.round(value),
      from: value => Number(value)
    }
  });

  rangeSlider = el.noUiSlider;

  // Atualiza as labels por baixo/ao lado do slider
  rangeSlider.on("update", (values) => {
    if (labelMin) labelMin.textContent = values[0];
    if (labelMax) labelMax.textContent = values[1];
  });
}


// ================================
// 4) LEITURA DOS CSV (BOTÃO PRÉ-VISUALIZAR)
// ================================

document.getElementById("btnPreview").addEventListener("click", () => {
  const inputAulas = document.getElementById("fileAulas");
  const inputSalas = document.getElementById("fileSalas");

  // 1) Ler AULAS
  lerCSV(inputAulas, (dados) => {
    dadosAulas = dados;
    document.getElementById("num_aulas").textContent =
      dadosAulas ? dadosAulas.length : 0;
    mostrarTabela("gridAulas", dadosAulas);

    // 2) Ler SALAS
    lerCSV(inputSalas, (dados2) => {
      dadosSalas = dados2;
      document.getElementById("num_salas").textContent =
        dadosSalas ? dadosSalas.length : 0;
      mostrarTabela("gridSalas", dadosSalas);

      // 3) Ativar botões e preencher dropdowns + slider duplo
      checkReady();
      preencherDropdownAulas();
      preencherDropdownSalas();
      inicializarSliderSalasDuplo();

      console.log("Pré-visualização concluída:", {
        aulas: dadosAulas.length,
        salas: dadosSalas.length
      });
    });
  });
});

// ================================
// 5) CONFIGURAÇÃO NSGA-II
// ================================

function lerConfiguracaoNSGAII() {
  const popInput   = document.getElementById("inputPopulacao");
  const avalInput  = document.getElementById("inputAvaliacoes");
  const aulaIniInp = document.getElementById("inputAulaInicio");
  const aulaFimInp = document.getElementById("inputAulaFim");

  if (!popInput || !avalInput) return [];

  const populacao  = Number(popInput.value);
  const avaliacoes = Number(avalInput.value);

  let domainSalas = [];
  let domainAulas = [];

  // --------- DOMAIN SALAS (SLIDER) ----------
  if (rangeSlider && Array.isArray(dadosSalas) && dadosSalas.length > 0) {
    const valores = rangeSlider.get().map(v => Number(v));

    const minDefault = 0;
    const maxDefault = dadosSalas.length - 1;

    const intervaloFoiDefinido =
      valores[0] !== minDefault || valores[1] !== maxDefault;

    if (intervaloFoiDefinido) {
      domainSalas = valores;   // utilizador mexeu → envia valores
    } else {
      domainSalas = [];        // não mexeu → envia array vazio
    }
  }

  // --------- DOMAIN AULAS (INÍCIO / FIM) ----------
  if (aulaIniInp && aulaFimInp && Array.isArray(dadosAulas) && dadosAulas.length > 0) {
    const maxIndex = dadosAulas.length - 1;

    const temInicio = aulaIniInp.value !== "";
    const temFim    = aulaFimInp.value !== "";

    if (temInicio || temFim) {
      const inicio = temInicio ? Number(aulaIniInp.value) : 0;
      const fim    = temFim    ? Number(aulaFimInp.value) : maxIndex;

      if (!Number.isNaN(inicio) && !Number.isNaN(fim)) {
        domainAulas = [inicio, fim];
      }
    } else {
      domainAulas = [];   // nenhum preenchido → vazio
    }
  }

 
  const config = {
    populacao:  populacao || "",
    avaliacoes: avaliacoes || "",
    domainSalas: domainSalas,  
    domainAulas: domainAulas    
  };

  return config;
}


// ================================
// 6) CONSTRUÇÃO DO JSON FINAL
// ================================

function buildSimplifiedJsonFromCsv() {
  // 1) Detetar características nas salas
  const characteristics = detectarColunasCaracteristicas(dadosSalas);

  // 2) Salas - cada característica como campo individual ("X" ou "")
  const salasArr = (dadosSalas || []).map(s => {
    const salaJson = {
      "Edifício": s["Edifício"],
      "Nome_sala": s["Nome_sala"],
      "Capacidade_Normal": Number(s["Capacidade_Normal"]),
      "Capacidade_Exame": Number(s["Capacidade_Exame"]),
      "Nº_características": Number(s["Nº_características"])
    };

    characteristics.forEach(c => {
      const v = String(s[c] ?? "").trim().toUpperCase();
      salaJson[c] = (v === "X" || v === "1") ? "X" : "";
    });

    return salaJson;
  });

  // 3) Aulas
  const aulasArr = (dadosAulas || []).map(a => ({
    "Curso": a["Curso"],
    "Unidade de execução": a["Unidade de execução"],
    "Turno": a["Turno"],
    "Turma": a["Turma"],
    "Inscritos no turno": Number(a["Inscritos no turno"]),
    "Dia da Semana": a["Dia da Semana"],
    "Início": a["Início"],
    "Fim": a["Fim"],
    "Dia": a["Dia"],
    "Características da sala pedida para a aula": a["Características da sala pedida para a aula"],
    "Sala da aula": a["Sala da aula"],
    "Lotação": a["Lotação"],
    "Características reais da sala": a["Características reais da sala"]
  }));

  // 4) Cálculos auxiliares
  const num_aulas = aulasArr.length;
  const num_salas = salasArr.length;

  // 5) Variáveis de decisão (domain e length calculados automaticamente)
  const variaveis = uiState.variaveis.map(v => ({
    name: v.name || "var",
    type: v.type || "integer",
    domain: [0, Math.max(0, num_salas - 1)],
    length: num_aulas
  }));

  // 6) Funções objetivo (IDs automáticos f1, f2, ...)
  const funcoes = uiState.funcoes.map((f, idx) => ({
    id: "f" + (idx + 1),
    label: f.label || "",
    goal: f.goal || "minimize",
    expression: f.expression || ""
  }));

  // 7) Restrições (IDs automáticos c1, c2, ...)
  const restricoes = uiState.restricoes.map((c, idx) => ({
    id: "c" + (idx + 1),
    type: c.type || "",
    expression: c.expression || "",
    description: c.description || ""
  }));

  // 8) Atribuição de salas
  const salasAtribuidas = uiState.salasAtribuidas.map(at => ({
    description: at.description || "",
    domain: [at.aulaIndex, at.salaIndex]
  }));

  // 9) Configuração do algoritmo (inclui domainSalas, se existir)
  const nsga2Config = lerConfiguracaoNSGAII();

  // 10) JSON final
  return {
    dataSet: { aulas: aulasArr, salas: salasArr },
    variaveis,
    funcoes,
    restricoes,
    salasAtribuidas,
    nsga2Config
  };
}

// ================================
// 7) HELPERS PARA CRIAR UI (inputs, selects, remover)
// ================================

function makeInput(placeholder, value = "", style = "width:160px;") {
  const i = document.createElement("input");
  i.type = "text";
  i.placeholder = placeholder;
  i.value = value;
  i.style = style;
  return i;
}

function makeSelect(options, value) {
  const s = document.createElement("select");
  options.forEach(o => {
    const opt = document.createElement("option");
    opt.value = o.value;
    opt.textContent = o.label;
    if (o.value === value) opt.selected = true;
    s.appendChild(opt);
  });
  return s;
}

function makeDelBtn(onClick) {
  const b = document.createElement("button");
  b.type = "button";
  b.textContent = "Remover";
  b.addEventListener("click", onClick);
  return b;
}

// ================================
// 8) VARIÁVEIS DE DECISÃO
// ================================

function renderVars() {
  const wrap = document.getElementById("varsList");
  wrap.innerHTML = "";

  const btnAddVar = document.getElementById("btnAddVar");
  if (btnAddVar) {
    btnAddVar.disabled = uiState.variaveis.length >= 1;
  }

  uiState.variaveis.forEach((v, idx) => {
    const row = document.createElement("div");
    row.style.margin = "6px 0";

    const name = makeInput("name", v.name);
    const typeSel = makeSelect(
      [
        { value: "integer", label: "integer" },
        { value: "double", label: "double" }
      ],
      v.type || "integer"
    );
    typeSel.style.marginLeft = "6px";

    const del = makeDelBtn(() => {
      uiState.variaveis.splice(idx, 1);
      renderVars();
    });

    name.addEventListener("input", e => v.name = e.target.value);
    typeSel.addEventListener("change", e => v.type = e.target.value);

    row.append("name:", name, " type:", typeSel, " ", del);
    wrap.appendChild(row);
  });
}

// Apenas 1 variável de decisão permitida
document.getElementById("btnAddVar").addEventListener("click", () => {
  if (uiState.variaveis.length >= 1) {
    alert("Só é possível definir uma variável de decisão.");
    return;
  }

  uiState.variaveis.push({
    name: "sala_atribuida",
    type: "integer"
  });

  renderVars();
});

// ================================
// 9) FUNÇÕES OBJETIVO
// ================================

function renderGoals() {
  const wrap = document.getElementById("goalsList");
  wrap.innerHTML = "";

  uiState.funcoes.forEach((f, idx) => {
    const row = document.createElement("div");
    row.style.margin = "6px 0";

    const label = makeInput("label", f.label || "", "width:220px;");
    const goalSel = makeSelect(
      [
        { value: "minimize", label: "minimize" },
        { value: "maximize", label: "maximize" }
      ],
      f.goal || "minimize"
    );
    goalSel.style.marginLeft = "6px";

    const expr = makeInput("expression", f.expression || "", "width:420px;");
    expr.style.marginLeft = "6px";

    const del = makeDelBtn(() => {
      uiState.funcoes.splice(idx, 1);
      renderGoals();
    });

    label.addEventListener("input", e => f.label = e.target.value);
    goalSel.addEventListener("change", e => f.goal = e.target.value);
    expr.addEventListener("input", e => f.expression = e.target.value);

    row.append(" label:", label, " goal:", goalSel, " expr:", expr, " ", del);
    wrap.appendChild(row);
  });
}

document.getElementById("btnAddGoal").addEventListener("click", () => {
  const isFirst = uiState.funcoes.length === 0;

  if (isFirst) {
    uiState.funcoes.push({
      label: "Incompatibilidade de características",
      goal: "minimize",
      expression: "sumAulas('validarCaracteristicas(aulas.get(i), salas.get(salasAtribuida.get(i)))')"
    });
  } else {
    uiState.funcoes.push({
      label: "",
      goal: "minimize",
      expression: ""
    });
  }

  renderGoals();
});

// ================================
// 10) RESTRIÇÕES
// ================================

function renderConstraints() {
  const wrap = document.getElementById("constraintsList");
  wrap.innerHTML = "";

  uiState.restricoes.forEach((c, idx) => {
    const row = document.createElement("div");
    row.style.margin = "6px 0";

    const type = makeInput("type (ex.: desigualdade)", c.type || "");
    type.style.width = "150px";

    const expr = makeInput("expression", c.expression || "", "width:420px;");
    const desc = makeInput("description", c.description || "", "width:420px;");

    const del = makeDelBtn(() => {
      uiState.restricoes.splice(idx, 1);
      renderConstraints();
    });

    type.addEventListener("input", e => c.type = e.target.value);
    expr.addEventListener("input", e => c.expression = e.target.value);
    desc.addEventListener("input", e => c.description = e.target.value);

    row.append(" type:", type, " expr:", expr, " desc:", desc, " ", del);
    wrap.appendChild(row);
  });
}

document.getElementById("btnAddConstraint").addEventListener("click", () => {
  const isFirst = uiState.restricoes.length === 0;

  if (isFirst) {
    uiState.restricoes.push({
      type: "desigualdade",
      expression: "sumAulas('aulas.get(i).getInscritosNoTurno() > salas.get(salasAtribuida.get(i)).getCapacidadeNormal()')",
      description: "A sala atribuída deve ter a capacidade igual ou superior ao número de alunos"
    });
  } else {
    uiState.restricoes.push({
      type: "",
      expression: "",
      description: ""
    });
  }

  renderConstraints();
});

// ================================
// 11) ATRIBUIÇÃO DE SALAS
// ================================

function renderAtribuicoes() {
  const div = document.getElementById("atribuicoesList");
  if (!div) return;

  if (uiState.salasAtribuidas.length === 0) {
    div.textContent = "(nenhuma atribuição ainda)";
    return;
  }

  let html = '<ul class="list-group list-group-flush">';
  uiState.salasAtribuidas.forEach((at, idx) => {
    const aula = Array.isArray(dadosAulas) ? dadosAulas[at.aulaIndex] : null;
    const sala = Array.isArray(dadosSalas) ? dadosSalas[at.salaIndex] : null;

    let aulaLabel;
    if (aula) {
      const ue  = aula["Unidade de execução"] ?? "";
      const dia = aula["Dia"] ?? "";
      aulaLabel = `${ue} | ${dia}`;
    } else {
      aulaLabel = `Aula #${at.aulaIndex}`;
    }

    let salaLabel;
    if (sala) {
      const nomeSala = sala["Nome_sala"] ?? "";
      salaLabel = `${nomeSala}`;
    } else {
      salaLabel = `Sala #${at.salaIndex}`;
    }

    const desc = at.description || "";

    html += `
      <li class="list-group-item d-flex justify-content-between align-items-center">
        <div>
          Aula <strong>${aulaLabel}</strong> → Sala <strong>${salaLabel}</strong>
          ${desc ? `&mdash; <span class="text-muted">${desc}</span>` : ""}
        </div>
        <button type="button"
                class="btn btn-sm btn-outline-danger"
                onclick="removeAtribuicao(${idx})">
          Remover
        </button>
      </li>
    `;
  });
  html += "</ul>";

  div.innerHTML = html;
}

function removeAtribuicao(idx) {
  if (idx < 0 || idx >= uiState.salasAtribuidas.length) return;
  uiState.salasAtribuidas.splice(idx, 1);
  renderAtribuicoes();
  preencherDropdownAulas();
  preencherDropdownSalas();
}

document.getElementById("btnAddAtribuicao").addEventListener("click", () => {
  const selAula = document.getElementById("selectAula");
  const selSala = document.getElementById("selectSala");
  const descInp = document.getElementById("descricaoAtrib");

  if (!selAula || !selSala || !descInp) return;

  const aulaIdx = selAula.value;
  const salaIdx = selSala.value;
  const description = descInp.value.trim();

  if (aulaIdx === "" || salaIdx === "") {
    alert("Tens de selecionar uma aula e uma sala.");
    return;
  }

  uiState.salasAtribuidas.push({
    aulaIndex: Number(aulaIdx),
    salaIndex: Number(salaIdx),
    description
  });

  renderAtribuicoes();
  preencherDropdownAulas();
  preencherDropdownSalas();
});

// ================================
// 12) VALIDAÇÃO DO MODELO
// ================================

function validarModeloOeD() {
  // Variáveis
  if (uiState.variaveis.length === 0) {
    alert("Tens de definir pelo menos uma variável de decisão.");
    return false;
  }
  for (const v of uiState.variaveis) {
    if (!v.name || !v.name.trim()) {
      alert("Há uma variável de decisão sem 'name'.");
      return false;
    }
    if (!v.type || !v.type.trim()) {
      alert("Há uma variável de decisão sem 'type'.");
      return false;
    }
  }

  // Funções objetivo
  if (uiState.funcoes.length === 0) {
    alert("Tens de definir pelo menos uma função objetivo.");
    return false;
  }
  for (const f of uiState.funcoes) {
    if (!f.goal || !f.goal.trim()) {
      alert("Há uma função objetivo sem 'goal' (minimize/maximize).");
      return false;
    }
    if (!f.expression || !f.expression.trim()) {
      alert("Há uma função objetivo sem 'expression'.");
      return false;
    }
  }

  // Restrições (opcionais, mas se existirem, têm de estar completas)
  if (uiState.restricoes.length > 0) {
    for (const c of uiState.restricoes) {
      if (!c.expression || !c.expression.trim()) {
        alert("Há uma restrição sem 'expression'.");
        return false;
      }
      if (!c.description || !c.description.trim()) {
        alert("Há uma restrição sem 'description'.");
        return false;
      }
    }
  }
    // 4) Intervalo de aulas (opcional com defaults)
  const aulaIniInp = document.getElementById("inputAulaInicio");
  const aulaFimInp = document.getElementById("inputAulaFim");

  if (aulaIniInp && aulaFimInp && Array.isArray(dadosAulas) && dadosAulas.length > 0) {
    const maxIndex = dadosAulas.length - 1;

    const temInicio = aulaIniInp.value !== "";
    const temFim    = aulaFimInp.value !== "";

    // se nenhum dos dois estiver preenchido -> válido, assume defaults (0..maxIndex)
    if (temInicio || temFim) {
      let inicio = 0;
      let fim    = maxIndex;

      if (temInicio) {
        inicio = Number(aulaIniInp.value);
        if (Number.isNaN(inicio)) {
          alert("O limite inferior do intervalo de aulas tem de ser um número.");
          return false;
        }
      }

      if (temFim) {
        fim = Number(aulaFimInp.value);
        if (Number.isNaN(fim)) {
          alert("O limite superior do intervalo de aulas tem de ser um número.");
          return false;
        }
      }

      if (inicio < 0) {
        alert("O limite inferior do intervalo de aulas tem de ser maior ou igual a 0.");
        return false;
      }

      if (fim > maxIndex) {
        alert(`O limite superior do intervalo de aulas não pode ser maior que ${maxIndex}.`);
        return false;
      }

      if (inicio > fim) {
        alert("No intervalo de aulas, o valor de início não pode ser maior do que o valor de fim.");
        return false;
      }
    }
  }

  return true;
}


  

// ================================
// 13) BOTÕES: DOWNLOAD E SUBMETER
// ================================

document.getElementById("btnDownload").addEventListener("click", () => {
  if (!validarModeloOeD()) {
    return;
  }
  const payload = buildSimplifiedJsonFromCsv();
  const blob = new Blob([JSON.stringify(payload, null, 2)], {
    type: "application/json;charset=utf-8"
  });
  const a = document.createElement("a");
  a.href = URL.createObjectURL(blob);
  a.download = "problem_config.json";
  document.body.appendChild(a);
  a.click();
  URL.revokeObjectURL(a.href);
  a.remove();
  console.log("JSON descarregado.");
});

document.getElementById("btnSend").addEventListener("click", () => {
  const status = document.getElementById("sendStatus");

  if (!validarModeloOeD()) {
    status.textContent = "Modelo incompleto. Corrige os campos primeiro.";
    return;
  }

  try {
    status.textContent = "A enviar…";
    const payload = buildSimplifiedJsonFromCsv();
    $.ajax({
      url: "/api/submeterFiltro",
      type: "POST",
      contentType: "application/json",
      data: JSON.stringify(payload),
      success: function (resp) {
        status.textContent = "Enviado com sucesso";
        //console.log(resp);
        renderResultTables(resp);
      },
      error: function (xhr, st, err) {
        status.textContent = `Erro: ${xhr.status} ${st}`;
        console.error(err, xhr.responseText);
      }
    });
  } catch (e) {
    status.textContent = "Falha no envio";
    console.error(e);
  }
});

 // ================================
 // NOVO: 13) APRESENTAÇÃO DOS RESULTADOS (TABELAS)
 // ================================

 /**
  * Renderiza o conteúdo (linhas) de uma página específica da tabela de soluções.
  * @param {Array<Object>} aulaList Lista completa de objetos AulaDTO para uma solução.
  * @param {HTMLElement} tableBodyElement O elemento <tbody> onde as linhas serão inseridas.
  * @param {number} pageNum O número da página a renderizar (base 1).
  */
 function renderTablePage(aulaList, tableBodyElement, pageNum) {
   const startIndex = (pageNum - 1) * RESULTS_PER_PAGE;
   const endIndex = Math.min(startIndex + RESULTS_PER_PAGE, aulaList.length);

   // Limpar o corpo da tabela antes de inserir novos dados
   tableBodyElement.innerHTML = '';

   // Se a lista estiver vazia ou os índices forem inválidos, sair
   if (aulaList.length === 0 || startIndex >= endIndex) {
     tableBodyElement.innerHTML = '<tr><td colspan="7" class="text-center text-muted">Nenhuma aula para esta solução.</td></tr>';
     return;
   }

   // Inserir as linhas de aulas para a página atual
   for (let i = startIndex; i < endIndex; i++) {
     const aula = aulaList[i];
     const salaNome = aula.salaAula ? aula.salaAula.Nome_sala : '—';
     const salaedifi  = aula.salaAula ? aula.salaAula.Edifício : '—';

     const row = document.createElement('tr');
     row.innerHTML = `
            <td>${aula.unidadeExecucao ?? aula["Unidade de execução"] ?? ''}</td>
            <td>${aula.turno ?? aula["Turno"] ?? ''}</td>
            <td>${aula.inscritosNoTurno ?? aula["Inscritos no turno"] ?? ''}</td>
            <td>${aula.diaSemana ?? aula["Dia da Semana"] ?? ''}</td>
            <td>${(aula.inicio ?? aula["Início"] ?? '') + ' / ' + (aula.fim ?? aula["Fim"] ?? '')}</td>
            <td><strong>${salaNome}</strong></td>
            <td>${salaedifi}</td>
        `;
     tableBodyElement.appendChild(row);
   }
 }
 /**
  * Renderiza uma tabela HTML para cada solução (conjunto de aulas atribuídas) com paginação.
  * @param {Array<Array<Object>>} solutions Lista de soluções. Cada solução é um array de objetos AulaDTO.
  */
 function renderResultTables(solutions) {
   const resultDiv = document.getElementById("resultsContainer");
   if (!resultDiv) return;

   resultDiv.innerHTML = ""; // Limpa resultados anteriores

   if (!solutions || solutions.length === 0) {
     resultDiv.innerHTML = '<p class="text-danger">Não foram encontradas soluções não dominadas.</p>';
     return;
   }

   // Para cada Solução (Frente de Pareto)
   solutions.forEach((aulaList, solutionIdx) => {
     const totalPages = Math.ceil(aulaList.length / RESULTS_PER_PAGE);
     let currentPage = 1; // Começa na primeira página

     // --- Criação do Estrutura HTML da Solução ---
     const solutionCard = document.createElement('div');
     solutionCard.className = 'card shadow-sm mb-4';

     const cardHeader = document.createElement('div');
     cardHeader.className = 'card-header bg-info text-white';
     cardHeader.innerHTML = `<h5 class="mb-0">Solução ${solutionIdx + 1} (${aulaList.length} aulas)</h5>`;
     solutionCard.appendChild(cardHeader);

     const cardBody = document.createElement('div');
     cardBody.className = 'card-body p-0 table-responsive';
     solutionCard.appendChild(cardBody);

     // --- Tabela ---
     const table = document.createElement('table');
     table.className = 'table table-bordered table-sm mb-0';
     table.innerHTML = `
        <thead class="table-light">
          <tr>
            <th>UC</th>
            <th>Turno</th>
            <th>Inscritos</th>
            <th>Dia</th>
            <th>Início/Fim</th>
            <th>Sala Atribuída</th>
            <th>Edifício</th>
          </tr>
        </thead>
        <tbody id="tableBody-${solutionIdx}">
          </tbody>
    `;
     cardBody.appendChild(table);

     // --- Paginação ---
     const paginationContainer = document.createElement('div');
     paginationContainer.className = 'card-footer d-flex justify-content-between align-items-center bg-light';

     const pageInfoSpan = document.createElement('span');
     pageInfoSpan.id = `pageInfo-${solutionIdx}`;
     paginationContainer.appendChild(pageInfoSpan);

     const navDiv = document.createElement('div');
     navDiv.innerHTML = `
        <button id="prevBtn-${solutionIdx}" class="btn btn-sm btn-outline-secondary me-2" disabled>
            <i class="bi bi-chevron-left"></i> Anterior
        </button>
        <button id="nextBtn-${solutionIdx}" class="btn btn-sm btn-outline-secondary">
            Próxima <i class="bi bi-chevron-right"></i>
        </button>
    `;
     paginationContainer.appendChild(navDiv);

     solutionCard.appendChild(paginationContainer);

     resultDiv.appendChild(solutionCard);


     // --- Lógica de Navegação e Renderização Inicial ---

     const tableBody = document.getElementById(`tableBody-${solutionIdx}`);
     const prevBtn = document.getElementById(`prevBtn-${solutionIdx}`);
     const nextBtn = document.getElementById(`nextBtn-${solutionIdx}`);

     const updateUI = () => {
       renderTablePage(aulaList, tableBody, currentPage);
       pageInfoSpan.textContent = `Página ${currentPage} de ${totalPages}`;

       // Ativar/Desativar botões
       prevBtn.disabled = (currentPage === 1);
       nextBtn.disabled = (currentPage === totalPages) || (totalPages === 0);
     };

     // Event listeners para navegação
     prevBtn.addEventListener('click', () => {
       if (currentPage > 1) {
         currentPage--;
         updateUI();
       }
     });

     nextBtn.addEventListener('click', () => {
       if (currentPage < totalPages) {
         currentPage++;
         updateUI();
       }
     });

     // Renderização inicial
     updateUI();
   });
 }
 /**
  * Renderiza uma tabela HTML para cada solução (conjunto de aulas atribuídas).
  * @param {Array<Array<Object>>} solutions Lista de soluções. Cada solução é um array de objetos AulaDTO.
  */
 function renderResultTables1(solutions) {
   const resultDiv = document.getElementById("resultsContainer");
   if (!resultDiv) return;

   resultDiv.innerHTML = ""; // Limpa resultados anteriores

   if (!solutions || solutions.length === 0) {
     resultDiv.innerHTML = '<p class="text-danger">Não foram encontradas soluções não dominadas.</p>';
     return;
   }

   solutions.forEach((aulaList, solutionIdx) => {
     // Título da Solução
     let html = `
      <div class="card shadow-sm mb-4">
        <div class="card-header bg-info text-white">
          <h5 class="mb-0">Solução Não-Dominada #${solutionIdx + 1} (${aulaList.length} aulas)</h5>
        </div>
        <div class="card-body p-0 table-responsive">
          <table class="table table-bordered table-sm mb-0">
            <thead class="table-light">
              <tr>
                <th>UC</th>
                <th>Turno</th>
                <th>Inscritos</th>
                <th>Dia</th>
                <th>Início/Fim</th>
                <th>Sala Atribuída</th>
                <th>Edifício</th>
              </tr>
            </thead>
            <tbody>
    `;

     // Linhas da Tabela
     aulaList.forEach(aula => {
       const salaNome = aula.salaAula ? aula.salaAula.Nome_sala : '—';
       const salaedifi  = aula.salaAula ? aula.salaAula.Edifício : '—';

       html += `
        <tr>
          <td>${aula.unidadeExecucao ?? aula["Unidade de execução"] ?? ''}</td>
          <td>${aula.turno ?? aula["Turno"] ?? ''}</td>
          <td>${aula.inscritosNoTurno ?? aula["Inscritos no turno"] ?? ''}</td>
          <td>${aula.diaSemana ?? aula["Dia da Semana"] ?? ''}</td>
          <td>${(aula.inicio ?? aula["Início"] ?? '') + ' / ' + (aula.fim ?? aula["Fim"] ?? '')}</td>
          <td><strong>${salaNome}</strong></td>
          <td>${salaedifi}</td>
        </tr>
      `;
     });

     html += `
            </tbody>
          </table>
        </div>
      </div>
    `;

     resultDiv.innerHTML += html;
   });
 }

// ================================
// 14) RENDER INICIAL
// ================================
renderVars();
renderGoals();
renderConstraints();
renderAtribuicoes();


