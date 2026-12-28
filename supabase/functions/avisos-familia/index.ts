// Avisos al celular de las familias (propuesta 2 de nuevas tecnologías,
// 28-12-2026). La llama cada hora la tarea programada de la migración
// 2026-12-28-avisos-familia.sql: a cada suscripción cuya hora coincide con la
// hora de Bolivia, y cuya familia todavía no jugó hoy, le manda
// «¿10 minutos de juego con Ana hoy?».
//
// Las claves VAPID (con las que el celular sabe que el aviso viene de
// nosotros) se crean solas la primera vez y viven en push_claves, que sólo
// lee el service role: nadie tiene que copiar ni pegar una clave secreta.
//
// Desplegar con verify_jwt = false: la protege `x-aviso-secreto`, que la tarea
// programada lee de la misma tabla.
import { createClient } from 'npm:@supabase/supabase-js@2'
import webpush from 'npm:web-push@3.6.7'
import { fechaBolivia, horaBolivia, mensajeRecordatorio, tocaAvisar } from './reglas.js'

const db = createClient(Deno.env.get('SUPABASE_URL')!, Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!, {
  auth: { persistSession: false },
})

async function claves() {
  const { data, error } = await db.from('push_claves').select('*').eq('id', 1).single()
  if (error) throw error
  if (data.publica && data.privada) return data
  const k = webpush.generateVAPIDKeys()
  const { data: nuevas, error: e2 } = await db
    .from('push_claves')
    .update({ publica: k.publicKey, privada: k.privateKey })
    .eq('id', 1)
    .is('publica', null)
    .select()
    .single()
  if (e2) throw e2
  return nuevas
}

Deno.serve(async (req) => {
  try {
    const k = await claves()
    if (req.headers.get('x-aviso-secreto') !== k.secreto) {
      return new Response('no', { status: 401 })
    }
    webpush.setVapidDetails('https://chispa.pdcfaster.com', k.publica, k.privada)

    const ahora = new Date()
    const hora = horaBolivia(ahora)
    const hoy = fechaBolivia(ahora)
    const { data: subs, error } = await db
      .from('push_suscripciones')
      .select('*')
      .eq('activa', true)
      .eq('hora', hora)
    if (error) throw error

    let enviados = 0
    for (const sub of subs ?? []) {
      // ¿Jugó alguien de la familia hoy? (hora de Bolivia, desde las 00:00 = 04:00 UTC)
      const { count } = await db
        .from('familia_juego_progreso')
        .select('hijo_id', { count: 'exact', head: true })
        .eq('padre_id', sub.usuario_id)
        .gte('actualizado', `${hoy}T04:00:00Z`)
      if (!tocaAvisar(sub, { hora, hoy, jugoHoy: (count ?? 0) > 0 })) continue

      const { data: hijos } = await db
        .from('familia_hijos')
        .select('apodo')
        .eq('padre_id', sub.usuario_id)
      try {
        await webpush.sendNotification(
          { endpoint: sub.endpoint, keys: { p256dh: sub.p256dh, auth: sub.auth } },
          JSON.stringify(mensajeRecordatorio((hijos ?? []).map((h) => h.apodo))),
          { TTL: 60 * 60 * 3, urgency: 'normal' },
        )
        enviados++
        await db.from('push_suscripciones').update({ ultimo_envio: hoy }).eq('id', sub.id)
      } catch (e) {
        // 404/410: el celular borró la app o quitó el permiso. Se borra.
        const code = (e as { statusCode?: number }).statusCode
        if (code === 404 || code === 410) await db.from('push_suscripciones').delete().eq('id', sub.id)
        else console.error('aviso', sub.id, code, String(e))
      }
    }
    return Response.json({ hora, revisadas: subs?.length ?? 0, enviados })
  } catch (e) {
    console.error(e)
    return new Response(String(e), { status: 500 })
  }
})
