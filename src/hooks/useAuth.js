import {
  createContext,
  createElement,
  useCallback,
  useContext,
  useEffect,
  useMemo,
  useState,
} from 'react'
import { supabase } from '../lib/supabase.js'
import { LEGAL } from '../constants/legal.js'

const AuthContext = createContext(null)

export function AuthProvider({ children }) {
  const [user, setUser] = useState(null)
  const [profile, setProfile] = useState(null)
  const [loading, setLoading] = useState(true)

  const fetchProfile = useCallback(async (userId) => {
    if (!userId) {
      setProfile(null)
      return null
    }
    const { data } = await supabase.from('users').select('*').eq('id', userId).single()
    setProfile(data ?? null)
    return data
  }, [])

  useEffect(() => {
    let activo = true

    supabase.auth.getSession().then(({ data: { session } }) => {
      if (!activo) return
      setUser(session?.user ?? null)
      if (session?.user) fetchProfile(session.user.id)
      setLoading(false)
    })

    const {
      data: { subscription },
    } = supabase.auth.onAuthStateChange((_event, session) => {
      if (!activo) return
      setUser(session?.user ?? null)
      if (session?.user) fetchProfile(session.user.id)
      else setProfile(null)
    })

    return () => {
      activo = false
      subscription.unsubscribe()
    }
  }, [fetchProfile])

  // Mantener el perfil fresco al volver el foco a la pestaña o al hacerse visible.
  // Así, un cambio hecho fuera de esta sesión (p. ej. una recarga de créditos que
  // hizo el admin) se refleja en cuanto el usuario vuelve a la app, sin recargar la
  // página. Es barato: relee una sola fila. El setState va en el callback del
  // evento, no en el cuerpo del efecto.
  useEffect(() => {
    const uid = user?.id
    if (!uid) return
    const refrescar = () => {
      if (document.visibilityState === 'visible') fetchProfile(uid)
    }
    window.addEventListener('focus', refrescar)
    document.addEventListener('visibilitychange', refrescar)
    return () => {
      window.removeEventListener('focus', refrescar)
      document.removeEventListener('visibilitychange', refrescar)
    }
  }, [user?.id, fetchProfile])

  const signIn = useCallback(async ({ email, password }) => {
    const { data, error } = await supabase.auth.signInWithPassword({ email, password })
    if (error) throw error
    return data
  }, [])

  const signUp = useCallback(
    async ({ email, password, nombre_completo, distrito, unidad_educativa, ref_codigo }) => {
      const { data, error } = await supabase.auth.signUp({
        email,
        password,
        // Guardamos evidencia del consentimiento (fecha + versión de los Términos)
        // en los metadatos del usuario: queda registrada al crear la cuenta.
        // ref_codigo: el trigger handle_new_user acredita al padrino (referidos).
        options: {
          data: {
            nombre_completo,
            acepto_terminos_at: new Date().toISOString(),
            terminos_version: LEGAL.version,
            ref_codigo: ref_codigo || '',
          },
        },
      })
      if (error) throw error

      // Completar campos opcionales del perfil (el trigger ya creó la fila)
      if (data.user && (distrito || unidad_educativa)) {
        await supabase
          .from('users')
          .update({ distrito: distrito || '', unidad_educativa: unidad_educativa || '' })
          .eq('id', data.user.id)
      }
      return data
    },
    [],
  )

  // Registro/ingreso con Google (OAuth). El proveedor debe estar habilitado en
  // Supabase Dashboard → Authentication → Providers → Google. Redirige y vuelve
  // a /dashboard; el trigger handle_new_user crea el perfil free automáticamente.
  const signInWithGoogle = useCallback(async () => {
    const { error } = await supabase.auth.signInWithOAuth({
      provider: 'google',
      options: { redirectTo: `${window.location.origin}/dashboard` },
    })
    if (error) throw error
  }, [])

  // Enviar correo de recuperación. El enlace vuelve a /restablecer del mismo origen.
  const resetPassword = useCallback(async (email) => {
    const { error } = await supabase.auth.resetPasswordForEmail(email, {
      redirectTo: `${window.location.origin}/restablecer`,
    })
    if (error) throw error
  }, [])

  // Fijar una nueva contraseña (requiere sesión activa: normal o de recuperación).
  const updatePassword = useCallback(async (password) => {
    const { error } = await supabase.auth.updateUser({ password })
    if (error) throw error
  }, [])

  const signOut = useCallback(async () => {
    await supabase.auth.signOut()
  }, [])

  // Elimina la cuenta del usuario y todos sus datos (RPC SECURITY DEFINER que
  // borra de auth.users; cascada a users/pdcs/comprobantes). Luego cierra sesión.
  const eliminarCuenta = useCallback(async () => {
    const { error } = await supabase.rpc('eliminar_mi_cuenta')
    if (error) throw error
    await supabase.auth.signOut()
  }, [])

  // Confirmación de correo por código OTP (la plantilla "Confirm signup" debe usar {{ .Token }})
  const verifySignupCode = useCallback(async (email, token) => {
    const { data, error } = await supabase.auth.verifyOtp({ email, token, type: 'signup' })
    if (error) throw error
    return data
  }, [])

  const resendSignupCode = useCallback(async (email) => {
    const { error } = await supabase.auth.resend({ type: 'signup', email })
    if (error) throw error
  }, [])

  const refreshProfile = useCallback(() => fetchProfile(user?.id), [fetchProfile, user])

  // Memoizado: sin esto se crea un objeto nuevo en cada render del provider y
  // TODOS los consumidores de useAuth() se vuelven a renderizar aunque la sesión
  // no haya cambiado. Las funciones ya son estables (useCallback), así que el
  // valor solo cambia cuando cambian user, profile o loading.
  const value = useMemo(
    () => ({
      user,
      profile,
      loading,
      signIn,
      signUp,
      signInWithGoogle,
      resetPassword,
      updatePassword,
      signOut,
      eliminarCuenta,
      refreshProfile,
      verifySignupCode,
      resendSignupCode,
    }),
    [
      user,
      profile,
      loading,
      signIn,
      signUp,
      signInWithGoogle,
      resetPassword,
      updatePassword,
      signOut,
      eliminarCuenta,
      refreshProfile,
      verifySignupCode,
      resendSignupCode,
    ],
  )
  return createElement(AuthContext.Provider, { value }, children)
}

export function useAuth() {
  const ctx = useContext(AuthContext)
  if (!ctx) throw new Error('useAuth debe usarse dentro de <AuthProvider>')
  return ctx
}
