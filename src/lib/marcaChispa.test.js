import { describe, expect, it } from 'vitest'
import { readFileSync } from 'node:fs'
import { existsSync } from 'node:fs'
import { FUENTES_CHISPA, aplicarMarcaChispa, htmlDeChispa } from './marcaChispa.js'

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

  it('con la app guardada, el manifest pasa a ser el de CHISPA (no instala «PDCFast»)', () => {
    const doc = documento()
    const manifest = elemento()
    manifest.setAttribute('href', '/manifest.webmanifest')
    const buscar = doc.querySelector
    doc.querySelector = (sel) => (sel === 'link[rel="manifest"]' ? manifest : buscar(sel))
    aplicarMarcaChispa(doc)
    expect(manifest.getAttribute('href')).toBe('/chispa.webmanifest')
  })

  it('chispa.html trae el ícono de iPhone y el manifest de CHISPA', () => {
    const html = htmlDeChispa(
      '<link rel="icon" type="image/png" href="/icons/pwa-192x192.png" /><link rel="manifest" href="/manifest.webmanifest">',
    )
    expect(html).toContain('href="/chispa.webmanifest"')
    expect(html).toContain('rel="apple-touch-icon" href="/marca-chispa/app-apple-180.png"')
    expect(html).toContain('href="/marca-chispa/app-192.png"')
  })

  it('el ícono de iPhone de PDCFast que trae index.html no se queda en chispa.html', () => {
    const html = htmlDeChispa(
      '<link rel="icon" type="image/png" href="/icons/pwa-192x192.png" />\n    <link rel="apple-touch-icon" href="/icons/apple-touch-icon.png" />',
    )
    expect(html).not.toContain('/icons/apple-touch-icon.png')
    expect(html.match(/apple-touch-icon/g)).toHaveLength(1)
  })

  it('el manifest de CHISPA es de app propia: íconos y capturas existen', () => {
    const m = JSON.parse(readFileSync('public/chispa.webmanifest', 'utf8'))
    expect(m.short_name).toBe('CHISPAS') // dueño, 17-12-2026: «aumenta una s»
    expect(m.display).toBe('standalone')
    const usos = m.icons.map((i) => i.purpose)
    // «any maskable» en un mismo archivo recorta a Chispi o lo deja chiquito:
    // van separados, el enmascarable con margen.
    expect(usos).toContain('any')
    expect(usos).toContain('maskable')
    expect(usos).not.toContain('any maskable')
    for (const { src } of [...m.icons, ...m.screenshots]) {
      expect(existsSync(`public${src}`), src).toBe(true)
    }
    expect(m.screenshots.length).toBeGreaterThanOrEqual(1)
  })

  it('index.css lo importa', () => {
    expect(readFileSync('src/index.css', 'utf8')).toContain("@import './styles/chispaGamer.css'")
  })
})
