import { useEffect } from 'react'
import { useLocation } from 'react-router-dom'
import { useAuth } from '../hooks/useAuth.js'
import { supabase } from '../lib/supabase.js'
import { armarTraspaso, datosDelCelular, enlaceChispa } from '../lib/sitio.js'

/**
 * En pdcfaster.com, el Espacio familia ya no se abre aquí: se pasa a CHISPA
 * (chispa.pdcfaster.com) con lo del celular. Sirve para los enlaces viejos
 * (invitaciones por WhatsApp, el QR de los packs, marcadores del celular).
 *
 * La SESIÓN sólo se lleva a las cuentas de familia, y aquí se suelta: una
 * misma sesión usada desde dos direcciones a la vez se pelea al renovarse
 * (Supabase cierra las dos al ver la renovación repetida). La familia no tiene
 * nada que hacer en pdcfaster.com, así que no pierde nada. El maestro que
 * también es papá entra a CHISPA con su mismo correo y contraseña una vez, y
 * se queda con las dos sesiones abiertas, cada una en su dirección.
 */
export default function IrAChispa() {
  const { user, identidad, loading } = useAuth()
  const { pathname, search } = useLocation()

  useEffect(() => {
    if (loading) return
    let cancelado = false
    ;(async () => {
      const esFamilia = Boolean(user) && identidad?.tipo_cuenta === 'familia'
      let sesion = null
      if (esFamilia) {
        try {
          ;({
            data: { session: sesion },
          } = await supabase.auth.getSession())
        } catch {
          sesion = null
        }
      }
      if (cancelado) return
      const traspaso = armarTraspaso({ sesion, datos: datosDelCelular() })
      if (sesion) {
        // Soltar la sesión SIN avisar al servidor: `signOut` la cerraría
        // también en CHISPA. Se borra la copia guardada y se deja de renovar.
        supabase.auth.stopAutoRefresh?.()
        try {
          localStorage.removeItem(supabase.auth.storageKey)
        } catch {
          /* nada que borrar */
        }
      }
      window.location.replace(enlaceChispa(pathname + search, traspaso))
    })()
    return () => {
      cancelado = true
    }
  }, [loading, user, identidad, pathname, search])

  return (
    <div className="flex min-h-screen flex-col items-center justify-center gap-4 bg-[#00000a] px-6 text-center text-white">
      <img src="/marca-chispa/logo.webp" alt="CHISPA" className="w-60 max-w-full" />
      <p className="text-sm text-white/80">Te llevamos a CHISPA, el espacio de los niños…</p>
    </div>
  )
}

/** En CHISPA, una pantalla del maestro se abre en pdcfaster.com. */
export function IrAMaestros({ url }) {
  useEffect(() => {
    window.location.replace(url)
  }, [url])
  return null
}
