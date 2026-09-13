import { normalizeText } from './sieParser.js'
import { armarCurso } from './listaPegada.js'

/**
 * La lista de estudiantes desde un Excel o CSV, con los cursos reconocidos solos.
 *
 * POR QUÉ. Los maestros no tienen la nómina del SIE, pero sí su lista en Excel, y
 * cada uno la arma a su manera. Se reconocen las cuatro formas que más se ven:
 *   1. una hoja por curso, con el curso en el nombre de la hoja («3° A», «3ro B»);
 *   2. una hoja con una columna de curso o grado (y paralelo) en cada fila;
 *   3. una hoja con títulos entre bloques («TERCERO DE SECUNDARIA "A"»);
 *   4. el curso escrito arriba de la tabla («Curso: 5to B»).
 * Si en ninguna parte está el curso, los estudiantes quedan juntos en uno «por
 * confirmar» y se avisa: nunca se inventa un grado.
 *
 * Trabaja sobre filas ya leídas (arreglos de celdas), así que no depende de la
 * librería de Excel y se prueba sin archivos.
 */

const sinTildes = (s) =>
  normalizeText(String(s ?? ''))
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .toLowerCase()

const ORDINALES = {
  primero: 1, primer: 1, primera: 1,
  segundo: 2, segunda: 2,
  tercero: 3, tercer: 3, tercera: 3,
  cuarto: 4, cuarta: 4,
  quinto: 5, quinta: 5,
  sexto: 6, sexta: 6,
}

const NIVELES = [
  [/inicial/, 'Inicial'],
  // «Nivel: Primario» también se escribe así.
  [/primari[ao]|\bprim\b/, 'Primaria'],
  [/secundari[ao]|\bsec\b/, 'Secundaria'],
]

const TURNOS = [
  [/manana/, 'MAÑANA'],
  [/tarde/, 'TARDE'],
  [/noche|nocturno/, 'NOCHE'],
]

// «Tercer trimestre», «1er semestre»: un periodo, no un curso. Un registro con el
// título «REGISTRO DE EVALUACIÓN — TERCER TRIMESTRE» juntaba todos los cursos en
// un falso «3°».
const PERIODOS_RE = /\b(\d\s*(?:er|ro|do|to|°|º)?|primer|primero|segundo|tercer|tercero|cuarto)\s+(trimestre|semestre|bimestre|periodo|parcial|lugar)\b/g

const SUFIJO = '(?:°|º|ro|do|er|to|vo|mo|avo)'

/**
 * Reconoce un curso en un texto: «3° A», «3ro "B"», «Tercero de Secundaria A»,
 * «Curso: 5to B», «Curso: 6A», «Año de escolaridad: 2 Paralelo: C». Con `estricto`
 * exige una marca de curso (°, ordinal o palabra clave): una fila «1 MAMANI ANA»
 * no es un curso. El nombre de una hoja se lee sin esa exigencia («3A»).
 *
 * `fuerte` dice si el curso vino nombrado («Curso: 6A», «3°»); un ordinal suelto
 * («Tercero») es débil y no le gana al nombre de la hoja.
 */
export function reconocerCurso(texto, { estricto = true } = {}) {
  const completo = sinTildes(texto).replace(/["'“”‘’]/g, ' ')
  if (!completo) return null
  // Un renglón con varios campos («Unidad Educativa: … A | Nivel: … | Curso: 6A»):
  // el curso se busca en el campo que lo nombra, para no tomar la «A» del nombre
  // de la unidad educativa como paralelo.
  const campoCurso = completo.split('|').find((c) => /\b(curso|grado|paralelo|ano de escolaridad)\b/.test(c))
  const t = ` ${(campoCurso ?? completo).replace(PERIODOS_RE, ' ')} `

  let grado = null
  let fuerte = false
  let resto = ''

  const escolaridad = t.match(/(?:ano de escolaridad|grado|curso|ano)\s*[:.-]?\s*(\d{1,2})(?!\d)/)
  const numMarcado = t.match(new RegExp(`(?<!\\d)(\\d)\\s*${SUFIJO}(?![a-z])`))
  const palabra = Object.keys(ORDINALES)
    .map((o) => ({ o, m: t.match(new RegExp(`\\b${o}\\b`)) }))
    .filter((x) => x.m)
    .sort((a, b) => a.m.index - b.m.index)[0]

  if (escolaridad) {
    grado = Number(escolaridad[1])
    fuerte = true
    resto = t.slice(escolaridad.index + escolaridad[0].length)
  } else if (numMarcado) {
    grado = Number(numMarcado[1])
    fuerte = true
    resto = t.slice(numMarcado.index + numMarcado[0].length)
  } else if (palabra) {
    grado = ORDINALES[palabra.o]
    resto = t.slice(palabra.m.index + palabra.o.length)
  } else if (!estricto) {
    const suelto = t.match(/^\s*(\d)\s*[-_ ]?\s*([a-f])?\s*$/)
    if (suelto) {
      grado = Number(suelto[1])
      resto = ` ${suelto[2] ?? ''} `
    }
  }
  if (!grado || grado < 1 || grado > 6) return null

  // El paralelo: tras «paralelo», o la letra que va justo después del grado.
  const paralelo =
    t.match(/paralelo\s*[:.-]?\s*([a-f])(?![a-z])/)?.[1] ??
    resto.match(new RegExp(`^\\s*${SUFIJO}?\\s*(?:de\\s+(?:educacion\\s+)?(?:inicial|primaria|secundaria)\\s*)?-?\\s*([a-f])(?![a-z])`))?.[1] ??
    ''
  const nivel = NIVELES.find(([re]) => re.test(completo))?.[1] ?? ''
  const turno = TURNOS.find(([re]) => re.test(completo))?.[1] ?? ''
  return { grado: String(grado), paralelo: paralelo.toUpperCase(), nivel, turno, fuerte }
}

const RE_ENCABEZADO = {
  nombreCompleto: /^(apellidos?\s*y\s*nombres?|nombres?\s*y\s*apellidos?|nombre completo|estudiantes?|alumnos?|nomina|nombres? del estudiante)$/,
  paterno: /^(apellido paterno|ap\.? paterno|paterno|primer apellido)$/,
  materno: /^(apellido materno|ap\.? materno|materno|segundo apellido)$/,
  apellidos: /^apellidos?$/,
  nombres: /^nombres?$/,
  rude: /^(codigo )?rude$/,
  ci: /^(c\.?\s*i\.?|carnet|ci|cedula|carnet de identidad|documento)$/,
  genero: /^(genero|sexo|g\.?|s\.?)$/,
  nacimiento: /^(fecha de nacimiento|f\.?\s*nac\.?|nacimiento|fecha nac\.?)$/,
  curso: /^(curso|grado|ano de escolaridad|ano)$/,
  paralelo: /^(paralelo|par\.?)$/,
  nivel: /^nivel$/,
  turno: /^turno$/,
}

/**
 * Una celda como texto. El RUDE y el carnet suelen estar guardados como número:
 * leídos «formateados» salían como «8.09812E+13» y el RUDE se perdía. Por eso la
 * app lee el valor crudo y aquí se escribe entero, sin notación científica; las
 * fechas llegan como fecha y se escriben dd/mm/aaaa.
 */
export function textoCelda(v) {
  if (v === null || v === undefined) return ''
  if (v instanceof Date && !Number.isNaN(v.getTime())) {
    const p = (n) => String(n).padStart(2, '0')
    return `${p(v.getDate())}/${p(v.getMonth() + 1)}/${v.getFullYear()}`
  }
  if (typeof v === 'number') {
    return Number.isInteger(v) ? v.toLocaleString('en-US', { useGrouping: false, maximumFractionDigits: 0 }) : String(v)
  }
  return String(v)
}

/**
 * Un CSV guardado desde Excel en español separa con punto y coma, y la librería
 * lo lee como una sola celda por fila. Si casi todas las filas llegan así, se
 * separan aquí.
 */
export function separarSiHaceFalta(filas = []) {
  const llenas = filas.filter((f) => f.some((c) => String(c ?? '').trim()))
  if (!llenas.length) return filas
  for (const sep of [';', '\t']) {
    const enUna = llenas.filter((f) => f.filter((c) => String(c ?? '').trim()).length === 1 && String(f.find((c) => String(c ?? '').trim())).includes(sep))
    if (enUna.length >= Math.ceil(llenas.length * 0.6)) {
      return filas.map((f) => {
        const unica = f.filter((c) => String(c ?? '').trim())
        return unica.length === 1 && String(unica[0]).includes(sep) ? String(unica[0]).split(sep) : f
      })
    }
  }
  return filas
}

const limpiarCelda = (c) => sinTildes(c).replace(/[°º:]/g, '').replace(/\s+/g, ' ').trim()

/** Busca la fila de títulos en las primeras filas. */
function encontrarEncabezado(filas) {
  for (let r = 0; r < Math.min(filas.length, 25); r += 1) {
    const cols = {}
    filas[r].forEach((celda, c) => {
      const v = limpiarCelda(celda)
      if (!v) return
      for (const [clave, re] of Object.entries(RE_ENCABEZADO)) {
        if (!(clave in cols) && re.test(v)) {
          cols[clave] = c
          break
        }
      }
    })
    const tieneNombre = 'nombreCompleto' in cols || 'nombres' in cols || 'paterno' in cols || 'apellidos' in cols
    if (tieneNombre) return { fila: r, cols }
  }
  return null
}

const pareceNombre = (v) => {
  const s = normalizeText(String(v ?? ''))
  return /^[A-Za-zÁÉÍÓÚÑÜáéíóúñü .,'-]+$/.test(s) && s.replace(/[^A-Za-zÁÉÍÓÚÑÜáéíóúñü]/g, '').length >= 4 && /\s/.test(s)
}

/** Sin fila de títulos: la columna con más celdas que parecen nombres. */
function adivinarColumnaNombre(filas) {
  const cuenta = {}
  filas.forEach((fila) => fila.forEach((v, c) => { if (pareceNombre(v)) cuenta[c] = (cuenta[c] || 0) + 1 }))
  const [col, n] = Object.entries(cuenta).sort((a, b) => b[1] - a[1])[0] ?? []
  return n >= 2 ? Number(col) : null
}

const textoFila = (fila) => fila.map((c) => normalizeText(String(c ?? ''))).filter(Boolean).join(' ')

function nombreDeFila(fila, cols, colNombre) {
  if (cols) {
    if ('nombreCompleto' in cols) return normalizeText(fila[cols.nombreCompleto])
    const partes = ['paterno', 'materno', 'apellidos', 'nombres']
      .filter((k) => k in cols)
      .map((k) => normalizeText(fila[cols[k]]))
      .filter(Boolean)
    return partes.join(' ')
  }
  return colNombre == null ? '' : normalizeText(fila[colNombre])
}

const FILA_DE_CIERRE = /^(total|totales|varones|mujeres|resumen|observaciones|firma|director)/

/** Los datos de la unidad educativa escritos arriba de la lista, si los hay. */
export function reconocerInstitucion(hojas = []) {
  for (const hoja of hojas) {
    for (const fila of hoja.filas.slice(0, 15)) {
      const t = textoFila(fila)
      const ue = t.match(/(?:unidad educativa|u\.\s*e\.|colegio|escuela)\s*[:.-]?\s*"?([A-ZÁÉÍÓÚÑa-záéíóúñ0-9 .'-]{3,60})/i)
      if (ue) {
        const code = t.match(/\b(\d{8})\b/)?.[1] ?? ''
        return { name: ue[1].replace(/\s+(distrito|codigo|código|sie|gestion|gestión).*$/i, '').trim().toUpperCase(), code }
      }
    }
  }
  return { name: '', code: '' }
}

/**
 * Lee las hojas y devuelve los cursos. hojas = [{ nombre, filas: [[celda, …], …] }]
 * Devuelve { grupos, avisos }.
 */
export function cursosDesdeHojas(hojas = [], { nivelPorDefecto = '' } = {}) {
  const porCurso = new Map()
  const avisos = []
  let sinCurso = 0

  const sumar = (curso, estudiante) => {
    const c = {
      nivel: curso?.nivel || nivelPorDefecto || '',
      grado: curso?.grado || '',
      paralelo: curso?.paralelo || '',
      turno: curso?.turno || '',
    }
    const clave = `${c.nivel}|${c.grado}|${c.paralelo}|${c.turno}`
    if (!porCurso.has(clave)) porCurso.set(clave, { curso: c, estudiantes: [], vistos: new Set() })
    const g = porCurso.get(clave)
    const id = estudiante.rude || sinTildes(estudiante.nombre)
    if (g.vistos.has(id)) return
    g.vistos.add(id)
    g.estudiantes.push(estudiante)
    if (!c.grado) sinCurso += 1
  }

  for (const hoja of hojas) {
    const filas = separarSiHaceFalta((hoja.filas ?? []).map((f) => (Array.isArray(f) ? f.map(textoCelda) : [])))
    if (!filas.some((f) => textoFila(f))) continue
    const cursoHoja = reconocerCurso(hoja.nombre, { estricto: false })
    const enc = encontrarEncabezado(filas)
    const cols = enc?.cols ?? null
    const colNombre = cols ? null : adivinarColumnaNombre(filas)
    if (!cols && colNombre == null) {
      avisos.push(`La hoja «${hoja.nombre}» no tiene una columna de nombres reconocible.`)
      continue
    }

    // El curso escrito arriba de la tabla (forma 4).
    let cursoArriba = null
    for (const fila of filas.slice(0, enc ? enc.fila : 0)) {
      cursoArriba = reconocerCurso(textoFila(fila)) ?? cursoArriba
    }
    const nivelArriba = filas
      .slice(0, enc ? enc.fila : 10)
      .map((f) => NIVELES.find(([re]) => re.test(sinTildes(textoFila(f))))?.[1])
      .find(Boolean)

    // Lo nombrado arriba («Curso: 6A») manda; si arriba sólo hay un ordinal suelto,
    // manda el nombre de la hoja.
    let cursoActual = (cursoArriba?.fuerte ? cursoArriba : null) ?? cursoHoja ?? cursoArriba
    for (let r = enc ? enc.fila + 1 : 0; r < filas.length; r += 1) {
      const fila = filas[r]
      const texto = textoFila(fila)
      if (!texto) continue
      if (FILA_DE_CIERRE.test(sinTildes(texto))) continue

      const nombre = nombreDeFila(fila, cols, colNombre)
      // Un título entre bloques (forma 3): una fila corta sin nombre de estudiante.
      const celdasLlenas = fila.filter((c) => normalizeText(String(c ?? ''))).length
      if (celdasLlenas <= 3) {
        const titulo = reconocerCurso(texto)
        // Es título si no trae nombre de estudiante, o si lo que ocupa la columna
        // de nombres es el propio curso. Una fila «3ro · A · Mamani Juan» es un
        // estudiante con su curso al lado, no un título.
        if (titulo && (!pareceNombre(nombre) || reconocerCurso(nombre))) {
          cursoActual = { ...titulo, nivel: titulo.nivel || cursoActual?.nivel || '' }
          continue
        }
      }
      if (!pareceNombre(nombre)) continue

      // El curso en columnas de la misma fila (forma 2).
      let curso = cursoActual
      if (cols && 'curso' in cols) {
        const deFila = reconocerCurso(
          `${fila[cols.curso] ?? ''} ${'paralelo' in cols ? `paralelo ${fila[cols.paralelo] ?? ''}` : ''}`,
          { estricto: false },
        ) ?? reconocerCurso(`curso ${fila[cols.curso] ?? ''}`, { estricto: false })
        if (deFila) curso = deFila
      } else if (cols && 'paralelo' in cols && curso) {
        curso = { ...curso, paralelo: normalizeText(fila[cols.paralelo]).toUpperCase().slice(0, 1) || curso.paralelo }
      }
      const nivelFila = cols && 'nivel' in cols ? NIVELES.find(([re]) => re.test(sinTildes(fila[cols.nivel])))?.[1] : ''
      const turnoFila = cols && 'turno' in cols ? TURNOS.find(([re]) => re.test(sinTildes(fila[cols.turno])))?.[1] : ''
      curso = {
        ...(curso ?? {}),
        nivel: nivelFila || curso?.nivel || nivelArriba || cursoHoja?.nivel || '',
        turno: turnoFila || curso?.turno || cursoHoja?.turno || '',
      }

      const rudeCelda = cols && 'rude' in cols ? normalizeText(String(fila[cols.rude] ?? '')) : ''
      sumar(curso, {
        nombre: nombre.replace(/,/g, ' ').replace(/\s+/g, ' ').trim().toUpperCase(),
        rude: rudeCelda.replace(/\s/g, '').toUpperCase(),
        ci: cols && 'ci' in cols ? normalizeText(String(fila[cols.ci] ?? '')) : '',
        genero: cols && 'genero' in cols ? normalizeText(String(fila[cols.genero] ?? '')) : '',
        nacimiento: cols && 'nacimiento' in cols ? normalizeText(String(fila[cols.nacimiento] ?? '')) : '',
      })
    }
  }

  const grupos = [...porCurso.values()]
    .filter((g) => g.estudiantes.length)
    .map((g) => ({
      ...armarCurso(g.estudiantes, { ...g.curso, nivel: g.curso.nivel || 'Nivel por confirmar' }),
      porConfirmar: !g.curso.grado || !g.curso.nivel,
    }))
    .sort((a, b) => a.level.localeCompare(b.level) || Number(a.grade) - Number(b.grade) || a.parallel.localeCompare(b.parallel))

  if (sinCurso) avisos.push(`${sinCurso} estudiante(s) sin curso reconocible: revisa el grado y paralelo de «curso sin grado».`)
  if (grupos.some((g) => g.porConfirmar && g.grade !== 'PENDIENTE')) {
    avisos.push('Hay cursos sin nivel reconocible: elígelo en la lista de cursos.')
  }
  return { grupos, avisos }
}
