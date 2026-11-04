import { useState } from 'react'
import { useNavigate } from 'react-router-dom'
import { useAuth } from '../hooks/useAuth.js'
import Input from '../components/ui/Input.jsx'
import Button from '../components/ui/Button.jsx'
import BotonGoogle from '../components/BotonGoogle.jsx'
import OtraEntrada from '../components/OtraEntrada.jsx'
import PantallaEntrada, {
  CodigoCasillas,
  PestanasEntrada,
  QueTrae,
  Separador,
} from '../components/PantallaEntrada.jsx'
import { hrefContactoAdmin } from '../constants/legal.js'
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
        setError(traducirError(err))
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

  const volverAlIngreso = () => {
    setFase('login')
    setError('')
    setAviso('')
  }

  const ayuda = (
    <p className="mt-5 text-center text-sm text-slate-500">
      ¿Problemas para entrar?{' '}
      <a
        href={hrefContactoAdmin('Hola, tengo problemas para entrar a PDCFast Bolivia.')}
        target="_blank"
        rel="noopener noreferrer"
        className="font-semibold text-primary hover:underline"
      >
        Escríbenos por WhatsApp
      </a>
    </p>
  )

  if (fase === 'recuperar') {
    return (
      <PantallaEntrada
        titulo="Recupera tu contraseña"
        subtitulo="Te mandamos un enlace a tu correo para crear una nueva."
        debajo={ayuda}
      >
        <form onSubmit={onRecuperar} className="space-y-4">
          <Input
            label="Correo"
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
          onClick={volverAlIngreso}
          className="mt-4 w-full text-center text-sm font-semibold text-primary hover:underline"
        >
          ← Volver a ingresar
        </button>
      </PantallaEntrada>
    )
  }

  if (fase === 'codigo') {
    return (
      <PantallaEntrada
        titulo="Revisa tu correo 📬"
        subtitulo={
          <>
            Te mandamos 6 números a <strong>{form.email}</strong> para confirmar tu cuenta.
          </>
        }
        debajo={ayuda}
      >
        <form onSubmit={onVerificar} className="space-y-4">
          <CodigoCasillas valor={codigo} onChange={setCodigo} />
          {error && <p className="text-sm text-danger">{error}</p>}
          {aviso && <p className="text-sm text-success">{aviso}</p>}
          <Button type="submit" size="lg" className="w-full" loading={loading}>
            Confirmar y entrar
          </Button>
        </form>
        <p className="mt-4 rounded-xl bg-slate-100 px-3 py-2.5 text-center text-xs text-slate-600">
          ¿No llega? Mira en <strong>Spam</strong> o <strong>Promociones</strong>.
        </p>
        <div className="mt-4 flex items-center justify-between text-sm">
          <button
            type="button"
            onClick={onReenviar}
            disabled={reenviando}
            className="font-semibold text-primary hover:underline disabled:cursor-wait disabled:opacity-60"
          >
            {reenviando ? 'Enviando…' : 'Reenviar código'}
          </button>
          <button
            type="button"
            onClick={volverAlIngreso}
            className="text-slate-500 hover:underline"
          >
            Volver
          </button>
        </div>
      </PantallaEntrada>
    )
  }

  return (
    <PantallaEntrada
      titulo="¡Hola, profe! 👋"
      subtitulo="Entra para seguir con tus PDC y tu cuaderno pedagógico."
      debajo={
        <>
          <QueTrae />
          {ayuda}
          <OtraEntrada hacia="familia" />
        </>
      }
    >
      <PestanasEntrada activa="ingresar" />
      <BotonGoogle texto="Continuar con Google" onError={setError} />
      <Separador />
      <form onSubmit={onSubmit} className="space-y-4">
        <Input
          label="Correo"
          name="email"
          type="email"
          required
          autoComplete="email"
          placeholder="docente@ejemplo.com"
          value={form.email}
          onChange={onChange}
        />
        <div>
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
          <div className="mt-1.5 text-right">
            <button
              type="button"
              onClick={() => {
                setFase('recuperar')
                setError('')
                setAviso('')
              }}
              className="text-[13px] font-semibold text-primary hover:underline"
            >
              ¿Olvidaste tu contraseña?
            </button>
          </div>
        </div>
        {error && <p className="text-sm text-danger">{error}</p>}
        <Button type="submit" size="lg" className="w-full" loading={loading}>
          Ingresar
        </Button>
      </form>
    </PantallaEntrada>
  )
}
