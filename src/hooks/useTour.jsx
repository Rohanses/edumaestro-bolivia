import { useCallback, useEffect, useRef, useState } from 'react'
import { useLocation, useNavigate } from 'react-router-dom'
import { useAuth } from './useAuth.js'
import { TourContext } from './tourContext.js'
import { supabase } from '../lib/supabase.js'
import { track } from '../lib/analytics.js'
import { TOURS } from '../constants/tours.js'
import TourOverlay from '../components/TourOverlay.jsx'

// Marca local para no repetir la guía en la misma sesión aunque la escritura en
// la BD tarde, falle, o la columna aún no exista.
const claveVista = (nombre) => `edumaestro:guia-${nombre}-vista`

export function TourProvider({ children }) {
  const { user, profile, refreshProfile } = useAuth()
  const navigate = useNavigate()
  const [nombre, setNombre] = useState(null) // guía activa (p. ej. 'pdc') o null
  const [indice, setIndice] = useState(0)
  const autoIntentado = useRef(false)

  const pasos = nombre ? (TOURS[nombre] ?? []) : []

  const iniciar = useCallback((n) => {
    if (!TOURS[n]?.length) return
    setNombre(n)
    setIndice(0)
    track('guia_iniciada', { guia: n })
  }, [])

  // Cierra la guía y la marca como vista (tanto al completarla como al saltarla:
  // en ambos casos no debe volver a interrumpir). Persiste en el perfil best-effort.
  const cerrar = useCallback(
    (completada) => {
      if (!nombre) return
      localStorage.setItem(claveVista(nombre), '1')
      track(completada ? 'guia_completada' : 'guia_saltada', { guia: nombre })
      if (user?.id) {
        const columna = `guia_${nombre}_completada`
        supabase
          .from('users')
          .update({ [columna]: true })
          .eq('id', user.id)
          .then(
            () => refreshProfile?.(),
            () => {},
          )
      }
      setNombre(null)
      setIndice(0)
    },
    [nombre, user, refreshProfile],
  )

  const siguiente = useCallback(() => {
    const total = nombre ? (TOURS[nombre]?.length ?? 0) : 0
    if (indice + 1 >= total) {
      cerrar(true)
      return
    }
    setIndice((i) => i + 1)
  }, [nombre, indice, cerrar])

  // Retroceder un paso. Red de seguridad para no dejar callejones sin salida si
  // el docente avanzó sin hacer la acción requerida (p. ej. sin elegir el área).
  const anterior = useCallback(() => setIndice((i) => Math.max(0, i - 1)), [])

  // Autoinicio: primera visita de un usuario con la bandera en falso. Sólo una
  // vez por carga de la app. La migración marca a los usuarios existentes como
  // completada=true, así que aquí sólo entran cuentas realmente nuevas.
  // Arranca en el Inicio, que es donde está el botón que señala. Antes saltaba
  // desde cualquier pantalla y llevaba al Inicio a la fuerza: con el registro
  // en pasos (13-10-2026) eso sacaba al maestro nuevo de /bienvenida a mitad
  // del paso 2. Ahora espera a que llegue al Inicio por su cuenta.
  const { pathname } = useLocation()
  useEffect(() => {
    if (autoIntentado.current || !profile || pathname !== '/dashboard') return
    autoIntentado.current = true
    const yaVista = localStorage.getItem(claveVista('pdc')) === '1'
    if (profile.guia_pdc_completada === true || yaVista) return
    // Deja montar el dashboard antes de arrancar el spotlight.
    const t = setTimeout(() => {
      navigate('/dashboard')
      iniciar('pdc')
    }, 700)
    return () => clearTimeout(t)
  }, [profile, pathname, navigate, iniciar])

  const value = { activo: !!nombre, nombre, iniciar, cerrar }

  return (
    <TourContext.Provider value={value}>
      {children}
      {nombre && pasos[indice] && (
        <TourOverlay
          paso={pasos[indice]}
          indice={indice}
          total={pasos.length}
          targetSig={pasos[indice + 1]?.target ?? null}
          onSiguiente={siguiente}
          onAnterior={anterior}
          onSaltar={() => cerrar(false)}
        />
      )}
    </TourContext.Provider>
  )
}
