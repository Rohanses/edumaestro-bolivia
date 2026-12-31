// @vitest-environment happy-dom
import { beforeEach, describe, expect, it } from 'vitest'
import './generadores.js'
import { registrarTodo } from './porGrado/todos.js'
import './cartillaPrimaria.js'
import './cartillaSecundaria.js'
import { leerJugados, materiasDe, temasDe } from './cartilla.js'
import {
  MINIMO_PRUEBA,
  PREGUNTAS_PRUEBA,
  armarPruebaTema,
  claveTema,
  contarMedallas,
  guardarMedalla,
  medallaDe,
  medallaDelTema,
  preguntasDeCiencia,
  preguntasDeEjercicios,
  umbral,
} from './pruebaTema.js'

registrarTodo()

describe('Medallas por saber', () => {
  it('bronce con 6, plata con 8, oro con 10', () => {
    expect(medallaDe(5)).toBeNull()
    expect(medallaDe(6).id).toBe('bronce')
    expect(medallaDe(7).id).toBe('bronce')
    expect(medallaDe(8).id).toBe('plata')
    expect(medallaDe(9).id).toBe('plata')
    expect(medallaDe(10).id).toBe('oro')
  })
  it('un tema con menos preguntas pide la misma proporción; el oro es siempre todo bien', () => {
    expect(medallaDe(7, 7).id).toBe('oro')
    expect(medallaDe(6, 7).id).toBe('plata')
    expect(umbral({ desde: 6 }, 7)).toBe(5)
  })
})

describe('Preguntas desde los moldes de ciencias', () => {
  const azar = () => 0.3
  it('canastas: ¿a qué grupo va?', () => {
    const ps = preguntasDeCiencia(
      { molde: 'canastas', data: { grupos: { Da: 'el sol|la vela', Tapa: 'un árbol|la nube' } } },
      azar,
    )
    expect(ps).toHaveLength(4)
    for (const p of ps) {
      expect(p.opciones).toContain(p.buena)
      expect(new Set(p.opciones).size).toBe(p.opciones.length)
    }
  })
  it('parejas con su pregunta, quehacer con la situación, línea «¿qué va primero?»', () => {
    const [par] = preguntasDeCiencia(
      {
        molde: 'parejas',
        data: { pregunta: '¿Dónde vive {a}?', pares: 'la llama=altiplano|el bufeo=río' },
      },
      azar,
    )
    expect(par.texto).toBe('¿Dónde vive la llama?')
    expect(par.buena).toBe('altiplano')
    const [q] = preguntasDeCiencia(
      { molde: 'quehacer', data: { casos: [['Me caigo.', 'Pido ayuda.', 'Lloro solo.']] } },
      azar,
    )
    expect(q).toMatchObject({ contexto: 'Me caigo.', buena: 'Pido ayuda.' })
    const [l] = preguntasDeCiencia(
      { molde: 'linea', data: { lineas: [{ titulo: 'La planta', pasos: 'semilla>brote>flor' }] } },
      azar,
    )
    expect(l.buena).toBe('semilla')
  })
  it('los moldes que no son de elegir no dan preguntas', () => {
    for (const molde of ['ritmo', 'pinta', 'reto', 'camino', 'escucha', 'sudoku', 'grafica'])
      expect(preguntasDeCiencia({ molde, data: {} })).toEqual([])
  })
})

describe('Preguntas desde ejercicios', () => {
  it('toma las de opción múltiple, con su dibujo o su serie, y deja las que necesitan otra pantalla', () => {
    const ps = preguntasDeEjercicios([
      { tipo: 'carrera', pregunta: '2 + 2', correcta: 4, ops: [3, 4, 5] },
      { tipo: 'conteo', pregunta: '¿Cuántos hay?', correcta: 3, ops: [2, 3], visual: '<svg/>' },
      { tipo: 'serie', pregunta: '¿Qué sigue?', serie: [2, 4, '?'], correcta: 6, ops: [5, 6] },
      { tipo: 'arma', pregunta: 'Ordena', correcta: 'a', ops: ['a', 'b'], items: ['a', 'b'] },
      { tipo: 'carrera', pregunta: 'mal armada', correcta: 9, ops: [1, 2] },
    ])
    expect(ps.map((p) => p.buena)).toEqual(['4', '3', '6'])
    expect(ps[1].visual).toBe('<svg/>')
    expect(ps[2].serie).toEqual(['2', '4', '?'])
  })
})

const CASOS = [
  ...[1, 2, 3, 4, 5, 6].map((g) => ['Primaria', g]),
  ...[1, 2, 3, 4, 5, 6].map((g) => ['Secundaria', g]),
]
describe.each(CASOS)('La prueba de los temas de %s, %i.°', (nivel, g) => {
  const temas = Object.keys(materiasDe(g, nivel)).flatMap((a) => temasDe(g, a, nivel).flat())
  const pruebas = temas.map((t) => [t, armarPruebaTema(t, g, nivel)]).filter(([, p]) => p)

  it('al menos 4 de cada 10 temas con juegos tienen su prueba', () => {
    const conJuegos = temas.filter((t) => t.juegos.some((j) => !j.pronto)).length
    expect(pruebas.length).toBeGreaterThanOrEqual(Math.floor(conJuegos * 0.4))
  })

  // Dueño, 31-12-2026: la medalla por saber también en Matemática y Lenguaje,
  // que antes sólo tenían la escalera. En Secundaria quedan sin prueba los
  // temas de Matemática de un solo juego por pasos (4 ejercicios).
  it('todo tema de Lenguaje, y de Matemática en Primaria, tiene su prueba', () => {
    const areas = nivel === 'Primaria' ? ['mat', 'cyl'] : ['lyc']
    for (const a of areas)
      for (const t of temasDe(g, a, nivel).flat())
        if (t.juegos.some((j) => !j.pronto))
          expect(armarPruebaTema(t, g, nivel), `${a} ${t.titulo}`).not.toBeNull()
  })

  it('cada prueba trae de 6 a 10 preguntas bien armadas y sin repetir', () => {
    for (const [t, p] of pruebas) {
      expect(p.length, t.titulo).toBeGreaterThanOrEqual(MINIMO_PRUEBA)
      expect(p.length).toBeLessThanOrEqual(PREGUNTAS_PRUEBA)
      const textos = p.map((x) =>
        [x.contexto, x.visual, x.serie, x.lectura?.texto, x.texto, x.buena].join('|'),
      )
      expect(new Set(textos).size).toBe(p.length)
      for (const x of p) {
        expect(x.opciones.length).toBeGreaterThanOrEqual(2)
        expect(x.opciones).toContain(x.buena)
        expect(new Set(x.opciones).size).toBe(x.opciones.length)
        expect(t.juegos.some((j) => j.clave === x.clave)).toBe(true)
      }
    }
  })
})

describe('La mejor medalla se guarda en la lista de la cartilla', () => {
  beforeEach(() => localStorage.clear())
  it('queda la mejor y se cuentan por tipo', () => {
    const t = { n: 3 }
    const k = claveTema('Primaria', 3, 'cn', t)
    expect(k).toBe('saber:pri:3:cn:3')
    guardarMedalla('h1', k, medallaDe(6))
    guardarMedalla('h1', k, medallaDe(10))
    guardarMedalla('h1', k, medallaDe(8))
    const j = leerJugados('h1')
    expect(medallaDelTema(j, k).id).toBe('oro')
    guardarMedalla('h1', claveTema('Primaria', 3, 'mat', { n: 1 }), medallaDe(8))
    expect(contarMedallas('h1')).toEqual({ oro: 1, plata: 1, bronce: 0 })
  })
  it('sin bronce no se guarda nada', () => {
    guardarMedalla('h2', 'saber:pri:1:mat:1', medallaDe(3))
    expect(leerJugados('h2').size).toBe(0)
  })
})
