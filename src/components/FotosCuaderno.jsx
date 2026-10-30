import { useEffect, useMemo, useRef, useState } from 'react'
import { useToast } from './ui/Toast.jsx'
import {
  DIAS_PARA_RECORDAR,
  borrarFoto,
  diasDesde,
  guardarFoto,
  idFotoPermiso,
  todasLasFotos,
  ultimaCopia,
} from '../lib/fotosCuaderno.js'
import { guardarCopiaDeFotos } from '../lib/copiaDeFotos.js'
import { borrarPermisoDeLaNube, subirPermisosPendientes } from '../lib/permisosNube.js'

/**
 * Piezas compartidas de las fotos del cuaderno (lib/fotosCuaderno.js): la
 * cámara, la foto en grande, la foto del permiso en Pasar lista y el aviso de
 * la copia.
 */

/** Las URL para mostrar fotos guardadas; se liberan al cerrar. */
export function useUrlsDeFotos(fotos) {
  const urls = useMemo(
    () =>
      Object.fromEntries(
        (fotos ?? []).map((f) => [f.id, f.blob instanceof Blob ? URL.createObjectURL(f.blob) : '']),
      ),
    [fotos],
  )
  useEffect(() => () => Object.values(urls).forEach((u) => u && URL.revokeObjectURL(u)), [urls])
  return urls
}

/**
 * El botón que abre la cámara del celular (en la computadora, el explorador de
 * archivos). `capture` pide la cámara trasera directo, sin pasar por la galería.
 */
export function BotonCamara({ onFoto, children, className = '', etiqueta, galeria = false }) {
  const ref = useRef(null)
  return (
    <>
      <button
        type="button"
        aria-label={etiqueta}
        onClick={() => ref.current?.click()}
        className={className}
      >
        {children}
      </button>
      <input
        ref={ref}
        type="file"
        accept="image/*"
        capture={galeria ? undefined : 'environment'}
        className="hidden"
        onChange={(event) => {
          const archivo = event.target.files?.[0]
          event.target.value = ''
          if (archivo) onFoto(archivo)
        }}
      />
    </>
  )
}

/** La foto en grande, encima de todo. */
export function VisorFoto({ url, titulo, onCerrar, acciones = null }) {
  if (!url) return null
  return (
    <div className="fixed inset-0 z-[60] flex flex-col bg-black/90 p-3" role="dialog" aria-label={titulo}>
      <div className="flex items-center gap-2 text-white">
        <p className="min-w-0 flex-1 truncate text-sm font-semibold">{titulo}</p>
        <button
          type="button"
          onClick={onCerrar}
          className="rounded-lg border border-white/40 px-3 py-2 text-sm font-semibold"
        >
          Cerrar
        </button>
      </div>
      <img src={url} alt={titulo} className="mt-3 min-h-0 flex-1 object-contain" />
      {acciones ? <div className="mt-3 flex flex-wrap justify-center gap-2">{acciones}</div> : null}
    </div>
  )
}

/**
 * La foto del permiso de una licencia, en la fila de Pasar lista. Sale sólo
 * con la L puesta: es el respaldo de esa licencia.
 */
export function FotoDelPermiso({ userId, cursoId, fecha, clave, nombre, tiene, onCambio }) {
  const { toast } = useToast()
  const [viendo, setViendo] = useState(null)
  const id = idFotoPermiso(cursoId, fecha, clave)

  const guardar = async (archivo) => {
    try {
      await guardarFoto(userId, { id, tipo: 'permiso', cursoId, fecha, clave }, archivo)
      onCambio?.()
      const { pendientes } = await subirPermisosPendientes(userId).catch(() => ({ pendientes: 1 }))
      toast(
        pendientes
          ? 'Foto del permiso guardada en este celular. Se sube a tu cuenta cuando haya señal.'
          : 'Foto del permiso guardada en tu cuenta.',
        'exito',
      )
    } catch (e) {
      toast(`No se pudo guardar la foto: ${e.message}`, 'error')
    }
  }

  const ver = async () => {
    const foto = (await todasLasFotos(userId)).find((f) => f.id === id)
    if (foto) setViendo({ foto, url: URL.createObjectURL(foto.blob) })
  }
  const cerrar = () => {
    if (viendo) URL.revokeObjectURL(viendo.url)
    setViendo(null)
  }
  const quitar = async () => {
    const foto = viendo?.foto
    cerrar()
    await borrarFoto(userId, id)
    await borrarPermisoDeLaNube(userId, foto).catch(() => {})
    onCambio?.()
  }

  if (!userId) return null
  return (
    <>
      {tiene ? (
        <button
          type="button"
          onClick={ver}
          className="shrink-0 rounded-full border border-slate-300 bg-card px-2 py-1 text-[11px] font-semibold text-slate-700"
        >
          📎 Permiso
        </button>
      ) : (
        <BotonCamara
          onFoto={guardar}
          etiqueta={`Foto del permiso de ${nombre}`}
          className="shrink-0 rounded-full border border-dashed border-primary/60 px-2 py-1 text-[11px] font-semibold text-primary"
        >
          📷 Foto del permiso
        </BotonCamara>
      )}
      <VisorFoto
        url={viendo?.url}
        titulo={`Permiso de ${nombre}`}
        onCerrar={cerrar}
        acciones={
          <>
            <BotonCamara
              onFoto={(a) => {
                cerrar()
                guardar(a)
              }}
              className="rounded-lg bg-white px-3 py-2 text-sm font-semibold text-slate-800"
            >
              Tomar otra
            </BotonCamara>
            <button
              type="button"
              onClick={quitar}
              className="rounded-lg border border-white/50 px-3 py-2 text-sm font-semibold text-white"
            >
              Quitar la foto
            </button>
          </>
        }
      />
    </>
  )
}

/**
 * «Guardar copia en mi celular». Las fotos de tareas sólo están en este equipo:
 * si se pierde el celular, se pierden. Por eso el aviso se pone amarillo pasado
 * un mes sin copia.
 */
export function AvisoCopiaFotos({ userId, cursos, trabajos, hayFotos = true }) {
  const { toast } = useToast()
  const [ultima, setUltima] = useState(() => ultimaCopia(userId))
  const [ocupado, setOcupado] = useState(false)
  if (!userId || !hayFotos) return null
  const dias = diasDesde(ultima)
  const atrasada = dias === null || dias >= DIAS_PARA_RECORDAR

  const copiar = async () => {
    setOcupado(true)
    try {
      const n = await guardarCopiaDeFotos({ userId, cursos, trabajos })
      setUltima(ultimaCopia(userId))
      toast(n ? `Copia lista: ${n} fotos en Descargas, en un .zip con carpetas.` : 'Todavía no hay fotos que copiar.', n ? 'exito' : 'info')
    } catch (e) {
      toast(`No se pudo armar la copia: ${e.message}`, 'error')
    } finally {
      setOcupado(false)
    }
  }

  return (
    <div
      className={`rounded-xl border p-3 ${
        atrasada ? 'border-amber-300 bg-amber-50' : 'border-border bg-surface'
      }`}
    >
      <p className={`text-sm font-semibold ${atrasada ? 'text-amber-900' : 'text-slate-800'}`}>
        {dias === null
          ? 'Todavía no guardaste una copia de tus fotos'
          : dias === 0
            ? 'Guardaste la copia hoy'
            : `Tu última copia fue hace ${dias} ${dias === 1 ? 'día' : 'días'}`}
      </p>
      <p className={`mt-0.5 text-xs ${atrasada ? 'text-amber-900' : 'text-slate-600'}`}>
        Las fotos de las tareas están sólo en este celular: si lo pierdes o lo cambias, se pierden
        las que no copiaste. La copia va a Descargas en un .zip, ordenada en carpetas por curso y
        tarea; puedes pasarla a tu computadora o a Drive.
      </p>
      <button
        type="button"
        disabled={ocupado}
        onClick={copiar}
        className="mt-2 w-full rounded-lg bg-primary px-4 py-2.5 text-sm font-semibold text-white hover:bg-primary/90 disabled:opacity-60"
      >
        {ocupado ? 'Armando la copia…' : '⬇️ Guardar copia en mi celular'}
      </button>
    </div>
  )
}
