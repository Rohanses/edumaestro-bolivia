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
  const [m, c] = await Promise.all([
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
  ])
  return { marcas: ok(m), correcciones: ok(c) }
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
