import { describe, it, expect } from 'vitest'
import { readFileSync } from 'node:fs'
import { createHash } from 'node:crypto'
import { urlEmbed } from './lib/youtube.js'
import { API_CONTRASENAS_FILTRADAS } from './lib/contrasenaFiltrada.js'

/**
 * La CSP del sitio y el código tienen que ir juntos.
 *
 * Las dos veces que se desincronizaron, el fallo salió SÓLO en producción y en
 * silencio: el .htaccess lo sirve Hostinger, y el dev server de Vite no manda
 * ninguna cabecera. En local todo se veía bien.
 *
 *   · Faltaba `frame-src` → el <iframe> de los tutoriales caía en
 *     `default-src 'self'` y el navegador lo bloqueaba. La miniatura sí cargaba
 *     (pasa por `img-src https:`), así que la tarjeta se veía entera y el video
 *     no salía nunca.
 *   · Faltaba el hash del script inline que fija el tema antes de pintar →
 *     bloqueado por `script-src 'self'` desde que se lanzó el selector de tema.
 *
 * Estos tests recalculan lo que el navegador va a exigir y lo buscan en las
 * cabeceras, en vez de confiar en que alguien se acuerde de actualizarlas.
 */
const ARCHIVOS = ['public/.htaccess', 'vercel.json']

// Sólo los <script> que se EJECUTAN: los `application/ld+json` son datos y la
// CSP no los toca.
function scriptsInline(html) {
  return [...html.matchAll(/<script(?![^>]*\b(?:src|type)=)[^>]*>([\s\S]*?)<\/script>/g)].map(
    (m) => m[1],
  )
}

const hashCSP = (codigo) =>
  `'sha256-${createHash('sha256').update(codigo, 'utf8').digest('base64')}'`

describe('la CSP acompaña al código', () => {
  for (const archivo of ARCHIVOS) {
    const csp = readFileSync(archivo, 'utf8')

    it(`${archivo} deja incrustar el reproductor de los tutoriales`, () => {
      // Exige URLs: si no, el comentario del propio .htaccess —que menciona
      // `frame-src`— se cuela en la captura y el test se engaña solo.
      const frameSrc = csp.match(/frame-src ((?:https:\/\/[^\s;"]+ ?)+)/)
      expect(frameSrc, 'falta la directiva frame-src').not.toBeNull()
      expect(frameSrc[1]).toContain(new URL(urlEmbed('CgG8cEgsmw0')).origin)
    })

    it(`${archivo} deja consultar las contraseñas filtradas`, () => {
      // Sin esto la comprobación de src/lib/contrasenaFiltrada.js falla sólo en
      // producción y, como se diseñó para no bloquear si el servicio no
      // responde, dejaría pasar cualquier contraseña sin que nadie lo note.
      // Anclado a `'self'`: el comentario del .htaccess también dice
      // «connect-src» y, sin el ancla, el test leería el comentario.
      const connectSrc = csp.match(/connect-src ('self'[^;"]+)/)
      expect(connectSrc, 'falta la directiva connect-src').not.toBeNull()
      expect(connectSrc[1]).toContain(new URL(API_CONTRASENAS_FILTRADAS).origin)
    })

    it(`${archivo} autoriza cada script inline de index.html`, () => {
      const inline = scriptsInline(readFileSync('index.html', 'utf8'))
      expect(inline.length, 'se esperaba al menos el script del tema').toBeGreaterThan(0)
      for (const codigo of inline) {
        expect(csp, `falta el hash de un <script> inline`).toContain(hashCSP(codigo))
      }
    })
  }
})

describe('los permisos del navegador', () => {
  for (const archivo of ['public/.htaccess', 'vercel.json']) {
    it(`${archivo} deja usar la cámara y el micrófono sólo en este sitio, y nada más`, () => {
      const texto = readFileSync(archivo, 'utf8')
      // En .htaccess la política va en la misma línea; en vercel.json, en el
      // "value" de la línea siguiente. Basta con buscar la política entera.
      const politica = texto.match(/camera=\([^)]*\)[^"\n]*/)?.[0] ?? ''
      // La cámara pasa lista con el QR de la credencial (2026-09-22). El micrófono,
      // desde el 19-12-2026: los juegos de hablar de la cartilla graban la voz del
      // niño (queda en el celular, no se sube). La ubicación sigue apagada.
      expect(politica, archivo).toContain('camera=(self)')
      expect(politica, archivo).toContain('microphone=(self)')
      expect(politica, archivo).toContain('geolocation=()')
    })
  }
})

describe('la grabación de voz', () => {
  for (const archivo of ['public/.htaccess', 'vercel.json']) {
    it(`${archivo} deja escuchar la grabación (blob:) en el mismo celular`, () => {
      expect(readFileSync(archivo, 'utf8')).toContain("media-src 'self' blob:")
    })
  }
})

describe('los tipos de archivo en Hostinger', () => {
  it('los .mjs salen como JavaScript: si no, con nosniff no corre el lector de PDF', () => {
    // pdfjs lo trae como pdf.worker.min-*.mjs; Hostinger lo mandaba como
    // text/plain y en el sitio no se podía leer ningún PDF (2026-10-01).
    expect(readFileSync('public/.htaccess', 'utf8')).toMatch(/AddType\s+text\/javascript\s+\.mjs/)
  })

  it('un archivo de /assets/ que no existe da 404, no la portada', () => {
    // Con la portada, la pantalla de una versión anterior recibía HTML en lugar
    // de JavaScript y no se daba cuenta de que tenía que recargar (02-10-2026).
    const texto = readFileSync('public/.htaccess', 'utf8')
    const regla = texto.indexOf('RewriteRule ^assets/ - [R=404,L]')
    expect(regla).toBeGreaterThan(-1)
    expect(regla).toBeLessThan(texto.indexOf('RewriteRule . /index.html'))
  })
})
