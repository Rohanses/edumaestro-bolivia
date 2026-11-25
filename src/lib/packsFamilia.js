/**
 * «Juegos para imprimir» (dueño, 25-11-2026): los Packs didácticos de los
 * maestros llevados a los papás, en versión casa. El pack del aula es para 30
 * niños (estaciones, grupos, lista de cotejo, línea del PDC) y a un papá lo
 * confunde; la versión casa trae una guía de una hoja en sus palabras y sólo
 * las hojas que sirven con un niño en la mesa. Se juegan sin celular.
 *
 * Los PDF salen de scripts/packs-didacticos/armar-familia.sh (familia.py y
 * familia_tiendita.py): los títulos, cursos y minutos de aquí deben decir lo
 * mismo que la guía impresa. De los 20 packs sólo 11 sirven en casa; los otros
 * son para manejar el aula (estaciones, semáforo, registro…).
 *
 * Cobro: vienen incluidos en el Pase familia y hay uno gratis por curso para
 * probar (dueño, 25-11-2026). No se cobra aparte con créditos: el papá ya paga
 * el pase y otro pago sería otra traba.
 * Propuesta aprobada: https://claude.ai/artifact/FuCTE2u8JXTUkjFMwMBDvL
 */

const INI = 'Inicial'
const PRI = 'Primaria'

/**
 * `cursos`: para qué niveles y grados (los del Espacio familia: Inicial 1-2,
 * Primaria 1-6). `img`: la portada del pack del maestro en public/packs/.
 * `hojas`: los títulos, en el orden del PDF (la guía va primero y no se cuenta).
 */
export const PACKS_CASA = [
  {
    id: 'llama',
    titulo: 'La carrera de la llamita',
    detalle: 'Contar del 1 al 20 en un juego de mesa',
    cursos: [
      { nivel: INI, grados: [2] },
      { nivel: PRI, grados: [1] },
    ],
    cursosTexto: 'Inicial 2.ª sección y 1.º de Primaria',
    minutos: 15,
    area: 'Matemática',
    img: 'llama',
    necesitan: 'Tijera, pegamento y un lápiz',
    hojas: [
      'Tablero del 1 al 10',
      'Tablero del 1 al 20',
      'Dados para armar',
      'Fichas de llamas',
      '¿Hasta dónde llegué?',
    ],
  },
  {
    id: 'sonidos',
    titulo: 'Juegos de sonidos',
    detalle: 'Aplaudir, rimar y escuchar sonidos',
    cursos: [
      { nivel: INI, grados: [2] },
      { nivel: PRI, grados: [1] },
    ],
    cursosTexto: 'Inicial 2.ª sección y 1.º de Primaria',
    minutos: 10,
    area: 'Lenguaje',
    img: 'sonidos',
    necesitan: 'Tijera, pegamento y colores',
    hojas: [
      'Tarjetas para aplaudir',
      'Memoria de rimas',
      'El dado de los sonidos',
      '¿Cuántos aplausos?',
      'Une los que empiezan igual',
    ],
  },
  {
    id: 'conversando',
    titulo: 'Leemos conversando',
    detalle: 'Un cuento con preguntas para conversar',
    cursos: [
      { nivel: INI, grados: [2] },
      { nivel: PRI, grados: [1] },
    ],
    cursosTexto: 'Inicial 2.ª sección y 1.º de Primaria',
    minutos: 15,
    area: 'Lenguaje',
    img: 'conversando',
    necesitan: 'El cuento impreso',
    hojas: [
      'La gallina y el maíz',
      'Tarjetas de preguntas',
      'Palabras nuevas',
      'Se lo contamos a alguien',
    ],
  },
  {
    id: 'tejo',
    titulo: 'El tejo y la rayuela',
    detalle: 'Contar y sumar saltando en el patio',
    cursos: [
      { nivel: INI, grados: [2] },
      { nivel: PRI, grados: [1, 2, 3] },
    ],
    cursosTexto: 'Inicial 2.ª sección a 3.º de Primaria',
    minutos: 20,
    area: 'Matemática',
    img: 'tejo',
    necesitan: 'Una tiza y una piedra plana',
    hojas: [
      'La rayuela en el patio',
      'Tres maneras de jugar',
      'Mis puntos del tejo',
      'Tarjetas de retos',
    ],
  },
  {
    id: 'detectives',
    titulo: 'Detectives de la naturaleza',
    detalle: 'Observar y dibujar en el patio o la plaza',
    cursos: [
      { nivel: INI, grados: [2] },
      { nivel: PRI, grados: [1, 2, 3] },
    ],
    cursosTexto: 'Inicial 2.ª sección a 3.º de Primaria',
    minutos: 20,
    area: 'Ciencias',
    img: 'detectives',
    necesitan: 'Cartulina, tijera y lápices',
    hojas: [
      'Lupa para armar',
      'Lista del detective',
      'Mi bitácora de detective',
      '¿Vivo o no vivo?',
    ],
  },
  {
    id: 'tiendita',
    titulo: 'La tiendita',
    detalle: 'Sumar y restar comprando con dinero de juego',
    cursos: [{ nivel: PRI, grados: [2, 3, 4] }],
    cursosTexto: '3.º de Primaria (sirve de 2.º a 4.º de Primaria)',
    minutos: 15,
    area: 'Matemática',
    img: 'tiendita',
    necesitan: 'Tijera, lápiz y 5 cosas de la cocina',
    hojas: [
      'Mi dinero para jugar',
      'Nuestra tiendita',
      'Sin cambiar billetes',
      'Cambiando billetes',
      'Reto: mi compra con Bs 300',
      'Nuestro avance',
    ],
  },
  {
    id: 'feria',
    titulo: 'Problemas de la feria',
    detalle: 'Problemas de compras en 4 pasos',
    cursos: [{ nivel: PRI, grados: [2, 3, 4] }],
    cursosTexto: '2.º a 4.º de Primaria',
    minutos: 20,
    area: 'Matemática',
    img: 'feria',
    necesitan: 'Tijera, lápiz y dinero de juego',
    hojas: [
      'Carteles de precios',
      'Los 4 pasos para resolver',
      'Problemas · nivel 1',
      'Problemas · nivel 2',
      'Problemas · nivel 3',
      'Inventa tu problema',
    ],
  },
  {
    id: 'charla',
    titulo: 'Charla de números',
    detalle: 'Cálculo mental en la mesa, 5 minutos',
    cursos: [{ nivel: PRI, grados: [1, 2, 3, 4, 5, 6] }],
    cursosTexto: '1.º a 6.º de Primaria',
    minutos: 5,
    area: 'Matemática',
    img: 'charla',
    necesitan: 'Solo las hojas',
    hojas: ['Tarjetas de puntos', 'Una semana de operaciones', 'Mis maneras', 'Tabla del 100'],
  },
  {
    id: 'lectura',
    titulo: 'Leo, repito y actúo',
    detalle: 'Leer más rápido y actuar un cuento',
    cursos: [{ nivel: PRI, grados: [1, 2, 3, 4] }],
    cursosTexto: '1.º a 4.º de Primaria',
    minutos: 15,
    area: 'Lenguaje',
    img: 'teatro',
    necesitan: 'El reloj del celular y un lápiz',
    hojas: [
      'La llama Lulu',
      'El zorro y el cóndor',
      'Mi gráfico de lectura',
      'Tarjeta del que escucha',
      'Máscaras de los personajes',
    ],
  },
  {
    id: 'cuento',
    titulo: 'Cuento en 4 cuadros',
    detalle: 'Inventar, dibujar y contar un cuento',
    cursos: [{ nivel: PRI, grados: [1, 2, 3, 4] }],
    cursosTexto: '1.º a 4.º de Primaria',
    minutos: 20,
    area: 'Lenguaje',
    img: 'cuento',
    necesitan: 'Tijera, una bolsa y colores',
    hojas: ['Tarjetas de personajes', 'Lugares y problemas', 'Mis 4 cuadros', 'Reviso mi cuento'],
  },
  {
    id: 'poe',
    titulo: 'Predigo, observo, explico',
    detalle: 'Experimentos de cocina',
    cursos: [{ nivel: PRI, grados: [3, 4, 5, 6] }],
    cursosTexto: '3.º a 6.º de Primaria',
    minutos: 20,
    area: 'Ciencias',
    img: 'poe',
    necesitan: 'Agua, hielo, frijoles o un imán',
    hojas: [
      'Seis experimentos',
      'Predigo, observo, explico',
      'Mis palabras de ciencia',
      'El buen científico',
    ],
  },
]

const sirve = (p, h) =>
  p.cursos.some((c) => c.nivel === h?.nivel && c.grados.includes(Number(h?.grado)))

/** Los packs del curso de este hijo, en el orden de la lista. */
export const packsParaHijo = (h) => PACKS_CASA.filter((p) => sirve(p, h))

/**
 * El pack gratis de su curso, para probar antes de pagar el pase: uno solo,
 * el que más se juega en ese curso.
 */
export function gratisPara(h) {
  const g = Number(h?.grado)
  if (h?.nivel === INI) return g === 2 ? 'llama' : null
  if (h?.nivel !== PRI) return null
  if (g === 1) return 'llama'
  if (g >= 2 && g <= 4) return 'tiendita'
  return 'charla'
}

/** Con pase, prueba o todo abierto se baja todo; sin pase, sólo el gratis. */
export const puedeBajar = (p, h, estado) => estado !== 'cerrado' || p.id === gratisPara(h)

export const pdfCasa = (id, color = false) => `/packs/casa/${id}${color ? '-color' : ''}.pdf`

/** Miniatura de la página n (1 es la guía). */
export const miniaturaCasa = (id, n, color = false) =>
  `/packs/casa/hojas${color ? '-color' : ''}/${id}-${n}.jpg`

export const portadaCasa = (p) => `/packs/${p.img}.jpg`

/** «Inicial 2.ª sección» o «3.º de Primaria»: siempre el nivel con el curso. */
export function cursoDelHijo(h) {
  if (h?.nivel === 'Inicial') return `Inicial ${h.grado}.ª sección`
  return `${h?.grado}.º de ${h?.nivel}`
}

/** El nombre del archivo al bajarlo: «la-tiendita-en-casa.pdf». */
export function nombreArchivoCasa(p, color = false) {
  const base = p.titulo
    .toLowerCase()
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-|-$/g, '')
  return `${base}-en-casa${color ? '-a-color' : ''}.pdf`
}
