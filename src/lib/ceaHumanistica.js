import { ETAPAS_CEA_HUMANISTICA } from '../constants/sep.js'
import { titular } from './contenidosModulares.js'
// Importación circular a propósito: ceaSemestral nombra los módulos humanísticos
// y aquí se usan sus tiempos; sólo se llaman dentro de funciones.
import { tiemposDelSemestre, tiemposPorPeso } from './ceaSemestral.js'
import {
  EMERGENTES_PRIMARIA_EPJA,
  MIF_PRIMARIA_EPJA,
  MODULOS_SECUNDARIA_EPJA,
} from './ceaHumanisticaDatos.js'

/**
 * La formación HUMANÍSTICA del CEA por semestre y módulo (06-10-2026; ver
 * docs/CEA-PLAN-SEMESTRAL.md §7). Se organiza distinto de la técnica:
 *
 * - SECUNDARIA (Aplicados, Complementarios, Especializados): cada área tiene un
 *   Módulo I y un Módulo II de 100 períodos, y los DOS van en el mismo semestre
 *   (2 períodos diarios por área, 200 por semestre; Planes y Programas EPJA
 *   p. 25). Las áreas van de a pares: Matemática con Ciencias Naturales en un
 *   semestre y Comunicación y Lenguajes con Ciencias Sociales en el otro; cuál va
 *   primero lo decide el centro (RM 0001/2026 Alternativa, art. 45).
 * - PRIMARIA (Elementales, Avanzados): Módulos Integrados Fundamentales (MIF),
 *   3 por semestre, que integran las cuatro áreas alrededor de un tema
 *   generador; más 1 o 2 emergentes, hasta 400 h (p. 13).
 *
 * Cómo se guarda, igual que la técnica y sin migración: `trimestre` es el
 * semestre de la gestión y `num_pdc` el módulo — en secundaria 1 = Módulo I,
 * 2 = Módulo II y 3 = emergente; en primaria, el lugar del MIF en la etapa
 * (1 a 6) y 7 = emergente. El 9 sigue siendo el plan semestral.
 */

export const ETAPAS_PRIMARIA_EPJA = ETAPAS_CEA_HUMANISTICA.slice(0, 2)
export const NUM_EMERGENTE_SECUNDARIA = 3
export const NUM_EMERGENTE_PRIMARIA = 7

export const esCeaHumanistica = (d) =>
  d?.nivel === 'CEA' && ETAPAS_CEA_HUMANISTICA.includes(d?.grado)
export const esPrimariaEpja = (grado) => ETAPAS_PRIMARIA_EPJA.includes(grado)

/** Los pares de áreas del art. 45: cada par ocupa un semestre entero. */
export const PARES_DE_AREAS = [
  { id: 'mat-cn', areas: ['Matemática', 'Ciencias Naturales'] },
  { id: 'cyl-cs', areas: ['Comunicación y Lenguajes', 'Ciencias Sociales'] },
]
export const parDeArea = (area) => PARES_DE_AREAS.find((p) => p.areas.includes(area)) ?? null

const ROMANO = { 1: 'I', 2: 'II' }

// El PDF escribe los módulos de secundaria en mayúsculas y `titular` los baja
// todos: sin esto salía «Conociendo nuestro abya yala».
const NOMBRES_PROPIOS = [
  'Abya Yala',
  'Estado Plurinacional',
  'Bolivia',
  'Madre Tierra',
  'Vivir Bien',
  'Constitución Política del Estado',
  'Latinoamérica',
  'América',
  'Newton',
  'Pachamama',
  'República',
  'siglo XXI',
  'siglo XX',
]
const conNombresPropios = (t) =>
  NOMBRES_PROPIOS.reduce(
    (s, nombre) => s.replace(new RegExp(`(?<![\\p{L}])${nombre}(?![\\p{L}])`, 'giu'), nombre),
    t,
  )
const titulo = (t) => conNombresPropios(titular(t))

/**
 * Los módulos que se pueden planificar en un área y una etapa, en orden:
 * `[{ num, tipo, rotulo, titulo, horas, temas: [{ titulo, descripcion }], ... }]`.
 * `tipo` es 'regular' (secundaria), 'integrado' (MIF) o 'emergente'.
 */
export function modulosHumanistica(area, etapa) {
  if (esPrimariaEpja(etapa)) {
    const mifs = MIF_PRIMARIA_EPJA.filter((m) => m.etapa === etapa).map((m, i) => ({
      num: i + 1,
      tipo: 'integrado',
      mif: m.n,
      rotulo: `MIF ${m.n}`,
      titulo: titulo(m.titulo),
      horas: m.horas,
      semestreEtapa: m.semestre,
      ambito: m.ambito,
      unidadesTematicas: m.unidades,
      temas: (m.contenidos[area] ?? []).map((t) => ({ titulo: t, descripcion: '' })),
    }))
    return [...mifs, emergente(NUM_EMERGENTE_PRIMARIA)]
  }
  const propios = (MODULOS_SECUNDARIA_EPJA[etapa]?.[area] ?? []).map((m) => ({
    num: m.n,
    tipo: 'regular',
    rotulo: `Módulo ${ROMANO[m.n]}`,
    titulo: titulo(m.titulo),
    horas: 100,
    temas: m.unidades.map((u) => ({
      titulo: titulo(u.titulo),
      descripcion: u.subtemas.join('\n'),
    })),
  }))
  return [...propios, emergente(NUM_EMERGENTE_SECUNDARIA)]
}

function emergente(num) {
  return {
    num,
    tipo: 'emergente',
    rotulo: 'Módulo emergente',
    titulo: '',
    horas: null,
    temas: [],
  }
}

export const moduloHumanistica = (area, etapa, num) =>
  modulosHumanistica(area, etapa).find((m) => m.num === Number(num)) ?? null

/** Cómo se nombra el módulo en el documento. */
export function rotuloDocumento(m) {
  if (!m) return ''
  if (m.tipo === 'emergente') return 'MÓDULO EMERGENTE'
  if (m.tipo === 'integrado')
    return `MÓDULO INTEGRADO FUNDAMENTAL ${m.mif} · «${m.titulo}» (${m.horas} h)`
  return `MÓDULO ${ROMANO[m.num]} · ${m.titulo}`
}

/** «Módulo II», «MIF 4» o «Módulo emergente», para «Mis PDC». */
export function nombreModuloHumanistica(grado, num) {
  const n = Number(num)
  if (esPrimariaEpja(grado)) {
    if (n === NUM_EMERGENTE_PRIMARIA) return 'Módulo emergente'
    return `MIF ${ETAPAS_PRIMARIA_EPJA.indexOf(grado) * 6 + n}`
  }
  if (n === NUM_EMERGENTE_SECUNDARIA) return 'Módulo emergente'
  return `Módulo ${ROMANO[n] ?? n}`
}

/** En primaria, el MIF dice en qué semestre de la etapa va (1-3 → 1.º; 4-6 → 2.º). */
export const semestreDelMif = (num) => (Number(num) <= 3 ? 1 : 2)

/**
 * El siguiente: en secundaria, del Módulo I al II del mismo semestre; en
 * primaria, el MIF que sigue (y del 3 se pasa al 2.º semestre). Después del
 * último no hay siguiente: lo que sigue es otra área u otra etapa.
 */
export function moduloSiguienteHumanistica({ grado, trimestre, num_pdc }) {
  const n = Number(num_pdc) || 1
  if (esPrimariaEpja(grado)) {
    if (n >= 6) return null
    return { trimestre: n === 3 ? 2 : Number(trimestre) || 1, num_pdc: n + 1 }
  }
  if (n === 1) return { trimestre: Number(trimestre) || 1, num_pdc: 2 }
  return null
}

const clave = (s) =>
  String(s ?? '')
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, ' ')
    .trim()

/**
 * Los temas del módulo listos para el panel de temas. Si el catálogo trae el
 * mismo tema, se usa su fila (con su id, para que sea el de siempre); si no, se
 * arma con lo del PDF. El catálogo humanístico reparte los temas en
 * «trimestres» que no coinciden con los módulos (el Módulo I de Ciencias
 * Naturales de Aplicados abarca los «trimestres» 1 y 2): manda el módulo.
 */
export function temasDelModulo(modulo, { area, etapa, catalogo = [] } = {}) {
  if (!modulo) return []
  const porTitulo = new Map(catalogo.map((c) => [clave(c.titulo), c]))
  return modulo.temas.map((t, i) => {
    const fila = porTitulo.get(clave(t.titulo))
    return {
      ...(fila ?? {}),
      id: fila?.id ?? `epja#${clave(etapa)}#${clave(area)}#${modulo.num}#${i + 1}`,
      titulo: t.titulo,
      descripcion: t.descripcion || fila?.descripcion || '',
      nivel: 'CEA',
      area,
      grado: etapa,
      trimestre: fila?.trimestre ?? 1,
      semana_sugerida: i + 1,
      tiene_secuencia: Boolean(fila?.tiene_secuencia),
    }
  })
}

// ── El plan del semestre ─────────────────────────────────────────────────────

const enMinuscula = (t) => {
  const x = titulo(t)
  return x ? x.charAt(0).toLowerCase() + x.slice(1) : ''
}
const enumerar = (lista) =>
  lista.length <= 1 ? (lista[0] ?? '') : `${lista.slice(0, -1).join(', ')} y ${lista.at(-1)}`
const resumen = (lista) => {
  const nombradas = lista.slice(0, 3).map(enMinuscula)
  return lista.length > 3
    ? `${nombradas.join(', ')}, entre otras unidades del módulo`
    : enumerar(nombradas)
}

/**
 * Lo que cada etapa se propone, de los Planes y Programas EPJA 2023: el
 * objetivo holístico tal cual (pp. 13, 29, 33 y 37 del PDF) y,
 * redactados desde él y el perfil de salida, la apertura (SER) y la finalidad
 * (DECIDIR) con que se escribe el objetivo de cada módulo, y los criterios de
 * Ser y Decidir. Antes los cinco años de la humanística decían lo mismo.
 */
const PRIMARIA = {
  objetivo:
    'Fortalecemos los saberes, conocimientos y experiencias de las personas mayores de quince años que no accedieron o concluyeron la educación primaria a través de la implementación de procesos educativos integrales, pertinentes, flexibles y productivos, no escolarizados, de calidad y necesarios para la vida, en función a sus potencialidades, necesidades, expectativas, demandas y características, que contribuyan en la transformación de su realidad viabilizando la continuidad de estudios en el nivel secundario y superior.',
  apertura:
    'Fortalecemos la identidad, los saberes y las experiencias de vida de las y los participantes',
  fin: 'para transformar nuestra realidad y continuar los estudios en el nivel secundario',
  ser: 'Afirma su identidad personal y cultural practicando los valores sociocomunitarios en su familia y su comunidad.',
  decidir:
    'Participa en las decisiones de su familia y su comunidad, proponiendo soluciones a sus problemas.',
}
export const ETAPAS_HUMANISTICA = {
  'Aprendizajes Elementales (1er. Año)': PRIMARIA,
  'Aprendizajes Avanzados (2do. Año)': PRIMARIA,
  'Aprendizajes Aplicados (3er. Año)': {
    objetivo:
      'Desarrollamos habilidades, capacidades y destrezas, a partir de la resolución de problemas en la vida cotidiana, el uso de la lengua en la familia y la comunidad desde la narrativa de una historia propia y diversa asumiendo la seguridad y soberanía alimentaria que permita reconocer y valorar los alimentos ancestrales hacia el Vivir Bien.',
    apertura: 'Valoramos nuestra historia propia y diversa y los saberes ancestrales',
    fin: 'para resolver problemas de la vida cotidiana, la familia y la comunidad hacia el Vivir Bien',
    ser: 'Valora la historia propia y diversa de su comunidad y los saberes ancestrales.',
    decidir:
      'Asume compromisos con la seguridad y soberanía alimentaria de su familia y su comunidad.',
  },
  'Aprendizajes Complementarios (4to. Año)': {
    objetivo:
      'Fortalecemos los principios, valores socio comunitarios y la espiritualidad desarrollando el pensamiento crítico, reflexivo, descolonizador, transformador en diálogo y consenso, a partir de las cosmovisiones, filosofías y literaturas propias y diversas para Vivir Bien en comunidad, con la Madre Tierra y el Cosmos.',
    apertura: 'Fortalecemos los principios, los valores sociocomunitarios y la espiritualidad',
    fin: 'para desarrollar el pensamiento crítico y reflexivo y Vivir Bien en comunidad, con la Madre Tierra y el Cosmos',
    ser: 'Practica los principios y valores sociocomunitarios en el diálogo y el consenso.',
    decidir:
      'Asume una postura crítica y reflexiva frente a su realidad, aportando a la transformación de su comunidad.',
  },
  'Aprendizajes Especializados (5to. Año)': {
    objetivo:
      'Promovemos la convivencia armónica con la Madre Tierra y el Cosmos desde las diversas concepciones culturales, a través de la práctica de saberes y conocimientos socio comunitarios, lenguas, expresiones artísticas, en interacción recíproca con el entorno para la transformación social, económica, ideológica y política hacia la consolidación del Estado Plurinacional.',
    apertura:
      'Promovemos la convivencia armónica con la Madre Tierra y el Cosmos desde las diversas concepciones culturales',
    fin: 'para la transformación social y económica de la comunidad y la consolidación del Estado Plurinacional',
    ser: 'Convive en armonía con la Madre Tierra y el Cosmos, respetando las diversas concepciones culturales.',
    decidir: 'Asume liderazgo y compromiso en los procesos sociocomunitarios hacia el Vivir Bien.',
  },
}
const etapaHum = (etapa) => ETAPAS_HUMANISTICA[etapa] ?? PRIMARIA

/** El objetivo holístico de la etapa, tal como está en los Planes y Programas. */
export const objetivoDeEtapa = (etapa) => etapaHum(etapa).objetivo

// Lo propio de cada área: con qué se trabaja (va tras «mediante» en el
// objetivo), qué se produce y qué se hace con lo aprendido.
const POR_AREA = {
  Matemática: {
    mediante:
      'mediante la aplicación del cálculo en situaciones de la vida, el trabajo y la comunidad',
    producto: 'Problemas de la vida familiar, productiva y comunitaria resueltos y explicados.',
    hacer: 'Resuelve problemas de su vida, su trabajo y su comunidad aplicando',
  },
  'Ciencias Naturales': {
    mediante: 'mediante prácticas y experiencias con materiales del contexto',
    producto: 'Informe de una práctica o experiencia con materiales del contexto.',
    hacer: 'Realiza prácticas y experiencias con materiales del contexto sobre',
  },
  'Comunicación y Lenguajes': {
    mediante: 'mediante la producción de textos orales y escritos desde la experiencia de vida',
    producto: 'Textos orales y escritos propios, producidos desde la experiencia de vida.',
    hacer: 'Produce textos orales y escritos en situaciones comunicativas reales sobre',
  },
  'Ciencias Sociales': {
    mediante:
      'mediante la investigación y la elaboración de relatos sobre la historia, la cultura y el territorio de la comunidad',
    producto: 'Investigación sobre la historia, la cultura o el territorio de la comunidad.',
    hacer: 'Investiga y socializa, desde la realidad de su comunidad,',
  },
}
const MEDIANTE_INTEGRADO =
  'mediante la práctica de la lectura, la escritura, el cálculo y la comprensión de la naturaleza y la sociedad'

/**
 * La base del objetivo holístico del PDC de un módulo humanístico, con la forma
 * que `holisticoParaTemas` sabe recortar: «…, comprendiendo <temas>, mediante
 * …, para …». El editor pone en el hueco los temas que el facilitador eligió.
 */
export function holisticoBaseHumanistica(etapa, area) {
  const e = etapaHum(etapa)
  const mediante = esPrimariaEpja(etapa)
    ? MEDIANTE_INTEGRADO
    : (POR_AREA[area] ?? POR_AREA['Ciencias Sociales']).mediante
  return `${e.apertura}, comprendiendo los contenidos del módulo, ${mediante}, ${e.fin}.`
}

const EN_BLANCO = { ser: '', saber: '', hacer: '', decidir: '' }
const AVISO_EMERGENTE =
  'Módulo emergente: lo definen el centro y la comunidad a partir del diagnóstico.'

/** La fila de un módulo de SECUNDARIA en el plan del semestre. */
export function filaSecundaria(area, m, tiempo = '', etapa = '') {
  const base = {
    pos: m.num,
    area,
    rotulo: `${area} · ${m.rotulo}`,
    titulo: m.titulo,
    tipo: m.tipo,
    horas: 100,
    tiempo,
  }
  if (m.tipo === 'emergente')
    return {
      ...base,
      unidades: [],
      objetivo: '',
      producto: '',
      criterios: EN_BLANCO,
      aviso: AVISO_EMERGENTE,
    }
  const unidades = m.temas.map((t) => t.titulo)
  const lista = resumen(unidades)
  const a = POR_AREA[area] ?? POR_AREA['Ciencias Sociales']
  const e = etapaHum(etapa)
  return {
    ...base,
    unidades,
    objetivo: `${e.apertura}, comprendiendo ${lista}, ${a.mediante}, ${e.fin}.`,
    producto: a.producto,
    criterios: {
      ser: e.ser,
      saber: `Explica ${lista}.`,
      hacer: `${a.hacer} ${enMinuscula(m.titulo)}.`,
      decidir: e.decidir,
    },
  }
}

/** La fila de un MIF de PRIMARIA: integra las cuatro áreas. */
export function filaPrimaria(mif, tiempo = '') {
  const unidades = mif.unidades
  const tema = enMinuscula(mif.titulo)
  const e = etapaHum(mif.etapa)
  return {
    pos: mif.n,
    rotulo: `MÓDULO INTEGRADO FUNDAMENTAL ${mif.n}`,
    titulo: titulo(mif.titulo),
    tipo: 'integrado',
    horas: mif.horas,
    ambito: mif.ambito,
    tiempo,
    unidades,
    contenidos: Object.entries(mif.contenidos).map(([area, lista]) => ({ area, lista })),
    objetivo: `${e.apertura}, comprendiendo ${resumen(unidades)} desde el tema generador «${titulo(mif.titulo)}», ${MEDIANTE_INTEGRADO}, ${e.fin}.`,
    producto: `Producto integrado del módulo «${titulo(mif.titulo)}»: textos, cálculos y registros de las cuatro áreas, socializados en la comunidad.`,
    criterios: {
      ser: e.ser,
      saber: `Explica ${resumen(unidades)}.`,
      hacer: `Lee, escribe y calcula en situaciones reales relacionadas con ${tema}.`,
      decidir: e.decidir,
    },
  }
}

const filaEmergentePrimaria = (horas, i, tiempo = '') => ({
  pos: 100 + i,
  rotulo: 'MÓDULO INTEGRADO EMERGENTE',
  titulo: '',
  tipo: 'emergente',
  horas,
  tiempo,
  unidades: [],
  contenidos: [],
  objetivo: '',
  producto: '',
  criterios: EN_BLANCO,
  aviso: AVISO_EMERGENTE,
})

/**
 * Las filas del plan semestral humanístico, todavía sin tiempo:
 * - primaria: los 3 MIF del semestre de la etapa y sus emergentes;
 * - secundaria: los módulos de las dos áreas del par, cada área con su I y su
 *   II (o el emergente donde el PDF no trae un II).
 */
export function filasHumanistica({ etapa, semestreEtapa = 1, par = PARES_DE_AREAS[0].id }) {
  if (esPrimariaEpja(etapa)) {
    const mifs = MIF_PRIMARIA_EPJA.filter(
      (m) => m.etapa === etapa && m.semestre === Number(semestreEtapa),
    ).map((m) => filaPrimaria(m))
    const horas = EMERGENTES_PRIMARIA_EPJA[etapa]?.[String(semestreEtapa)] ?? []
    return [...mifs, ...horas.map((h, i) => filaEmergentePrimaria(h, i))]
  }
  const { areas } = PARES_DE_AREAS.find((p) => p.id === par) ?? PARES_DE_AREAS[0]
  return areas.flatMap((area) => {
    const mods = modulosHumanistica(area, etapa)
    const propios = mods.filter((m) => m.tipo !== 'emergente')
    // Cada área llena su semestre con dos módulos: si el PDF trae uno solo, el
    // otro es el emergente.
    const lista = propios.length >= 2 ? propios.slice(0, 2) : [...propios, mods.at(-1)]
    return lista.map((m) => filaSecundaria(area, m, '', etapa))
  })
}

/**
 * El plan del semestre, con su tiempo. En primaria cada módulo dura según sus
 * horas; en secundaria las dos áreas avanzan a la par y cada una da su primer
 * módulo en la primera mitad del semestre y el segundo en la otra.
 */
export function planHumanistica({ etapa, semestre, semestreEtapa, par }) {
  const filas = filasHumanistica({ etapa, semestreEtapa, par })
  if (esPrimariaEpja(etapa)) {
    const tiempos = tiemposPorPeso(
      semestre,
      filas.map((f) => f.horas),
    )
    return filas.map((f, i) => ({ ...f, tiempo: tiempos[i] }))
  }
  const mitades = tiemposDelSemestre(semestre, 2)
  const vistos = {}
  return filas.map((f) => {
    const k = (vistos[f.area] = (vistos[f.area] ?? -1) + 1)
    return { ...f, tiempo: mitades[Math.min(k, 1)] }
  })
}
