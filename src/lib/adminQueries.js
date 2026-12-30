import { supabase, authReady } from './supabase.js'

/**
 * Queries del panel super-admin. Todas dependen de RLS por rol: si el usuario
 * no es admin, Supabase devuelve vacío (lecturas) o error (escrituras/RPC).
 * Ver supabase/admin-schema.sql.
 */

/**
 * Usuarios de un SEGMENTO, con lo que cada uno HIZO (PDC, último uso,
 * descargas, créditos comprados y gastados).
 *
 * Va por RPC y no por `select` porque la actividad se agrega en la base: traer
 * 630 usuarios con sus PDC y sus eventos para agrupar en el navegador mueve
 * diez veces más datos por la red que devolver el agregado hecho.
 */
export async function fetchUsuariosPanel(segmento = 'todos', filtro = '') {
  await authReady
  const { data, error } = await supabase.rpc('admin_usuarios_panel', {
    p_segmento: segmento,
    p_filtro: filtro ?? '',
    p_limite: 200,
  })
  // Antes de la migración la RPC no existe: el panel cae a la lista de siempre.
  if (error) return null
  return data ?? []
}

/** Cuánta gente hay en cada segmento (los números de los chips). */
export async function fetchConteoSegmentos() {
  await authReady
  const { data, error } = await supabase.rpc('admin_conteo_segmentos')
  if (error) return {}
  return data ?? {}
}

/** Tablero: embudo, series de 30 días, reparto por nivel y dinero. */
export async function fetchTablero() {
  await authReady
  const { data, error } = await supabase.rpc('admin_tablero')
  if (error) return null
  return data
}

/**
 * El panel del Espacio familia (migración 2026-11-15-admin-familias-resumen):
 * prueba / pase / promo / vencidos, uso con juegos y Bs de familias. Devuelve
 * null mientras la función no exista en la base: el panel muestra lo de antes.
 */
export async function fetchFamiliasResumen() {
  await authReady
  const { data, error } = await supabase.rpc('admin_familias_resumen')
  if (error) return null
  return data
}

/** Tablero de ventas: mes contra mes, embudo del pago, cohortes y a quién escribir. */
export async function fetchVentas() {
  await authReady
  const { data, error } = await supabase.rpc('admin_ventas')
  if (error) return null
  return data
}

/** Métricas del negocio en una sola llamada (RPC gateada por is_admin). */
export async function fetchMetricas() {
  await authReady
  const { data, error } = await supabase.rpc('admin_metricas')
  if (error) throw error
  return data
}

/** Embudo de eventos (7/30 días). Devuelve null si la migración no está. */
export async function fetchEventosResumen() {
  await authReady
  const { data, error } = await supabase.rpc('admin_eventos_resumen')
  if (error) return null
  return data
}

// ── Moderación de secuencias de la comunidad ──────────────────────────
export const ESTADOS_COMUNIDAD = [
  'en_evaluacion',
  'recomendada',
  'archivada',
  'oculta_por_reportes',
]

/** Secuencias reportadas por docentes, las más reportadas primero. */
export async function fetchSecuenciasReportadas() {
  await authReady
  const { data, error } = await supabase
    .from('cat_secuencias_didacticas')
    .select(
      'id, titulo, descripcion_corta, origen, estado_comunidad, total_reportes, total_votos, estrellas_promedio',
    )
    .gt('total_reportes', 0)
    .order('total_reportes', { ascending: false })
  if (error) throw error
  return data ?? []
}

export async function moderarSecuencia(id, estado_comunidad) {
  const { error } = await supabase
    .from('cat_secuencias_didacticas')
    .update({ estado_comunidad })
    .eq('id', id)
  if (error) throw error
}

// ── CRUD del banco de adaptaciones ────────────────────────────────────
export async function fetchAdaptacionesAdmin() {
  await authReady
  const { data, error } = await supabase
    .from('cat_adaptaciones')
    .select(
      'id, tipo_nee, subtipo, ambito, categoria, nivel, area, etiqueta, adaptacion, criterio, orden',
    )
    .order('tipo_nee', { ascending: true })
    .order('orden', { ascending: true })
  if (error) throw error
  return data ?? []
}

export async function crearAdaptacion(fila) {
  const { data, error } = await supabase.from('cat_adaptaciones').insert(fila).select().single()
  if (error) throw error
  return data
}

export async function actualizarAdaptacion(id, parcial) {
  const { error } = await supabase.from('cat_adaptaciones').update(parcial).eq('id', id)
  if (error) throw error
}

export async function eliminarAdaptacion(id) {
  const { error } = await supabase.from('cat_adaptaciones').delete().eq('id', id)
  if (error) throw error
}

// ── Gestión de usuarios (sólo admin, vía RLS is_admin) ────────────────
export const PLANES_USUARIO = ['free', 'pro', 'institucional']

/** Lista de usuarios; filtro opcional por nombre o email. */
export async function fetchUsuarios(filtro = '') {
  await authReady
  let q = supabase
    .from('users')
    .select(
      'id, nombre_completo, email, distrito, unidad_educativa, plan, plan_vence, rol, pdcs_mes, creditos, created_at',
    )
    .order('created_at', { ascending: false })
    .limit(500)
  const f = filtro.trim()
  if (f) q = q.or(`nombre_completo.ilike.%${f}%,email.ilike.%${f}%`)
  const { data, error } = await q
  if (error) throw error
  return data ?? []
}

/** Suma (o resta, con cantidad negativa) créditos a un usuario. RPC atómica
 *  gateada por is_admin(); devuelve el saldo resultante.
 *  El saldo nunca baja de 0: si se restan más créditos de los que hay, se
 *  aplica lo que alcanza y la bitácora guarda ese delta real, no el pedido. */
export async function sumarCreditosUsuario(id, cantidad, motivo = '') {
  const { data, error } = await supabase.rpc('admin_sumar_creditos', {
    p_user_id: id,
    p_cantidad: Number(cantidad),
    p_motivo: motivo,
  })
  if (error) throw error
  return data
}

// ── Bitácora de créditos ──────────────────────────────────────────────
// Ver supabase/migrations/2026-08-24-creditos-bitacora-y-reversion.sql.
// Sin este libro no había forma de deshacer nada: el saldo era un entero
// suelto sin historia.

/** Movimientos de créditos, opcionalmente los de un solo usuario. */
export async function fetchMovimientosCreditos({ userId = null, limite = 100 } = {}) {
  await authReady
  let q = supabase
    .from('creditos_movimientos')
    .select(
      'id, user_id, cantidad, saldo_resultante, tipo, motivo, comprobante_id, revertido_por, created_at, ' +
        'usuario:users!creditos_movimientos_user_id_fkey(nombre_completo, email)',
    )
    .order('created_at', { ascending: false })
    .limit(limite)
  if (userId) q = q.eq('user_id', userId)
  const { data, error } = await q
  if (error) throw error
  return data ?? []
}

/** Deshace un movimiento: aplica el inverso y lo marca como revertido.
 *  Devuelve el saldo resultante del usuario. */
export async function revertirMovimiento(movimientoId, motivo = '') {
  const { data, error } = await supabase.rpc('admin_revertir_movimiento', {
    p_movimiento_id: movimientoId,
    p_motivo: motivo,
  })
  if (error) throw error
  return data
}

/** Deja una solicitud SIN EFECTO. Sirve para los dos casos del admin:
 *  · pendiente → ya se cobró y activó por fuera de la plataforma (no toca
 *    créditos, y el docente no ve un «rechazado» que sería falso);
 *  · aprobado  → deshacer la aprobación, devolviendo los créditos que dio. */
export async function anularComprobante(id, motivo = '') {
  const { error } = await supabase.rpc('admin_anular_comprobante', {
    p_comprobante_id: id,
    p_motivo: motivo,
  })
  if (error) throw error
}

/** Cambia plan y/o vencimiento de un usuario (gateado por RLS + trigger). */
export async function actualizarPlanUsuario(id, { plan, plan_vence }) {
  const { error } = await supabase
    .from('users')
    .update({ plan, plan_vence: plan_vence || null })
    .eq('id', id)
  if (error) throw error
}

// ── Comprobantes de pago (revisión admin) ─────────────────────────────
export async function fetchComprobantes(estado = 'pendiente') {
  await authReady
  const USUARIO =
    'usuario:users!comprobantes_pago_user_id_fkey(nombre_completo, email, plan, plan_vence)'
  const consulta = (columnas) => {
    let q = supabase
      .from('comprobantes_pago')
      .select(columnas)
      .order('created_at', { ascending: false })
      .limit(200)
    if (estado) q = q.eq('estado', estado)
    return q
  }
  // Con y sin las columnas del catálogo: el frontend se despliega antes que la
  // migración, y sin este respaldo el panel de pagos quedaría a oscuras justo
  // en esa ventana.
  let { data, error } = await consulta(
    `id, user_id, monto, meses, creditos, paquete_clave, imagen_path, nota, estado, motivo_rechazo, created_at, ${USUARIO}`,
  )
  if (error) {
    ;({ data, error } = await consulta(
      `id, user_id, monto, meses, imagen_path, nota, estado, motivo_rechazo, created_at, ${USUARIO}`,
    ))
  }
  if (error) throw error
  return conAnticipoYHermanos(data ?? [])
}

/**
 * A cada comprobante le suma lo que ya se le ADELANTÓ y los otros comprobantes
 * del mismo maestro en las dos semanas de alrededor.
 *
 * Sin el anticipo, el panel anunciaba «se acreditarán 20» por un comprobante
 * cuyos 20 ya estaban en la cuenta: parecía que se daban dos veces. Sin los
 * hermanos, dos fotos del mismo pago (o un pago con el paquete cambiado) se
 * aprobaban por separado y se acreditaba dos veces de verdad.
 */
async function conAnticipoYHermanos(filas) {
  if (!filas.length) return filas
  const ids = filas.map((c) => c.id)
  const usuarios = [...new Set(filas.map((c) => c.user_id))]
  const [movs, otros] = await Promise.all([
    supabase
      .from('creditos_movimientos')
      .select('comprobante_id, cantidad, revertido_por')
      .eq('tipo', 'anticipo_comprobante')
      .in('comprobante_id', ids),
    supabase
      .from('comprobantes_pago')
      .select('id, user_id, estado, paquete_clave, monto, created_at')
      .in('user_id', usuarios)
      .neq('estado', 'rechazado')
      .neq('estado', 'anulado'),
  ])
  // Si alguna falla, el panel sigue funcionando sin estos avisos.
  const anticipo = {}
  for (const m of movs.data ?? []) {
    if (m.revertido_por) continue
    anticipo[m.comprobante_id] = (anticipo[m.comprobante_id] ?? 0) + m.cantidad
  }
  const CATORCE_DIAS = 14 * 86400000
  return filas.map((c) => ({
    ...c,
    anticipado: anticipo[c.id] ?? 0,
    hermanos: (otros.data ?? []).filter(
      (o) =>
        o.user_id === c.user_id &&
        o.id !== c.id &&
        Math.abs(new Date(o.created_at) - new Date(c.created_at)) < CATORCE_DIAS,
    ),
  }))
}

// ── Catálogo de paquetes ──────────────────────────────────────────────
/** Todos los paquetes, activos o no (la RLS deja ver los apagados al admin). */
export async function fetchPaquetesAdmin() {
  await authReady
  const { data, error } = await supabase
    .from('cat_paquetes')
    .select('clave, nombre, descripcion, creditos, precio, destacado, activo, orden')
    .order('orden')
  if (error) throw error
  return (data ?? []).map((p) => ({ ...p, precio: Number(p.precio) }))
}

/**
 * Guarda un paquete. Sólo el admin puede (policy `paquetes_admin`), y lo que
 * quede aquí es lo que la base cobrará: el precio del comprobante se calcula
 * desde esta tabla, no desde lo que mande el navegador del maestro.
 */
export async function guardarPaquete(p) {
  const { error } = await supabase.from('cat_paquetes').upsert(
    {
      clave: p.clave,
      nombre: p.nombre,
      descripcion: p.descripcion ?? '',
      creditos: Number(p.creditos),
      precio: Number(p.precio),
      destacado: !!p.destacado,
      activo: !!p.activo,
      orden: Number(p.orden ?? 0),
      actualizado_at: new Date().toISOString(),
    },
    { onConflict: 'clave' },
  )
  if (error) throw error
}

/** URL firmada (temporal) para ver la imagen privada del comprobante. */
export async function urlComprobante(path) {
  const { data, error } = await supabase.storage.from('comprobantes').createSignedUrl(path, 60 * 10)
  if (error) throw error
  return data.signedUrl
}

/**
 * Cuántos comprobantes esperan revisión: los de maestros y los del Pase
 * familia. Es lo que se ve en la pestaña «💳 Pagos (N)» y en el Tablero.
 * Si la tabla de familias todavía no existe, cuenta 0 y no rompe el panel.
 */
export async function contarPagosPendientes() {
  await authReady
  const contar = async (tabla) => {
    const { count, error } = await supabase
      .from(tabla)
      .select('id', { count: 'exact', head: true })
      .eq('estado', 'pendiente')
    return error ? 0 : (count ?? 0)
  }
  const [maestros, familias] = await Promise.all([
    contar('comprobantes_pago'),
    contar('familia_pagos'),
  ])
  return { maestros, familias, total: maestros + familias }
}

/**
 * Venta directa: el paquete que el admin cobra en persona o por WhatsApp y
 * acredita a mano. Es una VENTA, no una cortesía, y por eso se asienta con su
 * propio tipo: `recarga_manual` mezclaba los regalos con lo vendido fuera de la
 * plataforma y no había forma de cuadrar cuánto entró por cada vía.
 */
export async function venderPaquetes(userId, paquetes, nota, paqueteClave) {
  const args = {
    p_user_id: userId,
    p_paquetes: Number(paquetes),
    p_nota: nota ?? '',
  }
  // La clave sólo viaja si hay catálogo: contra la base anterior a la migración
  // ese parámetro no existe y la RPC entera fallaría.
  if (paqueteClave) args.p_paquete_clave = paqueteClave
  const { data, error } = await supabase.rpc('admin_vender_paquetes', args)
  if (error) throw error
  return data
}

/**
 * Aprueba el comprobante. `paqueteClave` es el paquete que el maestro PAGÓ, si
 * no coincide con el que eligió; la base corrige créditos y monto y descuenta lo
 * adelantado de más. Devuelve { total, anticipado, acreditado } (o null con la
 * base anterior a 2026-10-07, que no devolvía nada).
 */
export async function aprobarComprobante(id, paqueteClave = null) {
  const args = { p_comprobante_id: id }
  // Sólo viaja si cambia: así la llamada de siempre vale también contra la base
  // anterior a la migración (el frontend se despliega primero).
  if (paqueteClave) args.p_paquete_clave = paqueteClave
  const { data, error } = await supabase.rpc('admin_aprobar_comprobante', args)
  if (error) throw error
  return data ?? null
}

/**
 * Rechaza el comprobante y RETIRA el anticipo. Antes era un UPDATE directo y el
 * anticipo se quedaba en la cuenta: un comprobante falso conservaba sus créditos.
 * Devuelve cuántos créditos se retiraron.
 */
export async function rechazarComprobante(id, motivo) {
  const { data, error } = await supabase.rpc('admin_rechazar_comprobante', {
    p_comprobante_id: id,
    p_motivo: motivo || '',
  })
  // La función llega con la migración del 2026-10-07; hasta entonces, lo de antes.
  if (error?.code === 'PGRST202') return rechazarComprobanteSinRpc(id, motivo)
  if (error) throw error
  return data ?? 0
}

async function rechazarComprobanteSinRpc(id, motivo) {
  const {
    data: { user },
  } = await supabase.auth.getUser()
  const { error } = await supabase
    .from('comprobantes_pago')
    .update({
      estado: 'rechazado',
      motivo_rechazo: motivo || '',
      revisado_por: user?.id ?? null,
      revisado_at: new Date().toISOString(),
    })
    .eq('id', id)
  if (error) throw error
  return 0
}

// ── Configuración de pago (QR, precio, instrucciones) ──────────────────
export async function fetchConfigAdmin() {
  await authReady
  const { data, error } = await supabase.from('app_config').select('clave, valor')
  if (error) throw error
  return Object.fromEntries((data ?? []).map((r) => [r.clave, r.valor]))
}

export async function guardarConfig(clave, valor) {
  const { error } = await supabase
    .from('app_config')
    .upsert({ clave, valor, actualizado_at: new Date().toISOString() }, { onConflict: 'clave' })
  if (error) throw error
}

/** Sube/reemplaza el QR de pago en el bucket público y guarda su ruta. */
export async function subirQR(file) {
  const ext = (file.name.split('.').pop() || 'png').toLowerCase()
  const path = `qr-pago.${ext}`
  const { error: upErr } = await supabase.storage
    .from('publico')
    .upload(path, file, { upsert: true, contentType: file.type || undefined })
  if (upErr) throw upErr
  await guardarConfig('pro_qr_path', path)
  return path
}

/** Lee una consulta por tandas de 1000 filas, el tope que devuelve Supabase. */
async function todasLasFilas(armar) {
  const filas = []
  for (let desde = 0; ; desde += 1000) {
    const { data, error } = await armar().range(desde, desde + 999)
    if (error) throw error
    filas.push(...(data ?? []))
    if (!data || data.length < 1000) return filas
  }
}

/**
 * Lo crudo de la pestaña «Compras y descargas»: compras aprobadas por QR,
 * ventas directas del panel, los paquetes (para poner precio a las directas),
 * las descargas de los últimos `dias` y los datos de quienes compraron.
 * Todo con lecturas que el admin ya tiene por RLS: no hace falta migración.
 */
export async function fetchComprasYDescargas(eventosDescarga, dias = 30) {
  await authReady
  const desde = new Date(Date.now() - dias * 86400000).toISOString()
  const [comprobantes, directas, paquetes, eventos] = await Promise.all([
    todasLasFilas(() =>
      supabase
        .from('comprobantes_pago')
        .select('id, user_id, monto, paquete_clave, created_at')
        .eq('estado', 'aprobado')
        .order('created_at'),
    ),
    todasLasFilas(() =>
      supabase
        .from('creditos_movimientos')
        .select('id, user_id, cantidad, motivo, created_at')
        .eq('tipo', 'venta_directa')
        .order('created_at'),
    ),
    supabase
      .from('cat_paquetes')
      .select('clave, nombre, creditos, precio')
      .then(({ data, error }) => {
        if (error) throw error
        return data ?? []
      }),
    todasLasFilas(() =>
      supabase
        .from('eventos_uso')
        .select('evento, user_id')
        .in('evento', eventosDescarga)
        .gte('created_at', desde)
        .order('id'),
    ),
  ])

  const ids = [...new Set([...comprobantes, ...directas].map((c) => c.user_id))]
  const [personas, pdcsRecientes] = ids.length
    ? await Promise.all([
        todasLasFilas(() =>
          supabase
            .from('users')
            .select('id, nombre_completo, email, telefono, creditos')
            .in('id', ids)
            .order('id'),
        ),
        todasLasFilas(() =>
          supabase
            .from('pdcs')
            .select('user_id')
            .in('user_id', ids)
            .gte('created_at', desde)
            .order('id'),
        ),
      ])
    : [[], []]

  return { comprobantes, directas, paquetes, eventos, personas, pdcsRecientes }
}

/** Pagos del Pase familia por estado (ver 2026-10-31-pase-familia.sql). */
export async function fetchPagosFamilia(estado = 'pendiente') {
  await authReady
  const { data, error } = await supabase.rpc('admin_pagos_familia', { p_estado: estado })
  if (error) throw error
  return data ?? []
}

/** Confirma (true) o rechaza (false) un pago de pase; rechazar quita los días. */
export async function revisarPagoFamilia(id, aprobar) {
  const { error } = await supabase.rpc('admin_revisar_pago_familia', {
    p_pago: id,
    p_aprobar: aprobar,
  })
  if (error) throw error
}

/**
 * /admin → Recuperar: maestros que dejaron la app, cada uno con su motivo
 * (migración 2026-12-29-recuperar-maestros.sql). `faltaMigracion` deja que la
 * pestaña lo diga en vez de mostrar una lista vacía engañosa.
 */
export async function fetchRecuperarMaestros(incluirContactados = false) {
  await authReady
  const { data, error } = await supabase.rpc('admin_recuperar_maestros', {
    p_incluir_contactados: incluirContactados,
  })
  if (error) {
    const falta = error.code === 'PGRST202' || error.code === '42883' || error.code === '42P01'
    return { filas: [], faltaMigracion: falta, error: falta ? null : error.message }
  }
  return { filas: data ?? [], faltaMigracion: false, error: null }
}

/** «Ya le escribí» o, con `deshacer`, quita la última marca. */
export async function marcarContactado(userId, motivo, deshacer = false) {
  await authReady
  const { error } = await supabase.rpc('admin_marcar_contactado', {
    p_user: userId,
    p_motivo: motivo ?? '',
    p_deshacer: deshacer,
  })
  if (error) throw new Error(error.message)
}
