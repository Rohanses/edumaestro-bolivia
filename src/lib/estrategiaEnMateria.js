import { claveAreaPrimaria } from './areasPrimaria.js'
import {
  PREFIJO_SECUNDARIA,
  esEstrategiaSecundaria,
  estrategiaSecundariaDeArea,
} from './estrategiaSecundaria.js'
import {
  APRENDIZAJES,
  CONTEXTO,
  ENCAJAN,
  PLANTILLAS,
  PROPIAS,
  QUE,
} from './estrategiaEnMateriaDatos.js'

/**
 * «Trabajar la Estrategia Nacional desde tu materia» (pedido del usuario,
 * 18-10-2026): un maestro que no usa el Cuaderno arma, por ejemplo, su PDC de
 * Música y quiere trabajar la Estrategia. Aprieta un botón, elige un
 * aprendizaje fundamental de Matemática o de Lenguaje, y cada semana del PDC
 * lleva una actividad que lo refuerza desde su tema y su materia, dentro del
 * momento metodológico que elija, más un criterio para verificarlo.
 *
 * POR QUÉ ASÍ, y no como el banco de fortalecimiento (bancoFortalecimiento.js):
 * - Los documentos de la Estrategia sólo traen actividades de Matemática y de
 *   Comunicación y Lenguajes. Que las demás materias apoyen esos aprendizajes
 *   se sostiene en la RM 0001/2026 (Art. 50, fortalecer «en los horarios de la
 *   carga horaria»; Art. 51 II, lectura, escritura y pensamiento lógico «en
 *   todas sus actividades») y en la consigna «fortalecer sin dejar de
 *   avanzar». Por eso el rótulo dice «articulada a» la Estrategia: no es una
 *   actividad del Ministerio y el documento no lo hace pasar por una.
 * - Cada actividad apunta a UN aprendizaje fundamental del Anexo 1, nunca a
 *   una capacidad general («comprensión lectora»): eso es el Art. 51, y ya se
 *   publicó una vez rotulado como fortalecimiento y hubo que retirarlo (PR #31).
 * - El criterio va en una línea propia y NO suma a la nota: la cantidad de
 *   criterios la fija la carga horaria (pdcFormato.cupoCriterios) y la
 *   Estrategia verifica con Logrado / En proceso / No logrado, no con puntos.
 *
 * Sólo Primaria: Inicial no tiene Anexo 1 por materia. Secundaria tiene su
 * propio documento, por capacidades y no por aprendizajes: va en
 * lib/estrategiaSecundaria.js y entra por `estrategiaDeArea`.
 */

export const MOMENTOS_ESTRATEGIA = [
  ['practica', 'Práctica'],
  ['teoria', 'Teoría'],
  ['valoracion', 'Valoración'],
  ['produccion', 'Producción'],
]
export const nombreMomento = (k) => MOMENTOS_ESTRATEGIA.find(([c]) => c === k)?.[1] ?? 'Práctica'

/** Las semanas en que se trabaja: todas, o una sí y una no. */
export const CUANDO = {
  todas: [0, 1, 2, 3],
  alternas: [0, 2],
}

// Las líneas que este módulo mete en los momentos empiezan así. Se reconocen
// por el comienzo para poder quitarlas: un PDC reabierto trae el texto ya
// impreso en su Práctica, y sin esto la actividad salía dos veces o no se
// podía quitar.
export const PREFIJO_ACTIVIDAD = 'Actividad articulada a la Estrategia Nacional de Fortalecimiento'
export const PREFIJO_GRUPOS = 'Por grupos (Estrategia Nacional):'
export const TITULO_VERIFICACION = 'VERIFICACIÓN · ESTRATEGIA NACIONAL (no suma a la nota)'

const gradoNumero = (grado) => Number(String(grado ?? '').match(/\d{1,2}/)?.[0] ?? 0)
const sinTildes = (s) =>
  String(s ?? '')
    .toLowerCase()
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')

/** La materia del PDC con la que se trabaja, o null si no aplica. */
export function claveMateriaEstrategia({ nivel, area, grado }) {
  if (!sinTildes(nivel).includes('primaria')) return null
  const g = gradoNumero(grado)
  if (g < 1 || g > 6) return null
  return claveAreaPrimaria(area)
}

/** Tipo de aprendizaje: decide la plantilla. */
export function familiaDe(id) {
  const [area, , dom, f] = String(id).split('-')
  if (area === 'cyl') return dom
  if (dom === 'n') return 'num'
  if (dom === 'e') return f === 'f0' ? 'pat' : 'dat'
  // Geometría y medida: el primero es de figuras, el segundo de medida. En 6.°
  // el primero es «áreas y perímetros», que se trabaja midiendo.
  if (id === 'mat-6-g-f0') return 'med'
  return f === 'f0' ? 'fig' : 'med'
}

const APR = APRENDIZAJES.map(([id, dominio, texto]) => ({
  id,
  area: id.startsWith('mat') ? 'mat' : 'cyl',
  grado: Number(id.split('-')[1]),
  dominio,
  texto,
  familia: familiaDe(id),
}))

export const aprendizajePorId = (id) => APR.find((a) => a.id === id) ?? null

export const nombreAreaAprendizaje = (a) =>
  a.area === 'mat' ? 'Matemática' : 'Comunicación y Lenguajes'

/**
 * Los aprendizajes del grado para esa materia: primero los que encajan con
 * ella (★), en el orden de ENCAJAN; después los demás.
 */
export function opcionesPara({ clave, grado }) {
  const g = gradoNumero(grado)
  const delGrado = APR.filter((a) => a.grado === g)
  const orden = ENCAJAN[clave] ?? []
  const encajan = orden.flatMap((fam) => delGrado.filter((a) => a.familia === fam))
  const demas = delGrado.filter((a) => !encajan.includes(a))
  return { encajan, demas }
}

/** El tema como va dentro de una frase: «El ciclo…» → «el ciclo…». */
export const enFrase = (tema) => {
  const t = String(tema ?? '')
    .trim()
    .replace(/\.$/, '')
  if (!t) return 'el tema de la semana'
  // Las siglas («TIC») y los nombres propios con dos mayúsculas no se tocan.
  return /^[A-ZÁÉÍÓÚÑ]{2}/.test(t) ? t : t.charAt(0).toLowerCase() + t.slice(1)
}

function contexto(clave, id, tema) {
  const base = CONTEXTO[clave] ?? CONTEXTO.cyl
  const sobre = enFrase(tema)
  return {
    sobre,
    texto: base.texto(sobre),
    hacer: base.hacer,
    objeto: base.objeto(sobre),
    escrito: base.escrito,
    datos: base.datos(sobre),
    objetos: base.objetos,
    medir: base.medir,
    patron: base.patron,
    registro: base.registro(sobre),
    que: QUE[id] ?? 'resolverlo',
  }
}

/**
 * Las actividades de las cuatro semanas, escritas con el tema de cada una, la
 * atención por grupos y el criterio. null si el aprendizaje no existe.
 */
export function actividadesEstrategia({ clave, id, temas = [] }) {
  const a = aprendizajePorId(id)
  if (!a) return null
  const base = PLANTILLAS[a.familia]
  const propia = PROPIAS[`${clave}.${a.familia}`] ?? {}
  const acts = propia.acts ?? base.acts
  const c0 = contexto(clave, id, temas[0])
  return {
    aprendizaje: a,
    actividades: [0, 1, 2, 3].map((i) => acts[i](contexto(clave, id, temas[i]))),
    apoyo: propia.apoyo ?? base.apoyo,
    criterio: (propia.crit ?? base.crit)(c0),
  }
}

/** El rótulo que abre cada actividad en el PDC. */
export function rotuloEstrategia(a) {
  const texto = a.texto.replace(/\.$/, '')
  return `${PREFIJO_ACTIVIDAD} · ${texto} (Anexo 1, ${nombreAreaAprendizaje(a)} ${a.grado}.°):`
}

/** ¿La línea la puso este módulo? */
export const esLineaEstrategia = (linea) => {
  const l = String(linea ?? '').trim()
  return (
    l.startsWith(PREFIJO_ACTIVIDAD) ||
    l.startsWith(PREFIJO_GRUPOS) ||
    l.startsWith(PREFIJO_SECUNDARIA)
  )
}

/** El texto sin las líneas de la Estrategia (para reponerlas o quitarlas). */
export const sinLineasEstrategia = (texto) =>
  String(texto ?? '')
    .split('\n')
    .filter((l) => !esLineaEstrategia(l))
    .join('\n')
    .replace(/\n{3,}/g, '\n\n')
    .trim()

/**
 * Lo que la Estrategia agrega a un área del editor:
 * `porSemana[i]` = { momento: 'Práctica', lineas: [...] } o null, y el
 * criterio de verificación. null si el área no la lleva o no aplica.
 */
export function estrategiaDeArea(areaObj, { nivel, grado } = {}) {
  const est = areaObj?.estrategia
  if (!est?.id) return null
  if (esEstrategiaSecundaria(est)) {
    const sec = estrategiaSecundariaDeArea(areaObj, { nivel })
    if (!sec) return null
    const momento = nombreMomento(est.momento)
    return { ...sec, porSemana: sec.porSemana.map((p) => p && { ...p, momento }) }
  }
  const clave = claveMateriaEstrategia({ nivel, area: areaObj.area, grado })
  if (!clave) return null
  const temas = [0, 1, 2, 3].map((i) => areaObj.semanas?.[i]?.contenido?.titulo ?? '')
  const r = actividadesEstrategia({ clave, id: est.id, temas })
  if (!r) return null
  const semanas = Array.isArray(est.semanas) && est.semanas.length ? est.semanas : CUANDO.todas
  const momento = nombreMomento(est.momento)
  const rotulo = rotuloEstrategia(r.aprendizaje)
  const primera = Math.min(...semanas)
  return {
    porSemana: [0, 1, 2, 3].map((i) =>
      semanas.includes(i)
        ? {
            momento,
            // La atención por grupos va una vez, en la primera semana: es la
            // misma las cuatro y repetida sólo alarga el PDC.
            lineas: [
              `${rotulo} ${r.actividades[i]}`,
              ...(i === primera ? [`${PREFIJO_GRUPOS} ${r.apoyo}`] : []),
            ],
          }
        : null,
    ),
    verificacion: `${r.criterio} (Logrado / En proceso / No logrado)`,
  }
}
