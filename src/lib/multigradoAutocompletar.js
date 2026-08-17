import { fetchContenidos, autoCompletarPorTemas } from './catalogoQueries.js'
import { MOMENTOS_SECUENCIA, momentosDeSecuencia } from './pdcFormato.js'
import { SEMANAS_MULTIGRADO } from '../constants/multigrado.js'
import { ordenarAnios } from './multigradoDiferenciacion.js'

/**
 * Arma el PDC MULTIGRADO desde el catálogo de Primaria.
 *
 * La clave está en QUÉ se consulta: el catálogo se pide una vez por (área, año
 * de escolaridad), porque los contenidos de 1° y los de 3° son distintos aunque
 * el aula sea la misma. Lo común no lo pone el catálogo — lo pone el núcleo que
 * escribe el maestro, y la app se encarga de que la demanda y la evidencia de
 * cada año sí cambien (ver multigradoDiferenciacion.js).
 *
 * Se reutiliza `autoCompletarPorTemas` en vez de reimplementarlo: ya resuelve
 * secuencias, momentos, criterios, materiales y los respaldos cuando el
 * catálogo no cubre algo, con las mismas reglas que el PDC regular.
 */
const NIVEL_CATALOGO = 'Primaria'

/**
 * @param areas     nombres de área, p. ej. ['Comunicación y Lenguajes', 'Matemática']
 * @param anios     años atendidos en el aula, p. ej. ['1°','2°','3°']
 * @param trimestre 1-3
 * @param semanas   semanas que cubre el PDC (4 por defecto)
 * @returns [{ area, temasPorAnio: {año: [contenidos]}, planPorAnio: {año: plan} }]
 */
export async function autoCompletarMultigrado({
  areas = [],
  anios = [],
  trimestre,
  semanas = SEMANAS_MULTIGRADO,
}) {
  const aniosOrdenados = ordenarAnios(anios)
  if (areas.length === 0 || aniosOrdenados.length === 0) return []

  const pares = areas.flatMap((area) => aniosOrdenados.map((anio) => ({ area, anio })))

  const resultados = await Promise.all(
    pares.map(async ({ area, anio }) => {
      const ctx = { nivel: NIVEL_CATALOGO, area, grado: anio, trimestre: Number(trimestre) }
      try {
        const contenidos = await fetchContenidos(ctx)
        const temas = contenidos.slice(0, semanas)
        // Sin contenidos en el catálogo el área/año queda para llenar a mano:
        // es información honesta, no un error que deba tumbar la generación.
        const plan = temas.length > 0 ? await autoCompletarPorTemas(ctx, temas) : null
        return { area, anio, temas, plan }
      } catch (e) {
        console.error(`[multigrado] ${area} · ${anio}:`, e)
        return { area, anio, temas: [], plan: null }
      }
    }),
  )

  return areas.map((area) => {
    const suyos = resultados.filter((r) => r.area === area)
    return {
      area,
      temasPorAnio: Object.fromEntries(suyos.map((r) => [r.anio, r.temas])),
      planPorAnio: Object.fromEntries(suyos.map((r) => [r.anio, r.plan])),
    }
  })
}

/**
 * Cuánto de cada momento entra en la columna del documento.
 *
 * Con el texto íntegro del catálogo (≈200 caracteres por momento) un aula de
 * tres años con cuatro áreas producía un PDC de casi 30 hojas, y la maestra lo
 * entrega impreso y firmado a su dirección.
 *
 * El tope depende de CUÁNTOS años atiende el aula, porque cada año repite la
 * columna entera: el documento tiene un presupuesto de hojas y seis años lo
 * consumen tres veces más rápido que dos. Los extremos están acotados —un aula
 * de dos años no necesita recortar casi nada, y una de seis no puede quedarse
 * con frases que ya no dicen qué se hace—.
 */
const PRESUPUESTO_ACCION = 330
const MAX_ACCION = 150
const MIN_ACCION = 70

/** Caracteres por acción según cuántas columnas (años o grupos) lleva el PDC. */
export function topeAccion(columnas = 1) {
  const reparto = Math.round(PRESUPUESTO_ACCION / Math.max(Number(columnas) || 1, 1))
  return Math.min(MAX_ACCION, Math.max(MIN_ACCION, reparto))
}

// El catálogo cierra cada momento con su propio nombre —«… (Práctica)»—, útil
// en el PDC regular, donde los cuatro van seguidos sin rótulo. Aquí cada línea
// ya empieza rotulada, así que el sufijo sólo repetiría la palabra.
const SUFIJO_MOMENTO = /\s*\((?:Práctica|Teoría|Producción|Valoración)\)\s*$/i

/**
 * La acción central de un momento: lo que el maestro va a hacer, sin la
 * explicación larga. Prefiere cortar en un final de oración —una frase completa
 * se lee mejor que un recorte— y sólo si ninguna cabe recorta en la palabra.
 */
export function accionCentral(texto, max = MAX_ACCION) {
  const limpio = String(texto ?? '')
    .replace(SUFIJO_MOMENTO, '')
    .replace(/\s+/g, ' ')
    .trim()
  if (limpio.length <= max) return limpio

  const hasta = limpio.slice(0, max + 1)
  const fin = Math.max(hasta.lastIndexOf('. '), hasta.lastIndexOf('? '), hasta.lastIndexOf('! '))
  // Una oración demasiado corta no describe la actividad: mejor el recorte.
  if (fin > max * 0.4) return limpio.slice(0, fin + 1).trim()
  const corte = hasta.lastIndexOf(' ')
  return `${limpio.slice(0, corte > 0 ? corte : max).trim()}…`
}

/** Une las acciones de las semanas en una línea, sin puntos repetidos. */
function unirAcciones(acciones) {
  const linea = acciones.map((a) => a.replace(/\.\s*$/, '')).join('; ')
  return /[?!…]$/.test(linea) ? linea : `${linea}.`
}

/**
 * Los momentos del proceso formativo de un año, integrando todas sus áreas.
 *
 * La plantilla multigrado tiene UNA fila por año que reúne el trabajo de todo
 * el aula, no una tabla por área: aquí se juntan los momentos que el catálogo
 * trajo para ese año, cada bloque rotulado con su área para que el director vea
 * de dónde sale cada actividad.
 *
 * Va RESUMIDO y agrupado por momento, no por semana. Dos razones: el reparto
 * semanal ya está en la tabla de integración de contenidos, que es la sección
 * anterior del mismo documento —repetirlo aquí era decir dos veces lo mismo—, y
 * copiar las 16 secuencias íntegras convertía el PDC en un documento de casi 30
 * hojas que nadie lee ni imprime. Los cuatro momentos siguen todos presentes:
 * lo que se recorta es la extensión de cada uno, no el momento.
 */
export function momentosDeAnio(areasPlan = [], anio, columnas = 1) {
  const max = topeAccion(columnas)
  const bloques = []
  for (const a of areasPlan) {
    const plan = a.planPorAnio?.[anio]
    if (!plan) continue

    const porMomento = new Map(MOMENTOS_SECUENCIA.map(([, etiqueta]) => [etiqueta, []]))
    for (const s of plan.semanas ?? []) {
      for (const { momento, texto } of momentosDeSecuencia(s.secuencia)) {
        const accion = accionCentral(texto, max)
        const acumuladas = porMomento.get(momento)
        // Dos semanas del mismo trimestre repiten actividad a menudo; listarla
        // dos veces alarga el documento sin decir nada nuevo.
        if (accion && acumuladas && !acumuladas.includes(accion)) acumuladas.push(accion)
      }
    }

    const lineas = [...porMomento]
      .filter(([, acciones]) => acciones.length > 0)
      .map(([momento, acciones]) => `${momento}: ${unirAcciones(acciones)}`)
    if (lineas.length > 0) bloques.push(`${a.area.toUpperCase()}\n${lineas.join('\n')}`)
  }
  return bloques.join('\n\n')
}

/** Los materiales de un año, sin repetir, tomados de las secuencias del plan. */
export function recursosDeAnio(areasPlan = [], anio) {
  const vistos = new Set()
  for (const a of areasPlan) {
    const plan = a.planPorAnio?.[anio]
    for (const s of plan?.semanas ?? []) {
      for (const r of s.secuencia?.recursos ?? []) {
        const titulo = typeof r === 'string' ? r : r?.titulo
        if (titulo && (typeof r === 'string' || r?.tipo !== 'texto')) vistos.add(titulo)
      }
    }
  }
  return [...vistos]
}

/** Períodos del año: la suma de los que trajeron las semanas de cada área. */
export function periodosDeAnio(areasPlan = [], anio) {
  let total = 0
  for (const a of areasPlan) {
    for (const s of a.planPorAnio?.[anio]?.semanas ?? []) total += Number(s.periodos) || 0
  }
  return total || null
}
