// CHISPA como app propia en el celular (dueño, 17-12-2026: «que sea instalable
// aparte con su propio ícono… y que cada actualización le llegue una
// notificación»). Sin importar supabase: así lo prueba vitest en Node 20.

/**
 * Lo nuevo de cada versión, lo más reciente PRIMERO. Cada vez que se publica
 * algo que la familia va a notar, se agrega aquí una entrada con un `id` nuevo
 * (la fecha, y una letra si hay dos el mismo día): eso es lo que hace aparecer
 * el aviso «¡CHISPA se actualizó!». Un arreglo invisible no necesita entrada.
 * Frases cortas, para leérselas a un niño.
 */
export const NOVEDADES_CHISPA = [
  {
    id: '2026-12-30',
    titulo: 'Nuevo: el Reto de vacaciones 🦉',
    puntos: [
      '20 días de 10 minutos, del lunes 4 al viernes 29 de enero.',
      'Repasa el curso que terminó y la última semana adelanta el siguiente.',
      'Con 15 días gana su diploma. Gratis para todas las familias.',
    ],
  },
  {
    id: '2026-12-17b',
    titulo: 'Ahora nos llamamos CHISPAS ✨',
    puntos: [
      'El mismo lugar, los mismos juegos y tus chispas de siempre.',
      'Pase de vacaciones: todos los juegos hasta el 31 de enero.',
    ],
  },
  {
    id: '2026-12-17',
    titulo: 'CHISPAS estrena look de videojuego',
    puntos: [
      'Pantallas nuevas con colores neón y letras de anime.',
      'CHISPAS ya se instala como app propia, con su propio ícono.',
      'Pon tu foto o elige una mascota en «¿Quién juega hoy?».',
      'Cuando haya algo nuevo, te avisamos aquí mismo.',
    ],
  },
]

const CLAVE_VISTAS = 'chispa-novedades-vistas'
const CLAVE_NO_INSTALAR = 'chispa-instalar-despues'
const SIETE_DIAS = 7 * 24 * 60 * 60 * 1000

const leer = (almacen, clave) => {
  try {
    return almacen?.getItem(clave) ?? null
  } catch {
    return null
  }
}
const guardar = (almacen, clave, valor) => {
  try {
    almacen?.setItem(clave, valor)
  } catch {
    // Modo privado o almacenamiento lleno: el aviso volverá a salir, nada más.
  }
}

/** ¿Esta familia ya usaba CHISPA (o el Espacio familia) en este celular? */
function yaJugabaAqui(almacen) {
  try {
    for (let i = 0; i < (almacen?.length ?? 0); i++) {
      const k = almacen.key(i) ?? ''
      if (k.startsWith('familia-') || k.startsWith('aldea-')) return true
    }
  } catch {
    return false
  }
  return false
}

/**
 * Qué novedad mostrar al abrir, o null. Quien llega por primera vez no recibe
 * «se actualizó» (para esa persona todo es nuevo): se anota como vista y listo.
 */
export function novedadPorMostrar(almacen = globalThis.localStorage, lista = NOVEDADES_CHISPA) {
  const ultima = lista[0]
  if (!ultima) return null
  const vista = leer(almacen, CLAVE_VISTAS)
  if (vista === ultima.id) return null
  if (vista === null && !yaJugabaAqui(almacen)) {
    guardar(almacen, CLAVE_VISTAS, ultima.id)
    return null
  }
  return ultima
}

export const marcarNovedadVista = (id, almacen = globalThis.localStorage) =>
  guardar(almacen, CLAVE_VISTAS, id)

/** ¿Ya corre como app instalada? Entonces no se ofrece instalar. */
export function estaInstalada(win = globalThis.window) {
  try {
    return Boolean(
      win?.matchMedia?.('(display-mode: standalone)')?.matches || win?.navigator?.standalone,
    )
  } catch {
    return false
  }
}

/** iPhone/iPad no tiene botón de instalar: se explica con «Compartir → Agregar a inicio». */
export function esIOS(nav = globalThis.navigator) {
  const ua = String(nav?.userAgent ?? '')
  return /iPhone|iPad|iPod/i.test(ua) || (/Macintosh/.test(ua) && (nav?.maxTouchPoints ?? 0) > 1)
}

export function instalarMasTarde(almacen = globalThis.localStorage, ahora = Date.now()) {
  guardar(almacen, CLAVE_NO_INSTALAR, String(ahora))
}

export function ofrecerInstalarAhora(almacen = globalThis.localStorage, ahora = Date.now()) {
  const cuando = Number(leer(almacen, CLAVE_NO_INSTALAR))
  return !cuando || ahora - cuando > SIETE_DIAS
}

// El navegador avisa que se puede instalar UNA vez y muy temprano, antes de que
// React pinte nada: por eso se escucha desde main.jsx y se guarda aquí.
let pedido = null
const oyentesInstalar = new Set()

export function escucharInstalacion(win = globalThis.window) {
  win?.addEventListener?.('beforeinstallprompt', (e) => {
    e.preventDefault() // sin esto Chrome muestra su propia barrita, antes de tiempo
    pedido = e
    oyentesInstalar.forEach((fn) => fn(true))
  })
  win?.addEventListener?.('appinstalled', () => {
    pedido = null
    oyentesInstalar.forEach((fn) => fn(false))
  })
}

export const sePuedeInstalar = () => Boolean(pedido)

export function alPoderInstalar(fn) {
  oyentesInstalar.add(fn)
  return () => oyentesInstalar.delete(fn)
}

/** Abre el cuadro del navegador. Devuelve true si la familia aceptó. */
export async function instalar() {
  if (!pedido) return false
  const p = pedido
  pedido = null
  p.prompt()
  const { outcome } = (await p.userChoice) ?? {}
  return outcome === 'accepted'
}
