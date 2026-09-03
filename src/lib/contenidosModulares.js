/**
 * ABRIR LOS MÓDULOS de BTH y CEA en los temas que llevan dentro.
 *
 * EL PROBLEMA QUE RESUELVE. En Educación Regular el catálogo trae un contenido
 * por semana, así que el maestro elige cuatro y su PDC queda armado. En BTH y
 * en CEA la norma no está escrita así: la unidad es el MÓDULO, y un trimestre
 * tiene uno o dos. Al abrir la ventana de temas, el maestro de Turismo veía dos
 * opciones donde el de Matemática ve doce, y el PDC salía a medias. Eso es lo
 * que se reportó como «algunas carreras salen vacías».
 *
 * PERO EL CONTENIDO YA ESTÁ. Dentro de cada módulo, el desglose oficial trae sus
 * temas numerados —«1. SEGURIDAD EN TURISMO», «2. EL GUÍA DE TURISMO Y LOS
 * RIESGOS DE SU PROFESIÓN»…— con sus subtemas debajo (1.1, 1.2…). Medido sobre
 * las cinco carreras más pobres: 78 módulos guardan 301 temas, entre 5 y 8 por
 * año y trimestre. No falta nada en la base; falta abrirlo.
 *
 * POR QUÉ AQUÍ Y NO EN UNA MIGRACIÓN. Cargar esos 301 temas como filas nuevas
 * duplicaría lo que ya está —el módulo seguiría siendo su propio contenido— y
 * habría que repetirlo en las 37 carreras de BTH y las 24 de CEA. Leerlos del
 * desglose no toca la base, funciona hoy para todas y se revierte quitando una
 * llamada.
 */

/** Los niveles cuyo catálogo se organiza por módulos y no por semanas. */
export const NIVELES_MODULARES = ['BTH', 'CEA']

export const esModular = (nivel) => NIVELES_MODULARES.includes(String(nivel ?? ''))

// «• 1. SEGURIDAD EN TURISMO» abre un tema; «• 1.1. Principios básicos» es suyo.
// Y hay un tercer nivel —«• 1.2.1. Geografía física»— en 113 módulos (19 de BTH
// y 94 de CEA): sin su patrón no casaba con ninguno y se PERDÍA, que en un
// documento normativo es peor que sobrar.
const TEMA = /^[•\s-]*(\d+)\.\s+(.+)$/
const SUBTEMA = /^[•\s-]*(\d+)\.(\d+)\.?\s+(.+)$/
const PROFUNDO = /^[•\s-]*(\d+)\.(\d+)\.(\d+)\.?\s+(.+)$/

// Lo que sí va en mayúscula dentro de un título: siglas del oficio y romanos.
// Sin esta lista, «DE», «EN» y «LOS» pasaban por siglas —son cortas y vienen en
// caja alta— y salía «Seguridad EN turismo».
const SIGLAS =
  /^(ISO|TIC|TICS|RCP|VOS|NYPIOS|EPJA|PDC|POA|SIE|ILC|IPELC|BTH|CEA|IVA|RRHH|GPS|PC|TV|ADN|VIH|EPP|BPM|HACCP)$/

const ROMANO = /^(I{1,3}|IV|VI{0,3}|IX|XI{0,2}|XIV|XV)$/

/**
 * Título legible: el desglose viene en caja alta de rótulo, y una lista entera
 * en mayúsculas se lee peor que en minúscula con la inicial arriba. Se respetan
 * las siglas del oficio, los romanos y lo que lleve dígitos (ISO 14001).
 */
export function titular(texto) {
  const limpio = String(texto ?? '').trim().replace(/\s+/g, ' ')
  if (!limpio) return ''
  // Si no viene todo en mayúsculas, el documento ya lo escribió como quería.
  if (limpio !== limpio.toUpperCase()) return limpio

  const palabras = limpio.split(' ').map((p) => {
    const desnudo = p.replace(/[^\p{L}\p{N}]/gu, '')
    if (SIGLAS.test(desnudo) || ROMANO.test(desnudo) || /\d/.test(desnudo)) return p
    return p.toLowerCase()
  })
  const primera = palabras[0]
  palabras[0] = primera.charAt(0).toUpperCase() + primera.slice(1)
  return palabras.join(' ')
}

/**
 * Los temas de primer nivel de UN módulo, con sus subtemas como descripción.
 * Devuelve [] si su desglose no viene numerado: entonces el módulo se queda tal
 * cual, que es mejor que inventarle una estructura que no tiene.
 */
export function temasDeModulo(contenido) {
  const lineas = String(contenido?.descripcion ?? '')
    .split('\n')
    .map((l) => l.trim())
    .filter(Boolean)

  const temas = []
  for (const linea of lineas) {
    // El tercer nivel va al tema que lo manda, con su numeración, para no
    // perder el detalle del documento.
    const hondo = linea.match(PROFUNDO)
    if (hondo) {
      const padre = temas.find((t) => t.n === hondo[1])
      // Sin renumerar: «1.2.1» dentro del tema 1 se convertiría en «2.1» y
      // parecería del tema 2. Va como detalle del subtema anterior.
      if (padre) padre.subtemas.push(`· ${hondo[4].trim()}`)
      continue
    }
    const sub = linea.match(SUBTEMA)
    if (sub) {
      const padre = temas.find((t) => t.n === sub[1])
      if (padre) padre.subtemas.push(sub[3].trim())
      continue
    }
    const tema = linea.match(TEMA)
    if (tema) {
      // A veces el desglose viene sin saltos y el subtema queda pegado al
      // título: «VÁLVULAS Y MANÓMETROS… 3.1 Manómetros para acetileno». El
      // título termina donde empieza el primer «N.N».
      const [titulo, ...pegados] = tema[2].split(/\s(?=\d+\.\d+\.?\s)/)
      temas.push({
        n: tema[1],
        titulo: titulo.trim(),
        subtemas: pegados.map((p) => p.replace(/^\d+\.\d+\.?\s*/, '').trim()).filter(Boolean),
      })
    }
  }

  return temas.map((t, i) => ({
    // El id compone el del módulo: identifica el tema sin existir en la base, y
    // deja ver de qué módulo salió.
    id: `${contenido.id}#${t.n}`,
    idModulo: contenido.id,
    modulo: contenido.titulo,
    titulo: titular(t.titulo),
    descripcion: t.subtemas.join('\n'),
    nivel: contenido.nivel,
    area: contenido.area,
    grado: contenido.grado,
    trimestre: contenido.trimestre,
    eje_articulador: contenido.eje_articulador,
    periodos_sugeridos: contenido.periodos_sugeridos,
    // El orden dentro del módulo hace de semana sugerida: es el que la norma da.
    semana_sugerida: contenido.semana_sugerida ?? i + 1,
    // Estos temas no tienen secuencia didáctica propia en el catálogo: la semana
    // la redacta el maestro (o el autocompletado, desde el título).
    tiene_secuencia: false,
  }))
}

/**
 * La lista que ve el maestro: cada módulo, seguido de los temas que lleva
 * dentro. El módulo se queda —es la unidad que nombra la norma y la que va al
 * documento— y sus temas quedan elegibles como en cualquier otra área.
 */
export function expandirModulos(contenidos = [], nivel) {
  if (!esModular(nivel)) return contenidos
  const salida = []
  for (const c of contenidos) {
    const temas = temasDeModulo(c)
    salida.push(temas.length > 0 ? { ...c, esModulo: true, temasDentro: temas.length } : c)
    salida.push(...temas)
  }
  return salida
}
