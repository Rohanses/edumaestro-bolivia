import { supabase, authReady } from './supabase.js'

/**
 * Lado del docente: lee la configuración pública (QR, precio, instrucciones),
 * sube el comprobante del pago QR y consulta el estado de sus solicitudes.
 * RLS: el docente sólo ve/inserta sus propios comprobantes (ver
 * supabase/admin-pagos-schema.sql).
 */

const BUCKET_PUBLICO = 'publico'
const BUCKET_COMPROBANTES = 'comprobantes'

/** Configuración de pago (clave→valor) como objeto plano. */
export async function fetchConfigPago() {
  await authReady
  const { data, error } = await supabase
    .from('app_config')
    .select('clave, valor')
    .in('clave', ['pro_precio_mes', 'pro_qr_path', 'pro_instrucciones'])
  if (error) throw error
  const cfg = Object.fromEntries((data ?? []).map((r) => [r.clave, r.valor]))
  return {
    precioMes: Number(cfg.pro_precio_mes) || 0,
    instrucciones: cfg.pro_instrucciones || '',
    qrUrl: cfg.pro_qr_path
      ? supabase.storage.from(BUCKET_PUBLICO).getPublicUrl(cfg.pro_qr_path).data.publicUrl
      : '',
  }
}

/** Último comprobante del docente (para mostrar el estado de su solicitud). */
export async function fetchMiComprobante() {
  await authReady
  const { data, error } = await supabase
    .from('comprobantes_pago')
    .select('id, meses, monto, estado, motivo_rechazo, created_at')
    .order('created_at', { ascending: false })
    .limit(1)
    .maybeSingle()
  if (error) throw error
  return data
}

/** Sube la imagen del comprobante y crea la solicitud en estado 'pendiente'. */
export async function subirComprobante({ file, meses, monto, nota }) {
  await authReady
  const {
    data: { user },
  } = await supabase.auth.getUser()
  if (!user) throw new Error('Sesión no válida')

  const ext = (file.name.split('.').pop() || 'jpg').toLowerCase()
  const path = `${user.id}/${Date.now()}.${ext}`

  const { error: upErr } = await supabase.storage
    .from(BUCKET_COMPROBANTES)
    .upload(path, file, { upsert: false, contentType: file.type || undefined })
  if (upErr) throw upErr

  const { error: insErr } = await supabase.from('comprobantes_pago').insert({
    user_id: user.id,
    imagen_path: path,
    meses,
    monto: monto || null,
    nota: nota || '',
    estado: 'pendiente',
  })
  if (insErr) throw insErr
}
