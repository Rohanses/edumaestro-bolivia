import { describe, expect, it } from 'vitest'
import { claveEstudiante } from './asistenciaCuaderno.js'
import {
  cursosDeTodasLasUnidades,
  cursosDelPdc,
  listaConNee,
  necesidadesParaPdc,
  adaptacionesDelCuaderno,
  nombreNecesidad,
  ponerNee,
  quitarNee,
  adaptacionDelDia,
  ponerSeguimiento,
  resumenSeguimiento,
  paralelosDelGrado,
  pdcCubre,
  adaptacionesQueFaltan,
} from './neeCuaderno.js'

const curso = (id, grade, parallel, nombres, level = 'Primaria') => ({
  id,
  label: `${level} ${grade}° ${parallel}`,
  level,
  grade,
  parallel,
  students: nombres.map((name) => ({ name, rude: '' })),
})
const c5a = curso('c5a', '5', 'A', ['APAZA ANA', 'BLANCO LUIS', 'CHOQUE EVA'])
const c5b = curso('c5b', '5', 'B', ['DIAZ JUAN'])
const c6a = curso('c6a', '6', 'A', ['FLORES RUTH'])
const clave = (i, c = c5a) => claveEstudiante(c.students[i], c)

describe('la lista de estudiantes con necesidades educativas', () => {
  it('se marca, se corrige y se quita sin tocar a los demás', () => {
    let nee = ponerNee({}, { cursoId: 'c5a', clave: clave(1), datos: { tipo: 'TDAH' } })
    nee = ponerNee(nee, {
      cursoId: 'c5a',
      clave: clave(2),
      datos: { tipo: 'Discapacidad', subtipo: 'Visual' },
    })
    nee = ponerNee(nee, { cursoId: 'c5a', clave: clave(1), datos: { apoyo: 'Se sienta adelante' } })
    expect(nee.c5a[clave(1)]).toEqual({ tipo: 'TDAH', apoyo: 'Se sienta adelante' })
    nee = quitarNee(nee, { cursoId: 'c5a', clave: clave(1) })
    expect(Object.keys(nee.c5a)).toEqual([clave(2)])
  })

  it('sale por curso, en el orden de la lista y con su número', () => {
    const nee = { c5a: { [clave(2)]: { tipo: 'TEA' }, [clave(0)]: { tipo: 'TDAH' } } }
    const [bloque] = listaConNee({ grupos: [c5a, c5b], nee, claveDe: claveEstudiante })
    expect(bloque.curso.id).toBe('c5a')
    expect(bloque.estudiantes.map((e) => [e.numero, e.nombre])).toEqual([
      [1, 'APAZA ANA'],
      [3, 'CHOQUE EVA'],
    ])
  })

  it('la necesidad se nombra por categoría, con lo escrito en «Otro»', () => {
    expect(nombreNecesidad({ tipo: 'Discapacidad', subtipo: 'Visual' })).toBe(
      'Discapacidad · Visual',
    )
    expect(nombreNecesidad({ tipo: 'Otro', tipoOtro: 'Migración reciente' })).toBe(
      'Migración reciente',
    )
  })
})

describe('del cuaderno al PDC', () => {
  it('el PDC de 5° A trae sólo 5° A; el de 5° sin paralelo, todos los 5°', () => {
    expect(
      cursosDelPdc([c5a, c5b, c6a], { nivel: 'Primaria', grado: '5°', paralelo: 'A' }),
    ).toEqual([c5a])
    expect(cursosDelPdc([c5a, c5b, c6a], { nivel: 'Primaria', grado: '5°' })).toEqual([c5a, c5b])
    expect(cursosDelPdc([c5a], { nivel: 'Secundaria', grado: '5°' })).toEqual([])
    // Un PDC para varios paralelos (05-10-2026).
    expect(
      cursosDelPdc([c5a, c5b, c6a], { nivel: 'Primaria', grado: '5°', paralelo: 'A, B' }),
    ).toEqual([c5a, c5b])
  })

  it('al PDC pasa la necesidad y el apoyo, NUNCA el nombre (el PDC se entrega)', () => {
    const nee = { [clave(2)]: { tipo: 'Discapacidad', subtipo: 'Visual', apoyo: 'Letra grande' } }
    const r = necesidadesParaPdc({
      cursos: [{ curso: c5a, nee }],
      claveDe: claveEstudiante,
      pdc: { nivel: 'Primaria', grado: '5°', paralelo: 'A' },
    })
    expect(r).toEqual([
      {
        curso: 'Primaria 5° A',
        tipo: 'Discapacidad',
        subtipo: 'Visual',
        tipoOtro: '',
        apoyo: 'Letra grande',
        alcance: 'significativa',
      },
    ])
    expect(JSON.stringify(r)).not.toContain('CHOQUE')
  })

  it('dos unidades con el mismo curso no se pisan las necesidades', () => {
    const otra = curso('c5a', '5', 'A', ['GOMEZ PIA'])
    const estado = {
      config: { institucion: 'U.E. Bolívar' },
      data: { groups: [c5a] },
      nee: { c5a: { [clave(0)]: { tipo: 'TDAH' } } },
      unidades: {
        otras: {
          u2: {
            nombre: 'U.E. Junín',
            estado: {
              data: { groups: [otra] },
              nee: { c5a: { [claveEstudiante(otra.students[0], otra)]: { tipo: 'TEA' } } },
            },
          },
        },
      },
    }
    const r = necesidadesParaPdc({
      cursos: cursosDeTodasLasUnidades(estado),
      claveDe: claveEstudiante,
      pdc: { nivel: 'Primaria', grado: '5°', paralelo: 'A' },
    })
    expect(r.map((x) => [x.tipo, x.curso])).toEqual([
      ['TDAH', 'Primaria 5° A · U.E. Bolívar'],
      ['TEA', 'Primaria 5° A · U.E. Junín'],
    ])
  })
})

describe('el PDC trae del cuaderno las adaptaciones', () => {
  const vacio = () => ({
    contenido: '',
    tipo: '',
    subtipo: '',
    tipoOtro: '',
    adaptacion: '',
    criterio: '',
  })

  it('los significativos: UNA fila por necesidad, con cuántos son y los apoyos de todos', () => {
    const { significativas, general } = adaptacionesDelCuaderno(
      [
        { tipo: 'TDAH', subtipo: '', apoyo: 'Se sienta adelante' },
        { tipo: 'TDAH', subtipo: '', apoyo: 'Consignas cortas' },
        { tipo: 'TDAH', subtipo: '', apoyo: 'se sienta adelante' },
        { tipo: 'Otro', tipoOtro: 'Hospitalización', apoyo: '' },
      ],
      { banco: [], temas: 'Voleibol · Fútbol', vacio },
    )
    expect(general).toBe('')
    expect(significativas).toHaveLength(2)
    expect(significativas[0]).toMatchObject({
      tipo: 'TDAH',
      cantidad: 3,
      adaptacion: 'Se sienta adelante; Consignas cortas',
      contenido: 'Voleibol · Fútbol',
      origen: 'cuaderno',
    })
    expect(significativas[1]).toMatchObject({
      tipo: 'Otro',
      tipoOtro: 'Hospitalización',
      cantidad: 1,
      adaptacion: '',
    })
  })

  it('los de sólo acceso van a la adaptación de TODO el curso, no a la tabla', () => {
    const { significativas, general } = adaptacionesDelCuaderno(
      [
        { tipo: 'Discapacidad', subtipo: 'Visual', apoyo: 'Letra grande', alcance: 'acceso' },
        { tipo: 'Discapacidad', subtipo: 'Visual', apoyo: 'Adelante', alcance: 'acceso' },
        { tipo: 'TDAH', apoyo: '', alcance: 'acceso' },
        { tipo: 'Dificultad de aprendizaje', subtipo: 'Dislexia', alcance: 'significativa' },
      ],
      { banco: [], temas: '', vacio },
    )
    expect(significativas.map((e) => e.tipo)).toEqual(['Dificultad de aprendizaje'])
    expect(general).toBe(
      'Apoyos de acceso —\n' +
        'Discapacidad visual (2 estudiantes): Letra grande; Adelante.\n' +
        'TDAH (1 estudiante): apoyos de acceso.',
    )
  })
})

describe('la ficha 🧩 en la clase', () => {
  const pdc1 = {
    adaptaciones: {
      general: 'Trabajo en parejas',
      significativas: [
        {
          tipo: 'Discapacidad',
          subtipo: 'Auditiva',
          adaptacion: 'Consignas escritas en la pizarra',
        },
        {
          tipo: 'Discapacidad',
          subtipo: 'Visual',
          adaptacion: 'Material en letra grande',
          criterio: 'Lee con lupa',
        },
      ],
    },
  }
  const pdc2 = { adaptaciones: { general: '', significativas: [] } }
  const plan = {
    porNumero: { 1: pdc1, 2: pdc2 },
    avance: [
      { num: 1, semana: 1, fechas: ['2026-10-01', '2026-10-02'] },
      { num: 2, semana: 1, fechas: ['2026-10-20'] },
    ],
  }
  const visual = { tipo: 'Discapacidad', subtipo: 'Visual' }

  it('trae la adaptación del PDC de ESA fecha y de SU necesidad, no la de otro subtipo', () => {
    expect(adaptacionDelDia({ plan, fecha: '2026-10-02', necesidad: visual })).toMatchObject({
      adaptacion: 'Material en letra grande',
      criterio: 'Lee con lupa',
    })
  })

  it('sin una para su necesidad queda la general del curso; sin nada, null', () => {
    const r = adaptacionDelDia({ plan, fecha: '2026-10-01', necesidad: { tipo: 'TDAH' } })
    expect(r).toMatchObject({ adaptacion: '', general: 'Trabajo en parejas' })
    expect(adaptacionDelDia({ plan, fecha: '2026-10-20', necesidad: visual })).toBeNull()
    expect(adaptacionDelDia({ plan: null, fecha: '2026-10-01', necesidad: visual })).toBeNull()
  })

  it('el seguimiento se anota por clase, se borra al vaciarlo y NUNCA pasa al PDC', () => {
    let nee = ponerNee(
      {},
      { cursoId: 'c5a', clave: clave(0), datos: { ...visual, apoyo: 'Adelante' } },
    )
    nee = ponerSeguimiento(nee, {
      cursoId: 'c5a',
      clave: clave(0),
      fecha: '2026-10-01',
      resultado: 'bien',
    })
    nee = ponerSeguimiento(nee, {
      cursoId: 'c5a',
      clave: clave(0),
      fecha: '2026-10-02',
      resultado: 'no',
      nota: 'Se cansó',
    })
    nee = ponerSeguimiento(nee, {
      cursoId: 'c5a',
      clave: clave(0),
      fecha: '2026-10-02',
      nota: 'Se cansó rápido',
    })
    const r = resumenSeguimiento(nee.c5a[clave(0)])
    expect(r).toMatchObject({ bien: 1, medias: 0, no: 1, clases: 2 })
    expect(r.ultima).toMatchObject({
      fecha: '2026-10-02',
      resultado: 'no',
      nota: 'Se cansó rápido',
    })

    nee = ponerSeguimiento(nee, {
      cursoId: 'c5a',
      clave: clave(0),
      fecha: '2026-10-01',
      resultado: '',
    })
    expect(Object.keys(nee.c5a[clave(0)].seguimiento)).toEqual(['2026-10-02'])

    const alPdc = necesidadesParaPdc({
      cursos: [{ curso: c5a, nee: nee.c5a, unidad: '' }],
      claveDe: claveEstudiante,
      pdc: { nivel: 'Primaria', grado: '5', paralelo: 'A' },
    })
    expect(JSON.stringify(alPdc)).not.toMatch(/Se cansó|APAZA|seguimiento/)
  })

  it('a quien sólo necesita acceso le muestra la general, no la fila de otro', () => {
    const r = adaptacionDelDia({
      plan,
      fecha: '2026-10-01',
      necesidad: { ...visual, alcance: 'acceso' },
    })
    expect(r).toMatchObject({ adaptacion: '', general: 'Trabajo en parejas' })
  })

  it('a quien no está marcado no se le anota seguimiento', () => {
    const nee = ponerSeguimiento(
      {},
      { cursoId: 'c5a', clave: clave(1), fecha: '2026-10-01', resultado: 'bien' },
    )
    expect(nee).toEqual({})
  })
})

describe('los que trabajan a distancia, en el PDC', () => {
  const estado = {
    data: { groups: [c5a] },
    nee: { c5a: { [clave(0)]: { tipo: 'TDAH' } } },
    ausencias: {
      c5a: {
        [clave(1)]: { motivo: 'salud', desde: '2026-10-05', hasta: '2026-10-30' },
        [clave(2)]: { motivo: 'viaje', desde: '2026-08-01', hasta: '2026-08-20' },
      },
    },
  }
  const pdc = { nivel: 'Primaria', grado: '5°', paralelo: 'A' }

  it('entran sólo los que faltan en las fechas del PDC, sin motivo ni nombre', () => {
    const r = necesidadesParaPdc({
      cursos: cursosDeTodasLasUnidades(estado),
      claveDe: claveEstudiante,
      pdc,
      ventana: { desde: '2026-10-01', hasta: '2026-10-31' },
    })
    expect(r.map((x) => [x.tipo, Boolean(x.ausencia)])).toEqual([
      ['TDAH', false],
      ['Situación temporal', true],
    ])
    expect(r[1].reducida).toBe(true)
    expect(JSON.stringify(r)).not.toMatch(/salud|BLANCO|2026-10-05/)
  })

  it('sin las fechas del PDC no entra ninguna ausencia', () => {
    const r = necesidadesParaPdc({
      cursos: cursosDeTodasLasUnidades(estado),
      claveDe: claveEstudiante,
      pdc,
    })
    expect(r.map((x) => x.tipo)).toEqual(['TDAH'])
  })

  it('una fila para todos, con su trabajo a distancia, y al final de la tabla', () => {
    const { significativas } = adaptacionesDelCuaderno(
      [
        { tipo: 'Situación temporal', ausencia: true, reducida: false },
        { tipo: 'TDAH' },
        { tipo: 'Situación temporal', ausencia: true, reducida: false },
        { tipo: 'Discapacidad', subtipo: 'Visual' },
      ],
      { banco: [], temas: 'Fracciones', vacio: () => ({ contenido: '', tipo: '', subtipo: '' }) },
    )
    expect(significativas.map((e) => [e.tipo, e.cantidad])).toEqual([
      ['Discapacidad', 1],
      ['TDAH', 1],
      ['Situación temporal', 2],
    ])
    const fila = significativas[2]
    expect(fila.adaptacion).toContain('Continuidad a distancia')
    expect(fila.adaptacion).not.toContain('reposo')
    expect(fila.contenido).toBe('Fracciones')
  })
})

describe('paralelos del grado en el cuaderno', () => {
  const grupo = (id, grade, parallel, level = 'Primaria Comunitaria Vocacional') => ({
    id,
    grade,
    parallel,
    level,
    students: [],
  })
  it('trae los paralelos del grado, de todas las unidades, sin repetir', () => {
    const estado = {
      data: { groups: [grupo('1', '4°', 'C'), grupo('2', '4°', 'A'), grupo('3', '5°', 'B')] },
      unidades: {
        otras: {
          u2: {
            nombre: 'Otra',
            estado: { data: { groups: [grupo('4', '4°', 'B'), grupo('5', '4°', 'A')] } },
          },
        },
      },
    }
    expect(paralelosDelGrado(estado, { nivel: 'Primaria', grado: '4°' })).toEqual(['A', 'B', 'C'])
    expect(paralelosDelGrado(estado, { nivel: 'Secundaria', grado: '4°' })).toEqual([])
    expect(paralelosDelGrado(null, { nivel: 'Primaria', grado: '4°' })).toEqual([])
  })
})

describe('adaptaciones con un mismo PDC para los paralelos', () => {
  const auditiva = { tipo: 'Discapacidad', subtipo: 'Auditiva', alcance: 'significativa' }
  const visual = { tipo: 'Discapacidad', subtipo: 'Visual', alcance: 'significativa' }
  const lentes = { tipo: 'Discapacidad', subtipo: 'Visual', alcance: 'acceso' }
  const pdcA = {
    id: 'p1',
    adaptaciones: {
      general: '',
      significativas: [{ tipo: 'Discapacidad', subtipo: 'Visual', adaptacion: 'Letra grande.' }],
    },
  }

  it('el PDC cubre una necesidad si trae una fila de su tipo y subtipo', () => {
    expect(pdcCubre(pdcA, visual)).toBe(true)
    expect(pdcCubre(pdcA, auditiva)).toBe(false)
    expect(pdcCubre({ adaptaciones: { general: 'Ubicarlo adelante.' } }, lentes)).toBe(true)
    expect(pdcCubre({ adaptaciones: { general: '' } }, lentes)).toBe(false)
  })

  it('dice qué paralelo tiene necesidades que el PDC del A no cubre, sin nombres', () => {
    const cursos = [
      { id: 'a', label: '4° A', students: [{ name: 'ANA' }] },
      { id: 'b', label: '4° B', students: [{ name: 'LUIS' }, { name: 'EVA' }] },
    ]
    const nee = { a: { ANA: visual }, b: { LUIS: auditiva, EVA: auditiva } }
    const planes = { a: { t3: { elegidos: { 2: pdcA } } }, b: { t3: { elegidos: { 2: pdcA } } } }
    const r = adaptacionesQueFaltan({
      grupo: { cursos },
      planes,
      periodos: [{ id: 't3' }],
      nee,
      claveDe: (s) => s.name,
    })
    expect(r).toHaveLength(1)
    expect(r[0].num).toBe(2)
    expect(r[0].faltan).toEqual([{ curso: '4° B', necesidad: expect.any(String), cuantos: 2 }])
    expect(JSON.stringify(r[0].faltan)).not.toMatch(/LUIS|EVA/)
  })
})
