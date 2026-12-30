import { SENTIDO_FISICA_SECUNDARIA } from './fisicaSecundaria.js'
import { SENTIDO_QUIMICA_SECUNDARIA } from './quimicaSecundaria.js'
import { SENTIDO_MATEMATICA_SECUNDARIA } from './matematicaSecundaria.js'

/**
 * «¿Para qué me sirve?» en el PDC: un bloque al inicio de la Práctica (situación
 * real de Bolivia, oficios que usan el tema y una pregunta reto) y la escritura
 * de cierre de 5 minutos al final de la Valoración («Y a mí, ¿para qué me sirve?»).
 *
 * Va área por área (plan del 29-12-2026): Matemática, Física y Química de 1.° a 6.° de
 * Secundaria. Un área nueva es un banco más en BANCOS.
 *
 * Se suma solo, como la Estrategia Nacional, y no queda guardado en la
 * secuencia: las líneas se arman cada vez desde el banco y las que ya traiga el
 * texto (un PDC reabierto las tiene impresas) se quitan antes. Así «Quitar»
 * funciona también en un PDC reabierto y un arreglo del banco llega a todos.
 */

export const PREFIJO_SITUACION = '¿Para qué me sirve? '
export const PREFIJO_OFICIOS = 'Lo usan en su trabajo:'
export const PREFIJO_RETO = 'Pregunta reto para abrir la clase:'
export const PREFIJO_CIERRE = 'Y a mí, ¿para qué me sirve?'

const PREFIJOS = [PREFIJO_SITUACION, PREFIJO_OFICIOS, PREFIJO_RETO, PREFIJO_CIERRE]

const sinTildes = (texto) =>
  String(texto ?? '')
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .toLowerCase()

// El área se compara desde el inicio del nombre: «Educación Física» también
// trae «física» adentro y no es Física.
const BANCOS = [
  { area: /^matematica/, temas: SENTIDO_MATEMATICA_SECUNDARIA },
  { area: /^fisica/, temas: SENTIDO_FISICA_SECUNDARIA },
  { area: /^quimica/, temas: SENTIDO_QUIMICA_SECUNDARIA },
]

/** Los temas del banco del área del curso, o null si el área no lo lleva. */
export function bancoSentido({ nivel, area }) {
  if (!sinTildes(nivel).includes('secundaria')) return null
  const a = sinTildes(area).trim()
  return BANCOS.find((b) => b.area.test(a))?.temas ?? null
}

/** ¿El área del curso lleva el bloque? */
export const llevaSentido = (curso) => !!bancoSentido(curso)

const claveContenido = (contenido) => contenido?.id ?? contenido?.titulo ?? null

/**
 * ¿El maestro lo quitó en esta semana? Se guarda con el contenido al que se lo
 * quitó: si después cambia el tema de la semana, el nuevo vuelve a traerlo.
 */
export const quitoSentido = (semana) =>
  semana?.sinSentido != null && semana.sinSentido === claveContenido(semana.contenido)

/** El valor que se guarda en la semana para quitarlo (o null para volver a ponerlo). */
export const marcaSinSentido = (semana, incluir) =>
  incluir ? null : claveContenido(semana?.contenido)

const casa = (tema, texto) => tema.fuertes.some((r) => r.test(texto))

/**
 * El tema del banco que corresponde a un contenido del catálogo, o null.
 * Manda el título; la descripción sólo se mira si el título no dice nada
 * concreto («Propiedades», «Métodos de resolución», «Definición»), porque las
 * descripciones nombran de paso otros temas.
 */
export function temaConSentido(contenido, temas = SENTIDO_MATEMATICA_SECUNDARIA) {
  const titulo = sinTildes(contenido?.titulo).trim()
  if (!titulo) return null
  const porTitulo = temas.find((t) => casa(t, titulo))
  if (porTitulo) return porTitulo
  const conDescripcion = `${titulo} ${sinTildes(contenido?.descripcion)}`
  return temas.find((t) => casa(t, conDescripcion)) ?? null
}

const conPunto = (texto) => (/[.?!)»]$/.test(texto) ? texto : `${texto}.`)

/** Las tres líneas que abren la Práctica. */
export function lineasDeInicio(tema) {
  return [
    `${PREFIJO_SITUACION}${conPunto(tema.situacion)}`,
    `${PREFIJO_OFICIOS} ${tema.oficios.join(', ')}.`,
    `${PREFIJO_RETO} ${tema.reto}`,
  ]
}

/** La línea que cierra la Valoración: la escribe cada estudiante. */
export function lineaDeCierre(tema) {
  return `${PREFIJO_CIERRE} (5 minutos, por escrito) Cada estudiante escribe en su cuaderno tres o cuatro oraciones: ${tema.yAMi}`
}

/** ¿La línea la puso este módulo? */
export const esLineaSentido = (linea) => {
  const l = String(linea ?? '')
    .trim()
    .replace(/^[•\-–]\s*/, '')
  return PREFIJOS.some((p) => l.startsWith(p.trim()))
}

/** El texto sin las líneas del bloque (para reponerlas o quitarlas). */
export const sinLineasSentido = (texto) =>
  String(texto ?? '')
    .split('\n')
    .filter((l) => !esLineaSentido(l))
    .join('\n')
    .replace(/\n{3,}/g, '\n\n')
    .trim()

/**
 * Lo que el bloque agrega a cada semana de un área:
 * `[{ tema, inicio: [...], cierre: '...' } | null]`, una por semana.
 *
 * Una semana sin contenido, sin tema reconocido o que el maestro quitó
 * (`quitoSentido`) no lleva nada. Si dos semanas seguidas son del mismo
 * tema, la situación y el reto van en la primera y la escritura en la última:
 * la escritura cierra el tema, no cada semana, y repetida sólo alarga el PDC.
 */
export function sentidoDeArea(areaObj, { nivel } = {}) {
  const banco = bancoSentido({ nivel, area: areaObj?.area })
  if (!banco) return null
  const semanas = areaObj?.semanas ?? []
  const temas = semanas.map((s) =>
    s?.contenido && !quitoSentido(s) ? temaConSentido(s.contenido, banco) : null,
  )
  if (!temas.some(Boolean)) return null
  return temas.map((tema, i) => {
    if (!tema) return null
    const igualAntes = temas[i - 1]?.id === tema.id
    const igualDespues = temas[i + 1]?.id === tema.id
    return {
      tema,
      inicio: igualAntes ? [] : lineasDeInicio(tema),
      cierre: igualDespues ? '' : lineaDeCierre(tema),
    }
  })
}
