import { pdcGuardadoAFormato } from '../pages/Dashboard.jsx'

const MIME_DOCX = 'application/vnd.openxmlformats-officedocument.wordprocessingml.document'

/**
 * Comparte el .docx del PDC. En móvil usa la Web Share API para enviar el
 * ARCHIVO real por la hoja de compartir nativa (el usuario elige WhatsApp y el
 * chat destino). En escritorio o sin soporte de archivos, cae al respaldo:
 * descarga el .docx y abre WhatsApp Web con un mensaje para adjuntarlo a mano
 * (wa.me no permite adjuntar archivos por URL — limitación de WhatsApp).
 *
 * ⚠️ La pestaña de WhatsApp del respaldo se abre SÍNCRONAMENTE (dentro del
 * gesto del clic) y se navega después: si se abriera tras generar el .docx,
 * el bloqueador de ventanas emergentes la cancela y "solo se descarga".
 *
 * Devuelve cómo terminó: 'compartido' (hoja nativa) · 'descargado' (respaldo)
 * · 'cancelado' (el usuario cerró la hoja de compartir).
 */
export async function compartirPDCPorWhatsApp(pdc) {
  // ¿Este navegador puede compartir ARCHIVOS por la hoja nativa? Se decide
  // ANTES de generar el documento para saber si hay que pre-abrir la pestaña.
  const archivoPrueba = new File([''], 'prueba.docx', { type: MIME_DOCX })
  const soportaArchivos =
    typeof navigator !== 'undefined' && !!navigator.canShare?.({ files: [archivoPrueba] })

  // Respaldo: pestaña abierta YA (gesto del usuario vigente); la URL va después.
  let ventana = null
  if (!soportaArchivos) {
    ventana = window.open('', '_blank')
    if (ventana) {
      ventana.document.write(
        '<title>WhatsApp…</title><p style="font-family:sans-serif;padding:2rem">Preparando tu PDC para WhatsApp…</p>',
      )
    }
  }

  try {
    const { descargarBlob } = await import('./docxGenerator.js')
    let blob, nombre
    if (pdc.nivel === 'Especial' && pdc.pdc_areas?.especial) {
      const { generarDocxEspecialBlob } = await import('./docxGeneratorEspecial.js')
      ;({ blob, nombre } = await generarDocxEspecialBlob(pdc.pdc_areas.especial))
    } else if (pdc.nivel === 'Modular' && pdc.pdc_areas?.modular) {
      // PDC modular multigrado: su payload completo vive en pdc_areas.modular.
      const { generarDocxModularBlob } = await import('./docxGeneratorModular.js')
      ;({ blob, nombre } = await generarDocxModularBlob(pdc.pdc_areas.modular))
    } else {
      const { generarDocxBlob } = await import('./docxGenerator.js')
      const datos = await pdcGuardadoAFormato(pdc)
      ;({ blob, nombre } = await generarDocxBlob(datos))
    }

    const titulo = `PDC ${pdc.area} – ${pdc.grado} – T${pdc.trimestre} (N° ${pdc.num_pdc})`
    const texto = `📚 ${titulo}\n\nGenerado con PDCFast Bolivia 🇧🇴`

    // 1) Hoja nativa con el archivo adjunto (móvil).
    if (soportaArchivos) {
      const file = new File([blob], nombre, { type: MIME_DOCX })
      try {
        await navigator.share({ files: [file], title: titulo, text: texto })
        return 'compartido'
      } catch (e) {
        if (e?.name === 'AbortError') return 'cancelado' // el usuario cerró la hoja
        // otro error → seguimos al respaldo (sin pestaña pre-abierta: intentarla ahora)
        ventana = window.open('', '_blank')
      }
    }

    // 2) Respaldo: descargar el .docx y llevar a WhatsApp con el mensaje.
    descargarBlob(blob, nombre)
    const mensaje = encodeURIComponent(
      `${texto}\n\n(Adjunta el archivo "${nombre}" que acabas de descargar.)`,
    )
    const url = `https://wa.me/?text=${mensaje}`
    if (ventana) {
      ventana.opener = null // corta el vínculo con la app antes de navegar
      ventana.location.href = url
    } else {
      // Último recurso si el navegador no dio la pestaña.
      window.open(url, '_blank', 'noopener')
    }
    return 'descargado'
  } catch (e) {
    ventana?.close() // no dejar una pestaña en blanco huérfana si algo falló
    throw e
  }
}
