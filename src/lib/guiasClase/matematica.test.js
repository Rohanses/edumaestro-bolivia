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

describe('Matemática 1° a 3°: qué guía toma cada tema del catálogo', () => {
  it.each([
    ['1', 'Nociones fundamentales de la matemática', 'ma1-nociones'],
    ['1', 'Nociones de cantidad, espacio y tiempo', 'ma1-nociones'],
    ['1', 'Números naturales', 'ma1-numeros-20'],
    ['1', 'Adición de números naturales de un dígito', 'ma1-suma-un-digito'],
    ['1', 'Sustracción de números naturales de un dígito', 'ma1-resta-un-digito'],
    ['1', 'Figuras geométricas en el entorno', 'ma1-figuras'],
    ['1', 'Líneas y curvas', 'ma1-lineas'],
    ['1', 'Figuras', 'ma1-figuras'],
    ['1', 'Números ordinales', 'ma1-ordinales'],
    ['1', 'Ampliando los números naturales hasta el 50', 'ma1-numeros-50'],
    ['1', 'Adición de números naturales de dos dígitos hasta el 50', 'ma1-suma-50'],
    ['1', 'Sustracción de números naturales de dos dígitos hasta el 50', 'ma1-resta-50'],
    ['1', 'Medidas básicas: metro, kilo, litro y la hora', 'ma1-medidas'],
    ['1', 'Ampliando los números naturales hasta el 100', 'ma1-numeros-100'],
    ['1', 'Adición de números naturales de dos dígitos hasta el 100', 'ma1-suma-100'],
    ['1', 'Sustracción de números naturales de dos dígitos hasta el 100', 'ma1-resta-100'],
    ['1', 'Operaciones combinadas', 'ma1-combinadas'],
    ['1', 'Nociones de estadística', 'ma1-estadistica'],
    ['1', 'Los números romanos del I al X', 'ma1-romanos'],
    ['1', 'Tablas de conteo y gráficos de barras', 'ma1-estadistica'],
    ['2', 'Números naturales', 'ma2-numeros-1000'],
    ['2', 'Adición de números naturales de tres dígitos', 'ma2-suma'],
    ['2', 'Rectas paralelas y perpendiculares', 'ma2-rectas'],
    ['2', 'Figuras y cuerpos geométricas', 'ma2-figuras-cuerpos'],
    ['2', 'Simetría', 'ma2-simetria'],
    ['2', 'Patrones y secuencias numéricas', 'ma2-patrones'],
    ['2', 'Sustracción de números naturales de tres dígitos', 'ma2-resta'],
    ['2', 'Noción de fracciones: medios, tercios y cuartos', 'ma2-fracciones'],
    ['2', 'Submúltiplos: centímetro, mililitro y el minuto', 'ma2-medidas'],
    ['2', 'Números ordinales', 'ma2-ordinales'],
    ['2', 'Multiplicación de números naturales', 'ma2-multiplicacion'],
    ['2', 'División de números naturales', 'ma2-division'],
    ['2', 'Registro de datos', 'ma2-datos'],
    ['2', 'Gráficos de barras y pictogramas', 'ma2-datos'],
    ['3', 'Números naturales', 'ma3-numeros-10000'],
    ['3', 'Adición y sustracción de números naturales', 'ma3-suma-resta'],
    ['3', 'Secuencia y patrones', 'ma3-patrones'],
    ['3', 'Ángulo', 'ma3-angulos'],
    ['3', 'Clasificación de los ángulos', 'ma3-clasificacion-angulos'],
    ['3', 'Círculo y circunferencia', 'ma3-circulo'],
    ['3', 'Perímetro y áreas', 'ma3-perimetro'],
    ['3', 'Multiplicación de números naturales', 'ma3-multiplicacion'],
    ['3', 'División de números naturales de 2 y 3 dígitos', 'ma3-division'],
    ['3', 'Operaciones combinadas de las cuatro operaciones', 'ma3-combinadas'],
    ['3', 'Múltiplos y submúltiplos del metro, litro y gramo', 'ma3-medidas'],
    ['3', 'Fracciones', 'ma3-fracciones'],
    ['3', 'Tablas de doble entrada y gráficos de líneas', 'ma3-graficos'],
  ])('%s°: «%s» → %s', (grado, tema, id) => {
    expect(familiaDeTema({ area: MAT, grado, tema })?.id).toBe('matematica')
    const [guia] = guiasDelMes({ clases: [{ tema }], area: MAT, grado })
    expect(guia?.id).toBe(id)
  })

  it('«Perímetro y áreas» dos semanas: perímetro y después área', () => {
    const t = 'Perímetro y áreas'
    expect(guiasDelMes({ clases: clases([t, t]), area: MAT, grado: '3' }).map((g) => g.id)).toEqual(
      ['ma3-perimetro', 'ma3-area'],
    )
  })

  it('las cuentas de las tablas dan lo que dice la clave', () => {
    const valor = (expr) =>
      Function(
        `return (${expr
          .replace(/\d{1,3}(\.\d{3})+/g, (n) => n.replace(/\./g, ''))
          .replace(/×/g, '*')
          .replace(/÷/g, '/')})`,
      )()
    const filas = (id) => guiaPorId(id).pagina.bloques[0].filas.map((f) => valor(f[0]))
    expect(filas('ma1-suma-un-digito')).toEqual([7, 7, 9, 8])
    expect(filas('ma1-resta-un-digito')).toEqual([5, 4, 4, 0])
    expect(filas('ma1-suma-100')).toEqual([76, 63, 73])
    expect(filas('ma1-resta-100')).toEqual([53, 25, 25])
    expect(filas('ma2-suma')).toEqual([563, 683, 533])
    expect(filas('ma2-resta')).toEqual([265, 332, 245])
    expect(filas('ma2-division')).toEqual([4, 5, 4])
    expect(filas('ma3-suma-resta')).toEqual([3923, 7003, 875, 3744])
    expect(filas('ma3-multiplicacion')).toEqual([144, 540, 624])
    expect(filas('ma3-combinadas')).toEqual([17, 18, 17])
  })
})

// Los títulos que completan los 12 temas por trimestre, de 1.° a 6.° de
// Primaria (27-12-2026): ninguno queda sin guía.
const COMPLETAR_12 = [
  ['1', 'Sustracción de números naturales de un dígito', 'ma1-resta-un-digito'],
  ['1', 'Clasificación y seriación de objetos', 'ma1-clasificacion'],
  ['1', 'Nociones de espacio: dentro-fuera, cerca-lejos, encima-debajo', 'ma1-nociones'],
  ['1', 'Líneas rectas y curvas en mi entorno', 'ma1-lineas'],
  ['1', 'Figuras geométricas: círculo, cuadrado, triángulo y rectángulo', 'ma1-figuras'],
  ['1', 'Correspondencia uno a uno y conteo de colecciones', 'ma1-estadistica'],
  ['1', 'Patrones y secuencias con objetos del entorno', 'ma1-patrones'],
  ['1', 'Adición de números naturales de dos dígitos hasta el 50', 'ma1-suma-50'],
  ['1', 'Sustracción de números naturales de dos dígitos hasta el 50', 'ma1-resta-50'],
  ['1', 'La decena y la unidad: valor posicional', 'ma1-numeros-50'],
  ['1', 'Medidas de longitud: el metro y las medidas del cuerpo', 'ma1-medidas'],
  ['1', 'Medidas de peso y capacidad en la vida diaria', 'ma1-medidas'],
  ['1', 'El reloj y la hora en punto', 'ma1-medidas'],
  ['1', 'Problemas sencillos de suma y resta', 'ma1-combinadas'],
  ['1', 'Adición de números de dos dígitos hasta el 100', 'ma1-suma-100'],
  ['1', 'Sustracción de números de dos dígitos hasta el 100', 'ma1-resta-100'],
  ['1', 'Operaciones combinadas de suma y resta', 'ma1-combinadas'],
  ['1', 'Contamos de 10 en 10 hasta el 100', 'ma1-numeros-100'],
  ['1', 'Problemas con dinero en situaciones cotidianas', 'ma1-dinero'],
  ['1', 'Comparación y orden de cantidades hasta 100', 'ma1-numeros-100'],
  ['1', 'Pictogramas: leemos y construimos información', 'ma1-estadistica'],
  ['2', 'Números naturales del 101 al 1.000', 'ma2-numeros-1000'],
  ['2', 'La recta numérica', 'ma2-numeros-1000'],
  ['2', 'Antecesor, sucesor y comparación de números', 'ma2-numeros-1000'],
  ['2', 'Valor posicional: unidades, decenas y centenas', 'ma2-numeros-1000'],
  ['2', 'Números pares e impares', 'ma2-pares'],
  ['2', 'Adición de números naturales de tres dígitos', 'ma2-suma'],
  ['2', 'Propiedades de la adición', 'ma2-suma'],
  ['2', 'Sustracción de números naturales de tres dígitos', 'ma2-resta'],
  ['2', 'Propiedades de la sustracción', 'ma2-resta'],
  ['2', 'Los términos de la fracción', 'ma2-fracciones'],
  ['2', 'Medidas de longitud: decímetro, centímetro y milímetro', 'ma2-medidas'],
  ['2', 'Medidas de masa: gramo y sus submúltiplos', 'ma2-medidas'],
  ['2', 'Medidas de capacidad: litro y sus submúltiplos', 'ma2-medidas'],
  ['2', 'El sistema monetario boliviano', 'ma2-dinero'],
  ['2', 'Los números ordinales hasta el vigésimo', 'ma2-ordinales'],
  ['2', 'La multiplicación: términos y tablas del 3, 4 y 6', 'ma2-multiplicacion'],
  ['2', 'Problemas de multiplicación en la feria', 'ma2-multiplicacion'],
  ['2', 'La división: términos y reparto equitativo', 'ma2-division'],
  ['2', 'Números romanos del I al L', 'ma2-romanos'],
  ['2', 'Tablas de frecuencia y análisis de datos', 'ma2-datos'],
  ['2', 'Interpretación de gráficos con porcentajes sencillos', 'ma2-datos'],
  ['3', 'Números naturales de cinco dígitos', 'ma3-numeros-10000'],
  ['3', 'Comparación y orden de números de cinco dígitos', 'ma3-numeros-10000'],
  ['3', 'Secuencias numéricas ascendentes y descendentes', 'ma3-patrones'],
  ['3', 'Problemas de adición y sustracción con números grandes', 'ma3-suma-resta'],
  ['3', 'El perímetro de las figuras planas', 'ma3-perimetro'],
  ['3', 'El área de las figuras planas', 'ma3-area'],
  ['3', 'La circunferencia y sus elementos', 'ma3-circulo'],
  ['3', 'Multiplicación por dos cifras', 'ma3-multiplicacion'],
  ['3', 'Las propiedades de la multiplicación', 'ma3-multiplicacion'],
  ['3', 'División de números de dos dígitos', 'ma3-division'],
  ['3', 'División de números de tres dígitos', 'ma3-division'],
  ['3', 'Problemas con las cuatro operaciones', 'ma3-combinadas'],
  ['3', 'Medidas no convencionales del contexto y de los pueblos originarios', 'ma3-medidas'],
  ['3', 'Equivalencias entre unidades de medida', 'ma3-medidas'],
  ['3', 'Las fracciones: comparación y equivalencia', 'ma3-fracciones'],
  ['3', 'La fracción como parte de un conjunto', 'ma3-fracciones'],
  ['3', 'Los cuerpos geométricos y sus elementos', 'ma3-cuerpos'],
  ['3', 'Perímetro y área en la vida cotidiana', 'ma3-perimetro'],
  ['3', 'Estadística: encuestas y tablas de frecuencia', 'ma3-graficos'],
  ['3', 'Gráficos de barras y su interpretación', 'ma3-graficos'],
  ['3', 'Problemas con dinero y presupuesto familiar', 'ma3-dinero'],
  ['4', 'Números naturales de 5 dígitos: antecesor y sucesor', 'ma4-valor-posicional'],
  ['4', 'Valor posicional: centena de mil y unidad de millón', 'ma4-valor-posicional'],
  ['4', 'Comparación y ordenamiento de números de 5 dígitos', 'ma4-valor-posicional'],
  ['4', 'Propiedades de la adición: conmutativa, asociativa y elemento neutro', 'ma4-adicion'],
  ['4', 'Operaciones combinadas de adición y sustracción', 'ma4-combinadas'],
  ['4', 'Problemas simples y complejos de adición y sustracción', 'ma4-adicion'],
  ['4', 'Triángulos: clasificación según sus lados y ángulos', 'ma4-poligonos'],
  ['4', 'Multiplicación con 3 y 4 dígitos en el multiplicador', 'ma4-multiplicacion'],
  ['4', 'Propiedades de la multiplicación', 'ma4-multiplicacion'],
  ['4', 'División con 3 dígitos en el divisor', 'ma4-division'],
  ['4', 'División con cero en el cociente', 'ma4-division'],
  ['4', 'Medidas no convencionales de nuestro contexto', 'ma4-medidas-longitud'],
  ['4', 'Medidas de masa y peso de los NyPIOs', 'ma4-medidas-longitud'],
  ['4', 'Equivalencias y conversiones de las medidas de tiempo', 'ma4-medidas-longitud'],
  ['4', 'Amplificación y reducción de fracciones', 'ma4-fracciones'],
  ['4', 'Multiplicación y división de fracciones homogéneas', 'ma4-fracciones'],
  ['4', 'Problemas con fracciones homogéneas', 'ma4-fracciones'],
  ['4', 'Los números decimales en la recta numérica', 'ma4-decimales'],
  ['4', 'Fracciones decimales y su escritura', 'ma4-fracciones'],
  ['4', 'Adición y sustracción de números decimales', 'ma4-decimales'],
  ['4', 'Líneas y puntos: rectas, semirrectas y segmentos', 'ma4-lineas'],
  ['5', 'Múltiplos y divisores de un número', 'ma5-multiplos'],
  ['5', 'Criterios de divisibilidad', 'ma5-divisibilidad'],
  ['5', 'Números primos y compuestos', 'ma5-primos'],
  ['5', 'Mínimo común múltiplo (mcm)', 'ma5-multiplos'],
  ['5', 'Máximo común divisor (MCD)', 'ma5-multiplos'],
  ['5', 'Adición y sustracción de fracciones heterogéneas', 'ma5-fracciones'],
  ['5', 'Fracciones equivalentes: amplificación y simplificación', 'ma5-fracciones'],
  ['5', 'Multiplicación y división de fracciones', 'ma5-fracciones'],
  ['5', 'Problemas con fracciones simples y complejos', 'ma5-fracciones'],
  ['5', 'Clasificación y propiedades del paralelogramo', 'ma5-paralelogramos'],
  ['5', 'Paralelismo y perpendicularidad', 'ma5-paralelismo'],
  ['5', 'La regla de tres simple', 'ma5-regla-de-tres'],
  ['5', 'Razones, proporciones y porcentaje', 'ma5-razones'],
  ['5', 'Medidas de superficie y de volumen', 'ma5-superficie'],
  ['5', 'La potencia y sus elementos', 'ma5-potencia'],
  ['5', 'Potencias de base 10 y 100', 'ma5-potencia'],
  ['5', 'Los pictogramas', 'ma5-tallo-hojas'],
  ['5', 'Los gráficos de barras simples', 'ma5-tallo-hojas'],
  ['5', 'Medidas de tendencia: la moda y el promedio', 'ma5-moda-promedio'],
  ['5', 'La probabilidad: seguro, posible e imposible', 'ma5-probabilidad'],
  ['5', 'Perímetro y área de figuras planas', 'ma5-superficie'],
  ['6', 'Los números enteros y la recta numérica', 'ma6-enteros'],
  ['6', 'La suma y la resta de números enteros', 'ma6-enteros'],
  ['6', 'Los ángulos y su clasificación', 'ma6-angulos'],
  ['6', 'La construcción y medición de ángulos', 'ma6-construccion-angulos'],
  ['6', 'Los polígonos y su clasificación', 'ma6-poligonos'],
  ['6', 'Los triángulos y sus aplicaciones', 'ma6-triangulos'],
  ['6', 'El perímetro y el área de figuras planas', 'ma6-perimetro-area'],
  ['6', 'El volumen de los cuerpos geométricos', 'ma6-volumen'],
  ['6', 'El producto y el cociente de números enteros', 'ma6-enteros'],
  ['6', 'Operaciones combinadas con números enteros', 'ma6-enteros'],
  ['6', 'Razones y proporciones', 'ma6-regla-de-tres'],
  ['6', 'La regla de tres directa e inversa', 'ma6-regla-de-tres'],
  ['6', 'El tanto por ciento y el porcentaje', 'ma6-porcentaje'],
  ['6', 'Medidas no convencionales del contexto y de los NyPIOs', 'ma6-escalas'],
  ['6', 'La potenciación y sus propiedades', 'ma6-potenciacion'],
  ['6', 'El cálculo de la raíz cuadrada', 'ma6-radicacion'],
  ['6', 'La circunferencia y el círculo', 'ma6-circulo'],
  ['6', 'La simetría y las transformaciones en el plano', 'ma6-simetria'],
  ['6', 'Las tablas de frecuencia con datos agrupados', 'ma6-frecuencias'],
  ['6', 'El histograma y el gráfico de barras dobles', 'ma6-histograma'],
  ['6', 'La media, la mediana y la moda', 'ma6-media'],
]

describe('Matemática: los temas que completan los 12 por trimestre', () => {
  it.each(COMPLETAR_12)('%s°: %s → %s', (grado, tema, id) => {
    expect(guiasDelMes({ clases: [{ tema }], area: 'Matemática', grado })[0]?.id).toBe(id)
  })

  it('las guías nuevas no usan símbolos que el PDF no imprime', () => {
    for (const g of Object.values(GUIAS_MATEMATICA).flat())
      expect(JSON.stringify(g), g.id).not.toMatch(/[π√−]/)
  })
})
