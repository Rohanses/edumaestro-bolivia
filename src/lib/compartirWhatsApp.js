import { descargarPDCGuardado } from '../pages/Dashboard.jsx'

/**
 * Descarga el .docx del PDC y abre WhatsApp Web con un mensaje pre-armado.
 * El usuario adjunta el archivo manualmente desde la conversación.
 */
export async function compartirPDCPorWhatsApp(pdc) {
  await descargarPDCGuardado(pdc)
  const mensaje = encodeURIComponent(
    `📚 PDC ${pdc.area} – ${pdc.grado} – T${pdc.trimestre} (N° ${pdc.num_pdc})\n\nGenerado con EduMaestro Bolivia 🇧🇴\n(Adjunta el archivo .docx que acabas de descargar.)`,
  )
  // Sin número específico — abre selector de contactos de WhatsApp.
  const url = `https://wa.me/?text=${mensaje}`
  window.open(url, '_blank', 'noopener')
}
