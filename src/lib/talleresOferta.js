/**
 * La oferta de lanzamiento de los talleres y su burbuja (dueño, 12-12-2026:
 * «quiero que sea una oferta y que aparezca como una sorpresa… como una
 * burbuja… en ambos sitios, tanto para padres como para el área de
 * estudiantes»).
 *
 * La burbuja flota en la esquina de la pantalla de papás y de la del niño. La
 * ✕ la esconde sólo por hoy: vuelve al día siguiente, hasta que el niño esté
 * inscrito o termine la oferta. El niño no se inscribe solo (no hay cuentas de
 * menores): su burbuja le muestra el video y le deja «avisar a papá o mamá»,
 * que es una nota en este mismo celular, no un mensaje.
 */

export const OFERTA_TALLERES = {
  titulo: 'Gratis por lanzamiento',
  hasta: '2026-12-31',
  hastaTexto: '31 de diciembre',
}

/** «2026-12-12» en la hora del celular (no en UTC: a las 21:00 en Bolivia ya sería mañana). */
export function diaLocal(hoy = new Date()) {
  const d = new Date(hoy)
  const p = (n) => String(n).padStart(2, '0')
  return `${d.getFullYear()}-${p(d.getMonth() + 1)}-${p(d.getDate())}`
}

export const ofertaVigente = (hoy = new Date()) => diaLocal(hoy) <= OFERTA_TALLERES.hasta

const almacen = () => {
  try {
    return globalThis.localStorage ?? null
  } catch {
    return null
  }
}

const CLAVE = (modo) => `talleres-burbuja:${modo}`
const AVISO = 'talleres-aviso-nino'

/** ¿La escondieron hoy con la ✕? */
export function burbujaEscondidaHoy(modo, hoy = new Date(), ls = almacen()) {
  return ls?.getItem(CLAVE(modo)) === diaLocal(hoy)
}

export function esconderBurbujaHoy(modo, hoy = new Date(), ls = almacen()) {
  ls?.setItem(CLAVE(modo), diaLocal(hoy))
}

/** El niño tocó «Avisar a papá o mamá»: queda una nota para la pantalla de papás. */
export function avisarAPapas(hijo, hoy = new Date(), ls = almacen()) {
  if (!hijo?.id) return
  const avisos = leerAvisos(ls).filter((a) => a.id !== hijo.id)
  avisos.push({ id: hijo.id, apodo: hijo.apodo ?? '', dia: diaLocal(hoy) })
  ls?.setItem(AVISO, JSON.stringify(avisos))
  // Que los papás vuelvan a ver la burbuja aunque la hayan cerrado hoy.
  ls?.removeItem(CLAVE('papas'))
}

export function leerAvisos(ls = almacen()) {
  try {
    const v = JSON.parse(ls?.getItem(AVISO) ?? '[]')
    return Array.isArray(v) ? v.filter((a) => a && a.id) : []
  } catch {
    return []
  }
}

export function borrarAviso(id, ls = almacen()) {
  ls?.setItem(AVISO, JSON.stringify(leerAvisos(ls).filter((a) => a.id !== id)))
}

/** «Lucía», «Lucía y Mateo», «Lucía, Mateo y Ana». */
export function nombres(lista) {
  const n = (lista ?? []).filter(Boolean)
  if (n.length <= 1) return n[0] ?? ''
  return `${n.slice(0, -1).join(', ')} y ${n[n.length - 1]}`
}

/**
 * Ideas para el próximo taller, que las familias votan. Los títulos de la ruta
 * («el taller que recomendamos») salen de aquí, así «Vota por él» siempre
 * encuentra su idea. La clave es la que se guarda en taller_votos.idea.
 */
export const IDEAS_TALLER = [
  { idea: 'huerto', emoji: '🥕', titulo: 'Huerto y abono casero' },
  { idea: 'musica-reciclada', emoji: '🥁', titulo: 'Música con instrumentos reciclados' },
  { idea: 'scratch', emoji: '🧩', titulo: 'Programación con Scratch' },
  { idea: 'reportero', emoji: '📰', titulo: 'Pequeño reportero' },
  { idea: 'ajedrez', emoji: '♟️', titulo: 'Ajedrez para pensar' },
  { idea: 'cocina', emoji: '🍲', titulo: 'Cocina nutritiva en familia' },
  { idea: 'primeros-auxilios', emoji: '🩹', titulo: 'Primeros auxilios para niños' },
  { idea: 'astronomia', emoji: '🌌', titulo: 'Astronomía andina' },
  { idea: 'quechua-aymara', emoji: '🗣️', titulo: 'Quechua y aymara jugando' },
  { idea: 'titeres', emoji: '🎭', titulo: 'Teatro y títeres' },
]

const sinTildes = (s) =>
  String(s ?? '')
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .toLowerCase()
    .trim()

/** Las ideas que todavía no son taller, las más votadas primero. */
export function ideasParaVotar(talleres = [], conteo = {}) {
  const hay = new Set(talleres.map((t) => sinTildes(t.titulo)))
  return IDEAS_TALLER.filter((i) => !hay.has(sinTildes(i.titulo)))
    .map((i, orden) => ({ ...i, votos: conteo[i.idea] ?? 0, orden }))
    .sort((a, b) => b.votos - a.votos || a.orden - b.orden)
}
