import './cargarEnPruebas.js'
import { describe, expect, it } from 'vitest'
import { agregarMiniProyecto, proyectosDelArea } from './miniProyecto.js'
import {
  claveDelTrimestre,
  proyectoDeOtroPdc,
  proyectoRecordado,
  proyectosDelTrimestre,
  recordarProyecto,
} from './miniProyectoDelTrimestre.js'

// La regla: el mini proyecto es UNO por trimestre (tres fases, una por PDC).
// Lo que el PDC 1 eligió manda sobre lo que los temas del PDC 2 sugerirían.

const nivel = 'Secundaria Comunitaria Productiva'
const area = (titulos) => ({
  area: 'Matemática',
  semanas: titulos.map((titulo) => ({
    contenido: { titulo },
    secuencia: { produccion: { texto: 'Resolvemos problemas.' } },
  })),
})
const pdc1 = area(['Interés simple', 'Interés compuesto', 'Porcentaje', 'Proporcionalidad'])
const pdc2 = area(['Función lineal', 'Sistemas de ecuaciones', 'Ecuaciones', 'Inecuaciones'])

const almacen = () => {
  const m = new Map()
  return { getItem: (k) => m.get(k) ?? null, setItem: (k, v) => m.set(k, v) }
}

describe('el mini proyecto del trimestre', () => {
  const sugerido1 = proyectosDelArea(pdc1, { nivel })[0]
  const sugerido2 = proyectosDelArea(pdc2, { nivel })[0]

  it('los temas de cada PDC sugieren proyectos distintos (por eso hace falta recordarlo)', () => {
    expect(sugerido1.id).not.toBe(sugerido2.id)
  })

  it('el PDC 2 propone el proyecto que el PDC 1 puso en la Producción', () => {
    const otroProyecto = proyectosDelArea(pdc1, { nivel })[2]
    const guardado = agregarMiniProyecto(pdc1, { nivel, numPdc: 1, proyectoId: otroProyecto.id })
    const previos = [{ num_pdc: 1, pdc_areas: [guardado] }]
    const r = proyectosDelTrimestre(pdc2, { nivel, previos, numPdc: 2 })
    expect(r.delTrimestre).toBe(otroProyecto.id)
    expect(r.proyectos[0].id).toBe(otroProyecto.id)
    // Se sigue pudiendo elegir cualquiera: no se pierde ninguno de la lista.
    expect(r.proyectos).toHaveLength(proyectosDelArea(pdc2, { nivel }).length)
  })

  it('lee también las áreas anidadas (multigrado, modular)', () => {
    const guardado = agregarMiniProyecto(pdc1, { nivel, numPdc: 1 })
    const previos = [{ num_pdc: 1, pdc_areas: { multigrado: [guardado] } }]
    expect(proyectoDeOtroPdc(previos, 'Matemática', { numPdc: 2 })?.id).toBe(sugerido1.id)
  })

  it('no se cuenta a sí mismo: el mismo N° de PDC no es «otro PDC»', () => {
    const guardado = agregarMiniProyecto(pdc1, { nivel, numPdc: 1 })
    expect(
      proyectoDeOtroPdc([{ num_pdc: 1, pdc_areas: [guardado] }], 'Matemática', { numPdc: 1 }),
    ).toBeNull()
  })

  it('otra área no impone su proyecto', () => {
    const guardado = agregarMiniProyecto(pdc1, { nivel, numPdc: 1 })
    expect(
      proyectoDeOtroPdc([{ num_pdc: 1, pdc_areas: [guardado] }], 'Física', { numPdc: 2 }),
    ).toBeNull()
  })

  it('sin PDC anteriores, lo elegido en el equipo (sólo la hoja aparte) también vale', () => {
    const a = almacen()
    const clave = claveDelTrimestre({ nivel, grado: '3.°', trimestre: 1, area: 'Matemática' })
    recordarProyecto(clave, sugerido1.id, a)
    const r = proyectosDelTrimestre(pdc2, {
      nivel,
      previos: [],
      numPdc: 2,
      recordado: proyectoRecordado(clave, a),
    })
    expect(r.delTrimestre).toBe(sugerido1.id)
  })

  it('sin nada elegido, queda la sugerencia por temas de siempre', () => {
    const r = proyectosDelTrimestre(pdc2, { nivel, previos: [], numPdc: 2 })
    expect(r.delTrimestre).toBeNull()
    expect(r.proyectos[0].id).toBe(sugerido2.id)
  })

  it('el trimestre de otro año no hereda el proyecto', () => {
    const d = { nivel, grado: '3.°', trimestre: 1, area: 'Matemática' }
    expect(claveDelTrimestre(d, new Date(2026, 5, 1))).not.toBe(
      claveDelTrimestre(d, new Date(2027, 1, 1)),
    )
  })
})
