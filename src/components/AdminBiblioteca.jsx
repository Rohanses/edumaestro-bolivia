import { useEffect, useId, useState } from 'react'
import Card from './ui/Card.jsx'
import Badge from './ui/Badge.jsx'
import Input from './ui/Input.jsx'
import Select from './ui/Select.jsx'
import Modal from './ui/Modal.jsx'
import { useToast } from './ui/Toast.jsx'
import { formatoTamano, EXTENSIONES_PERMITIDAS } from '../constants/biblioteca.js'
import {
  fetchDocumentosAdmin,
  subirDocumento,
  actualizarDocumento,
  eliminarDocumento,
  urlDocumento,
  fetchCategoriasAdmin,
  crearCategoria,
  actualizarCategoria,
  eliminarCategoria,
} from '../lib/bibliotecaQueries.js'
import { useCategoriasBiblioteca, invalidarCategorias } from '../hooks/useCategoriasBiblioteca.js'

const TEXTAREA_CLS =
  'w-full rounded-xl border border-border bg-card px-3.5 py-2.5 text-sm text-slate-800 ' +
  'placeholder:text-slate-400 resize-y focus:outline-none focus:ring-2 focus:ring-primary/40 focus:border-primary'

const formNuevo = (categoria = 'evaluaciones') => ({
  titulo: '',
  descripcion: '',
  categoria,
  file: null,
})

/**
 * Pestaña de la Biblioteca en /admin. Dos vistas:
 *  - Documentos: subir, editar metadatos y eliminar.
 *  - Categorías: crear/editar/activar/borrar las categorías (tabla
 *    biblioteca_categorias), sin necesidad de un deploy.
 */
export default function AdminBiblioteca() {
  const [vista, setVista] = useState('documentos')
  return (
    <div className="space-y-3">
      <div className="flex gap-2">
        {[
          ['documentos', '📄 Documentos'],
          ['categorias', '🏷️ Categorías'],
        ].map(([id, label]) => (
          <button
            key={id}
            type="button"
            onClick={() => setVista(id)}
            className={`rounded-xl border-2 px-3 py-1.5 text-sm font-medium transition-colors ${
              vista === id
                ? 'border-primary bg-primary/5 text-primary'
                : 'border-border bg-card text-slate-600 hover:border-primary/50'
            }`}
          >
            {label}
          </button>
        ))}
      </div>
      {vista === 'documentos' ? <Documentos /> : <Categorias />}
    </div>
  )
}

function Documentos() {
  const { toast, confirmar } = useToast()
  const idBase = useId()
  const {
    categorias,
    etiqueta: etiquetaCategoria,
    emoji: emojiCategoria,
  } = useCategoriasBiblioteca()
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
        onClick={() => setNuevo(formNuevo(categorias[0]?.id ?? 'evaluaciones'))}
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
            {d.descripcion && (
              <p className="text-xs text-slate-500 line-clamp-2">{d.descripcion}</p>
            )}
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
              {categorias.map((c) => (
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
              {categorias.map((c) => (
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

// ── Categorías de la Biblioteca (CRUD sin deploy) ──────────────────────
const formCategoria = () => ({ etiqueta: '', emoji: '📎', orden: 100 })

function Categorias() {
  const { toast, confirmar } = useToast()
  const [filas, setFilas] = useState(null)
  const [error, setError] = useState('')
  const [nueva, setNueva] = useState(null)
  const [editando, setEditando] = useState(null)
  const [guardando, setGuardando] = useState(false)

  const cargar = () => {
    fetchCategoriasAdmin()
      .then(setFilas)
      .catch((e) => setError(e.message))
  }
  useEffect(cargar, [])

  // Tras cualquier cambio hay que reconstruir la caché del hook, para que el
  // selector de documentos y la vista del docente vean lo nuevo.
  const refrescar = () => {
    invalidarCategorias()
    cargar()
  }

  const crear = async () => {
    setGuardando(true)
    try {
      await crearCategoria(nueva)
      toast('Categoría creada ✓')
      setNueva(null)
      refrescar()
    } catch (e) {
      toast(e.message, 'error')
    } finally {
      setGuardando(false)
    }
  }

  const guardar = async () => {
    setGuardando(true)
    try {
      await actualizarCategoria(editando.id, editando)
      toast('Categoría actualizada')
      setEditando(null)
      refrescar()
    } catch (e) {
      toast(e.message, 'error')
    } finally {
      setGuardando(false)
    }
  }

  const alternarActiva = async (c) => {
    try {
      await actualizarCategoria(c.id, { activa: !c.activa })
      refrescar()
    } catch (e) {
      toast(e.message, 'error')
    }
  }

  const borrar = async (c) => {
    const ok = await confirmar({
      titulo: 'Eliminar categoría',
      mensaje: `¿Eliminar la categoría "${c.etiqueta}"? Solo se puede si no tiene documentos.`,
      textoConfirmar: 'Eliminar',
      peligro: true,
    })
    if (!ok) return
    try {
      await eliminarCategoria(c.id)
      toast('Categoría eliminada')
      refrescar()
    } catch (e) {
      toast(e.message, 'error')
    }
  }

  if (error) return <Card className="p-4 text-sm text-danger">Error: {error}</Card>
  if (!filas) return <Card className="p-4 text-sm text-slate-500">Cargando categorías…</Card>

  return (
    <div className="space-y-3">
      <button
        type="button"
        onClick={() => setNueva(formCategoria())}
        className="w-full rounded-xl bg-primary text-white py-2.5 text-sm font-medium hover:bg-primary-dark"
      >
        + Nueva categoría
      </button>

      <p className="text-xs text-slate-500">
        {filas.length} categorías · las desactivadas no se muestran al docente.
      </p>

      {filas.map((c) => (
        <Card key={c.id} className="p-3 flex items-center justify-between gap-3">
          <div className="min-w-0">
            <p className="text-sm font-semibold text-slate-800">
              {c.emoji} {c.etiqueta} {!c.activa && <Badge variant="gray">desactivada</Badge>}
            </p>
            <p className="text-[11px] text-slate-400">
              id: {c.id} · orden: {c.orden}
            </p>
          </div>
          <div className="flex shrink-0 flex-col gap-1 text-right">
            <button
              type="button"
              onClick={() => setEditando({ ...c })}
              className="text-xs font-medium text-primary hover:underline"
            >
              Editar
            </button>
            <button
              type="button"
              onClick={() => alternarActiva(c)}
              className="text-xs font-medium text-slate-500 hover:underline"
            >
              {c.activa ? 'Desactivar' : 'Activar'}
            </button>
            <button
              type="button"
              onClick={() => borrar(c)}
              className="text-xs font-medium text-danger hover:underline"
            >
              Eliminar
            </button>
          </div>
        </Card>
      ))}

      {/* Crear */}
      <Modal open={!!nueva} onClose={() => setNueva(null)} title="Nueva categoría">
        {nueva && (
          <div className="space-y-3">
            <Input
              label="Nombre"
              name="etiqueta"
              value={nueva.etiqueta}
              onChange={(e) => setNueva({ ...nueva, etiqueta: e.target.value })}
              placeholder="Informes y memorias"
            />
            <div className="grid grid-cols-2 gap-3">
              <Input
                label="Emoji"
                name="emoji"
                value={nueva.emoji}
                onChange={(e) => setNueva({ ...nueva, emoji: e.target.value })}
                placeholder="📎"
              />
              <Input
                label="Orden"
                name="orden"
                type="number"
                value={nueva.orden}
                onChange={(e) => setNueva({ ...nueva, orden: e.target.value })}
              />
            </div>
            <p className="text-xs text-slate-500">
              El identificador se genera del nombre (ej. «Informes y memorias» →
              informes-y-memorias) y no cambia después, para no desvincular los documentos.
            </p>
            <div className="flex gap-2 pt-1">
              <button
                type="button"
                onClick={() => setNueva(null)}
                className="flex-1 rounded-xl border border-border py-2.5 text-sm font-medium text-slate-600"
              >
                Cancelar
              </button>
              <button
                type="button"
                onClick={crear}
                disabled={guardando || !nueva.etiqueta.trim()}
                className="flex-1 rounded-xl bg-primary py-2.5 text-sm font-medium text-white hover:bg-primary-dark disabled:opacity-60"
              >
                {guardando ? 'Creando…' : 'Crear'}
              </button>
            </div>
          </div>
        )}
      </Modal>

      {/* Editar */}
      <Modal open={!!editando} onClose={() => setEditando(null)} title="Editar categoría">
        {editando && (
          <div className="space-y-3">
            <Input
              label="Nombre"
              name="etiqueta"
              value={editando.etiqueta}
              onChange={(e) => setEditando({ ...editando, etiqueta: e.target.value })}
            />
            <div className="grid grid-cols-2 gap-3">
              <Input
                label="Emoji"
                name="emoji"
                value={editando.emoji ?? ''}
                onChange={(e) => setEditando({ ...editando, emoji: e.target.value })}
              />
              <Input
                label="Orden"
                name="orden"
                type="number"
                value={editando.orden}
                onChange={(e) => setEditando({ ...editando, orden: e.target.value })}
              />
            </div>
            <p className="text-xs text-slate-500">id: {editando.id} (no se puede cambiar)</p>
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
                disabled={guardando || !editando.etiqueta.trim()}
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
