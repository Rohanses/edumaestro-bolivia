import { supabase } from './supabase.js'

/**
 * Analytics de embudo, primera parte: eventos mínimos en nuestra propia DB
 * (tabla eventos_uso). Sin cookies ni terceros. Mejor esfuerzo: si falla,
 * no molesta al usuario ni rompe el flujo.
 *
 * Eventos del embudo: landing_vista → registro → pdc_paso2 → pdc_guardado →
 * docx_descargado (+ recarga_enviada). Se leen en /admin → Métricas.
 */
export function track(evento, detalles = {}) {
  try {
    supabase.auth
      .getSession()
      .then(({ data: { session } }) =>
        supabase.from('eventos_uso').insert({
          evento,
          detalles,
          user_id: session?.user?.id ?? null,
        }),
      )
      .then(() => {}, () => {})
  } catch {
    /* nunca romper la app por analytics */
  }
}
