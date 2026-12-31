// @vitest-environment happy-dom
import { beforeEach, describe, expect, it } from 'vitest'
import './generadores.js'
import { registrarTodo } from './porGrado/todos.js'
import './cartillaPrimaria.js'
import './cartillaSecundaria.js'
import { leerJugados } from './cartilla.js'
import { planDelReto } from './retoVacaciones.js'
import {
  MINIMO_RETO,
  PREGUNTAS_RETO,
  armarPruebaReto,
  azarFijo,
  comparar,
  guardarResultado,
  mensajeParaElProfe,
  pruebaDelReto,
  pruebaQueToca,
  resultadosReto,
  semillaReto,
} from './pruebaReto.js'

registrarTodo()
beforeEach(() => localStorage.clear())

const textos = (ps) => ps.map((p) => `${p.texto}|${p.buena}|${p.opciones.join(',')}`)

describe('Prueba de inicio y de cierre del reto de vacaciones', () => {
  it('el azar fijo da siempre la misma serie con la misma semilla', () => {
    const a = azarFijo('x')
    const b = azarFijo('x')
    expect([a(), a(), a()]).toEqual([b(), b(), b()])
    expect(azarFijo('y')()).not.toBe(azarFijo('x')())
  })

  it('cada curso de Primaria y de Secundaria junta 10 preguntas, de temas de todo el mes', () => {
    for (const nivel of ['Primaria', 'Secundaria'])
      for (let g = 1; g <= 6; g++) {
        const plan = planDelReto(g, nivel)
        const p = armarPruebaReto(plan, nivel, `t:${nivel}:${g}`)
        expect(p, `${g}.° de ${nivel}`).not.toBeNull()
        expect(p.length, `${g}.° de ${nivel}`).toBe(PREGUNTAS_RETO)
        // Al menos 6 temas distintos: no es una prueba de un solo día.
        expect(new Set(p.map((x) => x.de)).size).toBeGreaterThanOrEqual(MINIMO_RETO)
        for (const x of p) expect(x.opciones).toContain(x.buena)
      }
  })

  it('la de cierre es igual a la de inicio, aunque se arme en otro celular', () => {
    const plan = planDelReto(3, 'Primaria')
    const s = semillaReto('hijo-1', 3, 'Primaria')
    const uno = armarPruebaReto(plan, 'Primaria', s)
    const otro = armarPruebaReto(planDelReto(3, 'Primaria'), 'Primaria', s)
    expect(textos(otro)).toEqual(textos(uno))
    // Y en el mismo celular se reusa la guardada.
    const guardada = pruebaDelReto(plan, 'Primaria', s)
    expect(textos(pruebaDelReto(plan, 'Primaria', s))).toEqual(textos(guardada))
  })

  it('no cambia Math.random para el resto de la app', () => {
    const r = Math.random
    armarPruebaReto(planDelReto(2, 'Primaria'), 'Primaria', 's')
    expect(Math.random).toBe(r)
  })

  it('guarda cada momento una sola vez y lo lee de la lista de la cartilla', () => {
    const bien = [true, false, true, true, false, true, false, false, true, true]
    expect(guardarResultado('h', 'inicio', bien)).toBe(true)
    expect(
      guardarResultado(
        'h',
        'inicio',
        bien.map(() => true),
      ),
    ).toBe(false)
    const r = resultadosReto(leerJugados('h'))
    expect(r.inicio).toEqual({ aciertos: 6, total: 10, bien })
    expect(r.cierre).toBeNull()
  })

  it('la de inicio se ofrece desde el 4; la de cierre desde el 29 o al completar los 20 días', () => {
    const nada = { inicio: null, cierre: null }
    const conInicio = { inicio: { aciertos: 5 }, cierre: null }
    expect(pruebaQueToca({ hoy: '2027-01-03', resultados: nada })).toBeNull()
    expect(pruebaQueToca({ hoy: '2027-01-04', resultados: nada })).toBe('inicio')
    expect(
      pruebaQueToca({ hoy: '2027-01-15', resultados: conInicio, diasHechos: 9, totalDias: 20 }),
    ).toBeNull()
    expect(
      pruebaQueToca({ hoy: '2027-01-27', resultados: conInicio, diasHechos: 20, totalDias: 20 }),
    ).toBe('cierre')
    expect(
      pruebaQueToca({ hoy: '2027-01-29', resultados: conInicio, diasHechos: 12, totalDias: 20 }),
    ).toBe('cierre')
    expect(pruebaQueToca({ hoy: '2027-02-08', resultados: conInicio })).toBeNull()
  })

  it('compara las dos y arma el mensaje para el profe', () => {
    const preguntas = Array.from({ length: 4 }, (_, k) => ({ de: `Matemática: Tema ${k}` }))
    const inicio = { aciertos: 1, total: 4, bien: [true, false, false, false] }
    const cierre = { aciertos: 3, total: 4, bien: [true, true, true, false] }
    const c = comparar(inicio, cierre, preguntas)
    expect(c).toEqual({
      dif: 2,
      aprendio: ['Matemática: Tema 1', 'Matemática: Tema 2'],
      sigue: ['Matemática: Tema 3'],
    })
    const m = mensajeParaElProfe({
      apodo: 'Ana',
      curso: '3.° de Primaria',
      resultados: { inicio, cierre },
      comparacion: c,
    })
    expect(m).toContain('1 de 4')
    expect(m).toContain('3 de 4')
    expect(m).toContain('Mejoró 2 respuestas')
    expect(m).toContain('Aprendió: Matemática: Tema 1')
  })
})
