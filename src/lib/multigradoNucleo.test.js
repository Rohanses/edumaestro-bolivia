import { describe, it, expect } from 'vitest'
import { sugerirNucleos, evaluarNucleo } from './multigradoNucleo.js'

/**
 * El núcleo común es la decisión que convierte tres planes monogrado en un plan
 * multigrado, y la que más cuesta: de cuatro PDC multigrado reales, TRES tenían
 * un núcleo que no cumplía —uno era un tema de materia y dos eran valores
 * abstractos—. Lo que se prueba aquí es que la app sepa proponerlo desde los
 * contenidos que el maestro ya tiene, y que avise de esos dos errores.
 */

// Los contenidos son los del PDC multigrado OFICIAL lleno (U.E. Jesús de
// Manquiri, 1°-3°), para que la prueba no dependa de un ejemplo inventado.
const AREAS = [
  {
    area: 'Ciencias Naturales',
    temasPorAnio: {
      '1°': [{ titulo: 'Los cinco sentidos: ubicación y función de relación' }],
      '2°': [{ titulo: 'La alimentación saludable y su relación con el sistema inmunológico' }],
      '3°': [{ titulo: 'Pisos ecológicos y biodiversidad en equilibrio con la Madre Tierra' }],
    },
  },
  {
    area: 'Técnica Tecnológica',
    temasPorAnio: {
      '1°': [{ titulo: 'Artefactos y herramientas: utilidad, precaución y uso adecuado' }],
      '2°': [{ titulo: 'Artefactos y herramientas: utilidad, precaución y uso adecuado' }],
      '3°': [{ titulo: 'Tecnologías propias y NyPIOs en las artesanías' }],
    },
  },
]

describe('sugerir el núcleo desde los contenidos del plan', () => {
  it('propone lo que comparten los años, y dice de dónde sale', () => {
    const [primera] = sugerirNucleos(AREAS, ['1°', '2°', '3°'])
    expect(primera.nucleo).toMatch(/herramientas/i)
    // Lo que lo hace común es abarcar años: por eso va primero y se explica.
    expect(primera.anios).toEqual(['1°', '2°', '3°'])
    expect(primera.porque).toContain('1°, 2°, 3°')
    expect(primera.porque).toContain('Técnica Tecnológica')
  })

  it('el que abarca más años va antes que el que aparece en uno solo', () => {
    const s = sugerirNucleos(AREAS, ['1°', '2°', '3°'])
    expect(s.length).toBeGreaterThan(1)
    expect(s[0].anios.length).toBeGreaterThanOrEqual(s[1].anios.length)
  })

  it('los años salen en el orden en que el maestro los eligió', () => {
    const [primera] = sugerirNucleos(AREAS, ['3°', '2°', '1°'])
    expect(primera.anios).toEqual(['3°', '2°', '1°'])
  })

  // Sin temas no hay nada que leer: la ventana enseña los ejemplos generales,
  // que es lo que había antes.
  it('sin temas en el plan no inventa nada', () => {
    expect(sugerirNucleos([], ['1°', '2°'])).toEqual([])
    expect(sugerirNucleos([{ area: 'Matemática', temasPorAnio: {} }], ['1°'])).toEqual([])
  })

  // El producto común es lo que amarra la diferenciación: cada año aporta algo
  // distinto AL MISMO resultado. Si la sugerencia no lo trae, el maestro se
  // queda otra vez con tres trabajos que no se juntan.
  it('cada sugerencia trae su producto común', () => {
    for (const s of sugerirNucleos(AREAS, ['1°', '2°', '3°'])) {
      expect(s.producto.length).toBeGreaterThan(10)
    }
  })

  it('nunca propone más de tres', () => {
    expect(sugerirNucleos(AREAS, ['1°', '2°', '3°']).length).toBeLessThanOrEqual(3)
  })
})

describe('revisar el núcleo escrito', () => {
  // Los dos errores que se vieron en los PDC reales.
  it('avisa cuando es un tema de materia', () => {
    const a = evaluarNucleo('La multiplicación de dos cifras')
    expect(a.some((x) => /tema de materia/.test(x.mensaje))).toBe(true)
  })

  it('avisa cuando es un valor abstracto', () => {
    const a = evaluarNucleo('La responsabilidad')
    expect(a.some((x) => /valor/.test(x.mensaje))).toBe(true)
  })

  it('avisa cuando queda demasiado corto', () => {
    expect(evaluarNucleo('El agua').some((x) => /corto/.test(x.mensaje))).toBe(true)
  })

  it('avisa cuando no lleva acciones que repartir por año', () => {
    const a = evaluarNucleo('El agua de la comunidad')
    expect(a.some((x) => /acciones/.test(x.mensaje))).toBe(true)
  })

  // Un núcleo bien puesto no puede recibir reparos: si los diera, el maestro
  // aprendería a ignorar los avisos.
  it('un buen núcleo pasa sin observaciones', () => {
    expect(evaluarNucleo('El agua que usamos: conocerla, medirla y cuidarla')).toEqual([])
    expect(evaluarNucleo('El huerto escolar: lo sembramos, lo medimos y lo cuidamos')).toEqual([])
    expect(evaluarNucleo('La feria de la comunidad: qué vendemos, a cuánto y para quién')).toEqual([])
  })

  it('el campo vacío no es asunto suyo: de eso avisa la validación', () => {
    expect(evaluarNucleo('')).toEqual([])
    expect(evaluarNucleo('   ')).toEqual([])
  })

  // Los avisos llevan el campo, como los errores: el mensaje sin el campo
  // obliga al maestro a buscar dónde escribir.
  it('los avisos señalan el campo del núcleo', () => {
    for (const a of evaluarNucleo('La solidaridad')) {
      expect(a.tipo).toBe('aviso')
      expect(a.campo).toBe('mg-nucleo')
    }
  })
})

describe('el núcleo copiado de un tema del plan', () => {
  it('avisa cuando el núcleo es uno de los temas, aunque no suene a materia', () => {
    const avisos = evaluarNucleo('Los pisos ecológicos de mi región', [
      'Los pisos ecológicos de mi región',
      'Seres vivos',
    ])
    expect(avisos.some((a) => /es uno de los temas del plan/.test(a.mensaje))).toBe(true)
  })

  it('no avisa por eso si el núcleo es una experiencia de la comunidad', () => {
    const avisos = evaluarNucleo('El agua que usamos: conocerla, medirla y cuidarla', [
      'El agua',
      'Seres vivos',
    ])
    expect(avisos.some((a) => /es uno de los temas del plan/.test(a.mensaje))).toBe(false)
  })
})
