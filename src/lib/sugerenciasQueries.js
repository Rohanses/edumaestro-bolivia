import { supabase } from './supabase.js'

// Categorías del centro de ayuda. La clave se guarda en la columna `tipo`.
export const TIPOS_SUGERENCIA = {
  problema: 'Algo no funciona',
  contenido: 'Error en un contenido del catálogo',
  sugerencia: 'Sugerencia o idea nueva',
  otro: 'Otro comentario',
}

export const ESTADOS_REPORTE = {
  nuevo: { etiqueta: 'Recibido', variant: 'blue' },
  en_curso: { etiqueta: 'En revisión', variant: 'amber' },
  resuelto: { etiqueta: 'Resuelto', variant: 'green' },
  cerrado: { etiqueta: 'Cerrado', variant: 'gray' },
}

/**
 * Envía un reporte al centro de ayuda. Funciona con o sin sesión iniciada: si
 * hay usuario se guarda su id (la política RLS lo permite), y el correo o el
 * teléfono sirven para responder a quien no tiene cuenta.
 *
 * `contexto` y `telefono` sólo viajan si la base ya los admite: el frontend se
 * despliega antes que la migración, y un insert con columnas inexistentes
 * fallaría entero, dejando al maestro sin poder avisar de nada. Ese es
 * justamente el caso en el que más falta hace.
 */
export async function enviarSugerencia({ tipo, mensaje, email, telefono, contexto }) {
  const texto = (mensaje ?? '').trim()
  if (texto.length < 10) {
    throw new Error('Cuéntanos un poco más (al menos 10 caracteres).')
  }
  const {
    data: { user },
  } = await supabase.auth.getUser()

  const base = {
    user_id: user?.id ?? null,
    tipo: tipo in TIPOS_SUGERENCIA ? tipo : 'otro',
    mensaje: texto,
    email: (email ?? '').trim() || null,
  }

  let { data, error } = await supabase
    .from('sugerencias')
    .insert({ ...base, telefono: (telefono ?? '').trim() || null, contexto: contexto ?? null })
    .select('id')
    .maybeSingle()
  if (error) {
    ;({ data, error } = await supabase.from('sugerencias').insert(base).select('id').maybeSingle())
  }
  if (error) throw new Error(error.message)

  // El teléfono también al perfil: es el único sitio donde sirve para la
  // próxima vez. Si la columna no existe todavía, no pasa nada.
  const numero = (telefono ?? '').trim()
  if (user && numero) {
    await supabase.from('users').update({ telefono: numero }).eq('id', user.id)
  }
  return data?.id ?? null
}

// ── Lado del maestro ──────────────────────────────────────────────────────
/** Mis reportes, del más reciente al más viejo, con su estado. */
export async function fetchMisReportes() {
  const {
    data: { user },
  } = await supabase.auth.getUser()
  if (!user) return []
  const { data, error } = await supabase
    .from('sugerencias')
    .select('id, tipo, mensaje, estado, created_at, ultima_respuesta_at, leido_por_maestro_at')
    .eq('user_id', user.id)
    .order('created_at', { ascending: false })
    .limit(50)
  // Antes de la migración la tabla no tiene ni `estado` ni política de lectura
  // para el maestro: sin reportes que mostrar, la página lo dice y sigue.
  if (error) return []
  return data ?? []
}

/** El hilo de un reporte (mensaje inicial aparte, en la fila del reporte). */
export async function fetchHiloReporte(id) {
  const { data, error } = await supabase
    .from('sugerencia_mensajes')
    .select('id, mensaje, es_admin, created_at')
    .eq('sugerencia_id', id)
    .order('created_at')
  if (error) return []
  return data ?? []
}

/** Responder en mi propio hilo. `es_admin` lo pone la base, no el cliente. */
export async function responderReporte(id, mensaje) {
  const texto = (mensaje ?? '').trim()
  if (!texto) throw new Error('Escribe tu respuesta.')
  const { error } = await supabase
    .from('sugerencia_mensajes')
    .insert({ sugerencia_id: id, mensaje: texto })
  if (error) throw new Error(error.message)
}

/** Marca leídas las respuestas de un reporte (apaga el aviso de la cabecera). */
export async function marcarReporteLeido(id) {
  await supabase.rpc('marcar_reporte_leido', { p_id: id })
}

/**
 * Cuántas respuestas del equipo tengo sin leer.
 *
 * Devuelve 0 —y no revienta— mientras la migración no esté aplicada: es un
 * adorno de la cabecera y no puede tumbar la pantalla de nadie.
 */
export async function contarRespuestasSinLeer() {
  const { data, error } = await supabase.rpc('mis_respuestas_sin_leer')
  if (error) return 0
  return Number(data) || 0
}

// ── Lado del administrador ────────────────────────────────────────────────
/**
 * Lista los reportes para el panel (RLS: solo admin), con el nombre y el
 * teléfono de quien lo escribió para poder responderle por WhatsApp.
 */
export async function fetchSugerencias(estado = null) {
  const columnas =
    'id, tipo, mensaje, email, atendida, created_at, user_id, estado, contexto, telefono, ' +
    'ultima_respuesta_at, usuario:users!sugerencias_user_id_fkey(nombre_completo, email, telefono)'
  let q = supabase.from('sugerencias').select(columnas).order('created_at', { ascending: false })
  if (estado) q = q.eq('estado', estado)
  let { data, error } = await q.limit(500)
  if (error) {
    // Panel viejo contra base nueva, o al revés: mejor la lista mínima que nada.
    ;({ data, error } = await supabase
      .from('sugerencias')
      .select('id, tipo, mensaje, email, atendida, created_at, user_id')
      .order('created_at', { ascending: false })
      .limit(500))
  }
  if (error) throw new Error(error.message)
  return data ?? []
}

/** Marca una sugerencia como atendida o pendiente (RLS: solo admin). */
export async function marcarSugerenciaAtendida(id, atendida) {
  const { error } = await supabase.from('sugerencias').update({ atendida }).eq('id', id)
  if (error) throw new Error(error.message)
}

/**
 * Responde y/o cambia el estado, en una sola llamada.
 *
 * Van juntas a propósito: responder sin mover el estado es como se llena una
 * bandeja de «pendientes» que en realidad ya están atendidos.
 */
export async function responderComoAdmin(id, mensaje, estado = null) {
  const { error } = await supabase.rpc('admin_responder_reporte', {
    p_id: id,
    p_mensaje: mensaje ?? '',
    p_estado: estado,
  })
  if (error) throw new Error(error.message)
}
