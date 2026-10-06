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
 * Un momento neutro que nombra el tema, para cuando el catálogo no tiene nada
 * parecido. Mejor genérico que de otro tema.
 */
export function momentoNeutro(tipo, tema, { area = '' } = {}) {
  const t = String(tema?.titulo ?? 'el tema de la semana')
    .split('\n')[0]
    .trim()
  const fisica = /educaci[oó]n f[ií]sica|deporte/i.test(area)
  const subs = subtemasDe(tema)
  const conSubtemas = subs.length ? `: ${enumerar(subs)}` : ''
  const textos = fisica
    ? {
        Práctica: `Practicamos «${t}» con ejercicios y juegos guiados, primero por partes y después en situación de juego. (Práctica)`,
        Teoría: `Aprendemos los fundamentos y las reglas de «${t}» y cómo cuidar nuestro cuerpo al practicarlo. (Teoría)`,
        Valoración: `Reflexionamos: ¿Qué aprendí de «${t}»? ¿Cómo trabajé con mis compañeros? Valoramos el esfuerzo y el juego limpio. (Valoración)`,
        Producción: `Aplicamos lo aprendido de «${t}» en un juego o circuito por equipos, respetando las reglas. (Producción)`,
      }
    : {
        Práctica: `Partimos de lo que sabemos sobre «${t}»: observamos, exploramos y practicamos con ejemplos cercanos. (Práctica)`,
        Teoría: `Aprendemos los conceptos centrales de «${t}»${conSubtemas} y los registramos en el cuaderno. (Teoría)`,
        Valoración: `Reflexionamos: ¿Para qué nos sirve «${t}» en la vida diaria y en la comunidad? (Valoración)`,
        Producción: `Elaboramos un producto que muestra lo aprendido sobre «${t}». (Producción)`,
      }
  return { texto: textos[tipo] ?? textos.Práctica, recursos_ids: [] }
}
