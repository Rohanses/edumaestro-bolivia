import {
  createContext,
  createElement,
  useCallback,
  useContext,
  useEffect,
  useMemo,
  useState,
} from 'react'
import { authReady, supabase } from '../lib/supabase.js'
import { LEGAL } from '../constants/legal.js'
import { guardarPerfil, leerPerfil, olvidarTodo } from '../lib/respaldoLocal.js'
import { olvidarIdentidad, registrarCargadorIdentidad } from '../lib/identidadInstitucional.js'

// Los generadores de Word y PDF piden la identidad institucional (escudos,
// membrete) recién cuando arman un documento; quién la sabe leer se registra aquí.
registrarCargadorIdentidad(() =>
  import('../lib/identidadQueries.js').then((m) => m.cargarIdentidadParaDocumentos()),
)

const AuthContext = createContext(null)

export function AuthProvider({ children }) {
  const [user, setUser] = useState(null)
  const [profile, setProfile] = useState(null)
  // Quién es el maestro cuando no hay señal. VA APARTE de `profile` a
  // propósito: mezclarlos haría que el saldo, el plan y el tour de bienvenida
  // decidieran con un perfil al que le faltan campos. Esto sólo se pinta.
  const [perfilLocal, setPerfilLocal] = useState(null)
  const [loading, setLoading] = useState(true)

  const fetchProfile = useCallback(async (userId) => {
    if (!userId) {
      setProfile(null)
      setPerfilLocal(null)
      return null
    }
    let data = null
    try {
      ;({ data } = await supabase.from('users').select('*').eq('id', userId).single())
    } catch {
      data = null // sin red, supabase-js puede lanzar en vez de devolver error
    }
    setProfile(data ?? null)
    if (data) {
      // Se guarda la identidad para la próxima vez que abra sin señal. No se
      // espera: que el respaldo tarde no puede retrasar la pantalla.
      guardarPerfil(userId, data).catch(() => {})
      setPerfilLocal(null)
    } else {
      // No llegó el perfil (casi siempre, no hay señal). Recuperamos quién es
      // para que la cabecera no lo trate como un desconocido.
      leerPerfil(userId)
        .then(setPerfilLocal)
        .catch(() => {})
    }
    return data
  }, [])

  useEffect(() => {
    let activo = true

    // `authReady` espera la sesión que trae el enlace al llegar a CHISPA.
    authReady
      .then(() => supabase.auth.getSession())
      .then(({ data: { session } }) => {
        if (!activo) return
        setUser(session?.user ?? null)
        if (session?.user) fetchProfile(session.user.id)
        setLoading(false)
      })

    const {
      data: { subscription },
    } = supabase.auth.onAuthStateChange((_event, session) => {
      if (!activo) return
      // Otra cuenta, otro colegio: los escudos de la anterior no se reutilizan.
      if (_event === 'SIGNED_OUT' || _event === 'SIGNED_IN') olvidarIdentidad()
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
  // `destino`: a dónde vuelve (el Espacio familia vuelve a /familia).
  const signInWithGoogle = useCallback(async (destino = '/dashboard') => {
    const { error } = await supabase.auth.signInWithOAuth({
      provider: 'google',
      options: { redirectTo: `${window.location.origin}${destino}` },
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

  // Al cerrar sesión se borra el respaldo de esta cuenta. En la sala de
  // profesores o el cibercafé, lo que queda en el equipo después de irse tiene
  // que ser nada: es lo que hace que guardar en local sea aceptable.
  const signOut = useCallback(async () => {
    await olvidarTodo(user?.id)
    setPerfilLocal(null)
    await supabase.auth.signOut()
  }, [user?.id])

  // Elimina la cuenta del usuario y todos sus datos (RPC SECURITY DEFINER que
  // borra de auth.users; cascada a users/pdcs/comprobantes). Luego cierra sesión.
  const eliminarCuenta = useCallback(async () => {
    const { error } = await supabase.rpc('eliminar_mi_cuenta')
    if (error) throw error
    await olvidarTodo(user?.id)
    setPerfilLocal(null)
    await supabase.auth.signOut()
  }, [user?.id])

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
      perfilLocal,
      // Para PINTAR quién es: el del servidor si llegó, si no el guardado.
      // Nunca para decidir por saldo ni por plan.
      identidad: profile ?? perfilLocal,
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
      perfilLocal,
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
