import 'fake-indexeddb/auto'
import { describe, expect, it } from 'vitest'
import {
  buscarEnPadron,
  cuantasPorSubir,
  encolarMarca,
  guardarPadron,
  marcasLocales,
  olvidarPuerta,
  subirPendientes,
} from './cola.js'

const marca = (id, hora = new Date().toISOString()) => ({
  id,
  estudiante_id: 'e1',
  metodo: 'qr',
  hora_celular: hora,
})

describe('la puerta sin internet', () => {
  it('el padrón se reemplaza entero: una tarjeta dada de baja deja de abrir', async () => {
    await guardarPadron('ue1', 'u1', [
      { token: 'T1', nombre: 'Ana P.' },
      { token: 'T2', nombre: 'Beto P.' },
    ])
    await guardarPadron('ue1', 'u1', [{ token: 'T1', nombre: 'Ana P.' }])
    expect(await buscarEnPadron('ue1', 'u1', 'T2')).toBeNull()
    expect((await buscarEnPadron('ue1', 'u1', 'T1')).nombre).toBe('Ana P.')
  })

  it('un colegio no ve el padrón de otro en el mismo celular', async () => {
    expect(await buscarEnPadron('ue2', 'u1', 'T1')).toBeNull()
  })

  it('si la subida falla, las marcas quedan; cuando vuelve la señal, suben', async () => {
    await encolarMarca('ue3', 'u1', marca('m1'))
    await encolarMarca('ue3', 'u1', marca('m2'))
    const r = await subirPendientes('ue3', 'u1', async () => {
      throw new Error('sin señal')
    })
    expect(r.error).toBe('sin señal')
    expect(await cuantasPorSubir('ue3', 'u1')).toBe(2)
    const enviados = []
    await subirPendientes('ue3', 'u1', async (lote) => enviados.push(...lote))
    expect(enviados.map((m) => m.id).sort()).toEqual(['m1', 'm2'])
    expect(enviados[0]).not.toHaveProperty('subida')
    expect(await cuantasPorSubir('ue3', 'u1')).toBe(0)
  })

  it('lo subido hace más de 2 días se borra del celular', async () => {
    await encolarMarca('ue4', 'u1', marca('vieja', '2027-03-01T12:00:00Z'))
    await subirPendientes('ue4', 'u1', async () => {}, new Date('2027-03-05T12:00:00Z'))
    expect(await marcasLocales('ue4', 'u1')).toEqual([])
  })

  it('al cerrar sesión NUNCA se borra lo que no subió', async () => {
    await encolarMarca('ue5', 'u1', marca('m9'))
    expect(await olvidarPuerta('ue5', 'u1')).toEqual({ borrado: false, quedan: 1 })
    expect(await cuantasPorSubir('ue5', 'u1')).toBe(1)
    await subirPendientes('ue5', 'u1', async () => {})
    expect(await olvidarPuerta('ue5', 'u1')).toEqual({ borrado: true, quedan: 0 })
  })
})

describe('la salida sin internet (cola de recojos)', () => {
  it('los recojos van en su propia cola: subir las marcas no los toca', async () => {
    await encolarMarca('ue9', 'u1', marca('m9'))
    await encolarMarca(
      'ue9',
      'u1',
      { id: 'r1', estudiante_id: 'e1', adulto_id: 'a1', hora_celular: new Date().toISOString() },
      'recojos',
    )
    expect(await cuantasPorSubir('ue9', 'u1')).toBe(2)
    await subirPendientes('ue9', 'u1', async (lote) => lote.map((m) => m.id))
    expect(await cuantasPorSubir('ue9', 'u1', 'marcas')).toBe(0)
    expect(await cuantasPorSubir('ue9', 'u1', 'recojos')).toBe(1)
    await subirPendientes('ue9', 'u1', async (lote) => lote.map((m) => m.id), new Date(), 'recojos')
    expect(await cuantasPorSubir('ue9', 'u1')).toBe(0)
  })

  it('el padrón de recojo no se mezcla con el de entrada', async () => {
    await guardarPadron('ue9', 'u1', [{ token: 'A1', nombre: 'Rosa M.' }], 'padron_recojo')
    expect(await buscarEnPadron('ue9', 'u1', 'A1')).toBeNull()
    expect((await buscarEnPadron('ue9', 'u1', 'A1', 'padron_recojo')).nombre).toBe('Rosa M.')
  })

  it('no deja olvidar el celular con un recojo sin subir', async () => {
    await encolarMarca(
      'ue10',
      'u1',
      { id: 'r2', estudiante_id: 'e1', hora_celular: new Date().toISOString() },
      'recojos',
    )
    expect(await olvidarPuerta('ue10', 'u1')).toEqual({ borrado: false, quedan: 1 })
  })
})
