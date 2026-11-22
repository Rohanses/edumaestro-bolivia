import { supabase, authReady } from './supabase.js'

/**
 * Consultas del Espacio familia (ver lib/familia.js y la migración
 * 2026-10-14-espacio-familia.sql).
 *
 * El frontend sale ANTES que la migración (orden de despliegue de la guía):
 * mientras las tablas no existan, cada consulta lanza un error con
 * `sinActivar = true` y las pantallas dicen «todavía no está disponible» en vez
 * de romperse.
 */

const SIN_TABLA = /PGRST205|42P01|PGRST202|42883|does not exist|Could not find/i

function revisar(error) {
  if (!error) return
  const e = new Error(error.message || 'Error del Espacio familia')
  e.sinActivar = SIN_TABLA.test(`${error.code ?? ''} ${error.message ?? ''}`)
  throw e
}

async function uid() {
  await authReady
  const {
    data: { user },
  } = await supabase.auth.getUser()
  return user?.id ?? null
}

// ── Lado de la familia ─────────────────────────────────────────────────────

/** Los hijos que esta cuenta ya vinculó (una fila de familia_codigos por hijo). */
export async function misHijos() {
  const id = await uid()
  if (!id) return []
  const { data: vinc, error: e1 } = await supabase
    .from('familia_vinculos')
    .select('codigo, creado')
    .eq('padre_id', id)
  revisar(e1)
  const codigos = (vinc ?? []).map((v) => v.codigo)
  if (!codigos.length) return []
  const { data, error } = await supabase.from('familia_codigos').select('*').in('codigo', codigos)
  revisar(error)
  const orden = new Map(codigos.map((c, i) => [c, i]))
  return (data ?? []).sort((a, b) => orden.get(a.codigo) - orden.get(b.codigo))
}

/** Canjea el código que dio el maestro. Devuelve el estudiante o null si no existe. */
export async function vincularCodigo(codigo) {
  const { data, error } = await supabase.rpc('vincular_familia', { p_codigo: codigo })
  revisar(error)
  return (Array.isArray(data) ? data[0] : data) ?? null
}

export async function desvincular(codigo) {
  const id = await uid()
  const { error } = await supabase
    .from('familia_vinculos')
    .delete()
    .eq('padre_id', id)
    .eq('codigo', codigo)
  revisar(error)
}

/** Lo que esta familia registró (lo más nuevo primero). */
export async function misRegistros() {
  const id = await uid()
  if (!id) return []
  const { data, error } = await supabase
    .from('familia_registros')
    .select('*')
    .eq('padre_id', id)
    .order('creado', { ascending: false })
    .limit(200)
  revisar(error)
  return data ?? []
}

/**
 * Guarda cómo les fue. Va con `codigo` (hijo que vino del maestro) o con
 * `hijoId` (hijo que el padre agregó solo); la base exige uno de los dos.
 */
export async function registrarResultado({
  codigo = null,
  hijoId = null,
  indId,
  nivel,
  resultado,
  nota = '',
}) {
  const id = await uid()
  const fila = {
    codigo,
    padre_id: id,
    ind_id: indId,
    nivel: nivel || null,
    resultado,
    nota: String(nota).slice(0, 300),
  }
  if (hijoId) fila.hijo_id = hijoId
  const { data, error } = await supabase.from('familia_registros').insert(fila).select().single()
  revisar(error)
  return data
}

// ── Hijos que el padre agrega solo (migración 2026-10-17-familia-hijos-propios) ──

/** Los hijos que el padre agregó él mismo, con su colegio y curso. */
export async function misHijosPropios() {
  const id = await uid()
  if (!id) return []
  const { data, error } = await supabase
    .from('familia_hijos')
    .select('*')
    .eq('padre_id', id)
    .order('creado', { ascending: true })
  revisar(error)
  return data ?? []
}

export async function agregarHijo(datos) {
  const id = await uid()
  const { data, error } = await supabase
    .from('familia_hijos')
    .insert({ ...datos, padre_id: id, consentimiento: new Date().toISOString() })
    .select()
    .single()
  revisar(error)
  return data
}

/**
 * Pasa al hijo de curso (dueño, 18-11-2026: «Pasar de curso»). Es la MISMA
 * fila, así que se quedan sus monedas, su álbum, la Aldea y los días de pase
 * (todo cuelga de su id); el avance de su curso anterior queda guardado.
 */
export async function cambiarCursoHijo(hijoId, { nivel, grado, paralelo }) {
  const { data, error } = await supabase
    .from('familia_hijos')
    .update({
      nivel,
      grado: Number(grado),
      paralelo: paralelo ?? '',
      actualizado: new Date().toISOString(),
    })
    .eq('id', hijoId)
    .select()
    .single()
  revisar(error)
  return data
}

/** Une al hijo agregado por el padre con el código que después le dio el maestro. */
export async function unirHijoConCodigo(hijoId, codigo) {
  const { error } = await supabase
    .from('familia_hijos')
    .update({ codigo, actualizado: new Date().toISOString() })
    .eq('id', hijoId)
  revisar(error)
}

/** Nombres de colegios que ya usan maestros y familias, para no escribirlos de mil formas. */
export async function sugerirUnidades(texto, departamento) {
  if (String(texto ?? '').trim().length < 3) return []
  try {
    const { data } = await supabase.rpc('sugerir_unidades', {
      p_texto: texto,
      p_departamento: departamento || null,
    })
    return (data ?? []).map((x) => x.nombre)
  } catch {
    return []
  }
}

/**
 * Marca la cuenta recién creada desde /familia como de familia, para que al
 * entrar vaya a su espacio y no al Inicio del maestro. La base sólo lo acepta
 * en una cuenta nueva y sin PDC. Si la migración aún no está, no pasa nada.
 */
export async function marcarCuentaFamilia() {
  try {
    const { data } = await supabase.rpc('marcar_cuenta_familia')
    return Boolean(data)
  } catch {
    return false
  }
}

// ── Lado del maestro ───────────────────────────────────────────────────────

/** Los códigos que el maestro ya creó para un curso, con vínculos y registros. */
export async function familiasDelCurso(cursoId) {
  const id = await uid()
  if (!id) return { codigos: [], vinculos: [], registros: [] }
  const { data: codigos, error } = await supabase
    .from('familia_codigos')
    .select('*')
    .eq('docente_id', id)
    .eq('curso_id', cursoId)
  revisar(error)
  const lista = (codigos ?? []).map((c) => c.codigo)
  if (!lista.length) return { codigos: [], vinculos: [], registros: [] }
  const [{ data: vinculos, error: e2 }, { data: registros, error: e3 }] = await Promise.all([
    supabase.from('familia_vinculos').select('codigo, creado').in('codigo', lista),
    supabase
      .from('familia_registros')
      .select('codigo, resultado, nota, ind_id, creado')
      .in('codigo', lista)
      .order('creado', { ascending: false })
      .limit(500),
  ])
  revisar(e2)
  revisar(e3)
  return { codigos: codigos ?? [], vinculos: vinculos ?? [], registros: registros ?? [] }
}

/**
 * Refuerzo en casa (2026-11-08-refuerzo-en-casa.sql): el avance en el camino y
 * lo que contaron las familias, de los hijos unidos a los códigos de ESTE
 * maestro en ESTE curso. Sin la función en la base, `sinActivar`.
 */
export async function recorridoDelCurso(cursoId) {
  const { data, error } = await supabase.rpc('familia_recorrido_docente', { p_curso_id: cursoId })
  revisar(error)
  return data ?? []
}

/** Crea o actualiza los códigos del curso (uno por estudiante). */
export async function guardarCodigos(filas) {
  const id = await uid()
  const { error } = await supabase.from('familia_codigos').upsert(
    filas.map((f) => ({ ...f, docente_id: id })),
    { onConflict: 'docente_id,curso_id,clave' },
  )
  revisar(error)
}

// ── Lado del admin ─────────────────────────────────────────────────────────

/** A cuántos colegios llegamos con las familias que agregaron a sus hijos. */
export async function colegiosDeFamilias() {
  const { data, error } = await supabase.rpc('admin_familia_colegios')
  revisar(error)
  return data ?? []
}

// ── Pase familia (2026-10-31-pase-familia.sql) ──────────────────────────────

/**
 * Sube el comprobante del pase de un hijo. Usa el mismo bucket privado que los
 * maestros (`comprobantes`, carpeta del usuario), pero su propia tabla: el
 * pase es de un hijo y no se convierte en créditos.
 *
 * Devuelve la fila del pago y el hijo con su `pase_hasta` ya movido si el
 * pase se adelantó al subirlo.
 */
export async function pagarPaseHijo({ hijoId, plan, monto, file }) {
  const id = await uid()
  if (!id) throw new Error('Sesión no válida')
  const ext = (file.name?.split('.').pop() || 'jpg').toLowerCase()
  const path = `${id}/familia-${Date.now()}.${ext}`
  const { error: upErr } = await supabase.storage
    .from('comprobantes')
    .upload(path, file, { upsert: false, contentType: file.type || undefined })
  revisar(upErr)
  const { data: pago, error } = await supabase
    .from('familia_pagos')
    .insert({ hijo_id: hijoId, plan, monto, imagen_path: path })
    .select('id')
    .single()
  revisar(error)
  // El trigger marca `adelantado` después del INSERT: se lee de nuevo.
  const [{ data: fila }, { data: hijo }] = await Promise.all([
    supabase.from('familia_pagos').select('*').eq('id', pago.id).single(),
    supabase.from('familia_hijos').select('*').eq('id', hijoId).single(),
  ])
  return { pago: fila, hijo }
}

/**
 * Paga el pase de un hijo con créditos (dueño, 06-11-2026): 5 la semana, 10 el
 * mes. Descuenta y suma los días en la base, en una sola transacción
 * (2026-11-06-pase-familia-creditos.sql). Devuelve el hijo con su `pase_hasta`
 * nuevo y el saldo que le queda al padre.
 */
export async function pagarPaseConCreditos({ hijoId, plan }) {
  const { data, error } = await supabase.rpc('pagar_pase_con_creditos', {
    p_hijo: hijoId,
    p_plan: plan,
  })
  revisar(error)
  const { data: hijo, error: e2 } = await supabase
    .from('familia_hijos')
    .select('*')
    .eq('id', hijoId)
    .single()
  revisar(e2)
  return { hijo, creditos: data?.creditos ?? null, cobrado: data?.cobrado ?? 0 }
}

/** Los pagos de pase de un hijo, el más nuevo primero. */
export async function pagosDelHijo(hijoId) {
  const { data, error } = await supabase
    .from('familia_pagos')
    .select('id, plan, monto, estado, adelantado, creado')
    .eq('hijo_id', hijoId)
    .order('creado', { ascending: false })
    .limit(5)
  revisar(error)
  return data ?? []
}

// ── Invitaciones ya pagadas (migración 2026-11-15-invitaciones-familia) ────────

/** Admin: importa las familias de la hoja. Devuelve [{celular, codigo, estado, hijos_nuevos}]. */
export async function importarFamilias(familias) {
  const { data, error } = await supabase.rpc('admin_importar_familias', { p_familias: familias })
  revisar(error)
  return data ?? []
}

export async function invitacionesFamilia() {
  const { data, error } = await supabase.rpc('admin_invitaciones_familia')
  revisar(error)
  return data ?? []
}

export async function marcarInvitacionEnviada(codigo, enviado = true) {
  const { error } = await supabase.rpc('admin_marcar_invitacion', {
    p_codigo: codigo,
    p_enviado: enviado,
  })
  revisar(error)
}

export async function borrarInvitacion(codigo) {
  const { error } = await supabase.rpc('admin_borrar_invitacion', { p_codigo: codigo })
  revisar(error)
}

/**
 * ¿Este código es una invitación ya pagada? Devuelve {hijos, unidad_educativa,
 * pagado_hasta, usada, mia} o null. Sin la migración, null: el código sigue al
 * camino del maestro como siempre.
 */
export async function verInvitacion(codigo) {
  const { data, error } = await supabase.rpc('ver_invitacion_familia', { p_codigo: codigo })
  if (error) {
    if (SIN_TABLA.test(`${error.code ?? ''} ${error.message ?? ''}`)) return null
    revisar(error)
  }
  return (Array.isArray(data) ? data[0] : data) ?? null
}

/** Canjea la invitación: crea a los hijos en esta cuenta con el pase abierto. */
export async function canjearInvitacion(codigo) {
  const { data, error } = await supabase.rpc('canjear_invitacion_familia', { p_codigo: codigo })
  revisar(error)
  return data ?? []
}

// ── Pago y respaldo de cada invitación (migración 2026-11-16-invitaciones-pago) ──

/** Admin: ¿me pagó? true / false / null (sin marcar). */
/**
 * Grupo de WhatsApp (22-11-2026). `enviado: true` anota que se le mandó el
 * enlace; si no, guarda `enGrupo` (true está / false no está / null sin marcar).
 */
export async function marcarGrupoInvitacion(codigo, { enviado = null, enGrupo = null } = {}) {
  const { error } = await supabase.rpc('admin_grupo_invitacion', {
    p_codigo: codigo,
    p_enviado: enviado,
    p_en_grupo: enGrupo,
  })
  revisar(error)
}

export async function marcarPagoInvitacion(codigo, pagado) {
  const { error } = await supabase.rpc('admin_pago_invitacion', {
    p_codigo: codigo,
    p_pagado: pagado,
  })
  revisar(error)
}

/**
 * Admin: sube la foto del respaldo al bucket privado de comprobantes, en su
 * propia carpeta (las políticas del bucket ya lo permiten), y la anota.
 */
export async function subirRespaldoInvitacion(codigo, file) {
  const id = await uid()
  if (!id) throw new Error('Sesión no válida')
  const ext = (file.name.split('.').pop() || 'jpg').toLowerCase()
  const path = `${id}/invitaciones/${codigo}-${Date.now()}.${ext}`
  const { error: upErr } = await supabase.storage
    .from('comprobantes')
    .upload(path, file, { upsert: false, contentType: file.type || undefined })
  revisar(upErr)
  const { error } = await supabase.rpc('admin_respaldo_invitacion', {
    p_codigo: codigo,
    p_path: path,
  })
  revisar(error)
  return path
}

/** Admin: quita (true) o devuelve (false) el acceso de los hijos de una invitación canjeada. */
export async function accesoInvitacion(codigo, quitar) {
  const { error } = await supabase.rpc('admin_acceso_invitacion', {
    p_codigo: codigo,
    p_quitar: quitar,
  })
  revisar(error)
}

/** Admin: borra a los hijos de la invitación (con su avance) y la invitación. Sin vuelta atrás. */
export async function borrarAccesoInvitacion(codigo) {
  const { data, error } = await supabase.rpc('admin_borrar_acceso_invitacion', {
    p_codigo: codigo,
  })
  revisar(error)
  return data ?? 0
}
