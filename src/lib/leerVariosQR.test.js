import { describe, expect, it } from 'vitest'
import QRCode from 'qrcode'
import jsQR from 'jsqr'
import { leerConJsQR } from './leerVariosQR.js'
import { PREFIJO_QR } from './asistenciaCuaderno.js'

/** Una «foto» de la mesa: fondo claro con QR dibujados donde se indique. */
function mesa({ ancho, alto, qrs, modulo = 5 }) {
  const data = new Uint8ClampedArray(ancho * alto * 4).fill(235)
  for (const { texto, x, y } of qrs) {
    const { modules } = QRCode.create(texto, { errorCorrectionLevel: 'M' })
    const n = modules.size
    const borde = 4 * modulo
    for (let py = -borde; py < n * modulo + borde; py++) {
      for (let px = -borde; px < n * modulo + borde; px++) {
        const fila = Math.floor(py / modulo)
        const col = Math.floor(px / modulo)
        const negro = fila >= 0 && col >= 0 && fila < n && col < n && modules.get(fila, col)
        const i = ((y + py) * ancho + (x + px)) * 4
        data[i] = data[i + 1] = data[i + 2] = negro ? 20 : 255
        data[i + 3] = 255
      }
    }
  }
  for (let i = 3; i < data.length; i += 4) data[i] = 255
  return { data, width: ancho, height: alto }
}

// Sin medir el tiempo y con margen: leer una foto grande depende de la máquina, y
// en una cargada (o en el CI) pasaba los 15 s de siempre sin que nada estuviera mal.
describe('leer todas las credenciales de una foto de la mesa', { timeout: 90000 }, () => {
  // Sin medir el tiempo: depende de la máquina y tumbaba la suite en una cargada.
  it('encuentra las 12, también las que caen en el borde entre dos partes', () => {
    const qrs = Array.from({ length: 12 }, (_, i) => ({
      texto: `${PREFIJO_QR}${(i + 1).toString(16).padStart(16, '0')}`,
      x: 60 + (i % 4) * 380,
      y: 60 + Math.floor(i / 4) * 330,
    }))
    const foto = mesa({ ancho: 1600, alto: 1100, qrs })
    const leidos = leerConJsQR(foto, jsQR)
    expect(leidos.sort()).toEqual(qrs.map((q) => q.texto).sort())
  })

  it('un curso entero (38) en una foto de 2400 píxeles, con los QR chicos', () => {
    const qrs = Array.from({ length: 38 }, (_, i) => ({
      texto: `${PREFIJO_QR}${(i + 100).toString(16).padStart(16, '0')}`,
      x: 40 + (i % 8) * 290,
      y: 40 + Math.floor(i / 8) * 340,
    }))
    const foto = mesa({ ancho: 2400, alto: 1800, qrs, modulo: 3 })
    const leidos = leerConJsQR(foto, jsQR)
    expect(leidos.length).toBe(38)
  })

  it('una foto sin credenciales no inventa nada', () => {
    const foto = mesa({ ancho: 800, alto: 600, qrs: [] })
    expect(leerConJsQR(foto, jsQR)).toEqual([])
  })
})
