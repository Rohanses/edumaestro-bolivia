// Sin importar supabase: así lo prueba vitest en Node 20 (ver CLAUDE.md).

/**
 * Quien crea su cuenta desde el Espacio familia con Google vuelve de Google
 * sin datos propios: Google no deja pasar «esta cuenta es de familia». Esta
 * marca es el puente, como la de la bienvenida del maestro
 * (lib/registroPasos.js): al volver, /familia la ve y marca la cuenta.
 */
const CLAVE = 'pdcfast_familia'

export function marcarEntradaFamilia() {
  try {
    localStorage.setItem(CLAVE, '1')
  } catch {
    /* modo privado: la cuenta queda como de maestro, pero /familia funciona igual */
  }
}

export function hayEntradaFamilia() {
  try {
    return localStorage.getItem(CLAVE) === '1'
  } catch {
    return false
  }
}

export function limpiarEntradaFamilia() {
  try {
    localStorage.removeItem(CLAVE)
  } catch {
    /* nada que limpiar */
  }
}
