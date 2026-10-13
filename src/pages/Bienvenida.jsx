import { useEffect, useState } from 'react'
import { Link, useNavigate } from 'react-router-dom'
import { useAuth } from '../hooks/useAuth.js'
import { supabase } from '../lib/supabase.js'
import Input from '../components/ui/Input.jsx'
import Button from '../components/ui/Button.jsx'
import PantallaEntrada from '../components/PantallaEntrada.jsx'
import { CREDITOS_BIENVENIDA } from '../lib/planes.js'
import {
  celularBoliviano,
  guardarNivelInicial,
  limpiarBienvenida,
  NIVELES_BIENVENIDA,
} from '../lib/registroPasos.js'
import { traducirError } from '../lib/traducirError.js'

/**
 * Pasos 2 y 3 del registro: quién eres y «listo». Llegan aquí la cuenta
 * nueva por correo (tras el código) y la de Google (al volver de Google).
 *
 * El paso 3 existe por un dato: sólo la mitad de las cuentas nuevas hacía su
 * primer PDC. Termina en un botón grande que lo empieza, y pide el WhatsApp
 * sin obligar: de 898 cuentas nuevas en 60 días, sólo 6 lo habían dejado.
 */
export default function Bienvenida() {
  const { user, profile, refreshProfile } = useAuth()
  const navigate = useNavigate()
  const [paso, setPaso] = useState(2)
  const [nombre, setNombre] = useState(null) // null = aún no tocó: se toma del perfil
  const [nivel, setNivel] = useState('')
  const [unidad, setUnidad] = useState('')
  const [celular, setCelular] = useState('')
  const [error, setError] = useState('')
  const [guardando, setGuardando] = useState(false)

  // La marca ya cumplió: si recarga o vuelve después, va a su Inicio.
  useEffect(() => {
    limpiarBienvenida()
  }, [])

  // Google trae el nombre; el registro por correo llega sin él.
  const nombreVisible = nombre ?? profile?.nombre_completo ?? ''

  const guardarDatos = async (e) => {
    e.preventDefault()
    const limpio = nombreVisible.trim()
    if (limpio.length < 3) {
      setError('Escribe tu nombre completo: así sale en tu PDC.')
      return
    }
    setError('')
    setGuardando(true)
    try {
      const cambios = { nombre_completo: limpio }
      if (unidad.trim()) cambios.unidad_educativa = unidad.trim()
      const { error: err } = await supabase.from('users').update(cambios).eq('id', user.id)
      if (err) throw err
      refreshProfile?.()
      setPaso(3)
    } catch (err) {
      setError(traducirError(err))
    } finally {
      setGuardando(false)
    }
  }

  // El celular es opcional, pero si escribió algo que no es un celular se
  // avisa en vez de perderlo en silencio.
  const salir = async (destino) => {
    const texto = celular.trim()
    const numero = celularBoliviano(texto)
    if (texto && !numero) {
      setError('Ese número no parece un celular de Bolivia (8 dígitos, empieza con 6 o 7).')
      return
    }
    setError('')
    if (numero) {
      setGuardando(true)
      // Si no se guarda, no se frena al maestro: lo puede poner en su Perfil.
      await supabase
        .from('users')
        .update({ telefono: numero })
        .eq('id', user.id)
        .then(() => refreshProfile?.())
        .catch(() => {})
      setGuardando(false)
    }
    navigate(destino, { replace: true })
  }

  // Con la guía del primer PDC pendiente se va al Inicio: ahí arranca y lo
  // lleva de la mano hasta descargar. El nivel elegido lo espera en el editor.
  const hacerPrimerPDC = () => {
    const elegido = NIVELES_BIENVENIDA.find((n) => n.id === nivel)
    guardarNivelInicial(elegido?.id)
    const conGuia = profile?.guia_pdc_completada === false
    salir(conGuia ? '/dashboard' : (elegido?.ruta ?? '/nuevo-pdc'))
  }

  if (paso === 3) {
    const primerNombre = nombreVisible.trim().split(/\s+/)[0] || 'profe'
    const creditos = profile?.creditos ?? CREDITOS_BIENVENIDA
    return (
      <PantallaEntrada
        paso={3}
        centrado
        cabecera={
          <>
            <div className="mt-3 text-5xl" aria-hidden="true">
              🎉
            </div>
            <h1 className="font-display text-[26px] font-extrabold text-white">
              ¡Listo, {primerNombre}!
            </h1>
            <p className="mt-1 font-display text-4xl font-black text-white">
              ⚡ {creditos} créditos
            </p>
            <p className="mt-1 text-sm text-white/85">Alcanzan para tu primer PDC completo.</p>
          </>
        }
      >
        <div className="space-y-3">
          <Button size="lg" className="w-full" loading={guardando} onClick={hacerPrimerPDC}>
            📄 Hacer mi primer PDC
          </Button>
          <Button
            variant="secondary"
            size="md"
            className="w-full"
            disabled={guardando}
            onClick={() => salir('/cuaderno')}
          >
            📒 Ver mi cuaderno pedagógico
          </Button>
        </div>
        <div className="mt-5 border-t border-border pt-4">
          <label htmlFor="celular" className="mb-1.5 block text-sm font-medium text-slate-700">
            ¿Te ayudamos por WhatsApp si te trabas?{' '}
            <span className="font-normal text-slate-400">(opcional)</span>
          </label>
          <div className="flex items-center rounded-xl border border-border bg-card/70 focus-within:border-primary focus-within:ring-4 focus-within:ring-primary/20">
            <span className="shrink-0 whitespace-nowrap pl-3.5 pr-1 text-sm text-slate-500">
              🇧🇴 +591
            </span>
            <input
              id="celular"
              name="celular"
              type="tel"
              inputMode="tel"
              autoComplete="tel-national"
              placeholder="7xx xxx xx"
              value={celular}
              onChange={(e) => setCelular(e.target.value)}
              className="w-full rounded-xl bg-transparent px-2 py-2.5 text-sm text-slate-800 placeholder:text-slate-400 focus:outline-none"
            />
          </div>
          {error && <p className="mt-2 text-sm text-danger">{error}</p>}
        </div>
        <button
          type="button"
          onClick={() => salir('/dashboard')}
          disabled={guardando}
          className="mt-4 w-full text-center text-sm text-slate-500 hover:underline"
        >
          Ir a mi inicio
        </button>
      </PantallaEntrada>
    )
  }

  return (
    <PantallaEntrada paso={2} titulo="Cuéntanos de ti" subtitulo="Así sale tu nombre en el PDC.">
      <form onSubmit={guardarDatos} className="space-y-5">
        <Input
          label="Tu nombre completo"
          name="nombre_completo"
          required
          autoComplete="name"
          placeholder="Ej: María Quispe Mamani"
          value={nombreVisible}
          onChange={(e) => setNombre(e.target.value)}
        />
        <fieldset>
          <legend className="mb-1.5 block text-sm font-medium text-slate-700">
            ¿Dónde enseñas?
          </legend>
          <div className="grid grid-cols-2 gap-2">
            {NIVELES_BIENVENIDA.map((n) => {
              const sel = nivel === n.id
              return (
                <button
                  key={n.id}
                  type="button"
                  aria-pressed={sel}
                  onClick={() => setNivel(sel ? '' : n.id)}
                  className={`flex items-center justify-center gap-1.5 rounded-xl border-[1.5px] px-2 py-3 text-sm font-bold transition-colors ${
                    sel
                      ? 'border-primary bg-primary/10 text-primary ring-4 ring-primary/10'
                      : 'border-border bg-card text-slate-700 hover:border-primary/50'
                  }`}
                >
                  <span aria-hidden="true">{n.emoji}</span>
                  {n.etiqueta}
                </button>
              )
            })}
          </div>
        </fieldset>
        <Input
          label="Unidad educativa (opcional)"
          name="unidad_educativa"
          placeholder="Ej: U.E. Simón Bolívar"
          value={unidad}
          onChange={(e) => setUnidad(e.target.value)}
        />
        {error && <p className="text-sm text-danger">{error}</p>}
        <Button type="submit" size="lg" className="w-full" loading={guardando}>
          Seguir
        </Button>
      </form>
      <p className="mt-4 text-center text-xs text-slate-500">
        Puedes cambiar estos datos cuando quieras en{' '}
        <Link to="/perfil" className="font-semibold text-primary hover:underline">
          tu perfil
        </Link>
        .
      </p>
    </PantallaEntrada>
  )
}
