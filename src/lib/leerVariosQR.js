/**
 * Leer TODOS los QR de una foto: las credenciales que los estudiantes dejan en
 * la mesa del maestro.
 *
 * POR QUÉ. El usuario probó la asistencia con QR (28-09-2026): la cámara en
 * vivo leía un código por vez y había que acercarse a cada estudiante, que es
 * igual o peor que llamar lista. Su idea: que cada uno deje su credencial en la
 * mesa y leerlas todas de una vez. Una FOTO de cerca y a resolución completa
 * hace eso posible; la cámara en vivo, lejos y a 640 píxeles, no.
 *
 * DOS CAMINOS. En Android (la mayoría de las escuelas) el navegador trae un
 * lector propio, `BarcodeDetector`, que encuentra varios códigos a la vez. Donde
 * no existe (iPhone) se usa jsQR, que lee UNO por pasada: se recorre la foto por
 * partes que se solapan y, en cada parte, cada QR leído se tapa de blanco para
 * que la pasada siguiente encuentre otro.
 */

export { hayLectorNativo } from './lectorCodigos.js'
import { hayLectorNativo, lectorCompartido } from './lectorCodigos.js'

/** Tapa de blanco el cuadrado que ocupa un QR ya leído (con margen). */
function tapar(datos, ancho, alto, ubicacion) {
  const xs = [
    ubicacion.topLeftCorner,
    ubicacion.topRightCorner,
    ubicacion.bottomLeftCorner,
    ubicacion.bottomRightCorner,
  ].map((p) => p.x)
  const ys = [
    ubicacion.topLeftCorner,
    ubicacion.topRightCorner,
    ubicacion.bottomLeftCorner,
    ubicacion.bottomRightCorner,
  ].map((p) => p.y)
  const margen = Math.max(4, (Math.max(...xs) - Math.min(...xs)) * 0.15)
  const x0 = Math.max(0, Math.floor(Math.min(...xs) - margen))
  const x1 = Math.min(ancho - 1, Math.ceil(Math.max(...xs) + margen))
  const y0 = Math.max(0, Math.floor(Math.min(...ys) - margen))
  const y1 = Math.min(alto - 1, Math.ceil(Math.max(...ys) + margen))
  for (let y = y0; y <= y1; y++) {
    for (let x = x0; x <= x1; x++) {
      const i = (y * ancho + x) * 4
      datos[i] = datos[i + 1] = datos[i + 2] = 255
    }
  }
}

/** Una parte de la imagen, copiada (jsQR necesita su propio arreglo). */
function recorte(datos, ancho, { x, y, w, h }) {
  const salida = new Uint8ClampedArray(w * h * 4)
  for (let fila = 0; fila < h; fila++) {
    const desde = ((y + fila) * ancho + x) * 4
    salida.set(datos.subarray(desde, desde + w * 4), fila * w * 4)
  }
  return salida
}

/**
 * Los QR de una imagen con jsQR.
 *
 * jsQR lee UN código por pasada y, si en lo que mira hay tres o cuatro, mezcla
 * las esquinas de unos con otros y no lee NINGUNO (medido: con 1 o 2 lee; con
 * 4, nada). Por eso se mira la foto por partes, de más grandes a más chicas,
 * hasta que cada parte tenga uno o dos: no se sabe de antemano qué tamaño
 * tendrá cada credencial en la foto. Cada QR leído se tapa en la foto ENTERA,
 * así ya no estorba en las partes siguientes.
 *
 * @param imagen { data: Uint8ClampedArray RGBA, width, height } (se modifica)
 * @param jsQR   la función de la librería (se inyecta: se carga a pedido)
 */
export function leerConJsQR(imagen, jsQR, { divisiones = [1, 2, 3, 4, 6, 8], minimo = 220 } = {}) {
  const { width: ancho, height: alto, data } = imagen
  const encontrados = new Set()
  const posiciones = (total, lado, paso) => {
    if (total <= lado) return [0]
    const lista = []
    for (let p = 0; p + lado < total; p += paso) lista.push(p)
    lista.push(total - lado)
    return lista
  }
  for (const k of divisiones) {
    const lado = Math.max(minimo, Math.ceil(Math.max(ancho, alto) / k))
    if (k > 1 && lado === minimo && Math.max(ancho, alto) / k < minimo / 2) break
    const w = Math.min(lado, ancho)
    const h = Math.min(lado, alto)
    // Avanzan medio lado: un QR partido por un borde cae entero en la vecina.
    const paso = Math.max(1, Math.floor(lado / 2))
    for (const y of posiciones(alto, h, paso)) {
      for (const x of posiciones(ancho, w, paso)) {
        for (let n = 0; n < 4; n++) {
          const parte = recorte(data, ancho, { x, y, w, h })
          const codigo = jsQR(parte, w, h, { inversionAttempts: 'dontInvert' })
          if (!codigo?.data) break
          encontrados.add(codigo.data)
          const enLaFoto = Object.fromEntries(
            Object.entries(codigo.location)
              .filter(([, p]) => p && typeof p.x === 'number')
              .map(([nombre, p]) => [nombre, { x: p.x + x, y: p.y + y }]),
          )
          tapar(data, ancho, alto, enLaFoto)
        }
      }
    }
  }
  return [...encontrados]
}

/** jsQR en un hilo aparte (ver lectorQR.worker.js); sin Worker, en este mismo. */
async function leerEnSegundoPlano(imagen) {
  if (typeof Worker === 'undefined') {
    const { default: jsQR } = await import('jsqr')
    return leerConJsQR(imagen, jsQR)
  }
  const hilo = new Worker(new URL('./lectorQR.worker.js', import.meta.url), { type: 'module' })
  try {
    return await new Promise((resolver, rechazar) => {
      hilo.onmessage = (e) =>
        e.data?.error ? rechazar(new Error(e.data.error)) : resolver(e.data.textos ?? [])
      hilo.onerror = (e) => rechazar(new Error(e.message || 'No se pudo leer la foto.'))
      hilo.postMessage({ data: imagen.data, width: imagen.width, height: imagen.height }, [
        imagen.data.buffer,
      ])
    })
  } finally {
    hilo.terminate()
  }
}

/**
 * Todos los QR de una foto (un File o Blob de la cámara).
 * @returns { textos: string[], metodo: 'nativo' | 'jsqr' }
 */
export async function leerQRsDeFoto(archivo) {
  const bitmap = await createImageBitmap(archivo)
  try {
    // Primero ZXing (lectorCodigos.js), que encuentra todos los QR de una vez.
    try {
      const lector = await lectorCompartido()
      if (lector.motor === 'zxing') {
        const escala = Math.min(1, 3000 / Math.max(bitmap.width, bitmap.height))
        const w = Math.round(bitmap.width * escala)
        const h = Math.round(bitmap.height * escala)
        const lienzo =
          typeof OffscreenCanvas !== 'undefined'
            ? new OffscreenCanvas(w, h)
            : Object.assign(document.createElement('canvas'), { width: w, height: h })
        const ctx = lienzo.getContext('2d', { willReadFrequently: true })
        ctx.drawImage(bitmap, 0, 0, w, h)
        const textos = (await lector.leer(ctx.getImageData(0, 0, w, h))).map((c) => c.texto)
        if (textos.length) return { textos, metodo: 'zxing' }
      }
    } catch {
      // sigue con los lectores de antes
    }
    if (await hayLectorNativo()) {
      const detector = new globalThis.BarcodeDetector({ formats: ['qr_code'] })
      const codigos = await detector.detect(bitmap)
      const textos = [...new Set(codigos.map((c) => c.rawValue).filter(Boolean))]
      // Si el lector nativo no vio nada, se intenta igual con jsQR antes de rendirse.
      if (textos.length) return { textos, metodo: 'nativo' }
    }
    // jsQR con la foto a no más de 2400 píxeles: a resolución completa (12 MP)
    // un celular modesto tardaría demasiado, y a 2400 un QR de 3 cm sigue
    // teniendo de sobra para leerse desde la altura de la mesa.
    const escala = Math.min(1, 2400 / Math.max(bitmap.width, bitmap.height))
    const w = Math.round(bitmap.width * escala)
    const h = Math.round(bitmap.height * escala)
    const lienzo =
      typeof OffscreenCanvas !== 'undefined'
        ? new OffscreenCanvas(w, h)
        : Object.assign(document.createElement('canvas'), { width: w, height: h })
    const ctx = lienzo.getContext('2d', { willReadFrequently: true })
    ctx.drawImage(bitmap, 0, 0, w, h)
    const imagen = ctx.getImageData(0, 0, w, h)
    return { textos: await leerEnSegundoPlano(imagen), metodo: 'jsqr' }
  } finally {
    bitmap.close?.()
  }
}
