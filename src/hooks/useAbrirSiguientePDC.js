import { useCallback } from 'react'
import { useNavigate } from 'react-router-dom'
import { useToast } from '../components/ui/Toast.jsx'
import { track } from '../lib/analytics.js'

const CLAVE_BORRADOR = 'edumaestro:borrador-pdc'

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
      if (localStorage.getItem(CLAVE_BORRADOR)) {
        const ok = await confirmar({
          titulo: `Crear el PDC N° ${borrador.datos.num_pdc}`,
          mensaje: 'Tienes un PDC sin terminar en el editor y se va a reemplazar. ¿Seguimos?',
          textoConfirmar: 'Sí, crear',
        })
        if (!ok) return
      }
      localStorage.setItem(CLAVE_BORRADOR, JSON.stringify({ ...borrador, ts: Date.now() }))
      track('pdc_siguiente_abierto', { desde, nivel })
      navigate('/nuevo-pdc')
    },
    [navigate, confirmar],
  )
}
