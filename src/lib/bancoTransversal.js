/**
 * Banco de actividades transversales de fortalecimiento (documento del usuario,
 * 15-10-2026; el usuario eligió el 16-10 que lo usen el maestro y la familia).
 *
 * «Fortalecer sin dejar de avanzar»: la capacidad que el curso necesita
 * consolidar (comunicación oral, lectura, escritura, pensamiento lógico-
 * matemático o indagación) se practica DENTRO del tema que el PDC ya trabaja,
 * no como una clase aparte. Por eso el maestro elige tema + capacidad, y las
 * tres actividades del banco se reescriben con su tema: el documento las trae
 * ancladas a un contenido de ejemplo y ese contenido aparece tal cual en los
 * pasos.
 *
 * Las tres actividades de cada capacidad son una escalera: Inicio · apoyo
 * guiado, Desarrollo · consolidación, Cierre · profundización. Coinciden con las
 * estaciones de la Estrategia (No logrado, En proceso, Logrado), y así se
 * reparten a las familias según la marca de la Ruta de refuerzo.
 *
 * No son actividades del Ministerio: el documento lo advierte y el PDC lo dice.
 * Cubre Inicial y, en Primaria, Comunicación y Lenguajes, Matemática, Ciencias
 * Naturales y Ciencias Sociales. Las demás áreas siguen con el banco por
 * objetivo (lib/bancoFortalecimiento.js).
 */

export const MATERIAS_TRANSVERSAL = ['ini', 'cyl', 'mat', 'cn', 'cs']

export const CAPACIDADES = [
  { id: 'oral', nombre: 'Comunicación oral', ini: 'Escuchar, conversar, describir y relatar.', pri: 'Explicar, exponer, argumentar y escuchar críticamente.' },
  { id: 'lect', nombre: 'Lectura y comprensión', ini: 'Interpretar imágenes, cuentos, secuencias y símbolos.', pri: 'Comprender información explícita e implícita y valorar fuentes.' },
  { id: 'escr', nombre: 'Escritura y producción', ini: 'Dibujar, realizar grafismos y mensajes emergentes.', pri: 'Planificar, escribir, revisar y comunicar textos.' },
  { id: 'mate', nombre: 'Pensamiento lógico-matemático', ini: 'Clasificar, comparar, ordenar, contar y reconocer patrones.', pri: 'Resolver problemas, medir, representar e interpretar datos.' },
  { id: 'inda', nombre: 'Indagación científica', ini: 'Observar, preguntar, anticipar, probar y contar hallazgos.', pri: 'Investigar, registrar evidencias, analizar y concluir.' },
]
export const capacidadPorId = (id) => CAPACIDADES.find((c) => c.id === id) ?? null

/** Los tres peldaños, en el orden del documento, con su estación. */
export const PELDANOS = [
  { momento: 'Inicio', apoyo: 'Apoyo guiado', estacion: 'N' },
  { momento: 'Desarrollo', apoyo: 'Consolidación', estacion: 'P' },
  { momento: 'Cierre', apoyo: 'Profundización', estacion: 'L' },
]

export const AVISO_TRANSVERSAL =
  'Propuestas pedagógicas para fortalecer sin dejar de avanzar, integradas al contenido del curso (RM 0001/2026, Art. 50). No son actividades ni anexos oficiales del Ministerio de Educación.'

// ~380 KB: se baja al abrir la ventana, igual que el banco por objetivo.
let BANCO = null
export async function cargarTransversal() {
  if (!BANCO) BANCO = (await import('./bancoTransversalDatos.js')).BANCO_TRANSVERSAL
  return BANCO
}

const gradoNumero = (grado) => Number(String(grado ?? '').match(/\d{1,2}/)?.[0] ?? 0)

/** Si el banco transversal cubre esa materia (clave de lib/bancoFortalecimiento.js). */
export const tieneTransversal = (clave) => MATERIAS_TRANSVERSAL.includes(clave)

/** Las tres actividades de una capacidad, para la materia y el grado, en orden. */
export function actividadesDe({ clave, grado, capacidad }) {
  const g = gradoNumero(grado)
  return (BANCO ?? [])
    .filter((a) => a.materia === clave && a.grado === g && a.capacidad === capacidad)
    .sort((a, b) => a.id.localeCompare(b.id))
}

/** El tema como va dentro de una frase: «La adición…» → «la adición…». */
const enFrase = (tema) => {
  const t = String(tema ?? '').trim().replace(/\.$/, '')
  // Las siglas («TIC», «ADN») no se tocan.
  return /^[A-ZÁÉÍÓÚÑ]{2}/.test(t) ? t : t.charAt(0).toLowerCase() + t.slice(1)
}

/**
 * Una actividad reescrita con el tema del PDC: donde el documento dice su
 * contenido de ejemplo, ahora dice el tema del curso. Sin tema, queda como
 * está en el documento.
 */
export function conTema(actividad, tema) {
  const t = enFrase(tema)
  if (!t) return { ...actividad }
  const cambiar = (s) => String(s ?? '').split(actividad.contenido).join(t)
  return { ...actividad, contenido: t, pasos: cambiar(actividad.pasos) }
}

const slug = (s) =>
  String(s ?? '')
    .toLowerCase()
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-|-$/g, '')
    .slice(0, 40)

/**
 * Lo que se guarda en el PDC: una copia, como en el banco por objetivo, para
 * que un PDC entregado no cambie si el banco se corrige.
 */
export function transversalParaPdc({ clave, materia, grado, capacidad, tema }) {
  const acts = actividadesDe({ clave, grado, capacidad })
  if (!acts.length) return null
  const cap = capacidadPorId(capacidad)
  return {
    id: `tr-${clave}-${gradoNumero(grado)}-${capacidad}-${slug(tema) || 'ejemplo'}`,
    tipo: 'transversal',
    clave,
    materia,
    grado: gradoNumero(grado),
    capacidad,
    capacidadNombre: cap?.nombre ?? capacidad,
    dominio: acts[0].dominio,
    tema: tema ? enFrase(tema) : '',
    actividades: acts.map((a) => {
      const x = conTema(a, tema)
      return {
        id: x.id,
        titulo: x.titulo,
        momento: x.momento,
        duracion: x.duracion,
        apoyo: x.apoyo,
        materiales: x.materiales,
        pasos: x.pasos,
        evidencia: x.evidencia,
        familia: x.familia,
        adaptacion: x.adaptacion,
      }
    }),
  }
}

/** Rótulo en el PDC: «Matemática 3.° · Lectura y comprensión». */
export const rotuloTransversal = (f) =>
  f.clave === 'ini'
    ? `${f.capacidadNombre} · ${f.grado === 1 ? 'Primer' : 'Segundo'} año`
    : `${f.materia} ${f.grado}.° · ${f.capacidadNombre}`

/**
 * La actividad que le toca a una familia según la marca del estudiante en la
 * Ruta de refuerzo: No logrado → apoyo guiado, En proceso → consolidación,
 * Logrado → profundización. Sin marca, la de consolidación.
 */
export function actividadParaEstacion(item, nivel) {
  const i = Math.max(0, PELDANOS.findIndex((p) => p.estacion === (nivel || 'P')))
  return item?.actividades?.[i] ?? item?.actividades?.[1] ?? null
}

// ── En la casa (Espacio familia) ────────────────────────────────────────────
// El código de cada estudiante guarda `ind_id = 'tr:<id de la actividad>'`, la
// del peldaño que le toca por su marca, e `indicador = '<capacidad>: <tema>'`.
// Así no hace falta otra tabla: la familia ve la actividad del banco escrita
// con el tema del curso.

export const MATERIA_NOMBRE = {
  ini: 'Desarrollo infantil',
  cyl: 'Comunicación y Lenguajes',
  mat: 'Matemática',
  cn: 'Ciencias Naturales',
  cs: 'Ciencias Sociales',
}

export const esTransversal = (indId) => String(indId ?? '').startsWith('tr:')
export const actividadTransversalPorId = (id) => (BANCO ?? []).find((a) => a.id === id) ?? null

const SIN_TEMA = 'el tema del curso'
/** Lo que la familia lee en «Está fortaleciendo». */
export const indicadorTransversal = (item) => `${item.capacidadNombre}: ${item.tema || SIN_TEMA}`
const temaDelIndicador = (indicador) => {
  const t = String(indicador ?? '').split(': ').slice(1).join(': ')
  return t === SIN_TEMA ? '' : t
}

/** La fila del código para un estudiante, según su marca en la Ruta de refuerzo. */
export const codigoTransversal = (item, nivel) => {
  const a = actividadParaEstacion(item, nivel)
  return a ? { ind_id: `tr:${a.id}`, indicador: indicadorTransversal(item) } : null
}

/**
 * La actividad con la forma que usa la pantalla de la familia (lib/familia.js,
 * actividadDeCasa). `null` si el banco todavía no se bajó o el id no existe.
 */
export function casaTransversal({ indId, indicador, nivel }) {
  const a = actividadTransversalPorId(String(indId ?? '').slice(3))
  if (!a) return null
  const tema = temaDelIndicador(indicador)
  const x = conTema(a, tema)
  const cap = capacidadPorId(a.capacidad)
  const minutos = Number(String(x.duracion).match(/\d+/g)?.pop() ?? 15)
  return {
    completa: true,
    nivel,
    titulo: x.titulo,
    minutos,
    materiales: [x.materiales],
    preparar: tema
      ? `En la escuela están viendo ${tema}. Hoy practican ${cap?.nombre.toLowerCase() ?? ''} con ese tema.`
      : `Hoy practican ${cap?.nombre.toLowerCase() ?? ''} con lo que están viendo en la escuela.`,
    decir: 'Vamos a hacer juntos una actividad corta sobre lo que estás aprendiendo.',
    explicar: [x.pasos],
    practicar: [`Fíjese si: ${x.evidencia.charAt(0).toLowerCase()}${x.evidencia.slice(1)}`],
    ayuda: [x.familia, ...x.adaptacion.split(/(?<=\.)\s+(?=[A-ZÁÉÍÓÚ])/)],
    comprobar: null,
    sinMateriales: 'Sirve cualquier cosa de la casa: granos, botones, papel, un calendario o una etiqueta para leer.',
    seFrustro: 'Paren un momento. Vuelvan a algo más fácil y terminen con algo que sí le salga, para que se quede con algo logrado.',
  }
}

/** El mensaje de WhatsApp cuando lo que va a la casa es una actividad del PDC. */
export function mensajeFamiliaTransversal({ nombre, item, nivel, maestro = '' }) {
  const primerNombre =
    String(nombre ?? '')
      .trim()
      .toLowerCase()
      .replace(/(^|\s)(\p{L})/gu, (_, e, l) => e + l.toUpperCase()) || 'su hija o hijo'
  const a = actividadParaEstacion(item, nivel)
  const area = MATERIA_NOMBRE[item.clave] ?? item.materia ?? ''
  const tema = item.tema ? `estamos viendo ${item.tema}` : 'seguimos avanzando'
  const firma = maestro ? `\n\n${maestro}` : ''
  return `Buen día, familia de ${primerNombre}.\n\nEn ${area} ${tema}. Para que ${primerNombre} fortalezca su ${item.capacidadNombre.toLowerCase()}, les propongo en casa (${a?.duracion ?? '15 minutos'}):\n«${a?.titulo ?? ''}»: ${a?.pasos ?? ''}\n\nGracias por acompañar su aprendizaje.${firma}`
}

/**
 * Las actividades transversales de los PDC de un trimestre (sin repetir), para
 * elegir cuál va a la casa. No necesita el banco: el PDC guarda su copia.
 */
export function transversalesDe(pdcs = []) {
  const vistos = new Map()
  for (const p of pdcs) {
    for (const f of p?.formato_salida?.fortalecimiento ?? []) {
      if (f?.tipo === 'transversal' && f.actividades?.length && !vistos.has(f.id)) vistos.set(f.id, f)
    }
  }
  return [...vistos.values()]
}
