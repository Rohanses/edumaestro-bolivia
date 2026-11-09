// @vitest-environment happy-dom
import { beforeEach, describe, expect, it } from 'vitest'
import {
  codigoPendiente,
  guardarCodigoPendiente,
  limpiarCodigoPendiente,
  tomarCodigoDeLaUrl,
} from './codigoPendiente.js'
import { enlaceDelCodigo } from './familia.js'
import { mensajeGrupo } from './refuerzoCasa.js'

describe('código que llega por enlace', () => {
  beforeEach(() => limpiarCodigoPendiente())

  it('el enlace del maestro lleva el código limpio y se recupera tal cual', () => {
    const url = new URL(enlaceDelCodigo('k7q2-m9xd', 'https://pdcfaster.com'))
    expect(url.pathname).toBe('/familia')
    window.history.replaceState(null, '', `/familia${url.search}&juego=tiendita`)
    expect(tomarCodigoDeLaUrl(window.location)).toBe('K7Q2M9XD')
    expect(codigoPendiente()).toBe('K7Q2M9XD')
    // Sale de la barra (no queda en el historial ni se comparte por error), lo demás se queda.
    expect(window.location.search).toBe('?juego=tiendita')
  })

  it('un código incompleto no se guarda', () => {
    window.history.replaceState(null, '', '/familia?codigo=K7Q2')
    expect(tomarCodigoDeLaUrl(window.location)).toBe('')
    expect(codigoPendiente()).toBe('')
    guardarCodigoPendiente('ab')
    expect(codigoPendiente()).toBe('')
  })

  it('el mensaje a una sola familia y el del grupo llevan el enlace de cada código', () => {
    const uno = mensajeGrupo({
      areaClave: 'mat',
      filas: [{ nombre: 'APAZA ANA', codigo: 'BTJ8GHKS' }],
      origen: 'https://pdcfaster.com',
    })
    expect(uno).toContain('https://pdcfaster.com/familia?codigo=BTJ8GHKS')
    expect(uno).toContain('toquen el enlace de abajo')
    const grupo = mensajeGrupo({
      areaClave: 'mat',
      filas: [
        { nombre: 'APAZA ANA', codigo: 'BTJ8GHKS' },
        { nombre: 'CHOQUE JUAN', codigo: 'S7JUYG6B' },
      ],
      origen: 'https://pdcfaster.com',
    })
    expect(grupo).toContain(
      '2. Choque Juan: S7JU-YG6B\nhttps://pdcfaster.com/familia?codigo=S7JUYG6B',
    )
  })
})
