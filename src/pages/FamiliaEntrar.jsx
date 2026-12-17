import { useState } from 'react'
import { Link, useNavigate } from 'react-router-dom'
import { useAuth } from '../hooks/useAuth.js'
import Input from '../components/ui/Input.jsx'
import Button from '../components/ui/Button.jsx'
import BotonGoogle from '../components/BotonGoogle.jsx'
import OtraEntrada from '../components/OtraEntrada.jsx'
import PantallaEntrada, {
  CodigoCasillas,
  OpcionGrande,
  Separador,
} from '../components/PantallaEntrada.jsx'
import { marcarCuentaFamilia } from '../lib/familiaQueries.js'
import { marcarEntradaFamilia } from '../lib/familiaEntrada.js'
import { avisoContrasenaFiltrada, vecesFiltrada } from '../lib/contrasenaFiltrada.js'
import { traducirError } from '../lib/traducirError.js'
import { codigoPendiente } from '../lib/codigoPendiente.js'
import { formatoCodigo } from '../lib/familia.js'
import { esChispa } from '../lib/sitio.js'
import { DIAS_PRUEBA } from '../lib/paseFamilia.js'
import { diaLocal } from '../lib/talleresOferta.js'

/**
 * Crear cuenta o ingresar al Espacio familia. Sólo el papá o la mamá tiene
 * cuenta: el niño no necesita correo ni celular. Mismo diseño que la entrada
 * de los maestros, pero sin los pasos del maestro (dónde enseña, créditos).
 */
export default function FamiliaEntrar() {
  const { signUp, signIn, verifySignupCode, resendSignupCode } = useAuth()
  const navigate = useNavigate()
  // 'elegir' → 'crear' | 'ingresar' → 'codigo' (confirmar el correo)
  const [fase, setFase] = useState('elegir')
  const [form, setForm] = useState({ nombre: '', email: '', password: '' })
  const [codigo, setCodigo] = useState('')
  const [error, setError] = useState('')
  const [aviso, setAviso] = useState('')
  const [cargando, setCargando] = useState(false)
  // Vino por el enlace del maestro: el código ya está guardado.
  const [codigo0] = useState(() => codigoPendiente())
  const avisoCodigo = codigo0 ? (
    <p className="mb-4 rounded-xl border-2 border-success/40 bg-success/10 px-3 py-2.5 text-sm leading-relaxed text-slate-700">
      🔑 Ya tenemos el código <strong className="tracking-wider">{formatoCodigo(codigo0)}</strong>{' '}
      de tu enlace. Crea tu cuenta y entras directo a tu hijo, sin escribirlo.
    </p>
  ) : null

  const onChange = (e) => setForm({ ...form, [e.target.name]: e.target.value })
  const listo = async () => {
    await marcarCuentaFamilia()
    navigate('/familia', { replace: true })
  }

  const crear = async (e) => {
    e.preventDefault()
    setError('')
    setCargando(true)
    try {
      const filtrada = avisoContrasenaFiltrada(await vecesFiltrada(form.password))
      if (filtrada) {
        setError(filtrada)
        return
      }
      marcarEntradaFamilia()
      const data = await signUp({
        email: form.email,
        password: form.password,
        nombre_completo: form.nombre,
      })
      if (data.session) await listo()
      else setFase('codigo')
    } catch (err) {
      setError(traducirError(err))
    } finally {
      setCargando(false)
    }
  }

  const verificar = async (e) => {
    e.preventDefault()
    setError('')
    setCargando(true)
    try {
      await verifySignupCode(form.email, codigo.trim())
      await listo()
    } catch (err) {
      setError(
        /invalid|expired/i.test(err.message)
          ? 'Código incorrecto o vencido. Revisa el correo o pide uno nuevo.'
          : traducirError(err),
      )
    } finally {
      setCargando(false)
    }
  }

  const ingresar = async (e) => {
    e.preventDefault()
    setError('')
    setCargando(true)
    try {
      await signIn({ email: form.email, password: form.password })
      navigate('/familia', { replace: true })
    } catch (err) {
      setError(traducirError(err))
    } finally {
      setCargando(false)
    }
  }

  const reenviar = async () => {
    setError('')
    setAviso('')
    try {
      await resendSignupCode(form.email)
      setAviso('Te mandamos un código nuevo. Revisa también Spam.')
    } catch (err) {
      setError(traducirError(err))
    }
  }

  const volver = (
    <button
      type="button"
      onClick={() => {
        setFase('elegir')
        setError('')
      }}
      className="mt-4 w-full text-center text-sm font-semibold text-primary hover:underline"
    >
      ← Volver
    </button>
  )

  if (fase === 'codigo') {
    return (
      <PantallaEntrada
        familia
        titulo="Revisa tu correo 📬"
        subtitulo={
          <>
            Te mandamos 6 números a <strong>{form.email}</strong>.
          </>
        }
      >
        <form onSubmit={verificar} className="space-y-4">
          <CodigoCasillas valor={codigo} onChange={setCodigo} />
          {error && <p className="text-sm text-danger">{error}</p>}
          {aviso && <p className="text-sm text-success">{aviso}</p>}
          <Button type="submit" size="lg" className="w-full" loading={cargando}>
            Confirmar
          </Button>
        </form>
        <button
          type="button"
          onClick={reenviar}
          className="mt-4 text-sm font-semibold text-primary hover:underline"
        >
          Reenviar código
        </button>
      </PantallaEntrada>
    )
  }

  if (fase === 'crear') {
    return (
      <PantallaEntrada
        familia
        titulo="Tu cuenta de familia"
        subtitulo="Solo para el papá, la mamá o quien acompaña al niño en casa."
      >
        {avisoCodigo}
        <form onSubmit={crear} className="space-y-4">
          <Input
            label="Tu nombre"
            name="nombre"
            required
            autoComplete="name"
            placeholder="Ej.: Teresa Choque"
            value={form.nombre}
            onChange={onChange}
          />
          <Input
            label="Tu correo"
            name="email"
            type="email"
            required
            autoComplete="email"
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
          <Button type="submit" size="lg" className="w-full" loading={cargando}>
            Crear cuenta
          </Button>
        </form>
        {volver}
        <Legales />
      </PantallaEntrada>
    )
  }

  if (fase === 'ingresar') {
    return (
      <PantallaEntrada familia titulo="Entra a tu cuenta de familia">
        <form onSubmit={ingresar} className="space-y-4">
          <Input
            label="Correo"
            name="email"
            type="email"
            required
            autoComplete="email"
            value={form.email}
            onChange={onChange}
          />
          <Input
            label="Contraseña"
            name="password"
            type="password"
            required
            autoComplete="current-password"
            value={form.password}
            onChange={onChange}
          />
          {error && <p className="text-sm text-danger">{error}</p>}
          <Button type="submit" size="lg" className="w-full" loading={cargando}>
            Ingresar
          </Button>
        </form>
        <p className="mt-3 text-center text-sm">
          <Link to="/login" className="text-slate-500 hover:underline">
            ¿Olvidaste tu contraseña?
          </Link>
        </p>
        {volver}
      </PantallaEntrada>
    )
  }

  return (
    <PantallaEntrada
      familia
      titulo={esChispa() ? 'Aprender jugando ✨' : 'Espacio familia'}
      subtitulo="Actividades de 10 a 15 minutos para acompañar en casa los aprendizajes fundamentales de tu hijo, basadas en la Estrategia Nacional de Fortalecimiento de Logro de Aprendizajes 2026 del Ministerio de Educación."
    >
      {avisoCodigo}
      {esChispa() && <GanchosChispa />}
      <p className="mb-3 text-sm font-bold text-slate-700">Crea tu cuenta</p>
      <div className="space-y-3">
        <BotonGoogle
          grande
          texto="Con mi cuenta de Google"
          detalle="La del celular · sin contraseña"
          etiqueta="Más fácil"
          destino="/familia"
          antes={marcarEntradaFamilia}
          onError={setError}
        />
        <OpcionGrande
          icono="✉️"
          titulo="Con mi correo"
          detalle="Te mandamos un código para confirmar"
          onClick={() => setFase('crear')}
        />
      </div>
      {error && <p className="mt-3 text-sm text-danger">{error}</p>}
      <Separador texto="¿ya tienes cuenta?" />
      <Button variant="secondary" className="w-full" onClick={() => setFase('ingresar')}>
        Ingresar
      </Button>
      <p className="mt-4 rounded-xl bg-slate-100 px-3 py-2.5 text-xs leading-relaxed text-slate-600">
        Solo tú tienes cuenta. Tu hijo no necesita cuenta, correo ni celular. Después agregas a tu
        hijo con su curso y su colegio. Si su maestro te dio un código, también lo puedes poner,
        pero no hace falta.
      </p>
      <Legales />
      <OtraEntrada hacia="maestro" />
    </PantallaEntrada>
  )
}

// Lo que hace que una familia nueva se anime: que es gratis para probar y que
// hay un taller en vivo pronto. El del taller se apaga solo pasado el sábado.
const ULTIMO_DIA_AVISO_TALLER = '2026-12-19'

function GanchosChispa() {
  const tallerPronto = diaLocal() <= ULTIMO_DIA_AVISO_TALLER
  return (
    <div className="mb-4 space-y-2">
      <p className="rounded-xl bg-amber-100 px-3 py-2 text-sm font-bold text-amber-900">
        🎁 {DIAS_PRUEBA} días gratis con todos los juegos, sin pagar nada
      </p>
      {tallerPronto && (
        <p className="rounded-xl bg-emerald-100 px-3 py-2 text-xs leading-snug text-emerald-900">
          <b>Taller en vivo y gratis:</b> «Aprende a usar la plataforma», sábado 19 a las 15:00
          (hora de Bolivia). Crea tu cuenta e inscríbete en Talleres.
        </p>
      )}
    </div>
  )
}

function Legales() {
  return (
    <p className="mt-4 text-center text-xs leading-relaxed text-slate-500">
      Al crear tu cuenta aceptas los{' '}
      <Link to="/terminos" target="_blank" className="font-semibold text-primary hover:underline">
        Términos
      </Link>{' '}
      y la{' '}
      <Link to="/privacidad" target="_blank" className="font-semibold text-primary hover:underline">
        Política de Privacidad
      </Link>
      .
    </p>
  )
}
