/**
 * «¿Para qué me sirve?» en el PDC: un bloque al inicio de la Práctica (situación
 * real de Bolivia, oficios que usan el tema y una pregunta reto) y la escritura
 * de cierre de 5 minutos al final de la Valoración («Y a mí, ¿para qué me sirve?»).
 *
 * Va área por área (plan del 29-12-2026): un área nueva es un banco más en
 * BANCOS. Cada banco es su propio chunk y se baja recién cuando un PDC tiene esa
 * área (cargarBancosDeAreas): con todos adentro, el formato del PDC pesaba el
 * doble para todos los maestros, también los de Primaria.
 *
 * Se suma solo, como la Estrategia Nacional, y no queda guardado en la
 * secuencia: las líneas se arman cada vez desde el banco y las que ya traiga el
 * texto (un PDC reabierto las tiene impresas) se quitan antes. Así «Quitar»
 * funciona también en un PDC reabierto y un arreglo del banco llega a todos.
 */

import { PREFIJO_CIERRE, PREFIJO_OFICIOS, PREFIJO_RETO, PREFIJO_SITUACION } from './prefijos.js'

export { PREFIJO_CIERRE, PREFIJO_OFICIOS, PREFIJO_RETO, PREFIJO_SITUACION }

const PREFIJOS = [PREFIJO_SITUACION, PREFIJO_OFICIOS, PREFIJO_RETO, PREFIJO_CIERRE]

const sinTildes = (texto) =>
  String(texto ?? '')
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .toLowerCase()

// El área se compara desde el inicio del nombre: «Educación Física» también
// trae «física» adentro y no es Física.
const BANCOS = [
  {
    area: /^matematica/,
    cargar: () => import('./matematicaSecundaria.js').then((m) => m.SENTIDO_MATEMATICA_SECUNDARIA),
  },
  {
    area: /^fisica/,
    cargar: () => import('./fisicaSecundaria.js').then((m) => m.SENTIDO_FISICA_SECUNDARIA),
  },
  {
    area: /^biologia/,
    cargar: () => import('./biologiaSecundaria.js').then((m) => m.SENTIDO_BIOLOGIA_SECUNDARIA),
  },
  {
    area: /^ciencias sociales/,
    cargar: () => import('./socialesSecundaria.js').then((m) => m.SENTIDO_SOCIALES_SECUNDARIA),
  },
  {
    area: /^comunicacion y lenguajes/,
    cargar: () => import('./lenguajeSecundaria.js').then((m) => m.SENTIDO_LENGUAJE_SECUNDARIA),
  },
  {
    area: /^lengua extranjera/,
    cargar: () => import('./inglesSecundaria.js').then((m) => m.SENTIDO_INGLES_SECUNDARIA),
  },
  {
    area: /^educacion fisica/,
    cargar: () =>
      import('./educacionFisicaSecundaria.js').then((m) => m.SENTIDO_EDUCACION_FISICA_SECUNDARIA),
  },
  {
    area: /^educacion musical/,
    cargar: () => import('./musicaSecundaria.js').then((m) => m.SENTIDO_MUSICA_SECUNDARIA),
  },
  {
    area: /^artes plasticas/,
    cargar: () => import('./artesSecundaria.js').then((m) => m.SENTIDO_ARTES_SECUNDARIA),
  },
  {
    area: /^tecnica tecnologica/,
    cargar: () => import('./tecnicaSecundaria.js').then((m) => m.SENTIDO_TECNICA_SECUNDARIA),
  },
  {
    area: /^cosmovisiones/,
    cargar: () =>
      import('./cosmovisionesSecundaria.js').then((m) => m.SENTIDO_COSMOVISIONES_SECUNDARIA),
  },
  {
    area: /^valores/,
    cargar: () => import('./valoresSecundaria.js').then((m) => m.SENTIDO_VALORES_SECUNDARIA),
  },
  {
    area: /^quimica/,
    cargar: () => import('./quimicaSecundaria.js').then((m) => m.SENTIDO_QUIMICA_SECUNDARIA),
  },
]

const cargados = new Map()
const enCamino = new Map()

const bancoDelCurso = ({ nivel, area }) => {
  if (!sinTildes(nivel).includes('secundaria')) return null
  const a = sinTildes(area).trim()
  return BANCOS.find((b) => b.area.test(a)) ?? null
}

/** Los temas del banco del área del curso, o null si no lo lleva o aún no se bajó. */
export function bancoSentido(curso) {
  const b = bancoDelCurso(curso)
  return b ? (cargados.get(b) ?? null) : null
}

/** ¿El área tiene banco pero todavía no se bajó? Mientras tanto no se toca el texto. */
export function bancoPendiente(curso) {
  const b = bancoDelCurso(curso)
  return !!b && !cargados.has(b)
}

const cargarBanco = (b) => {
  if (cargados.has(b)) return Promise.resolve(cargados.get(b))
  if (!enCamino.has(b)) {
    enCamino.set(
      b,
      b.cargar().then((temas) => {
        cargados.set(b, temas)
        enCamino.delete(b)
        return temas
      }),
    )
  }
  return enCamino.get(b)
}

/** Baja el banco del área (una sola vez). Devuelve sus temas o null. */
export function cargarBancoSentido(curso) {
  const b = bancoDelCurso(curso)
  return b ? cargarBanco(b) : Promise.resolve(null)
}

/** Baja los bancos de todas las áreas de un PDC; resuelve cuando están todos. */
export const cargarBancosDeAreas = (areas, { nivel } = {}) =>
  Promise.all((areas ?? []).map((a) => cargarBancoSentido({ nivel, area: a?.area })))

/** Para las pruebas: baja todos los bancos. */
export const cargarTodosLosBancos = () => Promise.all(BANCOS.map(cargarBanco))

/** ¿El área del curso lleva el bloque? */
export const llevaSentido = (curso) => !!bancoSentido(curso)

/** Lo que devuelve sentidoDeArea mientras el banco del área se baja. */
export const PENDIENTE = Object.freeze({ pendiente: true })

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
export function temaConSentido(contenido, temas) {
  if (!temas) return null
  const titulo = sinTildes(contenido?.titulo).trim()
  if (!titulo) return null
  // Un tema marcado `sinBloque` casa pero no lleva nada (temas sensibles).
  const porTitulo = temas.find((t) => casa(t, titulo))
  if (porTitulo) return porTitulo.sinBloque ? null : porTitulo
  const conDescripcion = `${titulo} ${sinTildes(contenido?.descripcion)}`
  const porDescripcion = temas.find((t) => casa(t, conDescripcion)) ?? null
  return porDescripcion?.sinBloque ? null : porDescripcion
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
  // Sin el banco bajado no se sabe qué va: mejor dejar el texto como está (un
  // PDC reabierto ya trae sus líneas impresas) que borrarlas.
  if (bancoPendiente({ nivel, area: areaObj?.area })) return PENDIENTE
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
