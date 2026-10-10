import { useState } from 'react'
import { Link } from 'react-router-dom'
import { useAuth } from '../hooks/useAuth.js'
import { useTour } from '../hooks/tourContext.js'
import { supabase } from '../lib/supabase.js'
import Card from '../components/ui/Card.jsx'
import Input from '../components/ui/Input.jsx'
import Button from '../components/ui/Button.jsx'
import Badge from '../components/ui/Badge.jsx'
import LegalFooter from '../components/LegalFooter.jsx'
import FotoPerfil from '../components/FotoPerfil.jsx'
import ProgresoPerfil from '../components/ProgresoPerfil.jsx'
import MisDocumentos from '../components/MisDocumentos.jsx'
import { useToast } from '../components/ui/Toast.jsx'
import { creditosDe, esIlimitado, formatoFecha } from '../lib/planes.js'
import { hrefContactoAdmin } from '../constants/legal.js'
import { avisoContrasenaFiltrada, traducirErrorContrasena, vecesFiltrada } from '../lib/contrasenaFiltrada.js'
import { traducirError } from '../lib/traducirError.js'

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
    <div className="space-y-5 max-w-lg">
      <h1 className="text-xl font-semibold text-slate-900">Mi perfil</h1>

      <p className="-mb-1 px-1 text-xs font-semibold uppercase tracking-wide text-slate-400">
        Cuenta
      </p>

      <Card className="p-5">
        <FotoPerfil />
      </Card>

      <ProgresoPerfil />

      <Card className="p-5">
        <h2 className="text-sm font-semibold text-slate-700 mb-4">Datos personales</h2>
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

      <MisDocumentos />

      <Card className="p-5">
        <h2 className="text-sm font-semibold text-slate-700 mb-1">Guía de la app</h2>
        <p className="mb-4 text-sm text-slate-500">
          ¿Primera vez o quieres un repaso? Te acompañamos paso a paso para armar y descargar un
          PDC.
        </p>
        <Button variant="secondary" onClick={() => iniciar('pdc')}>
          Ver la guía del PDC
        </Button>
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

      <p className="-mb-1 px-1 pt-2 text-xs font-semibold uppercase tracking-wide text-slate-400">
        Estado de cuenta
      </p>

      <Card className="p-5">
        <div className="mb-3 flex items-center justify-between">
          <h2 className="text-sm font-semibold text-slate-700">Créditos</h2>
          <Badge variant={ilimitado ? 'green' : creditos > 0 ? 'amber' : 'gray'}>
            {ilimitado ? 'Ilimitado' : `⚡ ${creditos}`}
          </Badge>
        </div>
        {ilimitado ? (
          <div className="space-y-2">
            <p className="text-sm text-slate-600">
              Tienes acceso ilimitado
              {profile?.plan_vence ? (
                <>
                  {' '}
                  hasta el <strong>{formatoFecha(profile.plan_vence)}</strong>
                </>
              ) : (
                ''
              )}
              . Cuando termine, seguirás usando tus créditos (⚡ {creditos}).
            </p>
            <Link
              to="/suscripcion"
              className="inline-block text-sm font-medium text-primary hover:underline"
            >
              Ver créditos y recargas →
            </Link>
          </div>
        ) : (
          <div className="space-y-3">
            <p className="text-sm text-slate-600">
              Cada PDC nuevo usa 1 crédito; sus evaluaciones, actividades y re-descargas son gratis.{' '}
              {creditos > 0
                ? `Te quedan ${creditos} crédito${creditos === 1 ? '' : 's'} (no vencen).`
                : 'Recarga con QR para seguir generando.'}
            </p>
            <Link
              to="/suscripcion"
              className="btn-grad inline-flex items-center justify-center gap-2 rounded-xl px-5 py-2.5 text-sm font-medium text-white"
            >
              Recargar créditos con QR
            </Link>
            <a
              href={hrefContactoAdmin()}
              target="_blank"
              rel="noopener noreferrer"
              className="block py-2 text-sm font-medium text-primary hover:underline"
            >
              o escríbenos por WhatsApp
            </a>
          </div>
        )}
      </Card>

      <p className="-mb-1 px-1 pt-2 text-xs font-semibold uppercase tracking-wide text-slate-400">
        Sesión y cuenta
      </p>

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

      <LegalFooter className="pt-2" />
    </div>
  )
}
