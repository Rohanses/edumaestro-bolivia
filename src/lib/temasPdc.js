/**
 * Los temas de un PDC, abreviados, para distinguirlo de un vistazo.
 *
 * POR QUÉ. El usuario lo pidió (24-09-2026): en el cuaderno, al elegir el PDC
 * de un mes, la lista decía «Educación Física · 5° · N° 2» y dos PDC del mismo
 * número no se distinguían; y al exportar pasaba lo mismo en la carpeta de
 * descargas. Con los temas abreviados se ve cuál es cuál:
 *   «Voleibol: saque bajo, voleo dedos, voleo alto, mini torneo»
 *   PDC_Educacion-Fisica_5_Primaria_T2_N2_Voleibol-saque-voleo-torneo.docx
 *
 * Cómo se abrevia: si varios temas empiezan igual («Voleibol: …»), esa parte se
 * dice una sola vez; de cada tema quedan sus primeras palabras con contenido
 * (sin artículos ni preposiciones); los repetidos se caen.
 */

const VACIAS = new Set([
  'el',
  'la',
  'los',
  'las',
  'lo',
  'un',
  'una',
  'unos',
  'unas',
  'de',
  'del',
  'al',
  'a',
  'y',
  'e',
  'o',
  'u',
  'en',
  'con',
  'por',
  'para',
  'su',
  'sus',
  'que',
  'se',
  'nuestro',
  'nuestra',
  'nuestros',
  'nuestras',
  'mi',
  'mis',
])

// En el nombre del archivo cabe UNA palabra por tema: que no sea una de éstas,
// que no dicen de qué trata («Mini torneo» → «torneo»).
const GENERICAS = new Set([
  'mini',
  'tecnica',
  'técnica',
  'juego',
  'juegos',
  'ejercicios',
  'fundamentos',
  'nuevo',
  'nueva',
])

const primeraLinea = (t) =>
  String(typeof t === 'string' ? t : (t?.titulo ?? t?.contenido ?? ''))
    .split('\n')
    .map((l) => l.replace(/^[\s•\-*\d.]+/, '').trim())
    .find(Boolean) ?? ''

// «MOTORES A GASOLINA» → «Motores a gasolina»: los módulos de BTH vienen en
// mayúsculas y en un nombre de archivo o en una lista gritan.
const suavizar = (palabra) =>
  palabra.length > 3 && palabra === palabra.toUpperCase() && /[A-ZÁÉÍÓÚÑ]/.test(palabra)
    ? palabra[0] + palabra.slice(1).toLowerCase()
    : palabra

/**
 * @param temas los contenidos de las semanas (texto o { titulo })
 * @returns { prefijo, partes } — «Voleibol» y ['saque bajo', 'voleo dedos', …]
 */
export function temasAbreviados(temas = [], { palabras = 2, sinGenericas = false } = {}) {
  const limpios = temas.map(primeraLinea).filter(Boolean)
  if (!limpios.length) return { prefijo: '', partes: [] }

  // El «Voleibol:» que se repite se dice una vez.
  const cuenta = new Map()
  for (const t of limpios) {
    const antes = t.includes(':') ? t.split(':')[0].trim() : ''
    if (antes) cuenta.set(antes, (cuenta.get(antes) ?? 0) + 1)
  }
  const [prefijo = '', veces = 0] = [...cuenta.entries()].sort((a, b) => b[1] - a[1])[0] ?? []
  const comun = veces >= 2 ? prefijo : ''

  const vistas = new Set()
  const partes = []
  for (const t of limpios) {
    const resto = comun && t.startsWith(`${comun}:`) ? t.slice(comun.length + 1) : t
    const utiles = resto
      .split(/[\s,;:()«»"/]+/)
      .filter((w) => w && w.length > 1 && !VACIAS.has(w.toLowerCase()))
    const elegidas = sinGenericas ? utiles.filter((w) => !GENERICAS.has(w.toLowerCase())) : []
    const lista = (elegidas.length ? elegidas : utiles).slice(0, palabras).map(suavizar)
    const parte = lista.join(' ')
    const clave = parte.toLowerCase()
    if (parte && !vistas.has(clave)) {
      vistas.add(clave)
      partes.push(parte)
    }
  }
  return { prefijo: comun ? suavizar(comun) : '', partes }
}

/** Para una lista: «Voleibol: saque bajo, voleo dedos, voleo alto, mini torneo». */
export function resumenTemas(temas, max = 70) {
  const { prefijo, partes } = temasAbreviados(temas)
  if (!partes.length) return prefijo
  const texto = `${prefijo ? `${prefijo}: ` : ''}${partes.join(', ')}`
  return texto.length > max ? `${texto.slice(0, max - 1).replace(/[\s,]+\S*$/, '')}…` : texto
}

/**
 * Para un nombre de archivo: «Voleibol-saque-voleo-torneo». Una palabra por
 * tema y a lo sumo 4 temas: el nombre tiene que caber en la ventana de
 * descargas del celular.
 */
export function temasParaArchivo(temas, max = 40) {
  const { prefijo, partes } = temasAbreviados(temas, { palabras: 1, sinGenericas: true })
  const trozos = [prefijo, ...partes.slice(0, 4)]
    .filter(Boolean)
    .map((p) =>
      p
        .normalize('NFD')
        .replace(/[̀-ͯ]/g, '')
        .replace(/[^a-zA-Z0-9]+/g, '-')
        .replace(/^-+|-+$/g, ''),
    )
    .filter(Boolean)
  let salida = ''
  for (const t of trozos) {
    const siguiente = salida ? `${salida}-${t}` : t
    if (siguiente.length > max) break
    salida = siguiente
  }
  return salida
}

/**
 * Los temas de un PDC en cualquiera de las formas en que llega a un generador:
 * la fila guardada (`pdc_areas` como lista), los datos del editor (`areas` con
 * sus `semanas`), el formato plano (`semanas`), el modular (contenidos por año)
 * y el multigrado (su núcleo común, que es lo que lo distingue).
 *
 * Ojo: en modular, especial y multigrado `pdc_areas` es un OBJETO, no una lista
 * (ver CLAUDE.md): por eso se mira `Array.isArray` antes de recorrerlo.
 */
export function temasDeDatos(d) {
  if (!d) return []
  const areas =
    (Array.isArray(d.pdc_areas) && d.pdc_areas.length && d.pdc_areas) ||
    (Array.isArray(d.areas) && d.areas.length && d.areas) ||
    []
  // `semanas` no siempre es una lista: en multigrado es CUÁNTAS semanas (4).
  // Sin este cuidado el nombre del archivo reventaba y, con él, la vista previa
  // y la descarga del PDC multigrado (05-10-2026).
  const lista = (x) => (Array.isArray(x) ? x : [])
  const deArea = (a) => {
    const semanas = lista(a?.semanas)
      .map((s) => s?.contenido ?? s?.tema)
      .filter(Boolean)
    if (semanas.length) return semanas
    const porAnio = Object.values(a?.porAnio ?? {}).flatMap((x) => lista(x?.contenidos))
    if (porAnio.filter(Boolean).length) return porAnio
    return lista(a?.temas).map((t) => t?.titulo ?? t)
  }
  let temas = areas.flatMap(deArea).filter(Boolean)
  if (!temas.length)
    temas = lista(d.semanas)
      .map((s) => s?.contenido)
      .filter(Boolean)
  if (!temas.length && d.nucleo) temas = [d.nucleo]
  return temas
}

/**
 * Lo que distingue un documento de otro del mismo trimestre: «_N2_Voleibol-
 * saque-voleo-torneo». Sin esto, las evaluaciones de los PDC 1, 2 y 3 se
 * llamaban igual y el celular avisaba que se estaba bajando «el mismo archivo»
 * (pedido del usuario, 24-09-2026).
 */
export function sufijoPDC(d, { conNumero = true } = {}) {
  const n = conNumero && d?.num_pdc ? `_N${d.num_pdc}` : ''
  const temas = temasParaArchivo(temasDeDatos(d))
  return `${n}${temas ? `_${temas}` : ''}`
}
