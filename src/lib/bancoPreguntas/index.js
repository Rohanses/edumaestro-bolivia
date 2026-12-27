/**
 * Los bancos de preguntas ya escritas, y cómo se eligen para una prueba según
 * el PDC del maestro (ver lib/preguntasSugeridas.js).
 *
 * Un banco se reconoce por área, nivel y grado del curso. Hoy hay de todas las
 * áreas de Primaria, de 1.° a 6.° (Matemática 4.° y Educación Física 4.° a 6.°
 * desde el 08-11-2026; el resto desde el 26-12-2026), salvo Lengua Originaria
 * y Lengua Extranjera, y Matemática 1.° a 6.° de Secundaria (25-12-2026); las
 * demás áreas de Secundaria se agregan por tandas. Cada banco se baja recién
 * cuando el maestro pide las preguntas: son cientos de textos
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
    grados: [1, 2, 3, 4, 5, 6],
    cargar: (g) =>
      ({
        4: () => import('./matematica4.js').then((m) => m.MATEMATICA_4),
        5: () => import('./matematica5.js').then((m) => m.MATEMATICA_5),
        6: () => import('./matematica6.js').then((m) => m.MATEMATICA_6),
      })[g]?.() ?? import('./matematica1a3.js').then((m) => m[`MATEMATICA_${g}`]),
  },
  {
    area: /matematica/,
    nivel: (nivel) => /secundaria/.test(nivel),
    grados: [1, 2, 3, 4, 5, 6],
    cargar: (g) =>
      ({
        1: () => import('./matematicaSec1.js').then((m) => m.MATEMATICA_SEC_1),
        2: () => import('./matematicaSec2.js').then((m) => m.MATEMATICA_SEC_2),
        3: () => import('./matematicaSec3.js').then((m) => m.MATEMATICA_SEC_3),
        4: () => import('./matematicaSec4.js').then((m) => m.MATEMATICA_SEC_4),
        5: () => import('./matematicaSec5.js').then((m) => m.MATEMATICA_SEC_5),
        6: () => import('./matematicaSec6.js').then((m) => m.MATEMATICA_SEC_6),
      })[g](),
  },
  {
    area: /ciencias naturales/,
    nivel: (nivel) => !/secundaria|inicial|especial/.test(nivel),
    grados: [1, 2, 3, 4, 5, 6],
    cargar: (g) =>
      // Cada import con su ruta escrita: Vite sólo empaqueta los que puede leer
      // tal cual, y una ruta elegida con «?:» llegó a producción sin su archivo.
      (g < 4 ? import('./cienciasNaturales1a3.js') : import('./cienciasNaturales4a6.js')).then(
        (m) => m[`CIENCIAS_NATURALES_${g}`],
      ),
  },
  {
    area: /comunicacion/,
    nivel: (nivel) => !/secundaria|inicial|especial/.test(nivel),
    grados: [1, 2, 3, 4, 5, 6],
    cargar: (g) =>
      // Cada import con su ruta escrita: Vite sólo empaqueta los que puede leer
      // tal cual, y una ruta elegida con «?:» llegó a producción sin su archivo.
      (g < 4 ? import('./comunicacion1a3.js') : import('./comunicacion4a6.js')).then(
        (m) => m[`COMUNICACION_${g}`],
      ),
  },
  {
    area: /ciencias sociales/,
    nivel: (nivel) => !/secundaria|inicial|especial/.test(nivel),
    grados: [1, 2, 3, 4, 5, 6],
    cargar: (g) =>
      // Cada import con su ruta escrita: Vite sólo empaqueta los que puede leer
      // tal cual, y una ruta elegida con «?:» llegó a producción sin su archivo.
      (g < 4 ? import('./cienciasSociales1a3.js') : import('./cienciasSociales4a6.js')).then(
        (m) => m[`CIENCIAS_SOCIALES_${g}`],
      ),
  },
  {
    area: /tecnica tecnologica/,
    nivel: (nivel) => !/secundaria|inicial|especial/.test(nivel),
    grados: [1, 2, 3, 4, 5, 6],
    cargar: (g) => import('./tecnicaTecnologica.js').then((m) => m[`TECNICA_TECNOLOGICA_${g}`]),
  },
  {
    area: /valores/,
    nivel: (nivel) => !/secundaria|inicial|especial/.test(nivel),
    grados: [1, 2, 3, 4, 5, 6],
    cargar: (g) => import('./valores.js').then((m) => m[`VALORES_${g}`]),
  },
  {
    area: /artes plasticas/,
    nivel: (nivel) => !/secundaria|inicial|especial/.test(nivel),
    grados: [1, 2, 3, 4, 5, 6],
    cargar: (g) => import('./artesPlasticas.js').then((m) => m[`ARTES_PLASTICAS_${g}`]),
  },
  {
    area: /educacion musical|musica/,
    nivel: (nivel) => !/secundaria|inicial|especial/.test(nivel),
    grados: [1, 2, 3, 4, 5, 6],
    cargar: (g) => import('./educacionMusical.js').then((m) => m[`EDUCACION_MUSICAL_${g}`]),
  },
  {
    area: /educacion fisica/,
    nivel: (nivel) => !/secundaria|inicial|especial/.test(nivel),
    grados: [1, 2, 3, 4, 5, 6],
    cargar: (g) =>
      ({
        1: () => import('./educacionFisica1a3.js').then((m) => m.EDUCACION_FISICA_1),
        2: () => import('./educacionFisica1a3.js').then((m) => m.EDUCACION_FISICA_2),
        3: () => import('./educacionFisica1a3.js').then((m) => m.EDUCACION_FISICA_3),
        4: () => import('./educacionFisica4.js').then((m) => m.EDUCACION_FISICA_4),
        5: () => import('./educacionFisica5.js').then((m) => m.EDUCACION_FISICA_5),
        6: () => import('./educacionFisica6.js').then((m) => m.EDUCACION_FISICA_6),
      })[g](),
  },
]

/** El banco que corresponde al curso y área (con `cargar()` para bajar sus temas), o null. */
export function bancoDe({ area, curso }) {
  const a = sinTildes(area)
  const nivel = sinTildes(curso?.level)
  const g = gradoNum(curso?.grade)
  const banco = BANCOS.find((b) => b.area.test(a) && b.nivel(nivel) && b.grados.includes(g))
  return banco ? { ...banco, grado: g, cargar: () => banco.cargar(g) } : null
}

/**
 * ¿Puede este tema venir de este texto, por su deporte? Un tema con `deporte`
 * no entra si el texto nombra otro deporte del banco y no el suyo: el «saque»
 * de un contenido de tenis de mesa no trae preguntas de vóley. Si el texto no
 * nombra ningún deporte, entran todos los que casan.
 */
function deSuDeporte(tema, temas, texto) {
  if (!tema.deporte || tema.deporte.test(texto)) return true
  return !temas.some((t) => t.deporte && t.deporte !== tema.deporte && t.deporte.test(texto))
}

/** Los temas que reconoce un texto (ver «fuertes» y «débiles» en el banco). */
function temasDelTexto(temas, texto, conDebiles) {
  const posibles = temas.filter(
    (t) => !(t.no ?? []).some((r) => r.test(texto)) && deSuDeporte(t, temas, texto),
  )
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
 * Si la pregunta trae dibujo (`d`), va con ella: se imprime en el cuestionario.
 * @returns { preguntas: [{ texto, opciones, correcta, dibujo? }], temas: [nombre] } | null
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
      preguntas.push({
        texto: q.p,
        opciones: [...q.o],
        correcta: q.o.indexOf(q.r),
        ...(q.d ? { dibujo: q.d } : {}),
      })
    }
  }
  return { preguntas, temas: elegidos.map((t) => t.nombre) }
}
