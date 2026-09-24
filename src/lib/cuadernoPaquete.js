/**
 * Qué del cuaderno se guarda en la cuenta del maestro y cómo vuelve.
 *
 * POR QUÉ SEPARADO. Aquí no se toca la red ni la pantalla: son las reglas de qué
 * viaja y qué no, para poder probarlas. Las consultas viven en
 * `cuadernoRespaldoQueries.js`.
 *
 * QUÉ VIAJA. La lista de estudiantes, la configuración, el horario, el
 * calendario, las asistencias, las notas, los cierres de mes y las metas por
 * curso, y las elecciones de PDC: el maestro pidió abrir su
 * cuaderno en el celular tal como lo dejó en la computadora (22-09-2026).
 *
 * QUÉ NO. Nada que no sea suyo ni pueda reconstruirse: el saldo de créditos, el
 * cobro de la lista y los PDC (que ya están en su historial).
 */

export const VERSION_PAQUETE = 1

export const CAMPOS = [
  'data',
  'config',
  'selectedGroupIds',
  'groupDays',
  'calendarMode',
  'manualDates',
  'usarPDC',
  'eleccionesPDC',
  'marcas',
  'notas',
  // El cierre de cada mes y las metas por curso (24-09-2026): sin ellos, en el
  // otro equipo los meses confirmados volvían a estar abiertos.
  'cierres',
  'metas',
]

/** Un resumen corto para poder decir qué hay guardado sin descargarlo entero. */
export function resumenDelCuaderno(estado = {}) {
  const grupos = estado.data?.groups ?? []
  const elegidos = grupos.filter((g) => (estado.selectedGroupIds ?? []).includes(g.id))
  const cursos = elegidos.length ? elegidos : grupos
  return {
    cursos: cursos.length,
    estudiantes: cursos.reduce((n, g) => n + (g.students?.length ?? 0), 0),
    institucion: estado.config?.institucion ?? estado.data?.institution?.name ?? '',
    area: estado.config?.area ?? '',
    gestion: estado.config?.gestion ?? '',
  }
}

/** Lo que se sube. `null` si no hay lista: un respaldo vacío sólo estorba. */
export function empaquetarCuaderno(estado = {}) {
  if (!estado.data?.groups?.length) return null
  const paquete = { version: VERSION_PAQUETE, resumen: resumenDelCuaderno(estado) }
  for (const campo of CAMPOS) if (estado[campo] !== undefined) paquete[campo] = estado[campo]
  return paquete
}

/**
 * Lo que vuelve de la cuenta, ya utilizable. Devuelve `null` si el paquete no
 * sirve (otra versión futura o sin lista): mejor seguir con lo local que pisarlo
 * con algo que no se entiende.
 */
export function desempaquetarCuaderno(paquete) {
  if (!paquete || typeof paquete !== 'object') return null
  if (Number(paquete.version) > VERSION_PAQUETE) return null
  if (!paquete.data?.groups?.length) return null
  const estado = {}
  for (const campo of CAMPOS) if (paquete[campo] !== undefined) estado[campo] = paquete[campo]
  return estado
}

/** «7 cursos · 229 estudiantes · guardado el 22/09/2026 14:30». */
export function descripcionRespaldo(resumen, actualizadoEn) {
  const partes = []
  if (resumen?.cursos) partes.push(`${resumen.cursos} ${resumen.cursos === 1 ? 'curso' : 'cursos'}`)
  if (resumen?.estudiantes) partes.push(`${resumen.estudiantes} estudiantes`)
  if (resumen?.area) partes.push(resumen.area)
  const fecha = actualizadoEn ? new Date(actualizadoEn) : null
  if (fecha && !Number.isNaN(fecha.getTime())) {
    partes.push(
      `guardado el ${fecha.toLocaleDateString('es-BO')} a las ${fecha.toLocaleTimeString('es-BO', { hour: '2-digit', minute: '2-digit' })}`,
    )
  }
  return partes.join(' · ')
}
