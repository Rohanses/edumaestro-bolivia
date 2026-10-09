import { adaptacionesDelCuaderno, pdcCubre } from './neeCuaderno.js'

/**
 * Las adaptaciones de los PDC, gestionadas desde el cuaderno (pedido del
 * usuario, 09-10-2026: «las adaptaciones me mandan otra vez fuera del cuaderno;
 * quiero que se gestione ahí mismo»). Es lo mismo que hace «Agregarlas a este
 * PDC» en el editor —el banco oficial por necesidad y área, sin nombres—, pero
 * para todos los PDC del trimestre a la vez y actualizando cada PDC en su
 * lugar: no crea otro ni cobra.
 */

/** Una fila vacía de adaptación significativa, con los campos de la guía 2026 (§8). */
export const estudianteVacio = () => ({
  contenido: '',
  tipo: '',
  // Visual, auditiva… o dislexia, discalculia…: sin él las barreras de todos los
  // subtipos se mezclaban (braille y lengua de señas para el mismo estudiante).
  subtipo: '',
  tipoOtro: '',
  adaptacion: '',
  criterio: '',
  barrera: '',
  momento: '',
  responsable: '',
  indicador: '',
})

/** Los temas de un PDC guardado, una línea por tema (como los guarda el editor). */
export function temasDelPdcGuardado(pdc, area) {
  const areas = Array.isArray(pdc?.pdc_areas) ? pdc.pdc_areas : []
  const delArea = areas.filter((a) => !area || a?.area === area)
  return [...new Set((delArea.length ? delArea : areas).flatMap((a) => a?.semanas ?? []).map((s) => tituloDe(s?.contenido)).filter(Boolean))].join('\n')
}

const tituloDe = (contenido) =>
  String(typeof contenido === 'string' ? contenido : (contenido?.titulo ?? ''))
    .split('\n')
    .map((l) => l.trim())
    .find(Boolean) ?? ''

/**
 * Lo que le falta a un PDC: las necesidades de sus cursos que todavía no cubre,
 * armadas desde el banco. null si ya las cubre todas.
 *
 * @param necesidades las de `necesidadesParaPdc` para ESE PDC
 */
export function propuestaParaPdc({ pdc, necesidades = [], banco = [], area }) {
  const nuevas = necesidades.filter((n) => !pdcCubre(pdc, n))
  if (!nuevas.length) return null
  const { general, significativas } = adaptacionesDelCuaderno(nuevas, {
    banco,
    temas: temasDelPdcGuardado(pdc, area),
    vacio: estudianteVacio,
    areas: area ? [area] : [],
  })
  return { general, significativas, cuantos: nuevas.length }
}

/** Las adaptaciones del PDC con lo propuesto agregado (sin tocar lo que ya tenía). */
export function unirAdaptaciones(actual, propuesta) {
  const a = actual ?? { general: '', significativas: [] }
  if (!propuesta) return a
  return {
    ...a,
    general: [String(a.general ?? '').trim(), String(propuesta.general ?? '').trim()].filter(Boolean).join('\n'),
    significativas: [...(a.significativas ?? []), ...(propuesta.significativas ?? [])],
    delCuaderno: true,
  }
}

/**
 * Nivel, grado y paralelo de un PDC guardado, como los pide `necesidadesParaPdc`:
 * la fila guarda «4° A, B y C» junto en `grado`. Sin separarlo, el PDC de 4° A
 * tomaba las necesidades de todos los 4°.
 */
export function cursoDelPdcGuardado(pdc) {
  const [grado = '', ...resto] = String(pdc?.grado ?? '').trim().split(/\s+/)
  return { nivel: pdc?.nivel ?? '', grado, paralelo: resto.join(' ') }
}
