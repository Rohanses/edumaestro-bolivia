import { productosParaClase } from './productosEvaluables.js'
import { criteriosDelPdc } from './cuadernoPDC.js'
import {
  guiaConMetas,
  guiaPorId,
  guiasDelMes,
  metaDe,
  nombreMes,
  productosDeGuia,
} from './guiasClase/index.js'
import {
  evaluacionDelPdc,
  evaluacionFinal,
  evidenciaDeDemostracion,
  evidenciasDeClase,
} from './guiasClase/evidencias.js'
import { ensayosDelProyecto } from './demostracion.js'

/**
 * El cronograma diario que sale del PDC mensual.
 *
 * POR QUÉ. El maestro planifica por mes —un PDC de 4 semanas— pero da clases
 * por día: «2 períodos por semana, 4 clases al mes con cada curso» (el caso del
 * usuario, 2026-09-23). Entre el plan del mes y la clase del jueves no había
 * nada, y la evaluación terminaba saliendo de la memoria.
 *
 * Aquí cada FECHA de clase se convierte en una ficha: qué tema toca, qué se
 * hace y qué se evalúa ese día, con su forma de medir. No inventa contenido: el
 * tema y la actividad salen de la semana del PDC.
 *
 * UNA SOLA FUENTE DE «QUÉ SE EVALÚA» (24-09-2026). Si la clase tiene guía, se
 * evalúa lo que dice la guía —la misma que el maestro lleva impresa—; si no, lo
 * del catálogo general. Y cada nota queda atada a un CRITERIO del PDC, que es
 * la casilla del registro oficial donde termina promediada.
 */

const primeraLinea = (texto, max = 220) => {
  const limpio =
    String(texto ?? '')
      .split('\n')
      .map((l) => l.replace(/^[\s•\-*]+/, '').trim())
      .find(Boolean) ?? ''
  return limpio.length > max ? `${limpio.slice(0, max - 1)}…` : limpio
}

/**
 * El criterio del PDC al que va una nota: el índice en `plan.criterios[dim]`,
 * que es el orden de las casillas del registro oficial.
 *
 * Las clases del mes se reparten en orden entre los criterios de esa dimensión
 * de su PDC: con 2 criterios y 4 clases, las dos primeras evidencian el
 * primero y las dos últimas el segundo. Los criterios del PDC salen de sus
 * cuatro semanas en orden (docs/analisis-pedagogico.md §4.4), así que el
 * reparto sigue al contenido.
 */
export function criterioDe(plan, { num, dimension, posicion, total }) {
  // Con los criterios que el PDC repite de otro: si no, sus notas se perdían.
  const delPdc = criteriosDelPdc(plan, num, dimension)
  if (!delPdc.length || !total) return null
  return delPdc[Math.min(delPdc.length - 1, Math.floor((posicion * delPdc.length) / total))].i
}

/**
 * Un trabajo o presentación registrado a mano, como casilla de su clase. El
 * puntaje «sobre X» se mide como un conteo con meta X: 16 sobre 20 vale 0,8,
 * igual que 8 voleos de 10.
 */
export const productoDeTrabajo = (t) => ({
  id: `trabajo:${t.id}`,
  titulo: t.titulo,
  consigna: 'Trabajo o presentación registrado a mano.',
  dimension: t.dimension,
  medicion: t.medicion === 'puntaje' ? 'conteo' : 'cotejo',
  meta: t.medicion === 'puntaje' ? Number(t.sobre) || 10 : undefined,
  trabajo: true,
})

/** El mes (el PDC) de una clase, como lo nombra el cuaderno: «trimestre-3-2». */
export const idDelMes = (periodoId, num) => `${periodoId}-${num}`

/**
 * Las clases de un curso en un periodo, en orden.
 *
 * @param plan       lo que devuelve `planDelTrimestre` (avance y criterios)
 * @param fechas     las fechas de clase de ese curso en el periodo
 * @param curso      para saber el grado
 * @param area       el área del cuaderno
 * @param notasCurso lo ya marcado en el curso: una clase evaluada con el
 *                   catálogo viejo lo conserva, para no perder esas notas
 * @param metas      las metas que el maestro ajustó para ESTE curso
 * @param trabajos   los trabajos y presentaciones que el maestro registró a mano
 *                   para ESTE curso (lib/trabajosCuaderno.js): entran como una
 *                   casilla más de la clase de su fecha
 */
export function clasesDelPeriodo({
  plan,
  fechas = [],
  curso,
  area,
  notasCurso,
  metas,
  trabajos = [],
  proyectos = {},
} = {}) {
  if (!fechas.length) return []
  const base = fechas.map((fecha, i) => {
    const tramo = plan?.avance?.find((a) =>
      a.fechas ? a.fechas.includes(fecha) : fecha >= a.desde && fecha <= a.hasta,
    )
    return {
      numero: i + 1,
      fecha,
      num: tramo?.num ?? null,
      semana: tramo?.semana ?? null,
      tema: tramo?.contenido ?? '',
      descripcion: tramo?.descripcion ?? '',
      objetivo: tramo?.objetivo ?? '',
      actividad: primeraLinea(tramo?.actividad),
      tienePdc: Boolean(tramo?.tienePdc),
    }
  })

  // Cada PDC es un mes: la posición de la clase en SU mes decide la guía (para
  // que las cuatro avancen sin repetirse) y el criterio.
  const porMes = new Map()
  base.forEach((c, i) => {
    const k = c.num ?? 'sin'
    if (!porMes.has(k)) porMes.set(k, [])
    porMes.get(k).push(i)
  })
  const guiaDe = new Array(base.length).fill(null)
  const posDe = new Array(base.length).fill(0)
  const totalDe = new Array(base.length).fill(0)
  const anteriorDe = new Array(base.length).fill(-1)
  for (const [num, indices] of porMes) {
    const delMes = indices.map((i) => base[i])
    const guias = num === 'sin' ? [] : guiasDelMes({ clases: delMes, area, grado: curso?.grade })
    indices.forEach((i, k) => {
      guiaDe[i] = guias[k] ?? null
      posDe[i] = k
      totalDe[i] = indices.length
      anteriorDe[i] = k > 0 ? indices[k - 1] : -1
    })
  }

  const usados = []
  const clases = base.map((clase, i) => {
    const catalogo = productosParaClase({ area, grado: curso?.grade, tema: clase.tema, usados })
    for (const p of catalogo) if (p) usados.push(p.id)
    // Una clase que YA se evaluó con una guía la conserva aunque el PDC cambie
    // de tema: sus notas están atadas a las casillas de esa guía y, si la guía
    // cambiaba, quedaban sin casilla y se perdían sin aviso (30-09-2026). Las
    // clases sin notas sí toman la guía del PDC nuevo.
    const conNotas = Object.values(notasCurso?.[clase.fecha] ?? {}).flatMap((porProducto) =>
      Object.keys(porProducto ?? {}),
    )
    // La tarea de la clase anterior se revisa HOY y lleva el id de SU guía: no
    // dice con qué guía se evaluó esta clase.
    const evaluadaCon = conNotas
      .filter((id) => !/:(resumen|fichas|retos)$/.test(id))
      .map((id) => guiaPorId(id.split(':')[0]))
      .find(Boolean)
    const guia = evaluadaCon ?? guiaDe[i]
    // Si la clase ya se evaluó con el catálogo, sigue con él: cambiarle las
    // casillas dejaría sus notas sin producto al que pertenecer.
    const marcados = new Set(
      Object.values(notasCurso?.[clase.fecha] ?? {}).flatMap((porProducto) =>
        Object.keys(porProducto ?? {}),
      ),
    )
    const yaConCatalogo = [...marcados].some((id) => catalogo.some((p) => p?.id === id))
    const conGuia = guia && !yaConCatalogo
    // Evidencias (07-10-2026): lo de la clase, lo que se revisa de la anterior
    // y, en la última del mes, la evaluación del PDC. Una clase ya calificada
    // con los productos de antes los conserva, para no dejar notas sin casilla.
    const conProductosViejos = [...marcados].some((id) => /:(hacer1|hacer2|saber)$/.test(id))
    let deEvidencias = []
    if (conGuia && !conProductosViejos) {
      const anterior = evaluadaCon ? null : guiaDe[anteriorDe[i]] ?? null
      const ultima = posDe[i] === totalDe[i] - 1 && totalDe[i] > 1
      const ev = ultima ? evaluacionDelPdc(guia, anterior) : null
      deEvidencias = ev ? ev.productos : evidenciasDeClase(guia, anterior)
      if (deEvidencias.length)
        deEvidencias = deEvidencias.concat(productosDeGuia(guia, metas).filter((p) => p.dimension === 'ser'))
    }
    const productos = (
      deEvidencias.length
        ? deEvidencias
        : conGuia
        ? productosDeGuia(guia, metas)
        : catalogo
            .filter(Boolean)
            .map((p) => ({ ...p, meta: metaDe(p.id, p.meta, metas), metaGuia: p.meta }))
    )
      .concat(trabajos.filter((t) => t.fecha === clase.fecha).map(productoDeTrabajo))
      .map((p) => ({
        ...p,
        criterio: criterioDe(plan, {
          num: clase.num,
          dimension: p.dimension,
          posicion: posDe[i],
          total: totalDe[i],
        }),
      }))
    return {
      ...clase,
      numeroEnMes: posDe[i] + 1,
      guia: conGuia ? guiaConMetas(guia, metas) : null,
      productos,
    }
  })
  if (!porEvidencias(clases)) return clases
  const conCierre = conCierreDelTrimestre(conTipo(clases), {
    proyecto: proyectoDelPeriodo(proyectos, curso, fechas),
  })
  return aColumnas(conCierre, plan)
}

/**
 * El proyecto de demostración del curso en este periodo: el que tiene su fecha
 * entre la primera clase y una semana después de la última.
 */
export function proyectoDelPeriodo(proyectos = {}, curso, fechas = []) {
  if (!curso?.id || !fechas.length) return null
  const orden = [...fechas].sort()
  const tope = new Date(`${orden.at(-1)}T12:00:00`)
  tope.setDate(tope.getDate() + 7)
  const hasta = tope.toISOString().slice(0, 10)
  return (
    Object.values(proyectos ?? {}).find(
      (p) => p?.cursoIds?.includes(curso.id) && p.fecha && p.fecha >= orden[0] && p.fecha <= hasta,
    ) ?? null
  )
}

/**
 * Lo que cierra el trimestre (decisión del usuario, 07-10-2026):
 *   · la EVALUACIÓN FINAL (Reglamento, Art. 61), armada con las lecciones de los
 *     PDC del trimestre, en la última clase: suma a la casilla Lecciones;
 *   · el PROYECTO: sus ensayos ocupan los últimos 20 minutos de las clases que
 *     les tocan, y la demostración se califica en la casilla Demostración.
 */
function conCierreDelTrimestre(clases, { proyecto }) {
  if (!clases.length) return clases
  const deEvaluacion = clases.filter((c) => c.productos.some((p) => /^pdc-.*:leccion$/.test(p.id)))
  const final = evaluacionFinal(deEvaluacion.map((c) => c.guia).filter(Boolean))
  const ensayos = proyecto
    ? ensayosDelProyecto({ fechas: clases.map((c) => c.fecha), fecha: proyecto.fecha })
    : []
  const ensayoDe = Object.fromEntries(ensayos.map((e) => [e.fecha, e]))
  // La demostración, en la clase de su fecha (o la primera después, si ese día no hay clase).
  const enDemostracion = proyecto
    ? (clases.find((c) => c.fecha >= proyecto.fecha) ?? clases.at(-1)).fecha
    : null
  const ultima = clases.at(-1).fecha
  return clases.map((c) => {
    const extra = []
    if (final && c.fecha === ultima) extra.push(final.producto)
    if (enDemostracion && c.fecha === enDemostracion) extra.push(evidenciaDeDemostracion(proyecto))
    const conExtra = extra.length
      ? {
          ...c,
          productos: [
            ...c.productos,
            // Su columna se decide en aColumnas: no son de un criterio del PDC.
            ...extra.map((p) => ({ ...p, criterio: EXTRA })),
          ],
        }
      : c
    if (c.fecha === ultima && final) conExtra.evaluacionFinal = final
    if (ensayoDe[c.fecha]) conExtra.ensayo = ensayoDe[c.fecha]
    if (c.fecha === enDemostracion) conExtra.demostracion = proyecto
    return conExtra
  })
}

/**
 * ¿El periodo tiene evidencias (cotejos, claves, lecciones)? Sí cuando alguna
 * clase tiene guía: hoy, Educación Física de Primaria 4°-6°.
 */
export const porEvidencias = (clases = []) =>
  clases.some((c) => c.guia || c.productos?.some((p) => p.casilla))

/** El tipo de evidencia de lo que todavía no lo trae (otras familias, catálogo, trabajos). */
function tipoDe(p) {
  if (p.casilla) return p.casilla
  if (p.dimension === 'saber') return 'resumen'
  if (/:hacer2$/.test(p.id ?? '')) return 'juego'
  if (p.medicion === 'conteo' && !p.trabajo) return 'marcas'
  return 'tecnica'
}

/** Pone el tipo de evidencia a lo de Saber y Hacer: da el rótulo corto de la hoja de clase. */
const conTipo = (clases) =>
  clases.map((c) => ({
    ...c,
    productos: c.productos.map((p) =>
      p.dimension === 'saber' || p.dimension === 'hacer' ? { ...p, casilla: tipoDe(p) } : p,
    ),
  }))

// La evaluación final (Saber) y la demostración (Hacer) no son de un criterio
// del PDC: van a su propia columna, al final.
const EXTRA = 'extra'
const MAX_CASILLAS = 5

/**
 * Las columnas del registro principal en una dimensión (decisión del usuario,
 * 07-10-2026): el registro sigue siendo POR CRITERIO DEL PDC; cada casilla es
 * el promedio de los trabajos de la hoja de clase que evidencian ese criterio.
 * Si no entran en las 5 casillas del registro, se AGRUPAN por PDC (el promedio
 * de todos los trabajos de ese PDC). La evaluación final o la demostración,
 * cuando hay, ocupan una casilla más.
 *
 * @returns { rotulos: string[], columna: (criterio) => índice | null }
 */
export function columnasDelRegistro(plan, dimension, extra = null) {
  const crit = plan?.criterios?.[dimension] ?? []
  const conExtra = (rotulos) => (extra ? [...rotulos, extra] : rotulos)
  if (crit.length + (extra ? 1 : 0) <= MAX_CASILLAS)
    return {
      rotulos: conExtra(crit.map((c) => `PDC ${c.num}: ${c.texto}`)),
      agrupado: false,
      columna: (k) => (k === EXTRA ? (extra ? crit.length : null) : crit[k] ? k : null),
    }
  const nums = [...new Set(crit.map((c) => c.num))]
  return {
    rotulos: conExtra(
      nums.map(
        (n) =>
          `PDC ${n}: ${crit
            .filter((c) => c.num === n)
            .map((c) => c.texto)
            .join(' / ')}`,
      ),
    ),
    agrupado: true,
    columna: (k) => (k === EXTRA ? (extra ? nums.length : null) : crit[k] ? nums.indexOf(crit[k].num) : null),
  }
}

const EXTRA_DE = { saber: 'Evaluación final', hacer: 'Demostración' }
const extrasDe = (clases) => ({
  saber: clases.some((c) => c.productos.some((p) => p.criterio === EXTRA && p.dimension === 'saber'))
    ? EXTRA_DE.saber
    : null,
  hacer: clases.some((c) => c.productos.some((p) => p.criterio === EXTRA && p.dimension === 'hacer'))
    ? EXTRA_DE.hacer
    : null,
})

/**
 * Cada nota de Saber y Hacer, a su columna del registro principal. El criterio
 * del PDC queda en `criterioPdc`; `criterio` pasa a ser la columna, que es lo
 * que agrupa el registro (casillasDelRegistro). El Ser no cambia.
 */
function aColumnas(clases, plan) {
  const extras = extrasDe(clases)
  const cols = {
    saber: columnasDelRegistro(plan, 'saber', extras.saber),
    hacer: columnasDelRegistro(plan, 'hacer', extras.hacer),
  }
  return clases.map((c) => ({
    ...c,
    productos: c.productos.map((p) => {
      if (!cols[p.dimension]) return p
      return { ...p, criterioPdc: p.criterio, criterio: cols[p.dimension].columna(p.criterio) }
    }),
  }))
}

/**
 * Los rótulos de las columnas del registro de un periodo: los criterios de los
 * PDC (agrupados por PDC si no entran), más la evaluación final y la
 * demostración cuando las hay.
 */
export function rotulosDelRegistro(plan, clases = []) {
  if (!plan) return null
  const delPdc = (k) => (plan.criterios?.[k] ?? []).map((c) => `PDC ${c.num}: ${c.texto}`)
  if (!porEvidencias(clases))
    return plan.totalCriterios ? { ser: delPdc('ser'), saber: delPdc('saber'), hacer: delPdc('hacer') } : null
  // Las clases ya pasaron por aColumnas: el extra se reconoce por su id.
  const hay = (dim, re) => clases.some((c) => c.productos.some((p) => p.dimension === dim && re.test(p.id)))
  const saber = columnasDelRegistro(plan, 'saber', hay('saber', /^final:/) ? EXTRA_DE.saber : null)
  const hacer = columnasDelRegistro(plan, 'hacer', hay('hacer', /^demostracion:/) ? EXTRA_DE.hacer : null)
  return { ser: delPdc('ser'), saber: saber.rotulos, hacer: hacer.rotulos, porEvidencias: true }
}

/**
 * Los meses (PDC) de un curso, con sus clases renumeradas desde 1: en el
 * cuadernillo y en el cierre, «Clase 1» es la primera del mes, no la del
 * trimestre.
 *
 * @param periodos [{ id, plan, fechas }] del curso, como los arma el cuaderno
 * @param soloConGuia true para el cuadernillo: sólo los meses que tienen guías
 */
export function mesesDelCurso({
  periodos = [],
  curso,
  area,
  notasCurso,
  metas,
  trabajos = [],
  proyectos = {},
  soloConGuia = false,
} = {}) {
  const meses = []
  for (const periodo of periodos) {
    if (!periodo.plan || !periodo.fechas?.length) continue
    const todas = clasesDelPeriodo({
      plan: periodo.plan,
      fechas: periodo.fechas,
      curso,
      area,
      notasCurso,
      metas,
      trabajos,
      proyectos,
    })
    const porPdc = new Map()
    for (const clase of todas) {
      if (!clase.num) continue
      if (!porPdc.has(clase.num)) porPdc.set(clase.num, [])
      porPdc.get(clase.num).push({ ...clase, numero: clase.numeroEnMes })
    }
    for (const [num, clases] of porPdc) {
      const guias = clases.map((c) => c.guia)
      if (soloConGuia && !guias.some(Boolean)) continue
      const mes = nombreMes(clases[0].fecha)
      meses.push({
        id: idDelMes(periodo.id, num),
        periodoId: periodo.id,
        num,
        etiqueta: `PDC ${num}${mes ? ` · ${mes}` : ''}`,
        clases,
        guias,
      })
    }
  }
  return meses
}

/** Los meses con guías: los que ofrecen cuadernillo y guía del maestro. */
export const mesesConGuias = (args) => mesesDelCurso({ ...args, soloConGuia: true })

/** «PDC 2 · semana 3» o «Sin PDC» para la cabecera de la ficha. */
export const rotuloDeClase = (clase) =>
  clase?.num && clase?.semana ? `PDC ${clase.num} · semana ${clase.semana}` : 'Sin PDC conectado'
