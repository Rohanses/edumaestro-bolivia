import { describe, expect, it } from 'vitest'
import {
  deportesDelGrado,
  filaDelPdc,
  gradoDelDocumento,
  mesesUsados,
  repartirMeses,
  temasDelMes,
} from './armarTrimestre.js'
import { guiasDelMes } from './guiasClase/index.js'

const area = 'Educación Física y Deportes'
const deportes4 = deportesDelGrado({ area, grado: '4' })

// Títulos reales del catálogo de 4° (consultados el 08-10-2026).
const CATALOGO_4 = [
  'Voleibol: el saque bajo',
  'Voleibol: voleo de dedos y antebrazo',
  'Fundamentos técnicos básicos de Voleibol, Fases del mini vóley, voleo alto y bajo, saques',
  'Voleibol: voleo alto, bajo y saques',
  'Mini torneo de vóley: cooperación y normas',
  'Voleibol: la recepción y el pase al compañero',
  'Voleibol: posición de espera y desplazamientos',
  'Mini vóley 2 contra 2: reglas y conteo de puntos',
  'Festival de mini vóley: juego limpio',
  'Mini baloncesto: dribling en movimiento',
  'Mini baloncesto: pase y recepción en carrera',
  'Mini Baloncesto: Posiciones y desplazamientos, pase, recepción y dribling con reglas específicas del deporte',
  'Mini baloncesto: pase, recepción y dribling',
  'Básquet: lanzamiento a la canasta',
  'Básquet: la entrada en bandeja',
  'Mini básquet 3 contra 3: reglas y puntos',
  'Festival de mini básquet: juego limpio',
].map((titulo, i) => ({ id: `c${i}`, titulo, tiene_secuencia: true }))

describe('los deportes que se pueden elegir', () => {
  it('vóley y básquet traen dos meses; fútbol y ajedrez, uno; la feria no es un deporte', () => {
    const meses = Object.fromEntries(deportes4.map((d) => [d.id, d.meses]))
    expect(meses.voleibol).toBe(2)
    expect(meses.baloncesto).toBe(2)
    expect(meses.futbol).toBe(1)
    expect(meses.ajedrez).toBe(1)
    expect(meses.feria).toBeUndefined()
  })

  it('tenis de mesa no se ofrece en 4°, donde no tiene guías', () => {
    expect(deportes4.some((d) => d.id === 'tenis-mesa')).toBe(false)
    expect(deportesDelGrado({ area, grado: '5' }).some((d) => d.id === 'tenis-mesa')).toBe(true)
  })
})

describe('el reparto de los meses', () => {
  const r = (elegidos, faltan, usados) =>
    repartirMeses({ elegidos, faltan, deportes: deportes4, usados }).map(
      (p) => `${p.num}:${p.partes.map((x) => `${x.deporte}:${x.mes}${x.guias.length < 4 ? '/2sem' : ''}`).join('+')}`,
    )

  it('con vóley y fútbol, el vóley se lleva dos meses seguidos', () => {
    expect(r(['voleibol', 'futbol'], [1, 2, 3])).toEqual(['1:voleibol:0', '2:voleibol:1', '3:futbol:0'])
  })

  it('con tres deportes, un mes cada uno, en el orden elegido', () => {
    expect(r(['futbol', 'baloncesto', 'ajedrez'], [1, 2, 3])).toEqual(['1:futbol:0', '2:baloncesto:0', '3:ajedrez:0'])
  })

  it('sólo llena lo que falta, y no repite un mes ya trabajado', () => {
    // El PDC 1 ya es el 1.º mes de vóley: los que faltan siguen con su 2.º mes.
    expect(r(['voleibol', 'baloncesto'], [2, 3], new Set(['voleibol:0']))).toEqual(['2:voleibol:1', '3:baloncesto:0'])
  })

  it('con 4 deportes, el último PDC lo comparten dos, 2 semanas cada uno', () => {
    expect(r(['voleibol', 'baloncesto', 'futbol', 'ajedrez'], [1, 2, 3])).toEqual([
      '1:voleibol:0',
      '2:baloncesto:0',
      '3:futbol:0/2sem+ajedrez:0/2sem',
    ])
  })

  it('con 3 deportes y 2 PDC que faltan, uno entero y uno compartido', () => {
    expect(r(['voleibol', 'futbol', 'ajedrez'], [2, 3])).toEqual(['2:voleibol:0', '3:futbol:0/2sem+ajedrez:0/2sem'])
  })

  it('con dos deportes de un mes y tres PDC que faltan, arma los que puede', () => {
    expect(r(['futbol', 'ajedrez'], [1, 2, 3])).toEqual(['1:futbol:0', '2:ajedrez:0'])
  })
})

describe('los temas de cada mes', () => {
  it('cuatro temas, uno por guía, que el cuaderno reconoce con esas mismas guías', () => {
    for (const [deporte, mes, ids] of [
      ['voleibol', 0, ['vo4-saque', 'vo4-voleo', 'vo4-fundamentos', 'vo4-torneo']],
      ['voleibol', 1, ['vo4-recepcion', 'vo4-espera', 'vo4-dos', 'vo4-festival']],
      ['baloncesto', 1, ['bk4-lanzamiento', 'bk4-bandeja', 'bk4-tres', 'bk4-festival']],
      // El catálogo trae «pase, recepción y dribling»: no es el de la clase de dribling.
      ['baloncesto', 0, ['bk4-dribling', 'bk4-pase', 'bk4-posiciones', 'bk4-minibasquet']],
    ]) {
      const temas = temasDelMes({ deporte, mes, catalogo: CATALOGO_4, area, grado: '4' })
      expect(temas, `${deporte} ${mes}`).toHaveLength(4)
      const guias = guiasDelMes({ clases: temas.map((t) => ({ tema: t.titulo })), area, grado: '4' })
      expect(guias.map((g) => g?.id), `${deporte} ${mes}`).toEqual(ids)
      if (deporte === 'baloncesto' && mes === 0) expect(temas[0].titulo).toBe('Mini baloncesto: dribling en movimiento')
    }
  })

  it('un PDC que ya existe marca su mes como trabajado', () => {
    const pdc = {
      pdc_areas: [{ area, semanas: CATALOGO_4.slice(0, 2).concat(CATALOGO_4.slice(3, 5)).map((c) => ({ contenido: c.titulo })) }],
    }
    expect([...mesesUsados({ pdcs: [pdc], area, grado: '4' })]).toEqual(['voleibol:0'])
  })
})

describe('el PDC armado', () => {
  const cursos = ['A', 'B', 'C'].map((parallel) => ({ id: parallel, grade: '4', parallel }))
  const temas = temasDelMes({ deporte: 'voleibol', mes: 0, catalogo: CATALOGO_4, area, grado: '4' })
  const sugerida = {
    objetivo: { id: 'o1', texto: 'Desarrollamos el voleibol.' },
    objetivoHolistico: 'Fortalecemos el respeto, practicando deportes, para la vida en comunidad.',
    semanas: temas.map((t) => ({ contenido: t })),
  }
  const fila = filaDelPdc({
    userId: 'u1',
    cursos,
    area,
    trimestre: 3,
    num: 1,
    temas,
    sugerida,
    fechas: { desde: '2026-09-01', hasta: '2026-09-29' },
    config: { institucion: 'U.E. X', maestro: 'Prof. Y' },
    formatoPrevio: { id: 'periodos', orientacion: 'horizontal', objetivoHolistico: 'viejo' },
  })

  it('es un PDC de Primaria de los tres paralelos, con sus fechas en el trimestre', () => {
    expect(gradoDelDocumento(cursos)).toBe('4° A, B y C')
    expect(fila).toMatchObject({ nivel: 'Primaria', area, grado: '4° A, B y C', trimestre: 3, num_pdc: 1, origen: 'catalogo' })
    expect(fila.fecha_inicio).toBe('2026-09-01')
    expect(fila.unidad_educativa).toBe('U.E. X')
  })

  it('trae sus 4 temas, el formato que el maestro ya usa y el holístico con los temas', () => {
    expect(fila.pdc_areas[0].semanas.map((s) => s.contenido)).toEqual(temas.map((t) => t.titulo))
    expect(fila.formato_salida.id).toBe('periodos')
    expect(fila.formato_salida.objetivoHolistico).not.toBe('viejo')
    expect(fila.formato_salida.objetivoHolistico).toBe(fila.pdc_areas[0].objetivoHolistico)
  })
})

describe('un PDC compartido por dos deportes', () => {
  it('cada deporte da los temas de sus 2 primeras guías, y el cuaderno los reconoce así', () => {
    const voley = temasDelMes({ deporte: 'voleibol', mes: 1, catalogo: CATALOGO_4, area, grado: '4', guias: [0, 1] })
    const basquet = temasDelMes({ deporte: 'baloncesto', mes: 1, catalogo: CATALOGO_4, area, grado: '4', guias: [0, 1] })
    const temas = [...voley, ...basquet]
    expect(temas).toHaveLength(4)
    const guias = guiasDelMes({ clases: temas.map((t) => ({ tema: t.titulo })), area, grado: '4' })
    expect(guias.map((g) => g?.id)).toEqual(['vo4-recepcion', 'vo4-espera', 'bk4-lanzamiento', 'bk4-bandeja'])
  })
})
