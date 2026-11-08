/**
 * El banco propio del maestro: las preguntas que ya escribió en sus pruebas.
 *
 * POR QUÉ ASÍ (parte 3c, 08-11-2026). El banco no se guarda aparte: SON las
 * pruebas del cuaderno. Así no hay nada nuevo que respaldar en la cuenta (las
 * pruebas ya viajan con el cuaderno) ni dos copias que se desordenen: si el
 * maestro corrige una pregunta en su prueba, el banco ya la tiene corregida.
 * Una prueba usada en varios paralelos (prueba.grupo) aporta sus preguntas una
 * sola vez.
 */
import { MAX_PREGUNTAS, TIPOS, tipoDe } from './hojaRespuestas.js'

const sinTildes = (t) =>
  String(t ?? '')
    .toLowerCase()
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .replace(/\s+/g, ' ')
    .trim()

/** Lo que hace igual a dos preguntas: su texto y sus alternativas. */
const huella = (p) => `${sinTildes(p.texto)}|${(p.opciones ?? []).map(sinTildes).join('|')}`

/** Lo que se copia de una pregunta (sin su anulación: ésa era de otra prueba). */
function copia(p) {
  const { anulada: _a, ...resto } = p
  return { ...resto, opciones: [...(p.opciones ?? [])] }
}

/**
 * Las preguntas escritas de todas las pruebas del cuaderno, la más reciente
 * primero. Sólo las que tienen texto: una pregunta sin texto (la prueba estaba
 * en la pizarra) no sirve para otra prueba.
 * @returns [{ id, pregunta, titulo, fecha, curso }]
 */
export function preguntasDelCuaderno({ trabajos = {}, cursos = [], excluir = null } = {}) {
  const nombre = Object.fromEntries(cursos.map((c) => [c.id, c.label]))
  const vistas = new Map()
  const pruebas = Object.entries(trabajos ?? {})
    .flatMap(([cursoId, lista]) => (lista ?? []).map((t) => ({ cursoId, t })))
    .filter(({ t }) => t?.prueba?.preguntas?.length && t.id !== excluir)
    .sort((a, b) => String(b.t.fecha ?? '').localeCompare(String(a.t.fecha ?? '')))
  for (const { cursoId, t } of pruebas) {
    t.prueba.preguntas.forEach((p, i) => {
      if (!String(p.texto ?? '').trim()) return
      const h = huella(p)
      if (vistas.has(h)) return
      vistas.set(h, {
        id: `${t.id}:${i}`,
        pregunta: copia(p),
        titulo: t.titulo ?? t.prueba.titulo ?? 'Prueba',
        fecha: t.fecha ?? '',
        curso: nombre[cursoId] ?? '',
      })
    })
  }
  return [...vistas.values()]
}

/** Busca por palabras (sin tildes) en la pregunta, sus alternativas y el título de la prueba. */
export function buscarEnBanco(lista = [], texto = '') {
  const palabras = sinTildes(texto).split(' ').filter(Boolean)
  if (!palabras.length) return lista
  return lista.filter((e) => {
    const donde = sinTildes([e.pregunta.texto, ...(e.pregunta.opciones ?? []), e.titulo].join(' '))
    return palabras.every((w) => donde.includes(w))
  })
}

/** Una pregunta que todavía no tiene nada: ni texto ni clave. */
const vacia = (p) =>
  !String(p.texto ?? '').trim() &&
  (tipoDe(p) === TIPOS.NUMERICA
    ? !String(p.correcta ?? '').trim()
    : p.correcta === null || p.correcta === undefined) &&
  (p.opciones ?? []).every((o) => !String(o ?? '').trim())

/**
 * Pone preguntas del banco en la prueba: primero en las vacías (una prueba
 * nueva trae 10 preguntas en blanco), después al final, hasta MAX_PREGUNTAS.
 * Las preguntas de las otras pruebas no se tocan: se copian.
 * @returns { prueba, puestas }
 */
export function agregarDelBanco(prueba, elegidas = []) {
  const preguntas = [...prueba.preguntas]
  let puestas = 0
  for (const e of elegidas) {
    const nueva = copia(e.pregunta ?? e)
    const libre = preguntas.findIndex(vacia)
    if (libre >= 0) preguntas[libre] = nueva
    else if (preguntas.length < MAX_PREGUNTAS) preguntas.push(nueva)
    else break
    puestas++
  }
  // Las alternativas de la prueba alcanzan a la pregunta que más trae.
  const opciones = Math.max(
    prueba.opciones ?? 4,
    ...preguntas.filter((p) => tipoDe(p) === TIPOS.OPCION).map((p) => p.opciones.length),
  )
  return { prueba: { ...prueba, opciones, preguntas }, puestas }
}
