import { useCallback } from 'react'
import { useNavigate } from 'react-router-dom'
import { useToast } from '../components/ui/Toast.jsx'
import { track } from '../lib/analytics.js'
import { claveDelBorrador, rutaDelBorrador } from '../lib/siguientePDC.js'

/**
 * Abre el siguiente PDC en el editor a partir de su borrador (`borradorSiguiente`).
 *
 * Lo usan «Mis PDC» y el Inicio: vive aquí para que los dos pregunten igual
 * antes de reemplazar un PDC sin terminar, que es trabajo del maestro.
 */
export function useAbrirSiguientePDC() {
  const navigate = useNavigate()
  const { confirmar } = useToast()

  return useCallback(
    async (borrador, { desde, nivel } = {}) => {
      if (!borrador) return
      // Cada editor tiene su borrador: el multigrado va al suyo (05-10-2026).
      const clave = claveDelBorrador(borrador)
      if (localStorage.getItem(clave)) {
        const ok = await confirmar({
          titulo: `Crear el PDC N° ${borrador.datos.num_pdc}`,
          mensaje: 'Tienes un PDC sin terminar en el editor y se va a reemplazar. ¿Seguimos?',
          textoConfirmar: 'Sí, crear',
        })
        if (!ok) return
      }
      localStorage.setItem(clave, JSON.stringify({ ...borrador, ts: Date.now() }))
      track('pdc_siguiente_abierto', { desde, nivel })
      navigate(rutaDelBorrador(borrador))
    },
    [navigate, confirmar],
  )
}
