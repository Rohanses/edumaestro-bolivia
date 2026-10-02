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
  [/\bTEA\b|AUTIS|ASPERGER|ESPECTRO AUTISTA/, { tipo: 'TEA', subtipo: '' }],
  [/\bTDAH\b|DEFICIT DE ATENCION|HIPERACTIV/, { tipo: 'TDAH', subtipo: '' }],
  [/DISLEXI/, { tipo: 'Dificultad de aprendizaje', subtipo: 'Dislexia' }],
  [/DISCALCULI/, { tipo: 'Dificultad de aprendizaje', subtipo: 'Discalculia' }],
  [/DISGRAFI|DISORTOGRAF/, { tipo: 'Dificultad de aprendizaje', subtipo: 'Disgrafía' }],
  [
    /TARTAMUD|DISLALI|TRASTORNO DEL LENGUAJE|DEL HABLA/,
    { tipo: 'Dificultad de aprendizaje', subtipo: 'Lenguaje' },
  ],
  [
    // Con el espacio ANTES de «APRENDIZAJE»: faltaba y sólo reconocía
    // «dificultad deaprendizaje», todo junto (lo destapó la lista del usuario).
    /(DIFICULTAD|PROBLEMA)(ES|S)? (DE|EN( EL)?) APRENDIZAJE/,
    { tipo: 'Dificultad de aprendizaje', subtipo: 'General' },
  ],
  [/TALENTO|SUPERDOTAD|ALTAS CAPACIDADES/, { tipo: 'Talento extraordinario', subtipo: '' }],
  [/CIEG|CEGUERA|BAJA VISION|VISUAL|INVIDENTE/, { tipo: 'Discapacidad', subtipo: 'Visual' }],
  [/SORD|HIPOACUS|AUDITIV/, { tipo: 'Discapacidad', subtipo: 'Auditiva' }],
  // Dos condiciones a la vez: discapacidad múltiple (Ley 223). La lista real
  // decía «psicológica y motora» y quedaba como sólo motora (02-10-2026).
  [
    /MULTIPLE|(PSIQUI|PSICOLOG|PSICOSOCIAL|MENTAL)[A-Z]*( Y |, ?)(FISIC|MOTOR)|(FISIC|MOTOR)[A-Z]*( Y |, ?)(PSIQUI|PSICOLOG|PSICOSOCIAL|MENTAL)/,
    { tipo: 'Discapacidad', subtipo: 'Múltiple' },
  ],
  [
    /INTELECTUAL|COGNITIV|SINDROME DE DOWN|\bDOWN\b|RETRASO MENTAL/,
    { tipo: 'Discapacidad', subtipo: 'Intelectual' },
  ],
  // Después de «retraso mental», que es intelectual. «Retraso psicomotor» no
  // entra aquí: es motor.
  [
    /PSIQUI|PSICOLOG|PSICOSOCIAL|MENTAL/,
    { tipo: 'Discapacidad', subtipo: 'Mental o psíquica' },
  ],
  [
    /FISIC|MOTOR|MOTRIZ|PARALISIS|SILLA DE RUEDAS|AMPUTA/,
    { tipo: 'Discapacidad', subtipo: 'Física o motora' },
  ],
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
  String.raw`\b(?:([1-6])\s*\.?\s*(?:°|º|RO|DO|ER|TO|VO|MO|NO)?|(PRIMERO|SEGUNDO|TERCERO|CUARTO|QUINTO|SEXTO))` +
    String.raw`\s*(?:DE\s+)?(?:PRIMARIA|SECUNDARIA)?\s*["'“]?\s*([A-Z])\b`,
)
const RE_RUDE = /\b(?=[A-Z0-9]*\d)[A-Z0-9]{8,20}\b/
// Palabras que acompañan a la necesidad y no son del nombre.
const DE_LA_NECESIDAD =
  /^(DISCAPACI\w*|TRASTORNO|DIFICULTAD\w*|APRENDIZAJE|SINDROME|DEFICIT|ATENCION|ESPECTRO|AUTISTA|LEVE|MODERAD[AO]|SEVER[AO]|GRAVE|PROFUND[AO]|PARCIAL|TOTAL|BAJA|VISION|NEE|TIPO|DIAGNOSTICO)$/
// Donde termina el nombre en una fila de tabla: lo que sigue es el diagnóstico,
// la certificación o una observación.
const FIN_DEL_NOMBRE =
  /^(GRADO|DIFICULTAD\w*|PROBLEMA\w*|DISCAPACI\w*|AUTIS\w*|TDAH|TEA|SINDROME|TRASTORNO|DEFICIT|CORROBORAR|CONFIRMAR|CERTIFICA\w*|CARNE|SEGUN|OBSERVACI\w*|SE|NO|SIN|CON)$/
const VACIAS = new Set(
  // Y las de los títulos de la lista («LISTA DE ESTUDIANTES CON DISCAPACIDAD»).
  'DE DEL LA LAS LOS Y CON SIN EN EL ESTUDIANTE ESTUDIANTES CURSO GRADO PARALELO PRIMARIA SECUNDARIA NIVEL LISTA NOMINA NOMBRE NOMBRES APELLIDOS UNIDAD EDUCATIVA REGISTRO GESTION POR CONFIRMAR'.split(
    ' ',
  ),
)

/**
 * Una línea de la lista: nombre, curso, RUDE y necesidad, en cualquier orden y
 * con tabuladores (pegado de Excel), comas, punto y coma o sólo espacios.
 * @returns { nombre, grado, paralelo, rude, necesidad, texto } o null
 */
export function leerLinea(texto, { enTabla = false } = {}) {
  const original = String(texto ?? '').trim()
  if (!original) return null
  const t = sinTildes(original).replace(/[\t;|]+/g, ' , ')
  if (enTabla) return leerFilaDeTabla(t, original)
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
 * Una fila de una tabla numerada: «3 4.º B Laza Cidico Sequiel Dificultad de
 * aprendizaje. Certificado IDAI 2024». El orden es fijo —N°, curso, nombre,
 * lo demás—, así que el nombre es lo que va entre el curso y la primera
 * palabra de la descripción. Sin esto, «Certificado IDAI» entraba al nombre.
 */
function leerFilaDeTabla(t, original) {
  let resto = t.replace(/^\s*\d{1,3}[.)]?\s+/, ' ')
  const curso = resto.match(RE_CURSO)
  const grado = curso ? String(curso[1] ?? ORDINALES[curso[2]] ?? '') : ''
  const paralelo = curso?.[3] ?? ''
  if (curso && curso.index < 6) resto = resto.slice(curso.index + curso[0].length)
  const rude = resto.match(RE_RUDE)?.[0] ?? ''
  if (rude) resto = resto.replace(rude, ' ')
  const palabras = []
  for (const p of resto
    .replace(/[^A-ZÑ\s]/g, ' ')
    .split(/\s+/)
    .filter(Boolean)) {
    if (FIN_DEL_NOMBRE.test(p) && palabras.length >= 1) break
    if (p.length >= 2 && !VACIAS.has(p) && !DE_LA_NECESIDAD.test(p)) palabras.push(p)
    if (palabras.length >= 5) break
  }
  if (!palabras.length && !rude) return null
  return {
    nombre: palabras.join(' '),
    grado: curso && curso.index < 6 ? grado : '',
    paralelo: curso && curso.index < 6 ? paralelo : '',
    rude,
    necesidad: reconocerNecesidad(t),
    texto: original,
  }
}

// Una fila de tabla numerada empieza con su N° («3 4.º B …», «15 Por confirmar …»).
const RE_FILA = /^\s*\d{1,3}[.)]?\s+\S/

/**
 * Todas las líneas con algo reconocible. Una línea que sólo dice el curso
 * («QUINTO A», «5° B») es un título: los de abajo son de ese curso hasta el
 * título siguiente. Así vienen muchas listas de la dirección.
 */
export function leerLista(texto) {
  const lineas = String(texto ?? '')
    .split(/\r?\n/)
    .map((l) => l.trim())
    .filter(Boolean)
  // ¿Es una tabla numerada? En un PDF, cada fila ocupa varios renglones (el
  // diagnóstico y la certificación se parten): los que no empiezan con N° son
  // la continuación de la fila de arriba.
  const numeradas = lineas.filter((l) => RE_FILA.test(l) && RE_CURSO.test(sinTildes(l))).length
  const enTabla = numeradas >= 2
  const filas = []
  let titulo = null
  // La necesidad que dice el título («…con problemas de aprendizaje») vale para
  // las filas de esa lista que no dicen la suya.
  let porDefecto = null
  let actual = null
  const cerrar = () => {
    if (!actual) return
    const fila = leerLinea(actual, { enTabla: true })
    if (fila) {
      if (!fila.necesidad && porDefecto) fila.necesidad = { ...porDefecto }
      filas.push(fila)
    }
    actual = null
  }
  for (const linea of lineas) {
    if (enTabla) {
      if (RE_FILA.test(linea)) {
        cerrar()
        actual = linea
      } else if (
        actual &&
        !/^N\.?\s*[°º]/i.test(linea) &&
        !/^(LISTA|REGISTRO|OBSERVACI)/i.test(sinTildes(linea))
      ) {
        actual += ` ${linea}`
      } else {
        cerrar()
        const n = reconocerNecesidad(linea)
        // Sólo si el renglón nombra una: «Lista independiente según el
        // dictado…», justo debajo del título, borraba la del título.
        if (n && /^(LISTA|REGISTRO)/i.test(sinTildes(linea))) porDefecto = n
      }
      continue
    }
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
  cerrar()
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
      palabras: palabrasDe(s.name),
    })),
  )
  const vistos = new Set()
  return filas.map((fila) => {
    const r = emparejarUna(fila, todos)
    // El mismo estudiante en dos listas (la de discapacidad y la de
    // aprendizaje): vale la primera, que suele traer el diagnóstico.
    if (r.eleccion && vistos.has(r.eleccion.clave)) return { ...r, estado: 'repetido' }
    if (r.eleccion) vistos.add(r.eleccion.clave)
    return r
  })
}

/** Cuánto se parecen dos palabras, de 0 a 1 (distancia de edición). */
export function parecido(a, b) {
  if (a === b) return 1
  if (!a || !b) return 0
  const m = a.length
  const n = b.length
  let previa = Array.from({ length: n + 1 }, (_, j) => j)
  for (let i = 1; i <= m; i++) {
    const fila = [i]
    for (let j = 1; j <= n; j++)
      fila[j] = Math.min(
        previa[j] + 1,
        fila[j - 1] + 1,
        previa[j - 1] + (a[i - 1] === b[j - 1] ? 0 : 1),
      )
    previa = fila
  }
  return 1 - previa[n] / Math.max(m, n)
}

/**
 * Qué tan parecido es el nombre de la lista al de un estudiante: cada palabra
 * de la lista con su mejor pareja en el nombre (en cualquier orden). Una
 * palabra cuenta si se parece al menos un 70 %: «SEQUIEL» encuentra
 * «EZEQUIEL», «EDERIAN» a «EDRIAN».
 */
function puntaje(buscadas, palabras) {
  let suma = 0
  let casan = 0
  for (const p of buscadas) {
    const mejor = Math.max(0, ...palabras.map((q) => parecido(p, q)))
    if (mejor >= 0.7) {
      suma += mejor
      casan++
    }
  }
  return { valor: buscadas.length ? suma / buscadas.length : 0, casan }
}

function emparejarUna(fila, todos) {
  const porRude = fila.rude ? todos.filter((e) => e.rude && e.rude === fila.rude) : []
  if (porRude.length === 1) return { fila, estado: 'ok', eleccion: porRude[0], opciones: porRude }

  // Primero en SU curso; si ahí no hay nadie parecido, en todos (el curso de
  // la lista también puede estar mal).
  const delCurso = todos.filter(
    (e) =>
      (!fila.grado || e.grado === fila.grado) && (!fila.paralelo || e.paralelo === fila.paralelo),
  )
  const buscadas = palabrasDe(fila.nombre)
  const ordenar = (lista) =>
    lista
      .map((e) => ({ e, ...puntaje(buscadas, e.palabras) }))
      .filter(
        (x) => x.casan >= Math.min(2, buscadas.length) || (buscadas.length >= 2 && x.valor >= 0.6),
      )
      .sort((a, b) => b.valor - a.valor)
  let candidatos = ordenar(fila.grado ? delCurso : todos)
  const fueraDeSuCurso = fila.grado && !candidatos.length
  if (fueraDeSuCurso) candidatos = ordenar(todos)
  if (!candidatos.length) return { fila, estado: 'no', eleccion: null, opciones: [] }

  const [mejor, segundo] = candidatos
  const opciones = candidatos.slice(0, 4).map((x) => x.e)
  // Seguro: todas las palabras casan casi idénticas, y nadie más se le acerca.
  const seguro =
    !fueraDeSuCurso &&
    mejor.valor >= 0.9 &&
    mejor.casan === buscadas.length &&
    (!segundo || segundo.valor < mejor.valor - 0.2)
  // Si no, queda propuesto el MÁS parecido (lo que pidió el usuario) y el
  // maestro lo confirma o elige otro. Empatados (dos «QUISPE CHOQUE JUAN» en
  // paralelos distintos): no se elige por el maestro.
  const empate = segundo && segundo.valor >= mejor.valor - 0.05
  // Encontrado en OTRO curso: se muestra, pero no se propone solo; marcar a un
  // estudiante de otro curso por parecido es más fácil que acertar.
  return {
    fila,
    estado: seguro ? 'ok' : 'dudoso',
    fueraDeSuCurso: Boolean(fueraDeSuCurso),
    eleccion: empate || fueraDeSuCurso ? null : mejor.e,
    opciones,
    parecido: mejor.valor,
  }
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
    // El repetido no: pisaría el diagnóstico de la primera lista con el de la
    // segunda («intelectual» → «dificultad de aprendizaje»).
    if (!x.eleccion || !x.fila.necesidad || x.estado === 'repetido') continue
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
