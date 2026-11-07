import { useEffect, useState } from 'react'
import { Link, useNavigate, useSearchParams } from 'react-router-dom'
import { useAuth } from '../hooks/useAuth.js'
import { track } from '../lib/analytics.js'
import Input from '../components/ui/Input.jsx'
import Button from '../components/ui/Button.jsx'
import BotonGoogle from '../components/BotonGoogle.jsx'
import OtraEntrada from '../components/OtraEntrada.jsx'
import PantallaEntrada, {
  ChipRegalo,
  CodigoCasillas,
  OpcionGrande,
  QueTrae,
} from '../components/PantallaEntrada.jsx'
import { avisoContrasenaFiltrada, vecesFiltrada } from '../lib/contrasenaFiltrada.js'
import { marcarBienvenida } from '../lib/registroPasos.js'
import { traducirError } from '../lib/traducirError.js'

export default function Register() {
  const { signUp, verifySignupCode, resendSignupCode } = useAuth()
  const navigate = useNavigate()
  const [searchParams] = useSearchParams()
  // Paso 1 del registro: 'elegir' (Google o correo) → 'correo' → 'codigo'.
  // Los pasos 2 y 3 (nombre, dónde enseña, «listo») piden sesión y viven en
  // /bienvenida.
  const [fase, setFase] = useState('elegir')

  // Programa de referidos: ?ref=CODIGO queda guardado para acreditar al
  // padrino aunque el docente navegue antes de completar el registro.
  useEffect(() => {
    const ref = (searchParams.get('ref') || '').trim()
    if (ref) localStorage.setItem('pdcfast_ref', ref.toUpperCase())
  }, [searchParams])
  // El nombre y la unidad educativa se piden en el paso 2: antes eran 5
  // campos de golpe y la mitad dejaba los opcionales vacíos.
  const [form, setForm] = useState({ email: '', password: '' })
  const [codigo, setCodigo] = useState('')
  const [error, setError] = useState('')
  const [aviso, setAviso] = useState('')
  const [loading, setLoading] = useState(false)
  // Reenviar no tenía estado: el maestro tocaba, no veía nada y volvía a
  // tocar hasta topar el límite de correos de Supabase.
  const [reenviando, setReenviando] = useState(false)

  const onChange = (e) => setForm({ ...form, [e.target.name]: e.target.value })

  const onSubmit = async (e) => {
    e.preventDefault()
    setError('')
    setAviso('')
    setLoading(true)
    try {
      // Antes de crear la cuenta: si la contraseña ya circula en filtraciones,
      // se pide otra. Si la comprobación no responde, se sigue (ver el módulo).
      const aviso = avisoContrasenaFiltrada(await vecesFiltrada(form.password))
      if (aviso) {
        setError(aviso)
        return
      }
      // La marca va ANTES: en cuanto hay sesión, la ruta pública saca al
      // maestro de /register y lo manda a /bienvenida con ella.
      marcarBienvenida()
      const data = await signUp({ ...form, ref_codigo: localStorage.getItem('pdcfast_ref') || '' })
      if (data.session) {
        // Confirmación de correo desactivada en Supabase: entrar directo
        track('registro')
        localStorage.removeItem('pdcfast_ref')
        navigate('/bienvenida', { replace: true })
      } else {
        setFase('codigo')
      }
    } catch (err) {
      setError(traducirError(err))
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
      track('registro')
      localStorage.removeItem('pdcfast_ref')
      navigate('/bienvenida', { replace: true })
    } catch (err) {
      setError(
        /invalid|expired/i.test(err.message)
          ? 'Código incorrecto o vencido. Revisa el correo o solicita uno nuevo.'
          : traducirError(err),
      )
    } finally {
      setLoading(false)
    }
  }

  const onReenviar = async () => {
    setError('')
    setAviso('')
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

  const terminos = (
    <p className="mt-4 text-center text-xs leading-relaxed text-slate-500">
      Al crear tu cuenta aceptas los{' '}
      <Link to="/terminos" target="_blank" className="font-semibold text-primary hover:underline">
        Términos y Condiciones
      </Link>{' '}
      y la{' '}
      <Link to="/privacidad" target="_blank" className="font-semibold text-primary hover:underline">
        Política de Privacidad
      </Link>
      .
    </p>
  )

  const yaTengo = (
    <p className="mt-5 text-center text-sm text-slate-600">
      ¿Ya tienes cuenta?{' '}
      <Link to="/login" className="font-semibold text-primary hover:underline">
        Ingresa
      </Link>
    </p>
  )

  if (fase === 'codigo') {
    return (
      <PantallaEntrada
        paso={1}
        titulo="Revisa tu correo 📬"
        subtitulo={
          <>
            Te mandamos 6 números a <strong>{form.email}</strong>.
          </>
        }
      >
        <form onSubmit={onVerificar} className="space-y-4">
          <CodigoCasillas valor={codigo} onChange={setCodigo} />
          {error && <p className="text-sm text-danger">{error}</p>}
          {aviso && <p className="text-sm text-success">{aviso}</p>}
          <Button type="submit" size="lg" className="w-full" loading={loading}>
            Confirmar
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
            onClick={() => {
              setFase('correo')
              setCodigo('')
              setError('')
              setAviso('')
            }}
            className="text-slate-500 hover:underline"
          >
            Cambiar correo
          </button>
        </div>
      </PantallaEntrada>
    )
  }

  if (fase === 'correo') {
    return (
      <PantallaEntrada
        paso={1}
        titulo="Con tu correo"
        subtitulo="Después te mandamos un código para confirmar que es tuyo."
        debajo={yaTengo}
      >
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
          <Input
            label="Crea una contraseña"
            name="password"
            type="password"
            required
            minLength={6}
            autoComplete="new-password"
            placeholder="Mínimo 6 letras o números"
            value={form.password}
            onChange={onChange}
          />
          {error && <p className="text-sm text-danger">{error}</p>}
          <Button type="submit" size="lg" className="w-full" loading={loading}>
            Seguir
          </Button>
        </form>
        <button
          type="button"
          onClick={() => {
            setFase('elegir')
            setError('')
          }}
          className="mt-4 w-full text-center text-sm font-semibold text-primary hover:underline"
        >
          ← Mejor con Google
        </button>
        {terminos}
      </PantallaEntrada>
    )
  }

  return (
    <PantallaEntrada
      paso={1}
      titulo="Crea tu cuenta"
      cabecera={<ChipRegalo />}
      debajo={
        <>
          {yaTengo}
          <QueTrae />
          <OtraEntrada hacia="familia" />
        </>
      }
    >
      <p className="mb-3 text-sm font-bold text-slate-700">¿Cómo quieres entrar?</p>
      <div className="space-y-3">
        <BotonGoogle
          grande
          texto="Con mi cuenta de Google"
          detalle="Un solo toque · sin contraseña"
          etiqueta="Recomendado"
          antes={marcarBienvenida}
          onError={setError}
        />
        <OpcionGrande
          icono="✉️"
          titulo="Con mi correo"
          detalle="Te mandamos un código para confirmar"
          onClick={() => {
            setFase('correo')
            setError('')
          }}
        />
      </div>
      {error && <p className="mt-3 text-sm text-danger">{error}</p>}
      {terminos}
    </PantallaEntrada>
  )
}
