import { empaquetarCuaderno } from './cuadernoPaquete.js'
import { nombreUnidad, soloUnidad } from './unidadesCuaderno.js'

/**
 * Empezar la gestión siguiente sin perder la que terminó.
 *
 * POR QUÉ (análisis del 25-12-2026). El cuaderno no tenía cómo pasar de una
 * gestión a otra: en febrero cada maestro iba a abrir su cuaderno de 2026 con
 * todas sus marcas, y la única salida era «Borrar datos», que se lleva también
 * lo de su cuenta. Aquí se arma el cuaderno nuevo y la copia del viejo; la
 * pantalla sólo los aplica.
 *
 * QUÉ SE QUEDA. Lo que no cambia de un año a otro: los datos de la unidad
 * educativa, el área, el sistema, los días y horas de clase y cómo se imprime.
 * Si el maestro sigue con los mismos estudiantes, también la lista y sus NEE.
 *
 * QUÉ SE VA. Todo lo que es de la gestión que terminó: asistencia, notas,
 * tareas, pruebas, observaciones, días sin clases, clases extra, cierres y los
 * PDC elegidos (los PDC siguen en «Mis PDC»).
 */

/** Lo de la configuración que vale para la gestión siguiente. */
const CONFIG_QUE_SE_QUEDA = [
  'sistema',
  'distrito',
  'institucion',
  'codigo',
  'director',
  'maestro',
  'area',
  'diasClase',
  'horarioPorCurso',
  'horas',
  'hoja',
  'conHorario',
  'conFiliacion',
  'conClases',
  'conAvance',
]

/** Lo de la configuración que es de una gestión y empieza vacío en la siguiente. */
export const REINICIO_CONFIG = {
  rangos: {},
  sinClase: [],
  feriadosQuitados: [],
  diasSinClases: {},
  ayudaAtendida: {},
  observacionesSer: {},
  clasesExtra: {},
  trimestres: null,
}

/** El año de la gestión del cuaderno, o null si no se entiende. */
export function anioDeGestion(gestion) {
  const n = Number(String(gestion ?? '').trim())
  return Number.isInteger(n) && n >= 2000 && n < 2100 ? n : null
}

/**
 * ¿Ya terminó la gestión del cuaderno? Terminó cuando pasó el último día de su
 * último periodo (el 3.er trimestre en Regular) o cuando el año ya es otro.
 * `rangos` son los del cuaderno, con lo que el maestro haya cambiado.
 */
export function gestionTerminada({ gestion, rangos = {}, hoy }) {
  const anio = anioDeGestion(gestion)
  if (!anio || !hoy) return false
  if (Number(hoy.slice(0, 4)) > anio) return true
  const fines = Object.values(rangos)
    .map((r) => r?.fin)
    .filter((f) => /^\d{4}-\d{2}-\d{2}$/.test(String(f ?? '')))
    .sort()
  const ultimo = fines.at(-1)
  return Boolean(ultimo) && hoy > ultimo
}

/** ¿Se muestra el aviso? No si el maestro dijo «Todavía no» hace menos de 14 días. */
export function mostrarAvisoNuevaGestion({ gestion, rangos, hoy, conLista, pospuestoEl }) {
  if (!conLista || !gestionTerminada({ gestion, rangos, hoy })) return false
  if (!pospuestoEl) return true
  const dias = (new Date(`${hoy}T12:00:00`) - new Date(`${pospuestoEl}T12:00:00`)) / 864e5
  return !(dias < 14)
}

/** La gestión que sigue: «2026» → «2027». */
export function siguienteGestion(gestion) {
  const anio = anioDeGestion(gestion)
  return anio ? String(anio + 1) : String(new Date().getFullYear())
}

const sinTildes = (s) =>
  String(s ?? '')
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')

/** «cuaderno-2026-ue-simon-bolivar.json»: se reconoce en Descargas. */
export function nombreCopia(estado = {}) {
  const gestion = anioDeGestion(estado.config?.gestion) ?? 'gestion'
  const ue = sinTildes(estado.config?.institucion || estado.data?.institution?.name || '')
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-+|-+$/g, '')
    .slice(0, 40)
  return `cuaderno-${gestion}${ue ? `-${ue}` : ''}.json`
}

/** La copia completa del cuaderno de la unidad activa, lista para guardar en el equipo. */
export function copiaDeGestion(estado = {}, guardadaEl = new Date().toISOString()) {
  const paquete = empaquetarCuaderno({ ...soloUnidad(estado), unidades: undefined })
  if (!paquete) return null
  return { ...paquete, tipo: 'copia-cuaderno', guardadaEl }
}

/**
 * El cuaderno de la gestión nueva, para `cargarUnidad`. Lo que no trae vuelve a
 * su valor de fábrica.
 */
export function cuadernoDeNuevaGestion(estado = {}, { gestion, conservarListas = false, hoy } = {}) {
  const config = {
    gestion: gestion ?? siguienteGestion(estado.config?.gestion),
    // Vacíos a propósito, no ausentes: al traer el cuaderno de la cuenta a otro
    // equipo la configuración se SUMA a la que ese equipo tenía, y lo de 2026
    // (días sin clases, observaciones…) se quedaba.
    ...REINICIO_CONFIG,
    // Marca que este cuaderno es de una gestión recién empezada: así se guarda
    // y viaja a la cuenta aunque todavía no tenga lista (lib/cuadernoPaquete.js).
    gestionEmpezadaEl: hoy ?? new Date().toISOString().slice(0, 10),
  }
  for (const campo of CONFIG_QUE_SE_QUEDA) {
    if (estado.config?.[campo] !== undefined) config[campo] = estado.config[campo]
  }
  const nuevo = { config }
  if (conservarListas && estado.data?.groups?.length) {
    nuevo.data = estado.data
    nuevo.selectedGroupIds = estado.selectedGroupIds
    nuevo.groupDays = estado.groupDays
    nuevo.calendarMode = estado.calendarMode
    nuevo.usarPDC = estado.usarPDC
    // Las necesidades son de los mismos estudiantes: siguen valiendo.
    nuevo.nee = estado.nee
    // Es la misma lista: no se cobra otra vez.
    nuevo.listaPagada = estado.listaPagada
  } else if (estado.data?.institution) {
    // Sin lista, pero con el nombre de la unidad para el encabezado.
    nuevo.config.institucion = config.institucion || estado.data.institution.name || ''
  }
  return nuevo
}

/**
 * Lee una copia guardada (el .json de «Guardar copia»). Devuelve el estado del
 * cuaderno o un mensaje de por qué no sirve.
 */
export function leerCopia(texto) {
  let paquete
  try {
    paquete = JSON.parse(texto)
  } catch {
    return { error: 'Ese archivo no es una copia del cuaderno.' }
  }
  if (!paquete || typeof paquete !== 'object' || !paquete.data?.groups?.length) {
    return { error: 'Ese archivo no es una copia del cuaderno o no tiene ninguna lista.' }
  }
  const { tipo: _t, guardadaEl: _g, version: _v, resumen: _r, unidades: _u, ...estado } = paquete
  return { estado: soloUnidad(estado), gestion: paquete.config?.gestion ?? '' }
}

const idLibre = (usadas) => {
  let n = 1
  while (usadas.includes(`u${n}`)) n += 1
  return `u${n}`
}

/**
 * Abrir una copia guardada como otra unidad del cuaderno, para verla y volver a
 * descargar sus documentos sin tocar el cuaderno de ahora. La copia queda activa.
 */
export function abrirCopiaComoUnidad({ actual, unidades }, estadoCopia) {
  if (!estadoCopia?.data?.groups?.length) return null
  const base = unidades ?? { activa: 'u1', otras: {} }
  const id = idLibre([base.activa, ...Object.keys(base.otras ?? {})])
  return {
    cargar: estadoCopia,
    unidades: {
      activa: id,
      otras: {
        ...base.otras,
        [base.activa]: { nombre: nombreUnidad(actual), estado: soloUnidad(actual) },
      },
    },
  }
}

/** ¿Hay otra unidad con una gestión más nueva? Entonces esta es la vieja: sin aviso. */
export function hayGestionMasNueva(gestion, unidades) {
  const anio = anioDeGestion(gestion)
  if (!anio) return false
  return Object.values(unidades?.otras ?? {}).some((u) => (anioDeGestion(u?.estado?.config?.gestion) ?? 0) > anio)
}
