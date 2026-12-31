/**
 * La escalera de cada aprendizaje fundamental en los juegos del Espacio
 * familia: 🌱 Le cuesta → 🌿 Va avanzando → ⭐ Ya lo hace → ✅ Superado en casa.
 *
 * Reglas acordadas con el dueño (18-10-2026):
 *   • Sube de nivel con 5 de 6 resueltas SOLO: con ayuda cuenta como avance,
 *     pero no para subir, porque la ayuda le resolvió parte del trabajo.
 *   • En ⭐ tiene que lograrlo en dos días distintos para quedar «Superado en
 *     casa»: un solo día puede ser suerte.
 *   • Después le tocan tres repasos cortitos, a los 3, 7 y 21 días; si uno no
 *     le sale, vuelve a ⭐ sin castigo (06-11-2026; antes era uno a la semana).
 *   • Dice «en casa» porque la nota oficial la pone su maestro, no el juego.
 *
 * Todo es lógica pura (sin React ni base) para poder probarla con fechas fijas.
 */
import { JUEGOS } from './nombresJuegos.js'
import { porqueDiv, porqueMul, porqueSaltos } from './porques.js'
import { pistaDelError } from './pistasError.js'

export const ORDEN = ['N', 'P', 'L', 'OK']
export const ESCALON = {
  N: '🌱 Le cuesta',
  P: '🌿 Va avanzando',
  L: '⭐ Ya lo hace',
  OK: '✅ Superado en casa',
}
export const icono = (nivel) => ESCALON[nivel]?.split(' ')[0] ?? ''

/** Insignia de cada aprendizaje, por su clave sin área ni grado (n-f0, cl-f0…). */
export const INSIGNIA = {
  'n-f0': '✖️',
  'n-f1': '🍰',
  'g-f0': '🔷',
  'g-f1': '📏',
  'e-f0': '🧩',
  'e-f1': '📊',
  'co-f0': '👂',
  'eo-f0': '🗣️',
  'fl-f0': '📖',
  'cl-f0': '🔎',
  'pt-f0': '✍️',
  'go-f0': '🔤',
}
export const claveDe = (id) => String(id).replace(/^[a-z]+-\d-/, '')
export const insigniaDe = (id) => INSIGNIA[claveDe(id)] ?? '🏅'

/** Matemática y Lenguaje: las dos áreas de la Estrategia en Primaria. */
export const MATERIAS = {
  mat: { icono: '🔢', nombre: 'Matemática', largo: 'Matemática' },
  cyl: { icono: '📖', nombre: 'Lenguaje', largo: 'Comunicación y Lenguajes' },
}

/**
 * Con juego en el celular o «en casa». Expresión oral, producción de textos y
 * fluidez se trabajan hablando y escribiendo a mano (RM 0001/2026 Art. 52),
 * así que nunca son juego: el papá hace la actividad y marca cómo le fue. Los
 * que todavía no tienen juego también son paradas en casa: todos tienen su
 * actividad, así que ninguno queda trabado.
 */
export const modoDe = (id) => (JUEGOS[id] ? 'juego' : 'casa')

// ── Fechas: siempre la fecha local del celular, como «AAAA-MM-DD» ──────────
const dos = (n) => String(n).padStart(2, '0')
export const fechaLocal = (d = new Date()) =>
  `${d.getFullYear()}-${dos(d.getMonth() + 1)}-${dos(d.getDate())}`
export function sumarDias(fecha, n) {
  const [a, m, d] = fecha.split('-').map(Number)
  return fechaLocal(new Date(a, m - 1, d + n))
}
const MESES = ['ene', 'feb', 'mar', 'abr', 'may', 'jun', 'jul', 'ago', 'sep', 'oct', 'nov', 'dic']
/** «18 oct.» */
export function fechaCorta(fecha) {
  const [, m, d] = String(fecha).split('-').map(Number)
  return m ? `${d} ${MESES[m - 1]}.` : ''
}

export const progresoVacio = () => ({ nivel: 'N', dias: [], historial: [], repasoEn: null })

/** Lo mínimo para subir: 5 de 6 (redondeado hacia arriba en rondas más cortas). */
export const umbral = (total) => Math.ceil((total * 5) / 6)

/** ¿Le toca un repaso hoy? */
export const tocaRepaso = (pr, hoy) =>
  pr.nivel === 'OK' && Boolean(pr.repasoEn) && hoy >= pr.repasoEn

/**
 * Repasos espaciados: a los 3, 7 y 21 días de quedar superado (06-11-2026).
 *
 * POR QUÉ. Lo que se aprende y no se vuelve a usar se olvida rápido al
 * principio y cada vez más lento. Un repaso pronto (3 días) y otros cada vez
 * más separados afirman lo aprendido con muy poco tiempo. La idea es la de
 * Anki; lo propio aquí: son sólo tres, con fechas fijas que el papá entiende
 * («el próximo, el 16 nov.»), y después del tercero se da por bien aprendido y
 * no se le vuelve a pedir: el niño tiene que seguir avanzando, no repasar
 * siempre lo mismo.
 */
export const DIAS_REPASO = [3, 7, 21]

/**
 * Cuántos repasos lleva desde que lo superó. Sale del historial (lo que
 * vino después del último «super»), así no hace falta otra columna en la base.
 */
export function repasosHechos(pr) {
  const h = pr?.historial ?? []
  let n = 0
  for (let i = h.length - 1; i >= 0; i--) {
    if (h[i].tipo === 'super') break
    if (h[i].tipo === 'repaso') n += 1
  }
  return Math.min(n, DIAS_REPASO.length)
}

/** Ya hizo los tres repasos: bien aprendido. */
export const bienAprendido = (pr) =>
  pr?.nivel === 'OK' && !pr.repasoEn && repasosHechos(pr) >= DIAS_REPASO.length

/** «Repaso 2 de 3». */
export const numeroDeRepaso = (pr) =>
  `Repaso ${Math.min(repasosHechos(pr) + 1, DIAS_REPASO.length)} de ${DIAS_REPASO.length}`

/**
 * Un paso en la escalera. Devuelve el progreso nuevo (no toca el de entrada)
 * y qué pasó: sube, dia1 (⭐ logrado el primer día), super, repaso, baja o falta.
 */
export function avanzar(pr, paso, hoy) {
  const nuevo = { ...pr, dias: [...(pr.dias ?? [])] }
  // Volver a jugar algo ya superado antes de la fecha del repaso es práctica:
  // no puede bajarlo a ⭐ ni dar por hecho el repaso que viene.
  if (pr.nivel === 'OK' && !tocaRepaso(pr, hoy))
    return {
      pr: nuevo,
      tipo: 'practica',
      msg: '✅ Ya lo tenía superado: esto fue práctica y no cambia su nivel.',
    }
  if (pr.nivel === 'OK') {
    if (paso) {
      const hecho = repasosHechos(pr) + 1
      const dias = DIAS_REPASO[hecho]
      const repasoEn = dias ? sumarDias(hoy, dias) : null
      return {
        pr: { ...nuevo, repasoEn },
        tipo: 'repaso',
        msg: repasoEn
          ? `🔁 Repaso ${hecho} de ${DIAS_REPASO.length} superado: no se le olvidó. El próximo: ${fechaCorta(repasoEn)}`
          : '🏆 ¡Tercer repaso superado! Ya lo tiene bien aprendido: no hace falta repasarlo más.',
      }
    }
    return {
      pr: { ...nuevo, nivel: 'L', dias: [], repasoEn: null },
      tipo: 'baja',
      msg: 'En el repaso le costó un poco. Vuelve a ⭐ para reforzarlo unos días; no pasa nada.',
    }
  }
  if (!paso) return { pr: nuevo, tipo: 'falta', msg: '' }
  if (pr.nivel === 'N')
    return { pr: { ...nuevo, nivel: 'P', dias: [] }, tipo: 'sube', msg: `¡Sube a ${ESCALON.P}!` }
  if (pr.nivel === 'P')
    return { pr: { ...nuevo, nivel: 'L', dias: [] }, tipo: 'sube', msg: `¡Sube a ${ESCALON.L}!` }
  // Ya lo había logrado hoy: otra ronda buena hoy no llena la burbuja (hacen
  // falta dos días distintos). Antes decía lo mismo que la primera vez y el papá
  // pensaba que el juego no avanzaba (dueño, 10-11-2026).
  const yaHoy = nuevo.dias.includes(hoy)
  if (!yaHoy) nuevo.dias.push(hoy)
  if (yaHoy && nuevo.dias.length < 2)
    return {
      pr: nuevo,
      tipo: 'dia1',
      msg: '⭐ ¡Otra vez muy bien! Hoy ya lo había logrado. La burbuja se llena cuando lo logra otro día: vuelvan mañana. Mientras, puede jugar otro aprendizaje.',
    }
  if (nuevo.dias.length >= 2) {
    const repasoEn = sumarDias(hoy, DIAS_REPASO[0])
    return {
      pr: { ...nuevo, nivel: 'OK', repasoEn },
      tipo: 'super',
      msg: `¡Superado en casa! Lo logró en dos días distintos. Primer repaso cortito: ${fechaCorta(repasoEn)}`,
    }
  }
  return {
    pr: nuevo,
    tipo: 'dia1',
    msg: '⭐ Logrado hoy (1 de 2 días). Vuelvan otro día para confirmarlo: así sabemos que no fue suerte.',
  }
}

// 15 rondas, no 30 (dueño, 22-12-2026: que la base dure años en el plan gratis
// de Supabase). Alcanza para todo lo que se muestra: la ronda anterior, la
// semana, el gráfico de las últimas rondas. Nunca toca el escalón, los días ni
// las chispas: sólo cuántas rondas viejas se recuerdan.
const HISTORIAL_MAX = 15
/**
 * Lo último del historial, sin perder lo que no se repite: la prueba de inicio
 * y la última de cierre (refuerzo en casa, 08-11-2026: principio y final del
 * recorrido en el informe del maestro) y el día en que lo superó. Con 15
 * rondas más esas tres, nunca pasa de las 40 que acepta la base.
 */
export function recortarHistorial(lista) {
  if (lista.length <= HISTORIAL_MAX) return lista
  const inicio = lista.find((h) => h.tipo === 'inicio')
  const superado = lista.find((h) => h.tipo === 'super')
  const cierre = lista.findLast((h) => h.tipo === 'cierre')
  const fijas = [inicio, superado, cierre].filter(Boolean)
  const resto = lista.filter((h) => !fijas.includes(h)).slice(-HISTORIAL_MAX)
  // En orden de fecha: la prueba de inicio primero.
  return lista.filter((h) => fijas.includes(h) || resto.includes(h))
}
const conHistorial = (pr, h) => ({
  ...pr,
  historial: recortarHistorial([...(pr.historial ?? []), h]),
})

/** Cómo queda anotado en el historial: el repaso (R) sólo cuando de verdad tocaba. */
const jugadoEn = (pr, hoy) => (pr.nivel !== 'OK' ? pr.nivel : tocaRepaso(pr, hoy) ? 'R' : 'OK')

/**
 * Cierra una ronda del juego: aplica la escalera y anota el día en el historial.
 * `errores` (los de la ronda, con su `tipo`) se anotan contados, para que el
 * informe en PDF de la familia diga cuáles se repiten (09-11-2026).
 */
export function cerrarRonda(pr, res, hoy, errores = []) {
  const total = res.length
  const solo = res.filter((r) => r === 'solo').length
  const ayuda = res.filter((r) => r === 'ayuda').length
  const no = res.filter((r) => r === 'no').length
  const nivelJugado = jugadoEn(pr, hoy)
  const r = avanzar(pr, solo >= umbral(total), hoy)
  let { msg } = r
  let bajar = false
  if (r.tipo === 'falta') {
    msg = `Para subir le faltan ${umbral(total) - solo} más resueltas solo (hoy ${solo} de ${total}; se necesitan ${umbral(total)}).`
    // Si casi nada le salió solo, se le ofrece (no se le impone) bajar un escalón.
    bajar = pr.nivel !== 'N' && solo <= Math.floor(total / 3)
  }
  const err = {}
  for (const e of errores) if (e?.tipo) err[e.tipo] = (err[e.tipo] ?? 0) + 1
  const h = { fecha: hoy, nivel: nivelJugado, solo, ayuda, no, tipo: r.tipo }
  if (Object.keys(err).length) h.err = err
  return {
    pr: conHistorial(r.pr, h),
    tipo: r.tipo,
    msg,
    bajar,
    cuenta: { solo, ayuda, no, total },
  }
}

/**
 * Parada «en casa»: el papá hizo la actividad del nivel y dijo cómo les fue
 * (los mismos botones que el resto del Espacio familia). «Lo hicimos» en su
 * nivel es lo que en el juego son 5 de 6 resueltas solo.
 */
export function cerrarCasa(pr, resultado, hoy) {
  const nivelJugado = jugadoEn(pr, hoy)
  const r = avanzar(pr, resultado === 'si', hoy)
  const msg =
    r.tipo !== 'falta'
      ? r.msg
      : resultado === 'no'
        ? 'Gracias por contarnos. Repitan la actividad otro día; a veces no se puede y está bien.'
        : 'Le costó un poco: es normal. Repitan la actividad otro día y vuelvan a contarnos.'
  return {
    pr: conHistorial(r.pr, { fecha: hoy, nivel: nivelJugado, casa: true, resultado, tipo: r.tipo }),
    tipo: r.tipo,
    msg,
  }
}

// ── Que el niño elija (dueño, 31-12-2026): fácil, normal o difícil ─────────
// «Normal» es su escalón de siempre y mueve la escalera como hasta ahora.
// «Fácil» juega un escalón más abajo y «difícil» uno más arriba: son rondas de
// práctica que dan chispas por los aciertos pero NO cambian la escalera (5 de
// 6 en lo fácil no es saber lo de su escalón). Sólo una cosa sube: si gana el
// difícil (5 de 6 solo), demostró el escalón de arriba y pasa a él.
export const DIFICULTADES = {
  facil: { nombre: 'Fácil', emoji: '🟢', paso: -1 },
  normal: { nombre: 'Normal', emoji: '🟡', paso: 0 },
  dificil: { nombre: 'Difícil', emoji: '🔴', paso: 1 },
}
const JUGABLES = ['N', 'P', 'L']

/** El escalón que se juega con esa dificultad (en ✅ se juega como ⭐). */
export function nivelConDificultad(nivel, dificultad = 'normal') {
  const base = nivel === 'OK' ? 'L' : nivel
  const i = JUGABLES.indexOf(base) + (DIFICULTADES[dificultad]?.paso ?? 0)
  return JUGABLES[Math.max(0, Math.min(JUGABLES.length - 1, i))]
}
/** ¿Esa dificultad cambia algo? (en 🌱 no hay fácil; en ⭐ o ✅ no hay difícil) */
export const dificultadPosible = (nivel, dificultad) =>
  dificultad === 'normal' || nivelConDificultad(nivel, dificultad) !== nivelConDificultad(nivel)

/** Cierra una ronda de práctica en fácil o difícil. */
export function cerrarPractica(pr, res, hoy, dificultad, errores = []) {
  if (!dificultad || dificultad === 'normal' || !dificultadPosible(pr.nivel, dificultad))
    return cerrarRonda(pr, res, hoy, errores)
  const total = res.length
  const solo = res.filter((r) => r === 'solo').length
  const ayuda = res.filter((r) => r === 'ayuda').length
  const no = res.filter((r) => r === 'no').length
  const jugado = nivelConDificultad(pr.nivel, dificultad)
  const gano = dificultad === 'dificil' && solo >= umbral(total)
  const err = {}
  for (const e of errores) if (e?.tipo) err[e.tipo] = (err[e.tipo] ?? 0) + 1
  const h = {
    fecha: hoy,
    nivel: jugado,
    solo,
    ayuda,
    no,
    tipo: gano ? 'sube' : 'practica',
    dif: dificultad,
  }
  if (Object.keys(err).length) h.err = err
  const nuevo = gano ? cambiarNivel(pr, jugado) : pr
  const msg = gano
    ? `¡Le ganó al difícil! ${solo} de ${total} solo en ${ESCALON[jugado]}: sube a ese escalón.`
    : dificultad === 'facil'
      ? `Ronda fácil (${ESCALON[jugado]}) para practicar: no cambia su escalera.`
      : `Ronda difícil (${ESCALON[jugado]}): para ganarla necesita ${umbral(total)} solo. Su escalera no baja.`
  return {
    pr: conHistorial(nuevo, h),
    tipo: gano ? 'sube' : 'practica',
    msg,
    bajar: false,
    cuenta: { solo, ayuda, no, total },
    dificultad,
  }
}

/** El padre corrige el nivel (por ejemplo, porque el maestro lo marcó distinto). */
export const cambiarNivel = (pr, nivel) => ({
  ...pr,
  nivel,
  dias: [],
  repasoEn: nivel === 'OK' ? pr.repasoEn : null,
})

// ── Errores y consejos para el informe (escritos de antemano, sin IA) ───────
export const ERRORES = {
  suma: {
    que: 'A veces suma en vez de multiplicar.',
    ayuda:
      'Armen un maple con huevos o tapas: 3 filas de 4 es 4 + 4 + 4. Que lo cuente con el dedo, fila por fila.',
  },
  vecina: {
    que: 'Se pasa o le falta una vuelta de la tabla.',
    ayuda:
      'Digan la tabla en voz alta mientras suben gradas o caminan: 6, 12, 18, 24… un número por paso.',
  },
  tabla: {
    que: 'Todavía no recuerda algunas multiplicaciones.',
    ayuda:
      'Escriban esa tabla en una hoja y péguenla en la cocina. Pregúntele una al día, sin apuro y sin castigo.',
  },
  resta: {
    que: 'Resta en vez de dividir.',
    ayuda:
      'Repartan de verdad: 12 papas en 3 platos, una por plato en cada vuelta. Dividir es repartir en partes iguales.',
  },
  reparto: {
    que: 'Al dividir se queda corto o se pasa.',
    ayuda:
      'Antes de responder, que lo compruebe multiplicando: si 20 ÷ 5 = 4, entonces 5 × 4 tiene que dar 20.',
  },
  // Los de abajo los reconoce pistasError.js en cualquier juego (06-11-2026).
  restaEnSuma: {
    que: 'A veces resta o multiplica cuando hay que sumar.',
    ayuda: 'Antes de calcular, que diga en voz alta qué pide el signo: + es juntar, − es quitar.',
  },
  llevada: {
    que: 'Al sumar se olvida de «la que lleva».',
    ayuda:
      'Sumen con palitos o frejoles: cuando juntan 10 sueltos, los amarran en un atado y lo pasan a la columna de las decenas.',
  },
  sumaEnResta: {
    que: 'A veces suma cuando hay que restar.',
    ayuda:
      'Que lo haga con cosas: pone las que tiene y quita las que dice. Lo que queda es la respuesta.',
  },
  prestamo: {
    que: 'Al restar, en una columna resta al revés o no descuenta lo que prestó.',
    ayuda:
      'Con monedas de 10 y de 1: si no alcanza para quitar las de 1, cambien una de 10 por diez de 1. Esa es «pedir prestado».',
  },
  faltante: {
    que: 'Cuando falta un número (5 + ? = 12) hace la cuenta con los dos números que ve.',
    ayuda:
      'Pregúntele: ¿cuánto le falta a 5 para llegar a 12? Que cuente con los dedos desde 5 hasta 12.',
  },
  jerarquia: {
    que: 'En las operaciones combinadas resuelve en el orden en que se lee.',
    ayuda:
      'Que encierre con un círculo la multiplicación (o el paréntesis) y la resuelva primero, antes de sumar.',
  },
  porcentaje: {
    que: 'En los porcentajes confunde el porcentaje con bolivianos, o calcula el descuento y se olvida de restarlo.',
    ayuda:
      'Con 10 monedas o 10 frejoles que valgan lo mismo: el 10 % es uno de los diez montoncitos. Que diga primero cuánto es el 10 % y después cuántos montoncitos necesita.',
  },
  saltoSerie: {
    que: 'En las series se pasa o le falta un salto.',
    ayuda:
      'Que diga la serie en voz alta dando un paso por número, y que diga antes «de cuánto en cuánto va».',
  },
}
export const CONSEJO = {
  'mat-1-n-f0':
    'Cuenten cosas de la casa (papas, cucharas) y armen atados de 10 con ligas. Que diga cuántos atados y cuántos sueltos.',
  'mat-2-n-f0':
    'Jueguen a la tienda con monedas de verdad. Antes de calcular, que diga si va a haber más (sumar) o menos (restar).',
  'mat-2-e-f0':
    'Hagan filas de frejoles o tapas siguiendo un patrón y que adivine cuál sigue. Después, que invente uno para usted.',
  'cyl-2-cl-f0':
    'Cuando lean juntos, paren cada tanto y pregunten: ¿quién?, ¿dónde?, ¿qué pasó? Que le muestre en el texto dónde lo dice.',
  'mat-3-n-f1':
    'Doblen una hoja en partes iguales y pinten algunas. Pregunte: ¿en cuántas partes la cortamos?, ¿cuántas pintamos?',
  'mat-3-g-f0':
    'Busquen cajas, latas y pelotas en la casa. Que cuente las caras, las aristas y los vértices con el dedo.',
  'mat-3-g-f1':
    'Antes de medir, que adivine cuánto mide algo. Después midan con la regla empezando en el cero y comparen.',
  'mat-3-e-f0':
    'Pregunte en voz alta: ¿de cuánto en cuánto va? Que lo diga antes de escribir el número que sigue.',
  'mat-3-e-f1':
    'Hagan una encuesta en la familia (fruta o comida preferida), dibujen las barras y pregúntele cuál ganó y por cuánto.',
  'cyl-3-co-f0':
    'Cuéntele una historia corta y pídale que se la cuente de vuelta en una frase. Después, que diga un detalle.',
  'cyl-3-cl-f0':
    'Al terminar de leer, pregúntele: si tuvieras que contarlo en una frase, ¿qué dirías? Eso es la idea principal.',
  'cyl-3-go-f0':
    'Escriban juntos una lista de compras o un recado, y que la revise: mayúscula al empezar, comas en la lista y punto al final.',
}

/**
 * Qué tipo de error fue, para el informe. La multiplicación y división de 3.°
 * tienen su propia regla; el resto lo reconoce pistasError.js.
 */
export function clasificar(e, x) {
  if (e.op === 'mul') {
    if (x === e.a + e.b) return 'suma'
    if (Math.abs(x - e.p) === e.a || Math.abs(x - e.p) === e.b) return 'vecina'
    return 'tabla'
  }
  if (e.op === 'div') return x === e.p - e.a ? 'resta' : 'reparto'
  const t = pistaDelError(e, x)?.tipo
  return t && ERRORES[t] ? t : null
}

/**
 * Por qué no es esa respuesta, con el número que eligió. Las ayudas con dibujo
 * (maple, saltos) tienen su propio texto; si no, la pista que corresponde a SU
 * error (pistasError.js) y, si no se reconoce, la pista del ejercicio.
 */
export function porqueError(e, x) {
  if (e.op === 'div' && e.ayudaTipo)
    return e.ayudaTipo === 'saltos' ? porqueSaltos(e.p, e.a, x) : porqueDiv(e.p, e.a, x)
  if (e.op === 'mul' && e.ayudaTipo === 'maple') return porqueMul(e.f, e.c, x)
  const propia = pistaDelError(e, x)?.texto
  if (propia) return propia
  if (e.op === 'div') return porqueDiv(e.p, e.a, x)
  if (e.op === 'mul') return `${e.a} × ${e.b} no es ${x}.`
  return e.pista ?? ''
}

/**
 * Lo que el informe le dice al papá: qué le pasa (con su propio ejemplo), las
 * tablas que más le cuestan y cómo ayudarle esta semana.
 */
export function informe(id, errores, cuenta) {
  const tipos = [...new Set(errores.map((x) => x.tipo))]
  const que = tipos.map((t) => {
    const ej = errores.find((x) => x.tipo === t)
    return `${ERRORES[t].que} Por ejemplo, en ${ej.pregunta.replace(' = ?', '')} respondió ${ej.x}.`
  })
  // «Las tablas difíciles» sólo con dos errores o más: con uno solo es ruido.
  const tablas =
    errores.length >= 2
      ? [
          ...new Set(
            errores
              .filter((x) => x.op === 'mul' || x.op === 'div')
              .map((x) => (x.op === 'mul' ? Math.max(x.a, x.b) : x.a)),
          ),
        ].sort((a, b) => a - b)
      : []
  const consejos = tipos.length
    ? tipos.slice(0, 2).map((t) => ERRORES[t].ayuda)
    : cuenta.no + cuenta.ayuda && CONSEJO[id]
      ? [CONSEJO[id]]
      : []
  return { que, tablas, consejos }
}

/** «del 6, del 7 y del 9» */
export function listaTablas(ns) {
  const t = ns.map((n) => `del ${n}`)
  return t.length > 1 ? `${t.slice(0, -1).join(', ')} y ${t[t.length - 1]}` : (t[0] ?? '')
}

// ── Camino y resumen ─────────────────────────────────────────────────────────
/** El que sigue en el orden del Anexo 1: el primero no superado. */
/** Los aprendizajes que hoy tienen repaso, en el orden del camino. */
export const repasosDeHoy = (lista, prog, hoy) =>
  lista.filter((a) => prog[a.id] && tocaRepaso(prog[a.id], hoy))

export const siguienteDe = (lista, prog) =>
  lista.find((a) => (prog[a.id]?.nivel ?? 'N') !== 'OK') ?? null
export const superados = (lista, prog) => lista.filter((a) => prog[a.id]?.nivel === 'OK').length

/** Lo de los últimos 7 días, para el resumen del papá. */
export function resumenSemana(lista, prog, hoy) {
  const desde = sumarDias(hoy, -6)
  const filas = []
  for (const a of lista)
    for (const h of prog[a.id]?.historial ?? [])
      if (h.fecha >= desde && h.fecha <= hoy) filas.push({ a, h })
  return {
    desde,
    dias: new Set(filas.map((f) => f.h.fecha)).size,
    subio: filas.filter((f) => f.h.tipo === 'sube').length,
    superados: [...new Set(filas.filter((f) => f.h.tipo === 'super').map((f) => f.a))],
    solo: filas.reduce((s, f) => s + (f.h.solo || 0), 0),
    ayuda: filas.reduce((s, f) => s + (f.h.ayuda || 0), 0),
  }
}

// ── Que el avance se note (dueño, 19-10-2026) ──────────────────────────────
// Subir pide 5 de 6 resueltas solo, así que un niño que pasa de 2 a 4 no ve
// ningún cambio en la escalera. Esto compara rondas para que el esfuerzo se vea
// aunque todavía no suba. Sale de `historial`: no hace falta guardar nada más.

/** Las rondas de juego (no las paradas en casa) de un aprendizaje, en orden. */
export const rondasDeJuego = (pr) =>
  (pr?.historial ?? []).filter((h) => !h.casa && typeof h.solo === 'number')

/**
 * La ronda recién cerrada frente a la anterior del MISMO nivel: comparar un 🌿
 * con un 🌱 no dice nada, porque los ejercicios son otros. Nunca dice «bajó».
 */
export function comparacionRonda(prDespues, cuenta) {
  const rondas = rondasDeJuego(prDespues)
  const hoy = rondas.at(-1)
  if (!hoy) return null
  const antes = rondas
    .slice(0, -1)
    .reverse()
    .find((h) => h.nivel === hoy.nivel)
  if (!antes) return null
  const dif = cuenta.solo - antes.solo
  const msg =
    dif > 0
      ? `💪 ¡${dif} más que la vez pasada!`
      : dif === 0
        ? 'Igual que la vez pasada. ¡A seguir!'
        : `Sigue practicando: la vez pasada resolvió ${antes.solo} solo.`
  return { antes: antes.solo, hoy: cuenta.solo, total: cuenta.total, dif, msg }
}

const LETRA_DIA = ['D', 'L', 'M', 'M', 'J', 'V', 'S']
/** Los últimos 7 días con su letra y si practicó (juego o actividad en casa). */
export function diasDeLaSemana(lista, prog, hoy) {
  const jugados = new Set()
  for (const a of lista) for (const h of prog[a.id]?.historial ?? []) jugados.add(h.fecha)
  return Array.from({ length: 7 }, (_, k) => {
    const fecha = sumarDias(hoy, k - 6)
    const [y, m, d] = fecha.split('-').map(Number)
    return {
      fecha,
      letra: LETRA_DIA[new Date(y, m - 1, d).getDay()],
      jugo: jugados.has(fecha),
      hoy: fecha === hoy,
    }
  })
}

/** El último aprendizaje que jugó y sus últimas rondas, para el gráfico del papá. */
export function ultimasRondas(lista, prog, n = 6) {
  let ultimo = null
  for (const a of lista) {
    const r = rondasDeJuego(prog[a.id])
    const f = r.at(-1)?.fecha
    if (f && (!ultimo || f >= ultimo.fecha)) ultimo = { a, fecha: f, rondas: r }
  }
  if (!ultimo || ultimo.rondas.length < 2) return null
  return { a: ultimo.a, rondas: ultimo.rondas.slice(-n) }
}

// ── Monedas y álbum (dueño, 19-10-2026) ────────────────────────────────────
// Premian el esfuerzo, no la velocidad: nunca se pierden, no hay ranking entre
// niños y no cambian la escalera (que sigue pidiendo 5 de 6 solo). Pasados los
// 10 minutos del día ya no se ganan, para que no convenga quedarse en el celular.

/** Las estrellas de una ronda (1 a 3), las mismas que ve el niño al terminar. */
export const estrellasDe = ({ solo, ayuda, total }) =>
  solo / total >= 0.84 ? 3 : (solo + ayuda) / total >= 0.5 ? 2 : 1

export const MONEDAS = {
  record: 2,
  miniReto: 1,
  sube: 5,
  super: 10,
  casa: { si: 3, costo: 2, no: 1 },
}
/** Minutos de juego al día con monedas. */
export const MINUTOS_CON_MONEDAS = 10

// ── Tiempo extra navideño (dueño, 18-11-2026) ─────────────────────────────────
// Para que el niño que quiera jugar más pueda completar la aldea navideña antes de
// Navidad (unos 5 días). Los primeros 10 minutos siguen igual; si quiere seguir,
// hasta el 31 de diciembre gana monedas hasta 30 minutos al día y 6 mini retos.
export const TEMPORADA_NAVIDAD = { desde: '2026-11-18', hasta: '2026-12-31' }
export const MINUTOS_NAVIDAD = 30
export const enTemporadaNavidad = (fecha = fechaLocal()) =>
  fecha >= TEMPORADA_NAVIDAD.desde && fecha <= TEMPORADA_NAVIDAD.hasta
/** Minutos con monedas de ese día: 30 en la temporada navideña, 10 el resto del año. */
export const minutosConMonedas = (fecha = fechaLocal()) =>
  enTemporadaNavidad(fecha) ? MINUTOS_NAVIDAD : MINUTOS_CON_MONEDAS
/** ¿Esta ronda todavía da monedas? Se pregunta al cerrarla, con los minutos ya jugados hoy. */
export const rondaSinMonedas = (min, fecha = fechaLocal()) => min > minutosConMonedas(fecha)

const conMonedas = (cierre, detalle, sinMonedas) => {
  const lista = sinMonedas ? [] : detalle.filter(([, n]) => n > 0)
  const ganadas = lista.reduce((s, [, n]) => s + n, 0)
  return {
    ...cierre,
    pr: { ...cierre.pr, monedas: (cierre.pr.monedas ?? 0) + ganadas },
    monedas: { ganadas, detalle: lista, sinMonedas: Boolean(sinMonedas) },
  }
}

// ── Chispas por aprender (dueño, 31-12-2026) ────────────────────────────────
// Antes cada ronda daba de 1 a 3 chispas por terminarla, aunque no saliera
// ninguna. Ahora se ganan por lo que resolvió solito (una por cada 2 aciertos,
// así el álbum se llena al mismo ritmo) y por superar su propio récord. Con
// ayuda no da chispas: ayuda a entender, pero todavía no es saber.
export const chispasPorAciertos = (solo) => Math.ceil(Math.max(0, solo) / 2)

/** Su mejor ronda antes de hoy en el mismo escalón (null si es la primera). */
export function recordAnterior(prDespues) {
  const rondas = rondasDeJuego(prDespues)
  const hoy = rondas.at(-1)
  if (!hoy) return null
  const antes = rondas.slice(0, -1).filter((h) => h.nivel === hoy.nivel)
  return antes.length ? Math.max(...antes.map((h) => h.solo)) : null
}

/** Las monedas de una ronda de juego, con el detalle de qué dio cada una. */
export function monedasRonda(cierre, { miniReto = false, sinMonedas = false } = {}) {
  const { solo, total } = cierre.cuenta
  const antes = recordAnterior(cierre.pr)
  const nuevoRecord = antes !== null && solo > antes
  const r = conMonedas(
    cierre,
    [
      [`Aciertos solito: ${solo} de ${total}`, chispasPorAciertos(solo)],
      ['Mini reto sorpresa', miniReto ? MONEDAS.miniReto : 0],
      [`¡Nuevo récord! Antes tu mejor era ${antes}`, nuevoRecord ? MONEDAS.record : 0],
      ['¡Subió de escalón!', cierre.tipo === 'sube' ? MONEDAS.sube : 0],
      ['¡Superado en casa!', cierre.tipo === 'super' ? MONEDAS.super : 0],
    ],
    sinMonedas,
  )
  return { ...r, monedas: { ...r.monedas, record: { antes, nuevo: nuevoRecord } } }
}

/** Las monedas de una actividad en casa: intentarlo también cuenta. */
export function monedasCasa(cierre, resultado) {
  return conMonedas(cierre, [
    ['Actividad en casa', MONEDAS.casa[resultado] ?? 0],
    ['¡Subió de escalón!', cierre.tipo === 'sube' ? MONEDAS.sube : 0],
    ['¡Superado en casa!', cierre.tipo === 'super' ? MONEDAS.super : 0],
  ])
}

export const sumarMonedas = (pr, n) => ({ ...pr, monedas: (pr.monedas ?? 0) + n })
export const totalMonedas = (prog) =>
  Object.values(prog ?? {}).reduce((s, pr) => s + (pr?.monedas ?? 0), 0)

/** El mini reto sorpresa sale más o menos 1 de cada 3 rondas. */
export const tocaMiniReto = (azar = Math.random()) => azar < 1 / 3

/**
 * Álbum de figuritas: una cada 20 monedas. Animales de Bolivia, cada uno con un
 * dato corto para leer juntos (también es lectura).
 */
export const POR_FIGURITA = 20
export const ALBUM = [
  {
    e: '🦙',
    n: 'Llama',
    d: 'Vive en el altiplano. Su lana abriga mucho y puede cargar bultos en caminos largos.',
  },
  {
    e: '🦅',
    n: 'Cóndor',
    d: 'Es una de las aves que vuelan más grandes del mundo: con las alas abiertas mide casi 3 metros.',
  },
  {
    e: '🐻',
    n: 'Jucumari',
    d: 'Es el único oso de Sudamérica. Tiene manchas claras alrededor de los ojos, como anteojos.',
  },
  {
    e: '🐆',
    n: 'Jaguar',
    d: 'Es el felino más grande de América. Vive en los bosques del oriente y nada muy bien.',
  },
  {
    e: '🦩',
    n: 'Flamenco',
    d: 'Vive en lagunas del altiplano, como la Laguna Colorada. Es rosado por lo que come.',
  },
  {
    e: '🐬',
    n: 'Bufeo',
    d: 'Es el delfín de los ríos del Beni. Es de color rosado y vive en agua dulce.',
  },
  {
    e: '🦜',
    n: 'Paraba barba azul',
    d: 'Vive sólo en Bolivia, en los llanos del Beni. Quedan muy pocas y se las cuida.',
  },
  {
    e: '🐸',
    n: 'Rana gigante del Titicaca',
    d: 'Vive sólo en el lago Titicaca y respira por su piel, que tiene muchas arrugas.',
  },
  {
    e: '🐟',
    n: 'Karachi',
    d: 'Es un pez pequeño del lago Titicaca, el lago navegable más alto del mundo.',
  },
  {
    e: '🐍',
    n: 'Sicurí',
    d: 'Así se llama en Bolivia a la anaconda, una serpiente enorme de ríos y pantanos del oriente.',
  },
  {
    e: '🐢',
    n: 'Peta de río',
    d: 'Es una tortuga de los ríos del Beni. Pone sus huevos en las playas de arena.',
  },
  {
    e: '🐇',
    n: 'Vizcacha',
    d: 'Vive entre las rocas del altiplano. Parece un conejo, pero tiene la cola larga.',
  },
]
/** `album` cambia la colección (en Secundaria, Lugares de Bolivia). */
export function albumDe(total, album = ALBUM) {
  const ganadas = Math.min(album.length, Math.floor(total / POR_FIGURITA))
  const completo = ganadas >= album.length
  return {
    ganadas,
    completo,
    faltan: completo ? 0 : POR_FIGURITA - (total % POR_FIGURITA),
    avance: completo ? 1 : (total % POR_FIGURITA) / POR_FIGURITA,
  }
}

// ── Reto del grado siguiente (dueño, 10-11-2026, eligió «al juntar monedas,
// sin gastarlas») ──────────────────────────────────────────────────────────
// Con 100 monedas ganadas en una materia de su curso se abre esa materia del
// grado siguiente. Las monedas no se gastan (siguen llenando el álbum) y su
// curso no cambia: el informe y la semana siguen siendo de su grado.
export const MONEDAS_PARA_RETO = 100

/** Monedas de esa materia de su curso y si ya abren el reto. */
export function retoDelGrado(listaDeSuCurso, prog) {
  const monedas = listaDeSuCurso.reduce((s, a) => s + (prog?.[a.id]?.monedas ?? 0), 0)
  return {
    monedas,
    abierto: monedas >= MONEDAS_PARA_RETO,
    faltan: Math.max(0, MONEDAS_PARA_RETO - monedas),
  }
}

/** Días seguidos que jugó, contando hacia atrás desde hoy (o desde ayer). */
export function rachaDeDias(prog, hoy = fechaLocal()) {
  const dias = new Set(Object.values(prog ?? {}).flatMap((pr) => pr?.dias ?? []))
  const d = new Date(`${hoy}T12:00:00`)
  if (!dias.has(hoy)) d.setDate(d.getDate() - 1)
  let n = 0
  while (dias.has(fechaLocal(d))) {
    n += 1
    d.setDate(d.getDate() - 1)
  }
  return n
}
