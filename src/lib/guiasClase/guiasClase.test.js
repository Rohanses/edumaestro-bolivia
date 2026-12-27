import { describe, expect, it } from 'vitest'
import { FAMILIAS, familiaDeTema, guiasDelMes } from './index.js'
import { mesesConGuias } from '../clasesDelMes.js'
import { MOLDES, repartoDe } from './moldes.js'
import { GUIAS_SALUD } from './salud.js'
import { planDelTrimestre } from '../cuadernoPDC.js'
import { GUIAS_VOLEIBOL } from './voleibol.js'
import { GUIAS_BALONCESTO } from './baloncesto.js'
import {
  armarSopa,
  crearCuadernilloPdf,
  crearGuiaMaestroPdf,
  crearPortadasQrPdf,
} from '../cuadernilloPdf.js'

const EF = 'Educación Física y Deportes'
const clases = (temas) =>
  temas.map((tema, i) => ({ numero: i + 1, fecha: `2026-05-0${i + 1}`, tema }))

describe('qué guía le toca a cada clase', () => {
  it('sólo Ed. Física de 4° a 6°, y cada tema a su deporte', () => {
    expect(
      familiaDeTema({ area: EF, grado: '5', tema: 'Voleibol: posiciones y rotación' })?.id,
    ).toBe('voleibol')
    expect(familiaDeTema({ area: EF, grado: '3', tema: 'Voleibol: el saque bajo' })).toBeNull()
    expect(familiaDeTema({ area: 'Matemática', grado: '5', tema: 'Voleibol' })).toBeNull()
    // El tenis de mesa también «saca»: no es vóley.
    expect(
      familiaDeTema({ area: EF, grado: '5', tema: 'Tenis de mesa: servicio (saque)' })?.id,
    ).toBe('tenis-mesa')
    // Y el tema de 5° que no nombra al vóley, pero lo es.
    expect(familiaDeTema({ area: EF, grado: '5', tema: 'Saques: fuerza y dirección' })?.id).toBe(
      'voleibol',
    )
  })

  it('el PDC de 4° en su orden: cada clase su guía, ninguna repetida', () => {
    const mes = clases([
      'Voleibol: el saque bajo',
      'Voleibol: voleo de dedos y antebrazo',
      'Voleibol: voleo alto, bajo y saques', // habla del saque, pero es la de fundamentos
      'Mini torneo de vóley: cooperación y normas',
    ])
    expect(guiasDelMes({ clases: mes, area: EF, grado: '4' }).map((g) => g.id)).toEqual([
      'vo4-saque',
      'vo4-voleo',
      'vo4-fundamentos',
      'vo4-torneo',
    ])
  })

  it('un tema fuera de la familia se queda sin guía, y el resto sigue', () => {
    const mes = clases([
      'Voleibol: posiciones y rotación',
      'Repaso libre que escribió el maestro',
      'Voleo: colocación y precisión',
    ])
    const ids = guiasDelMes({ clases: mes, area: EF, grado: '5' }).map((g) => g?.id ?? null)
    expect(ids).toEqual(['vo5-rotacion', null, 'vo5-colocacion'])
  })

  it('el mismo tema en 4 clases no repite la guía: avanza por la progresión', () => {
    const mes = clases(
      Array(4).fill(
        'Voleibol: Sistemas de juego, táctica ofensiva y defensiva acorde a reglas de juego',
      ),
    )
    const ids = guiasDelMes({ clases: mes, area: EF, grado: '6' }).map((g) => g.id)
    expect(new Set(ids).size).toBe(4)
  })
})

describe('el contenido que ve el estudiante', () => {
  const todas = FAMILIAS.flatMap((f) => Object.values(f.guias).flat())

  it('cada guía tiene su página y su evaluación completa, y su id no se repite', () => {
    expect(new Set(todas.map((g) => g.id)).size).toBe(todas.length)
    for (const g of todas) {
      expect(g.pagina.bloques.length, g.id).toBeGreaterThan(0)
      expect(g.evaluacion.hacer1 && g.evaluacion.hacer2 && g.evaluacion.ser, g.id).toBeTruthy()
      expect(g.lluvia, g.id).toBeTruthy()
    }
  })

  // Dos meses de vóley por grado (08-10-2026): el usuario trabaja vóley todo el 3.er trimestre.
  it('Voleibol: 8 guías por grado, dos meses', () => {
    expect(Object.values(GUIAS_VOLEIBOL).map((l) => l.length)).toEqual([8, 8, 8])
  })

  it('los temas del 2.º mes eligen sus guías, no las del 1.º', () => {
    const titulos = {
      4: [
        'Voleibol: la recepción y el pase al compañero',
        'Voleibol: posición de espera y desplazamientos',
        'Mini vóley 2 contra 2: reglas y conteo de puntos',
        'Festival de mini vóley: juego limpio',
      ],
      5: [
        'Voleibol: recepción en semicírculo',
        'Mini vóley: señales y reglas del árbitro',
        'Mini vóley 4 contra 4: los tres toques',
        'Festival de mini vóley: liga del curso',
      ],
      6: [
        'Voleibol: el bloqueo en la red',
        'Voleibol: el remate dirigido',
        'Voleibol: organización de un campeonato',
        'Campeonato de vóley del curso',
      ],
    }
    for (const [grado, temas] of Object.entries(titulos)) {
      const guias = guiasDelMes({
        clases: temas.map((tema) => ({ tema })),
        area: 'Educación Física y Deportes',
        grado,
      })
      expect(
        guias.map((g) => g?.id),
        grado,
      ).toEqual(GUIAS_VOLEIBOL[grado].slice(4).map((g) => g.id))
    }
  })

  it('Básquet: 8 guías por grado, y los temas del 2.º mes eligen las suyas', () => {
    expect(Object.values(GUIAS_BALONCESTO).map((l) => l.length)).toEqual([8, 8, 8])
    for (const [grado, temas] of Object.entries(TEMAS_BASQUET_2)) {
      const guias = guiasDelMes({
        clases: temas.map((tema) => ({ tema })),
        area: 'Educación Física y Deportes',
        grado,
      })
      expect(
        guias.map((g) => g?.id),
        grado,
      ).toEqual(GUIAS_BALONCESTO[grado].slice(4).map((g) => g.id))
    }
  })

  it('los temas del catálogo de básquet del 1.º mes siguen eligiendo sus guías', () => {
    // El campeonato de 6° casaba con cualquier tema que dijera «básquet».
    const g = (tema, grado) =>
      guiasDelMes({ clases: [{ tema }], area: 'Educación Física y Deportes', grado })[0]?.id
    expect(g('Básquet: tácticas defensivas', '6')).toBe('bk6-defensa')
    expect(g('Básquet: sistemas de juego ofensivos', '6')).toBe('bk6-ofensivo')
    expect(g('Mini baloncesto: dribling en movimiento', '4')).toBe('bk4-dribling')
  })

  /**
   * Consignas simples (pedido del usuario, 24-09-2026): quien las lee tiene 9
   * años. Una frase corta por paso.
   */
  it('las consignas son frases cortas, un paso por línea', () => {
    for (const g of todas)
      for (const b of g.pagina.bloques)
        for (const c of b.instrucciones ?? [])
          expect(c.length, `${g.id}: ${c}`).toBeLessThanOrEqual(75)
  })

  it('cada bloque es de un tipo que el PDF sabe dibujar', () => {
    const tipos = [
      'cuadros',
      'lineas',
      'tabla',
      'vf',
      'cancha',
      'sopa',
      'tablero',
      'arco',
      'campo',
      'mesa',
      'diagrama',
    ]
    for (const g of todas)
      for (const b of g.pagina.bloques) expect(tipos, `${g.id}: ${b.tipo}`).toContain(b.tipo)
  })

  it('la sopa de letras trae todas sus palabras y sale igual en cada descarga', () => {
    const palabras = ['SAQUE', 'VOLEO', 'ANTEBRAZO', 'RED', 'PUNTO', 'EQUIPO', 'DEDOS', 'PASE']
    const a = armarSopa(palabras)
    expect(a.colocadas).toHaveLength(palabras.length)
    expect(armarSopa(palabras).grilla).toEqual(a.grilla)
    const filas = a.grilla.map((f) => f.join(''))
    const columnas = a.grilla[0].map((_, j) => a.grilla.map((f) => f[j]).join(''))
    for (const p of palabras)
      expect(
        [...filas, ...columnas].some((l) => l.includes(p)),
        p,
      ).toBe(true)
  })
})

describe('los PDF', () => {
  const curso = {
    id: 'c1',
    label: '4° A',
    grade: '4',
    students: [
      { name: 'ANA QUISPE', rude: '1' },
      { name: 'LUIS MAMANI', rude: '2' },
    ],
  }
  const mes = clases([
    'Voleibol: el saque bajo',
    'Voleibol: voleo de dedos y antebrazo',
    'Voleibol: voleo alto, bajo y saques',
    'Mini torneo de vóley: cooperación y normas',
  ])
  const guias = guiasDelMes({ clases: mes, area: EF, grado: '4' })

  /**
   * El interior una sola vez: así el maestro fotocopia el interior, que es lo
   * barato. Las portadas con QR, una por estudiante, se bajan aparte por curso
   * (30-10-2026): con ellas adentro el PDF de un grado no se llegaba a bajar.
   */
  // Desde el 05-10-2026 cada clase lleva al reverso «¡Juego y aprendo!».
  it('cuadernillo: instrucciones + 4 clases con su reverso + bitácora, sin portadas', async () => {
    const doc = await crearCuadernilloPdf({
      config: { area: EF },
      curso,
      clases: mes,
      guias,
      mes: 'PDC 2',
    })
    expect(doc.getNumberOfPages()).toBe(1 + 4 * 2 + 1)
  })

  it('portadas con QR: una por estudiante del curso', async () => {
    const doc = await crearPortadasQrPdf({
      config: { area: EF },
      curso,
      clases: mes,
      guias,
      mes: 'PDC 2',
    })
    expect(doc.getNumberOfPages()).toBe(2)
  })

  // Desde el 02-10-2026 trae material, claves, errores, variantes y seguridad:
  // cada clase empieza en su hoja y no pasa de dos. Desde el 13-10-2026 la
  // clase ilustrada suma antes su hoja de registro con la lista del curso.
  it('guía del maestro: cada clase en su hoja, a lo más dos más la de registro', async () => {
    const doc = await crearGuiaMaestroPdf({ config: { area: EF }, curso, clases: mes, guias })
    expect(doc.getNumberOfPages()).toBeGreaterThanOrEqual(4)
    expect(doc.getNumberOfPages()).toBeLessThanOrEqual(12)
  })
})

describe('los meses que ofrece el cuaderno', () => {
  const curso = {
    id: 'c4',
    level: 'Primaria',
    grade: '4',
    parallel: 'A',
    label: '4° A',
    students: [],
  }
  const T2 = { inicio: '2026-05-04', fin: '2026-08-28' }
  const pdc = (num, temas) => ({
    id: `p${num}`,
    nivel: 'Primaria',
    grado: '4°',
    trimestre: 2,
    num_pdc: num,
    created_at: `2026-05-0${num}`,
    pdc_areas: [
      {
        area: EF,
        objetivoAprendizaje: 'Desarrollamos los fundamentos del deporte.',
        criterios: { ser: ['Coopera'], saber: ['Reconoce'], hacer: ['Ejecuta'] },
        semanas: temas.map((contenido) => ({ contenido, momentos: 'Practicamos en parejas.' })),
      },
    ],
  })
  // Una clase por semana, 12 semanas: tres PDC de 4.
  const fechas = Array.from({ length: 12 }, (_, i) => {
    const d = new Date(Date.UTC(2026, 4, 5 + 7 * i))
    return d.toISOString().slice(0, 10)
  })
  const plan = planDelTrimestre({
    pdcs: [
      pdc(1, [
        'Mini atletismo: saltos',
        'Salto de longitud: carrera y batida',
        'Técnica de carrera de velocidad',
        'Mini atletismo: relevos',
      ]),
      pdc(2, [
        'Voleibol: el saque bajo',
        'Voleibol: voleo de dedos y antebrazo',
        'Voleibol: voleo alto, bajo y saques',
        'Mini torneo de vóley: cooperación y normas',
      ]),
      pdc(3, [
        'Mini baloncesto: pase y recepción',
        'Mini baloncesto: dribling en movimiento',
        'Mini baloncesto: pase',
        'Mini baloncesto: juego',
      ]),
    ],
    curso,
    periodoId: 'trimestre-2',
    rango: T2,
    fechas,
    area: EF,
  })

  it('un mes por PDC, con sus clases numeradas desde 1 y la guía de cada una', () => {
    const meses = mesesConGuias({
      periodos: [{ id: 'trimestre-2', plan, fechas }],
      curso,
      area: EF,
    })
    // Los tres PDC tienen guías (atletismo, vóley, básquet); se mira el de vóley.
    expect(meses.map((m) => m.etiqueta.split(' · ')[0])).toEqual(['PDC 1', 'PDC 2', 'PDC 3'])
    const voley = meses[1]
    expect(voley.clases.map((c) => c.numero)).toEqual([1, 2, 3, 4])
    expect(voley.guias.map((g) => g.id)).toEqual([
      'vo4-saque',
      'vo4-voleo',
      'vo4-fundamentos',
      'vo4-torneo',
    ])
  })
})

describe('el reparto de los 80 minutos (decisión del usuario, 24-09-2026)', () => {
  it('cada molde dura 80 minutos: 2 períodos de 40', () => {
    for (const [nombre, molde] of Object.entries(MOLDES))
      expect(
        molde.reduce((t, x) => t + x.min, 0),
        nombre,
      ).toBe(80)
  })

  it('deportes 70/30, ajedrez 30/70 y salud cerca de 50/50', () => {
    expect(repartoDe(MOLDES.deportes)).toEqual({ cancha: 56, aula: 24 })
    expect(repartoDe(MOLDES.ajedrez)).toEqual({ cancha: 24, aula: 56 })
    const salud = repartoDe(MOLDES.salud)
    expect(Math.abs(salud.cancha - salud.aula)).toBeLessThanOrEqual(8)
  })
})

/**
 * Los temas REALES del catálogo (consultados el 24-09-2026): si uno se queda
 * sin familia, el maestro que lo elija no verá guía para esa clase.
 */
const CATALOGO_T3 = {
  4: [
    'Fútbol de salón: finta, regate y portero',
    'La finta: engaño táctico',
    'Ajedrez: defensa y ataque',
    'Balonmano (handball): juego de equipo',
    'El portero: reflejos y seguridad',
    'Ajedrez: jugadas extraordinarias',
    'Ajedrez: torneo de convivencia',
    'Balonmano: fundamentos básicos',
    'Balonmano: trabajo de equipo',
    'Feria deportiva final',
    'Fútbol de salón: el regate',
    'Deportes de conjunto Balonmano (Handball), juego recreativo de equipo',
    'Deportes de mesa: Ajedrez, jugadas extraordinarias, entre niñas y niños',
  ],
  5: [
    'Ajedrez: jaque y cómo evitarlo',
    'Fútbol: el cabeceo técnico',
    'Mini fútbol: golpeo, cabeceo y remate',
    'Ajedrez: enroque y táctica',
    'Fútbol: remate y técnica de finalización',
    'Tenis de mesa: iniciación',
    'Ajedrez: movimientos especiales, jaque y enroques',
    'Tenis de mesa: servicio (saque)',
    'Torneo final de ajedrez',
    'Feria integradora de logros anuales',
    'Fútbol: golpeo de precisión',
    'Tenis de mesa: golpe de revés',
    'Ajedrez: tablero, valor de las piezas, movimientos especiales, jaque, enroques, mates básicos y notación',
  ],
  6: [
    'Ajedrez: jaque mate básico',
    'Fútbol: sistemas y táctica ofensiva y defensiva',
    'Fútbol: técnica de cabeceo táctico',
    'Ajedrez: notación algebraica simple',
    'Fútbol: remate técnico y potencia',
    'Tenis de mesa y su reglamento',
    'Ajedrez: jaque, enroques, mates y notación',
    'Tenis de mesa: iniciación a efectos básicos',
    'Torneo final de ajedrez',
    'Feria de clausura deportiva',
    'Fútbol: técnica de golpeo avanzado',
    'Tenis de mesa: desplazamiento y posicionamiento',
  ],
}

const CATALOGO_T2 = {
  4: [
    'Mini atletismo: relevos, resistencia, salto triple, salto largo y lanzamiento del vortex',
    'Mini atletismo: saltos y lanzamiento del vortex',
    'Salto de longitud: carrera y batida',
    'Lanzamiento del vortex: técnica de vuelo',
    'Mini baloncesto: pase, recepción y dribling',
    'Mini Baloncesto: Posiciones y desplazamientos, pase, recepción y dribling con reglas específicas del deporte',
    'Mini baloncesto: dribling en movimiento',
    'Mini baloncesto: pase y recepción en carrera',
    'Técnica de carrera de velocidad',
    'Voleibol: el saque bajo',
    'Mini torneo de vóley: cooperación y normas',
  ],
  5: [
    'Mini atletismo: obstáculos y resistencia',
    'Resistencia: relevos de larga distancia',
    'Mini baloncesto: fintas de movimiento',
    'Mini baloncesto: movimientos y cambios de dirección',
    'Básquet: cambios de dirección rápidos',
    'Atletismo: superación de obstáculos',
    'Básquet: táctica ofensiva básica',
    'Saques: fuerza y dirección',
    'Mini torneo: vóley integral',
  ],
  6: [
    'Atletismo: resistencia y estrategia de carrera',
    'Mini atletismo: perfeccionamiento técnico',
    'Atletismo: perfeccionamiento de saltos',
    'Baloncesto: sistemas y táctica ofensiva y defensiva',
    'Básquet: sistemas de juego ofensivos',
    'Atletismo: perfeccionamiento técnico final',
    'Atletismo: técnica de carrera con obstáculos',
    'Básquet: tácticas defensivas',
    'Voleibol: táctica defensiva',
  ],
}

const CATALOGO_T1 = {
  4: [
    'Ejercicios físicos',
    'Hidratación: el agua es vida',
    'Medidas antropométricas (Peso, talla): Nutrición, hidratación y hábitos de higiene en las actividades',
    'Nutrición, hidratación y respiración',
    'Posiciones gimnásticas básicas',
    'Capacidades condicionales y coordinativas',
    'Capacidades condicionales, coordinativas y flexibilidad, Juegos de control y conciencia corporal',
    'Capacidades condicionales: fuerza explosiva',
    'Juego tradicional: el salto de cuerda grupal',
    'Capacidades coordinativas: equilibrio dinámico',
    'Gimnasia educativa',
    'Gimnasia educativa: posiciones y voces de mando',
    'Velocidad de reacción: el juego de la bandera',
    'Capacidades coordinativas: ritmo',
    'Gimnasia: voces de mando y orden',
    'Posiciones Fundamentales, Derivadas y movimientos, voces de mando: etapas de las voces de mando, voz de mando',
    'Sistemas de respiración profunda en reposo y actividad',
    'Nutrición y energía en el deporte',
  ],
  5: [
    'Gimnasia: secuencias de giros',
    'Hidratación efectiva en actividades prolongadas',
    'Medidas antropométricas: Peso y talla: nutrición, hidratación y hábitos de higiene en las actividades',
    'Nutrición, hidratación y respiración en el deporte',
    'Capacidades condicionales y juegos cooperativos',
    'Ejercicios físicos de: capacidades condicionales, (resistencia, velocidad, fuerza y flexibilidad)',
    'Formaciones gimnásticas en equipo',
    'Respiración diafragmática para el control del estrés',
    'Gimnasia educativa: El Ejercicio Físico y su tratamiento metodológico',
    'Gimnasia educativa: orden, giros y formaciones',
    'Orden y disciplina en la clase',
    'Resistencia: la carrera de larga distancia',
    'Ejercicios de orden, posiciones, alineaciones, giros, traslados, formaciones, filas, columnas, círculos',
    'El balance energético en el joven deportista',
    'Juego: la pisada en equipo',
    'Juegos cooperativos: rescate de territorio',
  ],
  6: [
    'Alimentación, hidratación y respiración',
    'Hidratación avanzada y termorregulación',
    'Medidas antropométricas (peso, talla), hábitos de higiene en las actividades deportivas, nutrición',
    'Rodamientos: técnica y seguridad',
    'Equilibrio estático, dinámico en actividades físicas y pre-deportivas: hidratación del cuerpo antes, durante',
    'Equilibrio y gimnasia rítmica y artística',
    'Fisiología de la respiración en esfuerzo',
    'Procesos formativos en colchoneta',
    'Equilibrio estático y dinámico avanzado',
    'Gimnasia rítmica, artística, expresión corporal, escénica',
    'Gimnasia: secuencias de movimiento libre',
    'Rodamientos y procesos formativos en colchonetas',
    'Evaluación física global',
    'Gimnasia rítmica y folclore',
    'Metabolismo y energía deportiva',
    'Procesos formativos: Ejercicios a manos libres, familiarización en colchonetas, posiciones de equilibrio',
  ],
}

describe('el 1.er trimestre del catálogo tiene guía para cada tema', () => {
  for (const [grado, temas] of Object.entries(CATALOGO_T1)) {
    it(`${grado}°: todos los temas caen en una familia`, () => {
      for (const tema of temas)
        expect(familiaDeTema({ area: EF, grado, tema }), tema).not.toBeNull()
    })
  }

  it('los temas que se pisan caen en su familia', () => {
    const familia = (tema, grado) => familiaDeTema({ area: EF, grado, tema })?.id
    expect(
      familia(
        'Ejercicios de orden, posiciones, alineaciones, giros, traslados, formaciones, filas, columnas, círculos',
        '5',
      ),
    ).toBe('gimnasia')
    expect(
      familia(
        'Equilibrio estático, dinámico en actividades físicas y pre-deportivas: hidratación del cuerpo antes, durante',
        '6',
      ),
    ).toBe('capacidades')
    expect(familia('Capacidades condicionales y juegos cooperativos', '5')).toBe('capacidades')
    expect(familia('Juego tradicional: el salto de cuerda grupal', '4')).toBe('juegos')
    expect(familia('Nutrición, hidratación y respiración', '4')).toBe('salud')
  })

  it('la clase de peso y talla recibe su guía aunque el título nombre la hidratación', () => {
    const mes = clases([
      'Medidas antropométricas (Peso, talla): Nutrición, hidratación y hábitos de higiene en las actividades',
      'Hidratación: el agua es vida',
    ])
    expect(guiasDelMes({ clases: mes, area: EF, grado: '4' }).map((g) => g.id)).toEqual([
      'sa4-medidas',
      'sa4-hidratacion',
    ])
  })

  it('en salud, el aula tiene su propio tramo y la guía lo trae', () => {
    for (const g of Object.values(GUIAS_SALUD).flat()) expect(g.aula, g.id).toBeTruthy()
  })
})

describe('el 2.º trimestre del catálogo tiene guía para cada tema', () => {
  for (const [grado, temas] of Object.entries(CATALOGO_T2)) {
    it(`${grado}°: todos los temas caen en una familia`, () => {
      for (const tema of temas)
        expect(familiaDeTema({ area: EF, grado, tema }), tema).not.toBeNull()
    })
  }

  it('la táctica defensiva del vóley no se va al básquet, ni al revés', () => {
    expect(familiaDeTema({ area: EF, grado: '6', tema: 'Voleibol: táctica defensiva' })?.id).toBe(
      'voleibol',
    )
    expect(familiaDeTema({ area: EF, grado: '6', tema: 'Básquet: tácticas defensivas' })?.id).toBe(
      'baloncesto',
    )
  })
})

describe('el 3.er trimestre del catálogo tiene guía para cada tema', () => {
  for (const [grado, temas] of Object.entries(CATALOGO_T3)) {
    it(`${grado}°: todos los temas caen en una familia`, () => {
      for (const tema of temas)
        expect(familiaDeTema({ area: EF, grado, tema }), tema).not.toBeNull()
    })
  }

  it('cada tema cae en la familia que le corresponde', () => {
    const familia = (tema, grado = '5') => familiaDeTema({ area: EF, grado, tema })?.id
    expect(familia('Torneo final de ajedrez')).toBe('ajedrez')
    expect(familia('Tenis de mesa: servicio (saque)')).toBe('tenis-mesa')
    expect(familia('El portero: reflejos y seguridad', '4')).toBe('futbol')
    expect(familia('Feria integradora de logros anuales')).toBe('feria')
    expect(familia('Balonmano: fundamentos básicos', '4')).toBe('balonmano')
  })

  it('un mes que mezcla fútbol y ajedrez da a cada clase la guía de su deporte', () => {
    const mes = clases([
      'La finta: engaño táctico',
      'Ajedrez: defensa y ataque',
      'El portero: reflejos y seguridad',
      'Ajedrez: jugadas extraordinarias',
    ])
    const ids = guiasDelMes({ clases: mes, area: EF, grado: '4' }).map((g) => g.id)
    expect(ids).toEqual(['fu4-finta', 'aj4-ataque', 'fu4-portero', 'aj4-extraordinarias'])
  })
})

// Los títulos del catálogo (migración 2026-10-08-basquet-segundo-mes.sql).
const TEMAS_BASQUET_2 = {
  4: [
    'Básquet: lanzamiento a la canasta',
    'Básquet: la entrada en bandeja',
    'Mini básquet 3 contra 3: reglas y puntos',
    'Festival de mini básquet: juego limpio',
  ],
  5: [
    'Básquet: el tiro libre',
    'Básquet: entrada en bandeja por los dos lados',
    'Básquet: el rebote',
    'Festival de mini básquet: equipos mixtos',
  ],
  6: [
    'Básquet: el contraataque',
    'Básquet: la pantalla o cortina',
    'Básquet: tiro de media distancia',
    'Festival de básquet 3 contra 3',
  ],
}
