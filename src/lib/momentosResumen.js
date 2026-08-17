/**
 * Resumen de los MOMENTOS DEL PROCESO FORMATIVO para el PDC multigrado.
 *
 * Módulo puro a propósito: lo usa tanto el autocompletado (que sí habla con el
 * catálogo) como el generador del .docx. Si viviera junto al autocompletado,
 * el generador arrastraría `catalogoQueries.js` → `supabase.js`, que crea el
 * cliente al cargar el módulo y revienta en Node 20 (la versión de CI).
 *
 * Con el texto íntegro del catálogo (≈200 caracteres por momento) un aula de
 * tres años con cuatro áreas producía un PDC de casi 30 hojas, y la maestra lo
 * entrega impreso y firmado a su dirección.
 */

/**
 * El tope depende del TAMAÑO del aula: de cuántos años atiende y de cuántas
 * áreas planifica. Cada año repite la columna entera y cada área añade su
 * bloque dentro de ella, así que un aula de 2 años con 10 áreas escribe más
 * que una de 3 años con 4. El documento tiene un presupuesto de hojas y ambos
 * factores lo consumen.
 *
 * Los extremos están acotados: un aula pequeña no necesita recortar casi nada,
 * y una grande no puede quedarse con frases que ya no dicen qué se hace.
 */
const PRESUPUESTO_ACCION = 330
const AREAS_DE_REFERENCIA = 4 // el aula típica sobre la que se calibró
export const MAX_ACCION = 150
export const MIN_ACCION = 70

/** Caracteres por acción según las columnas (años o grupos) y las áreas del PDC. */
export function topeAccion(columnas = 1, areas = AREAS_DE_REFERENCIA) {
  const cols = Math.max(Number(columnas) || 1, 1)
  const nAreas = Math.max(Number(areas) || AREAS_DE_REFERENCIA, 1)
  const carga = (cols * nAreas) / AREAS_DE_REFERENCIA
  return Math.min(MAX_ACCION, Math.max(MIN_ACCION, Math.round(PRESUPUESTO_ACCION / carga)))
}

/** Los cuatro momentos, en el orden del MESCP. */
export const MOMENTOS = ['Práctica', 'Teoría', 'Producción', 'Valoración']

// El catálogo cierra cada momento con su propio nombre —«… (Práctica)»—, útil
// en el PDC regular, donde los cuatro van seguidos sin rótulo. Aquí cada línea
// ya empieza rotulada, así que el sufijo sólo repetiría la palabra.
const SUFIJO_MOMENTO = /\s*\((Práctica|Teoría|Producción|Valoración)\)\s*$/i

/**
 * La acción central de un momento: lo que el maestro va a hacer, sin la
 * explicación larga. Prefiere cortar en un final de oración —una frase completa
 * se lee mejor que un recorte— y sólo si ninguna cabe recorta en la palabra.
 */
export function accionCentral(texto, max = MAX_ACCION) {
  const limpio = String(texto ?? '')
    .replace(SUFIJO_MOMENTO, '')
    .replace(/\s+/g, ' ')
    .trim()
  if (limpio.length <= max) return limpio

  const hasta = limpio.slice(0, max + 1)
  const fin = Math.max(hasta.lastIndexOf('. '), hasta.lastIndexOf('? '), hasta.lastIndexOf('! '))
  // Una oración demasiado corta no describe la actividad: mejor el recorte.
  if (fin > max * 0.4) return limpio.slice(0, fin + 1).trim()
  const corte = hasta.lastIndexOf(' ')
  return `${limpio.slice(0, corte > 0 ? corte : max).trim()}…`
}

/** Une las acciones de las semanas en una línea, sin puntos repetidos. */
export function unirAcciones(acciones) {
  const linea = acciones.map((a) => a.replace(/\.\s*$/, '')).join('; ')
  return /[?!…]$/.test(linea) ? linea : `${linea}.`
}

/**
 * Arma el bloque de un área: su nombre y una línea por momento.
 * `porMomento` es un Map con las acciones ya recortadas de cada momento.
 */
export function bloqueDeArea(area, porMomento) {
  const lineas = MOMENTOS.filter((m) => (porMomento.get(m) ?? []).length > 0).map(
    (m) => `${m}: ${unirAcciones(porMomento.get(m))}`,
  )
  return lineas.length > 0 ? `${String(area).toUpperCase()}\n${lineas.join('\n')}` : ''
}

/** Acumula una acción sin repetir: dos semanas suelen traer la misma actividad. */
export function acumular(porMomento, momento, accion) {
  const ya = porMomento.get(momento)
  if (!accion || !ya || ya.includes(accion)) return
  ya.push(accion)
}

export const mapaVacio = () => new Map(MOMENTOS.map((m) => [m, []]))

// ── Migración del formato anterior ──────────────────────────────────────────
// Los PDC guardados antes de este cambio llevan los momentos ya volcados a
// texto, semana por semana y con las secuencias enteras. Ese texto viaja en
// `pdcs.pdc_areas` y se re-descarga tal cual, así que el documento seguiría
// saliendo de 30 hojas por más que el generador nuevo esté publicado. Como cada
// párrafo del catálogo termina con el nombre de su momento, se puede reagrupar
// sin volver a consultar el catálogo.

const RE_SEMANA = /^Semana \d+$/
const esRotuloDeArea = (linea) => linea === linea.toUpperCase() && /[A-ZÁÉÍÓÚÑ]/.test(linea)

/** ¿El texto viene del formato anterior (un bloque por semana)? */
export const esFormatoPorSemanas = (texto) =>
  String(texto ?? '')
    .split('\n')
    .some((l) => RE_SEMANA.test(l.trim()))

/**
 * Reagrupa por momento un texto escrito con el formato anterior. Si no lo
 * reconoce —porque la maestra lo redactó a mano— devuelve el texto intacto:
 * más vale un PDC largo que uno con el trabajo de alguien borrado.
 */
export function condensarMomentos(texto, columnas = 1) {
  const original = String(texto ?? '')
  if (!esFormatoPorSemanas(original)) return original

  const lineas = original.split('\n').map((l) => l.trim())
  // Las áreas se cuentan primero: el tope depende de cuántas hay, y aquí no
  // llega el plan del catálogo, sólo el texto ya volcado.
  const areas = lineas.filter((l) => l && !RE_SEMANA.test(l) && !SUFIJO_MOMENTO.test(l) && esRotuloDeArea(l)).length
  const max = topeAccion(columnas, areas)
  const bloques = []
  let area = ''
  let porMomento = mapaVacio()

  const cerrar = () => {
    if (!area) return
    const bloque = bloqueDeArea(area, porMomento)
    if (bloque) bloques.push(bloque)
  }

  for (const linea of lineas) {
    if (!linea || RE_SEMANA.test(linea)) continue

    const etiqueta = linea.match(SUFIJO_MOMENTO)
    if (etiqueta) {
      const momento = MOMENTOS.find((m) => m.toLowerCase() === etiqueta[1].toLowerCase())
      if (momento) acumular(porMomento, momento, accionCentral(linea, max))
      continue
    }

    if (esRotuloDeArea(linea)) {
      cerrar()
      area = linea
      porMomento = mapaVacio()
    }
    // Un párrafo sin sufijo y sin ser rótulo no se puede clasificar: se omite
    // en vez de colgarlo del momento equivocado.
  }
  cerrar()

  // Si el texto tenía la forma pero no se pudo clasificar nada, se conserva:
  // devolver un apartado vacío sería peor que devolverlo largo.
  return bloques.length > 0 ? bloques.join('\n\n') : original
}
