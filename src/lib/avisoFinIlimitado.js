// Aviso de que el acceso ilimitado termina (revisión del 30-12-2026, dueño:
// «Las cuatro»). La promo de los maestros vence el 31-12 y desde el 1-1 cada
// PDC nuevo vuelve a cobrar créditos: sin aviso, el maestro se entera cuando la
// app le pide recargar. Se avisa los últimos días y las primeras semanas de
// después, con su saldo, porque los créditos estuvieron congelados y siguen ahí.
// Sin importar supabase: así lo prueba vitest en Node 20 (ver CLAUDE.md).

import { hoyEnBolivia } from './fechaBolivia.js'

/** Desde cuántos días antes del último se avisa, y cuántos después. */
export const DIAS_ANTES = 3
export const DIAS_DESPUES = 21

const DIA_MS = 86400000
const diasEntre = (desde, hasta) =>
  Math.round((Date.parse(`${hasta}T00:00:00Z`) - Date.parse(`${desde}T00:00:00Z`)) / DIA_MS)

const MESES = [
  'enero',
  'febrero',
  'marzo',
  'abril',
  'mayo',
  'junio',
  'julio',
  'agosto',
  'septiembre',
  'octubre',
  'noviembre',
  'diciembre',
]

/** '2026-12-31' → '31 de diciembre' */
export function fechaCorta(iso) {
  const [, m, d] = String(iso).split('-').map(Number)
  return `${d} de ${MESES[m - 1]}`
}

/**
 * Qué aviso toca hoy, o null.
 *  · { fase: 'antes', dias, vence } — quedan `dias` (0 = hoy es el último día).
 *  · { fase: 'despues', vence } — ya terminó, dentro de las tres semanas.
 * Sólo cuentas de maestro con un plan que vence en una fecha: el institucional
 * sin fecha no termina, y las familias tienen su propio Pase.
 */
export function avisoFinIlimitado(profile, ahora = Date.now()) {
  if (!profile || profile.plan === 'free' || !profile.plan_vence) return null
  if (profile.rol === 'admin' || profile.tipo_cuenta === 'familia') return null
  const hoy = hoyEnBolivia(ahora)
  const faltan = diasEntre(hoy, profile.plan_vence)
  if (faltan >= 0 && faltan <= DIAS_ANTES)
    return { fase: 'antes', dias: faltan, vence: profile.plan_vence }
  if (faltan < 0 && -faltan <= DIAS_DESPUES) return { fase: 'despues', vence: profile.plan_vence }
  return null
}

/** Se descarta por fase: cerrar el de «antes» no esconde el de «después». */
export const claveDescartado = (aviso) => `edumaestro:fin-ilimitado:${aviso.vence}:${aviso.fase}`
