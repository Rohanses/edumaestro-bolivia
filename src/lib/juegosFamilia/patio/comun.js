/** Lo que comparten los juegos del patio (components/familia/patio/). */
export const rnd = (a, b) => a + Math.floor(Math.random() * (b - a + 1))
export const elegir = (xs) => xs[Math.floor(Math.random() * xs.length)]
export function mezclar(xs) {
  const a = [...xs]
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1))
    ;[a[i], a[j]] = [a[j], a[i]]
  }
  return a
}
export const RETOS = 6
export const veces = (n, f) => Array.from({ length: n }, (_, k) => f(k))

/**
 * Cuatro respuestas numéricas: la correcta y tres cercanas, nunca negativas ni
 * repetidas. `trampas` son los errores típicos (p. ej. leer la regla desde el 1).
 */
export function opcionesNum(correcta, { trampas = [], paso = 1, min = 0 } = {}) {
  const set = new Set([correcta])
  for (const t of trampas) if (t >= min && set.size < 4) set.add(t)
  let d = 1
  while (set.size < 4) {
    for (const c of [correcta + d * paso, correcta - d * paso])
      if (c >= min && set.size < 4) set.add(c)
    d++
  }
  return mezclar([...set])
}
