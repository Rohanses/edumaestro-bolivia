import { PESOS } from './cuadernoPDC.js'

/**
 * Lo que el maestro marca en cada clase, y cómo se vuelve nota.
 *
 * POR QUÉ. La hoja del día trae tres cosas por evaluar y 37 estudiantes: marcar
 * uno por uno en 80 minutos de cancha no se puede. El usuario lo dijo claro
 * (23-09-2026) y pidió una forma ágil. Aquí están las reglas de ese registro:
 *   · se marca POR EXCEPCIÓN —«todos cumplieron» y después los que no—,
 *   · el conteo se lleva con un número (7 de 10), no con diez casillas,
 *   · y cada marca se convierte a puntaje sobre el peso de su dimensión.
 *
 * Ser 10 · Saber 45 · Hacer 40 (RM 0001/2026). Un estudiante sin marcas no
 * tiene nota: en blanco no es cero.
 */

/** Cuánto vale cada forma de marcar, de 0 a 1. */
export const VALOR_COTEJO = { S: 1, P: 0.6, N: 0 }
export const VALOR_NIVELES = { 1: 0.4, 2: 0.7, 3: 1 }

/** Lo que se marca por defecto con «todos cumplieron». */
export const POR_DEFECTO = { cotejo: 'S', niveles: '3', conteo: null }

/** De la marca cruda al 0–1. `null` si no hay nada marcado o no se entiende. */
export function fraccion(producto, marca) {
  if (marca === '' || marca === null || marca === undefined) return null
  if (producto?.medicion === 'conteo') {
    // «No presentó» en un trabajo con puntaje: cuenta como cero, igual que el «No».
    if (String(marca).toUpperCase() === 'NP') return 0
    const n = Number(marca)
    const meta = Number(producto.meta) || 1
    if (!Number.isFinite(n) || n < 0) return null
    return Math.min(1, n / meta)
  }
  if (producto?.medicion === 'cotejo') return VALOR_COTEJO[String(marca).toUpperCase()] ?? null
  const v = VALOR_NIVELES[String(marca)]
  return v ?? null
}

/**
 * Las tareas a distancia (lib/ausenciasCuaderno.js): quien estuvo de viaje o en
 * el hospital no hizo lo de la clase, hizo la tarea del mes. Su entrega se
 * marca por dimensión con esta clave, en la MISMA fecha de la clase, y cuenta
 * para el criterio del PDC que evaluaba esa clase: así llega al registro y al
 * centralizador como cualquier otra nota (pedido del usuario, 30-09-2026).
 */
export const tareaId = (dimension) => `tarea:${dimension}`
const DIMENSIONES = ['ser', 'saber', 'hacer']

/**
 * Lo que cuenta de un estudiante en una clase: sus productos o, en la dimensión
 * donde entregó una tarea a distancia, la tarea en su lugar.
 * @returns [{ producto, marca }]
 */
export function loDeLaClase(clase, delDia) {
  const salida = []
  for (const dimension of DIMENSIONES) {
    const tarea = delDia?.[tareaId(dimension)]
    const propios = (clase?.productos ?? []).filter((p) => p?.dimension === dimension)
    if (tarea !== undefined && tarea !== '') {
      salida.push({
        producto: {
          id: tareaId(dimension),
          dimension,
          medicion: 'cotejo',
          criterio: propios[0]?.criterio ?? null,
        },
        marca: tarea,
      })
    } else {
      for (const p of propios) salida.push({ producto: p, marca: delDia?.[p.id] })
    }
  }
  return salida
}

/** Pone una marca sin tocar lo demás (estado inmutable de React). */
export function ponerNota(notas, { cursoId, fecha, clave, productoId, valor }) {
  if (!cursoId || !fecha || !clave || !productoId) return notas
  const delDia = { ...(notas?.[cursoId]?.[fecha] ?? {}) }
  const delEstudiante = { ...(delDia[clave] ?? {}) }
  if (valor === '' || valor === null || valor === undefined) delete delEstudiante[productoId]
  else delEstudiante[productoId] = valor
  if (Object.keys(delEstudiante).length) delDia[clave] = delEstudiante
  else delete delDia[clave]
  return { ...notas, [cursoId]: { ...(notas?.[cursoId] ?? {}), [fecha]: delDia } }
}

/** Las marcas de asistencia con las que el estudiante no estuvo en la clase. */
const NO_VINO = new Set(['F', 'L'])

/** Quiénes no estuvieron ese día (falta o licencia), según la lista. */
export function noVinieron(curso, asistencia, claveDe) {
  return (curso?.students ?? []).filter((e) => NO_VINO.has(asistencia?.[claveDe(e)]))
}

/**
 * «Todos cumplieron»: pone el valor de siempre a quien no tenga nada marcado.
 * No pisa lo que el maestro ya puso, que es lo que hace segura la excepción.
 */
export function completarClase(notas, { cursoId, fecha, curso, producto, claveDe, asistencia }) {
  if (!producto) return notas
  const valor =
    producto.medicion === 'conteo' ? String(producto.meta ?? '') : POR_DEFECTO[producto.medicion]
  if (!valor) return notas
  let salida = notas
  for (const estudiante of curso?.students ?? []) {
    const clave = claveDe(estudiante)
    // El que faltó o tiene licencia ese día no hizo el trabajo de la clase:
    // ponerle lo esperado le regalaba la nota (el dueño, 06-11-2026).
    if (NO_VINO.has(asistencia?.[clave])) continue
    if (notas?.[cursoId]?.[fecha]?.[clave]?.[producto.id] === undefined) {
      salida = ponerNota(salida, { cursoId, fecha, clave, productoId: producto.id, valor })
    }
  }
  return salida
}

/**
 * El puntaje de un estudiante por dimensión, con todo lo marcado en el periodo.
 * Devuelve { ser, saber, hacer } en puntos (o null donde no hay nada marcado).
 */
export function puntajePorDimension({ notas, cursoId, clave, clases = [] }) {
  const suma = { ser: [], saber: [], hacer: [] }
  for (const clase of clases) {
    const delDia = notas?.[cursoId]?.[clase.fecha]?.[clave]
    if (!delDia) continue
    for (const { producto, marca } of loDeLaClase(clase, delDia)) {
      const f = fraccion(producto, marca)
      if (f !== null) suma[producto.dimension]?.push(f)
    }
  }
  const resultado = {}
  for (const [dimension, lista] of Object.entries(suma)) {
    resultado[dimension] = lista.length
      ? Math.round((lista.reduce((a, b) => a + b, 0) / lista.length) * PESOS[dimension])
      : null
  }
  return resultado
}

/** Cuántos estudiantes tienen ya alguna marca en esa clase. */
export const marcadosEnClase = (notas, cursoId, fecha) =>
  Object.keys(notas?.[cursoId]?.[fecha] ?? {}).length

/** Lo que se ve en la hoja impresa y en el resumen: «7/10», «Sí», «2». */
export function textoDeMarca(producto, marca) {
  if (marca === '' || marca === null || marca === undefined) return ''
  if (String(marca).toUpperCase() === 'NP') return 'NP'
  if (producto?.medicion === 'conteo') return `${marca}/${producto.meta}`
  // En las tareas el «No» es «No presentó» (pedido del dueño, 05-11-2026).
  if (producto?.medicion === 'cotejo')
    return (
      { S: 'Sí', P: 'En proceso', N: producto?.trabajo ? 'NP' : 'No' }[
        String(marca).toUpperCase()
      ] ?? ''
    )
  return String(marca)
}

// ── Del registro detallado al registro oficial ───────────────────────────────

const promedio = (lista) => (lista.length ? lista.reduce((a, b) => a + b, 0) / lista.length : null)
// 0,7 × 45 da 31,4999… en coma flotante: sin el ajuste, un 31,5 bajaba a 31.
const redondear = (x) => Math.round(x + 1e-9)

/**
 * Las casillas del registro oficial de UN estudiante: cada criterio del PDC con
 * el promedio de sus notas, en puntos de su dimensión (Ser/10, Saber/45,
 * Hacer/40). Es el «registro aparte» que pidió el usuario (24-09-2026): el
 * registro oficial tiene pocas casillas y un trimestre deja unas 16 notas por
 * mes; aquí se guardan todas y a la casilla va su promedio.
 *
 * Sólo cuentan los meses CONFIRMADOS en el cierre de mes: nada llega al
 * registro sin el visto bueno del maestro.
 *
 * @returns { ser: { [criterio]: puntos }, saber, hacer, promedio: { ser, saber, hacer } }
 */
export function casillasDelRegistro({ notasCurso, clave, clases = [], confirmado = () => true }) {
  const acum = { ser: {}, saber: {}, hacer: {} }
  for (const clase of clases) {
    if (!confirmado(clase)) continue
    const delDia = notasCurso?.[clase.fecha]?.[clave]
    if (!delDia) continue
    for (const { producto: p, marca } of loDeLaClase(clase, delDia)) {
      if (p?.criterio === null || p?.criterio === undefined || !acum[p.dimension]) continue
      const f = fraccion(p, marca)
      if (f === null) continue
      ;(acum[p.dimension][p.criterio] ??= []).push(f)
    }
  }
  const salida = { promedio: {} }
  for (const [dim, porCriterio] of Object.entries(acum)) {
    salida[dim] = Object.fromEntries(
      Object.entries(porCriterio).map(([k, lista]) => [k, redondear(promedio(lista) * PESOS[dim])]),
    )
    const valores = Object.values(salida[dim])
    salida.promedio[dim] = valores.length ? redondear(promedio(valores)) : null
  }
  return salida
}

/**
 * Lo que falta en un mes, estudiante por estudiante, para el cierre: las notas
 * sin poner en clases a las que SÍ vino (falta y licencia no cuentan: no se le
 * puede pedir lo que no vio) y las páginas del cuadernillo sin revisar.
 */
export function huecosDelMes({ clases = [], curso, notasCurso, marcasCurso, claveDe }) {
  return (curso?.students ?? []).map((estudiante) => {
    const clave = claveDe(estudiante)
    let faltas = 0
    const notas = []
    const paginas = []
    for (const clase of clases) {
      // Un día sin clases no deja notas pendientes, salvo que el maestro haya
      // anotado algo igual (lo evaluó otro día y lo dejó en esa clase).
      if (clase.sinClases && !Object.keys(notasCurso?.[clase.fecha] ?? {}).length) continue
      const asistencia = marcasCurso?.[clase.fecha]?.[clave]
      if (asistencia === 'F' || asistencia === 'L') {
        faltas += asistencia === 'F' ? 1 : 0
        continue
      }
      const delDia = notasCurso?.[clase.fecha]?.[clave] ?? {}
      for (const p of clase.productos ?? []) {
        if (delDia[p.id] !== undefined && delDia[p.id] !== '') continue
        if (p.cuadernillo) paginas.push(clase.numero)
        else notas.push({ fecha: clase.fecha, producto: p.titulo })
      }
    }
    return { estudiante, clave, faltas, notas, paginas }
  })
}

/**
 * Lo que falta del mes, ordenado por clase y no por estudiante: «Clase 3: 5 sin
 * nota». Así el maestro abre esa clase una vez y completa a todos, en vez de
 * leer la lista de nombres y buscar después en qué día le faltaba a cada uno.
 */
export function pendientesPorClase({ clases = [], huecos = [] }) {
  const porFecha = new Map()
  const sumar = (fecha, tipo, h) => {
    if (!fecha) return
    if (!porFecha.has(fecha)) porFecha.set(fecha, { notas: new Map(), paginas: new Map() })
    porFecha.get(fecha)[tipo].set(h.clave, h.estudiante.name)
  }
  for (const h of huecos) {
    for (const n of h.notas) sumar(n.fecha, 'notas', h)
    for (const numero of h.paginas)
      sumar(clases.find((c) => c.numero === numero)?.fecha, 'paginas', h)
  }
  return clases
    .filter((c) => porFecha.has(c.fecha))
    .map((c) => ({
      fecha: c.fecha,
      numero: c.numero,
      notas: [...porFecha.get(c.fecha).notas.values()],
      paginas: [...porFecha.get(c.fecha).paginas.values()],
    }))
}
