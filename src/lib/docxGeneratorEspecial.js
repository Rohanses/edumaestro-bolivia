import { obtenerIdentidad } from './identidadInstitucional.js'
import { hex, paletaDe, quiereColor } from './paletaDocumentos.js'
import { encabezadoInstitucional } from './membreteDocx.js'
import { descargarArchivo } from './descargarArchivo.js'
import { necesidadConCantidad } from './adaptacionesTemas.js'
import {
  AlignmentType,
  Document,
  Packer,
  Paragraph,
  ShadingType,
  Table,
  TableCell,
  TableRow,
  TextRun,
  VerticalAlign,
  WidthType,
} from 'docx'
import {
  anchosParrilla,
  campoDeArea,
  camposParrilla,
  configAtencion,
  etiquetaColumna,
  resolverModalidad,
} from '../constants/especial.js'
import { etiquetaApoyo } from './evaluacionEspecial.js'
import {
  avanceDeTarea,
  nivelApoyoDeTarea,
  pasoCritico,
  pasosConContenido,
} from './analisisTarea.js'

/**
 * Generador del .docx del PDC del ÁMBITO DE EDUCACIÓN ESPECIAL. El instrumento
 * lo decide CONFIG_ATENCION (constants/especial.js):
 *  - 'pdc-trimestral' (Guía 2026, 1.1.2.3): datos generales · objetivo
 *    holístico anual · objetivo del trimestre · tabla [Áreas · Contenidos ·
 *    Estrategias metodológicas · Materiales · Criterios · Resultados] ·
 *    adaptaciones · firmas.
 *  - 'plan-semestral-individual' (secc. 2): igual pero semestral, por
 *    estudiante y con firma del padre de familia.
 *  - 'plan-pedagogico-etapas' (secc. 1.3, Discapacidad Visual): datos
 *    generales con área-programa · objetivo holístico anual · datos del
 *    estudiante · estrategias metodológicas por SEMESTRE con tabla [N° de
 *    etapa · Objetivo por producto · Contenido · Tiempo · Actividades ·
 *    Resultados] · firmas.
 */

// Estilo formal (08-11-2026): encabezados grises con texto negro, como el PDC regular.
let AZUL = 'E3E3E3'
let AZUL_CLARO = 'F0F0F0'

// Blanco y negro o a color (09-11-2026, `paletaDocumentos.js`): cada Word pone
// sus colores al empezar, según lo que el maestro eligió en Perfil.
async function ponerColores(d) {
  let identidad = d?.identidad ?? null
  if (!identidad) identidad = await obtenerIdentidad().catch(() => null)
  // Elegido al descargar (sólo este documento): gana sobre lo de Perfil.
  if (d?.documentos === 'color' || d?.documentos === 'bn')
    identidad = { ...(identidad ?? {}), documentos: d.documentos }
  // En blanco y negro, los grises de siempre (PR #111).
  const p = quiereColor(identidad) ? paletaDe(identidad) : null
  AZUL = p ? hex(p.cabecera) : 'E3E3E3'
  AZUL_CLARO = p ? hex(p.fondo) : 'F0F0F0'
}
const GRIS = 'F2F2F2'
const MARGENES = { top: 60, bottom: 60, left: 80, right: 80 }
import {
  conEscala,
  esc,
  orientacionValidaDocx,
  propiedadesPagina,
} from './orientacionDocx.js'

const ANCHO_TABLA = 10466 // A4 vertical con márgenes de 720 dxa

const run = (text, { bold, italics, color, size } = {}) =>
  new TextRun({ text, font: 'Arial', size: size ?? 18, bold, italics, color })

const parrafo = (texto, opts = {}) =>
  new Paragraph({ alignment: opts.align, children: [run(texto, opts)] })

const parrafosMulti = (texto, opts = {}) =>
  String(texto || '')
    .split('\n')
    .map((l) => parrafo(l, opts))

const celda = ({ children, width, fill, colSpan, rowSpan, vAlign }) =>
  new TableCell({
    children,
    width: width ? { size: esc(width), type: WidthType.DXA } : undefined,
    shading: fill ? { type: ShadingType.CLEAR, color: 'auto', fill } : undefined,
    columnSpan: colSpan,
    rowSpan,
    margins: MARGENES,
    verticalAlign: vAlign ?? VerticalAlign.TOP,
  })

const celdaTexto = (texto, { width, fill, colSpan, rowSpan, bold, size, align } = {}) =>
  celda({ children: parrafosMulti(texto, { bold, size, align }), width, fill, colSpan, rowSpan })

const celdaEncabezado = (texto, width, colSpan) =>
  celda({
    children: [
      new Paragraph({
        alignment: AlignmentType.CENTER,
        children: [run(texto, { bold: true, color: '000000', size: 17 })],
      }),
    ],
    width,
    fill: AZUL,
    colSpan,
    vAlign: VerticalAlign.CENTER,
  })

// ── I. Datos generales ───────────────────────────────────────────────────────
function tablaDatosGenerales(d, cfg) {
  const etiquetaGrado = cfg.programas?.[d.programa]?.etiquetaGrado ?? 'Año'
  const fila = (pares) =>
    new TableRow({
      children: pares.flatMap(([k, v]) => [
        celdaTexto(k, { width: 1700, fill: AZUL_CLARO, bold: true }),
        celdaTexto(v || '', { width: 3533 }),
      ]),
    })
  const filasInstrumento = {
    'plan-semestral-individual': [
      fila([
        ['Estudiante', d.estudiante],
        ['Fecha de nacimiento / edad', d.fecha_nacimiento],
      ]),
      fila([
        ['Diagnóstico', d.diagnostico],
        ['Turno y horario', d.turno],
      ]),
      fila([
        ['Gestión', d.gestion],
        ['Semestre', `${d.semestre}°`],
      ]),
    ],
    'plan-pedagogico-etapas': [
      fila([
        ['Área de aprendizaje', d.areas?.[0]?.area ?? ''],
        ['Programa', d.programa],
      ]),
      fila([
        ['N° de horas pedagógicas mensuales', d.horas_mensuales],
        ['Gestión', d.gestion],
      ]),
    ],
    'pdc-trimestral': [
      fila([
        ['Nivel', d.programa],
        [`${etiquetaGrado} de escolaridad`, d.grado],
      ]),
      fila([
        ['Número de estudiantes', d.num_estudiantes],
        ['Gestión', d.gestion],
      ]),
    ],
    // Fase 3 — instrumentos adicionales de Discapacidad Intelectual.
    'plan-atencion-temprana': [
      fila([
        ['Programa', 'Atención Temprana'],
        ['Estudiante', d.estudiante],
      ]),
      fila([
        ['Fecha de nacimiento / edad', d.fecha_nacimiento],
        ['Diagnóstico', d.diagnostico],
      ]),
      fila([
        ['Gestión', d.gestion],
        ['Semestre', `${d.semestre}°`],
      ]),
    ],
    'tva-semestral': [
      fila([
        ['Programa', 'Transición a la Vida Adulta'],
        ['Número de estudiantes', d.num_estudiantes],
      ]),
      fila([
        ['Gestión', d.gestion],
        ['Semestre', `${d.semestre}°`],
      ]),
    ],
    'iep-anual': [
      fila([
        ['Programa', d.programa],
        ['Currículos de referencia', d.curriculos_referencia],
      ]),
      fila([
        ['Estudiante', d.estudiante],
        ['Fecha de nacimiento / edad', d.fecha_nacimiento],
      ]),
      fila([
        ['Diagnóstico', d.diagnostico],
        ['Gestión', d.gestion],
      ]),
    ],
  }
  // El PDC del IEP lleva los mismos datos generales que el Plan Anual del IEP.
  filasInstrumento['iep-pdc'] = filasInstrumento['iep-anual']
  // El Plan Anual Trimestralizado de DI comparte los datos del PDC (grupal).
  filasInstrumento['plan-anual-di'] = filasInstrumento['pdc-trimestral']
  // El Plan Anual Trimestralizado de Auditiva lleva los mismos datos generales
  // que el PDC trimestral (Nivel · Año de escolaridad · N° estudiantes).
  filasInstrumento['plan-anual-trimestralizado'] = filasInstrumento['pdc-trimestral']
  // El PDC Semestralizado de Física Motora cambia según la modalidad: individual
  // (datos del estudiante) o grupal (programa + n° de estudiantes).
  // Planificación modular de Educación Técnica: programa, especialidad (si la
  // hay) y número de estudiantes.
  filasInstrumento['plan-modular-semestral'] = [
    fila([
      ['Programa', d.programa],
      ['Especialidad', d.especialidad || 'No corresponde'],
    ]),
    fila([
      ['Número de estudiantes', d.num_estudiantes],
      ['Gestión', d.gestion],
    ]),
  ]
  filasInstrumento['pdc-semestral'] =
    d.modalidad === 'Grupal'
      ? [
          fila([
            ['Programa', d.programa],
            ['Número de estudiantes', d.num_estudiantes],
          ]),
          fila([
            ['Gestión', d.gestion],
            ['Semestre', `${d.semestre}°`],
          ]),
        ]
      : [
          fila([
            ['Programa', d.programa],
            ['Estudiante', d.estudiante],
          ]),
          fila([
            ['Fecha de nacimiento / edad', d.fecha_nacimiento],
            ['Diagnóstico', d.diagnostico],
          ]),
          fila([
            ['Gestión', d.gestion],
            ['Semestre', `${d.semestre}°`],
          ]),
        ]
  return new Table({
    width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
    rows: [
      new TableRow({ children: [celdaEncabezado('I. DATOS GENERALES', ANCHO_TABLA, 4)] }),
      fila([
        ['Departamento', d.departamento],
        ['Distrito educativo', d.distrito],
      ]),
      fila([
        ['Centro de Educación Especial', d.unidad_educativa],
        ['Director/a', d.director],
      ]),
      fila([
        ['Maestra/o', d.maestro],
        ['Área de atención', d.area_atencion],
      ]),
      ...(filasInstrumento[cfg.instrumento] ?? filasInstrumento['pdc-trimestral']),
    ],
  })
}

// ── Datos del estudiante con discapacidad visual (Guía 2026, 1.3.1.2) ────────
function tablaDatosEstudianteVisual(d) {
  const fila = (pares) =>
    new TableRow({
      children: pares.flatMap(([k, v]) => [
        celdaTexto(k, { width: 1700, fill: AZUL_CLARO, bold: true }),
        celdaTexto(v || '', { width: 3533 }),
      ]),
    })
  return new Table({
    width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
    rows: [
      new TableRow({
        children: [
          celdaEncabezado('DATOS DEL ESTUDIANTE CON DISCAPACIDAD VISUAL', ANCHO_TABLA, 4),
        ],
      }),
      fila([
        ['Nombres y apellidos', d.estudiante],
        ['Grado de discapacidad visual', d.grado_visual],
      ]),
      fila([
        ['Fecha de nacimiento', d.fecha_nacimiento],
        ['Diagnóstico educativo (resumen)', d.diagnostico],
      ]),
    ],
  })
}

// ── Parrilla del periodo: una fila por área ──────────────────────────────────
// Las columnas las decide el instrumento (cfg.columnas): el PDC lleva las
// cinco, el Plan Anual omite materiales y resultados, la Atención Temprana
// renombra estrategias→Actividades y materiales→Recursos, y el IEP anual añade
// una primera columna CAMPOS.
function tablaDesarrollo(areas, cfg) {
  const campos = camposParrilla(cfg)
  const etiquetaArea = (cfg.nombreSingularArea ?? 'Área').toUpperCase() + 'S'
  const encabezados = [
    ...(cfg.conCampos ? ['CAMPOS'] : []),
    etiquetaArea,
    ...campos.map((c) => etiquetaColumna(cfg, c).toUpperCase()),
  ]
  // Reparto proporcional al peso de cada columna, con suma exacta (ver
  // anchosParrilla en constants/especial.js).
  const ANCHOS = anchosParrilla(cfg, ANCHO_TABLA)
  const iArea = cfg.conCampos ? 1 : 0
  return new Table({
    width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
    rows: [
      new TableRow({
        children: encabezados.map((t, i) => celdaEncabezado(t, ANCHOS[i])),
      }),
      ...areas.map(
        (a) =>
          new TableRow({
            children: [
              ...(cfg.conCampos
                ? [celdaTexto(campoDeArea(a.area), { width: ANCHOS[0], fill: GRIS })]
                : []),
              celdaTexto(a.area, { width: ANCHOS[iArea], bold: true, fill: GRIS }),
              ...campos.map((c, i) => celdaTexto(a[c] || '', { width: ANCHOS[iArea + 1 + i] })),
            ],
          }),
      ),
    ],
  })
}

// ── Plan Anual Trimestralizado (Discapacidad Auditiva, Guía 2026 1.4.1.2):
// una fila por área del Currículo Base, con su campo de saberes ──────────────
function tablaPAT(areas) {
  const ANCHOS = [1300, 1500, 3000, 2300, 2366] // = 10466
  const encabezados = [
    'CAMPOS',
    'ÁREAS',
    'CONTENIDOS Y EJES ARTICULADORES',
    'OBJETIVO HOLÍSTICO',
    'ACTIVIDADES',
  ]
  return new Table({
    width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
    rows: [
      new TableRow({
        children: encabezados.map((t, i) => celdaEncabezado(t, ANCHOS[i])),
      }),
      ...areas.map(
        (a) =>
          new TableRow({
            children: [
              celdaTexto(campoDeArea(a.area), { width: ANCHOS[0], fill: GRIS }),
              celdaTexto(a.area, { width: ANCHOS[1], bold: true, fill: GRIS }),
              celdaTexto(a.contenidos || '', { width: ANCHOS[2] }),
              celdaTexto(a.objetivoHolistico || '', { width: ANCHOS[3] }),
              celdaTexto(a.actividades || '', { width: ANCHOS[4] }),
            ],
          }),
      ),
    ],
  })
}

// ── Planificación modular (Educación Técnica, Guía 2026 1.6.3.5) ────────────
// 1) PLAN SEMESTRAL MODULAR: resumen del semestre con sus módulos.
function tablaSemestralModular(areas) {
  const ANCHOS = [2200, 2800, 3166, 2300] // = 10466
  const encabezados = [
    'MÓDULOS',
    'OBJETIVO HOLÍSTICO DEL MÓDULO',
    'CONTENIDOS DEL MÓDULO',
    'PRODUCTOS DEL MÓDULO',
  ]
  return new Table({
    width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
    rows: [
      new TableRow({ children: encabezados.map((t, i) => celdaEncabezado(t, ANCHOS[i])) }),
      ...areas.map(
        (a) =>
          new TableRow({
            children: [
              celdaTexto(a.area, { width: ANCHOS[0], bold: true, fill: GRIS }),
              celdaTexto(a.objetivoHolistico || '', { width: ANCHOS[1] }),
              celdaTexto(a.contenidos || '', { width: ANCHOS[2] }),
              celdaTexto(a.producto || '', { width: ANCHOS[3] }),
            ],
          }),
      ),
    ],
  })
}

// 2) PLAN MODULAR: el detalle de UN módulo (el maestro presenta dos por semestre).
function tablaPlanModular(a) {
  const ANCHOS = [2400, 2800, 1800, 2000, 1466] // = 10466
  const encabezados = [
    'CONTENIDOS',
    'ORIENTACIONES METODOLÓGICAS',
    'RECURSOS',
    'CRITERIOS DE EVALUACIÓN',
    'PRODUCTO',
  ]
  return new Table({
    width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
    rows: [
      new TableRow({ children: encabezados.map((t, i) => celdaEncabezado(t, ANCHOS[i])) }),
      new TableRow({
        children: [
          celdaTexto(a.contenidos || '', { width: ANCHOS[0] }),
          celdaTexto(a.estrategias || '', { width: ANCHOS[1] }),
          celdaTexto(a.materiales || '', { width: ANCHOS[2] }),
          celdaTexto(a.criterios || '', { width: ANCHOS[3] }),
          celdaTexto(a.producto || '', { width: ANCHOS[4] }),
        ],
      }),
    ],
  })
}

// ── Estrategias metodológicas por etapa (Discapacidad Visual, 1.3.1.4) ───────
function tablaEtapas(etapas) {
  const ANCHOS = [700, 2100, 1900, 1200, 2900, 1666] // = 10466
  const encabezados = [
    'N° DE ETAPA',
    'OBJETIVO POR PRODUCTO',
    'CONTENIDO',
    'TIEMPO',
    'ACTIVIDADES',
    'RESULTADOS',
  ]
  const filas = (etapas ?? []).filter(
    (e) => e?.contenido || e?.objetivoProducto || e?.actividades,
  )
  return new Table({
    width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
    rows: [
      new TableRow({
        children: encabezados.map((t, i) => celdaEncabezado(t, ANCHOS[i])),
      }),
      ...filas.map(
        (e, i) =>
          new TableRow({
            children: [
              celdaTexto(String(i + 1), {
                width: ANCHOS[0],
                bold: true,
                fill: GRIS,
                align: AlignmentType.CENTER,
              }),
              celdaTexto(e.objetivoProducto || '', { width: ANCHOS[1] }),
              celdaTexto(e.contenido || '', { width: ANCHOS[2] }),
              celdaTexto(e.tiempo || '', { width: ANCHOS[3] }),
              celdaTexto(e.actividades || '', { width: ANCHOS[4] }),
              celdaTexto(e.resultados || '', { width: ANCHOS[5] }),
            ],
          }),
      ),
    ],
  })
}

// ── Adaptaciones curriculares por estudiante ─────────────────────────────────
// ── Evaluación cualitativa (Modalidad Directa, Discapacidad Intelectual) ─────
// La R.M. 0186/2024 registra el logro con N.A.O./A.O.C.A./A.O.S.A., no con
// puntaje: por eso estas tablas reemplazan a la escala numérica de Regular en
// el documento que se entrega. Sólo se emiten si el plan las trae (el resto de
// instrumentos de Especial no las usa).

function tablaLineaBase(lineaBase) {
  const filas = (lineaBase ?? []).filter((l) => String(l?.registro ?? '').trim())
  if (filas.length === 0) return null
  const A = [3000, 4200, ANCHO_TABLA - 7200]
  return new Table({
    width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
    rows: [
      new TableRow({
        children: [
          celdaEncabezado('HABILIDAD', A[0]),
          celdaEncabezado('PREGUNTA DE OBSERVACIÓN', A[1]),
          celdaEncabezado('REGISTRO INICIAL', A[2]),
        ],
      }),
      ...filas.map(
        (l) =>
          new TableRow({
            children: [
              celdaTexto(l.habilidad || '', { width: A[0], bold: true, fill: GRIS }),
              celdaTexto(l.pregunta || '', { width: A[1] }),
              celdaTexto(l.registro || '', { width: A[2] }),
            ],
          }),
      ),
    ],
  })
}

// ── Análisis de tarea por pasos ──────────────────────────────────────────────
// Una tabla por rutina. El pie de cada una lleva el apoyo de la rutina completa
// —el del paso que más ayuda necesita— y el paso por donde empezar a enseñar:
// eso es lo que permite verificar un A.O.C.A. y planificar la retirada del
// apoyo, y es la razón de que el instrumento acompañe a la evaluación.

function tablaAnalisisTarea(tarea) {
  const pasos = pasosConContenido(tarea)
  if (pasos.length === 0) return null
  const A = [700, 4200, 2400, ANCHO_TABLA - 7300]
  const { total, independientes } = avanceDeTarea(tarea)
  const critico = pasoCritico(tarea)
  const nivel = nivelApoyoDeTarea(tarea)

  const resumen = [
    `Apoyo de la rutina: ${etiquetaApoyo(nivel) || 'sin observar'}`,
    `${independientes} de ${total} pasos sin ayuda`,
    critico ? `Paso a enseñar: ${critico.numero}` : null,
  ]
    .filter(Boolean)
    .join(' · ')

  return new Table({
    width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
    rows: [
      new TableRow({
        children: [celdaTexto(tarea.tarea || 'Rutina', { colSpan: 4, fill: GRIS, bold: true })],
      }),
      new TableRow({
        children: [
          celdaEncabezado('N°', A[0]),
          celdaEncabezado('PASO (ACCIÓN OBSERVABLE)', A[1]),
          celdaEncabezado('NIVEL DE APOYO', A[2]),
          celdaEncabezado('OBSERVACIÓN', A[3]),
        ],
      }),
      ...pasos.map(
        (p, i) =>
          new TableRow({
            children: [
              celdaTexto(String(i + 1), { width: A[0], align: AlignmentType.CENTER }),
              celdaTexto(p.paso || '', { width: A[1] }),
              celdaTexto(etiquetaApoyo(p.nivelApoyo) || 'Sin observar', { width: A[2] }),
              celdaTexto(p.observacion || '', { width: A[3] }),
            ],
          }),
      ),
      new TableRow({
        children: [celdaTexto(resumen, { colSpan: 4, fill: GRIS, size: 16 })],
      }),
    ],
  })
}

function tablaCriteriosCualitativos(criterios) {
  const filas = (criterios ?? []).filter((c) => String(c?.criterio ?? '').trim())
  if (filas.length === 0) return null
  const A = [3800, 1200, 2200, 1500, ANCHO_TABLA - 8700]
  return new Table({
    width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
    rows: [
      new TableRow({
        children: [
          celdaEncabezado('CRITERIO OBSERVABLE', A[0]),
          celdaEncabezado('DIMENSIÓN', A[1]),
          celdaEncabezado('NIVEL DE APOYO', A[2]),
          celdaEncabezado('INDICADOR', A[3]),
          celdaEncabezado('INSTRUMENTO', A[4]),
        ],
      }),
      ...filas.map((c) => {
        // La generalización sustenta el indicador: va junto al apoyo para que
        // quien revisa el plan pueda verificar por qué corresponde ese código.
        const apoyo = etiquetaApoyo(c.nivelApoyo)
        const gen = `${c.contextos ?? 0} amb. / ${c.personas ?? 0} pers.`
        return new TableRow({
          children: [
            celdaTexto(c.criterio || '', { width: A[0] }),
            celdaTexto(c.dimension || '', { width: A[1], align: AlignmentType.CENTER }),
            celdaTexto(`${apoyo}\n${gen}`, { width: A[2] }),
            celdaTexto(c.indicador || '', {
              width: A[3],
              bold: true,
              align: AlignmentType.CENTER,
            }),
            celdaTexto(c.instrumento || '', { width: A[4] }),
          ],
        })
      }),
    ],
  })
}

function tablaAdaptaciones(adaptaciones) {
  const filas = (adaptaciones?.significativas ?? [])
    .filter((a) => a?.contenido || a?.tipo || a?.adaptacion || a?.criterio)
    .map(
      (a) =>
        new TableRow({
          children: [
            celdaTexto(a.contenido || '', { width: 2600 }),
            celdaTexto(necesidadConCantidad(a), { width: 2600 }),
            celdaTexto(a.adaptacion || '', { width: 2666 }),
            celdaTexto(a.criterio || '', { width: 2600 }),
          ],
        }),
    )
  return new Table({
    width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
    rows: [
      new TableRow({
        children: [
          celdaEncabezado('ADAPTACIONES CURRICULARES O AJUSTES RAZONABLES', ANCHO_TABLA, 4),
        ],
      }),
      new TableRow({
        children: [
          celdaEncabezado('Contenidos', 2600),
          celdaEncabezado('Diagnóstico / condición', 2600),
          celdaEncabezado('Adaptación o ajuste razonable', 2666),
          celdaEncabezado('Criterio de evaluación', 2600),
        ],
      }),
      ...(filas.length > 0
        ? filas
        : [
            new TableRow({
              children: [
                celdaTexto('', { width: 2600 }),
                celdaTexto('', { width: 2600 }),
                celdaTexto('', { width: 2666 }),
                celdaTexto('', { width: 2600 }),
              ],
            }),
          ]),
    ],
  })
}

const limpiar = (s) =>
  String(s || '')
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .replace(/[^a-zA-Z0-9]+/g, '-')
    .replace(/^-+|-+$/g, '')

/**
 * Genera el .docx del PDC especial y devuelve { blob, nombre }.
 * `d`: el payload de aFormatoEspecial() (NuevoPDCEspecial): datos generales +
 * objetivoHolistico + objetivoTrimestre + areas (parrilla o etapas según el
 * instrumento) + adaptaciones.
 */
export async function generarDocxEspecialBlob(d) {
  await ponerColores(d)
  // El layout está escrito en twips de la hoja vertical: ahí la escala
  // vale 1 y el documento sale igual que siempre.
  const orientacion = orientacionValidaDocx(d?.orientacion, 'vertical')
  return conEscala(orientacion, ANCHO_TABLA, () => armarDocxEspecial(d, orientacion))
}

async function armarDocxEspecial(d, orientacion) {
  const cfg = configAtencion(d.area_atencion, d.instrumento)
  const esEtapas = cfg.instrumento === 'plan-pedagogico-etapas'
  const esPAT = cfg.instrumento === 'plan-anual-trimestralizado'
  const esSemestral = cfg.instrumento === 'pdc-semestral'
  const esModular = cfg.instrumento === 'plan-modular-semestral'
  const esDif = cfg.instrumento === 'plan-semestral-individual'
  const { conAdaptaciones } = resolverModalidad(cfg, d.modalidad)
  // Sólo las rutinas con pasos escritos: una rutina a medio empezar no debe
  // salir como tabla vacía en el documento que se entrega firmado.
  const rutinasAnalizadas = (d.analisisTarea ?? []).filter(
    (t) => pasosConContenido(t).length > 0,
  )
  const separador = () => parrafo('', { size: 12 })
  const periodoNum = cfg.periodo === 'semestre' ? d.semestre : d.trimestre
  const periodoNombre = cfg.periodo === 'semestre' ? 'SEMESTRE' : 'TRIMESTRE'
  const objetivoPeriodo =
    d.objetivoTrimestre?.trim() ||
    cfg.objetivoPeriodo ||
    cfg.programas?.[d.programa]?.objetivo ||
    ''
  // Cuando el encabezado ya nombra el instrumento (PAT, PDC semestral y todos
  // los de la Fase 3), la segunda línea es solo el periodo.
  const encabezadoAutodescriptivo = [
    'plan-anual-trimestralizado',
    'pdc-semestral',
    'plan-anual-di',
    'plan-atencion-temprana',
    'iep-anual',
    'iep-pdc',
    'tva-semestral',
  ].includes(cfg.instrumento)
  const subtitulo = esEtapas
    ? 'PLAN PEDAGÓGICO INDIVIDUAL'
    : encabezadoAutodescriptivo
      ? ''
      : esModular
        ? 'PLAN SEMESTRAL MODULAR'
        : esDif
          ? 'PLAN SEMESTRAL'
          : 'PLAN DE DESARROLLO CURRICULAR'
  const sufijoModalidad = esSemestral ? ` · MODALIDAD ${String(d.modalidad || 'Individual').toUpperCase()}` : ''
  const linea2 = subtitulo
    ? `${subtitulo} — ${String(periodoNum)}° ${periodoNombre}${sufijoModalidad}`
    : `${String(periodoNum)}° ${periodoNombre}${sufijoModalidad}`

  const hijos = [
    parrafo(cfg.encabezado, { bold: true, size: 24, align: AlignmentType.CENTER }),
    parrafo(linea2, {
      bold: true,
      size: 20,
      align: AlignmentType.CENTER,
    }),
    separador(),
    tablaDatosGenerales(d, cfg),
    separador(),
    new Table({
      width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
      rows: [
        new TableRow({
          children: [celdaEncabezado('II. OBJETIVO HOLÍSTICO ANUAL', ANCHO_TABLA)],
        }),
        new TableRow({
          children: [
            celdaTexto(d.objetivoHolistico?.trim() || cfg.objetivoAnual, {
              width: ANCHO_TABLA,
            }),
          ],
        }),
        new TableRow({
          children: [
            celdaEncabezado(`OBJETIVO DEL ${String(periodoNum)}° ${periodoNombre}`, ANCHO_TABLA),
          ],
        }),
        new TableRow({
          children: [celdaTexto(objetivoPeriodo, { width: ANCHO_TABLA })],
        }),
      ],
    }),
    separador(),
    ...(esEtapas
      ? [
          tablaDatosEstudianteVisual(d),
          separador(),
          parrafo('III. ESTRATEGIAS METODOLÓGICAS', { bold: true, size: 20 }),
          separador(),
          tablaEtapas(d.areas?.[0]?.etapas),
        ]
      : esPAT
        ? [tablaPAT(d.areas ?? [])]
        : esModular
          ? [
              // Resumen del semestre y, a continuación, el Plan Modular de cada
              // módulo (la Guía pide dos planificaciones modulares por semestre).
              tablaSemestralModular(d.areas ?? []),
              ...(d.areas ?? []).flatMap((a) => [
                separador(),
                parrafo(`PLAN MODULAR — ${a.area} (250 horas)`, { bold: true, size: 20 }),
                parrafo(`OBJETIVO HOLÍSTICO DEL MÓDULO: ${a.objetivoHolistico || ''}`, {
                  size: 17,
                }),
                separador(),
                tablaPlanModular(a),
              ]),
            ]
          : [tablaDesarrollo(d.areas ?? [], cfg)]),
    ...(tablaLineaBase(d.lineaBase)
      ? [
          separador(),
          parrafo('LÍNEA DE BASE FUNCIONAL', { bold: true, size: 20 }),
          tablaLineaBase(d.lineaBase),
        ]
      : []),
    ...(rutinasAnalizadas.length > 0
      ? [
          separador(),
          parrafo('ANÁLISIS DE TAREA POR PASOS', { bold: true, size: 20 }),
          parrafo(
            'El apoyo de la rutina es el del paso que más ayuda necesita: la cadena se domina completa.',
            { size: 15 },
          ),
          ...rutinasAnalizadas.flatMap((t) => [separador(), tablaAnalisisTarea(t)]),
        ]
      : []),
    ...(tablaCriteriosCualitativos(d.criteriosCualitativos)
      ? [
          separador(),
          parrafo('EVALUACIÓN CUALITATIVA — MODALIDAD DIRECTA', { bold: true, size: 20 }),
          parrafo(
            'N.A.O. = No alcanzó los objetivos · A.O.C.A. = Alcanzó con apoyo · A.O.S.A. = Alcanzó sin apoyo (R.M. 0186/2024)',
            { size: 15 },
          ),
          tablaCriteriosCualitativos(d.criteriosCualitativos),
        ]
      : []),
    ...(conAdaptaciones ? [separador(), tablaAdaptaciones(d.adaptaciones)] : []),
    separador(),
    separador(),
    ...(esDif
      ? [
          parrafo(
            'CONCLUSIÓN — EVALUACIÓN DEL ESTADO FINAL: al concluir el proceso se emite un informe fundamentando uno de los estados: no incorporado, retiro o abandono, prosigue o concluido.',
            { italics: true, size: 16 },
          ),
          separador(),
        ]
      : []),
    new Table({
      width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
      rows: [
        new TableRow({
          children: esDif
            ? [
                celdaTexto('FIRMA DEL MAESTRO', { width: 3489, align: AlignmentType.CENTER, bold: true }),
                celdaTexto('FIRMA DEL PADRE DE FAMILIA', { width: 3489, align: AlignmentType.CENTER, bold: true }),
                celdaTexto('FIRMA DEL DIRECTOR', { width: 3488, align: AlignmentType.CENTER, bold: true }),
              ]
            : [
                celdaTexto('FIRMA DEL MAESTRO', { width: 5233, align: AlignmentType.CENTER, bold: true }),
                celdaTexto('FIRMA DEL DIRECTOR', { width: 5233, align: AlignmentType.CENTER, bold: true }),
              ],
        }),
      ],
    }),
  ]

  const doc = new Document({
    styles: { default: { document: { run: { font: 'Arial', size: 18 } } } },
    sections: [
      {
        ...(await encabezadoInstitucional(d)),
        properties: {
          page: propiedadesPagina(orientacion),
        },
        children: hijos,
      },
    ],
  })

  const blob = await Packer.toBlob(doc)
  // Nombres propios de los instrumentos de la Fase 3 (Discapacidad Intelectual).
  const NOMBRES_FASE3 = {
    'plan-anual-di': `Plan_Anual_${limpiar(d.programa)}_${limpiar(d.grado)}_T${d.trimestre ?? 1}.docx`,
    'plan-atencion-temprana': `Plan_Atencion_Temprana_${limpiar(d.estudiante || 'estudiante')}_S${d.semestre ?? 1}.docx`,
    'iep-anual': `IEP_Plan_Anual_${limpiar(d.estudiante || 'estudiante')}_T${d.trimestre ?? 1}.docx`,
    'iep-pdc': `IEP_PDC_${limpiar(d.estudiante || 'estudiante')}_T${d.trimestre ?? 1}.docx`,
    'tva-semestral': `Plan_TVA_S${d.semestre ?? 1}_${limpiar(d.gestion || '')}.docx`,
  }
  const nombre =
    NOMBRES_FASE3[cfg.instrumento] ??
    (esEtapas
      ? `Plan_Pedagogico_Visual_${limpiar(d.estudiante || 'estudiante')}_S${d.semestre ?? 1}.docx`
      : esPAT
        ? `PAT_Auditiva_${limpiar(d.programa)}_${limpiar(d.grado)}_T${d.trimestre ?? 1}.docx`
        : esModular
          ? `Plan_Modular_${limpiar(d.especialidad || d.programa)}_S${d.semestre ?? 1}.docx`
          : esSemestral
            ? `PDC_Fisica_${limpiar(d.modalidad || 'Individual')}_${limpiar(d.programa)}_S${d.semestre ?? 1}.docx`
            : esDif
              ? `Plan_Semestral_Dificultades_${limpiar(d.estudiante || 'estudiante')}_S${d.semestre ?? 1}.docx`
              : // El grado no se pide en todas las atenciones: sin él el nombre
                // salía con el hueco («…Discapacidad-Intelectual__T1.docx»).
                `${['PDC', 'Especial', limpiar(d.programa), limpiar(d.grado)].filter(Boolean).join('_')}_T${d.trimestre ?? 1}.docx`)
  return { blob, nombre }
}

export async function generarYDescargarDocxEspecial(datos) {
  const { blob, nombre } = await generarDocxEspecialBlob(datos)
  descargarArchivo(blob, nombre)
}
