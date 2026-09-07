/**
 * Las plantillas de adaptaciones generales: una sola a la vez, marcada.
 *
 * Se comportan como los botones de necesidad educativa —excluyentes y con el
 * estado a la vista— porque es la misma clase de elección. Antes se apilaban:
 * cada clic añadía un párrafo más y nada indicaba cuál se había puesto.
 *
 * NO SE GUARDA NINGÚN CAMPO NUEVO. Que una plantilla esté marcada se DEDUCE de
 * que su texto esté en el campo: así la marca sobrevive a cerrar y reabrir el
 * PDC sin cambiar la forma de `adaptaciones`, y si el maestro reescribe el
 * párrafo la plantilla deja de figurar como puesta, que es lo honesto.
 */

const limpio = (s) => String(s ?? '').trim()

/** Une texto nuevo con el existente: si está vacío lo coloca, si no lo agrega al final. */
export const fundir = (actual, nuevo) => {
  const a = limpio(actual)
  const n = limpio(nuevo)
  if (!n) return actual ?? ''
  if (!a) return n
  if (a.includes(n)) return actual
  return `${a}\n${n}`
}

/** ¿El campo lleva ya el párrafo de esta plantilla? */
export function plantillaMarcada(texto, plantilla) {
  const p = limpio(plantilla?.adaptacion)
  return Boolean(p) && String(texto ?? '').includes(p)
}

/**
 * Retira el párrafo de una plantilla y deja el resto intacto.
 *
 * Sólo quita lo que la plantilla puso, palabra por palabra: si el maestro lo
 * editó, ya no coincide y no se toca nada. Perderle una frase escrita a mano
 * sería mucho peor que dejar un párrafo de más.
 */
export function quitarPlantilla(texto, plantilla) {
  const p = limpio(plantilla?.adaptacion)
  const t = String(texto ?? '')
  if (!p || !t.includes(p)) return t
  return t
    .replace(p, '')
    .replace(/\n{3,}/g, '\n\n')
    .replace(/^\s+|\s+$/g, '')
}

/**
 * Marca esta plantilla y desmarca la que estuviera puesta; si ya estaba
 * marcada, la quita.
 */
export function alternarPlantilla(texto, plantilla, todas = []) {
  if (plantillaMarcada(texto, plantilla)) return quitarPlantilla(texto, plantilla)
  const sinLasOtras = todas.reduce(
    (acc, otra) => (otra === plantilla ? acc : quitarPlantilla(acc, otra)),
    String(texto ?? ''),
  )
  return fundir(sinLasOtras, plantilla?.adaptacion)
}

/** La plantilla puesta ahora mismo, para nombrarla en el botón. */
export const plantillaElegida = (texto, todas = []) =>
  todas.find((p) => plantillaMarcada(texto, p)) ?? null
