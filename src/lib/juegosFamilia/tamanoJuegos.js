/**
 * Cuántas preguntas distintas tiene un juego de la cartilla (ciencias.js).
 *
 * Revisión de calidad (dueño, 30-12-2026): con 6 o 7 tarjetas el niño ve casi
 * la misma ronda cada vez y se aprende el orden, no el tema. El mínimo sale de
 * cuántas tarjetas usa una ronda de cada molde: con ese banco, dos rondas
 * seguidas ya no se parecen.
 */
import { MINIMO_PRACTICA, piezasPractica } from './practica.js'

const lista = (x) =>
  (Array.isArray(x) ? x : String(x ?? '').split('|')).map((s) => String(s).trim()).filter(Boolean)

export const MINIMO_MOLDE = {
  parejas: 9,
  escucha: 9,
  canastas: 10,
  quehacer: 8,
  dibujo: 8,
  mapa: 8,
  ritmo: 6,
  camino: 4,
  pinta: 4,
  linea: 3,
  pasos: 3,
  grafica: 3,
  ...MINIMO_PRACTICA,
}

/** Las piezas (tarjetas, pares, casos…) que tiene el juego para armar rondas. */
export function piezasDe(j) {
  const d = j.data ?? {}
  switch (j.molde) {
    case 'canastas':
    case 'mapa':
      return Object.values(d.grupos ?? {}).flatMap(lista)
    case 'parejas':
    case 'escucha':
      return lista(d.pares)
    case 'quehacer':
      // El enunciado puede ir vacío («¿Cuál está bien dicha?»): la pregunta es enunciado + respuesta.
      return (d.casos ?? []).map((c) => `${c[0]} → ${c[1]}`)
    case 'dibujo':
      return lista(d.partes)
    case 'linea':
      return (d.lineas ?? []).map((l) => `${l.titulo} → ${l.pasos}`)
    case 'ritmo':
      return (d.patrones ?? []).map((p) => p[0])
    case 'camino':
      return d.mapas ?? []
    case 'pinta':
      return (d.lienzos ?? []).map((l) => l[0])
    case 'pasos':
      return (d.ejercicios ?? []).map((e) => e.e)
    case 'grafica':
      return (d.casos ?? []).map((c) => `${c[0]} → ${c[1]}`)
    default:
      return piezasPractica(j)
  }
}

/** Lo que le falta al juego para su mínimo (0 si ya llega o el molde no tiene mínimo). */
export function faltaDe(j) {
  const min = MINIMO_MOLDE[j.molde]
  // Se cuentan distintas: una tarjeta repetida no es otra pregunta.
  return min ? Math.max(0, min - new Set(piezasDe(j)).size) : 0
}
