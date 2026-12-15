/**
 * «Mundo Bolivia» (dueño, 14-12-2026): antes de los continentes, los nueve
 * departamentos con su bandera y su capital, en el mismo juego de pintar,
 * practicar y ganar medallas.
 *
 * Cada departamento se comporta como un «país» del juego: `cod` nombra su
 * bandera (public/familia/banderas/bo-*.svg) e `iso` es su clave en el mapa
 * de Bolivia (lib/mapaBolivia.js, límites oficiales). Así el mismo motor sirve
 * para el globo y para el mapa plano de Bolivia.
 *
 * Las capitales son las de la Constitución y el INE; Sucre es la capital del
 * Estado y La Paz la sede de gobierno.
 */
import { DEPARTAMENTOS } from '../mapaBolivia.js'

// Caja del país en el mapa (grados), para ubicar cada capital en el plano de
// 0 a 1 de mapaBolivia.js, con la misma corrección de la longitud por la latitud.
const LON0 = -69.645
const LAT0 = -9.68
const ANCHO = 12.192 * Math.cos((16.29 * Math.PI) / 180)
const ALTO = 13.218
const enMapa = ([lon, lat]) => [
  ((lon - LON0) * Math.cos((16.29 * Math.PI) / 180)) / ANCHO,
  ((LAT0 - lat) / ALTO) * 1,
]

/** [cod, clave del mapa, [lon, lat] de la capital, dato curioso] */
const DATOS = [
  [
    'bo-lp',
    'lapaz',
    [-68.15, -16.5],
    'Tiene el lago Titicaca, el lago navegable más alto del mundo, y la sede de gobierno.',
  ],
  [
    'bo-or',
    'oruro',
    [-67.11, -17.97],
    'Su Carnaval es Patrimonio de la Humanidad, con la diablada y la morenada.',
  ],
  [
    'bo-po',
    'potosi',
    [-65.75, -19.58],
    'Tiene el Salar de Uyuni, el desierto de sal más grande del mundo, y el Cerro Rico.',
  ],
  [
    'bo-cb',
    'cochabamba',
    [-66.16, -17.39],
    'Tiene el Cristo de la Concordia, más alto que el Cristo de Río de Janeiro.',
  ],
  [
    'bo-ch',
    'chuquisaca',
    [-65.26, -19.04],
    'En Sucre, su capital, se firmó el Acta de la Independencia de Bolivia en 1825.',
  ],
  ['bo-tj', 'tarija', [-64.73, -21.53], 'Es famoso por sus viñedos y por la música chapaca.'],
  ['bo-sc', 'santacruz', [-63.18, -17.78], 'Es el departamento más grande de Bolivia.'],
  [
    'bo-be',
    'beni',
    [-64.9, -14.83],
    'Tiene grandes ríos y pampas; ahí vive el bufeo, el delfín rosado de río.',
  ],
  [
    'bo-pd',
    'pando',
    [-68.77, -11.03],
    'Está en plena Amazonía y es el departamento con menos habitantes.',
  ],
]

export const DEPARTAMENTOS_JUEGO = DATOS.map(([cod, clave, lonlat, dato]) => {
  const d = DEPARTAMENTOS[clave]
  return {
    cod,
    nombre: d.nombre,
    capital: d.capital,
    iso: clave,
    region: d.region,
    capitalEn: lonlat,
    capitalXY: enMapa(lonlat),
    dato,
    // Sucre y La Paz: lo mismo que dice el juego de países para Bolivia.
    nota:
      cod === 'bo-ch'
        ? 'Sucre es la capital de Bolivia; La Paz es la sede de gobierno.'
        : undefined,
  }
})

export const departamentoPorClave = (clave) =>
  DEPARTAMENTOS_JUEGO.find((d) => d.iso === clave) ?? null
