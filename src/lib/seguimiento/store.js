import { openDB } from 'idb'
import { validarCalendario } from './planTrimestre.js'

const KINDS = ['student', 'attendance', 'evidence', 'goal', 'lesson', 'document', 'support']
const dbs = new Map()
function dbFor(userId) {
  if (!userId) throw new Error('Inicia sesión para abrir tu registro.')
  if (!dbs.has(userId))
    dbs.set(
      userId,
      openDB(`pdc-seguimiento-v1-${userId}`, 1, {
        upgrade(db) {
          db.createObjectStore('records', { keyPath: 'id' })
          db.createObjectStore('files')
        },
      }),
    )
  return dbs.get(userId)
}
export async function listar(userId, incluirRetirados = false) {
  return (await (await dbFor(userId)).getAll('records')).filter(
    (r) => incluirRetirados || !r.deleted,
  )
}
export async function importarLote(userId, students) {
  const db = await dbFor(userId),
    tx = db.transaction('records', 'readwrite')
  for (const student of students) {
    const id = crypto.randomUUID()
    await tx.store.add({
      id,
      owner_id: userId,
      kind: 'student',
      payload: { ...student, id, qrToken: crypto.randomUUID() },
      revision: 0,
      mutation_id: crypto.randomUUID(),
      dirty: true,
      deleted: false,
      updated_at: new Date().toISOString(),
    })
  }
  await tx.done
}
export async function guardarCalendario(userId, lessons) {
  const db = await dbFor(userId),
    tx = db.transaction('records', 'readwrite')
  const existing = (await tx.store.getAll())
    .filter((r) => r.kind === 'lesson' && !r.deleted)
    .map((r) => r.payload)
  validarCalendario(lessons, existing)
  for (const lesson of lessons) {
    const id = crypto.randomUUID()
    await tx.store.add({
      id,
      owner_id: userId,
      kind: 'lesson',
      payload: { ...lesson, id },
      revision: 0,
      mutation_id: crypto.randomUUID(),
      dirty: true,
      deleted: false,
      updated_at: new Date().toISOString(),
    })
  }
  await tx.done
}
export async function guardar(userId, kind, payload, id = crypto.randomUUID()) {
  if (!KINDS.includes(kind)) throw new Error('Tipo de registro no válido.')
  const db = await dbFor(userId)
  const tx = db.transaction('records', 'readwrite')
  const old = await tx.store.get(id)
  const row = {
    id,
    owner_id: userId,
    kind,
    payload: { ...payload, id },
    revision: old?.revision || 0,
    mutation_id: crypto.randomUUID(),
    dirty: true,
    deleted: false,
    updated_at: new Date().toISOString(),
  }
  await tx.store.put(row)
  await tx.done
  return row
}
export async function eliminar(userId, id) {
  const db = await dbFor(userId),
    tx = db.transaction('records', 'readwrite'),
    old = await tx.store.get(id)
  if (old)
    await tx.store.put({ ...old, deleted: true, dirty: true, mutation_id: crypto.randomUUID() })
  await tx.done
}
export async function cambiarPapelera(userId, ids, deleted) {
  const db = await dbFor(userId)
  const tx = db.transaction('records', 'readwrite')
  for (const id of new Set(ids)) {
    const row = await tx.store.get(id)
    if (row)
      await tx.store.put({
        ...row,
        deleted,
        dirty: true,
        mutation_id: crypto.randomUUID(),
        updated_at: new Date().toISOString(),
      })
  }
  await tx.done
}
export async function guardarArchivo(userId, id, file) {
  await (await dbFor(userId)).put('files', file, id)
}
export async function leerArchivo(userId, id, client) {
  const local = await (await dbFor(userId)).get('files', id)
  if (local) return local
  if (!client) return null
  const { data, error } = await client.storage
    .from('edu-documents')
    .download(`${userId}/${id}/original`)
  if (error) return null
  return data
}
const locks = new Map()
export async function sincronizar(userId, client) {
  if (locks.has(userId)) return locks.get(userId)
  const task = sync(userId, client).finally(() => locks.delete(userId))
  locks.set(userId, task)
  return task
}
async function sync(userId, client) {
  const {
    data: { user },
    error: authError,
  } = await client.auth.getUser()
  if (authError || user?.id !== userId)
    throw new Error('La sesión cambió. Vuelve a iniciar sesión antes de sincronizar.')
  const db = await dbFor(userId)
  let pendientes = (await db.getAll('records')).filter((r) => r.dirty)
  const conflictos = []
  for (const row of pendientes) {
    if (row.kind === 'document' && !row.deleted) {
      const file = await db.get('files', row.id)
      if (file && !(await db.get('files', `uploaded:${row.id}`))) {
        const { error } = await client.storage
          .from('edu-documents')
          .upload(`${userId}/${row.id}/original`, file, {
            upsert: true,
            contentType: file.type || 'application/octet-stream',
          })
        if (error)
          throw new Error(
            'No se pudo sincronizar el documento original. Sigue guardado en este equipo.',
          )
        await db.put('files', true, `uploaded:${row.id}`)
      }
    }
    const { data, error } = await client.rpc('edu_guardar_registro', {
      p_id: row.id,
      p_kind: row.kind,
      p_payload: row.payload,
      p_revision: row.revision,
      p_mutation: row.mutation_id,
      p_deleted: row.deleted,
    })
    if (error) {
      if (error.message?.includes('conflicto_version')) {
        conflictos.push(row.id)
        continue
      }
      throw new Error(
        error.code === 'PGRST202'
          ? 'La sincronización aún no está habilitada en el servidor. Tus cambios siguen guardados en este equipo.'
          : 'No se pudo sincronizar. Los cambios siguen pendientes en este equipo.',
      )
    }
    const saved = Array.isArray(data) ? data[0] : data
    if (saved?.id !== row.id || saved?.owner_id !== userId || !Number.isInteger(saved?.revision))
      throw new Error('Respuesta de sincronización incompleta. Los cambios siguen pendientes.')
    const tx = db.transaction('records', 'readwrite'),
      current = await tx.store.get(row.id)
    if (current?.mutation_id === row.mutation_id) await tx.store.put({ ...saved, dirty: false })
    else if (current) await tx.store.put({ ...current, revision: saved.revision })
    await tx.done
  }
  // Paginación explícita para no perder registros al superar el límite REST.
  for (let from = 0; ; from += 500) {
    const { data, error } = await client
      .from('edu_records')
      .select('*')
      .eq('owner_id', userId)
      .order('id')
      .range(from, from + 499)
    if (error)
      throw new Error('No se pudieron descargar los registros. Intenta sincronizar nuevamente.')
    const tx = db.transaction('records', 'readwrite')
    for (const row of data) {
      const local = await tx.store.get(row.id)
      if (!local?.dirty) await tx.store.put({ ...row, dirty: false })
    }
    await tx.done
    if (data.length < 500) break
  }
  pendientes = (await db.getAll('records')).filter((r) => r.dirty)
  return { pendientes: pendientes.length, conflictos }
}
export async function resolverConflicto(userId, id, client, conservarLocal) {
  const { data, error } = await client
    .from('edu_records')
    .select('*')
    .eq('id', id)
    .eq('owner_id', userId)
    .single()
  if (error) throw new Error('No se pudo consultar la versión del servidor.')
  const db = await dbFor(userId),
    local = await db.get('records', id)
  if (conservarLocal)
    await db.put('records', {
      ...local,
      revision: data.revision,
      mutation_id: crypto.randomUUID(),
      dirty: true,
    })
  else await db.put('records', { ...data, dirty: false })
}
export function porTipo(records, kind) {
  return records.filter((r) => r.kind === kind && !r.deleted).map((r) => r.payload)
}
