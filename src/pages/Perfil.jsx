import { useEffect, useState } from 'react'
import { useAuth } from '../hooks/useAuth.js'
import { supabase } from '../lib/supabase.js'
import Card from '../components/ui/Card.jsx'
import Input from '../components/ui/Input.jsx'
import Button from '../components/ui/Button.jsx'
import Badge from '../components/ui/Badge.jsx'

const PLANES = {
  free: {
    nombre: 'Free',
    precio: 'Bs. 0/mes',
    variant: 'gray',
    beneficios: ['3 PDCs por mes', 'Historial de 30 días', 'Catálogo SEP de referencia'],
  },
  pro: {
    nombre: 'Pro',
    precio: 'Bs. 39/mes',
    variant: 'amber',
    beneficios: [
      'PDCs ilimitados',
      'Clonar PDCs y plantillas',
      'Edición rápida con dictado por voz',
      'Vista previa antes de descargar',
      'Compartir por WhatsApp con un click',
      'Historial completo y todos los niveles',
    ],
  },
  institucional: {
    nombre: 'Institucional',
    precio: 'Bs. 199/mes',
    variant: 'blue',
    beneficios: [
      'Hasta 10 docentes de la unidad educativa',
      'Panel del director con todos los PDCs',
      'Aprobación y comentarios',
      'Estadísticas de entrega',
    ],
  },
}

export default function Perfil() {
  const { user, profile, signOut, refreshProfile } = useAuth()
  const [form, setForm] = useState({ nombre_completo: '', distrito: '', unidad_educativa: '' })
  const [guardando, setGuardando] = useState(false)
  const [mensaje, setMensaje] = useState('')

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

  const plan = PLANES[profile?.plan] ?? PLANES.free

  return (
    <div className="space-y-5 max-w-lg">
      <h1 className="text-xl font-semibold text-slate-900">Mi perfil</h1>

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
        <div className="flex items-center justify-between mb-3">
          <h2 className="text-sm font-semibold text-slate-700">Plan actual</h2>
          <Badge variant={plan.variant}>{plan.nombre}</Badge>
        </div>
        <p className="text-lg font-semibold text-slate-900 mb-3">{plan.precio}</p>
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

      {profile?.plan === 'free' && (
        <Card className="p-5 border-2 border-accent">
          <div className="flex items-center gap-2 mb-2">
            <Badge variant="amber">Pro</Badge>
            <h2 className="font-semibold text-slate-900">Actualizar a Pro — Bs. 39/mes</h2>
          </div>
          <p className="text-sm text-slate-600 mb-3">
            PDCs ilimitados, clonar plantillas, dictado por voz, vista previa y compartir por
            WhatsApp.
          </p>
          <div className="rounded-xl bg-surface p-4 text-sm text-slate-700 space-y-1">
            <p className="font-medium text-slate-900 mb-1">Cómo activar tu plan:</p>
            <p>1. Transfiere Bs. 39 a:</p>
            <p className="pl-4">
              Banco: <strong>Banco Unión</strong> · Cuenta: <strong>10000012345678</strong>
              <br />
              Titular: <strong>EduMaestro Bolivia</strong>
            </p>
            <p>
              2. Envía tu comprobante a{' '}
              <a
                href="mailto:pagos@edumaestro.bo"
                className="text-primary font-medium hover:underline"
              >
                pagos@edumaestro.bo
              </a>
            </p>
            <p>3. Activamos tu plan Pro en menos de 24 horas.</p>
          </div>
        </Card>
      )}

      <Button variant="danger" className="w-full" onClick={signOut}>
        Cerrar sesión
      </Button>
    </div>
  )
}
