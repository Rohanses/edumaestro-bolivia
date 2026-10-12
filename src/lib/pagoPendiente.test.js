import { describe, expect, it } from 'vitest'
import {
  VIGENCIA_MS,
  borrarPagoPendiente,
  guardarPagoPendiente,
  leerPagoPendiente,
} from './pagoPendiente.js'

// Almacén falso con la interfaz mínima de localStorage.
const almacenFalso = () => {
  const datos = new Map()
  return {
    getItem: (k) => (datos.has(k) ? datos.get(k) : null),
    setItem: (k, v) => datos.set(k, String(v)),
    removeItem: (k) => datos.delete(k),
  }
}

const completo = { clave: 'completo', nombre: 'Completo', precio: 25, creditos: 20, destacado: true }

describe('pago pendiente', () => {
  it('recuerda el paquete elegido al volver del banco', () => {
    const almacen = almacenFalso()
    guardarPagoPendiente(completo, { ahora: 1000, almacen })
    expect(leerPagoPendiente({ ahora: 2000, almacen })).toMatchObject({
      clave: 'completo',
      precio: 25,
      creditos: 20,
    })
  })

  it('pasados dos días ya no insiste, y lo olvida', () => {
    const almacen = almacenFalso()
    guardarPagoPendiente(completo, { ahora: 0, almacen })
    expect(leerPagoPendiente({ ahora: VIGENCIA_MS + 1, almacen })).toBeNull()
    expect(leerPagoPendiente({ ahora: 1, almacen })).toBeNull()
  })

  it('se borra al subir el comprobante o descartarlo', () => {
    const almacen = almacenFalso()
    guardarPagoPendiente(completo, { almacen })
    borrarPagoPendiente({ almacen })
    expect(leerPagoPendiente({ almacen })).toBeNull()
  })

  it('no rompe la recarga si el navegador no deja guardar ni leer', () => {
    const roto = {
      getItem: () => {
        throw new Error('modo privado')
      },
      setItem: () => {
        throw new Error('modo privado')
      },
      removeItem: () => {
        throw new Error('modo privado')
      },
    }
    expect(() => guardarPagoPendiente(completo, { almacen: roto })).not.toThrow()
    expect(leerPagoPendiente({ almacen: roto })).toBeNull()
    expect(() => borrarPagoPendiente({ almacen: roto })).not.toThrow()
  })

  it('ignora lo que no sea un pago guardado por la app', () => {
    const almacen = almacenFalso()
    almacen.setItem('pdcfast:pago-pendiente', '{roto')
    expect(leerPagoPendiente({ almacen })).toBeNull()
    almacen.setItem('pdcfast:pago-pendiente', JSON.stringify({ clave: 'x' }))
    expect(leerPagoPendiente({ almacen })).toBeNull()
  })
})
