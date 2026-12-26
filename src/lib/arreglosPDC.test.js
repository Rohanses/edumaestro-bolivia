import { describe, it, expect } from 'vitest'
import { validarCoherenciaArea } from './coherenciaPDC.js'
import { areaAFormato, periodosDelArea } from './pdcFormato.js'
import {
  arregloDe,
  arreglarTodo,
  agregarValoracion,
  completarCriterios,
  quitarRecursosGenericos,
} from './arreglosPDC.js'

const ctx = { nivel: 'Secundaria', grado: '2°', periodosSemana: 4 }

// Un área de 4 h/semana armada pero con las tres faltas que la revisión marca
// y que se pueden arreglar sin preguntar: sin Valoración metacognitiva, con un
// criterio por dimensión y con «Cuaderno» entre los recursos.
function areaConFaltas() {
  const semana = (titulo, n) => ({
    contenido: { id: `c${n}`, titulo },
    periodos: 4,
    secuencia: {
      practica: {
        texto: `Observamos ${titulo}`,
        recursos: [{ id: `m${n}`, titulo: 'Mapa de Bolivia', tipo: 'material' }],
      },
      teoria: { texto: `Estudiamos ${titulo}`, recursos: [{ id: 'cu', titulo: 'Cuaderno' }] },
      produccion: { texto: 'Elaboramos un esquema', recursos: [] },
      valoracion: { texto: 'Compartimos el trabajo', recursos: [] },
      criterios:
        n === 1
          ? [
              { dimension: 'SER', texto: 'Valora el trabajo en equipo.' },
              { dimension: 'SABER', texto: 'Explica la mita colonial.' },
              { dimension: 'HACER', texto: 'Elabora infografías sobre la mita.' },
            ]
          : [],
    },
  })
  return {
    area: 'Ciencias Sociales',
    periodos: 4,
    objetivo: { texto: 'Analizamos la colonia.' },
    semanas: [
      semana('La mita colonial', 1),
      semana('La guerra entre los conquistadores', 2),
      semana('El virreinato del Perú', 3),
      semana('La Audiencia de Charcas', 4),
    ],
  }
}

const revisar = (a) =>
  validarCoherenciaArea(areaAFormato(a, ctx), { periodosSemana: periodosDelArea(a, ctx) })

describe('arreglos de un toque', () => {
  it('cada falta arreglable trae su arreglo', () => {
    const a = areaConFaltas()
    const obs = revisar(a)
    const codigos = obs.map((o) => o.codigo)
    expect(codigos).toContain('valoracion')
    expect(codigos).toContain('criterios')
    expect(codigos).toContain('recursos-genericos')
    for (const o of obs.filter((x) => x.codigo !== 'sin-recursos')) {
      expect(arregloDe(o, a, { periodosSemana: 4 }), o.mensaje).not.toBeNull()
    }
  })

  it('«Arreglar todo» deja el área sin esas observaciones', () => {
    const a = areaConFaltas()
    const arreglada = arreglarTodo(a, revisar(a), { periodosSemana: 4 })
    expect(revisar(arreglada)).toEqual([])
  })

  it('no toca el área que recibe', () => {
    const a = areaConFaltas()
    const copia = JSON.parse(JSON.stringify(a))
    arreglarTodo(a, revisar(a), { periodosSemana: 4 })
    expect(a).toEqual(copia)
  })

  it('la Valoración va en la última semana y conserva lo que había', () => {
    const v = agregarValoracion(areaConFaltas()).semanas[3].secuencia.valoracion.texto
    expect(v).toMatch(/^Compartimos el trabajo\n/)
    expect(v).toContain('¿Qué aprendí sobre «La Audiencia de Charcas»?')
  })

  it('los criterios nuevos nombran el tema y no repiten', () => {
    const area = areaAFormato(completarCriterios(areaConFaltas(), 4), ctx)
    expect(area.criterios.ser).toHaveLength(2)
    expect(area.criterios.saber).toHaveLength(3)
    expect(area.criterios.hacer).toHaveLength(3)
    // SABER y HACER dicen qué se evalúa: cada uno nombra un tema del PDC.
    for (const t of [...area.criterios.saber.slice(1), ...area.criterios.hacer.slice(1)]) {
      expect(t).toMatch(
        /«(La guerra entre los conquistadores|El virreinato del Perú|La mita colonial|La Audiencia de Charcas)»/,
      )
    }
    // Se reparten entre los temas en vez de amontonarse en el primero.
    expect(new Set(area.criterios.saber).size).toBe(3)
  })

  it('completar dos veces no agrega nada más', () => {
    const una = completarCriterios(areaConFaltas(), 4)
    expect(completarCriterios(una, 4)).toEqual(una)
  })

  it('un área de 2 h/semana se completa sólo hasta 2·2·2', () => {
    const a = { ...areaConFaltas(), periodos: 2 }
    const c = areaAFormato(completarCriterios(a, 2), ctx).criterios
    expect([c.ser.length, c.saber.length, c.hacer.length]).toEqual([2, 2, 2])
  })

  it('quita cuaderno y lápiz pero deja el material de la clase', () => {
    const a = quitarRecursosGenericos(areaConFaltas(), 0)
    expect(areaAFormato(a, ctx).semanas[0].recursos).toBe('Mapa de Bolivia')
    // Las demás semanas quedan como estaban.
    expect(areaAFormato(a, ctx).semanas[1].recursos).toContain('Cuaderno')
  })

  it('lo que necesita una decisión del maestro no se arregla solo', () => {
    const a = areaConFaltas()
    expect(arregloDe({ codigo: 'objetivo' }, a)).toBeNull()
    expect(arregloDe({ codigo: 'sin-recursos', semana: 0 }, a)).toBeNull()
  })

  it('sin plan armado no hay nada que arreglar', () => {
    const a = { area: 'Ciencias Sociales', semanas: [{ contenido: { titulo: 'La mita' } }] }
    expect(arregloDe({ codigo: 'valoracion' }, a)).toBeNull()
    expect(arregloDe({ codigo: 'criterios' }, a)).toBeNull()
  })
})
