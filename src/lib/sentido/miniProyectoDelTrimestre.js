import { MARCA_MINI_PROYECTO, TODOS_LOS_PROYECTOS, proyectosDelArea } from './miniProyecto.js'

/**
 * El mini proyecto es UNO por trimestre, en tres fases (una por PDC). Pero cada
 * PDC proponía el suyo según sus propios temas, así que el PDC 2 podía sugerir
 * otro proyecto y la fase 2 quedaba colgada de un proyecto que nadie empezó
 * (revisión de botones, 30-12-2026; el dueño pidió que la app lo recuerde).
 *
 * De dónde sale, en este orden:
 * 1. Los PDC ya guardados del mismo nivel, grado y trimestre: la línea que el
 *    maestro puso en la Producción nombra el proyecto («fase 1 de 3: «…»»). Eso
 *    vale en cualquier equipo, porque el PDC está en su cuenta.
 * 2. Lo que eligió en este equipo aunque no lo haya puesto en la Producción
 *    (sólo bajó la hoja aparte): se guarda en el equipo, sin tocar la base.
 */

const PORTITULO = new Map(TODOS_LOS_PROYECTOS.map((p) => [p.titulo, p]))
const LINEA = /fase (\d) de 3: «([^»]+)»/

const sinTildes = (t) =>
  String(t ?? '')
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .toLowerCase()
    .trim()

/** Las áreas de una fila guardada, sea array plano u objeto anidado. */
function areasDeFila(fila) {
  const a = fila?.pdc_areas
  if (Array.isArray(a)) return a
  if (a && typeof a === 'object')
    return Object.values(a).flatMap((v) => (Array.isArray(v) ? v : []))
  return []
}

/** El proyecto que nombra la Producción de un área guardada, o null. */
export function proyectoEnArea(areaGuardada) {
  const texto = JSON.stringify(areaGuardada ?? '')
  const i = texto.indexOf(MARCA_MINI_PROYECTO)
  if (i < 0) return null
  const m = LINEA.exec(texto.slice(i))
  return (m && PORTITULO.get(m[2])) ?? null
}

/**
 * El proyecto ya usado en otro PDC del mismo trimestre para esta área.
 * `previos`: los PDC del mismo nivel·grado·trimestre. Gana el del PDC más
 * reciente, sin contar el que se está armando (mismo N°).
 */
export function proyectoDeOtroPdc(previos, area, { numPdc } = {}) {
  const buscada = sinTildes(area)
  const filas = [...(previos ?? [])]
    .filter((p) => Number(p?.num_pdc) !== Number(numPdc))
    .sort((a, b) => Number(b?.num_pdc) - Number(a?.num_pdc))
  for (const fila of filas) {
    for (const a of areasDeFila(fila)) {
      if (sinTildes(a?.area) !== buscada) continue
      const p = proyectoEnArea(a)
      if (p) return p
    }
  }
  return null
}

const CLAVE = 'pdcfast:mini-proyecto-del-trimestre'

/** La clave del trimestre: un trimestre de 2027 no hereda el de 2026. */
export const claveDelTrimestre = ({ nivel, grado, trimestre, area }, ahora = new Date()) =>
  [
    ahora.getFullYear(),
    sinTildes(nivel),
    sinTildes(grado),
    String(trimestre ?? ''),
    sinTildes(area),
  ].join('|')

export function recordarProyecto(clave, proyectoId, almacen = globalThis.localStorage) {
  try {
    const todo = JSON.parse(almacen?.getItem(CLAVE) || '{}')
    todo[clave] = proyectoId
    almacen?.setItem(CLAVE, JSON.stringify(todo))
  } catch {
    // Sin almacenamiento (modo privado estricto) simplemente no se recuerda.
  }
}

export function proyectoRecordado(clave, almacen = globalThis.localStorage) {
  try {
    return JSON.parse(almacen?.getItem(CLAVE) || '{}')[clave] ?? null
  } catch {
    return null
  }
}

/**
 * La lista para elegir, con el del trimestre primero cuando lo hay.
 * Devuelve { proyectos, delTrimestre } — delTrimestre es el id ya elegido o null.
 * Un proyecto de otra área (el maestro cambió de área) no se impone.
 */
export function proyectosDelTrimestre(areaObj, { nivel, previos, numPdc, recordado } = {}) {
  const lista = proyectosDelArea(areaObj, { nivel })
  if (!lista.length) return { proyectos: [], delTrimestre: null }
  const deOtro = proyectoDeOtroPdc(previos, areaObj?.area, { numPdc })
  const elegido =
    lista.find((p) => p.id === deOtro?.id) ?? lista.find((p) => p.id === recordado) ?? null
  if (!elegido) return { proyectos: lista, delTrimestre: null }
  return { proyectos: [elegido, ...lista.filter((p) => p !== elegido)], delTrimestre: elegido.id }
}
