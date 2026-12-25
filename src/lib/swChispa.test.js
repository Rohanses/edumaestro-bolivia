import { readFileSync, existsSync } from 'node:fs'
import { dirname, join, normalize } from 'node:path'
import { describe, expect, it } from 'vitest'
import { archivosDeChispa } from './swChispa.js'

const trozo = (file, extra = {}) => ({
  file,
  entrada: false,
  modulos: [],
  imports: [],
  css: [],
  ...extra,
})

describe('service worker de CHISPA', () => {
  it('guarda la entrada y las pantallas de CHISPA, no los juegos ni lo del maestro', () => {
    const grafo = [
      trozo('assets/index.js', { entrada: true, imports: ['assets/vendor-react.js'] }),
      trozo('assets/vendor-react.js'),
      trozo('assets/Familia.js', {
        modulos: ['/app/src/pages/Familia.jsx'],
        imports: ['assets/escalera.js'],
        css: ['assets/Familia.css'],
      }),
      trozo('assets/escalera.js'),
      trozo('assets/JuegosFamilia.js', {
        modulos: ['/app/src/components/familia/JuegosFamilia.jsx'],
      }),
      trozo('assets/CuadernoPedagogico.js', { modulos: ['/app/src/pages/CuadernoPedagogico.jsx'] }),
    ]
    expect(archivosDeChispa(grafo)).toEqual([
      'assets/Familia.css',
      'assets/Familia.js',
      'assets/escalera.js',
      'assets/index.js',
      'assets/vendor-react.js',
    ])
  })

  it('en chispa.* el .htaccess sirve sw-chispa.js como /sw.js, sin caché', () => {
    const h = readFileSync('public/.htaccess', 'utf8')
    expect(h).toMatch(
      /RewriteCond %\{HTTP_HOST\} \^chispa\\\. \[NC\]\n {2}RewriteRule \^sw\\\.js\$ \/sw-chispa\.js \[L\]/,
    )
    expect(h).toMatch(/FilesMatch "\([^"]*sw-chispa\\\.js[^"]*\)\$"/)
  })
})

// ── Cada nivel baja sólo lo suyo (22-12-2026) ──────────────────────────────
// Sigue los import estáticos (los `import()` y `lazy()` son trozos aparte).
const IMPORT =
  /^\s*(?:import|export)\s[^'"]*?from\s+['"](\.[^'"]+)['"]|^\s*import\s+['"](\.[^'"]+)['"]/gm
function alcanzables(desde) {
  const vistos = new Set()
  const pila = [normalize(desde)]
  while (pila.length) {
    const f = pila.pop()
    if (vistos.has(f) || !existsSync(f)) continue
    vistos.add(f)
    for (const m of readFileSync(f, 'utf8').matchAll(IMPORT))
      pila.push(normalize(join(dirname(f), m[1] ?? m[2])))
  }
  return [...vistos].map((f) => f.replaceAll('\\', '/'))
}
const llega = (desde, a) => alcanzables(desde).some((f) => f.endsWith(a))

describe('cada nivel de CHISPA baja sólo lo suyo', () => {
  it('Secundaria no arrastra los juegos de Primaria', () => {
    const sec = 'src/components/familia/FamiliaSecundaria.jsx'
    for (const a of [
      'juegosFamilia/generadores.js',
      'juegosFamilia/variantes.js',
      'juegosFamilia/porGrado/ciencia1.js',
      'juegosFamilia/cartillaPrimaria.js',
      'familia/JuegosFamilia.jsx',
    ])
      expect(llega(sec, a), a).toBe(false)
  })

  it('Primaria no arrastra los juegos de Secundaria', () => {
    const pri = 'src/components/familia/JuegosFamilia.jsx'
    // La prueba sí ve los imports: Primaria llega a sus generadores.
    expect(llega(pri, 'juegosFamilia/generadores.js')).toBe(true)
    for (const a of [
      'familiaSecundaria/rondasSecundaria.js',
      'familiaSecundaria/juegosCartillaSec.js',
      'juegosFamilia/cartillaSecundaria.js',
      'familia/FamiliaSecundaria.jsx',
    ])
      expect(llega(pri, a), a).toBe(false)
  })

  it('la entrada de CHISPA no arrastra los juegos de ningún nivel', () => {
    const entrada = 'src/pages/Familia.jsx'
    for (const a of [
      'juegosFamilia/generadores.js',
      'familiaSecundaria/rondasSecundaria.js',
      'familia/JuegosFamilia.jsx',
      'familia/FamiliaSecundaria.jsx',
      'juegosFamilia/cartillaPrimaria.js',
    ])
      expect(llega(entrada, a), a).toBe(false)
  })
})
