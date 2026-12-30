import { describe, expect, it } from 'vitest'
import { botonesDelInicio, saludoDelBuho } from './inicioBuho.js'

const hoyConClase = {
  items: [{ estado: 'en-curso', curso: { id: 'c1', label: '4.° B', total: 30, lista: 0 } }],
}

describe('Inicio con el búho', () => {
  it('lo urgente primero: con una lista por pasar, la clase va arriba y el búho lo dice', () => {
    expect(botonesDelInicio({ hoy: hoyConClase, cursos: 2 }).map((b) => b.id)).toEqual([
      'clase',
      'pdc',
      'notas',
      'imprimir',
    ])
    expect(saludoDelBuho({ nombre: 'Ana', hoy: hoyConClase })).toMatchObject({
      linea: 'Ahora te toca pasar lista en',
      curso: '4.° B',
    })
  })

  it('sin clase pendiente, planificar va primero', () => {
    const b = botonesDelInicio({ hoy: null, cursos: 0, detallePDC: 'Te toca el PDC 2' })
    expect(b[0]).toMatchObject({ id: 'pdc', detalle: 'Te toca el PDC 2' })
    expect(b[1].detalle).toBe('Arma tu cuaderno')
  })

  it('una lista ya pasada no se vuelve a pedir', () => {
    const pasada = {
      items: [{ estado: 'en-curso', curso: { id: 'c1', label: '4.° B', total: 30, lista: 30 } }],
    }
    expect(saludoDelBuho({ nombre: 'Ana', hoy: pasada }).linea).toBe(
      'Hoy ya pasaste todas tus listas.',
    )
    expect(botonesDelInicio({ hoy: pasada, cursos: 1 })[0].id).toBe('pdc')
  })

  it('si la clase ya pasó sin lista, no dice que pasó todas', () => {
    const sinLista = {
      items: [{ estado: 'pasada', curso: { id: 'c1', label: '4.° B', total: 30, lista: 0 } }],
    }
    expect(saludoDelBuho({ nombre: 'Ana', hoy: sinLista }).linea).toBe(
      'Tus clases de hoy ya terminaron.',
    )
  })

  it('a medias gana a «te toca»', () => {
    expect(saludoDelBuho({ nombre: 'Ana', aMedias: 1, tocaNum: 3 }).linea).toBe(
      'Tienes un PDC a medias.',
    )
    expect(saludoDelBuho({ nombre: '', tocaNum: 3 })).toEqual({
      hola: '¡Hola, profe!',
      linea: 'Te toca el PDC 3.',
    })
  })
})
