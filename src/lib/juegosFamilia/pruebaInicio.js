/**
 * Prueba de inicio (dueño, 04-11-2026): paso 1 de la Estrategia Nacional,
 * «Identifica los aprendizajes logrados, los que están en proceso y los que
 * aún requieren apoyo». Antes todo niño empezaba en 🌱 Le cuesta, aunque ya
 * supiera, y el que sabía se aburría varios días en lo fácil.
 *
 * La primera vez que entra a un aprendizaje con juego: 2 ejercicios de cada
 * escalón (1 si es lectura, porque cada uno trae su texto), sin ayudas y con
 * un solo intento. Los ejercicios son los mismos generadores del juego: no hay
 * contenido nuevo.
 *
 * Ubicación: empieza en 🌱; si resolvió todos los de 🌱, pasa a 🌿; si además
 * resolvió todos los de 🌿, pasa a ⭐. Nunca a ✅: «Superado en casa» pide
 * lograrlo en dos días distintos, y una prueba es un solo día.
 *
 * No hace falta tocar la base: la prueba se anota en el `historial` que ya se
 * guarda, sin `solo` numérico para que no se mezcle con las rondas al
 * comparar (escalera.js rondasDeJuego).
 */
import { armarRonda } from './generadores.js'
import { ESCALON, cambiarNivel } from './escalera.js'

export const NIVELES_PRUEBA = ['N', 'P', 'L']

/** Sólo al estrenar el aprendizaje: sin nada jugado y en el primer escalón. */
export const necesitaPrueba = (pr) => !(pr?.historial ?? []).length && (pr?.nivel ?? 'N') === 'N'

/** Los ejercicios de la prueba, cada uno con el escalón del que sale. */
export function armarPrueba(id) {
  return NIVELES_PRUEBA.flatMap((nivel) => {
    const ronda = armarRonda(id, nivel)
    const cuantos = ronda[0]?.tipo === 'lectura' || ronda[0]?.tipo === 'oral' ? 1 : 2
    return ronda.slice(0, cuantos).map((e) => ({ ...e, nivelPrueba: nivel }))
  })
}

/** Cuántos de cada escalón resolvió: { N: [bien, total], P: […], L: […] }. */
export function cuentaPrueba(niveles, res) {
  const c = Object.fromEntries(NIVELES_PRUEBA.map((n) => [n, [0, 0]]))
  niveles.forEach((n, k) => {
    if (!c[n]) return
    c[n][1] += 1
    if (res[k] === 'solo') c[n][0] += 1
  })
  return c
}

/** Dónde empieza: sube un escalón por cada nivel resuelto completo, en orden. */
export function ubicar(niveles, res) {
  const c = cuentaPrueba(niveles, res)
  let nivel = 'N'
  if (c.N[1] && c.N[0] === c.N[1]) {
    nivel = 'P'
    if (c.P[1] && c.P[0] === c.P[1]) nivel = 'L'
  }
  return { nivel, cuenta: c }
}

/** Para la familia, con las palabras de la Estrategia (No logrado / En proceso / Logrado). */
export const QUE_SIGNIFICA = {
  N: {
    estrategia: 'No logrado',
    texto:
      'Le toca apoyo con objetos: el juego le muestra el material (caramelos, huevos, saltos) para que lo entienda paso a paso.',
  },
  P: {
    estrategia: 'En proceso',
    texto: 'Le toca consolidar: practicar con números hasta hacerlo solo, con la ayuda a mano.',
  },
  L: {
    estrategia: 'Logrado',
    texto:
      'Le toca profundizar: problemas más largos. Si lo logra en dos días distintos, queda «Superado en casa».',
  },
}

/** Anota la prueba y deja al niño en su escalón. */
export function cerrarPrueba(pr, niveles, res, hoy) {
  const { nivel, cuenta } = ubicar(niveles, res)
  const nuevo = cambiarNivel(pr, nivel)
  return {
    pr: {
      ...nuevo,
      historial: [
        ...(pr.historial ?? []),
        { fecha: hoy, nivel, inicio: true, tipo: 'inicio', prueba: cuenta },
      ],
    },
    nivel,
    cuenta,
    msg: `Empieza en ${ESCALON[nivel]}`,
  }
}
