import { descargarPdf } from './descargarArchivo.js'

/**
 * Manda un PDF por la hoja de compartir del celular (el maestro elige WhatsApp
 * y el chat de la familia) o, si el equipo no comparte archivos, lo descarga.
 * El PDF se arma ANTES y sin esperas: la hoja de compartir sólo se abre dentro
 * del gesto del toque, y un await largo lo pierde.
 *
 * @returns 'compartido' · 'descargado' · 'cancelado'
 */
export async function compartirPdf(doc, nombre, { texto = '', soloDescargar = false } = {}) {
  const blob = doc.output('blob')
  const archivo = new File([blob], nombre, { type: 'application/pdf' })
  const puede =
    !soloDescargar && typeof navigator !== 'undefined' && navigator.canShare?.({ files: [archivo] })
  if (puede) {
    try {
      await navigator.share({ files: [archivo], text: texto })
      return 'compartido'
    } catch (e) {
      if (e?.name === 'AbortError') return 'cancelado'
    }
  }
  descargarPdf(doc, nombre)
  return 'descargado'
}
