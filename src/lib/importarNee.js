import { ponerNee } from './neeCuaderno.js'

/**
 * Pasar al cuaderno una lista de estudiantes con discapacidad, de golpe.
 *
 * POR QUÉ. El maestro recibe de la dirección (o del SIE, o de Educación
 * Especial) una lista con nombres, cursos y discapacidades, y marcar uno por uno
 * en cada curso era lo mismo que copiarla a mano (pedido del usuario,
 * 30-09-2026). Aquí se pega o se sube la lista, cada línea se entiende sola
 * —nombre, curso, RUDE y necesidad en cualquier orden—, se busca a cada
 * estudiante en sus cursos y el maestro sólo revisa lo dudoso.
 *
 * Nada se marca sin que el maestro lo vea: `emparejar` propone, y `aplicar`
 * pone sólo lo que quedó confirmado.
 */

const sinTildes = (t) =>
  String(t ?? '')
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .toUpperCase()

/**
 * La necesidad escrita como la escribe una dirección («baja visión», «sordera»,
 * «autismo»…) llevada a las categorías del banco de adaptaciones: con ellas el
 * PDC sugiere las mismas barreras que si el maestro la hubiera elegido.
 * El orden importa: lo más específico primero.
 */
const RECONOCER = [
  [/\bTDAH\b|DEFICIT DE ATENCION|HIPERACTIV/, { tipo: 'TDAH', subtipo: '' }],
  [/\bTEA\b|AUTIS|ASPERGER|ESPECTRO AUTISTA/, { tipo: 'TEA', subtipo: '' }],
  [/DISLEXI/, { tipo: 'Dificultad de aprendizaje', subtipo: 'Dislexia' }],
  [/DISCALCULI/, { tipo: 'Dificultad de aprendizaje', subtipo: 'Discalculia' }],
  [/DISGRAFI|DISORTOGRAF/, { tipo: 'Dificultad de aprendizaje', subtipo: 'Disgrafía' }],
  [
    /TARTAMUD|DISLALI|TRASTORNO DEL LENGUAJE|DEL HABLA/,
    { tipo: 'Dificultad de aprendizaje', subtipo: 'Lenguaje' },
  ],
  [
    /DIFICULTAD(ES)? (DE|EN (EL )?)APRENDIZAJE/,
    { tipo: 'Dificultad de aprendizaje', subtipo: 'General' },
  ],
  [/TALENTO|SUPERDOTAD|ALTAS CAPACIDADES/, { tipo: 'Talento extraordinario', subtipo: '' }],
  [/CIEG|CEGUERA|BAJA VISION|VISUAL|INVIDENTE/, { tipo: 'Discapacidad', subtipo: 'Visual' }],
  [/SORD|HIPOACUS|AUDITIV/, { tipo: 'Discapacidad', subtipo: 'Auditiva' }],
  [
    /INTELECTUAL|COGNITIV|SINDROME DE DOWN|\bDOWN\b|RETRASO MENTAL/,
    { tipo: 'Discapacidad', subtipo: 'Intelectual' },
  ],
  [
    /FISIC|MOTOR|MOTRIZ|PARALISIS|SILLA DE RUEDAS|AMPUTA/,
    { tipo: 'Discapacidad', subtipo: 'Física o motora' },
  ],
  [/MULTIPLE/, { tipo: 'Discapacidad', subtipo: '' }],
  [/DISCAPACI/, { tipo: 'Discapacidad', subtipo: '' }],
]

/** {tipo, subtipo} de un texto, o null si no dice ninguna necesidad. */
export function reconocerNecesidad(texto) {
  const t = sinTildes(texto)
  for (const [re, n] of RECONOCER) if (re.test(t)) return { ...n }
  return null
}

// «5° A», «5to A», «5 A», «5A», «quinto A», «5° de primaria A».
const ORDINALES = { PRIMERO: 1, SEGUNDO: 2, TERCERO: 3, CUARTO: 4, QUINTO: 5, SEXTO: 6 }
const RE_CURSO = new RegExp(
  String.raw`\b(?:([1-6])\s*(?:°|º|RO|DO|ER|TO|VO|MO|NO)?|(PRIMERO|SEGUNDO|TERCERO|CUARTO|QUINTO|SEXTO))` +
    String.raw`\s*(?:DE\s+)?(?:PRIMARIA|SECUNDARIA)?\s*["'“]?\s*([A-Z])\b`,
)
const RE_RUDE = /\b(?=[A-Z0-9]*\d)[A-Z0-9]{8,20}\b/
// Palabras que acompañan a la necesidad y no son del nombre.
const DE_LA_NECESIDAD =
  /^(DISCAPACI\w*|TRASTORNO|DIFICULTAD\w*|APRENDIZAJE|SINDROME|DEFICIT|ATENCION|ESPECTRO|AUTISTA|LEVE|MODERAD[AO]|SEVER[AO]|GRAVE|PROFUND[AO]|PARCIAL|TOTAL|BAJA|VISION|NEE|TIPO|DIAGNOSTICO)$/
const VACIAS = new Set(
  // Y las de los títulos de la lista («LISTA DE ESTUDIANTES CON DISCAPACIDAD»).
  'DE DEL LA LAS LOS Y CON SIN EN EL ESTUDIANTE ESTUDIANTES CURSO GRADO PARALELO PRIMARIA SECUNDARIA NIVEL LISTA NOMINA NOMBRE NOMBRES APELLIDOS UNIDAD EDUCATIVA REGISTRO GESTION'.split(
    ' ',
  ),
)

/**
 * Una línea de la lista: nombre, curso, RUDE y necesidad, en cualquier orden y
 * con tabuladores (pegado de Excel), comas, punto y coma o sólo espacios.
 * @returns { nombre, grado, paralelo, rude, necesidad, texto } o null
 */
export function leerLinea(texto) {
  const original = String(texto ?? '').trim()
  if (!original) return null
  const t = sinTildes(original).replace(/[\t;|]+/g, ' , ')
  const necesidad = reconocerNecesidad(t)
  const curso = t.match(RE_CURSO)
  const grado = curso ? String(curso[1] ?? ORDINALES[curso[2]] ?? '') : ''
  const paralelo = curso?.[3] ?? ''
  const rude = t.match(RE_RUDE)?.[0] ?? ''

  // El nombre es lo que queda: sin la necesidad (dondequiera que esté: al
  // principio o al final), sin el curso, el RUDE, números ni rellenos.
  let resto = t
  if (curso) resto = resto.replace(curso[0], ' ')
  if (rude) resto = resto.replace(rude, ' ')
  const celdas = resto
    .split(',')
    .map((c) => c.trim())
    .filter(Boolean)
  let nombre = (celdas.length > 1 ? celdas.filter((c) => !reconocerNecesidad(c)) : [resto]).join(
    ' ',
  )
  // La palabra entera: quitar sólo «DISCAPACI» dejaba «DAD» como parte del nombre.
  for (const [re] of RECONOCER)
    nombre = nombre.replace(new RegExp(`[A-Z]*(?:${re.source})[A-Z]*`, 'g'), ' ')
  const palabras = nombre
    .replace(/[^A-ZÑ\s]/g, ' ')
    .split(/\s+/)
    .filter((p) => p.length >= 2 && !VACIAS.has(p) && !DE_LA_NECESIDAD.test(p))
  if (palabras.length < 2 && !rude) return null
  return { nombre: palabras.join(' '), grado, paralelo, rude, necesidad, texto: original }
}

/**
 * Todas las líneas con algo reconocible. Una línea que sólo dice el curso
 * («QUINTO A», «5° B») es un título: los de abajo son de ese curso hasta el
 * título siguiente. Así vienen muchas listas de la dirección.
 */
export function leerLista(texto) {
  const filas = []
  let titulo = null
  for (const linea of String(texto ?? '').split(/\r?\n/)) {
    const fila = leerLinea(linea)
    if (!fila) {
      const curso = sinTildes(linea).match(RE_CURSO)
      if (curso)
        titulo = { grado: String(curso[1] ?? ORDINALES[curso[2]] ?? ''), paralelo: curso[3] }
      continue
    }
    if (!fila.grado && titulo) Object.assign(fila, titulo)
    if (fila.necesidad || fila.rude || fila.grado) filas.push(fila)
  }
  return filas
}

const palabrasDe = (nombre) =>
  sinTildes(nombre)
    .split(/\s+/)
    .filter((p) => p.length >= 2)
const numeroDe = (g) => String(g ?? '').match(/\d+/)?.[0] ?? ''

/**
 * Busca a cada estudiante de la lista en los cursos del cuaderno.
 *
 * Por RUDE si lo trae; si no, por las palabras del nombre en cualquier orden
 * («ANA APAZA» encuentra a «APAZA MAMANI ANA LUCÍA»), dentro de su curso si la
 * lista lo dice. Con dos o más que casan igual, queda dudoso: el maestro elige.
 *
 * @returns [{ fila, estado: 'ok' | 'dudoso' | 'no', eleccion, opciones }]
 *   · eleccion / opciones: { cursoId, cursoLabel, clave, nombre }
 */
export function emparejar(filas = [], { grupos = [], claveDe }) {
  const todos = grupos.flatMap((g) =>
    (g.students ?? []).map((s) => ({
      cursoId: g.id,
      cursoLabel: g.label,
      grado: numeroDe(g.grade),
      paralelo: sinTildes(g.parallel).trim(),
      clave: claveDe(s, g),
      nombre: s.name,
      rude: sinTildes(s.rude).trim(),
      palabras: new Set(palabrasDe(s.name)),
    })),
  )
  return filas.map((fila) => {
    const delCurso = todos.filter(
      (e) =>
        (!fila.grado || e.grado === fila.grado) && (!fila.paralelo || e.paralelo === fila.paralelo),
    )
    const porRude = fila.rude ? todos.filter((e) => e.rude && e.rude === fila.rude) : []
    if (porRude.length === 1) return { fila, estado: 'ok', eleccion: porRude[0], opciones: porRude }

    const buscadas = palabrasDe(fila.nombre)
    const puntuar = (e) => buscadas.filter((p) => e.palabras.has(p)).length
    const conPuntaje = (fila.grado ? delCurso : todos)
      .map((e) => ({ e, n: puntuar(e) }))
      .filter((x) => x.n >= Math.min(2, buscadas.length))
      .sort((a, b) => b.n - a.n)
    if (!conPuntaje.length) return { fila, estado: 'no', eleccion: null, opciones: [] }
    const mejores = conPuntaje.filter((x) => x.n === conPuntaje[0].n).map((x) => x.e)
    // Todas las palabras de la lista están en el nombre y es el único así: seguro.
    const completo = conPuntaje[0].n === buscadas.length
    if (mejores.length === 1 && completo)
      return { fila, estado: 'ok', eleccion: mejores[0], opciones: mejores }
    return {
      fila,
      estado: 'dudoso',
      eleccion: mejores.length === 1 ? mejores[0] : null,
      opciones: conPuntaje.slice(0, 4).map((x) => x.e),
    }
  })
}

/**
 * Pone en el cuaderno lo confirmado. Respeta lo que el maestro ya había escrito
 * (apoyos, seguimiento) y sólo cambia la necesidad si la lista trae una.
 * @param alcance 'acceso' | 'significativa' para los que no lo tenían
 */
export function aplicar(nee, emparejados = [], { alcance = 'significativa' } = {}) {
  let salida = nee ?? {}
  let marcados = 0
  for (const x of emparejados) {
    if (!x.eleccion || !x.fila.necesidad) continue
    const antes = salida?.[x.eleccion.cursoId]?.[x.eleccion.clave]
    salida = ponerNee(salida, {
      cursoId: x.eleccion.cursoId,
      clave: x.eleccion.clave,
      datos: { ...x.fila.necesidad, ...(antes?.alcance ? {} : { alcance }) },
    })
    marcados++
  }
  return { nee: salida, marcados }
}
