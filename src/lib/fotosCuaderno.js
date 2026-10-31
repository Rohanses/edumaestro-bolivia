import { openDB } from 'idb'

/**
 * Las fotos del cuaderno: la del permiso de una licencia y la del trabajo de
 * cada estudiante en una tarea (pedido del usuario, 29 y 30-10-2026).
 *
 * POR QUÉ EN EL EQUIPO Y NO EN LA CUENTA. Una foto por estudiante y por tarea
 * son unas 6.000 al año por maestro (~600 MB): con dos maestros se acaba el
 * espacio gratis de la base. El dueño propuso guardarlas en el celular de cada
 * uno, como hace cualquier aplicación. Una PWA no puede crear carpetas visibles
 * en el teléfono, así que viven aquí, en la base del navegador, y salen a
 * Descargas con «Guardar copia» (copiaDeFotos.js), ordenadas en carpetas.
 * Los PERMISOS además suben a la cuenta (permisosNube.js): son pocos y son el
 * respaldo ante la dirección.
 *
 * POR QUÉ NO SE BORRAN AL CERRAR SESIÓN, a diferencia de respaldoLocal.js. El
 * historial de PDC se vuelve a bajar del servidor; estas fotos NO están en
 * ningún otro lado. Borrarlas al salir sería perder el trabajo de un mes. La
 * base va con el id del maestro en el nombre, y se borra a mano desde
 * «Permisos (licencias)» (borrarTodasLasFotos).
 *
 * foto = { id, grupo, tipo: 'permiso' | 'trabajo', cursoId, clave, fecha,
 *          trabajoId?, blob, bytes, creada, subida?, rechazada? }
 */

/** El lado más largo de la foto ya achicada: se lee bien una letra de cuaderno. */
export const LADO_MAXIMO = 1280
export const CALIDAD_JPEG = 0.7

export const idFotoTrabajo = (cursoId, trabajoId, clave) => `trabajo:${cursoId}:${trabajoId}:${clave}`
export const idFotoPermiso = (cursoId, fecha, clave) => `permiso:${cursoId}:${fecha}:${clave}`
export const grupoTrabajo = (cursoId, trabajoId) => `trabajo:${cursoId}:${trabajoId}`
export const grupoPermisos = (cursoId) => `permiso:${cursoId}`

/** El tamaño al que se achica una foto, sin agrandar nunca la que ya es chica. */
export function medidasReducidas(ancho, alto, maximo = LADO_MAXIMO) {
  const lado = Math.max(ancho, alto)
  if (!lado || lado <= maximo) return { ancho, alto }
  const f = maximo / lado
  return { ancho: Math.round(ancho * f), alto: Math.round(alto * f) }
}

/** Lo más que pesa una foto que sube a la cuenta (el tope del bucket de permisos). */
export const BYTES_MAXIMOS = 409600

/**
 * Lee la foto. Chrome en Android no abre todas con createImageBitmap (las HEIC
 * de algunos Samsung); Safari sí las abre como <img>, así que se prueba también.
 */
async function leerImagen(archivo) {
  try {
    const imagen = await createImageBitmap(archivo, { imageOrientation: 'from-image' })
    return { imagen, ancho: imagen.width, alto: imagen.height, soltar: () => imagen.close?.() }
  } catch {
    const url = URL.createObjectURL(archivo)
    try {
      const imagen = new Image()
      imagen.src = url
      await imagen.decode()
      return { imagen, ancho: imagen.naturalWidth, alto: imagen.naturalHeight, soltar: () => URL.revokeObjectURL(url) }
    } catch (e) {
      URL.revokeObjectURL(url)
      throw e
    }
  }
}

/**
 * Achica la foto de la cámara (3-5 MB) a un JPEG de ~100 KB. Si queda sobre
 * BYTES_MAXIMOS (una hoja con mucho detalle), se achica otra vez más chica.
 * Si el navegador no puede leerla, se guarda tal cual: mejor pesada que
 * perdida (permisosNube.js la marca como rechazada en vez de intentar subirla).
 */
export async function achicarFoto(archivo) {
  try {
    const { imagen, ancho: a, alto: h, soltar } = await leerImagen(archivo)
    try {
      let blob = null
      for (const [maximo, calidad] of [
        [LADO_MAXIMO, CALIDAD_JPEG],
        [1024, 0.5],
      ]) {
        const { ancho, alto } = medidasReducidas(a, h, maximo)
        const lienzo = document.createElement('canvas')
        lienzo.width = ancho
        lienzo.height = alto
        lienzo.getContext('2d').drawImage(imagen, 0, 0, ancho, alto)
        blob = await new Promise((ok) => lienzo.toBlob(ok, 'image/jpeg', calidad))
        if (blob && blob.size <= BYTES_MAXIMOS) break
      }
      return blob ?? archivo
    } finally {
      soltar()
    }
  } catch {
    return archivo
  }
}

const bases = new Map()
export const nombreBaseFotos = (userId) => `pdcfaster-fotos-v1-${userId}`

function baseDe(userId) {
  if (!userId) throw new Error('Inicia sesión para guardar fotos.')
  if (!bases.has(userId)) {
    bases.set(
      userId,
      openDB(nombreBaseFotos(userId), 1, {
        upgrade(db) {
          const store = db.createObjectStore('fotos', { keyPath: 'id' })
          store.createIndex('grupo', 'grupo')
          store.createIndex('tipo', 'tipo')
        },
      }),
    )
  }
  return bases.get(userId)
}

/**
 * Pide al navegador que no borre estas fotos cuando le falte espacio. Chrome
 * lo concede solo a una app instalada o muy usada; si no, igual se guardan.
 */
export async function pedirQueNoSeBorren() {
  try {
    if (navigator.storage?.persisted && (await navigator.storage.persisted())) return true
    return (await navigator.storage?.persist?.()) ?? false
  } catch {
    return false
  }
}

/** Guarda (o reemplaza) una foto. Devuelve la foto guardada. */
export async function guardarFoto(userId, datos, archivo) {
  const blob = await achicarFoto(archivo)
  const foto = {
    ...datos,
    grupo:
      datos.tipo === 'trabajo'
        ? grupoTrabajo(datos.cursoId, datos.trabajoId)
        : grupoPermisos(datos.cursoId),
    blob,
    bytes: blob.size ?? 0,
    creada: new Date().toISOString(),
    // Sólo llega en true cuando la foto se trajo de la cuenta: ya está allá.
    subida: Boolean(datos.subida),
  }
  await (await baseDe(userId)).put('fotos', foto)
  pedirQueNoSeBorren()
  return foto
}

export async function marcarSubida(userId, id) {
  const db = await baseDe(userId)
  const foto = await db.get('fotos', id)
  if (foto) await db.put('fotos', { ...foto, subida: true })
}

/** La cuenta no acepta esta foto (formato o tamaño): no se reintenta, se toma de nuevo. */
export async function marcarRechazada(userId, id) {
  const db = await baseDe(userId)
  const foto = await db.get('fotos', id)
  if (foto) await db.put('fotos', { ...foto, rechazada: true })
}

export async function fotosDelGrupo(userId, grupo) {
  if (!userId) return []
  return (await baseDe(userId)).getAllFromIndex('fotos', 'grupo', grupo)
}

export async function fotosDelTipo(userId, tipo) {
  if (!userId) return []
  return (await baseDe(userId)).getAllFromIndex('fotos', 'tipo', tipo)
}

export async function todasLasFotos(userId) {
  if (!userId) return []
  return (await baseDe(userId)).getAll('fotos')
}

export async function borrarFoto(userId, id) {
  await (await baseDe(userId)).delete('fotos', id)
}

export async function borrarTodasLasFotos(userId) {
  await (await baseDe(userId)).clear('fotos')
}

/**
 * Cuántas fotos tiene cada trabajo: { [trabajoId]: n }. Para el panel de
 * porcentajes y el botón «Fotos (n)», sin cargar las imágenes.
 */
export async function contarFotosDeTrabajos(userId) {
  const cuenta = {}
  for (const f of await fotosDelTipo(userId, 'trabajo')) {
    cuenta[f.trabajoId] = (cuenta[f.trabajoId] ?? 0) + 1
  }
  return cuenta
}

/** Las licencias que tienen la foto de su permiso: { 'cursoId|fecha|clave': true }. */
export async function permisosConFoto(userId) {
  const salida = {}
  for (const f of await fotosDelTipo(userId, 'permiso')) {
    salida[`${f.cursoId}|${f.fecha}|${f.clave}`] = true
  }
  return salida
}

// ── La última copia ──────────────────────────────────────────────────────────

const claveCopia = (userId) => `pdcfaster-fotos-copia-${userId}`

export function ultimaCopia(userId) {
  try {
    return localStorage.getItem(claveCopia(userId))
  } catch {
    return null
  }
}

export function anotarCopia(userId, cuando = new Date()) {
  try {
    localStorage.setItem(claveCopia(userId), cuando.toISOString())
  } catch {
    // Sin almacenamiento solo se pierde el recordatorio, no la copia.
  }
}

/** Días desde la última copia; null si nunca se hizo. */
export function diasDesde(iso, ahora = new Date()) {
  if (!iso) return null
  const d = Math.floor((ahora - new Date(iso)) / 86400000)
  return Number.isFinite(d) ? Math.max(0, d) : null
}

/** Cada cuántos días se recuerda guardar la copia. */
export const DIAS_PARA_RECORDAR = 30

/** ¿Hay que recordar la copia? Solo si hay fotos que nunca salieron del equipo. */
export function hayQueRecordarCopia({ fotos = [], ultima, ahora = new Date() }) {
  if (!fotos.length) return false
  if (!ultima) return true
  const nuevas = fotos.some((f) => (f.creada ?? '') > ultima)
  return nuevas && diasDesde(ultima, ahora) >= DIAS_PARA_RECORDAR
}
