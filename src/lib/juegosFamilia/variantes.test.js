import { describe, it, expect } from 'vitest'
import { APRENDIZAJES } from '../familiaAprendizajesIndice.js'
import { JUEGOS, armarRonda, juegosDe } from './generadores.js'
import { PRODUCTOS, precioDe, un } from './productos.js'
import { SEP, VARIANTES } from './variantes.js'

const NIVELES = ['N', 'P', 'L']

describe('más juegos por aprendizaje (dueño, 31-10-2026: 20 por área y curso)', () => {
  it('cada variante es de un aprendizaje con juego y tiene sus tres niveles', () => {
    const ids = new Set(APRENDIZAJES.map((a) => a.id))
    for (const [id, lista] of Object.entries(VARIANTES)) {
      expect(ids.has(id), id).toBe(true)
      expect(JUEGOS[id], id).toBeTruthy()
      const claves = lista.map((v) => v.clave)
      expect(new Set(claves).size, id).toBe(claves.length)
      for (const v of lista)
        for (const n of NIVELES) expect(typeof v.gen[n], `${id} ${v.clave}`).toBe('function')
    }
  })

  for (const [id, lista] of Object.entries(VARIANTES)) {
    for (const v of lista) {
      it(`${id} · ${v.nombre}: rondas justas`, () => {
        for (const n of NIVELES) {
          for (let k = 0; k < 25; k++) {
            const r = armarRonda(id, n, false, v.clave)
            expect(r.length, `${v.clave} ${n}`).toBe(6)
            for (const e of r) {
              if (e.tipo === 'ordena') {
                expect(e.items.length).toBeGreaterThanOrEqual(3)
                expect(new Set(e.items).size).toBe(e.items.length)
                expect([...e.items].sort()).toEqual(String(e.correcta).split(SEP).sort())
              } else {
                const ops = e.ops.map(String)
                expect(ops, `${v.clave} ${n} ${e.pregunta}`).toContain(String(e.correcta))
                expect(new Set(ops).size).toBe(ops.length)
                expect(ops.length).toBeGreaterThanOrEqual(2)
              }
            }
          }
        }
      })
    }
  }

  it.each(
    [1, 2, 3, 4, 5, 6].flatMap((g) => [
      [g, 'mat'],
      [g, 'cyl'],
    ]),
  )('%i.° %s ya tiene 20 juegos', (grado, area) => {
    const de = APRENDIZAJES.filter(
      (a) => a.nivel === 'Primaria' && a.grado === grado && a.area === area,
    )
    expect(de.reduce((s, a) => s + juegosDe(a.id).length, 0)).toBeGreaterThanOrEqual(20)
  })

  it('Lenguaje: expresión oral, producción y fluidez siguen en casa (Art. 52)', () => {
    for (const id of Object.keys(VARIANTES)) expect(id).not.toMatch(/-(eo|pt|fl)-/)
  })
})

describe('acentos de los juegos de Lenguaje', () => {
  it('la tilde sale de la regla y coincide con la palabra bien escrita', async () => {
    const { _ACENTOS: A } = await import('./variantesLeng.js')
    const escritas = [...A.PAL34, ...A.PAL56, ...A.SOBRE].map((p) =>
      A.bienEscrita(p.slice(0, -1), p.at(-1)),
    )
    expect(escritas.join(' ')).toBe(
      'camión árbol lápiz reloj mesa pájaro canción música papá sofá fácil número ratón azúcar teléfono ventana corazón mariposa tomate jabalí lámpara pantalón césped café pelota caracol relámpago ' +
        'matemática electricidad difícil brújula murciélago compás jamás examen exámenes carácter ángel lápices corazones periódico también débil árboles república caminar libreta crisis maniquí ' +
        'cómpramelo devuélvemelo entrégaselo dígaselo explícamelo cuéntaselo escríbeselo',
    )
  })
})

describe('las sumas y restas se escriben como en el cuaderno (dueño, 07-11-2026)', () => {
  // «¿Cuánto es 10 más que 41?» confunde sumar con comparar (mayor que / menor
  // que): en Primaria la operación va como 41 + 10 o «41 más 10».
  it('ningún juego de Matemática pregunta «N más/menos que M»', () => {
    const mal = /\d+\s+(más|menos)\s+que\s+\d+|(diez|\d+)\s+(más|menos)\s+que\s+\d/i
    const ids = Object.keys(JUEGOS).filter((id) => id.startsWith('mat-'))
    for (const id of ids)
      for (const v of juegosDe(id))
        for (const n of NIVELES)
          for (let k = 0; k < 10; k++)
            for (const e of armarRonda(id, n, false, v.clave)) {
              expect(e.pregunta ?? '', `${id} ${v.clave}`).not.toMatch(mal)
              expect(e.hablar ?? '', `${id} ${v.clave}`).not.toMatch(mal)
            }
  })
})

describe('la tiendita no es siempre pan y leche (dueño, 07-11-2026)', () => {
  const textos = (id, clave) =>
    NIVELES.flatMap((n) =>
      Array.from({ length: 30 }, () =>
        armarRonda(id, n, false, clave).map((e) => `${e.pregunta ?? ''} ${e.contexto ?? ''}`),
      ).flat(),
    )

  it('los juegos de compra traen productos distintos', () => {
    for (const [id, clave] of [
      ['mat-1-n-f1', 'tienda'],
      ['mat-2-n-f0', 'tienda2'],
    ]) {
      const t = textos(id, clave).join(' ')
      const vistos = PRODUCTOS.filter((x) => t.includes(x.e) || t.includes(` ${x.s} `))
      expect(vistos.length, id).toBeGreaterThanOrEqual(8)
    }
  })

  it('pan y leche son la excepción en los problemas de Matemática', () => {
    const ids = Object.keys(JUEGOS).filter((id) => id.startsWith('mat-'))
    const todos = ids.flatMap((id) => juegosDe(id).flatMap((v) => textos(id, v.clave)))
    const pan = todos.filter((t) => /\b(pan|panes|leche)\b/i.test(t)).length
    expect(pan / todos.length).toBeLessThan(0.02)
  })

  it('el artículo concuerda con el producto («una salteña», «un choclo»)', () => {
    for (const x of PRODUCTOS) expect(un(x)).toBe(`${x.f ? 'una' : 'un'} ${x.s}`)
    const t = textos('mat-2-n-f0', 'tienda2').join(' ')
    for (const x of PRODUCTOS.filter((p) => p.f)) expect(t).not.toContain(`un ${x.s} `)
    for (const x of PRODUCTOS.filter((p) => !p.f)) expect(t).not.toContain(`una ${x.s} `)
  })

  it('los precios son creíbles para cada producto', () => {
    for (const x of PRODUCTOS)
      for (let k = 0; k < 20; k++) {
        const v = precioDe(x, 1, 200)
        expect(v).toBeGreaterThanOrEqual(x.precio[0])
        expect(v).toBeLessThanOrEqual(x.precio[1])
      }
  })
})
