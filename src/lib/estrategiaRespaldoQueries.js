import { supabase, authReady } from './supabase.js'

/**
 * La Estrategia en la cuenta del maestro (tabla `estrategia_respaldos`, ver
 * lib/estrategiaRespaldo.js). El frontend sale antes que la migración: sin la
 * tabla, leer devuelve [] y guardar no hace nada, y todo sigue en el equipo.
 */

const SIN_TABLA = /PGRST205|42P01|does not exist|Could not find/i
const sinTabla = (error) => SIN_TABLA.test(`${error?.code ?? ''} ${error?.message ?? ''}`)

async function uid() {
  await authReady
  const {
    data: { user },
  } = await supabase.auth.getUser()
  return user?.id ?? null
}

/** Las filas del maestro: [{ curso_id, datos, actualizado_en }]. */
export async function leerEstrategia() {
  if (!(await uid())) return []
  const { data, error } = await supabase
    .from('estrategia_respaldos')
    .select('curso_id, datos, actualizado_en')
  if (error) {
    if (sinTabla(error)) return []
    throw new Error('No se pudo leer la Estrategia guardada en tu cuenta.')
  }
  return data ?? []
}

/** Guarda (o reemplaza) lo de un curso. Devuelve false si la tabla aún no existe. */
export async function guardarEstrategia(cursoId, datos, meta = {}) {
  const id = await uid()
  if (!id) return false
  const { error } = await supabase
    .from('estrategia_respaldos')
    .upsert(
      { docente_id: id, curso_id: cursoId, datos, meta, actualizado_en: new Date().toISOString() },
      { onConflict: 'docente_id,curso_id' },
    )
  if (error) {
    if (sinTabla(error)) return false
    throw new Error('No se pudo guardar la Estrategia en tu cuenta.')
  }
  return true
}
