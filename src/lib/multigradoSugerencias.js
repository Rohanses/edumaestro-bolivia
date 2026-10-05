import {
  fetchContenidos,
  fetchObjetivoHolistico,
  fetchObjetivosAprendizaje,
} from './catalogoQueries.js'
import { MAX_TEMAS, ventanaDelPdc } from './temasSugeridos.js'
import { ordenarAnios } from './multigradoDiferenciacion.js'

/**
 * Lo que el editor multigrado propone solo (pedido del usuario, 05-10-2026:
 * «preselección automática de temas, la opción de elegirlos, y sugerencias en
 * más espacios»).
 *
 * TEMAS. Al entrar al plan, cada área y cada año traen ya sus temas, los de la
 * VENTANA de su número de PDC (`ventanaDelPdc`): el PDC 1 los 4 primeros del
 * trimestre, el PDC 2 los 4 siguientes. Antes se tomaban siempre los 4
 * primeros y los tres PDC del trimestre salían con los mismos temas.
 *
 * OBJETIVOS. La base tiene el objetivo holístico oficial de cada nivel, área,
 * grado y trimestre, y los objetivos de aprendizaje del catálogo, a veces por
 * número de PDC. El PDC regular los usaba; el multigrado no.
 */

const NIVEL = 'Primaria'

/** El catálogo de cada área en cada año del aula: { [área]: { [año]: contenidos } }. */
export async function cargarCatalogoMultigrado({ areas = [], anios = [], trimestre }) {
  const pares = areas.flatMap((area) => ordenarAnios(anios).map((anio) => ({ area, anio })))
  const filas = await Promise.all(
    pares.map(async ({ area, anio }) => {
      try {
        const contenidos = await fetchContenidos({
          nivel: NIVEL,
          area,
          grado: anio,
          trimestre: Number(trimestre),
        })
        return { area, anio, contenidos }
      } catch {
        // Sin red o sin catálogo, ese año queda para elegir a mano.
        return { area, anio, contenidos: [] }
      }
    }),
  )
  const salida = {}
  for (const { area, anio, contenidos } of filas) {
    salida[area] = { ...(salida[area] ?? {}), [anio]: contenidos }
  }
  return salida
}

/**
 * Las áreas del plan con sus temas puestos donde todavía no hay: los de la
 * ventana del PDC. Lo que el maestro ya eligió —o vació a propósito— no se toca.
 *
 * @param areas  [{ area, temasPorAnio, elegidos: { [año]: true } }]
 */
export function preseleccionar(areas = [], catalogo = {}, numPdc = 1) {
  return areas.map((a) => {
    const temasPorAnio = { ...(a.temasPorAnio ?? {}) }
    const ventanaDe = { ...(a.ventanaDe ?? {}) }
    for (const [anio, contenidos] of Object.entries(catalogo[a.area] ?? {})) {
      if (a.elegidos?.[anio]) continue
      // Lo que puso la app para OTRO número de PDC se cambia; lo que vino de un
      // borrador o un plan ya armado (sin marca) y tiene temas, se respeta.
      const puestoParaOtro = ventanaDe[anio] != null && ventanaDe[anio] !== Number(numPdc)
      if ((temasPorAnio[anio] ?? []).length && !puestoParaOtro) continue
      temasPorAnio[anio] = ventanaDelPdc(contenidos, numPdc, MAX_TEMAS)
      ventanaDe[anio] = Number(numPdc)
    }
    return { ...a, temasPorAnio, ventanaDe }
  })
}

/** Los sugeridos de un área y un año, para el botón «Usar los sugeridos». */
export const sugeridosDe = (catalogo, area, anio, numPdc) =>
  ventanaDelPdc(catalogo?.[area]?.[anio] ?? [], numPdc, MAX_TEMAS)

/**
 * Los objetivos oficiales del catálogo para los años y áreas del aula.
 * @returns { holisticos: [{ area, anio, texto }], aprendizaje: { [año]: [{ area, texto }] } }
 */
export async function cargarObjetivosMultigrado({ areas = [], anios = [], trimestre, numPdc }) {
  const pares = areas.flatMap((area) => ordenarAnios(anios).map((anio) => ({ area, anio })))
  const filas = await Promise.all(
    pares.map(async ({ area, anio }) => {
      const ctx = { nivel: NIVEL, area, grado: anio, trimestre: Number(trimestre) }
      const [holistico, aprendizaje] = await Promise.all([
        fetchObjetivoHolistico(ctx).catch(() => null),
        fetchObjetivosAprendizaje(ctx).catch(() => []),
      ])
      // Primero los del número de este PDC; si no hay, los del trimestre.
      const delPdc = aprendizaje.filter((o) => Number(o.num_pdc) === Number(numPdc))
      return {
        area,
        anio,
        holistico: holistico?.texto ?? '',
        aprendizaje: (delPdc.length ? delPdc : aprendizaje).map((o) => o.texto).filter(Boolean),
      }
    }),
  )
  const sinRepetir = (lista) => [...new Map(lista.map((x) => [x.texto, x])).values()]
  return {
    holisticos: sinRepetir(
      filas
        .filter((f) => f.holistico)
        .map((f) => ({ area: f.area, anio: f.anio, texto: f.holistico })),
    ),
    aprendizaje: Object.fromEntries(
      ordenarAnios(anios).map((anio) => [
        anio,
        sinRepetir(
          filas
            .filter((f) => f.anio === anio)
            .flatMap((f) => f.aprendizaje.map((texto) => ({ area: f.area, texto }))),
        ),
      ]),
    ),
  }
}

/**
 * Productos comunes que se ven en las aulas multigrado: uno al que cada año
 * aporta lo suyo (el más chico dibuja y nombra; el más grande mide y explica).
 */
export const PRODUCTOS_COMUNES = [
  'Un mural del aula con lo que aprendimos y nuestros compromisos',
  'Una feria para las familias, con un puesto por año',
  'Un álbum o libro del aula hecho entre todos',
  'Una maqueta o croquis de nuestra comunidad',
  'Un periódico mural para la unidad educativa',
  'Una dramatización o exposición para la comunidad',
  'El huerto o el rincón del aula, con su cartel de cuidados',
]

/**
 * El objetivo holístico armado desde el núcleo común, con las cuatro
 * dimensiones (ser, saber, hacer y decidir) que pide la redacción del PDC.
 */
export function holisticoDesdeNucleo(nucleo = '') {
  const n = String(nucleo)
    .trim()
    .replace(/[.:;]+$/, '')
  if (!n) return ''
  return `Fortalecemos el respeto, la responsabilidad y el trabajo comunitario entre los años del aula (ser), comprendiendo los saberes de cada área a partir de «${n}» (saber), a través de la observación, el registro y la producción que cada año realiza según su nivel (hacer), para asumir compromisos con el cuidado de la familia y la comunidad (decidir).`
}
