import { useState } from 'react'
import { Link, useNavigate } from 'react-router-dom'
import { useAuth } from '../hooks/useAuth.js'
import Logo from '../components/Logo.jsx'
import Card from '../components/ui/Card.jsx'
import Input from '../components/ui/Input.jsx'
import Button from '../components/ui/Button.jsx'
import BotonGoogle from '../components/BotonGoogle.jsx'
import LegalFooter from '../components/LegalFooter.jsx'
import { traducirError } from '../lib/traducirError.js'

export default function Login() {
  const { signIn, verifySignupCode, resendSignupCode, resetPassword } = useAuth()
  const navigate = useNavigate()
  const [fase, setFase] = useState('login') // 'login' | 'codigo' | 'recuperar'
  const [form, setForm] = useState({ email: '', password: '' })
  const [codigo, setCodigo] = useState('')
  const [error, setError] = useState('')
  const [aviso, setAviso] = useState('')
  const [loading, setLoading] = useState(false)
  // Reenviar no tenía estado: el maestro tocaba, no veía nada y volvía a
  // tocar hasta topar el límite de correos de Supabase.
  const [reenviando, setReenviando] = useState(false)

  const onRecuperar = async (e) => {
    e.preventDefault()
    setError('')
    setAviso('')
    if (!form.email) {
      setError('Escribe tu correo para enviarte el enlace.')
      return
    }
    setLoading(true)
    try {
      await resetPassword(form.email)
      setAviso('Te enviamos un enlace para restablecer tu contraseña. Revisa tu correo (y spam).')
    } catch (err) {
      setError(
        /rate limit/i.test(err.message)
          ? 'Límite de correos alcanzado. Espera unos minutos.'
          : traducirError(err),
      )
    } finally {
      setLoading(false)
    }
  }

  const onChange = (e) => setForm({ ...form, [e.target.name]: e.target.value })

  const onSubmit = async (e) => {
    e.preventDefault()
    setError('')
    setLoading(true)
    try {
      await signIn(form)
      navigate('/dashboard', { replace: true })
    } catch (err) {
      if (/email not confirmed/i.test(err.message)) {
        // Cuenta creada pero sin confirmar: enviar código y pedirlo
        try {
          await resendSignupCode(form.email)
          setAviso('Tu cuenta aún no está confirmada. Te enviamos un código a tu correo.')
          setFase('codigo')
        } catch (e2) {
          if (/rate limit/i.test(e2.message)) {
            // Aún puede tener un código vigente del correo anterior
            setAviso(
              'Tu cuenta aún no está confirmada. Usa el código que ya te enviamos (o espera unos minutos para reenviar).',
            )
            setFase('codigo')
          } else {
            setError(traducirError(e2))
          }
        }
      } else {
        setError(
          traducirError(err),
        )
      }
    } finally {
      setLoading(false)
    }
  }

  const onVerificar = async (e) => {
    e.preventDefault()
    setError('')
    setLoading(true)
    try {
      await verifySignupCode(form.email, codigo.trim())
      navigate('/dashboard', { replace: true })
    } catch (err) {
      setError(
        /invalid|expired/i.test(err.message)
          ? 'Código incorrecto o vencido. Solicita uno nuevo.'
          : traducirError(err),
      )
    } finally {
      setLoading(false)
    }
  }

  const onReenviar = async () => {
    setError('')
    setReenviando(true)
    try {
      await resendSignupCode(form.email)
      setAviso('Te enviamos un nuevo código. Revisa tu bandeja (y la carpeta de spam).')
    } catch (err) {
      setError(
        /rate limit/i.test(err.message)
          ? 'Límite de correos alcanzado. Espera unos minutos e inténtalo de nuevo.'
          : traducirError(err),
      )
    } finally {
      setReenviando(false)
    }
  }

  return (
    <div className="min-h-screen flex items-center justify-center p-4">
      <div className="w-full max-w-sm">
        <div className="flex justify-center mb-6">
          <Logo size={48} conNombre />
        </div>

        {fase === 'login' ? (
          <>
            <Card className="p-6">
              <h1 className="text-xl font-semibold text-slate-900 mb-1">Bienvenido/a</h1>
              <p className="text-sm text-slate-500 mb-5">
                Ingresa para generar tus Planes de Desarrollo Curricular.
              </p>
              <form onSubmit={onSubmit} className="space-y-4">
                <Input
                  label="Correo electrónico"
                  name="email"
                  type="email"
                  required
                  autoComplete="email"
                  placeholder="docente@ejemplo.com"
                  value={form.email}
                  onChange={onChange}
                />
                <Input
                  label="Contraseña"
                  name="password"
                  type="password"
                  required
                  autoComplete="current-password"
                  placeholder="••••••••"
                  value={form.password}
                  onChange={onChange}
                />
                {error && <p className="text-sm text-danger">{error}</p>}
                <Button type="submit" size="lg" className="w-full" loading={loading}>
                  Ingresar
                </Button>
              </form>

              <div className="my-4 flex items-center gap-3">
                <span className="h-px flex-1 bg-border" />
                <span className="text-xs text-slate-400">o</span>
                <span className="h-px flex-1 bg-border" />
              </div>
              <BotonGoogle texto="Ingresar con Google" onError={setError} />

              <button
                type="button"
                onClick={() => {
                  setFase('recuperar')
                  setError('')
                  setAviso('')
                }}
                className="mt-4 w-full text-center text-sm font-medium text-primary hover:underline"
              >
                ¿Olvidaste tu contraseña?
              </button>
            </Card>
            <p className="mt-4 text-center text-sm text-slate-600">
              ¿No tienes cuenta?{' '}
              <Link to="/register" className="font-medium text-primary hover:underline">
                Regístrate
              </Link>
            </p>
          </>
        ) : fase === 'recuperar' ? (
          <Card className="p-6">
            <h1 className="text-xl font-semibold text-slate-900 mb-1">Recuperar contraseña</h1>
            <p className="text-sm text-slate-500 mb-5">
              Escribe tu correo y te enviaremos un enlace para crear una nueva contraseña.
            </p>
            <form onSubmit={onRecuperar} className="space-y-4">
              <Input
                label="Correo electrónico"
                name="email"
                type="email"
                required
                autoComplete="email"
                placeholder="docente@ejemplo.com"
                value={form.email}
                onChange={onChange}
              />
              {error && <p className="text-sm text-danger">{error}</p>}
              {aviso && <p className="text-sm text-success">{aviso}</p>}
              <Button type="submit" size="lg" className="w-full" loading={loading}>
                Enviar enlace
              </Button>
            </form>
            <button
              type="button"
              onClick={() => {
                setFase('login')
                setError('')
                setAviso('')
              }}
              className="mt-4 w-full text-center text-sm text-slate-500 hover:underline"
            >
              Volver al ingreso
            </button>
          </Card>
        ) : (
          <Card className="p-6">
            <h1 className="text-xl font-semibold text-slate-900 mb-1">Confirma tu correo</h1>
            <p className="text-sm text-slate-500 mb-5">
              Enviamos un código de 6 dígitos a <strong>{form.email}</strong>.
            </p>
            <form onSubmit={onVerificar} className="space-y-4">
              <Input
                label="Código de verificación"
                name="codigo"
                inputMode="numeric"
                autoComplete="one-time-code"
                maxLength={6}
                required
                placeholder="123456"
                value={codigo}
                onChange={(e) => setCodigo(e.target.value.replace(/\D/g, ''))}
              />
              {error && <p className="text-sm text-danger">{error}</p>}
              {aviso && <p className="text-sm text-success">{aviso}</p>}
              <Button type="submit" size="lg" className="w-full" loading={loading}>
                Confirmar y entrar
              </Button>
            </form>
            <div className="mt-4 flex items-center justify-between text-sm">
              <button
                onClick={onReenviar}
                disabled={reenviando}
                className="font-medium text-primary hover:underline disabled:cursor-wait disabled:opacity-60"
              >
                {reenviando ? 'Enviando…' : 'Reenviar código'}
              </button>
              <button
                onClick={() => {
                  setFase('login')
                  setError('')
                  setAviso('')
                }}
                className="text-slate-500 hover:underline"
              >
                Volver
              </button>
            </div>
          </Card>
        )}

        <LegalFooter className="mt-6" />
      </div>
    </div>
  )
}
