import { describe, expect, it } from 'vitest'
import { readFileSync } from 'node:fs'
import { FUENTES_CHISPA, aplicarMarcaChispa } from './marcaChispa.js'

describe('CHISPA con estilo de videojuego (dueño, 17-12-2026)', () => {
  // Un documento de juguete: happy-dom intentaría bajar las letras de Google.
  const elemento = () => {
    const attrs = {}
    return {
      attrs,
      setAttribute: (k, v) => (attrs[k] = v),
      getAttribute: (k) => attrs[k] ?? null,
    }
  }
  const documento = () => {
    const html = elemento()
    const agregados = []
    return {
      html,
      agregados,
      documentElement: html,
      head: { appendChild: (el) => agregados.push(el) },
      createElement: () => elemento(),
      querySelector: (sel) =>
        sel === 'link[data-fuentes-chispa]'
          ? (agregados.find((el) => 'data-fuentes-chispa' in el.attrs) ?? null)
          : null,
    }
  }

  it('va siempre de noche y carga sus letras una sola vez', () => {
    const doc = documento()
    doc.html.setAttribute('data-tema', 'claro')
    aplicarMarcaChispa(doc)
    aplicarMarcaChispa(doc)
    expect(doc.html.getAttribute('data-sitio')).toBe('chispa')
    expect(doc.html.getAttribute('data-tema')).toBe('oscuro')
    const fuentes = doc.agregados.filter((el) => 'data-fuentes-chispa' in el.attrs)
    expect(fuentes).toHaveLength(1)
    expect(fuentes[0].getAttribute('href')).toBe(FUENTES_CHISPA)
  })

  it('el estilo gamer sólo toca CHISPA: el lado del maestro no cambia', () => {
    const css = readFileSync('src/styles/chispaGamer.css', 'utf8').replace(/\/\*[\s\S]*?\*\//g, '')
    const selectores = css
      .replace(/@keyframes[\s\S]*?\n\}/g, '')
      .replace(/@media[^{]*\{/g, '')
      .match(/[^{}]+(?=\{)/g)
      .map((s) => s.trim())
      .filter((s) => s && !/^(from|to|\d+%)/.test(s))
    for (const s of selectores) {
      for (const parte of s.split(/,(?![^(]*\))/)) {
        expect(parte.trim(), parte).toMatch(/^:root\[data-sitio='chispa'\]/)
      }
    }
  })

  it('index.css lo importa', () => {
    expect(readFileSync('src/index.css', 'utf8')).toContain("@import './styles/chispaGamer.css'")
  })
})
