/**
 * Los bancos de preguntas ya escritas, y cómo se eligen para una prueba según
 * el PDC del maestro (ver lib/preguntasSugeridas.js).
 *
 * Un banco se reconoce por área, nivel y grado del curso. Hoy sólo hay
 * Matemática 4.° de Primaria; las demás áreas se agregan por tandas. Cada banco
 * se baja recién cuando el maestro pide las preguntas: son cientos de textos
 * que no tienen por qué pesar en el cuaderno de quien no los usa.
 */

const sinTildes = (texto) =>
  String(texto ?? '')
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .toLowerCase()

const gradoNum = (grado) => Number(String(grado ?? '').match(/\d+/)?.[0]) || 0

const BANCOS = [
  {
    area: /matematica/,
    nivel: (nivel) => !/secundaria|inicial|especial/.test(nivel),
    grado: 4,
    cargar: () => import('./matematica4.js').then((m) => m.MATEMATICA_4),
  },
]

/** El banco que corresponde al curso y área (con `cargar()` para bajar sus temas), o null. */
export function bancoDe({ area, curso }) {
  const a = sinTildes(area)
  const nivel = sinTildes(curso?.level)
  const g = gradoNum(curso?.grade)
  return BANCOS.find((b) => b.area.test(a) && b.nivel(nivel) && b.grado === g) ?? null
}

/** Los temas que reconoce un texto (ver «fuertes» y «débiles» en el banco). */
function temasDelTexto(temas, texto, conDebiles) {
  const posibles = temas.filter((t) => !(t.no ?? []).some((r) => r.test(texto)))
  const fuertes = posibles.filter((t) => t.fuertes.some((r) => r.test(texto)))
  if (fuertes.length || !conDebiles) return fuertes
  return posibles.filter((t) => (t.debiles ?? []).some((r) => r.test(texto)))
}

/**
 * Los temas que trata un contenido del PDC. Manda el título: las descripciones
 * de la ampliación son largas y nombran de paso otros temas («representación
 * gráfica», «propiedad conmutativa» en las tablas), y una prueba de fracciones
 * con preguntas de gráficos confunde. La descripción sólo se mira cuando el
 * título no dice nada concreto, como el enunciado oficial «Fracciones».
 */
export function temasDelContenido(temas, contenido) {
  const titulo = sinTildes(contenido?.titulo)
  const porTitulo = temasDelTexto(temas, titulo, false)
  if (porTitulo.length) return porTitulo
  return temasDelTexto(temas, sinTildes(`${titulo} ${contenido?.descripcion ?? ''}`), true)
}

/**
 * Las preguntas sugeridas para una prueba: de los temas de los contenidos
 * avanzados, tomando una de cada tema por turnos para que la prueba cubra todo
 * lo avanzado y no sólo el primer contenido.
 * @returns { preguntas: [{ texto, opciones, correcta }], temas: [nombre] } | null
 */
export function sugerirPreguntas({ temas, contenidos, cantidad = 10 }) {
  if (!temas) return null
  const elegidos = []
  for (const c of contenidos ?? []) {
    for (const t of temasDelContenido(temas, c)) if (!elegidos.includes(t)) elegidos.push(t)
  }
  if (!elegidos.length) return null
  const preguntas = []
  for (let vuelta = 0; preguntas.length < cantidad; vuelta++) {
    const conPregunta = elegidos.filter((t) => t.preguntas[vuelta])
    if (!conPregunta.length) break
    for (const t of conPregunta) {
      if (preguntas.length >= cantidad) break
      const q = t.preguntas[vuelta]
      preguntas.push({ texto: q.p, opciones: [...q.o], correcta: q.o.indexOf(q.r) })
    }
  }
  return { preguntas, temas: elegidos.map((t) => t.nombre) }
}
