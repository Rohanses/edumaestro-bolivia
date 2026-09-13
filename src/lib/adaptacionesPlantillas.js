/**
 * Las plantillas de adaptaciones generales: se marcan y desmarcan, varias a la vez.
 *
 * Antes se apilaban sin que nada indicara cuál se había puesto, y por eso se
 * hicieron excluyentes. Ahora cada una se ve marcada, así que ese motivo ya no
 * existe, y el DPA combina por naturaleza —presentar de varias formas Y dejar
 * responder de varias formas—: 12 maestros ya las juntaban a mano (2026-09-13).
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

/** Marca esta plantilla sin tocar las demás; si ya estaba marcada, la quita. */
export function alternarPlantilla(texto, plantilla) {
  if (plantillaMarcada(texto, plantilla)) return quitarPlantilla(texto, plantilla)
  return fundir(String(texto ?? ''), plantilla?.adaptacion)
}

/** La plantilla puesta ahora mismo, para nombrarla en el botón. */
export const plantillaElegida = (texto, todas = []) =>
  todas.find((p) => plantillaMarcada(texto, p)) ?? null
