/**
 * «Historietas de mi tierra» (Rincón de lectura, 1.° a 6.° de Primaria). Cuentos
 * y leyendas de Bolivia en historieta 3D: primero se lee, una viñeta a la vez, y
 * después se responden preguntas de causa y consecuencia sobre lo leído.
 *
 * Dueño, 24-11-2026: cada historia conserva su sentido completo (cada causa con
 * su consecuencia y el significado cultural); sólo se suaviza lo que asusta. Los
 * guiones y sus fuentes están en historietasDatos.js.
 *
 * Cuenta para la comprensión lectora del grado (Anexo 1, Lenguaje). La ayuda
 * baja con la escalera, como en los juegos de Matemática:
 *   🌱 Kusi lee cada viñeta solo; escuchar no resta.
 *   🌿 Lee el niño; «🔊 Ayúdame» lee la viñeta y la lectura cuenta «con ayuda».
 *   ⭐ Lee solo; sólo puede tocar una palabra para oírla.
 */
import { HISTORIETAS } from './historietasDatos.js'
import { mezclar } from './comun.js'

export const APRENDIZAJE_HISTORIETAS = {
  1: 'cyl-1-cl-f0',
  2: 'cyl-2-cl-f0',
  3: 'cyl-3-cl-f0',
  4: 'cyl-4-cl-f0',
  5: 'cyl-5-cl-f0',
  6: 'cyl-6-cl-f0',
}

export const imagenVineta = (historia, img) => `/familia/historietas/${historia}/${img}.webp`

/** Las historietas que ya tienen sus dibujos, para el curso. */
export const historietasDe = (grado) =>
  HISTORIETAS.filter((h) => h.listo && h.grados.includes(Number(grado)))

export const historieta = (id) => HISTORIETAS.find((h) => h.id === id) ?? null

/** Cada historieta del curso es un «modo» de la portada: así la portada es el estante. */
export const modosHistorietas = (grado) =>
  historietasDe(grado).map((h) => ({ k: h.id, nombre: h.titulo, d: h.region, ic: '📖' }))

/** Lo que se dice en voz alta de una viñeta: narrador, globos y sonidos, en orden. */
export const textosVineta = (v) => v.el.map((e) => e.x)

/** La viñeta de la mitad: ahí se para a imaginar «¿qué pasará?». */
export const pausaDe = (h) => Math.floor(h.V.length / 2) - 1

/**
 * Una ronda: leer la historieta y responder sus preguntas, con las respuestas
 * mezcladas. Las preguntas salen del guion y piden causa → consecuencia.
 */
export function armarHistorieta(grado, nivel, id) {
  const h = historieta(id) ?? historietasDe(grado)[0]
  if (!h) return []
  const leer = { tipo: 'leer', h, k: 0 }
  const preguntas = h.P.map((p, k) => ({
    tipo: 'pregunta',
    h,
    k: k + 1,
    q: p.p,
    ok: p.o[p.ok],
    opciones: mezclar(p.o),
    pista: p.pista,
  }))
  return [leer, ...preguntas]
}

export const inicialHistorieta = (r) =>
  r.tipo === 'leer' ? { v: 0, visto: 0, ayuda: false, pensado: false } : null

export function revisarHistorieta(r, valor) {
  if (r.tipo === 'leer') {
    if (!valor || valor.visto < r.h.V.length - 1)
      return { espera: true, msg: 'Lee hasta la última viñeta y después toca «Revisar».' }
    return { ok: true, msg: '¡Leíste toda la historieta!', res: valor.ayuda ? 'ayuda' : 'solo' }
  }
  if (valor == null) return { espera: true, msg: 'Elige una respuesta.' }
  return valor === r.ok ? { ok: true, msg: '¡Muy bien!' } : { ok: false, msg: 'Casi. ' + r.pista }
}

export const pistaHistorieta = (r) =>
  r.tipo === 'leer' ? 'Toca ▶ para pasar a la siguiente viñeta.' : r.pista

export const respuestaHistorieta = (r) =>
  r.tipo === 'leer' ? { v: r.h.V.length - 1, visto: r.h.V.length - 1, ayuda: true } : r.ok

export const enunciadoHistorieta = (r) =>
  r.tipo === 'leer'
    ? { titulo: r.h.titulo, sub: `${r.h.region} · lee la historieta` }
    : { titulo: r.q, sub: `${r.h.titulo} · pregunta ${r.k} de ${r.h.P.length}` }
