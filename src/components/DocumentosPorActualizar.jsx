import { useState } from 'react'

const ddmm = (iso) => (iso ? `${String(iso).slice(8, 10)}/${String(iso).slice(5, 7)}` : '')

/**
 * Los documentos ya descargados cuyo PDC cambió después (ver
 * lib/documentosVinculados.js), con un botón para volver a bajarlos y otro
 * para olvidarlos.
 */
export default function DocumentosPorActualizar({ documentos = [], onDescargar, onOlvidar }) {
  const [bajando, setBajando] = useState(null)
  if (!documentos.length) return null
  const bajar = async (d) => {
    setBajando(d.clave)
    try {
      await onDescargar(d)
    } finally {
      setBajando(null)
    }
  }
  return (
    <div role="alert" className="mb-4 rounded-xl border border-accent/60 bg-accent-soft/40 p-3">
      <p className="text-sm font-semibold text-slate-800">
        📄{' '}
        {documentos.length === 1
          ? '1 documento que descargaste quedó viejo'
          : `${documentos.length} documentos que descargaste quedaron viejos`}
      </p>
      <p className="text-xs text-slate-600">
        Sus PDC cambiaron después de descargarlos. Si ya los imprimiste, bájalos de nuevo.
      </p>
      <ul className="mt-2 space-y-1.5">
        {documentos.map((d) => (
          <li key={d.clave} className="rounded-lg bg-card p-2 text-xs text-slate-700">
            <p>
              <strong>{d.etiqueta}</strong>{' '}
              <span className="text-slate-500">· descargado el {ddmm(d.fecha)}</span>
            </p>
            <p className="text-slate-600">{d.cambios.map((c) => c.motivo).join(' · ')}</p>
            <div className="mt-1.5 flex flex-wrap gap-1.5">
              <button
                type="button"
                disabled={Boolean(bajando)}
                onClick={() => bajar(d)}
                className="rounded-md bg-primary px-2.5 py-1 font-semibold text-white disabled:opacity-60"
              >
                {bajando === d.clave ? 'Preparando…' : 'Descargar de nuevo'}
              </button>
              <button
                type="button"
                onClick={() => onOlvidar(d)}
                className="rounded-md border border-border px-2.5 py-1 text-slate-600"
              >
                Ya no lo necesito
              </button>
            </div>
          </li>
        ))}
      </ul>
    </div>
  )
}
