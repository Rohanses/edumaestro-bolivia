import { describe, expect, it } from 'vitest'
import { pistaDelError, restaAlReves } from './pistasError.js'
import { clasificar, informe, porqueError } from './escalera.js'

const q = (pregunta, correcta, extra = {}) => ({
  pregunta,
  correcta,
  pista: 'La pista de siempre.',
  ...extra,
})

describe('pistas según el error', () => {
  it('suma: distingue restar, olvidar la llevada y quedarse por uno', () => {
    const e = q('47 + 25 = ?', 72)
    expect(pistaDelError(e, 22)).toMatchObject({ tipo: 'restaEnSuma' })
    expect(pistaDelError(e, 62)).toMatchObject({ tipo: 'llevada' })
    expect(pistaDelError(e, 73).texto).toContain('Te pasaste por uno')
    expect(pistaDelError(e, 71).texto).toContain('Te faltó uno')
    expect(pistaDelError(e, 72)).toBe(null) // la correcta no lleva pista
    expect(pistaDelError(e, 40)).toBe(null) // no se reconoce: queda la de siempre
    // Sin llevada, 10 menos no es «se olvidó la que lleva».
    expect(pistaDelError(q('41 + 25 = ?', 66), 56)).toBe(null)
  })

  it('resta: sumar, restar al revés en una columna y el préstamo sin descontar', () => {
    const e = q('52 − 17 = ?', 35)
    expect(pistaDelError(e, 69)).toMatchObject({ tipo: 'sumaEnResta' })
    expect(restaAlReves(52, 17)).toBe(45)
    expect(pistaDelError(e, 45)).toMatchObject({ tipo: 'prestamo' })
    expect(pistaDelError(q('52 - 17 = ?', 35), 45)).toMatchObject({ tipo: 'prestamo' })
  })

  it('el número que falta: sumar los dos que ve', () => {
    expect(pistaDelError(q('5 + ? = 12', 7), 17)).toMatchObject({ tipo: 'faltante' })
    expect(pistaDelError(q('4 × ? = 28', 7), 24)).toMatchObject({ tipo: 'faltante' })
    expect(pistaDelError(q('4 × ? = 28', 7), 6).texto).toContain('4 × 6 da 24')
  })

  it('operaciones combinadas: hacerlas en el orden en que se leen', () => {
    expect(pistaDelError(q('3 + 4 × 5 = ?', 23), 35)).toMatchObject({ tipo: 'jerarquia' })
    const par = pistaDelError(q('(2 + 3) × 4 = ?', 20), 14)
    expect(par.texto).toContain('paréntesis')
    expect(pistaDelError(q('10 − 2 × 3 + 1 = ?', 5), 25)).toMatchObject({ tipo: 'jerarquia' })
  })

  it('series: contar de uno en uno o pasarse un salto', () => {
    const e = { serie: [5, 10, 15, 20, '?'], correcta: 25, pregunta: '¿Qué número sigue?' }
    expect(pistaDelError(e, 26).texto).toContain('de 5 en 5')
    expect(pistaDelError(e, 30)).toMatchObject({ tipo: 'saltoSerie' })
    expect(pistaDelError(e, 10).texto).toContain('suben')
    const baja = { serie: [40, 30, '?', 10], correcta: 20 }
    expect(pistaDelError(baja, 10)).toMatchObject({ tipo: 'saltoSerie' })
  })

  it('problemas con palabras: qué cuenta hizo con los dos números', () => {
    const junta = q('Mamá compró 5 panes y después 3 más. ¿Cuántos panes tiene?', 8)
    expect(pistaDelError(junta, 2)).toMatchObject({ tipo: 'restaEnSuma' })
    expect(pistaDelError(junta, 5).texto).toContain('sólo una parte')
    expect(pistaDelError(junta, 9).texto).toContain('por uno')
    const quita = q('Había 9 naranjas. Se comieron 4. ¿Cuántas quedan?', 5)
    expect(pistaDelError(quita, 13)).toMatchObject({ tipo: 'sumaEnResta' })
    expect(pistaDelError(quita, 4).texto).toContain('se quita')
    expect(pistaDelError(q('3 bolsas con 6 panes cada una. ¿Cuántos panes?', 18), 9)).toMatchObject(
      { tipo: 'suma' },
    )
    expect(
      pistaDelError(q('12 cuadernos para 3 cursos, igual para todos. ¿Cuántos a cada uno?', 4), 9),
    ).toMatchObject({
      tipo: 'resta',
    })
  })

  it('no inventa: sin número o sin pregunta reconocible no hay pista propia', () => {
    expect(pistaDelError(q('¿Qué cuerpo es?', 'cubo'), 'esfera')).toBe(null)
    expect(pistaDelError(q('¿Cuántos eligieron fútbol?', 12), 30)).toBe(null)
    // Con tres números en el problema no se adivina qué cuenta hizo.
    expect(pistaDelError(q('Compras 3 cuadernos de 5 Bs. y 2 libros de 10 Bs.', 35), 20)).toBe(null)
  })

  it('el juego usa la pista propia y, si no hay, la de siempre', () => {
    expect(porqueError(q('47 + 25 = ?', 72), 22)).toContain('Restaste')
    expect(porqueError(q('47 + 25 = ?', 72), 40)).toBe('La pista de siempre.')
    // La multiplicación con maple sigue mostrando su dibujo explicado.
    expect(
      porqueError({ op: 'mul', ayudaTipo: 'maple', f: 3, c: 4, a: 3, b: 4, p: 12 }, 7),
    ).toContain('3 filas de 4')
  })

  it('el informe del papá cuenta estos errores, sin mezclarlos con las tablas', () => {
    const e = q('47 + 25 = ?', 72)
    expect(clasificar(e, 62)).toBe('llevada')
    expect(clasificar(e, 73)).toBe(null) // un «casi» no dice cómo piensa
    const errores = [
      { tipo: 'llevada', x: 62, pregunta: '47 + 25 = ?' },
      { tipo: 'llevada', x: 51, pregunta: '36 + 25 = ?' },
    ]
    const inf = informe('mat-2-n-f0', errores, { solo: 4, ayuda: 0, no: 2, total: 6 })
    expect(inf.que[0]).toContain('la que lleva')
    expect(inf.tablas).toEqual([])
    expect(inf.consejos[0]).toContain('atado')
  })
})
