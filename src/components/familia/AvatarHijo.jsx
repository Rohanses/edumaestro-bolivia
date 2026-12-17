import { useRef, useState } from 'react'
import Modal from '../ui/Modal.jsx'
import { MASCOTAS_PERFIL, fotoAchicada } from '../../lib/juegosFamilia/avatar.js'
import { img3d } from '../../lib/juegosFamilia/imagenes3d.js'

const COLORES = [
  'bg-amber-100 text-amber-800',
  'bg-primary/15 text-primary',
  'bg-success/15 text-success',
  'bg-rose-100 text-rose-700',
]

/** La cara del niño: su foto, su mascota o, si no eligió nada, su inicial. */
export function CaraHijo({ hijo, avatar, indice = 0, className = 'h-20 w-20 text-4xl' }) {
  return (
    <span
      className={`avatar-hijo avatar-color-${indice % 3} flex shrink-0 items-center justify-center overflow-hidden rounded-full font-display font-black ${avatar ? 'avatar-con-imagen bg-card' : COLORES[indice % COLORES.length]} ${className}`}
    >
      {avatar ? (
        <img
          src={avatar.src}
          alt=""
          className={
            avatar.tipo === 'foto' ? 'h-full w-full object-cover' : 'h-[88%] w-[88%] object-contain'
          }
        />
      ) : (
        hijo.apodo.charAt(0).toUpperCase()
      )}
    </span>
  )
}

/** Elegir la cara: una mascota de la app, una foto del celular o la inicial. */
export function ElegirAvatar({ hijo, abierto, onCerrar, avatar, onCambiar }) {
  const entrada = useRef(null)
  const [error, setError] = useState('')
  const [cargando, setCargando] = useState(false)

  const elegir = (valor) => {
    if (onCambiar(valor)) {
      setError('')
      onCerrar()
    } else setError('No se pudo guardar en este celular. Revisa que tenga espacio libre.')
  }

  const subir = async (e) => {
    const archivo = e.target.files?.[0]
    e.target.value = ''
    if (!archivo) return
    if (!archivo.type.startsWith('image/')) {
      setError('Elige una foto (JPG o PNG).')
      return
    }
    setCargando(true)
    try {
      elegir({ tipo: 'foto', src: await fotoAchicada(archivo) })
    } catch {
      setError('No pudimos abrir esa foto. Prueba con otra.')
    } finally {
      setCargando(false)
    }
  }

  return (
    <Modal open={abierto} onClose={onCerrar} title={`La cara de ${hijo.apodo}`}>
      <div className="elegir-avatar flex flex-col gap-4">
        <button
          type="button"
          onClick={() => entrada.current?.click()}
          disabled={cargando}
          className="boton-familia flex w-full items-center justify-center gap-2 !rounded-2xl !py-3 !text-lg"
        >
          📷 {cargando ? 'Preparando la foto…' : 'Subir una foto'}
        </button>
        <input
          ref={entrada}
          type="file"
          accept="image/*"
          className="hidden"
          onChange={subir}
          aria-label="Foto del niño"
        />
        <p className="-mt-2 text-center text-xs text-slate-500">
          La foto se guarda sólo en este celular: no se sube a internet.
        </p>
        <p className="font-display text-lg font-black text-slate-900">O elige una mascota</p>
        <div className="grid grid-cols-3 gap-2 sm:grid-cols-5">
          {MASCOTAS_PERFIL.map((m) => {
            const activa = avatar?.tipo === 'mascota' && avatar.id === m.id
            return (
              <button
                key={m.id}
                type="button"
                onClick={() => elegir({ tipo: 'mascota', id: m.id })}
                aria-pressed={activa}
                className={`mascota-perfil flex flex-col items-center gap-1 rounded-2xl border-2 bg-card p-2 text-xs font-bold text-slate-700 ${activa ? 'border-primary' : 'border-border'}`}
              >
                <img src={img3d(m.id)} alt="" className="h-14 w-14 object-contain" />
                <span className="w-full truncate">{m.nombre}</span>
              </button>
            )
          })}
        </div>
        {avatar ? (
          <button
            type="button"
            onClick={() => elegir(null)}
            className="text-sm font-semibold text-slate-500 underline"
          >
            Quitar y usar la letra {hijo.apodo.charAt(0).toUpperCase()}
          </button>
        ) : null}
        {error ? <p className="rounded-xl bg-danger/10 p-3 text-sm text-danger">{error}</p> : null}
      </div>
    </Modal>
  )
}
