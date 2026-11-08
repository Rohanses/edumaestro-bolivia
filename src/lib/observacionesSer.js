import { ponerCasilla, valorDeCasilla } from './registroEnPapel.js'

/**
 * Observaciones del Ser (pedido del dueño, 06-11-2026): lo que el maestro ve en
 * clase, anotado con UN toque desde Pasar lista, para que la Participación del
 * Ser (10 puntos, RM 0001/2026 Art. 29) tenga respaldo y no salga de memoria
 * al cierre del trimestre.
 *
 * La idea viene de Baby Buddy (registro de cuidados con un toque y su línea de
 * tiempo). Lo propio de aquí: las observaciones se convierten en una
 * Participación SUGERIDA que el maestro revisa y pone con un toque, sólo en las
 * casillas vacías. Nunca se escribe sola: la nota es del maestro.
 *
 * observaciones = { [cursoId]: { [clave]: [{ f: 'AAAA-MM-DD', t: tipo, n?: nota }] } }
 */

export const TIPOS_OBSERVACION = [
  { id: 'participo', icono: '🙋', texto: 'Participó', positiva: true },
  { id: 'ayudo', icono: '🤝', texto: 'Ayudó a un compañero', positiva: true },
  { id: 'equipo', icono: '👥', texto: 'Trabajó en equipo', positiva: true },
  { id: 'responsable', icono: '⭐', texto: 'Cumplió y trajo su material', positiva: true },
  { id: 'respeto', icono: '⚠️', texto: 'No respetó a otros o su turno', positiva: false },
  { id: 'distraido', icono: '💤', texto: 'Se distrajo o no trabajó', positiva: false },
  { id: 'material', icono: '🎒', texto: 'No trajo su material', positiva: false },
]
/**
 * La que deja una clase extra fuera de horario (lib/clasesExtra.js): no se
 * anota a mano, se deduce de su lista. Por eso no está entre las de arriba.
 */
export const OBSERVACION_CLASE_EXTRA = { id: 'extra', icono: '⭐', texto: 'Vino a la clase extra', positiva: true }
const TIPO = Object.fromEntries([...TIPOS_OBSERVACION, OBSERVACION_CLASE_EXTRA].map((t) => [t.id, t]))
export const tipoDeObservacion = (id) => TIPO[id] ?? null

/**
 * Anota (o quita, si ya estaba ese mismo día) una observación. Tocar dos veces
 * deshace: así un toque equivocado no obliga a buscar dónde borrar.
 */
export function alternarObservacion(obs, { cursoId, clave, fecha, tipo }) {
  if (!cursoId || !clave || !fecha || !TIPO[tipo] || tipo === OBSERVACION_CLASE_EXTRA.id) return obs
  const lista = obs?.[cursoId]?.[clave] ?? []
  const ya = lista.some((o) => o.f === fecha && o.t === tipo)
  const nueva = ya ? lista.filter((o) => !(o.f === fecha && o.t === tipo)) : [...lista, { f: fecha, t: tipo }]
  return { ...obs, [cursoId]: { ...(obs?.[cursoId] ?? {}), [clave]: nueva } }
}

/** Los tipos anotados a un estudiante en una fecha. */
export const tiposDelDia = (obs, cursoId, clave, fecha) =>
  new Set((obs?.[cursoId]?.[clave] ?? []).filter((o) => o.f === fecha).map((o) => o.t))

/**
 * La Participación que sugieren las observaciones, sobre 10. Se explica en una
 * línea: empieza en 8; cada 2 positivas suma 1 (hasta 10); cada una por
 * mejorar resta 1 (no baja de 4). Sin observaciones, no hay sugerencia.
 */
export function participacionSugerida(positivas, mejorar) {
  if (!positivas && !mejorar) return null
  return Math.max(4, Math.min(10, 8 + Math.floor(positivas / 2) - mejorar))
}
export const REGLA_SUGERENCIA =
  'Empieza en 8; cada 2 positivas suma 1 (hasta 10) y cada una por mejorar resta 1 (no baja de 4).'

/**
 * Por estudiante: cuántas positivas y por mejorar hay en el rango, la lista
 * (lo más nuevo primero) y la Participación sugerida.
 */
export function resumenObservaciones({ curso, obs = {}, desde, hasta, manual = {}, claveDe }) {
  return (curso?.students ?? []).map((s) => {
    const clave = claveDe(s, curso)
    const lista = (obs?.[curso.id]?.[clave] ?? [])
      .filter((o) => TIPO[o.t] && (!desde || o.f >= desde) && (!hasta || o.f <= hasta))
      .sort((a, b) => b.f.localeCompare(a.f))
    const positivas = lista.filter((o) => TIPO[o.t].positiva).length
    const mejorar = lista.length - positivas
    return {
      nombre: s.name,
      clave,
      lista,
      positivas,
      mejorar,
      sugerida: participacionSugerida(positivas, mejorar),
      escrita: valorDeCasilla(manual?.[clave]?.participacion, 'participacion'),
    }
  })
}

/**
 * Pone la sugerida en la Participación del periodo, SÓLO donde está vacía: lo
 * que el maestro ya escribió no se toca. Devuelve { casillas, puestas }.
 */
export function ponerParticipacionSugerida(casillas, { cursoId, periodoId, filas = [] }) {
  let salida = casillas
  let puestas = 0
  for (const f of filas) {
    if (f.sugerida === null || f.sugerida === undefined || (f.escrita !== null && f.escrita !== undefined)) continue
    salida = ponerCasilla(salida, { cursoId, periodoId, clave: f.clave, campo: 'participacion', texto: String(f.sugerida) })
    puestas += 1
  }
  return { casillas: salida, puestas }
}
