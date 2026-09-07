import { Buffer } from 'node:buffer'
import { describe, it, expect } from 'vitest'
import {
  dinamicasDeTema,
  dinamicasDePDC,
  asuntoDeTema,
  enLetras,
  TIPOS,
} from './dinamicasPrimaria.js'
import { construirDinamicas, nombreDinamicas } from './dinamicasPrimariaPDF.js'

/**
 * Las hojas de trabajo de Primaria.
 *
 * Lo que estos tests defienden es lo que se le pidió al motor: que la hoja sea
 * RESOLUBLE por un niño y CORREGIBLE por el maestro. Una dinámica de unir con
 * las dos columnas en el mismo orden, una fila de «marca el intruso» sin
 * intruso o una clave de coloreado que no cubre todas las celdas son hojas que
 * se imprimen, se reparten y no se pueden hacer.
 *
 * Y se mira el PDF de verdad —bytes y contenido—, no que la función «no lance»:
 * ésa fue la lección de la descarga de CEA.
 */

// Un barrido por áreas y asuntos: si un generador olvida un tipo o devuelve
// datos incoherentes, sale aquí y no en el aula.
const TEMAS = [
  ['Matemática', 'Multiplicación de números de dos cifras'],
  ['Matemática', 'La división exacta'],
  ['Matemática', 'Adición de números naturales'],
  ['Matemática', 'Sustracción con reagrupación'],
  ['Matemática', 'Fracciones propias e impropias'],
  ['Matemática', 'Figuras geométricas planas'],
  ['Matemática', 'Medidas de longitud'],
  ['Matemática', 'Los números hasta el 20'],
  ['Comunicación y Lenguajes', 'Las vocales y sus sonidos'],
  ['Comunicación y Lenguajes', 'El sustantivo y el adjetivo'],
  ['Comunicación y Lenguajes', 'El cuento y sus partes'],
  ['Ciencias Naturales', 'Los seres vivos de mi comunidad'],
  ['Ciencias Naturales', 'Los órganos de los sentidos'],
  ['Ciencias Naturales', 'El ciclo del agua'],
  ['Ciencias Sociales', 'Los oficios de mi comunidad'],
  ['Ciencias Sociales', 'Los departamentos de Bolivia'],
  ['Ciencias Sociales', 'La independencia de Bolivia'],
  // Artes Plásticas y Técnica eran las dos áreas que seguían dando la MISMA
  // lista fija para sus 246 temas. Éstos salen del catálogo tal cual está.
  ['Artes Plásticas y Visuales', 'Los colores primarios'],
  ['Artes Plásticas y Visuales', 'El círculo cromático y las sensaciones del color'],
  ['Artes Plásticas y Visuales', 'Técnicas de sombreado: liso, achurado, puntillismo'],
  ['Artes Plásticas y Visuales', 'Manejo de los instrumentos del dibujo artístico'],
  ['Artes Plásticas y Visuales', 'Escultura y modelado de flora y fauna'],
  ['Artes Plásticas y Visuales', 'Pintura de témpera sobre venesta, temática bodegón'],
  ['Artes Plásticas y Visuales', 'Composiciones artísticas a través del collage'],
  ['Artes Plásticas y Visuales', 'Diseños ancestrales: pictogramas y petroglifos'],
  ['Artes Plásticas y Visuales', 'Dibujo infantil bidimensional: animales, vegetación y personas'],
  ['Educación Musical', 'El pentagrama y la clave de sol'],
  ['Educación Musical', 'Ejecución de la quena'],
  ['Técnica Tecnológica', 'Partes elementales de la computadora y sus funciones'],
  ['Técnica Tecnológica', 'El procesador de textos Word'],
  ['Técnica Tecnológica', 'Navegadores de internet y sus beneficios'],
  ['Técnica Tecnológica', 'Seguridad informática: antivirus y cortafuegos'],
  ['Técnica Tecnológica', 'Construyo un robot móvil con energía'],
  ['Técnica Tecnológica', 'Juguetes y origami del contexto'],
  ['Técnica Tecnológica', 'Conservación y transformación de alimentos'],
  ['Técnica Tecnológica', 'Tecnologías de los pueblos en las artesanías'],
  ['Educación Física y Deportes', 'El calentamiento y el juego'],
  ['Educación Física y Deportes', 'Mini básquet: dribling en movimiento'],
  ['Educación Física y Deportes', 'Tenis de mesa: golpe de revés'],
  ['Educación Física y Deportes', 'Mini fútbol: pase, recepción y conducción'],
  ['Educación Física y Deportes', 'Iniciación al voleo de dedos'],
  ['Educación Física y Deportes', 'Mini atletismo: arrancada y carreras'],
  ['Educación Física y Deportes', 'Juego tradicional: el wichi wichi'],
  ['Educación Física y Deportes', 'Higiene y salud tras el ejercicio'],
  ['Técnica Tecnológica', 'Las herramientas y su uso'],
  ['Valores, Espiritualidad y Religiones', 'La convivencia en el aula'],
]

const todas = (grado = '3.ro') =>
  TEMAS.flatMap(([area, tema]) =>
    dinamicasDeTema(tema, { area, nivel: 'Primaria', grado }).map((d) => ({ area, tema, d })),
  )

describe('el asunto que trata el tema', () => {
  it('reconoce de qué va el tema dentro de su área', () => {
    expect(asuntoDeTema('Matemática', 'Multiplicación de dos cifras').asunto).toBe('multiplicacion')
    expect(asuntoDeTema('Matemática', 'Fracciones equivalentes').asunto).toBe('fraccion')
    expect(asuntoDeTema('Comunicación y Lenguajes', 'Las sílabas').asunto).toBe('letras')
    expect(asuntoDeTema('Ciencias Sociales', 'La Guerra del Chaco').asunto).toBe('historia')
  })

  // El mismo tropiezo que ya cazó el test de las actividades: «Educación Física»
  // contiene «física», que es patrón de Matemática.
  it('no manda Educación Física a Matemática', () => {
    const { familia } = asuntoDeTema('Educación Física y Deportes', 'El futsal')
    expect(familia).toBe('fisica')
  })

  // Educación Física es de gesto técnico: el DEPORTE del título manda, porque
  // dos de cada tres temas del área nombran uno.
  it('reconoce el deporte del que habla el tema', () => {
    expect(asuntoDeTema('Educación Física y Deportes', 'Mini básquet: dribling').asunto).toBe('deporte')
    expect(asuntoDeTema('Educación Física y Deportes', 'Juego tradicional: el trompo').asunto).toBe('juegos')
    expect(asuntoDeTema('Educación Física y Deportes', 'Higiene tras el ejercicio').asunto).toBe('salud')
  })

  // Era el fallo más visible: «El voleibol» y «La gimnasia rítmica» producían
  // las cinco consignas idénticas y los mismos ítems.
  it('dos temas distintos de Educación Física ya no dan la misma hoja', () => {
    const area = 'Educación Física y Deportes'
    const a = dinamicasDeTema('Iniciación al voleo de dedos', { area, grado: '5.to' })
    const b = dinamicasDeTema('Mini básquet: dribling en movimiento', { area, grado: '5.to' })
    expect(a.map((x) => x.consigna)).not.toEqual(b.map((x) => x.consigna))
    // Y los ítems son del deporte del tema, no de una lista común.
    const unir = (d) => d.find((x) => x.tipo === 'unir')
    expect(JSON.stringify(unir(a).pares)).toContain('voleo')
    expect(JSON.stringify(unir(b).pares)).toContain('bote')
  })

  /**
   * Artes Plásticas y Técnica Tecnológica daban la misma hoja para sus 246
   * temas: la lista fija de su familia. El maestro de 3° veía las mismas cinco
   * consignas en «El collage» y en «Los ángulos con el transportador».
   */
  it('Artes Plásticas reconoce de qué va cada tema', () => {
    const a = 'Artes Plásticas y Visuales'
    expect(asuntoDeTema(a, 'El círculo cromático y las sensaciones del color').asunto).toBe('color')
    expect(asuntoDeTema(a, 'Técnicas de sombreado: liso, achurado').asunto).toBe('luzsombra')
    expect(asuntoDeTema(a, 'Escultura y modelado de flora y fauna').asunto).toBe('modelado')
    expect(asuntoDeTema(a, 'Composiciones artísticas a través del collage').asunto).toBe('manualidades')
    expect(asuntoDeTema(a, 'Diseños ancestrales: pictogramas y petroglifos').asunto).toBe('culturas')
    expect(asuntoDeTema(a, 'Pintura de bodegón').asunto).toBe('pintura')
  })

  // «Instrumento» significa la quena en Música y el compás en Plástica: sin el
  // dibujo técnico por delante, «Manejo de los instrumentos del dibujo
  // artístico» salía preguntando cómo se sopla una zampoña.
  it('los instrumentos del dibujo no acaban siendo una quena', () => {
    const a = 'Artes Plásticas y Visuales'
    expect(asuntoDeTema(a, 'Manejo de los instrumentos del dibujo artístico').asunto).toBe('geometrico')
    expect(asuntoDeTema(a, 'Diseños decorativos con instrumentos geométricos').asunto).toBe('geometrico')
    expect(asuntoDeTema(a, 'Los ángulos con el transportador').asunto).toBe('geometrico')
    // Y Música sigue yendo a lo suyo.
    expect(asuntoDeTema('Educación Musical', 'Ejecución de la quena').asunto).toBe('instrumento')
    expect(asuntoDeTema('Educación Musical', 'El pentagrama').asunto).toBe('notacion')
  })

  // Las dos áreas comparten familia; el área es lo que las separa. Sin esto,
  // un tema de canto sin palabra reconocible preguntaba por los primarios.
  it('separa la plástica de la música aunque compartan familia', () => {
    expect(asuntoDeTema('Artes Plásticas y Visuales', 'Trabajo libre').familia).toBe('plastica')
    expect(asuntoDeTema('Educación Musical', 'Trabajo libre').familia).toBe('artes')
    expect(asuntoDeTema('Educación Musical', 'Trabajo libre').asunto).toBe('notacion')
  })

  it('Técnica Tecnológica ya no manda todos sus temas a la misma lista', () => {
    const a = 'Técnica Tecnológica'
    expect(asuntoDeTema(a, 'Partes elementales de la computadora').asunto).toBe('computadora')
    expect(asuntoDeTema(a, 'El procesador de textos Word').asunto).toBe('programas')
    expect(asuntoDeTema(a, 'Navegadores de internet y sus beneficios').asunto).toBe('internet')
    expect(asuntoDeTema(a, 'Seguridad informática: antivirus').asunto).toBe('seguridad')
    expect(asuntoDeTema(a, 'Construyo un robot móvil con energía').asunto).toBe('robotica')
    expect(asuntoDeTema(a, 'Conservación y transformación de alimentos').asunto).toBe('alimentos')
    expect(asuntoDeTema(a, 'Herramientas y su uso en el hogar').asunto).toBe('herramientas')
  })

  // Lo que se pedía arreglar, dicho como lo vive el maestro: dos temas
  // distintos del área, dos hojas distintas.
  it('dos temas distintos de Artes o de Técnica ya no dan la misma hoja', () => {
    for (const [area, uno, otro] of [
      ['Artes Plásticas y Visuales', 'El collage', 'Los ángulos con el transportador'],
      ['Técnica Tecnológica', 'Partes de la computadora', 'Construyo un robot móvil'],
    ]) {
      const a = dinamicasDeTema(uno, { area, grado: '3.ro' })
      const b = dinamicasDeTema(otro, { area, grado: '3.ro' })
      expect(a.map((x) => x.consigna), area).not.toEqual(b.map((x) => x.consigna))
    }
  })

  it('sin palabra reconocible, el año decide: 1° cuenta y 5° opera', () => {
    expect(asuntoDeTema('Matemática', 'Repaso general', 'primaria_baja').asunto).toBe('numeracion')
    expect(asuntoDeTema('Matemática', 'Repaso general', 'primaria_alta').asunto).toBe(
      'multiplicacion',
    )
  })

  it('escribe los números con letras hasta el 999', () => {
    expect(enLetras(7)).toBe('siete')
    expect(enLetras(21)).toBe('veintiuno')
    expect(enLetras(45)).toBe('cuarenta y cinco')
    expect(enLetras(100)).toBe('cien')
    expect(enLetras(342)).toBe('trescientos cuarenta y dos')
  })
})

describe('cada tema trae sus cinco dinámicas', () => {
  // Ya no son siempre las mismas cinco: un tema de básquet trae «señala en la
  // cancha» y uno de multiplicación no. Lo que no cambia es que sean al menos
  // cinco, sin repetirse y en el orden de impresión.
  it('trae cinco o más actividades, sin repetir y en el orden de TIPOS', () => {
    for (const [area, tema] of TEMAS) {
      const d = dinamicasDeTema(tema, { area, nivel: 'Primaria', grado: '3.ro' })
      const tipos = d.map((x) => x.tipo)
      expect(tipos.length, `${area} · ${tema}`).toBeGreaterThanOrEqual(5)
      expect(new Set(tipos).size, `${area} · ${tema}`).toBe(tipos.length)
      expect(tipos, `${area} · ${tema}`).toEqual(TIPOS.filter((x) => tipos.includes(x)))
    }
  })

  // Una tarjeta con la consigna y nada debajo es peor que no ponerla: pasó con
  // la opción múltiple de los deportes que no tenían preguntas escritas.
  it('ninguna actividad llega vacía a la hoja', () => {
    for (const { area, tema, d } of todas()) {
      const cuantos =
        d.pares?.length ?? d.items?.length ?? d.filas?.length ?? d.celdas?.length ??
        d.elementos?.length ?? d.preguntas?.length ?? d.figuras?.length ?? (d.diagrama ? 1 : 0)
      expect(cuantos, `${area} · ${tema} · ${d.tipo}`).toBeGreaterThan(0)
    }
  })

  // Reimprimir la hoja tiene que dar la MISMA hoja: si no, el niño que faltó
  // recibe otro ejercicio que el de sus compañeros.
  it('el mismo tema da siempre la misma hoja', () => {
    const a = dinamicasDeTema('Multiplicación por 3', { area: 'Matemática', grado: '4.to' })
    const b = dinamicasDeTema('Multiplicación por 3', { area: 'Matemática', grado: '4.to' })
    expect(JSON.stringify(a)).toBe(JSON.stringify(b))
  })

  it('dos temas distintos no dan la misma hoja', () => {
    const a = dinamicasDeTema('Multiplicación por 3', { area: 'Matemática', grado: '4.to' })
    const b = dinamicasDeTema('Multiplicación por 7', { area: 'Matemática', grado: '4.to' })
    expect(JSON.stringify(a)).not.toBe(JSON.stringify(b))
  })

  it('toda dinámica lleva consigna y respuesta', () => {
    for (const { area, tema, d } of todas()) {
      expect(d.consigna.length, `${area} · ${tema} · ${d.tipo}`).toBeGreaterThan(10)
      expect(d.respuesta.length, `${area} · ${tema} · ${d.tipo}`).toBeGreaterThan(2)
    }
  })
})

describe('las dinámicas se pueden resolver', () => {
  // Con las dos columnas en el mismo orden, las flechas salen paralelas y se
  // acierta sin leer nada.
  it('unir desordena la columna derecha', () => {
    for (const { area, tema, d } of todas()) {
      if (d.tipo !== 'unir') continue
      expect(d.pares.length, `${area} · ${tema}`).toBeGreaterThanOrEqual(4)
      expect(d.ordenDerecha, `${area} · ${tema}`).toHaveLength(d.pares.length)
      expect(new Set(d.ordenDerecha).size).toBe(d.pares.length)
      expect(d.ordenDerecha.some((v, i) => v === i), `${area} · ${tema}`).toBe(false)
    }
  })

  // Con dos filas que responden lo mismo, la flecha tiene dos destinos validos
  // y el maestro corrige mal a quien acerto.
  it('unir no repite ni la izquierda ni la derecha', () => {
    for (const { area, tema, d } of todas()) {
      if (d.tipo !== 'unir') continue
      const izq = d.pares.map((p) => JSON.stringify(p.izq))
      const der = d.pares.map((p) => p.der.texto)
      expect(new Set(izq).size, `${area} · ${tema}`).toBe(izq.length)
      expect(new Set(der).size, `${area} · ${tema}`).toBe(der.length)
    }
  })

  // La misma multiplicacion en cuatro ejercicios de la misma hoja delata la
  // plantilla y no ensena nada nuevo.
  it('una hoja de matemática no repite la misma operación', () => {
    for (const tema of ['Multiplicación de dos cifras', 'Adición de números naturales']) {
      const d = dinamicasDeTema(tema, { area: 'Matemática', grado: '4.to' })
      const operaciones = d.flatMap((x) =>
        x.tipo === 'unir'
          ? x.pares.map((p) => p.izq.texto)
          : x.tipo === 'colorear'
            ? x.celdas.map((c) => c.texto)
            : x.tipo === 'ordenar'
              ? x.elementos.map((e) => e.texto)
              : x.tipo === 'encerrar'
                ? x.items.map((i) => i.texto.split(' = ')[0])
                : x.filas.flatMap((f) => f.items.map((i) => i.texto.split(' = ')[0])),
      )
      expect(new Set(operaciones).size, tema).toBe(operaciones.length)
    }
  })

  // El titulo manda sobre el ano: «de dos cifras» en 3° pide dos cifras.
  it('el título puede pedir números de dos cifras', () => {
    const [unir] = dinamicasDeTema('Multiplicación de dos cifras', {
      area: 'Matemática',
      grado: '3.ro',
    })
    expect(unir.pares.every((p) => Number(p.izq.texto.split(' × ')[0]) >= 11)).toBe(true)
  })

  /**
   * La misma palabra no puede estar en las dos columnas de «une con flecha».
   *
   * Lo destapó el mapa: «une cada departamento con su capital» ponía «La Paz»
   * a la izquierda y «La Paz» a la derecha —en cinco de los nueve el
   * departamento y su capital se llaman igual— y el niño no sabe si es una
   * trampa o un error de la hoja.
   */
  it('unir no repite el mismo texto en las dos columnas', () => {
    for (const { area, tema, d } of todas()) {
      if (d.tipo !== 'unir') continue
      const izq = new Set(d.pares.map((p) => p.izq?.texto).filter(Boolean))
      for (const p of d.pares) {
        expect(
          izq.has(p.der?.texto),
          `${area} · ${tema} · «${p.der?.texto}» está en las dos columnas`,
        ).toBe(false)
      }
    }
  })

  it('encerrar tiene qué encerrar y qué dejar', () => {
    for (const { area, tema, d } of todas()) {
      if (d.tipo !== 'encerrar') continue
      const ok = d.items.filter((i) => i.ok).length
      expect(ok, `${area} · ${tema}`).toBeGreaterThan(0)
      expect(d.items.length - ok, `${area} · ${tema}`).toBeGreaterThan(0)
    }
  })

  // Una fila con dos intrusos —o con ninguno— no tiene respuesta correcta.
  it('cada fila de marcar tiene exactamente un intruso', () => {
    for (const { area, tema, d } of todas()) {
      if (d.tipo !== 'marcar') continue
      for (const [i, fila] of d.filas.entries()) {
        const intrusos = fila.items.filter((it) => it.intruso).length
        expect(intrusos, `${area} · ${tema} · fila ${i + 1}`).toBe(1)
      }
    }
  })

  it('la clave de colorear cubre todas las celdas', () => {
    for (const { area, tema, d } of todas()) {
      if (d.tipo !== 'colorear' || d.modo) continue
      const colores = new Set(d.clave.map((c) => c.color))
      for (const celda of d.celdas) {
        expect(colores.has(celda.color), `${area} · ${tema} · ${celda.texto}`).toBe(true)
      }
    }
  })

  /**
   * La misma palabra no puede pedir dos colores distintos.
   *
   * Lo destapó el piloto del círculo cromático: la clave mezclaba temperatura
   * con origen —«ROJO si es CÁLIDO» junto a «AMARILLO si es PRIMARIO»— y el
   * rojo quedaba con dos respuestas buenas. Que la clave cubra las celdas no
   * basta: puede cubrirlas DE MÁS, y entonces la hoja no se puede corregir.
   */
  it('en colorear, cada palabra pide un solo color', () => {
    for (const { area, tema, d } of todas()) {
      if (d.tipo !== 'colorear' || d.modo) continue
      const porTexto = new Map()
      for (const celda of d.celdas) {
        const previo = porTexto.get(celda.texto)
        expect(
          previo === undefined || previo === celda.color,
          `${area} · ${tema} · «${celda.texto}» pide ${previo} y ${celda.color}`,
        ).toBe(true)
        porTexto.set(celda.texto, celda.color)
      }
    }
  })

  it('ordenar no deja empates: siempre hay un orden único', () => {
    for (const { area, tema, d } of todas()) {
      if (d.tipo !== 'ordenar') continue
      const valores = d.elementos.map((e) => e.valor)
      expect(valores.every((v) => typeof v === 'number'), `${area} · ${tema}`).toBe(true)
      expect(new Set(valores).size, `${area} · ${tema}`).toBe(valores.length)
    }
  })

  // Lo que hace que la hoja de matemática no sea una plantilla: los números son
  // de verdad y la clave los verifica.
  it('las operaciones de matemática están bien calculadas', () => {
    const casos = [
      ['Multiplicación de dos cifras', (a, b) => a * b, '×'],
      ['La división exacta', (a, b) => a / b, '÷'],
      ['Adición de números', (a, b) => a + b, '+'],
      ['Sustracción de números', (a, b) => a - b, '−'],
    ]
    for (const [tema, operar, signo] of casos) {
      const [unir] = dinamicasDeTema(tema, { area: 'Matemática', grado: '5.to' })
      expect(unir.tipo).toBe('unir')
      for (const p of unir.pares) {
        const [a, b] = p.izq.texto.split(` ${signo} `).map(Number)
        expect(operar(a, b), `${tema}: ${p.izq.texto}`).toBe(Number(p.der.texto))
      }
    }
  })

  it('en encerrar, las operaciones marcadas como malas están realmente mal', () => {
    const [, encerrar] = dinamicasDeTema('Multiplicación por 6', {
      area: 'Matemática',
      grado: '4.to',
    })
    expect(encerrar.tipo).toBe('encerrar')
    for (const it of encerrar.items) {
      const [izq, der] = it.texto.split(' = ')
      const [a, b] = izq.split(' × ').map(Number)
      expect(a * b === Number(der), it.texto).toBe(it.ok)
    }
  })

  // 1°-3° no maneja números de tres cifras ni multiplicaciones de dos.
  it('el año fija la magnitud: 1° trabaja con números pequeños', () => {
    const [unir] = dinamicasDeTema('Adición hasta el 20', { area: 'Matemática', grado: '1.ro' })
    for (const p of unir.pares) {
      const [a, b] = p.izq.texto.split(' + ').map(Number)
      expect(Math.max(a, b)).toBeLessThanOrEqual(12)
    }
  })
})

describe('las hojas del PDC', () => {
  const pdc = {
    nivel: 'Primaria',
    grado: '3.ro',
    pdc_areas: [
      {
        area: 'Matemática',
        semanas: [
          { contenido: 'Multiplicación de dos cifras\nCon material concreto' },
          { contenido: 'Multiplicación de dos cifras\nRepetido, se ignora' },
          { contenido: 'Figuras geométricas planas' },
        ],
      },
      {
        area: 'Comunicación y Lenguajes',
        semanas: [{ contenido: 'El cuento y sus partes' }],
      },
    ],
  }

  it('saca un juego de dinámicas por cada tema, sin repetir temas', () => {
    const hojas = dinamicasDePDC(pdc, pdc.pdc_areas)
    expect(hojas).toHaveLength(2)
    expect(hojas[0].temas.map((t) => t.tema)).toEqual([
      'Multiplicación de dos cifras',
      'Figuras geométricas planas',
    ])
    expect(hojas[0].temas[0].dinamicas).toHaveLength(5)
  })

  it('el PDF sale con sus hojas, sus dibujos y la clave al final', async () => {
    const doc = await construirDinamicas(pdc, pdc.pdc_areas, {
      maestro: 'Prof. Rosa Mamani',
      unidad_educativa: 'U.E. Simon Bolivar',
    })
    const bytes = Buffer.from(doc.output('arraybuffer'))
    const texto = bytes.toString('latin1')

    expect(bytes.subarray(0, 5).toString()).toBe('%PDF-')
    // Tres temas, dos hojas cada uno como mínimo, más la clave.
    expect(doc.getNumberOfPages()).toBeGreaterThanOrEqual(4)
    expect(texto).toContain('HOJA DE TRABAJO')
    expect(texto).toContain('UNE CON UNA FLECHA')
    expect(texto).toContain('COLOREA')
    expect(texto).toContain('CLAVE DE RESPUESTAS')
    expect(texto).toContain('Rosa Mamani')
    expect(texto).toContain('Simon Bolivar')
  })

  it('se puede pedir una sola área', async () => {
    const doc = await construirDinamicas(pdc, pdc.pdc_areas, { area: 'Comunicación y Lenguajes' })
    const texto = Buffer.from(doc.output('arraybuffer')).toString('latin1')
    expect(texto).toContain('cuento')
    expect(texto).not.toContain('Figuras geom')
  })

  // El toast decía «Descargando» y no bajaba nada: sin temas hay que fallar de
  // frente, no entregar un PDF vacío.
  it('avisa cuando el PDC no tiene temas', async () => {
    await expect(
      construirDinamicas({ nivel: 'Primaria', grado: '2.do' }, [{ area: 'Matemática' }], {}),
    ).rejects.toThrow(/temas/i)
  })

  it('nombra el archivo sin acentos ni espacios', () => {
    expect(nombreDinamicas({ area: 'Comunicación y Lenguajes', grado: '3.ro' })).toBe(
      'Dinamicas-Primaria-Comunicacion-y-Lenguajes-3-ro.pdf',
    )
    expect(nombreDinamicas({})).toBe('Dinamicas-Primaria.pdf')
  })
})
