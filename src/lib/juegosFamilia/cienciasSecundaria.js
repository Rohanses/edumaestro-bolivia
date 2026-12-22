// Los juegos de las materias de Secundaria (llevan `sec: true`: su grado es de
// otro nivel). Se registran al cargarse (los trae cartillaSecundaria.js).
import { registrarCiencias } from './ciencias.js'
import { JUEGOS_SEC } from '../familiaSecundaria/juegosCartillaSec.js'

registrarCiencias(JUEGOS_SEC.map((j) => ({ ...j, sec: true })))
