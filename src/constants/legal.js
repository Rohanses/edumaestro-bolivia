// Constantes legales centralizadas. Cambiar aquí versión/fecha/contacto y se
// refleja en las páginas /terminos y /privacidad, en el registro y en avisos.
// ⚠️ BORRADOR: textos legales pensados para Bolivia, sujetos a revisión por
// asesoría jurídica antes de considerarse definitivos.

export const LEGAL = {
  version: '1.1',
  actualizado: '30 de junio de 2026',
  empresa: 'EduMaestro Bolivia',
  sitio: 'pdcfaster.com',
  // TODO: reemplazar por el correo de contacto real (buzón monitoreado).
  contacto: 'contacto@pdcfaster.com',
}

export const AVISO_NO_AFILIACION =
  'EduMaestro es una herramienta independiente de apoyo a la planificación docente. No está afiliada, ' +
  'patrocinada ni avalada por el Ministerio de Educación del Estado Plurinacional de Bolivia. Los ' +
  'planes (PDC) generados son borradores de apoyo que el o la docente debe revisar, completar y validar.'

// Contacto para que un docente pida ACTIVAR su cuenta (el acceso lo habilita el
// administrador). Pon un WhatsApp en formato internacional sin '+' (ej.
// '59171234567') para que el botón abra WhatsApp; si queda vacío, usa el correo.
export const CONTACTO_ADMIN = {
  whatsapp: '59169391337', // WhatsApp del administrador (Bolivia +591 6939-1337)
  email: LEGAL.contacto,
}

/** Enlace de contacto (WhatsApp si hay número, si no correo) con mensaje. */
export function hrefContactoAdmin(
  mensaje = 'Hola, quiero activar mi cuenta en EduMaestro Bolivia.',
) {
  if (CONTACTO_ADMIN.whatsapp) {
    return `https://wa.me/${CONTACTO_ADMIN.whatsapp}?text=${encodeURIComponent(mensaje)}`
  }
  return `mailto:${CONTACTO_ADMIN.email}?subject=${encodeURIComponent(
    'Activar mi cuenta',
  )}&body=${encodeURIComponent(mensaje)}`
}
