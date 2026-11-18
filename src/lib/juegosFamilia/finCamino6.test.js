import { readFileSync } from 'node:fs'
import { existsSync } from 'node:fs'
import { describe, expect, it } from 'vitest'
import { armarRonda, juegosDe } from './generadores.js'
import { GEOMETRIA_3D, IMAGENES_GEO, foto } from './geometria3d.js'
import { esRepasoDelAño, planDeHoy } from './planHoy.js'
import { esTiempoDePasar, siguienteCurso } from '../familiaHijos.js'
import { diplomaPrimariaPdf, nombreArchivoDiploma } from '../diplomaFamiliaPdf.js'

// Dueño, 18-11-2026: qué pasa al terminar el camino en 6.°, más variedad y
// geometría con imágenes 3D en 5.° y 6.°.
describe('Geometría con imágenes 3D', () => {
  it('cada escena existe en public/familia/3d/geo', () => {
    for (const n of IMAGENES_GEO)
      expect(existsSync(`public/familia/3d/geo/${n}.webp`), n).toBe(true)
  })

  it('los juegos nuevos son los primeros de 5.° y 6.°', () => {
    expect(juegosDe('mat-5-g-f0')[1].clave).toBe('foto5')
    expect(juegosDe('mat-6-g-f0')[1].clave).toBe('terreno6')
  })

  it('cada ejercicio trae la imagen y la respuesta entre las opciones', () => {
    for (const [id, [j]] of Object.entries(GEOMETRIA_3D))
      for (const n of ['N', 'P', 'L'])
        for (let i = 0; i < 30; i++)
          for (const e of armarRonda(id, n, false, j.clave)) {
            expect(e.visual).toContain('/familia/3d/geo/')
            expect(e.ops.map(String)).toContain(String(e.correcta))
          }
  })

  it('el terreno en L es el rectángulo menos el rincón', () => {
    for (let i = 0; i < 40; i++) {
      const e = GEOMETRIA_3D['mat-6-g-f0'][0].gen.L()
      if (!e.pregunta.includes('forma de L')) continue
      const m = [...e.visual.matchAll(/>(\d+) m</g)].map((x) => Number(x[1]))
      const [A, B, C, D] = m
      expect(e.correcta).toBe(`${A * B - (A - C) * (B - D)} m²`)
    }
  })

  it('las medidas van encima de la imagen, sólo en los bordes conocidos', () => {
    const h = foto('g6-huerto', 'Huerto', { abajo: '8 m', nada: 'x' })
    expect(h).toContain('8 m')
    expect(h).not.toContain('>x<')
  })
})

describe('Juegos que repetían ahora varían', () => {
  const distintos = (id, clave, nivel) => {
    const s = new Set()
    for (let i = 0; i < 20; i++)
      for (const e of armarRonda(id, nivel, false, clave))
        s.add([e.pregunta, e.correcta, e.visual, e.serie, e.items].join('|'))
    return s.size
  }
  it.each([
    ['mat-5-n-f1', 'equi5', 'N'],
    ['mat-5-n-f1', 'sumafr5', 'P'],
    ['mat-5-g-f0', 'angulo5', 'N'],
    ['mat-5-e-f0', 'doble5', 'N'],
    ['mat-6-n-f0', 'fracdec6', 'N'],
    ['mat-6-n-f0', 'fracdec6', 'P'],
    ['mat-6-g-f1', 'compara6', 'N'],
    ['mat-6-e-f0', 'figurada6', 'N'],
  ])('%s %s %s: más de 20 ejercicios distintos en 20 rondas', (id, clave, nivel) => {
    expect(distintos(id, clave, nivel)).toBeGreaterThan(20)
  })
})

describe('Plan de hoy con todo superado', () => {
  const lista = ['a', 'b', 'c', 'd', 'e'].map((id) => ({ id, area: 'mat', modo: 'juego' }))
  const prog = Object.fromEntries(
    lista.map((a, i) => [
      a.id,
      { nivel: 'OK', historial: [{ fecha: `2026-11-1${5 - i}`, tipo: 'ronda' }] },
    ]),
  )
  it('practica primero lo que hace más tiempo no juega', () => {
    const p = planDeHoy(lista, prog, '2026-11-18')
    expect(p.map((x) => x.id)).toEqual(['e', 'd', 'c'])
    expect(esRepasoDelAño(p)).toBe(true)
  })
})

describe('Pasar de curso', () => {
  it('sigue el orden Inicial → Primaria → Secundaria', () => {
    expect(siguienteCurso({ nivel: 'Inicial', grado: 2 })).toEqual({ nivel: 'Primaria', grado: 1 })
    expect(siguienteCurso({ nivel: 'Primaria', grado: 5 })).toEqual({ nivel: 'Primaria', grado: 6 })
    expect(siguienteCurso({ nivel: 'Primaria', grado: 6 })).toEqual({
      nivel: 'Secundaria',
      grado: 1,
    })
    expect(siguienteCurso({ nivel: 'Secundaria', grado: 6 })).toBeNull()
  })
  it('se ofrece a la vista de diciembre a marzo', () => {
    expect(esTiempoDePasar(new Date(2026, 11, 5))).toBe(true)
    expect(esTiempoDePasar(new Date(2027, 1, 1))).toBe(true)
    expect(esTiempoDePasar(new Date(2026, 10, 18))).toBe(false)
  })
})

describe('Diploma de 6.°', () => {
  it('arma un PDF de una hoja con el nombre', () => {
    const doc = diplomaPrimariaPdf({
      apodo: 'Sofía',
      logros: [
        { nombre: 'Matemática', hechos: 6, total: 6 },
        { nombre: 'Lenguaje', hechos: 6, total: 6 },
      ],
      monedas: 240,
    })
    expect(doc.getNumberOfPages()).toBe(1)
    expect(nombreArchivoDiploma('Sofía')).toBe('Diploma-Termine-la-Primaria-Sofia.pdf')
  })

  it('pone el fondo de Canva y escribe el nombre con la letra caligráfica', () => {
    const fondo = new Uint8Array(readFileSync('public/familia/diploma/fondo-primaria.jpg'))
    const doc = diplomaPrimariaPdf({ apodo: 'María José Quispe Mamani', monedas: 12, fondo })
    expect(doc.getNumberOfPages()).toBe(1)
    expect(Object.keys(doc.getFontList())).toContain('GreatVibes')
    // Carta horizontal, como el diseño de Canva (1056 × 816 px).
    expect(Math.round(doc.internal.pageSize.getWidth())).toBe(279)
  })
})
