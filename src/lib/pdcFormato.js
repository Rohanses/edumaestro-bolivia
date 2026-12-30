import { recursosDeSemana, formatearRecurso } from './coherenciaPDC.js'
import { cargaHorariaSemanal } from './cargaHoraria.js'
import { lineaDelCuaderno } from './cuadernoActividades.js'
import { estrategiaDeArea, sinLineasEstrategia } from './estrategiaEnMateria.js'
import { PENDIENTE, quitoSentido, sentidoDeArea, sinLineasSentido } from './sentido/index.js'

/**
 * Aplana un área del editor ({ area, objetivo, semanas:[{contenido, secuencia, periodos}] })
 * al formato que esperan el documento, la vista previa y el validador de coherencia
 * ({ area, objetivoAprendizaje, semanas:[{contenido, momentos, recursos, periodos}], criterios }).
 *
 * Los recursos de cada semana se DERIVAN de los momentos de la secuencia
 * (coherencia recurso↔momento): son los materiales que el maestro va a usar en
 * la clase. NO se listan los textos del Ministerio (texto de aprendizaje,
 * prontuario, cuaderno de trabajo): antes se anteponían a todas las semanas de
 * todos los PDC y convertían la columna en una bibliografía.
 */
/**
 * Aplana UNA semana del editor ({ contenido, secuencia, periodos }) al texto que
 * usan el documento y la vista previa ({ contenido, momentos, recursos, periodos }).
 * Se reutiliza tanto en el PDC "por área" como en el modo globalizado de Inicial.
 */
/**
 * Los cuatro momentos del proceso formativo, en el orden del MESCP y con la
 * forma REAL que entrega el catálogo: propiedades sueltas de la secuencia, cada
 * una con `.texto` — no un arreglo `momentos`. Leerlo a mano en cada consumidor
 * fue lo que dejó el apartado vacío en todos los PDC multigrado hasta el
 * 2026-08-16, así que la forma del dato se conoce en UN solo lugar.
 */
export const MOMENTOS_SECUENCIA = [
  ['practica', 'Práctica'],
  ['teoria', 'Teoría'],
  ['produccion', 'Producción'],
  ['valoracion', 'Valoración'],
]

/** [{ momento, texto }] de una secuencia, sin los momentos que vengan vacíos. */
export function momentosDeSecuencia(sec) {
  return MOMENTOS_SECUENCIA.map(([clave, momento]) => ({
    momento,
    texto: String(sec?.[clave]?.texto ?? '').trim(),
  })).filter((m) => m.texto)
}

/**
 * Parte un texto multilinea en las lineas que lo componen, con vineta.
 *
 * POR QUE: en las celdas del PDC —recursos, momentos, contenidos— van varios
 * elementos separados por saltos de linea, y sin marca quedaban pegados: la
 * celda parecia un parrafo corrido y no se distinguia un recurso del siguiente.
 *
 * Una sola linea NO lleva vineta: un objetivo de aprendizaje es un parrafo, y
 * una vineta suelta ahi solo estorba. La lista empieza a partir de dos.
 *
 * Vive aqui, y no en el generador o en la vista previa, porque las dos tienen
 * que partir el texto IGUAL: lo que el maestro ve tiene que ser lo que imprime.
 */
export function lineasConVineta(texto) {
  const lineas = String(texto ?? '')
    .split('\n')
    .map((l) => l.trim())
    .filter(Boolean)
  if (lineas.length < 2) return lineas
  // Los perfiles de salida ya vienen viñeteados del catalogo: no se duplica.
  return lineas.map((l) => (/^[•\-–]/.test(l) ? l : `• ${l}`))
}

/**
 * @param estrategia `{ momento, lineas }` de lib/estrategiaEnMateria.js: las
 * líneas van al final de ese momento. Las que ya traiga el texto (un PDC
 * reabierto las tiene impresas) se quitan siempre antes, para que no salgan
 * dos veces y para que «Quitar» funcione también en un PDC reabierto.
 * @param sentido `{ inicio, cierre }` de lib/sentido: «¿Para qué me sirve?»
 * abre la Práctica y la escritura del estudiante cierra la Valoración. Sus
 * líneas viejas también se quitan siempre antes, por la misma razón.
 */
export function semanaAFormato(
  s,
  estrategia = null,
  sentido = null,
  { conservarSentido = false } = {},
) {
  // El tema elegido es un dato que el maestro YA dio: sale aunque el plan no
  // esté armado todavía. Antes, sin `secuencia` se devolvía todo vacío, así que
  // quien elegía sus temas y abría la vista previa la veía en blanco y no tenía
  // cómo saber que le faltaba pulsar «Arma el plan».
  const contenido = s?.contenido?.titulo
    ? `${s.contenido.titulo}${s.contenido.descripcion ? `\n${s.contenido.descripcion}` : ''}`
    : ''
  const sec = s?.secuencia
  if (!sec) {
    return { contenido, momentos: '', recursos: '', periodos: String(s?.periodos ?? '') }
  }
  const recursos = recursosDeSemana(sec).map(formatearRecurso).join('\n')
  // Las páginas del Cuaderno de Actividades van al final de la Práctica, y sólo
  // si el maestro las incluyó PARA ESTE tema: se guardan con el id del contenido.
  // Un PDC reabierto ya trae la línea dentro del texto de la Práctica (se guarda
  // el texto, no la casilla), así que no se repite.
  const cuaderno =
    s.cuaderno && s.cuaderno.contenidoId === s.contenido?.id ? lineaDelCuaderno(s.cuaderno) : ''
  const lista = momentosDeSecuencia(sec)
    .map((m) => {
      const sinEstrategia = sinLineasEstrategia(m.texto)
      return { ...m, texto: conservarSentido ? sinEstrategia : sinLineasSentido(sinEstrategia) }
    })
    .filter((m) => m.texto)
    .map((m) => {
      if (m.momento !== 'Práctica') return m
      let texto = m.texto
      if (cuaderno && !texto.includes(cuaderno)) texto = `${texto}\n${cuaderno}`
      return { ...m, texto }
    })
  if (sentido?.inicio?.length) {
    // Al inicio de la Práctica: la clase abre con la situación y el reto, y
    // el resto de la Práctica parte de ahí (resolución estructurada de Japón).
    const inicio = sentido.inicio.join('\n')
    const m = lista.find((x) => x.momento === 'Práctica')
    if (m) m.texto = `${inicio}\n${m.texto}`
    else lista.unshift({ momento: 'Práctica', texto: inicio })
  }
  if (sentido?.cierre) {
    const m = lista.find((x) => x.momento === 'Valoración')
    if (m) m.texto = `${m.texto}\n${sentido.cierre}`
    else lista.push({ momento: 'Valoración', texto: sentido.cierre })
  }
  if (estrategia?.lineas?.length) {
    const extra = estrategia.lineas.join('\n')
    const m = lista.find((x) => x.momento === estrategia.momento)
    // Si ese momento viene vacío, la actividad va igual, al final.
    if (m) m.texto = `${m.texto}\n${extra}`
    else lista.push({ momento: estrategia.momento, texto: extra })
  }
  const momentos = lista.map((m) => m.texto).join('\n\n')
  return {
    contenido,
    momentos,
    recursos,
    periodos: String(s.periodos ?? sec.duracion_periodos ?? ''),
  }
}

/**
 * Cuántos criterios de evaluación lleva el PDC por dimensión, según la carga
 * horaria del área (ver `docs/analisis-pedagogico.md` §4.4).
 *
 * Un área de 2 h/semana no da para tantos criterios como una de 5, y un solo
 * criterio por dimensión no alcanza para calificar un trimestre: la RM 0001/2026
 * reparte 45 puntos en Saber y 40 en Hacer, y esos puntos salen de los criterios
 * que el PDC declara. DECIDIR no lleva criterio en el PDC (Art. 29 II): se valora
 * en la autoevaluación.
 */
export const cupoCriterios = (periodosSemana) =>
  Number(periodosSemana) >= 4 ? { SER: 2, SABER: 3, HACER: 3 } : { SER: 2, SABER: 2, HACER: 2 }

const clave = (texto) =>
  String(texto)
    .toLowerCase()
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .replace(/[^a-z0-9ñ ]/g, '')
    .trim()

/**
 * Los criterios de evaluación de un área, tomados de TODAS sus semanas.
 *
 * Antes se leían sólo los de la primera semana, así que el PDC salía con un
 * criterio por dimensión mientras los de las otras tres semanas —tres o cuatro
 * distintos por dimensión, ya en el plan— se descartaban. Se repiten textos
 * entre semanas, por eso la deduplicación: dos veces el mismo criterio no
 * evalúa más.
 */
export function criteriosDeArea(areaObj, periodosSemana) {
  const cupo = cupoCriterios(periodosSemana)
  const elegidos = { SER: [], SABER: [], HACER: [] }
  const vistos = { SER: new Set(), SABER: new Set(), HACER: new Set() }

  for (const semana of areaObj?.semanas ?? []) {
    for (const c of semana?.secuencia?.criterios ?? []) {
      const dim = c?.dimension
      const texto = String(c?.texto ?? '').trim()
      if (!texto || !elegidos[dim] || elegidos[dim].length >= cupo[dim]) continue
      const k = clave(texto)
      if (vistos[dim].has(k)) continue
      vistos[dim].add(k)
      elegidos[dim].push(texto)
    }
  }
  return { ser: elegidos.SER, saber: elegidos.SABER, hacer: elegidos.HACER }
}

/**
 * Los criterios de la PLANIFICACION MODULAR de CEA: las CUATRO dimensiones.
 *
 * Va aparte de `criteriosDeArea` a proposito. En Educacion Regular DECIDIR no
 * lleva criterio —el Art. 29 II de la RM 0001/2026 lo manda a la autoevaluacion,
 * y hay un test que lo fija—, pero el Reglamento de Evaluacion EPJA
 * (RM 0183/2024, art. 13) le da 10 puntos propios en la formacion tecnica. Meter
 * DECIDIR en la funcion comun habria cambiado el PDC de todos los niveles para
 * resolver el caso de uno.
 */
export function criteriosModulares(areaObj, periodosSemana) {
  const base = criteriosDeArea(areaObj, periodosSemana)
  const vistos = new Set()
  const decidir = []
  for (const semana of areaObj?.semanas ?? []) {
    for (const c of semana?.secuencia?.criterios ?? []) {
      if (c?.dimension !== 'DECIDIR') continue
      const texto = String(c?.texto ?? '').trim()
      const k = clave(texto)
      if (!texto || vistos.has(k) || decidir.length >= 2) continue
      vistos.add(k)
      decidir.push(texto)
    }
  }
  return { ...base, decidir }
}

/**
 * Periodos por semana con los que se cuentan los criterios de un área: los del
 * área, si el maestro los cambió; si no, la carga oficial; si no, la del PDC.
 * La revisión y el documento tienen que contar con LA MISMA, o la revisión pide
 * un tercer criterio que el documento después no imprime.
 */
export function periodosDelArea(areaObj, { nivel, grado, periodosSemana } = {}) {
  return (
    areaObj?.periodos ??
    cargaHorariaSemanal({ nivel, area: areaObj?.area, grado }) ??
    periodosSemana
  )
}

/**
 * @param opciones `{ nivel, grado, periodosSemana }` para resolver la carga
 * horaria del área, que es la que fija cuántos criterios entran.
 */
export function areaAFormato(areaObj, { nivel, grado, periodosSemana } = {}) {
  const estrategia = estrategiaDeArea(areaObj, { nivel, grado })
  const sentidoArea = sentidoDeArea(areaObj, { nivel })
  const conservarSentido = sentidoArea === PENDIENTE
  const sentido = conservarSentido ? null : sentidoArea
  const semanas = (areaObj.semanas ?? []).map((s, i) => {
    const f = semanaAFormato(s, estrategia?.porSemana[i] ?? null, sentido?.[i] ?? null, {
      conservarSentido,
    })
    // Lo que el maestro quitó viaja con el PDC guardado: sin la marca, al
    // reabrirlo el bloque volvería solo (va por defecto).
    return quitoSentido(s) ? { ...f, sinSentido: true } : f
  })
  const periodos = periodosDelArea(areaObj, { nivel, grado, periodosSemana })
  return {
    area: areaObj.area,
    objetivoAprendizaje: areaObj.objetivo?.texto ?? '',
    objetivoHolistico: areaObj.objetivoHolistico?.trim() ?? '',
    semanas,
    // CEA entrega una planificacion modular, cuya evaluacion lleva las cuatro
    // dimensiones; el resto de niveles, las tres del PDC.
    criterios: {
      ...(nivel === 'CEA'
        ? criteriosModulares(areaObj, periodos)
        : criteriosDeArea(areaObj, periodos)),
      // Aparte de SER/SABER/HACER: no suma a la nota ni entra en la evaluación.
      // Primaria trae un criterio; Secundaria, uno por capacidad trabajada.
      ...(estrategia ? { verificacion: [].concat(estrategia.verificacion) } : {}),
    },
    // Secundaria: las páginas del documento del Ministerio que el Word adjunta
    // al final, con la actividad completa (lib/estrategiaSecundaria.js).
    ...(estrategia?.material?.length ? { materialEstrategia: estrategia.material } : {}),
    // La elección viaja con el área guardada (pdcs.pdc_areas) para que el PDC
    // reabierto la conserve y se pueda cambiar o quitar.
    ...(areaObj.estrategia?.id ? { estrategia: areaObj.estrategia } : {}),
    // La carga con la que se resolvieron los periodos de cada semana. Se expone
    // porque la fila «Carga horaria» de los datos referenciales mostraba el
    // valor GLOBAL del formulario (4 por defecto) mientras las semanas traian la
    // carga oficial del area (6): el mismo documento se contradecia a si mismo.
    periodos,
  }
}
