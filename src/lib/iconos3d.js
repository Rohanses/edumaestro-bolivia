// Sin importar nada: lo prueba vitest en Node 20 (ver CLAUDE.md).

/**
 * Los íconos de dentro de las pantallas al estilo del búho (dueño, 30-12-2026:
 * «también hay que actualizar los iconos», del celular y de las pantallas).
 *
 * Las herramientas siguen escribiendo su emoji (`icono: '📋'`), que es lo que
 * dice qué son y lo que se lee en un aviso o en un texto. Al pintar el botón, el
 * emoji se cambia por su dibujo 3D de arcilla de esta tabla; el que no está en
 * la tabla se queda como emoji, así nada se rompe cuando alguien agrega una
 * herramienta nueva.
 *
 * Los dibujos: public/buho/ic-*.webp (hoja nueva, scripts/iconos-buho/LEEME.md)
 * y los de los juegos de CHISPA (public/familia/3d/), que tienen el mismo estilo.
 */
const B = (n) => `/buho/ic-${n}.webp`
const J = (n) => `/familia/3d/ic-${n}.webp`

export const ICONOS_3D = {
  '🏠': B('casa'),
  '📋': '/buho/clase.webp',
  '📷': B('camara'),
  '📸': B('camara'),
  '✍️': J('escribir'),
  '📝': J('escribir'),
  '📅': B('calendario'),
  '🗓️': B('calendario'),
  '⭐': J('estrella'),
  '📎': B('clip'),
  '🆘': B('salvavidas'),
  '👁': B('ojo'),
  '👁️': B('ojo'),
  '📈': B('grafico'),
  '📊': B('grafico'),
  '📄': B('hoja'),
  '🧾': B('hoja'),
  '📑': B('hoja'),
  '🎭': B('teatro'),
  '🙋': J('verdad'),
  '🏅': J('medalla'),
  '✅': J('check'),
  '🧭': J('brujula'),
  '🗺️': J('mapa'),
  '🧪': J('lupa'),
  '🔎': J('lupa'),
  '🔍': J('lupa'),
  '🎯': J('diana'),
  '👥': B('estudiantes'),
  '👧': B('estudiantes'),
  '👦': B('estudiantes'),
  '🧑‍🎓': B('perfil'),
  '👤': B('perfil'),
  '🧩': B('rompecabezas'),
  '✈️': B('avion'),
  '📥': '/familia/3d/cosas/caja.webp',
  '🧰': '/familia/3d/cosas/caja.webp',
  '📦': '/familia/3d/cosas/caja.webp',
  '🖨️': B('impresora'),
  '📘': '/familia/tiendita/cuaderno.webp',
  '📚': J('libro-abierto'),
  '📖': J('libro-abierto'),
  '💬': B('mensaje'),
  '⚙️': B('engranaje'),
  '⚡': J('rayo'),
  '🎁': J('regalo'),
  '🏆': J('trofeo'),
  '💡': J('pista'),
  '🔑': '/familia/3d/cosas/llave.webp',
  '⏱️': J('cronometro'),
  '🎮': J('mando'),
  '🚀': J('cohete'),
  '❤️': J('corazon'),
  '🎉': J('fiesta'),
  '🪙': J('moneda'),
  '✨': J('chispa'),
}

// El mismo emoji llega con o sin el selector de variante (U+FE0F) según quién lo escribió.
const sinVariante = (e) => e.trim().replace(/\uFE0F/g, '')
const POR_EMOJI = new Map(Object.entries(ICONOS_3D).map(([e, ruta]) => [sinVariante(e), ruta]))

/** El dibujo 3D de un emoji, o null si no tiene (se queda el emoji). */
export function icono3d(emoji) {
  if (!emoji || typeof emoji !== 'string') return null
  return POR_EMOJI.get(sinVariante(emoji)) ?? null
}
