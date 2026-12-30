/**
 * Datos por colegio, paso 3 (30-12-2026): el colegio se reconoce por su
 * código SIE y el personal entra con un código del director.
 * Migración: supabase/migrations/2026-12-30-colegio-sie-invitaciones.sql.
 */

/** El SIE que escribió la persona, sólo con los dígitos («8073-0001» → «80730001»). */
export const normalizarSie = (s) => String(s ?? '').replace(/\D/g, '')

/** El código SIE del Ministerio tiene 8 dígitos. */
export const sieValido = (s) => /^\d{8}$/.test(normalizarSie(s))

/** El código de invitación como lo guarda la base: 8 letras/números, en mayúsculas. */
export const normalizarCodigo = (s) =>
  String(s ?? '')
    .toUpperCase()
    .replace(/[^A-Z0-9]/g, '')

/** «ABCD-EFGH»: más fácil de dictar por teléfono. */
export const codigoLegible = (c) => {
  const n = normalizarCodigo(c)
  return n.length === 8 ? `${n.slice(0, 4)}-${n.slice(4)}` : n
}

export const ROLES_INVITABLES = [
  { id: 'docente', nombre: 'Docente', usos: 60 },
  { id: 'secretaria', nombre: 'Secretaría', usos: 2 },
  { id: 'regente', nombre: 'Regente', usos: 2 },
  { id: 'portero', nombre: 'Portería', usos: 2 },
]

export const nombreRol = (id) =>
  id === 'director' ? 'Dirección' : (ROLES_INVITABLES.find((r) => r.id === id)?.nombre ?? id)

/** Enlace que abre «Unirme a mi colegio» con el código ya puesto. */
export const enlaceUnirme = (codigo, origen = 'https://pdcfaster.com') =>
  `${origen}/unirme?codigo=${normalizarCodigo(codigo)}`

/** El mensaje que el director manda por WhatsApp a su personal. */
export function mensajeInvitacion({ colegio, rol, codigo, vence }, origen) {
  const fecha = vence
    ? new Date(vence).toLocaleDateString('es-BO', { day: 'numeric', month: 'long' })
    : ''
  return [
    `Hola. La dirección de ${colegio} te invita a pdcfaster como ${nombreRol(rol).toLowerCase()}.`,
    `Entra aquí con tu cuenta: ${enlaceUnirme(codigo, origen)}`,
    `O escribe el código ${codigoLegible(codigo)} en «Unirme a mi colegio».`,
    fecha ? `Sirve hasta el ${fecha}.` : '',
  ]
    .filter(Boolean)
    .join('\n')
}

// ── Paso 4: los cursos de cada docente ──────────────────────────────────────
/** Lo que devuelve direccion_mis_estudiantes, agrupado por curso (y área). */
export function agruparPorCurso(filas, cursos = []) {
  const grupos = new Map()
  for (const f of filas ?? []) {
    const k = `${f.curso_id}|${f.area ?? ''}`
    if (!grupos.has(k))
      grupos.set(k, {
        curso: cursos.find((c) => c.id === f.curso_id) ?? null,
        area: f.area ?? '',
        estudiantes: [],
      })
    grupos.get(k).estudiantes.push(f)
  }
  const orden = (g) => `${g.curso?.nivel ?? ''}${g.curso?.grado ?? 0}${g.curso?.paralelo ?? ''}`
  return [...grupos.values()].sort((a, b) => orden(a).localeCompare(orden(b)))
}

/** Los cursos asignados a un docente (para la pantalla del director). */
export const cursosDeDocente = (asignaciones, userId) =>
  (asignaciones ?? []).filter((a) => a.user_id === userId)
