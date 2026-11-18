// «Jugar hoy» (dueño, 15-11-2026, después de comparar con Khan Academy Kids y
// Smartick): un solo botón arma los 10 minutos del día, sin que el papá tenga
// que elegir materia, parada y juego. Primero el repaso que le toca (lo que se
// olvida se pierde), después lo que sigue en cada materia. Sólo juegos: las
// paradas «en casa» siguen en el camino, y la actividad en casa va al final.

import { MATERIAS, siguienteDe, tocaRepaso } from './escalera.js'

export const JUEGOS_DEL_PLAN = 3

/**
 * Los juegos de hoy, en orden: [{ id, porque: 'repaso' | 'sigue' }].
 * `conCandado(a)`: los que el Pase no abre se saltan.
 */
export function planDeHoy(
  lista,
  prog,
  hoy,
  { conCandado = () => false, max = JUEGOS_DEL_PLAN } = {},
) {
  const jugables = lista.filter((a) => a.modo === 'juego' && !conCandado(a))
  const plan = []
  const poner = (a, porque) => {
    if (a && plan.length < max && !plan.some((x) => x.id === a.id)) plan.push({ id: a.id, porque })
  }
  // Un repaso como mucho: el plan es para avanzar, no sólo para repasar.
  poner(
    jugables.find((a) => prog[a.id] && tocaRepaso(prog[a.id], hoy)),
    'repaso',
  )
  const areas = Object.keys(MATERIAS).filter((ar) => jugables.some((a) => a.area === ar))
  for (const ar of areas)
    poner(
      siguienteDe(
        jugables.filter((a) => a.area === ar),
        prog,
      ),
      'sigue',
    )
  // Si faltan (una sola materia, o casi todo superado): otro de la materia más
  // atrasada, o lo superado como práctica.
  for (const ar of areas) {
    const resto = jugables.filter(
      (a) => a.area === ar && !plan.some((x) => x.id === a.id) && prog[a.id]?.nivel !== 'OK',
    )
    poner(resto[0], 'sigue')
  }
  // Práctica (todo superado, p. ej. en vacaciones; dueño, 18-11-2026): antes
  // salían siempre los tres primeros del camino. Ahora va primero lo que hace
  // más tiempo no juega, así en unos días repasa todo el año.
  const ultima = (a) => {
    const h = prog[a.id]?.historial ?? []
    return h.length ? String(h[h.length - 1].fecha ?? '') : ''
  }
  // Por materia, lo más olvidado primero; y las materias se turnan.
  const filas = areas.map((ar) =>
    jugables
      .map((a, i) => ({ a, i, f: ultima(a) }))
      .filter((x) => x.a.area === ar)
      .sort((x, y) => (x.f < y.f ? -1 : x.f > y.f ? 1 : x.i - y.i)),
  )
  for (let k = 0; filas.some((f) => k < f.length); k++)
    for (const f of filas) if (f[k]) poner(f[k].a, 'practica')
  return plan
}

/** Todo lo del plan es práctica: ya superó todo lo jugable de su curso. */
export const esRepasoDelAño = (plan) =>
  plan.length > 0 && plan.every((x) => x.porque === 'practica')

const clave = (hijoId, hoy) => `familia-plan:${hijoId}:${hoy}`

/** Cuántos del plan de hoy ya terminó (en este celular). */
export function leerPlan(hijoId, hoy) {
  try {
    const v = JSON.parse(localStorage.getItem(clave(hijoId, hoy)) ?? 'null')
    return v && Array.isArray(v.items) ? v : null
  } catch {
    return null
  }
}
export function guardarPlan(hijoId, hoy, plan) {
  try {
    localStorage.setItem(clave(hijoId, hoy), JSON.stringify(plan))
  } catch {
    /* sin almacenamiento: vale mientras la pantalla siga abierta */
  }
}
