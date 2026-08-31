// Constantes legales centralizadas. Cambiar aquí versión/fecha/contacto y se
// refleja en las páginas /terminos y /privacidad, en el registro y en avisos.
// ⚠️ BORRADOR: textos legales pensados para Bolivia, sujetos a revisión por
// asesoría jurídica antes de considerarse definitivos.

export const LEGAL = {
  version: '1.3',
  actualizado: '31 de agosto de 2026',
  empresa: 'PDCFast Bolivia',
  sitio: 'pdcfaster.com',
  contacto: 'abogadexxx@gmail.com',
}

export const AVISO_NO_AFILIACION =
  'PDCFast es una herramienta independiente de apoyo a la planificación docente. No está afiliada, ' +
  'patrocinada ni avalada por el Ministerio de Educación del Estado Plurinacional de Bolivia. Los ' +
  'planes (PDC) generados son borradores de apoyo que el o la docente debe revisar, completar y validar.'

// Contacto para que un docente pida ACTIVAR su cuenta (el acceso lo habilita el
// administrador). Pon un WhatsApp en formato internacional sin '+' (ej.
// '59171234567') para que el botón abra WhatsApp; si queda vacío, usa el correo.
export const CONTACTO_ADMIN = {
  whatsapp: '59169391337', // WhatsApp del administrador (Bolivia +591 6939-1337)
  email: LEGAL.contacto,
}

// Perfiles sociales oficiales. Se muestran en el pie (LegalFooter) y sus URLs van
// también en el `sameAs` del JSON-LD de index.html: es la señal más fuerte para
// que Google reconozca «PDCFast» como MARCA y deje de autocorregirla a «podcast»
// (ver [[project-crecimiento]]). Deja una cadena vacía para ocultar ese botón.
export const REDES_SOCIALES = {
  // URL CANÓNICA de la página «Sensei.Bo» (Riberalta). Se usa esta y no el enlace
  // corto de compartir (facebook.com/share/…) porque el corto es opaco y puede
  // cambiar. ⚠️ NO usar 'facebook.com/sensei.bo': ese nombre de usuario no existe
  // y Facebook redirige por parecido a otra página («Bozendo France»).
  facebook: 'https://www.facebook.com/people/SenseiBo/100078707060689/',
  tiktok: 'https://www.tiktok.com/@sensei.bo',
}

/** Enlace de contacto (WhatsApp si hay número, si no correo) con mensaje. */
export function hrefContactoAdmin(
  mensaje = 'Hola, quiero activar mi cuenta en PDCFast Bolivia.',
) {
  if (CONTACTO_ADMIN.whatsapp) {
    return `https://wa.me/${CONTACTO_ADMIN.whatsapp}?text=${encodeURIComponent(mensaje)}`
  }
  return `mailto:${CONTACTO_ADMIN.email}?subject=${encodeURIComponent(
    'Activar mi cuenta',
  )}&body=${encodeURIComponent(mensaje)}`
}
