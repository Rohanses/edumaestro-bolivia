/**
 * La lógica del PDC MULTIGRADO: cómo un mismo núcleo común se convierte en
 * demanda, criterios y rotación diferenciados por año de escolaridad.
 *
 * Todo aquí es puro (sin red, sin React) para poder probarlo: es la parte del
 * multigrado donde una regla mal escrita produce un plan pedagógicamente falso
 * —el error que la guía llama "mismo ejercicio para todos" o "un PDC distinto
 * por cada curso"—, así que conviene tenerla bajo test.
 */
import { repartirSemanas } from './planificadorTemas.js'
import {
  ANIOS_MULTIGRADO,
  DEMANDA_POR_ANIO,
  GRUPOS_POR_NIVEL,
  MINUTOS_BLOQUE,
} from '../constants/multigrado.js'

/** Los años en el orden del nivel, sin repetidos ni valores inventados. */
export function ordenarAnios(anios = []) {
  return ANIOS_MULTIGRADO.filter((a) => anios.includes(a))
}

/**
 * Las columnas del documento: una por año, o una por grupo de nivel.
 *
 * @param anios ['1°','2°','4°']
 * @param modo  'anio' | 'grupo'
 * @returns [{ etiqueta, anios: [...] }]
 */
export function columnasDeAnios(anios = [], modo = 'anio') {
  const ordenados = ordenarAnios(anios)
  if (modo !== 'grupo') return ordenados.map((a) => ({ etiqueta: a, anios: [a] }))

  const columnas = []
  const agrupados = new Set()
  for (const grupo of GRUPOS_POR_NIVEL) {
    const dentro = ordenados.filter((a) => grupo.anios.includes(a))
    if (dentro.length === 0) continue
    dentro.forEach((a) => agrupados.add(a))
    // Un solo año del grupo no se rotula "1° y 2°" si el 2° no está en el aula.
    columnas.push({ etiqueta: dentro.length === 1 ? dentro[0] : grupo.etiqueta, anios: dentro })
  }
  // Cualquier año fuera de los grupos conocidos va solo, antes que perderse.
  for (const a of ordenados) if (!agrupados.has(a)) columnas.push({ etiqueta: a, anios: [a] })
  return columnas
}

/**
 * La demanda de una columna. Con varios años manda el MAYOR: en un grupo
 * 1°-2° el techo lo pone 2°, y el menor llega ahí con más apoyo. Así el grupo
 * no queda planificado por debajo de lo que le toca al año superior.
 */
export function demandaDeColumna(columna) {
  const anios = ordenarAnios(columna?.anios ?? [])
  const mayor = anios[anios.length - 1]
  return DEMANDA_POR_ANIO[mayor] ?? null
}

/** "El texto narrativo" → "el texto narrativo" (para encajarlo tras un verbo). */
export function enMinuscula(titulo = '') {
  const t = String(titulo).trim()
  if (!t) return ''
  // Solo baja la primera letra si la palabra completa no va en mayúsculas
  // (siglas y nombres como "TIC" o "PSP" se quedan como están).
  const primera = t.split(' ')[0]
  if (primera === primera.toUpperCase() && primera.length > 1) return t
  return t.charAt(0).toLowerCase() + t.slice(1)
}

/**
 * Los criterios de evaluación de UNA columna para el núcleo común.
 *
 * Ser sale de la escalera (es de convivencia, no del contenido); Saber y Hacer
 * combinan los verbos y la evidencia del año con los temas del plan. Las
 * dimensiones son las tres que se registran en el PDC 2026: Decidir se conserva
 * en el objetivo y la autoevaluación, sin columna numérica propia.
 */
export function criteriosDeColumna(columna, temas = []) {
  const demanda = demandaDeColumna(columna)
  if (!demanda) return null
  const lista = enumerar(temas.map((t) => enMinuscula(t?.titulo))) || 'el núcleo común del plan'
  return {
    ser: `${demanda.ser}.`,
    saber: `${demanda.verbos} ${lista}.`,
    hacer: `Demuestra lo aprendido con ${demanda.evidencia}.`,
  }
}

/** Enumera títulos en castellano: "a, b y c". */
function enumerar(titulos = []) {
  const lista = titulos.filter(Boolean)
  if (lista.length === 0) return ''
  if (lista.length === 1) return lista[0]
  return `${lista.slice(0, -1).join(', ')} y ${lista[lista.length - 1]}`
}

/**
 * El objetivo de aprendizaje INTEGRAL de una columna, que es lo que pide la
 * plantilla multigrado ("plantear un objetivo integral por año de escolaridad").
 *
 * Se redacta desde el núcleo común y la escalera del año: mismo núcleo para
 * toda el aula, distinta demanda y distinta evidencia. Es un borrador — el
 * maestro lo edita en el editor antes de descargar.
 */
export function objetivoIntegralDeColumna(columna, { nucleo = '', temas = [] } = {}) {
  const demanda = demandaDeColumna(columna)
  if (!demanda) return ''
  const lista = enumerar(temas.map((t) => enMinuscula(t?.titulo)))
  const desde = String(nucleo).trim() ? ` a partir de «${String(nucleo).trim()}»` : ''
  const sobre = lista ? ` ${lista}` : ' los contenidos del trimestre'
  return `${demanda.verbos}${sobre}${desde}, demostrando lo aprendido con ${demanda.evidencia}, para aportar al producto común del aula y a la comunidad.`
}

/**
 * La tabla de INTEGRACIÓN de contenidos afines por años (lo específico del
 * formato multigrado: va antes del desarrollo).
 *
 * @param areas    [{ area, temasPorAnio: { '1°': [contenidos], ... } }]
 * @param columnas de columnasDeAnios()
 * @param semanas  cuántas semanas cubre el PDC
 * @returns [{ semana, filas: [{ area, porColumna: { etiqueta: 'título' } }] }]
 */
/** El tema que toca en la semana `i` (desde 0), repartiendo como el plan. */
function temaDeLaSemana(temas = [], i, semanas) {
  if (temas.length >= semanas) return temas[i]
  const cupos = repartirSemanas(temas, semanas)
  let hasta = 0
  for (let k = 0; k < temas.length; k += 1) {
    hasta += cupos[k]
    if (i < hasta) return temas[k]
  }
  return undefined
}

export function tablaIntegracion(areas = [], columnas = [], semanas = 4) {
  return Array.from({ length: semanas }, (_, i) => ({
    semana: i + 1,
    filas: areas.map((a) => ({
      area: a.area,
      porColumna: Object.fromEntries(
        columnas.map((c) => {
          // De los años de la columna, el primero que tenga tema esa semana. Con
          // menos temas que semanas, cada tema ocupa varias (como en el plan):
          // antes las semanas 3 y 4 salían con un guion si había dos temas.
          for (const anio of c.anios) {
            const tema = temaDeLaSemana(a.temasPorAnio?.[anio] ?? [], i, semanas)
            if (tema?.titulo) return [c.etiqueta, tema.titulo]
          }
          return [c.etiqueta, '']
        }),
      ),
    })),
  }))
}

/**
 * El plan de rotación de un bloque, según la matriz operativa de
 * `docs/referencias/pdc-multigrado-2026.md` §12 —atención simultánea al abrir y
 * al cerrar, directa a un grupo mientras los demás trabajan solos—: apertura y
 * cierre comunes, y en
 * medio la atención directa pasando por cada columna. Existe para evitar el
 * error de "dejar a un grupo siempre autónomo": todas las columnas aparecen.
 *
 * @returns [{ desde, hasta, organizacion, accion }] en minutos
 */
export function rotacionSugerida(columnas = [], minutos = MINUTOS_BLOQUE) {
  if (columnas.length === 0) return []
  const apertura = 12
  const cierre = 12
  const salida = 6
  const disponible = Math.max(minutos - apertura - cierre - salida, columnas.length)
  // Un turno por columna más un turno final de aplicación/producto.
  const turnos = columnas.length + 1
  const largo = Math.floor(disponible / turnos)

  const filas = [
    {
      desde: 0,
      hasta: apertura,
      organizacion: 'Todo el curso',
      accion: 'Apertura común: propósito, situación de práctica, saberes previos y roles.',
    },
  ]
  let t = apertura
  columnas.forEach((c, i) => {
    const otras = columnas.filter((_, j) => j !== i).map((x) => x.etiqueta)
    filas.push({
      desde: t,
      hasta: t + largo,
      organizacion: `Maestro/a con ${c.etiqueta}`,
      accion: `Enseñanza directa a ${c.etiqueta}.${
        otras.length
          ? ` ${otras.join(' y ')} trabajan con consigna autónoma o en tutoría entre pares.`
          : ''
      }`,
    })
    t += largo
  })
  filas.push({
    desde: t,
    hasta: t + largo,
    organizacion: 'Grupos flexibles',
    accion: 'Aplicación y avance del producto común; el maestro retroalimenta y recoge evidencias.',
  })
  t += largo
  filas.push({
    desde: t,
    hasta: t + cierre,
    organizacion: 'Todo el curso',
    accion: 'Valoración: círculo de reflexión, socialización y decisión comunitaria.',
  })
  t += cierre
  filas.push({
    desde: t,
    hasta: minutos,
    organizacion: 'Individual',
    accion: 'Salida: evidencia breve y autoevaluación.',
  })
  return filas
}

/**
 * Las observaciones de calidad propias del multigrado. Salen de las dos listas
 * de errores frecuentes que hay en el repositorio: «Errores que deben evitarse»
 * de `docs/referencias/plan-clase-multigrado-2026.md` y el Anexo A de
 * `docs/referencias/pdc-multigrado-2026.md`. Devuelve el mismo formato que
 * `validarCoherenciaArea`:
 * { tipo: 'error' | 'aviso', mensaje }.
 */
export function validarMultigrado({
  anios = [],
  nucleo = '',
  areas = [],
  columnas = [],
  porColumna = {},
} = {}) {
  const obs = []

  if (ordenarAnios(anios).length < 2) {
    obs.push({
      tipo: 'error',
      mensaje: 'Un aula multigrado une al menos 2 años de escolaridad.',
    })
  }

  if (!String(nucleo).trim()) {
    obs.push({
      tipo: 'error',
      mensaje:
        'Escribe el núcleo común: el problema, la experiencia o el producto que viven todos los años. Sin él, el PDC sería la suma de varios planes monogrado.',
      campo: 'mg-nucleo',
    })
  }

  // "Mismo ejercicio para todos": si todas las columnas de un área desarrollan
  // exactamente el mismo tema toda la semana, no hay progresión.
  for (const a of areas) {
    const porAnio = a.temasPorAnio ?? {}
    const firmas = columnas
      .map((c) => (porAnio[c.anios[c.anios.length - 1]] ?? []).map((t) => t?.titulo).join('|'))
      .filter(Boolean)
    if (firmas.length > 1 && new Set(firmas).size === 1) {
      obs.push({
        tipo: 'aviso',
        mensaje: `En ${a.area} todos los años desarrollan los mismos temas. Revisa que al menos cambie la demanda o la evidencia por año.`,
      })
    }
  }

  // "Copiar demasiados contenidos": la guía insiste en seleccionar lo esencial.
  const sobrecargadas = areas.filter((a) =>
    Object.values(a.temasPorAnio ?? {}).some((t) => (t ?? []).length > 4),
  )
  for (const a of sobrecargadas) {
    obs.push({
      tipo: 'aviso',
      mensaje: `${a.area} tiene más de 4 temas en algún año. Con tantos contenidos la cobertura queda superficial.`,
    })
  }

  // «Criterios vagos» es uno de los errores frecuentes de la bibliografía de
  // multigrado (docs/referencias/plan-clase-multigrado-2026.md): un criterio que
  // dice «comprende bien» no se puede observar, así que no sirve ni para
  // retroalimentar ni para sostener una nota ante la dirección.
  const VAGOS = /\b(comprende bien|participa adecuadamente|trabaja bien|lo hace bien|es responsable|se porta bien|cumple adecuadamente|entiende bien)\b/i
  const conCriterioVago = Object.entries(porColumna)
    .filter(([, v]) =>
      Object.values(v?.criterios ?? {}).some((lista) =>
        (Array.isArray(lista) ? lista : [lista]).some((c) => VAGOS.test(String(c ?? ''))),
      ),
    )
    .map(([etiqueta]) => etiqueta)
  if (conCriterioVago.length > 0) {
    obs.push({
      tipo: 'aviso',
      mensaje: `Hay criterios sin nada que observar en ${conCriterioVago.join(', ')} («comprende bien», «participa adecuadamente»). Escribe qué hace el estudiante que se pueda ver.`,
    })
  }

  return obs
}
