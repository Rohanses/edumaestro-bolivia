import { describe, expect, it } from 'vitest'
import { ACCIONES } from './accionesInicio.js'
import { filtrarHerramientas } from './panelCuaderno.js'

const primero = (busqueda) => filtrarHerramientas(ACCIONES, { busqueda })[0]?.id

describe('el buscador de Inicio', () => {
  it('encuentra con las palabras del maestro, no sólo con el nombre del botón', () => {
    expect(primero('faltas')).toBe('lista')
    expect(primero('comprar creditos')).toBe('recargar')
    expect(primero('nivelacion')).toBe('ruta')
    expect(primero('descargar word')).toBe('mis-pdc')
    expect(primero('escudo')).toBe('escudo')
    expect(primero('membrete')).toBe('escudo')
  })
  it('cada acción lleva a algún lado, y las del Cuaderno abren su herramienta', () => {
    for (const a of ACCIONES) expect(Boolean(a.a || a.recargar)).toBe(true)
    const conHerramienta = ACCIONES.filter((a) => a.herramienta)
    expect(conHerramienta.every((a) => a.a === '/cuaderno')).toBe(true)
    expect(new Set(ACCIONES.map((a) => a.id)).size).toBe(ACCIONES.length)
  })
})
