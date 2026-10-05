import {
  fetchContenidos,
  fetchObjetivoHolistico,
  fetchObjetivosAprendizaje,
} from './catalogoQueries.js'
import { ordenarAnios } from './multigradoDiferenciacion.js'

/**
 * Lo que el editor multigrado pide al catálogo (ver multigradoSugerencias.js,
 * que es la parte pura). Aparte porque importa el cliente de Supabase.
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
