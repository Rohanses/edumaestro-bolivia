import { describe, expect, it } from 'vitest'
import {
  MARCA_MINI_PROYECTO,
  TODOS_LOS_PROYECTOS,
  agregarMiniProyecto,
  lineaMiniProyecto,
  proyectoDelArea,
  proyectosDelArea,
  puedeLlevarMiniProyecto,
} from './miniProyecto.js'
import { SENTIDO_MATEMATICA_SECUNDARIA } from './matematicaSecundaria.js'
import { SENTIDO_FISICA_SECUNDARIA } from './fisicaSecundaria.js'
import { SENTIDO_QUIMICA_SECUNDARIA } from './quimicaSecundaria.js'
import { SENTIDO_BIOLOGIA_SECUNDARIA } from './biologiaSecundaria.js'
import { SENTIDO_SOCIALES_SECUNDARIA } from './socialesSecundaria.js'
import { SENTIDO_LENGUAJE_SECUNDARIA } from './lenguajeSecundaria.js'
import { SENTIDO_INGLES_SECUNDARIA } from './inglesSecundaria.js'
import { SENTIDO_EDUCACION_FISICA_SECUNDARIA } from './educacionFisicaSecundaria.js'
import { SENTIDO_MUSICA_SECUNDARIA } from './musicaSecundaria.js'
import { SENTIDO_ARTES_SECUNDARIA } from './artesSecundaria.js'
import { SENTIDO_TECNICA_SECUNDARIA } from './tecnicaSecundaria.js'
import { SENTIDO_COSMOVISIONES_SECUNDARIA } from './cosmovisionesSecundaria.js'
import { SENTIDO_VALORES_SECUNDARIA } from './valoresSecundaria.js'
import { fichaMiniProyectoPdf } from './fichaMiniProyectoPdf.js'

const sec = { nivel: 'Secundaria Comunitaria Productiva' }
const area = (nombre, titulos) => ({
  area: nombre,
  semanas: titulos.map((titulo) => ({
    contenido: { titulo },
    secuencia: { produccion: { texto: 'Resolvemos problemas.' } },
  })),
})
const produccion = (a) => a.semanas.map((s) => s.secuencia.produccion.texto)

describe('el mini proyecto comunitario del trimestre', () => {
  it('cada tema de los bancos que nombra un proyecto existe en su banco', () => {
    const ids = new Set(
      [
        ...SENTIDO_MATEMATICA_SECUNDARIA,
        ...SENTIDO_FISICA_SECUNDARIA,
        ...SENTIDO_QUIMICA_SECUNDARIA,
        ...SENTIDO_BIOLOGIA_SECUNDARIA,
        ...SENTIDO_SOCIALES_SECUNDARIA,
        ...SENTIDO_LENGUAJE_SECUNDARIA,
        ...SENTIDO_INGLES_SECUNDARIA,
        ...SENTIDO_EDUCACION_FISICA_SECUNDARIA,
        ...SENTIDO_MUSICA_SECUNDARIA,
        ...SENTIDO_ARTES_SECUNDARIA,
        ...SENTIDO_TECNICA_SECUNDARIA,
        ...SENTIDO_COSMOVISIONES_SECUNDARIA,
        ...SENTIDO_VALORES_SECUNDARIA,
      ].map((t) => t.id),
    )
    for (const p of TODOS_LOS_PROYECTOS) for (const t of p.temas) expect(ids.has(t)).toBe(true)
  })

  it('sale de los temas del PDC: gana el proyecto con más semanas', () => {
    const a = area('Matemática', [
      'Progresiones geométricas e interés compuesto',
      'Interés simple',
      'Estadística y probabilidad',
      'Porcentajes',
    ])
    expect(proyectoDelArea(a, sec).id).toBe('prestamos')
    expect(proyectoDelArea(area('Física', ['Ley de Ohm', 'Leyes de Kirchhoff']), sec).id).toBe(
      'energia',
    )
    expect(proyectoDelArea(area('Química', ['Ácidos, bases y pH']), sec).id).toBe('agua-suelo')
  })

  it('un tema sin proyecto propio cae en el general del área', () => {
    expect(proyectoDelArea(area('Matemática', ['Operaciones combinadas']), sec).id).toBe('tienda')
  })

  it('sólo en las áreas con banco de Secundaria', () => {
    expect(proyectoDelArea(area('Matemática', ['Fracciones']), { nivel: 'Primaria' })).toBeNull()
    expect(proyectoDelArea(area('Lengua Originaria', ['Saludos']), sec)).toBeNull()
  })

  it('va en la Producción de la última semana, rotulado al POA y no como PSP', () => {
    const a = area('Física', ['Ley de Ohm', 'Potencia eléctrica', 'Circuitos', 'Resistencias'])
    const con = agregarMiniProyecto(a, { ...sec, numPdc: 2 })
    const textos = produccion(con)
    expect(textos.slice(0, 3)).toEqual(produccion(a).slice(0, 3))
    expect(textos[3]).toContain('Resolvemos problemas.')
    expect(textos[3]).toContain(
      `${MARCA_MINI_PROYECTO} (articulado al POA de la unidad educativa), fase 2 de 3`,
    )
    expect(textos[3]).toContain('armamos')
    // Art. 5, RM 0001/2026: el PDC ya no lleva PSP.
    expect(textos.join(' ')).not.toMatch(/socioproductivo|\bPSP\b/i)
  })

  it('el maestro elige el proyecto: el sugerido va primero y se puede cambiar', () => {
    const a = area('Física', ['Ley de Ohm', 'Potencia eléctrica'])
    const opciones = proyectosDelArea(a, sec)
    expect(opciones[0].id).toBe('energia')
    expect(new Set(opciones.map((p) => p.id)).size).toBe(opciones.length)
    expect(opciones.map((p) => p.id)).toContain('oficios')
    const otro = agregarMiniProyecto(a, { ...sec, numPdc: 1, proyectoId: 'agua' })
    expect(produccion(otro).at(-1)).toContain('«El agua del colegio: caudal y fugas»')
    // Un id de otra área no cuela: queda el sugerido.
    const ajeno = agregarMiniProyecto(a, { ...sec, numPdc: 1, proyectoId: 'plastico' })
    expect(produccion(ajeno).at(-1)).toContain('«Ahorro de energía en el colegio»')
    expect(proyectosDelArea(area('Lengua Originaria', ['Saludos']), sec)).toEqual([])
  })

  it('no se pone dos veces', () => {
    const a = agregarMiniProyecto(area('Química', ['Las sales']), { ...sec, numPdc: 1 })
    expect(puedeLlevarMiniProyecto(a, sec)).toBe(false)
    expect(agregarMiniProyecto(a, { ...sec, numPdc: 1 })).toBe(a)
  })

  it('la fase sigue al número del PDC, de 1 a 3', () => {
    const p = TODOS_LOS_PROYECTOS[0]
    expect(lineaMiniProyecto(p, 1)).toContain('fase 1 de 3')
    expect(lineaMiniProyecto(p, 1)).toContain('investigamos')
    expect(lineaMiniProyecto(p, 3)).toContain('presentamos')
    expect(lineaMiniProyecto(p, 7)).toContain('fase 3 de 3')
    expect(lineaMiniProyecto(p, undefined)).toContain('fase 1 de 3')
  })

  it('sólo usa letras que el PDF sabe dibujar (WinAnsi)', () => {
    const winAnsi = /^[\x20-\x7e¡-ÿ€‚ƒ„…†‡ˆ‰Š‹ŒŽ‘’“”•–—˜™š›œžŸ]*$/
    for (const p of TODOS_LOS_PROYECTOS)
      for (const n of [1, 2, 3]) expect(lineaMiniProyecto(p, n)).toMatch(winAnsi)
  })

  it('la hoja del curso sale en una sola página', () => {
    for (const p of TODOS_LOS_PROYECTOS) {
      const doc = fichaMiniProyectoPdf(p, { area: 'Física', curso: '3.° de Secundaria' })
      expect(doc.getNumberOfPages()).toBe(1)
    }
  })
})

describe('mini proyecto de Biología-Geografía', () => {
  it('sale de los temas del PDC', () => {
    const a = area('Biología-Geografía', [
      'Enfermedades endémicas de Bolivia y su prevención',
      'Los agentes patógenos y la transmisión de enfermedades',
      'Las vacunas y la inmunización en la comunidad',
      'La célula',
    ])
    expect(proyectoDelArea(a, { nivel: 'Secundaria' }).id).toBe('bio-dengue')
  })
})

describe('mini proyecto de Ciencias Sociales', () => {
  it('sale de los temas del PDC', () => {
    const a = area('Ciencias Sociales', [
      'La insurrección popular de abril de 1952',
      'La batalla de Boquerón y el desencadenamiento de la Guerra',
      'La Bolivia contemporánea (1982 al presente)',
      'Ley No. 045 Contra el racismo',
    ])
    expect(proyectoDelArea(a, { nivel: 'Secundaria' }).id).toBe('cs-memoria')
  })

  it('sin temas que casen, propone el general del área', () => {
    const a = area('Ciencias Sociales', ['Un tema que no está en el banco'])
    expect(proyectoDelArea(a, { nivel: 'Secundaria' }).id).toBe('cs-historia-barrio')
  })
})

describe('mini proyecto de Comunicación y Lenguajes', () => {
  it('sale de los temas del PDC', () => {
    const a = area('Comunicación y Lenguajes', [
      'El lenguaje radiofónico y sus elementos expresivos',
      'La producción radial y audiovisual',
      'Los géneros periodísticos: noticia, entrevista y reportaje',
      'La oración simple',
    ])
    expect(proyectoDelArea(a, { nivel: 'Secundaria' }).id).toBe('cyl-radio')
  })
})

describe('mini proyecto de Lengua Extranjera', () => {
  it('sale de los temas del PDC', () => {
    const a = area('Lengua Extranjera', [
      'Touristic places around Bolivia',
      'Bolivian typical food',
      'Uyuni: el salar más grande del mundo (Uyuni: The Largest Salt Flat)',
      'El present perfect (Present Perfect Tense)',
    ])
    expect(proyectoDelArea(a, { nivel: 'Secundaria' }).id).toBe('le-turismo')
  })
})

describe('mini proyecto de Educación Física y Deportes', () => {
  it('sale de los temas del PDC, no del banco de Física', () => {
    const a = area('Educación Física y Deportes', [
      'Voleibol: reglamento y arbitraje',
      'Fútbol: sistemas de juego',
      'Interpretación, análisis de reglamento, arbitraje y planillaje',
      'Postura corporal y cuidado de la columna vertebral',
    ])
    expect(proyectoDelArea(a, { nivel: 'Secundaria' }).id).toBe('ef-torneo')
  })
})

describe('mini proyecto de Educación Musical', () => {
  it('sale de los temas del PDC', () => {
    const a = area('Educación Musical', [
      'Contaminación acústica y cuidado auditivo',
      'La acústica: la ciencia detrás del sonido',
      'Ambiente musical: sonido de la naturaleza y música ambiental',
      'El compás',
    ])
    expect(proyectoDelArea(a, { nivel: 'Secundaria' }).id).toBe('mu-ruido')
  })
})

describe('mini proyecto de Artes Plásticas y Visuales', () => {
  it('sale de los temas del PDC', () => {
    const a = area('Artes Plásticas y Visuales', [
      'Introducción al dibujo arquitectónico',
      'La planta arquitectónica',
      'Escalas gráficas y sistemas de acotación',
      'El retrato y el autorretrato',
    ])
    expect(proyectoDelArea(a, { nivel: 'Secundaria' }).id).toBe('ar-planos')
  })
})

describe('mini proyecto de Técnica Tecnológica General', () => {
  it('sale de los temas del PDC', () => {
    const a = area('Técnica Tecnológica General', [
      'Economía familiar: presupuesto, gastos y ahorro',
      'Los riesgos financieros',
      'Modalidades de facturación',
      'Componentes electrónicos',
    ])
    expect(proyectoDelArea(a, { nivel: 'Secundaria' }).id).toBe('tt-finanzas')
  })
})

describe('mini proyecto de Cosmovisiones, Filosofía y Psicología', () => {
  it('sale de los temas del PDC', () => {
    const a = area('Cosmovisiones, Filosofía y Psicología', [
      'Importancia y utilidad de la lógica',
      'Silogismos',
      'Moral y ética',
      'La resiliencia',
    ])
    expect(proyectoDelArea(a, { nivel: 'Secundaria' }).id).toBe('co-debate')
  })
})

describe('mini proyecto de Valores, Espiritualidades y Religiones', () => {
  it('sale de los temas del PDC', () => {
    const a = area('Valores, Espiritualidades y Religiones', [
      'Ley 045 contra el racismo y la discriminación',
      'Estereotipos que promueven discriminación y racismo',
      'El respeto como base de la inclusión social',
      'Ritos de gratitud del oriente boliviano',
    ])
    expect(proyectoDelArea(a, { nivel: 'Secundaria' }).id).toBe('va-convivencia')
  })
})
