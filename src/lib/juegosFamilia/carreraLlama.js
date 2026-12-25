/**
 * Reglas de la «Carrera de la llama»: la PRUEBA de Phaser en un solo juego de
 * CHISPA (decisión del dueño, 24-12-2026: probar en uno antes de tocar los
 * demás, porque Phaser pesa ~410 KB comprimido, seis veces la entrada de
 * CHISPA).
 *
 * Las preguntas son las mismas del «Reto: carrera de 60 segundos» de 3.° de
 * Primaria (tablas de multiplicar y división). Lo que cambia es el dibujo: la
 * llama avanza hacia la meta con cada acierto. Así, si a los niños les gusta
 * más, es por el juego y no por otras preguntas.
 *
 * Aquí sólo están las reglas (se prueban sin navegador); el dibujo vive en
 * components/familia/llama/escenaLlama.js.
 */

export const SEGUNDOS = 60
/** Aciertos para llegar a la meta. 10 en 60 s es lo que logra un niño de 3.° que ya sabe las tablas. */
export const META = 10

export const carreraNueva = () => ({ i: 0, pasos: 0, errores: 0, restante: SEGUNDOS, fin: null })

/**
 * Una respuesta. Un error no hace retroceder a la llama: sólo tropieza y pasa
 * a la siguiente pregunta (en una carrera el reloj ya castiga bastante).
 */
export function responder(c, correcto) {
  if (c.fin) return c
  const pasos = c.pasos + (correcto ? 1 : 0)
  return {
    ...c,
    i: c.i + 1,
    pasos,
    errores: c.errores + (correcto ? 0 : 1),
    fin: pasos >= META ? 'meta' : null,
  }
}

export function unSegundo(c) {
  if (c.fin) return c
  const restante = c.restante - 1
  return { ...c, restante, fin: restante <= 0 ? 'tiempo' : null }
}

/** Lo que se le dice al terminar: nunca «perdiste», el reloj no es un rival. */
export function mensajeFinal(c) {
  if (c.fin === 'meta') return `¡Llegaste a la meta en ${SEGUNDOS - c.restante} segundos!`
  if (c.pasos === 0) return 'Se acabó el tiempo. ¡La próxima la llama arranca!'
  return `Se acabó el tiempo: la llama avanzó ${c.pasos} de ${META} pasos.`
}
