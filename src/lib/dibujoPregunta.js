/**
 * El dibujo de una pregunta de prueba, para el cuestionario impreso.
 *
 * POR QUÉ ASÍ (08-11-2026). El dueño pidió preguntas de Educación Física
 * «apoyándote en las imágenes que ya tenemos». Las primeras fueron los dibujos de
 * línea de las clases ilustradas del cuadernillo de EF (lib/cuadernillo), pero
 * en una caja de 4 cm «no se notan muy bien» (el dueño, el mismo día): pidió
 * ilustraciones como las de Figma. Ahora cada pose tiene una ilustración plana,
 * de contorno negro grueso y pocos colores, que sigue leyéndose en fotocopia
 * (public/evaluaciones/ef/<clase>-<paso>.jpg, ~30 KB cada una).
 *
 * De dónde salen: 30 con la IA de Figma; cuando se acabaron sus créditos, 11 más
 * con FLUX.1 schnell (licencia Apache 2.0, se puede usar en un producto que
 * cobra) corrido en CPU con stable-diffusion.cpp. Dos poses (rescate en la mancha
 * y tomarse el pulso) no salieron bien con ninguno y siguen con el dibujo de línea.
 *
 * El dibujo de línea del cuadernillo queda de RESPALDO: si la ilustración no
 * existe todavía o no se pudo bajar (sin señal y sin caché), la pregunta sale
 * igual con su dibujo. Nunca sale una pregunta que dice «Mira el dibujo» sin
 * dibujo.
 *
 * La pregunta no guarda el dibujo, sólo de dónde sale (`pregunta.dibujo`):
 *  · 'vo4-saque/2'  — el paso 2 de la clase ilustrada vo4-saque.
 *  · { tablero }    — un tablero de ajedrez hecho para la pregunta (siempre
 *                     vectorial: las casillas tienen que ser exactas).
 * Así pesa unos bytes en el cuaderno y en el respaldo de la cuenta.
 */

/** Las poses que ya tienen ilustración en public/evaluaciones/ef/. */
export const ILUSTRADAS = new Set([
  'at4-longitud/1',
  'at4-relevos/0',
  'at5-obstaculos/1',
  'at6-saltos/1',
  'bk4-bandeja/2',
  'bk4-dribling/0',
  'bk4-lanzamiento/2',
  'bk5-paradas/0',
  'bk5-rebote/1',
  'bk6-mediadistancia/1',
  'bk6-pantalla/0',
  'bm4-lanzamiento/0',
  'ca4-equilibrio/0',
  'ca5-flexibilidad/2',
  'ca6-equilibrio/0',
  'fu4-portero/0',
  'fu5-cabeceo/1',
  'fu5-golpeo/1',
  'fu6-remate/1',
  'gi4-posiciones/0',
  'gi4-posiciones/2',
  'gi5-formaciones/0',
  'gi6-colchoneta/1',
  'gi6-rodamientos/1',
  'ju4-cuerda/1',
  'sa4-hidratacion/1',
  'sa4-medidas/2',
  'sa4-respiracion/0',
  'sa6-respiracion/0',
  'sa6-termo/2',
  'tm5-servicio/0',
  'tm6-efectos/1',
  'vo4-espera/0',
  'vo4-saque/2',
  'vo4-voleo/0',
  'vo4-voleo/2',
  'vo5-arbitro/1',
  'vo5-colocacion/0',
  'vo6-ataque/0',
  'vo6-bloqueo/1',
  'vo6-remate/2',
])

/** Ruta pública de la ilustración de un dibujo, o null si no tiene. */
export function rutaIlustracion(dibujo) {
  if (typeof dibujo !== 'string' || !ILUSTRADAS.has(dibujo)) return null
  return `/evaluaciones/ef/${dibujo.replace('/', '-')}.jpg`
}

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

// Una prueba de 20 preguntas puede repetir ilustración, y se imprime en A y B:
// cada imagen se baja una sola vez por sesión.
const cache = new Map()

/** Baja la ilustración como dataURL (en el navegador). */
async function bajarImagen(ruta) {
  if (!cache.has(ruta)) {
    cache.set(
      ruta,
      (async () => {
        const res = await fetch(ruta)
        if (!res.ok) throw new Error(`HTTP ${res.status}`)
        const blob = await res.blob()
        return await new Promise((ok, mal) => {
          const lector = new FileReader()
          lector.onload = () => ok(lector.result)
          lector.onerror = () => mal(lector.error)
          lector.readAsDataURL(blob)
        })
      })().catch((e) => {
        cache.delete(ruta) // que el próximo intento (ya con señal) vuelva a probar
        throw e
      }),
    )
  }
  return cache.get(ruta)
}

/**
 * Dibuja el de la pregunta en la caja (x, y, w, h), con un marco fino.
 * `cargarImagen(ruta) → dataURL` se puede cambiar (pruebas, scripts en Node).
 * @returns 'ilustracion' | 'linea' | false
 */
export async function dibujarDePregunta(doc, dibujo, x, y, w, h, opciones = {}) {
  const ruta = rutaIlustracion(dibujo)
  let imagen = null
  if (ruta) {
    try {
      imagen = await (opciones.cargarImagen ?? bajarImagen)(ruta)
    } catch {
      imagen = null // sin la ilustración, sale el dibujo de línea
    }
  }
  const spec = imagen ? null : await especDeDibujo(dibujo)
  if (!imagen && !spec) return false

  doc.setDrawColor(190, 195, 202)
  doc.setLineWidth(0.25)
  doc.roundedRect(x, y, w, h, 2, 2, 'S')
  if (imagen) {
    // Entera y centrada dentro del marco, sin deformarla. La proporción sale de
    // la imagen misma: las primeras muestras de Figma son cuadradas y las demás
    // 5:4, y con una proporción fija las cuadradas salían aplastadas.
    const props = doc.getImageProperties(imagen)
    const proporcion = props.width / props.height
    const anchoMax = w - 2
    const altoMax = h - 2
    const iw = Math.min(anchoMax, altoMax * proporcion)
    const ih = iw / proporcion
    doc.addImage(imagen, 'JPEG', x + (w - iw) / 2, y + (h - ih) / 2, iw, ih, ruta, 'FAST')
    return 'ilustracion'
  }
  const { dibujoPaso } = await import('./cuadernillo/figuras.js')
  doc.setFillColor(255, 255, 255)
  dibujoPaso(doc, spec, x + 1, y + 1, w - 2, h - 2)
  return 'linea'
}
