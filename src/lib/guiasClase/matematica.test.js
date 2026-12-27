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

  // Desde el 27-12-2026 el 2.º y el 3.er trimestre también tienen guías.
  it('los del 2.º y 3.º trimestre caen en Matemática', () => {
    for (const tema of OTROS)
      expect(familiaDeTema({ area: MAT, grado: '4°', tema })?.id, tema).toBe('matematica')
  })

  // La primera guía de cada tema, como la elegiría la 1.ª clase de su PDC.
  it.each([
    [OTROS[0], 'ma4-multiplicacion'],
    [OTROS[1], 'ma4-division'],
    [OTROS[2], 'ma4-medidas-longitud'],
    [OTROS[3], 'ma4-romanos'],
    [OTROS[4], 'ma4-medidas-longitud'],
    [OTROS[5], 'ma4-fracciones'],
    [OTROS[6], 'ma4-fracciones'],
    [OTROS[7], 'ma4-decimales'],
    [OTROS[8], 'ma4-decimales'],
    [OTROS[9], 'ma4-pictogramas'],
    [OTROS[10], 'ma4-pictogramas'],
  ])('«%s» → %s', (tema, id) => {
    const [guia] = guiasDelMes({ clases: [{ tema }], area: MAT, grado: '4' })
    expect(guia?.id).toBe(id)
  })

  // Nombra la adición, pero es de decimales: no se lleva la guía de sumas grandes.
  it('«Adición y sustracción de números decimales» no recibe guías de sumas naturales', () => {
    const tema = 'Adición y sustracción de números decimales'
    const ids = guiasDelMes({ clases: clases([tema, tema]), area: MAT, grado: '4' }).map(
      (g) => g.id,
    )
    expect(ids).toEqual(['ma4-decimales', 'ma4-decimales-operaciones'])
  })

  it('el PDC de multiplicación y división: cada semana su guía, en orden', () => {
    const mes = clases([OTROS[0], OTROS[0], OTROS[1], OTROS[1]])
    expect(guiasDelMes({ clases: mes, area: MAT, grado: '4' }).map((g) => g.id)).toEqual([
      'ma4-multiplicacion',
      'ma4-problemas-multiplicacion',
      'ma4-division',
      'ma4-problemas-division',
    ])
  })

  it('un tema de 4° no recibe guía en 5°, y sólo en Matemática', () => {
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
      Function(
        `return (${expr
          .replace(/\d{1,3}(\.\d{3})+/g, (n) => numero(n))
          .replace(/(\d),(\d)/g, '$1.$2')
          .replace(/×/g, '*')
          .replace(/÷/g, '/')})`,
      )()
    const resultados = {
      'ma4-adicion': [37829, 14203, 36040],
      'ma4-sustraccion': [31311, 17535, 5626],
      'ma4-combinadas': [5000, 5400, 7500],
      'ma4-multiplicacion': [28382, 750360, 22360],
      'ma4-division': [247, 394, 165],
    }
    for (const [id, esperados] of Object.entries(resultados)) {
      const tabla = guiaPorId(id).pagina.bloques.find((b) => b.tipo === 'tabla')
      expect(
        tabla.filas.map((f) => valor(f[0])),
        id,
      ).toEqual(esperados)
    }
    // Los decimales, redondeados al centésimo: 4,8 + 1,65 da 6,4499… en coma flotante.
    const tabla = guiaPorId('ma4-decimales-operaciones').pagina.bloques[0]
    expect(tabla.filas.map((f) => Math.round(valor(f[0]) * 100) / 100)).toEqual([
      5.75, 6.45, 6.25, 4.35,
    ])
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

  it('cuadernillo: instrucciones + 4 clases con su reverso + bitácora', async () => {
    const doc = await crearCuadernilloPdf({
      config: { area: MAT },
      curso,
      clases: mes,
      guias,
      mes: 'PDC 1',
    })
    expect(doc.getNumberOfPages()).toBe(1 + 4 * 2 + 1)
  })

  it('guía del maestro: cada clase en su hoja, a lo más dos', async () => {
    const doc = await crearGuiaMaestroPdf({ config: { area: MAT }, curso, clases: mes, guias })
    expect(doc.getNumberOfPages()).toBeGreaterThanOrEqual(4)
    expect(doc.getNumberOfPages()).toBeLessThanOrEqual(8)
  })
})

describe('Matemática 5°: qué guía toma cada tema del catálogo', () => {
  // Planes y Programas 2023 y Ampliación 2026, 5.° de Primaria.
  it.each([
    ['Múltiplos y divisores', 'ma5-multiplos'],
    ['Mínimo común múltiplo y máximo común divisor', 'ma5-multiplos'],
    ['Fracciones', 'ma5-fracciones'],
    ['Clasificación y propiedades del paralelogramo', 'ma5-paralelogramos'],
    ['Paralelogramos', 'ma5-paralelogramos'],
    ['Paralelismo e Intersección', 'ma5-paralelismo'],
    ['Plano cartesiano', 'ma5-plano-cartesiano'],
    ['El plano cartesiano: puntos y figuras', 'ma5-plano-cartesiano'],
    ['Razones y proporciones', 'ma5-razones'],
    ['Reglas de tres simple', 'ma5-regla-de-tres'],
    ['Razones, proporciones y la regla de tres simple', 'ma5-razones'],
    ['Sistema Internacional de Medidas, no convencionales del contexto y NyPIOs', 'ma5-superficie'],
    ['Medidas de superficie y volumen', 'ma5-superficie'],
    ['Potencia', 'ma5-potencia'],
    ['La potencia: potencias de base 10 y 100', 'ma5-potencia'],
    ['Diagrama de tallo y hojas y pictogramas', 'ma5-tallo-hojas'],
  ])('«%s» → %s', (tema, id) => {
    expect(familiaDeTema({ area: MAT, grado: '5°', tema })?.id).toBe('matematica')
    const [guia] = guiasDelMes({ clases: [{ tema }], area: MAT, grado: '5' })
    expect(guia?.id).toBe(id)
  })

  it('el mismo tema varias semanas avanza por sus guías', () => {
    const t = 'Múltiplos y divisores'
    expect(guiasDelMes({ clases: clases([t, t]), area: MAT, grado: '5' }).map((g) => g.id)).toEqual(
      ['ma5-multiplos', 'ma5-mcm-mcd'],
    )
  })

  it('cada guía de 5° trae la clave de su página y es de aula', () => {
    for (const g of GUIAS_MATEMATICA[5]) {
      expect(g.clave?.length, g.id).toBeGreaterThan(0)
      expect(guiaPorId(g.id).lugar, g.id).toBe('aula')
    }
  })
})

describe('Matemática 6°: qué guía toma cada tema del catálogo', () => {
  it.each([
    ['Números enteros', 'ma6-enteros'],
    ['Adición de Z con 1,2 y 3 dígitos', 'ma6-adicion-enteros'],
    ['Adición y sustracción de números enteros', 'ma6-adicion-enteros'],
    ['Ángulos', 'ma6-angulos'],
    ['Construcción de ángulos', 'ma6-construccion-angulos'],
    ['Polígonos', 'ma6-poligonos'],
    // «Triángulos» lleva «ángulos» adentro y no se va a la guía de ángulos.
    ['Triángulos', 'ma6-triangulos'],
    ['Volumen', 'ma6-volumen'],
    ['Área y volumen del cubo y el paralelepípedo', 'ma6-volumen'],
    ['Multiplicación y división de números enteros', 'ma6-producto-enteros'],
    ['Operaciones combinadas', 'ma6-combinadas'],
    ['Razones y proporciones', 'ma6-regla-de-tres'],
    ['Tanto por ciento', 'ma6-porcentaje'],
    ['Regla de tres simple e inversa con interés simple', 'ma6-regla-de-tres'],
    [
      'Sistema Internacional de Medidas, no convencionales del contexto y NyPIOS: Proporcionalidad y medida',
      'ma6-escalas',
    ],
    ['Potenciación', 'ma6-potenciacion'],
    ['Potenciación y radicación: propiedades', 'ma6-potenciacion'],
    ['Radicación', 'ma6-radicacion'],
    ['Estimación de radicales', 'ma6-estimacion-radicales'],
    ['Tablas de frecuencia con datos agrupados', 'ma6-frecuencias'],
    ['Histograma, tallo y hojas y barras dobles', 'ma6-histograma'],
  ])('«%s» → %s', (tema, id) => {
    expect(familiaDeTema({ area: MAT, grado: '6°', tema })?.id).toBe('matematica')
    const [guia] = guiasDelMes({ clases: [{ tema }], area: MAT, grado: '6' })
    expect(guia?.id).toBe(id)
  })

  // Las claves de la ley de los signos y del orden de las operaciones.
  it('las cuentas de las tablas dan lo que dice la clave', () => {
    const valor = (expr) => Function(`return (${expr.replace(/×/g, '*').replace(/÷/g, '/')})`)()
    const filas = (id) => guiaPorId(id).pagina.bloques[0].filas.map((f) => valor(f[0]))
    expect(filas('ma6-producto-enteros')).toEqual([-12, 30, -14, -5, 4, -8])
    expect(filas('ma6-combinadas')).toEqual([17, 32, 17, 18, 3])
    expect(filas('ma6-adicion-enteros')).toEqual([-3, -10, 8, 0])
    expect(filas('ma6-sustraccion-enteros')).toEqual([-4, 4, 10, -10])
  })
})
