import { FAMILIAS, familiaDeTema, guiasDelMes } from './guiasClase/index.js'
import { areaAFormato } from './pdcFormato.js'
import { cargaHorariaSemanal } from './cargaHoraria.js'
import { holisticoParaTemas } from './objetivoHolistico.js'
import { OBJETIVOS_HOLISTICOS } from '../constants/sep.js'
import { textoParalelos } from './cuadernoPDC.js'

/**
 * «Armar mi trimestre» (pedido del usuario, 08-10-2026): en vez de crear los
 * PDC uno por uno y pelear con las advertencias del cuaderno, el maestro elige
 * los DEPORTES del trimestre (2 o 3: voleibol, básquet, futsal, ajedrez…) y la
 * app arma sola los PDC que faltan, repartidos en los 3 meses, con los temas del
 * catálogo que casan con las guías de clase de cada mes. Así el cuaderno sale
 * con guías, cuadernillo, evaluaciones y final sin advertencias.
 *
 * Decisiones del usuario (08-10-2026): se cobra como hoy (cada PDC, al
 * guardarse); sólo se llenan los PDC que faltan; los meses se reparten solos;
 * los deportes se eligen por grado.
 */

const GUIAS_POR_MES = 4
// Lo que no es un deporte del trimestre: la feria cierra el año y los juegos y
// las capacidades acompañan; aquí se elige qué deporte se trabaja cada mes.
const NO_SON_DEPORTE = new Set(['feria', 'juegos', 'capacidades'])

const gradoNum = (grado) => Number(String(grado ?? '').match(/\d+/)?.[0]) || 0

/** Los deportes con guías para un grado: [{ id, nombre, meses }]. */
export function deportesDelGrado({ area, grado }) {
  const g = gradoNum(grado)
  return FAMILIAS.filter(
    (f) => f.deporte !== false && !NO_SON_DEPORTE.has(f.id) && f.area.test(area ?? '') && (f.guias?.[g]?.length ?? 0) >= GUIAS_POR_MES,
  ).map((f) => ({ id: f.id, nombre: f.nombre, meses: Math.floor(f.guias[g].length / GUIAS_POR_MES) }))
}

// Cuántos deportes por trimestre (decisión del usuario, 08-10-2026): de 2 a 4,
// con 3 sugerido. La norma trae 3 contenidos por trimestre en Ed. Física de 4°
// a 6° (Planes y Programas 2023), y con 2 períodos por semana hay unas 12
// clases: 3 deportes son 4 clases cada uno. Con 4, cada uno queda en 3 o en 2
// clases, que sirven para conocerlo, no para aprenderlo (unidades de 6 sesiones
// o menos son de iniciación). Más de 4 deja deportes de una sola clase.
export const MAX_DEPORTES = 4
export const DEPORTES_SUGERIDOS = 3

/**
 * Qué va en cada PDC que falta: uno o dos deportes, con qué mes de sus guías y
 * qué guías de ese mes (las 4, o 2 cuando el PDC lo comparten dos deportes).
 *
 * @param elegidos  ids de los deportes, en el orden en que el maestro los marcó
 * @param faltan    los números de PDC que faltan, p. ej. [2, 3]
 * @param deportes  los de `deportesDelGrado` (cuántos meses tiene cada uno)
 * @param usados    meses ya trabajados en los PDC que existen: Set de «voleibol:0»
 * @returns [{ num, partes: [{ deporte, mes, guias: [0..3] }] }]
 *          `mes` es 0 para el 1.º mes de guías, 1 para el 2.º
 */
export function repartirMeses({ elegidos = [], faltan = [], deportes = [], usados = new Set() }) {
  const meses = (id) => deportes.find((d) => d.id === id)?.meses ?? 0
  // Los meses que todavía puede dar cada deporte, sin los ya trabajados.
  const libres = Object.fromEntries(
    elegidos.map((id) => [id, Array.from({ length: meses(id) }, (_, m) => m).filter((m) => !usados.has(`${id}:${m}`))]),
  )
  // Cada PDC admite a lo más 2 deportes: más de eso no entra.
  const cola = elegidos.filter((id) => libres[id].length).slice(0, 2 * faltan.length)
  if (!cola.length || !faltan.length) return []
  const TODAS = [0, 1, 2, 3]
  const n = faltan.length
  if (cola.length > n) {
    // Más deportes que PDC: los primeros llevan un PDC entero; los últimos se
    // reparten de a dos, 2 semanas cada uno (sus 2 primeras guías).
    const solos = 2 * n - cola.length
    const plan = []
    cola.slice(0, solos).forEach((id) => plan.push([{ deporte: id, mes: libres[id][0], guias: TODAS }]))
    const pares = cola.slice(solos)
    for (let k = 0; k < pares.length; k += 2)
      plan.push(pares.slice(k, k + 2).map((id) => ({ deporte: id, mes: libres[id][0], guias: [0, 1] })))
    return plan.map((partes, i) => ({ num: faltan[i], partes }))
  }
  // Un mes por deporte, en orden; si sobran PDC, el deporte con más meses libres
  // (vóley o básquet) se lleva el siguiente, y así hasta llenar.
  const plan = []
  const tomar = (id) => plan.push({ deporte: id, mes: libres[id].shift(), guias: TODAS })
  for (const id of cola) if (plan.length < n) tomar(id)
  while (plan.length < n) {
    const conMas = [...cola].sort((a, b) => libres[b].length - libres[a].length)[0]
    if (!conMas || !libres[conMas].length) break
    // Su 2.º mes va justo después del 1.º: el deporte no se corta a la mitad.
    const despues = plan.findLastIndex((p) => p.deporte === conMas)
    plan.splice(despues + 1, 0, { deporte: conMas, mes: libres[conMas].shift(), guias: TODAS })
  }
  return plan.slice(0, n).map((p, i) => ({ num: faltan[i], partes: [p] }))
}

/**
 * Los meses de guías ya trabajados en los PDC que existen: así, si el PDC 1 ya
 * es el 1.º mes de vóley, el que falta toma el 2.º y no lo repite.
 */
export function mesesUsados({ pdcs = [], area, grado }) {
  const usados = new Set()
  for (const pdc of pdcs.filter(Boolean)) {
    const temas = temasDelPdc(pdc, area)
    const guias = guiasDelMes({ clases: temas.map((tema) => ({ tema })), area, grado })
    for (const g of guias.filter(Boolean)) {
      const lista = FAMILIAS.find((f) => f.id === g.familiaId)?.guias?.[gradoNum(grado)] ?? []
      const i = lista.findIndex((x) => x.id === g.id)
      if (i >= 0) usados.add(`${g.familiaId}:${Math.floor(i / GUIAS_POR_MES)}`)
    }
  }
  return usados
}

function temasDelPdc(pdc, area) {
  const areas = Array.isArray(pdc?.pdc_areas) ? pdc.pdc_areas : []
  const delArea = areas.find((a) => a?.area === area) ?? areas[0]
  return (delArea?.semanas ?? pdc?.semanas ?? []).map((s) => s?.contenido).filter(Boolean)
}

/**
 * Los temas del catálogo para un mes de un deporte (o para algunas de sus
 * guías, cuando comparte el PDC con otro deporte): uno por guía, el que casa
 * con ella (así cada clase del PDC tiene su guía, su cuadernillo y su
 * evaluación). Se prefiere el que tiene secuencia propia.
 *
 * @param catalogo los contenidos del grado (de cualquier trimestre)
 */
export function temasDelMes({ deporte, mes, catalogo = [], area, grado, guias: cuales = [0, 1, 2, 3] }) {
  const g = gradoNum(grado)
  const familia = FAMILIAS.find((f) => f.id === deporte)
  const delMes = (familia?.guias?.[g] ?? []).slice(mes * GUIAS_POR_MES, (mes + 1) * GUIAS_POR_MES)
  const guias = delMes.filter((_, i) => cuales.includes(i))
  const delDeporte = catalogo.filter((c) => familiaDeTema({ area, grado: g, tema: c.titulo })?.id === deporte)
  const usados = new Set()
  const temas = []
  // Cuántas guías del mes reconocen un tema: «Mini baloncesto: pase, recepción
  // y dribling» casa con la de dribling, la de pase y la del partido. Cada guía
  // toma el tema MÁS SUYO (el que menos guías reconocen); si no, la clase de
  // dribling se quedaba con el de pase y recepción.
  const cuantas = (c) => delMes.filter((x) => x.tema.test(c.titulo ?? '')).length
  for (const guia of guias) {
    const casan = delDeporte
      .filter((c) => !usados.has(c.id) && guia.tema.test(c.titulo ?? ''))
      .map((c, orden) => ({ c, orden }))
      .sort((a, b) => cuantas(a.c) - cuantas(b.c) || Number(b.c.tiene_secuencia) - Number(a.c.tiene_secuencia) || a.orden - b.orden)
    const elegido = casan[0]?.c
    if (!elegido) continue
    usados.add(elegido.id)
    temas.push(elegido)
  }
  // Si a alguna guía no le tocó tema (Ajedrez de 4° trae 3 para 4 guías), se
  // completa con el de otra guía del mismo mes: un deporte que comparte el PDC
  // no se queda con 1 tema y el otro con 3.
  for (const guia of delMes.filter((_, i) => !cuales.includes(i))) {
    if (temas.length >= guias.length) break
    const extra = delDeporte.find((c) => !usados.has(c.id) && guia.tema.test(c.titulo ?? ''))
    if (!extra) continue
    usados.add(extra.id)
    temas.push(extra)
  }
  return temas
}

/** El grado como va en el documento: «4°» o «4° A, B y C» para los paralelos juntos. */
export function gradoDelDocumento(cursos = []) {
  const grado = `${gradoNum(cursos[0]?.grade)}°`
  const paralelos = cursos.map((c) => String(c.parallel ?? '').trim()).filter(Boolean)
  return paralelos.length ? `${grado} ${textoParalelos(paralelos)}` : grado
}

/**
 * La fila de `pdcs` de un PDC armado, igual que la que guarda «Nuevo PDC»
 * (construirPayloadGuardado): mismo formato, mismos criterios por carga
 * horaria, mismo objetivo holístico especializado en los temas.
 *
 * @param sugerida  lo que devuelve autoCompletarPorTemas para esos temas
 * @param formatoPrevio el formato_salida del último PDC del maestro (su gusto)
 */
export function filaDelPdc({ userId, cursos, area, trimestre, num, temas, sugerida, fechas = {}, config = {}, formatoPrevio = null }) {
  const nivel = 'Primaria'
  const grado = `${gradoNum(cursos[0]?.grade)}°`
  const periodos = cargaHorariaSemanal({ nivel, area, grado }) ?? null
  const base = sugerida.objetivoHolistico || OBJETIVOS_HOLISTICOS[nivel] || ''
  const objetivoHolistico = holisticoParaTemas(base, temas.map((t) => t.titulo).filter(Boolean))
  const areaPlan = {
    area,
    temas,
    temasElegidos: true,
    objetivo: sugerida.objetivo,
    objetivoHolistico,
    periodos,
    semanas: sugerida.semanas,
  }
  const formato = areaAFormato(areaPlan, { nivel, grado, periodosSemana: periodos })
  return {
    user_id: userId,
    nivel,
    area,
    grado: gradoDelDocumento(cursos),
    trimestre: Number(trimestre),
    num_pdc: Number(num),
    periodos_semana: Number(periodos) || 2,
    fecha_inicio: fechas.desde || null,
    fecha_fin: fechas.hasta || null,
    distrito: config.distrito ?? '',
    unidad_educativa: config.institucion ?? '',
    director: config.director ?? '',
    maestro: config.maestro ?? '',
    objetivo_aprendizaje: formato.objetivoAprendizaje,
    semanas: formato.semanas,
    criterios: formato.criterios,
    adaptaciones: null,
    texto_generado: '',
    origen: 'catalogo',
    pdc_areas: [formato],
    // El formato y la orientación que el maestro ya usa; el holístico, el nuevo.
    formato_salida: formatoPrevio?.id ? { ...formatoPrevio, objetivoHolistico } : null,
  }
}

// Como los dice el maestro (el catálogo dice «Baloncesto» y «Fútbol»).
const NOMBRE_DEPORTE = { baloncesto: 'Básquet', futbol: 'Fútbol / futsal' }

/** El nombre de un deporte para mostrar. */
export const nombreDeporte = (id) => NOMBRE_DEPORTE[id] ?? FAMILIAS.find((f) => f.id === id)?.nombre ?? id

/**
 * Qué lleva un PDC del reparto, en palabras: «Voleibol (1.er mes)» o
 * «Fútbol / futsal (2 semanas) + Ajedrez (2 semanas)».
 * @param meses  cuántos meses de guías tiene cada deporte ({ voleibol: 2, … })
 */
export function describirPdc(partes = [], meses = {}) {
  return partes
    .map((x) =>
      x.guias?.length < 4
        ? `${nombreDeporte(x.deporte)} (2 semanas)`
        : `${nombreDeporte(x.deporte)}${(meses[x.deporte] ?? 1) > 1 ? ` (${x.mes === 0 ? '1.er mes' : '2.º mes'})` : ''}`,
    )
    .join(' + ')
}
