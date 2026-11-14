import { describe, expect, it } from 'vitest'
import { DOBLE, EN_BLANCO } from './hojaRespuestas.js'
import {
  cambiarCantidad,
  claveCompleta,
  crearPrueba,
  editarPrueba,
  guardarLectura,
  quitarLecturas,
  quitarPregunta,
} from './pruebasBurbujas.js'
import { productoDeTrabajo } from './clasesDelMes.js'
import { fraccion } from './notasDeClase.js'

const FECHA = '2026-10-14'
const CLAVE = 'R:123'

function conClave(correctas) {
  const { trabajos, id } = crearPrueba({}, 'c1', {
    titulo: 'Prueba de fracciones',
    fecha: FECHA,
    preguntas: correctas.length,
  })
  const t = trabajos.c1[0]
  const prueba = {
    ...t.prueba,
    preguntas: t.prueba.preguntas.map((p, i) => ({ ...p, correcta: correctas[i] })),
  }
  return {
    ...editarPrueba({ trabajos, notas: {}, lecturas: {} }, 'c1', id, prueba),
    id,
    lecturas: {},
  }
}

describe('una prueba con hoja de burbujas', () => {
  it('nace como trabajo de SABER con puntaje sobre el número de preguntas', () => {
    const { trabajos } = crearPrueba({}, 'c1', {
      titulo: 'Prueba',
      fecha: FECHA,
      preguntas: 12,
      opciones: 5,
    })
    const t = trabajos.c1[0]
    expect(t).toMatchObject({ dimension: 'saber', medicion: 'puntaje', sobre: 12 })
    expect(t.prueba.preguntas).toHaveLength(12)
    expect(t.prueba.preguntas[0].opciones).toHaveLength(5)
    expect(claveCompleta(t.prueba)).toBe(false)
    // En el cuaderno es una casilla de conteo: aciertos sobre preguntas.
    expect(productoDeTrabajo(t)).toMatchObject({ dimension: 'saber', medicion: 'conteo', meta: 12 })
  })

  it('sin nombre no se crea', () => {
    expect(crearPrueba({}, 'c1', { titulo: ' ', fecha: FECHA })).toBeNull()
  })

  it('leer una hoja pone la nota de aciertos en la clase de su fecha', () => {
    const estado = conClave([0, 1, 2, 3])
    const r = guardarLectura(estado, 'c1', estado.id, CLAVE, [0, 1, EN_BLANCO, DOBLE])
    expect(r.resultado.aciertos).toBe(2)
    const marca = r.notas.c1[FECHA][CLAVE][`trabajo:${estado.id}`]
    expect(marca).toBe(2)
    expect(fraccion(productoDeTrabajo(estado.trabajos.c1[0]), marca)).toBe(0.5)
  })

  it('corregir la clave recalcula las notas de las hojas ya leídas', () => {
    const estado = conClave([0, 1, 2, 3])
    const leida = guardarLectura(estado, 'c1', estado.id, CLAVE, [0, 1, 1, 3])
    const t = estado.trabajos.c1[0]
    const corregida = {
      ...t.prueba,
      preguntas: t.prueba.preguntas.map((p, i) => (i === 2 ? { ...p, correcta: 1 } : p)),
    }
    const r = editarPrueba(
      { ...estado, notas: leida.notas, lecturas: leida.lecturas },
      'c1',
      estado.id,
      corregida,
    )
    expect(r.notas.c1[FECHA][CLAVE][`trabajo:${estado.id}`]).toBe(4)
  })

  it('cambiar la cantidad de preguntas conserva las ya escritas y mueve el puntaje', () => {
    const estado = conClave([0, 1, 2, 3])
    const t = estado.trabajos.c1[0]
    const mas = cambiarCantidad(t.prueba, 6)
    expect(mas.preguntas.slice(0, 4).map((p) => p.correcta)).toEqual([0, 1, 2, 3])
    const r = editarPrueba(estado, 'c1', estado.id, mas)
    expect(r.trabajos.c1[0].sobre).toBe(6)
  })

  it('al quitar la prueba se van sus lecturas', () => {
    const lecturas = { c1: { a: { x: 1 }, b: { y: 2 } } }
    expect(quitarLecturas(lecturas, 'c1', 'a')).toEqual({ c1: { b: { y: 2 } } })
  })
})

describe('parte 3: tipo, valor y versiones de la prueba', async () => {
  const { cambiarTipo, cambiarValor, ponerVersiones } = await import('./pruebasBurbujas.js')
  const { TIPOS } = await import('./hojaRespuestas.js')
  const base = crearPrueba({}, 'c1', { titulo: 'P', fecha: FECHA, preguntas: 3 }).trabajos.c1[0]
    .prueba

  it('V o F lleva dos burbujas; la abierta, una por punto y no necesita clave', () => {
    let p = cambiarTipo(base, 0, TIPOS.VF)
    expect(p.preguntas[0].opciones).toHaveLength(2)
    p = cambiarTipo(p, 1, TIPOS.ABIERTA)
    p = cambiarValor(p, 1, 4)
    expect(p.preguntas[1].opciones).toHaveLength(5)
    p = { ...p, preguntas: p.preguntas.map((q, i) => (i === 1 ? q : { ...q, correcta: 0 })) }
    expect(claveCompleta(p)).toBe(true)
    // Volver a opción múltiple devuelve las alternativas de la prueba.
    expect(cambiarTipo(p, 1, TIPOS.OPCION).preguntas[1].opciones).toHaveLength(4)
  })

  it('el «sobre» sigue al valor de las preguntas', () => {
    const { trabajos, id } = crearPrueba({}, 'c1', { titulo: 'P', fecha: FECHA, preguntas: 3 })
    const p = cambiarValor(trabajos.c1[0].prueba, 0, 3)
    expect(
      editarPrueba({ trabajos, notas: {}, lecturas: {} }, 'c1', id, p).trabajos.c1[0].sobre,
    ).toBe(5)
  })

  it('las versiones guardan su semilla; quitarlas la deja para volver a la misma B', () => {
    const con = ponerVersiones(base, true)
    expect(con.versiones).toBe(2)
    expect(con.semilla).toBeTruthy()
    const sin = ponerVersiones(con, false)
    expect(sin.versiones).toBeUndefined()
    expect(ponerVersiones(sin, true).semilla).toBe(con.semilla)
  })
})

describe('parte 3b: respuesta numérica', async () => {
  const { cambiarTipo, cambiarNumerica } = await import('./pruebasBurbujas.js')
  const { TIPOS, corregir } = await import('./hojaRespuestas.js')
  const base = crearPrueba({}, 'c1', { titulo: 'P', fecha: FECHA, preguntas: 2 }).trabajos.c1[0]
    .prueba

  it('la numérica pide un número que entre en sus cifras para tener la clave lista', () => {
    let p = cambiarTipo(base, 0, TIPOS.NUMERICA)
    p = { ...p, preguntas: p.preguntas.map((q, i) => (i === 1 ? { ...q, correcta: 2 } : q)) }
    expect(p.preguntas[0]).toMatchObject({
      tipo: TIPOS.NUMERICA,
      digitos: 3,
      decimales: 0,
      opciones: [],
    })
    expect(claveCompleta(p)).toBe(false)
    p = cambiarNumerica(p, 0, { correcta: '12,5' })
    expect(claveCompleta(p)).toBe(false) // 12,5 necesita una decimal
    p = cambiarNumerica(p, 0, { decimales: 1 })
    expect(claveCompleta(p)).toBe(true)
    expect(corregir(p.preguntas, ['125', 2]).aciertos).toBe(2)
    // Las decimales nunca son todas las cifras.
    expect(cambiarNumerica(p, 0, { digitos: 1, decimales: 2 }).preguntas[0].decimales).toBe(0)
    // Volver a opción múltiple quita las cifras.
    expect(cambiarTipo(p, 0, TIPOS.OPCION).preguntas[0].digitos).toBeUndefined()
  })
})

describe('quitar una pregunta que no se quiere (14-11-2026)', () => {
  const base = crearPrueba({}, 'c1', { titulo: 'P', fecha: '2026-11-14', preguntas: 3 }).trabajos
    .c1[0].prueba
  const prueba = {
    ...base,
    preguntas: base.preguntas.map((p, i) => ({ ...p, texto: `P${i + 1}`, correcta: i % 2 })),
  }

  it('quita la del medio, no sólo la última, y las demás conservan su clave', () => {
    const nueva = quitarPregunta(prueba, 1)
    expect(nueva.preguntas.map((p) => [p.texto, p.correcta])).toEqual([
      ['P1', 0],
      ['P3', 0],
    ])
  })

  it('siempre deja al menos una pregunta', () => {
    const una = quitarPregunta(quitarPregunta(prueba, 0), 0)
    expect(quitarPregunta(una, 0).preguntas).toHaveLength(1)
  })
})
