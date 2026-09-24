import { describe, expect, it } from 'vitest'
import { familiaDeTema, guiasDelMes, mesesConGuias } from './index.js'
import { planDelTrimestre } from '../cuadernoPDC.js'
import { GUIAS_VOLEIBOL } from './voleibol.js'
import { armarSopa, crearCuadernilloPdf, crearGuiaMaestroPdf } from '../cuadernilloPdf.js'

const EF = 'Educación Física y Deportes'
const clases = (temas) => temas.map((tema, i) => ({ numero: i + 1, fecha: `2026-05-0${i + 1}`, tema }))

describe('qué guía le toca a cada clase', () => {
  it('sólo Ed. Física de 4° a 6°, y sólo con temas de vóley', () => {
    expect(familiaDeTema({ area: EF, grado: '5', tema: 'Voleibol: posiciones y rotación' })?.id).toBe('voleibol')
    expect(familiaDeTema({ area: EF, grado: '3', tema: 'Voleibol: el saque bajo' })).toBeNull()
    expect(familiaDeTema({ area: 'Matemática', grado: '5', tema: 'Voleibol' })).toBeNull()
    // El tenis de mesa también «saca»: no es vóley.
    expect(familiaDeTema({ area: EF, grado: '5', tema: 'Tenis de mesa: servicio (saque)' })).toBeNull()
    // Y el tema de 5° que no nombra al vóley, pero lo es.
    expect(familiaDeTema({ area: EF, grado: '5', tema: 'Saques: fuerza y dirección' })?.id).toBe('voleibol')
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
    const mes = clases(['Voleibol: posiciones y rotación', 'Mini atletismo: obstáculos', 'Voleo: colocación y precisión'])
    const ids = guiasDelMes({ clases: mes, area: EF, grado: '5' }).map((g) => g?.id ?? null)
    expect(ids).toEqual(['vo5-rotacion', null, 'vo5-colocacion'])
  })

  it('el mismo tema en 4 clases no repite la guía: avanza por la progresión', () => {
    const mes = clases(Array(4).fill('Voleibol: Sistemas de juego, táctica ofensiva y defensiva acorde a reglas de juego'))
    const ids = guiasDelMes({ clases: mes, area: EF, grado: '6' }).map((g) => g.id)
    expect(new Set(ids).size).toBe(4)
  })
})

describe('el contenido que ve el estudiante', () => {
  const todas = Object.values(GUIAS_VOLEIBOL).flat()

  it('12 guías, 4 por grado, cada una con su página y su evaluación completa', () => {
    expect(todas).toHaveLength(12)
    for (const g of todas) {
      expect(g.pagina.bloques.length, g.id).toBeGreaterThan(0)
      expect(g.evaluacion.hacer1 && g.evaluacion.hacer2 && g.evaluacion.ser, g.id).toBeTruthy()
    }
  })

  /**
   * Consignas simples (pedido del usuario, 24-09-2026): quien las lee tiene 9
   * años. Una frase corta por paso.
   */
  it('las consignas son frases cortas, un paso por línea', () => {
    for (const g of todas)
      for (const b of g.pagina.bloques)
        for (const c of b.instrucciones ?? []) expect(c.length, `${g.id}: ${c}`).toBeLessThanOrEqual(75)
  })

  it('la sopa de letras trae todas sus palabras y sale igual en cada descarga', () => {
    const palabras = ['SAQUE', 'VOLEO', 'ANTEBRAZO', 'RED', 'PUNTO', 'EQUIPO', 'DEDOS', 'PASE']
    const a = armarSopa(palabras)
    expect(a.colocadas).toHaveLength(palabras.length)
    expect(armarSopa(palabras).grilla).toEqual(a.grilla)
    const filas = a.grilla.map((f) => f.join(''))
    const columnas = a.grilla[0].map((_, j) => a.grilla.map((f) => f[j]).join(''))
    for (const p of palabras) expect([...filas, ...columnas].some((l) => l.includes(p)), p).toBe(true)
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
   * Portada por estudiante, interior una sola vez: así el maestro fotocopia el
   * interior, que es lo barato.
   */
  it('cuadernillo: instrucciones + una portada por estudiante + 4 clases + bitácora', async () => {
    const doc = await crearCuadernilloPdf({ config: { area: EF }, curso, clases: mes, guias, mes: 'PDC 2' })
    expect(doc.getNumberOfPages()).toBe(1 + 2 + 4 + 1)
  })

  it('guía del maestro: una página por clase', async () => {
    const doc = await crearGuiaMaestroPdf({ config: { area: EF }, curso, clases: mes, guias })
    expect(doc.getNumberOfPages()).toBe(4)
  })
})

describe('los meses que ofrece el cuaderno', () => {
  const curso = { id: 'c4', level: 'Primaria', grade: '4', parallel: 'A', label: '4° A', students: [] }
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
      pdc(1, ['Mini atletismo: saltos', 'Salto de longitud: carrera y batida', 'Técnica de carrera de velocidad', 'Mini atletismo: relevos']),
      pdc(2, [
        'Voleibol: el saque bajo',
        'Voleibol: voleo de dedos y antebrazo',
        'Voleibol: voleo alto, bajo y saques',
        'Mini torneo de vóley: cooperación y normas',
      ]),
      pdc(3, ['Mini baloncesto: pase y recepción', 'Mini baloncesto: dribling en movimiento', 'Mini baloncesto: pase', 'Mini baloncesto: juego']),
    ],
    curso,
    periodoId: 'trimestre-2',
    rango: T2,
    fechas,
    area: EF,
  })

  it('sólo el mes de vóley, con sus 4 clases numeradas desde 1 y una guía cada una', () => {
    const meses = mesesConGuias({ periodos: [{ id: 'trimestre-2', plan, fechas }], curso, area: EF })
    expect(meses).toHaveLength(1)
    expect(meses[0].etiqueta).toMatch(/^PDC 2 · /)
    expect(meses[0].clases.map((c) => c.numero)).toEqual([1, 2, 3, 4])
    expect(meses[0].guias.map((g) => g.id)).toEqual(['vo4-saque', 'vo4-voleo', 'vo4-fundamentos', 'vo4-torneo'])
  })
})
