import { describe, expect, it } from 'vitest'
import { readFileSync } from 'node:fs'

// CHISPA en Google Play (28-12-2026): Android abre la app sin barra de
// dirección sólo si /.well-known/assetlinks.json de chispa.* la reconoce.
const htaccess = readFileSync('public/.htaccess', 'utf8')
const enlaces = JSON.parse(readFileSync('public/chispa-assetlinks.json', 'utf8'))
const manifest = JSON.parse(readFileSync('public/chispa.webmanifest', 'utf8'))

describe('CHISPA lista para Google Play', () => {
  it('chispa.* sirve su assetlinks.json', () => {
    expect(htaccess).toMatch(
      /RewriteCond %\{HTTP_HOST\} \^chispa\\\. \[NC\]\n\s+RewriteRule \^\\\.well-known\/assetlinks\\\.json\$ \/chispa-assetlinks\.json \[L\]/,
    )
  })

  it('el archivo de enlace es una lista válida y, si tiene la app, es la de CHISPA', () => {
    expect(Array.isArray(enlaces)).toBe(true)
    for (const e of enlaces) {
      expect(e.target.package_name).toBe('com.pdcfaster.chispa')
      expect(e.target.sha256_cert_fingerprints.length).toBeGreaterThan(0)
    }
  })

  it('el manifest trae lo que pide Play: íconos 512 normal y maskable, pantalla completa', () => {
    const iconos = manifest.icons.map((i) => `${i.sizes}:${i.purpose}`)
    expect(iconos).toContain('512x512:any')
    expect(iconos).toContain('512x512:maskable')
    expect(manifest.display).toBe('standalone')
    expect(manifest.start_url).toBe('/')
  })
})
