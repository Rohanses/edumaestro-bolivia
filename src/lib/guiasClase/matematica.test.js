import { describe, expect, it } from 'vitest'
import { familiaDeTema, guiaPorId, guiasDelMes, productosDeGuia } from './index.js'
import { GUIAS_MATEMATICA } from './matematica.js'
import { MOLDES, repartoDe } from './moldes.js'
import { momentoDelTramo } from './enCancha.js'
import { deportesDelGrado } from '../armarTrimestre.js'
import { crearCuadernilloPdf, crearGuiaMaestroPdf } from '../cuadernilloPdf.js'

const MAT = 'Matemática'
const clases = (temas) =>
  temas.map((tema, i) => ({ numero: i + 1, fecha: `2026-03-0${i + 2}`, tema }))

/** Los títulos REALES del catálogo de Matemática 4° (oficiales y Ampliación 2026). */
const T1 = [
  'Números naturales de 4 y 5 dígitos',
  'Adición de números naturales con 4 y 5 dígitos',
  'Sustracción de números naturales con 4 y 5 dígitos',
  'Figuras planas y cuerpos geométricos',
  'Polígonos: triángulos, cuadriláteros y paralelogramos',
  'Prismas, pirámides y cuerpos redondos',
]
const OTROS = [
  'Multiplicación de números naturales con 3 y 4 dígitos en el multiplicador',
  'División de números naturales con 3 dígitos en el divisor',
  'Sistema Internacional de Medidas, no convencionales del contexto y NyPIOs: Unidades de medidas, equivalencias',
  'Números romanos hasta el mil',
  'Equivalencias y conversiones de medidas',
  'Fracciones',
  'Fracciones equivalentes y operaciones homogéneas',
  'Los Números decimales',
  'Adición y sustracción de números decimales',
  'Pictogramas y gráfico de líneas de barras simples',
  'El gráfico circular y el gráfico de líneas',
]

describe('Matemática 4°: qué clase tiene guía', () => {
  it('cada tema del 1.er trimestre cae en Matemática', () => {
    for (const tema of T1)
      expect(familiaDeTema({ area: MAT, grado: '4°', tema })?.id, tema).toBe('matematica')
  })

  // Un PDC del 2.º o 3.º trimestre no recibe guías de sumas por nombrar «números naturales».
  it('los del 2.º y 3.º trimestre se quedan sin guía', () => {
    for (const tema of OTROS)
      expect(familiaDeTema({ area: MAT, grado: '4°', tema }), tema).toBeNull()
  })

  it('sólo 4°, y sólo en Matemática', () => {
    expect(familiaDeTema({ area: MAT, grado: '5°', tema: T1[0] })).toBeNull()
    expect(
      familiaDeTema({ area: 'Educación Física y Deportes', grado: '4', tema: T1[1] }),
    ).toBeNull()
  })

  it('el PDC 1 en su orden: cada semana su guía, ninguna repetida', () => {
    const mes = clases(T1.slice(0, 4))
    expect(guiasDelMes({ clases: mes, area: MAT, grado: '4°' }).map((g) => g.id)).toEqual([
      'ma4-valor-posicional',
      'ma4-adicion',
      'ma4-sustraccion',
      'ma4-poligonos',
    ])
  })

  it('el mismo tema dos semanas avanza a la guía siguiente', () => {
    const mes = clases([T1[0], T1[0], T1[1], T1[1]])
    expect(guiasDelMes({ clases: mes, area: MAT, grado: '4' }).map((g) => g.id)).toEqual([
      'ma4-valor-posicional',
      'ma4-recta',
      'ma4-adicion',
      'ma4-problemas-suma',
    ])
  })

  it('«Armar mi trimestre» no la ofrece como deporte', () => {
    expect(deportesDelGrado({ area: MAT, grado: '4°' })).toEqual([])
  })
})

describe('Matemática 4°: la clase es de aula', () => {
  it('el molde dura 80 minutos y no sale a la cancha', () => {
    expect(MOLDES.matematica.reduce((t, x) => t + x.min, 0)).toBe(80)
    expect(repartoDe(MOLDES.matematica).cancha).toBe(0)
  })

  it('cada tramo con contenido cae en un momento del PDC', () => {
    for (const tramo of MOLDES.matematica.filter((t) => t.campo))
      expect(momentoDelTramo(tramo), tramo.parte).not.toBe('')
    expect(momentoDelTramo({ parte: 'Explicación con material concreto' })).toBe('Teoría')
  })

  it('lo que se califica se hace en el aula', () => {
    const guia = guiaPorId('ma4-adicion')
    expect(guia.lugar).toBe('aula')
    const donde = productosDeGuia(guia).map((p) => p.donde)
    expect(donde).toEqual(['aula', 'aula', 'cuadernillo', 'aula'])
  })

  it('cada guía trae la clave de su página', () => {
    for (const g of GUIAS_MATEMATICA[4]) expect(g.clave?.length, g.id).toBeGreaterThan(0)
  })

  // La clave la usa el maestro para corregir: si una cuenta está mal, corrige mal.
  it('las cuentas de las tablas dan lo que dice la clave', () => {
    const numero = (s) => Number(s.replace(/\./g, ''))
    const valor = (expr) =>
      Function(`return (${expr.replace(/\d{1,3}(\.\d{3})+/g, (n) => numero(n))})`)()
    const resultados = {
      'ma4-adicion': [37829, 14203, 36040],
      'ma4-sustraccion': [31311, 17535, 5626],
      'ma4-combinadas': [5000, 5400, 7500],
    }
    for (const [id, esperados] of Object.entries(resultados)) {
      const tabla = guiaPorId(id).pagina.bloques.find((b) => b.tipo === 'tabla')
      expect(
        tabla.filas.map((f) => valor(f[0])),
        id,
      ).toEqual(esperados)
    }
  })
})

describe('Matemática 4°: los PDF', () => {
  const curso = {
    id: 'c1',
    label: '4° A',
    grade: '4',
    students: [
      { name: 'ANA QUISPE', rude: '1' },
      { name: 'LUIS MAMANI', rude: '2' },
    ],
  }
  const mes = clases(T1.slice(0, 4))
  const guias = guiasDelMes({ clases: mes, area: MAT, grado: '4' })

  it('cuadernillo: instrucciones + portadas + 4 clases con su reverso + bitácora', async () => {
    const doc = await crearCuadernilloPdf({
      config: { area: MAT },
      curso,
      clases: mes,
      guias,
      mes: 'PDC 1',
    })
    expect(doc.getNumberOfPages()).toBe(1 + 2 + 4 * 2 + 1)
  })

  it('guía del maestro: cada clase en su hoja, a lo más dos', async () => {
    const doc = await crearGuiaMaestroPdf({ config: { area: MAT }, curso, clases: mes, guias })
    expect(doc.getNumberOfPages()).toBeGreaterThanOrEqual(4)
    expect(doc.getNumberOfPages()).toBeLessThanOrEqual(8)
  })
})
