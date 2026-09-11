import { useState } from 'react'
import Button from '../ui/Button.jsx'

export default function GestionRegistros({ records, onChange }) {
  const [selected, setSelected] = useState([])
  const [query, setQuery] = useState('')
  const [trash, setTrash] = useState(false)
  const [busy, setBusy] = useState(false)
  const [error, setError] = useState('')
  const visible = records.filter(
    (r) =>
      !!r.deleted === trash &&
      `${r.payload.name || r.payload.title} ${r.payload.group || ''}`
        .toLocaleLowerCase('es')
        .includes(query.toLocaleLowerCase('es')),
  )
  const ids = visible.filter((r) => selected.includes(r.id)).map((r) => r.id)
  async function change() {
    setBusy(true)
    setError('')
    try {
      await onChange(ids, !trash)
      setSelected([])
    } catch (e) {
      setError(e.message)
    } finally {
      setBusy(false)
    }
  }
  return (
    <section className="rounded-xl bg-card border border-primary/20 p-4 space-y-3">
      <h2 className="font-semibold">Corregir un registro equivocado</h2>
      <p className="text-sm">
        Selecciona los registros que deseas quitar. Podrás recuperarlos en la papelera. Se conservan
        sus evaluaciones y archivos; los informes ya compartidos se retiran desde el portal
        familiar.
      </p>
      <div className="flex flex-wrap gap-3 items-center">
        <label className="text-sm">
          Buscar por nombre o curso
          <input
            className="block border rounded-lg p-2"
            value={query}
            onChange={(e) => setQuery(e.target.value)}
          />
        </label>
        <Button
          variant="secondary"
          disabled={busy}
          onClick={() => {
            setTrash(!trash)
            setSelected([])
          }}
        >
          {trash ? 'Volver a registros activos' : 'Abrir papelera'}
        </Button>
      </div>
      <p className="text-sm font-medium">
        {trash ? 'Papelera' : 'Registros activos'} · {visible.length}
      </p>
      <label className="flex gap-2 text-sm">
        <input
          type="checkbox"
          disabled={busy || !visible.length}
          checked={!!visible.length && ids.length === visible.length}
          onChange={(e) => setSelected(e.target.checked ? visible.map((r) => r.id) : [])}
        />
        Seleccionar todos los resultados
      </label>
      <div className="max-h-72 overflow-y-auto divide-y">
        {visible.map((r) => (
          <label key={r.id} className="flex gap-3 py-3 text-sm">
            <input
              type="checkbox"
              disabled={busy}
              checked={selected.includes(r.id)}
              onChange={(e) =>
                setSelected((previous) =>
                  e.target.checked ? [...previous, r.id] : previous.filter((id) => id !== r.id),
                )
              }
            />
            <span>
              {r.payload.name || r.payload.title}
              <span className="block text-slate-500">{r.payload.group || r.payload.filename}</span>
            </span>
          </label>
        ))}
      </div>
      {error && <p role="alert">{error}</p>}
      <Button disabled={!ids.length || busy} onClick={change}>
        {trash ? 'Restaurar' : 'Mover a la papelera'} ({ids.length})
      </Button>
    </section>
  )
}
