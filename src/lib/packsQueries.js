import { supabase, authReady } from './supabase.js'
import { gastarCreditos } from './herramientasQueries.js'
import { COSTO_PACK, motivoPack } from './packsDidacticos.js'

/**
 * Los cobros por packs del propio maestro. Salen del libro de créditos
 * (`creditos_movimientos`, que el maestro puede leer con RLS): así no hace
 * falta una tabla nueva para saber qué packs ya pagó.
 */
export async function fetchComprasPacks() {
  await authReady
  const { data, error } = await supabase
    .from('creditos_movimientos')
    .select('motivo, cantidad')
    .like('motivo', 'Pack didáctico:%')
    .limit(200)
  if (error) throw error
  return data ?? []
}

/** Cobra el pack con la misma función atómica que el Cuaderno. */
export function comprarPack(pack) {
  return gastarCreditos(COSTO_PACK, motivoPack(pack))
}
