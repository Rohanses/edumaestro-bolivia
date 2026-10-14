import { describe, expect, it } from 'vitest'
import {
  ETAPAS,
  actividadDeCasa,
  codigoValido,
  etapaFamilia,
  filasDeCodigos,
  formatoCodigo,
  generarCodigo,
  lineaDelCodigo,
  normalizarCodigo,
  resumenFamilia,
  semanaDe,
} from './familia.js'
import { ACTIVIDADES_CASA } from './familiaDatos.js'
import { AREAS_REFUERZO, SECUENCIAS } from './rutaRefuerzoDatos.js'

describe('códigos del Espacio familia', () => {
  it('tienen 8 caracteres sin letras que se confunden (0/O, 1/I/L)', () => {
    for (let i = 0; i < 200; i += 1) {
      const c = generarCodigo()
      expect(c).toMatch(/^[A-Z2-9]{8}$/)
      expect(c).not.toMatch(/[01OIL]/)
    }
  })

  it('aceptan lo que escribe el padre: minúsculas, guion y espacios', () => {
    expect(normalizarCodigo(' k7q2-m9xd ')).toBe('K7Q2M9XD')
    expect(codigoValido('k7q2 m9xd')).toBe(true)
    expect(codigoValido('K7Q2')).toBe(false)
    expect(formatoCodigo('k7q2m9xd')).toBe('K7Q2-M9XD')
  })

  it('el mensaje al padre lleva el enlace y el código con guion', () => {
    const l = lineaDelCodigo('K7Q2M9XD', 'https://pdcfaster.com')
    expect(l).toContain('https://pdcfaster.com/familia')
    expect(l).toContain('K7Q2-M9XD')
  })
})

describe('la familia ve la etapa en lenguaje positivo', () => {
  it('nunca muestra «No logrado»', () => {
    expect(ETAPAS.map((e) => e.texto).join(' ')).not.toMatch(/no logrado|logrado/i)
    expect(etapaFamilia('N')).toBe(0)
    expect(etapaFamilia('P')).toBe(1)
    expect(etapaFamilia('L')).toBe(2)
    expect(etapaFamilia(null)).toBe(null)
  })
})

describe('actividades para la casa', () => {
  it('existen sólo para los indicadores con secuencia del Ministerio, con sus mismos grupos', () => {
    for (const [indId, porNivel] of Object.entries(ACTIVIDADES_CASA)) {
      expect(SECUENCIAS[indId], indId).toBeTruthy()
      const area = indId.split('-')[0]
      expect(Object.keys(porNivel).sort()).toEqual([...AREAS_REFUERZO[area].niveles].sort())
    }
  })

  it('cada una trae los cuatro momentos y respuestas escritas para cuando se traban', () => {
    for (const porNivel of Object.values(ACTIVIDADES_CASA)) {
      for (const a of Object.values(porNivel)) {
        expect(a.materiales.length).toBeGreaterThan(0)
        expect(a.explicar.length).toBeGreaterThan(0)
        expect(a.practicar.length).toBeGreaterThan(0)
        expect(a.ayuda.length).toBeGreaterThan(0)
        expect(a.sinMateriales).toBeTruthy()
        expect(a.seFrustro).toBeTruthy()
        expect(a.minutos).toBeLessThanOrEqual(15)
        if (a.comprobar.tipo === 'preguntas') {
          for (const p of a.comprobar.preguntas) {
            expect(p.o[p.ok], p.q).toBeTruthy()
            // La pista ayuda a pensar; no regala la respuesta.
            expect(p.pista.includes(`${p.o[p.ok]}.`) && p.o[p.ok].length > 3, p.q).toBe(false)
          }
        } else {
          expect(a.comprobar.items.length).toBeGreaterThan(0)
        }
      }
    }
  })

  it('las sumas de Matemática dan lo que dicen', () => {
    const p = ACTIVIDADES_CASA['mat-3-n0']
    expect(125 + 48).toBe(Number(p.P.comprobar.preguntas[0].o[p.P.comprobar.preguntas[0].ok]))
    expect(200 - 173).toBe(Number(p.P.comprobar.preguntas[1].o[p.P.comprobar.preguntas[1].ok]))
    expect(200 - (135 + 48)).toBe(Number(p.L.comprobar.preguntas[0].o[p.L.comprobar.preguntas[0].ok]))
    expect(256 + 178).toBe(Number(p.L.comprobar.preguntas[1].o[p.L.comprobar.preguntas[1].ok]))
    expect(12 + 7).toBe(Number(p.N.comprobar.preguntas[0].o[p.N.comprobar.preguntas[0].ok]))
    expect(15 + 6).toBe(Number(p.N.comprobar.preguntas[1].o[p.N.comprobar.preguntas[1].ok]))
  })

  it('un indicador sin actividad escrita igual le da algo que hacer a la familia', () => {
    const a = actividadDeCasa({ areaClave: 'mat', indId: 'mat-5-g1', nivel: 'N', indicador: 'Mide ángulos.' })
    expect(a.completa).toBe(false)
    expect(a.explicar[0]).toMatch(/10 minutos/)
    expect(a.preparar).toContain('Mide ángulos')
  })

  it('sin marca del maestro, la del grupo de apoyo (Inicial: En proceso)', () => {
    expect(actividadDeCasa({ areaClave: 'mat', indId: 'mat-3-n0', nivel: null }).nivel).toBe('N')
    expect(actividadDeCasa({ areaClave: 'ini', indId: 'ini-1-mo0', nivel: '' }).nivel).toBe('P')
    expect(actividadDeCasa({ areaClave: 'ini', indId: 'ini-1-mo0', nivel: 'N' }).titulo).toBe('Saltamos las líneas')
  })
})

describe('el maestro crea los códigos del curso', () => {
  const curso = { id: 'c1', label: '3° B', grade: '3' }
  const ana = { name: 'MAMANI QUISPE ANA', rude: '8090001234567A' }
  const beto = { name: 'CHOQUE FLORES BETO', rude: '' }
  const claves = new Map([
    [ana, 'hash-ana'],
    [beto, 'hash-beto'],
  ])
  const base = {
    curso,
    estudiantes: [ana, beto],
    claves,
    areaClave: 'mat',
    indicador: { id: 'mat-3-n0', texto: 'Resuelve adiciones.' },
    nivelDe: (s) => (s === ana ? 'P' : ''),
  }

  it('uno por estudiante, sin el RUDE y con el nombre legible', () => {
    const filas = filasDeCodigos(base)
    expect(filas).toHaveLength(2)
    expect(new Set(filas.map((f) => f.codigo)).size).toBe(2)
    expect(JSON.stringify(filas)).not.toContain(ana.rude)
    expect(filas[0]).toMatchObject({ clave: 'hash-ana', estudiante: 'Mamani Quispe Ana', nivel: 'P', ind_id: 'mat-3-n0' })
    // Sin marca no se inventa un diagnóstico.
    expect(filas[1].nivel).toBe(null)
  })

  it('al actualizar, quien ya tenía código lo conserva', () => {
    const existentes = [{ clave: 'hash-ana', codigo: 'AAAAAAAA' }]
    const filas = filasDeCodigos({ ...base, existentes })
    expect(filas[0].codigo).toBe('AAAAAAAA')
    expect(filas[1].codigo).not.toBe('AAAAAAAA')
  })

  it('un código nuevo no repite uno que ya existe', () => {
    const seq = [0, 0, 0, 0, 0, 0, 0, 0, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5]
    let i = 0
    const aleatorio = () => seq[i++ % seq.length]
    const filas = filasDeCodigos({ ...base, estudiantes: [beto], existentes: [{ clave: 'otro', codigo: 'AAAAAAAA' }], aleatorio })
    expect(filas[0].codigo).not.toBe('AAAAAAAA')
  })
})

describe('lo que el maestro y la familia ven del avance', () => {
  const registros = [
    { codigo: 'X', resultado: 'costo', nota: 'Se confunde al llevar', creado: '2026-10-13T15:00:00Z' },
    { codigo: 'X', resultado: 'si', nota: '', creado: '2026-10-14T15:00:00Z' },
    { codigo: 'Y', resultado: 'si', nota: '', creado: '2026-10-14T15:00:00Z' },
  ]

  it('resumen por familia: vinculada, lo último primero y la última nota', () => {
    const r = resumenFamilia({ codigo: 'X', vinculos: [{ codigo: 'X' }], registros })
    expect(r.vinculada).toBe(true)
    expect(r.ultimos.map((u) => u.resultado)).toEqual(['si', 'costo'])
    expect(r.nota).toBe('Se confunde al llevar')
    expect(resumenFamilia({ codigo: 'Z', vinculos: [], registros }).vinculada).toBe(false)
  })

  it('la semana va de lunes a domingo', () => {
    // Miércoles 14-10-2026: la semana empieza el lunes 12; registros del martes 13 y miércoles 14.
    const dias = semanaDe(registros.filter((r) => r.codigo === 'X'), new Date('2026-10-14T12:00:00'))
    expect(dias[0]).toBe('')
    expect(dias[1]).toBe('costo')
    expect(dias[2]).toBe('si')
    expect(dias.slice(3).every((d) => d === '')).toBe(true)
  })
})
