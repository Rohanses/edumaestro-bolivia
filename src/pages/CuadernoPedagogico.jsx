import { useEffect, useMemo, useState } from "react";
import { Link } from "react-router-dom";
import * as pdfjsLib from "pdfjs-dist";
import pdfWorkerUrl from "pdfjs-dist/build/pdf.worker.min.mjs?url";
import * as XLSX from "xlsx-js-style";
import { jsPDF } from "jspdf";
import autoTable from "jspdf-autotable";
import { useAuth } from "../hooks/useAuth.js";
import { usePDC } from "../hooks/usePDC.js";
import { track } from "../lib/analytics.js";
import {
  agruparRangos,
  expandirRango,
  fechasDeClase,
  fechasSinClase,
  feriadosNacionales,
  rangosOficiales,
  rangosPorDefecto,
} from "../lib/calendarioEscolar.js";
import { agregarCurso, cursoDesdeTexto } from "../lib/listaPegada.js";
import { useRecarga } from "../hooks/recargaContext.js";
import { useToast } from "../components/ui/Toast.jsx";
import { creditosDe, esIlimitado } from "../lib/planes.js";
import { gastarCreditos } from "../lib/herramientasQueries.js";
import { parseSieLines, normalizeText, slug } from "../lib/sieParser.js";

// Exportar el cuaderno cuesta créditos. Los créditos desbloquean la LISTA
// cargada actual e incluyen ambos formatos (Excel y PDF) y las re-descargas;
// cargar una lista SIE nueva vuelve a cobrar. El plan ilimitado exporta gratis.
const COSTO_CUADERNO = 5;

pdfjsLib.GlobalWorkerOptions.workerSrc = pdfWorkerUrl;

const SYSTEM_OPTIONS = [
  { value: "regular", label: "Educación Regular" },
  { value: "epja", label: "Educación Alternativa - EPJA" },
  { value: "especial", label: "Educación Especial" },
];

const WEEKDAYS = [
  { value: 1, short: "Lun", label: "Lunes" },
  { value: 2, short: "Mar", label: "Martes" },
  { value: 3, short: "Mié", label: "Miércoles" },
  { value: 4, short: "Jue", label: "Jueves" },
  { value: 5, short: "Vie", label: "Viernes" },
  { value: 6, short: "Sáb", label: "Sábado" },
  { value: 0, short: "Dom", label: "Domingo" },
];

const INITIAL_CONFIG = {
  gestion: "2026",
  sistema: "regular",
  distrito: "",
  institucion: "",
  codigo: "",
  director: "",
  maestro: "",
  area: "",
  // Sólo lo que el maestro cambió de las fechas de cada periodo; lo demás sale
  // de la RM (ver calendarioEscolar.js).
  rangos: {},
  diasClase: [],
  horarioPorCurso: false,
  sinClase: [],
  feriadosQuitados: [],
};

const XLSX_COLORS = {
  navy: "1F4E78",
  blue: "D9EAF7",
  slate: "E2E8F0",
  white: "FFFFFF",
  text: "1F2937",
  pending: "FFF2CC",
};

function parseDateInput(value) {
  if (!value) return null;
  const iso = value.match(/^(\d{4})-(\d{2})-(\d{2})$/);
  if (iso) {
    const date = new Date(Number(iso[1]), Number(iso[2]) - 1, Number(iso[3]));
    return Number.isNaN(date.getTime()) ? null : date;
  }
  const local = value.match(/^(\d{1,2})[/-](\d{1,2})[/-](\d{4})$/);
  if (local) {
    const date = new Date(Number(local[3]), Number(local[2]) - 1, Number(local[1]));
    return Number.isNaN(date.getTime()) ? null : date;
  }
  return null;
}

function toIsoDate(date) {
  const year = date.getFullYear();
  const month = String(date.getMonth() + 1).padStart(2, "0");
  const day = String(date.getDate()).padStart(2, "0");
  return `${year}-${month}-${day}`;
}

function formatDate(dateValue) {
  const date = dateValue instanceof Date ? dateValue : parseDateInput(dateValue);
  if (!date) return "__/__/__";
  return new Intl.DateTimeFormat("es-BO", {
    day: "2-digit",
    month: "2-digit",
  }).format(date);
}

function getPeriods(system) {
  if (system === "epja") {
    return [
      { id: "semestre-1", label: "Semestre 1" },
      { id: "semestre-2", label: "Semestre 2" },
    ];
  }
  return [
    { id: "trimestre-1", label: "Trimestre 1" },
    { id: "trimestre-2", label: "Trimestre 2" },
    { id: "trimestre-3", label: "Trimestre 3" },
  ];
}

function levelCategory(level) {
  const value = normalizeText(level).toLowerCase();
  if (value.includes("secundaria")) return "secundaria";
  if (value.includes("primaria")) return "primaria";
  if (value.includes("inicial")) return "inicial";
  if (value.includes("especial")) return "especial";
  if (value.includes("alternativa") || value.includes("epja")) return "epja";
  return "otro";
}

function detectSystem(groups) {
  const levels = groups.map((group) => normalizeText(group.level).toLowerCase()).join(" ");
  if (levels.includes("alternativa") || levels.includes("epja")) return "epja";
  if (levels.includes("especial")) return "especial";
  return "regular";
}


async function extractPdfLines(file) {
  const bytes = new Uint8Array(await file.arrayBuffer());
  const pdf = await pdfjsLib.getDocument({ data: bytes }).promise;
  const lines = [];

  for (let pageNumber = 1; pageNumber <= pdf.numPages; pageNumber += 1) {
    const page = await pdf.getPage(pageNumber);
    const content = await page.getTextContent();
    const rows = new Map();

    for (const item of content.items) {
      const text = normalizeText(item.str);
      if (!text) continue;
      const x = Number(item.transform?.[4] || 0);
      const y = Math.round(Number(item.transform?.[5] || 0) * 2) / 2;
      if (!rows.has(y)) rows.set(y, []);
      rows.get(y).push({ x, text });
    }

    const pageLines = [...rows.entries()]
      .sort((a, b) => b[0] - a[0])
      .map(([, items]) => items.sort((a, b) => a.x - b.x).map((item) => item.text).join(" "));
    lines.push(...pageLines);
  }

  return lines;
}

async function readInputFile(file) {
  const extension = file.name.split(".").pop()?.toLowerCase();
  if (extension === "pdf") return extractPdfLines(file);
  if (extension === "md" || extension === "markdown" || file.type.startsWith("text/")) {
    return (await file.text()).split(/\r?\n/);
  }
  throw new Error("Formato no compatible. Utiliza un archivo PDF o Markdown (.md).");
}

function safeFileName(value) {
  return slug(value || "cuaderno-pedagogico") || "cuaderno-pedagogico";
}

function pending(value) {
  return normalizeText(value) || "PENDIENTE DE VALIDACIÓN";
}

function sheetTitleStyle() {
  return {
    font: { bold: true, color: { rgb: XLSX_COLORS.white }, sz: 16 },
    fill: { fgColor: { rgb: XLSX_COLORS.navy } },
    alignment: { horizontal: "center", vertical: "center" },
  };
}

function sheetHeaderStyle() {
  return {
    font: { bold: true, color: { rgb: XLSX_COLORS.white } },
    fill: { fgColor: { rgb: XLSX_COLORS.navy } },
    alignment: { horizontal: "center", vertical: "center", wrapText: true },
    border: {
      top: { style: "thin", color: { rgb: XLSX_COLORS.slate } },
      bottom: { style: "thin", color: { rgb: XLSX_COLORS.slate } },
      left: { style: "thin", color: { rgb: XLSX_COLORS.slate } },
      right: { style: "thin", color: { rgb: XLSX_COLORS.slate } },
    },
  };
}

function sheetBodyStyle() {
  return {
    font: { color: { rgb: XLSX_COLORS.text }, sz: 10 },
    alignment: { vertical: "center", wrapText: false },
    border: {
      top: { style: "thin", color: { rgb: XLSX_COLORS.slate } },
      bottom: { style: "thin", color: { rgb: XLSX_COLORS.slate } },
      left: { style: "thin", color: { rgb: XLSX_COLORS.slate } },
      right: { style: "thin", color: { rgb: XLSX_COLORS.slate } },
    },
  };
}

function makeStyledSheet(rows, options = {}) {
  const sheet = XLSX.utils.aoa_to_sheet(rows);
  const range = XLSX.utils.decode_range(sheet["!ref"] || "A1:A1");
  const titleRows = new Set(options.titleRows || [0]);
  const headerRows = new Set(options.headerRows || []);
  const pendingRows = new Set(options.pendingRows || []);

  for (let row = range.s.r; row <= range.e.r; row += 1) {
    for (let column = range.s.c; column <= range.e.c; column += 1) {
      const address = XLSX.utils.encode_cell({ r: row, c: column });
      if (!sheet[address]) continue;
      if (titleRows.has(row)) sheet[address].s = sheetTitleStyle();
      else if (headerRows.has(row)) sheet[address].s = sheetHeaderStyle();
      else {
        sheet[address].s = sheetBodyStyle();
        if (pendingRows.has(row)) {
          sheet[address].s.fill = { fgColor: { rgb: XLSX_COLORS.pending } };
        }
      }
    }
  }

  sheet["!cols"] = options.widths?.map((width) => ({ wch: width })) || [];
  sheet["!merges"] = options.merges || [];
  sheet["!freeze"] = options.freeze || undefined;
  return sheet;
}

function addCoverSheet(workbook, config, data, selectedGroups) {
  const rows = [
    ["CUADERNO PEDAGÓGICO DIGITAL", ""],
    ["Sistema Educativo Plurinacional de Bolivia", ""],
    ["", ""],
    ["GESTIÓN", config.gestion],
    ["SISTEMA", SYSTEM_OPTIONS.find((item) => item.value === config.sistema)?.label || config.sistema],
    ["UNIDAD EDUCATIVA / CEA", pending(config.institucion || data.institution.name)],
    ["CÓDIGO", pending(config.codigo || data.institution.code)],
    ["DISTRITO", pending(config.distrito)],
    ["DIRECTOR/A", pending(config.director)],
    ["MAESTRO/A", pending(config.maestro)],
    ["ÁREA / MATERIA", pending(config.area)],
    ["CURSOS SELECCIONADOS", selectedGroups.length],
    ["ESTUDIANTES", selectedGroups.reduce((sum, group) => sum + group.students.length, 0)],
    ["ARCHIVO FUENTE", data.fileName],
  ];
  const sheet = makeStyledSheet(rows, {
    titleRows: [0, 1],
    pendingRows: rows
      .map((row, index) => (String(row[1]).includes("PENDIENTE") ? index : -1))
      .filter((index) => index >= 0),
    widths: [28, 52],
    merges: [
      { s: { r: 0, c: 0 }, e: { r: 0, c: 1 } },
      { s: { r: 1, c: 0 }, e: { r: 1, c: 1 } },
    ],
  });
  XLSX.utils.book_append_sheet(workbook, sheet, "PORTADA");
}

function addConfigurationSheet(workbook, config, selectedGroups, groupDays, calendarMap, periods) {
  const rows = [
    ["CONFIGURACIÓN Y CALENDARIO DE CLASES", "", "", "", ""],
    ["Campo", "Valor", "", "", ""],
    ["Sistema", SYSTEM_OPTIONS.find((item) => item.value === config.sistema)?.label],
    ...periods.map((period) => {
      const r = config.rangosEfectivos?.[period.id] || {};
      return [period.label, r.inicio ? `${formatDate(r.inicio)} al ${formatDate(r.fin)}` : pending("")];
    }),
    ["Fechas sin clase", `${config.totalSinClase || 0} (feriados nacionales y las agregadas)`],
    ["", "", "", "", ""],
    ["Curso", "Días de clase", ...periods.map((period) => `Clases · ${period.label}`)],
  ];
  const filaCursos = rows.length - 1;
  selectedGroups.forEach((group) => {
    rows.push([
      group.label,
      (groupDays[group.id] || []).map((day) => WEEKDAYS.find((item) => item.value === day)?.label).join(", "),
      ...periods.map((period) => calendarMap[group.id]?.[period.id]?.length || 0),
    ]);
  });
  const sheet = makeStyledSheet(rows, {
    titleRows: [0],
    headerRows: [1, filaCursos],
    widths: [42, 24, ...periods.map(() => 18)],
    merges: [{ s: { r: 0, c: 0 }, e: { r: 0, c: 4 } }],
    freeze: { xSplit: 0, ySplit: filaCursos + 1 },
  });
  XLSX.utils.book_append_sheet(workbook, sheet, "CONFIGURACION");
}

function addFiliationSheet(workbook, selectedGroups, config) {
  const NCOL = 14;
  const rows = [
    ["HOJA DE FILIACIÓN", ...Array(NCOL - 1).fill("")],
    ["N°", "CURSO", "RUDE", "C.I.", "APELLIDOS Y NOMBRES", "GÉN.", "FECHA NAC.", "EDAD", "PP.FF. / TUTOR", "PARENTESCO", "TELÉFONO", "DIRECCIÓN", "TURNO", "MATRÍCULA"],
  ];
  let number = 1;
  selectedGroups.forEach((group) => {
    group.students.forEach((student) => {
      rows.push([
        number,
        `${student.grade}° ${student.parallel}`,
        `⁠${student.rude}`,
        `⁠${student.ci}`,
        student.name,
        student.gender,
        student.birthDate,
        edadDe(student.birthDate, config?.gestion),
        "",
        "",
        "",
        "",
        student.shift,
        student.enrollment,
      ]);
      number += 1;
    });
  });
  const sheet = makeStyledSheet(rows, {
    titleRows: [0],
    headerRows: [1],
    widths: [6, 10, 20, 15, 34, 7, 18, 6, 26, 14, 14, 28, 12, 18],
    merges: [{ s: { r: 0, c: 0 }, e: { r: 0, c: NCOL - 1 } }],
    freeze: { xSplit: 5, ySplit: 2 },
  });
  XLSX.utils.book_append_sheet(workbook, sheet, "FILIACION");
}

function addAttendanceSheet(workbook, period, selectedGroups, calendarMap, config) {
  const EXTRA = 28;
  const rows = [[`REGISTRO DE ASISTENCIA - ${period.label.toUpperCase()}`, ...Array(EXTRA).fill("")]];
  const headerRows = [];
  const titleRows = [0];
  const bloques = []; // { b0: fila superior del formulario, nd }

  selectedGroups.forEach((group) => {
    titleRows.push(rows.length);
    rows.push([`${group.label} | Turno ${group.shift} | ${pending(config.area)}`, ...Array(EXTRA).fill("")]);
    const dates = calendarMap[group.id]?.[period.id] || [];
    const vacias = () => [...dates.map(() => ""), "", "", "", "", ""];
    const b0 = rows.length;
    // Bloque-formulario apilado (4 filas) a la izquierda; las columnas de fecha
    // y de contadores se combinan en vertical a lo alto de estas 4 filas.
    rows.push([`CAMPO: ______________________________`, "", "", "", "", ...vacias()]);
    rows.push([`ÁREA: ${pending(config.area)}`, "", "", "", "", ...vacias()]);
    rows.push([`AÑO DE ESCOLARIDAD: ${group.grade}°   PARALELO: ${group.parallel}   TURNO: ${group.shift}`, "", "", "", "", ...vacias()]);
    rows.push(["ACTIVIDAD / TEMA DEL DÍA  (anótelo en vertical arriba de cada fecha)", "", "", "", "", ...vacias()]);
    bloques.push({ b0, nd: dates.length });
    headerRows.push(rows.length);
    rows.push(["N°", "RUDE", "C.I.", "APELLIDOS Y NOMBRES", "G.", ...dates.map(formatDate), "A", "F", "R", "L", "DÍAS"]);
    group.students.forEach((student, index) => {
      rows.push([
        index + 1,
        `⁠${student.rude}`,
        `⁠${student.ci}`,
        student.name,
        student.gender,
        ...dates.map(() => ""),
        "", "", "", "", "",
      ]);
    });
  });

  const maxDates = Math.max(
    1,
    ...selectedGroups.map((group) => calendarMap[group.id]?.[period.id]?.length || 0),
  );
  const lastColumn = 9 + maxDates;
  const merges = titleRows.map((row) => ({ s: { r: row, c: 0 }, e: { r: row, c: lastColumn } }));
  bloques.forEach(({ b0, nd: ndB }) => {
    // Cada renglón del formulario ocupa las 5 primeras columnas.
    for (let k = 0; k < 4; k += 1) merges.push({ s: { r: b0 + k, c: 0 }, e: { r: b0 + k, c: 4 } });
    // Cada fecha y cada contador: una celda alta (4 filas) para escribir/leer vertical.
    for (let c = 5; c <= 9 + ndB; c += 1) merges.push({ s: { r: b0, c }, e: { r: b0 + 3, c } });
  });
  const sheet = makeStyledSheet(rows, {
    titleRows,
    headerRows,
    widths: [6, 20, 15, 34, 6, ...Array(maxDates).fill(7), 7, 7, 7, 7, 9],
    merges,
    freeze: { xSplit: 5, ySplit: 1 },
  });

  // Totales A/F/R/L y días por estudiante.
  let nd = 0;
  rows.forEach((row, r) => {
    if (row[0] === "N°") { nd = row.length - 10; return; }
    if (typeof row[0] !== "number" || nd < 1) return;
    const R = r + 1;
    const rng = `${XLSX.utils.encode_col(5)}${R}:${XLSX.utils.encode_col(5 + nd - 1)}${R}`;
    const put = (c, f) => {
      const a = XLSX.utils.encode_col(c) + R;
      sheet[a] = { t: "n", f, v: 0, s: sheet[a]?.s };
    };
    put(5 + nd, `COUNTIF(${rng},"A")`);
    put(6 + nd, `COUNTIF(${rng},"F")`);
    put(7 + nd, `COUNTIF(${rng},"R")`);
    put(8 + nd, `COUNTIF(${rng},"L")`);
    put(9 + nd, `COUNTA(${rng})`);
  });

  // Estilos: formulario apilado a la izquierda + celdas verticales.
  const CONTADORES = ["ASISTENCIAS", "FALTAS", "RETRASOS", "LICENCIAS", "DÍAS TRAB."];
  const rowHeights = [];
  const vert = (extra) => ({ ...extra, alignment: { textRotation: 90, vertical: "bottom", horizontal: "center", wrapText: true } });
  bloques.forEach(({ b0, nd: ndB }) => {
    for (let k = 0; k < 4; k += 1) {
      rowHeights[b0 + k] = { hpt: 22 };
      const la = XLSX.utils.encode_col(0) + (b0 + k + 1);
      if (sheet[la]) sheet[la].s = { ...(sheet[la].s || {}), font: { bold: k === 3, sz: 9 }, alignment: { vertical: "center", horizontal: "left", wrapText: true } };
    }
    // Fechas: celda vertical vacía (para escribir el tema del día).
    for (let c = 5; c < 5 + ndB; c += 1) {
      const a = XLSX.utils.encode_col(c) + (b0 + 1);
      if (!sheet[a]) sheet[a] = { t: "s", v: "" };
      sheet[a].s = vert(sheet[a].s || {});
    }
    // Contadores: palabra completa en vertical.
    CONTADORES.forEach((palabra, i) => {
      const a = XLSX.utils.encode_col(5 + ndB + i) + (b0 + 1);
      sheet[a] = { t: "s", v: palabra, s: vert({ font: { bold: true, sz: 8, color: { rgb: XLSX_COLORS.text } } }) };
    });
  });
  sheet["!rows"] = rowHeights;

  XLSX.utils.book_append_sheet(workbook, sheet, `ASIST ${period.label.match(/\d+/)?.[0] || "1"}`);
}

function addEvaluationSheet(workbook, period, selectedGroups, config) {
  // Desglose por dimensión (RM 0001/2026): Ser(10)=Asist+Resp, Saber(45)=Ev1+Ev2,
  // Hacer(40)=T1+T2, cada uno promediado; + Autoeval(5), Nota(100), Puntos extra
  // y Situación. Encima, una fila de ACTIVIDAD/TEMA en vertical por columna.
  const NCOL = 16;
  const rows = [[`CUADRO DE EVALUACIÓN - ${period.label.toUpperCase()}`, ...Array(NCOL - 1).fill("")]];
  const titleRows = [0];
  const headerRows = [];
  const actRows = [];
  selectedGroups.forEach((group) => {
    titleRows.push(rows.length);
    rows.push([`${group.label} | ${pending(config.area)}`, ...Array(NCOL - 1).fill("")]);
    actRows.push(rows.length);
    rows.push(["ACTIVIDAD / TEMA EVALUADO", ...Array(NCOL - 1).fill("")]);
    headerRows.push(rows.length);
    rows.push([
      "N°", "RUDE", "APELLIDOS Y NOMBRES",
      "SER·ASIST", "SER·RESP", "SER·PROM (10)",
      "SABER·EV1", "SABER·EV2", "SABER·PROM (45)",
      "HACER·T1", "HACER·T2", "HACER·PROM (40)",
      "AUTOEVAL. (5)", "NOTA (100)", "P. EXTRA", "SITUACIÓN",
    ]);
    group.students.forEach((student, index) => {
      rows.push([index + 1, `⁠${student.rude}`, student.name, "", "", "", "", "", "", "", "", "", "", "", "", ""]);
    });
  });
  const merges = titleRows.map((row) => ({ s: { r: row, c: 0 }, e: { r: row, c: NCOL - 1 } }));
  actRows.forEach((row) => merges.push({ s: { r: row, c: 0 }, e: { r: row, c: 2 } }));
  const sheet = makeStyledSheet(rows, {
    titleRows,
    headerRows,
    widths: [6, 20, 34, 9, 9, 12, 9, 9, 12, 9, 9, 12, 12, 12, 10, 16],
    merges,
    freeze: { xSplit: 3, ySplit: 1 },
  });

  // Fórmulas por estudiante.
  rows.forEach((row, r) => {
    if (typeof row[0] !== "number") return;
    const ref = (c) => XLSX.utils.encode_col(c) + (r + 1);
    const put = (c, f, t = "n", v = 0) => {
      const a = XLSX.utils.encode_col(c) + (r + 1);
      sheet[a] = { t, f, v, s: sheet[a]?.s };
    };
    put(5, `IFERROR(AVERAGE(${ref(3)}:${ref(4)}),0)`);
    put(8, `IFERROR(AVERAGE(${ref(6)}:${ref(7)}),0)`);
    put(11, `IFERROR(AVERAGE(${ref(9)}:${ref(10)}),0)`);
    put(13, `${ref(5)}+${ref(8)}+${ref(11)}+${ref(12)}`);
    put(15, `IF(${ref(13)}+${ref(14)}=0,"",IF(${ref(13)}+${ref(14)}>=51,"APROBADO","REPROBADO"))`, "s", "");
  });

  // Rotación vertical + altura de las filas de actividad (sobre las columnas de nota).
  const rowHeights = [];
  actRows.forEach((row) => {
    rowHeights[row] = { hpt: 100 };
    for (let c = 3; c <= 14; c += 1) {
      const a = XLSX.utils.encode_col(c) + (row + 1);
      if (!sheet[a]) sheet[a] = { t: "s", v: "" };
      sheet[a].s = {
        ...(sheet[a].s || {}),
        alignment: { textRotation: 90, vertical: "bottom", horizontal: "center", wrapText: true },
      };
    }
    const la = XLSX.utils.encode_col(0) + (row + 1);
    if (sheet[la]) {
      sheet[la].s = {
        ...(sheet[la].s || {}),
        font: { bold: true, sz: 9 },
        alignment: { vertical: "center", horizontal: "left", wrapText: true },
      };
    }
  });
  sheet["!rows"] = rowHeights;

  XLSX.utils.book_append_sheet(workbook, sheet, `EVAL ${period.label.match(/\d+/)?.[0] || "1"}`);
}

function addCentralizerSheet(workbook, selectedGroups, periods) {
  const rows = [
    ["CENTRALIZADOR DE CALIFICACIONES", "", "", "", "", "", "", "", ""],
    ["N°", "RUDE", "APELLIDOS Y NOMBRES", "CURSO", ...periods.map((period) => period.label), "PROMEDIO FINAL", "OBSERVACIONES"],
  ];
  let number = 1;
  selectedGroups.forEach((group) => {
    group.students.forEach((student) => {
      rows.push([number, `\u2060${student.rude}`, student.name, `${student.grade}° ${student.parallel}`, ...periods.map(() => ""), "", ""]);
      number += 1;
    });
  });
  const totalColumns = 6 + periods.length;
  const sheet = makeStyledSheet(rows, {
    titleRows: [0],
    headerRows: [1],
    widths: [6, 20, 34, 12, ...periods.map(() => 16), 17, 24],
    merges: [{ s: { r: 0, c: 0 }, e: { r: 0, c: totalColumns - 1 } }],
    freeze: { xSplit: 4, ySplit: 2 },
  });
  XLSX.utils.book_append_sheet(workbook, sheet, "CENTRALIZADOR");
}

function addProgressSheet(workbook, selectedGroups, config) {
  const rows = [
    ["AVANCE CURRICULAR / MODULAR", "", "", "", "", "", "", "", ""],
    ["FECHA", "CURSO", "CAMPO / ÁREA", "CONTENIDO", "OBJETIVO", "ACTIVIDAD", "EVIDENCIA", "ESTADO", "OBSERVACIONES"],
  ];
  selectedGroups.forEach((group) => {
    for (let index = 0; index < 5; index += 1) {
      rows.push(["", group.label, pending(config.area), "", "", "", "", "PENDIENTE", ""]);
    }
  });
  const sheet = makeStyledSheet(rows, {
    titleRows: [0],
    headerRows: [1],
    widths: [13, 34, 28, 30, 30, 28, 24, 14, 24],
    merges: [{ s: { r: 0, c: 0 }, e: { r: 0, c: 8 } }],
    freeze: { xSplit: 2, ySplit: 2 },
  });
  XLSX.utils.book_append_sheet(workbook, sheet, "AVANCE CURRICULAR");
}

function addStatisticsSheet(workbook, selectedGroups) {
  const rows = [
    ["CUADRO ESTADÍSTICO", "", "", "", "", ""],
    ["CURSO", "MUJERES", "VARONES", "TOTAL", "EFECTIVOS", "OTROS ESTADOS"],
  ];
  let womenTotal = 0;
  let menTotal = 0;
  let studentsTotal = 0;
  let effectiveTotal = 0;
  selectedGroups.forEach((group) => {
    const women = group.students.filter((student) => student.gender === "F").length;
    const men = group.students.filter((student) => student.gender === "M").length;
    const effective = group.students.filter((student) => student.enrollment === "EFECTIVO").length;
    rows.push([group.label, women, men, group.students.length, effective, group.students.length - effective]);
    womenTotal += women;
    menTotal += men;
    studentsTotal += group.students.length;
    effectiveTotal += effective;
  });
  rows.push(["TOTAL GENERAL", womenTotal, menTotal, studentsTotal, effectiveTotal, studentsTotal - effectiveTotal]);
  const sheet = makeStyledSheet(rows, {
    titleRows: [0, rows.length - 1],
    headerRows: [1],
    widths: [42, 14, 14, 14, 14, 18],
    merges: [{ s: { r: 0, c: 0 }, e: { r: 0, c: 5 } }],
  });
  XLSX.utils.book_append_sheet(workbook, sheet, "ESTADISTICAS");
}

function addPendingSheet(workbook, config, data) {
  const candidates = [
    ["Distrito", config.distrito],
    ["Unidad educativa / CEA", config.institucion || data.institution.name],
    ["Código SIE", config.codigo || data.institution.code],
    ["Director/a", config.director],
    ["Maestro/a", config.maestro],
    ["Área / materia", config.area],
  ].filter(([, value]) => !normalizeText(value));
  const rows = [
    ["DATOS PENDIENTES DE COMPLETAR", "", ""],
    ["N°", "DATO", "ESTADO"],
    ...candidates.map(([label], index) => [index + 1, label, "PENDIENTE DE VALIDACIÓN"]),
  ];
  if (rows.length === 2) rows.push([1, "Ninguno", "COMPLETO"]);
  const sheet = makeStyledSheet(rows, {
    titleRows: [0],
    headerRows: [1],
    pendingRows: rows.slice(2).map((_, index) => index + 2),
    widths: [7, 30, 30],
    merges: [{ s: { r: 0, c: 0 }, e: { r: 0, c: 2 } }],
  });
  XLSX.utils.book_append_sheet(workbook, sheet, "PENDIENTES");
}

function addRulesSheet(workbook, data) {
  const rows = [
    ["REFERENCIAS Y REGLAS DE USO", ""],
    ["Elemento", "Detalle"],
    ["Archivo fuente", data.fileName],
    ["Asistencia", "Las columnas usan fechas reales de clase; no se emplean etiquetas S01, S02, etc."],
    ["Clave sugerida", "A = asistencia; F = falta; R = retraso; L = licencia."],
    ["Datos faltantes", "Se mantienen como PENDIENTE DE VALIDACIÓN; el programa no inventa información."],
    ["PDF escaneado", "Si el documento no tiene texto seleccionable, debe aplicarse OCR antes de cargarlo."],
  ];
  const sheet = makeStyledSheet(rows, {
    titleRows: [0],
    headerRows: [1],
    widths: [25, 95],
    merges: [{ s: { r: 0, c: 0 }, e: { r: 0, c: 1 } }],
  });
  XLSX.utils.book_append_sheet(workbook, sheet, "NORMATIVA");
}

function exportWorkbook({ config, data, selectedGroups, groupDays, calendarMap, periods }) {
  const workbook = XLSX.utils.book_new();
  addCoverSheet(workbook, config, data, selectedGroups);
  addConfigurationSheet(workbook, config, selectedGroups, groupDays, calendarMap, periods);
  addFiliationSheet(workbook, selectedGroups, config);
  periods.forEach((period) => {
    addAttendanceSheet(workbook, period, selectedGroups, calendarMap, config);
    addEvaluationSheet(workbook, period, selectedGroups, config);
  });
  addCentralizerSheet(workbook, selectedGroups, periods);
  addProgressSheet(workbook, selectedGroups, config);
  addStatisticsSheet(workbook, selectedGroups);
  addPendingSheet(workbook, config, data);
  addRulesSheet(workbook, data);

  const institution = config.institucion || data.institution.name || "institucion";
  XLSX.writeFile(workbook, `cuaderno-pedagogico-${safeFileName(institution)}-${config.gestion}.xlsx`);
}

// Paleta del cuaderno (tomada del PDF de referencia): banda de título azul
// marino, cabeceras celestes, bandas suaves por sección y rayado de filas.
const COLOR = {
  navy: [31, 78, 120], // #1f4e78
  headBlue: [217, 234, 247], // #d9eaf7
  bandBlue: [221, 235, 247], // #ddebf7
  bandGreen: [226, 240, 217], // #e2f0d9
  bandAmber: [255, 242, 204], // #fff2cc
  text: [31, 41, 55], // #1f2937
  white: [255, 255, 255],
  muted: [102, 112, 133], // #667085
  stripe: [246, 249, 252],
  line: [203, 213, 225],
};

// Estilos comunes de tabla: cabecera celeste con texto oscuro + rayado suave.
const TABLA_HEAD = { fillColor: COLOR.headBlue, textColor: COLOR.text, fontStyle: "bold", lineColor: COLOR.line };
const TABLA_ALT = { fillColor: COLOR.stripe };

function pdfHeader(doc, title, subtitle = "") {
  const width = doc.internal.pageSize.getWidth();
  doc.setFillColor(...COLOR.navy);
  doc.rect(10, 10, width - 20, 12, "F");
  doc.setTextColor(...COLOR.white);
  doc.setFont("helvetica", "bold");
  doc.setFontSize(13);
  doc.text(title, width / 2, 18, { align: "center" });
  doc.setTextColor(...COLOR.muted);
  doc.setFont("helvetica", "normal");
  doc.setFontSize(8);
  if (subtitle) doc.text(subtitle, width / 2, 27, { align: "center" });
}

// Edad aproximada a la gestión, a partir del año de la fecha de nacimiento.
function edadDe(birthDate, gestion) {
  const y = String(birthDate).match(/(\d{4})/);
  if (!y) return "";
  const e = Number(gestion) - Number(y[1]);
  return e > 0 && e < 120 ? String(e) : "";
}

// Día(s) programado(s) de un curso, legible (ej. "Lunes, Miércoles").
function diasLabel(groupDays, groupId) {
  const dias = groupDays?.[groupId] || [];
  return (
    dias
      .map((d) => WEEKDAYS.find((w) => w.value === d)?.label)
      .filter(Boolean)
      .join(", ") || "—"
  );
}

// Renderiza una sección (asistencia/evaluación de un trimestre) apilando los
// cursos como sub-bloques en páginas compartidas: los cursos con pocos
// estudiantes se agrupan en la misma hoja y solo se salta de página cuando no
// cabe. El encabezado de sección se re-dibuja en cada página (didDrawPage).
function seccionFlujo(doc, titulo, subtitulo, bloques, band = COLOR.bandBlue) {
  const alto = doc.internal.pageSize.getHeight();
  const ancho = doc.internal.pageSize.getWidth();
  let y = 0;
  let nivelActual = null;

  // Abre una página nueva con el encabezado de sección y el divisor del nivel.
  // Cada NIVEL (Inicial/Primaria/Secundaria) empieza en su propia hoja: al
  // agrupar cursos con pocos estudiantes NUNCA se mezclan niveles distintos.
  const abrirPaginaNivel = (nivel) => {
    doc.addPage("a4", "landscape");
    pdfHeader(doc, titulo, subtitulo);
    doc.setFont("helvetica", "bold");
    doc.setFontSize(9.5);
    doc.setTextColor(...COLOR.navy);
    doc.text(`NIVEL: ${nivel.toUpperCase()}`, 10, 31);
    doc.setDrawColor(...COLOR.navy);
    doc.setLineWidth(0.4);
    doc.line(10, 32.5, ancho - 10, 32.5);
    y = 39;
  };

  for (const b of bloques) {
    if (b.level !== nivelActual) {
      abrirPaginaNivel(b.level); // cambio de nivel → hoja nueva
      nivelActual = b.level;
    } else if (y + 20 > alto - 12) {
      abrirPaginaNivel(b.level); // continuación del MISMO nivel en otra hoja
    }
    // Banda de color por curso con su etiqueta.
    doc.setFillColor(...band);
    doc.rect(10, y - 4, ancho - 20, 6, "F");
    doc.setFont("helvetica", "bold");
    doc.setFontSize(8);
    doc.setTextColor(...COLOR.text);
    doc.text(b.subHeader, 12, y);
    autoTable(doc, {
      startY: y + 3.5,
      margin: { top: 30, bottom: 12, left: 10, right: 10 },
      theme: "grid",
      head: b.head,
      body: b.body,
      styles: b.styles,
      headStyles: TABLA_HEAD,
      alternateRowStyles: TABLA_ALT,
      columnStyles: b.columnStyles,
      didParseCell: b.didParseCell,
      didDrawCell: b.didDrawCell,
      didDrawPage: () => pdfHeader(doc, titulo, subtitulo),
    });
    y = doc.lastAutoTable.finalY + 7;
  }
}

function exportPdf({ config, data, selectedGroups, groupDays, calendarMap, periods }) {
  const doc = new jsPDF({ orientation: "landscape", unit: "mm", format: "a4" });
  const institution = config.institucion || data.institution.name || "PENDIENTE DE VALIDACIÓN";
  const totalEst = selectedGroups.reduce((sum, group) => sum + group.students.length, 0);

  // Orden estable por NIVEL (Inicial → Primaria → Secundaria → …) y luego por
  // grado/paralelo, para que los cursos de un mismo nivel queden contiguos y el
  // agrupado por nivel funcione sin importar el orden de selección.
  const rankNivel = (lvl) =>
    ({ inicial: 0, primaria: 1, secundaria: 2, especial: 3, epja: 4 })[levelCategory(lvl)] ?? 5;
  const grupos = [...selectedGroups].sort(
    (a, b) =>
      rankNivel(a.level) - rankNivel(b.level) ||
      Number(a.grade) - Number(b.grade) ||
      String(a.parallel).localeCompare(String(b.parallel)),
  );

  // 1) Portada
  pdfHeader(doc, "CUADERNO PEDAGÓGICO DIGITAL", `${institution} - Gestión ${config.gestion}`);
  autoTable(doc, {
    startY: 34,
    theme: "grid",
    head: [["Campo", "Información"]],
    body: [
      ["Sistema", SYSTEM_OPTIONS.find((item) => item.value === config.sistema)?.label],
      ["Código SIE", pending(config.codigo || data.institution.code)],
      ["Distrito", pending(config.distrito)],
      ["Director/a", pending(config.director)],
      ["Maestro/a", pending(config.maestro)],
      ["Área / materia", pending(config.area)],
      ["Cursos consolidados", selectedGroups.length],
      ["Estudiantes", totalEst],
      ["Archivo fuente", data.fileName],
    ],
    styles: { fontSize: 8, cellPadding: 2 },
    headStyles: TABLA_HEAD,
    alternateRowStyles: TABLA_ALT,
  });

  // 2) Configuración y calendario
  doc.addPage("a4", "landscape");
  pdfHeader(
    doc,
    "CONFIGURACIÓN Y CALENDARIO DE CLASES",
    periods
      .map((p) => {
        const r = config.rangosEfectivos?.[p.id] || {};
        return r.inicio ? `${p.label}: ${formatDate(r.inicio)} al ${formatDate(r.fin)}` : p.label;
      })
      .join(" · "),
  );
  autoTable(doc, {
    startY: 34,
    theme: "grid",
    head: [["Curso", "Día(s) programado(s)", ...periods.map((p) => p.label)]],
    body: grupos.map((group) => [
      group.label,
      diasLabel(groupDays, group.id),
      ...periods.map((p) => calendarMap[group.id]?.[p.id]?.length || 0),
    ]),
    styles: { fontSize: 8, cellPadding: 1.6 },
    headStyles: TABLA_HEAD,
    alternateRowStyles: TABLA_ALT,
  });

  // 3) Filiación por curso (separada por nivel) con datos del estudiante y tutor.
  const bloquesFil = grupos.map((group) => ({
    level: group.level,
    subHeader: `${group.label} | Turno ${group.shift} | ${group.students.length} estudiante(s)`,
    head: [
      ["N°", "Apellidos y nombres", "Gén.", "C.I.", "RUDE", "Fecha nac.", "Edad", "PP.FF. / Tutor", "Parent.", "Teléfono", "Dirección", "Matrícula"],
    ],
    body: group.students.map((student, index) => [
      index + 1,
      student.name,
      student.gender,
      student.ci,
      student.rude,
      student.birthDate,
      edadDe(student.birthDate, config.gestion),
      "",
      "",
      "",
      "",
      student.enrollment,
    ]),
    styles: { fontSize: 5.5, cellPadding: 0.8, overflow: "linebreak" },
    columnStyles: {
      1: { cellWidth: 32, halign: "left" },
      4: { cellWidth: 26 },
      7: { halign: "left" },
      10: { halign: "left" },
    },
  }));
  seccionFlujo(
    doc,
    "HOJA DE FILIACIÓN - POR CURSO",
    "Datos del estudiante y del apoderado (los campos vacíos los completa el maestro)",
    bloquesFil,
    COLOR.bandBlue,
  );

  // 4) Asistencia por período: cada curso con sus fechas + totales A/F/R/L y días.
  const CONTADOR_PALABRAS = ["ASISTENCIAS", "FALTAS", "RETRASOS", "LICENCIAS", "DÍAS TRAB."];
  periods.forEach((period) => {
    const bloques = grupos.map((group) => {
      const dates = calendarMap[group.id]?.[period.id] || [];
      return {
        level: group.level,
        subHeader: `${group.label} | ${diasLabel(groupDays, group.id)} | Turno ${group.shift} | ${group.students.length} estudiante(s)`,
        // Cabecera de 2 filas. La 1ª (alta) aprovecha el espacio como el ejemplo:
        //  · sobre N°/Apellidos → CAMPO, ÁREA y el título de ACTIVIDAD.
        //  · sobre cada fecha → espacio vertical vacío para el tema del día.
        //  · sobre cada contador → su palabra completa en vertical (didDrawCell).
        head: [
          [
            {
              content: `CAMPO: ______________________\nÁREA: ${pending(config.area)}\nAÑO DE ESCOLARIDAD: ${group.grade}°   PARALELO: ${group.parallel}   TURNO: ${group.shift}\nACTIVIDAD / TEMA DEL DÍA (vertical arriba de cada fecha →)`,
              colSpan: 3,
              styles: { halign: "left", valign: "top", fontSize: 5.5 },
            },
            ...dates.map(() => ""),
            "",
            "",
            "",
            "",
            "",
          ],
          ["N°", "Apellidos y nombres", "G.", ...dates.map(formatDate), "A", "F", "R", "L", "Días"],
        ],
        body: group.students.map((student, index) => [
          index + 1,
          student.name,
          student.gender,
          ...dates.map(() => ""),
          "",
          "",
          "",
          "",
          "",
        ]),
        styles: { fontSize: 5.6, cellPadding: 1, halign: "center" },
        columnStyles: { 1: { cellWidth: 44, halign: "left" } },
        // La 1ª fila de cabecera es alta (espacio para escribir/leer vertical).
        didParseCell: (d) => {
          if (d.section === "head" && d.row.index === 0) {
            d.cell.styles.minCellHeight = 30;
            d.cell.styles.valign = "middle";
          }
        },
        // Dibuja las palabras completas de los contadores en VERTICAL (90°)
        // sobre A/F/R/L/Días (las 5 últimas columnas de la fila 0).
        didDrawCell: (d) => {
          if (d.section !== "head" || d.row.index !== 0) return;
          const total = d.table.columns.length;
          const desde = total - 5;
          if (d.column.index < desde) return;
          const palabra = CONTADOR_PALABRAS[d.column.index - desde];
          if (!palabra) return;
          doc.setFont("helvetica", "bold");
          doc.setFontSize(6);
          doc.setTextColor(...COLOR.text);
          doc.text(palabra, d.cell.x + d.cell.width / 2 + 1.6, d.cell.y + d.cell.height - 1.5, {
            angle: 90,
            baseline: "middle",
          });
        },
      };
    });
    seccionFlujo(
      doc,
      "REGISTRO DE ASISTENCIA - TODOS LOS CURSOS",
      `${period.label} · A=asist. F=falta R=retraso L=licencia`,
      bloques,
      COLOR.bandGreen,
    );
  });

  // 5) Evaluación por período (RM 0001/2026, con desglose por dimensión).
  periods.forEach((period) => {
    const bloques = grupos.map((group) => ({
      level: group.level,
      subHeader: `${group.label} | ${group.students.length} estudiante(s)`,
      head: [
        [
          { content: "N°", rowSpan: 2 },
          { content: "Apellidos y nombres", rowSpan: 2 },
          { content: "SER (10)", colSpan: 3 },
          { content: "SABER (45)", colSpan: 3 },
          { content: "HACER (40)", colSpan: 3 },
          { content: "Auto (5)", rowSpan: 2 },
          { content: "Nota (100)", rowSpan: 2 },
          { content: "P. extra", rowSpan: 2 },
          { content: "Situación", rowSpan: 2 },
        ],
        ["Asist.", "Resp.", "Prom.", "Ev. 1", "Ev. 2", "Prom.", "Tema 1", "Tema 2", "Prom."],
      ],
      body: group.students.map((student, index) => [
        index + 1,
        student.name,
        "", "", "", "", "", "", "", "", "", "", "", "", "",
      ]),
      styles: { fontSize: 5.8, cellPadding: 1.1, halign: "center" },
      columnStyles: { 1: { cellWidth: 44, halign: "left" }, 14: { cellWidth: 22 } },
      // Fila de sub-etiquetas alta: espacio vertical arriba de cada columna de
      // nota para anotar (a mano) el tema/actividad evaluado.
      didParseCell: (d) => {
        if (d.section === "head" && d.row.index === 1) {
          d.cell.styles.minCellHeight = 30;
          d.cell.styles.valign = "bottom";
        }
      },
    }));
    seccionFlujo(
      doc,
      "CUADRO DE EVALUACIÓN - TODOS LOS CURSOS",
      `${period.label} · Ser 10 · Saber 45 · Hacer 40 · Autoeval. 5 (RM 0001/2026) · arriba de cada columna: tema evaluado`,
      bloques,
      COLOR.bandAmber,
    );
  });

  // 6) Avance / actividades del docente: registro del desarrollo curricular por
  //    fecha, a página completa (anchos que suman 277 mm = todo el ancho útil).
  const bloquesAct = grupos.map((group) => ({
    level: group.level,
    subHeader: `${group.label} | ${pending(config.area)}`,
    head: [
      ["Fecha", "Campo / Área", "Contenido / Tema", "Objetivo", "Actividad desarrollada", "Evidencia", "Estado", "Observaciones"],
    ],
    body: Array.from({ length: 14 }, () => ["", "", "", "", "", "", "", ""]),
    styles: { fontSize: 7, cellPadding: 1.8, minCellHeight: 7 },
    columnStyles: {
      0: { cellWidth: 20 },
      1: { cellWidth: 28, halign: "left" },
      2: { cellWidth: 38, halign: "left" },
      3: { cellWidth: 43, halign: "left" },
      4: { cellWidth: 54, halign: "left" },
      5: { cellWidth: 34, halign: "left" },
      6: { cellWidth: 22, halign: "left" },
      7: { cellWidth: 38, halign: "left" },
    },
  }));
  seccionFlujo(
    doc,
    "AVANCE / ACTIVIDADES DEL DOCENTE",
    "Registro del desarrollo curricular por fecha (para llenar a mano)",
    bloquesAct,
    COLOR.bandBlue,
  );

  // Pie de página en todas las páginas: etiqueta + numeración.
  const totalPages = doc.getNumberOfPages();
  const w = doc.internal.pageSize.getWidth();
  const h = doc.internal.pageSize.getHeight();
  for (let page = 1; page <= totalPages; page += 1) {
    doc.setPage(page);
    doc.setFont("helvetica", "normal");
    doc.setFontSize(7);
    doc.setTextColor(100, 116, 139);
    doc.text("Cuaderno Pedagógico Digital", 10, h - 6);
    doc.text(`Página ${page} de ${totalPages}`, w - 10, h - 6, { align: "right" });
  }
  doc.save(`cuaderno-pedagogico-${safeFileName(institution)}-${config.gestion}.pdf`);
}

function Field({ label, value, onChange, type = "text", placeholder = "", min, max }) {
  return (
    <label className="flex min-w-0 flex-col gap-1.5 text-sm text-slate-700">
      <span className="font-medium">{label}</span>
      <input
        type={type}
        value={value}
        min={min}
        max={max}
        placeholder={placeholder}
        onChange={(event) => onChange(event.target.value)}
        className="w-full rounded-lg border border-slate-300 bg-card px-3 py-2 text-slate-900 outline-none transition focus:border-primary focus:ring-2 focus:ring-primary/20"
      />
    </label>
  );
}

function Section({ title, description, children }) {
  return (
    <section className="rounded-xl border border-slate-200 bg-card p-4 shadow-sm sm:p-5">
      <div className="mb-4">
        <h2 className="text-base font-semibold text-slate-900">{title}</h2>
        {description ? <p className="mt-1 text-sm text-slate-600">{description}</p> : null}
      </div>
      {children}
    </section>
  );
}

function UploadIcon() {
  return (
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.5" aria-hidden="true" className="h-6 w-6">
      <path strokeLinecap="round" strokeLinejoin="round" d="M12 16.5V4.5m0 0-4.5 4.5M12 4.5l4.5 4.5M4.5 15.75v2.625A2.625 2.625 0 0 0 7.125 21h9.75a2.625 2.625 0 0 0 2.625-2.625V15.75" />
    </svg>
  );
}

function DocumentIcon() {
  return (
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.5" aria-hidden="true" className="h-5 w-5">
      <path strokeLinecap="round" strokeLinejoin="round" d="M19.5 14.25v-2.625a3.375 3.375 0 0 0-3.375-3.375h-1.5A1.125 1.125 0 0 1 13.5 7.125v-1.5A3.375 3.375 0 0 0 10.125 2.25H8.25m0 12.75h7.5m-7.5 3h4.5m-1.5-15.75H5.625c-.621 0-1.125.504-1.125 1.125v17.25c0 .621.504 1.125 1.125 1.125h12.75c.621 0 1.125-.504 1.125-1.125V11.25a9 9 0 0 0-9-9Z" />
    </svg>
  );
}

// ── Guardado LOCAL opcional (solo en este equipo, atado al usuario) ──────────
// Los datos NUNCA van al servidor. Si el docente activa "Guardar en este
// equipo", la lista queda en el localStorage de ESTE navegador bajo su id.
const STORAGE_PREFIX = "cuaderno_pedagogico_v1:";

function leerGuardado(key) {
  if (!key) return null;
  try {
    const raw = localStorage.getItem(key);
    return raw ? JSON.parse(raw) : null;
  } catch {
    return null;
  }
}

function escribirGuardado(key, payload) {
  if (!key) return;
  try {
    localStorage.setItem(key, JSON.stringify(payload));
  } catch {
    /* cuota llena o almacenamiento bloqueado: se ignora en silencio */
  }
}

// Envoltorio: remonta el editor cuando se conoce el id del usuario, para poder
// hidratar el estado inicial desde localStorage sin efectos (evita el warning
// react-hooks/set-state-in-effect que rompería el trinquete del lint).
export default function CuadernoPedagogico() {
  const { profile } = useAuth();
  const userId = profile?.id ?? null;
  return <CuadernoEditor key={userId ?? "anon"} userId={userId} />;
}

function CuadernoEditor({ userId }) {
  const { profile, identidad, refreshProfile } = useAuth();
  const { pdcs, fetchPDCs } = usePDC();
  const { toast } = useToast();
  const { abrirRecarga } = useRecarga();
  const ilimitado = esIlimitado(profile);
  const esAdmin = profile?.rol === "admin";

  const storageKey = userId ? STORAGE_PREFIX + userId : null;
  // Lee el guardado del equipo una sola vez para sembrar el estado inicial.
  const guardado = useMemo(() => leerGuardado(storageKey), [storageKey]);

  // La lista cargada actual ya se pagó: no vuelve a cobrar al re-exportar ni al
  // pedir el otro formato. Se reinicia al cargar una lista SIE distinta.
  const [cuadernoPagado, setCuadernoPagado] = useState(false);
  const [cobrando, setCobrando] = useState(false);
  // Guardado local opt-in (apagado salvo que ya hubiera algo guardado en el equipo).
  const [guardarEnEquipo, setGuardarEnEquipo] = useState(guardado != null);
  const [yaExporto, setYaExporto] = useState(false);

  const [data, setData] = useState(guardado?.data ?? null);
  // Un guardado de antes del calendario por trimestres no trae sus campos: se
  // completan con los de ahora en vez de romper.
  const [config, setConfig] = useState({ ...INITIAL_CONFIG, ...(guardado?.config ?? {}) });
  const [selectedGroupIds, setSelectedGroupIds] = useState(guardado?.selectedGroupIds ?? []);
  const [groupDays, setGroupDays] = useState(guardado?.groupDays ?? {});
  const [calendarMode, setCalendarMode] = useState(guardado?.calendarMode ?? "automatico");
  const [manualDates, setManualDates] = useState(guardado?.manualDates ?? {});
  const [previewGroupId, setPreviewGroupId] = useState("");
  const [previewPeriodId, setPreviewPeriodId] = useState("trimestre-1");
  const [busy, setBusy] = useState(false);
  const [message, setMessage] = useState("");
  const [error, setError] = useState("");
  // Cómo se carga la lista: la nómina del SIE en PDF o pegada a mano.
  const [modoLista, setModoLista] = useState("pdf");
  const [pegado, setPegado] = useState({ nivel: "Secundaria", grado: "", paralelo: "", turno: "Mañana", texto: "" });
  const [sinClaseDesde, setSinClaseDesde] = useState("");
  const [sinClaseHasta, setSinClaseHasta] = useState("");

  // Nadie exportó un cuaderno desde que se registran los cobros (24-08-2026) y
  // no había forma de saber si lo abrían y dónde lo dejaban.
  useEffect(() => {
    track("cuaderno_abierto");
  }, []);

  // El último PDC trae el director y el área, que el perfil no guarda.
  useEffect(() => {
    if (userId) fetchPDCs({ limit: 1, userId });
  }, [fetchPDCs, userId]);

  // Prellenar con lo que la app ya sabe (sólo campos vacíos, sin pisar lo
  // escrito). Ajuste de estado durante el render, sin efecto: el patrón de React
  // para derivar de datos que llegan después.
  const ultimoPdc = pdcs?.[0];
  const fuentePrefill = `${identidad?.id ?? ""}|${ultimoPdc?.id ?? ""}`;
  const [prefillDe, setPrefillDe] = useState(null);
  if ((identidad || ultimoPdc) && prefillDe !== fuentePrefill) {
    setPrefillDe(fuentePrefill);
    setConfig((c) => ({
      ...c,
      institucion: c.institucion || identidad?.unidad_educativa || ultimoPdc?.unidad_educativa || "",
      distrito: c.distrito || identidad?.distrito || ultimoPdc?.distrito || "",
      maestro: c.maestro || identidad?.nombre_completo || ultimoPdc?.maestro || "",
      director: c.director || ultimoPdc?.director || "",
      area: c.area || ultimoPdc?.area || "",
    }));
  }

  // Sincroniza el guardado local (solo ESCRIBE al sistema externo; sin setState).
  useEffect(() => {
    if (!storageKey) return;
    if (guardarEnEquipo && data) {
      escribirGuardado(storageKey, {
        data,
        config,
        selectedGroupIds,
        groupDays,
        calendarMode,
        manualDates,
      });
    } else {
      localStorage.removeItem(storageKey);
    }
  }, [
    storageKey,
    guardarEnEquipo,
    data,
    config,
    selectedGroupIds,
    groupDays,
    calendarMode,
    manualDates,
  ]);

  const periods = useMemo(() => getPeriods(config.sistema), [config.sistema]);
  const selectedGroups = useMemo(
    () => (data?.groups || []).filter((group) => selectedGroupIds.includes(group.id)),
    [data, selectedGroupIds],
  );

  // ── Calendario por trimestres ──
  const rangosDef = useMemo(() => rangosPorDefecto(config.sistema, config.gestion), [config.sistema, config.gestion]);
  const rangos = useMemo(
    () =>
      Object.fromEntries(
        periods.map((period) => [period.id, config.rangos?.[period.id] ?? rangosDef[period.id] ?? { inicio: "", fin: "" }]),
      ),
    [periods, config.rangos, rangosDef],
  );
  const feriados = useMemo(() => feriadosNacionales(config.gestion), [config.gestion]);
  const sinClase = useMemo(
    () => fechasSinClase({ gestion: config.gestion, quitados: config.feriadosQuitados, agregadas: config.sinClase }),
    [config.gestion, config.feriadosQuitados, config.sinClase],
  );
  const diasPorCurso = useMemo(
    () =>
      Object.fromEntries(
        (data?.groups || []).map((group) => [
          group.id,
          config.horarioPorCurso ? groupDays[group.id] || [] : config.diasClase,
        ]),
      ),
    [data, config.horarioPorCurso, config.diasClase, groupDays],
  );

  const automaticCalendar = useMemo(() => {
    const result = {};
    selectedGroups.forEach((group) => {
      result[group.id] = Object.fromEntries(
        periods.map((period) => [
          period.id,
          fechasDeClase({ ...rangos[period.id], dias: diasPorCurso[group.id] || [], sinClase }),
        ]),
      );
    });
    return result;
  }, [selectedGroups, periods, rangos, diasPorCurso, sinClase]);

  const calendarMap = useMemo(() => {
    if (calendarMode === "automatico") return automaticCalendar;
    const result = {};
    selectedGroups.forEach((group) => {
      result[group.id] = {};
      periods.forEach((period) => {
        const key = `${group.id}__${period.id}`;
        result[group.id][period.id] = (manualDates[key] || "")
          .split(/[\s,;]+/)
          .map((item) => parseDateInput(item))
          .filter(Boolean)
          .map(toIsoDate);
      });
    });
    return result;
  }, [automaticCalendar, calendarMode, selectedGroups, periods, manualDates]);

  // Selección de vista previa DERIVADA: si la elegida dejó de ser válida (cambió
  // el sistema o los cursos), cae al primer valor disponible sin usar efectos.
  const previewGroup = selectedGroups.find((group) => group.id === previewGroupId) || selectedGroups[0];
  const previewPeriodEfectivo = periods.some((period) => period.id === previewPeriodId)
    ? previewPeriodId
    : periods[0].id;
  const previewDates = previewGroup ? calendarMap[previewGroup.id]?.[previewPeriodEfectivo] || [] : [];

  function updateConfig(field, value) {
    setConfig((current) => ({ ...current, [field]: value }));
  }

  function nuevaListaCargada() {
    setCuadernoPagado(false); // lista nueva = vuelve a cobrar al exportar
    setYaExporto(false);
  }

  async function handleFile(file) {
    if (!file) return;
    setBusy(true);
    setError("");
    setMessage("");
    nuevaListaCargada();
    const origen = file.name.split(".").pop()?.toLowerCase() || "archivo";
    try {
      const lines = await readInputFile(file);
      const parsed = parseSieLines(lines, file.name);
      setData(parsed);
      const detectedSystem = detectSystem(parsed.groups);
      setConfig((current) => ({
        ...current,
        sistema: detectedSystem,
        // La nómina manda sobre el perfil: es el dato oficial de la unidad.
        institucion: parsed.institution.name || current.institucion,
        codigo: parsed.institution.code || current.codigo,
      }));
      const ids = parsed.groups.map((group) => group.id);
      setSelectedGroupIds(ids);
      setPreviewGroupId(ids[0] || "");
      setManualDates({});
      setMessage(
        parsed.students.length
          ? `Se detectaron ${parsed.students.length} estudiantes en ${parsed.groups.length} curso(s).`
          : "El archivo fue leído, pero no encontramos estudiantes. Prueba pegando la lista.",
      );
      track("cuaderno_lista_cargada", { origen, cursos: parsed.groups.length, estudiantes: parsed.students.length });
    } catch (caughtError) {
      setError(caughtError instanceof Error ? caughtError.message : "No se pudo procesar el archivo.");
      track("cuaderno_lista_error", { origen });
    } finally {
      setBusy(false);
    }
  }

  function agregarListaPegada() {
    const { grupo, descartadas } = cursoDesdeTexto(pegado.texto, pegado);
    if (!grupo.students.length) {
      setError("No encontramos nombres en lo que pegaste. Pon un estudiante por línea.");
      return;
    }
    const nuevo = agregarCurso(data, grupo);
    setData(nuevo);
    nuevaListaCargada();
    setSelectedGroupIds((ids) => [...new Set([...ids, grupo.id])]);
    setPegado((p) => ({ ...p, texto: "", paralelo: "" }));
    setError("");
    setMessage(
      `Se agregó ${grupo.label} con ${grupo.students.length} estudiante(s).` +
        (descartadas ? ` ${descartadas} línea(s) no parecían un nombre y se omitieron.` : "") +
        " Si tienes otro curso, pégalo también.",
    );
    track("cuaderno_lista_cargada", { origen: "pegada", cursos: nuevo.groups.length, estudiantes: grupo.students.length });
  }

  function toggleGroup(groupId) {
    setSelectedGroupIds((current) =>
      current.includes(groupId)
        ? current.filter((id) => id !== groupId)
        : [...current, groupId],
    );
  }

  const alternarDia = (lista, day) => (lista.includes(day) ? lista.filter((d) => d !== day) : [...lista, day]);

  function toggleWeekday(groupId, day) {
    setGroupDays((current) => ({ ...current, [groupId]: alternarDia(current[groupId] || [], day) }));
  }

  function cambiarRango(periodId, campo, valor) {
    setConfig((current) => ({
      ...current,
      rangos: { ...current.rangos, [periodId]: { ...rangos[periodId], [campo]: valor } },
    }));
  }

  function alternarFeriado(fecha) {
    setConfig((current) => {
      const quitados = current.feriadosQuitados || [];
      return {
        ...current,
        feriadosQuitados: quitados.includes(fecha) ? quitados.filter((f) => f !== fecha) : [...quitados, fecha],
      };
    });
  }

  function agregarSinClase() {
    const fechas = expandirRango(sinClaseDesde, sinClaseHasta);
    if (!fechas.length) {
      toast("Elige la fecha (y, si es un periodo, hasta cuándo).", "error");
      return;
    }
    setConfig((current) => ({ ...current, sinClase: [...new Set([...(current.sinClase || []), ...fechas])] }));
    setSinClaseDesde("");
    setSinClaseHasta("");
  }

  function quitarSinClase(desde, hasta) {
    const fuera = new Set(expandirRango(desde, hasta));
    setConfig((current) => ({ ...current, sinClase: (current.sinClase || []).filter((f) => !fuera.has(f)) }));
  }

  function copyAutomaticToManual() {
    const next = {};
    selectedGroups.forEach((group) => {
      periods.forEach((period) => {
        next[`${group.id}__${period.id}`] = (automaticCalendar[group.id]?.[period.id] || []).join(", ");
      });
    });
    setManualDates(next);
    setCalendarMode("manual");
  }

  function validateBeforeExport() {
    if (!data) {
      setError("Primero carga la lista de estudiantes.");
      return false;
    }
    if (!selectedGroups.length) {
      setError("Marca al menos un curso.");
      return false;
    }
    const withoutDates = selectedGroups.some((group) =>
      periods.some((period) => !(calendarMap[group.id]?.[period.id]?.length > 0)),
    );
    if (withoutDates) {
      setError("Hay cursos o periodos sin clases. Elige qué días das clase y revisa las fechas de cada periodo (paso 2).");
      return false;
    }
    setError("");
    return true;
  }

  // Desbloquea la lista actual cobrando los créditos una sola vez. Devuelve
  // true si se puede exportar (ya pagada, ilimitada, o cobro exitoso).
  async function asegurarPago() {
    if (ilimitado || cuadernoPagado) return true;
    if (creditosDe(profile) < COSTO_CUADERNO) {
      toast(
        `Exportar el cuaderno cuesta ${COSTO_CUADERNO} créditos y no te alcanza. Recarga en Suscripción.`,
        "error",
      );
      abrirRecarga('sin-creditos');
      return false;
    }
    setCobrando(true);
    try {
      await gastarCreditos(COSTO_CUADERNO, "cuaderno");
      setCuadernoPagado(true);
      await refreshProfile();
      toast(`Cuaderno desbloqueado · ${COSTO_CUADERNO} créditos usados`, "exito");
      return true;
    } catch (caughtError) {
      const msg = String(caughtError?.message || "");
      toast(
        msg.includes("sin_creditos")
          ? "Te quedaste sin créditos. Recarga en Suscripción."
          : "No se pudo procesar el cobro. Intenta de nuevo.",
        "error",
      );
      return false;
    } finally {
      setCobrando(false);
    }
  }

  // Borra la lista de la app (memoria) y del guardado local si lo hubiera. Los
  // archivos ya descargados NO se tocan (son del docente).
  function limpiarDatos() {
    setData(null);
    setConfig(INITIAL_CONFIG);
    setPrefillDe(null);
    setSelectedGroupIds([]);
    setGroupDays({});
    setManualDates({});
    setCalendarMode("automatico");
    setCuadernoPagado(false);
    setYaExporto(false);
    setMessage("");
    setError("");
    setGuardarEnEquipo(false);
    if (storageKey) localStorage.removeItem(storageKey);
    toast("Datos borrados de la app", "info");
  }

  // Lo que necesitan los exportadores del calendario, ya resuelto.
  const configParaExportar = { ...config, rangosEfectivos: rangos, totalSinClase: sinClase.size };
  const totalEstudiantes = selectedGroups.reduce((sum, group) => sum + group.students.length, 0);

  async function exportar(formato) {
    if (!validateBeforeExport()) return;
    if (!(await asegurarPago())) return;
    const args = { config: configParaExportar, data, selectedGroups, groupDays: diasPorCurso, calendarMap, periods };
    if (formato === "excel") exportWorkbook(args);
    else exportPdf(args);
    track("cuaderno_exportado", { formato, cursos: selectedGroups.length, estudiantes: totalEstudiantes });
    setYaExporto(true);
  }

  const missingFields = [
    ["Distrito", config.distrito],
    ["Institución", config.institucion || data?.institution.name],
    ["Código SIE", config.codigo || data?.institution.code],
    ["Director/a", config.director],
    ["Maestro/a", config.maestro],
    ["Área / materia", config.area],
  ].filter(([, value]) => !normalizeText(value));

  const oficiales = rangosOficiales(config.sistema, config.gestion);
  const primerCurso = selectedGroups[0];
  const rangosSinClase = agruparRangos(config.sinClase || []);
  const botonSecundario =
    "rounded-lg border border-slate-300 bg-card px-3 py-2 text-sm font-medium text-slate-700 hover:border-primary hover:text-primary";
  const chip = (activo) =>
    activo
      ? "rounded-full bg-primary px-3 py-1.5 text-xs font-medium text-white"
      : "rounded-full border border-slate-300 bg-card px-3 py-1.5 text-xs text-slate-700 hover:border-primary";

  return (
    <div className="flex w-full flex-col gap-5 text-slate-900">
      <div className="rounded-xl border border-slate-200 bg-slate-50 p-4 sm:p-5">
        <h1 className="text-xl font-semibold tracking-tight sm:text-2xl">Cuaderno pedagógico</h1>
        {/* El seguimiento educativo está cerrado a administración: el enlace
            también (ver seguimientoSoloAdmin.test.js). */}
        {esAdmin ? (
          <Link to="/seguimiento" className="mt-3 inline-flex rounded-lg bg-primary px-4 py-2 text-sm font-medium text-white">Abrir seguimiento continuo: asistencia, evaluaciones e informes</Link>
        ) : null}
        <p className="mt-2 max-w-3xl text-sm leading-6 text-slate-600">
          En tres pasos: tu lista de estudiantes, los días que das clase y la descarga en Excel y PDF,
          con asistencia por fecha real y evaluación de cada trimestre.
        </p>
        <p className="mt-3 flex items-start gap-2 text-xs leading-5 text-slate-500">
          <span aria-hidden="true">🔒</span>
          <span>
            Tus datos se procesan <strong>solo en tu navegador</strong>: no se suben ni se guardan
            en ningún servidor. Al cerrar o cambiar de pestaña se borran solos, salvo que actives
            «Guardar en este equipo».
          </span>
        </p>
      </div>

      <Section title="Paso 1 · Tu lista de estudiantes" description="Sube la nómina del SIE o pega la lista que ya tienes.">
        <div className="mb-4 grid grid-cols-2 gap-2" role="group" aria-label="Cómo cargar la lista">
          {[
            ["pdf", "📄 Subir nómina del SIE"],
            ["pegar", "📋 Pegar o escribir la lista"],
          ].map(([valor, etiqueta]) => (
            <button
              key={valor}
              type="button"
              aria-pressed={modoLista === valor}
              onClick={() => setModoLista(valor)}
              className={
                modoLista === valor
                  ? "rounded-lg border-2 border-primary bg-primary/5 px-3 py-2 text-sm font-semibold text-primary"
                  : "rounded-lg border-2 border-slate-200 bg-card px-3 py-2 text-sm font-medium text-slate-600 hover:border-primary/50"
              }
            >
              {etiqueta}
            </button>
          ))}
        </div>

        {modoLista === "pdf" ? (
          <label className="flex cursor-pointer flex-col items-center justify-center gap-3 rounded-xl border-2 border-dashed border-slate-300 bg-slate-50 px-5 py-8 text-center transition hover:border-primary">
            <span className="rounded-full bg-primary p-3 text-white"><UploadIcon /></span>
            <span className="font-medium">{busy ? "Procesando archivo..." : "Seleccionar el PDF de la nómina"}</span>
            <span className="text-xs text-slate-500">
              La lista «Estudiantes inscritos» del SIE, con texto seleccionable (.pdf o .md).
            </span>
            <input
              type="file"
              accept=".pdf,.md,.markdown,application/pdf,text/markdown,text/plain"
              disabled={busy}
              onChange={(event) => handleFile(event.target.files?.[0])}
              className="sr-only"
            />
          </label>
        ) : (
          <div className="space-y-3">
            <div className="grid gap-3 sm:grid-cols-4">
              <label className="flex flex-col gap-1.5 text-sm text-slate-700">
                <span className="font-medium">Nivel</span>
                <select
                  value={pegado.nivel}
                  onChange={(event) => setPegado((p) => ({ ...p, nivel: event.target.value }))}
                  className="rounded-lg border border-slate-300 bg-card px-3 py-2"
                >
                  {["Inicial", "Primaria", "Secundaria", "Educación Alternativa", "Educación Especial"].map((n) => (
                    <option key={n} value={n}>{n}</option>
                  ))}
                </select>
              </label>
              <Field label="Año / grado" value={pegado.grado} onChange={(value) => setPegado((p) => ({ ...p, grado: value }))} placeholder="Ej. 3" />
              <Field label="Paralelo" value={pegado.paralelo} onChange={(value) => setPegado((p) => ({ ...p, paralelo: value }))} placeholder="Ej. A" />
              <label className="flex flex-col gap-1.5 text-sm text-slate-700">
                <span className="font-medium">Turno</span>
                <select
                  value={pegado.turno}
                  onChange={(event) => setPegado((p) => ({ ...p, turno: event.target.value }))}
                  className="rounded-lg border border-slate-300 bg-card px-3 py-2"
                >
                  {["Mañana", "Tarde", "Noche"].map((n) => (
                    <option key={n} value={n}>{n}</option>
                  ))}
                </select>
              </label>
            </div>
            <label className="flex flex-col gap-1.5 text-sm text-slate-700">
              <span className="font-medium">Estudiantes (uno por línea)</span>
              <textarea
                rows={8}
                value={pegado.texto}
                onChange={(event) => setPegado((p) => ({ ...p, texto: event.target.value }))}
                placeholder={"Mamani Quispe Juan Carlos\nChoque Flores Ana María\n…\n\nPuedes pegar las columnas de un Excel: el N°, el RUDE y el carnet se reconocen solos."}
                className="resize-y rounded-lg border border-slate-300 bg-card px-3 py-2 text-slate-900 outline-none focus:border-primary focus:ring-2 focus:ring-primary/20"
              />
            </label>
            <button
              type="button"
              onClick={agregarListaPegada}
              disabled={!pegado.texto.trim()}
              className="rounded-lg bg-primary px-4 py-2 text-sm font-semibold text-white hover:bg-primary/90 disabled:opacity-50"
            >
              Agregar este curso
            </button>
          </div>
        )}

        {message ? (
          <div className="mt-4 rounded-lg border border-success/40 bg-success/5 px-3 py-2 text-sm text-slate-800">
            {message}
          </div>
        ) : null}
        {error ? (
          <div role="alert" className="mt-4 rounded-lg border border-danger/40 bg-danger/5 px-3 py-2 text-sm font-medium text-danger">
            {error}
          </div>
        ) : null}
        {data?.warnings?.length ? (
          <ul className="mt-4 list-disc space-y-1 rounded-lg border border-slate-200 bg-card px-8 py-3 text-sm text-slate-600">
            {data.warnings.map((warning) => <li key={warning}>{warning}</li>)}
          </ul>
        ) : null}
        {modoLista === "pdf" && data?.estructura?.length ? (
          <details className="mt-4 rounded-lg border border-slate-200 bg-slate-50 px-3 py-2 text-sm">
            <summary className="cursor-pointer font-medium text-slate-700">
              🔎 Texto detectado (sin datos de estudiantes) — {data.groups.length} curso(s)
            </summary>
            <p className="mt-2 text-xs text-slate-500">
              Si los cursos no se separan bien, copia este bloque y pásalo para ajustar el detector.
              Aquí NO aparecen RUDE, C.I. ni nombres: solo encabezados y etiquetas del PDF.
            </p>
            <pre className="mt-2 max-h-72 overflow-auto rounded bg-[#0f172a] p-3 text-xs leading-5 text-slate-100">
              {data.estructura.join("\n")}
            </pre>
          </details>
        ) : null}

        {data ? (
          <div className="mt-5 border-t border-slate-200 pt-4">
            <div className="mb-2 flex flex-wrap items-center justify-between gap-2">
              <p className="text-sm font-semibold text-slate-800">
                Cursos del cuaderno ({selectedGroups.length} de {data.groups.length})
              </p>
              <div className="flex gap-2">
                <button type="button" onClick={() => setSelectedGroupIds(data.groups.map((group) => group.id))} className={botonSecundario}>
                  Todos
                </button>
                <button type="button" onClick={() => setSelectedGroupIds([])} className={botonSecundario}>
                  Ninguno
                </button>
              </div>
            </div>
            <div className="grid gap-2 md:grid-cols-2 xl:grid-cols-3">
              {data.groups.map((group) => (
                <label key={group.id} className="flex cursor-pointer items-start gap-3 rounded-lg border border-slate-200 p-3 hover:border-primary">
                  <input type="checkbox" checked={selectedGroupIds.includes(group.id)} onChange={() => toggleGroup(group.id)} className="mt-1 h-4 w-4 accent-primary" />
                  <span className="min-w-0">
                    <span className="block font-medium">{group.label}</span>
                    <span className="text-xs text-slate-500">{group.students.length} estudiante(s) · Turno {group.shift}</span>
                  </span>
                </label>
              ))}
            </div>

            <div className="mt-4 flex flex-col gap-3 rounded-lg bg-slate-50 p-3 sm:flex-row sm:items-center sm:justify-between">
              <label className="flex cursor-pointer items-start gap-3 text-sm text-slate-700">
                <input
                  type="checkbox"
                  checked={guardarEnEquipo}
                  onChange={(event) => setGuardarEnEquipo(event.target.checked)}
                  className="mt-0.5 h-4 w-4 accent-primary"
                />
                <span>
                  <span className="font-medium">Guardar esta lista en este equipo</span>
                  <span className="mt-0.5 block text-xs text-slate-500">
                    {guardarEnEquipo
                      ? "Guardada solo en este navegador y atada a tu cuenta. No la uses en computadoras compartidas."
                      : "Apagado: los datos se borran al cerrar. Actívalo solo en tu equipo personal."}
                  </span>
                </span>
              </label>
              <button
                type="button"
                onClick={limpiarDatos}
                className="shrink-0 rounded-lg border border-slate-300 bg-card px-3 py-2 text-sm font-medium text-slate-700 hover:border-danger hover:text-danger"
              >
                Borrar datos ahora
              </button>
            </div>
          </div>
        ) : null}
      </Section>

      {data ? (
        <>
          <Section title="Paso 2 · Días de clase" description="Con los días que das clase, la app pone las fechas reales de asistencia de cada trimestre.">
            {calendarMode === "automatico" ? (
              <div className="space-y-5">
                <div>
                  <p className="mb-2 text-sm font-medium text-slate-700">¿Qué días das clase?</p>
                  {!config.horarioPorCurso ? (
                    <div className="flex flex-wrap gap-2">
                      {WEEKDAYS.map((day) => (
                        <button
                          key={day.value}
                          type="button"
                          aria-pressed={config.diasClase.includes(day.value)}
                          onClick={() => updateConfig("diasClase", alternarDia(config.diasClase, day.value))}
                          className={chip(config.diasClase.includes(day.value))}
                        >
                          {day.label}
                        </button>
                      ))}
                    </div>
                  ) : (
                    <div className="space-y-2">
                      {selectedGroups.map((group) => (
                        <div key={group.id} className="rounded-lg border border-slate-200 p-3">
                          <p className="mb-2 text-sm font-medium">{group.label}</p>
                          <div className="flex flex-wrap gap-2">
                            {WEEKDAYS.map((day) => {
                              const active = (groupDays[group.id] || []).includes(day.value);
                              return (
                                <button key={day.value} type="button" aria-pressed={active} onClick={() => toggleWeekday(group.id, day.value)} className={chip(active)}>
                                  {day.short}
                                </button>
                              );
                            })}
                          </div>
                        </div>
                      ))}
                    </div>
                  )}
                  <label className="mt-2 flex cursor-pointer items-center gap-2 text-xs text-slate-600">
                    <input
                      type="checkbox"
                      checked={config.horarioPorCurso}
                      onChange={(event) => updateConfig("horarioPorCurso", event.target.checked)}
                      className="h-4 w-4 accent-primary"
                    />
                    Cada curso tiene días distintos
                  </label>
                </div>

                <div>
                  <p className="text-sm font-medium text-slate-700">Fechas de cada {config.sistema === "epja" ? "semestre" : "trimestre"}</p>
                  <p className="mb-2 text-xs text-slate-500">
                    {oficiales
                      ? "Según la RM 0001/2026. Cámbialas si tu unidad educativa tiene otro calendario."
                      : config.sistema === "epja"
                        ? "Pon las fechas del calendario de tu CEA."
                        : "Revisa las fechas con la resolución de calendario de esta gestión."}
                  </p>
                  <div className="grid gap-3 sm:grid-cols-3">
                    {periods.map((period) => {
                      const clases = primerCurso ? automaticCalendar[primerCurso.id]?.[period.id]?.length ?? 0 : 0;
                      return (
                        <div key={period.id} className="rounded-lg border border-slate-200 p-3">
                          <p className="text-sm font-semibold text-slate-800">{period.label}</p>
                          <div className="mt-2 grid grid-cols-2 gap-2">
                            <Field label="Desde" type="date" value={rangos[period.id]?.inicio || ""} onChange={(value) => cambiarRango(period.id, "inicio", value)} />
                            <Field label="Hasta" type="date" value={rangos[period.id]?.fin || ""} onChange={(value) => cambiarRango(period.id, "fin", value)} />
                          </div>
                          <p className={`mt-2 text-xs ${clases ? "text-slate-600" : "text-amber-700"}`}>
                            {clases ? `${clases} clases${config.horarioPorCurso && primerCurso ? ` en ${primerCurso.label}` : ""}` : "Sin clases: elige los días de arriba"}
                          </p>
                        </div>
                      );
                    })}
                  </div>
                </div>

                <div>
                  <p className="text-sm font-medium text-slate-700">Fechas sin clase</p>
                  <p className="mb-2 text-xs text-slate-500">
                    Los feriados nacionales ya están descontados; toca uno si en tu unidad sí hay clases.
                    Agrega el descanso pedagógico y los feriados de tu departamento.
                  </p>
                  <div className="flex flex-wrap gap-1.5">
                    {feriados.map((f) => {
                      const quitado = (config.feriadosQuitados || []).includes(f.fecha);
                      return (
                        <button
                          key={f.fecha}
                          type="button"
                          aria-pressed={!quitado}
                          onClick={() => alternarFeriado(f.fecha)}
                          title={quitado ? "Hay clases ese día: toca para descontarlo" : "Toca si en tu unidad sí hay clases"}
                          className={`rounded-lg border px-2 py-1 text-[11px] ${quitado ? "border-slate-200 text-slate-400 line-through" : "border-amber-300 bg-amber-50 text-amber-800"}`}
                        >
                          {formatDate(f.fecha)} · {f.nombre}
                        </button>
                      );
                    })}
                    {rangosSinClase.map((r) => (
                      <span key={r.desde} className="inline-flex items-center gap-1 rounded-lg border border-primary/40 bg-primary/5 px-2 py-1 text-[11px] text-primary">
                        {r.desde === r.hasta ? formatDate(r.desde) : `${formatDate(r.desde)} al ${formatDate(r.hasta)}`}
                        <button type="button" onClick={() => quitarSinClase(r.desde, r.hasta)} aria-label="Quitar" className="font-bold hover:text-danger">
                          ✕
                        </button>
                      </span>
                    ))}
                  </div>
                  <div className="mt-3 flex flex-wrap items-end gap-2">
                    <Field label="Sin clase el" type="date" value={sinClaseDesde} onChange={setSinClaseDesde} />
                    <Field label="Hasta (si son varios días)" type="date" value={sinClaseHasta} onChange={setSinClaseHasta} />
                    <button type="button" onClick={agregarSinClase} className={botonSecundario}>
                      Agregar
                    </button>
                  </div>
                </div>

                <button type="button" onClick={copyAutomaticToManual} className="text-xs font-medium text-primary hover:underline">
                  Prefiero escribir las fechas una por una
                </button>
              </div>
            ) : (
              <div className="space-y-4">
                <button type="button" onClick={() => setCalendarMode("automatico")} className={botonSecundario}>
                  ← Volver al calendario automático
                </button>
                {selectedGroups.map((group) => (
                  <div key={group.id} className="rounded-lg border border-slate-200 p-3">
                    <p className="mb-3 text-sm font-medium">{group.label}</p>
                    <div className="grid gap-3 lg:grid-cols-2">
                      {periods.map((period) => {
                        const key = `${group.id}__${period.id}`;
                        return (
                          <label key={period.id} className="flex flex-col gap-1.5 text-sm text-slate-700">
                            <span className="font-medium">{period.label}</span>
                            <textarea
                              rows={3}
                              value={manualDates[key] || ""}
                              onChange={(event) => setManualDates((current) => ({ ...current, [key]: event.target.value }))}
                              placeholder="2026-02-02, 2026-02-09, 2026-02-16"
                              className="resize-y rounded-lg border border-slate-300 bg-card px-3 py-2 text-slate-900 outline-none focus:border-primary focus:ring-2 focus:ring-primary/20"
                            />
                          </label>
                        );
                      })}
                    </div>
                  </div>
                ))}
              </div>
            )}
          </Section>

          <Section title="Paso 3 · Descargar" description="Excel editable y PDF listo para imprimir.">
            <details open={missingFields.length > 0} className="mb-4 rounded-lg border border-slate-200 p-3">
              <summary className="cursor-pointer text-sm font-medium text-slate-800">
                Datos del cuaderno{" "}
                <span className={missingFields.length ? "text-amber-700" : "text-success"}>
                  {missingFields.length ? `· ${missingFields.length} por completar` : "· completos"}
                </span>
              </summary>
              <p className="mt-2 text-xs text-slate-500">
                Tomamos lo que ya sabemos de tu perfil y de tu último PDC. Lo que quede vacío sale como PENDIENTE DE VALIDACIÓN.
              </p>
              <div className="mt-3 grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
                <Field label="Gestión" value={config.gestion} onChange={(value) => updateConfig("gestion", value)} />
                <label className="flex flex-col gap-1.5 text-sm text-slate-700">
                  <span className="font-medium">Sistema educativo</span>
                  <select
                    value={config.sistema}
                    onChange={(event) => updateConfig("sistema", event.target.value)}
                    className="rounded-lg border border-slate-300 bg-card px-3 py-2 text-slate-900 outline-none focus:border-primary focus:ring-2 focus:ring-primary/20"
                  >
                    {SYSTEM_OPTIONS.map((option) => <option key={option.value} value={option.value}>{option.label}</option>)}
                  </select>
                </label>
                <Field label="Distrito educativo" value={config.distrito} onChange={(value) => updateConfig("distrito", value)} />
                <Field label="Unidad educativa / CEA" value={config.institucion} onChange={(value) => updateConfig("institucion", value)} />
                <Field label="Código SIE" value={config.codigo} onChange={(value) => updateConfig("codigo", value)} />
                <Field label="Director/a" value={config.director} onChange={(value) => updateConfig("director", value)} />
                <Field label="Maestro/a" value={config.maestro} onChange={(value) => updateConfig("maestro", value)} />
                <Field label="Área / materia" value={config.area} onChange={(value) => updateConfig("area", value)} placeholder="Ej. Educación Musical" />
              </div>
            </details>

            <details className="mb-4 rounded-lg border border-slate-200 p-3">
              <summary className="cursor-pointer text-sm font-medium text-slate-800">Ver la asistencia de un curso antes de descargar</summary>
              <div className="my-3 grid gap-3 sm:grid-cols-2">
                <label className="flex flex-col gap-1.5 text-sm">
                  <span className="font-medium text-slate-700">Curso</span>
                  <select value={previewGroup?.id || ""} onChange={(event) => setPreviewGroupId(event.target.value)} className="rounded-lg border border-slate-300 bg-card px-3 py-2">
                    {selectedGroups.map((group) => <option key={group.id} value={group.id}>{group.label}</option>)}
                  </select>
                </label>
                <label className="flex flex-col gap-1.5 text-sm">
                  <span className="font-medium text-slate-700">Periodo</span>
                  <select value={previewPeriodEfectivo} onChange={(event) => setPreviewPeriodId(event.target.value)} className="rounded-lg border border-slate-300 bg-card px-3 py-2">
                    {periods.map((period) => <option key={period.id} value={period.id}>{period.label}</option>)}
                  </select>
                </label>
              </div>
              {previewGroup ? (
                <div className="overflow-x-auto rounded-lg border border-slate-200">
                  <table className="min-w-full border-collapse text-xs">
                    <thead>
                      <tr className="bg-[#0f172a] text-white">
                        <th className="whitespace-nowrap border-r border-white/15 px-2 py-2 text-left">N°</th>
                        <th className="min-w-56 border-r border-white/15 px-2 py-2 text-left">Apellidos y nombres</th>
                        {previewDates.map((date) => <th key={date} className="whitespace-nowrap border-r border-white/15 px-2 py-2 text-center">{formatDate(date)}</th>)}
                      </tr>
                    </thead>
                    <tbody>
                      {previewGroup.students.map((student, index) => (
                        <tr key={`${student.rude}-${index}`} className="border-t border-slate-200">
                          <td className="px-2 py-2">{index + 1}</td>
                          <td className="px-2 py-2">{student.name}</td>
                          {previewDates.map((date) => <td key={date} className="min-w-12 border-l border-slate-200 px-2 py-2" />)}
                        </tr>
                      ))}
                    </tbody>
                  </table>
                </div>
              ) : (
                <p className="rounded-lg border border-slate-200 p-4 text-sm text-slate-600">Marca al menos un curso.</p>
              )}
            </details>

            <p className="mb-3 text-sm text-slate-700">
              {selectedGroups.length} curso(s) · {totalEstudiantes} estudiante(s)
            </p>
            <div className="flex flex-wrap gap-3">
              <button type="button" onClick={() => exportar("excel")} disabled={cobrando} className="inline-flex items-center gap-2 rounded-lg bg-primary px-4 py-2.5 text-sm font-semibold text-white shadow-sm hover:bg-primary/90 disabled:opacity-60">
                <DocumentIcon /> Descargar Excel
              </button>
              <button type="button" onClick={() => exportar("pdf")} disabled={cobrando} className="inline-flex items-center gap-2 rounded-lg border border-slate-300 bg-card px-4 py-2.5 text-sm font-semibold text-slate-800 hover:border-primary hover:text-primary disabled:opacity-60">
                <DocumentIcon /> Descargar PDF
              </button>
            </div>
            {error ? (
              <p role="alert" className="mt-3 text-sm font-medium text-danger">{error}</p>
            ) : null}
            <p className="mt-3 text-xs text-slate-500">
              {ilimitado
                ? "Tu plan es ilimitado: exportar no consume créditos."
                : cuadernoPagado
                  ? "Cuaderno desbloqueado: descarga ambos formatos las veces que quieras sin costo extra."
                  : `Exportar cuesta ${COSTO_CUADERNO} créditos (incluye Excel y PDF de esta lista) · tienes ${creditosDe(profile)}`}
            </p>

            {yaExporto ? (
              <div className="mt-4 flex flex-col gap-3 rounded-lg border border-slate-200 bg-slate-50 p-3 sm:flex-row sm:items-center sm:justify-between">
                <p className="text-sm text-slate-700">
                  ✅ Cuaderno exportado. Puedes descargar el otro formato sin costo.{" "}
                  {guardarEnEquipo
                    ? "Esta lista quedó guardada en este equipo."
                    : "Cuando termines, borra los datos (también se borran al cerrar la pestaña)."}
                </p>
                {!guardarEnEquipo ? (
                  <button
                    type="button"
                    onClick={limpiarDatos}
                    className="shrink-0 rounded-lg bg-primary px-3 py-2 text-sm font-semibold text-white hover:bg-primary/90"
                  >
                    Borrar datos ahora
                  </button>
                ) : null}
              </div>
            ) : null}
          </Section>
        </>
      ) : null}
    </div>
  );
}
