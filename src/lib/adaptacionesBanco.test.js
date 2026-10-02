import { describe, it, expect } from 'vitest'
import {
  alternarBarrera,
  barreraMarcada,
  barrerasDe,
  elegirNecesidad,
  preseleccion,
  subtiposDe,
} from './adaptacionesBanco.js'

/**
 * Se adapta frente a una barrera, no por etiqueta (guía 2026, §6). Estos tests
 * fijan lo que salió mal con datos reales: un estudiante ciego con lengua de
 * señas en su adaptación, y listas de 18 adaptaciones pegadas.
 */

const fila = (id, tipo_nee, subtipo, categoria, orden, extra = {}) => ({
  id,
  ambito: 'significativa',
  tipo_nee,
  subtipo,
  categoria,
  orden,
  etiqueta: id,
  adaptacion: `Adaptación ${id}.`,
  criterio: `Criterio ${id}.`,
  barrera: `Barrera ${id}.`,
  indicador: `Indicador ${id}.`,
  ...extra,
})

const BANCO = [
  fila('braille', 'Discapacidad', 'Visual', 'acceso', 10),
  fila('contraste', 'Discapacidad', 'Visual', 'acceso', 11),
  fila('verbalizar', 'Discapacidad', 'Visual', 'metodologia', 12),
  fila('prueba-accesible', 'Discapacidad', 'Visual', 'evaluacion', 15, {
    criterio: 'Se evalúa el mismo aprendizaje que al resto del curso.',
  }),
  fila('senas', 'Discapacidad', 'Auditiva', 'acceso', 20),
  fila('prueba-visual', 'Discapacidad', 'Auditiva', 'evaluacion', 24, {
    criterio: 'Se evalúa el mismo aprendizaje que al resto del curso.',
  }),
  fila('priorizar', 'Discapacidad', 'Intelectual', 'priorizacion', 44),
  fila('funcional', 'Discapacidad', 'Intelectual', 'evaluacion', 43),
  fila('en-dos-bloques', 'TDAH', '', 'evaluacion', 93),
  fila('fragmentar', 'TDAH', '', 'organizacion', 90),
  fila('ubicacion', 'TDAH', '', 'acceso', 91),
  { id: 'general', ambito: 'general', tipo_nee: 'Otro', adaptacion: 'Para todo el curso.' },
]

const vacio = {
  tipo: '',
  subtipo: '',
  adaptacion: '',
  criterio: '',
  barrera: '',
  indicador: '',
  momento: '',
  responsable: '',
}

describe('primero el subtipo, después las barreras', () => {
  it('discapacidad pregunta cuál, en el orden de la guía', () => {
    expect(subtiposDe(BANCO, 'Discapacidad')).toEqual(['Visual', 'Auditiva', 'Intelectual'])
    expect(subtiposDe(BANCO, 'TDAH')).toEqual([])
  })

  it('sin subtipo elegido no ofrece barreras: mezclarlas es el error que se corrige', () => {
    expect(barrerasDe(BANCO, 'Discapacidad', '')).toEqual([])
  })

  it('un estudiante con discapacidad visual NUNCA recibe lengua de señas', () => {
    const e = elegirNecesidad(vacio, BANCO, { tipo: 'Discapacidad', subtipo: 'Visual' })
    expect(e.adaptacion).toContain('braille')
    expect(e.adaptacion).not.toContain('senas')
    expect(barrerasDe(BANCO, 'Discapacidad', 'visual').map((b) => b.id)).not.toContain('senas')
  })

  it('las barreras van en orden de mínima alteración, no de carga', () => {
    expect(barrerasDe(BANCO, 'TDAH').map((b) => b.id)).toEqual([
      'ubicacion',
      'fragmentar',
      'en-dos-bloques',
    ])
  })
})

describe('lo que se marca solo', () => {
  it('marca DOS barreras, no todo el banco', () => {
    const e = elegirNecesidad(vacio, BANCO, { tipo: 'Discapacidad', subtipo: 'Visual' })
    const marcadas = barrerasDe(BANCO, 'Discapacidad', 'Visual').filter((b) => barreraMarcada(e, b))
    expect(marcadas.map((b) => b.id)).toEqual(['braille', 'contraste'])
    // Cada una trae su barrera y su indicador: sin ellos no se puede comprobar.
    expect(e.barrera).toContain('Barrera braille.')
    expect(e.indicador).toContain('Indicador contraste.')
  })

  it('lo que cambia el alcance nunca viene marcado', () => {
    const sugs = barrerasDe(BANCO, 'Discapacidad', 'Intelectual')
    expect(preseleccion(sugs).map((s) => s.id)).toEqual(['funcional'])
  })

  it('sugiere quién la prepara y, si todo es de evaluación, el momento', () => {
    const e = elegirNecesidad(vacio, BANCO, { tipo: 'Discapacidad', subtipo: 'Intelectual' })
    expect(e.responsable).toBe('Maestra/o de aula')
    expect(e.momento).toBe('Evaluación')
  })

  it('no pisa lo que el maestro ya escribió', () => {
    const escrito = { ...vacio, adaptacion: 'Se sienta cerca de la ventana.' }
    const e = elegirNecesidad(escrito, BANCO, { tipo: 'TDAH' })
    expect(e.adaptacion).toBe('Se sienta cerca de la ventana.')
  })
})

describe('cambiar de opinión', () => {
  it('cambiar de subtipo retira las barreras del anterior y conserva lo escrito a mano', () => {
    let e = elegirNecesidad(vacio, BANCO, { tipo: 'Discapacidad', subtipo: 'Visual' })
    e = { ...e, adaptacion: `${e.adaptacion}\nSe sienta adelante.` }
    e = elegirNecesidad(e, BANCO, { tipo: 'Discapacidad', subtipo: 'Auditiva' })
    expect(e.adaptacion).not.toContain('braille')
    expect(e.adaptacion).toContain('Se sienta adelante.')
    // Como ya había texto propio, no se marcan barreras nuevas por encima.
    expect(e.adaptacion).not.toContain('senas')
  })

  it('desmarcar una barrera quita sus cuatro textos', () => {
    const sugs = barrerasDe(BANCO, 'TDAH')
    let e = elegirNecesidad(vacio, BANCO, { tipo: 'TDAH' })
    e = { ...e, ...alternarBarrera(e, sugs[0], sugs) }
    expect(e.adaptacion).not.toContain('ubicacion')
    expect(e.barrera).not.toContain('ubicacion')
    expect(e.adaptacion).toContain('fragmentar')
  })

  it('un criterio que comparten dos barreras marcadas se queda al quitar una', () => {
    const sugs = barrerasDe(BANCO, 'Discapacidad', 'Visual')
    const prueba = sugs.find((s) => s.id === 'prueba-accesible')
    const otra = { ...BANCO.find((s) => s.id === 'prueba-visual'), subtipo: 'Visual', id: 'otra' }
    let e = { ...vacio }
    e = { ...e, ...alternarBarrera(e, prueba, [prueba, otra]) }
    e = { ...e, ...alternarBarrera(e, otra, [prueba, otra]) }
    e = { ...e, ...alternarBarrera(e, prueba, [prueba, otra]) }
    expect(e.criterio).toBe('Se evalúa el mismo aprendizaje que al resto del curso.')
  })
})

describe('las adaptaciones de un área', () => {
  // Pedido del usuario (02-10-2026): en Educación Física la barrera está en la
  // cancha; las del aula («respuesta oral en vez de escrita») no le dicen nada.
  const banco = [
    fila('aula1', 'TDAH', '', 'acceso', 91, { area: '' }),
    fila('aula2', 'TDAH', '', 'organizacion', 90, { area: '' }),
    fila('ef1', 'TDAH', '', 'organizacion', 230, { area: 'Educación Física' }),
    fila('ef2', 'TDAH', '', 'metodologia', 231, { area: 'Educación Física' }),
  ]

  it('las de Educación Física sólo salen en su PDC', () => {
    const ids = (areas) => barrerasDe(banco, 'TDAH', '', { areas }).map((b) => b.id)
    expect(ids(['Matemática'])).toEqual(['aula1', 'aula2'])
    expect(ids(['Educación Física y Deportes'])).toEqual(['aula1', 'aula2', 'ef1', 'ef2'])
    expect(ids([])).toEqual(['aula1', 'aula2'])
  })

  it('en su PDC se marcan primero las de la cancha', () => {
    const e = elegirNecesidad({ adaptacion: '', criterio: '' }, banco, {
      tipo: 'TDAH',
      areas: ['Educación Física y Deportes'],
    })
    const marcadas = banco.filter((b) => barreraMarcada(e, b)).map((b) => b.id)
    expect(marcadas).toEqual(['ef1', 'ef2'])
    expect(
      preseleccion(barrerasDe(banco, 'TDAH', '', { areas: ['Matemática'] })).map((b) => b.id),
    ).toEqual(['aula1', 'aula2'])
  })
})

describe('las del área en un PDC de varias áreas', () => {
  // Auditoría del 02-10-2026: en un PDC de Primaria con cinco áreas, las de la
  // cancha no deben marcarse antes que las del aula.
  const banco = [
    fila('aula1', 'TDAH', '', 'acceso', 91, { area: '' }),
    fila('aula2', 'TDAH', '', 'organizacion', 90, { area: '' }),
    fila('ef1', 'TDAH', '', 'organizacion', 230, { area: 'Educación Física' }),
  ]
  it('con varias áreas manda la mínima alteración, no el área', () => {
    const e = elegirNecesidad({ adaptacion: '', criterio: '' }, banco, {
      tipo: 'TDAH',
      areas: ['Matemática', 'Educación Física y Deportes'],
    })
    expect(banco.filter((b) => barreraMarcada(e, b)).map((b) => b.id)).toEqual(['aula1', 'aula2'])
  })
})
