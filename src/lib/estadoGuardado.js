/**
 * Qué decir sobre dónde quedó guardado el cuaderno, siempre a la vista.
 *
 * POR QUÉ. El dueño pasó lista y días después la vio «pendiente» (22-11-2026).
 * Antes, si la subida a la cuenta fallaba salía UN aviso que se cerraba solo, y
 * si el equipo no podía guardar (memoria llena) no se decía nada. El maestro
 * tiene que poder mirar en cualquier momento si lo que hizo está a salvo.
 *
 * tono: 'ok' (está en la cuenta), 'espera' (en este equipo, sube pronto),
 * 'alerta' (algo no se está guardando).
 */

const hora = (iso) => {
  const d = iso ? new Date(iso) : null
  if (!d || Number.isNaN(d.getTime())) return ''
  return d.toLocaleTimeString('es-BO', { hour: '2-digit', minute: '2-digit' })
}

export function textoGuardado({
  nube = {},
  enMiCuenta = false,
  guardarEnEquipo = true,
  localFallo = false,
} = {}) {
  if (localFallo) {
    return {
      tono: 'alerta',
      texto: enMiCuenta
        ? 'Este equipo no tiene espacio para guardar: lo tuyo sólo queda en tu cuenta. No cierres sin internet.'
        : 'Este equipo no tiene espacio para guardar. Enciende «Mi cuaderno va con mi cuenta» para no perder nada.',
    }
  }
  if (!enMiCuenta) {
    return guardarEnEquipo
      ? {
          tono: 'espera',
          texto:
            'Guardado sólo en este equipo, sin respaldo. Enciende «Mi cuaderno va con mi cuenta» en el paso 1.',
        }
      : {
          tono: 'alerta',
          texto:
            'No se está guardando: se borra al cerrar. Enciende «Mi cuaderno va con mi cuenta» en el paso 1.',
        }
  }
  switch (nube.tipo) {
    case 'guardado':
      return { tono: 'ok', texto: `Guardado en tu cuenta ✓ ${hora(nube.en)}`.trim() }
    case 'guardando':
      return { tono: 'espera', texto: 'Guardando en tu cuenta…' }
    case 'sin-red':
      return {
        tono: 'espera',
        texto: 'Sin internet: guardado en este equipo. Se sube solo cuando vuelva la conexión.',
      }
    case 'error':
      return {
        tono: 'alerta',
        texto:
          'No se pudo subir a tu cuenta. Está guardado en este equipo y lo volvemos a intentar solo.',
        reintentar: true,
      }
    default:
      return { tono: 'espera', texto: 'Guardado en este equipo · subiendo a tu cuenta…' }
  }
}
