// Sin importar supabase: así lo prueba vitest en Node 20 (ver CLAUDE.md).

/**
 * El enlace del maestro (/familia?codigo=K7Q2M9XD) llega casi siempre a un
 * celular sin cuenta: /familia manda a crearla y, con Google, la página se va
 * y vuelve. El código se guarda aquí para ponerlo solo al entrar (09-11-2026).
 */
const CLAVE = 'pdcfast_familia_codigo'

const limpio = (c) =>
  String(c ?? '')
    .replace(/[^A-Za-z0-9]/g, '')
    .toUpperCase()

/** Lee `?codigo=` de la URL, lo guarda y lo quita de la barra. Devuelve el código o ''. */
export function tomarCodigoDeLaUrl(loc = typeof window !== 'undefined' ? window.location : null) {
  try {
    const params = new URLSearchParams(loc?.search ?? '')
    const c = limpio(params.get('codigo'))
    if (c.length !== 8) return ''
    guardarCodigoPendiente(c)
    params.delete('codigo')
    const resto = params.toString()
    window.history.replaceState(
      window.history.state,
      '',
      `${loc.pathname}${resto ? `?${resto}` : ''}`,
    )
    return c
  } catch {
    return ''
  }
}

export function guardarCodigoPendiente(codigo) {
  try {
    localStorage.setItem(CLAVE, limpio(codigo))
  } catch {
    /* modo privado: la familia escribe el código a mano, como antes */
  }
}

export function codigoPendiente() {
  try {
    const c = limpio(localStorage.getItem(CLAVE))
    return c.length === 8 ? c : ''
  } catch {
    return ''
  }
}

export function limpiarCodigoPendiente() {
  try {
    localStorage.removeItem(CLAVE)
  } catch {
    /* nada que limpiar */
  }
}
