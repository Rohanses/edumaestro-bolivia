import { beforeAll, describe, expect, it } from 'vitest'
import {
  CAPACIDADES,
  actividadParaEstacion,
  actividadesDe,
  cargarTransversal,
  codigoTransversal,
  conTema,
  esTransversal,
  mensajeFamiliaTransversal,
  tieneTransversal,
  transversalParaPdc,
  transversalesDe,
} from './bancoTransversal.js'
import { actividadDeCasa, filasDeCodigos } from './familia.js'
import { BANCO_TRANSVERSAL } from './bancoTransversalDatos.js'

beforeAll(() => cargarTransversal())

describe('el banco transversal del documento del usuario', () => {
  it('trae las 390 actividades: Inicial 2 años y Primaria 6 grados en 4 materias', () => {
    expect(BANCO_TRANSVERSAL).toHaveLength(390)
    expect(BANCO_TRANSVERSAL.filter((a) => a.materia === 'ini')).toHaveLength(30)
    for (const m of ['cyl', 'mat', 'cn', 'cs']) expect(BANCO_TRANSVERSAL.filter((a) => a.materia === m)).toHaveLength(90)
    expect(new Set(BANCO_TRANSVERSAL.map((a) => a.id)).size).toBe(390)
  })

  it('cada capacidad es una escalera de tres: apoyo guiado, consolidación, profundización', () => {
    for (const clave of ['ini', 'cyl', 'mat', 'cn', 'cs']) {
      const grados = clave === 'ini' ? [1, 2] : [1, 2, 3, 4, 5, 6]
      for (const g of grados)
        for (const c of CAPACIDADES) {
          const a = actividadesDe({ clave, grado: `${g}°`, capacidad: c.id })
          expect(a.map((x) => x.apoyo), `${clave} ${g} ${c.id}`).toEqual(['Apoyo guiado', 'Consolidación', 'Profundización'])
        }
    }
  })

  it('sólo cubre Inicial y las 4 materias del documento', () => {
    expect(tieneTransversal('mat')).toBe(true)
    expect(tieneTransversal('ini')).toBe(true)
    expect(tieneTransversal('mus')).toBe(false)
  })
})

describe('integrado al tema del PDC', () => {
  it('reescribe la actividad con el tema que el curso avanza', () => {
    const [a] = actividadesDe({ clave: 'mat', grado: '3°', capacidad: 'lect' })
    expect(a.pasos).toContain(a.contenido)
    const x = conTema(a, 'La multiplicación por dos cifras')
    expect(x.pasos).toContain('la multiplicación por dos cifras')
    expect(x.pasos).not.toContain(a.contenido)
    // Sin tema, queda como en el documento.
    expect(conTema(a, '').pasos).toBe(a.pasos)
  })

  it('guarda una copia con el tema, la capacidad y las tres actividades', () => {
    const f = transversalParaPdc({ clave: 'cn', materia: 'Ciencias Naturales', grado: '4°', capacidad: 'inda', tema: 'El ciclo del agua' })
    expect(f).toMatchObject({ tipo: 'transversal', clave: 'cn', grado: 4, capacidadNombre: 'Indagación científica', tema: 'el ciclo del agua' })
    expect(f.actividades).toHaveLength(3)
    expect(f.actividades.every((a) => a.pasos.includes('el ciclo del agua'))).toBe(true)
    // Otro tema u otra capacidad es otro elemento; el mismo, no se repite.
    expect(transversalParaPdc({ clave: 'cn', materia: 'x', grado: '4°', capacidad: 'inda', tema: 'El ciclo del agua' }).id).toBe(f.id)
    expect(transversalParaPdc({ clave: 'cn', materia: 'x', grado: '4°', capacidad: 'oral', tema: 'El ciclo del agua' }).id).not.toBe(f.id)
  })

  it('a cada familia le toca el peldaño de la marca de su hijo', () => {
    const f = transversalParaPdc({ clave: 'mat', materia: 'Matemática', grado: '2°', capacidad: 'mate', tema: 'La sustracción' })
    expect(actividadParaEstacion(f, 'N').apoyo).toBe('Apoyo guiado')
    expect(actividadParaEstacion(f, 'P').apoyo).toBe('Consolidación')
    expect(actividadParaEstacion(f, 'L').apoyo).toBe('Profundización')
    expect(actividadParaEstacion(f, null).apoyo).toBe('Consolidación')
  })
})

describe('en la casa (Espacio familia)', () => {
  // Después de que el banco se bajó (beforeAll de arriba).
  let f
  beforeAll(() => {
    f = transversalParaPdc({ clave: 'cn', materia: 'Ciencias Naturales', grado: '4°', capacidad: 'lect', tema: 'El ciclo del agua' })
  })

  it('el código guarda la actividad del peldaño y el tema del curso', () => {
    const c = codigoTransversal(f, 'N')
    expect(c.ind_id).toBe(`tr:${f.actividades[0].id}`)
    expect(c.indicador).toBe('Lectura y comprensión: el ciclo del agua')
    expect(esTransversal(c.ind_id)).toBe(true)
    expect(esTransversal('mat-3-n-f0')).toBe(false)
  })

  it('la familia lee la actividad escrita con el tema, no con el ejemplo del documento', () => {
    const c = codigoTransversal(f, 'L')
    const a = actividadDeCasa({ areaClave: 'cn', indId: c.ind_id, nivel: 'L', indicador: c.indicador })
    expect(a.completa).toBe(true)
    expect(a.titulo).toBe(f.actividades[2].titulo)
    expect(a.explicar.join(' ')).toContain('el ciclo del agua')
    expect(a.preparar).toContain('el ciclo del agua')
    expect(a.minutos).toBeGreaterThan(0)
  })

  it('la fila de cada estudiante lleva el área de la actividad y su peldaño', () => {
    const marcas = { Ana: 'N', Beto: '' }
    const filas = filasDeCodigos({
      curso: { id: 'c1', label: '4° A', grade: '4°' },
      estudiantes: [{ name: 'Ana' }, { name: 'Beto' }],
      claves: new Map([[{ name: 'x' }, 'x']]),
      areaClave: 'mat',
      indicador: { id: 'mat-4-x', texto: 'otro' },
      item: f,
      nivelDe: (s) => marcas[s.name],
      aleatorio: (() => {
        let i = 0
        return () => ((i += 7) % 31) / 31
      })(),
    })
    expect(filas.map((r) => r.area_clave)).toEqual(['cn', 'cn'])
    expect(filas[0].ind_id).toBe(`tr:${f.actividades[0].id}`)
    // Sin marca, consolidación.
    expect(filas[1].ind_id).toBe(`tr:${f.actividades[1].id}`)
    expect(filas[1].nivel).toBe(null)
  })

  it('el mensaje de WhatsApp nombra la materia, el tema y la capacidad', () => {
    const m = mensajeFamiliaTransversal({ nombre: 'ANA PEREZ', item: f, nivel: 'P', maestro: 'Prof. Rosa' })
    expect(m).toContain('Ana Perez')
    expect(m).toContain('Ciencias Naturales estamos viendo el ciclo del agua')
    expect(m).toContain('lectura y comprensión')
    expect(m).toContain(f.actividades[1].titulo)
  })

  it('reúne las actividades de los PDC del trimestre sin repetir', () => {
    const pdcs = [
      { formato_salida: { fortalecimiento: [f, { tipo: 'objetivo', id: 'x' }] } },
      { formato_salida: { fortalecimiento: [f] } },
      { formato_salida: null },
    ]
    expect(transversalesDe(pdcs).map((x) => x.id)).toEqual([f.id])
  })
})
