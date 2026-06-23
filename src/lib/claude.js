import { supabase } from './supabase.js'

/**
 * Llama a la Edge Function /functions/v1/generar-pdc con el JWT del usuario.
 * Devuelve la Response cruda (text/event-stream) para que useStream la consuma.
 * Lanza un Error con .code = 'limite_free' cuando se alcanza el límite del plan gratuito (429).
 */
export async function generarPDC(f) {
  const {
    data: { session },
  } = await supabase.auth.getSession()

  if (!session) {
    const err = new Error('Sesión expirada. Vuelve a iniciar sesión.')
    err.code = 'no_session'
    throw err
  }

  const url = `${import.meta.env.VITE_SUPABASE_URL}/functions/v1/generar-pdc`
  const res = await fetch(url, {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
      Authorization: `Bearer ${session.access_token}`,
    },
    body: JSON.stringify({ f }),
  })

  if (!res.ok) {
    let payload = null
    try {
      payload = await res.json()
    } catch {
      /* cuerpo no JSON */
    }
    const err = new Error(payload?.error || `Error ${res.status} al generar el PDC`)
    err.code = payload?.error
    err.status = res.status
    throw err
  }

  return res
}
