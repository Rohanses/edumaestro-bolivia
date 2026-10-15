import { CLAVES_CON_BANCO } from './bancoFortalecimientoIndice.js'
import { contenidosAFortalecer } from './rutaRefuerzo.js'

/**
 * Banco de actividades de fortalecimiento (pedido del usuario, 15-10-2026):
 * debajo de «Armar mi plan», el maestro elige la materia y el objetivo de
 * fortalecimiento y el PDC se lleva las actividades listas, por estaciones.
 *
 * POR QUÉ ASÍ. Fortalecer (RM 0001/2026, Art. 50, y la Estrategia Nacional de
 * Fortalecimiento de Logro de Aprendizajes 2026) es consolidar contenidos
 * CONCRETOS que no pueden dejar de lograrse en el grado. Cada objetivo del banco
 * es uno de esos contenidos:
 * - Primaria, Matemática y Comunicación y Lenguajes: los aprendizajes
 *   fundamentales del Anexo 1, tal cual.
 * - Inicial: los indicadores del Anexo 2. Su Anexo 1 trae un solo enunciado
 *   largo por dimensión, demasiado amplio para elegirlo como objetivo.
 * - Las demás áreas de Primaria: el Ministerio no publicó aprendizajes
 *   fundamentales. Son contenidos SELECCIONADOS de los Planes y Programas 2023
 *   (dos por trimestre) y el documento lo dice en «Fuente»: no se presentan
 *   como lista oficial. El Art. 50 vale para todas las áreas.
 * No es una adaptación curricular (Art. 35 y 37): va para el grupo del curso
 * que aún no logra el contenido, no para un estudiante con necesidades
 * educativas, y no toca la tabla de adaptaciones.
 *
 * Sin IA: el banco está escrito de antemano (`bancoFortalecimientoDatos.js`).
 */

// El banco pesa ~500 KB: se baja recién al abrir la ventana, no con el editor
// del PDC, que se abre en teléfonos con datos móviles.
let BANCO = null
export async function cargarBanco() {
  if (!BANCO) BANCO = (await import('./bancoFortalecimientoDatos.js')).BANCO_FORTALECIMIENTO
  return BANCO
}
const banco = (clave) => BANCO?.[clave] ?? []

const sinTildes = (s) =>
  String(s ?? '')
    .toLowerCase()
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')

const gradoNumero = (grado) => Number(String(grado ?? '').match(/\d{1,2}/)?.[0] ?? 0)

/** Nombre de cada banco tal como lo ve el maestro. */
export const MATERIAS_BANCO = {
  mat: 'Matemática',
  cyl: 'Comunicación y Lenguajes',
  ini: 'Desarrollo infantil (Inicial)',
  cn: 'Ciencias Naturales',
  cs: 'Ciencias Sociales',
  apv: 'Artes Plásticas y Visuales',
  mus: 'Educación Musical',
  ef: 'Educación Física y Deportes',
  tec: 'Técnica Tecnológica',
  ver: 'Valores, Espiritualidades y Religiones',
}

// Cómo se reconoce cada área de Primaria por su nombre en el PDC.
const AREAS_PRIMARIA = [
  ['mat', /matematic/],
  ['cyl', /comunicacion|lenguaje/],
  ['cn', /ciencias naturales/],
  ['cs', /ciencias sociales/],
  ['apv', /artes plastic/],
  ['mus', /musical/],
  ['ef', /educacion fisica/],
  ['tec', /tecnica/],
  ['ver', /valores/],
]

/**
 * Cuántos objetivos por materia en un PDC. La Estrategia verifica al cierre del
 * trimestre (3 PDC) y el Art. 50 pide hacerlo «en los horarios de la carga
 * horaria», sin dejar de avanzar: uno por PDC es lo normal, dos cuando el
 * diagnóstico muestra más rezago. Más que eso se come las clases del tema nuevo.
 */
export const MAX_POR_MATERIA = 2

/** De dónde sale el objetivo, tal como se imprime en el PDC. */
const FUENTE = {
  mat: 'Aprendizaje fundamental del grado (Anexo 1, Estrategia Nacional de Fortalecimiento 2026)',
  cyl: 'Aprendizaje fundamental del grado (Anexo 1, Estrategia Nacional de Fortalecimiento 2026)',
  ini: 'Indicador de logro (Anexo 2, Estrategia Nacional de Fortalecimiento 2026)',
}
const fuenteDe = (clave, o) =>
  FUENTE[clave] ??
  `Seleccionado de los Planes y Programas de Primaria 2023 (RM 1040/2022)${o.trimestre ? `, ${['1.er', '2.º', '3.er'][o.trimestre - 1]} trimestre` : ''}: ${o.fuente}`

/** Los grupos de cada nivel: Inicial trabaja con dos, Primaria con tres. */
export const ESTACIONES = {
  N: 'No logrado · apoyo intensivo',
  P: 'En proceso · consolidación',
  L: 'Logrado · profundización',
}
export const estacionesDe = (clave) => (clave === 'ini' ? ['P', 'L'] : ['N', 'P', 'L'])

/** El banco de una materia del PDC, o null si todavía no lo tiene. */
export function claveDeMateria({ nivel, area }) {
  const n = sinTildes(nivel)
  if (n.includes('inicial')) return 'ini'
  if (!n.includes('primaria')) return null
  const a = sinTildes(area)
  if (/originaria|extranjera/.test(a)) return null
  const clave = AREAS_PRIMARIA.find(([, re]) => re.test(a))?.[0] ?? null
  // Un área sin su banco escrito todavía se muestra como «pronto».
  return clave && CLAVES_CON_BANCO.includes(clave) ? clave : null
}

/**
 * Las materias que el maestro puede elegir: las del PDC, cada una con su banco
 * o sin él (se muestran igual, para que sepa que vienen). Inicial no reparte
 * sus objetivos por campo sino por dimensión del desarrollo: es una sola.
 */
export function materiasDelPdc({ nivel, areas = [] }) {
  if (sinTildes(nivel).includes('inicial')) {
    return [{ area: MATERIAS_BANCO.ini, clave: 'ini' }]
  }
  const vistas = new Set()
  const lista = []
  for (const a of areas) {
    const area = typeof a === 'string' ? a : a?.area
    if (!area || vistas.has(area)) continue
    vistas.add(area)
    lista.push({ area, clave: claveDeMateria({ nivel, area }) })
  }
  return lista
}

/**
 * Los objetivos de una materia para el grado, agrupados como los trae el
 * Ministerio (dominio o habilidad). En Primaria se suma el grado anterior: el
 * rezago casi siempre viene de ahí («3.° no tiene adición: es la base de 2.°»).
 */
export function objetivosDe({ clave, grado }) {
  const lista = banco(clave)
  if (!lista.length) return []
  const g = gradoNumero(grado)
  const grados = clave === 'ini' ? [g] : [g, g - 1]
  return grados
    .map((gr) => ({
      grado: gr,
      items: lista.filter((o) => o.grado === gr),
    }))
    .filter((x) => x.items.length)
}

const raices = (x) =>
  sinTildes(x)
    .split(/[^a-z]+/)
    .filter((w) => w.length > 4)
    .map((w) => w.slice(0, 6))

/**
 * Los objetivos que se relacionan con lo que el PDC avanza (pedido del usuario:
 * «de acuerdo a su avance conectar o relacionarlos»). Se marcan con ★ y salen
 * primero, pero el maestro puede elegir cualquiera: fortalecer no obliga a que
 * sea el tema nuevo.
 * - Matemática y Lenguaje: por cada tema del PDC, el aprendizaje fundamental
 *   que la Ruta de refuerzo ya sabe asociarle (`contenidosAFortalecer`).
 * - Las áreas con trimestre (Planes y Programas): los del trimestre del PDC,
 *   del grado y del anterior.
 * - Inicial: el indicador que más palabras comparte con algún tema.
 */
export function relacionadosConAvance({ clave, grado, trimestre, temas = [] }) {
  const ids = new Set()
  const titulos = temas.map((t) => String(t ?? '').trim()).filter(Boolean)
  if (clave === 'mat' || clave === 'cyl') {
    for (const titulo of titulos) {
      const r = contenidosAFortalecer({ nivel: 'Primaria', area: MATERIAS_BANCO[clave], grado, titulo })
      const s = r?.opciones.find((o) => o.sugerido)
      if (s) ids.add(s.id)
    }
    return ids
  }
  const lista = banco(clave)
  if (clave === 'ini') {
    const g = gradoNumero(grado)
    for (const titulo of titulos) {
      const p = new Set(raices(titulo))
      let mejor = null
      let puntos = 0
      for (const o of lista.filter((x) => x.grado === g)) {
        const n = raices(o.objetivo).filter((r) => p.has(r)).length
        if (n > puntos) [mejor, puntos] = [o, n]
      }
      if (mejor) ids.add(mejor.id)
    }
    return ids
  }
  const t = Number(trimestre)
  if (t) {
    const g = gradoNumero(grado)
    lista.filter((o) => o.trimestre === t && (o.grado === g || o.grado === g - 1)).forEach((o) => ids.add(o.id))
  }
  return ids
}

/** Cuántos objetivos de una materia ya lleva el PDC. */
export const cuantosDe = (lista = [], clave) => lista.filter((x) => x.clave === clave).length

export const objetivoPorId = (clave, id) =>
  banco(clave).find((o) => o.id === id) ?? null

/**
 * Lo que se guarda en el PDC: una copia del objetivo con sus actividades. Es
 * copia a propósito: si el banco se corrige después, un PDC ya entregado no
 * cambia solo.
 */
export function fortalecimientoParaPdc({ clave, id }) {
  const o = objetivoPorId(clave, id)
  if (!o) return null
  return {
    id: o.id,
    clave,
    materia: MATERIAS_BANCO[clave],
    grado: o.grado,
    dominio: o.dominio,
    objetivo: o.objetivo,
    proposito: o.proposito,
    estaciones: Object.fromEntries(estacionesDe(clave).map((k) => [k, o.estaciones[k]])),
    verificacion: o.verificacion,
    fuente: fuenteDe(clave, o),
  }
}

/** Agrega sin repetir: el mismo objetivo dos veces no fortalece más. */
export function agregarFortalecimiento(lista = [], item) {
  if (!item || lista.some((x) => x.id === item.id)) return lista
  return [...lista, item]
}

export const quitarFortalecimiento = (lista = [], id) => lista.filter((x) => x.id !== id)

/** Rótulo del objetivo en el documento: «Matemática 2.° · Números y operaciones». */
export const rotuloFortalecimiento = (f) =>
  f.clave === 'ini'
    ? `${f.dominio} · ${f.grado === 1 ? 'Primer' : 'Segundo'} año`
    : `${f.materia} ${f.grado}.° · ${f.dominio}`
