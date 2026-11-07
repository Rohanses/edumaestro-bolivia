import { useCallback, useEffect, useRef, useState } from 'react'

/**
 * El «atrás» del Espacio familia (dueño, 07-11-2026: «cuando voy hacia atrás
 * me bota al área de maestro»).
 *
 * El Espacio familia vive en una sola dirección (/familia) y cambia de pantalla
 * con estado de React. El atrás del celular o del navegador no sabía de esas
 * pantallas: salía de /familia y volvía a lo anterior, que para un maestro es
 * su Inicio. Aquí cada pantalla deja su paso en el historial del navegador, así
 * el atrás vuelve a la pantalla anterior DENTRO del Espacio familia.
 *
 * Hay dos niveles: 0 es la página (Inicio, Avance, el hijo…) y 1 lo de dentro
 * del hijo (materias, camino, juego…). El historial sólo guarda un número; lo
 * que muestra cada paso queda en memoria (lleva funciones, no se puede guardar
 * en `history.state`). Si la página se recarga, los pasos viejos no se
 * reconocen y se muestra el comienzo, que es lo seguro.
 *
 * Un «← Volver» de la app que lleva a una pantalla que ya está atrás en el
 * historial retrocede hasta ella en vez de sumar un paso: así el atrás del
 * celular nunca vuelve a meter al niño en el juego del que acaba de salir.
 */

const MARCA = 'familiaNav'
let sesion = ''
let entradas = []
let actual = 0
// Páginas del Espacio familia montadas. Sin ninguna (un juego suelto, en las
// pruebas) lo de dentro funciona como un useState común.
let raices = 0
const oyentes = new Set()

const leerEstado = () => {
  try {
    return window.history.state
  } catch {
    return null
  }
}

const escribir = (metodo, i) => {
  try {
    window.history[metodo]({ ...(leerEstado() ?? {}), [MARCA]: { s: sesion, i } }, '')
  } catch {
    /* sin historial: la app sigue con sus botones */
  }
}

const iguales = (a, b) => a.length === b.length && a.every((x, i) => x === b[i])

if (typeof window !== 'undefined') {
  window.addEventListener('popstate', () => {
    const m = leerEstado()?.[MARCA]
    const propia = m && m.s === sesion && entradas[m.i]
    actual = propia ? m.i : 0
    const e = propia ? entradas[m.i] : null
    oyentes.forEach((f) => f(e))
  })
}

/**
 * Empieza un historial nuevo para esta visita al Espacio familia. Se hace al
 * dibujar la página (antes que lo de dentro lea el paso actual); el paso del
 * navegador se marca después, en el efecto.
 */
function iniciar(valor0, clave0) {
  sesion = `${Date.now()}-${Math.random().toString(36).slice(2, 8)}`
  entradas = [{ valores: [valor0], claves: [clave0] }]
  actual = 0
}

const claveSimple = (v) =>
  v && typeof v === 'object'
    ? `${v.tipo ?? v.vista ?? ''}|${v.area ?? ''}|${v.id ?? v.hijo ?? ''}`
    : String(v)

/**
 * Como useState, pero cada cambio de pantalla deja un paso en el historial.
 * - nivel: 0 la página del Espacio familia (empieza el historial), 1 lo de dentro.
 * - clave(v): qué hace a dos pantallas «la misma» (sin contar datos sueltos).
 * - reemplazar(antes, nuevo): true cuando el cambio no merece su propio paso
 *   (de un juego a su resultado, por ejemplo).
 * El setter acepta { reemplazar: true } para lo que no es una pantalla nueva.
 */
export function usePantallaFamilia(nivel, inicial, { clave = claveSimple, reemplazar } = {}) {
  const opciones = useRef({ clave, reemplazar })
  useEffect(() => {
    opciones.current = { clave, reemplazar }
  })
  const [arranque] = useState(() => {
    const ini = typeof inicial === 'function' ? inicial() : inicial
    if (nivel === 0) iniciar(ini, clave(ini))
    return ini
  })
  const [valor, setValor] = useState(arranque)
  const valorRef = useRef(valor)

  useEffect(() => {
    if (nivel === 0) {
      raices += 1
      escribir('replaceState', actual)
    } else if (raices > 0) {
      // La primera pantalla de dentro queda anotada en el paso actual.
      const e = entradas[actual]
      if (e && e.valores.length === nivel) {
        e.valores[nivel] = valorRef.current
        e.claves[nivel] = opciones.current.clave(valorRef.current)
      }
    }
    const alVolver = (e) => {
      if (nivel > 0 && raices === 0) return
      const v = e && e.valores[nivel] !== undefined ? e.valores[nivel] : arranque
      valorRef.current = v
      setValor(v)
    }
    oyentes.add(alVolver)
    return () => {
      oyentes.delete(alVolver)
      if (nivel === 0) raices -= 1
    }
  }, [nivel, arranque])

  const ir = useCallback(
    (siguiente, { reemplazar: forzar = false } = {}) => {
      const { clave: k, reemplazar: soloCambia } = opciones.current
      const antes = valorRef.current
      const nuevo = typeof siguiente === 'function' ? siguiente(antes) : siguiente
      const cur = entradas[actual] ?? { valores: [], claves: [] }
      const objetivo = [...cur.claves.slice(0, nivel), k(nuevo)]
      while (objetivo.length < nivel + 1) objetivo.unshift(undefined)
      valorRef.current = nuevo
      setValor(nuevo)
      if (nivel > 0 && raices === 0) return

      const mismo = k(nuevo) === k(antes)
      if (forzar || mismo || soloCambia?.(antes, nuevo)) {
        entradas[actual] = {
          valores: [...cur.valores.slice(0, nivel), nuevo],
          claves: objetivo,
        }
        return
      }
      // ¿La pantalla a la que va ya está atrás? Se retrocede hasta ella.
      for (let j = actual - 1; j >= 0; j--) {
        const e = entradas[j]
        if (e && iguales(e.claves.slice(0, nivel + 1), objetivo)) {
          e.valores[nivel] = nuevo
          const pasos = j - actual
          actual = j
          try {
            window.history.go(pasos)
          } catch {
            /* sin historial */
          }
          return
        }
      }
      entradas.length = actual + 1
      entradas.push({ valores: [...cur.valores.slice(0, nivel), nuevo], claves: objetivo })
      actual += 1
      escribir('pushState', actual)
    },
    [nivel],
  )

  return [valor, ir]
}

// Lo que pasa dentro de una ronda: de un juego a su resultado, al reto o a la
// actividad que sigue. Todo eso es un solo paso; el atrás vuelve al camino.
const DE_UN_JUEGO = new Set(['juego', 'tiendita', 'resultado', 'reto', 'ubicado', 'actividad'])
export const pasoDeJuego = (antes, nuevo) =>
  DE_UN_JUEGO.has(antes?.tipo) && DE_UN_JUEGO.has(nuevo?.tipo)
