/**
 * El modo chiquito (1.° y 2.° de Primaria) en todas las pantallas del niño, no
 * sólo en la de la pregunta. Dueño, 25-11-2026: «parece que solo una pantalla
 * lo hiciste y no así las otras». El niño de 1.° todavía no lee solo: cada
 * pantalla que le habla a él se dice en voz alta al aparecer, con letra y
 * botones grandes. El camino con burbujas NO se toca (dueño).
 *
 * El contexto lo pone JuegosFamilia según el curso del hijo; la voz respeta el
 * mismo botón de sonido del juego («familia-sonido» en el celular).
 */
import { createContext, useContext, useEffect } from 'react'

export const ChicoCtx = createContext(false)

export const useChico = () => useContext(ChicoCtx)

export function sonidoPrendido() {
  try {
    return localStorage.getItem('familia-sonido') !== 'no'
  } catch {
    return true
  }
}

export function decir(texto) {
  try {
    if (!('speechSynthesis' in window) || !texto) return
    window.speechSynthesis.cancel()
    const u = new SpeechSynthesisUtterance(String(texto).replace(/<[^>]+>/g, ' '))
    u.lang = 'es-ES'
    u.rate = 0.9
    window.speechSynthesis.speak(u)
  } catch {
    // Sin voz en este celular: el texto sigue en pantalla.
  }
}

/**
 * Kusi dice el texto una vez al aparecer la pantalla (y otra vez si cambia la
 * clave). Sólo en modo chiquito y con el sonido prendido.
 */
export function useKusiDice(texto, clave = texto) {
  const chico = useChico()
  useEffect(() => {
    if (!chico || !texto || !sonidoPrendido()) return
    const t = setTimeout(() => decir(texto), 400)
    return () => clearTimeout(t)
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [chico, clave])
}

/** Botón 🔊 para volver a oír, grande, para el que todavía no lee. */
export function BotonOir({ texto, children = 'Escuchar otra vez' }) {
  const chico = useChico()
  if (!chico || !texto) return null
  return (
    <button type="button" className="oir oir-chico" onClick={() => decir(texto)}>
      🔊 {children}
    </button>
  )
}
