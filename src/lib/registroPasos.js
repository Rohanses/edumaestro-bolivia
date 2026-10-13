// Sin importar supabase: así lo prueba vitest en Node 20 (ver CLAUDE.md).

/**
 * El registro va en 3 pasos (pedido del 13-10-2026): cómo entrar, quién eres
 * y «listo». Los pasos 2 y 3 necesitan sesión, así que viven en /bienvenida.
 * Esta marca es el puente: Google vuelve a /dashboard y el código de correo
 * deja al maestro con sesión en /register, que lo manda al Inicio. Con la
 * marca puesta, cualquiera de los dos caminos termina en /bienvenida.
 */
const CLAVE = 'pdcfast_bienvenida'

export function marcarBienvenida() {
  try {
    localStorage.setItem(CLAVE, '1')
  } catch {
    /* modo privado: el maestro llega al Inicio, que también funciona */
  }
}

export function hayBienvenida() {
  try {
    return localStorage.getItem(CLAVE) === '1'
  } catch {
    return false
  }
}

export function limpiarBienvenida() {
  try {
    localStorage.removeItem(CLAVE)
  } catch {
    /* nada que limpiar */
  }
}

/**
 * Celular boliviano: 8 dígitos que empiezan con 6 o 7. Acepta lo que el
 * maestro copie de su WhatsApp («+591 712-34567», «591 71234567»…) y devuelve
 * los 8 dígitos, o '' si no es un celular. Se guarda así porque es lo que
 * `hrefWhatsAppSoporte` ya sabe convertir en enlace.
 */
export function celularBoliviano(texto) {
  let d = String(texto ?? '').replace(/\D/g, '')
  if (d.length === 11 && d.startsWith('591')) d = d.slice(3)
  return /^[67]\d{7}$/.test(d) ? d : ''
}

/** Dónde se arma el primer PDC según dónde enseña. */
export const NIVELES_BIENVENIDA = [
  { id: 'Inicial', etiqueta: 'Inicial', emoji: '🧸', ruta: '/nuevo-pdc' },
  { id: 'Primaria', etiqueta: 'Primaria', emoji: '📚', ruta: '/nuevo-pdc' },
  { id: 'Secundaria', etiqueta: 'Secundaria', emoji: '🎓', ruta: '/nuevo-pdc' },
  { id: 'Especial', etiqueta: 'Educación Especial', emoji: '🤝', ruta: '/nuevo-pdc-especial' },
  { id: 'CEA', etiqueta: 'CEA (adultos)', emoji: '🧑‍🏫', ruta: '/plan-semestral-cea' },
  { id: 'Multigrado', etiqueta: 'Multigrado', emoji: '🏫', ruta: '/nuevo-pdc-multigrado' },
]

/**
 * Dónde dijo que enseña, para que su primer PDC arranque en ese nivel. Va en
 * sessionStorage y no en el estado de la navegación porque la guía del primer
 * PDC lo lleva por el Inicio antes de llegar al editor.
 */
const CLAVE_NIVEL = 'pdcfast_nivel_inicial'

export function guardarNivelInicial(nivel) {
  try {
    if (nivel) sessionStorage.setItem(CLAVE_NIVEL, nivel)
  } catch {
    /* sin almacenamiento: arranca en Primaria, como siempre */
  }
}

export function leerNivelInicial() {
  try {
    return sessionStorage.getItem(CLAVE_NIVEL) || ''
  } catch {
    return ''
  }
}

export function olvidarNivelInicial() {
  try {
    sessionStorage.removeItem(CLAVE_NIVEL)
  } catch {
    /* nada que olvidar */
  }
}
