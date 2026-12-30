import { supabase } from '../supabase.js'
import { nuevoToken } from './reglas.js'

/**
 * Las consultas del módulo Dirección. Todo pasa por las reglas RLS de
 * 2026-12-24-direccion-base.sql: aquí no se filtra «por seguridad», se filtra
 * para no bajar de más. Lo que no se puede ver, la base no lo manda.
 */

const ok = ({ data, error }) => {
  if (error) throw new Error(error.message)
  return data
}

/** Las unidades educativas donde el usuario es director o tiene un rol. */
export async function misUnidades(userId) {
  const [dirige, roles] = await Promise.all([
    supabase
      .from('unidades_educativas')
      .select('id, nombre, distrito, codigo_sie, departamento')
      .eq('director_id', userId),
    supabase.from('direccion_miembros').select('ue_id, rol').eq('user_id', userId),
  ])
  const unidades = new Map()
  for (const u of ok(dirige)) unidades.set(u.id, { ...u, roles: ['director'] })
  for (const r of ok(roles)) {
    const u = unidades.get(r.ue_id) ?? { id: r.ue_id, nombre: 'Unidad educativa', roles: [] }
    if (!u.roles.includes(r.rol)) u.roles.push(r.rol)
    unidades.set(r.ue_id, u)
  }
  return [...unidades.values()]
}

export async function crearUnidad({ nombre, codigo_sie, distrito, departamento }, userId) {
  return ok(
    await supabase
      .from('unidades_educativas')
      .insert({
        nombre,
        codigo_sie: codigo_sie || null,
        distrito: distrito || '',
        departamento: departamento || null,
        director_id: userId,
      })
      .select('id, nombre, distrito, codigo_sie, departamento')
      .single(),
  )
}

/** Gestión activa, turnos y cursos de la UE en una sola vuelta. */
export async function configuracion(ueId) {
  const [gestiones, turnos, cursos] = await Promise.all([
    supabase
      .from('direccion_gestiones')
      .select('*')
      .eq('ue_id', ueId)
      .order('anio', { ascending: false }),
    supabase.from('direccion_turnos').select('*').eq('ue_id', ueId),
    supabase.from('direccion_cursos').select('*').eq('ue_id', ueId),
  ])
  const g = ok(gestiones)
  return {
    gestion: g.find((x) => x.activa) ?? null,
    gestiones: g,
    turnos: ok(turnos),
    cursos: ok(cursos),
  }
}

export const crearGestion = async (ueId, anio) =>
  ok(
    await supabase
      .from('direccion_gestiones')
      .insert({ ue_id: ueId, anio, activa: true })
      .select()
      .single(),
  )

export const guardarTurno = async (ueId, turno) =>
  ok(
    await supabase
      .from('direccion_turnos')
      .upsert({ ...turno, ue_id: ueId }, { onConflict: 'ue_id,nombre' })
      .select()
      .single(),
  )

export const crearCurso = async (ueId, curso) =>
  ok(
    await supabase
      .from('direccion_cursos')
      .insert({ ...curso, ue_id: ueId })
      .select()
      .single(),
  )

/** Estudiantes con su curso de la gestión y su tarjeta activa. */
export async function estudiantesDeLaUnidad(ueId) {
  const [est, mat, tar] = await Promise.all([
    supabase
      .from('direccion_estudiantes')
      .select('id, nombres, apellidos, rude, estado')
      .eq('ue_id', ueId)
      .eq('estado', 'activo'),
    supabase.from('direccion_matriculas').select('estudiante_id, curso_id').eq('ue_id', ueId),
    supabase
      .from('direccion_tarjetas')
      .select('id, estudiante_id, qr_token, estado')
      .eq('ue_id', ueId)
      .eq('estado', 'activa'),
  ])
  const cursoDe = new Map(ok(mat).map((m) => [m.estudiante_id, m.curso_id]))
  const tarjetaDe = new Map(ok(tar).map((t) => [t.estudiante_id, t]))
  return ok(est).map((e) => ({
    ...e,
    curso_id: cursoDe.get(e.id) ?? null,
    tarjeta: tarjetaDe.get(e.id) ?? null,
  }))
}

/**
 * Da de alta estudiantes de un curso, cada uno con su tarjeta (QR al azar).
 * `filas` = [{ nombres, apellidos, rude? }]. Sin datos de nadie en el código:
 * los escribe o los pega la secretaría del colegio.
 */
export async function altaEstudiantes(ueId, cursoId, filas) {
  if (!filas.length) return []
  const creados = ok(
    await supabase
      .from('direccion_estudiantes')
      .insert(
        filas.map((f) => ({
          ue_id: ueId,
          nombres: f.nombres,
          apellidos: f.apellidos ?? '',
          rude: f.rude || null,
        })),
      )
      .select('id'),
  )
  ok(
    await supabase
      .from('direccion_matriculas')
      .insert(creados.map((e) => ({ estudiante_id: e.id, curso_id: cursoId, ue_id: ueId }))),
  )
  ok(
    await supabase
      .from('direccion_tarjetas')
      .insert(creados.map((e) => ({ ue_id: ueId, estudiante_id: e.id, qr_token: nuevoToken() }))),
  )
  return creados
}

/** Tarjeta perdida: se anula y se da otra con un código nuevo. */
export async function reponerTarjeta(ueId, estudianteId, tarjetaId) {
  if (tarjetaId)
    ok(await supabase.from('direccion_tarjetas').update({ estado: 'perdida' }).eq('id', tarjetaId))
  return ok(
    await supabase
      .from('direccion_tarjetas')
      .insert({ ue_id: ueId, estudiante_id: estudianteId, qr_token: nuevoToken() })
      .select()
      .single(),
  )
}

export async function bajarPadron(ueId) {
  return ok(await supabase.rpc('direccion_padron_puerta', { p_ue: ueId }))
}

/** La función de la base ignora las repetidas por id: subir dos veces no duplica. */
export async function enviarMarcas(ueId, lote) {
  return ok(await supabase.rpc('direccion_subir_marcas', { p_ue: ueId, p_marcas: lote }))
}

/** Marcas y correcciones entre dos fechas (AAAA-MM-DD, hora de Bolivia). */
export async function marcasEntre(ueId, desde, hasta) {
  const [m, c, l] = await Promise.all([
    supabase
      .from('direccion_marcas')
      .select('id, estudiante_id, tipo, metodo, hora_celular, revisar')
      .eq('ue_id', ueId)
      .gte('hora_celular', `${desde}T04:00:00Z`)
      .lt('hora_celular', `${siguienteDia(hasta)}T04:00:00Z`)
      .order('hora_celular')
      .limit(20000),
    supabase
      .from('direccion_asistencia_diaria')
      .select('*')
      .eq('ue_id', ueId)
      .gte('fecha', desde)
      .lte('fecha', hasta),
    supabase
      .from('direccion_licencias')
      .select('estudiante_id, desde, hasta, estado')
      .eq('ue_id', ueId)
      .eq('estado', 'aprobada')
      .lte('desde', hasta)
      .gte('hasta', desde),
  ])
  // Si las licencias no se pueden leer, el panel no se rompe: se ve la falta
  // tal como pasó en la puerta.
  return { marcas: ok(m), correcciones: ok(c), licencias: l.error ? [] : l.data }
}

export const corregirAsistencia = async (ueId, fila) =>
  ok(
    await supabase
      .from('direccion_asistencia_diaria')
      .upsert({ ...fila, ue_id: ueId }, { onConflict: 'estudiante_id,fecha' }),
  )

export function siguienteDia(fecha) {
  const d = new Date(`${fecha}T12:00:00Z`)
  d.setUTCDate(d.getUTCDate() + 1)
  return d.toISOString().slice(0, 10)
}

// ── Licencias ───────────────────────────────────────────────────────────────
export const licenciasDe = async (ueId) =>
  ok(
    await supabase
      .from('direccion_licencias')
      .select('id, estudiante_id, tipo, desde, hasta, motivo, estado, revisada_en, created_at')
      .eq('ue_id', ueId)
      .order('created_at', { ascending: false })
      .limit(500),
  )

export const registrarLicencia = async (ueId, l) =>
  ok(
    await supabase
      .from('direccion_licencias')
      .insert({ ...l, ue_id: ueId })
      .select()
      .single(),
  )

/** Sólo la dirección: la base frena a cualquier otro rol (trigger). */
export const revisarLicencia = async (id, estado) =>
  ok(await supabase.from('direccion_licencias').update({ estado }).eq('id', id))

/**
 * El certificado va a un almacenamiento privado, en <ue>/<licencia>/: la
 * regla de la base lee el primer tramo para saber de qué colegio es.
 */
export async function subirCertificado(ueId, licenciaId, archivo) {
  const ext = (archivo.name.split('.').pop() || 'jpg').toLowerCase().replace(/[^a-z0-9]/g, '')
  const ruta = `${ueId}/${licenciaId}/${crypto.randomUUID()}.${ext}`
  const { error } = await supabase.storage
    .from('direccion-certificados')
    .upload(ruta, archivo, { upsert: false })
  if (error) throw new Error(error.message)
  ok(
    await supabase
      .from('direccion_licencia_adjuntos')
      .insert({ ue_id: ueId, licencia_id: licenciaId, archivo_path: ruta }),
  )
}

/** Enlace que vence en 5 minutos: no queda una dirección pública del certificado. */
export async function verCertificados(licenciaId) {
  const adj = ok(
    await supabase
      .from('direccion_licencia_adjuntos')
      .select('archivo_path')
      .eq('licencia_id', licenciaId),
  )
  const urls = []
  for (const a of adj) {
    const { data, error } = await supabase.storage
      .from('direccion-certificados')
      .createSignedUrl(a.archivo_path, 300)
    if (!error) urls.push(data.signedUrl)
  }
  return urls
}

// ── Conducta ────────────────────────────────────────────────────────────────
export const categoriasConducta = async (ueId) =>
  ok(
    await supabase
      .from('direccion_conducta_categorias')
      .select('*')
      .eq('ue_id', ueId)
      .order('tipo')
      .order('nombre'),
  )

export const crearCategorias = async (ueId, cats) =>
  ok(
    await supabase
      .from('direccion_conducta_categorias')
      .insert(cats.map((c) => ({ ...c, ue_id: ueId }))),
  )

export const registrosConducta = async (ueId) =>
  ok(
    await supabase
      .from('direccion_conducta_registros')
      .select('*')
      .eq('ue_id', ueId)
      .order('fecha', { ascending: false })
      .limit(500),
  )

export const registrarConducta = async (ueId, r) =>
  ok(
    await supabase
      .from('direccion_conducta_registros')
      .insert({ ...r, ue_id: ueId })
      .select()
      .single(),
  )

export const cambiarEstadoConducta = async (id, estado) =>
  ok(await supabase.from('direccion_conducta_registros').update({ estado }).eq('id', id))

export const citar = async (ueId, c) =>
  ok(await supabase.from('direccion_citaciones').insert({ ...c, ue_id: ueId }))

export const citacionesDe = async (ueId) =>
  ok(
    await supabase
      .from('direccion_citaciones')
      .select('*')
      .eq('ue_id', ueId)
      .order('fecha_hora', { ascending: false })
      .limit(200),
  )

// ── Recojo de niños (parte 3) ───────────────────────────────────────────────
const FOTOS = 'direccion-recojo'

/** Foto de un adulto en <ue>/<archivo>: la regla de la base lee el colegio del primer tramo. */
export async function subirFotoAdulto(ueId, archivo) {
  const ext =
    (archivo.name?.split('.').pop() || 'jpg').toLowerCase().replace(/[^a-z0-9]/g, '') || 'jpg'
  const ruta = `${ueId}/${crypto.randomUUID()}.${ext}`
  const { error } = await supabase.storage.from(FOTOS).upload(ruta, archivo, { upsert: false })
  if (error) throw new Error(error.message)
  return ruta
}

/** Enlace a la foto que vence en 2 minutos: el portero la ve al pasar el QR y nada más. */
export async function urlFoto(ruta) {
  if (!ruta) return null
  const { data, error } = await supabase.storage.from(FOTOS).createSignedUrl(ruta, 120)
  return error ? null : data.signedUrl
}

export const recojoPorToken = async (ueId, token) =>
  ok(await supabase.rpc('direccion_recojo_por_token', { p_ue: ueId, p_token: token }))

export const padronRecojo = async (ueId) =>
  ok(await supabase.rpc('direccion_padron_recojo', { p_ue: ueId }))

export const registrarRecojo = async (ueId, recojo) =>
  ok(await supabase.rpc('direccion_registrar_recojo', { p_ue: ueId, p_recojo: recojo }))

export const pedirAprobacion = async (ueId, solicitud) =>
  ok(await supabase.rpc('direccion_pedir_aprobacion', { p_ue: ueId, p_sol: solicitud }))

export const solicitudesDeHoy = async (ueId, desdeIso) =>
  ok(
    await supabase
      .from('direccion_solicitudes_recojo')
      .select('id, estudiante_id, nombre, parentesco, respuesta, creada_en, respondida_en')
      .eq('ue_id', ueId)
      .gte('creada_en', desdeIso)
      .order('creada_en', { ascending: false }),
  )

export const recojosEntre = async (ueId, desde, hasta) =>
  ok(
    await supabase
      .from('direccion_recojos')
      .select('id, estudiante_id, adulto_id, solicitud_id, hora_celular, puerta, tipo, resultado')
      .eq('ue_id', ueId)
      .gte('hora_celular', `${desde}T04:00:00Z`)
      .lt('hora_celular', `${siguienteDia(hasta)}T04:00:00Z`)
      .order('hora_celular', { ascending: false }),
  )

export const adultosDe = async (ueId) =>
  ok(
    await supabase
      .from('direccion_adultos_recojo')
      .select('id, nombre, ci_ultimos4, tipo, qr_token, qr_estado, foto_path')
      .eq('ue_id', ueId)
      .order('nombre'),
  )

export const autorizacionesDe = async (ueId) =>
  ok(
    await supabase
      .from('direccion_autorizaciones_recojo')
      .select('id, adulto_id, estudiante_id, parentesco, valido_desde, valido_hasta, activo')
      .eq('ue_id', ueId),
  )

/** Crea el adulto con su QR al azar. Con foto, exige el permiso del adulto. */
export async function crearAdulto(ueId, { nombre, ci_ultimos4, foto_path, tipo = 'familiar' }) {
  return ok(
    await supabase
      .from('direccion_adultos_recojo')
      .insert({
        ue_id: ueId,
        nombre,
        ci_ultimos4,
        foto_path: foto_path ?? null,
        foto_consentida_en: foto_path ? new Date().toISOString() : null,
        tipo,
        qr_token: nuevoToken(),
      })
      .select()
      .single(),
  )
}

export const autorizar = async (ueId, a) =>
  ok(await supabase.from('direccion_autorizaciones_recojo').insert({ ...a, ue_id: ueId }))

export const quitarAutorizacion = async (id) =>
  ok(await supabase.from('direccion_autorizaciones_recojo').update({ activo: false }).eq('id', id))

/** QR perdido: se anula y se da otro. */
export const reponerQRAdulto = async (id) =>
  ok(
    await supabase.from('direccion_adultos_recojo').update({ qr_token: nuevoToken() }).eq('id', id),
  )

export const restriccionesDe = async (ueId) =>
  ok(
    await supabase
      .from('direccion_restricciones_recojo')
      .select('*')
      .eq('ue_id', ueId)
      .order('created_at'),
  )

export const crearRestriccion = async (ueId, r) =>
  ok(await supabase.from('direccion_restricciones_recojo').insert({ ...r, ue_id: ueId }))

// ── Lo que ve el padre o la madre ───────────────────────────────────────────
/** Los hijos de este usuario en cada colegio que usa el módulo. */
export async function misHijosEnColegios(userId) {
  // Sólo los registros de ESTE usuario como familiar: si además es director,
  // la base le dejaría ver todos los de su colegio.
  const fam = ok(
    await supabase.from('direccion_familiares').select('id, ue_id, nombre').eq('user_id', userId),
  )
  if (!fam.length) return []
  const vinc = ok(
    await supabase
      .from('direccion_estudiante_familiar')
      .select('estudiante_id, familiar_id, parentesco, ue_id')
      .in(
        'familiar_id',
        fam.map((f) => f.id),
      ),
  )
  const est = vinc.length
    ? ok(
        await supabase
          .from('direccion_estudiantes')
          .select('id, nombres, apellidos, ue_id')
          .in(
            'id',
            vinc.map((v) => v.estudiante_id),
          ),
      )
    : []
  return est.map((e) => ({
    ...e,
    parentesco: vinc.find((v) => v.estudiante_id === e.id)?.parentesco,
  }))
}

export const solicitudesPendientes = async (estudianteIds) =>
  ok(
    await supabase
      .from('direccion_solicitudes_recojo')
      .select('id, ue_id, estudiante_id, nombre, parentesco, ci_ultimos4, foto_path, creada_en')
      .eq('respuesta', 'pendiente')
      .in('estudiante_id', estudianteIds)
      .order('creada_en', { ascending: false }),
  )

export const responderSolicitud = async (id, aprobar, agregar = false) =>
  ok(
    await supabase.rpc('direccion_responder_solicitud', {
      p_id: id,
      p_aprobar: aprobar,
      p_agregar: agregar,
    }),
  )

export const misAvisos = async () =>
  ok(
    await supabase
      .from('direccion_avisos')
      .select('id, tipo, texto, ref_id, enviado, leido')
      .order('enviado', { ascending: false })
      .limit(50),
  )

export const marcarLeidos = async (ids) =>
  ids.length &&
  ok(
    await supabase
      .from('direccion_avisos')
      .update({ leido: new Date().toISOString() })
      .in('id', ids),
  )

export const firmarSalidaSola = async (ueId, estudianteId, desde, hasta) =>
  ok(
    await supabase
      .from('direccion_permisos_salida_solo')
      .insert({ ue_id: ueId, estudiante_id: estudianteId, desde, hasta }),
  )

// ── Datos por colegio, paso 3 (30-12-2026): SIE e invitaciones del personal ──
/** Si ya hay un colegio con ese SIE: { id, nombre, con_director } o null. */
export const colegioPorSie = async (sie) =>
  ok(await supabase.rpc('colegio_por_sie', { p_sie: sie }))?.[0] ?? null

export const crearInvitacion = async (ueId, rol, usos) =>
  ok(await supabase.rpc('direccion_crear_invitacion', { p_ue: ueId, p_rol: rol, p_usos: usos }))

export const invitacionesDe = async (ueId) =>
  ok(
    await supabase
      .from('direccion_invitaciones')
      .select('id, codigo, rol, usos, usos_max, vence, anulada')
      .eq('ue_id', ueId)
      .eq('anulada', false)
      .gt('vence', new Date().toISOString())
      .order('created_at', { ascending: false }),
  )

export const anularInvitacion = async (id) =>
  ok(await supabase.from('direccion_invitaciones').update({ anulada: true }).eq('id', id))

export const personalDe = async (ueId) =>
  ok(await supabase.rpc('direccion_personal', { p_ue: ueId }))

/** Canjea el código: { ue_id, nombre, rol }. */
export const unirmeAlColegio = async (codigo) =>
  ok(await supabase.rpc('direccion_unirme', { p_codigo: codigo }))?.[0] ?? null

// ── Datos por colegio, paso 4 (30-12-2026): el docente ve sólo sus cursos ──
export const asignacionesDe = async (ueId) =>
  ok(
    await supabase
      .from('direccion_docente_cursos')
      .select('curso_id, user_id, area')
      .eq('ue_id', ueId),
  )

export const asignarCurso = async (ueId, cursoId, userId, area = '') =>
  ok(
    await supabase
      .from('direccion_docente_cursos')
      .insert({ ue_id: ueId, curso_id: cursoId, user_id: userId, area }),
  )

export const quitarAsignacion = async (ueId, { curso_id, user_id, area }) =>
  ok(
    await supabase
      .from('direccion_docente_cursos')
      .delete()
      .eq('ue_id', ueId)
      .eq('curso_id', curso_id)
      .eq('user_id', user_id)
      .eq('area', area ?? ''),
  )

/** Los estudiantes de los cursos del docente: nombre, apellido y curso (sin RUDE). */
export const misEstudiantes = async (ueId) =>
  ok(await supabase.rpc('direccion_mis_estudiantes', { p_ue: ueId }))
