import { esFrecuencia } from './frecuenciaPruebas.js'
/**
 * Qué hay que recordar del formato elegido para que el documento que se baja
 * DEL HISTORIAL sea el mismo que el de la vista previa.
 *
 * POR QUÉ existe este archivo: la fila de `pdcs` guardaba las semanas y los
 * criterios —que son comunes a todos los formatos— pero no cuál se eligió ni lo
 * que sólo ese formato calcula. Al re-descargar, el generador no encontraba
 * `formato` y caía en el de siempre: una maestra de Inicial elegía el
 * globalizado, lo veía bien en la vista previa, y del historial le bajaba la
 * tabla de 6 columnas. Entregaba a su dirección un documento que nunca revisó.
 *
 * Se guarda en su propia columna (`pdcs.formato_salida`) y NO dentro de
 * `pdc_areas`, aunque Especial, Modular y Multigrado sí anidan ahí su payload:
 * `pdc_areas` tiene que seguir siendo un ARRAY para este nivel porque
 * `clonarPDC` y `evaluacion.js` lo recorren como tal, y porque `materiasDePDC()`
 * —y su gemela `materias_de_pdc()` en la base, que decide el cobro— cuentan sus
 * elementos.
 */

/** El de siempre: no hace falta recordar nada porque es al que se cae solo. */
const FORMATO_COMUN = 'periodos'

// Las cabeceras de la planificación por módulos de CEA no tienen columna en
// `pdcs`: sin guardarlas aquí, el facilitador bajaba su PDC del historial con
// el tema generador, el POA, el producto y el tiempo en blanco.
const CAMPOS_CEA = [
  'objetivoPOA',
  'objetivoHolisticoAnual',
  'actividadesPSP',
  'temaGenerador',
  'productoModulo',
  'tiempoModulo',
  'semestreTexto',
  'moduloTexto',
]
function datosCEA(d) {
  // Sólo CEA: en Regular el producto y el tiempo se derivan solos y llenarían
  // la columna de cada PDC sin que nadie los imprima.
  if (d?.nivel !== 'CEA') return {}
  return Object.fromEntries(
    CAMPOS_CEA.filter((k) => typeof d?.[k] === 'string' && d[k].trim()).map((k) => [k, d[k]]),
  )
}

/**
 * Lo que se persiste, a partir del payload que arma la página del PDC.
 * Devuelve `null` cuando no hay nada que recordar, para no ocupar la columna.
 */
export function formatoParaGuardar(d) {
  const id = d?.formato || (d?.esGlobalizado ? 'globalizado' : null)
  // La orientación también hay que recordarla: quien pidió su PDC apaisado
  // espera bajarlo apaisado del historial, aunque el formato sea el de siempre.
  const orientacion = d?.orientacion === 'horizontal' ? 'horizontal' : 'vertical'
  // Las actividades de fortalecimiento son del documento, no de un área: sin
  // esto, del historial bajaba el PDC sin su apartado.
  const fortalecimiento = Array.isArray(d?.fortalecimiento) ? d.fortalecimiento : []
  // Cada cuánto toma prueba (lib/frecuenciaPruebas.js): el Cuaderno la lee de aquí.
  const pruebas = esFrecuencia(d?.pruebas) ? d.pruebas : null
  const cea = datosCEA(d)
  const esElDeSiempre =
    (!id || id === FORMATO_COMUN) &&
    orientacion === 'vertical' &&
    !fortalecimiento.length &&
    !pruebas &&
    !Object.keys(cea).length
  if (esElDeSiempre) return null

  // El holístico viaja siempre: la fila lo guarda por área, no a nivel de
  // documento, y el globalizado lo imprime como «Objetivo holístico de nivel».
  const guardado = {
    id: id || FORMATO_COMUN,
    orientacion,
    objetivoHolistico: d.objetivoHolistico ?? '',
    ...(fortalecimiento.length ? { fortalecimiento } : {}),
    ...(pruebas ? { pruebas } : {}),
    ...cea,
  }

  if (!d.esGlobalizado) return guardado

  // Lo que sólo calcula el globalizado: la parrilla de 5 columnas se dibuja
  // desde `semanasGlobalizado`, que no es lo mismo que las `semanas` de compat.
  return {
    ...guardado,
    esGlobalizado: true,
    campos: d.campos ?? '',
    objetivoPeriodo: d.objetivoPeriodo ?? '',
    semanasGlobalizado: d.semanasGlobalizado ?? [],
    camposGlobalizado: d.camposGlobalizado ?? '',
  }
}

/**
 * Lo que hay que devolverle al generador al re-descargar. `id` vuelve como
 * `formato`, que es el nombre que lee `docxGenerator`.
 */
export function formatoGuardadoAlDocumento(formatoSalida) {
  if (!formatoSalida?.id) return {}
  const { id, ...resto } = formatoSalida
  return { formato: id, ...resto }
}
