import { APROBACION } from './notasDelTrimestre.js'
import { valoracionCualitativa } from './cuadernoPDC.js'

/**
 * El promedio anual en la app (análisis del Cuaderno, 25-12-2026). Hasta ahora
 * sólo salía en la hoja CENTRALIZADOR del Excel; para saber quién quedaba con
 * menos de 51 había que descargar y abrir el archivo.
 *
 * Las reglas son las del centralizador (addCentralizerSheet): el promedio anual
 * es el de los TRES trimestres (Reglamento, Art. 58) —con uno o dos no es
 * anual— redondeado al entero, y menos de 51 en el área retiene el año
 * (Art. 58.a). La nota de cada trimestre es la misma de «Notas del trimestre».
 *
 * @param calcular (curso, periodo) → lo de `notasDelTrimestre`
 */
export function notasDelAnio({ curso, periodos = [], calcular }) {
  const porPeriodo = periodos.map((p) => {
    const r = calcular(curso, p)
    return { periodo: p, filas: new Map((r?.filas ?? []).map((f) => [f.clave, f])) }
  })
  const base = porPeriodo[0]?.filas ?? new Map()
  const filas = [...base.values()].map((f) => {
    const notas = porPeriodo.map(({ periodo, filas: m }) => ({
      id: periodo.id,
      label: periodo.label,
      nota: m.get(f.clave)?.nota ?? null,
    }))
    const faltan = notas.filter((n) => n.nota === null).map((n) => n.label)
    const completo = periodos.length === 3 && !faltan.length
    const promedio = completo ? Math.round(notas.reduce((t, n) => t + n.nota, 0) / notas.length) : null
    return {
      numero: f.numero,
      nombre: f.nombre,
      clave: f.clave,
      notas,
      faltan,
      promedio,
      valoracion: promedio === null ? '' : valoracionCualitativa(promedio),
      situacion: promedio === null ? null : promedio < APROBACION ? 'retenido' : 'promovido',
    }
  })
  const conPromedio = filas.filter((f) => f.promedio !== null)
  // Qué trimestre le falta a TODO el curso: casi siempre es que no se lleva en la app.
  const faltaATodos = periodos
    .filter((p) => filas.length && filas.every((f) => f.notas.find((n) => n.id === p.id)?.nota === null))
    .map((p) => p.label)
  return {
    filas,
    resumen: {
      estudiantes: filas.length,
      conPromedio: conPromedio.length,
      retenidos: conPromedio.filter((f) => f.situacion === 'retenido').length,
      promedio: conPromedio.length ? Math.round(conPromedio.reduce((t, f) => t + f.promedio, 0) / conPromedio.length) : null,
      faltaATodos,
    },
  }
}
