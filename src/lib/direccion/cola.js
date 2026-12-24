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
const VERSION = 1

export const nombreBasePuerta = (ueId, userId) => `direccion-puerta-v1-${ueId}-${userId}`

function abrir(ueId, userId) {
  return openDB(nombreBasePuerta(ueId, userId), VERSION, {
    upgrade(db) {
      db.createObjectStore('padron', { keyPath: 'token' })
      const marcas = db.createObjectStore('marcas', { keyPath: 'id' })
      marcas.createIndex('subida', 'subida')
      db.createObjectStore('meta')
    },
  })
}

/** Reemplaza el padrón entero: una tarjeta dada de baja deja de abrir. */
export async function guardarPadron(ueId, userId, filas) {
  const db = await abrir(ueId, userId)
  const tx = db.transaction(['padron', 'meta'], 'readwrite')
  await tx.objectStore('padron').clear()
  for (const f of filas) await tx.objectStore('padron').put(f)
  await tx.objectStore('meta').put(new Date().toISOString(), 'padron_bajado')
  await tx.done
  db.close()
}

export async function buscarEnPadron(ueId, userId, token) {
  const db = await abrir(ueId, userId)
  const fila = await db.get('padron', token)
  db.close()
  return fila ?? null
}

export async function padronCompleto(ueId, userId) {
  const db = await abrir(ueId, userId)
  const filas = await db.getAll('padron')
  const bajado = await db.get('meta', 'padron_bajado')
  db.close()
  return { filas, bajado: bajado ?? null }
}

export async function encolarMarca(ueId, userId, marca) {
  const db = await abrir(ueId, userId)
  await db.put('marcas', { ...marca, subida: 0 })
  db.close()
}

/** Las marcas de hoy de este celular (subidas o no), para ignorar repetidas. */
export async function marcasLocales(ueId, userId) {
  const db = await abrir(ueId, userId)
  const todas = await db.getAll('marcas')
  db.close()
  return todas
}

export async function cuantasPorSubir(ueId, userId) {
  const db = await abrir(ueId, userId)
  const n = await db.countFromIndex('marcas', 'subida', 0)
  db.close()
  return n
}

/**
 * Sube lo pendiente con `enviar(lote)` (que debe ser idempotente por id) y
 * marca como subido sólo lo que el servidor aceptó. Si falla, queda para la
 * próxima: la puerta sigue marcando igual. Las subidas de más de 2 días se
 * borran del celular: ya están en la base y no hacen falta para nada aquí.
 */
export async function subirPendientes(ueId, userId, enviar, ahora = new Date()) {
  const db = await abrir(ueId, userId)
  const pendientes = await db.getAllFromIndex('marcas', 'subida', 0)
  let subidas = 0
  for (let i = 0; i < pendientes.length; i += 50) {
    const lote = pendientes.slice(i, i + 50)
    try {
      await enviar(lote.map(({ subida: _s, ...m }) => m))
    } catch (e) {
      db.close()
      return { subidas, error: e?.message ?? 'No se pudo subir.' }
    }
    const tx = db.transaction('marcas', 'readwrite')
    for (const m of lote) await tx.store.put({ ...m, subida: 1 })
    await tx.done
    subidas += lote.length
  }
  const limite = ahora.getTime() - 2 * 24 * 60 * 60 * 1000
  const tx = db.transaction('marcas', 'readwrite')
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
