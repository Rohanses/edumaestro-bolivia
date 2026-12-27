// Sin importar supabase: así lo prueba vitest en Node 20 (ver CLAUDE.md).

/**
 * CHISPA (Crear, Hablar, Imaginar, Saber, Pensar, Aprender) es el espacio de
 * los niños y sus familias, con su propia dirección: chispa.pdcfaster.com.
 * Lo pidió el dueño el 16-12-2026 «para que no haya confusiones al ingreso»:
 * los papás entraban por la misma puerta que los maestros y se perdían.
 *
 * Es la MISMA app y el MISMO despliegue: la dirección decide qué se abre. Así
 * cada arreglo llega a los dos lados y no hay dos códigos que mantener. El
 * despliegue sube el mismo dist/ también a la carpeta del subdominio.
 */
export const URL_CHISPA = 'https://chispa.pdcfaster.com'
export const URL_MAESTROS = 'https://pdcfaster.com'

/**
 * Mientras sea `false`, pdcfaster.com sigue abriendo el Espacio familia como
 * siempre y chispa.pdcfaster.com funciona aparte. Se pone en `true` recién
 * cuando se comprobó que el subdominio responde con su candado (SSL): si no,
 * las familias quedarían mandadas a una dirección que no abre.
 *
 * Encendido el 17-12-2026 (dueño: «sí» a mandar a las familias a CHISPA),
 * con chispa.pdcfaster.com ya respondiendo con SSL desde el 17-12.
 */
export const CHISPA_ACTIVA = true

const CLAVE_DEV = 'pdcfast_sitio'

/**
 * ¿Esta pestaña es CHISPA? Por la dirección. En la computadora del
 * programador (localhost) se prueba con `?sitio=chispa` y se vuelve con
 * `?sitio=maestros`; queda guardado mientras dure la pestaña.
 */
export function esChispa(loc = globalThis.location, sesion = globalThis.sessionStorage) {
  const host = String(loc?.hostname ?? '')
  if (host.startsWith('chispa.')) return true
  if (host !== 'localhost' && host !== '127.0.0.1') return false
  try {
    const pedido = new URLSearchParams(loc?.search ?? '').get('sitio')
    if (pedido === 'chispa') sesion?.setItem(CLAVE_DEV, 'chispa')
    else if (pedido === 'maestros') sesion?.removeItem(CLAVE_DEV)
    return sesion?.getItem(CLAVE_DEV) === 'chispa'
  } catch {
    return false
  }
}

/** Pantallas que son sólo del maestro: en CHISPA se mandan a pdcfaster.com. */
export const RUTAS_MAESTRO = [
  '/login',
  '/register',
  '/bienvenida',
  '/dashboard',
  '/nuevo-pdc',
  '/nuevo-pdc-modular',
  '/nuevo-pdc-multigrado',
  '/plan-semestral-cea',
  '/nuevo-pdc-especial',
  '/historial',
  '/cuaderno',
  '/biblioteca',
  '/packs',
  '/tutoriales',
  '/perfil',
  '/suscripcion',
  '/ayuda',
  '/admin',
  '/peru',
]

export const esRutaDeMaestro = (ruta) =>
  RUTAS_MAESTRO.some((r) => ruta === r || ruta.startsWith(`${r}/`))

// ── El paso de pdcfaster.com a CHISPA ─────────────────────────────────────────
//
// Cada dirección tiene su propio almacenamiento en el celular: lo guardado en
// pdcfaster.com NO se ve desde chispa.pdcfaster.com. Lo importante (avance,
// monedas, pases) está en la base, pero las medallas, el pasaporte, los mapas
// pintados, la mascota y la ronda a medias viven sólo en el celular. Sin esto,
// el niño abriría CHISPA y vería todo eso en cero.
//
// Por eso al cambiar de dirección se lleva lo del celular —y, a las cuentas de
// familia, la sesión, para que nadie vuelva a escribir su contraseña— en el
// `#` del enlace. Lo que va después del `#` no viaja al servidor: queda en el
// navegador, y CHISPA lo borra de la barra apenas lo lee.

/** Lo del celular que es del espacio de niños (ver las claves de juegosFamilia/). */
const DEL_ESPACIO_NINOS = /^(familia|aldea|talleres|kusi|patio|pdcfast_familia)/

// Un enlace muy largo puede no abrir en algunos celulares: por encima de esto
// se lleva sólo la sesión y el avance que más se nota.
const TOPE = 400_000

export function datosDelCelular(storage = globalThis.localStorage) {
  const datos = {}
  try {
    for (let i = 0; i < storage.length; i++) {
      const k = storage.key(i)
      if (k && DEL_ESPACIO_NINOS.test(k)) datos[k] = storage.getItem(k)
    }
  } catch {
    /* modo privado: no hay nada que llevar */
  }
  return datos
}

const aBase64 = (texto) => {
  const bytes = new TextEncoder().encode(texto)
  let bin = ''
  for (let i = 0; i < bytes.length; i += 0x8000) {
    bin += String.fromCharCode(...bytes.subarray(i, i + 0x8000))
  }
  return btoa(bin).replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, '')
}

const deBase64 = (b64) => {
  const bin = atob(b64.replace(/-/g, '+').replace(/_/g, '/'))
  return new TextDecoder().decode(Uint8Array.from(bin, (c) => c.charCodeAt(0)))
}

/** Arma lo que va después de `#traspaso=`. `sesion` es opcional. */
export function armarTraspaso({ sesion = null, datos = {} } = {}) {
  const s =
    sesion?.access_token && sesion?.refresh_token
      ? { a: sesion.access_token, r: sesion.refresh_token }
      : undefined
  let paquete = aBase64(JSON.stringify({ v: 1, s, l: datos }))
  if (paquete.length > TOPE) {
    const esencial = Object.fromEntries(
      Object.entries(datos).filter(([k]) =>
        /^familia-(medallas|pasaporte|pinta|mascota|juegos|monedas)/.test(k),
      ),
    )
    paquete = aBase64(JSON.stringify({ v: 1, s, l: esencial }))
  }
  return paquete
}

/** Lee el `#traspaso=` del enlace; `null` si no hay o vino roto. */
export function leerTraspaso(hash) {
  const m = /(?:^#|&)traspaso=([A-Za-z0-9_-]+)/.exec(String(hash ?? ''))
  if (!m) return null
  try {
    const p = JSON.parse(deBase64(m[1]))
    if (p?.v !== 1) return null
    return {
      sesion: p.s?.a && p.s?.r ? { access_token: p.s.a, refresh_token: p.s.r } : null,
      datos: p.l && typeof p.l === 'object' ? p.l : {},
    }
  } catch {
    return null
  }
}

/**
 * Guarda en CHISPA lo que trajo el enlace. NUNCA pisa lo que ya hay: si el
 * niño ya jugó en CHISPA, lo de CHISPA es más nuevo.
 */
export function guardarDatosTraidos(datos, storage = globalThis.localStorage) {
  let n = 0
  for (const [k, v] of Object.entries(datos ?? {})) {
    if (!DEL_ESPACIO_NINOS.test(k) || typeof v !== 'string') continue
    try {
      if (storage.getItem(k) === null) {
        storage.setItem(k, v)
        n++
      }
    } catch {
      /* celular lleno: se queda lo que entró */
    }
  }
  return n
}

/** La dirección de CHISPA para una ruta (con su `?codigo=`, `?juego=`…). */
export function enlaceChispa(ruta = '/', traspaso = '') {
  // En CHISPA la entrada es la portada: /familia/entrar sobra en la dirección.
  const destino = ruta.replace(/^\/familia\/entrar\/?(?=$|\?)/, '/')
  return `${URL_CHISPA}${destino}${traspaso ? `#traspaso=${traspaso}` : ''}`
}

/**
 * De qué dirección salen los enlaces para las familias (invitaciones con
 * código, «Refuerzo en casa»): CHISPA cuando ya está abierta, y si no, la
 * dirección de siempre.
 */
export function origenFamilias(loc = globalThis.location) {
  return CHISPA_ACTIVA ? URL_CHISPA : (loc?.origin ?? URL_MAESTROS)
}
