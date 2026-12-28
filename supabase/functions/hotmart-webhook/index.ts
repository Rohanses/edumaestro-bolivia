// Webhook de Hotmart para la prueba de Perú (pieza 6, 28-12-2026).
//
// NO ESTÁ DESPLEGADO. Para activarlo (con el «sí» del dueño):
//   1. Aplicar supabase/migrations/2026-12-28-peru-accesos.sql.
//   2. supabase secrets set HOTMART_HOTTOK=<token del panel de Hotmart>
//      HOTMART_PRODUCTOS="<id mensual>:mensual,<id anual>:anual"
//   3. supabase functions deploy hotmart-webhook --no-verify-jwt
//      (Hotmart no manda JWT de Supabase: la seguridad es el hottok.)
//   4. En Hotmart → Herramientas → Webhook: URL de la función, versión 2.0.0,
//      eventos de compra y de suscripción. Mandar un envío de prueba.
//
// Siempre responde 200 a lo que no entiende: Hotmart DESACTIVA el webhook si la
// URL devuelve errores, y entonces ningún pago se activaría.
import { createClient } from 'https://esm.sh/@supabase/supabase-js@2'
import {
  accionDeEvento,
  leerEvento,
  leerProductos,
  nuevoVencimiento,
  tokenValido,
} from './eventos.js'

const SB_URL = Deno.env.get('SUPABASE_URL')!
const SB_SVC_KEY = Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!
const HOTTOK = Deno.env.get('HOTMART_HOTTOK') ?? ''
const PRODUCTOS = leerProductos(Deno.env.get('HOTMART_PRODUCTOS'))

const ok = (detalle: string) => new Response(JSON.stringify({ ok: true, detalle }), { status: 200 })

Deno.serve(async (req) => {
  if (req.method !== 'POST') return new Response('Método no permitido', { status: 405 })
  if (!tokenValido(req.headers.get('x-hotmart-hottok'), HOTTOK)) {
    return new Response('No autorizado', { status: 401 })
  }
  let cuerpo: unknown
  try {
    cuerpo = await req.json()
  } catch {
    return ok('cuerpo ilegible')
  }
  const e = leerEvento(cuerpo)
  const accion = accionDeEvento(e.evento)
  const sb = createClient(SB_URL, SB_SVC_KEY)

  // Registro de todo lo que llega, y freno a los reenvíos (Hotmart reintenta hasta 5 veces).
  const { error: dup } = await sb.from('peru_eventos_hotmart').insert({
    transaccion: e.transaccion,
    evento: e.evento,
    email: e.email,
    producto_id: e.productoId,
    cuerpo,
  })
  if (dup?.code === '23505') return ok('repetido')
  if (accion === 'ignorar' || !e.email) return ok(`sin acción (${e.evento})`)

  const { data: actual } = await sb
    .from('peru_accesos')
    .select('vence')
    .eq('email', e.email)
    .maybeSingle()

  if (accion === 'activar') {
    const plan = (e.productoId && PRODUCTOS[e.productoId]) || null
    if (!plan) return ok(`producto sin plan: ${e.productoId}`)
    await sb.from('peru_accesos').upsert({
      email: e.email,
      plan,
      vence: nuevoVencimiento(actual?.vence ?? null, plan),
      estado: 'activo',
      ultima_transaccion: e.transaccion,
      actualizado: new Date().toISOString(),
    })
    // Meta 3 de la prueba (lib/peru/metricas.js): quién pagó.
    const { data: u } = await sb.from('users').select('id').ilike('email', e.email).maybeSingle()
    await sb.from('eventos_uso').insert({
      evento: 'peru_pago_aprobado',
      detalles: { plan },
      user_id: u?.id ?? null,
    })
    return ok('activado')
  }
  if (accion === 'quitar') {
    await sb
      .from('peru_accesos')
      .update({ estado: 'anulado', vence: new Date().toISOString(), actualizado: new Date().toISOString() })
      .eq('email', e.email)
    return ok('anulado')
  }
  if (accion === 'no_renovar') {
    await sb
      .from('peru_accesos')
      .update({ estado: 'cancelado', actualizado: new Date().toISOString() })
      .eq('email', e.email)
    return ok('no se renueva')
  }
  return ok('sin acción')
})
