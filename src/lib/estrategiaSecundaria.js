import { ACTIVIDADES } from './estrategiaSecundariaActividades.js'
import { BANCO } from './estrategiaSecundariaBanco.js'
import {
  AREAS_SEC,
  CAPACIDADES,
  CRITERIOS,
  FUENTE_SEC,
  GENERALES,
  NIVELES_SEC,
} from './estrategiaSecundariaDatos.js'

/**
 * La Estrategia Nacional de Fortalecimiento en Secundaria (dueño, 19-10-2026):
 * el documento del Ministerio para Secundaria, llevado al PDC y al Cuaderno.
 *
 * QUÉ PIDE EL DOCUMENTO. Una rutina de 15 a 30 minutos, al inicio, en el
 * desarrollo o al cierre de la clase, «mínimo cuatro sesiones por área y año
 * de escolaridad» en el trimestre, que fortalezca una de cinco capacidades
 * (lectura, escritura, comunicación oral, lógico-matemático, indagación) con
 * las actividades de su Anexo 1 para cada área. Se valora en Inicial / En
 * proceso / Logrado, sin nota, y del 1 al 4 de diciembre se reporta.
 *
 * POR QUÉ ASÍ, y no como Primaria (lib/estrategiaEnMateria.js):
 * - Secundaria no tiene aprendizajes fundamentales por año. Inventarlos haría
 *   pasar por oficial una lista que no lo es; la unidad oficial es la
 *   capacidad, y lo concreto es uno de sus cuatro criterios (punto 5.1) y la
 *   actividad del área. Por eso aquí la capacidad SÍ va en el rótulo (lo que
 *   en Primaria se retiró con el PR #31): en Secundaria es lo que el Ministerio
 *   manda, y nunca va sola, siempre con su criterio y su actividad.
 * - Las actividades son del propio Ministerio para el área: el rótulo dice
 *   «Actividad de la Estrategia», no «articulada a». Donde el Anexo 1 no trae
 *   actividad (Lengua Extranjera, Lengua Originaria, lógico-matemático en tres
 *   áreas) va la orientación general del punto 4, y el rótulo lo dice.
 * - La actividad completa (lecturas, tablas, dibujos) son las páginas del PDF
 *   del Ministerio, que el Word adjunta al final: en la tabla del PDC va sólo
 *   lo que se hace, en pocas líneas.
 */

export const PREFIJO_SECUNDARIA = 'Actividad de la Estrategia Nacional de Fortalecimiento'

/** Las semanas por defecto: dos por PDC, para llegar a las cuatro del trimestre. */
export const SEMANAS_POR_DEFECTO = [0, 2]
export const MINUTOS = [15, 20, 30]

const sinTildes = (s) =>
  String(s ?? '')
    .toLowerCase()
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')

export const esSecundaria = (nivel) => sinTildes(nivel).includes('secundaria')

/** La clave del área de Secundaria (bio, fis, cos…), o null. */
export function claveAreaSecundaria(area) {
  const a = sinTildes(area)
  if (!a) return null
  return AREAS_SEC.find(([, re]) => re.test(a))?.[0] ?? null
}

export const nombreAreaSec = (clave) => AREAS_SEC.find(([k]) => k === clave)?.[2] ?? ''
export const capacidad = (k) => CAPACIDADES.find((c) => c.k === k) ?? null
export const nivelSec = (v) => NIVELES_SEC[v] ?? null

const ACTS = ACTIVIDADES.map(([id, titulo, r, e, crit, desde, hasta]) => {
  const [area, cap] = id.split('.')
  return { id, area, cap, titulo, r, e, crit, paginas: [desde, hasta], general: false }
})

const GENS = Object.entries(GENERALES).flatMap(([cap, lista]) =>
  lista.map(([r, e], i) => ({
    id: `gen.${cap}.${i}`,
    area: null,
    cap,
    titulo: 'Orientación general del documento',
    r,
    e,
    crit: 0,
    paginas: null,
    general: true,
  })),
)

// El banco propio (dueño, 19-10-2026): el Anexo 1 trae unas dos actividades
// por capacidad y área, iguales de 1.° a 6.°, y ninguna para Lengua
// Extranjera; un maestro que la usa todo el año repetía las mismas. Son
// propuestas escritas a mano a partir del documento, separadas por años, y el
// rótulo del PDC lo dice: no pasan por actividades del Ministerio.
const PROPIAS = BANCO.map(([id, anios, titulo, r, e, crit]) => {
  const [, area, cap] = id.split('.')
  return { id, area, cap, titulo, r, e, crit, anios, paginas: null, general: false, banco: true }
})

const anioDe = (grado) => Number(String(grado ?? '').match(/\d/)?.[0] ?? 0)
/** 1.° a 3.° o 4.° a 6.°; sin grado, se ofrecen las dos. */
const delTramo = (a, grado) => {
  const n = anioDe(grado)
  if (!n) return true
  return a.anios === (n <= 3 ? '1-3' : '4-6')
}

export const actividadPorId = (id) =>
  ACTS.find((a) => a.id === id) ??
  PROPIAS.find((a) => a.id === id) ??
  GENS.find((a) => a.id === id) ??
  null

/** Las actividades del Anexo 1 de un área para una capacidad (puede ser []). */
export const actividadesDelArea = (clave, cap) =>
  ACTS.filter((a) => a.area === clave && a.cap === cap)

/** Las del banco propio para el área, la capacidad y el año. */
export const propiasDelArea = (clave, cap, grado) =>
  PROPIAS.filter((a) => a.area === clave && a.cap === cap && delTramo(a, grado))

/**
 * Lo que se ofrece para una capacidad: primero las del Ministerio para el
 * área, después las del banco propio para su año; si no hay ninguna, las
 * orientaciones generales del punto 4.
 */
export function opcionesDe(clave, cap, grado) {
  const delArea = [...actividadesDelArea(clave, cap), ...propiasDelArea(clave, cap, grado)]
  return delArea.length ? delArea : GENS.filter((g) => g.cap === cap)
}

/** Las cinco capacidades, con cuántas actividades hay para el área y el año. */
export const capacidadesDelArea = (clave, grado) =>
  CAPACIDADES.map((c) => ({
    ...c,
    delArea: actividadesDelArea(clave, c.k).length + propiasDelArea(clave, c.k, grado).length,
  }))

/**
 * Las sesiones que se proponen al elegir una capacidad: una por semana
 * elegida, recorriendo las actividades del área en orden (la 1 la primera
 * semana, la 2 la siguiente) para no repetir la misma.
 */
export function proponerSesiones(clave, cap, semanas = SEMANAS_POR_DEFECTO, grado) {
  const lista = opcionesDe(clave, cap, grado)
  if (!lista.length) return []
  return [...semanas]
    .sort((a, b) => a - b)
    .map((s, i) => {
      const act = lista[i % lista.length]
      return { s, act: act.id, crit: act.crit }
    })
}

/** El tema dentro de una frase: «La célula» → «la célula». */
const enFrase = (tema) => {
  const t = String(tema ?? '')
    .trim()
    .replace(/\.$/, '')
  if (!t) return ''
  return /^[A-ZÁÉÍÓÚÑ]{2}/.test(t) ? t : t.charAt(0).toLowerCase() + t.slice(1)
}

/** La línea que va dentro del momento metodológico de esa semana. */
export function lineaSesion(act, { tema = '', minutos = 20, clave = '' } = {}) {
  const cap = capacidad(act.cap)?.nombre ?? ''
  const origen = act.general
    ? 'Orientación general del documento (punto 4)'
    : act.banco
      ? `«${act.titulo}» (propuesta basada en el documento, ${nombreAreaSec(act.area || clave)})`
      : `«${act.titulo}» (Anexo 1, ${nombreAreaSec(act.area || clave)})`
  const t = enFrase(tema)
  const conTema = t ? ` Se relaciona con el contenido «${t}».` : ''
  return `${PREFIJO_SECUNDARIA} · ${cap} · ${minutos} min · ${origen}: ${act.r}${conTema} Evidencia: ${act.e}`
}

/** El criterio con el que se verifica, en su línea aparte (no suma a la nota). */
export function lineaVerificacion(act, crit) {
  const cap = capacidad(act.cap)?.nombre ?? ''
  const lista = CRITERIOS[act.cap] ?? []
  const texto = lista[crit] ?? lista[act.crit] ?? lista[0] ?? ''
  return `${cap}: ${texto} (Inicial / En proceso / Logrado)`
}

/** ¿Esta elección del área es de Secundaria? */
export const esEstrategiaSecundaria = (est) => est?.id === 'sec'

/**
 * Lo que la Estrategia de Secundaria agrega a un área del PDC, con la misma
 * forma que la de Primaria (`porSemana`, `verificacion`) más `material`: las
 * páginas del documento que el Word adjunta. null si no aplica.
 */
export function estrategiaSecundariaDeArea(areaObj, { nivel } = {}) {
  const est = areaObj?.estrategia
  if (!esEstrategiaSecundaria(est) || !esSecundaria(nivel)) return null
  const clave = claveAreaSecundaria(areaObj.area)
  const sesiones = (est.sesiones ?? [])
    .map((x) => ({ ...x, a: actividadPorId(x.act) }))
    .filter((x) => x.a && x.s >= 0 && x.s <= 3)
  if (!sesiones.length) return null
  const momento = est.momento
  const minutos = MINUTOS.includes(Number(est.minutos)) ? Number(est.minutos) : 20
  const porSemana = [0, 1, 2, 3].map((i) => {
    const deEsta = sesiones.filter((x) => x.s === i)
    if (!deEsta.length) return null
    const tema = areaObj.semanas?.[i]?.contenido?.titulo ?? ''
    return {
      momento,
      lineas: deEsta.map((x) => lineaSesion(x.a, { tema, minutos, clave })),
    }
  })
  const verificacion = [...new Set(sesiones.map((x) => lineaVerificacion(x.a, x.crit)))]
  const vistas = new Set()
  const material = []
  for (const { a } of sesiones) {
    if (!a.paginas || vistas.has(a.id)) continue
    vistas.add(a.id)
    material.push({
      id: a.id,
      titulo: a.titulo,
      capacidad: capacidad(a.cap)?.nombre ?? '',
      area: nombreAreaSec(a.area),
      paginas: a.paginas,
    })
  }
  return { porSemana, verificacion, material }
}

/** Las páginas del PDF que hay que adjuntar, en orden y sin repetir. */
export const paginasDelMaterial = (material = []) => {
  const p = new Set()
  for (const m of material) for (let i = m.paginas[0]; i <= m.paginas[1]; i++) p.add(i)
  return [...p].sort((a, b) => a - b)
}

// La portada y el índice no llevan número: la página 12 del PDF es la «10»
// impresa, que es la que el maestro busca en su copia.
export const paginaImpresa = (n) => n - 2

export const urlPagina = (n) => `/estrategia-secundaria/p-${String(n).padStart(3, '0')}.jpg`

export const TITULO_MATERIAL = 'MATERIAL DE LA ESTRATEGIA NACIONAL PARA EL MAESTRO'
export const NOTA_MATERIAL = `Páginas del documento del Ministerio con la actividad completa (lectura, consignas, ejemplos y evidencia). Fuente: ${FUENTE_SEC}, Anexo 1.`

// ── Cuaderno ────────────────────────────────────────────────────────────────
// Las marcas van en el mismo `refuerzo` del Cuaderno que la Ruta de Primaria
// (y así suben solas a la cuenta, lib/estrategiaRespaldo.js), con el
// indicador `sec-<capacidad>`. Lo que no es de un estudiante (qué capacidades
// trabaja el curso, cuántas sesiones van) va en la experiencia del curso.

export const indSec = (cap) => `sec-${cap}`
// Las llaves de la experiencia llevan «sec-» para no cruzarse con las preguntas
// de la Ruta de Primaria, que viven en el mismo lugar.
export const EXP_CAPACIDADES = 'sec-capacidades'
export const EXP_SESIONES = 'sec-sesiones'
export const NIVELES_ORDEN = ['N', 'P', 'L']

/** Las capacidades que el maestro trabaja en el curso (1 o 2), guardadas como «lec,ora». */
export const capacidadesElegidas = (exp) =>
  String(exp?.[EXP_CAPACIDADES] ?? '')
    .split(',')
    .filter((k) => CAPACIDADES.some((c) => c.k === k))

/** Las capacidades que se sugieren por área, antes de que el maestro elija. */
const SUGERIDAS = {
  mat: ['log'],
  fis: ['log', 'ind'],
  qui: ['ind', 'log'],
  bio: ['ind', 'lec'],
  cyl: ['lec', 'esc'],
  lex: ['lec', 'ora'],
  lor: ['ora', 'lec'],
  cs: ['lec', 'esc'],
  cos: ['lec', 'ora'],
  val: ['lec', 'ora'],
  tec: ['lec', 'log'],
  apv: ['lec', 'ora'],
  mus: ['lec', 'log'],
  ef: ['lec', 'ora'],
}
export const capacidadesSugeridas = (clave) => SUGERIDAS[clave] ?? ['lec']

export const MAX_SESIONES = 12
export const sesionesHechas = (exp) => {
  const n = Number.parseInt(exp?.[EXP_SESIONES] ?? '0', 10)
  return Number.isFinite(n) && n > 0 ? Math.min(n, MAX_SESIONES) : 0
}

/** Las preguntas de la parte cualitativa del reporte, para Secundaria. */
export const PREGUNTAS_SECUNDARIA = [
  {
    id: 'sec-funciono',
    titulo: '¿Qué funcionó mejor?',
    ayudas: ['Las lecturas cortas del tema', 'El trabajo en parejas', 'Los debates'],
  },
  {
    id: 'sec-dificultades',
    titulo: '¿Qué dificultades hubo?',
    ayudas: ['Poco tiempo en el horario', 'Inasistencia', 'Faltó material impreso'],
  },
  {
    id: 'sec-evidencias',
    titulo: 'Evidencias recogidas',
    ayudas: ['Fichas de lectura', 'Textos escritos', 'Registros de debate', 'Bitácoras'],
  },
  { id: 'sec-practica', titulo: 'Una buena práctica para compartir', ayudas: [] },
  {
    id: 'sec-sigue',
    titulo: '¿Qué sigue con los que aún están en Inicial?',
    ayudas: ['Tutoría entre pares', 'Retomarlo en el diagnóstico de 2027'],
  },
]

/**
 * Inicio contra cierre de una capacidad en el curso: cuántos en cada nivel,
 * cuántos subieron y quiénes siguen sin llegar a Logrado ni subir.
 * `marca(s, momento)` devuelve 'N' | 'P' | 'L' | ''.
 */
export function cambioDelCurso(estudiantes = [], marca) {
  const inicio = { N: 0, P: 0, L: 0, sin: 0 }
  const cierre = { N: 0, P: 0, L: 0, sin: 0 }
  const rango = { N: 0, P: 1, L: 2 }
  let subieron = 0
  const siguen = []
  for (const s of estudiantes) {
    const d = marca(s, 'd')
    const c = marca(s, 'c')
    inicio[d || 'sin'] += 1
    cierre[c || 'sin'] += 1
    if (d && c && rango[c] > rango[d]) subieron += 1
    if (c && c !== 'L' && !(d && rango[c] > rango[d])) siguen.push(s)
  }
  return { inicio, cierre, subieron, siguen }
}

/** La frase del reporte, con cantidades de estudiantes (sin porcentajes). */
export function fraseSecundaria(inicio, cierre) {
  const marcadosCierre = cierre.N + cierre.P + cierre.L
  const marcadosInicio = inicio.N + inicio.P + inicio.L
  if (!marcadosCierre) return 'Todavía sin marcas de cierre.'
  if (!marcadosInicio) return `Al cierre, ${cierre.L} en Logrado.`
  return `En Inicial pasaron de ${inicio.N} a ${cierre.N}. En Logrado, de ${inicio.L} a ${cierre.L}.`
}
