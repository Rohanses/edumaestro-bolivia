import {
  EVALUACION_PDC_BALONCESTO,
  EVALUACION_PDC_BALONCESTO_2,
  EVIDENCIAS_BALONCESTO,
} from './baloncestoEvaluacion.js'
import {
  EVALUACION_PDC_VOLEIBOL,
  EVALUACION_PDC_VOLEIBOL_2,
  EVIDENCIAS_VOLEIBOL,
} from './voleibolEvaluacion.js'

/**
 * Los TIPOS DE EVIDENCIA de Educación Física (decisión del usuario, 07-10-2026).
 *
 * POR QUÉ. La nota de EF salía casi toda de la cancha y con escalas de
 * apreciación: el cuaderno, las lecciones y las fichas no contaban, aunque el
 * Saber vale 45 de 100 (RM 0001/2026, Art. 29). Cada clase califica ahora
 * evidencias de estos tipos, en la HOJA DE CLASE de ese día.
 *
 * El REGISTRO PRINCIPAL no cambia de forma: sigue por criterio del PDC, y cada
 * casilla es el promedio de los trabajos que evidencian ese criterio; si no
 * entran en 5, se agrupan por PDC (clasesDelMes.js, columnasDelRegistro). El
 * tipo sirve para la programación de evaluaciones y para el rótulo corto de la
 * hoja de clase («Lec», «Mar1»).
 *
 * TODO SE CUENTA. Las evidencias son conteos con su total: aciertos sobre la
 * clave, puntos del cotejo que cumple, logros sobre los intentos. Se guardan
 * con la medición «conteo» de notasDeClase.js, así que la pantalla de calificar
 * y el cierre del mes las entienden sin cambios.
 */
export const CASILLAS = {
  saber: [
    { id: 'lecciones', nombre: 'Lecciones', instrumento: 'Clave de respuestas' },
    { id: 'fichas', nombre: 'Fichas', instrumento: 'Clave de respuestas' },
    { id: 'resumen', nombre: 'Resumen y dibujo', instrumento: 'Lista de cotejo' },
    { id: 'cuaderno', nombre: 'Cuaderno al día', instrumento: 'Lista de cotejo' },
    { id: 'explica', nombre: 'Explica y enseña', instrumento: 'Lista de cotejo' },
  ],
  hacer: [
    { id: 'tecnica', nombre: 'Técnica', instrumento: 'Lista de cotejo' },
    { id: 'juego', nombre: 'En el juego', instrumento: 'Lista de cotejo' },
    { id: 'marcas', nombre: 'Marcas', instrumento: 'Logros sobre intentos' },
    { id: 'retos', nombre: 'Retos en casa', instrumento: 'Lista de cotejo' },
    { id: 'demostracion', nombre: 'Demostración', instrumento: 'Lista de cotejo' },
  ],
}

const DIMENSION_DE = Object.fromEntries(
  Object.entries(CASILLAS).flatMap(([dim, lista]) => lista.map((c) => [c.id, dim])),
)
export const casillaPorId = (id) =>
  [...CASILLAS.saber, ...CASILLAS.hacer].find((c) => c.id === id) ?? null

/** Lo que se revisa del cuaderno del estudiante en la evaluación de cada PDC. */
export const COTEJO_CUADERNO = [
  'Tiene todas las páginas del mes',
  'Cada página con fecha y título',
  'Ordenado y se entiende',
  'Los retos con la firma de la familia',
]

/** Lo que se mira cuando un estudiante explica a la clase. */
export const COTEJO_EXPLICA = ['Lo nombra bien', 'Lo demuestra', 'Corrige un error de un compañero']

/** Lo que se mira del reto en casa. */
export const COTEJO_RETO = ['Lo hizo y anotó su marca', 'Trae la firma de la familia']

// Las familias que ya tienen evaluación por evidencias. Las demás siguen con la
// evaluación de siempre hasta que se escriban (voleibol es la muestra).
const EVIDENCIAS = { ...EVIDENCIAS_VOLEIBOL, ...EVIDENCIAS_BALONCESTO }
// Un bloque por MES de cada familia: cada uno con su lección y sus estaciones.
const EVALUACION_PDC = {
  voleibol: [EVALUACION_PDC_VOLEIBOL, EVALUACION_PDC_VOLEIBOL_2],
  baloncesto: [EVALUACION_PDC_BALONCESTO, EVALUACION_PDC_BALONCESTO_2],
}

export const tieneEvidencias = (guia) => Boolean(guia?.id && EVIDENCIAS[guia.id])

/** Lo de una guía para la casa (su página del cuadernillo y su reto), o null. */
export const tareaDeCasa = (guia) => {
  const e = EVIDENCIAS[guia?.id]
  return e ? { casa: e.casa ?? null, reto: e.reto ?? null } : null
}

const producto = ({ id, casilla, titulo, total, items, consigna, donde, cuando }) => ({
  id,
  casilla,
  dimension: DIMENSION_DE[casilla],
  medicion: 'conteo',
  meta: total,
  titulo,
  items: items ?? null,
  consigna: consigna ?? '',
  donde,
  cuando,
})

/**
 * Lo que se califica en una clase con guía (no la de evaluación del PDC).
 *
 * @param guia     la guía de la clase (voleibol.js)
 * @param anterior la guía de la clase ANTERIOR del mes: su página del
 *                 cuadernillo y su reto se revisan HOY, al pasar lista
 * @returns productos en el formato de notasDeClase.js, cada uno con su casilla
 */
export function evidenciasDeClase(guia, anterior = null) {
  const e = EVIDENCIAS[guia?.id]
  if (!e) return []
  const salida = []
  const { enClase } = e
  salida.push(
    producto({
      id: `${guia.id}:${enClase.casilla}`,
      casilla: enClase.casilla,
      titulo: enClase.que,
      total: enClase.puntos.length,
      items: enClase.puntos,
      donde: 'cancha',
      cuando: 'Al terminar la práctica',
    }),
  )
  if (e.explica)
    salida.push(
      producto({
        id: `${guia.id}:explica`,
        casilla: 'explica',
        titulo: `Explica: ${e.explica.que}`,
        total: COTEJO_EXPLICA.length,
        items: COTEJO_EXPLICA,
        consigna: 'Por turnos: unos estudiantes hoy y otros en la clase siguiente.',
        donde: 'cancha',
        cuando: 'Durante el juego',
      }),
    )
  return [...salida, ...revisionDeLaAnterior(anterior)]
}

/**
 * La tarea de la clase anterior (su página del cuadernillo y su reto), que se
 * revisa HOY al pasar lista: se hace en casa entre una clase y otra.
 */
export function revisionDeLaAnterior(anterior) {
  const salida = []
  const prev = EVIDENCIAS[anterior?.id]
  if (prev?.casa)
    salida.push(
      producto({
        id: `${anterior.id}:${prev.casa.casilla}`,
        casilla: prev.casa.casilla,
        titulo: `Cuadernillo: «${anterior.pagina?.titulo ?? anterior.titulo}»`,
        total: prev.casa.clave?.length ?? prev.casa.puntos.length,
        items: prev.casa.clave ?? prev.casa.puntos,
        consigna: prev.casa.clave ? 'Aciertos según la clave.' : 'Puntos del cotejo que cumple.',
        donde: 'cuadernillo',
        cuando: 'Al pasar lista',
      }),
    )
  if (prev?.reto)
    salida.push(
      producto({
        id: `${anterior.id}:retos`,
        casilla: 'retos',
        titulo: `Reto en casa: ${prev.reto.que}`,
        total: COTEJO_RETO.length,
        items: COTEJO_RETO,
        donde: 'cuadernillo',
        cuando: 'Al pasar lista',
      }),
    )
  return salida
}

/** La familia de una guía por su id («vo4-saque» es de voleibol). */
const FAMILIA_POR_PREFIJO = { vo: 'voleibol', bk: 'baloncesto' }
const familiaDeGuia = (guia) => FAMILIA_POR_PREFIJO[String(guia?.id ?? '').slice(0, 2)] ?? null
/** ¿La familia de la guía ya se califica por evidencias (vóley, básquet)? */
export const conEvidencias = (guia) => Boolean(EVALUACION_PDC[familiaDeGuia(guia)])
const gradoDeGuia = (guia) => Number(String(guia?.id ?? '').match(/\d/)?.[0]) || null

/**
 * La evaluación del mes al que pertenece la guía, con su número de bloque: el
 * 1.º mes conserva el id de siempre («pdc-voleibol-4») para no dejar sin
 * casilla las notas ya puestas; los siguientes llevan «-2», «-3»…
 */
function evaluacionDeLaGuia(guia) {
  const bloques = EVALUACION_PDC[familiaDeGuia(guia)] ?? []
  const grado = gradoDeGuia(guia)
  const i = Math.max(
    0,
    bloques.findIndex((b) => b?.[grado]?.guias?.includes(guia?.id)),
  )
  const ev = bloques[i]?.[grado]
  return ev ? { ev, sufijo: i > 0 ? `-${i + 1}` : '' } : null
}

/**
 * La evaluación del PDC: la última clase del mes. Lección de 5 preguntas (con
 * clave), circuito de estaciones y revisión del cuaderno. Más lo que quedó de
 * la clase anterior (su ficha y su reto), que se revisa al empezar.
 *
 * @returns { titulo, leccion, estaciones, productos } o null si la familia no
 *          tiene todavía evaluación por evidencias
 */
export function evaluacionDelPdc(guia, anterior = null) {
  const encontrada = evaluacionDeLaGuia(guia)
  if (!encontrada) return null
  const { ev, sufijo } = encontrada
  const base = `pdc-${familiaDeGuia(guia)}-${gradoDeGuia(guia)}${sufijo}`
  const productos = [
    producto({
      id: `${base}:leccion`,
      casilla: 'lecciones',
      titulo: `Lección: ${ev.titulo}`,
      total: ev.leccion.length,
      items: ev.leccion.map((q) => q.r),
      consigna: 'Aciertos según la clave.',
      donde: 'hoja',
      cuando: 'Minutos 10 a 25',
    }),
    ...ev.estaciones.map((s, i) =>
      producto({
        id: `${base}:e${i + 1}`,
        casilla: 'marcas',
        titulo: `Estación ${i + 1}: ${s.que}`,
        total: s.intentos,
        consigna: `Cuántos logra de ${s.intentos}.`,
        donde: 'cancha',
        cuando: 'Minutos 25 a 60',
      }),
    ),
    producto({
      id: `${base}:cuaderno`,
      casilla: 'cuaderno',
      titulo: 'Cuaderno al día',
      total: COTEJO_CUADERNO.length,
      items: COTEJO_CUADERNO,
      donde: 'cuadernillo',
      cuando: 'Mientras los demás hacen la lección',
    }),
    ...revisionDeLaAnterior(anterior),
  ]
  return { titulo: ev.titulo, leccion: ev.leccion, estaciones: ev.estaciones, productos }
}

/**
 * La evaluación FINAL del trimestre (Reglamento, Art. 61), armada con las
 * lecciones de los PDC del trimestre: no hace falta escribir otra. Suma a la
 * nota (decisión del usuario, 07-10-2026) en la casilla Lecciones, y además
 * arma la lista de nivelación de quien no llegue a 51.
 *
 * @param guiasDeEvaluacion la guía de la clase de evaluación de cada PDC
 * @param porPdc            cuántas preguntas tomar de cada lección
 */
export function evaluacionFinal(guiasDeEvaluacion = [], { porPdc = 4 } = {}) {
  // Dos PDC del mismo tema traen la misma lección: cada pregunta, una vez.
  const vistas = new Set()
  const preguntas = guiasDeEvaluacion
    .flatMap((g) => {
      const ev = evaluacionDeLaGuia(g)?.ev
      return (ev?.leccion ?? []).slice(0, porPdc).map((q) => ({ ...q, tema: ev.titulo }))
    })
    .filter((q) => !vistas.has(q.p) && vistas.add(q.p))
  if (!preguntas.length) return null
  return {
    preguntas,
    producto: producto({
      id: 'final:leccion',
      casilla: 'lecciones',
      titulo: 'Evaluación final del trimestre',
      total: preguntas.length,
      items: preguntas.map((q) => q.r),
      consigna: 'Aciertos según la clave.',
      donde: 'hoja',
      cuando: 'Última semana del trimestre',
    }),
  }
}

/**
 * Lo que se mira en la demostración de fin de trimestre: conductas que se ven,
 * no «coopera casi siempre». Va a la casilla Demostración (Hacer).
 */
export const COTEJO_DEMOSTRACION = [
  'Hace los movimientos al ritmo de la música',
  'Cambia de formación a tiempo',
  'Usa el material y, si se le cae, lo recoge y sigue',
  'Termina la coreografía con su grupo',
]

export function evidenciaDeDemostracion(proyecto) {
  return producto({
    id: `demostracion:${proyecto?.id ?? 'proyecto'}`,
    casilla: 'demostracion',
    titulo: `Demostración: ${proyecto?.nombre || 'proyecto de fin de trimestre'}`,
    total: COTEJO_DEMOSTRACION.length,
    items: COTEJO_DEMOSTRACION,
    donde: 'cancha',
    cuando: 'El día de la demostración',
  })
}
