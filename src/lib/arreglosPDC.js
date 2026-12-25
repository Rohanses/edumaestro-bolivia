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

// ── Aula sin internet ─────────────────────────────────────────────────────
// No es una falta: quien tiene internet no tiene por qué ver un aviso. Por eso
// no pasa por la revisión de coherencia; la vista previa lo ofrece aparte, y
// sólo si el PDC trae algo que no se puede usar sin conexión.

const RE_EN_LINEA = /\b(videos?|youtube|internet|en l[ií]nea|p[aá]gina web|sitio web|enlace)\b/i

/** Un recurso que sin internet no se puede usar en la clase. */
export function necesitaInternet(r) {
  if (!r) return false
  // Ya es el reemplazo: su título nombra el recurso original («en lugar de
  // «Página web…»»), y sin esto se volvería a reemplazar en cada toque.
  if (String(r.id ?? '').startsWith('sin-internet:')) return false
  if (r.tipo === 'video') return true
  if (r.url && /^https?:/i.test(r.url) && r.tipo !== 'texto') return true
  return RE_EN_LINEA.test(r.titulo ?? '')
}

/**
 * Lo que se usa en su lugar. Un video muestra algo; láminas o fotos impresas
 * muestran lo mismo. Se conserva de qué trata para que la columna Recursos siga
 * diciendo qué material lleva el maestro.
 */
export function recursoSinInternet(r) {
  const titulo = String(r?.titulo ?? '').trim()
  const deQue = (re) =>
    titulo
      .replace(re, '')
      .replace(/\s*\((youtube|en l[ií]nea|internet)\)\s*$/i, '')
      .trim()
  const video = deQue(/^(videos?( tutorial)?|tutorial)\s*(de|del|sobre|:)?\s*/i)
  const web = deQue(/^(p[aá]gina|sitio) web\s*:?\s*/i)
  const nuevo =
    video && video !== titulo
      ? `Láminas o fotos impresas: ${video}`
      : web && web !== titulo
        ? /^(de|del)\b/i.test(web)
          ? `Fichas impresas con información ${web}`
          : `Fichas impresas: ${web}`
        : `Fichas impresas: ${titulo}`
  const { url: _url, ...resto } = r
  return { ...resto, id: `sin-internet:${r.id ?? titulo}`, titulo: nuevo, tipo: 'material' }
}

// «Observamos un video sobre…» → «Observamos láminas sobre…». Sólo las formas
// que salen en el catálogo; lo demás (un simulador, GeoGebra) se deja como está
// porque no tiene un reemplazo que no cambie la actividad.
const FRASES_VIDEO = [
  [/\bvideos? o (fotos|im[aá]genes)\b/gi, 'fotos impresas'],
  [/\b(fotos|im[aá]genes) o videos?\b/gi, 'fotos impresas'],
  [/\bun video\b/gi, 'láminas'],
  [/\bel video\b/gi, 'las láminas'],
  [/\b(los|unos) videos\b/gi, 'láminas'],
]
const sinVideo = (texto) => FRASES_VIDEO.reduce((t, [re, por]) => t.replace(re, por), texto)

/** Cuántos recursos del área necesitan internet (sin repetir). */
export function recursosEnLinea(areaObj) {
  const vistos = new Set()
  for (const s of areaObj?.semanas ?? []) {
    const sec = s?.secuencia
    if (!sec) continue
    const listas = [...MOMENTOS_SECUENCIA.map(([c]) => sec[c]?.recursos), sec.recursos]
    for (const r of listas.flat()) if (necesitaInternet(r)) vistos.add(r.id ?? r.titulo)
  }
  return vistos.size
}

/** El área preparada para un aula sin internet: recursos y frases de video. */
export function adaptarSinInternet(areaObj) {
  const cambiar = (lista) => lista?.map((r) => (necesitaInternet(r) ? recursoSinInternet(r) : r))
  return {
    ...areaObj,
    semanas: (areaObj?.semanas ?? []).map((s) => {
      if (!s?.secuencia) return s
      const sec = { ...s.secuencia }
      for (const [c] of MOMENTOS_SECUENCIA) {
        if (!sec[c]) continue
        sec[c] = {
          ...sec[c],
          ...(sec[c].texto ? { texto: sinVideo(sec[c].texto) } : {}),
          ...(sec[c].recursos ? { recursos: cambiar(sec[c].recursos) } : {}),
        }
      }
      if (sec.recursos) sec.recursos = cambiar(sec.recursos)
      return { ...s, secuencia: sec }
    }),
  }
}

// ── Producto que une los temas ────────────────────────────────────────────
// La RM 0001/2026 no trae una sección de «producto del trimestre», y el Art. 5
// ya unificó en el PDC la intencionalidad del PSP: agregar un apartado así sería
// repetir el error del PSP. Lo que sí cabe en el formato es que la Producción de
// la última semana pida un producto que reúna lo trabajado en las cuatro.

const MARCA_INTEGRADOR = 'Producto integrador:'

// Qué producto tiene sentido en cada área. El orden importa: «Ciencias Sociales»
// tiene que caer antes que la regla general de «ciencias».
const PRODUCTOS = [
  [/matem/, 'un problemario con situaciones de nuestro contexto'],
  [/social|historia|cosmovisi|valores|espiritualidad|religi/, 'un periódico mural'],
  [
    /biolog|f[ií]sica-qu[ií]mica|qu[ií]mica|ciencias naturales|ciencia|naturaleza/,
    'una feria de ciencias del curso',
  ],
  [/comunicaci|lengua|lenguaje|literatura|extranjera|castellana|ingl/, 'una revista del curso'],
  [/educaci[oó]n f[ií]sica|deport/, 'una demostración con un circuito de lo practicado'],
  [/m[uú]sic|arte|pl[aá]stic|visual/, 'una muestra o presentación ante la comunidad'],
  [/t[eé]cnic|tecnol|productiv|emprend/, 'un prototipo o producto terminado'],
]

const productoDelArea = (area) => {
  const a = String(area ?? '')
    .toLowerCase()
    .normalize('NFC')
  return PRODUCTOS.find(([re]) => re.test(a))?.[1] ?? 'un portafolio'
}

/** Los temas distintos del área, en orden. */
const temasDelArea = (areaObj) => {
  const vistos = []
  for (const s of areaObj?.semanas ?? []) {
    const t = temaDe(s)
    if (s?.secuencia && t && !vistos.includes(t)) vistos.push(t)
  }
  return vistos
}

const enLista = (xs) =>
  xs.length <= 1 ? xs.join('') : `${xs.slice(0, -1).join(', ')} y ${xs.at(-1)}`

/** ¿Tiene sentido ofrecerlo? Dos temas o más, y que no esté puesto ya. */
export function puedeLlevarIntegrador(areaObj) {
  if (temasDelArea(areaObj).length < 2) return false
  return !(areaObj.semanas ?? []).some((s) =>
    String(s?.secuencia?.produccion?.texto ?? '').includes(MARCA_INTEGRADOR),
  )
}

/**
 * Suma a la Producción de la última semana con plan una línea que pide un
 * producto que reúne los temas del PDC. No toca lo que ya había.
 */
export function agregarProductoIntegrador(areaObj) {
  if (!puedeLlevarIntegrador(areaObj)) return areaObj
  const idx = semanasConSecuencia(areaObj).at(-1)
  const temas = temasDelArea(areaObj).map(cita)
  const linea = `${MARCA_INTEGRADOR} elaboramos ${productoDelArea(areaObj.area)} que reúne lo trabajado en ${enLista(temas)}.`
  return conSemana(areaObj, idx, (s) => {
    const previo = String(s.secuencia.produccion?.texto ?? '').trim()
    return {
      ...s,
      secuencia: {
        ...s.secuencia,
        produccion: { ...s.secuencia.produccion, texto: previo ? `${previo}\n${linea}` : linea },
      },
    }
  })
}
