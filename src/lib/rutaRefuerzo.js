import { AREAS_REFUERZO, ORIENTACION, SECUENCIAS } from './rutaRefuerzoDatos.js'

/**
 * La Ruta de refuerzo del cuaderno (pedido del usuario, 14-10-2026): la
 * «Estrategia Nacional de Fortalecimiento de Logro de Aprendizajes» del
 * Ministerio llevada al curso del maestro, en sus cuatro pasos:
 *
 *   1. Identificar: cada estudiante en cada indicador del Anexo 2, en No
 *      logrado / En proceso / Logrado (Inicial: En proceso / Logrado).
 *   2. Estaciones: el curso se divide, por un tiempo, en grupos rotatorios
 *      según esa marca.
 *   3. Intervención diferenciada: cada grupo con su objetivo y su secuencia.
 *   4. Verificación: al cierre se vuelve a marcar el mismo indicador.
 *
 * NO SUMA A LA NOTA, igual que la evaluación de logros (lib/evaluacionLogros.js):
 * dice a quién reforzar y en qué. La nota sigue siendo la de la RM 0001/2026.
 *
 * FORMA DE LOS DATOS. Como `logros`, por curso, trimestre y estudiante, para
 * que `reclavar` (lib/editarLista.js) los mueva igual al corregir un nombre:
 *
 *   refuerzo = { [cursoId]: { [periodoId]: { [clave]: { [`${momento}:${indId}`]: 'N'|'P'|'L' } } } }
 *
 * `momento` es `d` (diagnóstico), `c` (cierre) o `g` (el grupo, cuando el
 * maestro movió a mano a un niño de estación).
 */

export const NIVELES = {
  N: { valor: 'N', etiqueta: 'No logrado', grupo: 'Apoyo intensivo' },
  P: { valor: 'P', etiqueta: 'En proceso', grupo: 'Consolidación' },
  L: { valor: 'L', etiqueta: 'Logrado', grupo: 'Profundización' },
}
// En Inicial sólo hay dos grupos y el de En proceso es el de apoyo.
const NIVELES_INICIAL = {
  P: { valor: 'P', etiqueta: 'En proceso', grupo: 'Apoyo intensivo' },
  L: { valor: 'L', etiqueta: 'Logrado', grupo: 'Fortalecimiento' },
}

export const nivelDe = (areaClave, valor) =>
  (areaClave === 'ini' ? NIVELES_INICIAL : NIVELES)[valor] ?? null

const sinTildes = (s) =>
  String(s ?? '')
    .toLowerCase()
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')

/** El número de grado de un curso («3», «3°», «TERCERO» no). */
export const gradoNumero = (grado) => String(grado ?? '').match(/\d{1,2}/)?.[0] ?? ''

/**
 * Las áreas de la estrategia que sirven a este curso, la del cuaderno primero.
 * Primaria: Matemática y Comunicación y Lenguajes (el maestro de Primaria lleva
 * las dos). Inicial: desarrollo infantil, 1.er y 2.° año. Secundaria: nada,
 * porque el Ministerio no publicó aprendizajes fundamentales para ese nivel.
 */
export function areasDelCurso(curso, areaDelCuaderno = '') {
  const nivel = sinTildes(curso?.level)
  const g = gradoNumero(curso?.grade)
  if (nivel.includes('inicial')) return AREAS_REFUERZO.ini.grados[g] ? ['ini'] : []
  if (!nivel.includes('primaria') || !AREAS_REFUERZO.mat.grados[g]) return []
  const area = sinTildes(areaDelCuaderno)
  return /comunicacion|lenguaje/.test(area) ? ['cyl', 'mat'] : ['mat', 'cyl']
}

/** Los dominios (o habilidades, o dimensiones) de un área y grado, con sus indicadores. */
export function dominiosDe(areaClave, grado) {
  return AREAS_REFUERZO[areaClave]?.grados?.[gradoNumero(grado)] ?? []
}

/**
 * Todos los indicadores, cada uno con su dominio y los aprendizajes
 * fundamentales (Anexo 1) que verifica: el indicador mide, el contenido es lo
 * que se fortalece.
 */
export function indicadoresDe(areaClave, grado) {
  return dominiosDe(areaClave, grado).flatMap((d) =>
    d.indicadores.map((i) => ({
      ...i,
      dominio: d.nombre,
      dominioId: d.id,
      fundamental: (d.fundamentales ?? []).join(' '),
    })),
  )
}

/** Los grupos en que se divide el curso: ['N','P','L'] o, en Inicial, ['P','L']. */
export const nivelesDe = (areaClave) => AREAS_REFUERZO[areaClave]?.niveles ?? ['N', 'P', 'L']

const llave = (momento, indId) => `${momento}:${indId}`

/** La marca de un estudiante, o '' si no tiene. */
export function marcaDe(refuerzo, { cursoId, periodoId, clave, momento, indId }) {
  return refuerzo?.[cursoId]?.[periodoId]?.[clave]?.[llave(momento, indId)] ?? ''
}

/** Pone (o borra, con valor '') una marca sin tocar el resto. */
export function ponerMarca(refuerzo, { cursoId, periodoId, clave, momento, indId, valor }) {
  const delCurso = refuerzo?.[cursoId] ?? {}
  const delPeriodo = delCurso[periodoId] ?? {}
  const delEstudiante = { ...(delPeriodo[clave] ?? {}) }
  const k = llave(momento, indId)
  if (valor) delEstudiante[k] = valor
  else delete delEstudiante[k]
  return {
    ...(refuerzo ?? {}),
    [cursoId]: { ...delCurso, [periodoId]: { ...delPeriodo, [clave]: delEstudiante } },
  }
}

/** Marca a todos los estudiantes que aún no tienen marca (atajo para «casi todos logrado»). */
export function marcarSinMarca(refuerzo, { curso, periodoId, momento, indId, valor, claveDe }) {
  let r = refuerzo
  for (const s of curso?.students ?? []) {
    const clave = claveDe(s, curso)
    if (!marcaDe(r, { cursoId: curso.id, periodoId, clave, momento, indId }))
      r = ponerMarca(r, { cursoId: curso.id, periodoId, clave, momento, indId, valor })
  }
  return r
}

/** Cuántos hay en cada nivel, y cuántos sin marcar. */
export function conteo({ refuerzo, curso, periodoId, momento, indId, claveDe }) {
  const c = { N: 0, P: 0, L: 0, sin: 0 }
  for (const s of curso?.students ?? []) {
    const v = marcaDe(refuerzo, {
      cursoId: curso.id,
      periodoId,
      clave: claveDe(s, curso),
      momento,
      indId,
    })
    c[v || 'sin'] += 1
  }
  return c
}

/**
 * Las estaciones del curso para un indicador: por su marca del diagnóstico,
 * salvo que el maestro haya movido al niño a otro grupo. Los que aún no tienen
 * marca quedan aparte: ponerlos en un grupo sería inventar un diagnóstico.
 */
export function estaciones({ refuerzo, curso, periodoId, indId, areaClave, claveDe }) {
  const grupos = Object.fromEntries(nivelesDe(areaClave).map((n) => [n, []]))
  const sinMarca = []
  for (const s of curso?.students ?? []) {
    const clave = claveDe(s, curso)
    const base = { cursoId: curso.id, periodoId, clave, indId }
    const movido = marcaDe(refuerzo, { ...base, momento: 'g' })
    const marca = marcaDe(refuerzo, { ...base, momento: 'd' })
    const grupo = movido || marca
    if (grupo && grupos[grupo])
      grupos[grupo].push({ estudiante: s, clave, movido: Boolean(movido) })
    else sinMarca.push({ estudiante: s, clave })
  }
  return { grupos, sinMarca }
}

/** Mueve a un niño de estación; volver a su grupo de diagnóstico borra el cambio. */
export function moverDeEstacion(refuerzo, { cursoId, periodoId, clave, indId, a }) {
  const marca = marcaDe(refuerzo, { cursoId, periodoId, clave, momento: 'd', indId })
  return ponerMarca(refuerzo, {
    cursoId,
    periodoId,
    clave,
    momento: 'g',
    indId,
    valor: a === marca ? '' : a,
  })
}

const RANGO = { N: 0, P: 1, L: 2 }

/**
 * La verificación (paso 4): diagnóstico contra cierre, niño por niño. «Siguen»
 * son los que no llegaron a Logrado y no subieron: necesitan apoyo inmediato
 * el trimestre que viene (la «ruta de prevención oportuna» de la estrategia).
 */
export function verificacion({ refuerzo, curso, periodoId, indId, claveDe }) {
  const filas = []
  let subieron = 0
  let bajaron = 0
  let sinCierre = 0
  const siguen = []
  for (const s of curso?.students ?? []) {
    const clave = claveDe(s, curso)
    const base = { cursoId: curso.id, periodoId, clave, indId }
    const antes = marcaDe(refuerzo, { ...base, momento: 'd' })
    const despues = marcaDe(refuerzo, { ...base, momento: 'c' })
    filas.push({ estudiante: s, clave, antes, despues })
    if (!despues) {
      sinCierre += 1
      continue
    }
    if (antes && RANGO[despues] > RANGO[antes]) subieron += 1
    else if (antes && RANGO[despues] < RANGO[antes]) bajaron += 1
    if (despues !== 'L' && !(antes && RANGO[despues] > RANGO[antes])) siguen.push(s)
  }
  return { filas, subieron, bajaron, sinCierre, siguen }
}

/**
 * El resumen del curso: por indicador, cuántos hay en cada nivel del
 * diagnóstico, y cuál conviene reforzar primero (el que tiene más niños en el
 * nivel más bajo; a igualdad, el primero del Anexo).
 */
export function resumenDelCurso({ refuerzo, curso, periodoId, areaClave, claveDe }) {
  const bajo = nivelesDe(areaClave)[0]
  const filas = indicadoresDe(areaClave, curso?.grade).map((ind) => ({
    indicador: ind,
    conteo: conteo({ refuerzo, curso, periodoId, momento: 'd', indId: ind.id, claveDe }),
  }))
  let prioridad = null
  for (const f of filas) if (f.conteo[bajo] > (prioridad?.conteo[bajo] ?? 0)) prioridad = f
  const marcados = filas.filter((f) => f.conteo.sin < (curso?.students?.length ?? 0)).length
  return { filas, prioridad, marcados }
}

/**
 * Qué hace cada estación. Con secuencia del Ministerio para ese indicador, su
 * objetivo y sus pasos; sin ella, la orientación de la estrategia para el grupo
 * y las sugerencias del Anexo 3 para el dominio y grado.
 */
export function actividadesDeEstacion({ areaClave, grado, indId, nivel }) {
  const sec = SECUENCIAS[indId]?.[nivel]
  if (sec) return { oficial: true, objetivo: sec.objetivo, pasos: sec.pasos }
  const dominio = dominiosDe(areaClave, grado).find((d) =>
    d.indicadores.some((i) => i.id === indId),
  )
  const act = dominio?.actividades
  // Inicial trae sugerencias distintas por grupo; Primaria, las mismas para todos.
  const anexo = Array.isArray(act) ? act : (act?.[nivel] ?? [])
  const orientacion = areaClave === 'ini' ? null : ORIENTACION[nivel]
  return { oficial: false, objetivo: orientacion, pasos: anexo }
}

export const tieneSecuencia = (indId) => Boolean(SECUENCIAS[indId])
export const tituloSecuencia = (indId) => SECUENCIAS[indId]?.titulo ?? ''

// Diez minutos en casa, según el área y el grupo (borrador del equipo, no del
// Ministerio): la estrategia pide «alianza con la familia» sin decir cómo.
export const EN_CASA = {
  mat: {
    N: 'Practiquen juntos 10 minutos con objetos de la casa (granos, tapitas o monedas): contar, juntar y separar.',
    P: 'Resuelvan juntos 3 problemas de la vida diaria (compras, recetas) dibujando cómo lo pensaron.',
    L: 'Pídanle que invente un problema con precios del mercado y les explique cómo lo resolvió.',
  },
  cyl: {
    N: 'Lean juntos 10 minutos un texto corto, señalando cada palabra con el dedo.',
    P: 'Que lea en voz alta el mismo texto corto dos veces, haciendo una pausa en cada punto.',
    L: 'Que lea un cuento y les cuente qué pasó, quiénes aparecen y qué le pareció.',
  },
  ini: {
    P: 'Jueguen 10 minutos a lo que estamos practicando, acompañándole y animándole en cada intento.',
    L: 'Propónganle un reto un poco más difícil en casa y celebren cuando lo logre solo.',
  },
}

/** El mensaje para la familia (WhatsApp o tira impresa). Sin notas ni comparaciones. */
export function mensajeFamilia({ nombre, areaClave, indicador, nivel, maestro = '' }) {
  // La nómina del SIE trae «APELLIDOS NOMBRES» en mayúsculas: la primera palabra
  // es un apellido, así que va el nombre entero, en letra normal.
  const primerNombre =
    String(nombre ?? '')
      .trim()
      .toLowerCase()
      .replace(/(^|\s)(\p{L})/gu, (_, e, l) => e + l.toUpperCase()) || 'su hija o hijo'
  // Los indicadores del Anexo 2 vienen en tercera persona («Resuelve…»): van
  // citados, para no torcer la frase.
  const que = `«${String(indicador?.texto ?? '').replace(/\.$/, '')}»`
  const area = AREAS_REFUERZO[areaClave]?.nombre ?? ''
  const situacion =
    nivel === 'L'
      ? `ya logra esto: ${que}`
      : nivel === 'P'
        ? `está avanzando en esto: ${que}`
        : `todavía está aprendiendo esto: ${que}`
  const pedido =
    nivel === 'L'
      ? 'Para que siga creciendo, les propongo:'
      : 'Les pido 10 minutos en casa, unos días a la semana:'
  const casa = EN_CASA[areaClave]?.[nivel] ?? ''
  const firma = maestro ? `\n\n${maestro}` : ''
  return `Buen día, familia de ${primerNombre}.\n\nEn ${area}, ${primerNombre} ${situacion}.\n\n${pedido}\n${casa}\n\nGracias por acompañar su aprendizaje.${firma}`
}

// ── En el PDC ──────────────────────────────────────────────────────────────
// Qué dominio del Anexo 3 corresponde al tema de la semana, por palabras.
const PISTAS = {
  mat: {
    g: /geometr|figura|cuerpo|angul|lado|vertice|arista|medida|medicion|longitud|masa|metro|perimetro|area|capacidad|tiempo|paralel|perpendic|recta|linea|simetr|plano/,
    e: /estadist|dato|tabla|grafic|pictogram|secuenc|patron|probab|encuesta|frecuen/,
    n: /numer|suma|adicion|resta|sustrac|multipl|divis|fraccion|decimal|operac|calculo|cifra|digito|valor posicional|entero|problema/,
  },
  cyl: {
    go: /ortograf|gramatic|mayuscul|puntuac|tilde|acentu|sustantiv|adjetiv|verbo|sujeto|predicado|conector|concordan|silaba|sinonim|antonim/,
    pt: /escrit|redac|produc|carta|recet|instructiv|afiche|descripc|texto (narrativo|descriptivo|instructivo)/,
    fl: /lectura|leemos|leer|poema|poesia|rima|trabalenguas|adivinanza|teatro/,
    cl: /comprens|cuento|fabula|leyenda|noticia|mito|historiet|biografi/,
    eo: /oral|exposic|dialog|debate|entrevista|narrac|dramatiz/,
    co: /escucha|instruccion|mensaje/,
  },
}

// Palabras que están en casi todos los contenidos y no dicen de qué trata uno.
const GENERICAS = new Set(['numero', 'natura', 'proble', 'resolu', 'median', 'distin', 'inform', 'textos'])

/** La clave de la estrategia para un área del PDC, o null si no la tiene. */
function claveDelArea({ nivel, area }) {
  if (nivel !== 'Primaria') return null
  const a = sinTildes(area)
  return a.includes('matematic') ? 'mat' : /comunicacion|lenguaje/.test(a) ? 'cyl' : null
}

/**
 * Los contenidos que el maestro puede fortalecer en una semana del PDC: los
 * aprendizajes fundamentales del Anexo 1 de su grado y, para el rezago que se
 * arrastra, los del grado anterior. Fortalecer es consolidar ESOS contenidos
 * mínimos, no una habilidad suelta: por eso cada opción es un contenido.
 *
 * El primero que corresponde al tema de la semana va marcado como `sugerido`,
 * pero no se elige solo: «fortalecer sin dejar de avanzar» no obliga a que el
 * contenido a fortalecer sea el tema nuevo. `null` si el área no tiene Anexo 1
 * (Secundaria y las demás áreas: ahí el maestro escribe el tema, Art. 50).
 */
export function contenidosAFortalecer({ nivel, area, grado, titulo = '' }) {
  const clave = claveDelArea({ nivel, area })
  if (!clave) return null
  const g = Number(gradoNumero(grado))
  if (!AREAS_REFUERZO[clave].grados[g]) return null
  const t = sinTildes(titulo)
  const pista = Object.entries(PISTAS[clave]).find(([, re]) => re.test(t))?.[0] ?? null
  const raices = (x) =>
    sinTildes(x)
      .split(/[^a-z]+/)
      .filter((w) => w.length > 4)
      .map((w) => w.slice(0, 6))
      .filter((r) => !GENERICAS.has(r))
  // Cada palabra en común suma; cada palabra que el otro texto no menciona resta
  // un poco, para que «La adición» no sugiera «…de fracciones homogéneas».
  const parecido = (base, texto) => {
    const p = new Set(raices(base))
    const r = new Set(raices(texto))
    const comunes = [...r].filter((x) => p.has(x)).length
    return comunes ? comunes - 0.1 * (r.size - comunes) : 0
  }
  const masParecido = (base, lista) =>
    lista.reduce((m, x) => (parecido(base, x) > (m ? parecido(base, m) : 0) ? x : m), null)
  const opciones = []
  for (const gr of [g, g - 1]) {
    for (const d of dominiosDe(clave, gr)) {
      d.fundamentales.forEach((texto, i) =>
        opciones.push({
          id: `${clave}-${gr}-${d.id}-f${i}`,
          grado: gr,
          dominio: d.nombre,
          texto,
          // La sugerencia del Anexo 3 de ese dominio y grado que trata ese
          // contenido. Si ninguna lo nombra, ninguna: la de otro contenido del
          // mismo dominio (multiplicar para quien no suma) confunde más que ayuda.
          actividad: masParecido(texto, d.actividades) ?? '',
          sugerido: false,
        }),
      )
    }
  }
  // El sugerido: del dominio del tema, el contenido que más se le parece
  // («La adición…» → «…adición y sustracción…», aunque sea del grado anterior);
  // si ninguno comparte palabras, el primero del dominio en este grado.
  const delDominio = opciones.filter((o) => o.id.split('-')[2] === pista)
  const mejor = masParecido(
    titulo,
    delDominio.map((o) => o.texto),
  )
  const sugerido =
    delDominio.find((o) => o.texto === mejor) ?? delDominio.find((o) => o.grado === g)
  if (sugerido) sugerido.sugerido = true
  return { area: AREAS_REFUERZO[clave].nombre, grado: g, opciones }
}

const ESTACIONES_TEXTO =
  'por estaciones: apoyo intensivo para quienes no lo lograron, consolidación para quienes están en proceso y profundización para quienes ya lo lograron'

const minuscula = (s) => {
  const t = String(s ?? '').trim().replace(/\.$/, '')
  return t.charAt(0).toLowerCase() + t.slice(1)
}

/**
 * La línea que se suma a la Práctica. Tres formas:
 * - un aprendizaje fundamental del Anexo 1 (`texto` + `grado`);
 * - un tema que el maestro escribió porque su área no tiene Anexo 1 (`libre`);
 * - la de los PDC guardados antes del 15-10-2026 (sólo `dominio` y `actividad`).
 */
export function lineaDeFortalecimiento(f) {
  if (!f) return ''
  if (f.libre) {
    return `Fortalecimiento de los aprendizajes (RM 0001/2026, Art. 50): reforzamiento de «${String(f.libre).trim().replace(/\.$/, '')}» a partir de la evaluación, ${ESTACIONES_TEXTO}.`
  }
  if (f.texto) {
    const act = f.actividad ? ` Actividad: ${minuscula(f.actividad)}.` : ''
    return `Fortalecimiento (aprendizaje fundamental de ${f.grado}.°, ${f.dominio}): ${String(f.texto).trim().replace(/\.$/, '')}, ${ESTACIONES_TEXTO}.${act}`
  }
  return `Fortalecimiento de aprendizajes por estaciones (${f.dominio}): ${minuscula(f.actividad)}, con apoyo intensivo para quienes aún no lo logran y profundización para quienes ya lo lograron.`
}

/**
 * Si la línea de una semana sigue valiendo. Las nuevas no dependen del tema; las
 * antiguas sí (se ataban al tema por `contenidoId`).
 */
export const fortalecimientoVigente = (semana) => {
  const f = semana?.fortalecimiento
  if (!f) return null
  if (f.libre || f.texto) return f
  return f.contenidoId && f.contenidoId === semana?.contenido?.id ? f : null
}
