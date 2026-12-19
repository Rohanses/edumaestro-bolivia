/**
 * Relieve 3D para los dibujos de los juegos (dueño, 19-12-2026: «mejora aún más las
 * imágenes, quiero en 3D»).
 *
 * Hay cientos de generadores que arman sus figuras en SVG plano (polígonos, cuerpos,
 * tiras de fracciones, la recta…). En vez de reescribirlos uno por uno, se les pone
 * encima el mismo filtro: un canto más oscuro debajo de cada forma (el grosor), un
 * brillo en el borde de arriba (como una pieza de plástico o de madera pintada) y su
 * sombra en la mesa. Así todas las figuras quedan con el mismo estilo de juguete 3D
 * que las imágenes del banco, y el dibujo sigue saliendo del mismo generador, con sus
 * números y su respuesta.
 */

// La recta queda sin relieve: el canto deformaba los números y se leían peor.
const CLASES = ['figura', 'tira']

const FILTRO =
  '<filter id="relieve3d" x="-15%" y="-15%" width="130%" height="145%" color-interpolation-filters="sRGB">' +
  // El canto: la misma figura, más oscura, repetida hacia abajo.
  '<feComponentTransfer in="SourceGraphic" result="oscuro"><feFuncR type="linear" slope=".62"/><feFuncG type="linear" slope=".62"/><feFuncB type="linear" slope=".62"/></feComponentTransfer>' +
  '<feOffset in="oscuro" dy="1.5" result="c1"/><feOffset in="oscuro" dy="3" result="c2"/><feOffset in="oscuro" dy="4.5" result="c3"/><feOffset in="oscuro" dy="6" result="c4"/>' +
  // La sombra en la mesa.
  '<feGaussianBlur in="SourceAlpha" stdDeviation="4"/><feOffset dy="10" result="sb"/>' +
  '<feComponentTransfer in="sb" result="sombra"><feFuncA type="linear" slope=".35"/></feComponentTransfer>' +
  // El brillo: luz de arriba a la izquierda sobre el borde redondeado.
  '<feGaussianBlur in="SourceAlpha" stdDeviation="2.2" result="bordes"/>' +
  '<feSpecularLighting in="bordes" surfaceScale="3.5" specularConstant=".55" specularExponent="22" lighting-color="#ffffff" result="luz"><feDistantLight azimuth="235" elevation="48"/></feSpecularLighting>' +
  '<feComposite in="luz" in2="SourceAlpha" operator="in" result="luzDentro"/>' +
  '<feComposite in="SourceGraphic" in2="luzDentro" operator="arithmetic" k1="0" k2="1" k3=".45" k4="0" result="cara"/>' +
  '<feMerge><feMergeNode in="sombra"/><feMergeNode in="c4"/><feMergeNode in="c3"/><feMergeNode in="c2"/><feMergeNode in="c1"/><feMergeNode in="cara"/></feMerge>' +
  '</filter>'

const RE = new RegExp(`<svg class="(${CLASES.join('|')})( [^"]*)?"([^>]*)>([\\s\\S]*?)</svg>`, 'g')

/** Pone el relieve 3D a cada dibujo SVG del HTML de un ejercicio. Lo demás no cambia. */
export function conRelieve3d(html) {
  if (typeof html !== 'string' || !html.includes('<svg')) return html
  return html.replace(
    RE,
    (_, clase, extra = '', attrs, dentro) =>
      `<svg class="${clase}${extra} relieve3d"${attrs}><defs>${FILTRO}</defs><g filter="url(#relieve3d)">${dentro}</g></svg>`,
  )
}
