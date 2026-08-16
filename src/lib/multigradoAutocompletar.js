import { fetchContenidos, autoCompletarPorTemas } from './catalogoQueries.js'
import { semanaAFormato } from './pdcFormato.js'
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
 * Los momentos del proceso formativo de un año, integrando todas sus áreas.
 *
 * La plantilla multigrado tiene UNA fila por año que reúne el trabajo de todo
 * el aula, no una tabla por área: aquí se juntan los momentos que el catálogo
 * trajo para ese año, cada bloque rotulado con su área para que el director vea
 * de dónde sale cada actividad.
 */
export function momentosDeAnio(areasPlan = [], anio) {
  const bloques = []
  for (const a of areasPlan) {
    const plan = a.planPorAnio?.[anio]
    if (!plan) continue
    const texto = (plan.semanas ?? [])
      .map((s, i) => {
        // `semanaAFormato` es la MISMA función que usa el PDC regular para
        // aplanar una semana. Se reutiliza a propósito: el catálogo entrega los
        // momentos como cuatro propiedades sueltas (practica/teoria/produccion/
        // valoracion, cada una con `.texto`), no como un arreglo. Leerlo a mano
        // aquí fue justo lo que dejó el apartado vacío hasta 2026-08-16.
        const { momentos } = semanaAFormato(s)
        return momentos ? `Semana ${i + 1}\n${momentos}` : null
      })
      .filter(Boolean)
      .join('\n\n')
    if (texto) bloques.push(`${a.area.toUpperCase()}\n${texto}`)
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
