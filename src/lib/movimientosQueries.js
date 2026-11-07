import { supabase, authReady } from './supabase.js'

/**
 * Los movimientos de créditos del propio maestro, para el Inicio.
 *
 * El libro (`creditos_movimientos`) ya guarda cada recarga y cada cobro por PDC
 * desde 2026-08-28 (ver la migración «consumos-en-el-libro»), y la política de
 * RLS deja que cada maestro lea solo sus filas. Hasta ahora sólo lo miraba el
 * admin: el maestro veía bajar su saldo sin saber en qué.
 */
export async function fetchMisMovimientos(limite = 4) {
  await authReady
  const { data, error } = await supabase
    .from('creditos_movimientos')
    .select('id, cantidad, tipo, motivo, created_at')
    .order('created_at', { ascending: false })
    .limit(limite)
  if (error) throw error
  return data ?? []
}
