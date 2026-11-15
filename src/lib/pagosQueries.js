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

/**
 * Los paquetes a la venta, del más chico al más grande.
 *
 * Si la migración del catálogo todavía no está aplicada, devuelve el paquete
 * de siempre armado con el precio de `app_config`. El orden de despliegue del
 * proyecto es frontend primero y migración después: sin este respaldo, entre
 * una cosa y la otra la pantalla de recarga se quedaría sin nada que ofrecer.
 */
export async function fetchPaquetes(cfg) {
  await authReady
  const { data, error } = await supabase
    .from('cat_paquetes')
    .select('clave, nombre, descripcion, creditos, precio, destacado')
    .eq('activo', true)
    .order('orden')
  if (error || !data?.length) {
    const precio = cfg?.precioMes || (await fetchConfigPago()).precioMes
    return [
      {
        clave: null,
        nombre: 'Recarga',
        descripcion: '',
        creditos: 20,
        precio,
        destacado: true,
      },
    ]
  }
  return data.map((p) => ({ ...p, precio: Number(p.precio) }))
}

/**
 * Último comprobante del docente (para mostrar el estado de su solicitud).
 *
 * Pide primero las columnas del catálogo y reintenta sin ellas si la migración
 * todavía no está aplicada: el frontend se despliega antes que la migración, y
 * un `select` de una columna inexistente devuelve error y dejaría al maestro
 * sin ver el estado de lo que acaba de pagar.
 */
export async function fetchMiComprobante() {
  await authReady
  // El propio, siempre: a un admin la RLS le deja leer los de todos
  // (`admin_lee_comprobantes`) y veía el último de cualquier maestro (09-10-2026).
  const uid = (await supabase.auth.getSession()).data.session?.user?.id
  if (!uid) return null
  const consulta = (columnas) =>
    supabase
      .from('comprobantes_pago')
      .select(columnas)
      .eq('user_id', uid)
      .order('created_at', { ascending: false })
      .limit(1)
      .maybeSingle()

  let { data, error } = await consulta(
    'id, meses, monto, estado, motivo_rechazo, created_at, creditos, paquete_clave',
  )
  if (error) {
    ;({ data, error } = await consulta('id, meses, monto, estado, motivo_rechazo, created_at'))
  }
  if (error) throw error
  return data
}

/**
 * La última promo ilimitada APROBADA de la cuenta (su `paquete_clave`), para
 * saber cuántos hijos abre (promo de familia por estudiante, 15-11-2026).
 * null si no hay ninguna o si algo falla: quien llama decide el respaldo.
 */
export async function fetchMiPromoAprobada() {
  await authReady
  const uid = (await supabase.auth.getSession()).data.session?.user?.id
  if (!uid) return null
  const { data, error } = await supabase
    .from('comprobantes_pago')
    .select('paquete_clave, created_at')
    .eq('user_id', uid)
    .eq('estado', 'aprobado')
    .like('paquete_clave', 'ilimitado%')
    .order('created_at', { ascending: false })
    .limit(1)
    .maybeSingle()
  if (error) return null
  return data?.paquete_clave ?? null
}

/**
 * Sube la imagen del comprobante y crea la solicitud en estado 'pendiente'.
 *
 * `paqueteClave` viaja sólo como REFERENCIA de qué se compró: cuántos créditos
 * valen y cuánto cuestan los decide el trigger `fijar_importe_comprobante` con
 * el catálogo en la mano. El maestro inserta su propia fila (así es la RLS), y
 * desde que los créditos se acreditan al instante, un `creditos` que viniera
 * del cliente sería dinero regalado a quien supiera abrir la consola.
 */
export async function subirComprobante({ file, meses, monto, nota, paqueteClave }) {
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

  // `paquete_clave` sólo se manda cuando hay catálogo. Si la columna todavía no
  // existe (frontend desplegado antes que la migración), incluirla haría
  // fallar el INSERT entero y el maestro no podría recargar.
  const fila = {
    user_id: user.id,
    imagen_path: path,
    meses,
    monto: monto || null,
    nota: nota || '',
    estado: 'pendiente',
  }
  if (paqueteClave) fila.paquete_clave = paqueteClave

  const { error: insErr } = await supabase.from('comprobantes_pago').insert(fila)
  if (insErr) throw insErr
}
