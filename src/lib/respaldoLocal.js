import { openDB, deleteDB } from 'idb'

/**
 * El respaldo del maestro en su propio equipo: su historial de PDC y quién es.
 *
 * POR QUÉ NO ESTÁ EN LA CACHÉ DEL SERVICE WORKER. Ahí sólo vive el catálogo
 * (`cat_*`), que es el mismo para todas y todos. Las respuestas AUTENTICADAS no
 * pueden guardarse ahí porque la caché HTTP no distingue cuentas: en la sala de
 * profesores el siguiente en entrar veía lo del anterior. Ver
 * `src/cacheOffline.test.js`, esa línea no se toca.
 *
 * Aquí el aislamiento está en el NOMBRE DE LA BASE —una por `userId`—, así que sin sesión no
 * hay nada que abrir, y `olvidarTodo()` la borra entera al cerrar sesión. Y a
 * diferencia de una caché, aquí entra sólo lo que esté escrito abajo: es una
 * lista de lo que SÍ se guarda, no de lo que no.
 *
 * LO QUE SE GUARDA NO ENTRA EN `profile`. El perfil del respaldo viaja aparte
 * (`perfilLocal` en useAuth) y sirve SÓLO para pintar quién es el maestro. Si
 * se mezclara con el del servidor, todo lo que decide por el perfil —el saldo,
 * el plan, el tour de bienvenida— empezaría a decidir con un perfil al que le
 * faltan campos, y `esIlimitado()` llegaría a prometer acceso ilimitado.
 *
 * PARA QUÉ SIRVE DE VERDAD: `descargarPDCGuardado()` arma el .docx entero en el
 * navegador y volver a descargar no cobra créditos. Con el historial guardado,
 * el maestro sin señal puede reimprimir el PDC que tiene que entregar.
 */

/**
 * Del perfil se guarda QUIÉN ES, nunca CUÁNTO TIENE.
 *
 * `creditos`, `plan` y `plan_vence` quedan FUERA a propósito: un saldo guardado
 * es un saldo que miente en cuanto el admin aprueba una recarga —ya pasó, y el
 * maestro creyó que su recarga no había llegado cuando sí— y encima no sirve de
 * nada sin señal, porque cobrar exige la base. Lo vigila `respaldoLocal.test.js`.
 */
export const CAMPOS_PERFIL_RESPALDO = [
  'id',
  'email',
  'nombre_completo',
  'avatar_url',
  'unidad_educativa',
  'distrito',
  'rol',
  // Sin señal, la cuenta de familia tiene que seguir yendo a su espacio y no
  // al Inicio del maestro (App.jsx, RutaProtegida). No es saldo ni plan.
  'tipo_cuenta',
]

export function nombreBase(userId) {
  return `pdc-respaldo-v1-${userId}`
}

/** Deja del perfil sólo los campos de la lista blanca, y marca de dónde viene. */
export function soloIdentidad(profile) {
  if (!profile) return null
  const identidad = {}
  for (const campo of CAMPOS_PERFIL_RESPALDO) {
    if (profile[campo] !== undefined) identidad[campo] = profile[campo]
  }
  return identidad
}

const bases = new Map()

function baseDe(userId) {
  if (!userId) throw new Error('Sin sesión no hay respaldo que abrir.')
  if (!bases.has(userId)) {
    bases.set(
      userId,
      openDB(nombreBase(userId), 1, {
        upgrade(db) {
          db.createObjectStore('pdcs', { keyPath: 'id' })
          db.createObjectStore('perfil')
        },
      }),
    )
  }
  return bases.get(userId)
}

/**
 * Guarda el historial recién traído del servidor.
 *
 * `reemplazar` sólo cuando se trajo la lista COMPLETA: así un PDC borrado desde
 * otro equipo no revive en éste. Con `limit` (el dashboard pide los últimos) se
 * actualiza sin barrer, o el resto del historial desaparecería del respaldo.
 */
export async function guardarPDCs(userId, pdcs, { reemplazar = false } = {}) {
  if (!userId || !Array.isArray(pdcs)) return
  const db = await baseDe(userId)
  const tx = db.transaction('pdcs', 'readwrite')
  if (reemplazar) await tx.store.clear()
  for (const pdc of pdcs) {
    if (pdc?.id) await tx.store.put({ ...pdc, _guardadoEn: new Date().toISOString() })
  }
  await tx.done
}

/** El historial guardado, del más nuevo al más viejo y marcado como local. */
export async function leerPDCs(userId) {
  if (!userId) return []
  const filas = await (await baseDe(userId)).getAll('pdcs')
  return filas
    .map((p) => ({ ...p, _local: true }))
    .sort((a, b) => String(b.created_at ?? '').localeCompare(String(a.created_at ?? '')))
}

export async function guardarPerfil(userId, profile) {
  const identidad = soloIdentidad(profile)
  if (!userId || !identidad) return
  const db = await baseDe(userId)
  await db.put('perfil', { ...identidad, _guardadoEn: new Date().toISOString() }, 'yo')
}

/**
 * El perfil guardado, marcado con `_local` para que nadie lo confunda con el
 * del servidor. Aquí NO hay saldo ni plan: no se decide nada con esto, sólo se
 * pinta el nombre y la foto de quien está usando la app.
 */
export async function leerPerfil(userId) {
  if (!userId) return null
  const identidad = await (await baseDe(userId)).get('perfil', 'yo')
  return identidad ? { ...identidad, _local: true } : null
}

/**
 * Borra el respaldo de esta cuenta. Se llama al cerrar sesión: en el equipo
 * compartido del colegio, lo que queda después de irse tiene que ser nada.
 */
export async function olvidarTodo(userId) {
  if (!userId) return
  const abierta = bases.get(userId)
  bases.delete(userId)
  try {
    if (abierta) (await abierta).close()
    await deleteDB(nombreBase(userId))
  } catch {
    // Si el navegador no deja borrarla ahora (otra pestaña la tiene abierta),
    // no es motivo para dejar al maestro sin cerrar sesión.
  }
}
