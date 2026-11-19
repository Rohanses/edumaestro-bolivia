import { existsSync } from 'node:fs'
import { fileURLToPath } from 'node:url'
import { describe, expect, it } from 'vitest'
import {
  ALDEA,
  aldeaDe,
  monedasPara,
  figuraNuevaDeAldea,
  nombreDescarga,
  pdfDe,
} from './aldeaNavidena.js'

describe('aldea navideña: casa gratis y 15 monedas por figura', () => {
  it('trae las 20 figuras en orden, cada una con su PDF', () => {
    expect(ALDEA).toHaveLength(20)
    ALDEA.forEach((fig, i) => {
      expect(fig.n).toBe(i + 1)
      expect(fig.pdf).toMatch(/^\/aldea\/\d\d-[a-z-]+\.pdf(\?v=\d+)?$/)
      expect(fig.pdfA4).toBe(fig.pdf.replace('/aldea/', '/aldea/a4/'))
    })
  })
  it('sin monedas ya tiene la casa', () => {
    expect(aldeaDe(0)).toMatchObject({ abiertas: 1, faltan: 15 })
    expect(aldeaDe(undefined).abiertas).toBe(1)
  })
  it('cada 15 monedas abre una más, sin gastarlas', () => {
    expect(aldeaDe(14)).toMatchObject({ abiertas: 1, faltan: 1 })
    expect(aldeaDe(15)).toMatchObject({ abiertas: 2, faltan: 15 })
    expect(aldeaDe(45).abiertas).toBe(4)
    expect(monedasPara(20)).toBe(285)
  })
  it('con 285 monedas tiene la aldea completa y no pasa de 20', () => {
    expect(aldeaDe(284)).toMatchObject({ abiertas: 19, faltan: 1 })
    expect(aldeaDe(285)).toMatchObject({ abiertas: 20, completa: true, faltan: 0, proxima: null })
    expect(aldeaDe(5000).abiertas).toBe(20)
  })
  it('avisa la figura nueva sólo al cruzar las 15 monedas', () => {
    expect(figuraNuevaDeAldea(10, 14)).toBeNull()
    expect(figuraNuevaDeAldea(13, 16)?.nombre).toBe('Iglesia')
    expect(figuraNuevaDeAldea(284, 300)?.n).toBe(20)
    expect(figuraNuevaDeAldea(285, 500)).toBeNull()
  })
  it('el PDF se guarda con un nombre que la familia reconoce', () => {
    expect(nombreDescarga(ALDEA[0])).toBe('Aldea navidena - 01 Casa navidena (Carta).pdf')
    expect(nombreDescarga(ALDEA[8], 'a4')).toBe('Aldea navidena - 09 Arbol de Navidad (A4).pdf')
    expect(nombreDescarga(ALDEA[12])).toBe('Aldea navidena - 13 Muneco de nieve (Carta).pdf')
  })
  it('las figuras rehechas cambian de dirección para no quedar en la caché del celular', () => {
    for (const [n, ver] of [
      [2, 2],
      [3, 2],
      [4, 2],
      [5, 3],
      [6, 2],
      [20, 2],
    ]) {
      expect(ALDEA[n - 1].pdf).toMatch(new RegExp(`\\?v=${ver}$`))
      expect(ALDEA[n - 1].pdfA4).toMatch(new RegExp(`\\?v=${ver}$`))
    }
    expect(ALDEA[0].pdf).toBe('/aldea/01-casa-navidena.pdf')
  })
  it('cada figura existe en Carta y en A4, y por defecto se baja la Carta', () => {
    for (const fig of ALDEA) {
      for (const ruta of [fig.pdf, fig.pdfA4])
        expect(
          existsSync(fileURLToPath(new URL(`../../public${ruta.split('?')[0]}`, import.meta.url))),
        ).toBe(true)
      expect(pdfDe(fig)).toBe(fig.pdf)
      expect(pdfDe(fig, 'a4')).toBe(fig.pdfA4)
    }
  })
})
