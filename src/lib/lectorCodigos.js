/**
 * El lector de códigos QR de toda la app: credenciales, hojas de respuestas y
 * fotos de la mesa.
 *
 * POR QUÉ ZXING (10-11-2026). El usuario pidió una cámara que, mientras está
 * abierta, vaya detectando TODO lo que tiene enfrente, y avisó que ni de uno en
 * uno funcionaba. Con una hoja de respuestas real puesta frente a una cámara
 * simulada (720 × 1280, como la de un Android en vertical), jsQR sólo leía el QR
 * si la hoja ocupaba casi toda la pantalla y estaba perfectamente enfocada; con
 * un poco de desenfoque, nada. Además lee UN código por pasada y, con tres o
 * cuatro a la vista, ninguno.
 *
 * ZXing-C++ (compilado a WebAssembly, paquete `zxing-wasm`, licencia Apache-2.0)
 * es el motor que usan muchísimas apps de escaneo: encuentra VARIOS QR en el
 * mismo cuadro, en cualquier navegador (también iPhone, que no trae lector
 * propio). Pesa ~1 MB y sólo se baja al abrir la cámara; después queda guardado
 * y anda sin internet. Corre en un hilo aparte (lectorCodigos.worker.js) para
 * que la imagen de la cámara no se trabe.
 *
 * SI ZXING NO CARGA (un navegador viejo, una versión en caché con la política
 * de seguridad anterior), se cae al lector propio del navegador (Android) y, si
 * no hay, a jsQR. La cámara nunca se queda sin lector.
 */

/** Lo que se le pide a ZXing: sólo QR, con esmero, y todos los que haya. */
export const OPCIONES_ZXING = {
  formats: ['QRCode'],
  tryHarder: true,
  tryRotate: true,
  tryInvert: false,
  maxNumberOfSymbols: 255,
}

/** Del resultado de ZXing a `{ texto, puntos }` (las 4 esquinas, en orden). */
export function aCodigos(resultados = []) {
  const vistos = new Set()
  const salida = []
  for (const r of resultados) {
    if (!r?.isValid || !r.text || vistos.has(r.text)) continue
    vistos.add(r.text)
    const p = r.position ?? {}
    salida.push({
      texto: r.text,
      puntos: [p.topLeft, p.topRight, p.bottomRight, p.bottomLeft].filter(Boolean),
    })
  }
  return salida
}

/**
 * Un cuadro de la cámara (o una imagen) como ImageData, sin achicarlo más de
 * `ladoMax`. Achicar el cuadro a 1280 antes de buscar el QR era la mitad del
 * problema: el QR de la hoja quedaba con dos píxeles por cuadrito.
 */
export function cuadroDe(fuente, ancho, alto, canvas, ladoMax = 1920) {
  const escala = Math.min(1, ladoMax / Math.max(ancho, alto))
  const w = Math.max(1, Math.round(ancho * escala))
  const h = Math.max(1, Math.round(alto * escala))
  if (canvas.width !== w || canvas.height !== h) {
    canvas.width = w
    canvas.height = h
  }
  const ctx = canvas.getContext('2d', { willReadFrequently: true })
  ctx.drawImage(fuente, 0, 0, w, h)
  return { imagen: ctx.getImageData(0, 0, w, h), escala }
}

/** Una copia de los píxeles (el hilo se queda con el original al transferirlo). */
const copia = (imagen) => ({
  data: new Uint8ClampedArray(imagen.data),
  width: imagen.width,
  height: imagen.height,
})

/** El lector en un hilo aparte, con ZXing. Rechaza si no pudo arrancar. */
function lectorZXing({ esperar = 20000 } = {}) {
  const hilo = new Worker(new URL('./lectorCodigos.worker.js', import.meta.url), { type: 'module' })
  let siguiente = 0
  const pendientes = new Map()
  hilo.onmessage = (e) => {
    const { id, codigos, error } = e.data ?? {}
    const p = pendientes.get(id)
    if (!p) return
    pendientes.delete(id)
    if (error) p.rechazar(new Error(error))
    else p.resolver(codigos ?? [])
  }
  hilo.onerror = (e) => {
    for (const p of pendientes.values()) p.rechazar(new Error(e.message || 'El lector se detuvo.'))
    pendientes.clear()
  }
  const pedir = (mensaje, transferir = []) =>
    new Promise((resolver, rechazar) => {
      const id = ++siguiente
      pendientes.set(id, { resolver, rechazar })
      hilo.postMessage({ id, ...mensaje }, transferir)
    })
  const lector = {
    motor: 'zxing',
    // OJO: los píxeles se TRANSFIEREN al hilo (sin copiarlos, son ~8 MB por
    // cuadro): después de `leer`, la imagen que se pasó queda vacía.
    async leer(imagen) {
      const datos = imagen.data instanceof Uint8ClampedArray ? imagen : copia(imagen)
      return pedir(
        { imagen: { data: datos.data, width: datos.width, height: datos.height } },
        [datos.data.buffer],
      )
    },
    cerrar() {
      hilo.terminate()
      pendientes.clear()
    },
  }
  // Arranca el motor (baja el .wasm) y confirma que corre antes de usarlo.
  const prueba = pedir({ preparar: true })
  const tope = new Promise((_, rechazar) =>
    setTimeout(() => rechazar(new Error('El lector tardó demasiado en cargar.')), esperar),
  )
  return Promise.race([prueba, tope]).then(
    () => lector,
    (e) => {
      lector.cerrar()
      throw e
    },
  )
}

/** ¿El navegador trae su propio lector de QR? (Chrome en Android, sí) */
export async function hayLectorNativo() {
  if (typeof globalThis.BarcodeDetector === 'undefined') return false
  try {
    const formatos = await globalThis.BarcodeDetector.getSupportedFormats()
    return formatos.includes('qr_code')
  } catch {
    return false
  }
}

async function lectorNativo() {
  const detector = new globalThis.BarcodeDetector({ formats: ['qr_code'] })
  return {
    motor: 'nativo',
    async leer(imagen) {
      const fuente =
        typeof ImageData !== 'undefined' && !(imagen instanceof ImageData)
          ? new ImageData(imagen.data, imagen.width, imagen.height)
          : imagen
      const codigos = await detector.detect(fuente)
      return aCodigos(
        codigos.map((c) => ({
          isValid: true,
          text: c.rawValue,
          position: {
            topLeft: c.cornerPoints?.[0],
            topRight: c.cornerPoints?.[1],
            bottomRight: c.cornerPoints?.[2],
            bottomLeft: c.cornerPoints?.[3],
          },
        })),
      )
    },
    cerrar() {},
  }
}

async function lectorJsQR() {
  const { default: jsQR } = await import('jsqr')
  return {
    motor: 'jsqr',
    async leer(imagen) {
      const c = jsQR(imagen.data, imagen.width, imagen.height, { inversionAttempts: 'dontInvert' })
      if (!c?.data) return []
      const l = c.location
      return [
        { texto: c.data, puntos: [l.topLeftCorner, l.topRightCorner, l.bottomRightCorner, l.bottomLeftCorner] },
      ]
    },
    cerrar() {},
  }
}

/**
 * El mejor lector disponible: ZXing; si no arranca, el del navegador; si no, jsQR.
 * @returns { motor, leer(imagen) => Promise<[{ texto, puntos }]>, cerrar() }
 */
export async function crearLector() {
  if (typeof Worker !== 'undefined') {
    try {
      return await lectorZXing()
    } catch (e) {
      console.warn('[lector] ZXing no cargó; se usa otro lector:', e?.message)
    }
  }
  if (await hayLectorNativo()) {
    try {
      return await lectorNativo()
    } catch {
      // sigue con jsQR
    }
  }
  return lectorJsQR()
}

/**
 * Un lector compartido para leer fotos sueltas (no la cámara en vivo): se crea
 * la primera vez y se reutiliza.
 */
let compartido = null
export function lectorCompartido() {
  if (!compartido) compartido = crearLector().catch((e) => ((compartido = null), Promise.reject(e)))
  return compartido
}
