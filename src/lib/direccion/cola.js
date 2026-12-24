import { openDB, deleteDB } from 'idb'

/**
 * Lo que la puerta guarda en el celular: el padrón y las marcas por subir.
 *
 * POR QUÉ `idb` Y NO DEXIE. El diseño decía Dexie, pero la app ya usa `idb`
 * (respaldoLocal.js, fotosCuaderno.js) para lo mismo. Sumar Dexie serían
 * ~30 KB más por una segunda forma de hacer lo que ya hacemos. La decisión que
 * importaba —sincronización propia y gratis, sin PowerSync— se mantiene.
 *
 * UNA BASE POR UNIDAD EDUCATIVA Y USUARIO: el celular de la puerta puede ser
 * de la secretaria, que también entra con su cuenta de docente; nada de un
 * colegio se cruza con otro. `olvidarPuerta()` la borra al cerrar sesión.
 *
 * NO SE DUPLICA. Cada marca nace con su id (uuid) en el celular y la base lo
 * usa de clave: si la subida se corta y se repite, la segunda vez se ignora.
 */
// v2 (parte 3): la cola de recojos, con las mismas reglas que las marcas.
const VERSION = 2
const COLAS = ['marcas', 'recojos']

export const nombreBasePuerta = (ueId, userId) => `direccion-puerta-v1-${ueId}-${userId}`

function abrir(ueId, userId) {
  return openDB(nombreBasePuerta(ueId, userId), VERSION, {
    upgrade(db, anterior) {
      if (anterior < 1) {
        db.createObjectStore('padron', { keyPath: 'token' })
        db.createObjectStore('marcas', { keyPath: 'id' }).createIndex('subida', 'subida')
        db.createObjectStore('meta')
      }
      if (anterior < 2) {
        db.createObjectStore('recojos', { keyPath: 'id' }).createIndex('subida', 'subida')
        db.createObjectStore('padron_recojo', { keyPath: 'token' })
      }
    },
  })
}

/** Reemplaza el padrón entero: una tarjeta dada de baja deja de abrir. */
export async function guardarPadron(ueId, userId, filas, almacen = 'padron') {
  const db = await abrir(ueId, userId)
  const tx = db.transaction([almacen, 'meta'], 'readwrite')
  await tx.objectStore(almacen).clear()
  for (const f of filas) await tx.objectStore(almacen).put(f)
  await tx.objectStore('meta').put(new Date().toISOString(), `${almacen}_bajado`)
  await tx.done
  db.close()
}

export async function buscarEnPadron(ueId, userId, token, almacen = 'padron') {
  const db = await abrir(ueId, userId)
  const fila = await db.get(almacen, token)
  db.close()
  return fila ?? null
}

export async function padronCompleto(ueId, userId, almacen = 'padron') {
  const db = await abrir(ueId, userId)
  const filas = await db.getAll(almacen)
  const bajado = await db.get('meta', `${almacen}_bajado`)
  db.close()
  return { filas, bajado: bajado ?? null }
}

export async function encolarMarca(ueId, userId, marca, cola = 'marcas') {
  const db = await abrir(ueId, userId)
  await db.put(cola, { ...marca, subida: 0 })
  db.close()
}

/** Las marcas de hoy de este celular (subidas o no), para ignorar repetidas. */
export async function marcasLocales(ueId, userId, cola = 'marcas') {
  const db = await abrir(ueId, userId)
  const todas = await db.getAll(cola)
  db.close()
  return todas
}

export async function cuantasPorSubir(ueId, userId, cola = null) {
  const db = await abrir(ueId, userId)
  let n = 0
  for (const c of cola ? [cola] : COLAS) n += await db.countFromIndex(c, 'subida', 0)
  db.close()
  return n
}

/**
 * Sube lo pendiente con `enviar(lote)` (que debe ser idempotente por id) y
 * marca como subido sólo lo que el servidor aceptó. Si falla, queda para la
 * próxima: la puerta sigue marcando igual. Las subidas de más de 2 días se
 * borran del celular: ya están en la base y no hacen falta para nada aquí.
 */
export async function subirPendientes(ueId, userId, enviar, ahora = new Date(), cola = 'marcas') {
  const db = await abrir(ueId, userId)
  const pendientes = await db.getAllFromIndex(cola, 'subida', 0)
  let subidas = 0
  for (let i = 0; i < pendientes.length; i += 50) {
    const lote = pendientes.slice(i, i + 50)
    try {
      await enviar(lote.map(({ subida: _s, ...m }) => m))
    } catch (e) {
      db.close()
      return { subidas, error: e?.message ?? 'No se pudo subir.' }
    }
    const tx = db.transaction(cola, 'readwrite')
    for (const m of lote) await tx.store.put({ ...m, subida: 1 })
    await tx.done
    subidas += lote.length
  }
  const limite = ahora.getTime() - 2 * 24 * 60 * 60 * 1000
  const tx = db.transaction(cola, 'readwrite')
  for (const m of await tx.store.index('subida').getAll(1)) {
    if (new Date(m.hora_celular).getTime() < limite) await tx.store.delete(m.id)
  }
  await tx.done
  db.close()
  return { subidas }
}

/**
 * Al cerrar sesión en el celular de la puerta: no queda nada del colegio.
 * PERO NUNCA SE BORRA LO QUE NO SUBIÓ: serían llegadas de estudiantes que se
 * pierden para siempre. Si queda algo, se avisa y no se borra.
 */
export async function olvidarPuerta(ueId, userId) {
  const quedan = await cuantasPorSubir(ueId, userId)
  if (quedan > 0) return { borrado: false, quedan }
  await deleteDB(nombreBasePuerta(ueId, userId))
  return { borrado: true, quedan: 0 }
}
