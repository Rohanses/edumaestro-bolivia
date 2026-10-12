import { useRef, useState } from 'react'
import { useAuth } from '../hooks/useAuth.js'
import { useToast } from './ui/Toast.jsx'
import { subirAvatar, quitarAvatar, AVATAR_EXTENSIONES } from '../lib/perfilQueries.js'
import { iniciales } from '../lib/perfil.js'
import { traducirError } from '../lib/traducirError.js'

/**
 * Avatar circular reutilizable. Muestra la foto del perfil o, si no hay, las
 * iniciales sobre el color de marca.
 */
export function Avatar({ url, nombre, email, size = 40, className = '' }) {
  const px = { width: size, height: size }
  if (url) {
    return (
      <img
        src={url}
        alt={nombre ? `Foto de ${nombre}` : 'Foto de perfil'}
        style={px}
        className={`shrink-0 rounded-full object-cover ring-2 ring-white/40 ${className}`}
      />
    )
  }
  return (
    <div
      style={{ ...px, fontSize: Math.max(11, Math.round(size * 0.38)) }}
      className={`flex shrink-0 items-center justify-center rounded-full bg-primary font-semibold text-white ring-2 ring-white/40 ${className}`}
      aria-hidden="true"
    >
      {iniciales(nombre, email)}
    </div>
  )
}

/** Bloque del perfil para subir, cambiar o quitar la foto. */
export default function FotoPerfil() {
  const { user, profile, refreshProfile } = useAuth()
  const { toast, confirmar } = useToast()
  const inputRef = useRef(null)
  const [subiendo, setSubiendo] = useState(false)

  const onElegir = async (e) => {
    const file = e.target.files?.[0]
    e.target.value = '' // permite volver a elegir el mismo archivo
    if (!file) return
    setSubiendo(true)
    try {
      await subirAvatar(file)
      await refreshProfile()
      toast('Foto actualizada ✓')
    } catch (err) {
      toast(traducirError(err), 'error')
    } finally {
      setSubiendo(false)
    }
  }

  const onQuitar = async () => {
    const ok = await confirmar({
      titulo: 'Quitar foto',
      mensaje: '¿Quitar tu foto de perfil? Volverás a ver tus iniciales.',
      textoConfirmar: 'Quitar',
      peligro: true,
    })
    if (!ok) return
    try {
      await quitarAvatar()
      await refreshProfile()
      toast('Foto eliminada')
    } catch (err) {
      toast(traducirError(err), 'error')
    }
  }

  return (
    <div className="flex items-center gap-4">
      <Avatar
        url={profile?.avatar_url}
        nombre={profile?.nombre_completo}
        email={user?.email}
        size={72}
      />
      <div className="min-w-0">
        <p className="text-sm font-semibold text-slate-800">
          {profile?.nombre_completo || 'Tu nombre'}
        </p>
        <p className="truncate text-xs text-slate-500">{user?.email}</p>
        <div className="mt-2 flex flex-wrap gap-2">
          <button
            type="button"
            onClick={() => inputRef.current?.click()}
            disabled={subiendo}
            className="rounded-xl bg-primary px-3 py-1.5 text-xs font-medium text-white hover:bg-primary-dark disabled:opacity-60"
          >
            {subiendo ? 'Subiendo…' : profile?.avatar_url ? 'Cambiar foto' : 'Subir foto'}
          </button>
          {profile?.avatar_url && (
            <button
              type="button"
              onClick={onQuitar}
              className="rounded-xl border border-border px-3 py-1.5 text-xs font-medium text-slate-600 hover:border-danger hover:text-danger"
            >
              Quitar
            </button>
          )}
        </div>
        <p className="mt-1 text-[11px] text-slate-400">
          {AVATAR_EXTENSIONES.join(', ')} · máx. 2 MB
        </p>
        <input
          ref={inputRef}
          type="file"
          accept={AVATAR_EXTENSIONES.map((e) => `.${e}`).join(',')}
          onChange={onElegir}
          className="hidden"
        />
      </div>
    </div>
  )
}
