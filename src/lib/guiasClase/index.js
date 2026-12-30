import { FAMILIA_VOLEIBOL, GUIAS_VOLEIBOL } from './voleibol.js'
import { FAMILIA_FUTBOL, GUIAS_FUTBOL } from './futbol.js'
import { FAMILIA_AJEDREZ, GUIAS_AJEDREZ } from './ajedrez.js'
import { FAMILIA_TENIS_MESA, GUIAS_TENIS_MESA } from './tenisMesa.js'
import { FAMILIA_ATLETISMO, GUIAS_ATLETISMO } from './atletismo.js'
import { FAMILIA_BALONCESTO, GUIAS_BALONCESTO } from './baloncesto.js'
import { FAMILIA_GIMNASIA, GUIAS_GIMNASIA } from './gimnasia.js'
import { FAMILIA_SALUD, GUIAS_SALUD } from './salud.js'
import {
  FAMILIA_CAPACIDADES,
  FAMILIA_JUEGOS,
  GUIAS_CAPACIDADES,
  GUIAS_JUEGOS,
} from './capacidadesJuegos.js'
import { FAMILIA_BALONMANO, FAMILIA_FERIA, GUIAS_BALONMANO, GUIAS_FERIA } from './balonmanoFeria.js'

// Las guías de aula (Matemática, Comunicación, Ciencias Naturales y Sociales,
// 1.° a 6.° de Primaria) eran ~780 KB de los ~1,3 MB del Cuaderno, y sólo las usa
// quien tiene un curso de Primaria: el 76 % de los PDC son de Secundaria. Se
// bajan aparte con cargarGuiasDeAula() (revisión de botones, 30-12-2026). Hasta
// entonces su lugar en FAMILIAS lo ocupa una familia vacía que no casa con nada,
// igual que un tema sin guía. Las pruebas las cargan antes (cargarEnPruebas.js).
const AULA = [
  {
    id: 'matematica',
    nombre: 'Matemática',
    cargar: () =>
      import('./matematica.js').then((m) => ({ ...m.FAMILIA_MATEMATICA, guias: m.GUIAS_MATEMATICA })),
  },
  {
    id: 'comunicacion',
    nombre: 'Comunicación y Lenguajes',
    cargar: () =>
      import('./comunicacion.js').then((m) => ({
        ...m.FAMILIA_COMUNICACION,
        guias: m.GUIAS_COMUNICACION,
      })),
  },
  {
    id: 'ciencias-naturales',
    nombre: 'Ciencias Naturales',
    cargar: () =>
      import('./cienciasNaturales.js').then((m) => ({
        ...m.FAMILIA_CIENCIAS_NATURALES,
        guias: m.GUIAS_CIENCIAS_NATURALES,
      })),
  },
  {
    id: 'ciencias-sociales',
    nombre: 'Ciencias Sociales',
    cargar: () =>
      import('./cienciasSociales.js').then((m) => ({
        ...m.FAMILIA_CIENCIAS_SOCIALES,
        guias: m.GUIAS_CIENCIAS_SOCIALES,
      })),
  },
]
const familiaPorBajar = ({ id, nombre }) => ({
  id,
  nombre,
  area: /(?!)/,
  grados: [],
  deporte: false,
  lugar: 'aula',
  temas: { test: () => false },
  guias: {},
  porBajar: true,
})

/**
 * Qué guía de clase le toca a cada clase de un mes.
 *
 * POR QUÉ ASÍ. La guía no se elige a mano: sale del tema que el maestro puso en
 * su PDC para esa semana. Pero los temas del catálogo se pisan entre sí —«voleo
 * alto, bajo y saques» habla del saque y de los fundamentos— así que no basta
 * con la primera que case. Entre las que casan y aún no se usaron en el mes,
 * gana la que ocupa en la progresión el mismo lugar que la clase en el mes: la
 * 1.ª clase, la 1.ª guía. Así las cuatro clases avanzan y ninguna se repite.
 *
 * Una familia por archivo (voleibol.js, futbol.js…), de Ed. Física 4°-6° y,
 * desde el 10-10-2026, Matemática (1° a 6° desde el 27-12-2026) y Comunicación
 * y Lenguajes; se suman a FAMILIAS con la misma forma.
 */
// El orden importa cuando un tema casa con dos: la feria nombra deportes en su
// descripción, pero su TÍTULO sólo dice «feria», así que va primero sin riesgo.
export const FAMILIAS = [
  { ...FAMILIA_FERIA, guias: GUIAS_FERIA },
  { ...FAMILIA_AJEDREZ, guias: GUIAS_AJEDREZ },
  { ...FAMILIA_TENIS_MESA, guias: GUIAS_TENIS_MESA },
  { ...FAMILIA_VOLEIBOL, guias: GUIAS_VOLEIBOL },
  { ...FAMILIA_BALONCESTO, guias: GUIAS_BALONCESTO },
  { ...FAMILIA_ATLETISMO, guias: GUIAS_ATLETISMO },
  { ...FAMILIA_BALONMANO, guias: GUIAS_BALONMANO },
  { ...FAMILIA_FUTBOL, guias: GUIAS_FUTBOL },
  // Gimnasia antes que capacidades: «Ejercicios de orden, posiciones…» es de
  // gimnasia aunque diga «ejercicios». Capacidades antes que salud: «Equilibrio
  // estático… hidratación del cuerpo» es de equilibrio aunque nombre el agua.
  { ...FAMILIA_GIMNASIA, guias: GUIAS_GIMNASIA },
  { ...FAMILIA_CAPACIDADES, guias: GUIAS_CAPACIDADES },
  { ...FAMILIA_JUEGOS, guias: GUIAS_JUEGOS },
  { ...FAMILIA_SALUD, guias: GUIAS_SALUD },
  ...AULA.map(familiaPorBajar),
]

let bajandoAula = null
/** ¿Ya están las guías de aula? */
export const guiasDeAulaListas = () => !FAMILIAS.some((f) => f.porBajar)
/**
 * Baja las guías de aula y las pone en su lugar de FAMILIAS (el mismo arreglo:
 * quien ya lo importó las ve). Una sola vez; si falla la red, se puede reintentar.
 */
export function cargarGuiasDeAula() {
  bajandoAula ??= Promise.all(AULA.map((a) => a.cargar())).then(
    (familias) => {
      for (const f of familias) FAMILIAS[FAMILIAS.findIndex((x) => x.id === f.id)] = f
    },
    (e) => {
      bajandoAula = null
      throw e
    },
  )
  return bajandoAula
}

/**
 * Lo que la guía de una clase lleva de su familia. `lugar` y `rotulos` son de
 * las familias de aula (Matemática, Comunicación y Lenguajes): sin ellos, la guía es de cancha, como
 * todas las de Ed. Física.
 */
const conFamilia = (guia, f) => ({
  ...guia,
  familia: f.nombre,
  familiaId: f.id,
  molde: f.molde,
  ...(f.lugar ? { lugar: f.lugar } : {}),
  ...(f.rotulos ? { rotulos: f.rotulos } : {}),
})

/**
 * Una guía por su id, con su familia: la de una clase que ya se evaluó con ella
 * (ver clasesDelPeriodo). null si no existe.
 */
export function guiaPorId(id) {
  if (!id) return null
  for (const f of FAMILIAS)
    for (const lista of Object.values(f.guias ?? {})) {
      const guia = lista.find((g) => g.id === id)
      if (guia) return conFamilia(guia, f)
    }
  return null
}

const gradoNum = (grado) => Number(String(grado ?? '').match(/\d+/)?.[0]) || 0

// Las guías de aula (Matemática, Comunicación, Ciencias) están escritas para
// Primaria: un curso de Secundaria con la misma área y el mismo número de grado
// («Matemática», 1.°) no debe recibir la clase de 1.° de Primaria. Sin nivel
// (llamadas antiguas), se mantiene lo de antes.
const esDeOtroNivel = (familia, nivel) =>
  familia.lugar === 'aula' && Boolean(nivel) && !/primaria/i.test(String(nivel))

/** La familia de un tema, o null si todavía no hay guías para él. */
export function familiaDeTema({ area, grado, tema, nivel } = {}) {
  const g = gradoNum(grado)
  return (
    FAMILIAS.find(
      (f) =>
        f.area.test(area ?? '') &&
        f.grados.includes(g) &&
        !esDeOtroNivel(f, nivel) &&
        f.temas.test(tema ?? '', g),
    ) ?? null
  )
}

// Las familias con más de un mes (vóley y básquet: 8 guías por grado) los
// escriben de 4 en 4, en orden.
const GUIAS_POR_MES = 4

/**
 * Las guías de las clases de un mes, en orden.
 *
 * @param clases las de `clasesDelPeriodo`, de UN mismo PDC
 * @returns una guía (o null) por clase, en el mismo orden
 */
export function guiasDelMes({ clases = [], area, grado, nivel } = {}) {
  const g = gradoNum(grado)
  const usadas = new Set()
  // Vóley y básquet traen dos meses de guías (4 + 4): un PDC trabaja UNO. Sin
  // esto, un PDC del 1.º mes con 2 clases por semana (8 clases) se llevaba en
  // sus clases 5 a 8 las guías del 2.º mes, con otros temas y otra lección
  // (08-10-2026). Se usan sólo los meses donde casa algún tema del PDC.
  const mesesDe = (familia, lista) => {
    const casan = new Set(
      lista.flatMap((guia, i) =>
        clases.some(
          (c) =>
            familiaDeTema({ area, grado: g, tema: c.tema, nivel })?.id === familia.id &&
            guia.tema.test(c.tema ?? ''),
        )
          ? [Math.floor(i / GUIAS_POR_MES)]
          : [],
      ),
    )
    return casan.size ? casan : null
  }
  return clases.map((clase, posicion) => {
    const familia = familiaDeTema({ area, grado: g, tema: clase.tema, nivel })
    const todas = familia?.guias?.[g] ?? []
    const porMeses = todas.length >= 2 * GUIAS_POR_MES && todas.length % GUIAS_POR_MES === 0
    const meses = porMeses ? mesesDe(familia, todas) : null
    const lista = meses ? todas.filter((_, i) => meses.has(Math.floor(i / GUIAS_POR_MES))) : todas
    if (!lista.length) return null
    const libres = lista.map((guia, i) => ({ guia, i })).filter(({ guia }) => !usadas.has(guia.id))
    const casan = libres.filter(({ guia }) => guia.tema.test(clase.tema ?? ''))
    // Sin ninguna que case, sigue la progresión: la primera libre.
    const pool = casan.length ? casan : libres
    if (!pool.length) return null
    const elegida = pool.reduce((mejor, x) =>
      Math.abs(x.i - posicion) < Math.abs(mejor.i - posicion) ? x : mejor,
    )
    usadas.add(elegida.guia.id)
    return conFamilia(elegida.guia, familia)
  })
}

/** ¿Hay guías para al menos una clase de este mes? */
export const hayGuiasEnElMes = (args) => guiasDelMes(args).some(Boolean)

/**
 * La meta de una actividad para UN curso: la que el maestro ajustó, o la de la
 * guía. La guía da un punto de partida (decisión del usuario, 24-09-2026: «que
 * se pueda ajustar por curso»), porque 10 voleos seguidos es poco en un 6° y
 * mucho en un 4° que nunca tocó un balón.
 */
export const metaDe = (id, metaGuia, metas) => {
  const propia = Number(metas?.[id])
  return propia > 0 ? propia : metaGuia
}

/** La guía con las metas del curso ya puestas: lo que imprimen la guía y el cuadernillo. */
export function guiaConMetas(guia, metas) {
  if (!guia) return guia
  const evaluacion = Object.fromEntries(
    Object.entries(guia.evaluacion).map(([k, e]) => [
      k,
      e.meta ? { ...e, meta: metaDe(`${guia.id}:${k}`, e.meta, metas) } : e,
    ]),
  )
  return { ...guia, evaluacion }
}

/**
 * Lo que se evalúa en una clase con guía, con la forma de los productos del
 * registro rápido: así la pantalla, la hoja del día y el registro miden LO MISMO
 * que dice la guía. Antes eran dos listas distintas: la guía pedía «saques que
 * pasan la cuerda» y la pantalla proponía otra cosa del catálogo general.
 *
 * Cuatro notas: Hacer 1 y Hacer 2 en la cancha (en el aula, en Matemática), el
 * Saber es la página del cuadernillo (se revisa a fin de mes) y el Ser, el
 * comportamiento del día.
 */
export function productosDeGuia(guia, metas) {
  if (!guia) return []
  const g = guiaConMetas(guia, metas)
  const e = g.evaluacion
  const lugar = guia.lugar ?? 'cancha'
  const producto = (clave, dimension, donde, extra) => ({
    id: `${g.id}:${clave}`,
    guia: g.id,
    dimension,
    donde,
    medicion: e[clave]?.medicion ?? 'niveles',
    meta: e[clave]?.meta,
    metaGuia: guia.evaluacion[clave]?.meta,
    titulo: e[clave]?.que,
    consigna: g.titulo,
    ...extra,
  })
  return [
    producto('hacer1', 'hacer', lugar),
    producto('hacer2', 'hacer', lugar),
    producto('saber', 'saber', 'cuadernillo', {
      medicion: 'niveles',
      meta: undefined,
      titulo: `Cuadernillo: «${g.pagina.titulo}»`,
      consigna: 'La página del cuadernillo de esta clase. Se revisa a fin de mes: 1, 2 o 3.',
      cuadernillo: true,
    }),
    producto('ser', 'ser', lugar),
  ]
}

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
const nombreMes = (iso) => {
  const m = Number(String(iso ?? '').split('-')[1])
  return m ? MESES[m - 1][0].toUpperCase() + MESES[m - 1].slice(1) : ''
}

export { nombreMes }
