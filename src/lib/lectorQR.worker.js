import jsQR from 'jsqr'
import { leerConJsQR } from './leerVariosQR.js'

// Leer los QR de una foto con jsQR puede tardar varios segundos en un celular
// modesto: aquí, en un hilo aparte, la pantalla sigue respondiendo mientras.
self.onmessage = (evento) => {
  const { data, width, height } = evento.data
  try {
    self.postMessage({ textos: leerConJsQR({ data, width, height }, jsQR) })
  } catch (e) {
    self.postMessage({ error: String(e?.message ?? e) })
  }
}
