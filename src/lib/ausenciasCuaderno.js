import { ponerMarca } from './asistenciaCuaderno.js'
import { ponerNota, tareaId } from './notasDeClase.js'

/**
 * Estudiantes que faltan por semanas: de viaje, en el hospital, con reposo.
 *
 * POR QUÉ. El maestro les manda la tarea del mes por WhatsApp, la familia le
 * devuelve fotos y esa entrega tiene que terminar en la nota del trimestre
 * (pedido del usuario, 30-09-2026). Sin esto el estudiante salía con faltas y
 * con el trimestre en blanco, o el maestro inventaba notas de clases que no vio.
 *
 *   · Los días de la ausencia son LICENCIA (L): no descuentan en el Ser.
 *   · Cada clase de esos días lleva su tarea; la entrega se marca por dimensión
 *     (tareaId, en notasDeClase.js) y entra al criterio que evaluaba la clase.
 *
 * ausencias = { [cursoId]: { [claveEstudiante]: { motivo, desde, hasta, reducida } } }
 * Una por estudiante: la del próximo viaje reemplaza a la anterior, y lo que
 * entregó en la anterior ya quedó en sus notas.
 */

export const MOTIVOS = [
  { valor: 'viaje', etiqueta: 'Viaje' },
  { valor: 'salud', etiqueta: 'Salud u hospital' },
  { valor: 'otro', etiqueta: 'Otro motivo' },
]
export const nombreMotivo = (m) => MOTIVOS.find((x) => x.valor === m)?.etiqueta ?? 'Ausencia'

/** Cómo se marca cada entrega. Ser: la responsabilidad con la entrega. */
export const ENTREGAS = [
  { valor: 'S', etiqueta: 'Completa', corta: '✓' },
  { valor: 'P', etiqueta: 'Incompleta', corta: '~' },
  { valor: 'N', etiqueta: 'No entregó', corta: '✗' },
]
export const DIMENSIONES_TAREA = [
  { dimension: 'saber', etiqueta: 'Saber', que: 'Lo que aprendió (cuaderno, ficha)' },
  { dimension: 'hacer', etiqueta: 'Hacer', que: 'Lo que produjo o practicó' },
  { dimension: 'ser', etiqueta: 'Ser', que: 'Entregó a tiempo y con cuidado' },
]

export function ponerAusencia(ausencias, { cursoId, clave, datos }) {
  if (!cursoId || !clave) return ausencias ?? {}
  const actual = ausencias?.[cursoId]?.[clave] ?? {}
  return {
    ...ausencias,
    [cursoId]: { ...(ausencias?.[cursoId] ?? {}), [clave]: { ...actual, ...datos } },
  }
}

export function quitarAusencia(ausencias, { cursoId, clave }) {
  if (!ausencias?.[cursoId]?.[clave]) return ausencias ?? {}
  const { [clave]: _fuera, ...resto } = ausencias[cursoId]
  return { ...ausencias, [cursoId]: resto }
}

/** Si la fecha cae dentro de la ausencia (con las dos puntas). */
export const dentro = (a, fecha) =>
  Boolean(a?.desde && fecha && fecha >= a.desde && (!a.hasta || fecha <= a.hasta))

/** La ausencia del estudiante si la fecha cae en ella, o null. */
export function ausenciaEn(ausencias, cursoId, clave, fecha) {
  const a = ausencias?.[cursoId]?.[clave]
  return dentro(a, fecha) ? a : null
}

/**
 * Las clases de la ausencia quedan como licencia. Se respeta lo que diga que
 * vino (A o R); una falta puesta antes de avisar pasa a licencia, porque la
 * ausencia la justifica.
 */
export function licenciasDeLaAusencia(marcas, { cursoId, clave, fechas = [], ausencia }) {
  let salida = marcas
  for (const fecha of fechas) {
    if (!dentro(ausencia, fecha)) continue
    const actual = marcas?.[cursoId]?.[fecha]?.[clave]
    if (actual === 'A' || actual === 'R' || actual === 'L') continue
    salida = ponerMarca(salida, { cursoId, fecha, clave, marca: 'L' })
  }
  return salida
}

/** Marca (o borra, con '') la entrega de una dimensión de la tarea de una clase. */
export const ponerEntrega = (notas, { cursoId, fecha, clave, dimension, valor }) =>
  ponerNota(notas, { cursoId, fecha, clave, productoId: tareaId(dimension), valor })

/** Cuántas tareas entregó, de las clases de la ausencia. */
export function resumenEntregas({ notasCurso, clave, clases = [] }) {
  let completas = 0
  let incompletas = 0
  let sinEntregar = 0
  let pendientes = 0
  for (const clase of clases) {
    const delDia = notasCurso?.[clase.fecha]?.[clave] ?? {}
    const marcas = DIMENSIONES_TAREA.map((d) => delDia[tareaId(d.dimension)]).filter(Boolean)
    if (!marcas.length) pendientes++
    else if (marcas.every((m) => m === 'S')) completas++
    else if (marcas.every((m) => m === 'N')) sinEntregar++
    else incompletas++
  }
  return { clases: clases.length, completas, incompletas, sinEntregar, pendientes }
}

/**
 * Las actividades de la tarea de una semana, en palabras para la familia. No
 * inventa contenido: sale del tema, la actividad de la semana del PDC y lo que
 * se evaluaba en la clase. Con carga reducida (salud) sólo lo esencial.
 */
export function actividadesDeTarea(clase, { reducida = false } = {}) {
  const tema = String(clase?.tema ?? '').trim() || 'el tema de la semana'
  const productos = (clase?.productos ?? []).filter(Boolean)
  const saber = productos.find((p) => p.dimension === 'saber')
  const hacer = productos.find((p) => p.dimension === 'hacer')
  const lista = [
    {
      dimension: 'saber',
      texto: `Lee o pide que te expliquen «${tema}» y escribe en tu cuaderno con tus palabras lo más importante (5 a 8 líneas o un dibujo con nombres).`,
    },
  ]
  if (saber?.consigna && !reducida) lista.push({ dimension: 'saber', texto: saber.consigna })
  lista.push({
    dimension: 'hacer',
    texto:
      hacer?.consigna && !reducida
        ? `${hacer.consigna} Si no se puede hacer en casa, dibuja o explica cómo lo harías.`
        : `Haz un ejemplo, dibujo o práctica sencilla de «${tema}» y guárdalo para la foto.`,
  })
  if (clase?.actividad && !reducida)
    lista.push({ dimension: 'hacer', texto: `Idea de la clase: ${clase.actividad}` })
  return lista
}

/**
 * Las clases de la ausencia agrupadas por semana del PDC: la tarea se manda y
 * se recibe por semana (una foto por semana), aunque haya dos clases en ella.
 * La entrega de la semana se anota en TODAS sus clases.
 */
export function semanasDeLaAusencia(clases = [], ausencia) {
  const semanas = []
  for (const clase of clases) {
    if (!dentro(ausencia, clase.fecha)) continue
    const k = clase.num && clase.semana ? `${clase.num}-${clase.semana}` : `f-${clase.fecha}`
    let s = semanas.find((x) => x.clave === k)
    if (!s) {
      s = { clave: k, num: clase.num, semana: clase.semana, tema: clase.tema, clases: [] }
      semanas.push(s)
    }
    s.clases.push(clase)
  }
  return semanas.map((s, i) => ({ ...s, numero: i + 1, entrega: s.clases.at(-1).fecha }))
}

/** La entrega anotada de una semana y dimensión (la de su primera clase). */
export const entregaDe = (notasCurso, clave, semana, dimension) =>
  notasCurso?.[semana.clases[0]?.fecha]?.[clave]?.[tareaId(dimension)] ?? ''

/** Anota la entrega de una semana en todas sus clases. */
export function ponerEntregaSemana(notas, { cursoId, clave, semana, dimension, valor }) {
  let salida = notas
  for (const c of semana.clases)
    salida = ponerEntrega(salida, { cursoId, fecha: c.fecha, clave, dimension, valor })
  return salida
}

/**
 * Quita las licencias que la ausencia puso desde `desde` en adelante: al volver
 * antes, o al acortarla, esos días ya no son de licencia. Las pasadas se
 * quedan (sí faltó) y sólo se tocan las L: lo que el maestro marcó, no.
 */
export function quitarLicenciasDesde(marcas, { cursoId, clave, fechas = [], ausencia, desde }) {
  let salida = marcas
  for (const fecha of fechas) {
    if (fecha < desde || !dentro(ausencia, fecha)) continue
    if (salida?.[cursoId]?.[fecha]?.[clave] === 'L')
      salida = ponerMarca(salida, { cursoId, fecha, clave, marca: '' })
  }
  return salida
}
