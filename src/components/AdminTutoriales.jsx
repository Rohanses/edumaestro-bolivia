import { useEffect, useState } from 'react'
import Card from './ui/Card.jsx'
import Badge from './ui/Badge.jsx'
import Input from './ui/Input.jsx'
import Select from './ui/Select.jsx'
import Modal from './ui/Modal.jsx'
import { useToast } from './ui/Toast.jsx'
import {
  fetchTutorialesAdmin,
  crearTutorial,
  actualizarTutorial,
  alternarPublicado,
  eliminarTutorial,
  extraerYoutubeId,
  urlMiniatura,
  etiquetaSeccion,
  SECCIONES_TUTORIAL,
} from '../lib/tutorialesQueries.js'

const formNuevo = () => ({
  titulo: '',
  descripcion: '',
  video: '',
  seccion: 'primeros-pasos',
  orden: 100,
  publicado: true,
})

/** Pestaña «Tutoriales» de /admin: alta, edición y publicación de videos. */
export default function AdminTutoriales() {
  const { toast, confirmar } = useToast()
  const [filas, setFilas] = useState(null)
  const [error, setError] = useState('')
  const [editando, setEditando] = useState(null) // { …datos, id? }
  const [guardando, setGuardando] = useState(false)

  const cargar = () => {
    fetchTutorialesAdmin()
      .then(setFilas)
      .catch((e) => setError(e.message))
  }
  useEffect(cargar, [])

  const guardar = async () => {
    setGuardando(true)
    try {
      if (editando.id) await actualizarTutorial(editando.id, editando)
      else await crearTutorial(editando)
      toast(editando.id ? 'Tutorial actualizado' : 'Tutorial publicado ✓')
      setEditando(null)
      cargar()
    } catch (e) {
      toast(e.message, 'error')
    } finally {
      setGuardando(false)
    }
  }

  const alternar = async (t) => {
    try {
      await alternarPublicado(t.id, !t.publicado)
      cargar()
    } catch (e) {
      toast(e.message, 'error')
    }
  }

  const borrar = async (t) => {
    const ok = await confirmar({
      titulo: 'Eliminar tutorial',
      mensaje: `¿Eliminar "${t.titulo}"? El video de YouTube no se toca, sólo se quita de la app.`,
      textoConfirmar: 'Eliminar',
      peligro: true,
    })
    if (!ok) return
    try {
      await eliminarTutorial(t.id)
      toast('Tutorial eliminado')
      cargar()
    } catch (e) {
      toast(e.message, 'error')
    }
  }

  if (error) return <Card className="p-4 text-sm text-danger">Error: {error}</Card>
  if (!filas) return <Card className="p-4 text-sm text-slate-500">Cargando tutoriales…</Card>

  const previewId = extraerYoutubeId(editando?.video)

  return (
    <div className="space-y-3">
      <button
        type="button"
        onClick={() => setEditando(formNuevo())}
        className="w-full rounded-xl bg-primary py-2.5 text-sm font-medium text-white hover:bg-primary-dark"
      >
        + Nuevo tutorial
      </button>

      <p className="text-xs text-slate-500">
        {filas.length} tutoriales · pega el enlace de YouTube; el video se reproduce dentro de la
        app.
      </p>

      {filas.map((t) => (
        <Card key={t.id} className="flex items-start justify-between gap-3 p-3">
          <div className="flex min-w-0 gap-3">
            <img
              src={urlMiniatura(t.youtube_id)}
              alt=""
              loading="lazy"
              className="h-12 w-20 shrink-0 rounded-lg object-cover"
            />
            <div className="min-w-0">
              <div className="flex flex-wrap items-center gap-2">
                <Badge variant="blue">{etiquetaSeccion(t.seccion)}</Badge>
                {!t.publicado && <Badge variant="amber">borrador</Badge>}
                <span className="text-[10px] font-semibold uppercase text-slate-400">
                  orden {t.orden}
                </span>
              </div>
              <p className="mt-1 truncate text-sm font-semibold text-slate-800">{t.titulo}</p>
              {t.descripcion && (
                <p className="line-clamp-1 text-xs text-slate-500">{t.descripcion}</p>
              )}
            </div>
          </div>
          <div className="flex shrink-0 flex-col gap-1 text-right">
            <button
              type="button"
              onClick={() =>
                setEditando({
                  id: t.id,
                  titulo: t.titulo,
                  descripcion: t.descripcion ?? '',
                  video: t.youtube_id,
                  seccion: t.seccion,
                  orden: t.orden,
                  publicado: t.publicado,
                })
              }
              className="text-xs font-medium text-primary hover:underline"
            >
              Editar
            </button>
            <button
              type="button"
              onClick={() => alternar(t)}
              className="text-xs font-medium text-slate-500 hover:underline"
            >
              {t.publicado ? 'Despublicar' : 'Publicar'}
            </button>
            <button
              type="button"
              onClick={() => borrar(t)}
              className="text-xs font-medium text-danger hover:underline"
            >
              Eliminar
            </button>
          </div>
        </Card>
      ))}

      <Modal
        open={!!editando}
        onClose={() => setEditando(null)}
        title={editando?.id ? 'Editar tutorial' : 'Nuevo tutorial'}
      >
        {editando && (
          <div className="space-y-3">
            <Input
              label="Enlace de YouTube"
              name="video"
              value={editando.video}
              onChange={(e) => setEditando({ ...editando, video: e.target.value })}
              placeholder="https://www.youtube.com/watch?v=…"
              helper="Pega la URL del video (o su ID). Sirve watch, youtu.be, shorts o embed."
            />
            {editando.video && !previewId && (
              <p className="text-xs text-danger">No reconozco ese enlace de YouTube.</p>
            )}
            {previewId && (
              <img
                src={urlMiniatura(previewId)}
                alt="Miniatura del video"
                className="h-28 w-full rounded-xl object-cover"
              />
            )}
            <Input
              label="Título"
              name="titulo"
              value={editando.titulo}
              onChange={(e) => setEditando({ ...editando, titulo: e.target.value })}
              placeholder="Cómo crear tu primer PDC"
            />
            <Input
              label="Descripción (opcional)"
              name="descripcion"
              value={editando.descripcion}
              onChange={(e) => setEditando({ ...editando, descripcion: e.target.value })}
            />
            <div className="grid grid-cols-2 gap-3">
              <Select
                label="Sección"
                name="seccion"
                value={editando.seccion}
                onChange={(e) => setEditando({ ...editando, seccion: e.target.value })}
              >
                {SECCIONES_TUTORIAL.map((s) => (
                  <option key={s.id} value={s.id}>
                    {s.etiqueta}
                  </option>
                ))}
              </Select>
              <Input
                label="Orden"
                name="orden"
                type="number"
                value={editando.orden}
                onChange={(e) => setEditando({ ...editando, orden: e.target.value })}
              />
            </div>
            <label className="flex items-center gap-2 text-sm text-slate-700">
              <input
                type="checkbox"
                checked={!!editando.publicado}
                onChange={(e) => setEditando({ ...editando, publicado: e.target.checked })}
                className="h-4 w-4 rounded border-border"
              />
              Publicado (visible para los docentes)
            </label>
            <div className="flex gap-2 pt-1">
              <button
                type="button"
                onClick={() => setEditando(null)}
                className="flex-1 rounded-xl border border-border py-2.5 text-sm font-medium text-slate-600"
              >
                Cancelar
              </button>
              <button
                type="button"
                onClick={guardar}
                disabled={guardando || !editando.titulo.trim() || !previewId}
                className="flex-1 rounded-xl bg-primary py-2.5 text-sm font-medium text-white hover:bg-primary-dark disabled:opacity-60"
              >
                {guardando ? 'Guardando…' : 'Guardar'}
              </button>
            </div>
          </div>
        )}
      </Modal>
    </div>
  )
}
