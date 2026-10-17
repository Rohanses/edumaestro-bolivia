import { AREAS_REFUERZO } from './rutaRefuerzoDatos.js'
import { EN_CASA } from './rutaRefuerzo.js'
import { ACTIVIDADES_CASA } from './familiaDatos.js'
import { casaTransversal, codigoTransversal, esTransversal } from './bancoTransversal.js'

/**
 * Espacio familia · Fase 1 (pedido del usuario, 14-10-2026): la «alianza con
 * la familia» de la Estrategia Nacional de Fortalecimiento llevada a la casa.
 *
 *   1. El maestro marca a cada estudiante en la Ruta de refuerzo.
 *   2. Le da a cada familia un código de SU hijo (uno por estudiante: con uno
 *      por curso, cualquier padre vería a todos los niños).
 *   3. El padre, con su propia cuenta (el niño no tiene), hace en casa una
 *      actividad de 10 a 15 minutos.
 *   4. Marca «lo hicimos», «le costó» o «no pudimos» y el maestro lo ve.
 *
 * Aquí van las reglas puras; las consultas, en familiaQueries.js.
 */

// Sin 0/O, 1/I/L: el padre copia el código de un mensaje o de una tira de
// papel, y esas letras se confunden a simple vista.
const ALFABETO = 'ABCDEFGHJKMNPQRSTUVWXYZ23456789'

/** Un código nuevo de 8 caracteres. `aleatorio` se inyecta en los tests. */
export function generarCodigo(aleatorio = aleatorioSeguro) {
  let s = ''
  for (let i = 0; i < 8; i += 1) s += ALFABETO[Math.floor(aleatorio() * ALFABETO.length) % ALFABETO.length]
  return s
}

function aleatorioSeguro() {
  const a = new Uint32Array(1)
  crypto.getRandomValues(a)
  return a[0] / 2 ** 32
}

/** Lo que escribió el padre, como se guarda: sin guiones ni espacios, en mayúsculas. */
export const normalizarCodigo = (texto) =>
  String(texto ?? '')
    .toUpperCase()
    .replace(/[^A-Z0-9]/g, '')

/** Para mostrar: «K7Q2-M9XD», más fácil de dictar y de copiar. */
export const formatoCodigo = (codigo) => {
  const c = normalizarCodigo(codigo)
  return c.length === 8 ? `${c.slice(0, 4)}-${c.slice(4)}` : c
}

export const codigoValido = (texto) => /^[A-Z0-9]{8}$/.test(normalizarCodigo(texto))

/**
 * La etapa que ve la familia. El maestro sigue viendo No logrado / En proceso /
 * Logrado; a la casa le llega en lenguaje positivo, porque un «No logrado» en
 * rojo preocupa o desanima y no ayuda a acompañar. En Inicial sólo hay dos
 * grupos: En proceso es el de apoyo, pero el niño ya está practicando.
 */
export const ETAPAS = [
  { id: 'empezando', icono: '🌱', texto: 'Estamos empezando' },
  { id: 'practicando', icono: '🌿', texto: 'Seguimos practicando' },
  { id: 'seguro', icono: '⭐', texto: 'Lo hace con seguridad' },
]
export function etapaFamilia(nivel) {
  if (nivel === 'N') return 0
  if (nivel === 'P') return 1
  if (nivel === 'L') return 2
  return null
}

/** El nombre como lo lee una familia: la nómina del SIE viene en MAYÚSCULAS. */
export const nombreLegible = (nombre) =>
  String(nombre ?? '')
    .trim()
    .toLowerCase()
    .replace(/(^|\s)(\p{L})/gu, (_, e, l) => e + l.toUpperCase())

const AYUDA_GENERAL = {
  mat: [
    'Use cosas de la casa para contar y juntar: así se entiende mejor.',
    'Pregunte «¿cómo lo pensaste?» antes de decir si está bien.',
    'No le dé el resultado: si se traba, use números más chicos.',
  ],
  cyl: [
    'Lean juntos sin apurar: leer lento y bien es mejor que rápido.',
    'Si se equivoca, señale la palabra y deje que lo intente otra vez.',
    'Pregúntele qué entendió y escuche hasta el final.',
  ],
  ini: [
    'Muestre primero y deje que copie: aprende mirando.',
    'Acompañe de cerca al principio y suelte poco a poco.',
    'Celebre cada intento, salga perfecto o no.',
  ],
}

/**
 * La actividad de hoy para un código. Con actividad escrita para ese indicador
 * y grupo (los tres temas con secuencia del Ministerio), la completa; si no, una
 * corta con la sugerencia «En casa» de la Ruta, para que ninguna familia
 * vinculada se quede sin nada que hacer.
 */
export function actividadDeCasa({ areaClave, indId, nivel, indicador = '' }) {
  // Una actividad del banco transversal que el maestro puso en su PDC.
  if (esTransversal(indId)) {
    const t = casaTransversal({ indId, indicador, nivel })
    if (t) return t
  }
  const niveles = AREAS_REFUERZO[areaClave]?.niveles ?? ['N', 'P', 'L']
  // Sin marca todavía: la actividad del grupo de apoyo, que es la que menos supone.
  const n = niveles.includes(nivel) ? nivel : niveles[0]
  const escrita = ACTIVIDADES_CASA[indId]?.[n]
  if (escrita) return { ...escrita, completa: true, nivel: n }
  const casa = EN_CASA[areaClave]?.[n] ?? ''
  return {
    completa: false,
    nivel: n,
    titulo: '10 minutos en casa',
    minutos: 10,
    materiales: areaClave === 'cyl' ? ['Un cuento o texto corto de la casa'] : ['Cosas de la casa: granos, tapitas, papel y lápiz'],
    preparar: indicador ? `Lo que su maestro está trabajando: «${String(indicador).replace(/\.$/, '')}».` : '',
    decir: 'Vamos a practicar juntos un ratito, como un juego.',
    explicar: casa ? [casa] : [],
    practicar: ['Háganlo 10 minutos, unos días a la semana.', 'Al terminar, cuéntenle al maestro cómo les fue.'],
    ayuda: AYUDA_GENERAL[areaClave] ?? AYUDA_GENERAL.mat,
    comprobar: null,
    sinMateriales: 'Sirve cualquier cosa de la casa: granos, botones, piedritas, un calendario o una etiqueta para leer.',
    seFrustro: 'Paren un momento. Vuelvan a algo más fácil y terminen con algo que sí le salga, para que se quede con algo logrado.',
  }
}

/** Los cuatro momentos de cada actividad, en orden. */
export const MOMENTOS = ['Preparar', 'Explicar', 'Practicar', 'Comprobar']

export const RESULTADOS = {
  si: { icono: '🙂', texto: 'Lo hicimos' },
  costo: { icono: '😐', texto: 'Le costó' },
  no: { icono: '⏸️', texto: 'No pudimos' },
}

/**
 * Las filas que el maestro guarda para su curso: un código por estudiante,
 * con el indicador que está trabajando y la marca del diagnóstico. Los que ya
 * tenían código lo conservan (la familia ya lo escribió); los nuevos reciben
 * uno que no choque con ninguno de este lote ni de los existentes.
 *
 * `claves`: estudiante → resumen de su clave (codigoDeEstudiante). NUNCA la
 * clave misma: lleva el RUDE, y no tiene por qué salir del Cuaderno.
 */
export function filasDeCodigos({
  curso,
  estudiantes,
  claves,
  areaClave,
  indicador,
  nivelDe,
  item = null,
  existentes = [],
  docenteNombre = '',
  unidadEducativa = '',
  aleatorio,
}) {
  const porClave = new Map(existentes.map((e) => [e.clave, e.codigo]))
  const usados = new Set(existentes.map((e) => e.codigo))
  return estudiantes.map((s) => {
    const clave = claves.get(s)
    let codigo = porClave.get(clave)
    if (!codigo) {
      do codigo = generarCodigo(aleatorio)
      while (usados.has(codigo))
      usados.add(codigo)
    }
    const nivel = nivelDe(s) || null
    // Una actividad del PDC (banco transversal): a cada familia, la del peldaño
    // que le toca por la marca de su hijo.
    const lo = item ? codigoTransversal(item, nivel) : { ind_id: indicador.id, indicador: indicador.texto }
    return {
      codigo,
      curso_id: curso.id,
      clave,
      estudiante: nombreLegible(s.name),
      curso_label: curso.label ?? '',
      grado: String(curso.grade ?? ''),
      area_clave: item ? item.clave : areaClave,
      ind_id: lo.ind_id,
      indicador: lo.indicador,
      nivel,
      docente_nombre: docenteNombre,
      unidad_educativa: unidadEducativa,
      actualizado: new Date().toISOString(),
    }
  })
}

/** La línea que se suma al mensaje de WhatsApp cuando el estudiante ya tiene código. */
export function lineaDelCodigo(codigo, origen = 'https://pdcfaster.com') {
  return `Para practicar en casa con actividades cortas, entren a ${origen}/familia, creen su cuenta (solo el papá o la mamá) e ingresen este código: ${formatoCodigo(codigo)}. El código es solo para su hija o hijo.`
}

/**
 * Lo que el maestro ve de una familia: si está vinculada y cómo le fue en las
 * últimas veces (lo más nuevo primero).
 */
export function resumenFamilia({ codigo, vinculos = [], registros = [] }) {
  const vinculada = vinculos.some((v) => v.codigo === codigo)
  const suyos = registros.filter((r) => r.codigo === codigo).sort((a, b) => String(b.creado).localeCompare(String(a.creado)))
  const nota = suyos.find((r) => r.nota)?.nota ?? ''
  return { vinculada, ultimos: suyos.slice(0, 5), nota, total: suyos.length }
}

/** Los registros de los últimos 7 días, día por día (lunes a domingo de esta semana). */
export function semanaDe(registros = [], hoy = new Date()) {
  const inicio = new Date(hoy)
  inicio.setHours(0, 0, 0, 0)
  inicio.setDate(inicio.getDate() - ((inicio.getDay() + 6) % 7)) // lunes
  const dias = Array.from({ length: 7 }, () => '')
  for (const r of registros) {
    const d = new Date(r.creado)
    const i = Math.floor((d - inicio) / 86400000)
    if (i < 0 || i > 6) continue
    // En un mismo día manda lo mejor: si un intento costó y otro salió, salió.
    if (r.resultado === 'si' || !dias[i]) dias[i] = r.resultado
  }
  return dias
}
