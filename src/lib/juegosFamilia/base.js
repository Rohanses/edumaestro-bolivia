/**
 * «Primero la base» (dueño, 04-11-2026, de la propuesta aprobada): la
 * Estrategia Nacional dice que lo consolidado en un grado es la base del
 * siguiente. Si el niño se traba en 🌱 Le cuesta, el mapa le ofrece el
 * aprendizaje del mismo dominio del grado anterior, para afirmar eso primero.
 *
 * Sin datos nuevos: el par sale de los ids del Anexo 1 (`mat-3-n-f1` →
 * `mat-2-n-f1`, y si ese no existe, el primero del dominio en 2.°).
 */
import { APRENDIZAJES } from '../familiaAprendizajesIndice.js'

/** Días distintos que jugó en 🌱 sin subir (la prueba de inicio no cuenta). */
export const DIAS_TRABADO = 3

export function diasEnLeCuesta(pr) {
  if ((pr?.nivel ?? 'N') !== 'N') return 0
  const dias = new Set(
    (pr?.historial ?? [])
      .filter((h) => h.nivel === 'N' && !h.inicio && !h.casa && typeof h.solo === 'number')
      .map((h) => h.fecha),
  )
  return dias.size
}

export const trabado = (pr) => diasEnLeCuesta(pr) >= DIAS_TRABADO

/** El aprendizaje del grado anterior que sirve de base, o null en 1.°. */
export function baseDe(id) {
  const m = /^(\w+)-(\d)-(\w+)-f(\d+)$/.exec(id ?? '')
  if (!m) return null
  const [, area, g, dom, f] = m
  const ant = Number(g) - 1
  if (ant < 1) return null
  const delDominio = APRENDIZAJES.filter(
    (a) =>
      a.nivel === 'Primaria' &&
      a.grado === ant &&
      a.area === area &&
      a.id.startsWith(`${area}-${ant}-${dom}-`),
  )
  return delDominio.find((a) => a.id === `${area}-${ant}-${dom}-f${f}`) ?? delDominio[0] ?? null
}
