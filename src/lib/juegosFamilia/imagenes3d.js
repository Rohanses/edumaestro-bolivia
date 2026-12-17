/**
 * Las imágenes 3D del Espacio familia (dueño, 04-11-2026: «utiliza imágenes 3D
 * como en los Packs… el mismo estilo en todo el juego, desde los íconos y los
 * botones»). Están en public/familia/3d/ y salen del banco de imágenes de los
 * Packs (carpeta sin-fondo/), achicadas para el celular.
 *
 * No van en el precaché del service worker (sólo .png/.svg): se bajan cuando
 * la familia entra a los juegos, no en la primera visita del maestro.
 *
 * Cada imagen tiene su emoji de respaldo: el texto alternativo y los lugares
 * donde no hay imagen (el PDF, los mensajes de WhatsApp) siguen usando el emoji.
 */
const BASE = '/familia/3d/'
export const img3d = (nombre) => `${BASE}${nombre}.webp`

/**
 * Escalones 🌱 → 🌿 → ⭐ → ✅ (los emojis siguen en los textos sin imagen). En
 * 3D son una subida a la montaña, porque el camino ya termina en «la cumbre»
 * (dueño, 04-11-2026, eligió esta opción entre cuatro): carpa, sendero, cima
 * y trofeo en la cumbre.
 */
export const ICONO_ESCALON = {
  N: 'ic-niv-montana-1',
  P: 'ic-niv-montana-2',
  L: 'ic-niv-montana-3',
  OK: 'ic-niv-montana-4',
}

export const ICONO = {
  moneda: 'ic-chispa',
  racha: 'ic-racha',
  jugar: 'ic-jugar',
  pista: 'ic-pista',
  sonido: 'ic-sonido',
  cerrar: 'ic-cerrar',
  volver: 'ic-volver',
  brujula: 'ic-brujula',
  libro: 'ic-libro-abierto',
  trofeo: 'ic-trofeo',
  regalo: 'ic-regalo',
  medalla: 'ic-medalla',
  fiesta: 'ic-fiesta',
  tocar: 'ic-tocar',
  lupa: 'ic-lupa',
  escribir: 'ic-escribir',
  corazon: 'ic-corazon',
  mapa: 'ic-mapa',
  maple: 'ic-maple',
  plato: 'ic-plato',
  // Tercera hoja (04-11-2026): para que no quede ningún emoji plano en el juego.
  diana: 'ic-diana',
  mando: 'ic-mando',
  globo: 'ic-globo',
  verdad: 'ic-verdad',
  numeros: 'ic-numeros',
  letras: 'ic-letras',
  cronometro: 'ic-cronometro',
  rayo: 'ic-rayo',
  cohete: 'ic-cohete',
  corona: 'ic-corona',
  cofre: 'ic-cofre',
  caramelo: 'ic-caramelo',
}

/** El ícono 3D de cada materia (🔢 / 📖 en los textos sin imagen). */
export const ICONO_MATERIA = { mat: 'ic-numeros', cyl: 'ic-letras' }

export const KUSI = 'llama'

/** Las 12 figuritas del álbum (lib/juegosFamilia/escalera.js ALBUM), por nombre. */
export const FIGURITA_3D = {
  Llama: 'llama',
  Cóndor: 'condor',
  Jucumari: 'jucumari',
  Jaguar: 'jaguar',
  Flamenco: 'flamenco',
  Bufeo: 'bufeo',
  'Paraba barba azul': 'paraba',
  'Rana gigante del Titicaca': 'rana',
  Karachi: 'karachi',
  Sicurí: 'sicuri',
  'Peta de río': 'tortuga',
  Vizcacha: 'vizcacha',
}

/**
 * Un lugar de Bolivia por parada del camino, para que los 6 aprendizajes se
 * vean como un viaje y no como una lista (maqueta aprobada, 04-11-2026). Es
 * sólo el dibujo: el orden y los aprendizajes siguen siendo los del Anexo 1.
 */
export const LUGARES = [
  { img: 'esc-feria', nombre: 'La feria' },
  { img: 'esc-valle', nombre: 'El valle' },
  { img: 'esc-altiplano', nombre: 'El altiplano' },
  { img: 'esc-ciudad-teleferico', nombre: 'La ciudad' },
  { img: 'esc-amazonia', nombre: 'La Amazonía' },
  { img: 'esc-escuela-rural', nombre: 'La escuela' },
]
export const lugarDe = (i) => LUGARES[i % LUGARES.length]
