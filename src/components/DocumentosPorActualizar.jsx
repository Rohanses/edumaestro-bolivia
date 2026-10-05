import { useState } from 'react'

const ddmm = (iso) => (iso ? `${String(iso).slice(8, 10)}/${String(iso).slice(5, 7)}` : '')
// Entre descarga y descarga: el celular junta las que salen de golpe y a veces
// deja pasar sólo la primera.
const PAUSA_MS = 1200
const esperar = (ms) => new Promise((r) => setTimeout(r, ms))

/**
 * Los documentos ya descargados cuyo PDC cambió después (ver
 * lib/documentosVinculados.js), con un botón para volver a bajarlos, otro para
 * bajarlos TODOS de una vez (05-10-2026: «un botón para forzar esa
 * actualización») y otro para olvidarlos.
 */
export default function DocumentosPorActualizar({ documentos = [], onDescargar, onOlvidar }) {
  const [bajando, setBajando] = useState(null)
  const [todos, setTodos] = useState(null)
  if (!documentos.length) return null
  const ocupado = Boolean(bajando || todos)
  const bajar = async (d) => {
    setBajando(d.clave)
    try {
      await onDescargar(d)
    } finally {
      setBajando(null)
    }
  }
  const bajarTodos = async () => {
    // Sin releer los PDC aquí: el cuaderno ya los relee al abrirse y al volver
    // a la pestaña, y esta función guarda los de cuando se pintó el aviso.
    const lista = [...documentos]
    try {
      for (const [i, d] of lista.entries()) {
        setTodos({ hecho: i + 1, total: lista.length })
        setBajando(d.clave)
        await onDescargar(d)
        if (i < lista.length - 1) await esperar(PAUSA_MS)
      }
    } finally {
      setBajando(null)
      setTodos(null)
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
        Sus PDC cambiaron después de descargarlos. Si ya los imprimiste, bájalos de nuevo: salen con
        los PDC de hoy.
      </p>
      {documentos.length > 1 ? (
        <button
          type="button"
          disabled={ocupado}
          onClick={bajarTodos}
          className="mt-2 w-full rounded-lg bg-primary px-3 py-2 text-sm font-semibold text-white disabled:opacity-60 sm:w-auto"
        >
          {todos
            ? `Actualizando ${todos.hecho} de ${todos.total}…`
            : `Actualizar los ${documentos.length} de una vez`}
        </button>
      ) : null}
      {todos ? (
        <p className="mt-1 text-[11px] text-slate-500">
          Si el celular pregunta si permites varias descargas, dile que sí.
        </p>
      ) : null}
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
                disabled={ocupado}
                onClick={() => bajar(d)}
                className="rounded-md bg-primary px-2.5 py-1 font-semibold text-white disabled:opacity-60"
              >
                {bajando === d.clave ? 'Preparando…' : 'Descargar de nuevo'}
              </button>
              <button
                type="button"
                disabled={ocupado}
                onClick={() => onOlvidar(d)}
                className="rounded-md border border-border px-2.5 py-1 text-slate-600 disabled:opacity-60"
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
