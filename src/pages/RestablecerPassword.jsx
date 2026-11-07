import { useEffect, useState } from 'react'
import { Link, useNavigate } from 'react-router-dom'
import { supabase } from '../lib/supabase.js'
import { useAuth } from '../hooks/useAuth.js'
import Logo from '../components/Logo.jsx'
import Card from '../components/ui/Card.jsx'
import Input from '../components/ui/Input.jsx'
import Button from '../components/ui/Button.jsx'
import { avisoContrasenaFiltrada, vecesFiltrada } from '../lib/contrasenaFiltrada.js'
import { traducirError } from '../lib/traducirError.js'

// Página de destino del enlace de recuperación. Supabase establece una sesión
// de recuperación al cargar (detectSessionInUrl); con ella, updateUser permite
// fijar la nueva contraseña. Es una ruta independiente (no la intercepta
// RutaPublica) para no rebotar al dashboard antes de cambiar la clave.
export default function RestablecerPassword() {
  const { updatePassword } = useAuth()
  const navigate = useNavigate()
  const [listo, setListo] = useState(false) // ¿hay sesión de recuperación?
  const [comprobando, setComprobando] = useState(true)
  const [password, setPassword] = useState('')
  const [password2, setPassword2] = useState('')
  const [error, setError] = useState('')
  const [loading, setLoading] = useState(false)
  const [ok, setOk] = useState(false)

  useEffect(() => {
    // El enlace trae el token en el hash; supabase-js lo procesa de forma async.
    const { data: sub } = supabase.auth.onAuthStateChange((_e, session) => {
      if (session) {
        setListo(true)
        setComprobando(false)
      }
    })
    supabase.auth.getSession().then(({ data: { session } }) => {
      if (session) setListo(true)
      setComprobando(false)
    })
    return () => sub.subscription.unsubscribe()
  }, [])

  const onSubmit = async (e) => {
    e.preventDefault()
    setError('')
    if (password.length < 6) {
      setError('La contraseña debe tener al menos 6 caracteres.')
      return
    }
    if (password !== password2) {
      setError('Las contraseñas no coinciden.')
      return
    }
    setLoading(true)
    try {
      const aviso = avisoContrasenaFiltrada(await vecesFiltrada(password))
      if (aviso) {
        setError(aviso)
        return
      }
      await updatePassword(password)
      setOk(true)
      setTimeout(() => navigate('/dashboard', { replace: true }), 1500)
    } catch (err) {
      setError(traducirError(err))
    } finally {
      setLoading(false)
    }
  }

  return (
    <main className="min-h-screen flex items-center justify-center p-4">
      <div className="w-full max-w-sm">
        <div className="flex justify-center mb-6">
          <Logo size={48} conNombre />
        </div>
        <Card className="p-6">
          <h1 className="text-xl font-semibold text-slate-900 mb-1">Nueva contraseña</h1>

          {comprobando ? (
            <p className="text-sm text-slate-500">Validando el enlace…</p>
          ) : !listo ? (
            // Sin un botón aquí la página era un callejón: decía «vuelve al
            // ingreso» y el maestro tenía que adivinar la dirección.
            <div className="space-y-4">
              <p className="text-sm text-danger">
                El enlace no es válido o ya venció. Vuelve al ingreso y solicita uno nuevo desde
                “¿Olvidaste tu contraseña?”.
              </p>
              <Link
                to="/login"
                className="btn-grad inline-flex w-full items-center justify-center rounded-2xl px-5 py-3 text-sm font-semibold text-white"
              >
                Volver al ingreso
              </Link>
            </div>
          ) : ok ? (
            <p className="text-sm text-success">Contraseña actualizada. Entrando…</p>
          ) : (
            <form onSubmit={onSubmit} className="space-y-4">
              <p className="text-sm text-slate-500">Escribe tu nueva contraseña dos veces.</p>
              <Input
                label="Nueva contraseña"
                name="password"
                type="password"
                required
                minLength={6}
                autoComplete="new-password"
                helper="Mínimo 6 caracteres"
                value={password}
                onChange={(e) => setPassword(e.target.value)}
              />
              <Input
                label="Repite la contraseña"
                name="password2"
                type="password"
                required
                minLength={6}
                autoComplete="new-password"
                value={password2}
                onChange={(e) => setPassword2(e.target.value)}
              />
              {error && <p className="text-sm text-danger">{error}</p>}
              <Button type="submit" size="lg" className="w-full" loading={loading}>
                Guardar contraseña
              </Button>
            </form>
          )}
        </Card>
      </div>
    </main>
  )
}
