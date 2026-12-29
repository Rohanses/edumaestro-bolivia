import { areasDelPlan } from './areasDelPlan.js'
import { aISO, desdeISO } from './calendarioEscolar.js'
import { normalizeText } from './sieParser.js'
import { cierreDeMomentos } from './sentido/cierreEnCuaderno.js'

/**
 * El cuaderno pedagógico conectado a los PDC del maestro.
 *
 * POR QUÉ. El Art. 6 de la RM 0001/2026 hace del cuaderno «el único instrumento
 * donde se registrará el avance de contenidos, criterios de evaluación,
 * programación de evaluaciones y resultados». Esos contenidos y criterios ya
 * están en los PDC que el maestro armó en la app —tres por trimestre, uno por
 * mes—, pero el cuaderno los pedía otra vez a mano: el tema del día en blanco,
 * el avance en filas vacías y la evaluación con columnas genéricas.
 *
 * Aquí se decide, sin tocar la pantalla ni los archivos: qué PDC corresponde a
 * cada curso y trimestre, en qué PDC y semana cae cada fecha de clase, y qué
 * criterios se califican.
 */

/** RM 0001/2026: Ser 10 · Saber 45 · Hacer 40 · Autoevaluación 5. */
export const PESOS = { ser: 10, saber: 45, hacer: 40, autoevaluacion: 5 }

/**
 * Cada criterio se califica SOBRE EL PUNTAJE DE SU DIMENSIÓN: un criterio de Ser
 * sobre 10, uno de Saber sobre 45, uno de Hacer sobre 40, y la dimensión es el
 * promedio. Así lo llevan los registros reales de las unidades educativas (el
 * usuario compartió el suyo, 2026-09-13) y así lo pidió; antes se calificaba de
 * 1 a 10 y la app convertía.
 */

/** Reglamento de Evaluación del Desarrollo Curricular, Art. 50 y 57. */
export const ESCALA_CUALITATIVA = [
  { sigla: 'ED', nombre: 'En desarrollo', desde: 0, hasta: 50 },
  { sigla: 'DA', nombre: 'Desarrollo aceptable', desde: 51, hasta: 68 },
  { sigla: 'DO', nombre: 'Desarrollo óptimo', desde: 69, hasta: 84 },
  { sigla: 'DP', nombre: 'Desarrollo pleno', desde: 85, hasta: 100 },
]

/**
 * ¿Este curso se evalúa SIN puntaje? En Educación Inicial la evaluación es sólo
 * cualitativa (Reglamento de Evaluación; Libreta Escolar Electrónica). El PDC de
 * Inicial ya lo respetaba; el cuaderno le armaba el registro de Primaria, con
 * Ser 10 · Saber 45 · Hacer 40 (análisis de evaluación, 28-09-2026).
 */
export const evaluacionCualitativa = (curso) => /inicial/i.test(String(curso?.level ?? ''))

export const valoracionCualitativa = (nota) => {
  if (nota === null || nota === undefined || nota === '' || Number.isNaN(Number(nota))) return ''
  const n = Math.round(Number(nota))
  return (ESCALA_CUALITATIVA.find((e) => n <= e.hasta) ?? ESCALA_CUALITATIVA.at(-1)).sigla
}

/** La misma escala como fórmula de Excel sobre la celda de la nota. */
export const formulaValoracion = (celda) =>
  `IF(${celda}="","",IF(${celda}<=50,"ED",IF(${celda}<=68,"DA",IF(${celda}<=84,"DO","DP"))))`

/** El puntaje de una dimensión: el promedio de sus criterios, redondeado y sin pasar su peso. */
export function puntajeDimension(notas = [], peso) {
  const validas = notas.map(Number).filter((n) => Number.isFinite(n) && n > 0)
  if (!validas.length) return null
  const promedio = validas.reduce((a, b) => a + b, 0) / validas.length
  return Math.min(Math.round(promedio), peso)
}

/** Cómo se explica la calificación, igual en la app, el Excel y el PDF. */
export const EXPLICACION_CALIFICACION =
  'El SER empieza con Asistencia (se calcula sola: la licencia no descuenta, cada falta sin licencia sí, y 3 retrasos cuentan como una falta) y Participación, las dos sobre 10. Cada criterio se califica sobre el puntaje de su dimensión: los de Ser sobre 10, los de Saber sobre 45 y los de Hacer sobre 40. La nota de cada dimensión es el promedio de sus criterios (por ejemplo, 45 y 40 en Saber dan 43). La autoevaluación va sobre 5 y la nota trimestral es la suma, sobre 100. Valoración: ED hasta 50 · DA de 51 a 68 · DO de 69 a 84 · DP de 85 a 100.'

const sinTildes = (s) =>
  normalizeText(s)
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .toLowerCase()

const numeroGrado = (g) => String(g ?? '').match(/\d{1,2}/)?.[0] ?? ''
/**
 * Los paralelos de un PDC: «4° A» → [A]; «4° A, B y C» → [A, B, C]; «4°» → [].
 * Un PDC sirve para todos los paralelos que nombra, o para todos si no nombra
 * ninguno (pedido del usuario, 05-10-2026: «se avanza lo mismo con los tres
 * paralelos; lo único diferente son las notas y las asistencias»).
 */
export function paralelosDe(g) {
  const resto = String(g ?? '').replace(/^\D*\d{1,2}\s*[°º]?\s*/, '')
  return [
    ...new Set(
      resto
        .split(/\s*(?:,|;|\/|\s+y\s+|\s+e\s+|\s+)\s*/)
        .map((x) => x.trim().toUpperCase())
        .filter((x) => /^[A-Z]$/.test(x)),
    ),
  ]
}
/** «A», «A y B», «A, B y C»: como se escriben varios paralelos. */
export function textoParalelos(lista = []) {
  if (lista.length <= 1) return lista.join('')
  return `${lista.slice(0, -1).join(', ')} y ${lista.at(-1)}`
}
const paraleloDe = (g) => paralelosDe(g).join(', ')

/** El nivel del SIE («Secundaria Comunitaria Productiva») frente al del PDC («Secundaria», «BTH»…). */
export function mismoNivel(nivelPdc, nivelCurso) {
  const p = sinTildes(nivelPdc)
  const c = sinTildes(nivelCurso)
  if (!p || !c) return true
  if (c.includes(p)) return true
  if (p === 'bth') return c.includes('secundaria')
  if (p === 'multigrado') return c.includes('primaria')
  return false
}

const numeroTrimestre = (periodoId) => Number(String(periodoId ?? '').match(/\d+/)?.[0]) || null

const nombreArea = (s) => sinTildes(s).replace(/\s+/g, ' ').trim()

/**
 * Cómo coincide el área del PDC con la del cuaderno: 'exacta', 'parecida' o null.
 *
 * POR QUÉ ADMITE PARECIDAS. El nombre lo escribe el catálogo de cada nivel y el
 * maestro ve otro en su cuaderno: «Educación Física» y «Educación Física y
 * Deportes», «Comunicación y Lenguaje» y «Comunicación y Lenguajes». Con
 * igualdad exacta esos PDC no aparecían y el maestro no entendía por qué.
 * Sólo cuenta si un nombre EMPIEZA por el otro, para no juntar «Ciencias
 * Sociales» con «Ciencias Naturales»; la pantalla avisa cuando fue por parecido.
 */
export function coincidenciaArea(pdc, area) {
  const objetivo = nombreArea(area)
  const nombres = areasDelPlan(pdc).map((a) => nombreArea(a?.area)).filter(Boolean)
  if (!objetivo) return nombres.length === 1 ? 'exacta' : null
  if (nombres.some((n) => n === objetivo)) return 'exacta'
  if (nombres.some((n) => n.startsWith(objetivo) || objetivo.startsWith(n))) return 'parecida'
  return null
}

/** El área del PDC que corresponde al cuaderno (o la única, si el PDC tiene una). */
export function areaDelPDC(pdc, area) {
  const areas = areasDelPlan(pdc)
  if (!area) return areas.length === 1 ? areas[0] : null
  const objetivo = nombreArea(area)
  return (
    areas.find((a) => nombreArea(a?.area) === objetivo) ??
    areas.find((a) => {
      const n = nombreArea(a?.area)
      return n && (n.startsWith(objetivo) || objetivo.startsWith(n))
    }) ??
    null
  )
}

/**
 * ¿El PDC salió vacío para esta área? Ninguna semana tiene tema ni actividad y no
 * trae criterios. Pasa cuando se guardó sin pulsar «Armar mi plan» (el usuario
 * tenía así su PDC 2 de 4°): en el cuaderno dejaba el avance y los criterios en
 * blanco sin que nada lo advirtiera.
 */
export function pdcVacio(pdc, area) {
  if (!pdc) return false
  const a = areaDelPDC(pdc, area)
  if (!a) return true
  const conSemana = (a.semanas ?? []).some((s) => tituloContenido(s?.contenido) || String(s?.momentos ?? '').trim())
  const conCriterios = ['ser', 'saber', 'hacer'].some((d) => (a.criterios?.[d] ?? []).some((c) => normalizeText(typeof c === 'string' ? c : c?.texto)))
  return !conSemana && !conCriterios
}

/**
 * Los PDC de un curso en un trimestre, por N° (el más reciente si el mismo N°
 * se guardó varias veces). Coinciden nivel, grado, trimestre y área; el
 * paralelo sólo cuenta si el PDC lo lleva escrito.
 *
 * Si a un N° le falta PDC pero otro paralelo del mismo grado lo tiene, se usa
 * ése y queda marcado con `deParalelo`: quien dicta la misma área en 4° A, B y C
 * arma un PDC para el grado (caso real: sólo tenía «4° C»), no uno por paralelo.
 *
 * Un PDC vacío sólo se elige si no hay otro con contenido para ese N°: primero
 * los llenos (propios, luego de otro paralelo), después los vacíos.
 */
export function pdcsDelCurso(pdcs = [], curso, { periodoId, area }) {
  const trimestre = numeroTrimestre(periodoId)
  const porNumero = { 1: null, 2: null, 3: null }
  const miParalelo = String(curso?.parallel ?? '').toUpperCase()
  const delGrado = pdcs
    .filter(
      (p) =>
        Number(p.trimestre) === trimestre &&
        mismoNivel(p.nivel, curso?.level) &&
        numeroGrado(p.grado) === numeroGrado(curso?.grade) &&
        areaDelPDC(p, area),
    )
    .sort((a, b) => String(b.created_at).localeCompare(String(a.created_at)))
  // Propio si no nombra paralelo o si el del curso está entre los que nombra.
  const propio = (p) => {
    const suyos = paralelosDe(p.grado)
    return !suyos.length || !miParalelo || suyos.includes(miParalelo)
  }
  const lleno = (p) => !pdcVacio(p, area)
  const tandas = [
    delGrado.filter((p) => propio(p) && lleno(p)),
    delGrado.filter((p) => !propio(p) && lleno(p)),
    delGrado.filter((p) => propio(p) && !lleno(p)),
    delGrado.filter((p) => !propio(p) && !lleno(p)),
  ]
  for (const tanda of tandas) {
    for (const p of tanda) {
      const n = Number(p.num_pdc)
      if (n in porNumero && !porNumero[n]) porNumero[n] = propio(p) ? p : { ...p, deParalelo: paraleloDe(p.grado) }
    }
  }
  return porNumero
}

/** Las áreas que aparecen en los PDC de un curso (para elegir de qué área es el cuaderno). */
export function areasEnPDCs(pdcs = [], curso) {
  const nombres = new Map()
  for (const p of pdcs) {
    if (!mismoNivel(p.nivel, curso?.level) || numeroGrado(p.grado) !== numeroGrado(curso?.grade)) continue
    for (const a of areasDelPlan(p)) if (a?.area) nombres.set(sinTildes(a.area), a.area)
  }
  return [...nombres.values()]
}

const dias = (a, b) => Math.round((desdeISO(b) - desdeISO(a)) / 86400000)
const sumar = (iso, n) => {
  const d = desdeISO(iso)
  return aISO(new Date(d.getFullYear(), d.getMonth(), d.getDate() + n))
}

/**
 * Parte el trimestre en tramos de PDC y semana. Cada PDC ocupa un tercio del
 * trimestre, salvo que traiga fechas propias creíbles (dentro del trimestre y de
 * hasta 45 días: hay PDC guardados con las fechas del trimestre entero). Cada
 * tramo de PDC se reparte en sus 4 semanas.
 */
export function tramosDelTrimestre({ inicio, fin }, porNumero = {}) {
  if (!desdeISO(inicio) || !desdeISO(fin) || fin < inicio) return []
  const total = dias(inicio, fin) + 1
  const tramos = []
  for (const num of [1, 2, 3]) {
    let desde = sumar(inicio, Math.floor(((num - 1) * total) / 3))
    let hasta = num === 3 ? fin : sumar(inicio, Math.floor((num * total) / 3) - 1)
    const p = porNumero[num]
    const propias =
      p?.fecha_inicio && p?.fecha_fin && p.fecha_inicio >= inicio && p.fecha_fin <= fin && p.fecha_fin >= p.fecha_inicio
    if (propias && dias(p.fecha_inicio, p.fecha_fin) <= 45) {
      desde = p.fecha_inicio
      hasta = p.fecha_fin
    }
    const largo = dias(desde, hasta) + 1
    for (let s = 1; s <= 4; s += 1) {
      tramos.push({
        num,
        semana: s,
        desde: sumar(desde, Math.floor(((s - 1) * largo) / 4)),
        hasta: s === 4 ? hasta : sumar(desde, Math.floor((s * largo) / 4) - 1),
      })
    }
  }
  return tramos
}

/**
 * Los 12 tramos (3 PDC × 4 semanas) repartidos por CLASES, no por días del
 * calendario. Decisión del usuario (22-09-2026): el reparto por días daba la
 * semana equivocada a quien tiene feriados o clases salteadas. Con 13 clases en
 * el trimestre, las 12 semanas reciben 1 clase y una recibe 2; con menos de 12
 * clases, algunas semanas quedan sin fecha (y eso se ve en el avance).
 */
export function tramosPorClases(fechas = []) {
  const n = fechas.length
  // Cada clase cae en su semana por posición: la primera clase SIEMPRE es la
  // semana 1 del PDC 1, aunque haya menos clases que semanas.
  const porTramo = Array.from({ length: 12 }, () => [])
  fechas.forEach((f, i) => porTramo[Math.min(11, Math.floor((i * 12) / Math.max(n, 1)))].push(f))
  const tramos = []
  for (let k = 0; k < 12; k += 1) {
    const propias = porTramo[k]
    tramos.push({
      num: Math.floor(k / 4) + 1,
      semana: (k % 4) + 1,
      fechas: propias,
      desde: propias[0] ?? '',
      hasta: propias.at(-1) ?? '',
    })
  }
  return tramos
}

/** La primera línea del contenido, sin viñetas: lo que cabe arriba de una fecha. */
export const tituloContenido = (contenido) =>
  String(typeof contenido === 'string' ? contenido : (contenido?.titulo ?? ''))
    .split('\n')
    .map((l) => l.replace(/^[\s•\-*]+/, '').trim())
    .find(Boolean) ?? ''

/** Lo que sigue al título de un contenido del PDC: su descripción, en una línea. */
export const descripcionContenido = (contenido) =>
  String(typeof contenido === 'string' ? contenido : (contenido?.descripcion ?? ''))
    .split('\n')
    .slice(typeof contenido === 'string' ? 1 : 0)
    .map((l) => l.replace(/^[\s•\-*]+/, '').trim())
    .filter(Boolean)
    .join(' ')

const primeraOracion = (texto, max = 180) => {
  const limpio = String(texto ?? '')
    .split('\n')
    .map((l) => l.replace(/^[\s•\-*]+/, '').trim())
    .find(Boolean) ?? ''
  return limpio.length > max ? `${limpio.slice(0, max - 1)}…` : limpio
}

/**
 * Todo lo que el cuaderno necesita de los PDC de un curso en un trimestre.
 * `null` si el curso no tiene ningún PDC ese trimestre.
 */
export function planDelTrimestre({ pdcs, curso, periodoId, rango, fechas = [], area, elegidos }) {
  const porNumero = elegidos ?? pdcsDelCurso(pdcs, curso, { periodoId, area })
  if (![1, 2, 3].some((n) => porNumero[n])) return null
  // Con las clases a la vista, el reparto va por clases; sin ellas (la pantalla
  // pregunta antes de tener el calendario), por días del trimestre.
  const tramos = fechas.length ? tramosPorClases(fechas) : tramosDelTrimestre(rango ?? {}, porNumero)

  const semanaDe = (num, semana) => areaDelPDC(porNumero[num], area)?.semanas?.[semana - 1] ?? null

  const avance = tramos.map((t) => {
    const pdc = porNumero[t.num]
    const a = areaDelPDC(pdc, area)
    const sem = semanaDe(t.num, t.semana)
    return {
      ...t,
      // Un PDC vacío cuenta como por armar: su avance saldría en blanco.
      tienePdc: Boolean(pdc) && !pdcVacio(pdc, area),
      contenido: pdc ? tituloContenido(sem?.contenido) : '',
      descripcion: pdc ? descripcionContenido(sem?.contenido) : '',
      objetivo: primeraOracion(a?.objetivoAprendizaje ?? pdc?.objetivo_aprendizaje, 160),
      actividad: pdc ? primeraOracion(sem?.momentos, 180) : '',
      // La escritura «Y a mí, ¿para qué me sirve?» de esa semana, si la trae
      // (lib/sentido/cierreEnCuaderno.js): el Cuaderno ofrece registrarla.
      cierre: pdc ? cierreDeMomentos(sem?.momentos) : null,
    }
  })

  const temaPorFecha = {}
  for (const f of fechas) {
    const t = avance.find((x) => (x.fechas ? x.fechas.includes(f) : f >= x.desde && f <= x.hasta))
    if (t?.contenido) temaPorFecha[f] = { num: t.num, semana: t.semana, tema: t.contenido }
  }

  const criterios = { ser: [], saber: [], hacer: [] }
  // Qué criterios tiene CADA PDC (posiciones en `criterios`), aunque el texto se
  // repita entre PDC. Antes un criterio repetido —el mismo de Ser en el PDC 1 y
  // el 2, lo más común— quedaba sólo como del 1, y las notas de ese criterio en
  // las clases del 2 no entraban al registro (auditoría del 02-10-2026).
  const porPdc = { 1: { ser: [], saber: [], hacer: [] }, 2: { ser: [], saber: [], hacer: [] }, 3: { ser: [], saber: [], hacer: [] } }
  for (const num of [1, 2, 3]) {
    const a = areaDelPDC(porNumero[num], area)
    for (const dim of Object.keys(criterios)) {
      for (const texto of a?.criterios?.[dim] ?? []) {
        const t = normalizeText(typeof texto === 'string' ? texto : texto?.texto)
        if (!t) continue
        let i = criterios[dim].findIndex((c) => c.texto === t)
        if (i < 0) i = criterios[dim].push({ num, texto: t }) - 1
        if (!porPdc[num][dim].includes(i)) porPdc[num][dim].push(i)
      }
    }
  }

  return {
    porNumero,
    faltan: [1, 2, 3].filter((n) => !porNumero[n] || pdcVacio(porNumero[n], area)),
    avance,
    temaPorFecha,
    criterios,
    porPdc,
    totalCriterios: criterios.ser.length + criterios.saber.length + criterios.hacer.length,
  }
}

/**
 * Los criterios de UN PDC en una dimensión, con su posición en el registro
 * del trimestre: también los que repite de otro PDC (ver `porPdc`).
 * @returns [{ i, num, texto }]
 */
export function criteriosDelPdc(plan, num, dim) {
  const lista = plan?.criterios?.[dim] ?? []
  const indices = plan?.porPdc?.[num]?.[dim]
  if (!indices) return lista.map((c, i) => ({ ...c, i })).filter((c) => c.num === num)
  return indices.map((i) => ({ ...lista[i], i }))
}

/**
 * El campo de saberes del área, para la cabecera del registro. El mapa de
 * `constants/especial.js` sólo trae los nombres del Currículo Base de Primaria;
 * las áreas de Secundaria (Física, Química, Lengua Extranjera…) se reconocen por
 * sus palabras. '' si no se reconoce: la cabecera deja la línea para escribirlo.
 */
const CAMPOS_POR_PALABRA = [
  [/cosmovision|filosof|psicolog|valores|espiritualidad|religion|cosmos/, 'Cosmos y Pensamiento'],
  [/matematic|tecnic|tecnolog|informatic|ciencia tecnologia/, 'Ciencia Tecnología y Producción'],
  // «Educación Física» antes que «Física»: la de Secundaria es Vida Tierra Territorio.
  [/educacion fisica|deport/, 'Comunidad y Sociedad'],
  [/naturales|biolog|geograf|fisica|quimic|vida tierra/, 'Vida Tierra Territorio'],
  [/comunica|lengua|literatura|sociales|historia|artes|plastic|musica|educacion fisica|deport|comunidad y sociedad/, 'Comunidad y Sociedad'],
]

export function campoDelArea(area) {
  const a = sinTildes(area)
  if (!a) return ''
  return CAMPOS_POR_PALABRA.find(([re]) => re.test(a))?.[1] ?? ''
}

/**
 * Las dos primeras columnas del SER, antes de los criterios de Ser de los PDC.
 *
 * POR QUÉ. El Reglamento de Evaluación dice que la asistencia «será parte de la
 * valoración» (Art. 26) y los cuadernos reales ponen «Asistencia a clases» como
 * primera columna del SER. La participación era del DECIDIR (Art. 29 II), que la
 * RM 0001/2026 juntó con el SER en sus 10 puntos. Lo pidió el usuario (14-09-2026):
 * los criterios de los PDC se quedan, estas dos se agregan delante.
 */
export const COLUMNAS_FIJAS_SER = [
  { clave: 'asistencia', etiqueta: 'ASISTENCIA', texto: 'Asistencia y puntualidad (L no descuenta · 3 R = 1 F)' },
  { clave: 'participacion', etiqueta: 'PARTICIPACIÓN', texto: 'Participación en clase' },
]

/**
 * La asistencia sobre 10. La licencia no descuenta (falta justificada, Art. 26.III),
 * cada falta sin licencia descuenta una clase y cada 3 retrasos cuentan como una
 * falta (regla acordada con el usuario). Sobre las clases registradas.
 */
export function puntajeAsistencia({ clases = 0, faltas = 0, retrasos = 0 } = {}) {
  const n = Number(clases) || 0
  if (n <= 0) return null
  const descuento = (Number(faltas) || 0) + Math.floor((Number(retrasos) || 0) / 3)
  return Math.max(0, Math.round((PESOS.ser * (n - descuento)) / n))
}

/** La misma regla como fórmula de Excel, sobre las celdas de clases, faltas y retrasos. */
export const formulaAsistencia = (clases, faltas, retrasos) =>
  `IF(N(${clases})=0,"",MAX(0,ROUND(${PESOS.ser}*(${clases}-N(${faltas})-INT(N(${retrasos})/3))/${clases},0)))`

const ddmmCorto = (iso) => (iso ? `${iso.slice(8, 10)}/${iso.slice(5, 7)}` : '')
const seCruzan = (a1, a2, b1, b2) => Boolean(a1 && a2 && b1 && b2 && a1 <= b2 && b1 <= a2)

/**
 * Qué está mal en los PDC de un curso y trimestre, antes de descargar el
 * cuaderno, y cómo se arregla (pedido del usuario, 02-10-2026: «en sexto A y B
 * salen vacíos los avances del PDC 2; debería salirme una advertencia en rojo y
 * la plataforma guiarme a la solución»).
 *
 * El caso que lo destapó: el PDC del 11/09 al 09/10 estaba guardado como N° 3,
 * así que el casillero del PDC 2 quedaba vacío y el del 3 traía el de octubre.
 * Si un PDC del curso tiene fechas que caen en las de otro número, se ofrece
 * usarlo ahí con un toque.
 *
 * @param plan el de `planDelTrimestre` CON las fechas del curso (el del PDF)
 * @returns [{ tipo, num, texto, pdc?, candidato? }]
 *   tipo: 'numero' | 'falta' | 'vacio' | 'area' | 'nivel' | 'semanas'
 */
export function revisarPdcsDelCurso({ curso, periodo, plan, pdcs = [], area, notasCurso }) {
  if (!plan) return []
  const problemas = []
  const trimestre = numeroTrimestre(periodo?.id)
  // De cualquier trimestre: un PDC guardado en el trimestre equivocado se
  // reconoce por sus fechas igual que uno guardado con el número equivocado.
  const delCurso = pdcs.filter(
    (p) =>
      mismoNivel(p.nivel, curso?.level) &&
      numeroGrado(p.grado) === numeroGrado(curso?.grade) &&
      !pdcVacio(p, area),
  )
  const usados = new Set(
    [1, 2, 3].map((n) => plan.porNumero?.[n]?.id).filter(Boolean),
  )
  for (const num of [1, 2, 3]) {
    const semanas = (plan.avance ?? []).filter((a) => a.num === num)
    if (!semanas.length) continue
    const desde = semanas.find((s) => s.desde)?.desde ?? ''
    const hasta = [...semanas].reverse().find((s) => s.hasta)?.hasta ?? ''
    const fechas = desde ? ` (del ${ddmmCorto(desde)} al ${ddmmCorto(hasta)})` : ''
    // Las notas ya puestas en esas clases siguen guardadas, pero sin PDC no
    // tienen criterio y no entran al registro: que se sepa (02-10-2026).
    const conNotas = semanas
      .flatMap((s) => s.fechas ?? [])
      .filter((f) => Object.keys(notasCurso?.[f] ?? {}).length).length
    const avisoNotas = conNotas
      ? ` Ya pusiste notas en ${conNotas} ${conNotas === 1 ? 'clase' : 'clases'} de esas fechas: están guardadas y entran al registro en cuanto lo conectes.`
      : ''
    const pdc = plan.porNumero?.[num]
    if (!pdc) {
      // ¿Hay uno del curso con otro número cuyas fechas caen aquí?
      const candidato = delCurso.find(
        (p) =>
          (Number(p.num_pdc) !== num || Number(p.trimestre) !== trimestre) &&
          seCruzan(p.fecha_inicio, p.fecha_fin, desde, hasta),
      )
      if (candidato) {
        const otroTrimestre = Number(candidato.trimestre) !== trimestre
        problemas.push({
          tipo: 'numero',
          num,
          candidato,
          texto: `Tu PDC N° ${candidato.num_pdc}${otroTrimestre ? ` (guardado en el ${candidato.trimestre}.er trimestre)` : ''} va del ${ddmmCorto(candidato.fecha_inicio)} al ${ddmmCorto(candidato.fecha_fin)}: en tu calendario, esas fechas son del PDC ${num}${usados.has(candidato.id) ? `, y ahora ocupa el lugar del PDC ${candidato.num_pdc}` : ''}.${avisoNotas}`,
        })
      } else {
        problemas.push({
          tipo: 'falta',
          num,
          texto: `Falta el PDC ${num}${fechas}: no hay uno de ${curso?.level ?? 'este nivel'} ${numeroGrado(curso?.grade)}° en tu historial para esas fechas, y su avance sale vacío.${avisoNotas}`,
        })
      }
      continue
    }
    if (!mismoNivel(pdc.nivel, curso?.level)) {
      problemas.push({ tipo: 'nivel', num, pdc, texto: `El PDC ${num} que elegiste es de ${pdc.nivel} ${pdc.grado}, y este curso es de ${curso?.level}.` })
      continue
    }
    if (pdcVacio(pdc, area)) {
      const tieneOtraArea = areasDelPlan(pdc).some((a) => a?.area)
      problemas.push(
        tieneOtraArea && !areaDelPDC(pdc, area)
          ? { tipo: 'area', num, pdc, texto: `El PDC ${num} no tiene ${area || 'el área del cuaderno'}: es de ${areasDelPlan(pdc).map((a) => a.area).filter(Boolean).join(', ')}.` }
          : { tipo: 'vacio', num, pdc, texto: `El PDC ${num}${fechas} se guardó sin armar: su avance sale vacío.${avisoNotas}` },
      )
      continue
    }
    const sinTema = semanas.filter((s) => !s.contenido).map((s) => s.semana)
    if (sinTema.length)
      problemas.push({
        tipo: 'semanas',
        num,
        pdc,
        texto: `En el PDC ${num}, ${sinTema.length === 1 ? `la semana ${sinTema[0]} no tiene` : `las semanas ${sinTema.join(', ')} no tienen`} tema.`,
      })
  }
  return problemas
}
