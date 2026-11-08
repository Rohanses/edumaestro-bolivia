/**
 * El dibujo de una pregunta de prueba, para el cuestionario impreso.
 *
 * POR QUÉ ASÍ (08-11-2026). El dueño pidió preguntas de Educación Física
 * «apoyándote en las imágenes que ya tenemos». Las que sirven para una prueba
 * son los dibujos de las clases ilustradas del cuadernillo de EF
 * (lib/cuadernillo): líneas negras sobre blanco, hechos para fotocopiar, que el
 * estudiante ya vio en su cuadernillo. Las imágenes 3D de los Packs son a
 * color y en una fotocopia salen como una mancha gris.
 *
 * La pregunta no guarda el dibujo, sólo de dónde sale (`pregunta.dibujo`):
 *  · 'vo4-saque/2'  — el paso 2 de la clase ilustrada vo4-saque.
 *  · { tablero }    — un tablero de ajedrez hecho para la pregunta.
 * Así pesa unos bytes en el cuaderno y en el respaldo de la cuenta, y si un
 * dibujo del cuadernillo se mejora, la prueba sale con el dibujo mejorado.
 */

/** La especificación que entiende dibujoPaso() (cuadernillo/figuras.js), o null. */
export async function especDeDibujo(dibujo) {
  if (!dibujo) return null
  if (typeof dibujo === 'object') return dibujo.tablero ? { tablero: dibujo.tablero } : null
  const [id, paso] = String(dibujo).split('/')
  const { claseIlustrada } = await import('./cuadernillo/clases/index.js')
  return claseIlustrada(id)?.pasos?.[Number(paso)]?.dibujo ?? null
}

/** ¿Lleva dibujo esta pregunta? (para el aviso del editor). */
export const tieneDibujo = (pregunta) => Boolean(pregunta?.dibujo)

/**
 * Dibuja el de la pregunta en la caja (x, y, w, h), con un marco fino.
 * @returns true si dibujó algo
 */
export async function dibujarDePregunta(doc, dibujo, x, y, w, h) {
  const spec = await especDeDibujo(dibujo)
  if (!spec) return false
  const { dibujoPaso } = await import('./cuadernillo/figuras.js')
  doc.setDrawColor(190, 195, 202)
  doc.setLineWidth(0.25)
  doc.roundedRect(x, y, w, h, 2, 2, 'S')
  doc.setFillColor(255, 255, 255)
  dibujoPaso(doc, spec, x + 1, y + 1, w - 2, h - 2)
  return true
}
