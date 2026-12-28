import { supabase } from '../supabase.js'

/**
 * Pide permiso para descargar una sesión (migración 2026-12-28-peru-accesos.sql):
 * con pago vigente pasa; si no, gasta una de las 3 gratis. Sólo se llama con
 * COBRO_ACTIVO = true, así que hoy no toca la base.
 */
export async function usarSesionPeru() {
  const { data, error } = await supabase.rpc('peru_usar_sesion')
  if (error) throw error
  return data
}
