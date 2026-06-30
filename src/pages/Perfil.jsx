import { useEffect, useState } from 'react'
import { useAuth } from '../hooks/useAuth.js'
import { supabase } from '../lib/supabase.js'
import Card from '../components/ui/Card.jsx'
import Input from '../components/ui/Input.jsx'
import Button from '../components/ui/Button.jsx'
import Badge from '../components/ui/Badge.jsx'
import HazteProCard from '../components/HazteProCard.jsx'
import LegalFooter from '../components/LegalFooter.jsx'
import { useToast } from '../components/ui/Toast.jsx'
import { planEfectivo, formatoFecha } from '../lib/planes.js'

const PLANES = {
  free: {
    nombre: 'Gratis',
    precio: 'Bs. 0',
    variant: 'gray',
    beneficios: [
      '3 PDCs al mes',
      'Catálogo SEP por nivel, área, grado y trimestre',
      'Selección de temas y armado automático del plan',
      'Objetivo holístico guiado y adaptaciones curriculares',
      'Vista previa y descarga en Word',
      'Clonar PDCs, generar evaluación y compartir por WhatsApp',
    ],
  },
  pro: {
    nombre: 'Pro',
    precio: 'Bs. 25/mes',
    variant: 'amber',
    beneficios: [
      'PDC ilimitados cada mes (sin el tope de 3)',
      'Todas las funciones del plan gratuito, sin límite',
      'Apoyas el desarrollo y la mejora de la plataforma',
    ],
  },
  institucional: {
    nombre: 'Institucional',
    precio: 'Bs. 199/mes',
    variant: 'blue',
    beneficios: [
      'Hasta 10 docentes de la unidad educativa',
      'Panel del director con todos los PDCs',
      'Aprobación, comentarios y estadísticas de entrega',
    ],
  },
}

// Planes aún no disponibles: se muestran como hoja de ruta ("Próximamente").
const PLANES_FUTUROS = ['institucional']

export default function Perfil() {
  const { user, profile, signOut, eliminarCuenta, refreshProfile, updatePassword } = useAuth()
  const { toast, confirmar } = useToast()
  const [form, setForm] = useState({ nombre_completo: '', distrito: '', unidad_educativa: '' })
  const [guardando, setGuardando] = useState(false)
  const [mensaje, setMensaje] = useState('')
  const [pass, setPass] = useState({ nueva: '', repetir: '' })
  const [passMsg, setPassMsg] = useState('')
  const [cambiandoPass, setCambiandoPass] = useState(false)
  const [eliminando, setEliminando] = useState(false)

  const onEliminarCuenta = async () => {
    const ok = await confirmar({
      titulo: 'Eliminar cuenta',
      mensaje:
        'Se borrarán de forma permanente tu cuenta y todos tus PDC. Esta acción no se puede deshacer. ¿Deseas continuar?',
      textoConfirmar: 'Eliminar definitivamente',
    })
    if (!ok) return
    setEliminando(true)
    try {
      await eliminarCuenta() // borra datos y cierra sesión → redirige a /login
    } catch (err) {
      toast(`No se pudo eliminar la cuenta: ${err.message}`, 'error')
      setEliminando(false)
    }
  }

  const onCambiarPass = async (e) => {
    e.preventDefault()
    setPassMsg('')
    if (pass.nueva.length < 6) {
      setPassMsg('Error: mínimo 6 caracteres.')
      return
    }
    if (pass.nueva !== pass.repetir) {
      setPassMsg('Error: las contraseñas no coinciden.')
      return
    }
    setCambiandoPass(true)
    try {
      await updatePassword(pass.nueva)
      setPassMsg('Contraseña actualizada correctamente.')
      setPass({ nueva: '', repetir: '' })
    } catch (err) {
      setPassMsg(`Error: ${err.message}`)
    } finally {
      setCambiandoPass(false)
    }
  }

  useEffect(() => {
    if (profile) {
      setForm({
        nombre_completo: profile.nombre_completo || '',
        distrito: profile.distrito || '',
        unidad_educativa: profile.unidad_educativa || '',
      })
    }
  }, [profile])

  const onChange = (e) => setForm({ ...form, [e.target.name]: e.target.value })

  const onSubmit = async (e) => {
    e.preventDefault()
    setGuardando(true)
    setMensaje('')
    const { error } = await supabase.from('users').update(form).eq('id', user.id)
    setMensaje(error ? `Error: ${error.message}` : 'Datos guardados correctamente.')
    if (!error) await refreshProfile()
    setGuardando(false)
  }

  const planKey = planEfectivo(profile)
  const plan = PLANES[planKey] ?? PLANES.free
  const vencido = profile?.plan && profile.plan !== 'free' && planKey === 'free'

  return (
    <div className="space-y-5 max-w-lg">
      <h1 className="text-xl font-semibold text-slate-900">Mi perfil</h1>

      <p className="-mb-1 px-1 text-xs font-semibold uppercase tracking-wide text-slate-400">
        Cuenta
      </p>

      <Card className="p-5">
        <h2 className="text-sm font-semibold text-slate-700 mb-4">Datos personales</h2>
        <form onSubmit={onSubmit} className="space-y-4">
          <Input
            label="Nombre completo"
            name="nombre_completo"
            required
            value={form.nombre_completo}
            onChange={onChange}
          />
          <Input label="Distrito" name="distrito" value={form.distrito} onChange={onChange} />
          <Input
            label="Unidad educativa"
            name="unidad_educativa"
            value={form.unidad_educativa}
            onChange={onChange}
          />
          {mensaje && (
            <p
              className={`text-sm ${mensaje.startsWith('Error') ? 'text-danger' : 'text-success'}`}
            >
              {mensaje}
            </p>
          )}
          <Button type="submit" loading={guardando}>
            Guardar cambios
          </Button>
        </form>
      </Card>

      <Card className="p-5">
        <h2 className="text-sm font-semibold text-slate-700 mb-4">Cambiar contraseña</h2>
        <form onSubmit={onCambiarPass} className="space-y-4">
          <Input
            label="Nueva contraseña"
            name="nueva"
            type="password"
            minLength={6}
            autoComplete="new-password"
            value={pass.nueva}
            onChange={(e) => setPass({ ...pass, nueva: e.target.value })}
          />
          <Input
            label="Repetir contraseña"
            name="repetir"
            type="password"
            minLength={6}
            autoComplete="new-password"
            value={pass.repetir}
            onChange={(e) => setPass({ ...pass, repetir: e.target.value })}
          />
          {passMsg && (
            <p className={`text-sm ${passMsg.startsWith('Error') ? 'text-danger' : 'text-success'}`}>
              {passMsg}
            </p>
          )}
          <Button type="submit" loading={cambiandoPass}>
            Actualizar contraseña
          </Button>
        </form>
      </Card>

      <p className="-mb-1 px-1 pt-2 text-xs font-semibold uppercase tracking-wide text-slate-400">
        Plan y pagos
      </p>

      <Card className="p-5">
        <div className="flex items-center justify-between mb-3">
          <h2 className="text-sm font-semibold text-slate-700">Plan actual</h2>
          <Badge variant={plan.variant}>{plan.nombre}</Badge>
        </div>
        <p className="text-lg font-semibold text-slate-900 mb-1">{plan.precio}</p>
        {planKey === 'pro' && profile?.plan_vence ? (
          <p className="mb-3 text-xs text-success">
            Activo hasta el {formatoFecha(profile.plan_vence)}.
          </p>
        ) : vencido ? (
          <p className="mb-3 text-xs text-danger">
            Tu plan Pro venció. Renuévalo abajo para seguir sin límites.
          </p>
        ) : (
          <p className="mb-3 text-xs text-slate-500">
            El plan gratuito permite 3 PDCs al mes.
          </p>
        )}
        <ul className="space-y-1.5 text-sm text-slate-600">
          {plan.beneficios.map((b) => (
            <li key={b} className="flex items-center gap-2">
              <svg
                className="h-4 w-4 text-success shrink-0"
                fill="none"
                viewBox="0 0 24 24"
                stroke="currentColor"
                strokeWidth={2.5}
              >
                <path strokeLinecap="round" strokeLinejoin="round" d="m4.5 12.75 6 6 9-13.5" />
              </svg>
              {b}
            </li>
          ))}
        </ul>
      </Card>

      {/* Flujo de pago: ver QR, subir comprobante y consultar estado */}
      <HazteProCard />

      {/* Hoja de ruta: planes que llegarán más adelante (aún no se cobran) */}
      <Card className="p-5">
        <div className="mb-1 flex items-center gap-2">
          <h2 className="text-sm font-semibold text-slate-700">Próximamente</h2>
          <Badge variant="gray">En desarrollo</Badge>
        </div>
        <p className="mb-3 text-xs text-slate-500">
          Planes con funciones extra. Te avisaremos antes de que estén disponibles.
        </p>
        <div className="space-y-3">
          {PLANES_FUTUROS.map((key) => {
            const p = PLANES[key]
            return (
              <div key={key} className="rounded-xl border border-border bg-surface p-3">
                <div className="flex items-center justify-between">
                  <span className="text-sm font-semibold text-slate-800">{p.nombre}</span>
                  <Badge variant={p.variant}>{p.precio}</Badge>
                </div>
                <p className="mt-1 text-xs text-slate-500">{p.beneficios.join(' · ')}</p>
              </div>
            )
          })}
        </div>
      </Card>

      <p className="-mb-1 px-1 pt-2 text-xs font-semibold uppercase tracking-wide text-slate-400">
        Sesión y cuenta
      </p>

      <Button variant="danger" className="w-full" onClick={signOut}>
        Cerrar sesión
      </Button>

      {/* Zona de peligro: eliminación de cuenta y datos (derecho de supresión). */}
      <Card className="p-5 border-danger/30">
        <h2 className="text-sm font-semibold text-danger mb-1">Eliminar cuenta</h2>
        <p className="mb-3 text-xs text-slate-500">
          Borra tu cuenta y todos tus PDC de forma permanente. Esta acción no se puede deshacer.
        </p>
        <Button
          variant="secondary"
          className="w-full text-danger"
          onClick={onEliminarCuenta}
          loading={eliminando}
        >
          Eliminar mi cuenta y mis datos
        </Button>
      </Card>

      <LegalFooter className="pt-2" />
    </div>
  )
}
