import { describe, expect, it, vi } from 'vitest'
import { armarRegistro, crearFiltro, escucharErrores, esRuido, limpiar } from './registroErrores.js'

describe('Registro de errores (28-12-2026)', () => {
  it('no registra el ruido: internet cortado, extensiones, ResizeObserver', () => {
    expect(esRuido('TypeError: Failed to fetch')).toBe(true)
    expect(esRuido('ResizeObserver loop completed with undelivered notifications.')).toBe(true)
    expect(esRuido('Script error.')).toBe(true)
    expect(armarRegistro(new Error('x'), {})).not.toBeNull()
    const ext = new Error('boom')
    ext.stack = 'Error: boom\n at chrome-extension://abc/x.js:1'
    expect(armarRegistro(ext)).toBeNull()
  })

  it('no manda datos personales: tapa correos y números largos, quita el «?» de la ruta', () => {
    expect(limpiar('falló para ana@gmail.com con CI 12345678', 300)).toBe(
      'falló para [correo] con CI [número]',
    )
    const r = armarRegistro(new TypeError('x is undefined'), {
      ruta: '/familia?codigo=ABC123#a',
      sitio: 'chispa',
      version: '2026.12.28',
    })
    expect(r.p_ruta).toBe('/familia')
    expect(r.p_mensaje).toBe('TypeError: x is undefined')
    expect(r.p_sitio).toBe('chispa')
  })

  it('corta lo largo', () => {
    const r = armarRegistro(new Error('a'.repeat(1000)))
    expect(r.p_mensaje).toHaveLength(300)
  })

  it('cada error una vez por sesión, y como mucho 10', () => {
    const pasa = crearFiltro(2)
    const a = { p_mensaje: 'a', p_ruta: '/' }
    expect(pasa(a)).toBe(true)
    expect(pasa({ ...a })).toBe(false)
    expect(pasa({ p_mensaje: 'b', p_ruta: '/' })).toBe(true)
    expect(pasa({ p_mensaje: 'c', p_ruta: '/' })).toBe(false)
    expect(pasa(null)).toBe(false)
  })

  it('escucha error y promesas rechazadas, y si el envío falla no rompe nada', async () => {
    const oyentes = {}
    const win = { addEventListener: (t, f) => (oyentes[t] = f) }
    const enviar = vi.fn(() => Promise.reject(new Error('sin red')))
    escucharErrores({ enviar, contexto: () => ({ ruta: '/cuaderno' }), win })
    oyentes.error({ error: new Error('uno') })
    oyentes.unhandledrejection({ reason: new Error('dos') })
    oyentes.unhandledrejection({ reason: new Error('dos') })
    await Promise.resolve()
    expect(enviar).toHaveBeenCalledTimes(2)
    expect(enviar.mock.calls[0][0].p_ruta).toBe('/cuaderno')
  })
})

describe('/admin → Errores', () => {
  it('junta los mismos errores y cuenta pantallas y personas', async () => {
    const { agruparErrores } = await import('./registroErrores.js')
    const g = agruparErrores([
      {
        mensaje: 'A',
        creado: '2026-12-28T10:00:00Z',
        ruta: '/cuaderno',
        sitio: 'pdcfaster',
        usuario_id: 'u1',
      },
      {
        mensaje: 'B',
        creado: '2026-12-28T09:00:00Z',
        ruta: '/familia',
        sitio: 'chispa',
        usuario_id: null,
      },
      {
        mensaje: 'A',
        creado: '2026-12-28T08:00:00Z',
        ruta: '/cuaderno',
        sitio: 'pdcfaster',
        usuario_id: 'u2',
      },
      {
        mensaje: 'A',
        creado: '2026-12-28T07:00:00Z',
        ruta: '/nuevo-pdc',
        sitio: 'pdcfaster',
        usuario_id: 'u1',
      },
    ])
    expect(g.map((x) => x.mensaje)).toEqual(['A', 'B'])
    expect(g[0]).toMatchObject({
      veces: 3,
      usuarios: 2,
      rutas: ['/cuaderno', '/nuevo-pdc'],
      ultimo: '2026-12-28T10:00:00Z',
    })
  })
})
