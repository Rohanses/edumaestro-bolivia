import { useCallback, useEffect, useState } from 'react'

/**
 * Tema de la aplicación: claro, oscuro o el del sistema.
 *
 * La app se veía sólo según `prefers-color-scheme` y no había forma de cambiarlo
 * desde dentro: quien tenía el sistema en oscuro no podía volver al claro sin ir
 * a la configuración de Windows.
 *
 * Quién hace qué: el script de `index.html` estampa `data-tema` en <html> antes
 * del primer pintado (por eso no parpadea); este hook sólo se encarga de los
 * cambios posteriores y de recordar la elección.
 *
 * «sistema» no es lo mismo que fijar el valor actual del sistema: sigue los
 * cambios en vivo, así que el docente que tiene el modo nocturno programado ve
 * la app cambiar con él.
 */
export const TEMAS = ['claro', 'oscuro', 'sistema']
const CLAVE = 'tema'

const leerGuardado = () => {
  try {
    const v = localStorage.getItem(CLAVE)
    return TEMAS.includes(v) ? v : 'sistema'
  } catch {
    return 'sistema'
  }
}

const sistemaEsOscuro = () =>
  typeof window !== 'undefined' && window.matchMedia?.('(prefers-color-scheme: dark)').matches

/** Estampa en <html> el tema ya resuelto: el CSS sólo entiende claro/oscuro. */
function aplicar(elegido) {
  // CHISPA va siempre de noche (lib/marcaChispa.js): no se le cambia el tema.
  const chispa = document.documentElement.dataset.sitio === 'chispa'
  const oscuro = chispa || elegido === 'oscuro' || (elegido === 'sistema' && sistemaEsOscuro())
  document.documentElement.dataset.tema = oscuro ? 'oscuro' : 'claro'
}

export function useTema() {
  const [tema, setTema] = useState(leerGuardado)

  const cambiar = useCallback((nuevo) => {
    const valido = TEMAS.includes(nuevo) ? nuevo : 'sistema'
    setTema(valido)
    aplicar(valido)
    try {
      localStorage.setItem(CLAVE, valido)
    } catch {
      // Sin localStorage (modo privado) el tema vale para esta sesión y ya.
    }
  }, [])

  // Con «sistema» hay que seguir al sistema mientras la app está abierta.
  useEffect(() => {
    if (tema !== 'sistema') return
    const mq = window.matchMedia?.('(prefers-color-scheme: dark)')
    if (!mq) return
    const alCambiar = () => aplicar('sistema')
    mq.addEventListener('change', alCambiar)
    return () => mq.removeEventListener('change', alCambiar)
  }, [tema])

  return { tema, cambiar }
}
