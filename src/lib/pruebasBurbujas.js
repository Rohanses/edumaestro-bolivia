import {
  ANULADA,
  MAX_DECIMALES,
  MAX_DIGITOS,
  MAX_OPCIONES,
  MAX_PREGUNTAS,
  MAX_VALOR,
  MIN_OPCIONES,
  TIPOS,
  cabeEnCifras,
  corregir,
  numeroDe,
  puntajeDePrueba,
  tipoDe,
} from './hojaRespuestas.js'
import { agregarTrabajo } from './trabajosCuaderno.js'
import { ponerNota } from './notasDeClase.js'

/**
 * Las pruebas con hoja de respuestas, dentro del cuaderno.
 *
 * POR QUÉ ASÍ. Una prueba escrita ES un trabajo de Saber calificado con puntaje
 * (lib/trabajosCuaderno.js): «16 sobre 20». Montarla sobre los trabajos hace que
 * su nota vaya, sin código nuevo, a la clase de su fecha, al criterio del PDC,
 * al registro, al Excel y al centralizador (RM 0001/2026: Saber vale 45). Lo
 * único que se agrega es la clave y lo leído de cada hoja.
 *
 *   trabajos[cursoId][i].prueba = { opciones, preguntas: [{ texto, opciones, correcta }] }
 *   lecturas[cursoId][trabajoId][clave] = { r: [índice | null | -1], en: ISO }
 *
 * Las lecturas van APARTE de los trabajos: cada hoja leída cambia lo leído, y
 * los trabajos entran en la cuenta de hojas por imprimir; recontarlas por cada
 * hoja que pasa por la cámara traba el teléfono.
 *
 * Se guarda lo que el estudiante MARCÓ, no sólo su nota: si el maestro corrige
 * la clave después de leer las hojas (pasa: una clave mal puesta), las notas se
 * recalculan solas sin volver a escanear.
 */

const preguntaVacia = (opciones) => ({
  texto: '',
  opciones: Array(opciones).fill(''),
  correcta: null,
})

/** Crea la prueba como trabajo de Saber con puntaje. Devuelve { trabajos, id } o null. */
export function crearPrueba(
  trabajos,
  cursoId,
  { titulo, fecha, preguntas = 10, opciones = 4, grupo = null },
) {
  const n = Math.max(1, Math.min(MAX_PREGUNTAS, Math.round(Number(preguntas) || 10)))
  const o = Math.max(MIN_OPCIONES, Math.min(MAX_OPCIONES, Math.round(Number(opciones) || 4)))
  return agregarTrabajo(trabajos, cursoId, {
    titulo,
    fecha,
    dimension: 'saber',
    medicion: 'puntaje',
    sobre: n,
    prueba: {
      opciones: o,
      preguntas: Array.from({ length: n }, () => preguntaVacia(o)),
      // La misma prueba en varios paralelos (lib/evaluacionesCuaderno.js).
      ...(grupo ? { grupo } : {}),
    },
  })
}

/** ¿Toda pregunta tiene su respuesta correcta? Sin eso no se puede leer ninguna hoja. */
export const claveCompleta = (prueba) =>
  Boolean(prueba?.preguntas?.length) &&
  prueba.preguntas.every(
    (p) =>
      p.anulada === ANULADA.QUITAR ||
      p.anulada === ANULADA.TODOS ||
      // La abierta no tiene clave: los puntos los pone el maestro en la hoja.
      tipoDe(p) === TIPOS.ABIERTA ||
      (tipoDe(p) === TIPOS.NUMERICA && cabeEnCifras(numeroDe(p.correcta), p)) ||
      (tipoDe(p) !== TIPOS.NUMERICA &&
        Number.isInteger(p.correcta) &&
        p.correcta >= 0 &&
        p.correcta < p.opciones.length),
  )

/**
 * Cambia el tipo de una pregunta (parte 3). Las burbujas siguen a su tipo:
 * V/F lleva 2; la abierta, una por cada punto posible (0…valor).
 */
export function cambiarTipo(prueba, i, tipo) {
  return {
    ...prueba,
    preguntas: prueba.preguntas.map((p, k) => {
      if (k !== i) return p
      const { tipo: _t, valor: _v, ...base } = p
      if (tipo === TIPOS.VF)
        return { ...base, tipo, opciones: ['Verdadero', 'Falso'], correcta: null }
      if (tipo === TIPOS.ABIERTA)
        return { ...base, tipo, opciones: Array(3).fill(''), correcta: null }
      const { digitos: _d, decimales: _c, ...sinCifras } = base
      if (tipo === TIPOS.NUMERICA)
        return { ...sinCifras, tipo, opciones: [], digitos: 3, decimales: 0, correcta: '' }
      return { ...sinCifras, opciones: Array(prueba.opciones).fill(''), correcta: null }
    }),
  }
}

/**
 * Las cifras de una respuesta numérica: cuántas (1 a MAX_DIGITOS) y cuántas
 * de ellas son decimales (0 a MAX_DECIMALES). La respuesta correcta se guarda
 * como la escribió el maestro («12,5»); claveCompleta revisa que entre.
 */
export function cambiarNumerica(prueba, i, { digitos, decimales, correcta } = {}) {
  return {
    ...prueba,
    preguntas: prueba.preguntas.map((p, k) => {
      if (k !== i || tipoDe(p) !== TIPOS.NUMERICA) return p
      const d = Math.max(1, Math.min(MAX_DIGITOS, Math.round(Number(digitos ?? p.digitos) || 3)))
      const c = Math.max(
        0,
        Math.min(MAX_DECIMALES, d - 1, Math.round(Number(decimales ?? p.decimales) || 0)),
      )
      return { ...p, digitos: d, decimales: c, correcta: correcta ?? p.correcta ?? '' }
    }),
  }
}

/** Cuánto vale una pregunta: 1 a 5 puntos; en la abierta, 1 a MAX_VALOR. */
export function cambiarValor(prueba, i, valor) {
  return {
    ...prueba,
    preguntas: prueba.preguntas.map((p, k) => {
      if (k !== i) return p
      if (tipoDe(p) === TIPOS.ABIERTA) {
        const v = Math.max(1, Math.min(MAX_VALOR, Math.round(Number(valor) || 1)))
        return { ...p, opciones: Array(v + 1).fill('') }
      }
      const v = Math.max(1, Math.min(5, Math.round(Number(valor) || 1)))
      const { valor: _fuera, ...resto } = p
      return v === 1 ? resto : { ...resto, valor: v }
    }),
  }
}

/**
 * Dos versiones (A y B) contra la copia: misma hoja, preguntas en otro orden
 * (hojaRespuestas.js → ordenDeVersion). La semilla queda guardada para que la
 * B no cambie al reimprimir, y viaja a los otros paralelos con la clave.
 */
export function ponerVersiones(prueba, activas) {
  if (!activas) {
    const { versiones: _v, ...resto } = prueba
    return resto
  }
  return {
    ...prueba,
    versiones: 2,
    semilla: prueba.semilla ?? Math.random().toString(36).slice(2, 10),
  }
}

/** Anula una pregunta («quitar» o «todos») o, con null, la vuelve a contar. */
export function anularPregunta(prueba, i, modo) {
  return {
    ...prueba,
    preguntas: prueba.preguntas.map((p, k) => {
      if (k !== i) return p
      const { anulada: _fuera, ...resto } = p
      return modo === ANULADA.QUITAR || modo === ANULADA.TODOS ? { ...resto, anulada: modo } : resto
    }),
  }
}

/** Las notas de todas las hojas leídas, recalculadas con la clave actual. */
function recalificar(notas, { cursoId, trabajo, lecturasPrueba }) {
  let salida = notas
  for (const [clave, { r }] of Object.entries(lecturasPrueba ?? {})) {
    salida = ponerNota(salida, {
      cursoId,
      fecha: trabajo.fecha,
      clave,
      productoId: `trabajo:${trabajo.id}`,
      valor: corregir(trabajo.prueba.preguntas, r).aciertos,
    })
  }
  return salida
}

/**
 * Cambia las preguntas o la clave. El puntaje («sobre») sigue al número de
 * preguntas: una prueba de 12 preguntas se califica sobre 12.
 * @returns { trabajos, notas }
 */
export function editarPrueba({ trabajos, notas, lecturas }, cursoId, id, prueba) {
  const lista = trabajos?.[cursoId] ?? []
  const actual = lista.find((t) => t.id === id)
  if (!actual) return { trabajos, notas }
  // «sobre» sigue al puntaje: sin las preguntas quitadas y con el valor de cada una.
  const trabajo = { ...actual, prueba, sobre: Math.max(1, puntajeDePrueba(prueba.preguntas)) }
  return {
    trabajos: { ...trabajos, [cursoId]: lista.map((t) => (t.id === id ? trabajo : t)) },
    notas: claveCompleta(prueba)
      ? recalificar(notas, { cursoId, trabajo, lecturasPrueba: lecturas?.[cursoId]?.[id] })
      : notas,
  }
}

/** Agrega o quita preguntas al final, conservando las que ya estaban. */
export function cambiarCantidad(prueba, n) {
  const total = Math.max(1, Math.min(MAX_PREGUNTAS, Math.round(Number(n) || 1)))
  const preguntas = prueba.preguntas.slice(0, total)
  while (preguntas.length < total) preguntas.push(preguntaVacia(prueba.opciones))
  return { ...prueba, preguntas }
}

/**
 * Quita una pregunta cualquiera (no sólo la última, como hace la cantidad).
 * Deja al menos una: una prueba sin preguntas no tiene hoja que imprimir.
 */
export function quitarPregunta(prueba, i) {
  if (prueba.preguntas.length <= 1 || i < 0 || i >= prueba.preguntas.length) return prueba
  return { ...prueba, preguntas: prueba.preguntas.filter((_, k) => k !== i) }
}

/**
 * Guarda lo leído de una hoja y pone la nota (aciertos sobre el total).
 * @returns { lecturas, notas, resultado }
 */
/** `dudosas`: las preguntas que el lector pidió revisar (se guardan con la hoja). */
export function guardarLectura(
  { trabajos, notas, lecturas },
  cursoId,
  id,
  clave,
  respuestas,
  dudosas = [],
) {
  const trabajo = (trabajos?.[cursoId] ?? []).find((t) => t.id === id)
  if (!trabajo?.prueba || !clave) return { lecturas, notas, resultado: null }
  const r = trabajo.prueba.preguntas.map((_, i) => respuestas[i] ?? null)
  const resultado = corregir(trabajo.prueba.preguntas, r)
  const delCurso = lecturas?.[cursoId] ?? {}
  return {
    lecturas: {
      ...lecturas,
      [cursoId]: {
        ...delCurso,
        [id]: {
          ...(delCurso[id] ?? {}),
          [clave]: { r, ...(dudosas.length ? { d: dudosas } : {}), en: new Date().toISOString() },
        },
      },
    },
    notas: ponerNota(notas, {
      cursoId,
      fecha: trabajo.fecha,
      clave,
      productoId: `trabajo:${trabajo.id}`,
      valor: resultado.aciertos,
    }),
    resultado,
  }
}

/** Al quitar la prueba se van también sus lecturas. */
export function quitarLecturas(lecturas, cursoId, id) {
  if (!lecturas?.[cursoId]?.[id]) return lecturas
  const { [id]: _fuera, ...resto } = lecturas[cursoId]
  return { ...lecturas, [cursoId]: resto }
}
