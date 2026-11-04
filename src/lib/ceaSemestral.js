import { ETAPAS_CEA_TECNICA } from '../constants/sep.js'
import { temasDeModulo, titular } from './contenidosModulares.js'
import { esCeaHumanistica, nombreModuloHumanistica } from './ceaHumanistica.js'

/**
 * CEA técnico se planifica por SEMESTRE y por MÓDULO, no por trimestre y N° de
 * PDC (ver docs/CEA-PLAN-SEMESTRAL.md; pedido del usuario, 06-10-2026).
 *
 * - El semestre académico son 5 meses calendario (Lineamientos EPJA §5.8).
 * - Cada etapa técnica es un semestre de la formación con 5 módulos de 100 h,
 *   numerados de I a XX a lo largo de los dos años (Lineamientos §5.18).
 * - 100 períodos por mes y 500 por semestre: un módulo ≈ un mes.
 * - El V y el X son EMERGENTES (los escribe el centro con la comunidad); el XV
 *   es Emprendimiento Productivo y el XX, Modalidades de Graduación.
 *
 * Cómo se guarda, sin migración: en `pdcs`, `trimestre` es el SEMESTRE de la
 * gestión (1 o 2; la restricción admite de 1 a 3) y `num_pdc` es el MÓDULO del
 * semestre (1 a 5; admite de 1 a 9).
 */

export const MODULOS_POR_SEMESTRE = 5
export const NUMEROS_MODULO = [1, 2, 3, 4, 5]

/**
 * El plan del SEMESTRE entero se guarda con N° 9: ningún módulo lo usa (van del
 * 1 al 5) y así no se confunde con el plan del módulo 1 al agrupar «Mis PDC»,
 * al reconocer borradores ni al decidir si ya se pagó.
 */
export const NUM_PLAN_SEMESTRAL = 9
export const esPlanSemestral = (p) =>
  p?.nivel === 'CEA' && Number(p?.num_pdc) === NUM_PLAN_SEMESTRAL

/** Cómo se nombra el número de un plan: «PDC 2», «Módulo 3», «MIF 4» o «Plan semestral». */
export function nombreDelNumero(p, num = p?.num_pdc) {
  if (p?.nivel === 'CEA' && Number(num) === NUM_PLAN_SEMESTRAL) return 'Plan semestral'
  if (esCeaTecnica(p)) return `Módulo ${num}`
  if (esCeaHumanistica(p)) return nombreModuloHumanistica(p.grado, num)
  return `PDC ${num}`
}

/** ¿Este PDC es de CEA técnico? (la humanística está en ceaHumanistica.js). */
export const esCeaTecnica = (d) => d?.nivel === 'CEA' && ETAPAS_CEA_TECNICA.includes(d?.grado)

/**
 * Los dos semestres de la gestión, con las fechas de desarrollo curricular de
 * la RM 0001/2026 Alternativa (art. 12). Otro año, el facilitador las cambia.
 */
export const SEMESTRES_GESTION = [
  {
    n: 1,
    nombre: 'Primer Semestre',
    corto: '1.er semestre',
    meses: 'febrero a junio',
    desde: '2026-02-09',
    hasta: '2026-06-29',
  },
  {
    n: 2,
    nombre: 'Segundo Semestre',
    corto: '2.º semestre',
    meses: 'julio a diciembre',
    desde: '2026-07-20',
    hasta: '2026-12-01',
  },
]
export const semestreDeGestion = (n) =>
  SEMESTRES_GESTION.find((s) => s.n === Number(n)) ?? SEMESTRES_GESTION[0]

/**
 * El período en pantalla: «1.er semestre» en el CEA que va por módulos (allí
 * `trimestre` guarda el semestre) y «2° trimestre» en todo lo demás.
 */
export const rotuloPeriodo = (p) =>
  esCeaTecnica(p) || esCeaHumanistica(p)
    ? semestreDeGestion(p?.trimestre).corto
    : `${p?.trimestre}° trimestre`

/** «Primer Semestre / 2026», como lo pide el encabezado del documento del CEA. */
export const textoSemestre = (n, gestion = new Date().getFullYear()) =>
  `${semestreDeGestion(n).nombre} / ${gestion}`

const ROMANOS = [
  '',
  'I',
  'II',
  'III',
  'IV',
  'V',
  'VI',
  'VII',
  'VIII',
  'IX',
  'X',
  'XI',
  'XII',
  'XIII',
  'XIV',
  'XV',
  'XVI',
  'XVII',
  'XVIII',
  'XIX',
  'XX',
]

/** El número del módulo en la malla (I a XX): la etapa decide desde dónde se cuenta. */
export function romanoDelModulo(etapa, pos) {
  const i = ETAPAS_CEA_TECNICA.indexOf(etapa)
  const n = (i < 0 ? 0 : i) * MODULOS_POR_SEMESTRE + Number(pos)
  return ROMANOS[n] ?? String(n)
}

const sinTildes = (s) =>
  String(s ?? '')
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .toLowerCase()

/** Qué clase de módulo es: el quinto de cada semestre tiene su regla propia. */
export function tipoDeModulo(contenido) {
  const t = sinTildes(contenido?.titulo)
  if (/emergente/.test(t)) return 'emergente'
  if (/emprendimiento/.test(t)) return 'emprendimiento'
  if (/graduacion/.test(t)) return 'graduacion'
  return 'regular'
}

/**
 * Los módulos de una carrera en una etapa, en el orden de la malla. El catálogo
 * los reparte en «trimestres» 1-3 y semanas (CONTRATO-CEA-BTH.md): ese reparto
 * es el orden. Las filas trampa del catálogo no cuentan (ver marcas_catalogo).
 *
 * @returns [{ pos, contenido, tipo }]
 */
export function modulosDeEtapa(contenidos = []) {
  let lista = contenidos
    .filter((c) => !/Referencia interna/i.test(c?.notas ?? ''))
    .sort(
      (a, b) =>
        Number(a.trimestre) - Number(b.trimestre) ||
        Number(a.semana_sugerida ?? 0) - Number(b.semana_sugerida ?? 0) ||
        String(a.titulo).localeCompare(String(b.titulo)),
    )
  // La malla son 5 por semestre. Gastronomía · Técnico Básico trae 6 (uno sin
  // desglose): numerarlos todos daría un «VI» que es de Técnico Auxiliar. Sobran
  // primero los que no traen desglose ni son el especial del semestre.
  while (lista.length > MODULOS_POR_SEMESTRE) {
    const i = lista.findLastIndex(
      (c) => !String(c?.descripcion ?? '').trim() && tipoDeModulo(c) === 'regular',
    )
    if (i < 0) break
    lista = lista.filter((_, k) => k !== i)
  }
  return lista
    .slice(0, MODULOS_POR_SEMESTRE)
    .map((contenido, i) => ({ pos: i + 1, contenido, tipo: tipoDeModulo(contenido) }))
}

/** «MÓDULO VII · Nutrición y dietética I», o sólo el rótulo si no hay título. */
export function rotuloDelModulo(etapa, m) {
  const titulo = titular(m?.contenido?.titulo ?? '')
  return `MÓDULO ${romanoDelModulo(etapa, m?.pos ?? 1)}${titulo ? ` · ${titulo}` : ''}`
}

/** El siguiente módulo: del 5.º se pasa al 1.º del otro semestre de la gestión. */
export function moduloSiguiente({ trimestre, num_pdc }) {
  const s = Number(trimestre) || 1
  const m = Number(num_pdc) || 1
  if (m < MODULOS_POR_SEMESTRE) return { trimestre: s, num_pdc: m + 1 }
  if (s < SEMESTRES_GESTION.length) return { trimestre: s + 1, num_pdc: 1 }
  return null
}

// ── El plan del semestre ─────────────────────────────────────────────────────

const fecha = (iso) => new Date(`${iso}T12:00:00`)
const MESES = [
  'enero',
  'febrero',
  'marzo',
  'abril',
  'mayo',
  'junio',
  'julio',
  'agosto',
  'septiembre',
  'octubre',
  'noviembre',
  'diciembre',
]
const ddmes = (d) => `${d.getDate()} de ${MESES[d.getMonth()]}`

/**
 * El tiempo de cada módulo: el desarrollo curricular del semestre partido en
 * cinco tramos iguales (un módulo ≈ un mes). «9 de febrero al 8 de marzo».
 */
export function tiemposDelSemestre(n, cuantos = MODULOS_POR_SEMESTRE) {
  return tiemposPorPeso(n, Array(cuantos).fill(1))
}

/**
 * Igual, pero cada tramo dura lo que pesa: en la primaria humanística un MIF
 * de 120 h ocupa más semanas que uno de 80 h.
 */
export function tiemposPorPeso(n, pesos = []) {
  const s = semestreDeGestion(n)
  const ini = fecha(s.desde).getTime()
  const fin = fecha(s.hasta).getTime()
  const total = pesos.reduce((a, p) => a + (Number(p) || 0), 0) || 1
  let acumulado = 0
  return pesos.map((p, i) => {
    const a = new Date(ini + ((fin - ini) * acumulado) / total)
    acumulado += Number(p) || 0
    const b = new Date(
      ini + ((fin - ini) * acumulado) / total - (i < pesos.length - 1 ? 86400000 : 0),
    )
    return `${ddmes(a)} al ${ddmes(b)}`
  })
}

// La gradación de los perfiles por nivel (Lineamientos §5.17.3): ejecutar en
// Básico, implementar en Auxiliar, gestionar en Medio.
const GRADO = {
  'Técnico Básico': {
    hacer: 'Ejecuta procedimientos básicos de',
    decidir: 'iniciativas de emprendimiento individuales, familiares o comunitarias',
    alcance: 'básicos',
  },
  'Técnico Auxiliar': {
    hacer: 'Implementa con mayor profundidad y precisión los procesos de',
    decidir: 'emprendimientos productivos con su comunidad',
    alcance: 'integrales',
  },
  'Técnico Medio I': {
    hacer: 'Gestiona con autonomía los procesos de',
    decidir: 'la gestión y el control de procesos productivos',
    alcance: 'especializados',
  },
  'Técnico Medio II': {
    hacer: 'Gestiona con autonomía y liderazgo los procesos de',
    decidir: 'la gestión, supervisión y control de procesos productivos',
    alcance: 'especializados',
  },
}
const gradoDe = (etapa) => GRADO[etapa] ?? GRADO['Técnico Básico']

const enMinuscula = (t) => {
  const x = titular(t)
  return x ? x.charAt(0).toLowerCase() + x.slice(1) : ''
}
const enumerar = (lista) =>
  lista.length <= 1 ? (lista[0] ?? '') : `${lista.slice(0, -1).join(', ')} y ${lista.at(-1)}`

/**
 * La fila del plan semestral de UN módulo, ya redactada. Todo es borrador: el
 * facilitador lo corrige. El emergente lo define el centro con la comunidad,
 * pero la malla de los Planes y Programas de Técnica EPJA le sugiere unidades
 * («1. Diseño mecánico asistido por computadora · 2. Resistencia de los
 * materiales · 3. Otros» en Electricidad Industrial): salen precargadas como
 * propuesta, sin el «Otros», que es el hueco que deja la norma para el centro.
 * Antes salía en blanco y el facilitador creía que faltaban datos.
 */
export function filaDelModulo(etapa, m, tiempo = '') {
  const g = gradoDe(etapa)
  const emergente = m.tipo === 'emergente'
  const unidades = temasDeModulo(m.contenido)
    .map((t) => titular(t.titulo))
    .filter((u) => !(emergente && /^otros?\.?$/i.test(u.trim())))
  // «emergente» no nombra nada: en la redacción va lo que sugiere la malla.
  const nombre = emergente ? enumerar(unidades.map(enMinuscula)) : enMinuscula(m.contenido?.titulo)
  const base = {
    pos: m.pos,
    romano: romanoDelModulo(etapa, m.pos),
    titulo: titular(m.contenido?.titulo ?? ''),
    tipo: m.tipo,
    tiempo,
  }
  if (emergente && !unidades.length)
    return {
      ...base,
      unidades: [],
      objetivo: '',
      producto: '',
      criterios: { ser: '', saber: '', hacer: '', decidir: '' },
      aviso: 'Módulo emergente: lo definen el centro y la comunidad a partir del diagnóstico.',
    }
  // Hasta tres en la redacción: con once unidades, el objetivo y el criterio de
  // Saber se volvían un párrafo que nadie lee. Todas van en su columna.
  const nombradas = unidades.slice(0, 3).map((u) => enMinuscula(u))
  const lista = !unidades.length
    ? nombre
    : unidades.length > 3
      ? `${nombradas.join(', ')}, entre otras unidades del módulo`
      : enumerar(nombradas)
  return {
    ...base,
    unidades,
    ...(emergente && {
      aviso:
        'Módulo emergente: las unidades son las que sugiere la malla SEP; el centro y la comunidad pueden cambiarlas según el diagnóstico.',
    }),
    objetivo: `Fortalecemos la responsabilidad, el trabajo comunitario y el cuidado de la Madre Tierra, comprendiendo ${lista}, mediante prácticas de taller con conocimientos ${g.alcance} de ${emergente ? 'la especialidad' : nombre}, para impulsar ${g.decidir}.`,
    producto:
      m.tipo === 'emprendimiento'
        ? 'Perfil de emprendimiento productivo presentado a la comunidad.'
        : m.tipo === 'graduacion'
          ? 'Trabajo de la modalidad de graduación elegida, defendido ante el tribunal.'
          : `Práctica demostrativa de ${nombre}, con su registro de procesos.`,
    criterios: {
      ser: 'Muestra responsabilidad, puntualidad y respeto a las normas de seguridad en el taller.',
      saber: unidades.length ? `Explica ${lista}.` : `Explica los fundamentos de ${nombre}.`,
      hacer: `${g.hacer} ${nombre}.`,
      decidir: `Propone mejoras y ${g.decidir.startsWith('la ') ? 'asume ' : 'plantea '}${g.decidir} a partir de lo aprendido.`,
    },
  }
}

/** El plan del semestre: una fila por módulo de la etapa, con su tiempo. */
export function planDelSemestre({ etapa, semestre, modulos = [] }) {
  const tiempos = tiemposDelSemestre(semestre, Math.max(modulos.length, 1))
  return modulos.map((m, i) => filaDelModulo(etapa, m, tiempos[i]))
}
