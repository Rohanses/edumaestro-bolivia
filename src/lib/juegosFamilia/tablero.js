/**
 * Los juegos de preguntas pasan a manipular (dueño, 30-12-2026: «quiero que todo
 * sea haciendo y aprendiendo dentro de la plataforma… no quiero que sigan las
 * preguntas vacías»). Con las MISMAS tarjetas de cada juego, nada inventado:
 *
 *   canastas, mapa  → «clasifica»: todas las tarjetas a la vista; el niño toca
 *                     una y la lleva a su canasta (o lugar). Lo bien puesto se
 *                     queda; lo mal puesto rebota y dice dónde va.
 *   parejas         → «une»: dos columnas; toca una y su pareja.
 *   linea           → sólo armar la secuencia (sin el «¿qué va primero?»).
 *   dibujo          → «une»: cada parte del dibujo con su nombre.
 *
 * El resto de los moldes sigue igual (armarCiencia). Las preguntas de opción
 * siguen sirviendo para la prueba del tema (pruebaTema.js): primero se juega
 * manipulando, la prueba viene después.
 */
import { armarCiencia, conEmoji, lista, mezclar, tarjetasDe } from './ciencias.js'

/** Tarjetas en una mesa: más no caben en el celular sin hacer scroll largo. */
export const POR_MESA = 8
/** Canastas a la vez: con más de cuatro los botones no caben en una fila. */
export const CANASTAS = 4
/** Parejas a la vez. */
export const PAREJAS = 5

export const MOLDES_TABLERO = ['canastas', 'mapa', 'parejas', 'linea', 'dibujo']

const tarjeta = (t) => {
  const [emoji, texto] = conEmoji(t)
  return { emoji, texto }
}

/** Una mesa de clasificar: hasta 4 canastas y 8 tarjetas, todas las canastas con al menos una. */
export function mesaClasifica(j, rnd = Math.random, sin = new Set()) {
  const todas = tarjetasDe(j)
  const libres = todas.filter(([t]) => !sin.has(t))
  const conTarjetas = Object.keys(j.data.grupos).filter((g) => libres.some(([, gg]) => gg === g))
  const grupos = mezclar(conTarjetas, rnd).slice(0, CANASTAS)
  const porGrupo = grupos.map((g) =>
    mezclar(
      libres.filter(([, gg]) => gg === g),
      rnd,
    ),
  )
  // Una de cada canasta primero, después el resto al azar hasta llenar la mesa.
  const primeras = porGrupo.map((ts) => ts[0]).filter(Boolean)
  const resto = mezclar(
    porGrupo.flatMap((ts) => ts.slice(1)),
    rnd,
  ).slice(0, Math.max(0, POR_MESA - primeras.length))
  // Una tarjeta escrita igual en dos canastas no se puede clasificar: fuera.
  const cuenta = new Map()
  for (const [t] of todas) cuenta.set(conEmoji(t)[1], (cuenta.get(conEmoji(t)[1]) ?? 0) + 1)
  const tarjetas = mezclar([...primeras, ...resto], rnd)
    .filter(([t]) => cuenta.get(conEmoji(t)[1]) === 1)
    .map(([t, g], k) => ({ k, crudo: t, ...tarjeta(t), grupo: g }))
  const [t0] = tarjetas
  // «Mírame primero» con la primera tarjeta, como antes en canastas.
  const dibujo = t0
    ? {
        tipo: 'canasta',
        tarjeta: t0.texto,
        grupo: t0.grupo,
        grupos,
        ejemplos: ejemplos(tarjetas, grupos, t0.k),
      }
    : null
  return { tipo: 'clasifica', mapa: j.molde === 'mapa', grupos, tarjetas, dibujo }
}

/** Hasta dos tarjetas de cada canasta, sin la que se explica: «ahí van…». */
export function ejemplos(tarjetas, grupos, sin) {
  return Object.fromEntries(
    grupos.map((g) => [
      g,
      tarjetas
        .filter((t) => t.grupo === g && t.k !== sin)
        .slice(0, 2)
        .map((t) => t.texto),
    ]),
  )
}

/** Una mesa de unir: hasta 5 parejas, con la columna de la derecha mezclada. */
export function mesaUne(j, rnd = Math.random, sin = new Set()) {
  const pares = mezclar(
    lista(j.data.pares)
      .map((p) => p.split('=').map((x) => x.trim()))
      .filter(([a]) => !sin.has(a)),
    rnd,
  )
  // Sin dos con el mismo lado izquierdo o derecho: la pareja tiene que ser una sola.
  const vistosA = new Set()
  const vistosB = new Set()
  const elegidos = []
  for (const [a, b] of pares) {
    if (vistosA.has(a) || vistosB.has(b)) continue
    vistosA.add(a)
    vistosB.add(b)
    elegidos.push([a, b])
    if (elegidos.length === PAREJAS) break
  }
  const izq = elegidos.map(([a], k) => ({ k, crudo: a, ...tarjeta(a) }))
  const der = mezclar(
    elegidos.map(([, b], k) => ({ k, ...tarjeta(b) })),
    rnd,
  )
  return { tipo: 'une', izq, der }
}

/**
 * La ronda manipulando. Canastas/mapa: dos mesas si alcanzan las tarjetas.
 * Parejas: dos mesas si hay más de cinco parejas. Línea: sus secuencias.
 */
export function armarJuego(j, rnd = Math.random) {
  if (j.molde === 'canastas' || j.molde === 'mapa') {
    const mesas = [mesaClasifica(j, rnd)]
    const otra = mesaClasifica(j, rnd, new Set(mesas[0].tarjetas.map((t) => t.crudo)))
    if (otra.tarjetas.length >= 4 && otra.grupos.length >= 2) mesas.push(otra)
    return { pasos: mesas, total: mesas.reduce((s, m) => s + m.tarjetas.length, 0) }
  }
  if (j.molde === 'parejas') {
    const mesas = [mesaUne(j, rnd)]
    const otra = mesaUne(j, rnd, new Set(mesas[0].izq.map((t) => t.crudo)))
    if (otra.izq.length >= 3) mesas.push(otra)
    return { pasos: mesas, total: mesas.reduce((s, m) => s + m.izq.length, 0) }
  }
  if (j.molde === 'dibujo') {
    // Las partes son «pista=nombre», igual que una pareja.
    const como = { ...j, data: { pares: j.data.partes } }
    const mesas = [mesaUne(como, rnd)]
    const otra = mesaUne(como, rnd, new Set(mesas[0].izq.map((t) => t.crudo)))
    if (otra.izq.length >= 3) mesas.push(otra)
    return {
      pasos: mesas.map((m) => ({ ...m, titulo: j.data.titulo })),
      total: mesas.reduce((s, m) => s + m.izq.length, 0),
    }
  }
  if (j.molde === 'linea') {
    const r = armarCiencia(j, rnd)
    const pasos = r.pasos.filter((p) => p.tipo === 'orden')
    return { ...r, pasos }
  }
  return armarCiencia(j, rnd)
}
