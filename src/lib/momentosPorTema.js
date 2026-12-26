/**
 * Elegir, para una semana sin secuencia propia, los momentos que hablan de SU tema.
 *
 * POR QUÉ. Una de cada cuatro semanas con tema no tiene secuencia en el
 * catálogo (medido el 28-09-2026: 564 de 2.230 en 30 días, en todas las áreas).
 * El relleno tomaba los momentos genéricos del área POR TURNO, sin mirar el
 * tema: una semana de «Mini Voleibol: posiciones» salía con la práctica de
 * ajedrez («armamos el tablero») y una de fútbol con la teoría del peso y la
 * talla y un partido de balonmano. El PDC se entrega a la dirección: así no se
 * sostiene.
 *
 * Ahora cada momento se elige por parecido con el título y la descripción del
 * tema. Las palabras raras del área pesan más que las comunes («voleo» dice
 * más que «juego»). Si ninguno se parece, sale un momento neutro que NOMBRA el
 * tema: menos rico, pero nunca de otro tema.
 */

const VACIAS = new Set(
  'para como con los las del que una uno unos unas por sus desde entre sobre hasta este esta estos estas cada donde cuando mediante segun tema temas nivel grado basico basica basicos basicas reglas regla juego juegos jugamos practica teoria valoracion produccion estudiantes estudiante aprendemos conocemos reflexionamos elaboramos'.split(
    ' ',
  ),
)

const limpiar = (t) =>
  String(t ?? '')
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .toLowerCase()

/** Las raíces de las palabras con sentido de un texto (4 letras: «voleibol» y «voleo» comparten «vole»). */
export function raices(texto) {
  return new Set(
    limpiar(texto)
      .split(/[^a-zñ]+/)
      .filter((p) => p.length >= 4 && !VACIAS.has(p))
      .map((p) => p.slice(0, 4)),
  )
}

/**
 * Prepara un conjunto de momentos (de un mismo tipo) para elegir rápido: sus
 * raíces y cuántos momentos usan cada raíz (las comunes pesan menos).
 */
export function indexar(momentos = []) {
  const items = momentos.map((m) => ({ m, raices: raices(m.texto) }))
  const df = new Map()
  for (const { raices: rs } of items) for (const r of rs) df.set(r, (df.get(r) ?? 0) + 1)
  return { items, df, total: items.length }
}

/** Cuánto se parece un momento al tema. 0 = nada en común. */
function parecido(item, delTema, { df, total }) {
  let s = 0
  for (const r of delTema) {
    if (!item.raices.has(r)) continue
    // Una raíz que aparece en casi todos los momentos no distingue nada.
    s += Math.log(1 + total / (df.get(r) ?? 1))
  }
  return s
}

/**
 * El mejor momento para el tema, sin repetir uno ya usado en el PDC si hay otro
 * igual de bueno. `null` si ninguno tiene nada que ver: quien llama pone el neutro.
 *
 * @param indice lo de `indexar`
 * @param tema   { titulo, descripcion }
 * @param usados Set de textos ya puestos en este PDC (se actualiza)
 */
export function elegirMomento(indice, tema, usados = new Set()) {
  if (!indice?.items?.length) return null
  // El título pesa el doble que la descripción: es lo que el maestro eligió.
  const delTitulo = raices(tema?.titulo)
  const delTema = new Set([...delTitulo, ...raices(tema?.descripcion)])
  let mejor = null
  let puntaje = 0
  for (const item of indice.items) {
    let s = parecido(item, delTema, indice) + parecido(item, delTitulo, indice)
    if (usados.has(item.m.texto)) s *= 0.5
    if (s > puntaje) {
      puntaje = s
      mejor = item.m
    }
  }
  if (!mejor) return null
  usados.add(mejor.texto)
  return mejor
}

const enumerar = (l) =>
  l.length <= 1 ? (l[0] ?? '') : `${l.slice(0, -1).join(', ')} y ${l.at(-1)}`

/**
 * Los subtemas que trae la descripción de un enunciado oficial («Tipos de
 * articulaciones: según su estructura; según su función»), hasta cuatro. Sin
 * ellos el neutro sólo repetía el título.
 */
export function subtemasDe(tema) {
  const titulo = String(tema?.titulo ?? '')
    .split('\n')[0]
    .trim()
  let d = String(tema?.descripcion ?? '').trim()
  if (!d || d === titulo) return []
  // La descripción oficial repite el título y sigue con «:»: lo de después es lo nuevo.
  if (d.startsWith(titulo)) d = d.slice(titulo.length).replace(/^[\s:.,;-]+/, '')
  return d
    .split(/[;\n]|\.\s+/)
    .map((s) => s.trim().replace(/\.$/, ''))
    .filter((s) => s.length > 2)
    .slice(0, 4)
    .map((s) => s.charAt(0).toLowerCase() + s.slice(1))
}

/**
 * La familia del área, para que el momento neutro proponga lo que se hace en
 * ESA clase. Antes había dos textos: uno para Educación Física y otro para todo
 * lo demás, así que una semana de Química y una de Música decían lo mismo
 * («observamos, exploramos y practicamos con ejemplos cercanos»), que no le dice
 * nada a la dirección que revisa el PDC.
 */
export function familiaDelArea(area) {
  const a = limpiar(area)
  // Antes que «física»: Educación Física no es la Física de Secundaria.
  if (/educacion fisica|deporte/.test(a)) return 'ef'
  if (/matematic/.test(a)) return 'mat'
  if (/extranjera/.test(a)) return 'ext'
  if (/comunicacion|lenguaje|lengua/.test(a)) return 'len'
  if (/ciencias naturales|biolog|quimic|fisica/.test(a)) return 'cie'
  if (/ciencias sociales/.test(a)) return 'soc'
  if (/artes|musica/.test(a)) return 'art'
  if (/tecnica|tecnolog/.test(a)) return 'tec'
  if (/valores|cosmovision|filosof|espiritual|religion/.test(a)) return 'val'
  return 'gen'
}

/**
 * Textos por familia: dos o tres versiones de cada momento. Las versiones rotan
 * con `variante` (el número de la semana) para que dos semanas de relleno del
 * mismo PDC no salgan con la misma frase.
 *
 * La Valoración es METACOGNITIVA (¿qué aprendí?, ¿cómo lo aprendí?, ¿para qué
 * me sirve?), como la pide el validador de coherencia: la versión anterior sólo
 * preguntaba «¿para qué nos sirve?».
 */
function textosNeutros(familia, t, conSubtemas) {
  const valoracion = [
    `Reflexionamos: ¿Qué aprendí sobre «${t}»? ¿Cómo lo aprendí? ¿Para qué me sirve en mi vida diaria y en mi comunidad? (Valoración)`,
    `Valoramos lo trabajado: ¿Qué aprendí de «${t}»? ¿Qué me costó y cómo lo resolví? ¿Cómo lo aplico en mi familia y mi comunidad? (Valoración)`,
  ]
  const T = {
    ef: {
      Práctica: [
        `Practicamos «${t}» con ejercicios y juegos guiados, primero por partes y después en situación de juego. (Práctica)`,
        `Calentamos y trabajamos «${t}» en estaciones por grupos, aumentando la dificultad poco a poco. (Práctica)`,
      ],
      Teoría: [
        `Aprendemos los fundamentos y las reglas de «${t}» y cómo cuidar nuestro cuerpo al practicarlo. (Teoría)`,
        `Analizamos la técnica correcta de «${t}»${conSubtemas}, los errores frecuentes y cómo prevenir lesiones. (Teoría)`,
      ],
      Valoración: [
        `Reflexionamos: ¿Qué aprendí de «${t}»? ¿Cómo trabajé con mis compañeros? Valoramos el esfuerzo y el juego limpio. (Valoración)`,
        `Valoramos lo trabajado: ¿Qué aprendí de «${t}»? ¿Cómo mejoré desde la primera práctica? ¿Por qué el juego limpio nos hace mejores? (Valoración)`,
      ],
      Producción: [
        `Aplicamos lo aprendido de «${t}» en un juego o circuito por equipos, respetando las reglas. (Producción)`,
        `Organizamos un mini torneo o una demostración de «${t}» por equipos y registramos nuestros avances. (Producción)`,
      ],
    },
    mat: {
      Práctica: [
        `Partimos de una situación real —la tienda, el mercado o la feria— y resolvemos en grupos problemas de «${t}» con material concreto. (Práctica)`,
        `Exploramos «${t}» con material concreto y ejemplos de nuestro entorno, y comparamos cómo lo resolvió cada grupo. (Práctica)`,
        `Planteamos un reto de «${t}» con datos de nuestra comunidad y lo resolvemos por parejas, explicando el procedimiento. (Práctica)`,
      ],
      Teoría: [
        `Construimos el concepto y el procedimiento de «${t}»${conSubtemas}, con ejemplos resueltos paso a paso. (Teoría)`,
        `Sistematizamos «${t}»${conSubtemas}: definiciones, propiedades y ejemplos, y comprobamos los resultados. (Teoría)`,
      ],
      Valoración: valoracion,
      Producción: [
        `Resolvemos y redactamos problemas de «${t}» de nuestra vida diaria y los compartimos con el curso. (Producción)`,
        `Elaboramos una ficha de ejercicios y problemas de «${t}» con su resolución y la intercambiamos para revisarla. (Producción)`,
      ],
    },
    len: {
      Práctica: [
        `Leemos y comentamos un texto de nuestro contexto relacionado con «${t}», identificando sus ideas y su intención. (Práctica)`,
        `Conversamos a partir de una experiencia o una noticia cercana y descubrimos en ella «${t}». (Práctica)`,
      ],
      Teoría: [
        `Analizamos «${t}»${conSubtemas} con ejemplos de textos orales y escritos. (Teoría)`,
        `Identificamos las características y las reglas de «${t}»${conSubtemas} y las comparamos en distintos textos. (Teoría)`,
      ],
      Valoración: valoracion,
      Producción: [
        `Producimos un texto propio aplicando «${t}», lo revisamos en pares y lo socializamos. (Producción)`,
        `Elaboramos y presentamos oralmente un trabajo sobre «${t}» con un tema de nuestra comunidad. (Producción)`,
      ],
    },
    ext: {
      Práctica: [
        `Escuchamos y practicamos en diálogos cortos el vocabulario y las expresiones de «${t}» en situaciones cotidianas. (Práctica)`,
        `Jugamos con tarjetas, canciones y juegos de roles para usar «${t}» en la lengua extranjera. (Práctica)`,
      ],
      Teoría: [
        `Estudiamos la estructura y el vocabulario de «${t}»${conSubtemas} con ejemplos de uso. (Teoría)`,
        `Identificamos cómo se forma y cuándo se usa «${t}»${conSubtemas}, comparándolo con nuestra lengua. (Teoría)`,
      ],
      Valoración: valoracion,
      Producción: [
        `Elaboramos y presentamos un diálogo o un texto breve usando «${t}». (Producción)`,
        `Preparamos un afiche o una tarjeta en la lengua extranjera que aplica «${t}» y lo exponemos al curso. (Producción)`,
      ],
    },
    cie: {
      Práctica: [
        `Observamos y experimentamos en grupos con materiales del entorno para descubrir «${t}», y registramos lo que sucede. (Práctica)`,
        `Partimos de una pregunta sobre «${t}» y realizamos una experiencia sencilla para comprobar nuestras ideas. (Práctica)`,
        `Recorremos el entorno o el laboratorio y recogemos datos y muestras relacionados con «${t}». (Práctica)`,
      ],
      Teoría: [
        `Explicamos «${t}»${conSubtemas} a partir de lo observado, con esquemas y textos de consulta. (Teoría)`,
        `Analizamos los conceptos y procesos de «${t}»${conSubtemas} y los relacionamos con fenómenos de nuestra región. (Teoría)`,
      ],
      Valoración: valoracion,
      Producción: [
        `Elaboramos un informe, una maqueta o un organizador gráfico sobre «${t}» y lo presentamos. (Producción)`,
        `Preparamos una exposición o un experimento demostrativo de «${t}» para compartir con el curso. (Producción)`,
      ],
    },
    soc: {
      Práctica: [
        `Recogemos testimonios, fotos o noticias de nuestra comunidad relacionados con «${t}» y los comentamos en grupos. (Práctica)`,
        `Observamos mapas, imágenes o documentos sobre «${t}» y formulamos preguntas para investigar. (Práctica)`,
      ],
      Teoría: [
        `Analizamos «${t}»${conSubtemas} en su contexto histórico, geográfico y social, con lecturas y líneas de tiempo. (Teoría)`,
        `Estudiamos las causas, los hechos y las consecuencias de «${t}»${conSubtemas} con fuentes diversas. (Teoría)`,
      ],
      Valoración: valoracion,
      Producción: [
        `Elaboramos una línea de tiempo, un mapa o un periódico mural sobre «${t}» y lo socializamos. (Producción)`,
        `Organizamos un debate o una exposición sobre «${t}» con propuestas para nuestra comunidad. (Producción)`,
      ],
    },
    art: {
      Práctica: [
        `Apreciamos obras y expresiones de nuestra cultura relacionadas con «${t}» y experimentamos con materiales e instrumentos. (Práctica)`,
        `Exploramos «${t}» con ejercicios guiados y juegos creativos, primero de forma individual y luego en grupo. (Práctica)`,
      ],
      Teoría: [
        `Conocemos los elementos y las técnicas de «${t}»${conSubtemas} con ejemplos de artistas bolivianos. (Teoría)`,
        `Analizamos cómo se aplica «${t}»${conSubtemas} en obras y producciones de distintas culturas. (Teoría)`,
      ],
      Valoración: valoracion,
      Producción: [
        `Creamos una obra o una presentación propia aplicando «${t}» y la mostramos al curso. (Producción)`,
        `Montamos una exposición o una muestra con lo creado en «${t}» y comentamos el proceso. (Producción)`,
      ],
    },
    tec: {
      Práctica: [
        `Observamos objetos, herramientas o procesos de nuestro entorno relacionados con «${t}» y los manipulamos con cuidado. (Práctica)`,
        `Identificamos una necesidad de nuestra casa o comunidad y la relacionamos con «${t}». (Práctica)`,
      ],
      Teoría: [
        `Estudiamos el funcionamiento, los materiales y las normas de seguridad de «${t}»${conSubtemas}. (Teoría)`,
        `Analizamos los pasos y las técnicas de «${t}»${conSubtemas} con esquemas y demostraciones. (Teoría)`,
      ],
      Valoración: valoracion,
      Producción: [
        `Elaboramos un producto o un prototipo sencillo aplicando «${t}» y explicamos cómo lo hicimos. (Producción)`,
        `Diseñamos y construimos en grupos una solución práctica con «${t}» y la presentamos. (Producción)`,
      ],
    },
    val: {
      Práctica: [
        `Dialogamos a partir de un relato, un caso o una vivencia de la comunidad relacionada con «${t}». (Práctica)`,
        `Compartimos experiencias familiares y comunitarias sobre «${t}» en un círculo de diálogo respetuoso. (Práctica)`,
      ],
      Teoría: [
        `Reflexionamos sobre el sentido de «${t}»${conSubtemas} desde distintas cosmovisiones y lecturas. (Teoría)`,
        `Analizamos «${t}»${conSubtemas} y su relación con la convivencia armónica y los valores comunitarios. (Teoría)`,
      ],
      Valoración: valoracion,
      Producción: [
        `Elaboramos un compromiso, un mensaje o un mural sobre «${t}» para practicarlo en la escuela y la familia. (Producción)`,
        `Preparamos una dramatización o un relato propio que muestra «${t}» y lo compartimos. (Producción)`,
      ],
    },
    gen: {
      Práctica: [
        `Partimos de lo que sabemos sobre «${t}»: observamos, exploramos y practicamos con ejemplos cercanos. (Práctica)`,
        `Trabajamos en grupos con situaciones de nuestro entorno para descubrir «${t}». (Práctica)`,
      ],
      Teoría: [
        `Aprendemos los conceptos centrales de «${t}»${conSubtemas} y los registramos en el cuaderno. (Teoría)`,
        `Analizamos «${t}»${conSubtemas} con ejemplos y organizadores gráficos. (Teoría)`,
      ],
      Valoración: valoracion,
      Producción: [
        `Elaboramos un producto que muestra lo aprendido sobre «${t}». (Producción)`,
        `Presentamos al curso un trabajo propio sobre «${t}» y recibimos sugerencias para mejorarlo. (Producción)`,
      ],
    },
  }
  return T[familia] ?? T.gen
}

const tituloDe = (tema) =>
  String(tema?.titulo ?? 'el tema de la semana')
    .split('\n')[0]
    .trim()

/**
 * Un momento neutro que nombra el tema, para cuando el catálogo no tiene nada
 * parecido. Mejor genérico que de otro tema, pero de SU área.
 *
 * @param variante el número de la semana: rota entre las versiones del momento.
 */
export function momentoNeutro(tipo, tema, { area = '', variante = 0 } = {}) {
  const t = tituloDe(tema)
  const subs = subtemasDe(tema)
  const conSubtemas = subs.length ? `: ${enumerar(subs)}` : ''
  const textos = textosNeutros(familiaDelArea(area), t, conSubtemas)
  const opciones = textos[tipo] ?? textos.Práctica
  const n = Math.abs(Number(variante) || 0)
  return { texto: opciones[n % opciones.length], recursos_ids: [] }
}

/**
 * Los criterios de una semana sin secuencia propia en Primaria y Secundaria:
 * UNO por dimensión (como una secuencia del catálogo), que nombra el tema.
 *
 * POR QUÉ. Esas semanas tomaban «los dos primeros SER, tres SABER y tres HACER
 * del área» de `cat_criterios_evaluacion`. Esa tabla no tiene grado y cada
 * criterio es de UN tema concreto, así que una semana de argumentación en
 * 1.° de Secundaria podía llevar «Comprende el género dramático…» de otro grado,
 * y como los criterios del PDC salen de las cuatro semanas (`criteriosDeArea`),
 * ese criterio ajeno se imprimía en el documento.
 *
 * Rotan con `variante` para que varias semanas de relleno sumen criterios
 * distintos y lleguen al cupo de la carga horaria (2·3·3).
 * DECIDIR no lleva criterio (RM 0001/2026, Art. 29 II).
 */
export function criteriosNeutros(tema, { area = '', variante = 0 } = {}) {
  const t = tituloDe(tema)
  const subs = subtemasDe(tema)
  const familia = familiaDelArea(area)
  const hacerPropio = {
    ef: `Ejecuta con técnica adecuada los movimientos de «${t}» en situaciones de juego.`,
    mat: `Resuelve problemas de su entorno aplicando «${t}» y explica el procedimiento.`,
    len: `Produce textos orales y escritos aplicando «${t}» con coherencia y corrección.`,
    ext: `Usa «${t}» en diálogos y textos breves de situaciones cotidianas.`,
    cie: `Realiza experiencias y registra datos sobre «${t}», comunicando sus conclusiones.`,
    soc: `Elabora líneas de tiempo, mapas o exposiciones sobre «${t}» usando fuentes diversas.`,
    art: `Crea producciones artísticas aplicando los elementos y técnicas de «${t}».`,
    tec: `Elabora productos o prototipos aplicando «${t}» con normas de seguridad.`,
    val: `Practica en la escuela y la familia actitudes relacionadas con «${t}».`,
    gen: `Resuelve situaciones de su entorno aplicando lo aprendido de «${t}».`,
  }[familia]
  const ser = [
    `Participa con respeto, responsabilidad y trabajo en equipo en las actividades de «${t}».`,
    `Demuestra interés, perseverancia y solidaridad al trabajar «${t}» con sus compañeros.`,
  ]
  const saber = [
    `Explica los conceptos centrales de «${t}».`,
    subs.length
      ? `Identifica y describe ${enumerar(subs)}.`
      : `Identifica y describe las características principales de «${t}».`,
    `Relaciona «${t}» con situaciones de la vida diaria y de su comunidad.`,
  ]
  const hacer = [
    hacerPropio,
    `Elabora un producto (organizador gráfico, informe o exposición) que muestra lo aprendido sobre «${t}».`,
    `Aplica lo aprendido de «${t}» en actividades prácticas de su contexto.`,
  ]
  const n = Math.abs(Number(variante) || 0)
  const de = (lista) => lista[n % lista.length]
  return [
    { dimension: 'SER', texto: de(ser) },
    { dimension: 'SABER', texto: de(saber) },
    { dimension: 'HACER', texto: de(hacer) },
  ]
}
