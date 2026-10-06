/**
 * La SECUENCIA DE CONTINUACIÓN: la segunda semana de un contenido que dura dos
 * (Artes, Música, Técnica y Valores de Primaria; ver `AREAS_DOS_SEMANAS`). La
 * primera enseña la técnica; la continuación la aplica en una obra o proyecto.
 *
 * Se reconoce por su nota. Tiene que ir SIEMPRE después de la inicial: las
 * secuencias llegan ordenadas por uso, y en cuanto la continuación se usara más
 * habría salido en la primera semana —o sola, en un PDC de una semana por tema—,
 * aplicando una técnica que todavía no se enseñó.
 */
export const NOTA_CONTINUACION = 'Ampliación 2026: continuación'

export const esContinuacion = (s) => String(s?.notas ?? '').startsWith(NOTA_CONTINUACION)

/** Las iniciales primero y las continuaciones al final; dentro de cada grupo, el orden que traían. */
export function primeroLaInicial(secuencias = []) {
  return [...secuencias.filter((s) => !esContinuacion(s)), ...secuencias.filter(esContinuacion)]
}
