import { supabase, authReady } from './supabase.js'
import { CREDITOS_BIENVENIDA } from './planes.js'

/**
 * Programa de referidos. El código y los conteos viven en la DB
 * (ver supabase/migrations/2026-07-04-referidos.sql): la RPC devuelve
 * { codigo, registrados, premiados } del usuario autenticado.
 */
export async function fetchMisReferidos() {
  await authReady
  const { data, error } = await supabase.rpc('mis_referidos')
  if (error) throw error
  return data
}

export const enlaceReferido = (codigo) => `https://pdcfaster.com/register?ref=${codigo}`

export const mensajeReferido = (codigo) =>
  `Te recomiendo PDCFast Bolivia: arma tu PDC en minutos y lo descargas en Word. ` +
  `Regístrate con mi enlace y recibes ${CREDITOS_BIENVENIDA} créditos gratis: ${enlaceReferido(codigo)}`
