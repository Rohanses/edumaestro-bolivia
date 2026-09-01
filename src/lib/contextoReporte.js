/**
 * Lo que la app sabe del problema y el maestro no tiene por qué escribir.
 *
 * POR QUÉ. Un reporte que dice «no me deja descargar» no se puede resolver: hay
 * cinco flujos de PDC, treinta y siete carreras y dos formatos de documento. Lo
 * que hace falta es en qué pantalla estaba, con qué nivel y área, qué versión
 * tenía cargada y desde qué navegador. Pedírselo por escrito es garantizar que
 * no lo mande; capturarlo cuesta cero.
 *
 * QUÉ NO SE GUARDA: nada del contenido de su plan ni datos de terceros. Sólo la
 * ruta, el contexto curricular, el id del PDC si lo hay, y qué navegador es.
 */

/** Versión desplegada, para saber si el fallo es de una build vieja cacheada. */
function versionApp() {
  // Vite inyecta el hash del build en el nombre del chunk; a falta de una
  // variable propia, la fecha de compilación del documento sirve para distinguir
  // «tiene la corrección» de «arrastra la versión de la semana pasada».
  return typeof document !== 'undefined' ? (document.lastModified ?? '') : ''
}

/** Navegador y sistema, recortado: el user agent entero es ilegible en el panel. */
function navegador() {
  if (typeof navigator === 'undefined') return ''
  const ua = navigator.userAgent ?? ''
  const sistema =
    /Android/i.test(ua) ? 'Android'
    : /iPhone|iPad|iPod/i.test(ua) ? 'iOS'
    : /Windows/i.test(ua) ? 'Windows'
    : /Mac OS/i.test(ua) ? 'macOS'
    : /Linux/i.test(ua) ? 'Linux'
    : 'otro'
  const marca =
    /Edg\//.test(ua) ? 'Edge'
    : /OPR\//.test(ua) ? 'Opera'
    : /Chrome\//.test(ua) ? 'Chrome'
    : /Firefox\//.test(ua) ? 'Firefox'
    : /Safari\//.test(ua) ? 'Safari'
    : 'otro'
  const movil = /Mobi|Android|iPhone/i.test(ua)
  return `${marca} · ${sistema}${movil ? ' · móvil' : ''}`
}

/**
 * Arma el contexto del reporte.
 *
 * @param extra `{ nivel, area, grado, trimestre, pdcId, accion, error }` — lo que
 *   sepa la pantalla desde la que se reporta. Todo opcional: un reporte desde el
 *   menú no tiene PDC en curso.
 */
export function contextoDeReporte(extra = {}) {
  const limpio = Object.fromEntries(
    Object.entries(extra).filter(([, v]) => v !== undefined && v !== null && v !== ''),
  )
  return {
    ruta: typeof window !== 'undefined' ? window.location.hash || window.location.pathname : '',
    navegador: navegador(),
    pantalla:
      typeof window !== 'undefined' && window.screen
        ? `${window.screen.width}×${window.screen.height}`
        : '',
    version: versionApp(),
    ...limpio,
  }
}

/** El contexto en una línea legible, para el panel y para el mensaje de WhatsApp. */
export function resumenContexto(contexto) {
  if (!contexto) return ''
  const partes = [
    contexto.accion && `Al ${contexto.accion}`,
    [contexto.nivel, contexto.area, contexto.grado].filter(Boolean).join(' · '),
    contexto.trimestre && `T${contexto.trimestre}`,
    contexto.navegador,
    contexto.ruta,
  ].filter(Boolean)
  return partes.join(' | ')
}
