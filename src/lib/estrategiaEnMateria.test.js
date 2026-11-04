import { describe, expect, it } from 'vitest'
import { APRENDIZAJES, CONTEXTO, ENCAJAN, PLANTILLAS } from './estrategiaEnMateriaDatos.js'
import {
  PREFIJO_ACTIVIDAD,
  PREFIJO_GRUPOS,
  actividadesEstrategia,
  claveMateriaEstrategia,
  estrategiaDeArea,
  familiaDe,
  opcionesPara,
  sinLineasEstrategia,
} from './estrategiaEnMateria.js'
import { areaAFormato, cupoCriterios } from './pdcFormato.js'

const semana = (titulo, practica = 'Cantamos la canción.') => ({
  contenido: { id: titulo, titulo },
  secuencia: {
    practica: { texto: practica },
    teoria: { texto: 'Reconocemos la estrofa y el coro.' },
    produccion: { texto: 'Presentamos la canción.' },
    valoracion: { texto: 'Valoramos el canto en la comunidad.' },
    criterios: [
      { dimension: 'SER', texto: 'Respeta el turno.' },
      { dimension: 'SABER', texto: 'Identifica la estrofa.' },
      { dimension: 'HACER', texto: 'Canta siguiendo el pulso.' },
    ],
  },
  periodos: 2,
})
const areaMusica = (estrategia) => ({
  area: 'Educación Musical',
  objetivo: { texto: 'Objetivo' },
  semanas: ['La canción y sus partes', 'El pulso', 'Canciones de mi comunidad', 'Instrumentos'].map(
    (t) => semana(t),
  ),
  ...(estrategia ? { estrategia } : {}),
})
const ctx = { nivel: 'Primaria Comunitaria Vocacional', grado: '2°', periodosSemana: 2 }

describe('Estrategia Nacional desde la materia', () => {
  it('trae los 72 aprendizajes fundamentales del Anexo 1 (Primaria, Mat y CyL)', () => {
    expect(APRENDIZAJES).toHaveLength(72)
    for (const g of [1, 2, 3, 4, 5, 6]) {
      expect(APRENDIZAJES.filter(([id]) => id.startsWith(`mat-${g}-`))).toHaveLength(6)
      expect(APRENDIZAJES.filter(([id]) => id.startsWith(`cyl-${g}-`))).toHaveLength(6)
    }
  })

  it('sólo aplica en Primaria: Secundaria no tiene Estrategia e Inicial no tiene Anexo 1 por materia', () => {
    expect(
      claveMateriaEstrategia({ nivel: 'Primaria', area: 'Educación Musical', grado: '2°' }),
    ).toBe('mus')
    expect(
      claveMateriaEstrategia({ nivel: 'Secundaria', area: 'Matemática', grado: '2°' }),
    ).toBeNull()
    expect(claveMateriaEstrategia({ nivel: 'Inicial', area: 'Matemática', grado: '1°' })).toBeNull()
    expect(
      claveMateriaEstrategia({ nivel: 'Primaria', area: 'Lengua Originaria', grado: '2°' }),
    ).toBeNull()
  })

  it('cada materia × cada aprendizaje × cada grado da cuatro actividades completas', () => {
    for (const clave of Object.keys(CONTEXTO)) {
      for (const [id] of APRENDIZAJES) {
        const r = actividadesEstrategia({
          clave,
          id,
          temas: ['Tema uno', 'Tema dos', '', 'Tema cuatro'],
        })
        expect(r.actividades).toHaveLength(4)
        for (const t of [...r.actividades, r.apoyo, r.criterio]) {
          expect(t, `${clave} ${id}`).toMatch(/\S/)
          expect(t, `${clave} ${id}`).not.toMatch(/undefined|null|\$\{/)
        }
      }
    }
    expect(Object.keys(PLANTILLAS).sort()).toEqual(
      ['cl', 'co', 'dat', 'eo', 'fig', 'fl', 'go', 'med', 'num', 'pat', 'pt'].sort(),
    )
  })

  it('agrupa los aprendizajes por tipo', () => {
    expect(familiaDe('cyl-2-fl-f0')).toBe('fl')
    expect(familiaDe('mat-3-n-f0')).toBe('num')
    expect(familiaDe('mat-2-g-f0')).toBe('fig')
    expect(familiaDe('mat-2-g-f1')).toBe('med')
    expect(familiaDe('mat-6-g-f0')).toBe('med')
    expect(familiaDe('mat-2-e-f0')).toBe('pat')
    expect(familiaDe('mat-2-e-f1')).toBe('dat')
  })

  it('ofrece primero lo que encaja con la materia y deja elegir todo el grado', () => {
    const { encajan, demas } = opcionesPara({ clave: 'mus', grado: '2°' })
    expect(encajan[0].id).toBe('cyl-2-fl-f0')
    expect(encajan.length + demas.length).toBe(12)
    for (const clave of Object.keys(ENCAJAN)) expect(CONTEXTO[clave]).toBeTruthy()
  })

  it('rotula la actividad como ARTICULADA a la Estrategia y nombra el aprendizaje del Anexo 1', () => {
    const r = estrategiaDeArea(
      areaMusica({ id: 'cyl-2-fl-f0', momento: 'practica', semanas: [0, 1, 2, 3] }),
      ctx,
    )
    const [linea, grupos] = r.porSemana[0].lineas
    expect(linea.startsWith(PREFIJO_ACTIVIDAD)).toBe(true)
    expect(linea).toContain(
      'Lectura de textos cortos con fluidez (Anexo 1, Comunicación y Lenguajes 2.°)',
    )
    expect(grupos.startsWith(PREFIJO_GRUPOS)).toBe(true)
    // La atención por grupos va una sola vez.
    expect(r.porSemana[1].lineas).toHaveLength(1)
  })

  it('mete la actividad en el momento elegido y sólo en las semanas elegidas', () => {
    const f = areaAFormato(
      areaMusica({ id: 'cyl-2-fl-f0', momento: 'teoria', semanas: [0, 2] }),
      ctx,
    )
    const [s1, s2, s3] = f.semanas
    expect(s1.momentos).toMatch(/Reconocemos la estrofa y el coro\.\nActividad articulada/)
    expect(s2.momentos).not.toContain(PREFIJO_ACTIVIDAD)
    expect(s3.momentos).toContain(PREFIJO_ACTIVIDAD)
  })

  it('el criterio va aparte y no ocupa el cupo de SER/SABER/HACER', () => {
    const sin = areaAFormato(areaMusica(), ctx)
    const con = areaAFormato(
      areaMusica({ id: 'cyl-2-fl-f0', momento: 'practica', semanas: [0, 1, 2, 3] }),
      ctx,
    )
    expect(con.criterios.ser).toEqual(sin.criterios.ser)
    expect(con.criterios.saber).toEqual(sin.criterios.saber)
    expect(con.criterios.hacer).toEqual(sin.criterios.hacer)
    expect(con.criterios.hacer.length).toBeLessThanOrEqual(cupoCriterios(2).HACER)
    expect(con.criterios.verificacion).toHaveLength(1)
    expect(con.criterios.verificacion[0]).toMatch(/\(Logrado \/ En proceso \/ No logrado\)$/)
    expect(sin.criterios.verificacion).toBeUndefined()
  })

  it('un PDC reabierto no repite la actividad y se puede quitar', () => {
    const est = { id: 'cyl-2-fl-f0', momento: 'practica', semanas: [0, 1, 2, 3] }
    const guardada = areaAFormato(areaMusica(est), ctx)
    // Como lo reconstruye clonarPDC: todo el texto en la Práctica.
    const reabierta = {
      area: guardada.area,
      estrategia: guardada.estrategia,
      semanas: guardada.semanas.map((s, i) => ({
        ...semana(areaMusica().semanas[i].contenido.titulo, s.momentos),
        secuencia: { practica: { texto: s.momentos }, criterios: [] },
      })),
    }
    const otraVez = areaAFormato(reabierta, ctx)
    expect(otraVez.semanas[0].momentos.split(PREFIJO_ACTIVIDAD)).toHaveLength(2)
    const { estrategia: _quitada, ...sinEstrategia } = reabierta
    const quitada = areaAFormato(sinEstrategia, ctx)
    expect(quitada.semanas[0].momentos).not.toContain(PREFIJO_ACTIVIDAD)
    expect(quitada.semanas[0].momentos).not.toContain(PREFIJO_GRUPOS)
  })

  it('quita sólo sus propias líneas', () => {
    expect(sinLineasEstrategia(`Cantamos.\n${PREFIJO_ACTIVIDAD} · x: y\n${PREFIJO_GRUPOS} z`)).toBe(
      'Cantamos.',
    )
  })

  it('escribe la actividad con el tema de cada semana', () => {
    const r = actividadesEstrategia({
      clave: 'cn',
      id: 'cyl-2-cl-f0',
      temas: ['Ciclo de vida de las plantas', 'Ciclo de vida de los animales', 'B', 'C'],
    })
    expect(r.actividades[0]).toContain('un texto corto sobre ciclo de vida de las plantas')
    expect(r.actividades[1]).toContain('ciclo de vida de los animales')
  })
})
