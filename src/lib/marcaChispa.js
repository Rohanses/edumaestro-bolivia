// Sin importar supabase: así lo prueba vitest en Node 20 (ver CLAUDE.md).

/**
 * La cara de CHISPA en el navegador: título de la pestaña, color de la barra
 * del celular e íconos. index.html es el mismo para las dos direcciones (el
 * service worker guarda uno solo), así que esto se ajusta al abrir.
 *
 * El manifest (nombre e ícono al «Agregar a pantalla de inicio») NO se cambia
 * aquí: lo cambia el servidor según la dirección (public/.htaccess →
 * chispa.webmanifest), porque el navegador lo lee antes que este código.
 */
export const COLOR_CHISPA = '#0b0720'
export const TITULO_CHISPA = 'CHISPA — Aprender jugando en casa'

export function aplicarMarcaChispa(doc = globalThis.document) {
  if (!doc) return
  doc.title = TITULO_CHISPA
  doc.documentElement?.setAttribute('data-sitio', 'chispa')
  const poner = (selector, atributo, valor) => {
    const el = doc.querySelector(selector)
    if (el) el.setAttribute(atributo, valor)
  }
  poner('meta[name="theme-color"]', 'content', COLOR_CHISPA)
  poner('link[rel="icon"]', 'href', '/marca-chispa/icono-192.png')
  poner('link[rel="canonical"]', 'href', 'https://chispa.pdcfaster.com/')
  poner(
    'meta[name="description"]',
    'content',
    'CHISPA: juegos de 10 minutos para que niñas y niños de Primaria y Secundaria practiquen en casa con su familia, basados en la Estrategia Nacional 2026.',
  )
  let apple = doc.querySelector('link[rel="apple-touch-icon"]')
  if (!apple) {
    apple = doc.createElement('link')
    apple.setAttribute('rel', 'apple-touch-icon')
    doc.head?.appendChild(apple)
  }
  apple.setAttribute('href', '/marca-chispa/apple-touch-icon.png')
}

/**
 * chispa.html = el index.html compilado con lo que leen WhatsApp, Facebook y
 * Google, que no corren JavaScript: sin esto, compartir chispa.pdcfaster.com
 * mostraba «PDCFast — Generador de PDC». El script en línea del tema NO se
 * toca: su hash está fijado en la CSP (public/.htaccess).
 */
export function htmlDeChispa(html) {
  const desc =
    'Juegos de 10 minutos para que niñas y niños practiquen en casa con su familia: Crear, Hablar, Imaginar, Saber, Pensar, Aprender.'
  const reemplazos = [
    [/<title>[^<]*<\/title>/, `<title>${TITULO_CHISPA}</title>`],
    [/(<meta name="theme-color" content=")[^"]*/, `$1${COLOR_CHISPA}`],
    [/(<meta\s+name="description"\s+content=")[^"]*/, `$1${desc}`],
    [/(<link rel="canonical" href=")[^"]*/, '$1https://chispa.pdcfaster.com/'],
    [/(<link rel="icon"[^>]*href=")[^"]*/, '$1/marca-chispa/icono-192.png'],
    [/(<meta property="og:site_name" content=")[^"]*/, '$1CHISPA'],
    [/(<meta property="og:title" content=")[^"]*/, '$1CHISPA — Aprender jugando en casa'],
    [/(<meta\s+property="og:description"\s+content=")[^"]*/, `$1${desc}`],
    [/(<meta property="og:url" content=")[^"]*/, '$1https://chispa.pdcfaster.com/'],
    [
      /(<meta property="og:image" content=")[^"]*/,
      '$1https://chispa.pdcfaster.com/marca-chispa/og-chispa.jpg',
    ],
    [/(<meta name="twitter:title" content=")[^"]*/, '$1CHISPA — Aprender jugando en casa'],
    [/(<meta\s+name="twitter:description"\s+content=")[^"]*/, `$1${desc}`],
    [
      /(<meta name="twitter:image" content=")[^"]*/,
      '$1https://chispa.pdcfaster.com/marca-chispa/og-chispa.jpg',
    ],
    [/href="\/manifest\.webmanifest"/, 'href="/chispa.webmanifest"'],
    // Los datos estructurados describen el generador de PDC: aquí no van.
    [/<script type="application\/ld\+json">[\s\S]*?<\/script>\s*/g, ''],
  ]
  return reemplazos.reduce((h, [re, por]) => h.replace(re, por), html)
}
