import { useEffect, useId, useState } from 'react'
import Card from './ui/Card.jsx'
import Badge from './ui/Badge.jsx'
import Input from './ui/Input.jsx'
import Select from './ui/Select.jsx'
import Modal from './ui/Modal.jsx'
import { useToast } from './ui/Toast.jsx'
import {
  CATEGORIAS_BIBLIOTECA,
  etiquetaCategoria,
  emojiCategoria,
  formatoTamano,
  EXTENSIONES_PERMITIDAS,
} from '../constants/biblioteca.js'
import {
  fetchDocumentosAdmin,
  subirDocumento,
  actualizarDocumento,
  eliminarDocumento,
  urlDocumento,
} from '../lib/bibliotecaQueries.js'

const TEXTAREA_CLS =
  'w-full rounded-xl border border-border bg-card px-3.5 py-2.5 text-sm text-slate-800 ' +
  'placeholder:text-slate-400 resize-y focus:outline-none focus:ring-2 focus:ring-primary/40 focus:border-primary'

const formNuevo = () => ({ titulo: '', descripcion: '', categoria: 'evaluaciones', file: null })

/** Pestaña de la Biblioteca en /admin: subir, editar metadatos y eliminar. */
export default function AdminBiblioteca() {
  const { toast, confirmar } = useToast()
  const idBase = useId()
  const [filas, setFilas] = useState(null)
  const [error, setError] = useState('')
  const [nuevo, setNuevo] = useState(null) // form de subida o null
  const [editando, setEditando] = useState(null) // doc en edición o null
  const [guardando, setGuardando] = useState(false)

  const cargar = () => {
    fetchDocumentosAdmin()
      .then(setFilas)
      .catch((e) => setError(e.message))
  }
  useEffect(cargar, [])

  const subir = async () => {
    setGuardando(true)
    try {
      await subirDocumento(nuevo)
      toast('Documento publicado ✓')
      setNuevo(null)
      cargar()
    } catch (e) {
      toast(e.message, 'error')
    } finally {
      setGuardando(false)
    }
  }

  const guardarEdicion = async () => {
    setGuardando(true)
    try {
      await actualizarDocumento(editando.id, editando)
      toast('Documento actualizado')
      setEditando(null)
      cargar()
    } catch (e) {
      toast(e.message, 'error')
    } finally {
      setGuardando(false)
    }
  }

  const borrar = async (doc) => {
    const ok = await confirmar({
      titulo: 'Eliminar documento',
      mensaje: `¿Eliminar "${doc.titulo}" de la Biblioteca? También se borra el archivo.`,
      textoConfirmar: 'Eliminar',
      peligro: true,
    })
    if (!ok) return
    try {
      await eliminarDocumento(doc)
      toast('Documento eliminado')
      cargar()
    } catch (e) {
      toast(e.message, 'error')
    }
  }

  if (error) return <Card className="p-4 text-sm text-danger">Error: {error}</Card>
  if (!filas) return <Card className="p-4 text-sm text-slate-500">Cargando biblioteca…</Card>

  return (
    <div className="space-y-3">
      <button
        type="button"
        onClick={() => setNuevo(formNuevo())}
        className="w-full rounded-xl bg-primary text-white py-2.5 text-sm font-medium hover:bg-primary-dark"
      >
        + Subir documento
      </button>

      <p className="text-xs text-slate-500">{filas.length} documentos en la biblioteca</p>

      {filas.map((d) => (
        <Card key={d.id} className="p-3 flex items-start justify-between gap-3">
          <div className="min-w-0">
            <div className="flex items-center gap-2 flex-wrap">
              <Badge variant="blue">
                {emojiCategoria(d.categoria)} {etiquetaCategoria(d.categoria)}
              </Badge>
              <span className="text-[10px] uppercase font-semibold text-slate-400">
                {d.tipo} · {formatoTamano(d.tamano_bytes)} · ⬇ {d.descargas}
              </span>
              {d.estado !== 'aprobado' && <Badge variant="amber">{d.estado}</Badge>}
            </div>
            <p className="mt-1 text-sm font-semibold text-slate-800">{d.titulo}</p>
            {d.descripcion && <p className="text-xs text-slate-500 line-clamp-2">{d.descripcion}</p>}
          </div>
          <div className="flex flex-col gap-1 shrink-0">
            <a
              href={urlDocumento(d.archivo_path)}
              target="_blank"
              rel="noopener noreferrer"
              className="text-xs font-medium text-primary hover:underline"
            >
              Ver
            </a>
            <button
              type="button"
              onClick={() => setEditando({ ...d })}
              className="text-xs font-medium text-primary hover:underline"
            >
              Editar
            </button>
            <button
              type="button"
              onClick={() => borrar(d)}
              className="text-xs font-medium text-danger hover:underline"
            >
              Eliminar
            </button>
          </div>
        </Card>
      ))}

      {/* Subir nuevo */}
      <Modal open={!!nuevo} onClose={() => setNuevo(null)} title="Subir documento">
        {nuevo && (
          <div className="space-y-3">
            <label className="block">
              <span className="text-sm font-medium text-slate-700">Archivo</span>
              <input
                type="file"
                accept={EXTENSIONES_PERMITIDAS.map((e) => `.${e}`).join(',')}
                onChange={(e) => setNuevo({ ...nuevo, file: e.target.files?.[0] ?? null })}
                className="mt-1 block w-full text-sm text-slate-600 file:mr-3 file:rounded-lg file:border-0 file:bg-primary file:px-3 file:py-1.5 file:text-white"
              />
              <span className="text-xs text-slate-400">
                {EXTENSIONES_PERMITIDAS.join(', ')} · máx. 10 MB
              </span>
            </label>
            <Input
              label="Título"
              name="titulo"
              value={nuevo.titulo}
              onChange={(e) => setNuevo({ ...nuevo, titulo: e.target.value })}
              placeholder="Registro de asistencia mensual"
            />
            <Select
              label="Categoría"
              name="categoria"
              value={nuevo.categoria}
              onChange={(e) => setNuevo({ ...nuevo, categoria: e.target.value })}
            >
              {CATEGORIAS_BIBLIOTECA.map((c) => (
                <option key={c.id} value={c.id}>
                  {c.etiqueta}
                </option>
              ))}
            </Select>
            <div>
              <label
                htmlFor={`${idBase}-descripcion-nueva`}
                className="block text-sm font-medium text-slate-700 mb-1.5"
              >
                Descripción (opcional)
              </label>
              <textarea
                id={`${idBase}-descripcion-nueva`}
                className={TEXTAREA_CLS}
                rows={2}
                value={nuevo.descripcion}
                onChange={(e) => setNuevo({ ...nuevo, descripcion: e.target.value })}
                placeholder="Para qué sirve y cómo se usa…"
              />
            </div>
            <div className="flex gap-2 pt-1">
              <button
                type="button"
                onClick={() => setNuevo(null)}
                className="flex-1 rounded-xl border border-border py-2.5 text-sm font-medium text-slate-600"
              >
                Cancelar
              </button>
              <button
                type="button"
                onClick={subir}
                disabled={guardando || !nuevo.file || !nuevo.titulo.trim()}
                className="flex-1 rounded-xl bg-primary py-2.5 text-sm font-medium text-white hover:bg-primary-dark disabled:opacity-60"
              >
                {guardando ? 'Subiendo…' : 'Publicar'}
              </button>
            </div>
          </div>
        )}
      </Modal>

      {/* Editar metadatos */}
      <Modal open={!!editando} onClose={() => setEditando(null)} title="Editar documento">
        {editando && (
          <div className="space-y-3">
            <Input
              label="Título"
              name="titulo-ed"
              value={editando.titulo}
              onChange={(e) => setEditando({ ...editando, titulo: e.target.value })}
            />
            <Select
              label="Categoría"
              name="categoria-ed"
              value={editando.categoria}
              onChange={(e) => setEditando({ ...editando, categoria: e.target.value })}
            >
              {CATEGORIAS_BIBLIOTECA.map((c) => (
                <option key={c.id} value={c.id}>
                  {c.etiqueta}
                </option>
              ))}
            </Select>
            <div>
              <label
                htmlFor={`${idBase}-descripcion-edicion`}
                className="block text-sm font-medium text-slate-700 mb-1.5"
              >
                Descripción
              </label>
              <textarea
                id={`${idBase}-descripcion-edicion`}
                className={TEXTAREA_CLS}
                rows={2}
                value={editando.descripcion ?? ''}
                onChange={(e) => setEditando({ ...editando, descripcion: e.target.value })}
              />
            </div>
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
                onClick={guardarEdicion}
                disabled={guardando || !editando.titulo.trim()}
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
