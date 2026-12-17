import { describe, expect, it } from 'vitest'
import { readFileSync } from 'node:fs'
import {
  CHISPA_ACTIVA,
  armarTraspaso,
  datosDelCelular,
  enlaceChispa,
  esChispa,
  esRutaDeMaestro,
  guardarDatosTraidos,
  leerTraspaso,
} from './sitio.js'
import { htmlDeChispa } from './marcaChispa.js'

const almacen = (inicial = {}) => {
  const m = new Map(Object.entries(inicial))
  return {
    get length() {
      return m.size
    },
    key: (i) => [...m.keys()][i] ?? null,
    getItem: (k) => (m.has(k) ? m.get(k) : null),
    setItem: (k, v) => m.set(k, String(v)),
    removeItem: (k) => m.delete(k),
    m,
  }
}

describe('CHISPA en su propia dirección (16-12-2026)', () => {
  it('la dirección decide: chispa.pdcfaster.com es CHISPA, pdcfaster.com no', () => {
    expect(esChispa({ hostname: 'chispa.pdcfaster.com', search: '' })).toBe(true)
    expect(esChispa({ hostname: 'pdcfaster.com', search: '' })).toBe(false)
    expect(esChispa({ hostname: 'www.pdcfaster.com', search: '?sitio=chispa' })).toBe(false)
  })

  it('en la computadora del programador se prueba con ?sitio=chispa', () => {
    const s = almacen()
    expect(esChispa({ hostname: 'localhost', search: '?sitio=chispa' }, s)).toBe(true)
    expect(esChispa({ hostname: 'localhost', search: '' }, s)).toBe(true)
    expect(esChispa({ hostname: 'localhost', search: '?sitio=maestros' }, s)).toBe(false)
  })

  it('las pantallas del maestro no se abren en CHISPA', () => {
    expect(esRutaDeMaestro('/dashboard')).toBe(true)
    expect(esRutaDeMaestro('/login')).toBe(true)
    expect(esRutaDeMaestro('/familia')).toBe(false)
    expect(esRutaDeMaestro('/terminos')).toBe(false)
  })

  it('sólo se lleva lo del espacio de niños, nunca los borradores del maestro', () => {
    const s = almacen({
      'familia-medallas:h1': '{"a":1}',
      'familia-pinta:h1': '{"bo":1}',
      'aldea-papel': 'a4',
      'edumaestro:borrador-pdc': '{"secreto":1}',
      'sb-rxoytgfxibpdzdxgynkb-auth-token': '{"token":1}',
    })
    expect(Object.keys(datosDelCelular(s)).sort()).toEqual([
      'aldea-papel',
      'familia-medallas:h1',
      'familia-pinta:h1',
    ])
  })

  it('ida y vuelta: la sesión y lo del celular llegan enteros, con tildes y emojis', () => {
    const sesion = { access_token: 'aaa.bbb.ccc', refresh_token: 'r3fr3sh' }
    const datos = { 'familia-mascota:h1': 'Jucumari 🐻 ñandú' }
    const t = armarTraspaso({ sesion, datos })
    expect(t).toMatch(/^[A-Za-z0-9_-]+$/) // va en un enlace: sin + / =
    const l = leerTraspaso(`#traspaso=${t}`)
    expect(l.sesion).toEqual(sesion)
    expect(l.datos).toEqual(datos)
  })

  it('sin sesión (maestro que también es papá) se lleva sólo el avance', () => {
    const l = leerTraspaso(`#traspaso=${armarTraspaso({ datos: { 'familia-x': '1' } })}`)
    expect(l.sesion).toBeNull()
    expect(l.datos).toEqual({ 'familia-x': '1' })
  })

  it('un enlace roto o ajeno no rompe nada', () => {
    expect(leerTraspaso('')).toBeNull()
    expect(leerTraspaso('#access_token=x')).toBeNull()
    expect(leerTraspaso('#traspaso=@@@')).toBeNull()
  })

  it('lo traído no pisa lo que el niño ya jugó en CHISPA ni mete claves ajenas', () => {
    const s = almacen({ 'familia-medallas:h1': 'nuevo' })
    const n = guardarDatosTraidos(
      { 'familia-medallas:h1': 'viejo', 'familia-pinta:h1': 'p', 'edumaestro:x': 'malo' },
      s,
    )
    expect(n).toBe(1)
    expect(s.getItem('familia-medallas:h1')).toBe('nuevo')
    expect(s.getItem('familia-pinta:h1')).toBe('p')
    expect(s.getItem('edumaestro:x')).toBeNull()
  })

  it('el enlace conserva el código de invitación y el juego del QR', () => {
    expect(enlaceChispa('/familia?codigo=AB12')).toBe(
      'https://chispa.pdcfaster.com/familia?codigo=AB12',
    )
    expect(enlaceChispa('/familia/entrar')).toBe('https://chispa.pdcfaster.com/')
    expect(enlaceChispa('/familia/entrar?x=1', 'T')).toBe(
      'https://chispa.pdcfaster.com/?x=1#traspaso=T',
    )
  })

  it('el desvío de pdcfaster.com a CHISPA está encendido (dueño, 17-12-2026)', () => {
    // Se encendió con el subdominio ya respondiendo con SSL.
    expect(CHISPA_ACTIVA).toBe(true)
  })
})

describe('chispa.html y el servidor', () => {
  const base = readFileSync('index.html', 'utf8').replace(
    '</head>',
    '<link rel="manifest" href="/manifest.webmanifest"></head>',
  )
  const html = htmlDeChispa(base)

  it('lo que ve WhatsApp al compartir es CHISPA, no el generador de PDC', () => {
    expect(html).toContain('<title>CHISPA')
    expect(html).toContain('og-chispa.jpg')
    expect(html).toContain('href="/chispa.webmanifest"')
    expect(html).not.toContain('Generador de PDC')
    expect(html).not.toContain('application/ld+json')
  })

  it('el script del tema queda idéntico (su hash está en la CSP)', () => {
    const scripts = (h) => h.match(/<script>[\s\S]*?<\/script>/g) ?? []
    expect(scripts(html)).toEqual(scripts(base))
  })

  it('el .htaccess da a CHISPA su portada y su manifest', () => {
    const h = readFileSync('public/.htaccess', 'utf8')
    expect(h).toMatch(
      /RewriteCond %\{HTTP_HOST\} \^chispa\\\. \[NC\]\s+RewriteRule \^manifest\\\.webmanifest\$ \/chispa\.webmanifest/,
    )
    expect(h).toContain('RewriteRule . /chispa.html [L]')
  })

  it('en Google son dos sitios: CHISPA con su robots y sitemap, sin las guías del PDC', () => {
    const h = readFileSync('public/.htaccess', 'utf8')
    expect(h).toContain('RewriteRule ^robots\\.txt$ /chispa-robots.txt [L]')
    expect(h).toContain('RewriteRule ^sitemap\\.xml$ /chispa-sitemap.xml [L]')
    expect(h).toMatch(/\^\(guias\|packs[^\n]*https:\/\/pdcfaster\.com\/\$1\$2 \[R=301,L\]/)
    expect(readFileSync('public/chispa-robots.txt', 'utf8')).toContain(
      'Sitemap: https://chispa.pdcfaster.com/sitemap.xml',
    )
    const mapa = readFileSync('public/chispa-sitemap.xml', 'utf8')
    expect(mapa).toContain('<loc>https://chispa.pdcfaster.com/</loc>')
    expect(mapa).not.toContain('https://pdcfaster.com/')
  })
})

describe('maestros y familias separados (dueño, 17-12-2026)', () => {
  it('el maestro ya no tiene entradas al espacio de las familias', async () => {
    const { readFileSync } = await import('node:fs')
    for (const f of [
      'src/components/Layout.jsx',
      'src/components/inicio/MasHerramientas.jsx',
      'src/lib/accionesInicio.js',
      'src/pages/Dashboard.jsx',
    ])
      expect(readFileSync(f, 'utf8'), f).not.toMatch(/['"]\/familia['"]/)
  })
  it('en CHISPAS sólo entran familias y en pdcfaster.com el maestro vuelve a su Inicio', async () => {
    const { readFileSync } = await import('node:fs')
    const app = readFileSync('src/App.jsx', 'utf8')
    expect(app).toMatch(/<SoloFamilias>\s*<EspacioFamilia \/>/)
    expect(app).toMatch(/<SoloFamilias>\s*<EntradaFamilia \/>/)
    expect(app).toMatch(/CHISPA_ACTIVA \? <PuertaFamilias \/>/)
  })
})
