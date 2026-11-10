import { prepareZXingModule, readBarcodes } from 'zxing-wasm/reader'
import wasmUrl from 'zxing-wasm/reader/zxing_reader.wasm?url'
import { OPCIONES_ZXING, aCodigos } from './lectorCodigos.js'

// El .wasm va DENTRO del sitio (no desde un CDN): la política de seguridad sólo
// deja conectar con el propio dominio, y así el service worker lo guarda y la
// cámara lee también sin internet.
prepareZXingModule({
  overrides: {
    locateFile: (ruta, prefijo) => (ruta.endsWith('.wasm') ? wasmUrl : prefijo + ruta),
  },
})

self.onmessage = async (evento) => {
  const { id, imagen, preparar } = evento.data ?? {}
  try {
    if (preparar) {
      // Una imagen en blanco obliga a compilar el motor: si algo falla, falla aquí.
      await readBarcodes(
        { data: new Uint8ClampedArray(8 * 8 * 4).fill(255), width: 8, height: 8, colorSpace: 'srgb' },
        OPCIONES_ZXING,
      )
      self.postMessage({ id, codigos: [] })
      return
    }
    const datos = { data: imagen.data, width: imagen.width, height: imagen.height, colorSpace: 'srgb' }
    self.postMessage({ id, codigos: aCodigos(await readBarcodes(datos, OPCIONES_ZXING)) })
  } catch (e) {
    self.postMessage({ id, error: String(e?.message ?? e) })
  }
}
