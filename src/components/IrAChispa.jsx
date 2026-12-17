import { useEffect } from 'react'
import { useLocation } from 'react-router-dom'
import { useAuth } from '../hooks/useAuth.js'
import { supabase } from '../lib/supabase.js'
import { URL_MAESTROS, armarTraspaso, datosDelCelular, enlaceChispa } from '../lib/sitio.js'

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
      <img src="/marca-chispa/logo.webp" alt="CHISPAS" className="w-60 max-w-full" />
      <p className="text-sm text-white/80">Te llevamos a CHISPAS, el espacio de los niños…</p>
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

/**
 * En CHISPAS, una cuenta de maestro no entra al espacio de las familias
 * (dueño, 17-12-2026: «sepáralo bien para los usuarios»: el maestro nunca ve
 * CHISPAS y la familia nunca ve las pantallas del maestro). Se le muestra a
 * dónde ir, sin sacarlo de golpe por si se equivocó de cuenta.
 */
export function CuentaDeMaestro() {
  const { signOut } = useAuth()
  return (
    <div className="flex min-h-screen flex-col items-center justify-center gap-4 bg-[#0b0720] px-6 text-center text-white">
      <img src="/marca-chispa/logo.webp" alt="CHISPAS" className="w-56 max-w-full" />
      <h1 className="max-w-sm text-xl font-black">Esta es la entrada de las familias</h1>
      <p className="max-w-sm text-sm text-white/80">
        Tu cuenta es de maestra o maestro. Tus PDC y tu Cuaderno están en pdcfaster.com.
      </p>
      <a
        href={`${URL_MAESTROS}/dashboard`}
        className="w-full max-w-xs rounded-2xl bg-white px-4 py-3 text-base font-bold text-[#0b0720]"
      >
        Ir a pdcfaster.com
      </a>
      <button
        type="button"
        onClick={() => signOut?.()}
        className="w-full max-w-xs rounded-2xl border border-white/40 px-4 py-3 text-sm font-bold text-white"
      >
        Salir y entrar con la cuenta de la familia
      </button>
    </div>
  )
}
