import { armarRonda } from './generadores.js'
import { NIVELES_PRUEBA } from './pruebaInicio.js'

/** Los ejercicios de la prueba, cada uno con el escalón del que sale. */
export function armarPrueba(id) {
  return NIVELES_PRUEBA.flatMap((nivel) => {
    const ronda = armarRonda(id, nivel)
    const cuantos = ronda[0]?.tipo === 'lectura' || ronda[0]?.tipo === 'oral' ? 1 : 2
    return ronda.slice(0, cuantos).map((e) => ({ ...e, nivelPrueba: nivel }))
  })
}
