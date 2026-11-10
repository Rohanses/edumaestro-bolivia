/**
 * Revisión del trimestre (dueño, 04-11-2026, de la propuesta aprobada): cada
 * tres meses la familia mira con los indicadores del Anexo 2 de la Estrategia
 * (lib/rutaRefuerzoDatos.js, los mismos que marca la maestra) y le manda un
 * resumen por WhatsApp. Las tres casillas son las del Anexo 2: No logrado / En
 * proceso / Logrado.
 *
 * Sin base de datos: la revisión se guarda en el celular, porque es una
 * conversación de la familia con la maestra, no una nota. La marca sale del
 * escalón de los juegos y de las actividades en casa, y no se cambia a mano
 * (dueño, 10-11-2026: «que no se elija a criterio del que entre»): donde no hay
 * datos, la familia hace la prueba corta del juego o la actividad en casa.
 */
import { AREAS_REFUERZO } from '../rutaRefuerzoDatos.js'

export const CADA_DIAS = 90
export const MARCAS = [
  ['N', 'No logrado'],
  ['P', 'En proceso'],
  ['L', 'Logrado'],
]

/** Los indicadores del Anexo 2 del grado, con el dominio o habilidad. */
export function indicadoresDe(area, grado) {
  const g = AREAS_REFUERZO[area]?.grados?.[grado] ?? []
  return g.flatMap((d) =>
    d.indicadores.map((i) => ({ ...i, dominio: d.id, nombreDominio: d.nombre })),
  )
}

/**
 * Sugerencia por indicador: el escalón más bajo de los aprendizajes de ese
 * dominio (✅ cuenta como Logrado). Es prudente a propósito: para subirla,
 * el niño tiene que demostrarlo jugando.
 */
export function sugerencia(area, grado, aprendizajes, prog) {
  const orden = { N: 0, P: 1, L: 2, OK: 2 }
  const porDom = {}
  for (const a of aprendizajes) {
    const dom = a.id.split('-')[2]
    const n = prog[a.id]?.nivel ?? 'N'
    const jugado = (prog[a.id]?.historial ?? []).length > 0
    if (!jugado) continue
    porDom[dom] = Math.min(porDom[dom] ?? 2, orden[n] ?? 0)
  }
  const out = {}
  for (const i of indicadoresDe(area, grado))
    if (porDom[i.dominio] !== undefined) out[i.id] = ['N', 'P', 'L'][porDom[i.dominio]]
  return out
}

const clave = (hijoId, area) => `familia-revision:${hijoId}:${area}`
export function leerRevision(hijoId, area) {
  try {
    return JSON.parse(localStorage.getItem(clave(hijoId, area)) ?? 'null')
  } catch {
    return null
  }
}
export function guardarRevision(hijoId, area, rev) {
  try {
    localStorage.setItem(clave(hijoId, area), JSON.stringify(rev))
  } catch {
    /* sin almacenamiento: igual se puede mandar por WhatsApp */
  }
}

const dias = (a, b) => Math.round((new Date(b) - new Date(a)) / 864e5)

/** ¿Toca revisar? Nunca hecha y ya jugaron, o pasaron 90 días. */
export function tocaRevision(rev, prog, aprendizajes, hoy) {
  if (rev?.fecha) return dias(rev.fecha, hoy) >= CADA_DIAS
  return aprendizajes.some((a) => (prog[a.id]?.historial ?? []).length > 0)
}

/** El texto para la maestra: corto, con las palabras del Anexo 2. */
export function textoWhatsApp({ hijo, area, nombreArea, marcas, notas = '' }) {
  const ind = indicadoresDe(area, hijo.grado)
  const nombre = Object.fromEntries(MARCAS)
  const lineas = ind
    .filter((i) => marcas[i.id])
    .map((i) => `• ${i.texto} → ${nombre[marcas[i.id]]}`)
  return [
    `Hola, profe. Soy de la familia de ${hijo.apodo} (${hijo.grado}.°). En casa revisamos ${nombreArea} con los indicadores del Anexo 2 de la Estrategia Nacional:`,
    ...lineas,
    notas ? `Nota: ${notas}` : '',
    '¿Coincide con lo que usted ve en clase? ¿Qué practicamos en casa este trimestre?',
  ]
    .filter(Boolean)
    .join('\n')
}
