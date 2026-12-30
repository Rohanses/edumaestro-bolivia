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
export const TITULO_CHISPA = 'CHISPAS — Aprender jugando en casa'
/** Ícono de la app instalada: las letras de globo de siempre (dueño, 17-12-2026: «con las
 * letras que ya tenemos») con el búho encima, al estilo «Conversación con el búho»
 * (30-12-2026, scripts/iconos-buho/). app-gamer-192.png, el de los avisos, es el mismo. */
export const ICONO_CHISPA = '/marca-chispa/app-192.png'
export const ICONO_APPLE_CHISPA = '/marca-chispa/app-apple-180.png'

/** Letras del estilo de videojuego (styles/chispaGamer.css): sólo en CHISPA,
 * así el maestro no descarga fuentes que nunca ve. */
export const FUENTES_CHISPA =
  'https://fonts.googleapis.com/css2?family=Dela+Gothic+One&family=M+PLUS+Rounded+1c:wght@500;700;800&display=swap'

export function aplicarMarcaChispa(doc = globalThis.document) {
  if (!doc) return
  doc.title = TITULO_CHISPA
  doc.documentElement?.setAttribute('data-sitio', 'chispa')
  // CHISPA es siempre de noche (estilo videojuego, dueño 17-12-2026): así
  // los arreglos de modo oscuro de los juegos valen también aquí.
  doc.documentElement?.setAttribute('data-tema', 'oscuro')
  if (doc.head && !doc.querySelector('link[data-fuentes-chispa]')) {
    const f = doc.createElement('link')
    f.setAttribute('rel', 'stylesheet')
    f.setAttribute('href', FUENTES_CHISPA)
    f.setAttribute('data-fuentes-chispa', '')
    doc.head.appendChild(f)
  }
  const poner = (selector, atributo, valor) => {
    const el = doc.querySelector(selector)
    if (el) el.setAttribute(atributo, valor)
  }
  poner('meta[name="theme-color"]', 'content', COLOR_CHISPA)
  poner('link[rel="icon"]', 'href', ICONO_CHISPA)
  // El manifest SÍ se cambia aquí también: con la app ya guardada, el service
  // worker contesta cualquier pantalla con el index.html de PDCFast, cuyo enlace
  // apunta a /manifest.webmanifest (y ése sale de la caché, con nombre e ícono
  // de PDCFast). Sin esto, «Instalar» en CHISPA podía instalar «PDCFast».
  poner('link[rel="manifest"]', 'href', '/chispa.webmanifest')
  poner('link[rel="canonical"]', 'href', 'https://chispa.pdcfaster.com/')
  poner(
    'meta[name="description"]',
    'content',
    'CHISPAS: juegos de 10 minutos para que niñas y niños de Primaria y Secundaria practiquen en casa con su familia, basados en la Estrategia Nacional 2026.',
  )
  let apple = doc.querySelector('link[rel="apple-touch-icon"]')
  if (!apple) {
    apple = doc.createElement('link')
    apple.setAttribute('rel', 'apple-touch-icon')
    doc.head?.appendChild(apple)
  }
  apple.setAttribute('href', ICONO_APPLE_CHISPA)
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
    [/(<link rel="icon"[^>]*href=")[^"]*/, `$1${ICONO_CHISPA}`],
    // iPhone no lee el manifest para el ícono: usa éste al «Agregar a inicio».
    // index.html ya trae el de PDCFast (búho con el rayo): se quita y va el de CHISPA.
    [/\s*<link rel="apple-touch-icon"[^>]*>/, ''],
    [/(<link rel="icon"[^>]*>)/, `$1<link rel="apple-touch-icon" href="${ICONO_APPLE_CHISPA}" />`],
    [/(<meta property="og:site_name" content=")[^"]*/, '$1CHISPAS'],
    [/(<meta property="og:title" content=")[^"]*/, '$1CHISPAS — Aprender jugando en casa'],
    [/(<meta\s+property="og:description"\s+content=")[^"]*/, `$1${desc}`],
    [/(<meta property="og:url" content=")[^"]*/, '$1https://chispa.pdcfaster.com/'],
    [
      /(<meta property="og:image" content=")[^"]*/,
      '$1https://chispa.pdcfaster.com/marca-chispa/og-chispa.jpg',
    ],
    [/(<meta name="twitter:title" content=")[^"]*/, '$1CHISPAS — Aprender jugando en casa'],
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
