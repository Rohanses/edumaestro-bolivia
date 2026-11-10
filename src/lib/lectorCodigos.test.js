import { describe, expect, it } from 'vitest'
import QRCode from 'qrcode'
import { readBarcodes } from 'zxing-wasm/reader'
import { OPCIONES_ZXING, aCodigos } from './lectorCodigos.js'
import { textoQR } from './asistenciaCuaderno.js'
import { disenoDePrueba, homografia, textoQRHoja, leerQRHoja } from './hojaRespuestas.js'
import { leerHojaConLector } from './leerHojaRespuestas.js'

/** Pinta QR sobre un fondo (una «mesa» con credenciales), con algo de borroso. */
function mesa({ ancho, alto, qrs, modulo = 4, fondo = 150 }) {
  const data = new Uint8ClampedArray(ancho * alto * 4).fill(fondo)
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
        data[i] = data[i + 1] = data[i + 2] = negro ? 25 : 245
      }
    }
  }
  for (let i = 3; i < data.length; i += 4) data[i] = 255
  return { data, width: ancho, height: alto }
}

const leerZXing = async (imagen) =>
  aCodigos(await readBarcodes({ ...imagen, colorSpace: 'srgb' }, OPCIONES_ZXING))

describe('el lector ZXing de la cámara', { timeout: 60000 }, () => {
  it('lee de una vez TODAS las credenciales que hay en el cuadro (lo que pidió el usuario)', async () => {
    const qrs = Array.from({ length: 12 }, (_, i) => ({
      texto: textoQR((i + 1).toString(16).padStart(16, '0')),
      x: 40 + (i % 4) * 260,
      y: 40 + Math.floor(i / 4) * 300,
    }))
    const leidos = await leerZXing(mesa({ ancho: 1080, alto: 960, qrs, modulo: 5 }))
    expect(leidos.map((c) => c.texto).sort()).toEqual(qrs.map((q) => q.texto).sort())
    // Con sus cuatro esquinas: la cámara dibuja un recuadro sobre cada una.
    expect(leidos.every((c) => c.puntos.length === 4)).toBe(true)
  })

  it('también las credenciales impresas con la forma anterior', async () => {
    const texto = `pdcfaster:est:${'ab'.repeat(8)}`
    const leidos = await leerZXing(mesa({ ancho: 400, alto: 400, qrs: [{ texto, x: 100, y: 100 }] }))
    expect(leidos.map((c) => c.texto)).toEqual([texto])
  })

  it('un cuadro sin QR no inventa nada', async () => {
    expect(await leerZXing(mesa({ ancho: 300, alto: 200, qrs: [] }))).toEqual([])
  })

  it('lee la hoja de respuestas con su QR y sus burbujas', async () => {
    const prueba = {
      opciones: 4,
      preguntas: Array.from({ length: 10 }, (_, i) => ({ correcta: i % 4, opciones: ['', '', '', ''] })),
    }
    const d = disenoDePrueba(prueba, 'A')
    // La hoja «fotografiada» un poco torcida: fondo gris, papel blanco, marcas,
    // burbujas rellenas y el QR en su recuadro.
    const ancho = 1400
    const alto = 1000
    const esquinas = [
      { x: 140, y: 110 },
      { x: 1270, y: 130 },
      { x: 120, y: 880 },
      { x: 1290, y: 900 },
    ]
    const desdeFoto = homografia(esquinas, d.marcas)
    const marcadas = Array.from({ length: 10 }, (_, i) => (i * 3) % 4)
    const { modules } = QRCode.create(textoQRHoja('mh8x2k1qab3f', 'c0ffee1234567890'), {
      errorCorrectionLevel: 'M',
    })
    const data = new Uint8ClampedArray(ancho * alto * 4)
    const m = d.marcas
    const mitad = 4
    for (let y = 0; y < alto; y++) {
      for (let x = 0; x < ancho; x++) {
        const p = desdeFoto(x, y)
        let v = 120 // la mesa
        if (p.x > 0 && p.y > 0 && p.x < d.ancho && p.y < d.alto) v = 240
        if (m.some((c) => Math.abs(p.x - c.x) < mitad && Math.abs(p.y - c.y) < mitad)) v = 15
        d.preguntas.forEach((q, n) => {
          const b = q.burbujas[marcadas[n]]
          if (Math.hypot(p.x - b.x, p.y - b.y) < b.r) v = 30
        })
        const { x: qx, y: qy, lado } = d.qr
        if (p.x >= qx && p.y >= qy && p.x < qx + lado && p.y < qy + lado) {
          const k = modules.size
          const fila = Math.floor(((p.y - qy) / lado) * k)
          const col = Math.floor(((p.x - qx) / lado) * k)
          v = modules.get(fila, col) ? 20 : 245
        }
        const i = (y * ancho + x) * 4
        data[i] = data[i + 1] = data[i + 2] = v
        data[i + 3] = 255
      }
    }
    const lectura = await leerHojaConLector({ data, width: ancho, height: alto }, d, leerZXing)
    expect(lectura?.respuestas).toEqual(marcadas)
    expect(leerQRHoja(lectura?.texto)).toEqual({
      pruebaId: 'mh8x2k1qab3f',
      codigo: 'c0ffee1234567890',
      version: 'A',
    })
  })
})
