import { Suspense, lazy, useCallback, useEffect, useMemo, useRef, useState } from "react";
import { leerDelColegio } from "../lib/poa/poa.js";
import { obtenerIdentidad } from "../lib/identidadInstitucional.js";
import { siEsVersionVieja } from "../lib/recargaPorVersion.js";
import { useAuth } from "../hooks/useAuth.js";
import { usePDC } from "../hooks/usePDC.js";
import { useEstrategiaEnCuenta } from "../hooks/useEstrategiaEnCuenta.js";
import { track } from "../lib/analytics.js";
import {
  agruparRangos,
  aISO,
  expandirRango,
  fechasDeClase,
  fechasSinClase,
  feriadosNacionales,
  periodoActual,
  rangosOficiales,
  rangosPorDefecto,
} from "../lib/calendarioEscolar.js";
import { marcaDelDia, ponerDiaSinClases, quitarDiaSinClases, sinListaEseDia, textoSinClases } from "../lib/diasSinClases.js";
import { cursoDelPdc, cursoDesdeTexto } from "../lib/listaPegada.js";
import { cursosDesdeHojas, reconocerInstitucion } from "../lib/listaExcel.js";
import {
  COLUMNAS_FIJAS_SER,
  EXPLICACION_CALIFICACION,
  PESOS,
  evaluacionCualitativa,
  areaDelPDC,
  areasEnPDCs,
  coincidenciaArea,
  campoDelArea,
  formulaAsistencia,
  formulaValoracion,
  pdcVacio,
  pdcsDelCurso,
  mismoNivel,
  planDelTrimestre,
  revisarPdcsDelCurso,
  textoParalelos,
  tramosDelTrimestre,
  tramosPorClases,
} from "../lib/cuadernoPDC.js";
import { conDestino, esDeEsteCuaderno, esParaCuaderno, esParaOtro, masNuevoQueElFijado, porFijar } from "../lib/pdcsDelCuaderno.js";
// Los PDF arrastran jsPDF (~380 KB): se cargan al descargar, no con la página.
const pdfCuaderno = () => import("../lib/cuadernoPdf.js");
const pdfCredenciales = () => import("../lib/credencialesPdf.js");
const pdfRegistroDetallado = () => import("../lib/registroDetalladoPdf.js");
const libRespaldo = () => import("../lib/respaldoTrimestre.js");
const pdfFichasAutoevaluacion = () => import("../lib/fichasAutoevaluacionPdf.js");
const pdfNee = () => import("../lib/neePdf.js");
const pdfFicha = () => import("../lib/fichaEstudiantePdf.js");
const pdfInformeNee = () => import("../lib/informeNeePdf.js");
import { clonarPDCComoBorrador } from "../lib/clonarPDC.js";
import {
  CLAVE_BORRADOR_PDC,
  borradorNuevoPDC,
  guardarBorradorNuevoPDC, siguienteEnElCuaderno,
  nivelDelEditor,
} from "../lib/borradorNuevoPDC.js";
import { cargaHorariaSemanal } from "../lib/cargaHoraria.js";
import {
  claseAhora,
  claveEstudiante,
  fechasPasadas,
} from "../lib/asistenciaCuaderno.js";
const PasarLista = diferido(() => import("../components/PasarLista.jsx"));
import HoyEnClase from "../components/HoyEnClase.jsx";
const DiaSinClases = diferido(() => import("../components/DiaSinClases.jsx"));
import ClasesExtra, { ClaseExtraHoy } from "../components/ClasesExtra.jsx";
import { LEYENDA_EXTRA, clasesExtraDelCurso, faltaComoFue, fechaLargaExtra, marcaImpresaExtra, observacionesDeClasesExtra, resumenClaseExtra, textoComoFue, textoHora, textoMotivoExtra, unirObservaciones } from "../lib/clasesExtra.js";
const EditorLista = diferido(() => import("../components/EditorLista.jsx"));
import LeerListaDeFoto from "../components/LeerListaDeFoto.jsx";
import SelectorUnidad from "../components/SelectorUnidad.jsx";
import NuevaGestion, { AvisoNuevaGestion } from "../components/NuevaGestion.jsx";
import { abrirCopiaComoUnidad, copiaDeGestion, cuadernoDeNuevaGestion, hayGestionMasNueva, leerCopia, mostrarAvisoNuevaGestion, nombreCopia, siguienteGestion } from "../lib/nuevaGestion.js";
const FichaEstudiante = diferido(() => import("../components/FichaEstudiante.jsx"));
import { fichaDelEstudiante } from "../lib/fichaEstudiante.js";
import EstadoGuardado from "../components/EstadoGuardado.jsx";
import { agregarUnidad, cambiarDeUnidad, firmaLista, hayOtrasConLista, nombreUnidad, quitarUnidadActiva, SIN_UNIDADES } from "../lib/unidadesCuaderno.js";
import { agregarEstudiante, dudasDelCurso, editarEstudiante, moverEstudiante, ordenarAlfabetico, quitarEstudiante, reclavar, reordenarSiToca, sumarCurso } from "../lib/editarLista.js";
import { clasesDeHoy, proximaClase } from "../lib/hoyEnClase.js";
import { resumenTemas, temasParaArchivo } from "../lib/temasPdc.js";
import { nombreCuaderno } from "../lib/nombreCuaderno.js";
import { algoDelCuaderno, elegido, opcionesDelPdf, partesDisponibles } from "../lib/queImprimir.js";
import QueImprimir from "../components/QueImprimir.jsx";
import PasoCuaderno from "../components/PasoCuaderno.jsx";
// El cuadernillo trae los dibujos y las 137 clases ilustradas: se carga al
// descargarlo, no con la página.
const pdfCuadernillo = () => import("../lib/cuadernilloPdf.js");
import { cargarGuiasDeAula, guiasDeAulaListas } from "../lib/guiasClase/index.js";
import { clasesDelPeriodo, idDelMes, mesesConGuias, mesesDelCurso, porEvidencias, rotulosDelRegistro } from "../lib/clasesDelMes.js";
import { cuantasCasillas, hayCasillas, valorDeCasilla } from "../lib/registroEnPapel.js";
const RegistroEnPapel = diferido(() => import("../components/RegistroEnPapel.jsx"));
const EstudiantesNee = diferido(() => import("../components/EstudiantesNee.jsx"));
const ImportarNee = diferido(() => import("../components/ImportarNee.jsx"));
const AusenciasCuaderno = diferido(() => import("../components/AusenciasCuaderno.jsx"));
const ProyectoDemostracion = diferido(() => import("../components/ProyectoDemostracion.jsx"));
import ArmarTrimestre from "../components/ArmarTrimestre.jsx";
import ArmadoEnCurso from "../components/ArmadoEnCurso.jsx";
import { PanelAdaptaciones, RevisarAdaptaciones } from "../components/AdaptacionesCuaderno.jsx";
import { cursoDelPdcGuardado, propuestaParaPdc, unirAdaptaciones } from "../lib/adaptacionesEnCuaderno.js";
import { deportesDelGrado, describirPdc, filaDelPdc, gradoDelDocumento, mesesUsados, temasDelMes } from "../lib/armarTrimestre.js";
import { conNotasDeOtroPdc, etiquetaDeGrupo, gruposDeParalelos, unirPlanesDeParalelos } from "../lib/paralelos.js";
const EvaluacionLogros = diferido(() => import("../components/EvaluacionLogros.jsx"));
// Los indicadores y actividades de los Anexos pesan: se bajan al abrir la ruta.
const RutaRefuerzo = lazy(() => import("../components/RutaRefuerzo.jsx"));
const EstrategiaSecundariaCuaderno = lazy(() => import("../components/EstrategiaSecundariaCuaderno.jsx"));
// El diagnóstico de inicio 2027 (lib/diagnosticoInicio.js, 29-12-2026).
const DiagnosticoInicio = lazy(() => import("../components/DiagnosticoInicio.jsx"));
const ImprimirAutoevaluacion = diferido(() => import("../components/ImprimirAutoevaluacion.jsx"));
import DocumentosPorActualizar from "../components/DocumentosPorActualizar.jsx";
import { documentosDesactualizados, huellaDe, olvidarDescarga, registrarDescarga } from "../lib/documentosVinculados.js";
import { fechaSugerida, itemsDeLogros } from "../lib/evaluacionLogros.js";
import { ensayosDelProyecto } from "../lib/demostracion.js";
import { useLocation, useNavigate } from "react-router-dom";
import { PREFIJO_HOY, armarResumenHoy } from "../lib/resumenHoy.js";
import { usePendientesParaInicio } from "../hooks/usePendientesParaInicio.js";
import { casillasParaExcel } from "../lib/casillasExport.js";
import { avisosDelCuaderno } from "../lib/avisosCuaderno.js";
import PanelCuaderno from "../components/PanelCuaderno.jsx";
import AvisosCuaderno from "../components/AvisosCuaderno.jsx";
const TrabajosCuaderno = diferido(() => import("../components/TrabajosCuaderno.jsx"));
const PermisosCuaderno = diferido(() => import("../components/PermisosCuaderno.jsx"));
const PorcentajesCuaderno = diferido(() => import("../components/PorcentajesCuaderno.jsx"));
const AyudaCuaderno = diferido(() => import("../components/AyudaCuaderno.jsx"));
import { quienNecesitaAyuda, urgentesSinAtender } from "../lib/quienNecesitaAyuda.js";
const ObservacionesSer = diferido(() => import("../components/ObservacionesSer.jsx"));
import { ponerParticipacionSugerida, resumenObservaciones } from "../lib/observacionesSer.js";
import { contarFotosDeTrabajos, permisosConFoto } from "../lib/fotosCuaderno.js";
import { subirPermisosPendientes } from "../lib/permisosNube.js";
const PruebaBurbujas = diferido(() => import("../components/PruebaBurbujas.jsx"));
const EvaluacionesCuaderno = diferido(() => import("../components/EvaluacionesCuaderno.jsx"));
import { temaDeLaPrueba } from "../lib/preguntasSugeridas.js";
const NotasTrimestre = diferido(() => import("../components/NotasTrimestre.jsx"));
import { notasDelTrimestre } from "../lib/notasDelTrimestre.js";
import { LEYENDA_ADAPTADA, adaptacionDelDia, adaptacionesQueFaltan, listaConNee, marcaAdaptada, nombreNecesidad, necesidadesParaPdc, pdcCubre } from "../lib/neeCuaderno.js";
import { ausenciaEn } from "../lib/ausenciasCuaderno.js";
import CierreDelMes from "../components/CierreDelMes.jsx";
import Modal from "../components/ui/Modal.jsx";
import {
  descripcionRespaldo,
  desempaquetarCuaderno,
  empaquetarCuaderno,
  PREFIJO_CUADERNO,
} from "../lib/cuadernoPaquete.js";
import { recuperarCis } from "../lib/ciRespaldo.js";
import {
  borrarRespaldoCuaderno,
  guardarRespaldoCuaderno,
  leerFechaRespaldoCuaderno,
  leerRespaldoCuaderno,
} from "../lib/cuadernoRespaldoQueries.js";
import { fusionarPaquetes } from "../lib/cuadernoFusion.js";
import {
  avisoCarga,
  bloquesDeCurso,
  nombreDia,
  periodosSemana,
  rejillaHorario,
} from "../lib/horarioCuaderno.js";
import { useRecarga } from "../hooks/recargaContext.js";
import { useToast } from "../components/ui/Toast.jsx";
import { creditosDe, esIlimitado } from "../lib/planes.js";
import { gastarCreditos } from "../lib/herramientasQueries.js";
import { cursoDeEjemplo, esCuadernoDeEjemplo } from "../lib/cursoEjemplo.js";
import { parseSieLines, normalizeText, slug } from "../lib/sieParser.js";
import { EstiloBuho } from "../components/ui/estiloBuho.js";
import { Buho } from "../components/buho/Buho.jsx";
import { conCursosLegibles } from "../lib/cursoLegible.js";
import { descargarArchivo, descargarPdf } from "../lib/descargarArchivo.js";
import { CabeceraAzul } from "../components/DisenoH.jsx";
import { diferido, precargarCuandoQuieto } from "../lib/cargaDiferida.js";
import { traducirError } from "../lib/traducirError.js";
import { conDiagnostico } from "../lib/diagnosticoInicio.js";
import { NORMA } from '../lib/normaVigente.js'

// Las ventanas que se bajan aparte (ver lib/cargaDiferida.js). Pasar lista va
// primero: es la que se abre todos los días.
const VENTANAS_DIFERIDAS = [
  PasarLista,
  DiaSinClases,
  EditorLista,
  RegistroEnPapel,
  EstudiantesNee,
  ImportarNee,
  AusenciasCuaderno,
  ProyectoDemostracion,
  EvaluacionLogros,
  ImprimirAutoevaluacion,
  TrabajosCuaderno,
  PermisosCuaderno,
  PorcentajesCuaderno,
  AyudaCuaderno,
  ObservacionesSer,
  PruebaBurbujas,
  EvaluacionesCuaderno,
  NotasTrimestre,
  FichaEstudiante,
];

// Exportar el cuaderno cuesta créditos. Los créditos desbloquean la LISTA
// cargada actual e incluyen ambos formatos (Excel y PDF) y las re-descargas;
// cargar una lista SIE nueva vuelve a cobrar. El plan ilimitado exporta gratis.
const COSTO_CUADERNO = 5;

// Excel y el lector de PDF se cargan recién cuando se usan. Importados arriba
// pesaban ~1,3 MB dentro de esta página, y el maestro que sólo pasa lista con
// datos móviles los bajaba igual cada vez que abría el cuaderno.
let XLSX = null;
async function cargarXLSX() {
  XLSX ??= await import("xlsx-js-style");
  return XLSX;
}
async function cargarPdfjs() {
  const [pdfjsLib, { default: workerUrl }] = await Promise.all([
    import("pdfjs-dist"),
    import("pdfjs-dist/build/pdf.worker.min.mjs?url"),
  ]);
  pdfjsLib.GlobalWorkerOptions.workerSrc = workerUrl;
  return pdfjsLib;
}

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
  // La del año en curso: con «2026» fijo, quien empezaba en 2027 arrancaba con
  // las fechas del año pasado (lib/nuevaGestion.js).
  gestion: String(new Date().getFullYear()),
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
  // Hora de cada clase por curso y día: { [cursoId]: { [dia]: { inicio, fin } } }.
  // Vacío = el cuaderno funciona con los días, como antes del horario.
  horas: {},
  sinClase: [],
  feriadosQuitados: [],
  // Los días que no hubo clases sin saberlo de antemano (reunión, paro…), con
  // su motivo: { [fecha]: { motivo, detalle, retomar } }. NO salen del
  // calendario: el PDC no se corre (lib/diasSinClases.js).
  diasSinClases: {},
  // «¿Quién necesita ayuda?»: a quién ya atendió el maestro y cuándo
  // ({ [cursoId]: { [clave]: AAAA-MM-DD } }); vuelve a la lista a los 14 días.
  ayudaAtendida: {},
  // Observaciones del Ser anotadas con 👁 en Pasar lista (lib/observacionesSer.js):
  // { [cursoId]: { [clave]: [{ f, t }] } }.
  observacionesSer: {},
  // Clases extra fuera de horario (sábado, tarde, demostración final) con su
  // lista aparte, que sólo suma, y «¿Cómo fue?» (lib/clasesExtra.js, 08-11-2026).
  clasesExtra: {},
  // Qué trimestres lleva el cuaderno. null = el trimestre en curso: quien entra a
  // trabajar en el 3er trimestre no necesita los dos anteriores.
  trimestres: null,
  hoja: "carta",
  conHorario: true,
  conFiliacion: true,
  // Una hoja por clase con el plan del día y la lista para marcar. Encendido:
  // es lo que el maestro lleva a la cancha cada semana.
  conClases: true,
  conAvance: true,
};

// Los datos de la unidad educativa se recuerdan en el equipo aunque la lista no
// se guarde: no son de los estudiantes y cambian una vez por gestión.
const DATOS_UE = ["distrito", "institucion", "codigo", "director", "maestro"];
const UE_PREFIX = "cuaderno_datos_ue_v1:";
// El cuaderno va con la cuenta: el maestro entra desde la computadora o el
// celular y encuentra lo suyo. Esta clave sólo guarda si alguien lo APAGÓ, y
// la otra, cuándo subió este equipo por última vez (para saber quién manda
// cuando dos equipos tienen versiones distintas).
const SYNC_PREFIX = "cuaderno_en_mi_cuenta_v1:";
const SYNC_TS_PREFIX = "cuaderno_subido_en_v1:";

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

function detectSystem(groups) {
  const levels = groups.map((group) => normalizeText(group.level).toLowerCase()).join(" ");
  if (levels.includes("alternativa") || levels.includes("epja")) return "epja";
  if (levels.includes("especial")) return "especial";
  return "regular";
}


async function extractPdfLines(file) {
  const bytes = new Uint8Array(await file.arrayBuffer());
  const pdfjsLib = await cargarPdfjs();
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

// La lista de estudiantes con discapacidad que da la dirección: PDF, Excel o
// texto, en líneas (ver lib/importarNee.js). Las celdas de Excel van separadas
// por tabulador, como al pegarlas.
async function leerArchivoLista(file) {
  let extension = file.name.includes(".") ? file.name.split(".").pop()?.toLowerCase() : "";
  // En Android, lo que llega de WhatsApp a veces viene sin extensión: se
  // reconoce por el tipo o por los primeros bytes (%PDF, y PK del Excel).
  if (!["pdf", "xlsx", "xls", "csv", "txt"].includes(extension)) {
    const inicio = new TextDecoder().decode(new Uint8Array(await file.slice(0, 4).arrayBuffer()));
    if (file.type === "application/pdf" || inicio.startsWith("%PDF")) extension = "pdf";
    else if (/sheet|excel/.test(file.type) || inicio.startsWith("PK")) extension = "xlsx";
  }
  if (["xlsx", "xls", "csv"].includes(extension)) {
    await cargarXLSX();
    const libro = XLSX.read(await file.arrayBuffer(), { type: "array" });
    return libro.SheetNames.flatMap((hoja) => XLSX.utils.sheet_to_csv(libro.Sheets[hoja], { FS: "\t" }).split(/\r?\n/));
  }
  if (extension === "pdf") return extractPdfLines(file);
  return (await file.text()).split(/\r?\n/);
}

/** Descarga unos bytes de PDF (el cuaderno unido con sus anexos). */
function guardarBytes(bytes, nombre) {
  descargarArchivo(new Blob([bytes], { type: "application/pdf" }), nombre.endsWith(".pdf") ? nombre : `${nombre}.pdf`);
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

// La hoja de horario: la pide el Art. 6 de la RM 0001/2026. Sólo se agrega si
// el maestro escribió alguna hora.
function addScheduleSheet(workbook, selectedGroups, config, diasPorCurso, horasPorCurso, cargaOficial) {
  const porCurso = selectedGroups.map((group) => ({
    label: group.label,
    curso: group,
    bloques: bloquesDeCurso({ dias: diasPorCurso?.[group.id] ?? [], horas: horasPorCurso?.[group.id] ?? {}, turno: group.shift }),
  }));
  const rejilla = rejillaHorario(porCurso);
  if (rejilla.vacia) return;

  const ancho = rejilla.dias.length + 1;
  const rows = [[`HORARIO DE CLASES - ${pending(config.area)}`, ...Array(Math.max(5, ancho) - 1).fill("")]];
  const titleRows = [0];
  const headerRows = [rows.length];
  rows.push(["Hora", ...rejilla.dias.map(nombreDia)]);
  rejilla.filas.forEach((f) => rows.push([`${f.inicio} a ${f.fin}`, ...rejilla.dias.map((d) => f.porDia[d] || "")]));

  rows.push([]);
  titleRows.push(rows.length);
  rows.push(["CARGA HORARIA POR CURSO", ...Array(Math.max(5, ancho) - 1).fill("")]);
  headerRows.push(rows.length);
  rows.push(["Curso", "Turno", "Días", "Periodos por semana", "Carga oficial", "Observación"]);
  porCurso.forEach(({ label, curso, bloques }) => {
    const periodos = periodosSemana(bloques);
    const oficial = cargaOficial?.(curso) ?? null;
    const aviso = avisoCarga({ periodos, oficial });
    rows.push([
      label,
      curso.shift,
      bloques.map((b) => `${nombreDia(b.dia).slice(0, 3)}${b.inicio ? ` ${b.inicio}-${b.fin}` : ""}`).join(" · "),
      periodos || "",
      oficial ?? "",
      aviso ? `${aviso.faltan ? "Faltan" : "Sobran"} ${Math.abs(aviso.diferencia)} periodos` : "",
    ]);
  });

  const sheet = makeStyledSheet(rows, {
    titleRows,
    headerRows,
    widths: [26, ...Array(Math.max(5, ancho) - 1).fill(20)],
    merges: titleRows.map((row) => ({ s: { r: row, c: 0 }, e: { r: row, c: Math.max(5, ancho) - 1 } })),
  });
  XLSX.utils.book_append_sheet(workbook, sheet, "HORARIO");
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

function addAttendanceSheet(workbook, period, selectedGroups, calendarMap, config, planes, marcas) {
  const EXTRA = 28;
  const rows = [[`REGISTRO DE ASISTENCIA - ${period.label.toUpperCase()}`, ...Array(EXTRA).fill("")]];
  const headerRows = [];
  const titleRows = [0];
  const bloques = []; // { b0: fila superior del formulario, nd }
  // Dónde quedó cada estudiante: la hoja de evaluación calcula su asistencia de aquí.
  const filas = {};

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
    const plan = planes?.[group.id]?.[period.id];
    // Con PDC, el tema de cada fecha sale de la semana del PDC que le toca. Un
    // día sin clases lleva su motivo en ese lugar: es lo que pide la dirección.
    const temas = dates.map((date) =>
      config.diasSinClases?.[date] ? `SIN CLASES: ${textoSinClases(config.diasSinClases[date])}` : plan?.temaPorFecha?.[date],
    );
    rows.push([
      plan ? "TEMA DEL DÍA (de tus PDC: N° de PDC · semana · contenido)" : "ACTIVIDAD / TEMA DEL DÍA  (anótelo en vertical arriba de cada fecha)",
      "", "", "", "", ...vacias(),
    ]);
    bloques.push({ b0, nd: dates.length, temas });
    headerRows.push(rows.length);
    rows.push(["N°", "RUDE", "C.I.", "APELLIDOS Y NOMBRES", "G.", ...dates.map(formatDate), "A", "F", "R", "L", "DÍAS"]);
    filas[group.id] = { nd: dates.length, filas: [] };
    group.students.forEach((student, index) => {
      filas[group.id].filas.push(rows.length);
      // Lo que ya se pasó por la app viene escrito; lo demás, en blanco.
      const clave = claveEstudiante(student, group);
      rows.push([
        index + 1,
        `⁠${student.rude}`,
        `⁠${student.ci}`,
        student.name,
        student.gender,
        ...dates.map((fecha) => marcaDelDia(marcas?.[group.id]?.[fecha]?.[clave] ?? "", fecha, config.diasSinClases)),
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
    // «SC» (sin clases) no es día trabajado.
    put(9 + nd, `COUNTA(${rng})-COUNTIF(${rng},"SC")`);
  });

  // Estilos: formulario apilado a la izquierda + celdas verticales.
  const CONTADORES = ["ASISTENCIAS", "FALTAS", "RETRASOS", "LICENCIAS", "DÍAS TRAB."];
  const rowHeights = [];
  const vert = (extra) => ({ ...extra, alignment: { textRotation: 90, vertical: "bottom", horizontal: "center", wrapText: true } });
  bloques.forEach(({ b0, nd: ndB, temas }) => {
    for (let k = 0; k < 4; k += 1) {
      rowHeights[b0 + k] = { hpt: temas.some(Boolean) ? 34 : 22 };
      const la = XLSX.utils.encode_col(0) + (b0 + k + 1);
      if (sheet[la]) sheet[la].s = { ...(sheet[la].s || {}), font: { bold: k === 3, sz: 9 }, alignment: { vertical: "center", horizontal: "left", wrapText: true } };
    }
    // Fechas: celda vertical con el tema del día (vacía si no hay PDC).
    for (let c = 5; c < 5 + ndB; c += 1) {
      const a = XLSX.utils.encode_col(c) + (b0 + 1);
      const tema = temas[c - 5];
      const texto = typeof tema === "string" ? tema : tema ? `PDC ${tema.num} · S${tema.semana} · ${tema.tema}` : "";
      sheet[a] = { t: "s", v: texto.slice(0, 90), s: sheet[a]?.s };
      sheet[a].s = vert({ ...(sheet[a].s || {}), font: { sz: 7 } });
    }
    // Contadores: palabra completa en vertical.
    CONTADORES.forEach((palabra, i) => {
      const a = XLSX.utils.encode_col(5 + ndB + i) + (b0 + 1);
      sheet[a] = { t: "s", v: palabra, s: vert({ font: { bold: true, sz: 8, color: { rgb: XLSX_COLORS.text } } }) };
    });
  });
  sheet["!rows"] = rowHeights;

  const hoja = `ASIST ${period.label.match(/\d+/)?.[0] || "1"}`;
  XLSX.utils.book_append_sheet(workbook, sheet, hoja);
  return { hoja, filas };
}

// Las columnas de nota de un curso en un trimestre. Con PDC: los criterios de
// sus PDC 1-3 por dimensión. Sin PDC: las columnas genéricas de siempre. En los
// dos casos cada columna se califica sobre el puntaje de su dimensión (ver
// EXPLICACION_CALIFICACION).
function columnasEvaluacion(plan, minimos = null) {
  const cols = columnasBase(plan);
  if (!minimos) return cols;
  // Con notas pasadas del papel, las mismas casillas que el registro oficial
  // (ver lib/registroEnPapel.js): si no, una nota de «Saber 4» no tendría dónde ir.
  const rellenar = (lista, n, nombre, desde = 0) => {
    const faltan = Math.max(0, n - (lista.length - desde));
    return [...lista, ...Array.from({ length: faltan }, (_, i) => ({ etiqueta: `${nombre} ${lista.length - desde + i + 1}`, tema: "" }))];
  };
  return {
    ...cols,
    ser: rellenar(cols.ser, minimos.ser, "SER", COLUMNAS_FIJAS_SER.length),
    saber: rellenar(cols.saber, minimos.saber, "SABER"),
    hacer: rellenar(cols.hacer, minimos.hacer, "HACER"),
  };
}

function columnasBase(plan) {
  // El SER abre siempre con Asistencia y Participación (ver COLUMNAS_FIJAS_SER).
  const fijasSer = COLUMNAS_FIJAS_SER.map((c) => ({ etiqueta: c.etiqueta, tema: c.texto, clave: c.clave }));
  // Con evidencias, los criterios de los PDC agrupados por PDC si no entran en
  // 5, más la evaluación final y la demostración (clasesDelMes.js).
  const deRotulos = (lista) => {
    const veces = {};
    const pdc = (t) => String(t).match(/^PDC \d+/)?.[0];
    return lista.map((t) => {
      const base = pdc(t);
      if (!base) return { etiqueta: t === "Evaluación final" ? "EV. FINAL" : "DEMOSTR.", tema: t };
      veces[base] = (veces[base] || 0) + 1;
      const varios = lista.filter((x) => pdc(x) === base).length > 1;
      return { etiqueta: varios ? `${base}.${veces[base]}` : base, tema: t };
    });
  };
  if (plan && plan.totalCriterios > 0) {
    // «PDC 1.2» = segundo criterio del PDC 1 en esa dimensión; si el PDC trae uno
    // solo, basta «PDC 1».
    const dim = (clave, nombre) => {
      const lista = plan.criterios[clave].length ? plan.criterios[clave] : [{ num: null, texto: "" }];
      const porPdc = {};
      return lista.map((c, i) => {
        if (!c.num) return { etiqueta: `${nombre} ${i + 1}`, tema: c.texto };
        porPdc[c.num] = (porPdc[c.num] || 0) + 1;
        const varios = lista.filter((x) => x.num === c.num).length > 1;
        return { etiqueta: varios ? `PDC ${c.num}.${porPdc[c.num]}` : `PDC ${c.num}`, tema: c.texto };
      });
    };
    if (plan.rotulosRegistro)
      return { ser: [...fijasSer, ...dim("ser", "SER")], saber: deRotulos(plan.rotulosRegistro.saber), hacer: deRotulos(plan.rotulosRegistro.hacer), dePDC: true };
    return { ser: [...fijasSer, ...dim("ser", "SER")], saber: dim("saber", "SABER"), hacer: dim("hacer", "HACER"), dePDC: true };
  }
  return {
    ser: [...fijasSer, { etiqueta: "RESP.", tema: "" }],
    saber: [{ etiqueta: "EV. 1", tema: "" }, { etiqueta: "EV. 2", tema: "" }],
    hacer: [{ etiqueta: "TRAB. 1", tema: "" }, { etiqueta: "TRAB. 2", tema: "" }],
    dePDC: false,
  };
}

const DIMENSIONES = [
  ["ser", "SER", PESOS.ser],
  ["saber", "SABER", PESOS.saber],
  ["hacer", "HACER", PESOS.hacer],
];

/** Posición de cada columna para un curso: la usan el Excel y el PDF. */
function disenoEvaluacion(plan, minimos = null) {
  const cols = columnasEvaluacion(plan, minimos);
  let c = 3;
  const dims = DIMENSIONES.map(([clave, nombre, peso]) => {
    const items = cols[clave].map((item) => ({ ...item, col: c++ }));
    return { clave, nombre, peso, items, prom: c++ };
  });
  // «Recuperación» reemplazó a «P. EXTRA» (análisis de evaluación, 28-09-2026): la
  // RM 0001/2026 (Art. 50) pide actividades de recuperación y reforzamiento, no
  // sumar puntos. La nota recuperada REEMPLAZA a la del trimestre; no se suma.
  return { dePDC: cols.dePDC, dims, auto: c, nota: c + 1, recuperacion: c + 2, final: c + 3, valor: c + 4, situacion: c + 5, total: c + 6 };
}

function addEvaluationSheet(workbook, period, selectedGroups, config, planes, asistencia, casillas, marcaDe = () => "", papel = casillas) {
  const disenos = selectedGroups.map((group) => {
    const plan = planes?.[group.id]?.[period.id];
    // Las casillas extra del papel sólo si se pasó algo del papel: con las notas
    // de clase solas, el Excel tiene las columnas de los criterios, como el PDF.
    return disenoEvaluacion(plan, hayCasillas(papel, group.id, period.id) ? cuantasCasillas(plan?.criterios) : null);
  });
  const NCOL = Math.max(16, ...disenos.map((d) => d.total));
  const vacia = () => Array(NCOL).fill("");
  const rows = [[`CUADRO DE EVALUACIÓN - ${period.label.toUpperCase()}`, ...Array(NCOL - 1).fill("")]];
  const titleRows = [0];
  const headerRows = [];
  const actRows = [];
  // La explicación va arriba de la hoja: el maestro no tiene que adivinar sobre
  // cuánto calificar cada criterio.
  const filaNota = rows.length;
  // Quien se evalúa con adaptación significativa lleva «*» (ver marcaAdaptada).
  const conAdaptada = selectedGroups.some((g) => g.students.some((s) => marcaDe(s, g)));
  rows.push([EXPLICACION_CALIFICACION + (conAdaptada ? ` ${LEYENDA_ADAPTADA}` : ""), ...Array(NCOL - 1).fill("")]);
  const notas = {};
  const bloques = [];

  selectedGroups.forEach((group, g) => {
    const d = disenos[g];
    // Inicial: sin puntaje (ver evaluacionCualitativa). Tres columnas para
    // escribir, como la Libreta de Inicial; sin fórmulas ni centralizador.
    if (evaluacionCualitativa(group)) {
      titleRows.push(rows.length);
      rows.push([`${group.label} | ${pending(config.area)} | EVALUACIÓN CUALITATIVA (Inicial, sin puntaje)`, ...Array(NCOL - 1).fill("")]);
      const head = vacia();
      head[0] = "N°"; head[1] = "RUDE"; head[2] = "APELLIDOS Y NOMBRES";
      head[3] = "LOGROS (lo que ya hace)"; head[4] = "EN PROCESO (lo que aún necesita)"; head[5] = "APOYOS Y RECOMENDACIONES";
      headerRows.push(rows.length);
      rows.push(head);
      notas[group.id] = [];
      group.students.forEach((student, index) => {
        const fila = vacia();
        fila[0] = index + 1; fila[1] = `⁠${student.rude}`; fila[2] = student.name;
        rows.push(fila);
      });
      return;
    }
    titleRows.push(rows.length);
    rows.push([
      `${group.label} | ${pending(config.area)}${d.dePDC ? " | criterios de tus PDC del trimestre" : ""}`,
      ...Array(NCOL - 1).fill(""),
    ]);
    const act = vacia();
    act[0] = d.dePDC ? "CRITERIO DE EVALUACIÓN (de tu PDC)" : "ACTIVIDAD / TEMA EVALUADO";
    d.dims.forEach((dim) => dim.items.forEach((item) => { act[item.col] = item.tema; }));
    actRows.push(rows.length);
    rows.push(act);
    const head = vacia();
    head[0] = "N°"; head[1] = "RUDE"; head[2] = "APELLIDOS Y NOMBRES";
    d.dims.forEach((dim) => {
      dim.items.forEach((item) => { head[item.col] = `${dim.nombre} · ${item.etiqueta} (sobre ${dim.peso})`; });
      head[dim.prom] = `${dim.nombre} (${dim.peso})`;
    });
    head[d.auto] = "AUTOEVAL. (5)"; head[d.nota] = "NOTA (100)";
    head[d.recuperacion] = "RECUPERACIÓN (nueva nota, reemplaza)"; head[d.final] = "NOTA FINAL (100)";
    head[d.valor] = "VALORACIÓN"; head[d.situacion] = "SITUACIÓN";
    headerRows.push(rows.length);
    rows.push(head);
    const desde = rows.length;
    notas[group.id] = [];
    group.students.forEach((student, index) => {
      const fila = vacia();
      fila[0] = index + 1; fila[1] = `⁠${student.rude}`; fila[2] = student.name + marcaDe(student, group);
      notas[group.id].push(XLSX.utils.encode_col(d.final) + (rows.length + 1));
      rows.push(fila);
    });
    bloques.push({ d, desde, hasta: rows.length - 1, act: actRows.at(-1), group });
  });

  const merges = titleRows.map((row) => ({ s: { r: row, c: 0 }, e: { r: row, c: NCOL - 1 } }));
  merges.push({ s: { r: filaNota, c: 0 }, e: { r: filaNota, c: NCOL - 1 } });
  actRows.forEach((row) => merges.push({ s: { r: row, c: 0 }, e: { r: row, c: 2 } }));
  const sheet = makeStyledSheet(rows, {
    titleRows,
    headerRows,
    widths: [6, 20, 34, ...Array(NCOL - 3).fill(10)],
    merges,
    freeze: { xSplit: 3, ySplit: 2 },
  });

  const cel = (c, r) => XLSX.utils.encode_col(c) + (r + 1);
  const put = (c, r, f, t = "n") => {
    const a = cel(c, r);
    sheet[a] = { t, f, v: t === "n" ? 0 : "", s: sheet[a]?.s };
  };
  const rowHeights = [];
  rowHeights[filaNota] = { hpt: 42 };
  const aNota = cel(0, filaNota);
  sheet[aNota].s = { font: { sz: 9, italic: true }, alignment: { wrapText: true, vertical: "center" }, fill: { fgColor: { rgb: XLSX_COLORS.pending } } };

  bloques.forEach(({ d, desde, hasta, act, group }) => {
    if (evaluacionCualitativa(group)) return;
    // La asistencia sobre 10 sale de la hoja de asistencia del mismo trimestre.
    const colAsist = d.dims[0].items.find((item) => item.clave === "asistencia")?.col;
    const enAsist = asistencia?.filas?.[group.id];
    for (let r = desde; r <= hasta; r += 1) {
      const filaAsist = enAsist?.filas?.[r - desde];
      if (colAsist != null && filaAsist != null) {
        const ref = (c) => `'${asistencia.hoja}'!${XLSX.utils.encode_col(c)}${filaAsist + 1}`;
        const nd = enAsist.nd;
        put(colAsist, r, formulaAsistencia(ref(9 + nd), ref(6 + nd), ref(7 + nd)));
      }
      const colParticipacion = d.dims[0].items.find((item) => item.clave === "participacion")?.col;
      d.dims.forEach((dim) => {
        const primero = cel(dim.items[0].col, r);
        const ultimo = cel(dim.items.at(-1).col, r);
        const promedio = `IFERROR(MIN(ROUND(AVERAGE(${primero}:${ultimo}),0),${dim.peso}),"")`;
        // El SER: con la asistencia SOLA queda en blanco (ponía 10 a todo el
        // curso a mitad de trimestre); con Participación o con algún criterio de
        // Ser de las clases, se calcula. La misma regla que el PDF
        // (combinarCasillas, registroEnPapel.js).
        const conAlgoDeSer = [colParticipacion, ...dim.items.filter((item) => item.clave !== "asistencia" && item.clave !== "participacion").map((item) => item.col)]
          .filter((c) => c != null)
          .map((c) => cel(c, r));
        put(
          dim.prom,
          r,
          dim.clave === "ser" && conAlgoDeSer.length ? `IF(COUNT(${conAlgoDeSer.join(",")})=0,"",${promedio})` : promedio,
        );
      });
      // Lo pasado del papel: el promedio de cada casilla, ya calculado.
      const delPapel = casillas?.[group.id]?.[period.id]?.[claveEstudiante(group.students[r - desde], group)];
      if (delPapel) {
        const escribir = (col, valor) => {
          if (col == null || valor === null) return;
          const a = cel(col, r);
          sheet[a] = { t: "n", v: valor, s: sheet[a]?.s };
        };
        const fijas = COLUMNAS_FIJAS_SER.length;
        escribir(d.dims[0].items.find((item) => item.clave === "participacion")?.col, valorDeCasilla(delPapel.participacion, "participacion"));
        d.dims.forEach((dim) => {
          const desdeItem = dim.clave === "ser" ? fijas : 0;
          dim.items.slice(desdeItem).forEach((item, k) => escribir(item.col, valorDeCasilla(delPapel[`${dim.clave}:${k}`], `${dim.clave}:${k}`)));
        });
        escribir(d.auto, valorDeCasilla(delPapel.auto, "auto"));
      }
      const partes = [...d.dims.map((dim) => cel(dim.prom, r)), cel(d.auto, r)];
      // La nota del trimestre sólo con las CUATRO partes. Antes sumaba lo que
      // hubiera: con la asistencia sola ponía «nota 10 · REPROBADO» a todo el
      // curso a mitad de trimestre.
      put(d.nota, r, `IF(COUNT(${partes.join(",")})<${partes.length},"",ROUND(SUM(${partes.join(",")}),0))`);
      const rec = cel(d.recuperacion, r);
      put(d.final, r, `IF(N(${rec})>0,MIN(100,ROUND(${rec},0)),${cel(d.nota, r)})`);
      put(d.valor, r, formulaValoracion(cel(d.final, r)), "s");
      put(d.situacion, r, `IF(${cel(d.final, r)}="","",IF(${cel(d.final, r)}>=51,"APROBADO","REPROBADO"))`, "s");
    }
    // Criterio o tema en vertical sobre cada columna de nota.
    rowHeights[act] = { hpt: d.dePDC ? 150 : 100 };
    for (let c = 3; c < d.total; c += 1) {
      const a = cel(c, act);
      if (!sheet[a]) sheet[a] = { t: "s", v: "" };
      sheet[a].s = {
        ...(sheet[a].s || {}),
        font: { sz: 8 },
        alignment: { textRotation: 90, vertical: "bottom", horizontal: "center", wrapText: true },
      };
    }
    const la = cel(0, act);
    if (sheet[la]) {
      sheet[la].s = { ...(sheet[la].s || {}), font: { bold: true, sz: 9 }, alignment: { vertical: "center", horizontal: "left", wrapText: true } };
    }
  });
  sheet["!rows"] = rowHeights;

  const nombreHoja = `EVAL ${period.label.match(/\d+/)?.[0] || "1"}`;
  XLSX.utils.book_append_sheet(workbook, sheet, nombreHoja);
  return { hoja: nombreHoja, notas };
}

// El centralizador toma la nota de cada trimestre de su hoja de evaluación: antes
// eran columnas vacías que el maestro copiaba a mano.
function addCentralizerSheet(workbook, selectedGroups, periods, evaluaciones = {}, marcaDe = () => "") {
  const rows = [
    ["CENTRALIZADOR DE CALIFICACIONES", "", "", "", "", "", "", "", "", ""],
    ["N°", "RUDE", "APELLIDOS Y NOMBRES", "CURSO", ...periods.map((period) => period.label), "PROMEDIO ANUAL", "VALORACIÓN", "SITUACIÓN"],
  ];
  const refs = [];
  let number = 1;
  selectedGroups.forEach((group) => {
    group.students.forEach((student, index) => {
      rows.push([number, `⁠${student.rude}`, student.name + marcaDe(student, group), `${student.grade}° ${student.parallel}`, ...periods.map(() => ""), "", "", ""]);
      refs.push({ r: rows.length - 1, groupId: group.id, index });
      number += 1;
    });
  });
  const totalColumns = 7 + periods.length;
  const sheet = makeStyledSheet(rows, {
    titleRows: [0],
    headerRows: [1],
    widths: [6, 20, 34, 12, ...periods.map(() => 16), 17, 14, 24],
    merges: [{ s: { r: 0, c: 0 }, e: { r: 0, c: totalColumns - 1 } }],
    freeze: { xSplit: 4, ySplit: 2 },
  });
  refs.forEach(({ r, groupId, index }) => {
    const celdas = [];
    periods.forEach((period, p) => {
      const ev = evaluaciones[period.id];
      const origen = ev?.notas?.[groupId]?.[index];
      if (!origen) return;
      const a = XLSX.utils.encode_col(4 + p) + (r + 1);
      const ref = `'${ev.hoja}'!${origen}`;
      sheet[a] = { t: "n", f: `IF(${ref}="","",${ref})`, v: 0, s: sheet[a]?.s };
      celdas.push(a);
    });
    if (!celdas.length) return;
    // El promedio ANUAL es el de los tres trimestres (Reglamento, Art. 58): con
    // uno o dos no es anual. Antes promediaba los que hubiera en el archivo y,
    // exportando sólo el 3.º, su nota salía como «promedio final».
    const aProm = XLSX.utils.encode_col(4 + periods.length) + (r + 1);
    sheet[aProm] = { t: "n", f: `IF(COUNT(${celdas.join(",")})<3,"",ROUND(AVERAGE(${celdas.join(",")}),0))`, v: 0, s: sheet[aProm]?.s };
    const aVal = XLSX.utils.encode_col(5 + periods.length) + (r + 1);
    sheet[aVal] = { t: "s", f: formulaValoracion(aProm), v: "", s: sheet[aVal]?.s };
    // Menos de 51 de promedio anual en un área retiene el año (Art. 58.a).
    const aSit = XLSX.utils.encode_col(6 + periods.length) + (r + 1);
    sheet[aSit] = { t: "s", f: `IF(${aProm}="","",IF(${aProm}<51,"RETENIDO (menos de 51 en el área)","PROMOVIDO"))`, v: "", s: sheet[aSit]?.s };
  });
  XLSX.utils.book_append_sheet(workbook, sheet, "CENTRALIZADOR");
}

// El avance de contenidos desglosado desde los PDC: cada semana de cada PDC con
// sus fechas, para marcar cómo avanzó. Sin PDC, filas en blanco como antes.
function addProgressSheet(workbook, selectedGroups, config, periods = [], planes) {
  const rows = [
    ["AVANCE CURRICULAR / MODULAR", "", "", "", "", "", "", "", ""],
    ["FECHA", "CURSO", "CAMPO / ÁREA", "CONTENIDO", "OBJETIVO", "ACTIVIDAD", "EVIDENCIA", "ESTADO (avanzado / parcial / pendiente)", "OBSERVACIONES"],
  ];
  selectedGroups.forEach((group) => {
    const conPlan = periods.filter((period) => planes?.[group.id]?.[period.id]);
    if (!conPlan.length) {
      for (let index = 0; index < 5; index += 1) {
        rows.push(["", group.label, pending(config.area), "", "", "", "", "PENDIENTE", ""]);
      }
      return;
    }
    conPlan.forEach((period) => {
      planes[group.id][period.id].avance.forEach((a) => {
        rows.push([
          `${period.label} · PDC ${a.num} · Sem. ${a.semana}\n${formatDate(a.desde)} al ${formatDate(a.hasta)}`,
          group.label,
          pending(config.area),
          a.tienePdc ? a.contenido : "PDC por armar",
          a.objetivo,
          a.actividad,
          "",
          "",
          "",
        ]);
      });
    });
  });
  const sheet = makeStyledSheet(rows, {
    titleRows: [0],
    headerRows: [1],
    widths: [24, 30, 22, 34, 34, 40, 20, 18, 24],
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

/**
 * Las licencias del cuaderno y si tienen la foto del permiso (29-10-2026). Va
 * en hoja aparte: una columna más en la de asistencia correría las fórmulas
 * que cuentan las L.
 */
function addPermisosSheet(workbook, selectedGroups, marcas, permisos = {}) {
  const filas = [];
  for (const group of selectedGroups) {
    const nombreDe = new Map(group.students.map((s) => [claveEstudiante(s, group), s.name]));
    for (const [fecha, porClave] of Object.entries(marcas?.[group.id] ?? {}).sort(([a], [b]) => a.localeCompare(b))) {
      for (const [clave, m] of Object.entries(porClave ?? {})) {
        if (m !== "L") continue;
        filas.push([group.label, fecha.split("-").reverse().join("/"), nombreDe.get(clave) ?? "", permisos[`${group.id}|${fecha}|${clave}`] ? "Sí" : "No"]);
      }
    }
  }
  if (!filas.length) return;
  const sheet = makeStyledSheet(
    [["LICENCIAS Y PERMISOS", "", "", ""], ["Curso", "Fecha", "Estudiante", "Foto del permiso"], ...filas],
    { titleRows: [0], headerRows: [1], widths: [14, 12, 40, 18], merges: [{ s: { r: 0, c: 0 }, e: { r: 0, c: 3 } }] },
  );
  XLSX.utils.book_append_sheet(workbook, sheet, "PERMISOS");
}

/**
 * Las clases extra fuera de horario (08-11-2026): hoja aparte, para que su
 * lista no se mezcle con la asistencia del horario ni con sus fórmulas. Arriba
 * el resumen de cada una; debajo, la lista de cada curso con una columna por
 * clase extra.
 */
function addClasesExtraSheet(workbook, selectedGroups, clasesExtra = {}, periods = [], rangos = {}) {
  const inicios = periods.map((p) => rangos?.[p.id]?.inicio).filter(Boolean).sort();
  const fines = periods.map((p) => rangos?.[p.id]?.fin).filter(Boolean).sort();
  const rango = { desde: inicios[0], hasta: fines.at(-1) };
  const filas = [["CLASES Y ACTIVIDADES FUERA DE HORARIO", "", "", "", "", ""], ["Fecha", "Hora", "Curso", "Motivo", "Vinieron", "Cómo fue"]];
  const merges = [{ s: { r: 0, c: 0 }, e: { r: 0, c: 5 } }];
  const titleRows = [0];
  const headerRows = [1];
  let hay = false;
  for (const group of selectedGroups) {
    for (const c of clasesExtraDelCurso(clasesExtra, group.id, rango)) {
      hay = true;
      const r = resumenClaseExtra(c, [group], claveEstudiante).porCurso[0];
      filas.push([fechaLargaExtra(c.fecha), textoHora(c), group.label, `${textoMotivoExtra(c)}${c.poa ? " (POA)" : ""}`, r.marcados ? `${r.vinieron} de ${r.total}` : "Sin lista", textoComoFue(c.comoFue)]);
    }
  }
  if (!hay) return;
  for (const group of selectedGroups) {
    const suyas = clasesExtraDelCurso(clasesExtra, group.id, rango);
    if (!suyas.length) continue;
    filas.push([]);
    titleRows.push(filas.length);
    filas.push([`${group.label} · lista de las clases extra`]);
    headerRows.push(filas.length);
    filas.push(["N°", "Estudiante", ...suyas.map((c) => `${c.fecha.slice(8, 10)}/${c.fecha.slice(5, 7)}`), "Vino"]);
    group.students.forEach((s, i) => {
      const clave = claveEstudiante(s, group);
      const marcasDe = suyas.map((c) => c.marcas?.[group.id]?.[clave]);
      filas.push([i + 1, s.name, ...marcasDe.map(marcaImpresaExtra), marcasDe.filter((m) => m === "A" || m === "R").length]);
    });
  }
  filas.push([]);
  filas.push([LEYENDA_EXTRA]);
  const sheet = makeStyledSheet(filas, { titleRows, headerRows, widths: [14, 32, 12, 30, 12, 60], merges });
  XLSX.utils.book_append_sheet(workbook, sheet, "CLASES EXTRA");
}

/**
 * El cuaderno en Excel, con las fórmulas. Lleva lo que se llena o se modifica
 * —portada, horario, filiación, registro (asistencia y evaluación, con la
 * autoevaluación dentro), centralizador y avance— según lo marcado en «¿Qué
 * quieres imprimir?» (usuario, 08-10-2026). Los PDC, las guías, el cuadernillo y
 * las evaluaciones van sólo en el PDF.
 *
 * El centralizador toma las notas con fórmulas de las hojas EVAL: sin el
 * registro no tiene de dónde, y no se agrega.
 */
function exportWorkbook({ config, data, selectedGroups, groupDays, calendarMap, periods, planes, horasPorCurso, cargaOficial, marcas, casillas, casillasPapel, nee, opciones = {} }) {
  const marcaDe = marcaAdaptada(nee, claveEstudiante);
  const workbook = XLSX.utils.book_new();
  if (opciones.portada !== false) addCoverSheet(workbook, config, data, selectedGroups);
  addConfigurationSheet(workbook, config, selectedGroups, groupDays, calendarMap, periods);
  if (opciones.horario !== false) addScheduleSheet(workbook, selectedGroups, config, groupDays, horasPorCurso, cargaOficial);
  if (opciones.filiacion !== false) addFiliationSheet(workbook, selectedGroups, config);
  const conRegistro = opciones.registro !== false;
  const evaluaciones = {};
  if (conRegistro)
    periods.forEach((period) => {
      const asistencia = addAttendanceSheet(workbook, period, selectedGroups, calendarMap, config, planes, marcas);
      evaluaciones[period.id] = addEvaluationSheet(workbook, period, selectedGroups, config, planes, asistencia, casillas, marcaDe, casillasPapel ?? casillas);
    });
  if (conRegistro && opciones.centralizador !== false) addCentralizerSheet(workbook, selectedGroups, periods, evaluaciones, marcaDe);
  if (opciones.avance !== false) addProgressSheet(workbook, selectedGroups, config, periods, planes);
  addStatisticsSheet(workbook, selectedGroups);
  addPendingSheet(workbook, config, data);
  addRulesSheet(workbook, data);
  addPermisosSheet(workbook, selectedGroups, marcas, config.permisosConFoto);
  if (opciones.clasesExtra !== false) addClasesExtraSheet(workbook, selectedGroups, config.clasesExtra, periods, config.rangosEfectivos);

  // Por descargarArchivo y no XLSX.writeFile: en el celular, el Excel bajado
  // después de otro archivo se perdía en silencio (04-11-2026).
  const bytes = XLSX.write(workbook, { bookType: "xlsx", type: "array" });
  const tipo = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
  descargarArchivo(new Blob([bytes], { type: tipo }), nombreCuaderno("cuaderno-pedagogico", { config, grupos: selectedGroups, periodos: periods, ext: "xlsx" }));
}

// El nombre del área tal como está escrito en el PDC (para explicar el aviso
// de «área parecida»: el cuaderno dice una cosa y el PDC otra).
const areaDelPdcElegido = (pdc) =>
  (Array.isArray(pdc?.pdc_areas) ? pdc.pdc_areas : []).map((a) => a?.area).filter(Boolean).join(", ") || pdc?.area || "";

// El número de grado («4° C» → «4»), para ofrecer primero los PDC del mismo grado.
const gradoDe = (grado) => String(grado ?? "").match(/\d{1,2}/)?.[0] ?? "";

// Edad aproximada a la gestión, a partir del año de la fecha de nacimiento.
function edadDe(birthDate, gestion) {
  const y = String(birthDate).match(/(\d{4})/);
  if (!y) return "";
  const e = Number(gestion) - Number(y[1]);
  return e > 0 && e < 120 ? String(e) : "";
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

// «Jueves» o «Lun, Jue» — los días que el maestro da clase, para el resumen del
// paso. Con horarios distintos por curso se dice así, sin listarlos todos.
function diasLegibles(diasPorCurso, grupos) {
  const juntos = new Set(grupos.flatMap((g) => diasPorCurso[g.id] ?? []));
  const distintos = grupos.some(
    (g) => (diasPorCurso[g.id] ?? []).length !== juntos.size,
  );
  if (distintos) return "Horario por curso";
  return (
    [...juntos]
      .sort((a, b) => ((a + 6) % 7) - ((b + 6) % 7))
      .map((d) => WEEKDAYS.find((w) => w.value === d)?.label)
      .filter(Boolean)
      .join(", ") || "Sin días elegidos"
  );
}

/** Cuántas clases tiene el primer curso en los trimestres elegidos. */
function primerCursoConClases(grupos, periodos, calendarMap) {
  const g = grupos[0];
  if (!g) return 0;
  return periodos.reduce((n, p) => n + (calendarMap[g.id]?.[p.id]?.length ?? 0), 0);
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
const STORAGE_PREFIX = PREFIJO_CUADERNO;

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
    return true;
  } catch {
    // Cuota llena o almacenamiento bloqueado. Antes se ignoraba en silencio y
    // el maestro creía tener guardado algo que no estaba: ahora se avisa.
    return false;
  }
}

// Envoltorio: remonta el editor cuando se conoce el id del usuario, para poder
// hidratar el estado inicial desde localStorage sin efectos (evita el warning
// react-hooks/set-state-in-effect que rompería el trinquete del lint).
export default function CuadernoPedagogico() {
  const { profile } = useAuth();
  const userId = profile?.id ?? null;
  useEffect(() => precargarCuandoQuieto(VENTANAS_DIFERIDAS), []);
  // Las guías de aula se bajan sólo con un curso de Primaria (guiasClase/index.js).
  // Sin cuaderno en este equipo no se sabe qué vendrá de la cuenta: se bajan antes
  // de abrir, para que ninguna clase se evalúe sin su guía. Con cuaderno sin
  // Primaria no se bajan; si después se pega una lista de Primaria, el editor
  // las pide y se vuelve a montar con ellas (al desmontar guarda lo último).
  const guardadoInicial = useMemo(() => (userId ? leerGuardado(STORAGE_PREFIX + userId) : null), [userId]);
  const [guiasListas, setGuiasListas] = useState(guiasDeAulaListas);
  const [pedidas, setPedidas] = useState(false);
  const antesDeAbrir = Boolean(userId) && !guiasListas && (!guardadoInicial || tienePrimaria(guardadoInicial));
  useEffect(() => {
    if (guiasListas || !(antesDeAbrir || pedidas)) return undefined;
    let vivo = true;
    cargarGuiasDeAula()
      .then(() => vivo && setGuiasListas(true))
      .catch(() => vivo && setPedidas(false));
    return () => {
      vivo = false;
    };
  }, [guiasListas, antesDeAbrir, pedidas]);
  if (antesDeAbrir) return <p className="py-10 text-center text-sm text-muted-foreground">Un momentito…</p>;
  return (
    <CuadernoEditor
      key={`${userId ?? "anon"}${guiasListas ? ":guias" : ""}`}
      userId={userId}
      pedirGuiasDeAula={guiasListas ? null : () => setPedidas(true)}
    />
  );
}

// ¿Algún curso de Primaria, en esta unidad educativa o en las otras?
function tienePrimaria(estado) {
  const grupos = [
    ...(estado?.data?.groups ?? []),
    ...Object.values(estado?.unidades?.otras ?? {}).flatMap((u) => u?.estado?.data?.groups ?? []),
  ];
  return grupos.some((g) => /primaria/i.test(String(g?.level ?? "")));
}

function CuadernoEditor({ userId, pedirGuiasDeAula }) {
  const { profile, identidad, refreshProfile } = useAuth();
  const { pdcs, fetchPDCs, savePDC, updatePDC, loading: cargandoPdcs } = usePDC();
  // Los del maestro para sus cursos: sin los hechos para otros (lib/pdcsDelCuaderno.js).
  const pdcsMios = useMemo(() => (pdcs || []).filter((p) => !esParaOtro(p)), [pdcs]);
  const { toast, confirmar } = useToast();
  const { abrirRecarga } = useRecarga();
  const ilimitado = esIlimitado(profile);
  // Desde Inicio, «Pasar lista» llega con el curso: la lista se abre de una.
  const ubicacion = useLocation();
  const desdeInicio = ubicacion.state?.pasarLista ?? null;
  // Desde el buscador y los accesos de Inicio (14-10-2026) se llega directo a
  // una herramienta: «notas», «ruta», «nee»… Sólo si el cuaderno ya tiene
  // cursos; si no, se cae en «Preparar», como siempre.
  const herramientaDesdeInicio = ubicacion.state?.herramienta ?? null;
  // Viene de descargar un PDC (NuevoPDC: «Sigue en tu cuaderno»): trae su curso
  // para dejar la lista pegada con el nivel, el grado y el paralelo ya puestos.
  const desdePdc = ubicacion.state?.desdePdc ?? null;
  const navigate = useNavigate();
  // Los escudos y la marca de agua listos antes de la primera descarga: varios
  // PDF (evaluaciones, rúbricas, NEE…) se arman sin esperar y la toman de aquí.
  useEffect(() => {
    obtenerIdentidad().catch(() => null);
  }, []);
  useEffect(() => {
    // Se olvida al entrar: al recargar, la herramienta se volvía a abrir sola.
    if (herramientaDesdeInicio) navigate("/cuaderno", { replace: true, state: null });
  }, [herramientaDesdeInicio, navigate]);

  const storageKey = userId ? STORAGE_PREFIX + userId : null;
  // Lee el guardado del equipo una sola vez para sembrar el estado inicial.
  const guardado = useMemo(() => leerGuardado(storageKey), [storageKey]);
  const conCursosGuardados = Boolean(guardado?.data && guardado?.selectedGroupIds?.length);
  const abrirAlEntrar = conCursosGuardados ? herramientaDesdeInicio : null;
  const ueKey = userId ? UE_PREFIX + userId : null;
  const datosUE = useMemo(() => leerGuardado(ueKey), [ueKey]);

  // La lista cargada actual ya se pagó: no vuelve a cobrar al re-exportar ni al
  // pedir el otro formato. Se reinicia al cargar una lista SIE distinta.
  // Qué lista se pagó (la firma de sus cursos). Se guarda con el cuaderno: antes
  // el pago vivía sólo mientras la página estaba abierta, y al recargar —o al
  // volver al día siguiente a imprimir la guía de «Hoy»— se cobraba otra vez la
  // misma lista. La regla es 5 créditos por lista cargada.
  const [listaPagada, setListaPagada] = useState(guardado?.listaPagada ?? "");
  const [cobrando, setCobrando] = useState(false);
  const [periodoInforme, setPeriodoInforme] = useState("");
  // El cuadernillo del estudiante: sólo qué mes se eligió. Los meses con sus
  // guías se calculan EN VIVO (ver `opcionesCuadernillo`): antes se guardaban al
  // abrir la sección y, si el maestro cambiaba el PDC después, seguía bajando
  // la guía vieja (pedido del usuario, 30-09-2026).
  const [cuadernillo, setCuadernillo] = useState(null);
  // De qué curso salen las credenciales: de a uno, para que el PDF no pese (30-10-2026).
  const [cursoCredenciales, setCursoCredenciales] = useState("");
  // Guardado local opt-in (apagado salvo que ya hubiera algo guardado en el equipo).
  const [guardarEnEquipo, setGuardarEnEquipo] = useState(guardado != null);
  const [yaExporto, setYaExporto] = useState(false);

  const [dataGuardada, setData] = useState(guardado?.data ?? null);
  // Lo guardado puede traer «Secundaria · 1° A»: se muestra «1.° A de Secundaria».
  const data = useMemo(() => conCursosLegibles(dataGuardada), [dataGuardada]);
  // El curso de ejemplo (lib/cursoEjemplo.js): nombres inventados, para recorrer
  // el cuaderno antes de tener la lista. Ni se sube a la cuenta ni cobra.
  const esEjemplo = esCuadernoDeEjemplo(data);
  const cuadernoPagado = Boolean(listaPagada) && listaPagada === firmaLista(data);
  // Si este equipo ya traía una lista guardada, lo de la cuenta sólo entra
  // cuando es más nuevo (si no, se pisaría el trabajo recién hecho aquí).
  const hayDatosLocales = useRef(Boolean(guardado?.data?.groups?.length));
  // Un guardado de antes del calendario por trimestres no trae sus campos: se
  // completan con los de ahora en vez de romper.
  const [config, setConfig] = useState({ ...INITIAL_CONFIG, ...(datosUE ?? {}), ...(guardado?.config ?? {}) });
  const [selectedGroupIds, setSelectedGroupIds] = useState(guardado?.selectedGroupIds ?? []);
  const [groupDays, setGroupDays] = useState(guardado?.groupDays ?? {});
  const [calendarMode, setCalendarMode] = useState(guardado?.calendarMode ?? "automatico");
  const [manualDates, setManualDates] = useState(guardado?.manualDates ?? {});
  const [previewGroupId, setPreviewGroupId] = useState("");
  const [previewPeriodId, setPreviewPeriodId] = useState("trimestre-1");
  const [busy, setBusy] = useState(false);
  const [message, setMessage] = useState("");
  const [error, setError] = useState("");
  // El error que se arregla en «Mis clases»: lleva un botón para ir. Se guarda
  // el texto, no un sí/no, para que otro error no herede el botón.
  const [errorMisClases, setErrorMisClases] = useState("");
  // Cómo se carga la lista: la nómina del SIE en PDF o pegada a mano.
  // Quien llega desde su PDC casi nunca tiene la nómina del SIE en el celular,
  // pero sí la lista en WhatsApp o Excel: arranca en «pegar».
  const [modoLista, setModoLista] = useState(desdePdc && !guardado?.data ? "pegar" : "pdf");
  const [pegado, setPegado] = useState(() => {
    const curso = desdePdc ? cursoDelPdc(desdePdc) : {};
    // Sin PDC de origen, el nivel del perfil: casi siempre es el de su lista.
    const delPerfil = ["Inicial", "Primaria", "Secundaria"].includes(profile?.nivel) ? profile.nivel : "";
    return { nivel: curso.nivel || delPerfil || "Secundaria", grado: curso.grado ?? "", paralelo: curso.paralelo ?? "", turno: "Mañana", texto: "" };
  });
  // Conectar los PDC: encendido de entrada. `eleccionesPDC` guarda sólo lo que el
  // maestro cambió a mano: "curso|periodo|N°" → id del PDC, o "" para ninguno.
  // Las asistencias pasadas con el QR o con el dedo: { curso: { fecha: { estudiante: 'A' } } }.
  const [marcas, setMarcas] = useState(guardado?.marcas ?? {});
  // Lo evaluado en cada clase: { curso: { fecha: { estudiante: { producto: valor } } } }.
  const [notas, setNotas] = useState(guardado?.notas ?? {});
  // Los meses que el maestro confirmó en el cierre: { curso: { mes: fecha } }.
  // Sólo esos llegan al registro oficial.
  const [cierres, setCierres] = useState(guardado?.cierres ?? {});
  // Las metas que ajustó por curso: { curso: { producto: número } }.
  const [metas, setMetas] = useState(guardado?.metas ?? {});
  // Lo pasado del registro en papel, casilla por casilla (lib/registroEnPapel.js).
  const [casillas, setCasillas] = useState(guardado?.casillas ?? {});
  const [papelAbierto, setPapelAbierto] = useState(false);
  // Los estudiantes con necesidades educativas, por curso (lib/neeCuaderno.js).
  const [nee, setNee] = useState(guardado?.nee ?? {});
  // Estudiantes ausentes por un tiempo y sus tareas (lib/ausenciasCuaderno.js).
  const [ausencias, setAusencias] = useState(guardado?.ausencias ?? {});
  const [ausenciasAbierto, setAusenciasAbierto] = useState(abrirAlEntrar === "ausencias" ? guardado.selectedGroupIds[0] : null);
  // Trabajos y presentaciones calificados a mano (lib/trabajosCuaderno.js).
  const [trabajos, setTrabajos] = useState(guardado?.trabajos ?? {});
  // Lo leído de las hojas de burbujas, aparte de los trabajos (lib/pruebasBurbujas.js).
  const [lecturas, setLecturas] = useState(guardado?.lecturas ?? {});
  const [pruebaAbierta, setPruebaAbierta] = useState(null); // { cursoId, id, desde: "tareas" | "evaluaciones" }
  // «📝 Evaluaciones» (08-11-2026): todas las pruebas, por trimestre y curso.
  const [evaluacionesAbierto, setEvaluacionesAbierto] = useState(false);
  // Los proyectos de demostración de fin de trimestre (02-10-2026).
  const [proyectos, setProyectos] = useState(guardado?.proyectos ?? {});
  const [proyectoAbierto, setProyectoAbierto] = useState(false);
  // La evaluación de logros de cada trimestre (02-10-2026): no suma a la nota.
  const [logros, setLogros] = useState(guardado?.logros ?? {});
  const [logrosAbierto, setLogrosAbierto] = useState(false);
  // La Ruta de refuerzo de la Estrategia de Fortalecimiento 2026 (lib/rutaRefuerzo.js).
  const [refuerzo, setRefuerzo] = useState(guardado?.refuerzo ?? {});
  const [rutaAbierta, setRutaAbierta] = useState(abrirAlEntrar === "ruta");
  const [estrategiaSecAbierta, setEstrategiaSecAbierta] = useState(false);
  const [diagnosticoAbierto, setDiagnosticoAbierto] = useState(abrirAlEntrar === "diagnostico");
  const [autoImprimirAbierto, setAutoImprimirAbierto] = useState(false);
  // Qué documentos se descargaron y con qué versión de cada PDC (02-10-2026):
  // si el PDC cambia después, el documento aparece «por actualizar».
  const [descargas, setDescargas] = useState(guardado?.descargas ?? {});
  // false, true (el primer curso) o { cursoId } (desde «Hoy en clase»).
  const [trabajosAbierto, setTrabajosAbierto] = useState(abrirAlEntrar === "tareas");
  // Las fotos viven en la base del navegador, no en el cuaderno guardado (que
  // tiene ~5 MB): aquí sólo se lleva cuáles hay (lib/fotosCuaderno.js).
  const [permisosAbierto, setPermisosAbierto] = useState(false);
  const [porcentajesAbierto, setPorcentajesAbierto] = useState(false);
  const [ayudaAbierta, setAyudaAbierta] = useState(false);
  const [observacionesAbierto, setObservacionesAbierto] = useState(false);
  const [fotosPorTrabajo, setFotosPorTrabajo] = useState({});
  const [permisosFoto, setPermisosFoto] = useState({});
  const recargarFotos = useCallback(() => {
    if (!userId) return;
    contarFotosDeTrabajos(userId).then(setFotosPorTrabajo).catch(() => {});
    permisosConFoto(userId).then(setPermisosFoto).catch(() => {});
  }, [userId]);
  useEffect(() => {
    recargarFotos();
    if (!userId) return undefined;
    // Los permisos que se fotografiaron sin señal suben al volver la conexión.
    const subir = () => subirPermisosPendientes(userId).catch(() => {});
    subir();
    window.addEventListener("online", subir);
    return () => window.removeEventListener("online", subir);
  }, [recargarFotos, userId]);
  const [notasAbierto, setNotasAbierto] = useState(abrirAlEntrar === "notas");
  // El cierre del PDC se abre como ventana desde el tablero (14-10-2026): antes
  // estaba dentro del paso 4 de «Preparar», plegado, y en el celular no se hallaba.
  const [cierreAbierto, setCierreAbierto] = useState(abrirAlEntrar === "cierre");
  // Al «Poner notas» desde el cierre, cerrar la clase vuelve al cierre.
  const [volverAlCierre, setVolverAlCierre] = useState(false);
  // Dos zonas (revisión del recorrido, 30-09-2026): lo de cada día y lo que se
  // prepara una vez o se descarga al cerrar. Con la lista lista, se abre en el día.
  // «Imprimir» y «Hacer mi PDC» del Inicio abren un paso de «Preparar» (4 y 3).
  const pasoAlEntrar = { descargar: 4, "crear-pdc": 3 }[abrirAlEntrar] ?? null;
  const [zona, setZona] = useState(conCursosGuardados && !pasoAlEntrar ? "dia" : "preparar");
  const [neeAbierto, setNeeAbierto] = useState(abrirAlEntrar === "nee" ? (guardado.data.groups?.[0]?.id ?? "") : null);
  const [importarNeeAbierto, setImportarNeeAbierto] = useState(false);
  // Los cuadernos de las otras unidades educativas del maestro (ver
  // lib/unidadesCuaderno.js). El activo vive en los estados de arriba.
  const [unidades, setUnidades] = useState(guardado?.unidades ?? SIN_UNIDADES);
  // Llegó un curso de Primaria (lista pegada, ejemplo o lo de la cuenta) sin las
  // guías de aula: se piden y el cuaderno se vuelve a abrir con ellas.
  const conPrimaria = tienePrimaria({ data: dataGuardada, unidades });
  useEffect(() => {
    if (conPrimaria) pedirGuiasDeAula?.();
  }, [conPrimaria, pedirGuiasDeAula]);
  // Dos líneas de trabajo (dueño, 30-12-2026; lib/pdcsDelCuaderno.js): sólo los
  // hechos para ESTE cuaderno entran. Los sueltos y los de «Elaborar PDC» ya no
  // se ofrecen: sólo el cuaderno crea PDC para el cuaderno.
  const pdcsDeEsteCuaderno = useMemo(() => (pdcs || []).filter((p) => esDeEsteCuaderno(p, unidades.activa)), [pdcs, unidades.activa]);
  const [fichaAbierta, setFichaAbierta] = useState(false);
  const [nuevaGestionAbierta, setNuevaGestionAbierta] = useState(false);
  // La fecha del «Día sin clases» abierto, o null (components/DiaSinClases.jsx).
  const [sinClasesDe, setSinClasesDe] = useState(null);
  // «⭐ Clase extra» abierta: null o { vista, id, cursoId } (components/ClasesExtra.jsx).
  const [claseExtraAbierta, setClaseExtraAbierta] = useState(null);
  const [listaAbierta, setListaAbierta] = useState(Boolean(desdeInicio) || abrirAlEntrar === "lista" || abrirAlEntrar === "evaluar");
  // El curso cuya lista se está corrigiendo (ver components/EditorLista.jsx).
  const [editandoLista, setEditandoLista] = useState(null);
  // Desde «Hoy» la pantalla de pasar lista abre en ese curso, esa fecha y esa
  // pestaña (lista o evaluar); desde el paso 2, en la clase que sugiere el horario.
  const [listaDesde, setListaDesde] = useState(
    desdeInicio
      ? { cursoId: desdeInicio, fecha: aISO(new Date()), vista: "asistencia" }
      : abrirAlEntrar === "lista" || abrirAlEntrar === "evaluar"
        ? { vista: abrirAlEntrar === "evaluar" ? "evaluar" : "asistencia" }
        : null,
  );
  // Qué paso está abierto. `null` = todavía no lo eligió y manda el primero
  // que esté sin terminar: al volver, el maestro cae donde se quedó.
  const [pasoAbierto, setPasoAbierto] = useState(pasoAlEntrar);
  // El paso abierto desde el Inicio quedaba debajo de los de arriba: en el
  // celular el maestro veía «Mis estudiantes» y no lo que fue a buscar
  // (revisión de botones, 30-12-2026). Como en irAPreparar, se baja al paso.
  // Se fija al montar: el estado de la navegación se borra enseguida (arriba).
  const [bajarAlPaso] = useState(pasoAlEntrar);
  useEffect(() => {
    if (!bajarAlPaso) return undefined;
    const t = setTimeout(() => document.getElementById(`paso-cuaderno-${bajarAlPaso}`)?.scrollIntoView({ behavior: "smooth", block: "start" }), 300);
    return () => clearTimeout(t);
  }, [bajarAlPaso]);
  // Guardar el cuaderno en la cuenta (apagado por defecto: son datos de menores).
  const syncKey = userId ? SYNC_PREFIX + userId : null;
  const tsKey = userId ? SYNC_TS_PREFIX + userId : null;
  // Encendido salvo que el maestro lo haya apagado: sus datos van con su cuenta.
  const [enMiCuenta, setEnMiCuenta] = useState(() => (syncKey ? localStorage.getItem(syncKey) !== "0" : true));
  const [respaldoNube, setRespaldoNube] = useState(null); // { resumen, actualizado_en }
  const [sincronizando, setSincronizando] = useState(false);
  const [usarPDC, setUsarPDC] = useState(guardado?.usarPDC ?? true);
  const [eleccionesPDC, setEleccionesPDC] = useState(guardado?.eleccionesPDC ?? {});
  const [sinClaseDesde, setSinClaseDesde] = useState("");
  const [sinClaseHasta, setSinClaseHasta] = useState("");

  // Nadie exportó un cuaderno desde que se registran los cobros (24-08-2026) y
  // no había forma de saber si lo abrían y dónde lo dejaban.
  useEffect(() => {
    track("cuaderno_abierto");
  }, []);

  // Los PDC del maestro: el último trae el director y el área, que el perfil no
  // guarda, y todos juntos son los que se conectan con el cuaderno (paso 3).
  // Si ya llegaron una vez: antes de eso, «no tiene ningún PDC» sería falso.
  const [pdcsListos, setPdcsListos] = useState(false);
  const [descargandoPdc, setDescargandoPdc] = useState(null);
  // Cuándo se leyeron los PDC por última vez: «Actualizado al…» en el paso 4.
  const [pdcsLeidosEn, setPdcsLeidosEn] = useState(null);
  useEffect(() => {
    if (!userId) return undefined;
    fetchPDCs({ userId }).finally(() => {
      setPdcsListos(true);
      setPdcsLeidosEn(new Date());
    });
    // El PDC vacío se vuelve a armar en otra pestaña: al regresar, se releen los
    // PDC para que el cuaderno ya lo tome lleno.
    const alVolver = () => {
      if (document.visibilityState === "visible") fetchPDCs({ userId }).finally(() => setPdcsLeidosEn(new Date()));
    };
    document.addEventListener("visibilitychange", alVolver);
    return () => document.removeEventListener("visibilitychange", alVolver);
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
    // El curso de la lista pegada sale del último PDC si el maestro no puso otro.
    if (ultimoPdc) {
      const curso = cursoDelPdc(ultimoPdc);
      setPegado((p) => (p.grado || !curso.grado ? p : { ...p, ...curso, nivel: curso.nivel || p.nivel }));
    }
  }

  // Recuerda los datos de la unidad educativa en este equipo (sólo escribe).
  const firmaUE = DATOS_UE.map((campo) => config[campo] ?? "").join("|");
  useEffect(() => {
    if (!ueKey || !firmaUE.replaceAll("|", "")) return;
    const valores = firmaUE.split("|");
    escribirGuardado(ueKey, Object.fromEntries(DATOS_UE.map((campo, i) => [campo, valores[i]])));
  }, [ueKey, firmaUE]);

  // Sincroniza el guardado local (solo ESCRIBE al sistema externo; sin setState).
  // Se escribe cuando el maestro para un momento (0,4 s), no en cada toque:
  // pasar lista a 40 estudiantes reescribía el cuaderno entero 40 veces y en
  // celulares sencillos se sentía trabado (optimización del 14-10-2026).
  const guardadoPendiente = useRef(null);
  const [localFallo, setLocalFallo] = useState(false);
  useEffect(() => {
    if (!storageKey) return undefined;
    // Una gestión recién empezada se guarda aunque todavía no tenga lista: si
    // no, al recargar volvía el cuaderno del año pasado (lib/nuevaGestion.js).
    if (guardarEnEquipo && (data || hayOtrasConLista(unidades) || config.gestionEmpezadaEl)) {
      const payload = {
        data,
        config,
        selectedGroupIds,
        groupDays,
        calendarMode,
        manualDates,
        // Lo que el maestro cambió a mano en el paso 3: rehacerlo en cada visita
        // era el trabajo que más se repetía.
        usarPDC,
        eleccionesPDC,
        marcas,
        notas,
        cierres,
        metas,
        casillas,
        nee,
        ausencias,
        trabajos,
        lecturas,
        proyectos,
        logros,
        refuerzo,
        descargas,
        unidades,
        listaPagada,
      };
      const escribir = () => {
        guardadoPendiente.current = null;
        setLocalFallo(!escribirGuardado(storageKey, payload));
      };
      guardadoPendiente.current = escribir;
      const id = setTimeout(escribir, 400);
      return () => clearTimeout(id);
    }
    guardadoPendiente.current = null;
    localStorage.removeItem(storageKey);
    return undefined;
  }, [
    storageKey,
    guardarEnEquipo,
    data,
    config,
    selectedGroupIds,
    groupDays,
    calendarMode,
    manualDates,
    usarPDC,
    eleccionesPDC,
    marcas,
    notas,
    cierres,
    metas,
    casillas,
    nee,
    ausencias,
    trabajos,
    lecturas,
    proyectos,
    logros,
    refuerzo,
    descargas,
    unidades,
    listaPagada,
  ]);
  // Si el maestro cierra la pestaña, cambia de app o sale del cuaderno antes de
  // esos 0,4 s, lo último se guarda igual.
  useEffect(() => {
    const guardarYa = () => guardadoPendiente.current?.();
    const alOcultar = () => {
      if (document.visibilityState === "hidden") guardarYa();
    };
    window.addEventListener("pagehide", guardarYa);
    document.addEventListener("visibilitychange", alOcultar);
    return () => {
      window.removeEventListener("pagehide", guardarYa);
      document.removeEventListener("visibilitychange", alOcultar);
      guardarYa();
    };
  }, []);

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
  // Los periodos que lleva el cuaderno: los elegidos, o el que está en curso.
  const periodoEnCurso = useMemo(() => periodoActual(periods, rangos, new Date()), [periods, rangos]);
  const periodosCuaderno = useMemo(() => {
    const elegidos = periods.filter((period) => (config.trimestres || []).includes(period.id));
    return elegidos.length ? elegidos : periods.filter((period) => period.id === periodoEnCurso);
  }, [periods, config.trimestres, periodoEnCurso]);
  // La Estrategia (marcas de la Ruta y la experiencia) se guarda sola en la
  // cuenta, sin nombres ni RUDE, para que no se pierda al cambiar de celular
  // (lib/estrategiaRespaldo.js, 19-10-2026).
  const todosLosCursos = useMemo(() => data?.groups ?? [], [data]);
  const estrategiaEn = useEstrategiaEnCuenta({
    userId,
    cursos: todosLosCursos,
    refuerzo,
    setRefuerzo,
    area: config.area,
    activo: !esEjemplo,
  });
  // La Ruta de refuerzo es de Primaria (1.° a 6.°) e Inicial (1.er y 2.° año),
  // como la estrategia del Ministerio (lib/rutaRefuerzo.js).
  const conRutaRefuerzo = (selectedGroups ?? []).some((c) => {
    const nivel = String(c.level ?? "").toLowerCase();
    const g = Number(String(c.grade ?? "").match(/\d{1,2}/)?.[0] ?? 0);
    return (nivel.includes("primaria") && g >= 1 && g <= 6) || (nivel.includes("inicial") && g >= 1 && g <= 2);
  });
  // Secundaria tiene su propio documento de la Estrategia, por capacidades
  // (lib/estrategiaSecundaria.js, 19-10-2026).
  const conEstrategiaSecundaria = (selectedGroups ?? []).some((c) => String(c.level ?? "").toLowerCase().includes("secundaria"));
  // El diagnóstico de inicio 2027: Primaria y Secundaria, 1.° a 6.° (lib/diagnosticoInicio.js).
  const conDiagnosticoInicio = (selectedGroups ?? []).some(conDiagnostico);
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

  // Con «un mismo PDC para los paralelos», el curso que manda (el A) o null.
  const primeroDe = (group) => {
    const grupo = gruposDeParalelos(selectedGroups).find((g) => config.paralelosJuntos?.[g.clave] && g.cursos.some((c) => c.id === group.id));
    return grupo && grupo.cursos[0].id !== group.id ? grupo.cursos[0] : null;
  };
  // Los PDC de cada curso por trimestre (sólo en los sistemas por trimestre).
  const porTrimestres = config.sistema !== "epja";
  const planes = useMemo(() => {
    if (!porTrimestres || !pdcs?.length) return {};
    const result = {};
    selectedGroups.forEach((group) => {
      result[group.id] = {};
      periods.forEach((period) => {
        // Sólo los hechos para este cuaderno entran solos (05-11-2026 y 30-12-2026):
        // ni los de otra persona ni los sueltos ni los de otra unidad educativa.
        const auto = pdcsDelCurso(pdcsDeEsteCuaderno, group, { periodoId: period.id, area: config.area });
        const elegidos = { ...auto };
        [1, 2, 3].forEach((num) => {
          const clave = `${group.id}|${period.id}|${num}`;
          if (!(clave in eleccionesPDC)) return;
          const elegido = pdcs.find((p) => p.id === eleccionesPDC[clave]) ?? null;
          // Uno de otro nivel no se usa: queda el que le toca solo (y se avisa).
          if (elegido && !mismoNivel(elegido.nivel, group.level)) return;
          elegidos[num] = elegido;
        });
        result[group.id][period.id] = {
          elegidos,
          sugeridos: auto,
          plan: planDelTrimestre({
            pdcs,
            curso: group,
            periodoId: period.id,
            rango: rangos[period.id],
            fechas: [],
            area: config.area,
            elegidos,
          }),
        };
      });
    });
    // «Un mismo PDC para los paralelos» (paso 3): 4° B y 4° C usan los del A.
    return unirPlanesDeParalelos(result, gruposDeParalelos(selectedGroups), config.paralelosJuntos, (curso, periodoId, elegidos) =>
      planDelTrimestre({ pdcs, curso, periodoId, rango: rangos[periodoId], fechas: [], area: config.area, elegidos }),
    );
  }, [porTrimestres, pdcs, pdcsDeEsteCuaderno, selectedGroups, periods, config.area, config.paralelosJuntos, eleccionesPDC, rangos]);
  // Elegir en el cuaderno otro de SUS PDC (la lista sólo ofrece los del cuaderno).
  function usarEnCuaderno(clave, id) {
    setEleccionesPDC((current) => ({ ...current, [clave]: id }));
  }
  // Los PDC que el cuaderno toma solo quedan FIJADOS (pedido del usuario,
  // 05-11-2026: «esos se utilizan todo el año y sirven de referencia»). Antes
  // sólo se guardaban los elegidos a mano y uno más nuevo del mismo grado —el
  // de un colega, el de otro colegio— reemplazaba al del maestro sin avisar.
  // Desde aquí sólo cambian si el maestro elige otro en el cuaderno.
  // Se ajusta durante el render (patrón oficial de React): con lo fijado,
  // `porFijar` ya no devuelve nada y no vuelve a entrar.
  const porFijarAhora = usarPDC && porTrimestres && pdcsListos && config.area ? porFijar(planes, eleccionesPDC, (p) => pdcVacio(p, config.area)) : {};
  if (Object.keys(porFijarAhora).length) setEleccionesPDC((actual) => ({ ...porFijarAhora, ...actual }));
  const areasSugeridas = useMemo(
    () => [...new Set(selectedGroups.flatMap((group) => areasEnPDCs(pdcsMios, group)))],
    [pdcsMios, selectedGroups],
  );
  const hayPDC = Object.values(planes).some((porPeriodo) => periodosCuaderno.some((period) => porPeriodo[period.id]?.plan));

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
  const previewPeriodEfectivo = periodosCuaderno.some((period) => period.id === previewPeriodId)
    ? previewPeriodId
    : periodosCuaderno[0]?.id;
  const previewDates = previewGroup ? calendarMap[previewGroup.id]?.[previewPeriodEfectivo] || [] : [];

  function updateConfig(field, value) {
    setConfig((current) => ({ ...current, [field]: value }));
  }

  // El horario: qué hora tiene cada curso en cada uno de sus días.
  const horasPorCurso = useMemo(() => config.horas ?? {}, [config.horas]);
  const cargaOficial = (curso) =>
    cargaHorariaSemanal({ nivel: nivelDelEditor(curso.level), area: config.area, grado: curso.grade });

  function cambiarHora(groupId, dia, campo, valor) {
    setConfig((current) => {
      const horas = { ...(current.horas ?? {}) };
      const delCurso = { ...(horas[groupId] ?? {}) };
      delCurso[dia] = { ...(delCurso[dia] ?? {}), [campo]: valor };
      horas[groupId] = delCurso;
      return { ...current, horas };
    });
  }

  // La mayoría da la misma hora todos sus días: copiarla evita escribirla 5 veces.
  function copiarHoraATodos(groupId, dia) {
    setConfig((current) => {
      const horas = { ...(current.horas ?? {}) };
      const delCurso = { ...(horas[groupId] ?? {}) };
      const base = delCurso[dia];
      if (!base?.inicio) return current;
      for (const d of diasPorCurso[groupId] ?? []) delCurso[d] = { ...base };
      horas[groupId] = delCurso;
      return { ...current, horas };
    });
  }

  // Qué clase toca ahora, según el horario: el modal abre con ese curso.
  const sugerenciaClase = useMemo(
    () => claseAhora({ grupos: selectedGroups, diasPorCurso, horasPorCurso, ahora: new Date() }),
    [selectedGroups, diasPorCurso, horasPorCurso],
  );
  // Todas las clases del año de cada curso, no sólo las de los trimestres
  // marcados: una prueba puede ser de un trimestre que no está a la vista.
  const fechasDeTodoElAnio = useCallback(
    (g) => periods.flatMap((period) => calendarMap[g.id]?.[period.id] ?? []),
    [periods, calendarMap],
  );
  const fechasPorCurso = useMemo(
    () =>
      Object.fromEntries(
        selectedGroups.map((group) => [
          group.id,
          periodosCuaderno.flatMap((period) => calendarMap[group.id]?.[period.id] ?? []),
        ]),
      ),
    [selectedGroups, periodosCuaderno, calendarMap],
  );
  // Lo de hoy para Inicio (lib/resumenHoy.js). Se guarda si el cuaderno se
  // guarda en el equipo O va con la cuenta: sólo con lo primero, quien usaba la
  // cuenta (lo normal: viene encendido) nunca veía su día en Inicio. No lleva
  // nombres de estudiantes. Sólo ESCRIBE al almacenamiento; sin setState.
  useEffect(() => {
    if (!userId) return;
    const clave = PREFIJO_HOY + userId;
    try {
      if ((!guardarEnEquipo && !enMiCuenta) || !selectedGroups.length || esEjemplo) {
        localStorage.removeItem(clave);
        return;
      }
      localStorage.setItem(
        clave,
        JSON.stringify(
          armarResumenHoy({
            grupos: selectedGroups,
            fechasDe: (g) => fechasPorCurso[g.id] ?? [],
            diasPorCurso,
            horasPorCurso,
            marcas,
            ausencias,
            claveDe: claveEstudiante,
          }),
        ),
      );
    } catch {
      /* almacenamiento bloqueado: Inicio simplemente no muestra el día */
    }
  }, [userId, guardarEnEquipo, enMiCuenta, selectedGroups, fechasPorCurso, diasPorCurso, horasPorCurso, marcas, ausencias, esEjemplo]);
  // Para «Evaluar la clase»: los periodos con sus fechas y el plan de cada curso.
  const periodosConFechas = useMemo(
    () =>
      periodosCuaderno.map((period) => ({
        ...period,
        fechas: [...new Set(selectedGroups.flatMap((g) => calendarMap[g.id]?.[period.id] ?? []))].sort(),
      })),
    [periodosCuaderno, selectedGroups, calendarMap],
  );
  const planesParaPasarLista = useMemo(
    () =>
      Object.fromEntries(
        selectedGroups.map((group) => [
          group.id,
          Object.fromEntries(
            periodosCuaderno.map((period) => [
              period.id,
              planDelTrimestre({
                pdcs,
                curso: group,
                periodoId: period.id,
                rango: rangos[period.id],
                fechas: calendarMap[group.id]?.[period.id] ?? [],
                area: config.area,
                elegidos: planes[group.id]?.[period.id]?.elegidos,
              }),
            ]),
          ),
        ]),
      ),
    [selectedGroups, periodosCuaderno, pdcs, rangos, calendarMap, config.area, planes],
  );

  // «Armar mi trimestre» (08-10-2026): los PDC que faltan en cada trimestre del
  // cuaderno. Sigue la opción del maestro para cada grado (09-10-2026): con
  // «un mismo PDC para los paralelos», UNA tarjeta por grado y PDC a nombre de
  // todos («4° A, B y C»); con «cada paralelo el suyo», una por curso. Sólo
  // donde hay guías de clase: Educación Física de Primaria 4°-6°.
  const [armandoTrimestre, setArmandoTrimestre] = useState(null);
  // Lo que muestra la ventana de avance y resultado (ArmadoEnCurso).
  const [armado, setArmado] = useState(null);
  const unidadesPorArmar = useMemo(() => {
    // Hasta que lleguen los PDC, todo parecería faltar (6° A y B salían un momento).
    if (!usarPDC || !porTrimestres || !config.area || !pdcsListos) return [];
    const juntos = gruposDeParalelos(selectedGroups).filter((g) => config.paralelosJuntos?.[g.clave]);
    const unidades = [];
    const vistos = new Set();
    for (const group of selectedGroups) {
      if (vistos.has(group.id)) continue;
      // Con los paralelos juntos se arma una vez para todos (el primero manda).
      const grupo = juntos.find((g) => g.cursos.some((c) => c.id === group.id)) ?? null;
      const cursos = grupo ? grupo.cursos : [group];
      cursos.forEach((c) => vistos.add(c.id));
      if (!/primaria/i.test(String(cursos[0].level ?? "")) || !deportesDelGrado({ area: config.area, grado: cursos[0].grade }).length) continue;
      for (const period of periodosCuaderno) {
        // Sin ningún PDC todavía no hay plan: los meses salen de sus clases.
        const fechasCurso = calendarMap[cursos[0].id]?.[period.id] ?? [];
        const plan = planesParaPasarLista?.[cursos[0].id]?.[period.id] ?? {
          porNumero: {},
          avance: fechasCurso.length ? tramosPorClases(fechasCurso) : tramosDelTrimestre(rangos[period.id] ?? {}),
        };
        const conClases = (num) => (plan.avance ?? []).some((a) => a.num === num);
        // Los de otro paralelo (`deParalelo`) no cuentan: cada curso arma los suyos.
        const existe = (num) => plan.porNumero?.[num] && !plan.porNumero[num].deParalelo && !pdcVacio(plan.porNumero[num], config.area);
        const faltan = [1, 2, 3].filter((num) => conClases(num) && !existe(num));
        if (!faltan.length) continue;
        unidades.push({
          clave: `${cursos.map((c) => c.id).join("+")}|${period.id}`,
          etiqueta: grupo ? grupo.etiqueta : group.label,
          juntos: Boolean(grupo),
          grado: cursos[0].grade,
          periodo: period.label,
          period,
          cursos,
          plan,
          faltan,
          usados: mesesUsados({ pdcs: [1, 2, 3].filter(existe).map((n) => plan.porNumero[n]), area: config.area, grado: cursos[0].grade }),
        });
      }
    }
    return unidades;
  }, [usarPDC, porTrimestres, config.area, config.paralelosJuntos, selectedGroups, periodosCuaderno, planesParaPasarLista, calendarMap, rangos, pdcsListos]);

  // Las adaptaciones de los PDC, desde el cuaderno (09-10-2026: «que se
  // gestione ahí mismo»): qué PDC del trimestre no cubren todavía a los
  // estudiantes con necesidades de sus cursos (ver lib/adaptacionesEnCuaderno.js).
  const [revisionAdapt, setRevisionAdapt] = useState(null);
  const [preparandoAdapt, setPreparandoAdapt] = useState(false);
  const cursosNee = useMemo(
    () => selectedGroups.map((c) => ({ curso: c, nee: nee?.[c.id], ausencias: ausencias?.[c.id], unidad: null })),
    [selectedGroups, nee, ausencias],
  );
  const conNee = useMemo(
    () => selectedGroups.reduce((n, c) => n + (c.students ?? []).filter((st) => nee?.[c.id]?.[claveEstudiante(st, c)]?.tipo).length, 0),
    [selectedGroups, nee],
  );
  const pendientesAdapt = useMemo(() => {
    if (!usarPDC || !porTrimestres || !pdcsListos || !conNee) return [];
    const propios = new Set((pdcs || []).map((x) => x.id));
    // Cada PDC, con TODOS los cursos que lo usan: con los paralelos juntos, el
    // de 6° A es también el de 6° B, y las necesidades de 6° B se perdían.
    const usos = new Map();
    for (const period of periodosCuaderno)
      for (const group of selectedGroups)
        for (const num of [1, 2, 3]) {
          const pdc = planesParaPasarLista?.[group.id]?.[period.id]?.porNumero?.[num];
          if (!pdc?.id || !propios.has(pdc.id) || pdcVacio(pdc, config.area)) continue;
          const uso = usos.get(pdc.id) ?? { pdc: (pdcs || []).find((x) => x.id === pdc.id) ?? pdc, num, periodo: period.label, cursos: [] };
          if (!uso.cursos.some((c) => c.id === group.id)) uso.cursos.push(group);
          usos.set(pdc.id, uso);
        }
    const salida = [];
    for (const [id, { pdc, num, periodo, cursos }] of usos) {
      const necesidades = necesidadesParaPdc({
        cursos: cursosNee.filter((x) => cursos.some((c) => c.id === x.curso.id)),
        claveDe: claveEstudiante,
        // Ya se sabe qué cursos lo usan: el grado sin paralelo los toma a todos.
        pdc: { nivel: pdc.nivel, grado: cursoDelPdcGuardado(pdc).grado },
        ventana: { desde: pdc.fecha_inicio, hasta: pdc.fecha_fin },
      });
      const faltan = necesidades.filter((n) => !pdcCubre(pdc, n)).length;
      if (!faltan) continue;
      // Compartido por paralelos que su nombre no dice: queda a nombre de todos.
      const nombre = cursos.length > 1 ? gradoDelDocumento([...cursos].sort((a, b) => String(a.parallel).localeCompare(String(b.parallel)))) : null;
      salida.push({ id, pdc, etiqueta: nombre ?? pdc.grado, num, periodo, cuantos: faltan, necesidades, gradoNuevo: nombre && nombre !== pdc.grado ? nombre : null });
    }
    return salida;
  }, [usarPDC, porTrimestres, pdcsListos, conNee, pdcs, periodosCuaderno, selectedGroups, planesParaPasarLista, cursosNee, config.area]);

  const totalPasadas = selectedGroups.reduce(
    (suma, group) => suma + fechasPasadas(marcas, group.id, fechasPorCurso[group.id] ?? []).length,
    0,
  );

  function alternarTrimestre(periodId) {
    setConfig((current) => {
      const actuales = periods
        .filter((period) => (current.trimestres || []).includes(period.id))
        .map((period) => period.id);
      const base = actuales.length ? actuales : [periodoEnCurso];
      const siguiente = base.includes(periodId) ? base.filter((id) => id !== periodId) : [...base, periodId];
      // Nunca queda vacío: quitar el último no tiene sentido para un cuaderno.
      return { ...current, trimestres: siguiente.length ? siguiente : base };
    });
  }

  // Deja en pantalla un cuaderno que vino de la cuenta (o de otro equipo).
  const aplicarCuaderno = useCallback(
    (estado, deLaCuenta) => {
      setData(estado.data ?? null);
      setConfig((current) => ({ ...current, ...(estado.config ?? {}) }));
      setSelectedGroupIds(estado.selectedGroupIds ?? []);
      setGroupDays(estado.groupDays ?? {});
      setCalendarMode(estado.calendarMode ?? "automatico");
      setManualDates(estado.manualDates ?? {});
      setUsarPDC(estado.usarPDC ?? true);
      setEleccionesPDC(estado.eleccionesPDC ?? {});
      setMarcas(estado.marcas ?? {});
      // Las notas viajaban a la cuenta pero no volvían: en el otro equipo el
      // cuaderno quedaba sin ellas y, al guardar, las borraba también de la cuenta.
      setNotas(estado.notas ?? {});
      setCierres(estado.cierres ?? {});
      setMetas(estado.metas ?? {});
      setCasillas(estado.casillas ?? {});
      setNee(estado.nee ?? {});
      setAusencias(estado.ausencias ?? {});
      setTrabajos(estado.trabajos ?? {});
      setLecturas(estado.lecturas ?? {});
      setProyectos(estado.proyectos ?? {});
      setLogros(estado.logros ?? {});
      setRefuerzo(estado.refuerzo ?? {});
      setDescargas(estado.descargas ?? {});
      setUnidades(estado.unidades ?? SIN_UNIDADES);
      setListaPagada(estado.listaPagada ?? "");
      if (deLaCuenta) {
        toast("Trajimos tu cuaderno de tu cuenta: la lista, el horario y las asistencias.", "exito");
        track("cuaderno_sync_traido", { cursos: estado.data?.groups?.length ?? 0 });
      }
    },
    [toast],
  );

  // Al entrar, el cuaderno de la cuenta baja SOLO: es lo que el maestro espera al
  // abrir el celular después de haber trabajado en la computadora. Se trae si
  // este equipo no tiene nada, o si lo de la cuenta es más nuevo que lo último
  // que este equipo subió o trajo (o sea, viene de otro aparato).
  // `cuentaLeida`: hasta saber qué hay en la cuenta NO se sube nada. Antes la
  // subida salía a los 4 s aunque la lectura no hubiera vuelto, y un equipo con
  // una copia vieja pisaba lo que otro había registrado.
  const yaBusque = useRef(false);
  const [cuentaLeida, setCuentaLeida] = useState(false);
  useEffect(() => {
    if (!userId || yaBusque.current) return;
    yaBusque.current = true;
    leerRespaldoCuaderno()
      .then((fila) => {
        if (!fila?.payload) return;
        setRespaldoNube({ resumen: fila.payload.resumen, actualizado_en: fila.actualizado_en });
        const vistoAqui = tsKey ? localStorage.getItem(tsKey) : null;
        const masNuevo = !vistoAqui || String(fila.actualizado_en) > vistoAqui;
        const estado = desempaquetarCuaderno(fila.payload);
        if (!estado) return;
        if (!hayDatosLocales.current || masNuevo) {
          // Lo de la cuenta manda, pero los días que SÓLO están en este equipo
          // (una lista pasada sin internet) se quedan: antes se perdían aquí.
          const r = hayDatosLocales.current ? fusionarPaquetes(estado, guardado) : { paquete: estado, traidos: 0 };
          // La cuenta sólo tiene los últimos 4 del C.I.: el carnet completo de
          // este equipo se queda (lib/ciRespaldo.js).
          aplicarCuaderno(recuperarCis(r.paquete, guardado), true);
          if (tsKey) localStorage.setItem(tsKey, String(fila.actualizado_en));
          if (r.traidos) {
            toast(
              `Conservamos ${r.traidos} ${r.traidos === 1 ? "día" : "días"} de asistencia o notas que sólo estaban en este equipo; ya se suben a tu cuenta.`,
              "info",
            );
            track("cuaderno_sync_fusion", { dias: r.traidos, al: "entrar" });
          }
        }
      })
      .catch(() => {
        /* sin red: se trabaja con lo de este equipo y se sube cuando vuelva */
      })
      .finally(() => setCuentaLeida(true));
    // `guardado` es lo que este equipo tenía al abrir: no cambia después.
  }, [userId, tsKey, aplicarCuaderno, guardado, toast]);

  // Sube el cuaderno cuando cambia algo, con calma: son ~300 KB y el maestro
  // escribe seguido. Sólo si él encendió el interruptor.
  const paquete = useMemo(
    () =>
      empaquetarCuaderno({
        data,
        config,
        selectedGroupIds,
        groupDays,
        calendarMode,
        manualDates,
        usarPDC,
        eleccionesPDC,
        marcas,
        notas,
        cierres,
        metas,
        casillas,
        nee,
        ausencias,
        trabajos,
        lecturas,
        proyectos,
        logros,
        refuerzo,
        descargas,
        unidades,
        listaPagada,
      }),
    [data, config, selectedGroupIds, groupDays, calendarMode, manualDates, usarPDC, eleccionesPDC, marcas, notas, cierres, metas, casillas, nee, ausencias, trabajos, lecturas, proyectos, logros, refuerzo, descargas, unidades, listaPagada],
  );
  // Sólo cuando cambia el cuaderno: antes se convertía a texto en cada pintada
  // de la página (abrir un menú, escribir una letra).
  const firmaPaquete = useMemo(() => (paquete ? JSON.stringify(paquete) : ""), [paquete]);
  // Cómo va el guardado, siempre a la vista (lib/estadoGuardado.js). El dueño
  // perdió una lista sin enterarse: un aviso que sale una vez no basta.
  const [guardadoNube, setGuardadoNube] = useState({ tipo: "inicio" });
  // Sube otra vez lo mismo: al volver la conexión o pasado un rato tras un error.
  const [reintento, setReintento] = useState(0);
  const fallosSeguidos = useRef(0);
  useEffect(() => {
    if (!enMiCuenta || !userId || !firmaPaquete || esEjemplo || !cuentaLeida) return undefined;
    let cancelado = false;
    const id = setTimeout(async () => {
      setGuardadoNube((g) => ({ ...g, tipo: "guardando" }));
      try {
        let paqueteASubir = JSON.parse(firmaPaquete);
        // Si otro equipo subió algo después de lo último que vio éste, se
        // juntan las listas y notas por día antes de subir (lib/cuadernoFusion.js).
        const enCuenta = await leerFechaRespaldoCuaderno();
        const vistoAqui = tsKey ? localStorage.getItem(tsKey) : null;
        if (enCuenta && String(enCuenta) !== vistoAqui) {
          const fila = await leerRespaldoCuaderno();
          const r = fusionarPaquetes(paqueteASubir, fila?.payload);
          if (r.traidos) {
            paqueteASubir = r.paquete;
            if (!cancelado) {
              // Se dejan también en pantalla (y en el equipo): son de otro aparato.
              if (r.paquete.marcas) setMarcas(r.paquete.marcas);
              if (r.paquete.notas) setNotas(r.paquete.notas);
              if (r.paquete.unidades) setUnidades(r.paquete.unidades);
              toast(
                `Juntamos ${r.traidos} ${r.traidos === 1 ? "día" : "días"} de asistencia o notas que estaban en tu cuenta desde otro equipo.`,
                "info",
              );
              track("cuaderno_sync_fusion", { dias: r.traidos });
            }
          }
        }
        const guardadoEn = await guardarRespaldoCuaderno(userId, paqueteASubir);
        if (tsKey) localStorage.setItem(tsKey, String(guardadoEn));
        fallosSeguidos.current = 0;
        if (cancelado) return;
        setGuardadoNube({ tipo: "guardado", en: guardadoEn });
        setRespaldoNube({ resumen: paqueteASubir.resumen, actualizado_en: guardadoEn });
        // La primera vez se dice en voz alta qué acaba de pasar: aquí hay
        // nombres y RUDE de estudiantes y el maestro tiene que saberlo.
        if (syncKey && localStorage.getItem(syncKey) === null) {
          localStorage.setItem(syncKey, "1");
          toast(
            "Tu cuaderno queda guardado en tu cuenta: ábrelo desde el celular o la computadora. Puedes apagarlo en el paso 1.",
            "info",
          );
        }
      } catch (e) {
        fallosSeguidos.current += 1;
        if (cancelado) return;
        const sinRed = typeof navigator !== "undefined" && navigator.onLine === false;
        setGuardadoNube({ tipo: sinRed ? "sin-red" : "error", desde: Date.now() });
        // El error se dice UNA vez por racha; el aviso fijo sigue a la vista.
        if (fallosSeguidos.current === 1 && !sinRed) toast(traducirError(e), "error");
      }
    }, 4000);
    return () => {
      cancelado = true;
      clearTimeout(id);
    };
    // `reintento` vuelve a lanzar la subida con el mismo cuaderno.
  }, [enMiCuenta, userId, firmaPaquete, toast, syncKey, tsKey, esEjemplo, cuentaLeida, reintento]);

  const estadoGuardado = { nube: guardadoNube, enMiCuenta, guardarEnEquipo, localFallo };

  // Lo que no subió se vuelve a intentar solo: al volver la conexión y cada
  // 30 s mientras siga pendiente.
  const pendienteDeSubir = guardadoNube.tipo === "error" || guardadoNube.tipo === "sin-red";
  useEffect(() => {
    if (!pendienteDeSubir) return undefined;
    const otraVez = () => setReintento((n) => n + 1);
    window.addEventListener("online", otraVez);
    const id = setInterval(otraVez, 30000);
    return () => {
      window.removeEventListener("online", otraVez);
      clearInterval(id);
    };
  }, [pendienteDeSubir]);

  // Deja en pantalla un cuaderno que vino de la cuenta (o de otro equipo).

  async function cambiarEnMiCuenta(encendido) {
    setEnMiCuenta(encendido);
    if (syncKey) localStorage.setItem(syncKey, encendido ? "1" : "0");
    if (!userId) return;
    if (encendido) {
      if (!paquete || esEjemplo) return;
      setSincronizando(true);
      try {
        const guardadoEn = await guardarRespaldoCuaderno(userId, paquete);
        if (tsKey) localStorage.setItem(tsKey, String(guardadoEn));
        setRespaldoNube({ resumen: paquete.resumen, actualizado_en: guardadoEn });
        toast("Tu cuaderno quedó guardado en tu cuenta: ábrelo desde cualquier equipo.", "exito");
        track("cuaderno_sync_encendido", { cursos: paquete.resumen.cursos });
      } catch (e) {
        toast(traducirError(e), "error");
        setEnMiCuenta(false);
        if (syncKey) localStorage.setItem(syncKey, "0");
      } finally {
        setSincronizando(false);
      }
      return;
    }
    const ok = await confirmar({
      titulo: "Quitarlo de tu cuenta",
      mensaje: "¿Borramos el cuaderno guardado en tu cuenta? Seguirá en este equipo, pero los demás equipos dejarán de verlo.",
      textoConfirmar: "Borrar de mi cuenta",
      peligro: true,
    });
    if (!ok) return;
    try {
      await borrarRespaldoCuaderno(userId);
      setRespaldoNube(null);
      toast("Tu cuaderno ya no está guardado en tu cuenta.", "info");
    } catch (e) {
      toast(traducirError(e), "error");
    }
  }

  // Trae a este equipo el cuaderno que está en la cuenta.
  async function traerDeMiCuenta() {
    setSincronizando(true);
    try {
      const fila = await leerRespaldoCuaderno();
      const estado = desempaquetarCuaderno(fila?.payload);
      if (!estado) {
        toast("No encontramos un cuaderno guardado en tu cuenta.", "error");
        return;
      }
      aplicarCuaderno(recuperarCis(estado, paquete), true);
      if (tsKey && fila?.actualizado_en) localStorage.setItem(tsKey, String(fila.actualizado_en));
      setEnMiCuenta(true);
      if (syncKey) localStorage.setItem(syncKey, "1");
    } catch (e) {
      toast(traducirError(e), "error");
    } finally {
      setSincronizando(false);
    }
  }

  // El editor se abre en OTRA pestaña: la lista del cuaderno vive en memoria y
  // salir de aquí la perdería. Si ya hay un borrador a medias, se avisa antes.
  async function abrirEditor(dejarBorrador, ruta = "/nuevo-pdc") {
    if (localStorage.getItem(CLAVE_BORRADOR_PDC)) {
      const ok = await confirmar({
        titulo: "Tienes un PDC a medias",
        mensaje: "Se reemplazará el borrador que tienes abierto en «Nuevo PDC». ¿Seguir?",
        textoConfirmar: "Seguir",
      });
      if (!ok) return false;
    }
    dejarBorrador();
    window.open(ruta, "_blank", "noopener");
    return true;
  }

  // Corregir un PDC del cuaderno, sobre ese mismo PDC (no cobra). Es el único
  // camino para cambiarlo: por fuera, «Nuevo PDC» lo guarda como otro (05-11-2026).
  async function editarDelCuaderno(pdc) {
    if (!Array.isArray(pdc.pdc_areas)) {
      window.open("/historial", "_blank", "noopener");
      return;
    }
    const abierto = await abrirEditor(() => clonarPDCComoBorrador(pdc, { reemplazar: true, desdeCuaderno: true }));
    if (abierto) track("cuaderno_corregir_pdc", { num: pdc.num_pdc });
  }

  // Vuelve a armar un PDC que se guardó vacío, sobre ese mismo PDC (no cobra).
  async function volverAArmar(pdc) {
    if (!Array.isArray(pdc.pdc_areas)) {
      window.open("/historial", "_blank", "noopener");
      return;
    }
    const abierto = await abrirEditor(() => clonarPDCComoBorrador(pdc, { reemplazar: true, desdeCuaderno: true }));
    if (abierto) track("cuaderno_rearmar_pdc", { num: pdc.num_pdc });
  }

  // Abre la ventana con lo que el banco propone para cada PDC pendiente.
  async function revisarAdaptaciones() {
    if (!pendientesAdapt.length || preparandoAdapt) return;
    setPreparandoAdapt(true);
    try {
      const { fetchAdaptaciones } = await import("../lib/catalogoQueries.js");
      const banco = (await fetchAdaptaciones()) ?? [];
      const items = pendientesAdapt
        .map((x) => ({ ...x, propuesta: propuestaParaPdc({ pdc: x.pdc, necesidades: x.necesidades, banco, area: config.area }), estado: "pendiente" }))
        .filter((x) => x.propuesta);
      if (!items.length) {
        toast("Tus PDC ya incluyen las adaptaciones de tus estudiantes.", "exito");
        return;
      }
      track("adaptaciones_revisar", { pdc: items.length });
      setRevisionAdapt({ fase: "revisar", items });
    } catch (e) {
      toast(`No se pudieron preparar las adaptaciones: ${traducirError(e)}`, "error");
    } finally {
      setPreparandoAdapt(false);
    }
  }

  // Guarda lo revisado en cada PDC: lo actualiza en su lugar, sin cobrar.
  async function guardarAdaptaciones(items) {
    setRevisionAdapt({ fase: "guardando", items: items.map((x) => ({ ...x, estado: "pendiente" })) });
    const marcar = (id, cambios) => setRevisionAdapt((r) => (r ? { ...r, items: r.items.map((x) => (x.id === id ? { ...x, ...cambios } : x)) } : r));
    let hechos = 0;
    for (const x of items) {
      try {
        const actual = (pdcs || []).find((y) => y.id === x.id) ?? x.pdc;
        const guardado = await updatePDC(x.id, {
          adaptaciones: unirAdaptaciones(actual.adaptaciones, x.propuesta),
          ...(x.gradoNuevo ? { grado: x.gradoNuevo } : {}),
        });
        hechos += 1;
        marcar(x.id, { estado: "listo", pdcGuardado: guardado });
      } catch (e) {
        marcar(x.id, { estado: "error", error: `No se pudo guardar: ${e.message}` });
      }
    }
    setRevisionAdapt((r) => (r ? { ...r, fase: "listo" } : r));
    track("adaptaciones_guardadas", { pdc: hechos });
    fetchPDCs?.({ userId });
  }

  /**
   * Arma de una vez los PDC que faltan a un grado con los deportes elegidos
   * (ver lib/armarTrimestre.js). Cada PDC se guarda como si se hubiera hecho en
   * «Nuevo PDC» —la base cobra su crédito al guardarlo, como siempre— y queda
   * conectado al cuaderno en su lugar.
   */
  async function armarElTrimestre(unidad, plan, { conProyecto = false } = {}) {
    if (!plan.length || armandoTrimestre) return;
    const costo = plan.length;
    if (!ilimitado && creditosDe(profile) < costo) {
      toast(`Para armar ${costo} PDC necesitas ⚡${costo} y tienes ${creditosDe(profile)}.`, "error");
      abrirRecarga("sin-creditos");
      return;
    }
    const ok = await confirmar({
      titulo: ilimitado ? `¿Armar ${costo} PDC?` : `¿Usar ⚡${costo} ${costo === 1 ? "crédito" : "créditos"}?`,
      mensaje: `Se ${costo === 1 ? "arma el PDC" : `arman los ${costo} PDC`} de ${unidad.etiqueta} (${unidad.periodo}) y quedan en tu historial y en el cuaderno.${unidad.juntos ? ` Son los mismos PDC para los ${unidad.cursos.length} paralelos: se cobran una sola vez.` : ""}${ilimitado ? "" : ` Cada PDC usa 1 crédito, como al crearlo a mano. Te quedan ${creditosDe(profile)}.`} Después puedes abrir cualquiera y retocarlo sin pagar de nuevo.`,
      textoConfirmar: "Sí, armarlos",
    });
    if (!ok) return;
    const meses = Object.fromEntries(deportesDelGrado({ area: config.area, grado: unidad.grado }).map((d) => [d.id, d.meses]));
    const paso = (num, cambios) =>
      setArmado((a) => (a ? { ...a, pasos: a.pasos.map((x) => (x.num === num ? { ...x, ...cambios } : x)) } : a));
    setArmandoTrimestre(unidad.clave);
    setArmado({
      etiqueta: unidad.etiqueta,
      fase: "armando",
      buscando: true,
      pasos: plan.map((p) => ({ num: p.num, titulo: describirPdc(p.partes, meses), estado: "esperando", temas: [] })),
    });
    let hechos = 0;
    let mensaje = "";
    let proyectoNuevo = null;
    try {
      const { fetchContenidos, autoCompletarPorTemas } = await import("../lib/catalogoQueries.js");
      const grado = `${String(unidad.grado).match(/\d+/)?.[0]}°`;
      const trimestre = Number(unidad.period.id.match(/\d+/)?.[0]);
      const catalogo = await fetchContenidos({ nivel: "Primaria", area: config.area, grado, trimestre: [1, 2, 3] });
      // El banco de adaptaciones: cada PDC sale con las de sus estudiantes.
      const { fetchAdaptaciones } = await import("../lib/catalogoQueries.js");
      const banco = conNee ? ((await fetchAdaptaciones().catch(() => [])) ?? []) : [];
      setArmado((a) => ({ ...a, buscando: false }));
      // El formato y la orientación que el maestro ya usa (el de su último PDC del área).
      const formatoPrevio = (pdcs || []).find((p) => p.formato_salida?.id && coincidenciaArea(p, config.area))?.formato_salida ?? null;
      for (const p of plan) {
        // Uno o dos deportes por PDC: sus temas, en orden (cada uno con sus guías).
        const temas = p.partes.flatMap((x) => temasDelMes({ deporte: x.deporte, mes: x.mes, guias: x.guias, catalogo, area: config.area, grado }));
        paso(p.num, { estado: "armando", temas: temas.map((t) => t.titulo) });
        if (!temas.length) {
          paso(p.num, { estado: "error", error: "No hay temas de este deporte en el catálogo para este grado." });
          continue;
        }
        const sugerida = await autoCompletarPorTemas({ nivel: "Primaria", area: config.area, grado, trimestre }, temas);
        if (!sugerida) {
          paso(p.num, { estado: "error", error: "No encontramos las secuencias de estos temas." });
          continue;
        }
        const semanas = (unidad.plan.avance ?? []).filter((a) => a.num === p.num);
        const fila = filaDelPdc({
          userId: profile?.id,
          cursos: unidad.cursos,
          area: config.area,
          trimestre,
          num: p.num,
          temas,
          sugerida,
          fechas: { desde: semanas.find((x) => x.desde)?.desde, hasta: [...semanas].reverse().find((x) => x.hasta)?.hasta },
          config,
          formatoPrevio,
        });
        const necesidades = conNee
          ? necesidadesParaPdc({ cursos: cursosNee, claveDe: claveEstudiante, pdc: cursoDelPdcGuardado(fila), ventana: { desde: fila.fecha_inicio, hasta: fila.fecha_fin } })
          : [];
        const propuesta = necesidades.length ? propuestaParaPdc({ pdc: { ...fila, adaptaciones: null }, necesidades, banco, area: config.area }) : null;
        if (propuesta) fila.adaptaciones = unirAdaptaciones(null, propuesta);
        // Hecho por el cuaderno: va marcado como suyo, de esta unidad (el formato
        // copiado de otro PDC podía traer la marca «para otros»).
        const guardado = await savePDC({ ...fila, formato_salida: conDestino(fila.formato_salida, "cuaderno", unidades.activa) });
        hechos += 1;
        paso(p.num, { estado: "listo", pdc: guardado, adaptaciones: propuesta?.cuantos ?? 0 });
        // En su lugar del cuaderno.
        setEleccionesPDC((actual) => ({
          ...actual,
          ...Object.fromEntries(unidad.cursos.map((c) => [`${c.id}|${unidad.period.id}|${p.num}`, guardado.id])),
        }));
      }
      if (conProyecto && hechos) {
        const fechas = calendarMap[unidad.cursos[0].id]?.[unidad.period.id] ?? [];
        const deportesDelPlan = plan.flatMap((p) => p.partes.map((x) => x.deporte));
        const estilo = deportesDelPlan.includes("voleibol") ? "voley" : deportesDelPlan.includes("baloncesto") ? "basquet" : "aerobicos";
        const id = `p${Date.now().toString(36)}`;
        proyectoNuevo = { id, nombre: "Demostración de fin de trimestre", fecha: fechas.at(-1) ?? "", cursoIds: unidad.cursos.map((c) => c.id), estilo, minutos: 3, ensayos: 8, cancion: "" };
        setProyectos((actual) => ({ ...actual, [id]: proyectoNuevo }));
      }
      track("trimestre_armado", { pdc: hechos, deportes: [...new Set(plan.flatMap((p) => p.partes.map((x) => x.deporte)))].join(","), proyecto: conProyecto });
    } catch (e) {
      const msg = String(e?.message ?? e);
      track("trimestre_armado_error", { pdc: hechos, mensaje: msg.slice(0, 120) });
      setArmado((a) => (a ? { ...a, pasos: a.pasos.map((x) => (x.estado === "armando" ? { ...x, estado: "error" } : x)) } : a));
      if (/sin_creditos|cuenta_no_activada|limite_free/.test(msg)) {
        mensaje = "Te quedaste sin créditos a mitad del armado. Recarga con QR y vuelve a armar lo que falta.";
        abrirRecarga("sin-creditos");
      } else mensaje = /fetch|network|red/i.test(msg) ? "Se cortó la conexión. Revisa tu internet y vuelve a intentarlo." : `Algo salió mal: ${msg}`;
    } finally {
      setArmandoTrimestre(null);
      setArmado((a) => (a ? { ...a, fase: hechos ? "listo" : "error", buscando: false, mensaje, proyecto: proyectoNuevo } : a));
      await fetchPDCs?.();
      refreshProfile?.();
    }
  }

  // Crea el PDC que falta con lo que el cuaderno ya sabe: nivel, grado, área,
  // trimestre y N°. Antes sólo decía «Falta» y había que escribirlo todo.
  async function crearElQueFalta(group, period, num) {
    // Con «un mismo PDC para los paralelos», el que falta se crea para todos.
    const juntos = gruposDeParalelos(selectedGroups).find((g) => config.paralelosJuntos?.[g.clave] && g.cursos.some((c) => c.id === group.id));
    const borrador = borradorNuevoPDC({
      nivel: group.level,
      grado: group.grade,
      paralelo: juntos ? textoParalelos(juntos.cursos.map((c) => String(c.parallel ?? "").trim()).filter(Boolean)) : group.parallel,
      area: config.area,
      trimestre: period.id,
      numPdc: num,
      config,
    });
    if (!borrador) {
      toast("Para crear el PDC falta saber el área del cuaderno (paso 3).", "error");
      return;
    }
    // Secuencial (dueño, 30-12-2026): si el cuaderno ya tiene el anterior (el
    // N° de antes, o el PDC 3 del trimestre anterior), éste sale como su
    // siguiente, con la misma calidad que «Sigue donde quedaste».
    const i = periods.findIndex((x) => x.id === period.id);
    const anterior =
      num > 1 ? planes[group.id]?.[period.id]?.elegidos?.[num - 1] : i > 0 ? planes[group.id]?.[periods[i - 1].id]?.elegidos?.[3] : null;
    const usable = anterior && !anterior.deParalelo && !pdcVacio(anterior, config.area) ? anterior : null;
    const final = siguienteEnElCuaderno(borrador, usable);
    const abierto = await abrirEditor(() => guardarBorradorNuevoPDC(final));
    if (abierto) {
      track("cuaderno_crear_pdc", { num });
      toast("Abrimos «Nuevo PDC» en otra pestaña con tus datos puestos. Al volver, el cuaderno lo toma solo.", "info");
    }
  }

  function nuevaListaCargada() {
    // Una lista nueva vuelve a cobrar sola: cambia su firma (ver `cuadernoPagado`).
    setYaExporto(false);
  }

  // Lo marcado sobre los nombres inventados no pasa a la lista de verdad.
  function olvidarEjemplo() {
    setMarcas({});
    setNotas({});
    setCierres({});
    setMetas({});
    setCasillas({});
    setNee({});
    setAusencias({});
    setTrabajos({});
    setProyectos({});
    setLogros({});
    setDescargas({});
  }

  function probarEjemplo() {
    const ejemplo = cursoDeEjemplo(ultimoPdc);
    const ids = ejemplo.groups.map((g) => g.id);
    nuevaListaCargada();
    setData(ejemplo);
    setSelectedGroupIds(ids);
    setPreviewGroupId(ids[0]);
    setError("");
    setMessage("Cargamos un curso de ejemplo con nombres inventados. Recorre el cuaderno con él: no se guarda en tu cuenta ni cobra créditos.");
    track("cuaderno_ejemplo", { nivel: ejemplo.groups[0].level });
  }

  function dejarEjemplo() {
    olvidarEjemplo();
    setData(null);
    setSelectedGroupIds([]);
    setPreviewGroupId("");
    setMessage("");
    setError("");
    verPaso(1);
  }

  async function handleFile(file) {
    if (!file) return;
    if (esEjemplo) olvidarEjemplo();
    setBusy(true);
    setError("");
    setMessage("");
    nuevaListaCargada();
    const origen = file.name.split(".").pop()?.toLowerCase() || "archivo";
    try {
      const parsed = ["xlsx", "xls", "csv", "ods"].includes(origen)
        ? await leerListaExcel(file)
        : parseSieLines(await readInputFile(file), file.name);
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
          : "El archivo fue leído, pero no encontramos estudiantes. Revisa que tenga una columna de nombres o prueba pegando la lista.",
      );
      track("cuaderno_lista_cargada", { origen, cursos: parsed.groups.length, estudiantes: parsed.students.length });
    } catch (caughtError) {
      setError(caughtError instanceof Error ? caughtError.message : "No se pudo procesar el archivo.");
      track("cuaderno_lista_error", { origen });
    } finally {
      setBusy(false);
    }
  }

  // La lista del maestro en Excel o CSV: cada hoja se lee como filas y los
  // cursos se reconocen solos (ver listaExcel.js). Todo en el navegador.
  async function leerListaExcel(file) {
    // Valores crudos (raw) y fechas como fecha: formateado, un RUDE numérico sale
    // «8.09812E+13». textoCelda lo escribe entero.
    await cargarXLSX();
    const libro = XLSX.read(new Uint8Array(await file.arrayBuffer()), { type: "array", cellDates: true });
    const hojas = libro.SheetNames.map((nombre) => ({
      nombre,
      filas: XLSX.utils.sheet_to_json(libro.Sheets[nombre], { header: 1, defval: "", raw: true, blankrows: true }),
    }));
    const { grupos, avisos } = cursosDesdeHojas(hojas);
    return {
      fileName: file.name,
      institution: reconocerInstitucion(hojas),
      groups: grupos,
      students: grupos.flatMap((grupo) => grupo.students),
      warnings: avisos,
      estructura: [],
    };
  }

  // Completar a mano el nivel, grado o paralelo de un curso que no se reconoció
  // del todo. El id no cambia: la selección y los datos del curso se conservan.
  function corregirCurso(groupId, cambios) {
    // Sin RUDE, la clave del estudiante lleva el grado y el paralelo: al
    // corregirlos, su asistencia y sus notas se mueven a la clave nueva.
    const antes = data?.groups?.find((g) => g.id === groupId);
    if (antes) {
      const grade = String(cambios.grade ?? antes.grade).replace(/[^0-9]/g, "");
      const parallel = String(cambios.parallel ?? antes.parallel).toUpperCase().slice(0, 1);
      const despues = { ...antes, grade: grade || antes.grade, parallel: parallel || antes.parallel };
      const pares = antes.students
        .map((st) => [claveEstudiante(st, antes), claveEstudiante(st, despues)])
        .filter(([a, b]) => a !== b);
      if (pares.length) {
        const movido = reclavar({ marcas, notas, casillas, nee, ausencias, logros, refuerzo }, groupId, pares);
        setMarcas(movido.marcas);
        setNotas(movido.notas);
        setCasillas(movido.casillas);
        setNee(movido.nee);
        setAusencias(movido.ausencias);
        setLogros(movido.logros);
        setRefuerzo(movido.refuerzo);
      }
    }
    setData((current) => {
      if (!current) return current;
      const groups = current.groups.map((group) => {
        if (group.id !== groupId) return group;
        const level = cambios.level ?? group.level;
        const grade = String(cambios.grade ?? group.grade).replace(/[^0-9]/g, "") || "PENDIENTE";
        const parallel = String(cambios.parallel ?? group.parallel).toUpperCase().slice(0, 1) || "PENDIENTE";
        const conGrado = grade !== "PENDIENTE";
        return {
          ...group,
          level,
          grade,
          parallel,
          label: conGrado ? `${level} · ${grade}° ${parallel === "PENDIENTE" ? "" : parallel}`.trim() : `${level} · curso sin grado`,
          porConfirmar: !conGrado || level === "Nivel por confirmar",
          students: group.students.map((s) => ({ ...s, level, grade: conGrado ? grade : "", parallel: parallel === "PENDIENTE" ? "" : parallel })),
        };
      });
      return { ...current, groups, students: groups.flatMap((group) => group.students) };
    });
  }

  // El navegador pregunta antes de leer lo copiado; si no deja (o no sabe),
  // queda el pegado de siempre en el cuadro.
  const puedeLeerPortapapeles = typeof navigator !== "undefined" && Boolean(navigator.clipboard?.readText);
  async function pegarDelPortapapeles() {
    try {
      const texto = await navigator.clipboard.readText();
      if (!texto?.trim()) {
        setError("No hay nada copiado. Copia la lista en WhatsApp, Excel o Word y vuelve a tocar el botón.");
        return;
      }
      setError("");
      setPegado((p) => ({ ...p, texto: p.texto.trim() ? `${p.texto.trimEnd()}\n${texto}` : texto }));
    } catch {
      setError("Tu celular no dejó leer lo copiado. Mantén apretado el cuadro y elige «Pegar».");
    }
  }

  // Lo leído de la foto va al mismo cuadro, después de lo que ya hubiera: el
  // maestro lo revisa y recién ahí agrega (ver lib/listaDesdeFoto.js).
  const [avisoFoto, setAvisoFoto] = useState("");
  function ponerListaDeFoto(texto, nombres) {
    setError("");
    setPegado((p) => ({ ...p, texto: p.texto.trim() ? `${p.texto.trimEnd()}\n${texto}` : texto }));
    setAvisoFoto(
      `Leí ${nombres} ${nombres === 1 ? "nombre" : "nombres"} de la foto. Revísalos en el cuadro antes de agregar: la foto puede cambiar alguna letra o saltar un nombre.`,
    );
  }

  // `siguiente`: desde la tarjeta de bienvenida se sigue de una vez a «Mis clases»
  // (marcar los días y pasar la lista de hoy); el PDC y los datos van después.
  function agregarListaPegada({ siguiente = false } = {}) {
    setAvisoFoto("");
    const { grupo, descartadas } = cursoDesdeTexto(pegado.texto, pegado);
    if (!grupo.students.length) {
      setError("No encontramos nombres en lo que pegaste. Pon un estudiante por línea.");
      return;
    }
    // Si el curso ya estaba, se suman los que faltaban: antes se reemplazaba
    // entero y quien pegaba sus tres estudiantes nuevos perdía a los demás.
    // La lista de verdad REEMPLAZA al ejemplo: no se suma a los nombres inventados.
    const base = esEjemplo ? null : data;
    if (esEjemplo) olvidarEjemplo();
    const yaEstaba = base?.groups?.some((g) => g.id === grupo.id);
    const { data: nuevo, agregados } = sumarCurso(base, grupo);
    setData(nuevo);
    if (!yaEstaba) nuevaListaCargada();
    setSelectedGroupIds((ids) => [...new Set([...(esEjemplo ? [] : ids), grupo.id])]);
    setPegado((p) => ({ ...p, texto: "", paralelo: "" }));
    setError("");
    setMessage(
      (yaEstaba
        ? `${grupo.label} ya estaba: se sumaron ${agregados} estudiante(s) que faltaban. Pegar otra vez sólo agrega: para corregir un nombre mal escrito o quitar a alguien, toca «Ver, corregir o agregar estudiantes» en su curso (abajo) o «Mis estudiantes» en el día a día.`
        : `Se agregó ${grupo.label} con ${grupo.students.length} estudiante(s).`) +
        (descartadas ? ` ${descartadas} línea(s) no parecían un nombre y se omitieron.` : "") +
        " Si tienes otro curso, pégalo también.",
    );
    // Con la lista lista, el paso que toca es el siguiente que falte, no éste.
    if (siguiente) irAPreparar(2);
    else setPasoAbierto(null);
    track("cuaderno_lista_cargada", {
      origen: "pegada",
      cursos: nuevo.groups.length,
      estudiantes: grupo.students.length,
      ...(desdePdc ? { desde_pdc: true } : {}),
    });
  }

  // `lista`: [[indice, cambios], …]. Van todos de una vez: guardarlos de a uno
  // seguido partía siempre de la lista de antes y cada uno borraba al anterior.
  function editarEnLista(cursoId, lista) {
    let r = { data, marcas, notas, casillas, nee, ausencias, logros, refuerzo, cambioClave: false };
    for (const [indice, cambios] of lista) {
      const paso = editarEstudiante(r, { cursoId, indice, cambios });
      r = { ...paso, cambioClave: r.cambioClave || paso.cambioClave };
    }
    // Con el nombre corregido, la lista vuelve a su lugar alfabético (si lo tenía).
    r = { ...r, data: reordenarSiToca(data, r.data, cursoId) };
    setData(r.data);
    setMarcas(r.marcas);
    setNotas(r.notas);
    setCasillas(r.casillas);
    setNee(r.nee);
    setAusencias(r.ausencias);
    setLogros(r.logros);
    setRefuerzo(r.refuerzo);
    return r;
  }

  function moverEnLista(cursoId, indice, paso) {
    setData((actual) => moverEstudiante(actual, cursoId, indice, paso));
  }

  function ordenarListaAZ(cursoId) {
    setData((actual) => ordenarAlfabetico(actual, cursoId));
    track("cuaderno_lista_ordenada");
  }

  function agregarALista(cursoId, nuevo) {
    const d = agregarEstudiante(data, cursoId, nuevo);
    if (!d) return false;
    setData(d);
    track("cuaderno_estudiante_agregado");
    return true;
  }

  async function quitarDeLista(cursoId, indice) {
    const alumno = data?.groups?.find((g) => g.id === cursoId)?.students?.[indice];
    const ok = await confirmar({
      titulo: "Quitar de la lista",
      mensaje: `¿Quitamos a ${alumno?.name ?? "este estudiante"} de la lista? Lo que tenga marcado no se borra: si lo vuelves a agregar con el mismo nombre o RUDE, reaparece.`,
      textoConfirmar: "Quitar",
      peligro: true,
    });
    // Sobre la lista de AHORA: mientras se confirmaba pudo guardarse un nombre corregido.
    if (ok) setData((actual) => quitarEstudiante(actual, cursoId, indice));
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
    // Qué curso y qué trimestre, y por qué (pedido del usuario, 01-10-2026: «no
    // me deja descargar» desde el celular). El aviso genérico «hay cursos o
    // periodos sin clases» salía debajo de los botones, fuera de la pantalla,
    // y no decía qué arreglar: parecía que la descarga no andaba.
    const faltan = selectedGroups.flatMap((group) => {
      const sinDias = !(diasPorCurso[group.id]?.length > 0);
      const periodos = periodosCuaderno.filter((period) => !(calendarMap[group.id]?.[period.id]?.length > 0));
      if (!periodos.length) return [];
      return [sinDias ? `${group.label} (sin días de clase marcados)` : `${group.label} (${periodos.map((p) => p.label).join(", ")} sin fechas)`];
    });
    if (faltan.length) {
      const texto = `Para descargar, marca qué días das clase en «Mis clases». Falta: ${faltan.slice(0, 4).join(" · ")}${faltan.length > 4 ? ` y ${faltan.length - 4} más` : ""}.`;
      setError(texto);
      setErrorMisClases(texto);
      toast(texto, "error");
      return false;
    }
    setError("");
    return true;
  }

  // Desbloquea la lista actual cobrando los créditos una sola vez. Devuelve
  // true si se puede exportar (ya pagada, ilimitada, o cobro exitoso).
  async function asegurarPago() {
    // El ejemplo no cobra: con nombres inventados no hay cuaderno que llevarse.
    if (ilimitado || cuadernoPagado || esEjemplo) return true;
    if (creditosDe(profile) < COSTO_CUADERNO) {
      toast(
        `Exportar el cuaderno cuesta ${COSTO_CUADERNO} créditos y no te alcanza. Recarga con QR para exportarlo.`,
        "error",
      );
      abrirRecarga('sin-creditos');
      return false;
    }
    setCobrando(true);
    try {
      await gastarCreditos(COSTO_CUADERNO, "cuaderno");
      setListaPagada(firmaLista(data));
      await refreshProfile();
      toast(`Cuaderno desbloqueado · ${COSTO_CUADERNO} créditos usados`, "exito");
      return true;
    } catch (caughtError) {
      const msg = String(caughtError?.message || "");
      if (msg.includes("sin_creditos")) abrirRecarga("sin-creditos");
      else toast("No se pudo procesar el cobro. Intenta de nuevo.", "error");
      return false;
    } finally {
      setCobrando(false);
    }
  }

  // ── Unidades educativas ──────────────────────────────────────────────────
  const estadoActual = () => ({
    data,
    config,
    selectedGroupIds,
    groupDays,
    calendarMode,
    manualDates,
    usarPDC,
    eleccionesPDC,
    marcas,
    notas,
    cierres,
    metas,
    casillas,
    nee,
    ausencias,
    trabajos,
    lecturas,
    proyectos,
    logros,
    refuerzo,
    descargas,
    listaPagada,
  });
  // Pone en pantalla el cuaderno de otra unidad, entero: lo que no traiga vuelve
  // a su valor de fábrica (si no, quedaba algo de la unidad anterior).
  function cargarUnidad(estado) {
    setData(estado.data ?? null);
    setConfig({ ...INITIAL_CONFIG, ...(estado.config ?? {}) });
    setSelectedGroupIds(estado.selectedGroupIds ?? []);
    setGroupDays(estado.groupDays ?? {});
    setCalendarMode(estado.calendarMode ?? "automatico");
    setManualDates(estado.manualDates ?? {});
    setUsarPDC(estado.usarPDC ?? true);
    setEleccionesPDC(estado.eleccionesPDC ?? {});
    setMarcas(estado.marcas ?? {});
    setNotas(estado.notas ?? {});
    setCierres(estado.cierres ?? {});
    setMetas(estado.metas ?? {});
    setCasillas(estado.casillas ?? {});
    setNee(estado.nee ?? {});
      setAusencias(estado.ausencias ?? {});
      setTrabajos(estado.trabajos ?? {});
      setLecturas(estado.lecturas ?? {});
      setProyectos(estado.proyectos ?? {});
      setLogros(estado.logros ?? {});
      setRefuerzo(estado.refuerzo ?? {});
      setDescargas(estado.descargas ?? {});
    setListaPagada(estado.listaPagada ?? "");
    setYaExporto(false);
    setCuadernillo(null);
    setEditandoLista(null);
    setListaDesde(null);
    setPasoAbierto(null);
    setMessage("");
    setError("");
  }
  function aplicarCambioDeUnidad(r, accion) {
    if (!r) return;
    cargarUnidad(r.cargar);
    setUnidades(r.unidades);
    track("cuaderno_unidad", { accion, unidades: Object.keys(r.unidades.otras).length + 1 });
  }
  const cambiarUnidad = (id) => aplicarCambioDeUnidad(cambiarDeUnidad({ actual: estadoActual(), unidades }, id), "cambiar");
  const nuevaUnidad = (nombre) => aplicarCambioDeUnidad(agregarUnidad({ actual: estadoActual(), unidades }, nombre), "agregar");
  async function quitarUnidad() {
    const ok = await confirmar({
      titulo: "Quitar esta unidad educativa",
      mensaje: `¿Quitamos el cuaderno de ${nombreUnidad(estadoActual())}? Se borran su lista, su asistencia y sus notas. Lo que ya descargaste no se toca.`,
      textoConfirmar: "Quitar la unidad",
      peligro: true,
    });
    if (ok) aplicarCambioDeUnidad(quitarUnidadActiva({ unidades }), "quitar");
  }

  // Empezar la gestión siguiente (lib/nuevaGestion.js, 25-12-2026): primero la
  // copia de la que terminó, en el equipo; después el cuaderno nuevo reemplaza
  // al viejo aquí y en la cuenta.
  function guardarCopiaDeGestion() {
    const actual = estadoActual();
    const copia = copiaDeGestion(actual);
    if (!copia) {
      toast("No hay lista para guardar.", "error");
      return false;
    }
    descargarArchivo(new Blob([JSON.stringify(copia)], { type: "application/json" }), nombreCopia(actual));
    track("cuaderno_gestion_copia", { gestion: config.gestion });
    return true;
  }
  async function empezarNuevaGestion({ conservarListas }) {
    const siguiente = siguienteGestion(config.gestion);
    const ok = await confirmar({
      titulo: `¿Empezamos la gestión ${siguiente}?`,
      mensaje: conservarListas
        ? `Tu cuaderno ${config.gestion} se reemplaza aquí y en tu cuenta. Se quedan tus listas; la asistencia, las notas y las tareas empiezan en cero. Tu copia está en Descargas.`
        : `Tu cuaderno ${config.gestion} se reemplaza aquí y en tu cuenta. Después pegas tus listas nuevas. Tu copia está en Descargas.`,
      textoConfirmar: `Empezar ${siguiente}`,
    });
    if (!ok) return;
    cargarUnidad(cuadernoDeNuevaGestion(estadoActual(), { gestion: siguiente, conservarListas, hoy: aISO(new Date()) }));
    setNuevaGestionAbierta(false);
    track("cuaderno_gestion_nueva", { gestion: siguiente, conservarListas });
    toast(`¡Listo! Tu cuaderno ya es de la gestión ${siguiente}.`, "exito");
    if (!conservarListas) {
      setZona("preparar");
      irAlPaso(1);
    }
  }
  function posponerNuevaGestion() {
    setConfig((c) => ({ ...c, nuevaGestionPospuesta: aISO(new Date()) }));
  }
  // Abrir una copia guardada como otra unidad: para verla o volver a descargar
  // sus documentos sin tocar el cuaderno de ahora.
  async function abrirCopia(archivo) {
    if (!archivo) return;
    const r = leerCopia(await archivo.text());
    if (r.error) {
      toast(r.error, "error");
      return;
    }
    aplicarCambioDeUnidad(abrirCopiaComoUnidad({ actual: estadoActual(), unidades }, r.estado), "copia");
    setZona("dia");
    toast(`Abrimos tu copia de la gestión ${r.gestion || "anterior"}. Vuelve a tu cuaderno con el selector de arriba.`, "exito");
  }

  // Borra la lista de la app (memoria) y del guardado local si lo hubiera. Los
  // archivos ya descargados NO se tocan (son del docente).
  function limpiarDatos() {
    setData(null);
    // Los datos de la unidad educativa se quedan: no son de los estudiantes.
    setConfig((current) => ({ ...INITIAL_CONFIG, ...Object.fromEntries(DATOS_UE.map((campo) => [campo, current[campo]])) }));
    setPrefillDe(null);
    setSelectedGroupIds([]);
    setGroupDays({});
    setManualDates({});
    setCalendarMode("automatico");
    setMarcas({});
    setNotas({});
    setCierres({});
    setMetas({});
    // Las notas del papel y las necesidades son datos de los estudiantes: se van
    // con la lista (la de salud, sobre todo, no puede quedar en el equipo).
    setCasillas({});
    setNee({});
    setAusencias({});
    setTrabajos({});
    setProyectos({});
    setLogros({});
    setDescargas({});
    setUnidades(SIN_UNIDADES);
    setListaPagada("");
    setYaExporto(false);
    setMessage("");
    setError("");
    setGuardarEnEquipo(false);
    if (storageKey) localStorage.removeItem(storageKey);
    // Borrar los datos incluye lo guardado en la cuenta: si no, el cuaderno
    // volvería solo en el siguiente equipo y nadie entendería por qué.
    if (enMiCuenta && userId) {
      setEnMiCuenta(false);
      if (syncKey) localStorage.setItem(syncKey, "0");
      borrarRespaldoCuaderno(userId)
        .then(() => setRespaldoNube(null))
        .catch(() => {
          /* sin red: se reintenta al apagar el interruptor */
        });
    }
    toast("Datos borrados de la app", "info");
  }

  // Lo que necesitan los exportadores del calendario, ya resuelto.
  const configParaExportar = {
    ...config,
    // Las licencias con la foto del permiso salen «L*» en el PDF y en su hoja del Excel.
    permisosConFoto: permisosFoto,
    campo: campoDelArea(config.area),
    rangosEfectivos: rangos,
    totalSinClase: sinClase.size,
  };
  const totalEstudiantes = selectedGroups.reduce((sum, group) => sum + group.students.length, 0);

  function planesParaExportar() {
    if (!usarPDC || !hayPDC) return null;
    const result = {};
    selectedGroups.forEach((group) => {
      result[group.id] = {};
      periodosCuaderno.forEach((period) => {
        const x = planes[group.id]?.[period.id];
        result[group.id][period.id] = x?.plan
          ? planDelTrimestre({
              pdcs,
              curso: group,
              periodoId: period.id,
              rango: rangos[period.id],
              fechas: calendarMap[group.id]?.[period.id] || [],
              area: config.area,
              elegidos: x.elegidos,
            })
          : null;
      });
    });
    return result;
  }

  async function exportar(formato) {
    if (!validateBeforeExport()) return;
    if (!(await asegurarPago())) return;
    // Sin esto, un error al armar el archivo no avisaba nada: el botón
    // simplemente no descargaba.
    // Con los PDC, las guías y las evaluaciones, armar el PDF tarda: el botón
    // dice «Preparando…» y no se puede pulsar dos veces.
    setCobrando(true);
    try {
      await exportarArchivo(formato);
    } catch (e) {
      if (siEsVersionVieja(e, { avisar: (m) => toast(m, "info") })) return;
      toast(`No se pudo crear el ${formato === "excel" ? "Excel" : "PDF"}: ${traducirError(e)}`, "error");
    } finally {
      setCobrando(false);
    }
  }

  // Con evidencias (EF 4°-6°), el Excel rotula Saber y Hacer con las 5 casillas
  // por tipo de evidencia, como el PDF (clasesDelMes.js, rotulosDelRegistro).
  function planesConRotulos() {
    const planesBase = planesParaExportar();
    return planesBase && Object.fromEntries(
      Object.entries(planesBase).map(([cursoId, porPeriodo]) => [
        cursoId,
        Object.fromEntries(
          Object.entries(porPeriodo ?? {}).map(([periodoId, plan]) => {
            const group = selectedGroups.find((g) => g.id === cursoId);
            const fechas = calendarMap[cursoId]?.[periodoId] ?? [];
            const clases = plan && group && fechas.length
              ? clasesDelPeriodo({ plan, fechas, curso: group, area: config.area, notasCurso: notas?.[cursoId], metas: metas?.[cursoId], trabajos: trabajos?.[cursoId], proyectos })
              : [];
            return [periodoId, plan && porEvidencias(clases) ? { ...plan, rotulosRegistro: rotulosDelRegistro(plan, clases) } : plan];
          }),
        ),
      ]),
    );
  }

  async function exportarArchivo(formato) {
    const planesExport = planesConRotulos();
    // El Excel con lo de las clases (notas, tareas, trabajos de meses
    // confirmados) junto con lo del papel, igual que el PDF (casillasExport.js).
    const casillasExcel = Object.fromEntries(
      selectedGroups.map((group) => [
        group.id,
        Object.fromEntries(
          periodosCuaderno.map((period) => {
            const plan = planesExport?.[group.id]?.[period.id];
            const fechas = calendarMap[group.id]?.[period.id] ?? [];
            const clases = plan && fechas.length
              ? clasesDelPeriodo({ plan, fechas, curso: group, area: config.area, notasCurso: notas?.[group.id], metas: metas?.[group.id], trabajos: trabajos?.[group.id], proyectos })
              : [];
            return [
              period.id,
              casillasParaExcel({
                curso: group,
                manual: casillas?.[group.id]?.[period.id],
                clases,
                notasCurso: notas?.[group.id],
                confirmado: (clase) => Boolean(clase.num && cierres?.[group.id]?.[idDelMes(period.id, clase.num)]),
                claveDe: claveEstudiante,
              }),
            ];
          }),
        ),
      ]),
    );
    const args = {
      config: configParaExportar,
      data,
      selectedGroups,
      groupDays: diasPorCurso,
      calendarMap,
      periods: periodosCuaderno,
      planes: planesExport,
      horasPorCurso,
      cargaOficial,
      marcas,
      casillas,
      nee,
      ausencias,
      trabajos,
      proyectos,
    };
    if (formato === "excel") {
      // El Excel lleva sólo lo que se llena; lo demás es del PDF.
      if (!algoDelCuaderno(config, partesDisponibles({ conPdc: Boolean(planesExport) }))) {
        toast("No marcaste nada del cuaderno para el Excel (los PDC, guías y evaluaciones van sólo en el PDF).", "error");
        return;
      }
      await cargarXLSX();
      exportWorkbook({ ...args, casillas: casillasExcel, casillasPapel: casillas, opciones: opcionesDelPdf(config, partesDisponibles({ conPdc: Boolean(planesExport) })) });
    }
    else {
      const { crearCuadernoPdf } = await pdfCuaderno();
      // Los escudos del Perfil van en la carátula; sin ellos sale igual, sin escudos.
      const identidad = await obtenerIdentidad();
      const doc = crearCuadernoPdf({
        identidad,
        config: configParaExportar,
        selectedGroups,
        calendarMap,
        periods: periodosCuaderno,
        planes: planesExport,
        diasPorCurso,
        horasPorCurso,
        cargaOficial,
        marcas,
        notas,
        cierres,
        metas,
        casillas,
        nee,
        trabajos,
        proyectos,
        // Lo que el maestro marcó en «¿Qué quieres imprimir?» (lib/queImprimir.js).
        opciones: { hoja: config.hoja, ...opcionesDelPdf(config, partesDisponibles({ conPdc: Boolean(planesExport) })) },
      });
      const nombre = nombreCuaderno("cuaderno-pedagogico", { config, grupos: selectedGroups, periodos: periodosCuaderno });
      // Todo en UNA descarga (usuario, 07-10-2026): el cuaderno y, al final, lo
      // de los PDC que se haya marcado.
      const anexos = planesExport ? await anexosDelCuaderno(planesExport, (clave) => elegido(config, clave)) : [];
      // Sólo cuenta lo que se ofrece: sin PDC, «Avance» y «Una hoja por clase» no
      // se ven y no pueden contar como marcadas.
      const conCuaderno = algoDelCuaderno(config, partesDisponibles({ conPdc: Boolean(planesExport) }));
      if (!conCuaderno && !anexos.length) {
        toast("No marcaste nada para imprimir. Elige al menos una parte.", "error");
        return;
      }
      if (anexos.length) {
        const { unirPdfs } = await import("../lib/unirPdf.js");
        guardarBytes(await unirPdfs(conCuaderno ? [doc, ...anexos] : anexos), nombre);
      } else descargarPdf(doc, nombre);
    }
    track("cuaderno_exportado", {
      formato,
      ...(esEjemplo ? { ejemplo: true } : {}),
      cursos: selectedGroups.length,
      estudiantes: totalEstudiantes,
      con_pdc: Boolean(planesExport),
      trimestres: periodosCuaderno.length,
      hoja: formato === "pdf" ? config.hoja : undefined,
    });
    registrar(`cuaderno-${formato}`, {
      tipo: `cuaderno-${formato}`,
      etiqueta: formato === "excel" ? "El cuaderno en Excel" : "El cuaderno en PDF",
      huella: huellaDe(selectedGroups.flatMap((g) => periodosCuaderno.flatMap((pe) => [1, 2, 3].map((n) => casillero(g, pe.id, n))))),
    });
    setYaExporto(true);
  }

  /**
   * Lo que va al final del PDF del cuaderno, trimestre por trimestre: cada PDC
   * elegido seguido de la guía del maestro de su mes y de su evaluación; al
   * cierre del trimestre, la evaluación final; y los proyectos de demostración.
   * Los PDC que no son del formato regular (Inicial integrado, CEA…) se bajan
   * aparte en Word, como siempre.
   */
  async function anexosDelCuaderno(planesExport, quiero = () => true, alPoner = null) {
    const [{ crearPdcPdf, puedeIrEnPdf }, { crearEvaluacionMesPdf, crearEvaluacionFinalPdf }, { evaluacionDeCierre }, { crearEvaluacionCierrePdf }, { crearDemostracionPdf }, { pdcGuardadoAFormato }] =
      await Promise.all([
        import("../lib/pdcPdf.js"),
        import("../lib/evaluacionMesPdf.js"),
        import("../lib/evaluacionCierre.js"),
        import("../lib/evaluacionCierrePdf.js"),
        import("../lib/demostracionPdf.js"),
        import("../lib/pdcGuardado.js"),
      ]);
    const docs = [];
    // alPoner: quien cuenta las hojas sabe de qué parte es cada documento. Al
    // contar no se guardan: con todos los cursos y meses son cientos de páginas
    // y, juntas en memoria, pesan en un celular.
    const poner = async (clave, doc) => {
      if (alPoner) await alPoner(clave, doc);
      else docs.push(doc);
    };
    const pdcsPuestos = new Set();
    for (const periodo of periodosCuaderno) {
      for (const group of selectedGroups) {
        const plan = planesExport?.[group.id]?.[periodo.id];
        if (!plan) continue;
        const meses = mesesDe(group).filter((m) => m.periodoId === periodo.id);
        const notaDe = (s, clase, p) => notas?.[group.id]?.[clase.fecha]?.[claveEstudiante(s, group)]?.[p.id];
        for (const num of [1, 2, 3]) {
          const pdc = plan.porNumero?.[num];
          if (quiero("anexoPdc") && pdc?.id && !pdcsPuestos.has(pdc.id)) {
            pdcsPuestos.add(pdc.id);
            const datos = await pdcGuardadoAFormato(pdc);
            // Sin fechas guardadas, las de sus clases en el calendario del
            // cuaderno: el PDF decía «Del: ____ Al: ____» (09-10-2026).
            if (!datos.fecha_inicio || !datos.fecha_fin) {
              const fechasDelPdc = (plan.avance ?? []).filter((t) => t.num === num);
              datos.fecha_inicio ||= fechasDelPdc.find((t) => t.desde)?.desde ?? "";
              datos.fecha_fin ||= [...fechasDelPdc].reverse().find((t) => t.hasta)?.hasta ?? "";
            }
            if (puedeIrEnPdf(datos)) await poner("anexoPdc", crearPdcPdf(datos));
          }
          const mes = meses.find((m) => m.num === num);
          if (!mes) continue;
          if (quiero("anexoCuadernillo") && mes.guias.some(Boolean))
            await poner(
              "anexoCuadernillo",
              await (await pdfCuadernillo()).crearCuadernilloPdf({
                config: configParaExportar,
                curso: group,
                clases: mes.clases,
                guias: mes.guias,
                mes: mes.etiqueta.split(" · ").slice(1).join(" · "),
              }),
            );
          if (quiero("anexoGuias") && mes.guias.some(Boolean))
            await poner(
              "anexoGuias",
              await (await pdfCuadernillo()).crearGuiaMaestroPdf({
                config: configParaExportar,
                curso: group,
                clases: mes.clases,
                guias: mes.guias,
                mes: mes.etiqueta.split(" · ").slice(1).join(" · "),
                neeDe: neeEnLaClase(group),
                ausentesDe: ausentesEnLaClase(group),
              }),
            );
          const conEvidencias = mes.clases.some((c) => c.productos?.some((p) => p.items));
          if (quiero("anexoEvaluaciones")) await poner(
            "anexoEvaluaciones",
            conEvidencias
              ? crearEvaluacionMesPdf({ config: configParaExportar, curso: group, etiqueta: mes.etiqueta, clases: mes.clases, notaDe, conProyecto: mes.clases.some((c) => c.ensayo) })
              : crearEvaluacionCierrePdf({
                  config: configParaExportar,
                  curso: group,
                  mes,
                  evaluacion: evaluacionDeCierre({ mes, plan, area: config.area, nivel: group.level, grado: group.grade }),
                }),
          );
        }
        const conFinal = meses.flatMap((m) => m.clases).find((c) => c.evaluacionFinal);
        if (quiero("anexoFinal") && conFinal)
          await poner(
            "anexoFinal",
            crearEvaluacionFinalPdf({
              config: configParaExportar,
              curso: group,
              etiqueta: `${group.label} · ${periodo.label}`,
              final: conFinal.evaluacionFinal,
              notaDe: (s) => notaDe(s, conFinal, { id: "final:leccion" }),
            }),
          );
      }
      const r = rangos[periodo.id];
      for (const proyecto of quiero("anexoProyecto") ? Object.values(proyectos ?? {}) : []) {
        if (!proyecto?.fecha || !r?.inicio || proyecto.fecha < r.inicio || proyecto.fecha > r.fin) continue;
        const cursos = selectedGroups.filter((g) => proyecto.cursoIds?.includes(g.id));
        if (!cursos.length) continue;
        await poner(
          "anexoProyecto",
          crearDemostracionPdf({
            proyecto,
            config: configParaExportar,
            cursos,
            ensayosDe: (curso) => ensayosDelProyecto({ fechas: fechasDe(curso), fecha: proyecto.fecha, cuantos: proyecto.ensayos }),
            neeDe: (curso) =>
              (curso.students ?? []).flatMap((s) => {
                const n = nee?.[curso.id]?.[claveEstudiante(s, curso)];
                return n?.tipo ? [{ nombre: s.name, necesidad: nombreNecesidad(n) }] : [];
              }),
          }),
        );
      }
    }
    return docs;
  }

  /**
   * Cuántas páginas da cada parte de «¿Qué quieres imprimir?» (usuario,
   * 09-10-2026: «que vaya mostrando qué cantidad de hojas se está imprimiendo»).
   * Se arma TODO una vez, sin guardar nada, y la suma de lo marcado sale al
   * instante al marcar o desmarcar. Entre documento y documento se suelta el
   * hilo para no trabar la pantalla; `seguir()` en falso corta el conteo (los
   * datos cambiaron y viene otro).
   */
  async function contarHojas(seguir = () => true) {
    const respiro = () => new Promise((r) => setTimeout(r, 0));
    const cortado = new Error("conteo cortado");
    const conteo = {};
    const planesExport = planesConRotulos();
    const comunes = {
      config: configParaExportar,
      calendarMap,
      periods: periodosCuaderno,
      planes: planesExport,
      diasPorCurso,
      horasPorCurso,
      cargaOficial,
      marcas,
      notas,
      cierres,
      metas,
      casillas,
      nee,
      trabajos,
      proyectos,
      conteo,
    };
    try {
      const { crearCuadernoPdf } = await pdfCuaderno();
      // La portada y el horario, con todos los cursos; después curso por curso.
      crearCuadernoPdf({ ...comunes, selectedGroups, opciones: { hoja: config.hoja, portada: true, horario: true, registro: false, autoevaluacion: false } });
      for (const group of selectedGroups) {
        await respiro();
        if (!seguir()) throw cortado;
        crearCuadernoPdf({
          ...comunes,
          selectedGroups: [group],
          opciones: { hoja: config.hoja, portada: false, horario: false, filiacion: true, registro: true, autoevaluacion: true, centralizador: true, avance: true, clases: true },
        });
      }
      if (planesExport)
        await anexosDelCuaderno(planesExport, () => true, async (clave, doc) => {
          conteo[clave] = (conteo[clave] ?? 0) + doc.getNumberOfPages();
          await respiro();
          if (!seguir()) throw cortado;
        });
    } catch (e) {
      if (e === cortado) return null;
      throw e;
    }
    return conteo;
  }

  // Las credenciales con QR: van con la lista ya desbloqueada, como los demás
  // formatos, y el QR sólo lleva un código (nunca el RUDE ni el nombre).
  // Un curso por vez, o todos si el maestro lo pide.
  const gruposDeCredenciales = () =>
    cursoCredenciales === "todos"
      ? selectedGroups
      : [selectedGroups.find((g) => g.id === cursoCredenciales) ?? selectedGroups[0]].filter(Boolean);
  async function descargarCredenciales() {
    if (!validateBeforeExport()) return;
    if (!(await asegurarPago())) return;
    setCobrando(true);
    try {
      const grupos = gruposDeCredenciales();
      const { crearCredencialesPdf } = await pdfCredenciales();
      const doc = await crearCredencialesPdf({ config: configParaExportar, grupos });
      descargarPdf(doc, nombreCuaderno("credenciales", { config, grupos }));
      track("cuaderno_credenciales", { cursos: grupos.length, estudiantes: grupos.reduce((t, g) => t + g.students.length, 0) });
    } catch (e) {
      if (siEsVersionVieja(e, { avisar: (m) => toast(m, "info") })) return;
      toast(`No se pudieron crear las credenciales: ${traducirError(e)}`, "error");
    } finally {
      setCobrando(false);
    }
  }

  // El cuadernillo de actividades y la guía del maestro de un mes (ver
  // lib/cuadernilloPdf.js). Por ahora hay guías para Ed. Física de 4° a 6° de
  // Primaria: sólo se ofrecen los meses cuyos temas las tienen.
  // Los periodos de un curso con su plan, como los usan la pantalla de evaluar,
  // el cuadernillo y el cierre: los MISMOS planes, para que cada fecha tenga la
  // misma guía y la misma casilla en todos lados.
  const periodosDeCurso = (group) =>
    periodosCuaderno.map((period) => ({
      id: period.id,
      plan: planesParaPasarLista?.[group.id]?.[period.id] ?? null,
      fechas: calendarMap[group.id]?.[period.id] || [],
    }));
  // Todas las clases del curso en los trimestres del cuaderno, con o sin PDC:
  // una ausencia puede caer en semanas todavía sin plan.
  const clasesDe = (group) =>
    periodosDeCurso(group).flatMap((p) =>
      clasesDelPeriodo({
        plan: p.plan,
        fechas: p.fechas,
        curso: group,
        area: config.area,
        notasCurso: notas?.[group.id],
        metas: metas?.[group.id],
        trabajos: trabajos?.[group.id],
        proyectos,
        diasSinClases: config.diasSinClases,
      }),
    );
  const totalAusentes = Object.values(ausencias ?? {}).reduce((t, x) => t + Object.keys(x ?? {}).length, 0);
  const mesesDe = (group) =>
    mesesDelCurso({
      periodos: periodosDeCurso(group),
      curso: group,
      area: config.area,
      notasCurso: notas?.[group.id],
      metas: metas?.[group.id],
      trabajos: trabajos?.[group.id],
      proyectos,
      diasSinClases: config.diasSinClases,
    });

  function opcionesDelCuadernillo() {
    const opciones = [];
    selectedGroups.forEach((group) => {
      const meses = mesesConGuias({
        periodos: periodosDeCurso(group),
        curso: group,
        area: config.area,
        notasCurso: notas?.[group.id],
        metas: metas?.[group.id],
        proyectos,
      });
      for (const mes of meses) {
        opciones.push({ ...mes, id: `${group.id}|${mes.id}`, etiqueta: `${group.label} · ${mes.etiqueta}`, curso: group });
      }
    });
    // El grado entero cuando sus paralelos usan el MISMO PDC ese mes (05-10-2026):
    // un solo cuadernillo y una sola guía, que se avanza igual en los tres.
    const delGrado = [];
    for (const grupo of gruposDeParalelos(selectedGroups)) {
      const porMes = new Map();
      for (const o of opciones.filter((x) => grupo.cursos.some((c) => c.id === x.curso.id))) {
        const pdcId = planes[o.curso.id]?.[o.periodoId]?.elegidos?.[o.num]?.id ?? "";
        const k = `${o.periodoId}|${o.num}|${pdcId}`;
        if (!pdcId) continue;
        if (!porMes.has(k)) porMes.set(k, []);
        porMes.get(k).push(o);
      }
      for (const [, mismos] of porMes) {
        if (mismos.length < 2) continue;
        const cursos = mismos.map((o) => o.curso);
        const primero = mismos[0];
        delGrado.push({
          ...primero,
          id: `todos|${cursos.map((c) => c.id).join("+")}|${primero.periodoId}|${primero.num}`,
          etiqueta: `${etiquetaDeGrupo(cursos)} (todos) · ${primero.etiqueta.split(" · ").slice(1).join(" · ")}`,
          cursos,
          meses: mismos,
        });
      }
    }
    return [...delGrado, ...opciones];
  }
  // Primero el curso y después su mes (usuario, 30-10-2026: «que se elija
  // hasta el curso del cual se descargue»): cada paralelo por su lado y, al
  // final, el grado entero cuando comparte el PDC.
  const cursoDeOpcion = (o) => (o.cursos ? o.id.split("|").slice(0, 2).join("|") : o.curso.id);
  const mesDeOpcion = (o) => o.etiqueta.split(" · ").slice(1).join(" · ");
  function abrirCuadernillo() {
    const opciones = opcionesDelCuadernillo();
    const primera = opciones.find((o) => !o.cursos) ?? opciones[0];
    setCuadernillo({ curso: primera ? cursoDeOpcion(primera) : "", elegido: primera?.id ?? "" });
  }
  function elegirCursoCuadernillo(curso) {
    const primera = opcionesDelCuadernillo().find((o) => cursoDeOpcion(o) === curso);
    setCuadernillo({ curso, elegido: primera?.id ?? "" });
  }
  const opcionesCuadernillo = cuadernillo ? opcionesDelCuadernillo() : [];
  const cursosCuadernillo = [
    ...new Map(
      [...opcionesCuadernillo.filter((o) => !o.cursos), ...opcionesCuadernillo.filter((o) => o.cursos)].map((o) => [
        cursoDeOpcion(o),
        o.cursos ? `${etiquetaDeGrupo(o.cursos)} (todos)` : o.curso.label,
      ]),
    ),
  ];
  const mesesCuadernillo = opcionesCuadernillo.filter((o) => cursoDeOpcion(o) === cuadernillo?.curso);
  const opcionCuadernillo = opcionesCuadernillo.find((o) => o.id === cuadernillo?.elegido);

  const listaNee = listaConNee({ grupos: data?.groups ?? [], nee, claveDe: claveEstudiante });
  const totalNee = listaNee.reduce((t, x) => t + x.estudiantes.length, 0);
  // La ficha de un estudiante (lib/fichaEstudiante.js, 25-12-2026): lo mismo que
  // ya calculan Pasar lista, Tareas y Notas, junto y de toda la gestión.
  function fichaDe(curso, estudiante) {
    const clave = claveEstudiante(estudiante, curso);
    const cualitativa = evaluacionCualitativa(curso);
    const necesidad = nee?.[curso.id]?.[clave];
    return fichaDelEstudiante({
      curso,
      estudiante,
      clave,
      hoy: aISO(new Date()),
      periodos: periods.map((p) => ({ id: p.id, label: p.label, fechas: calendarMap[curso.id]?.[p.id] ?? [] })),
      marcasCurso: marcas?.[curso.id],
      diasSinClases: config.diasSinClases,
      trabajosCurso: trabajos?.[curso.id] ?? [],
      notasCurso: notas?.[curso.id],
      filaDe: (periodoId) => {
        if (cualitativa) return null;
        const periodo = periods.find((p) => p.id === periodoId);
        return periodo ? (calcularNotas(curso, periodo).filas.find((f) => f.clave === clave) ?? null) : null;
      },
      observaciones: unirObservaciones(config.observacionesSer, observacionesDeClasesExtra(config.clasesExtra))?.[curso.id]?.[clave] ?? [],
      necesidad: necesidad?.tipo ? nombreNecesidad(necesidad) : "",
    });
  }
  async function descargarFicha(ficha) {
    try {
      const { crearFichaEstudiantePdf } = await pdfFicha();
      const doc = crearFichaEstudiantePdf({ ficha, config: { ...configParaExportar, identidad: await obtenerIdentidad().catch(() => null) } });
      const nombre = ficha.nombre.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, "");
      descargarPdf(doc, `ficha-${nombre || "estudiante"}.pdf`);
      track("cuaderno_ficha_pdf", {});
    } catch (e) {
      if (siEsVersionVieja(e, { avisar: (m) => toast(m, "info") })) return;
      toast(`No se pudo crear la ficha: ${traducirError(e)}`, "error");
    }
  }

  async function descargarListaNee() {
    try {
      const { crearListaNeePdf } = await pdfNee();
      const doc = crearListaNeePdf({ config: configParaExportar, grupos: data?.groups ?? [], nee });
      descargarPdf(doc, nombreCuaderno("estudiantes-con-necesidades", { config, grupos: data?.groups ?? [] }));
      track("nee_lista_descargada", { estudiantes: totalNee });
    } catch (e) {
      if (siEsVersionVieja(e, { avisar: (m) => toast(m, "info") })) return;
      toast(`No se pudo crear la lista: ${traducirError(e)}`, "error");
    }
  }

  // El informe del trimestre por estudiante (lib/informeNeePdf.js): por defecto
  // el trimestre en curso.
  async function descargarInformesNee(periodoId) {
    const periodo = periods.find((p) => p.id === (periodoId || periodoInforme || periodoEnCurso)) ?? periods[0];
    if (!periodo) return;
    try {
      const cursos = listaNee.map(({ curso }) => {
        const fechas = calendarMap[curso.id]?.[periodo.id] ?? [];
        return {
          curso,
          fechas,
          plan: planDelTrimestre({
            pdcs,
            curso,
            periodoId: periodo.id,
            rango: rangos[periodo.id],
            fechas,
            area: config.area,
            elegidos: planes[curso.id]?.[periodo.id]?.elegidos,
          }),
        };
      });
      const { crearInformeNeePdf } = await pdfInformeNee();
      const { doc, hojas } = crearInformeNeePdf({ config: configParaExportar, periodo, cursos, nee, marcas });
      descargarPdf(doc, nombreCuaderno(`informes-adaptacion-${periodo.id}`, { config, grupos: listaNee.map((x) => x.curso) }));
      track("nee_informe_descargado", { estudiantes: hojas });
      registrar(`informes-nee|${periodo.id}`, {
        tipo: "informes-nee",
        periodoId: periodo.id,
        etiqueta: `Informes de adaptación · ${periodo.label}`,
        huella: huellaDe(listaNee.flatMap(({ curso }) => [1, 2, 3].map((n) => casillero(curso, periodo.id, n)))),
      });
    } catch (e) {
      if (siEsVersionVieja(e, { avisar: (m) => toast(m, "info") })) return;
      toast(`No se pudo crear el informe: ${traducirError(e)}`, "error");
    }
  }

  // «Respaldo del trimestre» (30-12-2026): trabajos con fecha y casilla, notas,
  // comentarios, permisos y fotos del curso en un .zip (lib/respaldoTrimestre.js).
  async function descargarRespaldo(group, periodoId) {
    const periodo = periodosCuaderno.find((p) => p.id === periodoId) ?? periodosCuaderno.at(-1);
    if (!periodo) return;
    try {
      const { descargarRespaldoTrimestre } = await libRespaldo();
      const r = await descargarRespaldoTrimestre({
        userId,
        config: configParaExportar,
        curso: group,
        periodo: {
          id: periodo.id,
          label: periodo.label,
          plan: planesParaPasarLista?.[group.id]?.[periodo.id] ?? null,
          fechas: calendarMap[group.id]?.[periodo.id] || [],
        },
        area: config.area,
        notasCurso: notas?.[group.id],
        marcasCurso: marcas?.[group.id],
        metas: metas?.[group.id],
        trabajosCurso: trabajos?.[group.id] ?? [],
        proyectos,
        diasSinClases: config.diasSinClases,
        cierresCurso: cierres?.[group.id],
        permisosConFoto: permisosFoto,
      });
      toast(`Respaldo listo en Descargas: ${r.trabajos} ${r.trabajos === 1 ? "trabajo" : "trabajos"} y ${r.fotos} ${r.fotos === 1 ? "foto" : "fotos"}.`, "exito");
      track("respaldo_trimestre_descargado", { trabajos: r.trabajos, fotos: r.fotos });
    } catch (e) {
      if (siEsVersionVieja(e, { avisar: (m) => toast(m, "info") })) return;
      toast(`No se pudo armar el respaldo: ${traducirError(e)}`, "error");
    }
  }

  async function descargarDetallado(group) {
    try {
      const { crearRegistroDetalladoPdf } = await pdfRegistroDetallado();
      const doc = crearRegistroDetalladoPdf({
        config: configParaExportar,
        curso: group,
        meses: mesesDe(group),
        notasCurso: notas?.[group.id],
        marcasCurso: marcas?.[group.id],
        cierres: cierres?.[group.id],
        marcaDe: marcaAdaptada(nee, claveEstudiante),
      });
      // Con la fecha: el registro detallado cambia con cada nota, y el de hoy no
      // es el de la semana pasada.
      descargarPdf(doc, `${nombreCuaderno("registro-detallado", { config, grupos: [group] }).replace(/\.pdf$/, "")}-al-${aISO(new Date())}.pdf`);
      track("registro_detallado_descargado", { estudiantes: group.students.length });
    } catch (e) {
      if (siEsVersionVieja(e, { avisar: (m) => toast(m, "info") })) return;
      toast(`No se pudo crear el registro detallado: ${traducirError(e)}`, "error");
    }
  }

  // Cómo se nombra un PDC en la lista del paso 3: N°, grado y sus temas
  // abreviados. Antes decía «Educación Física · 5° · N° 2» y dos PDC del mismo
  // número no se distinguían.
  const temasDePDC = (p) => (areaDelPDC(p, config.area)?.semanas ?? []).map((sem) => sem?.contenido);
  const etiquetaPDC = (p) => {
    const temas = resumenTemas(temasDePDC(p), 60);
    const area = config.area ? "" : `${p.area} · `;
    return `N° ${p.num_pdc} · ${area}${p.grado}${temas ? ` · ${temas}` : ""}${pdcVacio(p, config.area) ? " (vacío)" : ""}`;
  };

  // Los PDC conectados al cuaderno, uno por cada PDC distinto, para bajarlos en
  // Word desde aquí (pedido del usuario, 01-10-2026): el maestro los imprime
  // junto con el cuaderno y antes tenía que ir a buscarlos a «Mis PDC». Bajar
  // un PDC guardado no cuesta créditos: ya los gastó al guardarse.
  const pdcsDelCuaderno = [];
  if (usarPDC && porTrimestres) {
    for (const period of periodosCuaderno)
      for (const num of [1, 2, 3])
        for (const group of selectedGroups) {
          const p = planes[group.id]?.[period.id]?.elegidos?.[num];
          if (!p || pdcVacio(p, config.area)) continue;
          const ya = pdcsDelCuaderno.find((x) => x.pdc.id === p.id);
          if (ya) ya.cursos.push(group.label);
          else pdcsDelCuaderno.push({ pdc: p, num, periodo: period.label, cursos: [group.label] });
        }
  }
  async function descargarPdc(p) {
    if (descargandoPdc) return;
    setDescargandoPdc(p.id);
    try {
      const { descargarPDCGuardado } = await import("../lib/pdcGuardado.js");
      await descargarPDCGuardado(p);
      track("docx_descargado_cuaderno", { nivel: p.nivel });
      registrar(`pdc|${p.id}`, {
        tipo: "pdc",
        pdcId: p.id,
        etiqueta: `PDC N° ${p.num_pdc} · ${p.grado} en Word`,
        huella: huellaDe([{ clave: `pdc:${p.id}`, pdc: p }]),
      });
      toast("⬇️ Descargando el PDC en Word", "info");
    } catch (e) {
      if (siEsVersionVieja(e, { avisar: (m) => toast(m, "info") })) return;
      toast(`No se pudo descargar el PDC: ${traducirError(e)}`, "error");
    } finally {
      setDescargandoPdc(null);
    }
  }

  // El día del maestro (ver lib/hoyEnClase.js y components/HoyEnClase.jsx).
  const ahora = new Date();
  const fechasDe = (group) => periodosCuaderno.flatMap((period) => calendarMap[group.id]?.[period.id] ?? []);
  const itemsHoy = selectedGroups.length
    ? clasesDeHoy({
        grupos: selectedGroups,
        diasPorCurso,
        horasPorCurso,
        mesesDe: usarPDC ? mesesDe : () => [],
        fechasDe,
        ahora,
      })
    : [];
  const proxima = itemsHoy.some((x) => !x.sinClaseHoy) ? null : proximaClase({ grupos: selectedGroups, fechasDe, ahora });
  const avanceDe = ({ curso, clase }) => {
    const fecha = clase?.fecha ?? aISO(ahora);
    return {
      lista: Object.keys(marcas?.[curso.id]?.[fecha] ?? {}).length,
      evaluados: Object.keys(notas?.[curso.id]?.[fecha] ?? {}).length,
    };
  };
  function abrirListaDesdeHoy({ curso, clase }, vista) {
    setListaDesde({ cursoId: curso.id, fecha: clase?.fecha ?? aISO(ahora), vista });
    setListaAbierta(true);
  }
  // Para la guía del maestro: quién de este curso tiene 🧩 y qué le toca ese día
  // según el PDC, y quién está con permiso (pedido del usuario, 02-10-2026).
  const neeEnLaClase = (curso) => (clase) => {
    const periodo = periodosConFechas.find((p) => p.fechas.includes(clase.fecha));
    const plan = periodo ? planesParaPasarLista?.[curso.id]?.[periodo.id] : null;
    return (curso.students ?? []).flatMap((s) => {
      const n = nee?.[curso.id]?.[claveEstudiante(s, curso)];
      if (!n?.tipo) return [];
      const a = adaptacionDelDia({ plan, fecha: clase.fecha, necesidad: n });
      return [{ nombre: s.name, necesidad: nombreNecesidad(n), apoyo: n.apoyo ?? "", adaptacion: a?.adaptacion ?? "", general: a?.general ?? "" }];
    });
  };
  const ausentesEnLaClase = (curso) => (clase) =>
    (curso.students ?? []).filter((s) => ausenciaEn(ausencias, curso.id, claveEstudiante(s, curso), clase.fecha)).map((s) => s.name);

  // El plan de la demostración (lib/demostracion.js): ensayos en las clases
  // de cada curso, con sus estudiantes con 🧩 por nombre (es del maestro).
  async function descargarDemostracion(proyecto) {
    if (!(await asegurarPago())) return;
    try {
      const { crearDemostracionPdf } = await import("../lib/demostracionPdf.js");
      const cursos = selectedGroups.filter((g) => proyecto.cursoIds.includes(g.id));
      const doc = crearDemostracionPdf({
        proyecto,
        config: configParaExportar,
        cursos,
        ensayosDe: (curso) => ensayosDelProyecto({ fechas: fechasDe(curso), fecha: proyecto.fecha, cuantos: proyecto.ensayos }),
        neeDe: (curso) =>
          (curso.students ?? []).flatMap((s) => {
            const n = nee?.[curso.id]?.[claveEstudiante(s, curso)];
            return n?.tipo ? [{ nombre: s.name, necesidad: nombreNecesidad(n) }] : [];
          }),
      });
      descargarPdf(doc, `demostracion-${slug(proyecto.nombre || "proyecto")}-${proyecto.fecha}.pdf`);
      track("demostracion_descargada", { estilo: proyecto.estilo, cursos: cursos.length, minutos: proyecto.minutos });
    } catch (e) {
      if (siEsVersionVieja(e, { avisar: (m) => toast(m, "info") })) return;
      toast(`No se pudo crear el plan: ${traducirError(e)}`, "error");
    }
  }

  // Los casilleros de PDC de un documento y su huella (lib/documentosVinculados.js).
  const casillero = (group, periodoId, num) => ({
    clave: `${group.id}|${periodoId}|${num}`,
    pdc: planes[group.id]?.[periodoId]?.elegidos?.[num] ?? null,
  });
  const pdcEnCasillero = (clave) => {
    if (clave.startsWith("pdc:")) return (pdcs || []).find((p) => p.id === clave.slice(4)) ?? null;
    const [g, periodoId, num] = clave.split("|");
    return planes[g]?.[periodoId]?.elegidos?.[num] ?? null;
  };
  const nombreDeCasillero = (clave) => {
    if (clave.startsWith("pdc:")) return "el PDC";
    const [g, , num] = clave.split("|");
    return `el PDC ${num} de ${selectedGroups.find((x) => x.id === g)?.label ?? "su curso"}`;
  };
  // Volver a leer los PDC (y, con ellos, qué documentos quedaron viejos).
  const releerPdcs = () => fetchPDCs({ userId }).finally(() => setPdcsLeidosEn(new Date()));
  const registrar = (clave, registro) => setDescargas((d) => registrarDescarga(d, { clave, ...registro }));
  // Sólo con los PDC ya leídos: antes, todo parecería «ya no está».
  const documentosViejos = pdcsListos && !cargandoPdcs
    ? documentosDesactualizados({ descargas, pdcEn: pdcEnCasillero, numDe: nombreDeCasillero })
    : [];
  async function volverADescargar(d) {
    const olvidar = (motivo) => {
      toast(motivo, "info");
      setDescargas((x) => olvidarDescarga(x, d.clave));
    };
    const curso = selectedGroups.find((g) => g.id === d.cursoId);
    // Los paralelos con que se armó (05-10-2026); los de antes, sólo su curso.
    const cursos = (d.cursoIds ?? [d.cursoId]).map((id) => selectedGroups.find((g) => g.id === id)).filter(Boolean);
    if (d.tipo === "cuaderno-pdf") return exportar("pdf");
    if (d.tipo === "cuaderno-excel") return exportar("excel");
    if (d.tipo === "guia" || d.tipo === "cuadernillo") {
      if (opcionesDelCuadernillo().some((o) => o.id === d.mesId)) return descargarCuadernillo(d.tipo, d.mesId);
      // El grado entero ya no comparte PDC ese mes (o el mes ya no está): cada
      // paralelo se baja aparte desde «Cuadernillo».
      return olvidar("Ese mes ya no sale igual que cuando lo bajaste (cambió el PDC de algún paralelo): descárgalo de nuevo desde «Cuadernillo».");
    }
    if (d.tipo === "informes-nee") return descargarInformesNee(d.periodoId);
    if (d.tipo === "dia") {
      const mes = curso ? mesesDe(curso).find((m) => m.id === d.mesId) : null;
      const clase = mes?.clases.find((c) => c.fecha === d.fecha_clase);
      return clase ? descargarDelDia(d.dia, { curso, clase, mes }) : olvidar("Esa clase ya no está en el cuaderno: la quité de la lista.");
    }
    if (d.tipo === "cierre") {
      const mes = curso ? mesesDe(curso).find((m) => m.id === d.mesId) : null;
      return mes ? descargarCierre(curso, mes) : olvidar("Ese PDC ya no tiene clases en el cuaderno: lo quité de la lista.");
    }
    if (d.tipo === "logros") {
      const periodo = periodosCuaderno.find((x) => x.id === d.periodoId);
      if (!curso || !periodo) return olvidar("Ese curso o trimestre ya no está en el cuaderno: lo quité de la lista.");
      const demo = demostracionDe(curso, periodo);
      return descargarLogros({
        curso,
        cursos,
        periodo,
        items: itemsDeLogros(planesParaPasarLista?.[curso.id]?.[periodo.id] ?? null),
        fecha: fechaSugerida(calendarMap[curso.id]?.[periodo.id] ?? [], { demostracion: demo?.fecha }),
        conDemostracion: Boolean(demo),
      });
    }
    if (d.tipo === "pdc") {
      const p = (pdcs || []).find((x) => x.id === d.pdcId);
      return p ? descargarPdc(p) : olvidar("Ese PDC ya no existe en tu historial: lo quité de la lista.");
    }
    return undefined;
  }

  // La evaluación de logros del trimestre (lib/evaluacionLogros.js).
  const demostracionDe = (curso, periodo) => {
    const r = rangos[periodo.id];
    return Object.values(proyectos ?? {}).find((p) => p.cursoIds?.includes(curso.id) && p.fecha && r?.inicio && p.fecha >= r.inicio && p.fecha <= r.fin) ?? null;
  };
  // La Ruta de refuerzo en papel: gratis, para que el maestro la use (14-10-2026).
  async function descargarRuta({ curso, periodo, areaClave, indicador, partes, ...extra }) {
    if (partes.includes("informe")) return descargarInformeRuta({ curso, periodo, areaClave });
    if (partes.includes("casa-hoja") || partes.includes("casa-informe")) return descargarRefuerzoCasa({ curso, periodo, areaClave, partes, ...extra });
    try {
      const { crearRutaRefuerzoPdf } = await import("../lib/rutaRefuerzoPdf.js");
      const doc = crearRutaRefuerzoPdf({
        config: configParaExportar,
        curso,
        periodo,
        areaClave,
        indicador,
        refuerzo,
        claveDe: claveEstudiante,
        partes,
      });
      const que = partes.includes("familia") ? "notas-familia" : "estaciones";
      descargarPdf(doc, nombreCuaderno(`ruta-refuerzo-${que}-${periodo.id}`, { config, grupos: [curso] }));
      track("ruta_refuerzo_descargada", { area: areaClave, parte: que, estudiantes: curso.students?.length ?? 0 });
    } catch (error) {
      console.error(error);
      setError("No se pudo crear el PDF de la ruta de refuerzo. Intenta de nuevo.");
    }
  }
  // El refuerzo en casa (lib/refuerzoCasa.js): la hoja con los códigos y el informe final.
  async function descargarRefuerzoCasa({ curso, periodo, areaClave, partes, mensaje, filas, aprendizaje, resumen, soloApoyo }) {
    try {
      const { crearHojaCodigosPdf, crearInformeCasaPdf } = await import("../lib/refuerzoCasaPdf.js");
      if (partes.includes("casa-hoja")) {
        const doc = crearHojaCodigosPdf({ config: configParaExportar, curso, mensaje, filas });
        descargarPdf(doc, nombreCuaderno("codigos-familias", { config, grupos: [curso] }));
        track("refuerzo_casa_hoja", { area: areaClave, estudiantes: filas?.length ?? 0 });
        return;
      }
      const { PREGUNTAS_EXPERIENCIA, experienciaDe } = await import("../lib/estrategiaRespaldo.js");
      const experiencia = PREGUNTAS_EXPERIENCIA.map((q) => ({ ...q, texto: experienciaDe(refuerzo, curso.id, periodo.id)[q.id]?.trim() ?? "" })).filter((q) => q.texto);
      const doc = crearInformeCasaPdf({ config: configParaExportar, curso, periodo, areaClave, aprendizaje, filas, resumen, experiencia, soloApoyo });
      descargarPdf(doc, nombreCuaderno(`informe-refuerzo-casa-${periodo.id}`, { config, grupos: [curso] }));
      track("refuerzo_casa_informe", { area: areaClave, estudiantes: filas?.length ?? 0, terminaron: resumen?.terminaron ?? 0 });
    } catch (error) {
      console.error(error);
      setError("No se pudo crear el PDF del refuerzo en casa. Intenta de nuevo.");
    }
  }
  async function descargarInformeRuta({ curso, periodo, areaClave }) {
    try {
      // Las familias son un extra del informe: si no se pueden leer, sale igual.
      const familias = await import("../lib/familiaQueries.js")
        .then((m) => m.familiasDelCurso(curso.id))
        .catch(() => null);
      const { crearInformeFortalecimientoPdf } = await import("../lib/informeFortalecimiento.js");
      const doc = crearInformeFortalecimientoPdf({
        config: configParaExportar,
        curso,
        periodo,
        areaClave,
        refuerzo,
        claveDe: claveEstudiante,
        familias,
      });
      descargarPdf(doc, nombreCuaderno(`informe-fortalecimiento-${periodo.id}`, { config, grupos: [curso] }));
      track("informe_fortalecimiento_descargado", { area: areaClave, estudiantes: curso.students?.length ?? 0 });
    } catch (error) {
      console.error(error);
      setError("No se pudo crear el informe del trimestre. Intenta de nuevo.");
    }
  }
  async function descargarInformeSecundaria({ curso, periodo }) {
    try {
      const { crearInformeSecundariaPdf } = await import("../lib/informeEstrategiaSecundaria.js");
      const doc = crearInformeSecundariaPdf({ config: configParaExportar, curso, periodo, refuerzo, claveDe: claveEstudiante });
      descargarPdf(doc, nombreCuaderno(`informe-estrategia-${periodo.id}`, { config, grupos: [curso] }));
      track("informe_estrategia_sec_descargado", { estudiantes: curso.students?.length ?? 0 });
    } catch (error) {
      console.error(error);
      setError("No se pudo crear el informe de la Estrategia. Intenta de nuevo.");
    }
  }
  async function descargarLogros({ curso, cursos, periodo, items, fecha, conDemostracion }) {
    const lista = cursos?.length ? cursos : [curso];
    if (!(await asegurarPago())) return;
    try {
      const { crearEvaluacionLogrosPdf } = await import("../lib/evaluacionLogrosPdf.js");
      const doc = crearEvaluacionLogrosPdf({
        config: configParaExportar,
        curso,
        periodo,
        items,
        fecha,
        conDemostracion,
        cursos: lista,
        etiqueta: lista.length > 1 ? etiquetaDeGrupo(lista) : undefined,
        delPeriodoDe: (c) => logros?.[c.id]?.[periodo.id] ?? {},
        claveDe: claveEstudiante,
      });
      descargarPdf(doc, nombreCuaderno(`evaluacion-de-logros-${periodo.id}`, { config, grupos: lista }));
      track("logros_descargados", { estudiantes: curso.students.length, items: items.length, demostracion: conDemostracion });
      registrar(`logros|${lista.map((c) => c.id).join("+")}|${periodo.id}`, {
        tipo: "logros",
        cursoId: curso.id,
        cursoIds: lista.map((c) => c.id),
        periodoId: periodo.id,
        etiqueta: `Evaluación de logros · ${etiquetaDeGrupo(lista)} · ${periodo.label}`,
        huella: huellaDe(lista.flatMap((c) => [1, 2, 3].map((n) => casillero(c, periodo.id, n)))),
      });
    } catch (e) {
      if (siEsVersionVieja(e, { avisar: (m) => toast(m, "info") })) return;
      toast(`No se pudo crear la evaluación: ${traducirError(e)}`, "error");
    }
  }

  // La evaluación de cierre de un PDC (lib/evaluacionCierre.js): la última clase del mes.
  async function descargarCierre(curso, mes) {
    if (!(await asegurarPago())) return;
    try {
      const [{ evaluacionDeCierre }, { crearEvaluacionCierrePdf }] = await Promise.all([
        import("../lib/evaluacionCierre.js"),
        import("../lib/evaluacionCierrePdf.js"),
      ]);
      const evaluacion = evaluacionDeCierre({
        mes,
        plan: planesParaPasarLista?.[curso.id]?.[mes.periodoId] ?? null,
        area: config.area,
        nivel: curso.level,
        grado: curso.grade,
      });
      // Los paralelos del grado con el MISMO PDC ese mes van en el mismo PDF
      // (05-10-2026): una planilla por paralelo.
      const pdcDe = (c) => planes[c.id]?.[mes.periodoId]?.elegidos?.[mes.num]?.id ?? "";
      const grupo = gruposDeParalelos(selectedGroups).find((g) => g.cursos.some((c) => c.id === curso.id));
      const hermanos = grupo && pdcDe(curso) ? grupo.cursos.filter((c) => pdcDe(c) === pdcDe(curso)) : [curso];
      const doc = crearEvaluacionCierrePdf({
        config: configParaExportar,
        curso,
        cursos: hermanos,
        etiqueta: hermanos.length > 1 ? etiquetaDeGrupo(hermanos) : undefined,
        mes,
        evaluacion,
      });
      descargarPdf(doc, nombreCuaderno(`evaluacion-de-cierre-${slug(mes.etiqueta)}`, { config, grupos: hermanos }));
      track("cierre_pdc_descargado", { estaciones: evaluacion.estaciones.length, preguntas: evaluacion.preguntas.length });
      registrar(`cierre|${hermanos.map((c) => c.id).join("+")}|${mes.id}`, {
        tipo: "cierre",
        cursoId: curso.id,
        mesId: mes.id,
        etiqueta: `Evaluación de cierre · ${etiquetaDeGrupo(hermanos)} · ${mes.etiqueta.split(" · ").slice(1).join(" · ") || mes.etiqueta}`,
        huella: huellaDe(hermanos.map((c) => casillero(c, mes.periodoId, mes.num))),
      });
    } catch (e) {
      if (siEsVersionVieja(e, { avisar: (m) => toast(m, "info") })) return;
      toast(`No se pudo crear la evaluación: ${traducirError(e)}`, "error");
    }
  }

  // Lo que está mal en los PDC de cada curso, con su arreglo (02-10-2026: «el
  // avance del PDC 2 sale vacío; que me avise en rojo y me guíe»).
  const deOtroNivel =
    usarPDC && porTrimestres
      ? selectedGroups.flatMap((group) =>
          periodosCuaderno.flatMap((period) =>
            [1, 2, 3].flatMap((num) => {
              const clave = `${group.id}|${period.id}|${num}`;
              const p = clave in eleccionesPDC ? (pdcs || []).find((x) => x.id === eleccionesPDC[clave]) : null;
              return p && !mismoNivel(p.nivel, group.level)
                ? [{ group, period, num, tipo: "otroNivel", clave, texto: `Habías elegido para el PDC ${num} uno de ${p.nivel} ${p.grado}, y este curso es de ${group.level}: ya no se usa.` }]
                : [];
            }),
          ),
        )
      : [];
  const problemasPdc = [
    ...deOtroNivel,
    ...(usarPDC && hayPDC && porTrimestres
      ? selectedGroups.flatMap((group) =>
          periodosCuaderno.flatMap((period) =>
            revisarPdcsDelCurso({
              curso: group,
              periodo: period,
              plan: planesParaPasarLista?.[group.id]?.[period.id] ?? null,
              pdcs: pdcs || [],
              area: config.area,
              notasCurso: notas?.[group.id],
            }).map((x) => ({ ...x, group, period })),
          ),
        )
      : []),
  ];
  // Lo que se muestra (pedido del usuario, 08-10-2026: «me salen advertencias
  // en rojo que no entiendo»): con los paralelos juntos, 4° B y C repetían los
  // avisos del A —9 líneas rojas para «faltan 3 PDC»—, y cada falta ofrecía
  // crear su PDC por separado. Ahora: una línea por grado con lo que falta y un
  // botón a «Armar mi trimestre»; el resto de avisos, uno por cosa.
  const seArmaAhi = (x) =>
    x.tipo === "falta" && unidadesPorArmar.some((u) => u.period.id === x.period.id && u.cursos.some((c) => c.id === x.group.id));
  const avisosPdc = problemasPdc.filter((x) => !primeroDe(x.group) && !seArmaAhi(x));
  const faltasPorCurso = unidadesPorArmar;
  const irAArmar = () => {
    irAlPaso(3);
    setTimeout(() => document.getElementById("armar-trimestre")?.scrollIntoView({ behavior: "smooth", block: "start" }), 250);
  };
  const quitarEleccion = (clave) =>
    setEleccionesPDC((actual) => {
      const { [clave]: _fuera, ...resto } = actual;
      return resto;
    });
  // Usar un PDC con otro número en el lugar que le corresponde por fechas; si
  // ocupaba su propio lugar, ese queda libre (y avisará que falta).
  function usarComo({ group, period, num, candidato }) {
    const delPlan = planesParaPasarLista?.[group.id]?.[period.id]?.porNumero ?? {};
    setEleccionesPDC((actual) => {
      const nuevo = { ...actual, [`${group.id}|${period.id}|${num}`]: candidato.id };
      const propio = Number(candidato.num_pdc);
      if (propio !== num && delPlan[propio]?.id === candidato.id) nuevo[`${group.id}|${period.id}|${propio}`] = "";
      return nuevo;
    });
    toast(`Listo: el PDC del ${String(candidato.fecha_inicio).slice(8, 10)}/${String(candidato.fecha_inicio).slice(5, 7)} queda como PDC ${num} de ${group.label}.`, "exito");
  }

  async function descargarDelDia(tipo, { curso, clase, mes }) {
    if (!clase) return;
    if (!(await asegurarPago())) return;
    setCobrando(true);
    try {
      const { crearHojaDelDiaPdf } = tipo === "guia" || tipo === "pagina" ? {} : await pdfCuaderno();
      const periodo = periodosCuaderno.find((p) => p.id === mes?.periodoId);
      const doc =
        tipo === "guia"
          ? await (await pdfCuadernillo()).crearGuiaMaestroPdf({ config: configParaExportar, curso, clases: [clase], guias: [clase.guia], neeDe: neeEnLaClase(curso), ausentesDe: ausentesEnLaClase(curso) })
          : tipo === "pagina"
            ? await (await pdfCuadernillo()).crearPaginaDelDiaPdf({ curso, clase, guia: clase.guia, mes: mes?.etiqueta ?? "" })
            : crearHojaDelDiaPdf({ config: configParaExportar, curso, clase, periodo, notasCurso: notas?.[curso.id], marcasCurso: marcas?.[curso.id], hoja: config.hoja, identidad: await obtenerIdentidad() });
      const nombre = { guia: "guia", pagina: "cuadernillo-pagina", lista: "lista-evaluar" }[tipo];
      const temas = temasParaArchivo([clase.guia?.titulo ?? clase.tema]);
      descargarPdf(doc, `${nombre}-${slug(`${curso.grade}${curso.parallel ?? ""}`)}-${clase.fecha}${temas ? `-${temas}` : ""}.pdf`);
      track("hoy_descargado", { tipo });
      if (mes)
        registrar(`dia|${tipo}|${curso.id}|${clase.fecha}`, {
          tipo: "dia",
          dia: tipo,
          cursoId: curso.id,
          mesId: mes.id,
          fecha_clase: clase.fecha,
          etiqueta: `${{ guia: "Guía del día", pagina: "Página del cuadernillo", lista: "Lista para evaluar" }[tipo]} · ${curso.label} · ${clase.fecha.slice(8, 10)}/${clase.fecha.slice(5, 7)}`,
          huella: huellaDe([casillero(curso, mes.periodoId, mes.num)]),
        });
    } catch (e) {
      if (siEsVersionVieja(e, { avisar: (m) => toast(m, "info") })) return;
      toast(`No se pudo crear el PDF: ${traducirError(e)}`, "error");
    } finally {
      setCobrando(false);
    }
  }

  // Meses con notas que todavía no se confirmaron: no llegan al registro oficial.
  const mesesSinConfirmar =
    usarPDC && hayPDC
      ? selectedGroups.flatMap((group) =>
          mesesDe(group)
            .filter((m) => !cierres?.[group.id]?.[m.id])
            .filter((m) => m.clases.some((c) => Object.keys(notas?.[group.id]?.[c.fecha] ?? {}).length))
            .map((m) => `${group.label} · ${m.etiqueta}`),
        )
      : [];

  async function descargarCuadernillo(tipo, mesId) {
    const mes = mesId
      ? opcionesDelCuadernillo().find((o) => o.id === mesId)
      : (opcionesCuadernillo.find((o) => o.id === cuadernillo?.elegido) ?? opcionesCuadernillo[0]);
    if (!mes) return;
    if (!validateBeforeExport()) return;
    if (!(await asegurarPago())) return;
    setCobrando(true);
    try {
      const varios = mes.cursos?.length > 1;
      const etiqueta = varios ? etiquetaDeGrupo(mes.cursos) : undefined;
      const args = { config: configParaExportar, curso: mes.curso, cursos: mes.cursos, etiqueta, clases: mes.clases, guias: mes.guias, mes: mesDeOpcion(mes) };
      // Con varios paralelos, la guía nombra a los 🧩 y a los con permiso de cada
      // uno, con su curso: la clase N° k de cada paralelo cae en otra fecha.
      const deCadaParalelo = (de) => (clase) =>
        varios
          ? mes.meses.flatMap((m) => {
              const suya = m.clases.find((c) => c.numero === clase.numero) ?? clase;
              return de(m.curso)(suya).map((x) => (typeof x === "string" ? `${x} (${m.curso.label})` : { ...x, nombre: `${x.nombre} (${m.curso.label})` }));
            })
          : de(mes.curso)(clase);
      const doc = tipo === "guia" ? await (await pdfCuadernillo()).crearGuiaMaestroPdf({ ...args, neeDe: deCadaParalelo(neeEnLaClase), ausentesDe: deCadaParalelo(ausentesEnLaClase) }) : await (await pdfCuadernillo()).crearCuadernilloPdf(args);
      const nombre = tipo === "guia" ? "guia-de-clase" : "cuadernillo";
      const temas = temasParaArchivo(mes.clases.map((c) => c.tema));
      descargarPdf(doc, `${nombre}-${safeFileName(mes.etiqueta)}${temas ? `-${temas}` : ""}.pdf`);
      track("cuadernillo_descargado", { tipo, estudiantes: (mes.cursos ?? [mes.curso]).reduce((t, c) => t + c.students.length, 0), clases: mes.clases.length, paralelos: mes.cursos?.length ?? 1 });
      registrar(`${tipo}|${mes.id}`, {
        tipo,
        mesId: mes.id,
        etiqueta: `${tipo === "guia" ? "Guía del maestro" : "Cuadernillo"} · ${mes.etiqueta}`,
        huella: huellaDe((mes.cursos ?? [mes.curso]).map((c) => casillero(c, mes.periodoId, mes.num))),
      });
    } catch (e) {
      if (siEsVersionVieja(e, { avisar: (m) => toast(m, "info") })) return;
      toast(`No se pudo crear el PDF: ${traducirError(e)}`, "error");
    } finally {
      setCobrando(false);
    }
  }

  // Las portadas con QR del cuadernillo, curso por curso: van aparte del
  // interior para que ningún PDF sea de cientos de páginas (30-10-2026).
  async function descargarPortadasQr() {
    const mes = opcionCuadernillo;
    if (!mes || mes.cursos) return;
    if (!validateBeforeExport()) return;
    if (!(await asegurarPago())) return;
    setCobrando(true);
    try {
      const doc = await (await pdfCuadernillo()).crearPortadasQrPdf({ config: configParaExportar, curso: mes.curso, clases: mes.clases, guias: mes.guias, mes: mesDeOpcion(mes) });
      descargarPdf(doc, `portadas-qr-${safeFileName(mes.etiqueta)}.pdf`);
      track("cuadernillo_portadas", { estudiantes: mes.curso.students.length });
    } catch (e) {
      if (siEsVersionVieja(e, { avisar: (m) => toast(m, "info") })) return;
      toast(`No se pudieron crear las portadas: ${traducirError(e)}`, "error");
    } finally {
      setCobrando(false);
    }
  }

  const missingFields = [
    ["Distrito", config.distrito],
    ["Institución", config.institucion || data?.institution.name],
    ["Código SIE", config.codigo || data?.institution.code],
    ["Director/a", config.director],
    ["Maestro/a", config.maestro],
    ["Área / materia", config.area],
  ].filter(([, value]) => !normalizeText(value));

  // El estado de cada paso: lo que se ve en la lista sin abrir nada.
  const conFechas =
    selectedGroups.length > 0 &&
    selectedGroups.every((group) =>
      periodosCuaderno.some((period) => (calendarMap[group.id]?.[period.id]?.length ?? 0) > 0),
    );
  const clasesPrimerCurso = primerCursoConClases(selectedGroups, periodosCuaderno, calendarMap);
  const pdcConectados = selectedGroups.reduce(
    (n, group) => n + periodosCuaderno.filter((period) => planes[group.id]?.[period.id]?.plan).length,
    0,
  );
  // Los nombres que parecen mal leídos se cuentan en el resumen del paso: al
  // cargar la lista el paso se cierra, y quedaban escondidos adentro.
  const nombresPorRevisar = selectedGroups.reduce(
    (total, group) => total + dudasDelCurso(group).filter((d) => d.length).length,
    0,
  );
  const pasos = [
    {
      numero: 1,
      titulo: "Mis estudiantes",
      descripcion: "Sube tu lista del SIE o de Excel, o pega los nombres.",
      listo: selectedGroups.length > 0,
      resumen: selectedGroups.length
        ? `${selectedGroups.length} ${selectedGroups.length === 1 ? "curso" : "cursos"} · ${totalEstudiantes} estudiantes` +
          (nombresPorRevisar ? ` · ${nombresPorRevisar} ${nombresPorRevisar === 1 ? "nombre" : "nombres"} por revisar` : "")
        : "",
    },
    {
      numero: 2,
      titulo: "Mis clases",
      descripcion: "Marca los días que das clase y pasa la lista.",
      listo: conFechas,
      resumen: conFechas
        ? `${diasLegibles(diasPorCurso, selectedGroups)} · ${clasesPrimerCurso} clases${totalPasadas ? ` · ${totalPasadas} pasadas` : ""}`
        : "",
    },
    {
      numero: 3,
      titulo: "Mis PDC",
      descripcion: "De ellos salen el tema del día y los criterios que calificas.",
      // Con cursos por armar no está listo (08-10-2026): si no, al terminar de
      // cargar los PDC el paso se daba por hecho, se cerraba solo y la tarjeta
      // «Armar mi trimestre» aparecía un momento y desaparecía.
      listo: !usarPDC || (pdcConectados > 0 && !unidadesPorArmar.length),
      resumen: !usarPDC
        ? "Sin conectar: el cuaderno sale en blanco"
        : unidadesPorArmar.length
          ? `Faltan PDC en ${new Set(unidadesPorArmar.map((u) => u.cursos[0].id)).size} ${new Set(unidadesPorArmar.map((u) => u.cursos[0].id)).size === 1 ? "curso" : "cursos"}: ármalos aquí`
          : pdcConectados
          ? `${pdcConectados} ${pdcConectados === 1 ? "trimestre conectado" : "trimestres conectados"}`
          : "",
    },
    {
      numero: 4,
      titulo: "Listo para imprimir",
      descripcion: "El PDF para firmar y el Excel para llenar.",
      listo: yaExporto,
      resumen: yaExporto ? "Descargado" : "",
    },
  ];
  // El primero sin terminar, mientras el maestro no toque otro.
  const pasoActivo = pasoAbierto ?? (pasos.find((p) => !p.listo)?.numero ?? 4);
  const verPaso = (numero) => setPasoAbierto(numero === pasoActivo ? null : numero);
  const irAlPaso = (numero) => {
    setPasoAbierto(numero);
    window.scrollTo({ top: 0, behavior: "smooth" });
  };

  const oficiales = rangosOficiales(config.sistema, config.gestion);
  // RM 0001/2026, Art. 4: el 2.º trimestre incluye 10 días de descanso pedagógico
  // sin fechas fijas. Si no se descuentan, el cuaderno trae clases que no habrá.
  const rangoT2 = rangos["trimestre-2"];
  const faltaDescanso =
    config.sistema === "regular" &&
    periodosCuaderno.some((period) => period.id === "trimestre-2") &&
    rangoT2?.inicio &&
    !(config.sinClase || []).some((f) => f >= rangoT2.inicio && f <= rangoT2.fin);
  const primerCurso = selectedGroups[0];
  const rangosSinClase = agruparRangos(config.sinClase || []);
  const botonSecundario =
    "rounded-lg border border-slate-300 bg-card px-3 py-2 text-sm font-medium text-slate-700 hover:border-primary hover:text-primary";
  const chip = (activo) =>
    activo
      ? "rounded-full bg-primary px-3 py-1.5 text-xs font-medium text-white"
      : "rounded-full border border-slate-300 bg-card px-3 py-1.5 text-xs text-slate-700 hover:border-primary";

  // Lo que conviene hacer ahora (lib/avisosCuaderno.js), cada cosa con su botón.
  const avisos = avisosDelCuaderno({
    grupos: selectedGroups,
    periodos: periodosCuaderno,
    planDe: (g, p) => planesParaPasarLista?.[g.id]?.[p.id] ?? null,
    fechasDe: (g) => fechasPorCurso[g.id] ?? [],
    fechasDePeriodo: (g, p) => calendarMap[g.id]?.[p.id] ?? [],
    clasesDe,
    marcas,
    notas,
    ausencias,
    diasSinClases: config.diasSinClases,
    claveDe: claveEstudiante,
    // Mientras llegan los PDC, «no tiene ningún PDC» sería mentira un segundo.
    usarPDC: usarPDC && pdcsListos && !cargandoPdcs,
    mesesSinConfirmar,
    ahora,
  });
  // Los pendientes para Inicio (hooks/usePendientesParaInicio.js).
  usePendientesParaInicio({
    userId,
    activo: (guardarEnEquipo || enMiCuenta) && !esEjemplo,
    avisos,
    grupos: selectedGroups,
    fecha: aISO(ahora),
  });
  // Un día sin clases vale para todos los cursos que tenían clase ese día; un
  // sábado de un paro de varios días no se guarda, porque no había clase.
  function guardarSinClases({ fechas, datos }) {
    const deClase = fechas.filter((f) => selectedGroups.some((g) => (fechasPorCurso[g.id] ?? []).includes(f)));
    if (!deClase.length) {
      toast(fechas.length > 1 ? "En esos días no tenías clases según tu calendario." : "Ese día no tenías clases según tu calendario.", "info");
      return;
    }
    setConfig((c) => ({ ...c, diasSinClases: deClase.reduce((d, f) => ponerDiaSinClases(d, f, datos), c.diasSinClases ?? {}) }));
    // Una F puesta antes de saber que no hubo clases bajaría el Ser.
    setMarcas((m) => deClase.reduce(sinListaEseDia, m));
    setSinClasesDe(null);
    toast(
      deClase.length === 1
        ? `Listo: el ${deClase[0].slice(8, 10)}/${deClase[0].slice(5, 7)} quedó sin clases (${textoSinClases(datos)}).`
        : `Listo: ${deClase.length} días quedaron sin clases (${textoSinClases(datos)}).`,
      "exito",
    );
  }
  function quitarSinClases(fecha) {
    setConfig((c) => ({ ...c, diasSinClases: quitarDiaSinClases(c.diasSinClases, fecha) }));
    toast(`El ${fecha.slice(8, 10)}/${fecha.slice(5, 7)} vuelve a ser día de clases: ya puedes pasar lista.`, "info");
  }

  function alAviso(aviso) {
    const group = selectedGroups.find((g) => g.id === aviso.cursoId);
    if (aviso.tipo === "pdc" && group) {
      const period = periodosCuaderno.find((p) => p.id === aviso.periodoId);
      if (period) crearElQueFalta(group, period, aviso.num);
    } else if (aviso.tipo === "lista") {
      setListaDesde({ cursoId: aviso.cursoId, fecha: aviso.fecha, vista: "asistencia" });
      setListaAbierta(true);
    } else if (aviso.tipo === "tareas") {
      setAusenciasAbierto(aviso.cursoId);
    } else if (aviso.tipo === "calendario") {
      setZona("preparar");
      irAlPaso(2);
    } else if (aviso.tipo === "confirmar") {
      setCierreAbierto(true);
    }
  }
  // Desde Inicio, un pendiente llega con su aviso: se hace lo mismo que su
  // botón aquí (alAviso), una sola vez, y se olvida para que no vuelva al recargar.
  const avisoDesdeInicio = ubicacion.state?.aviso ?? null;
  const avisoHecho = useRef(false);
  useEffect(() => {
    if (!avisoDesdeInicio || avisoHecho.current || !selectedGroups.length) return;
    avisoHecho.current = true;
    alAviso(avisoDesdeInicio);
    navigate("/cuaderno", { replace: true, state: null });
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [avisoDesdeInicio, selectedGroups.length]);
  // «Pasar lo que anoté a mano»: ahora son tarjetas del tablero (components/PanelCuaderno.jsx).
  // Desde una herramienta que todavía no tiene con qué trabajar (sin PDC, sin
  // días de clase): al paso de «Preparar» que le falta, ya abierto.
  function irAPreparar(paso) {
    setZona("preparar");
    setPasoAbierto(paso);
    // Al paso mismo, no al principio: en el celular los pasos de arriba lo
    // dejaban fuera de la pantalla.
    setTimeout(() => document.getElementById(`paso-cuaderno-${paso}`)?.scrollIntoView({ behavior: "smooth", block: "start" }), 50);
  }
  function alCargarAMano(tipo) {
    if (tipo === "asistencia" || tipo === "notas") {
      setListaDesde({ vista: tipo === "notas" ? "evaluar" : "asistencia" });
      setListaAbierta(true);
    } else if (tipo === "trabajo") setTrabajosAbierto(true);
    else if (tipo === "papel") setPapelAbierto("asistencia");
    else if (tipo === "auto") setPapelAbierto("auto");
  }
  // Las notas del trimestre para verlas en el cuaderno (lib/notasDelTrimestre.js):
  // la misma cuenta que el registro que se descarga.
  function calcularNotas(curso, periodo) {
    const fechas = calendarMap[curso.id]?.[periodo.id] ?? [];
    const plan = planesParaPasarLista?.[curso.id]?.[periodo.id] ?? null;
    const clases = plan && fechas.length
      ? clasesDelPeriodo({ plan, fechas, curso, area: config.area, notasCurso: notas?.[curso.id], metas: metas?.[curso.id], trabajos: trabajos?.[curso.id], proyectos })
      : [];
    return notasDelTrimestre({
      curso,
      clases,
      fechas,
      notasCurso: notas?.[curso.id],
      marcasCurso: marcas?.[curso.id],
      manual: casillas?.[curso.id]?.[periodo.id],
      confirmado: (clase) => Boolean(clase.num && cierres?.[curso.id]?.[idDelMes(periodo.id, clase.num)]),
      claveDe: claveEstudiante,
    });
  }
  // El registro de autoevaluación del curso, solo (05-10-2026: «debe ser imprimible»).
  // Un curso o los paralelos de un grado (05-10-2026): un solo PDF.
  async function descargarRegistroAutoevaluacion(cursoOGrupo, periodo) {
    const lista = Array.isArray(cursoOGrupo) ? cursoOGrupo : [cursoOGrupo];
    try {
      const { crearRegistroAutoevaluacionPdf } = await pdfCuaderno();
      const doc = crearRegistroAutoevaluacionPdf({
        config: configParaExportar,
        cursos: lista,
        periodo,
        casillasDe: (c) => casillas?.[c.id]?.[periodo.id],
        hoja: config.hoja,
        identidad: await obtenerIdentidad(),
      });
      descargarPdf(doc, nombreCuaderno(`registro-autoevaluacion-${periodo.id}`, { config, grupos: lista }));
      track("autoevaluacion_registro", { estudiantes: lista.reduce((t, c) => t + c.students.length, 0), paralelos: lista.length });
    } catch (e) {
      if (siEsVersionVieja(e, { avisar: (m) => toast(m, "info") })) return;
      toast(`No se pudo crear el registro: ${traducirError(e)}`, "error");
    }
  }
  async function descargarFichasAutoevaluacion(cursoOGrupo, periodo) {
    const lista = Array.isArray(cursoOGrupo) ? cursoOGrupo : [cursoOGrupo];
    try {
      const { crearFichasAutoevaluacionPdf } = await pdfFichasAutoevaluacion();
      const doc = crearFichasAutoevaluacionPdf({ config: configParaExportar, cursos: lista, periodo });
      descargarPdf(doc, nombreCuaderno(`autoevaluacion-${periodo.id}`, { config, grupos: lista }));
      track("autoevaluacion_fichas", { estudiantes: lista.reduce((t, c) => t + c.students.length, 0), paralelos: lista.length });
    } catch (e) {
      if (siEsVersionVieja(e, { avisar: (m) => toast(m, "info") })) return;
      toast(`No se pudieron crear las fichas: ${traducirError(e)}`, "error");
    }
  }
  const conPuntaje = selectedGroups.some((g) => !evaluacionCualitativa(g));
  const periodoDeNotas = periodosCuaderno.find((p) => p.id === periodoEnCurso)?.id ?? periodosCuaderno[0]?.id;

  // El tablero del «Día a día» (components/PanelCuaderno.jsx, 14-10-2026): las
  // mismas herramientas de antes, juntas y con lo que tienen pendiente.
  const estudiantesDelCuaderno = selectedGroups.reduce((t, g) => t + (g.students?.length ?? 0), 0);
  const trabajosCargados = Object.values(trabajos ?? {}).reduce((t, x) => t + (x?.length ?? 0), 0);
  // Las pruebas cuentan una vez aunque la tomen varios paralelos.
  const pruebasCargadas = new Set(
    Object.values(trabajos ?? {}).flatMap((lista) => (lista ?? []).filter((t) => t.prueba).map((t) => t.prueba.grupo ?? t.id)),
  ).size;
  const esEdFisica = /educaci[oó]n f[ií]sica|deport/i.test(config.area ?? "");
  const hayProyecto = Object.keys(proyectos ?? {}).length > 0;
  const resumenDelPanel = [
    {
      etiqueta: selectedGroups.length === 1 ? `estudiantes · ${selectedGroups[0].label}` : `estudiantes en ${selectedGroups.length} cursos`,
      valor: estudiantesDelCuaderno,
      onClick: () => alCargarAMano("asistencia"),
    },
    { etiqueta: "clases hoy", valor: itemsHoy.length, onClick: itemsHoy.length ? () => abrirListaDesdeHoy(itemsHoy[0], "asistencia") : undefined },
    { etiqueta: "con necesidades (NEE)", valor: totalNee, onClick: () => setNeeAbierto(data?.groups?.[0]?.id ?? "") },
    {
      etiqueta: "documentos por actualizar",
      valor: documentosViejos.length,
      alerta: documentosViejos.length > 0,
      onClick: documentosViejos.length ? () => window.scrollTo({ top: 0, behavior: "smooth" }) : undefined,
    },
  ];
  // «¿Quién necesita ayuda?» (lib/quienNecesitaAyuda.js, 06-11-2026): faltas
  // seguidas, tareas NP y PDC bajo 51 del trimestre en curso, en una lista.
  const periodoAyuda = periodosCuaderno.find((p) => p.id === periodoDeNotas) ?? null;
  function ayudaDelCurso(curso) {
    if (!periodoAyuda) return [];
    return quienNecesitaAyuda({
      curso,
      fechas: calendarMap[curso.id]?.[periodoAyuda.id] ?? [],
      hoy: aISO(new Date()),
      marcasCurso: marcas?.[curso.id],
      diasSinClases: config.diasSinClases,
      notasCurso: notas?.[curso.id],
      trabajosCurso: trabajos?.[curso.id] ?? [],
      filasNotas: evaluacionCualitativa(curso) ? [] : calcularNotas(curso, periodoAyuda).filas,
      atendidos: config.ayudaAtendida?.[curso.id],
      claveDe: claveEstudiante,
    });
  }
  // eslint-disable-next-line react-hooks/exhaustive-deps
  const urgentesAyuda = useMemo(() => selectedGroups.reduce((t, g) => t + urgentesSinAtender(ayudaDelCurso(g)), 0), [selectedGroups, periodoAyuda, calendarMap, marcas, notas, trabajos, config.diasSinClases, config.ayudaAtendida, config.area, planesParaPasarLista, casillas, cierres, metas, proyectos]);
  function marcarAtendido(cursoId, clave, si) {
    setConfig((c) => {
      const delCurso = { ...(c.ayudaAtendida?.[cursoId] ?? {}) };
      if (si) delCurso[clave] = aISO(new Date());
      else delete delCurso[clave];
      return { ...c, ayudaAtendida: { ...(c.ayudaAtendida ?? {}), [cursoId]: delCurso } };
    });
  }
  // Observaciones del Ser (lib/observacionesSer.js, 06-11-2026): lo anotado con
  // 👁 en Pasar lista, por estudiante, y la Participación que sugiere.
  const periodoObs = periodosCuaderno.find((p) => p.id === periodoDeNotas) ?? null;
  const totalObservaciones = Object.values(config.observacionesSer ?? {}).reduce(
    (t, delCurso) => t + Object.values(delCurso ?? {}).reduce((u, l) => u + (l?.length ?? 0), 0),
    0,
  );
  function setObservaciones(cambio) {
    setConfig((c) => ({ ...c, observacionesSer: typeof cambio === "function" ? cambio(c.observacionesSer ?? {}) : cambio }));
  }
  function resumenObsDelCurso(curso) {
    const fechas = [...(calendarMap[curso.id]?.[periodoObs?.id] ?? [])].sort();
    // Con las de las clases extra: «⭐ Vino a la clase extra» suma (lib/clasesExtra.js).
    // El rango es el del trimestre: una clase extra de sábado puede caer después
    // de la última clase del horario.
    const rango = rangos[periodoObs?.id] ?? {};
    return resumenObservaciones({
      curso,
      obs: unirObservaciones(config.observacionesSer, observacionesDeClasesExtra(config.clasesExtra)),
      desde: rango.inicio || fechas[0],
      hasta: rango.fin || fechas.at(-1),
      manual: casillas?.[curso.id]?.[periodoObs?.id],
      claveDe: claveEstudiante,
    });
  }
  function ponerSugeridas(curso, filas) {
    if (!periodoObs) return;
    if (evaluacionCualitativa(curso)) {
      toast("En este nivel la evaluación es cualitativa: no hay Participación con número.", "info");
      return;
    }
    const r = ponerParticipacionSugerida(casillas, { cursoId: curso.id, periodoId: periodoObs.id, filas });
    setCasillas(r.casillas);
    toast(`Participación puesta a ${r.puestas} ${r.puestas === 1 ? "estudiante" : "estudiantes"}. Ya cuenta en el Ser.`, "exito");
  }
  function setClasesExtra(cambio) {
    setConfig((c) => ({ ...c, clasesExtra: typeof cambio === "function" ? cambio(c.clasesExtra ?? {}) : cambio }));
  }
  // Hoy: la clase extra de hoy y las de los últimos 7 días sin «¿Cómo fue?».
  const hoyISO = aISO(ahora);
  const haceUnaSemana = aISO(new Date(ahora.getTime() - 7 * 864e5));
  const clasesExtraParaHoy = Object.values(config.clasesExtra ?? {})
    .filter((c) => c.fecha === hoyISO || (c.fecha >= haceUnaSemana && c.fecha < hoyISO && faltaComoFue(c, hoyISO)))
    .sort((a, b) => a.fecha.localeCompare(b.fecha) || String(a.desde).localeCompare(String(b.desde)));
  // Arriba, tres botones grandes: lo de cada clase (Pasar lista · Tareas y
  // fotos · Evaluar). Debajo hasta seis tarjetas y «Más herramientas»
  // (components/PanelCuaderno.jsx, 25-12-2026).
  const herramientasDelPanel = [
    { id: "lista", grupo: "clase", icono: "📋", tono: "primary", principal: true, titulo: "Pasar lista", que: "Asistencia de un día: A · F · L · R, y «Los demás asistieron».", claves: "asistencia faltas atrasos licencia", onClick: () => alCargarAMano("asistencia") },
    { id: "trabajo", corto: "Quién entregó y su foto", grupo: "clase", icono: "📷", tono: "accent", principal: true, grande: "Tareas y fotos", titulo: "Tareas y fotos", que: "Tarea con fecha, exposición o maqueta: quién entregó y la foto de cada trabajo, en la misma lista.", claves: "exposicion maqueta tarea tareas trabajo presentacion foto fotos entrega", contador: trabajosCargados, onClick: () => setTrabajosAbierto(true) },
    { id: "evaluar", grupo: "clase", icono: "✍️", tono: "primary", principal: true, grande: "Evaluar", titulo: "Evaluar la clase", que: "Lo que evaluaste ese día: «Todos cumplieron» y después sólo los que no.", claves: "notas calificar evaluacion", onClick: () => alCargarAMano("notas") },
    { id: "evaluaciones", corto: "Pruebas por trimestre", grupo: "notas", icono: "📝", tono: "primary", titulo: "Evaluaciones", que: "Todas tus pruebas por trimestre y curso, una prueba para varios paralelos, e imprimir por curso, por grado o todo junto.", claves: "evaluacion evaluaciones prueba pruebas examen examenes burbujas imprimir trimestre paralelo", contador: pruebasCargadas, onClick: () => setEvaluacionesAbierto(true) },
    { id: "sin-clases", corto: "Reunión o paro: queda «SC»", grupo: "clase", icono: "📅", tono: "slate", titulo: "Día sin clases", que: "Reunión, paro, asueto: hoy o un día que ya pasó, con su motivo. Queda «SC» y no es falta.", claves: "reunion paro feriado asueto suspension sin clases sc", contador: Object.keys(config.diasSinClases ?? {}).length, onClick: () => setSinClasesDe(aISO(new Date())) },
    { id: "clase-extra", corto: "Sábado, reunión, limpieza…", grupo: "clase", icono: "⭐", tono: "accent", titulo: "Clase o actividad extra", que: "Fuera de tu horario (sábado, demostración final, reunión, limpieza, trabajo comunal): su lista, que sólo suma y nunca es falta, y cómo fue.", claves: "clase extra sabado fuera de horario demostracion final ensayo reforzamiento recuperacion convocatoria reunion limpieza trabajo comunal minga actividad", contador: Object.keys(config.clasesExtra ?? {}).length, onClick: () => setClaseExtraAbierta({}) },
    { id: "permisos", corto: "Foto de cada licencia", grupo: "estudiantes", icono: "📎", tono: "slate", titulo: "Permisos (licencias)", que: "La foto del permiso de cada licencia, la copia de todas tus fotos y borrarlas al cerrar la gestión.", claves: "permiso permisos licencia justificativo foto fotos copia", contador: Object.keys(permisosFoto).length, onClick: () => setPermisosAbierto(true) },
    { id: "ayuda", corto: "Faltas, tareas NP y notas bajas", grupo: "estudiantes", icono: "🆘", tono: "danger", destacada: urgentesAyuda > 0, titulo: "Necesitan ayuda", que: "Faltas seguidas, tareas sin presentar y PDC bajo 51, en una lista con aviso a la familia.", claves: "ayuda apoyo riesgo faltas tareas np notas bajas reprobado familia whatsapp", contador: urgentesAyuda, contadorAlerta: urgentesAyuda > 0, onClick: () => setAyudaAbierta(true) },
    { id: "observaciones", corto: "Respaldo de la Participación", grupo: "notas", icono: "👁", tono: "success", destacada: totalObservaciones > 0, titulo: "Observaciones del Ser", que: "Lo que anotaste con 👁 en Pasar lista (ayudó, participó…) y la Participación que sugiere, para ponerla con un toque.", claves: "observacion observaciones ser participacion conducta actitud anecdotico registro", contador: totalObservaciones, onClick: () => setObservacionesAbierto(true) },
    { id: "porcentajes", corto: "Asistencia y entregas", grupo: "notas", icono: "📈", tono: "success", titulo: "Panel de porcentajes", que: "Asistencia, tareas entregadas y quién necesita apoyo, por curso y por mes o trimestre.", claves: "porcentaje porcentajes estadistica asistencia entregas tareas apoyo panel", onClick: () => setPorcentajesAbierto(true) },
    { id: "papel", corto: "Varias clases de golpe", grupo: "clase", icono: "📄", tono: "slate", titulo: "Mi registro de papel", que: "Asistencia de varias clases y notas por casilla, de golpe.", claves: "papel cuaderno manual casillas", onClick: () => alCargarAMano("papel") },
    { id: "proyecto", corto: "Ensayos y evaluación", grupo: "clase", icono: "🎭", tono: "accent", oculta: !esEdFisica, titulo: "Proyecto de demostración", que: hayProyecto ? Object.values(proyectos).map((p) => `${p.nombre} · ${p.fecha.split("-").reverse().slice(0, 2).join("/")}`).join(" · ") : "La demostración de fin de trimestre: ensayos, coreografía y su evaluación.", claves: "demostracion coreografia", onClick: () => setProyectoAbierto(true) },
    { id: "notas", corto: "Ser, Saber, Hacer y Auto", grupo: "notas", icono: "📊", tono: "success", destacada: conPuntaje, oculta: !conPuntaje, titulo: "Notas del trimestre", que: "Ser 10 · Saber 45 · Hacer 40 · Autoevaluación 5, con la misma cuenta del registro.", claves: "nota final promedio trimestre", onClick: () => setNotasAbierto(true) },
    { id: "auto", corto: "Los 5 puntos, un toque", grupo: "notas", icono: "🙋", tono: "success", titulo: "Autoevaluación", que: "Los 5 puntos de cada estudiante, un toque por estudiante.", claves: "autoevaluacion decidir", onClick: () => alCargarAMano("auto") },
    { id: "logros", corto: "No suma a la nota", grupo: "notas", icono: "🏅", tono: "success", oculta: !conPuntaje, titulo: "Evaluación de logros", que: "La evaluación de logros del trimestre. No suma a la nota.", claves: "logros", onClick: () => setLogrosAbierto(true) },
    { id: "cierre", corto: "Lo que falta del mes", grupo: "notas", icono: "✅", tono: "slate", oculta: !conPuntaje, titulo: "Cierre del PDC", que: "Lo que falta de cada clase del mes, su resultado y confirmar.", claves: "cerrar mes pdc confirmar pendientes", contador: mesesSinConfirmar.length, contadorAlerta: mesesSinConfirmar.length > 0, onClick: () => setCierreAbierto(true) },
    { id: "ruta", corto: "Quién necesita refuerzo", grupo: "estudiantes", icono: "🧭", tono: "accent", destacada: conRutaRefuerzo, oculta: !conRutaRefuerzo, titulo: "Ruta de refuerzo", que: "Quién no logró cada indicador, estaciones, aviso a la familia y verificación.", claves: "refuerzo fortalecimiento estaciones nivelacion familia", onClick: () => setRutaAbierta(true) },
    { id: "diagnostico", corto: "Lectura, escritura y matemática", grupo: "estudiantes", icono: "🧪", tono: "accent", destacada: conDiagnosticoInicio, oculta: !conDiagnosticoInicio, titulo: "Diagnóstico de inicio 2027", que: "La prueba del primer día por curso, con hoja de burbujas y cámara; los grupos por nivel, la nivelación para los PDC de febrero y marzo y el informe para la dirección.", claves: "diagnostico inicio 2027 nivelacion lectura escritura matematica prueba primer dia", onClick: () => setDiagnosticoAbierto(true) },
    { id: "estrategia-sec", corto: "Diagnóstico y cierre", grupo: "estudiantes", icono: "🎯", tono: "accent", destacada: conEstrategiaSecundaria, oculta: !conEstrategiaSecundaria, titulo: "Estrategia Nacional", que: "Diagnóstico y cierre por capacidad (Inicial, En proceso, Logrado), sesiones e informe de diciembre.", claves: "estrategia fortalecimiento capacidades lectura escritura oral indagacion diagnostico secundaria", onClick: () => setEstrategiaSecAbierta(true) },
    // Corregir nombres, RUDE y la lista sin volver a «Preparar» (dueño,
    // 08-11-2026: «quise modificar el nombre de algunos estudiantes y corregir
    // listas pero no pude»: sólo se llegaba desde el paso 1 de Preparar).
    { id: "estudiantes", corto: "Corregir nombres y la lista", grupo: "estudiantes", icono: "👥", tono: "primary", destacada: nombresPorRevisar > 0, titulo: "Mis estudiantes", que: nombresPorRevisar ? `${nombresPorRevisar} nombre(s) parecen mal leídos: corrígelos, agrega o quita estudiantes.` : "Corregir un nombre o el RUDE, agregar a quien falta o quitar a quien se fue.", claves: "estudiantes lista nombres nombre corregir editar cambiar agregar quitar rude nomina", contador: nombresPorRevisar, contadorAlerta: nombresPorRevisar > 0, onClick: () => setEditandoLista(selectedGroups[0]?.id ?? data?.groups?.[0]?.id ?? null) },
    { id: "ficha", corto: "Todo de un estudiante", grupo: "estudiantes", icono: "🧑‍🎓", tono: "primary", nuevoHasta: "2027-03-15", titulo: "Ficha del estudiante", que: "Su asistencia, sus tareas, sus notas por trimestre y lo del Ser, juntos: para la reunión con su familia, por WhatsApp o en PDF.", claves: "ficha estudiante alumno reunion padres familia libreta informe asistencia notas", onClick: () => setFichaAbierta(true) },
    { id: "nee", corto: "Adaptaciones del PDC", grupo: "estudiantes", icono: "🧩", tono: "primary", titulo: "Necesidades educativas", que: totalNee ? "Ver y editar a quienes tienen adaptaciones: su PDC las sugiere solo." : "Marca a quienes necesitan adaptaciones: el PDC las sugiere solo.", claves: "nee adaptaciones discapacidad inclusion", contador: totalNee, onClick: () => setNeeAbierto(data?.groups?.[0]?.id ?? "") },
    { id: "ausencias", corto: "Licencia y tarea por WhatsApp", grupo: "clase", icono: "✈️", tono: "danger", titulo: "Estudiantes que faltan", que: totalAusentes ? "Registra lo que te devuelven: va a su nota del trimestre." : "¿Alguien de viaje o enfermo? Licencia y tarea por WhatsApp.", claves: "ausente viaje hospital licencia tarea whatsapp", contador: totalAusentes, contadorAlerta: totalAusentes > 0, onClick: () => setAusenciasAbierto(selectedGroups[0]?.id ?? "") },
    { id: "importar-nee", corto: "La lista de la dirección", grupo: "estudiantes", icono: "📥", tono: "slate", titulo: "Importar lista de NEE", que: "Pega o sube la lista de la dirección: se marcan todos de una vez.", claves: "nee importar direccion", onClick: () => setImportarNeeAbierto(true) },
    { id: "imprimir-auto", corto: "Fichas en papel", grupo: "imprimir", icono: "🖨️", tono: "slate", titulo: "Imprimir autoevaluación", que: "Las fichas para que cada estudiante se autoevalúe en papel.", claves: "fichas imprimir autoevaluacion", onClick: () => setAutoImprimirAbierto(true) },
    { id: "lista-nee", grupo: "imprimir", icono: "🧾", tono: "slate", oculta: !totalNee, titulo: "Lista de NEE (PDF)", que: "Los estudiantes con necesidades y su adaptación, para la dirección.", claves: "nee pdf lista", onClick: descargarListaNee },
    { id: "informes-nee", grupo: "imprimir", icono: "📑", tono: "slate", oculta: !totalNee, titulo: "Informes de adaptación", que: "Una hoja por estudiante con NEE, del trimestre en curso.", claves: "informe nee pdf trimestre", onClick: () => descargarInformesNee() },
    { id: "cuaderno", corto: "PDF para firmar y Excel", grupo: "imprimir", icono: "📘", tono: "primary", titulo: "Descargar el cuaderno", que: "El PDF para firmar y el Excel para llenar.", claves: "pdf excel exportar descargar firmar", onClick: () => { setZona("preparar"); irAlPaso(4); } },
  ];
  const detalleNee = totalNee ? (
            <div className="rounded-xl border border-border bg-surface p-3">
              <div className="flex flex-wrap items-center justify-between gap-2">
                <div>
                  <p className="text-sm font-medium text-slate-800">🧩 Estudiantes con necesidades educativas</p>
                  <p className="text-xs text-slate-500">
                    {totalNee
                      ? `${totalNee} ${totalNee === 1 ? "estudiante marcado" : "estudiantes marcados"}. Al hacer el PDC de su curso, sus adaptaciones se sugieren solas.`
                      : "Marca a quienes necesitan adaptaciones curriculares: al hacer el PDC de su curso, se sugieren solas."}
                  </p>
                </div>
                <div className="flex flex-wrap gap-2">
                  {totalNee ? (
                    <button type="button" onClick={descargarListaNee} className={botonSecundario}>
                      Descargar lista (PDF)
                    </button>
                  ) : null}
                  {totalNee && periods.length ? (
                    <span className="flex items-center gap-1">
                      <select
                        aria-label="Trimestre del informe"
                        value={periodoInforme || periodoEnCurso || periods[0].id}
                        onChange={(event) => setPeriodoInforme(event.target.value)}
                        className="rounded-lg border border-slate-300 bg-card px-2 py-2 text-sm"
                      >
                        {periods.map((p) => (
                          <option key={p.id} value={p.id}>
                            {p.label}
                          </option>
                        ))}
                      </select>
                      <button
                        type="button"
                        onClick={() => descargarInformesNee()}
                        title="Una hoja por estudiante: necesidad, adaptaciones de sus PDC, asistencia, seguimiento y firmas"
                        className={botonSecundario}
                      >
                        Informes del trimestre (PDF)
                      </button>
                    </span>
                  ) : null}
                  <button
                    type="button"
                    onClick={() => setImportarNeeAbierto(true)}
                    title="Pega o sube la lista de la dirección: se marcan todos de una vez"
                    className={botonSecundario}
                  >
                    📋 Importar una lista
                  </button>
                  <button
                    type="button"
                    onClick={() => setNeeAbierto(data.groups[0]?.id ?? "")}
                    className="rounded-lg border border-primary/40 px-3 py-2 text-sm font-semibold text-primary hover:bg-primary/10"
                  >
                    {totalNee ? "Ver y editar" : "Marcar estudiantes"}
                  </button>
                </div>
              </div>
              {listaNee.length ? (
                <ul className="mt-2 space-y-1 text-xs">
                  {listaNee.map(({ curso, estudiantes }) => (
                    <li key={curso.id}>
                      <button type="button" onClick={() => setNeeAbierto(curso.id)} className="text-left hover:text-primary">
                        <strong>{curso.label}:</strong>{" "}
                        {estudiantes.map((e) => `${e.nombre} (${nombreNecesidad(e)})`).join(" · ")}
                      </button>
                    </li>
                  ))}
                </ul>
              ) : null}
            </div>
  ) : null;

  function calificarTrabajo(cursoId, fecha, producto) {
    setTrabajosAbierto(false);
    setListaDesde({ cursoId, fecha, vista: "evaluar", producto });
    setListaAbierta(true);
  }

  // Cambia cuando cambia algo que mueve el número de hojas (no las marcas de
  // qué imprimir, que sólo suman o restan lo ya contado, ni las notas del día).
  const configSinMarcas = JSON.stringify(Object.fromEntries(Object.entries(config).filter(([k]) => !/^(con|anexo)[A-Z]/.test(k))));
  const huellaHojas = useMemo(
    () => [configSinMarcas, data, nee, metas, trabajos, proyectos, pdcs, planes, calendarMap, selectedGroups, periodosCuaderno, usarPDC, hayPDC],
    [configSinMarcas, data, nee, metas, trabajos, proyectos, pdcs, planes, calendarMap, selectedGroups, periodosCuaderno, usarPDC, hayPDC],
  );

  // El mismo cuadro sirve en la tarjeta de bienvenida (sin lista) y en el paso 1:
  // con la lista vacía el paso 1 no se muestra, para no pedir la lista dos veces.
  const formularioPegar = (textoBoton, { siguiente = false } = {}) => (
          <div className="space-y-3">
            <div className="grid grid-cols-2 gap-3 sm:grid-cols-4">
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
            <div className="flex flex-col gap-1.5 text-sm text-slate-700">
              <span className="flex items-center justify-between gap-2">
                <label htmlFor="lista-pegada" className="font-medium">Estudiantes (uno por línea)</label>
                <span className="flex flex-wrap justify-end gap-2">
                  <LeerListaDeFoto alLeer={ponerListaDeFoto} alError={setError} />
                  {puedeLeerPortapapeles ? (
                    <button
                      type="button"
                      onClick={pegarDelPortapapeles}
                      className="rounded-lg border border-primary/40 bg-primary/5 px-3 py-1 text-xs font-semibold text-primary hover:border-primary"
                    >
                      📋 Pegar lo que copié
                    </button>
                  ) : null}
                </span>
              </span>
              {avisoFoto ? (
                <p role="status" className="rounded-lg border border-accent/50 bg-accent/10 px-3 py-2 text-xs text-slate-700">
                  {avisoFoto}
                </p>
              ) : null}
              <textarea
                id="lista-pegada"
                rows={8}
                value={pegado.texto}
                onChange={(event) => setPegado((p) => ({ ...p, texto: event.target.value }))}
                placeholder={"Mamani Quispe Juan Carlos\nChoque Flores Ana María\n…\n\nPuedes pegar las columnas de un Excel: el N°, el RUDE y el carnet se reconocen solos."}
                className="resize-y rounded-lg border border-slate-300 bg-card px-3 py-2 text-slate-900 outline-none focus:border-primary focus:ring-2 focus:ring-primary/20"
              />
            </div>
            <button
              type="button"
              onClick={() => agregarListaPegada({ siguiente })}
              disabled={!pegado.texto.trim()}
              className="rounded-lg bg-primary px-4 py-2 text-sm font-semibold text-white hover:bg-primary/90 disabled:opacity-50"
            >
              {textoBoton}
            </button>
          </div>
  );

  return (
    // Estilo del búho (30-12-2026): fondo y cabecera del búho; los colores de
    // las herramientas salen del puente de index.css (.chat-buho). Sin w-full:
    // con -mx-4 el 100 % corría todo 16 px a la izquierda y dejaba 32 px vacíos
    // a la derecha en el celular (revisión del 30-12-2026).
    <EstiloBuho.Provider value={true}>
    <div className="chat-buho cuaderno-buho -mx-4 -mt-6 flex min-h-[calc(100vh-3rem)] flex-col gap-5 px-4 pb-8 pt-4 text-slate-900 md:mx-0 md:mt-0 md:w-auto md:rounded-3xl md:px-6">
      <CabeceraAzul
        buho
        sinFlotante={!!data?.groups?.length}
        titulo="Mi Cuaderno"
        subtitulo="Pasa lista, evalúa y lleva tus notas al día."
      >
        {/* Plegado: en el celular eran cinco líneas antes de llegar a lo de hoy. */}
        <details className="buho-suave mt-2 text-xs leading-5">
          <summary className="cursor-pointer font-semibold">🔒 ¿Dónde se guardan mis datos?</summary>
          <p className="mt-1">
            Tus datos se procesan <strong>en tu navegador</strong> y sólo se guardan si tú lo
            activas: en este equipo o en tu cuenta, para abrir tu cuaderno también desde el celular.
            Sólo tú los ves.
          </p>
        </details>
      </CabeceraAzul>

      {/* Sin lista todavía: un solo camino, pegar la lista aquí mismo. Flota sobre
          la cabecera porque es lo primero que se ve en el celular: de 24 que
          abrieron el cuaderno, 20 se fueron sin cargar una lista. Antes esta
          tarjeta mandaba al paso 1, que volvía a preguntar cómo cargarla (y abría
          en «Subir archivo»): la lista se pedía dos veces. El archivo del SIE y el
          ejemplo quedan como enlaces chicos debajo. */}
      {!data?.groups?.length && (
        <div className="tarjeta-buho relative flex flex-col gap-3 p-4">
          <p className="text-sm text-slate-600">
            {desdePdc ? (
              <>
                <strong>Tu PDC ya está listo.</strong> Pega los nombres de tus estudiantes
                {pegado.grado ? ` de ${pegado.grado}° ${pegado.paralelo}`.trimEnd() : ""} y empieza a pasar lista.
              </>
            ) : (
              <>
                <strong>Empieza con tu lista.</strong> Cópiala de WhatsApp, Excel o Word y pégala aquí.
                Después marcas tus días y pasas lista; el PDC puede esperar.
              </>
            )}
          </p>
          {formularioPegar("Agregar y seguir →", { siguiente: true })}
          {error ? (
            <div role="alert" className="rounded-lg border border-danger/40 bg-danger/5 px-3 py-2 text-sm font-medium text-danger">
              {error}
            </div>
          ) : null}
          <div className="flex flex-wrap items-center gap-x-4 gap-y-2 border-t border-border pt-3 text-sm">
            <label className="cursor-pointer font-semibold text-primary underline-offset-2 hover:underline">
              {busy ? "Procesando archivo..." : "📄 Tengo el archivo del SIE o Excel"}
              <input
                type="file"
                accept=".pdf,.md,.markdown,.xlsx,.xls,.csv,.ods,application/pdf,text/markdown,text/plain,text/csv,application/vnd.openxmlformats-officedocument.spreadsheetml.sheet,application/vnd.ms-excel"
                disabled={busy}
                onChange={(event) => {
                  // Con la lista leída, el paso 1 muestra lo detectado y los avisos.
                  setModoLista("pdf");
                  handleFile(event.target.files?.[0]);
                }}
                className="sr-only"
              />
            </label>
            <button type="button" onClick={probarEjemplo} className="font-semibold text-slate-600 underline-offset-2 hover:text-primary hover:underline">
              Ver un ejemplo
            </button>
          </div>
        </div>
      )}

      {esEjemplo && (
        <div className="flex items-start gap-2">
        <Buho tamano={40} className="mt-1" />
        <div className="flex min-w-0 flex-1 flex-wrap items-center justify-between gap-3 rounded-xl border border-accent/50 bg-accent/10 p-3 text-sm text-slate-700">
          <p className="min-w-0 flex-1">
            <strong>Estás probando con un curso de ejemplo</strong>
            <span className="hidden sm:inline">
              {" "}(nombres inventados). Pasa lista, evalúa y descarga para ver cómo queda: no se guarda
              en tu cuenta ni cobra créditos.
            </span>
            <span className="block text-xs text-slate-500 sm:hidden">No se guarda ni cobra créditos.</span>
          </p>
          <button
            type="button"
            onClick={dejarEjemplo}
            className="shrink-0 rounded-lg bg-primary px-3 py-2 text-sm font-semibold text-white hover:bg-primary-dark"
          >
            Usar mi lista
          </button>
        </div>
        </div>
      )}

      {data?.groups?.length && !esEjemplo ? (
        <EstadoGuardado estado={estadoGuardado} onReintentar={() => setReintento((n) => n + 1)} />
      ) : null}

      {/* Recién empezada una gestión, sin lista todavía, también: ahí está «📂 Abrir una copia». */}
      {data || Object.keys(unidades.otras).length || config.gestionEmpezadaEl ? (
        <SelectorUnidad
          nombre={nombreUnidad({ config, data })}
          otras={Object.entries(unidades.otras).map(([id, u]) => ({ id, nombre: u.nombre, gestion: u.estado?.config?.gestion ?? "" }))}
          gestion={config.gestion}
          onAbrirCopia={abrirCopia}
          onCambiar={cambiarUnidad}
          onAgregar={nuevaUnidad}
          onQuitar={quitarUnidad}
          onRenombrar={(nombre) => updateConfig("institucion", nombre)}
        />
      ) : null}

      {/* «Preparar» se usa al empezar el trimestre, no cada día: va como botón al
          pie del día a día, y desde ahí se vuelve con este botón (14-10-2026). */}
      {data && zona === "preparar" && selectedGroups.length ? (
        <button
          type="button"
          onClick={() => setZona("dia")}
          className="flex items-center gap-2 self-start rounded-xl border border-border bg-card px-3 py-2 text-sm font-semibold text-primary hover:border-primary"
        >
          ← Volver a mi día a día
        </button>
      ) : null}

      {data && zona === "dia" ? (
        selectedGroups.length ? (
          <>
            {!esEjemplo &&
            !hayGestionMasNueva(config.gestion, unidades) &&
            mostrarAvisoNuevaGestion({
              gestion: config.gestion,
              rangos,
              hoy: aISO(ahora),
              conLista: Boolean(data?.groups?.length),
              pospuestoEl: config.nuevaGestionPospuesta,
            }) ? (
              <AvisoNuevaGestion
                gestion={config.gestion}
                siguiente={siguienteGestion(config.gestion)}
                onAbrir={() => setNuevaGestionAbierta(true)}
                onPosponer={posponerNuevaGestion}
              />
            ) : null}
            <DocumentosPorActualizar
              documentos={documentosViejos}
              onDescargar={volverADescargar}
              onOlvidar={(d) => setDescargas((x) => olvidarDescarga(x, d.clave))}
            />
            <ClaseExtraHoy
              clases={clasesExtraParaHoy}
              cursos={selectedGroups}
              claveDe={claveEstudiante}
              hoy={hoyISO}
              onPasarLista={(c) => setClaseExtraAbierta({ vista: "asistencia", id: c.id })}
              onComoFue={(c) => setClaseExtraAbierta({ vista: "como-fue", id: c.id })}
            />
            {itemsHoy.length || proxima ? (
              <HoyEnClase
                items={itemsHoy}
                proxima={proxima}
                avanceDe={avanceDe}
                sinClasesHoy={config.diasSinClases?.[aISO(ahora)] ?? null}
                onSinClases={() => setSinClasesDe(aISO(ahora))}
                onHuboClases={() => quitarSinClases(aISO(ahora))}
                onPasarLista={abrirListaDesdeHoy}
                onTareas={({ curso }) => setTrabajosAbierto({ cursoId: curso.id })}
                tareaDe={({ curso }) => {
                  const deHoy = (trabajos?.[curso.id] ?? []).filter((t) => t.fecha === aISO(ahora));
                  if (!deHoy.length) return null;
                  return deHoy
                    .map((t) => `Tarea de hoy: «${t.titulo}» · ${fotosPorTrabajo[t.id] ?? 0} de ${curso.students?.length ?? 0} con foto`)
                    .join(" · ");
                }}
                onDescargar={descargarDelDia}
                ocupado={cobrando}
                conNeeDe={(curso) =>
                  (curso.students ?? []).flatMap((s) => {
                    const n = nee?.[curso.id]?.[claveEstudiante(s, curso)];
                    return n?.tipo ? [{ nombre: s.name, necesidad: nombreNecesidad(n) }] : [];
                  })
                }
              />
            ) : null}

            <AvisosCuaderno avisos={avisos} onAccion={alAviso} />

            <PanelCuaderno
              resumen={resumenDelPanel}
              herramientas={herramientasDelPanel}
              detalles={{ estudiantes: detalleNee }}
            />

            <button
              type="button"
              onClick={() => setZona("preparar")}
              className="flex w-full items-center gap-3 rounded-2xl border border-dashed border-slate-300 bg-card px-4 py-3 text-left hover:border-primary"
            >
              <span className="text-xl" aria-hidden="true">⚙️</span>
              <span className="min-w-0 flex-1">
                <span className="block text-sm font-semibold text-slate-800">Preparar mi cuaderno</span>
                <span className="block text-xs text-slate-500">Lista, clases, PDC y descarga del registro</span>
              </span>
              <span className="text-slate-400" aria-hidden="true">›</span>
            </button>
          </>
        ) : (
          <div className="rounded-xl border border-border bg-card p-4 text-sm text-slate-600">
            Primero carga tu lista y elige tus cursos en «Preparar y exportar».{" "}
            <button type="button" onClick={() => setZona("preparar")} className="font-semibold text-primary underline">
              Ir a preparar
            </button>
          </div>
        )
      ) : null}

      {!data || zona === "preparar" ? (
        <>

      {data?.groups?.length ? (
      <PasoCuaderno
        {...pasos[0]}
        abierto={pasoActivo === 1}
        onAbrir={() => verPaso(1)}
      >
        <div className="mb-4 grid grid-cols-2 gap-2" role="group" aria-label="Cómo cargar la lista">
          {[
            ["pdf", "📄 Subir archivo (SIE o Excel)"],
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
            <span className="font-medium">{busy ? "Procesando archivo..." : "Seleccionar la nómina del SIE o tu Excel"}</span>
            <span className="text-xs text-slate-500">
              PDF «Estudiantes inscritos» del SIE, o tu lista en Excel (.xlsx) o CSV. Los cursos y los nombres se reconocen solos.
            </span>
            <input
              type="file"
              accept=".pdf,.md,.markdown,.xlsx,.xls,.csv,.ods,application/pdf,text/markdown,text/plain,text/csv,application/vnd.openxmlformats-officedocument.spreadsheetml.sheet,application/vnd.ms-excel"
              disabled={busy}
              onChange={(event) => handleFile(event.target.files?.[0])}
              className="sr-only"
            />
          </label>
        ) : null}
        {modoLista === "pdf" ? null : formularioPegar("Agregar este curso")}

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
                <div key={group.id} className={`rounded-lg border p-3 ${group.porConfirmar ? "border-amber-300 bg-amber-50" : "border-slate-200"}`}>
                  <label className="flex cursor-pointer items-start gap-3 hover:text-primary">
                    <input type="checkbox" checked={selectedGroupIds.includes(group.id)} onChange={() => toggleGroup(group.id)} className="mt-1 h-4 w-4 accent-primary" />
                    <span className="min-w-0">
                      <span className="block font-medium">{group.label}</span>
                      <span className="text-xs text-slate-500">{group.students.length} estudiante(s) · Turno {group.shift}</span>
                    </span>
                  </label>
                  {(() => {
                    const porRevisar = dudasDelCurso(group).filter((d) => d.length).length;
                    return (
                      <button
                        type="button"
                        onClick={() => setEditandoLista(group.id)}
                        className={`mt-2 w-full rounded-md border px-2 py-1.5 text-xs font-medium ${
                          porRevisar ? "border-amber-400 bg-amber-100 text-amber-900" : "border-slate-300 text-slate-700 hover:border-primary hover:text-primary"
                        }`}
                      >
                        {porRevisar ? `Revisar ${porRevisar} nombre(s) · ver y corregir estudiantes` : "Ver, corregir o agregar estudiantes"}
                      </button>
                    );
                  })()}
                  {group.porConfirmar ? (
                    <div className="mt-2 grid grid-cols-3 gap-2">
                      <select
                        aria-label={`Nivel de ${group.label}`}
                        value={group.level}
                        onChange={(event) => corregirCurso(group.id, { level: event.target.value })}
                        className="rounded-md border border-amber-300 bg-card px-2 py-1 text-xs"
                      >
                        <option value="Nivel por confirmar">Nivel…</option>
                        {["Inicial", "Primaria", "Secundaria"].map((n) => (
                          <option key={n} value={n}>{n}</option>
                        ))}
                      </select>
                      <input
                        aria-label={`Grado de ${group.label}`}
                        placeholder="Grado"
                        inputMode="numeric"
                        defaultValue={group.grade === "PENDIENTE" ? "" : group.grade}
                        onBlur={(event) => corregirCurso(group.id, { grade: event.target.value })}
                        className="rounded-md border border-amber-300 bg-card px-2 py-1 text-xs"
                      />
                      <input
                        aria-label={`Paralelo de ${group.label}`}
                        placeholder="Paralelo"
                        defaultValue={group.parallel === "PENDIENTE" ? "" : group.parallel}
                        onBlur={(event) => corregirCurso(group.id, { parallel: event.target.value })}
                        className="rounded-md border border-amber-300 bg-card px-2 py-1 text-xs"
                      />
                    </div>
                  ) : null}
                </div>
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
              <label className="flex cursor-pointer items-start gap-3 text-sm text-slate-700">
                <input
                  type="checkbox"
                  checked={enMiCuenta}
                  onChange={(event) => cambiarEnMiCuenta(event.target.checked)}
                  disabled={sincronizando || !userId}
                  className="mt-0.5 h-4 w-4 accent-primary"
                />
                <span>
                  <span className="font-medium">Mi cuaderno va con mi cuenta</span>
                  <span className="mt-0.5 block text-xs text-slate-500">
                    {enMiCuenta
                      ? "Encendido: tu lista, tu horario y tus asistencias aparecen solas al entrar desde el celular o la computadora."
                      : "Apagado: el cuaderno vive sólo en este equipo y no lo verás en otro aparato."}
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
        <button
          type="button"
          onClick={() => irAlPaso(2)}
          className="mt-4 w-full rounded-2xl bg-primary px-5 py-3 text-sm font-semibold text-white hover:bg-primary-dark sm:w-auto"
        >
          Continuar: mis clases →
        </button>
      </PasoCuaderno>
      ) : null}

      {!data && respaldoNube?.resumen?.cursos ? (
        <div className="rounded-xl border border-primary/30 bg-primary/5 p-4">
          <p className="text-sm font-semibold text-slate-800">Tienes un cuaderno guardado en tu cuenta</p>
          <p className="mt-1 text-xs text-slate-600">{descripcionRespaldo(respaldoNube.resumen, respaldoNube.actualizado_en)}</p>
          <button
            type="button"
            onClick={traerDeMiCuenta}
            disabled={sincronizando}
            className="mt-3 rounded-lg bg-primary px-3 py-2 text-sm font-semibold text-white hover:bg-primary/90 disabled:opacity-60"
          >
            {sincronizando ? "Trayendo…" : "Traerlo a este equipo"}
          </button>
        </div>
      ) : null}

      {data ? (
        <>
          <PasoCuaderno {...pasos[1]} abierto={pasoActivo === 2} onAbrir={() => verPaso(2)}>
            {periods.length > 1 ? (
              <div className="mb-5">
                <p className="text-sm font-medium text-slate-700">
                  ¿Qué {config.sistema === "epja" ? "semestres" : "trimestres"} lleva tu cuaderno?
                </p>
                <p className="mb-2 text-xs text-slate-500">
                  Si empezaste a trabajar a mitad de año, deja sólo los que te tocan. Marcamos el que está en curso.
                </p>
                <div className="flex flex-wrap gap-2">
                  {periods.map((period) => {
                    const activo = periodosCuaderno.some((p) => p.id === period.id);
                    return (
                      <button
                        key={period.id}
                        type="button"
                        aria-pressed={activo}
                        onClick={() => alternarTrimestre(period.id)}
                        className={chip(activo)}
                      >
                        {period.label}
                        {period.id === periodoEnCurso ? " · en curso" : ""}
                      </button>
                    );
                  })}
                  <button
                    type="button"
                    aria-pressed={periodosCuaderno.length === periods.length}
                    onClick={() => updateConfig("trimestres", periods.map((period) => period.id))}
                    className={chip(periodosCuaderno.length === periods.length)}
                  >
                    Todo el año
                  </button>
                </div>
              </div>
            ) : null}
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

                <details className="rounded-lg border border-slate-200 p-3">
                  <summary className="cursor-pointer text-sm font-medium text-slate-700">
                    Mi horario <span className="font-normal text-slate-400">· opcional</span>
                  </summary>
                  <p className="mb-2 mt-2 text-xs text-slate-500">
                    La hora de cada clase. El cuaderno la imprime como hoja de horario, que la {NORMA.rm} (Art. 6)
                    pide junto a la filiación y la asistencia, y con ella revisa tu carga horaria. Puedes dejarlo en
                    blanco: el cuaderno funciona igual con los días.
                  </p>
                  <div className="space-y-2">
                    {selectedGroups.map((group) => {
                      const bloques = bloquesDeCurso({
                        dias: diasPorCurso[group.id] ?? [],
                        horas: horasPorCurso[group.id] ?? {},
                        turno: group.shift,
                      });
                      const periodos = periodosSemana(bloques);
                      const aviso = avisoCarga({ periodos, oficial: cargaOficial(group) });
                      if (!bloques.length) return null;
                      return (
                        <div key={group.id} className="rounded-lg border border-slate-200 p-3">
                          <div className="mb-2 flex flex-wrap items-center justify-between gap-2">
                            <p className="text-sm font-medium">{group.label}</p>
                            <p className={`text-xs ${aviso ? "text-amber-700" : "text-slate-500"}`}>
                              {periodos ? `${periodos} periodos por semana` : "Sin horas escritas"}
                              {aviso
                                ? ` · la carga oficial del área es ${aviso.oficial}: ${aviso.faltan ? "faltan" : "sobran"} ${Math.abs(aviso.diferencia)}`
                                : ""}
                            </p>
                          </div>
                          <div className="grid gap-2 sm:grid-cols-2 lg:grid-cols-3">
                            {bloques.map((bloque, i) => (
                              <div key={bloque.dia} className="flex items-end gap-1.5 rounded-lg bg-slate-50 p-2">
                                <span className="w-16 shrink-0 pb-2 text-xs font-medium text-slate-600">
                                  {nombreDia(bloque.dia)}
                                </span>
                                <Field
                                  label="Desde"
                                  type="time"
                                  value={horasPorCurso[group.id]?.[bloque.dia]?.inicio ?? ""}
                                  onChange={(value) => cambiarHora(group.id, bloque.dia, "inicio", value)}
                                />
                                <Field
                                  label="Hasta"
                                  type="time"
                                  value={horasPorCurso[group.id]?.[bloque.dia]?.fin ?? ""}
                                  onChange={(value) => cambiarHora(group.id, bloque.dia, "fin", value)}
                                />
                                {i === 0 && bloques.length > 1 ? (
                                  <button
                                    type="button"
                                    onClick={() => copiarHoraATodos(group.id, bloque.dia)}
                                    title="Usar esta hora en los demás días de este curso"
                                    className="shrink-0 rounded-lg border border-slate-300 px-2 py-2 text-[11px] text-slate-600 hover:border-primary hover:text-primary"
                                  >
                                    Igual
                                  </button>
                                ) : null}
                              </div>
                            ))}
                          </div>
                        </div>
                      );
                    })}
                  </div>
                </details>

                <details className="rounded-lg border border-slate-200 p-3">
                  <summary className="cursor-pointer text-sm font-medium text-slate-700">
                    Fechas de cada {config.sistema === "epja" ? "semestre" : "trimestre"}{" "}
                    <span className="font-normal text-slate-400">· ya vienen de la RM</span>
                  </summary>
                  <div className="mt-2">
                  <p className="mb-2 text-xs text-slate-500">
                    {oficiales
                      ? `Según la ${NORMA.rm}. Cámbialas si tu unidad educativa tiene otro calendario.`
                      : config.sistema === "epja"
                        ? "Pon las fechas del calendario de tu CEA."
                        : "Revisa las fechas con la resolución de calendario de esta gestión."}
                  </p>
                  <div className="grid gap-3 sm:grid-cols-3">
                    {periodosCuaderno.map((period) => {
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
                </details>

                <div className="rounded-lg border border-primary/30 bg-primary/5 p-3">
                  <div className="flex flex-wrap items-center justify-between gap-2">
                    <div>
                      <p className="text-sm font-medium text-slate-800">Pasar lista</p>
                      <p className="text-xs text-slate-500">
                        Con la cámara y el QR de la credencial, o marcando con el dedo. Lo que pases aquí sale
                        impreso en el registro y calcula la nota de asistencia del SER.
                      </p>
                    </div>
                    <button
                      type="button"
                      onClick={() => {
                        setListaDesde(null);
                        setListaAbierta(true);
                      }}
                      className="shrink-0 rounded-lg bg-primary px-3 py-2 text-sm font-semibold text-white hover:bg-primary/90"
                    >
                      Pasar lista de hoy
                    </button>
                  </div>
                  <p className="mt-2 text-xs text-slate-500">
                    {totalPasadas
                      ? `${totalPasadas} ${totalPasadas === 1 ? "clase pasada" : "clases pasadas"} en este equipo.`
                      : "Todavía no pasaste ninguna lista."}
                    {" "}Las credenciales se imprimen desde el paso 4.
                  </p>
                </div>

                <details className="rounded-lg border border-slate-200 p-3">
                  <summary className="cursor-pointer text-sm font-medium text-slate-700">
                    Días sin clase <span className="font-normal text-slate-400">· feriados y descanso</span>
                  </summary>
                  <p className="mb-2 mt-2 text-xs text-slate-500">
                    Los feriados nacionales ya están descontados; toca uno si en tu unidad sí hay clases.
                    Agrega el descanso pedagógico y los feriados de tu departamento.
                  </p>
                  {faltaDescanso ? (
                    <p className="mb-2 rounded-lg border border-amber-300 bg-amber-50 p-2 text-xs text-amber-900">
                      El segundo trimestre trae 10 días de descanso pedagógico que la resolución no fija ({NORMA.rm}, Art. 4).
                      Cuando tu distrito anuncie las fechas, agrégalas abajo para que no salgan como clases.
                    </p>
                  ) : null}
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
                  <button type="button" onClick={copyAutomaticToManual} className="mt-3 block text-xs font-medium text-primary hover:underline">
                    Prefiero escribir las fechas una por una
                  </button>
                </details>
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
                      {periodosCuaderno.map((period) => {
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
            <button
              type="button"
              onClick={() => irAlPaso(3)}
              className="mt-4 w-full rounded-2xl bg-primary px-5 py-3 text-sm font-semibold text-white hover:bg-primary-dark sm:w-auto"
            >
              Continuar: mis PDC →
            </button>
          </PasoCuaderno>

          <PasoCuaderno {...pasos[2]} abierto={pasoActivo === 3} onAbrir={() => verPaso(3)}>
            {!porTrimestres ? (
              <p className="text-sm text-slate-600">La conexión con los PDC es para el calendario por trimestres de Educación Regular.</p>
            ) : (
              <div className="space-y-4">
                <label className="flex cursor-pointer items-start gap-3 text-sm text-slate-700">
                  <input type="checkbox" checked={usarPDC} onChange={(event) => setUsarPDC(event.target.checked)} className="mt-0.5 h-4 w-4 accent-primary" />
                  <span>
                    <span className="font-medium">Usar mis PDC en el cuaderno</span>
                    <span className="block text-xs text-slate-500">Apagado, el cuaderno sale con columnas y filas en blanco para llenar a mano.</span>
                  </span>
                </label>

                {usarPDC ? (
                  <>
                    <div>
                      <p className="mb-1.5 text-sm font-medium text-slate-700">¿De qué área es este cuaderno?</p>
                      <div className="flex flex-wrap gap-2">
                        {areasSugeridas.map((area) => (
                          <button key={area} type="button" aria-pressed={config.area === area} onClick={() => updateConfig("area", area)} className={chip(config.area === area)}>
                            {area}
                          </button>
                        ))}
                      </div>
                      {!areasSugeridas.length ? (
                        <p className="text-xs text-amber-700">
                          No encontramos PDC tuyos del mismo nivel y grado que estos cursos. Créalos aquí abajo con «Crear el PDC»: así entran a tu cuaderno (lo que se arma por fuera, en «Nuevo PDC», queda libre).
                        </p>
                      ) : null}
                    </div>

                    <ArmarTrimestre
                      unidades={unidadesPorArmar}
                      area={config.area}
                      onArmar={armarElTrimestre}
                      ocupado={armandoTrimestre}
                      hayProyecto={(u) => Object.values(proyectos ?? {}).some((pr) => u.cursos.some((c) => pr?.cursoIds?.includes(c.id)))}
                    />

                    <PanelAdaptaciones pendientes={pendientesAdapt} conNee={conNee} onRevisar={revisarAdaptaciones} ocupado={preparandoAdapt} />

                    <div className="rounded-lg border border-amber-300 bg-amber-50 p-3 text-xs leading-5 text-amber-900">
                      <p className="font-semibold">Cómo se califica en el cuaderno</p>
                      <p className="mt-1">{EXPLICACION_CALIFICACION}</p>
                    </div>

                    {gruposDeParalelos(selectedGroups).map((grupo) => {
                      const juntos = Boolean(config.paralelosJuntos?.[grupo.clave]);
                      const primero = grupo.cursos[0];
                      const cambiar = async (activar) => {
                        if (activar) {
                          const conNotas = conNotasDeOtroPdc(planes, grupo, notas);
                          if (conNotas.length) {
                            const ok = await confirmar({
                              titulo: `Un mismo PDC para ${grupo.etiqueta}`,
                              mensaje: `${conNotas.map((c) => c.label).join(" y ")} ya ${conNotas.length === 1 ? "tiene" : "tienen"} notas con su propio PDC. Desde ahora usará${conNotas.length === 1 ? "" : "n"} el de ${primero.label}: las notas no se borran, pero quedan con los criterios del PDC de ${primero.label}. ¿Seguimos?`,
                              textoConfirmar: "Sí, el mismo PDC",
                            });
                            if (!ok) return;
                          }
                        }
                        updateConfig("paralelosJuntos", { ...(config.paralelosJuntos ?? {}), [grupo.clave]: activar });
                        toast(
                          activar
                            ? `Listo: ${grupo.etiqueta} usan los PDC de ${primero.label}. El cuadernillo, la guía y las evaluaciones salen en un solo documento.`
                            : `Listo: cada paralelo de ${grupo.etiqueta} vuelve a usar su propio PDC.`,
                          "exito",
                        );
                      };
                      return (
                        <div key={grupo.clave} className="rounded-xl border border-primary/30 bg-primary/5 p-3">
                          <p className="text-sm font-semibold text-slate-800">{grupo.etiqueta}: ¿un mismo PDC para los {grupo.cursos.length} paralelos?</p>
                          <p className="mt-0.5 text-xs text-slate-600">Se avanza igual en todos. Las notas, la asistencia y la lista de estudiantes con necesidades siguen siendo de cada paralelo.</p>
                          <div className="mt-2 flex flex-wrap gap-2" role="group" aria-label={`PDC de ${grupo.etiqueta}`}>
                            <button type="button" aria-pressed={juntos} onClick={() => cambiar(true)} className={chip(juntos)}>
                              Uno para todos (el de {primero.label})
                            </button>
                            <button type="button" aria-pressed={!juntos} onClick={() => cambiar(false)} className={chip(!juntos)}>
                              Cada paralelo el suyo
                            </button>
                          </div>
                          {juntos
                            ? adaptacionesQueFaltan({ grupo, planes, periodos: periodosCuaderno, nee, claveDe: claveEstudiante }).map((x) => (
                                // Ámbar, no rojo (09-10-2026): no es un error ni impide descargar, y en
                                // rojo junto a «Armar mi trimestre» parecía que el armado había fallado.
                                <div key={`${x.periodoId}|${x.num}`} className="mt-2 rounded-lg border border-amber-300 bg-amber-50 p-2 text-xs text-slate-700">
                                  <p>
                                    <strong className="text-amber-800">
                                      Opcional · {periodosCuaderno.find((p) => p.id === x.periodoId)?.label} · PDC {x.num}:
                                    </strong>{" "}
                                    el de {primero.label} no menciona la adaptación de {x.faltan.map((f) => `${f.curso}: ${f.necesidad} (${f.cuantos})`).join(" · ")}. Se agrega aquí mismo, sin gastar créditos.
                                  </p>
                                  <button type="button" onClick={revisarAdaptaciones} className="mt-1.5 rounded-md border border-amber-400 bg-card px-2.5 py-1 font-semibold text-amber-800 hover:bg-amber-100">
                                    Revisar y agregar las adaptaciones aquí (sin costo)
                                  </button>
                                </div>
                              ))
                            : null}
                        </div>
                      );
                    })}

                    <div className="space-y-2">
                      {selectedGroups.map((group) => (
                        <div key={group.id} className="rounded-lg border border-slate-200 p-3">
                          <p className="mb-2 text-sm font-medium">
                            {group.label}
                            {primeroDe(group) ? <span className="ml-1.5 text-xs font-normal text-primary">· usa los PDC de {primeroDe(group).label}</span> : null}
                          </p>
                          <div className="space-y-1.5">
                            {periodosCuaderno.map((period) => {
                              const x = planes[group.id]?.[period.id];
                              // Sólo los PDC de la materia del cuaderno: la lista mostraba
                              // los de todas las áreas del trimestre (pedido del usuario,
                              // 24-09-2026). Sin área elegida todavía, se ven todos.
                              // Sólo del nivel del curso: uno de Secundaria en Primaria
                              // dejaba el avance vacío (02-10-2026).
                              const delTrimestre = (pdcs || []).filter(
                                (p) =>
                                  `${p.trimestre}` === `${period.id.match(/\d+/)?.[0]}` &&
                                  mismoNivel(p.nivel, group.level) &&
                                  (!config.area || coincidenciaArea(p, config.area)),
                              );
                              const mismoGrado = (p) => gradoDe(p.grado) === gradoDe(group.grade);
                              // Sólo los de este cuaderno (30-12-2026): los sueltos y los hechos en
                              // «Elaborar PDC» no se ofrecen; el que falta se crea aquí mismo.
                              const deEste = (p) => esDeEsteCuaderno(p, unidades.activa);
                              const delGrado = delTrimestre.filter((p) => mismoGrado(p) && deEste(p));
                              const otros = delTrimestre.filter((p) => !mismoGrado(p) && deEste(p));
                              const deOtraUnidad = delTrimestre.filter((p) => esParaCuaderno(p) && !deEste(p));
                              return (
                                <div key={period.id} className="flex flex-wrap items-center gap-2 text-xs">
                                  <span className="w-24 shrink-0 font-medium text-slate-600">{period.label}</span>
                                  {[1, 2, 3].map((num) => {
                                    const clave = `${group.id}|${period.id}|${num}`;
                                    const elegido = x?.elegidos?.[num];
                                    const vacio = pdcVacio(elegido, config.area);
                                    const porParecido = Boolean(elegido) && coincidenciaArea(elegido, config.area) === "parecida";
                                    const estilo = !elegido
                                      ? "border-dashed border-slate-300 text-slate-500"
                                      : vacio
                                        ? "border-danger/60 bg-danger/5 text-danger"
                                        : "border-success/50 bg-success/5 text-success";
                                    return (
                                      <div key={num} className={`flex flex-wrap items-center gap-1 rounded-lg border px-2 py-1 ${estilo}`}>
                                        <span className="font-semibold" title={elegido ? etiquetaPDC(elegido) : undefined}>
                                          {!elegido ? "·" : vacio ? "✕" : "✓"} PDC {num}
                                        </span>
                                        {vacio ? <span className="text-[10px] font-semibold">vacío</span> : null}
                                        {porParecido && !vacio ? (
                                          <span
                                            className="text-[10px] text-amber-700"
                                            title={`Tu PDC dice «${areaDelPdcElegido(elegido)}» y el cuaderno «${config.area}»`}
                                          >
                                            área parecida
                                          </span>
                                        ) : null}
                                        {elegido?.deParalelo ? (
                                          <span className="text-[10px] text-slate-500" title="No hay PDC de este paralelo: se usa el del mismo grado">
                                            de {elegido.grado}
                                          </span>
                                        ) : null}
                                        <select
                                          aria-label={`${group.label}, ${period.label}, PDC ${num}`}
                                          value={clave in eleccionesPDC ? eleccionesPDC[clave] : elegido?.id ?? ""}
                                          onChange={(event) => usarEnCuaderno(clave, event.target.value)}
                                          disabled={Boolean(primeroDe(group))}
                                          className="max-w-56 bg-transparent text-[11px] text-slate-700 outline-none"
                                        >
                                          <option value="">{elegido ? "Ninguno" : "Falta"}</option>
                                          {delGrado.length ? (
                                            <optgroup label={`📒 De tu Cuaderno · ${gradoDe(group.grade)}.°`}>
                                              {delGrado.map((p) => (
                                                <option key={p.id} value={p.id}>{etiquetaPDC(p)}</option>
                                              ))}
                                            </optgroup>
                                          ) : null}
                                          {otros.length ? (
                                            <optgroup label="Otros grados">
                                              {otros.map((p) => (
                                                <option key={p.id} value={p.id}>{etiquetaPDC(p)}</option>
                                              ))}
                                            </optgroup>
                                          ) : null}
                                          {deOtraUnidad.length ? (
                                            <optgroup label="De tu otra unidad educativa">
                                              {deOtraUnidad.map((p) => (
                                                <option key={p.id} value={p.id}>{etiquetaPDC(p)}</option>
                                              ))}
                                            </optgroup>
                                          ) : null}
                                          {/* El que se usó por sus fechas aunque esté guardado en otro trimestre. */}
                                          {elegido && ![...delGrado, ...otros, ...deOtraUnidad].some((p) => p.id === elegido.id) ? (
                                            <option value={elegido.id}>
                                              {etiquetaPDC(elegido)} ({esParaOtro(elegido) ? "hecho para otros, ya estaba en tu cuaderno" : "guardado en otro trimestre"})
                                            </option>
                                          ) : null}
                                        </select>
                                        {elegido && !vacio ? (
                                          <button
                                            type="button"
                                            onClick={() => descargarPdc(elegido)}
                                            disabled={Boolean(descargandoPdc)}
                                            aria-label={`Descargar en Word el PDC ${num} de ${group.label}, ${period.label}`}
                                            className="rounded-md border border-success/40 px-2.5 py-1.5 text-xs font-semibold text-success hover:bg-success/10 disabled:opacity-60"
                                          >
                                            {descargandoPdc === elegido.id ? "…" : "⬇ Word"}
                                          </button>
                                        ) : null}
                                        {/* Los PDC del cuaderno sólo se corrigen desde aquí (05-11-2026). */}
                                        {elegido && !vacio && !elegido.deParalelo && !primeroDe(group) && Array.isArray(elegido.pdc_areas) ? (
                                          <button
                                            type="button"
                                            onClick={() => editarDelCuaderno(elegido)}
                                            aria-label={`Corregir el PDC ${num} de ${group.label}, ${period.label}`}
                                            className="rounded-md border border-primary/40 px-2.5 py-1.5 text-xs font-semibold text-primary hover:bg-primary/10"
                                          >
                                            ✏️ Corregir
                                          </button>
                                        ) : null}
                                        {(() => {
                                          const nuevo = primeroDe(group) ? null : masNuevoQueElFijado(elegido, x?.sugeridos?.[num]);
                                          return nuevo ? (
                                            <span className="flex w-full flex-wrap items-center gap-2 pt-0.5 text-[11px]">
                                              <span className="text-slate-600">Hay uno más nuevo: {etiquetaPDC(nuevo)}.</span>
                                              <button
                                                type="button"
                                                onClick={() => setEleccionesPDC((current) => ({ ...current, [clave]: nuevo.id }))}
                                                className="rounded-md border border-primary/40 px-2 py-0.5 font-semibold text-primary hover:bg-primary/10"
                                              >
                                                Usar el nuevo
                                              </button>
                                            </span>
                                          ) : null;
                                        })()}
                                        {!elegido && config.area && !primeroDe(group) ? (
                                          <button
                                            type="button"
                                            onClick={() => crearElQueFalta(group, period, num)}
                                            className="rounded-md border border-primary/40 px-2.5 py-1.5 text-xs font-semibold text-primary hover:bg-primary/10"
                                          >
                                            Crear el PDC {num}
                                          </button>
                                        ) : null}
                                        {vacio ? (
                                          <span className="flex w-full items-center gap-2 pt-0.5 text-[11px]">
                                            <span className="text-danger">Se guardó sin armar.</span>
                                            <span className="text-slate-500">Elige otro en la lista o</span>
                                            <button
                                              type="button"
                                              onClick={() => volverAArmar(elegido)}
                                              className="rounded-md bg-danger px-2 py-0.5 font-semibold text-white hover:bg-danger/90"
                                            >
                                              Volver a armarlo
                                            </button>
                                          </span>
                                        ) : null}
                                      </div>
                                    );
                                  })}
                                  {x?.plan ? (
                                    <span className="text-slate-500">{x.plan.totalCriterios} criterios</span>
                                  ) : null}
                                </div>
                              );
                            })}
                          </div>
                        </div>
                      ))}
                    </div>
                    {!hayPDC ? (
                      <p className="text-xs text-slate-500">Sin PDC conectados, el cuaderno sale como siempre, con columnas y filas en blanco.</p>
                    ) : null}
                  </>
                ) : null}
              </div>
            )}
            <button
              type="button"
              onClick={() => irAlPaso(4)}
              className="mt-4 w-full rounded-2xl bg-primary px-5 py-3 text-sm font-semibold text-white hover:bg-primary-dark sm:w-auto"
            >
              Continuar: descargar →
            </button>
          </PasoCuaderno>

          <PasoCuaderno {...pasos[3]} abierto={pasoActivo === 4} onAbrir={() => verPaso(4)}>
            {/* Ya no se abre solo cuando falta un dato: en el celular empujaba el
                bloque de «¿Qué quieres imprimir?» hasta abajo. El resumen avisa. */}
            <details className="mb-4 rounded-lg border border-slate-200 p-3">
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
                    {periodosCuaderno.map((period) => <option key={period.id} value={period.id}>{period.label}</option>)}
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

            {avisosPdc.length || faltasPorCurso.length ? (
              <div role="alert" className="mb-4 rounded-xl border border-danger/50 bg-danger/5 p-3">
                <p className="text-sm font-semibold text-danger">Antes de descargar: {avisosPdc.length ? "revisa tus PDC" : "a tu cuaderno le faltan PDC"}</p>
                <p className="mt-0.5 text-xs text-slate-600">Sin ellos, el avance, las guías y las evaluaciones de esas semanas salen vacíos.</p>
                <ul className="mt-2 space-y-2">
                  {faltasPorCurso.map((u) => (
                    <li key={u.clave} className="rounded-lg bg-card p-2 text-xs text-slate-700">
                      <p>
                        <strong>{u.etiqueta} · {u.periodo}:</strong>{" "}
                        {u.faltan.length === 1 ? `falta el PDC ${u.faltan[0]}.` : `faltan los PDC ${u.faltan.join(", ").replace(/, (\d)$/, " y $1")}.`}
                      </p>
                      <div className="mt-1.5 flex flex-wrap gap-1.5">
                        <button type="button" onClick={irAArmar} className="rounded-md bg-danger px-2.5 py-1 font-semibold text-white">
                          Armarlos eligiendo los deportes
                        </button>
                        <button type="button" onClick={() => irAlPaso(3)} className="rounded-md border border-danger/40 px-2.5 py-1 font-semibold text-danger">
                          Ya los tengo: elegirlos en «Mis PDC»
                        </button>
                      </div>
                    </li>
                  ))}
                  {avisosPdc.map((x) => (
                    <li key={`${x.group.id}|${x.period.id}|${x.num}|${x.tipo}`} className="rounded-lg bg-card p-2 text-xs text-slate-700">
                      <p>
                        <strong>{x.group.label} · {x.period.label}:</strong> {x.texto}
                      </p>
                      <div className="mt-1.5 flex flex-wrap gap-1.5">
                        {x.tipo === "otroNivel" ? (
                          <button type="button" onClick={() => quitarEleccion(x.clave)} className="rounded-md bg-danger px-2.5 py-1 font-semibold text-white">
                            Quitarlo de la lista
                          </button>
                        ) : null}
                        {x.tipo === "numero" ? (
                          <button type="button" onClick={() => usarComo(x)} className="rounded-md bg-danger px-2.5 py-1 font-semibold text-white">
                            Usarlo como PDC {x.num}
                          </button>
                        ) : null}
                        {x.tipo === "falta" && config.area ? (
                          <button type="button" onClick={() => crearElQueFalta(x.group, x.period, x.num)} className="rounded-md bg-danger px-2.5 py-1 font-semibold text-white">
                            Crear el PDC {x.num}
                          </button>
                        ) : null}
                        {x.tipo === "vacio" || x.tipo === "semanas" ? (
                          <button type="button" onClick={() => volverAArmar(x.pdc)} className="rounded-md bg-danger px-2.5 py-1 font-semibold text-white">
                            {x.tipo === "vacio" ? "Volver a armarlo" : "Completar el PDC"}
                          </button>
                        ) : null}
                        <button type="button" onClick={() => irAlPaso(3)} className="rounded-md border border-danger/40 px-2.5 py-1 font-semibold text-danger">
                          {x.tipo === "falta" || x.tipo === "numero" ? "Elegir uno en «Mis PDC»" : "Elegir otro en «Mis PDC»"}
                        </button>
                      </div>
                    </li>
                  ))}
                </ul>
                <p className="mt-2 text-[11px] text-slate-500">Puedes descargar igual: esas semanas saldrán marcadas en rojo en el avance.</p>
              </div>
            ) : null}

            {usarPDC && pdcsLeidosEn ? (
              <p className="mb-2 text-xs text-slate-500">
                Todo se arma al descargar con tus PDC al {pdcsLeidosEn.toLocaleDateString("es-BO", { day: "2-digit", month: "2-digit" })}, {pdcsLeidosEn.toLocaleTimeString("es-BO", { hour: "2-digit", minute: "2-digit" })} ·{" "}
                <button
                  type="button"
                  onClick={() => releerPdcs().then(() => toast("Listo: tus PDC están al día.", "exito"))}
                  className="font-semibold text-primary underline"
                >
                  Actualizar ahora
                </button>
              </p>
            ) : null}
            <QueImprimir config={config} onCambiar={updateConfig} conPdc={Boolean(usarPDC && hayPDC)} contar={contarHojas} huella={huellaHojas} />
            <p className="mb-3 text-sm text-slate-700">
              {selectedGroups.length} curso(s) · {totalEstudiantes} estudiante(s) · {periodosCuaderno.map((period) => period.label).join(", ")}
            </p>
            <div className="flex flex-wrap gap-3">
              <button type="button" onClick={() => exportar("pdf")} disabled={cobrando} className="inline-flex w-full items-center justify-center gap-2 rounded-lg bg-primary px-4 py-3 text-sm font-semibold text-white shadow-sm hover:bg-primary/90 disabled:opacity-60 sm:w-auto">
                <DocumentIcon /> {cobrando ? "Preparando…" : "Descargar lo elegido (PDF)"}
              </button>
              <button type="button" onClick={() => exportar("excel")} disabled={cobrando} className="inline-flex w-full items-center justify-center gap-2 rounded-lg border border-slate-300 bg-card px-4 py-3 text-sm font-semibold text-slate-800 hover:border-primary hover:text-primary disabled:opacity-60 sm:w-auto">
                <DocumentIcon /> Descargar el Excel
              </button>
              <span className="inline-flex flex-wrap items-center gap-2">
                {selectedGroups.length > 1 ? (
                  <>
                    <label className="sr-only" htmlFor="curso-credenciales">Curso de las credenciales</label>
                    <select id="curso-credenciales" value={cursoCredenciales || selectedGroups[0]?.id} onChange={(event) => setCursoCredenciales(event.target.value)} className="rounded-lg border border-slate-300 bg-card px-3 py-2.5 text-sm text-slate-800">
                      {selectedGroups.map((g) => (
                        <option key={g.id} value={g.id}>{g.label}</option>
                      ))}
                      <option value="todos">Todos los cursos</option>
                    </select>
                  </>
                ) : null}
                <button type="button" onClick={descargarCredenciales} disabled={cobrando} className="inline-flex items-center gap-2 rounded-lg border border-slate-300 bg-card px-4 py-2.5 text-sm font-semibold text-slate-800 hover:border-primary hover:text-primary disabled:opacity-60">
                  <DocumentIcon /> Credenciales con QR
                </button>
              </span>
            </div>
            {/* Cuál usar para qué (08-10-2026). */}
            <p className="mt-2 text-xs text-slate-500">
              <strong>PDF</strong>: todo lo que marcaste, para imprimir y firmar. <strong>Excel</strong>: el registro con
              fórmulas automáticas (promedios, nota y valoración) para llenarlo en la computadora; los PDC, guías y
              evaluaciones van sólo en el PDF.
            </p>
            {/* Después de los botones: arriba empujaba la descarga hacia abajo. */}
            <div className="mt-3">
              <DocumentosPorActualizar
                documentos={documentosViejos}
                onDescargar={volverADescargar}
                onOlvidar={(d) => setDescargas((x) => olvidarDescarga(x, d.clave))}
              />
            </div>
            {pdcsDelCuaderno.length || (usarPDC && hayPDC) ? (
            <details className="mt-4 rounded-lg border border-slate-200 p-3">
              <summary className="cursor-pointer text-sm font-semibold text-slate-800">
                Descargar por separado <span className="font-normal text-slate-500">· cada PDC en Word, el cuadernillo o la guía de un mes</span>
              </summary>
            {pdcsDelCuaderno.length ? (
              <div className="mt-4 rounded-lg border border-slate-200 bg-slate-50 p-3">
                <p className="text-sm font-semibold text-slate-800">Los PDC de este cuaderno</p>
                <p className="mt-1 text-xs text-slate-600">
                  Los que conectaste en «Mis PDC», en Word, para imprimirlos con el cuaderno. No cuestan créditos.
                </p>
                <ul className="mt-2 space-y-1.5">
                  {pdcsDelCuaderno.map(({ pdc, num, periodo, cursos }) => (
                    <li key={pdc.id} className="flex items-center gap-2 rounded-lg border border-border bg-card px-3 py-2">
                      <span className="min-w-0 flex-1">
                        <span className="block text-sm font-semibold text-slate-800">
                          PDC {num} · {periodo}
                        </span>
                        <span className="block truncate text-xs text-slate-500">
                          {cursos.join(", ")} · {resumenTemas(temasDePDC(pdc), 70) || pdc.grado}
                        </span>
                      </span>
                      <button
                        type="button"
                        onClick={() => descargarPdc(pdc)}
                        disabled={Boolean(descargandoPdc)}
                        aria-label={`Descargar en Word el PDC ${num} de ${periodo}`}
                        className="inline-flex shrink-0 items-center gap-1.5 rounded-lg border border-slate-300 bg-card px-3 py-2 text-xs font-semibold text-slate-800 hover:border-primary hover:text-primary disabled:opacity-60"
                      >
                        <DocumentIcon /> {descargandoPdc === pdc.id ? "Preparando…" : "Word"}
                      </button>
                    </li>
                  ))}
                </ul>
              </div>
            ) : null}
            {usarPDC && hayPDC ? (
              <div className="mt-4 rounded-lg border border-slate-200 bg-slate-50 p-3">
                <p className="text-sm font-semibold text-slate-800">Cuadernillo del estudiante y guía de clase</p>
                <p className="mt-1 text-xs text-slate-600">
                  De tu PDC del mes, curso por curso: una hoja ilustrada por clase para que el estudiante trabaje y pinte, las portadas con el QR de cada estudiante (aparte) y la guía de 80 minutos para ti.
                </p>
                {!cuadernillo ? (
                  <button type="button" onClick={abrirCuadernillo} className="mt-2 inline-flex items-center gap-2 rounded-lg border border-slate-300 bg-card px-4 py-2.5 text-sm font-semibold text-slate-800 hover:border-primary hover:text-primary">
                    <DocumentIcon /> Ver los meses disponibles
                  </button>
                ) : opcionesCuadernillo.length === 0 ? (
                  <p className="mt-2 text-sm text-slate-700">
                    Por ahora hay guías para <strong>Educación Física de 4° a 6°</strong> y <strong>Matemática de 4° (1.er trimestre)</strong> de Primaria. Cuando tengas un PDC de esas áreas y esos cursos, aparecerá aquí.
                  </p>
                ) : (
                  <div className="mt-2 space-y-2">
                    <div className="flex flex-col gap-2 sm:flex-row sm:items-center">
                      <label className="sr-only" htmlFor="curso-cuadernillo">Curso</label>
                      <select id="curso-cuadernillo" value={cuadernillo.curso} onChange={(event) => elegirCursoCuadernillo(event.target.value)} className="rounded-lg border border-slate-300 bg-card px-3 py-2.5 text-sm text-slate-800">
                        {cursosCuadernillo.map(([id, etiqueta]) => (
                          <option key={id} value={id}>{etiqueta}</option>
                        ))}
                      </select>
                      <label className="sr-only" htmlFor="mes-cuadernillo">Mes</label>
                      <select id="mes-cuadernillo" value={cuadernillo.elegido} onChange={(event) => setCuadernillo((c) => ({ ...c, elegido: event.target.value }))} className="rounded-lg border border-slate-300 bg-card px-3 py-2.5 text-sm text-slate-800">
                        {mesesCuadernillo.map((o) => (
                          <option key={o.id} value={o.id}>{mesDeOpcion(o)}</option>
                        ))}
                      </select>
                    </div>
                    <div className="flex flex-col gap-2 sm:flex-row sm:flex-wrap sm:items-center">
                      <button type="button" onClick={() => descargarCuadernillo("cuadernillo")} disabled={cobrando || !opcionCuadernillo} className="inline-flex items-center justify-center gap-2 rounded-lg bg-primary px-4 py-2.5 text-sm font-semibold text-white hover:bg-primary/90 disabled:opacity-60">
                        <DocumentIcon /> Cuadernillo (PDF)
                      </button>
                      {opcionCuadernillo && !opcionCuadernillo.cursos ? (
                        <button type="button" onClick={descargarPortadasQr} disabled={cobrando} className="inline-flex items-center justify-center gap-2 rounded-lg border border-slate-300 bg-card px-4 py-2.5 text-sm font-semibold text-slate-800 hover:border-primary hover:text-primary disabled:opacity-60">
                          <DocumentIcon /> Portadas con QR (PDF)
                        </button>
                      ) : null}
                      <button type="button" onClick={() => descargarCuadernillo("guia")} disabled={cobrando || !opcionCuadernillo} className="inline-flex items-center justify-center gap-2 rounded-lg border border-slate-300 bg-card px-4 py-2.5 text-sm font-semibold text-slate-800 hover:border-primary hover:text-primary disabled:opacity-60">
                        <DocumentIcon /> Guía del maestro (PDF)
                      </button>
                    </div>
                    <p className="text-xs text-slate-500">
                      {opcionCuadernillo?.cursos
                        ? "Las portadas con QR se bajan paralelo por paralelo: elige cada curso."
                        : `El cuadernillo trae el interior una vez, para fotocopiar. Las portadas traen el QR de cada estudiante de ${opcionCuadernillo?.curso.label ?? "este curso"}: imprímelas y engrápalas.`}
                    </p>
                  </div>
                )}
              </div>
            ) : null}
            </details>
            ) : null}
            {usarPDC && hayPDC ? (
              <details className="mt-4 rounded-lg border border-slate-200 bg-slate-50 p-3">
                <summary className="cursor-pointer text-sm font-semibold text-slate-800">
                  Cierre del PDC (cada mes): revisar cuadernillos, ver el resultado y confirmar
                  {mesesSinConfirmar.length ? ` · ${mesesSinConfirmar.length} por confirmar` : ""}
                </summary>
                <p className="mt-1 text-xs text-slate-600">
                  Cada PDC es un mes y se evalúa por sus criterios. Todas las notas de cada clase quedan en el registro
                  detallado; al confirmar el PDC, su promedio pasa a las casillas del registro oficial (una por criterio)
                  y ves quiénes necesitan reforzamiento. La autoevaluación es del trimestre, no de cada PDC.
                </p>
                <div className="mt-3">
                  <CierreDelMes
                    cursos={selectedGroups}
                    mesesDe={mesesDe}
                    notas={notas}
                    onNotas={setNotas}
                    marcas={marcas}
                    cierres={cierres}
                    onCierres={setCierres}
                    onDescargarDetallado={descargarDetallado}
                    onDescargarRespaldo={descargarRespaldo}
                    onDescargarEvaluacion={descargarCierre}
                  />
                </div>
              </details>
            ) : null}
            {mesesSinConfirmar.length ? (
              <p className="mt-3 rounded-lg bg-amber-50 px-3 py-2 text-xs text-amber-800">
                Estos PDC tienen notas sin confirmar y no aparecerán en el registro oficial:{" "}
                {mesesSinConfirmar.slice(0, 4).join(" · ")}
                {mesesSinConfirmar.length > 4 ? ` y ${mesesSinConfirmar.length - 4} más` : ""}. Confírmalos en el
                cierre del PDC.
              </p>
            ) : null}
            {error ? (
              <div role="alert" className="mt-3 rounded-lg border border-danger/40 bg-danger/5 px-3 py-2 text-sm font-medium text-danger">
                {error}
                {error === errorMisClases ? (
                  <button type="button" onClick={() => irAlPaso(2)} className="mt-2 block rounded-lg bg-danger px-3 py-2 text-sm font-semibold text-white">
                    Ir a «Mis clases» →
                  </button>
                ) : null}
              </div>
            ) : null}
            <p className="mt-3 text-xs text-slate-500">
              {esEjemplo
                ? `Con el curso de ejemplo descargar es gratis. Con tu lista cuesta ${COSTO_CUADERNO} créditos, una sola vez (Excel y PDF).`
                : ilimitado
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
          </PasoCuaderno>
        </>
      ) : null}
        </>
      ) : null}
      {cierreAbierto && selectedGroups.length ? (
        <Modal open onClose={() => setCierreAbierto(false)} title="Cierre del PDC" size="lg">
          {usarPDC && hayPDC ? (
            <CierreDelMes
              cursos={selectedGroups.filter((g) => !evaluacionCualitativa(g))}
              mesesDe={mesesDe}
              notas={notas}
              onNotas={setNotas}
              marcas={marcas}
              cierres={cierres}
              onCierres={setCierres}
              onDescargarDetallado={descargarDetallado}
              onDescargarRespaldo={descargarRespaldo}
              onDescargarEvaluacion={descargarCierre}
              onPonerNotas={(curso, fecha) => {
                setCierreAbierto(false);
                setVolverAlCierre(true);
                setListaDesde({ cursoId: curso.id, fecha, vista: "evaluar" });
                setListaAbierta(true);
              }}
            />
          ) : (
            <div className="space-y-3 text-sm text-slate-600">
              <p>El cierre se hace por PDC: cada PDC es un mes. Primero conecta tus PDC a tus clases.</p>
              <button
                type="button"
                onClick={() => {
                  setCierreAbierto(false);
                  irAPreparar(3);
                }}
                className="rounded-xl bg-primary px-4 py-2 text-sm font-semibold text-white hover:bg-primary-dark"
              >
                Conectar mis PDC
              </button>
            </div>
          )}
        </Modal>
      ) : null}
      {notasAbierto && selectedGroups.length ? (
        <NotasTrimestre
          abierto
          onCerrar={() => setNotasAbierto(false)}
          cursos={selectedGroups.filter((g) => !evaluacionCualitativa(g))}
          periodos={periodosCuaderno}
          todosLosPeriodos={config.sistema === "regular" ? periods : []}
          periodoInicial={periodoDeNotas}
          calcular={calcularNotas}
          onAutoevaluacion={() => {
            setNotasAbierto(false);
            setPapelAbierto("auto");
          }}
          onFichas={descargarFichasAutoevaluacion}
          onConfirmar={() => {
            setNotasAbierto(false);
            setCierreAbierto(true);
          }}
        />
      ) : null}
      {trabajosAbierto && selectedGroups.length ? (
        <TrabajosCuaderno
          abierto
          onCerrar={() => setTrabajosAbierto(false)}
          cursos={selectedGroups}
          cursoInicial={trabajosAbierto?.cursoId ?? ""}
          fechasDe={(g) => fechasPorCurso[g.id] ?? []}
          trabajos={trabajos}
          onTrabajos={setTrabajos}
          notas={notas}
          onNotas={setNotas}
          onCalificar={calificarTrabajo}
          periodos={periodosCuaderno}
          onDescargarRespaldo={descargarRespaldo}
          userId={userId}
          fotosPorTrabajo={fotosPorTrabajo}
          onFotos={recargarFotos}
          fechaConPdc={(g, fecha) =>
            periodosCuaderno.some((p) => {
              const tramo = planesParaPasarLista?.[g.id]?.[p.id]?.avance?.find((t) => (t.fechas ?? []).includes(fecha));
              return Boolean(tramo?.tienePdc);
            })
          }
          cierreDe={(g, fecha) => {
            for (const p of periodosCuaderno) {
              const tramo = planesParaPasarLista?.[g.id]?.[p.id]?.avance?.find((t) => (t.fechas ?? []).includes(fecha));
              if (tramo?.cierre) return { pregunta: tramo.cierre, tema: tramo.contenido };
            }
            return null;
          }}
          lecturas={lecturas}
          onLecturas={setLecturas}
          onAbrirPrueba={(cursoId, id) => {
            setTrabajosAbierto(false);
            setPruebaAbierta({ cursoId, id, desde: "tareas" });
          }}
        />
      ) : null}
      {(() => {
        // La prueba con hoja de burbujas (lib/pruebasBurbujas.js): se busca en
        // cada render porque editar la clave cambia el trabajo.
        const curso = pruebaAbierta && selectedGroups.find((g) => g.id === pruebaAbierta.cursoId);
        const trabajo = curso && (trabajos?.[curso.id] ?? []).find((t) => t.id === pruebaAbierta.id);
        return trabajo?.prueba ? (
          <PruebaBurbujas
            abierto
            onCerrar={() => {
              const desde = pruebaAbierta.desde;
              setPruebaAbierta(null);
              if (desde === "evaluaciones") setEvaluacionesAbierto(true);
              else setTrabajosAbierto({ cursoId: curso.id });
            }}
            key={trabajo.id}
            cursos={selectedGroups}
            fechasDe={fechasDeTodoElAnio}
            onAbrirOtro={(cursoId, id) => setPruebaAbierta((p) => ({ ...p, cursoId, id }))}
            curso={curso}
            trabajo={trabajo}
            trabajos={trabajos}
            onTrabajos={setTrabajos}
            notas={notas}
            onNotas={setNotas}
            lecturas={lecturas}
            onLecturas={setLecturas}
            config={config}
            area={config.area}
            tema={temaDeLaPrueba(planesParaPasarLista?.[curso.id], trabajo.fecha)}
            planes={planesParaPasarLista?.[curso.id]}
            periodos={periodosCuaderno}
          />
        ) : null;
      })()}
      {evaluacionesAbierto && selectedGroups.length ? (
        <EvaluacionesCuaderno
          abierto
          onCerrar={() => setEvaluacionesAbierto(false)}
          cursos={selectedGroups}
          fechasDe={fechasDeTodoElAnio}
          trimestres={periods.map((period) => ({ ...period, ...(rangos[period.id] ?? {}) }))}
          trabajos={trabajos}
          onTrabajos={setTrabajos}
          notas={notas}
          onNotas={setNotas}
          lecturas={lecturas}
          config={config}
          onAbrirPrueba={(cursoId, id) => {
            setEvaluacionesAbierto(false);
            setPruebaAbierta({ cursoId, id, desde: "evaluaciones" });
          }}
          planes={planesParaPasarLista}
          otras={[
            { id: "auto", icono: "🙋", titulo: "Autoevaluación", que: "Los 5 puntos de cada estudiante.", onClick: () => { setEvaluacionesAbierto(false); alCargarAMano("auto"); } },
            { id: "imprimir-auto", icono: "🖨️", titulo: "Imprimir autoevaluación", que: "Las fichas en papel.", onClick: () => { setEvaluacionesAbierto(false); setAutoImprimirAbierto(true); } },
            ...(conPuntaje ? [{ id: "logros", icono: "🏅", titulo: "Evaluación de logros", que: "Del trimestre. No suma a la nota.", onClick: () => { setEvaluacionesAbierto(false); setLogrosAbierto(true); } }] : []),
          ]}
        />
      ) : null}
      {editandoLista ? (
        <EditorLista
          abierto
          onCerrar={() => setEditandoLista(null)}
          curso={data?.groups?.find((g) => g.id === editandoLista)}
          cursos={data?.groups ?? []}
          onCambiarCurso={setEditandoLista}
          onEditar={(lista) => editarEnLista(editandoLista, lista)}
          onAgregar={(nuevo) => agregarALista(editandoLista, nuevo)}
          onQuitar={(indice) => quitarDeLista(editandoLista, indice)}
          onMover={(indice, paso) => moverEnLista(editandoLista, indice, paso)}
          onOrdenarAZ={() => ordenarListaAZ(editandoLista)}
          onCorregirCurso={(cambios) => corregirCurso(editandoLista, cambios)}
        />
      ) : null}
      {ausenciasAbierto !== null && selectedGroups.length ? (
        <AusenciasCuaderno
          abierto
          onCerrar={() => setAusenciasAbierto(null)}
          cursos={selectedGroups}
          cursoInicial={ausenciasAbierto}
          config={configParaExportar}
          ausencias={ausencias}
          onAusencias={setAusencias}
          marcas={marcas}
          onMarcas={setMarcas}
          notas={notas}
          onNotas={setNotas}
          clasesDe={clasesDe}
          nee={nee}
        />
      ) : null}
      {autoImprimirAbierto && selectedGroups.length ? (
        <ImprimirAutoevaluacion
          abierto
          onCerrar={() => setAutoImprimirAbierto(false)}
          cursos={selectedGroups.filter((g) => !evaluacionCualitativa(g))}
          grupos={gruposDeParalelos(selectedGroups.filter((g) => !evaluacionCualitativa(g)))}
          periodos={periodosCuaderno}
          periodoInicial={periodoDeNotas}
          onFichas={descargarFichasAutoevaluacion}
          onRegistro={descargarRegistroAutoevaluacion}
        />
      ) : null}
      {logrosAbierto && selectedGroups.length ? (
        <EvaluacionLogros
          onPreparar={(paso) => {
            setLogrosAbierto(false);
            irAPreparar(paso);
          }}
          abierto
          onCerrar={() => setLogrosAbierto(false)}
          cursos={selectedGroups}
          periodos={periodosCuaderno}
          periodoInicial={periodosCuaderno.some((p) => p.id === periodoEnCurso) ? periodoEnCurso : undefined}
          planDe={(curso, periodo) => planesParaPasarLista?.[curso.id]?.[periodo.id] ?? null}
          fechasDe={(curso, periodo) => calendarMap[curso.id]?.[periodo.id] ?? []}
          demostracionDe={demostracionDe}
          logros={logros}
          onLogros={setLogros}
          onDescargar={descargarLogros}
          grupos={gruposDeParalelos(selectedGroups)}
          area={config.area}
          onFichasAutoevaluacion={descargarFichasAutoevaluacion}
        />
      ) : null}
      {rutaAbierta && conRutaRefuerzo ? (
        <Suspense fallback={null}>
          <RutaRefuerzo
            abierto
            onCerrar={() => setRutaAbierta(false)}
            cursos={selectedGroups}
            periodos={periodosCuaderno}
            periodoInicial={periodosCuaderno.some((p) => p.id === periodoEnCurso) ? periodoEnCurso : undefined}
            refuerzo={refuerzo}
            onRefuerzo={setRefuerzo}
            area={config.area}
            maestro={config.maestro}
            onDescargar={descargarRuta}
            guardadoEn={estrategiaEn}
          />
        </Suspense>
      ) : null}
      {diagnosticoAbierto && conDiagnosticoInicio ? (
        <Suspense fallback={null}>
          <DiagnosticoInicio
            abierto
            onCerrar={() => setDiagnosticoAbierto(false)}
            cursos={selectedGroups}
            refuerzo={refuerzo}
            onRefuerzo={setRefuerzo}
            config={configParaExportar}
            guardadoEn={estrategiaEn}
          />
        </Suspense>
      ) : null}
      {estrategiaSecAbierta && conEstrategiaSecundaria ? (
        <Suspense fallback={null}>
          <EstrategiaSecundariaCuaderno
            abierto
            onCerrar={() => setEstrategiaSecAbierta(false)}
            cursos={selectedGroups}
            periodos={periodosCuaderno}
            periodoInicial={periodosCuaderno.some((p) => p.id === periodoEnCurso) ? periodoEnCurso : undefined}
            refuerzo={refuerzo}
            onRefuerzo={setRefuerzo}
            area={config.area}
            onDescargar={descargarInformeSecundaria}
            guardadoEn={estrategiaEn}
          />
        </Suspense>
      ) : null}
      <RevisarAdaptaciones
        key={revisionAdapt ? "abierta" : "cerrada"}
        revision={revisionAdapt}
        onCerrar={() => setRevisionAdapt(null)}
        onGuardar={guardarAdaptaciones}
        onWord={descargarPdc}
        descargando={descargandoPdc}
      />
      <ArmadoEnCurso
        armado={armado}
        onCerrar={() => setArmado(null)}
        onWord={descargarPdc}
        descargando={descargandoPdc}
        onIrADescargar={() => {
          setArmado(null);
          irAlPaso(4);
        }}
        onVerProyecto={() => {
          setArmado(null);
          setProyectoAbierto(true);
        }}
      />
      {proyectoAbierto && selectedGroups.length ? (
        <ProyectoDemostracion
          abierto
          onCerrar={() => setProyectoAbierto(false)}
          cursos={selectedGroups}
          fechasDe={fechasDe}
          proyectos={proyectos}
          onProyectos={setProyectos}
          onDescargar={descargarDemostracion}
        />
      ) : null}
      {importarNeeAbierto && data?.groups?.length ? (
        <ImportarNee
          abierto
          onCerrar={() => setImportarNeeAbierto(false)}
          grupos={data.groups}
          nee={nee}
          onNee={setNee}
          leerArchivo={leerArchivoLista}
        />
      ) : null}
      {neeAbierto !== null && data?.groups?.length ? (
        <EstudiantesNee
          abierto
          onCerrar={() => setNeeAbierto(null)}
          cursos={data.groups}
          cursoInicial={neeAbierto}
          nee={nee}
          onNee={setNee}
        />
      ) : null}
      {papelAbierto ? (
        <RegistroEnPapel
          onPreparar={(paso) => {
            setPapelAbierto(false);
            irAPreparar(paso);
          }}
          abierto
          vistaInicial={papelAbierto}
          onCerrar={() => setPapelAbierto(false)}
          cursos={selectedGroups}
          periodos={periodosCuaderno}
          calendarMap={calendarMap}
          planes={planesParaPasarLista}
          marcas={marcas}
          onMarcas={setMarcas}
          casillas={casillas}
          onCasillas={setCasillas}
        />
      ) : null}
      {listaAbierta ? (
        <PasarLista
          onPreparar={(paso) => {
            setListaAbierta(false);
            irAPreparar(paso);
          }}
          abierto={listaAbierta}
          onCerrar={() => {
            setListaAbierta(false);
            if (volverAlCierre) {
              setVolverAlCierre(false);
              setCierreAbierto(true);
            }
            // Si vino de Inicio, se olvida: al recargar, la lista se volvía a abrir sola.
            if (desdeInicio) navigate("/cuaderno", { replace: true, state: null });
          }}
          cursos={selectedGroups}
          fechasPorCurso={fechasPorCurso}
          marcas={marcas}
          onMarcas={setMarcas}
          observaciones={config.observacionesSer}
          onObservaciones={setObservaciones}
          sugerencia={sugerenciaClase}
          desde={listaDesde}
          planes={planesParaPasarLista}
          periodos={periodosConFechas}
          area={config.area}
          notas={notas}
          onNotas={setNotas}
          metas={metas}
          onMetas={setMetas}
          horasPorCurso={horasPorCurso}
          nee={nee}
          onNee={setNee}
          ausencias={ausencias}
          trabajos={trabajos}
          proyectos={proyectos}
          diasSinClases={config.diasSinClases}
          onSinClases={(fecha) => setSinClasesDe(fecha)}
          onHuboClases={quitarSinClases}
          userId={userId}
          permisos={permisosFoto}
          onPermisos={recargarFotos}
          guardado={esEjemplo ? null : estadoGuardado}
          onReintentar={() => setReintento((n) => n + 1)}
        />
      ) : null}
      {permisosAbierto ? (
        <PermisosCuaderno
          abierto
          onCerrar={() => setPermisosAbierto(false)}
          userId={userId}
          cursos={selectedGroups}
          marcas={marcas}
          trabajos={trabajos}
          onCambio={recargarFotos}
        />
      ) : null}
      {ayudaAbierta && selectedGroups.length ? (
        <AyudaCuaderno
          abierto
          onCerrar={() => setAyudaAbierta(false)}
          cursos={selectedGroups}
          calcular={ayudaDelCurso}
          periodo={periodoAyuda}
          maestro={config.maestro}
          area={config.area}
          onAtendido={marcarAtendido}
        />
      ) : null}
      {observacionesAbierto && selectedGroups.length ? (
        <ObservacionesSer
          abierto
          onCerrar={() => setObservacionesAbierto(false)}
          cursos={selectedGroups}
          periodo={periodoObs}
          resumen={resumenObsDelCurso}
          onPonerSugeridas={ponerSugeridas}
          onPasarLista={() => {
            setObservacionesAbierto(false);
            alCargarAMano("asistencia");
          }}
        />
      ) : null}
      {porcentajesAbierto && selectedGroups.length ? (
        <PorcentajesCuaderno
          abierto
          onCerrar={() => setPorcentajesAbierto(false)}
          cursos={selectedGroups}
          fechasPorCurso={fechasPorCurso}
          periodos={periodosConFechas}
          marcas={marcas}
          notas={notas}
          trabajos={trabajos}
          diasSinClases={config.diasSinClases}
          fotosPorTrabajo={fotosPorTrabajo}
        />
      ) : null}
      {claseExtraAbierta && selectedGroups.length ? (
        <ClasesExtra
          abierto
          onCerrar={() => setClaseExtraAbierta(null)}
          cursos={selectedGroups}
          clasesExtra={config.clasesExtra ?? {}}
          onCambiar={setClasesExtra}
          claveDe={claveEstudiante}
          hoy={aISO(new Date())}
          maestro={config.maestro}
          area={config.area}
          inicial={claseExtraAbierta}
          eventosPoa={leerDelColegio(userId)?.eventos ?? []}
          toast={toast}
        />
      ) : null}
      {fichaAbierta ? (
        <FichaEstudiante
          abierto
          cursos={selectedGroups}
          fichaDe={fichaDe}
          maestro={config.maestro}
          area={config.area}
          onPdf={descargarFicha}
          onCerrar={() => setFichaAbierta(false)}
        />
      ) : null}
      {nuevaGestionAbierta ? (
        <NuevaGestion
          abierto
          gestion={config.gestion}
          siguiente={siguienteGestion(config.gestion)}
          nombreArchivo={nombreCopia(estadoActual())}
          onGuardarCopia={guardarCopiaDeGestion}
          onDescargarDocumentos={() => {
            setNuevaGestionAbierta(false);
            setZona("preparar");
            irAlPaso(4);
          }}
          onEmpezar={empezarNuevaGestion}
          onCerrar={() => setNuevaGestionAbierta(false)}
        />
      ) : null}
      {sinClasesDe ? (
        <DiaSinClases
          abierto
          key={sinClasesDe}
          fechaInicial={sinClasesDe}
          hoy={aISO(new Date())}
          onCerrar={() => setSinClasesDe(null)}
          diasSinClases={config.diasSinClases}
          marcas={marcas}
          cursos={selectedGroups}
          onGuardar={guardarSinClases}
          onQuitar={quitarSinClases}
        />
      ) : null}
    </div>
    </EstiloBuho.Provider>
  );
}
