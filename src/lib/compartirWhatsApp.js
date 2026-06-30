import { pdcGuardadoAFormato } from '../pages/Dashboard.jsx'

const MIME_DOCX = 'application/vnd.openxmlformats-officedocument.wordprocessingml.document'

/**
 * Comparte el .docx del PDC. En móvil usa la Web Share API para enviar el
 * ARCHIVO real por la hoja de compartir nativa (incluye WhatsApp). En escritorio
 * o sin soporte de archivos, cae al respaldo: descarga el .docx y abre WhatsApp
 * con un mensaje para adjuntarlo a mano (wa.me no permite adjuntar archivos).
 */
export async function compartirPDCPorWhatsApp(pdc) {
  const { generarDocxBlob, descargarBlob } = await import('./docxGenerator.js')
  const datos = await pdcGuardadoAFormato(pdc)
  const { blob, nombre } = await generarDocxBlob(datos)

  const titulo = `PDC ${pdc.area} – ${pdc.grado} – T${pdc.trimestre} (N° ${pdc.num_pdc})`
  const texto = `📚 ${titulo}\n\nGenerado con EduMaestro Bolivia 🇧🇴`

  // 1) Compartir el ARCHIVO por la hoja nativa (WhatsApp lo recibe como adjunto).
  const file = new File([blob], nombre, { type: MIME_DOCX })
  if (typeof navigator !== 'undefined' && navigator.canShare?.({ files: [file] })) {
    try {
      await navigator.share({ files: [file], title: titulo, text: texto })
      return
    } catch (e) {
      if (e?.name === 'AbortError') return // el usuario canceló la hoja de compartir
      // cualquier otro error → seguimos al respaldo
    }
  }

  // 2) Respaldo: descargar el .docx y abrir WhatsApp con el mensaje.
  descargarBlob(blob, nombre)
  const mensaje = encodeURIComponent(
    `${texto}\n\n(Adjunta el archivo "${nombre}" que acabas de descargar.)`,
  )
  window.open(`https://wa.me/?text=${mensaje}`, '_blank', 'noopener')
}
