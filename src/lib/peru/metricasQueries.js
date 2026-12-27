import { supabase } from '../supabase.js'
import { EVENTO_PAGO, EVENTO_SESION, calcularMetas } from './metricas.js'

/** Lee los eventos de Perú (sólo el administrador puede leer eventos_uso). */
export async function fetchMetasPeru() {
  const { data, error } = await supabase
    .from('eventos_uso')
    .select('evento, user_id, created_at')
    .in('evento', [EVENTO_SESION, EVENTO_PAGO])
    .order('created_at', { ascending: true })
    .limit(20000)
  if (error) throw error
  return calcularMetas(data ?? [])
}
