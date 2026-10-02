import { describe, expect, it, vi } from 'vitest'
import { esErrorDeVersion, recargarUnaVez, siEsVersionVieja } from './recargaPorVersion.js'

const almacen = () => {
  const datos = {}
  return { getItem: (k) => datos[k] ?? null, setItem: (k, v) => (datos[k] = v) }
}

describe('la pantalla de una versión que ya no está en el servidor', () => {
  it('reconoce el error de cada navegador y no confunde otros errores', () => {
    expect(
      esErrorDeVersion(
        new TypeError('Failed to fetch dynamically imported module: https://x/assets/a.js'),
      ),
    ).toBe(true)
    expect(esErrorDeVersion(new TypeError('Importing a module script failed.'))).toBe(true)
    expect(esErrorDeVersion(new Error('error loading dynamically imported module'))).toBe(true)
    expect(
      esErrorDeVersion(new TypeError("Cannot read properties of undefined (reading 'map')")),
    ).toBe(false)
    expect(esErrorDeVersion(null)).toBe(false)
  })

  it('recarga una vez y, si vuelve a fallar enseguida, no entra en bucle', () => {
    const a = almacen()
    const recargar = vi.fn()
    expect(recargarUnaVez({ ahora: 1_000_000, almacen: a, recargar })).toBe(true)
    expect(recargarUnaVez({ ahora: 1_030_000, almacen: a, recargar })).toBe(false)
    expect(recargar).toHaveBeenCalledTimes(1)
    // Pasado el minuto, otro despliegue puede volver a necesitarlo.
    expect(recargarUnaVez({ ahora: 1_070_000, almacen: a, recargar })).toBe(true)
    expect(recargar).toHaveBeenCalledTimes(2)
  })
})

describe('las descargas con la app vieja abierta', () => {
  // 02-10-2026: en el celular, con el cuaderno abierto desde antes de publicar,
  // los cuadernillos y las credenciales (cargan aparte la librería de QR) fallaban.
  it('avisa que se actualiza en vez de mostrar el error; los demás errores siguen igual', () => {
    vi.useFakeTimers()
    const avisar = vi.fn()
    expect(
      siEsVersionVieja(new TypeError('Failed to fetch dynamically imported module: x'), { avisar }),
    ).toBe(true)
    expect(avisar.mock.calls[0][0]).toMatch(/versión nueva/)
    expect(siEsVersionVieja(new Error('Sin créditos'), { avisar })).toBe(false)
    expect(avisar).toHaveBeenCalledTimes(1)
    vi.useRealTimers()
  })
})
