import ajedrez, * as ajedrezExtra from './ajedrez.js'
import atletismo, * as atletismoExtra from './atletismo.js'
import baloncesto, * as baloncestoExtra from './baloncesto.js'
import balonmano, * as balonmanoExtra from './balonmano.js'
import capacidades, * as capacidadesExtra from './capacidades.js'
import feria, * as feriaExtra from './feria.js'
import futbol, * as futbolExtra from './futbol.js'
import gimnasia, * as gimnasiaExtra from './gimnasia.js'
import juegos, * as juegosExtra from './juegos.js'
import salud, * as saludExtra from './salud.js'
import tenisMesa, * as tenisMesaExtra from './tenisMesa.js'
import voleibol, * as voleibolExtra from './voleibol.js'

/**
 * Las clases ilustradas de Educación Física 4° a 6°, por id de guía: el
 * concepto, los tres pasos dibujados, la cancha, la casa y el registro del
 * estudiante (pedido del dueño, 13-10-2026).
 */
const CLASES = {
  ...ajedrez,
  ...atletismo,
  ...baloncesto,
  ...balonmano,
  ...capacidades,
  ...feria,
  ...futbol,
  ...gimnasia,
  ...juegos,
  ...salud,
  ...tenisMesa,
  ...voleibol,
}

export const claseIlustrada = (id) => CLASES[id] ?? null
export const idsIlustrados = () => Object.keys(CLASES)

/**
 * Poses nuevas que trae alguna familia (`export const poses = {…}` en su
 * archivo): se suman a las de figuras.js con la misma forma.
 */
export const POSES_EXTRA = Object.assign(
  {},
  ...[
    ajedrezExtra.poses,
    atletismoExtra.poses,
    baloncestoExtra.poses,
    balonmanoExtra.poses,
    capacidadesExtra.poses,
    feriaExtra.poses,
    futbolExtra.poses,
    gimnasiaExtra.poses,
    juegosExtra.poses,
    saludExtra.poses,
    tenisMesaExtra.poses,
    voleibolExtra.poses,
  ].filter(Boolean),
)
