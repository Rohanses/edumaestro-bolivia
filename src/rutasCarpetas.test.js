import { readFileSync, readdirSync, statSync } from 'node:fs'
import { describe, expect, it } from 'vitest'

// Una ruta de la app que se llama igual que una carpeta de public/ (packs,
// familia) choca en Hostinger: el servidor manda /familia → /familia/ y da
// «403 Forbidden» al abrirla desde un enlace, un QR o al recargar. Cada una
// necesita su RewriteRule a index.html en el .htaccess.
describe('rutas de la app que también son carpetas de public/', () => {
  const app = readFileSync('src/App.jsx', 'utf8')
  const rutas = new Set([...app.matchAll(/path="\/([a-z0-9-]+)/g)].map((m) => m[1]))
  const carpetas = readdirSync('public').filter((n) => statSync(`public/${n}`).isDirectory())
  const htaccess = readFileSync('public/.htaccess', 'utf8')
  const chocan = carpetas.filter((c) => rutas.has(c))

  it('encuentra las que chocan (packs y familia)', () => {
    expect(chocan).toEqual(expect.arrayContaining(['packs', 'familia']))
  })

  it.each(chocan)('/%s se sirve con index.html', (c) => {
    expect(htaccess).toContain(`RewriteRule ^${c}/?$ /index.html [L]`)
  })
})
