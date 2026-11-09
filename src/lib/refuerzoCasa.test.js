import { describe, expect, it } from 'vitest'
import { APRENDIZAJES } from './familiaAprendizajesIndice.js'
import { modoDe, recortarHistorial } from './juegosFamilia/escalera.js'
import {
  cerrarPruebaCierre,
  pruebaDeCierre,
  tocaPruebaCierre,
} from './juegosFamilia/pruebaInicio.js'
import {
  aprendizajesParaEnviar,
  aprendizajeDeId,
  conJuego,
  encargoDelCurso,
  entraEnEncargo,
  encargoGratis,
  esAprendizaje,
  eventosDelRecorrido,
  mensajeGrupo,
  recorridoDe,
  resumenRefuerzo,
  sigueNecesitando,
} from './refuerzoCasa.js'

const inicio = { fecha: '2026-10-02', nivel: 'N', inicio: true, tipo: 'inicio', prueba: { N: [1, 2], P: [0, 2], L: [0, 2] } }

describe('refuerzo en casa', () => {
  it('conJuego coincide con los juegos que de verdad existen', () => {
    for (const a of APRENDIZAJES.filter((x) => x.nivel === 'Primaria'))
      expect(conJuego(a.id), a.id).toBe(modoDe(a.id) === 'juego')
  })

  it('reconoce ids del Anexo 1 y no los indicadores del Anexo 2', () => {
    expect(esAprendizaje('mat-3-n-f0')).toBe(true)
    expect(esAprendizaje('ini-1-mo-i0')).toBe(true)
    expect(esAprendizaje('mat-3-n0')).toBe(false)
    expect(aprendizajesParaEnviar('mat', 3).filter((a) => !a.general)).toHaveLength(6)
  })

  it('el aprendizaje del curso es el más repetido de sus códigos', () => {
    expect(
      encargoDelCurso([{ ind_id: 'mat-3-n0' }, { ind_id: 'mat-3-n-f1' }, { ind_id: 'mat-3-n-f1' }, { ind_id: 'mat-3-n-f0' }]),
    ).toBe('mat-3-n-f1')
    expect(encargoDelCurso([{ ind_id: 'mat-3-n0' }])).toBe('')
  })

  it('el mensaje del grupo lleva cada código al lado del nombre y ningún nivel', () => {
    const m = mensajeGrupo({
      cursoLabel: '3.° A',
      areaClave: 'mat',
      aprendizaje: { texto: 'Multiplicación y división', juego: true },
      maestro: 'Prof. Rosa',
      filas: [
        { nombre: 'CHOQUE FLORES JUAN', codigo: 'S7JUYG6B' },
        { nombre: 'APAZA ANA', codigo: 'BTJ8GHKS' },
      ],
    })
    expect(m).toContain('1. Choque Flores Juan: S7JU-YG6B')
    expect(m).toContain('2. Apaza Ana: BTJ8-GHKS')
    expect(m).toContain('«Multiplicación y división»')
    expect(m).not.toMatch(/Le cuesta|No logrado/)
  })

  it('la prueba de inicio y la de cierre no se pierden al recortar el historial', () => {
    const rondas = Array.from({ length: 45 }, (_, i) => ({ fecha: `2026-10-${String(3 + (i % 25)).padStart(2, '0')}`, nivel: 'P', solo: 3, ayuda: 1, no: 0, tipo: 'falta' }))
    const cierre = { fecha: '2026-11-20', nivel: 'L', tipo: 'cierre', prueba: {} }
    const r = recortarHistorial([inicio, ...rondas, cierre])
    expect(r[0]).toBe(inicio)
    expect(r.at(-1)).toBe(cierre)
    expect(r.length).toBeLessThanOrEqual(40)
  })

  it('la prueba de cierre se ofrece en ⭐ o a las dos semanas, y no mueve el escalón', () => {
    const pr = { nivel: 'P', dias: [], historial: [inicio] }
    expect(tocaPruebaCierre(pr, '2026-10-10')).toBe(false)
    expect(tocaPruebaCierre(pr, '2026-10-16')).toBe(true)
    expect(tocaPruebaCierre({ ...pr, nivel: 'L' }, '2026-10-05')).toBe(true)
    // Sin prueba de inicio (la saltó): no hay con qué comparar.
    expect(tocaPruebaCierre({ ...pr, historial: [{ ...inicio, prueba: undefined }] }, '2026-12-01')).toBe(false)
    const c = cerrarPruebaCierre(pr, ['N', 'N', 'P', 'P', 'L', 'L'], ['solo', 'solo', 'solo', 'solo', 'no', 'no'], '2026-10-20')
    expect(c.nivel).toBe('L')
    expect(c.subio).toBe(2)
    expect(c.pr.nivel).toBe('P')
    expect(pruebaDeCierre(c.pr).nivel).toBe('L')
    expect(tocaPruebaCierre(c.pr, '2026-10-21')).toBe(false)
  })

  it('arma el recorrido con fechas, notas y la cuenta que más hizo', () => {
    const historial = [
      inicio,
      { fecha: '2026-10-03', nivel: 'N', solo: 3, ayuda: 4, no: 1, tipo: 'falta' },
      { fecha: '2026-10-05', nivel: 'N', casa: true, resultado: 'si', tipo: 'falta' },
      { fecha: '2026-10-09', nivel: 'N', solo: 7, ayuda: 0, no: 1, tipo: 'sube' },
      { fecha: '2026-11-20', nivel: 'L', tipo: 'cierre', prueba: { N: [2, 2], P: [2, 2], L: [1, 2] } },
    ]
    const r = recorridoDe({
      encargoId: 'mat-3-n-f0',
      hijos: [
        { progreso: [], registros: [] },
        {
          progreso: [{ aprendizaje: 'mat-3-n-f0', nivel: 'P', historial }],
          registros: [{ ind_id: 'mat-3-n-f0', resultado: 'si', nota: 'Le gustó', creado: '2026-10-05T20:00:00Z' }],
        },
      ],
    })
    expect(r.estado).toBe('terminado')
    expect(r.inicio).toBe('N')
    expect(r.cierre).toBe('L')
    expect(r.dias).toBe(5)
    expect(r.actividades).toBe(1)
    expect(r.notas).toEqual(['Le gustó'])
    expect(r.cuentas).toBe(2)
    expect(r.eventos.find((e) => e.fecha === '2026-10-09').sube).toBe(true)
    expect(sigueNecesitando(r)).toBe(false)
  })

  it('sin camino ni código usado: no entró; resumen del curso', () => {
    const nada = recorridoDe({ encargoId: 'mat-3-n-f0' })
    expect(nada.estado).toBe('sinEntrar')
    const entro = recorridoDe({ encargoId: 'mat-3-n-f0', vinculos: 1 })
    expect(entro.estado).toBe('entro')
    const sigue = { estado: 'terminado', inicio: 'P', cierre: 'P', dias: 4 }
    expect(sigueNecesitando(sigue)).toBe(true)
    const s = resumenRefuerzo([{ recorrido: nada }, { recorrido: entro }, { recorrido: sigue }])
    expect(s).toMatchObject({ total: 3, terminaron: 1, siguen: 1, sinEntrar: 1, soloEntraron: 1, promedioDias: 4 })
  })

  it('las notas de la familia sin actividad en el historial salen como evento propio', () => {
    const ev = eventosDelRecorrido({ registros: [{ resultado: 'costo', nota: 'Se cansó', creado: '2026-10-07T12:00:00Z' }] })
    expect(ev).toEqual([expect.objectContaining({ fecha: '2026-10-07', resultado: 'Le costó', nota: 'Se cansó' })])
  })

  it('«En general»: un código para toda Matemática y Lenguaje del grado', () => {
    expect(esAprendizaje('pri-3-todo')).toBe(true)
    expect(aprendizajesParaEnviar('mat', 3)[0]).toMatchObject({ id: 'pri-3-todo', general: true })
    expect(aprendizajesParaEnviar('mat', 3)).toHaveLength(7)
    expect(aprendizajeDeId('pri-3-todo').texto).toMatch(/Matemática y Lenguaje de 3/)
    expect(entraEnEncargo('pri-3-todo', 'cyl-3-pt-f0')).toBe(true)
    expect(entraEnEncargo('pri-3-todo', 'mat-4-n-f0')).toBe(false)
    expect(entraEnEncargo('mat-3-n-f0', 'mat-3-n-f0')).toBe(true)
    expect(encargoDelCurso([{ ind_id: 'pri-3-todo' }])).toBe('pri-3-todo')
    const m = mensajeGrupo({ cursoLabel: '3.° A', areaClave: 'mat', aprendizaje: aprendizajeDeId('pri-3-todo'), filas: [] })
    expect(m).toContain('reforzamos Matemática y Lenguaje: todos los aprendizajes')
  })

  it('«En general»: el recorrido junta todos los aprendizajes y compara pruebas con %', () => {
    const r = recorridoDe({
      encargoId: 'pri-3-todo',
      hijos: [
        {
          progreso: [
            { aprendizaje: 'mat-3-n-f0', nivel: 'OK', historial: [inicio, { fecha: '2026-11-01', nivel: 'L', tipo: 'cierre', prueba: { N: [2, 2], P: [2, 2], L: [2, 2] } }] },
            { aprendizaje: 'cyl-3-co-f0', nivel: 'P', historial: [{ ...inicio, fecha: '2026-10-04' }, { fecha: '2026-10-05', nivel: 'N', solo: 5, ayuda: 1, no: 0, tipo: 'sube' }] },
            { aprendizaje: 'mat-4-n-f0', nivel: 'OK', historial: [inicio] },
          ],
          registros: [],
        },
      ],
    })
    expect(r.general).toBe(true)
    expect(r.superados).toBe(1)
    expect(r.llego).toBe('Superó 1 de 12')
    expect(r.pctInicio).toBe(17) // 1 de 6 en el que tiene cierre
    expect(r.pctCierre).toBe(100)
    expect(r.estado).toBe('terminado')
    expect(r.cierre).toBe('L')
    expect(r.eventos.some((e) => /Multiplicación/.test(e.que))).toBe(true)
    expect(r.eventos.some((e) => /mat-4/.test(e.que))).toBe(false)
  })
})

describe('encargoGratis (dueño, 09-11-2026: créditos y 3 días para todos)', () => {
  it('sólo el aprendizaje que mandó el maestro, nunca «En general»', () => {
    expect(encargoGratis('mat-3-n-f0', 'mat-3-n-f0')).toBe(true)
    expect(encargoGratis('mat-3-n-f0', 'mat-3-n-f1')).toBe(false)
    expect(encargoGratis('pri-3-todo', 'mat-3-n-f0')).toBe(false)
    expect(encargoGratis('pri-3-todo', 'pri-3-todo')).toBe(false)
    expect(encargoGratis(undefined, undefined)).toBe(false)
  })
})
