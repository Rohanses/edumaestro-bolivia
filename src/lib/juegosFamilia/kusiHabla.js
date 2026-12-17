// Kusi le habla al niño en el Inicio del Espacio familia (opinión de un maestro
// de afuera, aprobada por el dueño el 24-11-2026): «¡Hola, Ana! Avanzaste mucho
// en Matemática, ¿seguimos?». Así siente que alguien acompaña su camino.
//
// Sólo frases que invitan: nunca regaña, nunca compara con otros niños y nunca
// dice «0». Lo que cuenta sale del mismo avance de los juegos (prog).

import { fechaLocal, sumarDias } from './escalera.js'

/** Las fechas («AAAA-MM-DD») en que jugó, de todos sus aprendizajes. */
export function fechasDeJuego(prog) {
  return [
    ...new Set(
      Object.values(prog ?? {}).flatMap((pr) =>
        [...(pr?.dias ?? []), ...(pr?.historial ?? []).map((h) => h?.fecha)].filter(Boolean),
      ),
    ),
  ].sort()
}

/**
 * La materia donde más avanzó (más aprendizajes empezados o superados).
 * `areas` es lo de aprendizajesDelHijo: [{ area, nombre, aprendizajes }].
 */
export function materiaFuerte(prog, areas = []) {
  let mejor = null
  for (const g of areas) {
    const n = (g.aprendizajes ?? []).filter(
      (a) => prog?.[a.id]?.nivel === 'OK' || prog?.[a.id]?.historial?.length,
    ).length
    if (n && (!mejor || n > mejor.n)) mejor = { n, nombre: g.nombre }
  }
  return mejor?.nombre ?? null
}

/**
 * Lo que dice Kusi. `prog === null` mientras carga: sólo saluda.
 * `dia` cambia la frase de un día a otro (la misma durante todo el día).
 */
export function fraseKusi({
  nombre,
  prog,
  areas = [],
  conJuegos = true,
  hoy = fechaLocal(),
  dia = Math.floor(Date.now() / 86400000),
}) {
  const quien = String(nombre ?? '').trim()
  const hola = quien ? `¡Hola, ${quien}!` : '¡Hola!'
  if (!conJuegos) return `${hola} ¿Qué aprendemos hoy en casa?`
  if (prog === null) return hola
  const fechas = fechasDeJuego(prog)
  if (!fechas.length) return `${hola} Tu primera estrella te está esperando. ¿Empezamos?`
  const ultima = fechas.at(-1)
  if (ultima === hoy)
    return quien
      ? `¡Muy bien, ${quien}! Hoy ya jugaste. ¿Una ronda más?`
      : '¡Muy bien! Hoy ya jugaste. ¿Una ronda más?'
  if (ultima < sumarDias(hoy, -2))
    return quien
      ? `¡Te extrañé, ${quien}! ¿Volvemos a jugar hoy?`
      : '¡Te extrañé! ¿Volvemos a jugar hoy?'
  const fuerte = materiaFuerte(prog, areas)
  const semana = fechas.filter((f) => f > sumarDias(hoy, -7)).length
  const opciones = [
    fuerte
      ? `${hola} Avanzaste mucho en ${fuerte}. ¿Seguimos?`
      : `${hola} Avanzaste mucho. ¿Seguimos?`,
  ]
  if (semana >= 2)
    opciones.push(`${hola} Ya jugaste ${semana} días esta semana. ¡Hoy puede ser uno más!`)
  return opciones[Math.abs(dia) % opciones.length]
}

/**
 * Lo que se ve en lugar de un «0» en la tarjeta del niño: un número que todavía
 * no empezó desanima; una invitación, no.
 */
export const INVITA_EN_CERO = {
  monedas: '¡Gana tu primera chispa!',
  superados: 'Tu primer trofeo te espera',
  dias: '¡Hoy puede ser tu primer día!',
}
