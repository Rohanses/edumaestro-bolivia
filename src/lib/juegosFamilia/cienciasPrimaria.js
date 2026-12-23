// Los juegos de Naturales, Sociales y las demás materias de Primaria: se
// registran al cargarse (los trae cartillaPrimaria.js).
import { registrarCiencias } from './ciencias.js'
import { JUEGOS_CIENCIA as CN_CS } from './cienciasDatos.js'
import { JUEGOS_ING_VAL } from './datosIngVal.js'
import { JUEGOS_MUS_TEC } from './datosMusTec.js'
import { JUEGOS_ART_EF } from './datosArtEf.js'

registrarCiencias([...CN_CS, ...JUEGOS_ING_VAL, ...JUEGOS_MUS_TEC, ...JUEGOS_ART_EF])
