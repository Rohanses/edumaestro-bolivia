import { useEffect, useState } from 'react'
import Card from './ui/Card.jsx'
import Input from './ui/Input.jsx'
import Modal from './ui/Modal.jsx'
import { useToast } from './ui/Toast.jsx'
import { formatoTamano } from '../constants/biblioteca.js'
import {
  fetchMisDocumentos,
  subirMiDocumento,
  eliminarMiDocumento,
  urlFirmadaDocumento,
  DOC_EXTENSIONES,
} from '../lib/perfilQueries.js'
import { traducirError } from '../lib/traducirError.js'

const formNuevo = () => ({ titulo: '', descripcion: '', file: null })

/**
 * «Mis documentos»: casillero PRIVADO del docente (título, RDA, certificados…).
 * Distinto de la Biblioteca (pública, del admin): aquí sólo el dueño ve sus
 * archivos — RLS por user_id y descarga con URL firmada temporal.
 */
export default function MisDocumentos() {
  const { toast, confirmar } = useToast()
  const [filas, setFilas] = useState(null)
  const [error, setError] = useState('')
  const [nuevo, setNuevo] = useState(null)
  const [guardando, setGuardando] = useState(false)

  const cargar = () => {
    fetchMisDocumentos()
      .then(setFilas)
      .catch((e) => setError(traducirError(e)))
  }
  useEffect(cargar, [])

  const subir = async () => {
    if (!nuevo.file) {
      toast('Elige un archivo.', 'error')
      return
    }
    setGuardando(true)
    try {
      await subirMiDocumento(nuevo)
      toast('Documento guardado ✓')
      setNuevo(null)
      cargar()
    } catch (e) {
      toast(traducirError(e), 'error')
    } finally {
      setGuardando(false)
    }
  }

  const abrir = async (doc) => {
    try {
      const url = await urlFirmadaDocumento(doc.archivo_path)
      window.open(url, '_blank', 'noopener')
    } catch (e) {
      toast(traducirError(e), 'error')
    }
  }

  const borrar = async (doc) => {
    const ok = await confirmar({
      titulo: 'Eliminar documento',
      mensaje: `¿Eliminar "${doc.titulo}"? También se borra el archivo.`,
      textoConfirmar: 'Eliminar',
      peligro: true,
    })
    if (!ok) return
    try {
      await eliminarMiDocumento(doc)
      toast('Documento eliminado')
      cargar()
    } catch (e) {
      toast(traducirError(e), 'error')
    }
  }

  return (
    <Card className="p-5">
      <div className="mb-1 flex items-center justify-between gap-2">
        <h2 className="text-sm font-semibold text-slate-700">Mis documentos</h2>
        <button
          type="button"
          onClick={() => setNuevo(formNuevo())}
          className="rounded-xl bg-primary px-3 py-1.5 text-xs font-medium text-white hover:bg-primary-dark"
        >
          + Subir
        </button>
      </div>
      <p className="mb-3 text-xs text-slate-500">
        Guarda aquí tus documentos personales (título, RDA, certificados, memorándums).{' '}
        <strong>Son privados: sólo tú puedes verlos.</strong>
      </p>

      {error && <p className="text-sm text-danger">Error: {error}</p>}
      {!filas && !error && <p className="text-sm text-slate-500">Cargando…</p>}

      {filas?.length === 0 && (
        <div className="rounded-xl border-2 border-dashed border-border bg-surface p-5 text-center">
          <p className="text-sm text-slate-600">Todavía no guardaste ningún documento.</p>
          <p className="mt-0.5 text-xs text-slate-400">
            {DOC_EXTENSIONES.join(', ')} · máx. 20 MB por archivo
          </p>
        </div>
      )}

      <div className="space-y-2">
        {filas?.map((d) => (
          <div
            key={d.id}
            className="flex items-start justify-between gap-3 rounded-xl border border-border p-3"
          >
            <div className="min-w-0">
              <p className="truncate text-sm font-medium text-slate-800">{d.titulo}</p>
              {d.descripcion && (
                <p className="line-clamp-2 text-xs text-slate-500">{d.descripcion}</p>
              )}
              <p className="mt-0.5 text-[10px] uppercase font-semibold text-slate-400">
                {d.tipo} · {formatoTamano(d.tamano_bytes)}
              </p>
            </div>
            <div className="flex shrink-0 flex-col gap-1 text-right">
              <button
                type="button"
                onClick={() => abrir(d)}
                className="text-xs font-medium text-primary hover:underline"
              >
                Abrir
              </button>
              <button
                type="button"
                onClick={() => borrar(d)}
                className="text-xs font-medium text-danger hover:underline"
              >
                Eliminar
              </button>
            </div>
          </div>
        ))}
      </div>

      <Modal open={!!nuevo} onClose={() => setNuevo(null)} title="Subir documento">
        {nuevo && (
          <div className="space-y-3">
            <label className="block">
              <span className="text-sm font-medium text-slate-700">Archivo</span>
              <input
                type="file"
                accept={DOC_EXTENSIONES.map((e) => `.${e}`).join(',')}
                onChange={(e) => setNuevo({ ...nuevo, file: e.target.files?.[0] ?? null })}
                className="mt-1 block w-full text-sm text-slate-600 file:mr-3 file:rounded-lg file:border-0 file:bg-primary file:px-3 file:py-1.5 file:text-white"
              />
              <span className="text-xs text-slate-400">
                {DOC_EXTENSIONES.join(', ')} · máx. 20 MB
              </span>
            </label>
            <Input
              label="Título"
              name="titulo"
              value={nuevo.titulo}
              onChange={(e) => setNuevo({ ...nuevo, titulo: e.target.value })}
              placeholder="Título en Provisión Nacional"
            />
            <Input
              label="Descripción (opcional)"
              name="descripcion"
              value={nuevo.descripcion}
              onChange={(e) => setNuevo({ ...nuevo, descripcion: e.target.value })}
            />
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
                disabled={guardando || !nuevo.file}
                className="flex-1 rounded-xl bg-primary py-2.5 text-sm font-medium text-white hover:bg-primary-dark disabled:opacity-60"
              >
                {guardando ? 'Subiendo…' : 'Guardar'}
              </button>
            </div>
          </div>
        )}
      </Modal>
    </Card>
  )
}
