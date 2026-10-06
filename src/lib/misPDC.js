import { borradorSiguiente } from './siguientePDC.js'
import { esPlanSemestral } from './ceaSemestral.js'

/**
 * «Mis PDC»: el historial ordenado como lo piensa el maestro.
 *
 * POR QUÉ. Era una lista plana con filtros, y 30 maestros tienen 5 PDC o más (uno
 * tiene 114). El maestro no piensa en «mi lista de documentos» sino en «Matemática
 * de 2°, tercer trimestre: ¿cuántos PDC llevo y cuál me falta?». Así que se agrupa
 * por gestión y trimestre, y dentro por materia y grado, con sus PDC 1-2-3 en una
 * fila y el que sigue a un toque.
 */

const NOMBRES_TRIMESTRE = { 1: '1er trimestre', 2: '2do trimestre', 3: '3er trimestre' }
export const nombreTrimestre = (t) => NOMBRES_TRIMESTRE[t] ?? `${t}° trimestre`

/** Las áreas de un PDC guardado, en su orden (la columna `area` sólo guarda la primera). */
export const areasDePDC = (p) => {
  const lista = Array.isArray(p?.pdc_areas) ? p.pdc_areas.map((a) => a?.area).filter(Boolean) : []
  return lista.length > 0 ? lista : [p?.area].filter(Boolean)
}

const fecha = (p) => new Date(p?.created_at ?? 0).getTime() || 0
const gestionDe = (p) => new Date(p?.created_at ?? Date.now()).getFullYear()

/**
 * Agrupa los PDC guardados en bloques de gestión y trimestre (el más reciente
 * primero) y, dentro, en filas de nivel · áreas · grado.
 *
 * Cada fila trae `numeros`: un casillero por N° de PDC con sus versiones (la más
 * reciente primero; hay maestros que guardan el mismo N° varias veces) y
 * `siguiente`: el borrador del PDC que sigue al último, o null.
 */
export function agruparPDCs(pdcs = []) {
  const bloques = new Map()
  for (const p of pdcs) {
    const gestion = gestionDe(p)
    const trimestre = Number(p.trimestre) || 1
    const claveBloque = `${gestion}-${trimestre}`
    if (!bloques.has(claveBloque)) {
      bloques.set(claveBloque, {
        clave: claveBloque,
        gestion,
        trimestre,
        filas: new Map(),
        total: 0,
        ultimo: 0,
      })
    }
    const b = bloques.get(claveBloque)
    b.total += 1
    b.ultimo = Math.max(b.ultimo, fecha(p))

    const areas = areasDePDC(p)
    const claveFila = [p.nivel, areas.join('|'), String(p.grado ?? '').trim()].join('·')
    if (!b.filas.has(claveFila)) {
      b.filas.set(claveFila, {
        clave: claveFila,
        nivel: p.nivel,
        areas,
        grado: p.grado ?? '',
        pdcs: [],
        ultimo: 0,
      })
    }
    const f = b.filas.get(claveFila)
    f.pdcs.push(p)
    f.ultimo = Math.max(f.ultimo, fecha(p))
  }

  return [...bloques.values()]
    .sort((a, b) => b.gestion - a.gestion || b.trimestre - a.trimestre || b.ultimo - a.ultimo)
    .map((b) => ({
      ...b,
      filas: [...b.filas.values()]
        .sort((x, y) => y.ultimo - x.ultimo)
        .map((f) => {
          const porNumero = new Map()
          for (const p of [...f.pdcs].sort((x, y) => fecha(y) - fecha(x))) {
            const n = Number(p.num_pdc) || 1
            if (!porNumero.has(n)) porNumero.set(n, [])
            porNumero.get(n).push(p)
          }
          const numeros = [...porNumero.entries()]
            .sort(([a], [b]) => a - b)
            .map(([num, versiones]) => ({ num, versiones }))
          // El que sigue sale del N° más alto guardado. Si ese N° ya existe en el
          // siguiente casillero no se ofrece: ya lo hizo.
          const mayor = [...numeros].reverse().find((x) => !esPlanSemestral(x.versiones[0]))
            ?.versiones[0]
          const siguiente = mayor ? borradorSiguiente(mayor) : null
          const yaExiste =
            siguiente &&
            siguiente.datos.trimestre === b.trimestre &&
            porNumero.has(siguiente.datos.num_pdc)
          return { ...f, numeros, siguiente: yaExiste ? null : siguiente }
        }),
    }))
}

/**
 * Lo que le toca al maestro: el siguiente PDC de su trabajo más reciente, si lo
 * hay. Es lo primero que ve en Inicio.
 */
export function proximoPDC(pdcs = []) {
  for (const bloque of agruparPDCs(pdcs)) {
    const fila = bloque.filas.find((f) => f.siguiente)
    if (fila) return { fila, siguiente: fila.siguiente }
    // Sólo se mira el trimestre más reciente: proponer el PDC que falta de un
    // trimestre que ya pasó sería ruido.
    return null
  }
  return null
}

/** El PDC más reciente de toda la lista (el que se muestra abierto al entrar). */
export const masReciente = (pdcs = []) =>
  pdcs.reduce((acc, p) => (!acc || fecha(p) > fecha(acc) ? p : acc), null)
