import { Suspense, lazy, useState } from 'react'
import { Link, useLocation } from 'react-router-dom'
import { useAuth } from '../hooks/useAuth.js'
import { useTour } from '../hooks/tourContext.js'
import { supabase } from '../lib/supabase.js'
import Card from '../components/ui/Card.jsx'
import Input from '../components/ui/Input.jsx'
import Button from '../components/ui/Button.jsx'
import FotoPerfil from '../components/FotoPerfil.jsx'
import ProgresoPerfil from '../components/ProgresoPerfil.jsx'
import MisDocumentos from '../components/MisDocumentos.jsx'
import OfrecerTaller from '../components/OfrecerTaller.jsx'
import { esCuentaFamilia } from '../lib/promoIlimitado.js'
import { useToast } from '../components/ui/Toast.jsx'
import { creditosDe, esIlimitado, formatoFecha } from '../lib/planes.js'
import { hrefContactoAdmin } from '../constants/legal.js'
import {
  avisoContrasenaFiltrada,
  traducirErrorContrasena,
  vecesFiltrada,
} from '../lib/contrasenaFiltrada.js'
import { traducirError } from '../lib/traducirError.js'
import { CabeceraAzul } from '../components/DisenoH.jsx'

// El editor del escudo (canvas, recortes) sólo se baja cuando se abre el Perfil.
const IdentidadInstitucional = lazy(() => import('../components/IdentidadInstitucional.jsx'))

export default function Perfil() {
  const { user, profile, signOut, eliminarCuenta, refreshProfile, updatePassword } = useAuth()
  const { iniciar } = useTour()
  const { toast, confirmar } = useToast()
  const [form, setForm] = useState({
    nombre_completo: '',
    telefono: '',
    distrito: '',
    unidad_educativa: '',
  })
  const [guardando, setGuardando] = useState(false)
  const [mensaje, setMensaje] = useState('')
  const [pass, setPass] = useState({ nueva: '', repetir: '' })
  const [passMsg, setPassMsg] = useState('')
  const [cambiandoPass, setCambiandoPass] = useState(false)
  const [eliminando, setEliminando] = useState(false)
  // «Agrega el escudo de tu colegio» (desde el PDC o el buscador) llega con #identidad.
  const { hash } = useLocation()
  const abrirIdentidad = hash === '#identidad'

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
      toast(`No se pudo eliminar la cuenta: ${traducirError(err)}`, 'error')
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
      const aviso = avisoContrasenaFiltrada(await vecesFiltrada(pass.nueva))
      if (aviso) {
        setPassMsg(`Error: ${aviso}`)
        return
      }
      await updatePassword(pass.nueva)
      setPassMsg('Contraseña actualizada correctamente.')
      setPass({ nueva: '', repetir: '' })
    } catch (err) {
      setPassMsg(`Error: ${traducirErrorContrasena(err)}`)
    } finally {
      setCambiandoPass(false)
    }
  }

  // El formulario se rellena cuando llega (o se refresca) el perfil. Patrón
  // oficial "ajustar estado cuando cambia una prop" durante el render, en vez
  // de un efecto: https://react.dev/learn/you-might-not-need-an-effect
  const [prevProfile, setPrevProfile] = useState(null)
  if (profile !== prevProfile) {
    setPrevProfile(profile)
    if (profile) {
      setForm({
        nombre_completo: profile.nombre_completo || '',
        telefono: profile.telefono || '',
        distrito: profile.distrito || '',
        unidad_educativa: profile.unidad_educativa || '',
      })
    }
  }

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

  const ilimitado = esIlimitado(profile)
  const creditos = creditosDe(profile)

  return (
    <div className="chat-buho -mx-4 -mt-6 min-h-[calc(100vh-3rem)] space-y-5 px-4 pb-8 pt-4 md:mx-0 md:mt-0 md:rounded-3xl md:px-6">
      <CabeceraAzul
        buho
        titulo="Mi perfil"
        subtitulo={[profile?.nombre_completo, profile?.unidad_educativa]
          .filter(Boolean)
          .join(' · ')}
      />

      {/* La foto flota sobre la cabecera, como los accesos del Inicio: es lo
          primero que el maestro reconoce como «su» cuenta. */}
      <Card className="relative p-5">
        <FotoPerfil />
      </Card>

      <ProgresoPerfil />

      <Suspense fallback={null}>
        {profile && <IdentidadInstitucional profile={profile} abrir={abrirIdentidad} />}
      </Suspense>

      {/* Dos columnas en la computadora: a la izquierda lo que se escribe (datos y
          contraseña), a la derecha lo que se consulta o se toca una vez. En el
          celular queda una sola columna en ese mismo orden. */}
      <div className="grid items-start gap-5 md:grid-cols-2">
        <div className="space-y-5">
          <Card className="p-5">
            <h2 className="mb-4 text-base font-bold text-slate-900">Tus datos</h2>
            <form onSubmit={onSubmit} className="space-y-4">
              {/* Correo de la cuenta: solo lectura (cambiarlo requiere un flujo de
              auth aparte). Sirve para que el usuario sepa con qué cuenta entró. */}
              <Input
                label="Correo (cuenta)"
                name="email"
                type="email"
                value={user?.email || profile?.email || ''}
                readOnly
                helper="Es la cuenta con la que iniciaste sesión. No se puede cambiar desde aquí."
              />
              <Input
                label="Nombre completo"
                name="nombre_completo"
                required
                value={form.nombre_completo}
                onChange={onChange}
              />
              {/* Opcional, y con el para qué al lado: pedir un teléfono sin decir
              para qué sirve es la forma más rápida de que nadie lo ponga. */}
              <Input
                label="Celular (opcional)"
                name="telefono"
                type="tel"
                inputMode="tel"
                value={form.telefono}
                onChange={onChange}
                helper="Para avisarte cuando se acredite tu recarga y poder ayudarte por WhatsApp."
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
            <h2 className="mb-4 text-base font-bold text-slate-900">Cambiar contraseña</h2>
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
                <p
                  className={`text-sm ${passMsg.startsWith('Error') ? 'text-danger' : 'text-success'}`}
                >
                  {passMsg}
                </p>
              )}
              <Button type="submit" loading={cambiandoPass}>
                Actualizar contraseña
              </Button>
            </form>
          </Card>
        </div>

        <div className="space-y-5">
          <Card className="p-5">
            <h2 className="text-base font-bold text-slate-900">Tus créditos</h2>
            <p className="font-display mt-1 text-3xl font-black text-slate-900">
              <span aria-hidden="true">⚡ </span>
              {ilimitado ? '∞' : creditos}
            </p>
            <p className="mb-4 text-sm text-slate-500">
              {ilimitado
                ? `Acceso ilimitado${profile?.plan_vence ? ` hasta el ${formatoFecha(profile.plan_vence)}` : ''}. Después siguen tus ⚡ ${creditos}.`
                : creditos > 0
                  ? 'No vencen. Cada PDC usa de 1 a 4 según sus materias; volver a descargarlo es gratis.'
                  : 'Recarga con QR para seguir creando PDC.'}
            </p>
            <Link
              to="/suscripcion"
              className="btn-grad inline-flex items-center justify-center gap-2 rounded-xl px-5 py-2.5 text-sm font-medium text-white"
            >
              {ilimitado ? 'Ver mis créditos' : 'Recargar créditos'}
            </Link>
            <a
              href={hrefContactoAdmin()}
              target="_blank"
              rel="noopener noreferrer"
              className="ml-3 inline-block py-2 text-sm font-medium text-primary hover:underline"
            >
              o por WhatsApp
            </a>
          </Card>

          <MisDocumentos />

          <Card className="p-5">
            <h2 className="mb-1 text-base font-bold text-slate-900">Guía de la app</h2>
            <p className="mb-4 text-sm text-slate-500">
              ¿Primera vez o quieres un repaso? Te acompañamos paso a paso para armar y descargar un
              PDC.
            </p>
            <Button variant="secondary" onClick={() => iniciar('pdc')}>
              Ver la guía del PDC
            </Button>
          </Card>

          {/* Sólo maestros: las cuentas de familia no dan talleres. */}
          {profile && !esCuentaFamilia(profile) ? (
            <OfrecerTaller telefono={profile.telefono ?? ''} />
          ) : null}

          <Button variant="secondary" className="w-full" onClick={signOut}>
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
        </div>
      </div>
    </div>
  )
}
