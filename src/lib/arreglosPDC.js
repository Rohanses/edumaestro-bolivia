/**
 * Arreglos de un toque para lo que marca la revisión de coherencia.
 *
 * La revisión (`coherenciaPDC.js`) ya decía qué faltaba, pero dejaba al maestro
 * solo con el arreglo: cerrar la vista previa, encontrar la semana, abrir la
 * secuencia y escribir. Casi nadie lo hacía, y el PDC salía con la observación.
 * Aquí, para cada observación que se puede resolver sin preguntar nada, hay una
 * función que devuelve el área (del editor, no la ya aplanada) arreglada.
 *
 * Lo que necesita una decisión del maestro —el objetivo de aprendizaje, qué
 * material usar en una semana sin recursos— NO se arregla solo: no hay arreglo.
 *
 * Todo es puro e inmutable: el área que entra no se toca.
 */
import { esRecursoGenerico } from './coherenciaPDC.js'
import { criteriosDeArea, cupoCriterios, MOMENTOS_SECUENCIA } from './pdcFormato.js'

const temaDe = (semana) => String(semana?.contenido?.titulo ?? '').trim()

// El título del catálogo va entre comillas y tal cual: ponerle artículo o pasarlo
// a minúscula falla con nombres propios y siglas («de el MRU», «la mita» →
// «la Mita»), y una frase así impresa en el PDC es peor que las comillas.
const cita = (tema) => `«${tema.replace(/[.:;]+$/, '')}»`

// Plantillas por dimensión. SER es actitudinal y puede ser general; SABER y
// HACER nombran el tema para que se sepa QUÉ se evalúa (ver la revisión de las
// secuencias oficiales: «Resuelve ejercicios.» no le dice nada a la dirección).
const PLANTILLAS = {
  SER: [
    () => 'Demuestra responsabilidad y respeto en el trabajo individual y en equipo.',
    (t) => `Valora la utilidad de lo aprendido en ${cita(t)} para su vida y su comunidad.`,
    () => 'Escucha y respeta las opiniones de sus compañeras y compañeros.',
  ],
  SABER: [
    (t) => `Explica los conceptos principales de ${cita(t)}.`,
    (t) => `Identifica las características de ${cita(t)} con ejemplos de su contexto.`,
    (t) => `Relaciona ${cita(t)} con situaciones de su vida cotidiana.`,
  ],
  HACER: [
    (t) => `Elabora un producto que muestra lo aprendido en ${cita(t)}.`,
    (t) => `Aplica lo aprendido en ${cita(t)} para resolver situaciones de su contexto.`,
    (t) => `Presenta ejemplos propios sobre ${cita(t)}.`,
  ],
}

const normal = (x) =>
  String(x)
    .toLowerCase()
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .replace(/[^a-z0-9ñ ]/g, '')
    .trim()

function conSemana(areaObj, i, cambio) {
  const semanas = (areaObj.semanas ?? []).map((s, j) => (j === i ? cambio(s) : s))
  return { ...areaObj, semanas }
}

/** Índices de las semanas que tienen secuencia, en orden. */
const semanasConSecuencia = (areaObj) =>
  (areaObj?.semanas ?? []).flatMap((s, i) => (s?.secuencia ? [i] : []))

/**
 * Agrega la Valoración metacognitiva en la ÚLTIMA semana con plan: es donde se
 * cierra el proceso. Si esa semana ya tiene una Valoración, se le suman las
 * preguntas al final en vez de reemplazar lo que el maestro escribió.
 */
export function agregarValoracion(areaObj) {
  const idx = semanasConSecuencia(areaObj).at(-1)
  if (idx === undefined) return areaObj
  return conSemana(areaObj, idx, (s) => {
    const tema = temaDe(s)
    const preguntas = tema
      ? `Reflexionamos: ¿Qué aprendí sobre ${cita(tema)}? ¿Cómo lo aprendí? ¿Para qué me sirve?`
      : 'Reflexionamos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve?'
    const previo = String(s.secuencia.valoracion?.texto ?? '').trim()
    const texto = previo ? `${previo}\n${preguntas}` : preguntas
    return {
      ...s,
      secuencia: { ...s.secuencia, valoracion: { ...s.secuencia.valoracion, texto } },
    }
  })
}

/**
 * Completa los criterios que faltan para el mínimo de la carga horaria, con
 * criterios que nombran los temas del PDC. Cada criterio se guarda en la
 * secuencia de la semana cuyo tema nombra, que es de donde `criteriosDeArea`
 * los lee; así el documento los imprime sin ningún caso especial.
 */
export function completarCriterios(areaObj, periodosSemana) {
  const cupo = cupoCriterios(periodosSemana)
  const actuales = criteriosDeArea(areaObj, periodosSemana)
  const indices = semanasConSecuencia(areaObj)
  if (indices.length === 0) return areaObj

  const vistos = new Set(
    [...actuales.ser, ...actuales.saber, ...actuales.hacer].map((t) => normal(t)),
  )
  const nuevosPorSemana = new Map()
  for (const [dim, clave] of [
    ['SER', 'ser'],
    ['SABER', 'saber'],
    ['HACER', 'hacer'],
  ]) {
    let faltan = cupo[dim] - actuales[clave].length
    // Recorre plantilla por plantilla y, dentro, semana por semana: así los
    // criterios nuevos se reparten entre los temas en vez de amontonarse en uno.
    for (const plantilla of PLANTILLAS[dim]) {
      for (const i of indices) {
        if (faltan <= 0) break
        const tema = temaDe(areaObj.semanas[i])
        if (!tema && plantilla.length > 0) continue
        const texto = plantilla(tema)
        if (vistos.has(normal(texto))) continue
        vistos.add(normal(texto))
        if (!nuevosPorSemana.has(i)) nuevosPorSemana.set(i, [])
        nuevosPorSemana.get(i).push({ dimension: dim, texto })
        faltan--
      }
    }
  }
  if (nuevosPorSemana.size === 0) return areaObj
  return {
    ...areaObj,
    semanas: areaObj.semanas.map((s, i) =>
      nuevosPorSemana.has(i)
        ? {
            ...s,
            secuencia: {
              ...s.secuencia,
              criterios: [...(s.secuencia.criterios ?? []), ...nuevosPorSemana.get(i)],
            },
          }
        : s,
    ),
  }
}

/** Quita cuaderno, lápiz, bolígrafo y borrador de los recursos de una semana. */
export function quitarRecursosGenericos(areaObj, i) {
  return conSemana(areaObj, i, (s) => {
    if (!s?.secuencia) return s
    const sec = { ...s.secuencia }
    const limpiar = (lista) => (lista ?? []).filter((r) => !esRecursoGenerico(r))
    for (const [clave] of MOMENTOS_SECUENCIA) {
      if (sec[clave]?.recursos)
        sec[clave] = { ...sec[clave], recursos: limpiar(sec[clave].recursos) }
    }
    if (sec.recursos) sec.recursos = limpiar(sec.recursos)
    return { ...s, secuencia: sec }
  })
}

/**
 * El arreglo de una observación, o `null` si no tiene uno automático.
 * `{ etiqueta, aplicar(areaObj) → areaObj }`.
 */
export function arregloDe(obs, areaObj, { periodosSemana } = {}) {
  if (!obs || !areaObj) return null
  const conPlan = semanasConSecuencia(areaObj).length > 0
  switch (obs.codigo) {
    case 'valoracion':
      return conPlan ? { etiqueta: 'Agregarla', aplicar: (a) => agregarValoracion(a) } : null
    case 'criterios':
      return conPlan
        ? { etiqueta: 'Completar', aplicar: (a) => completarCriterios(a, periodosSemana) }
        : null
    case 'recursos-genericos':
      return areaObj.semanas?.[obs.semana]?.secuencia
        ? { etiqueta: 'Quitarlos', aplicar: (a) => quitarRecursosGenericos(a, obs.semana) }
        : null
    default:
      return null
  }
}

/**
 * Aplica, en orden, todos los arreglos automáticos de las observaciones de un
 * área. Las de criterios se juntan en una: un solo «Completar» llena las tres
 * dimensiones, y aplicarlo tres veces no agrega nada más.
 */
export function arreglarTodo(areaObj, observaciones, opciones) {
  const hechos = new Set()
  let a = areaObj
  for (const o of observaciones ?? []) {
    const clave = o.codigo === 'criterios' ? 'criterios' : `${o.codigo}:${o.semana ?? ''}`
    if (hechos.has(clave)) continue
    const arreglo = arregloDe(o, a, opciones)
    if (!arreglo) continue
    hechos.add(clave)
    a = arreglo.aplicar(a)
  }
  return a
}
