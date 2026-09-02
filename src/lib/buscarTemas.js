/**
 * BUSCADOR DE TEMAS del catálogo. Funciones puras.
 *
 * POR QUÉ HACE FALTA. La lista de un área trae doce contenidos por trimestre, y
 * hasta treinta y seis si el maestro suma los otros dos. Encontrar «la Guerra
 * del Pacífico» ahí dentro era desplazarse y leer: el maestro que ya sabe qué
 * busca no tenía forma de escribirlo.
 *
 * LAS TRES COSAS QUE LO HACEN SERVIR EN BOLIVIA:
 *
 * 1. SIN TILDES Y SIN MAYÚSCULAS, en los dos sentidos: se normaliza lo que se
 *    escribe Y el texto del catálogo, así que «division» encuentra «División» y
 *    «división» encuentra un catálogo escrito sin tilde. Nadie pone tildes en un
 *    buscador, y menos en el teclado del celular.
 * 2. BUSCA EN EL TÍTULO, que es lo que se lee en la lista: así siempre se ve
 *    por qué salió cada resultado. La descripción entra sólo como RESCATE —si
 *    el título no devuelve nada—, y esos resultados van aparte y rotulados. Con
 *    eso se sigue encontrando «Exvinculación», una palabra de la norma que sólo
 *    vive en la descripción, sin ensuciar la lista cuando el título ya
 *    respondió.
 * 3. POR PALABRAS SUELTAS Y EN CUALQUIER ORDEN. «guerra pacifico» encuentra «La
 *    Guerra del Pacífico», y tienen que estar todas.
 *
 * Además entiende «semana 3»: el maestro que está llenando una semana concreta
 * pregunta por ella, no por su contenido.
 */

/** Minúsculas y sin tildes, carácter a carácter para no mover los índices. */
export function normalizar(texto) {
  let salida = ''
  for (const c of String(texto ?? '').toLowerCase()) {
    const base = c.normalize('NFD')[0]
    // La ñ se conserva: en castellano no es una n con adorno, y quitarle la
    // tilde haría que «año» y «ano» fueran la misma palabra.
    salida += c === 'ñ' ? 'ñ' : base
  }
  return salida
}

/** «Fracciones» y «fracción» son la misma búsqueda: se comparan por su raíz. */
function raices(termino) {
  const salida = [termino]
  if (termino.length > 4 && termino.endsWith('es')) salida.push(termino.slice(0, -2))
  if (termino.length > 3 && termino.endsWith('s')) salida.push(termino.slice(0, -1))
  return salida
}

// Palabras que no discriminan nada: si «de» o «la» tuvieran que aparecer, «la
// guerra» dejaría fuera a «Guerra del Pacífico».
const VACIAS = new Set([
  'de', 'del', 'la', 'las', 'el', 'los', 'un', 'una', 'y', 'e', 'o', 'u',
  'en', 'con', 'para', 'por', 'al', 'a', 'su', 'sus', 'que',
])

/** Los términos con los que se busca y se resalta. */
export function terminosDe(consulta) {
  return normalizar(consulta)
    .replace(/[^\p{L}\p{N}\s]+/gu, ' ')
    .split(/\s+/)
    .filter((t) => t.length > 1 && !VACIAS.has(t))
}

/** «semana 3» pregunta por la semana, no por la palabra «semana». */
export function semanaPedida(consulta) {
  const m = normalizar(consulta).match(/semana\s*(\d{1,2})/)
  return m ? Number(m[1]) : null
}

const contiene = (texto, termino) => raices(termino).some((r) => texto.includes(r))

/**
 * Cuánto pesa un contenido para estos términos, o 0 si le falta alguno.
 *
 * Por defecto SÓLO mira el título: es lo que el maestro lee en la lista, así que
 * así siempre se ve por qué salió cada resultado. `enDescripcion` es la segunda
 * pasada, la de rescate.
 */
export function puntajeDe(contenido, terminos, { enDescripcion = false } = {}) {
  const titulo = normalizar(contenido?.titulo)
  const descripcion = enDescripcion ? normalizar(contenido?.descripcion) : ''
  const eje = enDescripcion ? normalizar(contenido?.eje_articulador) : ''
  let total = 0

  for (const t of terminos) {
    let punto = 0
    if (titulo.startsWith(t)) punto = 100
    else if (new RegExp(`\b${t}`).test(titulo)) punto = 70
    else if (contiene(titulo, t)) punto = 45
    else if (enDescripcion && contiene(descripcion, t)) punto = 15
    else if (enDescripcion && contiene(eje, t)) punto = 8
    // Un solo término sin aparecer descarta el contenido: así «guerra pacifico»
    // no devuelve todas las guerras del catálogo.
    if (punto === 0) return 0
    total += punto
  }
  return total
}

/**
 * Los contenidos que responden a la consulta, del más relevante al menos.
 * Sin consulta devuelve la lista tal cual: el orden del catálogo es el de las
 * semanas, y es el que vale cuando no se busca nada.
 */
export function buscarTemas(contenidos = [], consulta = '', { enDescripcion = false } = {}) {
  const terminos = terminosDe(consulta)
  const semana = semanaPedida(consulta)
  if (terminos.length === 0 && semana == null) return contenidos

  const resultados = []
  contenidos.forEach((c, orden) => {
    if (semana != null && Number(c?.semana_sugerida) !== semana) return
    // «semana 3» a secas ya es la búsqueda entera: no exige además la palabra.
    const soloSemana =
      semana != null && terminos.every((t) => 'semana'.startsWith(t) || /^[0-9]+$/.test(t))
    const puntaje = soloSemana ? 1 : puntajeDe(c, terminos, { enDescripcion })
    if (puntaje > 0) resultados.push({ c, puntaje, orden })
  })

  return resultados
    .sort((a, b) => b.puntaje - a.puntaje || a.orden - b.orden)
    .map((r) => r.c)
}

/**
 * La búsqueda completa tal como la ve el maestro, en dos grupos:
 *   · `porTitulo`  — lo que se LLAMA así. Es la lista de siempre.
 *   · `rescatados` — sólo cuando el título no devolvió NADA: los que mencionan
 *                    lo buscado en su descripción. Van aparte y rotulados,
 *                    porque si no, el maestro no entiende por qué salieron.
 */
export function buscarEnCatalogo(contenidos = [], consulta = '') {
  const porTitulo = buscarTemas(contenidos, consulta)
  if (porTitulo.length > 0 || !String(consulta).trim()) return { porTitulo, rescatados: [] }
  return { porTitulo, rescatados: buscarTemas(contenidos, consulta, { enDescripcion: true }) }
}

/**
 * Parte un texto en trozos marcando lo que coincide, para pintarlo resaltado.
 * → [{ texto, resalta }]
 */
export function partirResaltado(texto, terminos) {
  const original = String(texto ?? '')
  if (!original || terminos.length === 0) return [{ texto: original, resalta: false }]

  const plano = normalizar(original)
  const marcas = new Array(original.length).fill(false)
  for (const termino of terminos) {
    for (const raiz of raices(termino)) {
      let desde = plano.indexOf(raiz)
      while (desde !== -1) {
        for (let i = desde; i < desde + raiz.length; i++) marcas[i] = true
        desde = plano.indexOf(raiz, desde + raiz.length)
      }
    }
  }

  const trozos = []
  let inicio = 0
  for (let i = 1; i <= marcas.length; i++) {
    if (i === marcas.length || marcas[i] !== marcas[inicio]) {
      trozos.push({ texto: original.slice(inicio, i), resalta: marcas[inicio] })
      inicio = i
    }
  }
  return trozos
}
