import { marcaDeAguaEnTodasLasHojas } from './marcaDeAguaPdf.js'
import { COMPRIMIR } from './pdfComprimido.js'
import { LEYENDA_ADAPTADA, marcaAdaptada } from './neeCuaderno.js'
import { jsPDF } from 'jspdf'
import autoTable from 'jspdf-autotable'
import { COLUMNAS_FIJAS_SER, ESCALA_CUALITATIVA, PESOS, evaluacionCualitativa, puntajeAsistencia, valoracionCualitativa } from './cuadernoPDC.js'
import { claveEstudiante, esMarca } from './asistenciaCuaderno.js'
import { marcaDelDia, notasSinClases } from './diasSinClases.js'
import { LEYENDA_EXTRA, clasesExtraDelCurso, fechaLargaExtra, marcaImpresaExtra, resumenClaseExtra, textoComoFue, textoHora, textoMotivoExtra } from './clasesExtra.js'
import { clasesDelPeriodo, idDelMes, rotuloDeClase, rotulosDelRegistro } from './clasesDelMes.js'
import { comoSeMarca } from './productosEvaluables.js'
import { casillasDelRegistro, textoDeMarca } from './notasDeClase.js'
import { PUNTOS_FICHA, combinarCasillas, tablaFicha, valorDeCasilla } from './registroEnPapel.js'
import { indicadoresAutoevaluacion } from './evaluacion.js'
import { desdeISO } from './calendarioEscolar.js'
import { avisoCarga, bloquesDeCurso, nombreDia, periodosSemana, rejillaHorario } from './horarioCuaderno.js'
import { paletaDe, quiereColor, tinte } from './paletaDocumentos.js'

/**
 * El PDF del cuaderno pedagógico, con el formato de los registros reales.
 *
 * POR QUÉ. El cuaderno de 7 cursos salía en 86 páginas A4: los tres trimestres
 * aunque el maestro empezara en el tercero, una sección por tipo (asistencia,
 * evaluación, avance) con los cursos partidos entre páginas, cabeceras que
 * ocupaban un tercio de la hoja y criterios en letra de 4 puntos. El usuario
 * compartió el registro que usa su unidad educativa: UNA hoja carta por curso y
 * trimestre con la asistencia y las notas juntas. Ése es el modelo.
 *
 * El orden es por curso —cada curso con su filiación, sus registros, su avance y
 * su centralizador—, que es como el maestro lo imprime y lo archiva.
 *
 * Unidades en milímetros. La fuente estándar del PDF no trae «→» ni «☐»: no se
 * usan (desordenan la línea entera).
 */

export const HOJAS = {
  carta: { format: 'letter', nombre: 'Carta' },
  oficio: { format: [215.9, 355.6], nombre: 'Oficio' },
  a4: { format: 'a4', nombre: 'A4' },
}

const M = 7 // margen
const COLOR = {
  // Formal y en grises (pedido del usuario, 08-11-2026): antes la banda era
  // amarilla y las cabeceras verdes, como el registro impreso; en fotocopia el
  // color salía como manchas. Los nombres se conservan para no tocar cada hoja.
  titulo: [30, 30, 30], // la doble raya bajo el título
  tituloTexto: [20, 20, 20],
  cabecera: [236, 236, 236],
  grupo: [218, 218, 218],
  promedio: [240, 240, 240],
  nota: [226, 226, 226],
  texto: [31, 41, 55],
  linea: [140, 140, 140],
  raya: [248, 248, 248],
  suave: [110, 118, 130],
}

// Blanco y negro o a color (09-11-2026, `paletaDocumentos.js`): cada documento
// pone su paleta al empezar. Se cambian los arreglos en su lugar porque las
// hojas los leen por referencia.
const GRISES_CUADERNO = Object.fromEntries(Object.entries(COLOR).map(([k, v]) => [k, [...v]]))
function colorearCuaderno(identidad) {
  const p = quiereColor(identidad) ? paletaDe(identidad) : null
  const c = p?.tinta
  const nuevo = p
    ? {
        ...GRISES_CUADERNO,
        titulo: c,
        tituloTexto: c,
        cabecera: p.cabecera,
        grupo: tinte(c, 0.28),
        promedio: p.fondo,
        nota: tinte(c, 0.2),
        linea: p.linea,
        raya: tinte(c, 0.04),
      }
    : GRISES_CUADERNO
  for (const k of Object.keys(COLOR)) COLOR[k].splice(0, 3, ...nuevo[k])
}

const MESES = ['ENERO', 'FEBRERO', 'MARZO', 'ABRIL', 'MAYO', 'JUNIO', 'JULIO', 'AGOSTO', 'SEPTIEMBRE', 'OCTUBRE', 'NOVIEMBRE', 'DICIEMBRE']
const DIAS = ['Do', 'Lu', 'Ma', 'Mi', 'Ju', 'Vi', 'Sá']
const ORDINAL_PERIODO = { 1: 'PRIMER', 2: 'SEGUNDO', 3: 'TERCER' }

const txt = (v) => String(v ?? '').trim()
const ddmm = (iso) => {
  const d = desdeISO(iso)
  return d ? `${String(d.getDate()).padStart(2, '0')}/${String(d.getMonth() + 1).padStart(2, '0')}` : ''
}
const nombrePeriodo = (periodo) => {
  const n = Number(String(periodo?.id ?? '').match(/\d+/)?.[0])
  const tipo = /semestre/.test(periodo?.id ?? '') ? 'SEMESTRE' : 'TRIMESTRE'
  return `${ORDINAL_PERIODO[n] ?? n} ${tipo}`
}
const cursoCorto = (g) => (g.grade && g.grade !== 'PENDIENTE' ? `${g.grade}° ${g.parallel === 'PENDIENTE' ? '' : g.parallel}`.trim() : g.label)
const RANGO_NIVEL = (nivel) => {
  const n = txt(nivel).toLowerCase()
  if (n.includes('inicial')) return 0
  if (n.includes('primari')) return 1
  if (n.includes('secundari')) return 2
  return 3
}
const edadDe = (fechaNac, gestion) => {
  const y = String(fechaNac ?? '').match(/(\d{4})/)
  const e = y ? Number(gestion) - Number(y[1]) : 0
  return e > 0 && e < 120 ? String(e) : ''
}

/**
 * El reparto del ancho de la hoja de registro. Puro, para probarlo sin dibujar.
 *
 * Todo va en UNA hoja por curso y trimestre (pedido del usuario, 29-12-2026:
 * «que también entren en una sola hoja los cursos con clase diaria y la
 * autoevaluación»). Por eso se prueba de más holgado a más apretado:
 *  1. medidas normales, fechas de 3 mm;
 *  2. nombre y casillas más angostos, fechas de 2,6 mm (2 clases por semana);
 *  3. todo al mínimo y fechas hasta de 1,5 mm (clase diaria: ~65 fechas en carta);
 *  4. si aun así no entra, se quitan las frases de la autoevaluación (que vuelven
 *     a su hoja) y, por último, la asistencia va en hojas por mes.
 * Con `frases` (las de la ficha de autoevaluación), la hoja lleva una casilla por
 * frase y la suma, antes de la nota de 5 puntos.
 */
export const FECHA_MINIMA = 1.5
export function disenoRegistro({ anchoUtil, nFechas, criterios, frases = 0 }) {
  // 5 casillas en Saber y Hacer aunque el PDC traiga menos criterios: el maestro
  // suma evaluaciones durante el trimestre y en carta sobra ancho (pedido del usuario).
  const minimos = { ser: 2, saber: 5, hacer: 5 }
  const dims = ['ser', 'saber', 'hacer'].map((clave) => {
    const lista = criterios?.[clave] ?? []
    const n = Math.max(lista.length, minimos[clave])
    const items = Array.from({ length: n }, (_, i) => lista[i] ?? '')
    return {
      clave,
      nombre: clave.toUpperCase(),
      peso: PESOS[clave],
      // El SER abre con Asistencia y Participación; después, los criterios de Ser.
      items: clave === 'ser' ? [...COLUMNAS_FIJAS_SER.map((c) => `${c.etiqueta} (10 PTS)`), ...items] : items,
    }
  })
  const k = dims.reduce((s, d) => s + d.items.length, 0)
  const NORMAL = { num: 6, nombre: 52, resumen: 4.3, item: 5, prom: 6.3, auto: 6, nota: 7.5, valor: 6.5, frase: 3.4, suma: 4.4 }
  const APRETADO = { ...NORMAL, nombre: 44, item: 4.4 }
  const MINIMO = { num: 5, nombre: 38, resumen: 3.6, item: 3.8, prom: 5.6, auto: 5, nota: 6.2, valor: 5.6, frase: 3, suma: 3.8 }
  const intentar = (nFrases) => {
    const fijoDe = (W) =>
      W.num + W.nombre + 4 * W.resumen + k * W.item + 3 * W.prom + W.auto + W.nota + W.valor + (nFrases ? nFrases * W.frase + W.suma : 0)
    const cabe = (W, min) => nFechas * min <= anchoUtil - fijoDe(W)
    const pasos = [
      [NORMAL, 3],
      [APRETADO, 3],
      [APRETADO, 2.6],
      [MINIMO, 2.6],
      [MINIMO, FECHA_MINIMA],
    ]
    const paso = nFechas > 0 ? pasos.find(([W, min]) => cabe(W, min)) : null
    return { paso, fijoDe }
  }
  let nFrases = frases
  let { paso, fijoDe } = intentar(nFrases)
  if (!paso && nFrases) {
    nFrases = 0
    ;({ paso, fijoDe } = intentar(0))
  }
  const fechasEnHoja = Boolean(paso)
  const W = { ...(paso?.[0] ?? (frases ? MINIMO : NORMAL)) }
  // Sin fechas en la hoja, las frases entran igual (el ancho sobra).
  if (!fechasEnHoja && frases) nFrases = frases
  const nF = fechasEnHoja ? nFechas : 0
  let anchoFecha = fechasEnHoja ? paso[1] : 0
  let sobrante = anchoUtil - fijoDe(W) - nF * anchoFecha
  if (!fechasEnHoja && frases) sobrante = anchoUtil - (fijoDe(W) + nFrases * W.frase + W.suma)
  const tomar = (quiero) => {
    const x = Math.max(0, Math.min(sobrante, quiero))
    sobrante -= x
    return x
  }
  // El sobrante se reparte por turnos, para que nada quede apretado mientras otra
  // columna sobra: fechas, casillas, nombre, fechas otra vez, nombre, casillas.
  const fechasHasta = (mm) => {
    if (nF) anchoFecha += tomar((mm - anchoFecha) * nF) / nF
  }
  fechasHasta(2.6)
  // Lo que se achicó al mínimo vuelve a su medida antes que nada más.
  const veces = { num: 1, resumen: 4, prom: 3, auto: 1, nota: 1, valor: 1, suma: 1 }
  for (const [c, x] of Object.entries(veces)) W[c] += tomar((APRETADO[c] - W[c]) * x) / x
  if (nFrases) W.frase += tomar((APRETADO.frase - W.frase) * nFrases) / nFrases
  fechasHasta(3.2)
  W.item += tomar((NORMAL.item - W.item) * k) / k
  W.nombre += tomar(NORMAL.nombre - W.nombre)
  fechasHasta(4)
  W.nombre += tomar(66 - W.nombre)
  fechasHasta(5.5)
  W.nombre += tomar(80 - W.nombre)
  W.item += tomar(4 * k) / k
  return { dims, fechasEnHoja, anchoFecha, W, frases: nFrases }
}

/** Una línea bajo la última tabla dibujada (o al pie de la hoja, si no cabe). */
function notaAlPie(doc, texto) {
  const alto = doc.internal.pageSize.getHeight()
  doc.setFont('helvetica', 'italic')
  doc.setFontSize(6)
  doc.setTextColor(...COLOR.texto)
  doc.text(txt(texto), M, Math.min((doc.lastAutoTable?.finalY ?? alto) + 3.5, alto - 4))
  doc.setFont('helvetica', 'normal')
}

const LEYENDA_PERMISO = 'L* licencia con la foto del permiso guardada en el cuaderno'

/** «SC 23/10: Reunión extraordinaria · …»: el motivo de cada día sin clases de la hoja. */
const pieSinClases = (fechas, dias) =>
  notasSinClases(fechas, dias)
    .map((x) => `SC ${ddmm(x.fecha)}: ${x.texto}`)
    .join('   ·   ')

function bandaTitulo(doc, titulo, subtitulo = '') {
  const ancho = doc.internal.pageSize.getWidth()
  // Título con serifa sobre doble raya, como los documentos oficiales; ocupa
  // el mismo alto que la banda de antes para no correr nada de la hoja.
  doc.setFont('times', 'bold')
  doc.setFontSize(13)
  doc.setTextColor(...COLOR.tituloTexto)
  doc.text(titulo, ancho / 2, M + 5.2, { align: 'center', charSpace: 0.8 })
  doc.setDrawColor(...COLOR.titulo)
  doc.setLineWidth(0.5)
  doc.line(M, M + 7.2, ancho - M, M + 7.2)
  doc.setLineWidth(0.15)
  doc.line(M, M + 8, ancho - M, M + 8)
  if (subtitulo) {
    doc.setFont('helvetica', 'normal')
    doc.setTextColor(...COLOR.suave)
    // La leyenda del registro no entraba en una línea y salía cortada por los
    // dos lados (09-10-2026): se achica hasta 5,4 pt y, si aun así no entra,
    // va en dos líneas.
    const disponible = ancho - 2 * M
    let tam = 6.5
    doc.setFontSize(tam)
    while (tam > 5.4 && doc.getTextWidth(subtitulo) > disponible) doc.setFontSize((tam -= 0.2))
    const lineas = doc.getTextWidth(subtitulo) > disponible ? doc.splitTextToSize(subtitulo, disponible) : [subtitulo]
    doc.text(lineas, ancho / 2, M + 11, { align: 'center', lineHeightFactor: 1.1 })
    return M + 13 + (lineas.length - 1) * tam * 0.3528 * 1.1
  }
  return M + 10
}

/** Texto vertical dentro de una celda, en hasta dos renglones, recortado si no entra. */
function textoVertical(doc, texto, cell, { tamano = 5, negrita = false } = {}) {
  const t = txt(texto)
  if (!t) return
  doc.setFont('helvetica', negrita ? 'bold' : 'normal')
  doc.setFontSize(tamano)
  doc.setTextColor(...COLOR.texto)
  const largo = cell.height - 2
  const altoLinea = (tamano * 0.3528) * 1.15
  const renglones = Math.max(1, Math.min(2, Math.floor((cell.width - 0.6) / altoLinea)))
  let lineas = doc.splitTextToSize(t, largo)
  if (lineas.length > renglones) {
    lineas = lineas.slice(0, renglones)
    lineas[renglones - 1] = `${lineas[renglones - 1].replace(/\s*\S{0,3}$/, '')}…`
  }
  const bloque = lineas.length * altoLinea
  lineas.forEach((l, i) => {
    const x = cell.x + cell.width / 2 - bloque / 2 + altoLinea * (i + 0.8)
    doc.text(l, x, cell.y + cell.height - 1, { angle: 90 })
  })
}

function infoCurso(curso, config) {
  return [
    `UNIDAD EDUCATIVA: ${txt(config.institucion) || '________________'}`,
    `NIVEL: ${txt(curso.level)}   TURNO: ${txt(curso.shift) === 'PENDIENTE' ? '______' : txt(curso.shift)}`,
    `GESTIÓN: ${txt(config.gestion)}   CÓD. SIE: ${txt(config.codigo) || '________'}`,
    `CAMPO: ${txt(config.campo) || '________________'}`,
    `ÁREA: ${txt(config.area) || '________________'}`,
    `CURSO: ${cursoCorto(curso)}`,
    `MAESTRO(A): ${txt(config.maestro) || '________________'}`,
    `DIRECTOR(A): ${txt(config.director) || '________________'}`,
  ].join('\n')
}

const ESCALA = ESCALA_CUALITATIVA.map((e) => `${e.sigla} ${e.desde ? `${e.desde}-${e.hasta}` : `hasta ${e.hasta}`}`).join(' · ')

/**
 * Lo que ya se pasó por la app para un estudiante: sus marcas por fecha, sus
 * totales y la nota de asistencia. Vacío si el maestro todavía no pasó lista.
 */
function asistenciaDe(marcasCurso, estudiante, curso, fechas, diasSinClases = {}, permisos = {}) {
  const clave = claveEstudiante(estudiante, curso)
  // Un día sin clases sale «SC» y no cuenta: ni falta ni asistencia.
  const marcas = fechas.map((f) => {
    const m = marcasCurso?.[f]?.[clave]
    return marcaDelDia(esMarca(m) ? m : '', f, diasSinClases)
  })
  const cuantas = (x) => marcas.filter((m) => m === x).length
  const clases = marcas.filter((m) => esMarca(m)).length
  return {
    // «L*»: la licencia tiene la foto de su permiso guardada (29-10-2026). Sólo
    // cambia lo impreso; las cuentas siguen con la L.
    marcas: marcas.map((m, i) => (m === 'L' && permisos?.[`${curso.id}|${fechas[i]}|${clave}`] ? 'L*' : m)),
    L: cuantas('L'),
    F: cuantas('F'),
    R: cuantas('R'),
    A: cuantas('A'),
    clases,
    nota: clases ? puntajeAsistencia({ clases, faltas: cuantas('F'), retrasos: cuantas('R') }) : null,
  }
}

/** La hoja de registro de un curso en un periodo: asistencia y evaluación juntas. */
function paginaRegistro(doc, { curso, periodo, fechas, plan, clases = [], config, marcasCurso, casillasDe, marcaDe = () => '', conAutoevaluacion = false, notaAutoDe = () => null }) {
  const ancho = doc.internal.pageSize.getWidth()
  const alto = doc.internal.pageSize.getHeight()
  // Con evidencias (EF 4°-6°), el Saber y el Hacer son las 5 casillas por tipo
  // de evidencia; sin ellas, los criterios de los PDC.
  const criterios = rotulosDelRegistro(plan, clases)
  // Las frases de la ficha de autoevaluación van en la misma hoja (29-12-2026).
  const frasesAuto = conAutoevaluacion ? indicadoresAutoevaluacion(config.area) : []
  const codigosAuto = frasesAuto.map((f, i) => `${f.dimension === 'Convivencia' ? 'C' : 'P'}${(i % 3) + 1}`)
  const d = disenoRegistro({ anchoUtil: ancho - 2 * M, nFechas: fechas.length, criterios, frases: frasesAuto.length })
  const conFrases = d.frases > 0
  const titulo = `REGISTRO DE EVALUACIÓN (${nombrePeriodo(periodo)})`
  const conAdaptada = curso.students.some((s) => marcaDe(s, curso))
  const leyenda = `A asistió · F falta · L licencia · R retraso · SC sin clases   |   Asistencia sobre 10: L no descuenta, 3 R = 1 F   |   ${
    criterios?.porEvidencias
      ? 'Saber y Hacer: cada casilla es el promedio de los trabajos de su criterio (agrupados por PDC si no entran)'
      : 'Cada criterio sobre el puntaje de su dimensión'
  }; la dimensión es el promedio   |   ${ESCALA}`
  const y0 = bandaTitulo(doc, titulo, leyenda)

  // Columnas, en orden, con su ancho y su rótulo vertical.
  const cols = [{ w: d.W.num }, { w: d.W.nombre }]
  const vertical = {} // índice de columna → rótulo de la fila alta
  const tipo = {} // índice → 'prom' | 'nota' | 'valor' (para el color)
  const fechasHoja = d.fechasEnHoja ? fechas : []
  let conPermiso = false
  fechasHoja.forEach((f) => {
    const dia = DIAS[desdeISO(f)?.getDay() ?? 0]
    vertical[cols.length] = `${ddmm(f)} ${dia}`
    cols.push({ w: d.anchoFecha })
  })
  ;['Faltas con licencia', 'Faltas sin licencia', 'Retrasos', 'Asistencias'].forEach((r) => {
    vertical[cols.length] = r
    cols.push({ w: d.W.resumen })
  })
  const inicioEval = cols.length
  const primeraDe = {} // dimensión → índice de su primera casilla de criterio
  const promedioDe = {}
  d.dims.forEach((dim) => {
    primeraDe[dim.clave] = cols.length + (dim.clave === 'ser' ? COLUMNAS_FIJAS_SER.length : 0)
    dim.items.forEach((item, i) => {
      vertical[cols.length] = item
      if (dim.clave === 'ser' && i < COLUMNAS_FIJAS_SER.length) tipo[cols.length] = 'fija'
      cols.push({ w: d.W.item })
    })
    promedioDe[dim.clave] = cols.length
    vertical[cols.length] = `PROMEDIO ${dim.nombre} (${dim.peso} PTS)`
    tipo[cols.length] = 'prom'
    cols.push({ w: d.W.prom })
  })
  const inicioFrases = cols.length
  if (conFrases) {
    codigosAuto.forEach((c, i) => {
      vertical[cols.length] = `${c} ${frasesAuto[i].texto}`
      cols.push({ w: d.W.frase })
    })
    vertical[cols.length] = `SUMA (0-${PUNTOS_FICHA})`
    cols.push({ w: d.W.suma })
  }
  const colAuto = cols.length
  if (conFrases) vertical[colAuto] = 'NOTA (5 PTS)'
  cols.push({ w: d.W.auto })
  const colNota = cols.length
  tipo[colNota] = 'nota'
  cols.push({ w: d.W.nota })
  const colValor = cols.length
  tipo[colValor] = 'valor'
  cols.push({ w: d.W.valor })
  const nEval = inicioFrases - inicioEval

  const altoFilaAlta = criterios ? 36 : 26

  // Meses sobre las fechas.
  const meses = []
  fechasHoja.forEach((f) => {
    const m = MESES[desdeISO(f).getMonth()]
    if (meses.at(-1)?.m === m) meses.at(-1).n += 1
    else meses.push({ m, n: 1 })
  })

  // Con las frases, la columna de los 5 puntos lleva su rótulo abajo, como las demás.
  const hastaFila = conFrases ? colAuto + 1 : colAuto
  const grupo = (content, colSpan, extra = {}) => ({ content, colSpan, styles: { fillColor: COLOR.grupo, fontStyle: 'bold', halign: 'center', ...extra } })
  const head = [
    [
      { content: infoCurso(curso, config), colSpan: 2, rowSpan: 3, styles: { halign: 'left', valign: 'top', fontSize: 6, fontStyle: 'normal', fillColor: [255, 255, 255] } },
      grupo(d.fechasEnHoja ? 'ASISTENCIA' : 'ASISTENCIA (detalle por mes al final)', fechasHoja.length + 4),
      grupo('EVALUACIÓN MAESTRO(A)', nEval),
      grupo(conFrases ? 'AUTOEVALUACIÓN' : 'EST.', conFrases ? colAuto - inicioFrases + 1 : 1, conFrases ? { fontSize: 4.8 } : {}),
      { content: '', rowSpan: 4, styles: { fillColor: COLOR.nota } },
      { content: '', rowSpan: 4, styles: { fillColor: COLOR.nota } },
    ],
    [
      ...meses.map((x) => grupo(x.n >= 3 ? x.m : x.m.slice(0, 3), x.n, { fontSize: 4.8 })),
      grupo('AUS.', 2, { fontSize: 4.8 }),
      grupo('ASIST.', 2, { fontSize: 4.8 }),
      ...d.dims.map((dim) => grupo(dim.nombre, dim.items.length + 1)),
      ...(conFrases ? [grupo('S · A · N', colAuto - inicioFrases, { fontSize: 4.6 }), grupo('', 1)] : [{ content: '', rowSpan: 3 }]),
    ],
    // La fila de rótulos verticales va SIN celdas que abarquen varias filas: con
    // ellas autoTable reparte la altura sobrante entre las filas de arriba y los
    // rótulos quedan cortos. Debajo, una fila fina con «N°» y el nombre.
    cols.slice(2, hastaFila).map((_, i) => ({ content: '', styles: tipo[i + 2] === 'prom' ? { fillColor: COLOR.promedio } : {} })),
    ['N°', { content: 'APELLIDOS Y NOMBRES', styles: { halign: 'center' } }, ...cols.slice(2, hastaFila).map((_, i) => ({ content: '', styles: tipo[i + 2] === 'prom' ? { fillColor: COLOR.promedio } : {} }))],
  ]

  const n = curso.students.length || 1
  // Las filas de grupo miden algo más que su mínimo (texto y relleno): se cuenta
  // con holgura para que el último estudiante no salte solo a otra hoja.
  const altoCabecera = 6 + 6 + altoFilaAlta + 5
  const disponible = alto - y0 - altoCabecera - 12 - (conFrases ? 6 : 0)
  const altoFila = Math.max(3.3, Math.min(4.8, disponible / n))
  const fuente = altoFila < 3.8 ? 5.6 : 6.3
  // El nombre más largo entra entero: con muchas fechas la columna se angosta y
  // la letra baja lo necesario (nunca de 4,6 pt) en vez de cortar el apellido.
  doc.setFont('helvetica', 'normal')
  const unidadesMax = Math.max(1, ...curso.students.map((s) => doc.getStringUnitWidth(txt(s.name + marcaDe(s, curso)))))
  const fuenteNombre = Math.max(4.6, Math.min(fuente, ((d.W.nombre - 1.2) * doc.internal.scaleFactor) / unidadesMax))

  autoTable(doc, {
    startY: y0,
    margin: { left: M, right: M, top: M + 13, bottom: 9 },
    theme: 'grid',
    tableWidth: cols.reduce((s, c) => s + c.w, 0),
    head,
    body: curso.students.map((s, i) => {
      const fila = [i + 1, s.name + marcaDe(s, curso), ...Array(cols.length - 2).fill('')]
      const a = asistenciaDe(marcasCurso, s, curso, fechasHoja, config.diasSinClases, config.permisosConFoto)
      if (a.marcas.includes('L*')) conPermiso = true
      // Las marcas ya pasadas por la app se imprimen; lo que falte queda en
      // blanco para llenarlo a mano, como siempre.
      a.marcas.forEach((m, k) => { fila[2 + k] = m })
      const base = 2 + fechasHoja.length
      if (a.clases) {
        fila[base] = a.L || ''
        fila[base + 1] = a.F || ''
        fila[base + 2] = a.R || ''
        fila[base + 3] = a.A || ''
        if (a.nota !== null) fila[inicioEval] = a.nota
      }
      // Cada casilla de criterio con el promedio de sus notas (sólo de los meses
      // confirmados). El promedio de Ser queda a mano: lleva la Participación,
      // que se pone a mano.
      // Con lo pasado del papel también la Participación, la autoevaluación y,
      // si está todo, la nota del trimestre (ver lib/registroEnPapel.js).
      const c = casillasDe?.(s, a.nota)
      if (c) {
        for (const dim of ['ser', 'saber', 'hacer']) {
          for (const [k, v] of Object.entries(c[dim] ?? {})) fila[primeraDe[dim] + Number(k)] = v
          if (c.promedio[dim] !== null && c.promedio[dim] !== undefined) fila[promedioDe[dim]] = c.promedio[dim]
        }
        if (c.participacion !== null && c.participacion !== undefined) fila[inicioEval + 1] = c.participacion
        if (c.auto !== null && c.auto !== undefined) fila[colAuto] = c.auto
      }
      if (conFrases && (fila[colAuto] === '' || fila[colAuto] === undefined)) {
        const auto = notaAutoDe(s)
        if (auto !== null && auto !== undefined) fila[colAuto] = auto
      }
      if (c) {
        if (c.nota !== null && c.nota !== undefined) {
          fila[colNota] = c.nota
          fila[colValor] = valoracionCualitativa(c.nota)
        }
      }
      return fila
    }),
    showHead: 'everyPage',
    rowPageBreak: 'avoid',
    styles: { fontSize: fuente, cellPadding: 0.5, lineColor: COLOR.linea, lineWidth: 0.1, textColor: COLOR.texto, valign: 'middle', halign: 'center', minCellHeight: altoFila, overflow: 'ellipsize' },
    headStyles: { fillColor: COLOR.cabecera, textColor: COLOR.texto, fontStyle: 'bold', fontSize: 5.4, minCellHeight: 4.2 },
    alternateRowStyles: { fillColor: COLOR.raya },
    columnStyles: Object.fromEntries(
      cols.map((c, i) => [
        i,
        {
          cellWidth: c.w,
          ...(i === 1 ? { halign: 'left', fontSize: fuenteNombre } : {}),
          // Clase diaria: la casilla de la fecha mide ~1,5 mm y la letra va sin relleno.
          ...(i >= 2 && i < 2 + fechasHoja.length && d.anchoFecha < 2.4 ? { fontSize: 4.3, cellPadding: 0, overflow: 'visible' } : {}),
        },
      ]),
    ),
    didParseCell: (data) => {
      if (data.section === 'head' && data.row.index === 2) data.cell.styles.minCellHeight = altoFilaAlta
      if (data.section === 'head' && data.row.index === 3) data.cell.styles.minCellHeight = 3.6
      if (data.section === 'body') {
        if (tipo[data.column.index] === 'prom') data.cell.styles.fillColor = COLOR.promedio
        if (tipo[data.column.index] === 'nota') data.cell.styles.fillColor = COLOR.nota
      }
    },
    didDrawCell: (data) => {
      if (data.section !== 'head') return
      const c = data.column.index
      if (data.row.index === 2 && vertical[c] !== undefined) {
        const esFecha = c >= 2 && c < 2 + fechasHoja.length
        // Con clase diaria la fecha mide menos de 2 mm: la letra baja para que entre.
        const chica = esFecha && d.anchoFecha < 2.4 ? 3.9 : null
        textoVertical(doc, vertical[c], data.cell, { tamano: chica ?? (esFecha || tipo[c] === 'prom' || tipo[c] === 'fija' ? 4.8 : 4.6), negrita: tipo[c] === 'prom' || tipo[c] === 'fija' || c === colAuto })
      }
      if (!conFrases && data.row.index === 1 && c === colAuto) textoVertical(doc, 'AUTOEVALUACIÓN (5 PTS)', data.cell, { tamano: 5, negrita: true })
      if (data.row.index === 0 && c === colNota) textoVertical(doc, 'NOTA TRIMESTRAL (100 PTS)', data.cell, { tamano: 5.4, negrita: true })
      if (data.row.index === 0 && c === colValor) textoVertical(doc, 'VALORACIÓN', data.cell, { tamano: 5.4, negrita: true })
    },
    didDrawPage: (data) => {
      if (data.pageNumber > 1) bandaTitulo(doc, titulo, `${leyenda}   ·   ${curso.label} (continuación)`)
    },
  })
  const pie = [conAdaptada ? LEYENDA_ADAPTADA : '', conPermiso ? LEYENDA_PERMISO : '', pieSinClases(fechasHoja, config.diasSinClases)].filter(Boolean).join('   ·   ')
  if (pie) notaAlPie(doc, pie)
  if (conFrases) pieAutoevaluacion(doc, frasesAuto, codigosAuto, pie ? 3 : 0)
  return { fechasEnHoja: d.fechasEnHoja, conAutoevaluacion: conFrases }
}

/** Las frases de la ficha y la cuenta de la nota, en letra chica bajo el registro. */
function pieAutoevaluacion(doc, frases, codigos, corrimiento = 0) {
  const ancho = doc.internal.pageSize.getWidth()
  const alto = doc.internal.pageSize.getHeight()
  const cuenta = tablaFicha()
    .map((t) => `${t.desde === t.hasta ? t.desde : `${t.desde}-${t.hasta}`}=${t.nota}`)
    .join(' · ')
  const texto = `AUTOEVALUACIÓN (S Siempre = 2 · A A veces = 1 · N Aún no = 0; suma de 0 a ${PUNTOS_FICHA}; nota sobre 5: ${cuenta}):   ${frases
    .map((f, i) => `${codigos[i]} ${f.texto}`)
    .join('   ·   ')}`
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(5.2)
  doc.setTextColor(...COLOR.suave)
  const lineas = doc.splitTextToSize(texto, ancho - 2 * M)
  const y = Math.min((doc.lastAutoTable?.finalY ?? alto) + 3.5 + corrimiento, alto - 3 - (lineas.length - 1) * 2.2)
  doc.text(lineas, M, y, { lineHeightFactor: 1.2 })
}

/** Asistencia de un mes, cuando las fechas no caben en la hoja de registro. */
function paginasAsistenciaMensual(doc, { curso, periodo, fechas, config, formato, marcasCurso }) {
  const porMes = new Map()
  fechas.forEach((f) => {
    const m = desdeISO(f).getMonth()
    if (!porMes.has(m)) porMes.set(m, [])
    porMes.get(m).push(f)
  })
  for (const [mes, lista] of porMes) {
    let conPermiso = false
    doc.addPage(formato, 'landscape')
    const y0 = bandaTitulo(doc, `CONTROL DE ASISTENCIA · ${MESES[mes]} (${nombrePeriodo(periodo)})`, `${config.institucion || ''} · ${config.area || ''} · ${curso.label} · A asistió · F falta · L licencia · R retraso · SC sin clases`)
    const ancho = doc.internal.pageSize.getWidth() - 2 * M
    const wFecha = Math.min(7, (ancho - 6 - 60 - 4 * 6) / lista.length)
    autoTable(doc, {
      startY: y0,
      margin: { left: M, right: M, top: M + 13, bottom: 9 },
      theme: 'grid',
      head: [['N°', 'APELLIDOS Y NOMBRES', ...lista.map((f) => `${ddmm(f).slice(0, 2)}\n${DIAS[desdeISO(f).getDay()]}`), 'A', 'F', 'L', 'R']],
      body: curso.students.map((s, i) => {
        const a = asistenciaDe(marcasCurso, s, curso, lista, config.diasSinClases, config.permisosConFoto)
        if (a.marcas.includes('L*')) conPermiso = true
        return [i + 1, s.name, ...a.marcas, a.A || '', a.F || '', a.L || '', a.R || '']
      }),
      showHead: 'everyPage',
      styles: { fontSize: 6, cellPadding: 0.5, halign: 'center', lineColor: COLOR.linea, lineWidth: 0.1, minCellHeight: 4, overflow: 'ellipsize' },
      headStyles: { fillColor: COLOR.cabecera, textColor: COLOR.texto, fontStyle: 'bold' },
      alternateRowStyles: { fillColor: COLOR.raya },
      columnStyles: { 0: { cellWidth: 6 }, 1: { cellWidth: 60, halign: 'left' }, ...Object.fromEntries(lista.map((_, i) => [i + 2, { cellWidth: wFecha }])) },
    })
    const pie = [conPermiso ? LEYENDA_PERMISO : '', pieSinClases(lista, config.diasSinClases)].filter(Boolean).join('   ·   ')
    if (pie) notaAlPie(doc, pie)
  }
}

/**
 * El registro de la AUTOEVALUACIÓN del trimestre, una hoja por curso (pedido
 * del usuario, 02-10-2026: «que también salga impresa del cuaderno»).
 *
 * POR QUÉ. La RM 0001/2026 (Art. 6) pide que el cuaderno pedagógico contenga
 * «autoevaluaciones de los estudiantes», y el registro sólo traía la columna
 * de los 5 puntos. Aquí van las seis frases de convivencia y participación con casillas para
 * marcar lo que cada estudiante respondió en su ficha, la suma y la nota: la
 * misma cuenta de la ficha (2 por «Siempre», 1 por «A veces», de 0 a 12 → 5).
 * Si la autoevaluación ya se cargó en la app, la nota sale impresa.
 */
function paginaAutoevaluacion(doc, { curso, periodo, config, notaDe = () => null }) {
  const ancho = doc.internal.pageSize.getWidth()
  const alto = doc.internal.pageSize.getHeight()
  const y0 = bandaTitulo(
    doc,
    `REGISTRO DE AUTOEVALUACIÓN · ${String(periodo.label ?? '').toUpperCase()}`,
    `${config.institucion || ''} · ${config.area || ''} · ${curso.label} · Gestión ${config.gestion || ''}`,
  )
  const frases = indicadoresAutoevaluacion(config.area)
  const codigos = frases.map((f, i) => `${f.dimension === 'Convivencia' ? 'C' : 'P'}${(i % 3) + 1}`)
  const n = curso.students.length || 1
  const leyenda = 24
  const altoFila = Math.max(3.6, Math.min(6, (alto - y0 - 8 - 12 - leyenda) / n))
  autoTable(doc, {
    startY: y0,
    margin: { left: M, right: M, top: M + 13, bottom: 9 },
    theme: 'grid',
    head: [['N°', 'APELLIDOS Y NOMBRES', ...codigos, `SUMA (0-${PUNTOS_FICHA})`, 'NOTA (5)']],
    body: curso.students.map((s, i) => {
      const nota = notaDe(s)
      return [i + 1, s.name, ...codigos.map(() => ''), '', nota ?? '']
    }),
    showHead: 'everyPage',
    rowPageBreak: 'avoid',
    styles: { fontSize: 6.8, cellPadding: 0.6, lineColor: COLOR.linea, lineWidth: 0.1, minCellHeight: altoFila, valign: 'middle', overflow: 'ellipsize' },
    headStyles: { fillColor: COLOR.cabecera, textColor: COLOR.texto, fontStyle: 'bold', halign: 'center' },
    alternateRowStyles: { fillColor: COLOR.raya },
    columnStyles: {
      0: { cellWidth: 7, halign: 'center' },
      // El nombre se lleva lo que sobra: la tabla ocupa todo el ancho.
      1: { cellWidth: ancho - 2 * M - 7 - codigos.length * 16 - 20 - 18 },
      ...Object.fromEntries(codigos.map((_, k) => [k + 2, { cellWidth: 16, halign: 'center' }])),
      [codigos.length + 2]: { cellWidth: 20, halign: 'center' },
      [codigos.length + 3]: { cellWidth: 18, halign: 'center', fontStyle: 'bold' },
    },
  })
  let y = Math.min(doc.lastAutoTable.finalY + 4, alto - leyenda - 2)
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(6.8)
  doc.setTextColor(...COLOR.texto)
  doc.text('Frases de la ficha (marca en la casilla: S = Siempre · A = A veces · N = Aún no):', M, y)
  doc.setFont('helvetica', 'normal')
  const mitad = (ancho - 2 * M) / 2
  frases.forEach((f, i) => {
    const col = i < 3 ? 0 : 1
    doc.text(`${codigos[i]} (${f.dimension}): ${f.texto}`, M + col * mitad, y + 3.6 + (i % 3) * 3.2, { maxWidth: mitad - 4 })
  })
  y += 3.6 + 3 * 3.2 + 1.5
  const cuenta = tablaFicha()
    .map((t) => `${t.desde === t.hasta ? t.desde : `${t.desde}-${t.hasta}`} = ${t.nota}`)
    .join(' · ')
  doc.text(
    `Suma: 2 por cada S y 1 por cada A (de 0 a ${PUNTOS_FICHA}). Nota sobre 5: ${cuenta}. Convivencia (C) y participación (P); se toma una vez por trimestre, junto a la evaluación de logros (Reglamento de Evaluación, Art. 29).`,
    M,
    y,
    { maxWidth: ancho - 2 * M },
  )
}

/**
 * Las clases extra fuera de horario del curso en el trimestre (08-11-2026):
 * hoja aparte, como respaldo de qué se hizo, quién vino y cómo salió. No va en
 * el registro de asistencia: esa lista no es falta para nadie
 * (lib/clasesExtra.js). Devuelve false si no hubo ninguna.
 */
export function paginaClasesExtra(doc, { curso, periodo, config, clases = [] }) {
  if (!clases.length) return false
  const ancho = doc.internal.pageSize.getWidth()
  const y0 = bandaTitulo(
    doc,
    `CLASES Y ACTIVIDADES FUERA DE HORARIO · ${String(periodo?.label ?? '').toUpperCase()}`,
    `${config.institucion || ''} · ${config.area || ''} · ${curso.label} · Gestión ${config.gestion || ''}`,
  )
  autoTable(doc, {
    startY: y0,
    margin: { left: M, right: M, top: M + 13, bottom: 9 },
    theme: 'grid',
    head: [['FECHA Y HORA', 'MOTIVO Y LUGAR', 'VINIERON', 'CÓMO FUE']],
    body: clases.map((c) => {
      const r = resumenClaseExtra(c, [curso], claveEstudiante).porCurso[0]
      return [
        txt([fechaLargaExtra(c.fecha), textoHora(c)].filter(Boolean).join('\n')),
        txt([`${textoMotivoExtra(c)}${c.poa ? ' (POA / autorizada)' : ''}`, c.lugar].filter(Boolean).join('\n')),
        r.marcados ? `${r.vinieron} de ${r.total}` : 'Sin lista',
        txt(textoComoFue(c.comoFue)),
      ]
    }),
    rowPageBreak: 'avoid',
    styles: { fontSize: 7, cellPadding: 1, lineColor: COLOR.linea, lineWidth: 0.1, valign: 'top' },
    headStyles: { fillColor: COLOR.cabecera, textColor: COLOR.texto, fontStyle: 'bold', halign: 'center' },
    columnStyles: {
      0: { cellWidth: 28 },
      1: { cellWidth: 55 },
      2: { cellWidth: 20, halign: 'center' },
    },
  })
  // La lista: una columna por clase extra (hasta 12 por hoja; las demás siguen en otra tabla).
  for (let i = 0; i < clases.length; i += 12) {
    const tanda = clases.slice(i, i + 12)
    autoTable(doc, {
      startY: doc.lastAutoTable.finalY + 4,
      margin: { left: M, right: M, top: M + 13, bottom: 9 },
      theme: 'grid',
      head: [['N°', 'APELLIDOS Y NOMBRES', ...tanda.map((c) => ddmm(c.fecha)), 'VINO']],
      body: curso.students.map((s, k) => {
        const clave = claveEstudiante(s, curso)
        const marcas = tanda.map((c) => c.marcas?.[curso.id]?.[clave])
        return [k + 1, s.name, ...marcas.map(marcaImpresaExtra), marcas.filter((m) => m === 'A' || m === 'R').length]
      }),
      showHead: 'everyPage',
      styles: { fontSize: 6.8, cellPadding: 0.6, lineColor: COLOR.linea, lineWidth: 0.1, valign: 'middle', overflow: 'ellipsize' },
      headStyles: { fillColor: COLOR.cabecera, textColor: COLOR.texto, fontStyle: 'bold', halign: 'center' },
      alternateRowStyles: { fillColor: COLOR.raya },
      columnStyles: {
        0: { cellWidth: 7, halign: 'center' },
        1: { cellWidth: Math.min(80, ancho - 2 * M - 7 - tanda.length * 12 - 12) },
        ...Object.fromEntries(tanda.map((_, j) => [j + 2, { cellWidth: 12, halign: 'center' }])),
        [tanda.length + 2]: { cellWidth: 12, halign: 'center', fontStyle: 'bold' },
      },
    })
  }
  notaAlPie(doc, LEYENDA_EXTRA)
  return true
}

function paginaFiliacion(doc, { curso, config }) {
  const alto = doc.internal.pageSize.getHeight()
  const y0 = bandaTitulo(doc, 'HOJA DE FILIACIÓN', `${config.institucion || ''} · ${curso.label} · Turno ${curso.shift} · Gestión ${config.gestion}`)
  const n = curso.students.length || 1
  const altoFila = Math.max(3.6, Math.min(6, (alto - y0 - 8 - 12) / n))
  autoTable(doc, {
    startY: y0,
    margin: { left: M, right: M, top: M + 13, bottom: 9 },
    theme: 'grid',
    head: [['N°', 'APELLIDOS Y NOMBRES', 'GÉN.', 'C.I.', 'RUDE', 'FECHA NAC.', 'EDAD', 'PADRE, MADRE O TUTOR', 'TELÉFONO', 'DIRECCIÓN', 'OBSERVACIONES']],
    body: curso.students.map((s, i) => [i + 1, s.name, s.gender, s.ci, s.rude, s.birthDate, edadDe(s.birthDate, config.gestion), '', '', '', '']),
    showHead: 'everyPage',
    rowPageBreak: 'avoid',
    styles: { fontSize: 6.2, cellPadding: 0.6, lineColor: COLOR.linea, lineWidth: 0.1, minCellHeight: altoFila, valign: 'middle', overflow: 'ellipsize' },
    headStyles: { fillColor: COLOR.cabecera, textColor: COLOR.texto, fontStyle: 'bold', halign: 'center' },
    alternateRowStyles: { fillColor: COLOR.raya },
    columnStyles: { 0: { cellWidth: 6, halign: 'center' }, 1: { cellWidth: 62 }, 2: { cellWidth: 8, halign: 'center' }, 3: { cellWidth: 18 }, 4: { cellWidth: 24 }, 5: { cellWidth: 16 }, 6: { cellWidth: 8, halign: 'center' } },
  })
}

/**
 * La hoja de UNA clase: el plan del día arriba y la lista del curso abajo, con
 * una casilla por producto evaluable.
 *
 * POR QUÉ ASÍ. El maestro la lleva a la cancha y marca con lápiz mientras da
 * clase; después vacía los datos en la app o la archiva. Las tres casillas son
 * Hacer, Saber y Ser: la nota deja de salir sólo de los ejercicios.
 */
function paginaClase(doc, { curso, clase, config, periodo, notasCurso, marcasCurso, marcaDe = () => '' }) {
  const alto = doc.internal.pageSize.getHeight()
  const ancho = doc.internal.pageSize.getWidth()
  const y0 = bandaTitulo(
    doc,
    `CLASE ${clase.numero} · ${ddmm(clase.fecha)}${clase.sinClases ? ' · SIN CLASES' : ''}`,
    clase.sinClases
      ? `${clase.sinClases.texto} · ${curso.label} · la clase quedó sin darse`
      : `${config.area || ''} · ${curso.label} · ${rotuloDeClase(clase)} · ${nombrePeriodo(periodo)}`,
  )
  // El motivo del día sin clases y lo que hay que retomar van arriba del plan.
  const avisoDelDia = [
    ...(clase.sinClases ? [['Sin clases', clase.sinClases.texto]] : []),
    ...(clase.retomar?.length ? [['Retomar', clase.retomar.map((r) => `${r.titulo} (no se dio el ${ddmm(r.fecha)})`).join(' · ')]] : []),
  ]

  // Arriba, LADO A LADO: el plan del día a la izquierda y lo que se evalúa a la
  // derecha. Uno debajo del otro se comían media hoja y la lista de un curso
  // de 30 no entraba cómoda (usuario, 30-09-2026: una columna, cómoda, hasta
  // 30 por hoja; si son más, que siga en otra hoja).
  const util = ancho - 2 * M
  const anchoEval = 104
  const separacion = 4
  const anchoPlan = util - anchoEval - separacion

  // El plan del día: lo que ya dice el PDC, sin inventar nada.
  autoTable(doc, {
    startY: y0,
    margin: { left: M, right: M + anchoEval + separacion },
    theme: 'plain',
    // Con guía, la hoja del día lleva la guía de 80 minutos: antes eran dos
    // papeles para la misma clase (esta hoja y la «guía del maestro»).
    body: avisoDelDia.concat(clase.guia
      ? [
          ['Tema', clase.tema || clase.guia.titulo],
          ['Reto del día', clase.guia.reto],
          [clase.guia.rotulos?.calentamiento ?? 'Calentamiento', clase.guia.calentamiento],
          ...(clase.guia.explicacion ? [['Explicación', clase.guia.explicacion]] : []),
          ['Ejercicios', clase.guia.ejercicios.map((e, i) => `${i + 1}. ${e}`).join('  ')],
          ...(clase.guia.juego ? [['Juego', clase.guia.juego]] : []),
          ...(clase.guia.partidas ? [['Partidas', clase.guia.partidas]] : []),
          ...(clase.guia.aula ? [['En el aula', clase.guia.aula]] : []),
          ['Cuadernillo', `Página «${clase.guia.pagina.titulo}»`],
          [clase.guia.rotulos?.planB ?? 'Si llueve', clase.guia.lluvia],
          ...momentosEspeciales(clase),
        ]
      : [
          ['Tema', clase.tema || '____________________________________________'],
          ['Objetivo', clase.objetivo || '____________________________________________'],
          ['Qué hacemos', clase.actividad || '____________________________________________'],
        ]),
    styles: { fontSize: clase.guia ? 7 : 8, cellPadding: clase.guia ? 0.45 : 0.8, textColor: COLOR.texto, valign: 'top' },
    columnStyles: { 0: { cellWidth: 22, fontStyle: 'bold' }, 1: { cellWidth: anchoPlan - 22 } },
  })
  const finPlan = doc.lastAutoTable.finalY

  // Qué se evalúa hoy y cómo se marca. Cada casilla lleva un rótulo corto
  // («HACER 1», «SABER») que es el mismo de la columna de la lista.
  const productos = (clase.productos ?? []).filter(Boolean)
  const cuantosDe = (d) => productos.filter((p) => p.dimension === d).length
  const vistos = {}
  const cortos = productos.map((p) => {
    // Con evidencias, el rótulo es el de su casilla («Lec», «Mar1»): la clase
    // de evaluación lleva hasta 8 y «HACER 4» no dice nada.
    if (p.casilla) return rotuloCorto(p)
    vistos[p.dimension] = (vistos[p.dimension] ?? 0) + 1
    const dim = p.dimension.toUpperCase()
    return cuantosDe(p.dimension) > 1 ? `${dim} ${vistos[p.dimension]}` : dim
  })
  autoTable(doc, {
    startY: y0,
    margin: { left: M + anchoPlan + separacion, right: M },
    theme: 'grid',
    head: [['Se evalúa hoy', 'Qué hace el estudiante', 'Se marca']],
    body: filasSeEvalua(productos, cortos),
    styles: { fontSize: 7, cellPadding: 0.7, lineColor: COLOR.linea, lineWidth: 0.1, textColor: COLOR.texto },
    headStyles: { fillColor: COLOR.cabecera, textColor: COLOR.texto, fontStyle: 'bold', fontSize: 7 },
    // Agrupada, el rótulo es corto («Mar1 · Mar2 · Mar3») y el ancho va a la descripción.
    columnStyles: productos.length > 5
      ? { 0: { cellWidth: 20, fontStyle: 'bold' }, 1: { cellWidth: anchoEval - 20 - 14 }, 2: { cellWidth: 14, halign: 'center' } }
      : { 0: { cellWidth: 44, fontStyle: 'bold' }, 1: { cellWidth: anchoEval - 44 - 18 }, 2: { cellWidth: 18, halign: 'center' } },
  })
  const finEval = doc.lastAutoTable.finalY

  // La lista, para marcar en la cancha: UNA columna, con filas cómodas para
  // leer y escribir a lápiz (4,5 mm como mínimo). Hasta 30 entran en la hoja;
  // si el curso es más grande, la lista sigue en la hoja siguiente con los
  // títulos repetidos, antes que apretar filas que ya no se pueden llenar.
  const n = curso.students.length || 1
  const inicio = Math.max(finPlan, finEval) + 2.5
  const disponible = alto - inicio - 8 - 11 // cabecera de dos renglones y el pie
  const altoFila = Math.max(4.5, Math.min(7, disponible / n))
  const titulos = productos.map((p, i) => `${cortos[i]}\n(${comoSeMarca(p)})`)
  autoTable(doc, {
    startY: inicio,
    margin: { left: M, right: M, top: M + 13, bottom: 9 },
    theme: 'grid',
    head: [['N°', 'APELLIDOS Y NOMBRES', 'ASIST.', ...titulos, 'OBSERVACIÓN']],
    // Lo que ya se marcó en la app sale impreso —la asistencia del día y las
    // notas—; lo demás, en blanco para el lápiz.
    body: curso.students.map((s, i) => {
      const clave = claveEstudiante(s, curso)
      const suyas = notasCurso?.[clase.fecha]?.[clave] ?? {}
      const marca = marcasCurso?.[clase.fecha]?.[clave]
      // La * de la adaptación también aquí, donde se califica (09-10-2026).
      return [i + 1, s.name + marcaDe(s, curso), marcaDelDia(esMarca(marca) ? marca : '', clase.fecha, config.diasSinClases), ...productos.map((p) => textoDeMarca(p, suyas[p.id])), '']
    }),
    showHead: 'everyPage',
    rowPageBreak: 'avoid',
    styles: { fontSize: 7.5, cellPadding: 0.5, lineColor: COLOR.linea, lineWidth: 0.1, textColor: COLOR.texto, minCellHeight: altoFila, valign: 'middle', overflow: 'ellipsize' },
    headStyles: { fillColor: COLOR.cabecera, textColor: COLOR.texto, fontStyle: 'bold', fontSize: 6.8, valign: 'middle', halign: 'center' },
    alternateRowStyles: { fillColor: COLOR.raya },
    columnStyles: {
      0: { cellWidth: 8, halign: 'center' },
      1: { cellWidth: 66 },
      2: { cellWidth: 12, halign: 'center', fontStyle: 'bold' },
      ...Object.fromEntries(productos.map((_, i) => [i + 3, { cellWidth: productos.length > 5 ? 14 : 22, halign: 'center' }])),
    },
    didDrawPage: (data) => {
      if (data.pageNumber > 1)
        bandaTitulo(doc, `CLASE ${clase.numero} · ${ddmm(clase.fecha)} (continuación)`, `${config.area || ''} · ${curso.label}`)
    },
  })
  if (curso.students.some((s) => marcaDe(s, curso))) notaAlPie(doc, LEYENDA_ADAPTADA)
}

/**
 * Lo que cambia la clase de un día (07-10-2026): la evaluación del PDC, la
 * evaluación final, los 20 minutos de ensayo del proyecto y la demostración.
 */
function momentosEspeciales(clase) {
  const filas = []
  if (clase.productos?.some((p) => /^pdc-.*:leccion$/.test(p.id)))
    filas.push(['EVALUACIÓN DEL PDC', '10-25 min: lección (5 preguntas). 25-60 min: circuito de estaciones. Mientras escriben, revisa los cuadernos.'])
  if (clase.evaluacionFinal)
    filas.push(['EVALUACIÓN FINAL', `${clase.evaluacionFinal.preguntas.length} preguntas de las lecciones del trimestre (hoja aparte).`])
  if (clase.ensayo)
    filas.push(['ENSAYO (últimos 20 min)', `Ensayo ${clase.ensayo.numero}: ${clase.ensayo.objetivo}. ${clase.ensayo.pasos.join(' ')}`])
  if (clase.demostracion) filas.push(['DEMOSTRACIÓN', `Hoy: ${clase.demostracion.nombre || 'proyecto de fin de trimestre'}.`])
  return filas
}

/**
 * Las filas de «Se evalúa hoy». Con muchas evidencias (la clase de evaluación
 * del PDC lleva hasta 8), una fila por MOMENTO de la clase —la lección, las
 * estaciones, al pasar lista…—: 8 filas empujaban la lista a otra hoja.
 */
function filasSeEvalua(productos, cortos) {
  if (productos.length <= 5)
    return productos.map((p, i) => [`${cortos[i]} · ${p.titulo}`, p.casilla ? p.cuando : p.consigna, comoSeMarca(p)])
  const grupos = new Map()
  productos.forEach((p, i) => {
    const k = p.cuando ?? p.dimension
    if (!grupos.has(k)) grupos.set(k, [])
    grupos.get(k).push(i)
  })
  return [...grupos.entries()].map(([cuando, indices]) => [
    `${indices.map((i) => cortos[i]).join(' · ')}`,
    `${indices.map((i) => productos[i].titulo).join('; ')}${productos[indices[0]].cuando ? ` (${cuando})` : ''}`,
    indices.length > 1 ? 'Ver lista' : comoSeMarca(productos[indices[0]]),
  ])
}

/** El rótulo corto de una evidencia: el de su casilla, con el número de estación. */
const CORTO_CASILLA = {
  lecciones: 'Lec',
  fichas: 'Fic',
  resumen: 'Res',
  cuaderno: 'Cua',
  explica: 'Exp',
  tecnica: 'Téc',
  juego: 'Jue',
  marcas: 'Mar',
  retos: 'Ret',
  demostracion: 'Dem',
}
export function rotuloCorto(p) {
  if (String(p?.id ?? '').startsWith('final:')) return 'Final'
  const estacion = String(p?.id ?? '').match(/:e(\d)$/)?.[1]
  return `${CORTO_CASILLA[p?.casilla] ?? p?.dimension?.toUpperCase() ?? ''}${estacion ?? ''}`
}

function paginaAvance(doc, { curso, periodo, plan, config }) {
  const y0 = bandaTitulo(doc, `AVANCE DE CONTENIDOS (${nombrePeriodo(periodo)})`, `${config.area || ''} · ${curso.label} · De tus PDC: marca el estado y la evidencia de cada semana`)
  const body = []
  for (const num of [1, 2, 3]) {
    const semanas = plan.avance.filter((a) => a.num === num)
    if (!semanas.length) continue
    const pdc = plan.porNumero?.[num]
    const cabecera = pdc && semanas[0].tienePdc
      ? `PDC ${num}${pdc.deParalelo ? ` (de ${pdc.grado})` : ''} · ${ddmm(semanas[0].desde)} al ${ddmm(semanas.at(-1).hasta)}${semanas[0].objetivo ? `   ·   Objetivo: ${semanas[0].objetivo}` : ''}`
      : `PDC ${num} · ${ddmm(semanas[0].desde)} al ${ddmm(semanas.at(-1).hasta)} · FALTA: ${pdc ? 'se guardó vacío, vuelve a armarlo' : 'todavía no está armado'} (revisa «Listo para imprimir» en el cuaderno)`
    // En rojo lo que falta: en blanco parecía un error del cuaderno (02-10-2026).
    const falta = !(pdc && semanas[0].tienePdc)
    body.push([{ content: cabecera, colSpan: 6, styles: { fillColor: falta ? [253, 226, 226] : COLOR.grupo, textColor: falta ? [180, 30, 30] : COLOR.texto, fontStyle: 'bold', halign: 'left' } }])
    semanas.forEach((a) => {
      const vacia = !a.contenido
      const rojo = { textColor: [180, 30, 30], fontStyle: 'italic' }
      body.push([
        `Semana ${a.semana}`,
        `${ddmm(a.desde)} al ${ddmm(a.hasta)}`,
        vacia ? { content: falta ? 'Falta el PDC' : 'Sin tema en el PDC', styles: rojo } : a.contenido,
        a.actividad,
        '',
        'Avanzado / Parcial / Pendiente',
      ])
    })
  }
  autoTable(doc, {
    startY: y0,
    margin: { left: M, right: M, top: M + 13, bottom: 9 },
    theme: 'grid',
    head: [['SEMANA', 'FECHAS', 'CONTENIDO', 'ACTIVIDAD PLANIFICADA', 'EVIDENCIA', 'ESTADO']],
    body,
    showHead: 'everyPage',
    rowPageBreak: 'avoid',
    styles: { fontSize: 6.4, cellPadding: 0.9, lineColor: COLOR.linea, lineWidth: 0.1, valign: 'middle', textColor: COLOR.texto },
    headStyles: { fillColor: COLOR.cabecera, textColor: COLOR.texto, fontStyle: 'bold', halign: 'center' },
    columnStyles: { 0: { cellWidth: 14 }, 1: { cellWidth: 20 }, 2: { cellWidth: 60 }, 4: { cellWidth: 40 }, 5: { cellWidth: 24, fontSize: 5.2, textColor: COLOR.suave } },
  })
}

/**
 * El centralizador del curso: la nota de cada trimestre, el promedio anual y la
 * situación. Antes salía vacío. El promedio anual es el de los TRES trimestres
 * (Reglamento, Art. 58): con uno o dos queda en blanco, y menos de 51 retiene el
 * año en el área.
 * @param notaDe { [periodoId]: { [claveEstudiante]: nota del trimestre | null } }
 */
function paginaCentralizador(doc, { curso, periods, config, notaDe = {}, marcaDe = () => '' }) {
  const alto = doc.internal.pageSize.getHeight()
  const conAdaptada = curso.students.some((s) => marcaDe(s, curso))
  const y0 = bandaTitulo(doc, 'CENTRALIZADOR DE CALIFICACIONES', `${config.area || ''} · ${curso.label} · Gestión ${config.gestion} · ${ESCALA}`)
  const n = curso.students.length || 1
  autoTable(doc, {
    startY: y0,
    margin: { left: M, right: M, top: M + 13, bottom: 9 },
    theme: 'grid',
    head: [['N°', 'APELLIDOS Y NOMBRES', ...periods.map((p) => nombrePeriodo(p)), 'PROMEDIO ANUAL', 'VALORACIÓN', 'OBSERVACIONES']],
    body: curso.students.map((s, i) => {
      const clave = claveEstudiante(s, curso)
      const trimestres = periods.map((p) => notaDe?.[p.id]?.[clave] ?? null)
      const completos = periods.length === 3 && trimestres.every((n) => n !== null)
      const anual = completos ? Math.round(trimestres.reduce((t, n) => t + n, 0) / 3 + 1e-9) : null
      return [
        i + 1,
        s.name + marcaDe(s, curso),
        ...trimestres.map((n) => (n === null ? '' : n)),
        anual ?? '',
        anual === null ? '' : valoracionCualitativa(anual),
        anual === null ? '' : anual < 51 ? 'RETENIDO en el área (menos de 51)' : 'PROMOVIDO',
      ]
    }),
    showHead: 'everyPage',
    rowPageBreak: 'avoid',
    styles: { fontSize: 6.4, cellPadding: 0.6, halign: 'center', lineColor: COLOR.linea, lineWidth: 0.1, minCellHeight: Math.max(3.8, Math.min(6, (alto - y0 - 20) / n)), overflow: 'ellipsize' },
    headStyles: { fillColor: COLOR.cabecera, textColor: COLOR.texto, fontStyle: 'bold' },
    alternateRowStyles: { fillColor: COLOR.raya },
    columnStyles: { 0: { cellWidth: 6 }, 1: { cellWidth: 70, halign: 'left' } },
  })
  if (conAdaptada) notaAlPie(doc, LEYENDA_ADAPTADA)
}

/**
 * El registro de un curso de Inicial: asistencia y evaluación CUALITATIVA, sin
 * puntaje (ver evaluacionCualitativa). Tres columnas para escribir —logros, en
 * proceso, apoyos—, como la Libreta de Inicial.
 *
 * La asistencia del trimestre va en la misma hoja, fecha por fecha (29-12-2026):
 * antes salía en una hoja aparte por mes. Las columnas para escribir no bajan de
 * 30 mm; si aun así las fechas no entran (más de ~75 clases en carta), vuelven
 * las hojas por mes. Devuelve si las fechas entraron.
 */
export function disenoCualitativa({ anchoUtil, nFechas }) {
  const fijo = { num: 6, nombre: 46, resumen: 4.3 }
  const MIN_ESCRIBIR = 30
  const libre = anchoUtil - fijo.num - fijo.nombre - 4 * fijo.resumen - 3 * MIN_ESCRIBIR
  const fechasEnHoja = nFechas > 0 && nFechas * FECHA_MINIMA <= libre
  const anchoFecha = fechasEnHoja ? Math.min(4, libre / nFechas) : 0
  const escribir = (anchoUtil - fijo.num - fijo.nombre - (fechasEnHoja ? 4 * fijo.resumen + nFechas * anchoFecha : 26)) / 3
  return { fechasEnHoja, anchoFecha, escribir, ...fijo }
}

function paginaCualitativa(doc, { curso, periodo, fechas, config, marcasCurso }) {
  const ancho = doc.internal.pageSize.getWidth()
  const alto = doc.internal.pageSize.getHeight()
  const d = disenoCualitativa({ anchoUtil: ancho - 2 * M, nFechas: fechas.length })
  const fechasHoja = d.fechasEnHoja ? fechas : []
  const y0 = bandaTitulo(
    doc,
    `REGISTRO DE EVALUACIÓN CUALITATIVA (${nombrePeriodo(periodo)})`,
    `${config.area || ''} · ${curso.label} · Educación Inicial: la evaluación es cualitativa, sin puntaje.   |   A asistió · F falta · L licencia · R retraso · SC sin clases${
      d.fechasEnHoja || !fechas.length ? '' : '   |   La asistencia por mes va en las hojas siguientes.'
    }`,
  )
  const meses = []
  fechasHoja.forEach((f) => {
    const m = MESES[desdeISO(f).getMonth()]
    if (meses.at(-1)?.m === m) meses.at(-1).n += 1
    else meses.push({ m, n: 1 })
  })
  const n = curso.students.length || 1
  const nRes = d.fechasEnHoja ? 4 : 1
  const colEscribir = 2 + fechasHoja.length + nRes
  const head = d.fechasEnHoja
    ? [
        [
          { content: 'N°', rowSpan: 3 },
          { content: 'APELLIDOS Y NOMBRES', rowSpan: 3 },
          { content: 'ASISTENCIA', colSpan: fechasHoja.length + 4 },
          { content: 'LOGROS (lo que ya hace)', rowSpan: 3 },
          { content: 'EN PROCESO (lo que aún necesita)', rowSpan: 3 },
          { content: 'APOYOS Y RECOMENDACIONES', rowSpan: 3 },
        ],
        [...meses.map((x) => ({ content: x.n >= 3 ? x.m : x.m.slice(0, 3), colSpan: x.n, styles: { fontSize: 4.8 } })), { content: 'TOTALES', colSpan: 4, styles: { fontSize: 4.8 } }],
        [...fechasHoja.map(() => ''), '', '', '', ''],
      ]
    : [['N°', 'APELLIDOS Y NOMBRES', 'ASISTENCIA', 'LOGROS (lo que ya hace)', 'EN PROCESO (lo que aún necesita)', 'APOYOS Y RECOMENDACIONES']]
  const verticales = [...fechasHoja.map((f) => `${ddmm(f)} ${DIAS[desdeISO(f)?.getDay() ?? 0]}`), 'A asistió', 'F faltas', 'L licencias', 'R retrasos']
  let conPermiso = false
  autoTable(doc, {
    startY: y0,
    margin: { left: M, right: M, top: M + 13, bottom: 9 },
    theme: 'grid',
    tableWidth: ancho - 2 * M,
    head,
    body: curso.students.map((s, i) => {
      const a = asistenciaDe(marcasCurso, s, curso, fechas, config.diasSinClases, config.permisosConFoto)
      if (!d.fechasEnHoja) return [i + 1, s.name, a.clases ? `A ${a.A + a.R} · F ${a.F} · L ${a.L}` : '', '', '', '']
      if (a.marcas.includes('L*')) conPermiso = true
      return [i + 1, s.name, ...a.marcas, a.clases ? a.A || '' : '', a.F || '', a.L || '', a.R || '', '', '', '']
    }),
    showHead: 'everyPage',
    rowPageBreak: 'avoid',
    styles: {
      fontSize: 6.8,
      cellPadding: d.fechasEnHoja ? 0.4 : 0.8,
      lineColor: COLOR.linea,
      lineWidth: 0.1,
      textColor: COLOR.texto,
      valign: 'middle',
      overflow: 'ellipsize',
      minCellHeight: Math.max(4.4, Math.min(9, (alto - y0 - (d.fechasEnHoja ? 40 : 20)) / n)),
    },
    headStyles: { fillColor: COLOR.cabecera, textColor: COLOR.texto, fontStyle: 'bold', halign: 'center', valign: 'middle', fontSize: 6, minCellHeight: 4, overflow: 'linebreak' },
    alternateRowStyles: { fillColor: COLOR.raya },
    columnStyles: d.fechasEnHoja
      ? {
          0: { cellWidth: d.num, halign: 'center' },
          1: { cellWidth: d.nombre, fontSize: 6 },
          ...Object.fromEntries(fechasHoja.map((_, k) => [k + 2, { cellWidth: d.anchoFecha, halign: 'center', fontSize: d.anchoFecha < 2.4 ? 4.6 : 5.6, cellPadding: 0 }])),
          ...Object.fromEntries([0, 1, 2, 3].map((k) => [2 + fechasHoja.length + k, { cellWidth: d.resumen, halign: 'center', fontSize: 5.6, cellPadding: 0 }])),
          ...Object.fromEntries([0, 1, 2].map((k) => [colEscribir + k, { cellWidth: d.escribir }])),
        }
      : { 0: { cellWidth: 7, halign: 'center' }, 1: { cellWidth: 62 }, 2: { cellWidth: 24, halign: 'center' } },
    didParseCell: (data) => {
      if (d.fechasEnHoja && data.section === 'head' && data.row.index === 2) data.cell.styles.minCellHeight = 18
    },
    didDrawCell: (data) => {
      if (!d.fechasEnHoja || data.section !== 'head' || data.row.index !== 2) return
      const t = verticales[data.column.index - 2]
      if (t) textoVertical(doc, t, data.cell, { tamano: d.anchoFecha < 2.4 ? 3.9 : 4.6 })
    },
  })
  const pie = [conPermiso ? LEYENDA_PERMISO : '', pieSinClases(fechasHoja, config.diasSinClases)].filter(Boolean).join('   ·   ')
  if (pie) notaAlPie(doc, pie)
  return d.fechasEnHoja
}

/**
 * La hoja de horario. La pide el Art. 6 de la RM 0001/2026 junto con la
 * filiación, la asistencia y los centralizadores. Sólo se imprime si el maestro
 * escribió alguna hora: una rejilla vacía no le sirve a nadie.
 */
function paginaHorario(doc, { config, grupos, diasPorCurso, horasPorCurso, cargaOficial }) {
  const porCurso = grupos.map((g) => ({
    label: cursoCorto(g),
    curso: g,
    bloques: bloquesDeCurso({ dias: diasPorCurso?.[g.id] ?? [], horas: horasPorCurso?.[g.id] ?? {}, turno: g.shift }),
  }))
  const rejilla = rejillaHorario(porCurso)
  if (rejilla.vacia) return false

  const y0 = bandaTitulo(
    doc,
    'HORARIO DE CLASES',
    `${config.institucion || ''} · ${config.area || ''} · Gestión ${config.gestion} · Hora pedagógica de 40 minutos (35 en el turno noche)`,
  )
  autoTable(doc, {
    startY: y0,
    margin: { left: M, right: M },
    theme: 'grid',
    head: [['Hora', ...rejilla.dias.map(nombreDia)]],
    body: rejilla.filas.map((f) => [`${f.inicio} a ${f.fin}`, ...rejilla.dias.map((d) => f.porDia[d] || '')]),
    styles: { fontSize: 9, cellPadding: 1.6, halign: 'center', valign: 'middle', lineColor: COLOR.linea, lineWidth: 0.1, minCellHeight: 9 },
    headStyles: { fillColor: COLOR.cabecera, textColor: COLOR.texto, fontStyle: 'bold' },
    columnStyles: { 0: { cellWidth: 34, fontStyle: 'bold', fillColor: COLOR.raya } },
  })

  // Debajo, la carga semanal de cada curso frente a la oficial del área.
  autoTable(doc, {
    startY: doc.lastAutoTable.finalY + 6,
    margin: { left: M, right: M },
    theme: 'grid',
    head: [['Curso', 'Turno', 'Días', 'Periodos por semana', 'Carga horaria oficial', 'Observación']],
    body: porCurso.map(({ label, curso, bloques }) => {
      const periodos = periodosSemana(bloques)
      const oficial = cargaOficial?.(curso) ?? null
      const aviso = avisoCarga({ periodos, oficial })
      return [
        label,
        curso.shift,
        bloques.map((b) => `${nombreDia(b.dia).slice(0, 3)}${b.inicio ? ` ${b.inicio}` : ''}`).join(' · '),
        periodos || '',
        oficial ?? '',
        aviso ? `${aviso.faltan ? 'Faltan' : 'Sobran'} ${Math.abs(aviso.diferencia)}` : '',
      ]
    }),
    styles: { fontSize: 8.5, cellPadding: 1.2, halign: 'center', lineColor: COLOR.linea, lineWidth: 0.1 },
    headStyles: { fillColor: COLOR.cabecera, textColor: COLOR.texto, fontStyle: 'bold' },
    columnStyles: { 0: { halign: 'left' }, 2: { halign: 'left' }, 5: { textColor: COLOR.suave } },
  })
  return true
}

const rgb = (hex, respaldo) => {
  const m = /^#?([0-9a-f]{2})([0-9a-f]{2})([0-9a-f]{2})$/i.exec(String(hex ?? ''))
  return m ? [parseInt(m[1], 16), parseInt(m[2], 16), parseInt(m[3], 16)] : respaldo
}

function escudoEn(doc, src, x, y, lado) {
  if (!src) return false
  try {
    // Los escudos se guardan cuadrados: ancho = alto nunca los deforma.
    doc.addImage(src, 'PNG', x, y, lado, lado, undefined, 'FAST')
    return true
  } catch {
    return false // una imagen dañada no puede dejar al maestro sin cuaderno
  }
}

/**
 * La carátula del cuaderno, formal: marco doble como un diploma, los escudos
 * arriba al centro, el nombre del colegio con letra de serifa, el título, los
 * datos, los cursos y las firmas.
 *
 * POR QUÉ así: el usuario pidió (08-11-2026) documentos «elegantes y formales»
 * con el escudo de Bolivia en todas las cuentas y el del colegio si el maestro
 * lo sube. La banda de color que tenía (elegida el 14-10-2026) gastaba mucha
 * tinta y en fotocopia salía gris parejo; el color queda para los escudos y el
 * marco, con los colores que el maestro puso en su Perfil.
 */
function portada(doc, { config, grupos, periods, calendarMap, diasPorCurso, opciones, identidad }) {
  const ancho = doc.internal.pageSize.getWidth()
  const alto = doc.internal.pageSize.getHeight()
  const c1 = rgb(identidad?.color1, [30, 58, 138])
  const c2 = rgb(identidad?.color2, [200, 155, 30])
  const cx = ancho / 2
  const imgUE = identidad?.imagenes?.ue || null
  const imgBO = identidad?.imagenes?.bolivia || null
  const texto = (t, x, y, { size = 11, estilo = 'normal', fuente = 'times', color = COLOR.texto, align = 'center', espacio, maxWidth } = {}) => {
    doc.setFont(fuente, estilo)
    doc.setFontSize(size)
    doc.setTextColor(...color)
    // jsPDF no cuenta el espaciado entre letras al centrar: se centra a mano.
    if (espacio && align === 'center') {
      const w = doc.getTextWidth(t) + espacio * (t.length - 1)
      doc.text(t, x - w / 2, y, { charSpace: espacio })
    } else doc.text(t, x, y, { align, charSpace: espacio, maxWidth })
  }

  // ── Marco doble ──
  doc.setDrawColor(...c1)
  doc.setLineWidth(0.9)
  doc.rect(9, 9, ancho - 18, alto - 18)
  doc.setDrawColor(...c2)
  doc.setLineWidth(0.3)
  doc.rect(11.5, 11.5, ancho - 23, alto - 23)

  // ── Escudos arriba, al centro ──
  const lado = 28
  const escudos = [imgBO, imgUE].filter(Boolean)
  const sep = 14
  const total = escudos.length * lado + (escudos.length - 1) * sep
  escudos.forEach((src, i) => escudoEn(doc, src, cx - total / 2 + i * (lado + sep), 17, lado))
  let y = escudos.length ? 17 + lado + 8 : 30

  const nombre = txt(config.institucion || identidad?.unidad_educativa).toUpperCase() || 'UNIDAD EDUCATIVA ____________________'
  texto(nombre, cx, y, { size: 14, estilo: 'bold', espacio: 0.9 })
  const distrito = txt(config.distrito || identidad?.distrito)
  const datos = [distrito && (/distrito/i.test(distrito) ? distrito : `Distrito Educativo ${distrito}`), identidad?.lugar, txt(config.codigo) && `SIE ${txt(config.codigo)}`]
    .filter(Boolean)
    .join(' · ')
  if (datos) texto(datos, cx, (y += 6), { size: 10.5, estilo: 'italic' })
  if (identidad?.lema) texto(`«${identidad.lema.replace(/^[«"]+|[»"]+$/g, '')}»`, cx, (y += 5.5), { size: 10, estilo: 'italic', color: COLOR.suave })
  // Doble raya corta, como en los títulos de los documentos oficiales.
  y += 6
  doc.setDrawColor(...COLOR.texto)
  doc.setLineWidth(0.6)
  doc.line(cx - 32, y, cx + 32, y)
  doc.setLineWidth(0.2)
  doc.line(cx - 32, y + 1.2, cx + 32, y + 1.2)

  texto('CUADERNO PEDAGÓGICO', cx, (y += 14), { size: 30, estilo: 'bold', color: c1, espacio: 1.6 })
  const area = [txt(config.campo), txt(config.area)].filter(Boolean).join(' · ')
  const sub = [area, txt(config.gestion) && `Gestión ${txt(config.gestion)}`, periods.map(nombrePeriodo).join(' · ')].filter(Boolean).join(' · ')
  if (sub) texto(sub, cx, (y += 9), { size: 12.5, estilo: 'italic', maxWidth: ancho - 60 })

  // ── Maestro(a) y director(a) ──
  y += 10
  const persona = (xx, rotulo, valor) => {
    texto(rotulo, xx, y, { size: 8, estilo: 'bold', fuente: 'helvetica', color: COLOR.suave, espacio: 0.8 })
    texto(txt(valor) || '______________________', xx, y + 5.5, { size: 12, estilo: 'bold' })
  }
  persona(cx - 55, 'MAESTRO(A)', config.maestro)
  persona(cx + 55, 'DIRECTOR(A)', config.director)

  const diasTexto = (id) => (diasPorCurso?.[id] ?? []).map((d) => ['Dom', 'Lun', 'Mar', 'Mié', 'Jue', 'Vie', 'Sáb'][d]).join(', ')
  // Con muchos cursos la tabla se achica para que la carátula siga en una hoja.
  const apretada = grupos.length > 5
  const anchoTabla = Math.min(ancho - 60, 190)
  autoTable(doc, {
    startY: y + 11,
    margin: { left: cx - anchoTabla / 2, right: cx - anchoTabla / 2 },
    theme: 'grid',
    head: [['Curso', 'Turno', 'Estudiantes', 'Días', ...periods.map((p) => `Clases ${nombrePeriodo(p).toLowerCase()}`)]],
    body: grupos.map((g) => [g.label, g.shift, g.students.length, diasTexto(g.id), ...periods.map((p) => calendarMap[g.id]?.[p.id]?.length ?? 0)]),
    styles: { fontSize: apretada ? 7 : 9, cellPadding: apretada ? 0.6 : 1.2, halign: 'center', lineColor: [90, 90, 90], lineWidth: 0.15, textColor: COLOR.texto },
    headStyles: { fillColor: [227, 227, 227], textColor: COLOR.texto, fontStyle: 'bold', font: 'times' },
    columnStyles: { 0: { halign: 'left' } },
  })
  const fin = doc.lastAutoTable.finalY

  const partes = ['la hoja de registro (asistencia y evaluación) de cada trimestre']
  if (opciones.filiacion) partes.unshift('la filiación')
  if (opciones.avance) partes.push('el avance de contenidos de tus PDC')
  if (opciones.centralizador && periods.length > 1) partes.push('el centralizador')
  texto(`Cada curso lleva ${partes.join(', ')}.`, cx, fin + 5, { size: 8.5, fuente: 'helvetica', color: COLOR.suave, maxWidth: anchoTabla })

  // ── Firmas, abajo; sólo si queda lugar (con muchos cursos, la tabla manda) ──
  const yF = alto - 22
  if (doc.getNumberOfPages() === 1 && fin + 20 < yF) {
    doc.setDrawColor(...COLOR.texto)
    doc.setLineWidth(0.3)
    for (const [fx, rotulo] of [[cx - 60, 'Firma del maestro(a)'], [cx + 60, 'Vo. Bo. Dirección']]) {
      doc.line(fx - 32, yF, fx + 32, yF)
      texto(rotulo, fx, yF + 4.5, { size: 9.5, estilo: 'italic' })
    }
  }
}

/**
 * La hoja de UNA clase —la guía del día y la lista para marcar—, para
 * imprimirla la mañana de la clase sin bajar el cuaderno entero.
 */
export function crearHojaDelDiaPdf({ config, curso, clase, periodo, notasCurso, marcasCurso, hoja = 'carta', identidad = null }) {
  const formato = (HOJAS[hoja] ?? HOJAS.carta).format
  colorearCuaderno(identidad)
  const doc = new jsPDF({ compress: COMPRIMIR, orientation: 'landscape', unit: 'mm', format: formato })
  paginaClase(doc, { curso, clase, config, periodo, notasCurso, marcasCurso })
  marcaDeAguaEnTodasLasHojas(doc, identidad)
  return doc
}

/**
 * El registro de autoevaluación de UN curso y trimestre, solo, para imprimir
 * (pedido del usuario, 05-10-2026: «la autoevaluación trimestral debe ser
 * imprimible»). Es la misma hoja que va dentro del cuaderno, con la nota de
 * quien ya la cargó y el lugar de la firma.
 */
export function crearRegistroAutoevaluacionPdf({ config, curso, cursos, periodo, casillasPeriodo, casillasDe, hoja = 'carta', identidad = null }) {
  const formato = (HOJAS[hoja] ?? HOJAS.carta).format
  colorearCuaderno(identidad)
  const doc = new jsPDF({ compress: COMPRIMIR, orientation: 'landscape', unit: 'mm', format: formato })
  // Varios paralelos del grado: una hoja por paralelo en el mismo PDF (05-10-2026).
  const lista = (cursos?.length ? cursos : [curso]).filter(Boolean)
  lista.forEach((c, i) => {
    if (i > 0) doc.addPage(formato, 'landscape')
    const delCurso = casillasDe ? casillasDe(c) : casillasPeriodo
    paginaAutoevaluacion(doc, {
      curso: c,
      periodo,
      config,
      notaDe: (s) => valorDeCasilla(delCurso?.[claveEstudiante(s, c)]?.auto, 'auto'),
    })
    const alto = doc.internal.pageSize.getHeight()
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(7)
    doc.setTextColor(...COLOR.suave)
    doc.text('Firma y sello del maestro(a): ____________________', M, alto - 4)
  })
  marcaDeAguaEnTodasLasHojas(doc, identidad)
  return doc
}

/**
 * Arma el cuaderno completo y devuelve el documento (quien llama lo guarda).
 * opciones = { hoja: 'carta'|'oficio'|'a4', filiacion, avance, clases, centralizador, horario }
 * conteo: si llega un objeto, suma ahí las páginas de cada parte con las claves
 * de lib/queImprimir.js (conRegistro, conClases…), para avisar cuántas hojas
 * saldrán antes de descargar.
 */
export function crearCuadernoPdf({ config, selectedGroups, calendarMap, periods, planes, diasPorCurso, horasPorCurso, cargaOficial, marcas, notas, cierres, metas, casillas, nee = {}, trabajos = {}, proyectos = {}, opciones = {}, conteo = null, identidad = null }) {
  const marcaDe = marcaAdaptada(nee, claveEstudiante)
  const hoja = HOJAS[opciones.hoja] ?? HOJAS.carta
  colorearCuaderno(identidad)
  const doc = new jsPDF({ compress: COMPRIMIR, orientation: 'landscape', unit: 'mm', format: hoja.format })
  // Lo que agrega cada parte = páginas después − páginas antes.
  let marca = 0
  const desde = () => { marca = doc.getNumberOfPages() }
  const contar = (clave) => { if (conteo) conteo[clave] = (conteo[clave] ?? 0) + doc.getNumberOfPages() - marca }
  const grupos = [...selectedGroups].sort(
    (a, b) => RANGO_NIVEL(a.level) - RANGO_NIVEL(b.level) || Number(a.grade) - Number(b.grade) || String(a.parallel).localeCompare(String(b.parallel)),
  )
  // Todo se puede quitar (08-10-2026), también la portada y el registro.
  const conPortada = opciones.portada !== false
  // La portada usa la hoja con la que jsPDF empieza.
  if (conPortada) { portada(doc, { config, grupos, periods, calendarMap, diasPorCurso, opciones, identidad }); contar('conPortada') }
  if (opciones.horario !== false) {
    desde()
    doc.addPage(hoja.format, 'landscape')
    // Sin horas escritas no hay hoja: se descarta la página en blanco.
    if (!paginaHorario(doc, { config, grupos, diasPorCurso, horasPorCurso, cargaOficial })) {
      doc.deletePage(doc.getNumberOfPages())
    }
    contar('conHorario')
  }

  for (const curso of grupos) {
    const cualitativo = evaluacionCualitativa(curso)
    // La nota de cada trimestre, para el centralizador.
    const notaDe = {}
    if (opciones.filiacion) {
      desde()
      doc.addPage(hoja.format, 'landscape')
      paginaFiliacion(doc, { curso, config })
      contar('conFiliacion')
    }
    for (const periodo of periods) {
      const fechas = calendarMap[curso.id]?.[periodo.id] ?? []
      const plan = planes?.[curso.id]?.[periodo.id] ?? null
      const conRegistro = opciones.registro !== false
      desde()
      if (conRegistro) doc.addPage(hoja.format, 'landscape')
      const marcasCurso = marcas?.[curso.id] ?? null
      const notasCurso = notas?.[curso.id] ?? null
      const clases = plan && fechas.length
        ? clasesDelPeriodo({ plan, fechas, curso, area: config.area, notasCurso, metas: metas?.[curso.id], trabajos: trabajos?.[curso.id], proyectos, diasSinClases: config.diasSinClases })
        : []
      const confirmado = (clase) => Boolean(clase.num && cierres?.[curso.id]?.[idDelMes(periodo.id, clase.num)])
      const delPapel = casillas?.[curso.id]?.[periodo.id] ?? null
      const casillasDe = clases.length || delPapel
        ? (s, asistencia) => {
            const clave = claveEstudiante(s, curso)
            return combinarCasillas({
              auto: clases.length ? casillasDelRegistro({ notasCurso, clave, clases, confirmado }) : null,
              manual: delPapel?.[clave],
              asistencia,
            })
          }
        : null
      // La autoevaluación va en la hoja del registro si entra; si no, en su hoja.
      let autoEnRegistro = false
      if (cualitativo) {
        if (conRegistro) {
          const conFechas = paginaCualitativa(doc, { curso, periodo, fechas, config, marcasCurso })
          if (!conFechas && fechas.length) paginasAsistenciaMensual(doc, { curso, periodo, fechas, config, formato: hoja.format, marcasCurso })
          contar('conRegistro')
        }
      } else {
        if (conRegistro) {
          const hecho = paginaRegistro(doc, {
            curso,
            periodo,
            fechas,
            plan,
            clases,
            config,
            marcasCurso,
            casillasDe,
            marcaDe,
            conAutoevaluacion: opciones.autoevaluacion !== false,
            notaAutoDe: (s) => valorDeCasilla(delPapel?.[claveEstudiante(s, curso)]?.auto, 'auto'),
          })
          autoEnRegistro = hecho.conAutoevaluacion
          if (!hecho.fechasEnHoja && fechas.length) paginasAsistenciaMensual(doc, { curso, periodo, fechas, config, formato: hoja.format, marcasCurso })
          contar('conRegistro')
        }
        // La nota del trimestre se calcula igual: el centralizador la usa aunque
        // el registro no se imprima.
        notaDe[periodo.id] = Object.fromEntries(
          curso.students.map((s) => {
            const a = asistenciaDe(marcasCurso, s, curso, fechas, config.diasSinClases)
            return [claveEstudiante(s, curso), casillasDe?.(s, a.nota)?.nota ?? null]
          }),
        )
      }
      // La autoevaluación del trimestre, dentro del cuaderno (RM 0001/2026,
      // Art. 6): llena si se cargó, en blanco para llenar a mano si no.
      if (opciones.autoevaluacion !== false && !cualitativo && !autoEnRegistro) {
        desde()
        doc.addPage(hoja.format, 'landscape')
        paginaAutoevaluacion(doc, {
          curso,
          periodo,
          config,
          notaDe: (s) => valorDeCasilla(delPapel?.[claveEstudiante(s, curso)]?.auto, 'auto'),
        })
        contar('conAutoevaluacion')
      }
      // Las clases extra fuera de horario del trimestre, en hoja aparte (08-11-2026).
      if (opciones.clasesExtra !== false) {
        const rango = config.rangosEfectivos?.[periodo.id] ?? {}
        const desdeR = rango.inicio || [...fechas].sort()[0]
        const hastaR = rango.fin || [...fechas].sort().at(-1)
        const extra = desdeR && hastaR ? clasesExtraDelCurso(config.clasesExtra, curso.id, { desde: desdeR, hasta: hastaR }) : []
        if (extra.length) {
          desde()
          doc.addPage(hoja.format, 'landscape')
          paginaClasesExtra(doc, { curso, periodo, config, clases: extra })
          contar('conClasesExtra')
        }
      }
      if (opciones.avance && plan) {
        desde()
        doc.addPage(hoja.format, 'landscape')
        paginaAvance(doc, { curso, periodo, plan, config })
        contar('conAvance')
      }
      // Una hoja por clase: el plan del día y la lista para marcar en la cancha.
      if (opciones.clases && plan && fechas.length) {
        desde()
        for (const clase of clases) {
          doc.addPage(hoja.format, 'landscape')
          paginaClase(doc, { curso, clase, config, periodo, notasCurso, marcasCurso, marcaDe })
        }
        contar('conClases')
      }
    }
    if (opciones.centralizador && periods.length > 1 && !cualitativo) {
      desde()
      doc.addPage(hoja.format, 'landscape')
      paginaCentralizador(doc, { curso, periods, config, notaDe, marcaDe })
      contar('conCentralizador')
    }
  }

  // Sin portada, la primera hoja (la que jsPDF crea al empezar) quedó en blanco.
  if (!conPortada && doc.getNumberOfPages() > 1) doc.deletePage(1)
  const total = doc.getNumberOfPages()
  const w = doc.internal.pageSize.getWidth()
  const h = doc.internal.pageSize.getHeight()
  for (let p = 1; p <= total; p += 1) {
    doc.setPage(p)
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(6.5)
    doc.setTextColor(...COLOR.suave)
    if (p > 1 || !conPortada) doc.text('Firma y sello del maestro(a): ____________________', M, h - 3.5)
    doc.text(`Página ${p} de ${total}`, w - M, h - 3.5, { align: 'right' })
  }
  marcaDeAguaEnTodasLasHojas(doc, identidad)
  return doc
}
