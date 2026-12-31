import { describe, expect, it } from 'vitest'
import {
  ARGUMENTOS_FIGURA,
  JUEGOS_CIENCIA,
  MOLDES,
  armarCiencia,
  juegoCiencia,
  leerGrafica,
} from '../juegosFamilia/ciencias.js'
// Cada nivel se registra al cargarse: en la app lo hace su pantalla.
import '../juegosFamilia/cartillaPrimaria.js'
import '../juegosFamilia/cartillaSecundaria.js'
import { materiasDe, resolverJuego, temasDe, tieneCartilla } from '../juegosFamilia/cartilla.js'
import { CARTILLA_SEC, JUEGOS_SEC, MATERIAS_SEC } from './juegosCartillaSec.js'
import { juegosCap } from './rondasSecundaria.js'

const PRACTICOS = ['color', 'sesion', 'melodia', 'experimento']

const SEC = 'Secundaria'
const GRADOS = [1, 2, 3, 4, 5, 6]
const semilla = (s) => () => ((s = (s * 16807) % 2147483647) - 1) / 2147483646
const temasSec = (g) => Object.values(CARTILLA_SEC[g]).flatMap((tris) => tris.flat())

/** Todas las soluciones de un sudoku 4 × 4 (para ver que haya una sola). */
function soluciones(mascara) {
  const t = mascara.split('|').map((f) => [...f])
  const sale = []
  const vale = (r, c, v) => {
    for (let k = 0; k < 4; k++) if (t[r][k] === v || t[k][c] === v) return false
    const r0 = r - (r % 2)
    const c0 = c - (c % 2)
    for (let i = 0; i < 2; i++)
      for (let k = 0; k < 2; k++) if (t[r0 + i][c0 + k] === v) return false
    return true
  }
  const ir = (i) => {
    if (i === 16) return sale.push(t.map((f) => f.join('')).join('|'))
    const r = Math.floor(i / 4)
    const c = i % 4
    if (t[r][c] !== '.') return ir(i + 1)
    for (const v of '1234')
      if (vale(r, c, v)) {
        t[r][c] = v
        ir(i + 1)
        t[r][c] = '.'
      }
  }
  ir(0)
  return sale
}

describe('cartilla de Secundaria', () => {
  it('los juegos nuevos: id único en toda la cartilla, terminado en -s<grado>', () => {
    const ids = JUEGOS_CIENCIA.map((j) => j.id)
    expect(new Set(ids).size).toBe(ids.length)
    for (const j of JUEGOS_SEC) {
      expect(j.id.endsWith(`-s${j.grado}`), j.id).toBe(true)
      expect(MOLDES, j.id).toContain(j.molde)
      expect(Object.keys(MATERIAS_SEC), j.id).toContain(j.area)
      expect(juegoCiencia(j.id).sec, j.id).toBe(true)
      expect(j.nombre && j.consigna, j.id).toBeTruthy()
    }
  })

  it('cada ronda se puede jugar: la buena está entre las opciones y no se repiten', () => {
    for (const j of JUEGOS_SEC)
      for (let s = 1; s <= 20; s++) {
        const { pasos } = armarCiencia(j, semilla(s * 7919))
        expect(pasos.length, j.id).toBeGreaterThanOrEqual(
          ['linea', 'reto', 'experimento'].includes(j.molde) ? 1 : 4,
        )
        for (const p of pasos) {
          // Ritmo, camino y pinta ya los revisa ciencias.test.js con sus propias reglas.
          if (['ritmo', 'camino', 'pinta'].includes(p.tipo)) continue
          // Los moldes prácticos tienen su propia prueba (practica.test.js).
          if (PRACTICOS.includes(p.tipo)) continue
          if (p.tipo === 'reto' || p.tipo === 'orden') {
            expect(p.pasos.length, j.id).toBeGreaterThanOrEqual(3)
            expect(new Set(p.pasos).size, j.id).toBe(p.pasos.length)
            continue
          }
          expect(p.ops, j.id).toContain(p.correcta)
          expect(new Set(p.ops).size, `${j.id}: ${p.ops}`).toBe(p.ops.length)
          expect(p.ops.length, `${j.id}: ${p.tarjeta}`).toBeGreaterThanOrEqual(2)
          expect(p.ops.length, j.id).toBeLessThanOrEqual(4)
          expect(p.pregunta, j.id).not.toContain('{a}')
        }
      }
  })

  it('las gráficas se leen: cada figura con sus números', () => {
    for (const j of JUEGOS_SEC.filter((x) => x.molde === 'grafica'))
      for (const [dibujo] of j.data.casos)
        for (const f of leerGrafica(dibujo))
          expect(f.n.length, `${j.id}: ${dibujo}`).toBe(ARGUMENTOS_FIGURA[f.f])
  })

  it('cada sudoku es válido, calza con su máscara y tiene una sola solución', () => {
    for (const j of JUEGOS_SEC.filter((x) => x.molde === 'sudoku'))
      for (const [sol, mascara] of j.data.tableros) {
        const filas = sol.split('|')
        for (const f of filas) expect([...f].sort().join(''), sol).toBe('1234')
        for (let c = 0; c < 4; c++)
          expect(
            filas
              .map((f) => f[c])
              .sort()
              .join(''),
            sol,
          ).toBe('1234')
        expect(
          [...mascara].every((ch, i) => ch === '.' || ch === sol[i]),
          mascara,
        ).toBe(true)
        expect(soluciones(mascara), mascara).toEqual([sol])
      }
  })

  it('Lenguaje y Matemática: 66 temas en tres trimestres, como el plan', () => {
    const cuenta = { lyc: 0, mat: 0 }
    for (const g of GRADOS) {
      expect(tieneCartilla(g, SEC)).toBe(true)
      for (const a of ['lyc', 'mat']) {
        expect(CARTILLA_SEC[g][a]).toHaveLength(3)
        cuenta[a] += CARTILLA_SEC[g][a].flat().length
      }
    }
    expect(cuenta).toEqual({ lyc: 34, mat: 32 })
  })

  it('cada juego se abre en Secundaria, es de su grado y materia, y no en Primaria', () => {
    for (const g of GRADOS)
      for (const [a, tris] of Object.entries(CARTILLA_SEC[g]))
        for (const t of tris.flat()) {
          if (!t.lectura) expect(t.juegos.length, t.titulo).toBeGreaterThan(0)
          for (const j of t.juegos) {
            expect(resolverJuego(j, g, SEC), `${g}.° ${j}`).not.toBeNull()
            expect(resolverJuego(j, g), `${g}.° ${j} en Primaria`).toBeNull()
            if (j[0] === 'ciencia') {
              expect(juegoCiencia(j[1]).grado, j[1]).toBe(g)
              expect(juegoCiencia(j[1]).area, j[1]).toBe(a)
            }
          }
        }
  })

  it('usa todos los juegos nuevos y los 40 de lectura y lógica que ya existían', () => {
    const refs = GRADOS.flatMap((g) => temasSec(g).flatMap((t) => t.juegos))
    const nuevos = new Set(refs.filter((j) => j[0] === 'ciencia').map((j) => j[1]))
    expect(JUEGOS_SEC.map((j) => j.id).filter((id) => !nuevos.has(id))).toEqual([])
    const viejos = new Set(
      refs.filter((j) => j[0].startsWith('sec-')).map((j) => `${j[0]}:${j[1]}`),
    )
    const faltan = ['sec-lec', 'sec-log'].flatMap((c) =>
      juegosCap(c)
        .map((v) => `${c}:${v.clave}`)
        .filter((k) => !viejos.has(k)),
    )
    expect(faltan).toEqual([])
    expect(viejos.size).toBe(40)
  })

  it('gratis el primer tema de Lenguaje y Matemática; el resto, con el Pase', () => {
    for (const g of GRADOS)
      for (const a of ['lyc', 'mat']) {
        const t = temasDe(g, a, SEC).flat()
        expect(
          t[0].juegos.every((j) => j.libre),
          `${g} ${a}`,
        ).toBe(true)
        expect(
          t[1].juegos.some((j) => j.libre),
          `${g} ${a}`,
        ).toBe(false)
      }
  })

  it('las pestañas son sólo las materias con temas en ese grado', () => {
    expect(Object.keys(materiasDe(1, SEC))).toEqual(
      Object.keys(MATERIAS_SEC).filter((k) => CARTILLA_SEC[1][k]?.length),
    )
    expect(Object.keys(materiasDe(1))).toContain('cyl')
  })

  it('Ciencias y Sociales: un tema por trimestre; Física y Química desde 3.°; 1.er trimestre gratis', () => {
    for (const g of GRADOS) {
      for (const a of ['bio', 'cs']) expect(CARTILLA_SEC[g][a], `${g} ${a}`).toHaveLength(3)
      for (const a of ['fis', 'qui']) expect(Boolean(CARTILLA_SEC[g][a]), `${g} ${a}`).toBe(g >= 3)
      for (const a of ['bio', 'fis', 'qui', 'cs']) {
        if (!CARTILLA_SEC[g][a]) continue
        const [t1, t2] = temasDe(g, a, SEC)
        expect(
          t1.flatMap((t) => t.juegos).every((j) => j.libre),
          `${g} ${a}`,
        ).toBe(true)
        expect(
          t2.flatMap((t) => t.juegos).some((j) => j.libre),
          `${g} ${a}`,
        ).toBe(false)
      }
    }
  })

  it('las demás materias en los 6 grados (Técnica de 1.° a 3.°), sin Lengua Originaria; 1.er trimestre gratis', () => {
    const OTRAS = ['cos', 'val', 'ing', 'mus', 'art', 'ef', 'tec']
    for (const g of GRADOS) {
      for (const a of OTRAS) {
        expect(Boolean(CARTILLA_SEC[g][a]), `${g} ${a}`).toBe(a !== 'tec' || g <= 3)
        if (!CARTILLA_SEC[g][a]) continue
        expect(CARTILLA_SEC[g][a], `${g} ${a}`).toHaveLength(3)
        const [t1, t2, t3] = temasDe(g, a, SEC)
        for (const t of [t1, t2, t3]) expect(t.length, `${g} ${a}`).toBeGreaterThanOrEqual(1)
        expect(
          t1.flatMap((t) => t.juegos).every((j) => j.libre),
          `${g} ${a}`,
        ).toBe(true)
        expect(
          t2.flatMap((t) => t.juegos).some((j) => j.libre),
          `${g} ${a}`,
        ).toBe(false)
      }
      expect(
        Object.keys(CARTILLA_SEC[g]).some((a) => /orig/i.test(a)),
        `${g}`,
      ).toBe(false)
    }
  })

  it('sexualidad, alimentación y violencia de género van como lectura en familia', () => {
    const lecturas = GRADOS.flatMap((g) =>
      temasSec(g)
        .filter((t) => t.lectura)
        .map((t) => `${g}:${t.titulo}`),
    )
    expect(lecturas).toEqual([
      '1:Mi cuerpo cambia',
      '1:Dimensiones del ser humano y la violencia',
      '2:Reproducción y alimentación sana',
      '2:Salud afectiva y relaciones',
      '4:Una vida sin violencia',
      '5:Salud sexual y reproductiva',
      '6:Las relaciones de pareja',
    ])
  })
})
