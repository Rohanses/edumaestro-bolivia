/**
 * Un cuaderno por unidad educativa.
 *
 * POR QUÉ. Muchos maestros trabajan en más de una unidad educativa, y el
 * cuaderno tenía una sola: un nombre, un código SIE y un director para todo.
 * Con cursos de dos unidades, el registro oficial —que se firma y se entrega—
 * salía con el encabezado equivocado para la mitad. El usuario eligió
 * (24-09-2026) un cuaderno por unidad, con un selector arriba; al cambiar de
 * unidad cambian la lista, el horario, los PDC, las notas y la tarjeta «Hoy».
 *
 * CÓMO SE GUARDA. El cuaderno activo sigue en los mismos campos de siempre, y
 * los de las otras unidades viajan a su lado en `unidades.otras`, en el equipo
 * y en la cuenta: así un cuaderno de antes (una sola unidad) se lee igual, y
 * cambiar de unidad no pierde nada.
 *
 * unidades = { activa: 'u1', otras: { u2: { nombre, estado } } }
 */

/** Lo que forma el cuaderno de UNA unidad. */
export const CAMPOS_UNIDAD = [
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
  'cierres',
  'metas',
  'casillas',
  'nee',
  'ausencias',
  'trabajos',
  'lecturas',
  // Proyectos de demostración de fin de trimestre (02-10-2026).
  'proyectos',
  // La evaluación de logros de cada trimestre (02-10-2026).
  'logros',
  // La Ruta de refuerzo de la Estrategia de Fortalecimiento (14-10-2026).
  'refuerzo',
  // Qué documentos se descargaron y con qué versión de sus PDC (02-10-2026).
  'descargas',
  'listaPagada',
]

export const SIN_UNIDADES = { activa: 'u1', otras: {} }

/** El nombre de la unidad de un cuaderno: el que escribió el maestro o el de la nómina. */
export const nombreUnidad = (estado) =>
  String(estado?.config?.institucion ?? '').trim() ||
  String(estado?.data?.institution?.name ?? '').trim() ||
  'Unidad sin nombre'

/** Sólo los campos de un cuaderno, sin las otras unidades. */
export const soloUnidad = (estado = {}) =>
  Object.fromEntries(
    CAMPOS_UNIDAD.filter((c) => estado[c] !== undefined).map((c) => [c, estado[c]]),
  )

const idNueva = (usadas) => {
  let n = 1
  while (usadas.includes(`u${n}`)) n += 1
  return `u${n}`
}

/**
 * Pasar a otra unidad: la actual se guarda entre las otras y se carga la elegida.
 * @returns { cargar, unidades } — `cargar` es el estado a poner en pantalla
 */
export function cambiarDeUnidad({ actual, unidades = SIN_UNIDADES }, destino) {
  const elegida = unidades.otras?.[destino]
  if (!elegida || destino === unidades.activa) return null
  const { [destino]: _fuera, ...resto } = unidades.otras
  return {
    cargar: elegida.estado ?? {},
    unidades: {
      activa: destino,
      otras: {
        ...resto,
        [unidades.activa]: { nombre: nombreUnidad(actual), estado: soloUnidad(actual) },
      },
    },
  }
}

/**
 * Empezar el cuaderno de otra unidad: vacío, con su nombre y el del maestro
 * (el maestro es el mismo; el director, el SIE y el distrito, no).
 */
export function agregarUnidad({ actual, unidades = SIN_UNIDADES }, nombre) {
  const limpio = String(nombre ?? '').trim()
  if (!limpio) return null
  const id = idNueva([unidades.activa, ...Object.keys(unidades.otras ?? {})])
  return {
    cargar: { config: { institucion: limpio, maestro: actual?.config?.maestro ?? '' } },
    unidades: {
      activa: id,
      otras: {
        ...unidades.otras,
        [unidades.activa]: { nombre: nombreUnidad(actual), estado: soloUnidad(actual) },
      },
    },
  }
}

/** Quitar la unidad activa y pasar a otra. null si es la única (para eso está «borrar datos»). */
export function quitarUnidadActiva({ unidades = SIN_UNIDADES }) {
  const [siguiente] = Object.keys(unidades.otras ?? {})
  if (!siguiente) return null
  const { [siguiente]: elegida, ...resto } = unidades.otras
  return { cargar: elegida.estado ?? {}, unidades: { activa: siguiente, otras: resto } }
}

/** ¿Alguna de las otras unidades tiene lista? (para no perderlas al guardar). */
export const hayOtrasConLista = (unidades) =>
  Object.values(unidades?.otras ?? {}).some((u) => u?.estado?.data?.groups?.length)

/**
 * La firma de una lista: sus cursos. Si la firma no cambia, la lista ya está
 * pagada; agregar o corregir estudiantes no la cambia, cargar otros cursos sí.
 */
export const firmaLista = (data) =>
  (data?.groups ?? [])
    .map((g) => g.id)
    .sort()
    .join('|')
