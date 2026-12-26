import { hayOtrasConLista } from './unidadesCuaderno.js'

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
 * QUÉ NO. Nada que no sea suyo ni pueda reconstruirse: el saldo de créditos y
 * los PDC (que ya están en su historial). Sí viaja QUÉ lista está pagada.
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
  // Lo pasado del registro en papel (25-09-2026): notas por casilla.
  'casillas',
  // Los estudiantes con necesidades educativas (25-09-2026).
  'nee',
  // Estudiantes ausentes por un tiempo y sus tareas (30-09-2026).
  'ausencias',
  // Trabajos y presentaciones calificados a mano (30-09-2026).
  'trabajos',
  // Lo leído de cada hoja de burbujas (10-10-2026): sin esto, al cambiar la
  // clave en otro equipo las notas no se podrían recalcular.
  'lecturas',
  // Proyectos de demostración de fin de trimestre (02-10-2026).
  'proyectos',
  // La evaluación de logros de cada trimestre (02-10-2026).
  'logros',
  // La Ruta de refuerzo de la Estrategia de Fortalecimiento (14-10-2026).
  'refuerzo',
  // Qué documentos se descargaron y con qué versión de sus PDC (02-10-2026).
  'descargas',
  // Los cuadernos de las OTRAS unidades educativas del maestro (ver
  // unidadesCuaderno.js): viajan junto al activo para no perderse.
  'unidades',
  // Qué lista se pagó: sin esto, en otro equipo se cobraba otra vez la misma.
  'listaPagada',
]

/** Dónde guarda el cuaderno cada maestro en su equipo (+ su id). Lo lee también el PDC. */
export const PREFIJO_CUADERNO = 'cuaderno_pedagogico_v1:'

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

/**
 * Un cuaderno de gestión recién empezada (lib/nuevaGestion.js) se sube aunque
 * no tenga lista todavía: si no, la cuenta seguía con el de la gestión pasada y
 * al abrir otro equipo (o recargar) volvía el año viejo.
 */
export const empezoGestion = (estado) => Boolean(estado?.config?.gestionEmpezadaEl)

/** Lo que se sube. `null` si no hay lista: un respaldo vacío sólo estorba. */
export function empaquetarCuaderno(estado = {}) {
  // Sin lista en la unidad activa sólo se sube si otra unidad tiene la suya:
  // recién creada una unidad nueva, el paquete no puede dejar de llevar las demás.
  if (!estado.data?.groups?.length && !hayOtrasConLista(estado.unidades) && !empezoGestion(estado)) return null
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
  if (!paquete.data?.groups?.length && !hayOtrasConLista(paquete.unidades) && !empezoGestion(paquete)) return null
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
