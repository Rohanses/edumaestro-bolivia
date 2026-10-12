import { useEffect, useState } from 'react'
import { Link, useNavigate, useSearchParams } from 'react-router-dom'
import { useAuth } from '../hooks/useAuth.js'
import { track } from '../lib/analytics.js'
import Logo from '../components/Logo.jsx'
import Card from '../components/ui/Card.jsx'
import Input from '../components/ui/Input.jsx'
import Button from '../components/ui/Button.jsx'
import BotonGoogle from '../components/BotonGoogle.jsx'
import LegalFooter from '../components/LegalFooter.jsx'
import { avisoContrasenaFiltrada, vecesFiltrada } from '../lib/contrasenaFiltrada.js'
import { CREDITOS_BIENVENIDA } from '../lib/planes.js'
import { traducirError } from '../lib/traducirError.js'

export default function Register() {
  const { signUp, verifySignupCode, resendSignupCode } = useAuth()
  const navigate = useNavigate()
  const [searchParams] = useSearchParams()
  const [fase, setFase] = useState('datos') // 'datos' | 'codigo'

  // Programa de referidos: ?ref=CODIGO queda guardado para acreditar al
  // padrino aunque el docente navegue antes de completar el registro.
  useEffect(() => {
    const ref = (searchParams.get('ref') || '').trim()
    if (ref) localStorage.setItem('pdcfast_ref', ref.toUpperCase())
  }, [searchParams])
  const [form, setForm] = useState({
    nombre_completo: '',
    email: '',
    password: '',
    distrito: '',
    unidad_educativa: '',
  })
  const [codigo, setCodigo] = useState('')
  const [error, setError] = useState('')
  const [aviso, setAviso] = useState('')
  const [loading, setLoading] = useState(false)
  // Reenviar no tenía estado: el maestro tocaba, no veía nada y volvía a
  // tocar hasta topar el límite de correos de Supabase.
  const [reenviando, setReenviando] = useState(false)
  const [acepto, setAcepto] = useState(false)

  const onChange = (e) => setForm({ ...form, [e.target.name]: e.target.value })

  const onSubmit = async (e) => {
    e.preventDefault()
    if (!acepto) {
      setError('Debes aceptar los Términos y la Política de Privacidad para crear tu cuenta.')
      return
    }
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
      const data = await signUp({ ...form, ref_codigo: localStorage.getItem('pdcfast_ref') || '' })
      if (data.session) {
        // Confirmación de correo desactivada en Supabase: entrar directo
        track('registro')
        localStorage.removeItem('pdcfast_ref')
        navigate('/dashboard', { replace: true })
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
      navigate('/dashboard', { replace: true })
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

  return (
    <div className="min-h-screen flex items-center justify-center p-4">
      <div className="w-full max-w-sm py-8">
        <div className="flex justify-center mb-6">
          <Logo size={48} conNombre />
        </div>

        {fase === 'datos' ? (
          <>
            <Card className="p-6">
              <h1 className="text-xl font-semibold text-slate-900 mb-1">Crea tu cuenta</h1>
              <p className="text-sm text-slate-500 mb-5">
                Regístrate y recibe <strong>{CREDITOS_BIENVENIDA} créditos gratis</strong>: alcanzan
                para un PDC completo de cualquier nivel.
              </p>
              <form onSubmit={onSubmit} className="space-y-4">
                <Input
                  label="Nombre completo *"
                  name="nombre_completo"
                  required
                  placeholder="Ej: María Quispe Mamani"
                  value={form.nombre_completo}
                  onChange={onChange}
                />
                <Input
                  label="Correo electrónico *"
                  name="email"
                  type="email"
                  required
                  autoComplete="email"
                  placeholder="docente@ejemplo.com"
                  value={form.email}
                  onChange={onChange}
                />
                <Input
                  label="Contraseña *"
                  name="password"
                  type="password"
                  required
                  minLength={6}
                  autoComplete="new-password"
                  helper="Mínimo 6 caracteres"
                  value={form.password}
                  onChange={onChange}
                />
                <Input
                  label="Distrito educativo (opcional)"
                  name="distrito"
                  placeholder="Ej: La Paz - 1"
                  value={form.distrito}
                  onChange={onChange}
                />
                <Input
                  label="Unidad educativa (opcional)"
                  name="unidad_educativa"
                  placeholder="Ej: U.E. Simón Bolívar"
                  value={form.unidad_educativa}
                  onChange={onChange}
                />
                <label className="flex items-start gap-2 text-sm text-slate-600">
                  <input
                    type="checkbox"
                    checked={acepto}
                    onChange={(e) => setAcepto(e.target.checked)}
                    className="mt-0.5 h-4 w-4 shrink-0 rounded border-border text-primary focus:ring-primary/40"
                  />
                  <span>
                    He leído y acepto los{' '}
                    <Link
                      to="/terminos"
                      target="_blank"
                      className="font-medium text-primary hover:underline"
                    >
                      Términos y Condiciones
                    </Link>{' '}
                    y la{' '}
                    <Link
                      to="/privacidad"
                      target="_blank"
                      className="font-medium text-primary hover:underline"
                    >
                      Política de Privacidad
                    </Link>
                    .
                  </span>
                </label>
                {error && <p className="text-sm text-danger">{error}</p>}
                <Button
                  type="submit"
                  size="lg"
                  className="w-full"
                  loading={loading}
                  disabled={!acepto}
                >
                  Crear cuenta
                </Button>
              </form>

              <div className="my-4 flex items-center gap-3">
                <span className="h-px flex-1 bg-border" />
                <span className="text-xs text-slate-400">o</span>
                <span className="h-px flex-1 bg-border" />
              </div>
              <BotonGoogle texto="Registrarme con Google" onError={setError} disabled={!acepto} />
              {!acepto && (
                <p className="mt-2 text-center text-xs text-slate-400">
                  Acepta los Términos y la Política de Privacidad para continuar.
                </p>
              )}
            </Card>
            <p className="mt-4 text-center text-sm text-slate-600">
              ¿Ya tienes cuenta?{' '}
              <Link to="/login" className="font-medium text-primary hover:underline">
                Ingresa
              </Link>
            </p>
            <LegalFooter className="mt-6" />
          </>
        ) : (
          <Card className="p-6">
            <h1 className="text-xl font-semibold text-slate-900 mb-1">Confirma tu correo</h1>
            <p className="text-sm text-slate-500 mb-5">
              Enviamos un código de 6 dígitos a <strong>{form.email}</strong>. Escríbelo aquí para
              activar tu cuenta.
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
                className="text-center"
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
                  setFase('datos')
                  setError('')
                  setAviso('')
                }}
                className="text-slate-500 hover:underline"
              >
                Cambiar correo
              </button>
            </div>
          </Card>
        )}
      </div>
    </div>
  )
}
