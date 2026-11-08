import { claveCompleta, crearPrueba, editarPrueba } from './pruebasBurbujas.js'
import { analisisPorPregunta, corregir, disenoDePrueba, puntajeDePrueba } from './hojaRespuestas.js'
import { claveEstudiante } from './asistenciaCuaderno.js'

/**
 * «📝 Evaluaciones»: todas las pruebas del cuaderno en un lugar, por trimestre
 * y por curso, y lo que se imprime de varias a la vez (pedido del dueño,
 * 08-11-2026: «debería estar aparte todas las evaluaciones… elegir la impresión
 * por curso o paralelo o todo junto… y el trimestre»).
 *
 * UNA PRUEBA, VARIOS PARALELOS. Antes cada prueba era de un solo curso: la
 * misma prueba en 3.° A, B y C se armaba tres veces, y «imprimir todo junto»
 * no tenía sentido. Ahora cada paralelo sigue teniendo SU trabajo (su fecha, su
 * QR, sus lecturas y sus notas: nada de lo que ya funciona cambia), y los
 * trabajos de la misma prueba comparten `prueba.grupo`. Editar la clave en uno
 * la cambia en todos y recalcula las notas de cada paralelo.
 *
 * EL TRIMESTRE NO SE PIDE: sale de la fecha de la prueba con las fechas de
 * cada trimestre del cuaderno (lib/calendarioEscolar.js).
 *
 * Nada de esto toca la base de datos: los trabajos y las lecturas viven en los
 * datos del cuaderno, con su copia en la cuenta.
 */

const nuevoId = () => `g${Date.now().toString(36)}${Math.random().toString(36).slice(2, 6)}`

/** El trimestre (id del periodo) en que cae una fecha, o null. */
export function trimestreDe(fecha, trimestres = []) {
  if (!fecha) return null
  const t = trimestres.find((p) => p.inicio && p.fin && fecha >= p.inicio && fecha <= p.fin)
  return t?.id ?? null
}

/**
 * Crea la misma prueba en varios cursos, cada uno con su fecha.
 * @param destinos [{ cursoId, fecha }]
 * @returns { trabajos, creadas: [{ cursoId, id }] } o null si falta algo
 */
export function crearPruebaEnCursos(trabajos, destinos = [], { titulo, preguntas, opciones } = {}) {
  const validos = destinos.filter((d) => d?.cursoId && d?.fecha)
  if (!String(titulo ?? '').trim() || !validos.length) return null
  const grupo = validos.length > 1 ? nuevoId() : null
  let acc = trabajos
  const creadas = []
  for (const { cursoId, fecha } of validos) {
    const r = crearPrueba(acc, cursoId, { titulo, fecha, preguntas, opciones, grupo })
    if (!r) return null
    acc = r.trabajos
    creadas.push({ cursoId, id: r.id })
  }
  return { trabajos: acc, creadas }
}

/** Los trabajos de la misma prueba (ella incluida): [{ cursoId, trabajo }]. */
export function hermanasDe(trabajos, cursoId, id) {
  const actual = (trabajos?.[cursoId] ?? []).find((t) => t.id === id)
  if (!actual?.prueba) return []
  const grupo = actual.prueba.grupo
  if (!grupo) return [{ cursoId, trabajo: actual }]
  return Object.entries(trabajos ?? {}).flatMap(([c, lista]) =>
    (lista ?? []).filter((t) => t.prueba?.grupo === grupo).map((trabajo) => ({ cursoId: c, trabajo })),
  )
}

/**
 * Cambia la clave en todos los paralelos de la prueba y recalcula las notas de
 * cada uno con lo que ya se leyó.
 * @returns { trabajos, notas }
 */
export function editarPruebaEnGrupo({ trabajos, notas, lecturas }, cursoId, id, prueba) {
  const hermanas = hermanasDe(trabajos, cursoId, id)
  if (hermanas.length <= 1) return editarPrueba({ trabajos, notas, lecturas }, cursoId, id, prueba)
  const grupo = hermanas[0].trabajo.prueba.grupo
  let acc = { trabajos, notas }
  for (const h of hermanas) {
    acc = editarPrueba({ ...acc, lecturas }, h.cursoId, h.trabajo.id, { ...prueba, grupo })
  }
  return acc
}

/**
 * Lleva una prueba que ya existe a otro paralelo (con su clave). Sirve también
 * para las pruebas armadas antes de que existiera el grupo.
 * @returns { trabajos, id } o null
 */
export function usarEnOtroCurso(trabajos, cursoId, id, { cursoId: destino, fecha }) {
  const actual = (trabajos?.[cursoId] ?? []).find((t) => t.id === id)
  if (!actual?.prueba || !destino || !fecha || destino === cursoId) return null
  const grupo = actual.prueba.grupo ?? nuevoId()
  // Si la prueba todavía no tenía grupo, se lo pone a ella.
  const conGrupo = actual.prueba.grupo
    ? trabajos
    : {
        ...trabajos,
        [cursoId]: trabajos[cursoId].map((t) =>
          t.id === id ? { ...t, prueba: { ...t.prueba, grupo } } : t,
        ),
      }
  const r = crearPrueba(conGrupo, destino, {
    titulo: actual.titulo,
    fecha,
    preguntas: actual.prueba.preguntas.length,
    opciones: actual.prueba.opciones,
    grupo,
  })
  if (!r) return null
  const lista = r.trabajos[destino].map((t) =>
    t.id === r.id
      ? { ...t, sobre: actual.sobre ?? puntajeDePrueba(actual.prueba.preguntas), prueba: { ...actual.prueba, grupo } }
      : t,
  )
  return { trabajos: { ...r.trabajos, [destino]: lista }, id: r.id }
}

/** Cómo va una prueba en un curso: hojas leídas, promedio y en qué paso está. */
export function estadoEnCurso({ curso, trabajo, lecturas }) {
  const leidas = lecturas?.[curso.id]?.[trabajo.id] ?? {}
  const claves = new Set((curso.students ?? []).map((s) => claveEstudiante(s, curso)))
  const notas = Object.entries(leidas)
    .filter(([clave, l]) => claves.has(clave) && Array.isArray(l?.r))
    .map(([, l]) => corregir(trabajo.prueba.preguntas, l.r).aciertos)
  const estudiantes = claves.size
  const promedio = notas.length
    ? Math.round((notas.reduce((a, b) => a + b, 0) / notas.length) * 10) / 10
    : null
  const paso = !claveCompleta(trabajo.prueba)
    ? 'sin-clave'
    : notas.length === 0
      ? 'sin-leer'
      : notas.length < estudiantes
        ? 'leyendo'
        : 'lista'
  return { leidas: notas.length, estudiantes, promedio, paso }
}

/**
 * Todas las pruebas de los cursos del cuaderno, juntando los paralelos de la
 * misma prueba. La más reciente primero.
 * @returns [{ clave, titulo, fecha, sobre, trimestres, items: [{ curso, trabajo, trimestreId, ...estado }],
 *            leidas, estudiantes, paso }]
 */
export function evaluacionesDelCuaderno({ cursos = [], trabajos = {}, lecturas = {}, trimestres = [] }) {
  const porClave = new Map()
  for (const curso of cursos) {
    for (const trabajo of trabajos?.[curso.id] ?? []) {
      if (!trabajo?.prueba) continue
      const clave = trabajo.prueba.grupo ?? trabajo.id
      if (!porClave.has(clave)) porClave.set(clave, [])
      porClave.get(clave).push({
        curso,
        trabajo,
        trimestreId: trimestreDe(trabajo.fecha, trimestres),
        ...estadoEnCurso({ curso, trabajo, lecturas }),
      })
    }
  }
  const ORDEN = { 'sin-clave': 0, 'sin-leer': 1, leyendo: 2, lista: 3 }
  return [...porClave.entries()]
    .map(([clave, items]) => {
      items.sort((a, b) => a.curso.label.localeCompare(b.curso.label, 'es'))
      const fecha = items.map((i) => i.trabajo.fecha).sort()[0]
      return {
        clave,
        titulo: items[0].trabajo.titulo,
        fecha,
        sobre: puntajeDePrueba(items[0].trabajo.prueba.preguntas),
        trimestres: [...new Set(items.map((i) => i.trimestreId).filter(Boolean))],
        items,
        leidas: items.reduce((a, i) => a + i.leidas, 0),
        estudiantes: items.reduce((a, i) => a + i.estudiantes, 0),
        // El paso más atrasado de sus paralelos.
        paso: items.map((i) => i.paso).sort((a, b) => ORDEN[a] - ORDEN[b])[0],
        conTexto: items[0].trabajo.prueba.preguntas.some((p) => String(p.texto ?? '').trim()),
      }
    })
    .sort((a, b) => b.fecha.localeCompare(a.fecha))
}

/**
 * Deja sólo lo de un trimestre y un curso. Con curso, la prueba muestra sólo
 * ese paralelo; con trimestre, sólo los paralelos que la tomaron en él.
 */
export function filtrarEvaluaciones(lista = [], { trimestreId = null, cursoIds = null } = {}) {
  return lista
    .map((e) => {
      const items = e.items.filter(
        (i) =>
          (!trimestreId || i.trimestreId === trimestreId) &&
          (!cursoIds || cursoIds.includes(i.curso.id)),
      )
      return items.length === e.items.length ? e : { ...e, items }
    })
    .filter((e) => e.items.length)
}

/** Los cursos agrupados por grado («3.°»), para elegir «todo el grado». */
export function gradosDe(cursos = []) {
  const grados = new Map()
  for (const c of cursos) {
    const clave = `${c.level ?? ''}|${c.grade ?? ''}`
    if (!grados.has(clave)) grados.set(clave, { clave, etiqueta: `${c.grade ?? ''}°`, cursos: [] })
    grados.get(clave).cursos.push(c)
  }
  return [...grados.values()]
}

export const QUE_IMPRIMIR = [
  { id: 'hojas', etiqueta: 'Hojas de respuestas', ayuda: 'Una por estudiante, con su nombre y QR' },
  { id: 'cuestionario', etiqueta: 'Cuestionario', ayuda: 'Las preguntas escritas, una vez por prueba' },
  { id: 'clave', etiqueta: 'Clave del maestro', ayuda: 'Las respuestas correctas' },
  { id: 'resultados', etiqueta: 'Resultados de cada prueba', ayuda: 'Aciertos por estudiante y las preguntas más falladas' },
  { id: 'notas', etiqueta: 'Notas del trimestre', ayuda: 'Una tabla por curso con todas las pruebas, para el archivo' },
]

/** Hasta aquí sale en un solo PDF; más grande, un .zip con un PDF por curso
 * (el cuadernillo de 115 páginas no llegaba a armarse en el celular). */
export const PAGINAS_UN_PDF = 60

/** Páginas que ocupan las hojas de respuestas de una prueba en un curso. */
export function paginasDeHojas(trabajo, estudiantes) {
  const d = disenoDePrueba(trabajo.prueba)
  return Math.ceil(Math.max(0, estudiantes) / (d.media ? 2 : 1))
}

// Con dos versiones se imprimen los dos cuestionarios.
const paginasCuestionario = (trabajo) =>
  Math.max(1, Math.ceil(trabajo.prueba.preguntas.length / 9)) * (trabajo.prueba.versiones ? 2 : 1)

/**
 * Lo que va a salir: por curso (hojas y resultados) y por prueba (cuestionario
 * y clave, una sola vez aunque la tomen tres paralelos).
 * @param evaluaciones ya filtradas (las elegidas)
 * @param que { hojas, cuestionario, clave, resultados }
 * @returns { porCurso: [{ curso, items, paginas }], porPrueba: [{ evaluacion, cuestionario, clave, paginas }],
 *            paginas, enZip }
 */
export function planDeImpresion(evaluaciones = [], que = {}) {
  const cursos = new Map()
  const porPrueba = []
  for (const e of evaluaciones) {
    for (const item of e.items) {
      if (!cursos.has(item.curso.id)) cursos.set(item.curso.id, { curso: item.curso, items: [], paginas: 0 })
      const c = cursos.get(item.curso.id)
      c.items.push(item)
      if (que.hojas) c.paginas += paginasDeHojas(item.trabajo, item.estudiantes)
      if (que.resultados) c.paginas += 1
    }
    const conCuestionario = Boolean(que.cuestionario && e.conTexto)
    const conClave = Boolean(que.clave)
    if (conCuestionario || conClave) {
      porPrueba.push({
        evaluacion: e,
        cuestionario: conCuestionario,
        clave: conClave,
        paginas: (conCuestionario ? paginasCuestionario(e.items[0].trabajo) : 0) + (conClave ? 1 : 0),
      })
    }
  }
  if (que.notas) for (const c of cursos.values()) c.paginas += 1
  const porCurso = [...cursos.values()]
    .filter((c) => c.paginas > 0)
    .sort((a, b) => a.curso.label.localeCompare(b.curso.label, 'es'))
  // Una hoja con el nombre del curso antes de sus hojas, si hay más de uno.
  const separadores = porCurso.length > 1 ? porCurso.length : 0
  const paginas =
    porCurso.reduce((a, c) => a + c.paginas, 0) + porPrueba.reduce((a, p) => a + p.paginas, 0) + separadores
  const archivos = porCurso.length + (porPrueba.length ? 1 : 0)
  return { porCurso, porPrueba, paginas, enZip: paginas > PAGINAS_UN_PDF && archivos > 1 }
}

/** «3.° A, B y C» para la etiqueta de una prueba de varios paralelos. */
export function cursosDeEvaluacion(e) {
  const labels = e.items.map((i) => i.curso.label)
  if (labels.length === 1) return labels[0]
  const grados = new Set(e.items.map((i) => `${i.curso.level ?? ''}|${i.curso.grade}`))
  const terminaEnParalelo = e.items.every(
    (i) => i.curso.parallel && i.curso.label.trim().endsWith(String(i.curso.parallel)),
  )
  if (grados.size === 1 && terminaEnParalelo) {
    const p = e.items.map((i) => String(i.curso.parallel))
    const base = labels[0].trim().slice(0, -p[0].length).trim()
    const bases = new Set(e.items.map((i, k) => i.curso.label.trim().slice(0, -p[k].length).trim()))
    if (bases.size === 1) return `${base} ${p.slice(0, -1).join(', ')} y ${p[p.length - 1]}`
  }
  return `${labels.slice(0, -1).join(', ')} y ${labels[labels.length - 1]}`
}

/**
 * La misma prueba en todos sus paralelos, lado a lado (parte 2, 08-11-2026):
 * el promedio de cada uno y el análisis por pregunta con todas las hojas
 * juntas, que con 90 hojas dice mucho más que con 30.
 * @returns { paralelos: [{ curso, trabajo, leidas, estudiantes, promedio }], analisis, hojas }
 */
export function comparacionDeParalelos({ trabajos, lecturas, cursos = [], cursoId, id }) {
  const hermanas = hermanasDe(trabajos, cursoId, id)
  const paralelos = hermanas
    .map((h) => {
      const curso = cursos.find((c) => c.id === h.cursoId)
      return curso ? { curso, trabajo: h.trabajo, ...estadoEnCurso({ curso, trabajo: h.trabajo, lecturas }) } : null
    })
    .filter(Boolean)
    .sort((a, b) => a.curso.label.localeCompare(b.curso.label, 'es'))
  // Las hojas de todos los paralelos, con la clave de esta (es la misma en todos).
  const actual = hermanas.find((h) => h.cursoId === cursoId)?.trabajo
  const todas = {}
  for (const p of paralelos) {
    for (const [clave, l] of Object.entries(lecturas?.[p.curso.id]?.[p.trabajo.id] ?? {})) {
      todas[`${p.curso.id}:${clave}`] = l
    }
  }
  return {
    paralelos,
    hojas: Object.keys(todas).length,
    analisis: actual ? analisisPorPregunta(actual.prueba.preguntas, todas) : [],
  }
}
