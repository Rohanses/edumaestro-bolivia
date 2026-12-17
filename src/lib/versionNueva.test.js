import { describe, it, expect, vi, beforeEach } from 'vitest'

// El módulo guarda estado (qué versión quedó esperando, qué service worker hay),
// así que cada prueba arranca con una copia limpia.
let mod
beforeEach(async () => {
  vi.resetModules()
  mod = await import('./versionNueva.js')
})

describe('cuándo la app se pasa a la versión nueva', () => {
  it('el cuaderno y Nuevo PDC tienen trabajo abierto; el resto no', () => {
    expect(mod.hayTrabajoAbierto('/cuaderno')).toBe(true)
    expect(mod.hayTrabajoAbierto('/nuevo-pdc')).toBe(true)
    expect(mod.hayTrabajoAbierto('/nuevo-pdc-especial')).toBe(true)
    expect(mod.hayTrabajoAbierto('/historial')).toBe(false)
    expect(mod.hayTrabajoAbierto('/dashboard')).toBe(false)
    expect(mod.hayTrabajoAbierto('/cuadernos-viejos')).toBe(false)
  })

  it('fuera de una pantalla con trabajo se aplica en el momento', () => {
    const aplicar = vi.fn()
    expect(mod.versionNuevaLista(aplicar, '/historial')).toBe(true)
    expect(aplicar).toHaveBeenCalledTimes(1)
  })

  it('en el cuaderno espera a que el maestro cambie de pantalla, y se aplica una sola vez', () => {
    const aplicar = vi.fn()
    expect(mod.versionNuevaLista(aplicar, '/cuaderno')).toBe(false)
    expect(mod.intentarActualizar('/nuevo-pdc')).toBe(false)
    expect(aplicar).not.toHaveBeenCalled()
    expect(mod.intentarActualizar('/historial')).toBe(true)
    expect(mod.intentarActualizar('/dashboard')).toBe(false)
    expect(aplicar).toHaveBeenCalledTimes(1)
  })
})

describe('en CHISPA la versión nueva pregunta antes (un niño puede estar jugando)', () => {
  it('no recarga sola en ninguna pantalla y avisa al letrero', () => {
    mod.preguntarAntesDeActualizar()
    const aviso = vi.fn()
    mod.alHaberVersionNueva(aviso)
    const aplicar = vi.fn()
    expect(mod.versionNuevaLista(aplicar, '/familia')).toBe(false)
    expect(mod.intentarActualizar('/')).toBe(false)
    expect(aplicar).not.toHaveBeenCalled()
    expect(aviso).toHaveBeenCalledTimes(1)
  })

  it('el botón «Actualizar» del letrero la aplica', async () => {
    mod.preguntarAntesDeActualizar()
    const aplicar = vi.fn()
    mod.versionNuevaLista(aplicar, '/familia')
    expect(await mod.buscarVersionNueva()).toBe('llegando')
    expect(aplicar).toHaveBeenCalledTimes(1)
  })

  it('quien se suscribe tarde igual se entera de la que ya esperaba', () => {
    mod.preguntarAntesDeActualizar()
    mod.versionNuevaLista(vi.fn(), '/familia')
    const aviso = vi.fn()
    mod.alHaberVersionNueva(aviso)
    expect(aviso).toHaveBeenCalledTimes(1)
  })
})

describe('buscar la versión nueva a pedido del maestro', () => {
  it('sin service worker lo dice, en vez de prometer que está al día', async () => {
    expect(await mod.buscarVersionNueva()).toBe('sin-sw')
  })

  it('si una versión quedaba esperando por la pantalla, el botón la aplica ahí mismo', async () => {
    const aplicar = vi.fn()
    mod.versionNuevaLista(aplicar, '/cuaderno')
    expect(mod.versionEsperando()).toBe(true)
    expect(await mod.buscarVersionNueva()).toBe('llegando')
    expect(aplicar).toHaveBeenCalledTimes(1)
    expect(mod.versionEsperando()).toBe(false)
  })

  it('destraba la versión que se quedó EN ESPERA: es el caso del celular del 23-09-2026', async () => {
    const forzar = vi.fn()
    const update = vi.fn().mockResolvedValue()
    mod.conectarServiceWorker({ registration: { update, waiting: {} }, forzar })
    expect(await mod.buscarVersionNueva()).toBe('llegando')
    expect(update).toHaveBeenCalled()
    expect(forzar).toHaveBeenCalledTimes(1)
  })

  it('con la última versión ya puesta contesta que está al día', async () => {
    const forzar = vi.fn()
    mod.conectarServiceWorker({
      registration: { update: vi.fn().mockResolvedValue(), waiting: null, installing: null },
      forzar,
    })
    expect(await mod.buscarVersionNueva()).toBe('aldia')
    expect(forzar).not.toHaveBeenCalled()
  })

  it('si se está bajando, avisa que viene en camino', async () => {
    mod.conectarServiceWorker({
      registration: { update: vi.fn().mockResolvedValue(), waiting: null, installing: {} },
      forzar: vi.fn(),
    })
    expect(await mod.buscarVersionNueva()).toBe('llegando')
  })

  it('si el navegador falla al comprobar no miente diciendo que está al día', async () => {
    mod.conectarServiceWorker({
      registration: { update: vi.fn().mockRejectedValue(new Error('sin red')) },
      forzar: vi.fn(),
    })
    expect(await mod.buscarVersionNueva()).toBe('sin-sw')
  })

  it('la versión se puede mostrar siempre, aunque no se haya inyectado al compilar', () => {
    expect(typeof mod.VERSION_APP).toBe('string')
    expect(mod.VERSION_APP.length).toBeGreaterThan(0)
  })
})
