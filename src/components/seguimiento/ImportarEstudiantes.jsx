import { useState } from 'react'
import Button from '../ui/Button.jsx'
import { FORMATOS, leerDocumento } from '../../lib/seguimiento/importar.js'
import { revisarEstudiantes } from '../../lib/seguimiento/domain.js'

export default function ImportarEstudiantes({ students, onImport }) {
  const [rows, setRows] = useState([]),
    [namesText, setNamesText] = useState(''),
    [busy, setBusy] = useState(false),
    [status, setStatus] = useState(''),
    [error, setError] = useState(''),
    [defaultGroup, setDefaultGroup] = useState('')
  const revisadas = revisarEstudiantes(
    rows.filter((r) => r.include !== false),
    students,
  )
  async function read(files) {
    setBusy(true)
    setError('')
    try {
      const result = []
      for (const file of files) {
        const parsed = await leerDocumento(file, setStatus)
        if (parsed.students.some((r) => r.requiresSelection)) {
          setNamesText((previous) => [previous, parsed.text].filter(Boolean).join('\n'))
          continue
        }
        result.push(
          ...parsed.students.map((r) => ({
            ...r,
            key: crypto.randomUUID(),
            source: file.name,
            include: true,
          })),
        )
      }
      setRows((prev) => [...prev, ...result])
      setStatus(
        `${result.length} filas extraídas. Revisa nombres, fechas y curso antes de guardar.`,
      )
    } catch (e) {
      setError(e.message)
    } finally {
      setBusy(false)
    }
  }
  function update(key, field, value) {
    setRows((prev) =>
      prev.map((r) => (r.key === key ? { ...r, [field]: value, confirmedDuplicate: false } : r)),
    )
  }
  async function confirm() {
    setBusy(true)
    setError('')
    try {
      if (!revisadas.length) throw new Error('Selecciona al menos un estudiante.')
      if (
        revisadas.some(
          (r) =>
            r.avisos.some((a) => !a.includes('repetido')) ||
            (r.avisos.length && !r.confirmedDuplicate),
        )
      )
        throw new Error('Corrige los datos y confirma los posibles duplicados antes de guardar.')
      if (revisadas.some((r) => r.rude && students.some((s) => s.rude === r.rude)))
        throw new Error('Un RUDE ya registrado no puede importarse otra vez. Desmarca esa fila.')
      const codes = revisadas.map((r) => r.rude).filter(Boolean)
      if (new Set(codes).size !== codes.length)
        throw new Error(
          'Hay un RUDE repetido dentro de esta lista. Desmarca o corrige la fila duplicada.',
        )
      await onImport(revisadas)
      setRows([])
      setStatus('Registro confirmado. Ya puedes generar las credenciales QR.')
    } catch (e) {
      setError(e.message)
    } finally {
      setBusy(false)
    }
  }
  return (
    <section className="space-y-4">
      <div className="rounded-2xl border border-primary/20 bg-card p-5 space-y-3">
        <h2 className="text-xl font-semibold">1. Cargar la lista de estudiantes</h2>
        <p className="text-sm text-slate-600">
          Carga una lista o fotografía sus páginas. El original se procesa en tu equipo. Revisa
          todas las filas antes de incorporarlas.
        </p>
        <div className="grid sm:grid-cols-2 gap-4">
          <label className="text-sm font-medium">
            Cargar Excel, CSV, PDF o Word (.docx)
            <input
              className="block w-full mt-2 text-sm"
              type="file"
              multiple
              accept={FORMATOS}
              disabled={busy}
              onChange={(e) => {
                read([...e.target.files])
                e.target.value = ''
              }}
            />
          </label>
          <label className="text-sm font-medium">
            Escanear página con la cámara
            <input
              className="block w-full mt-2 text-sm"
              type="file"
              accept="image/*"
              capture="environment"
              disabled={busy}
              onChange={(e) => {
                read([...e.target.files])
                e.target.value = ''
              }}
            />
          </label>
        </div>
        <p className="text-xs text-slate-500">
          Encabezados sugeridos: Nombre completo · Curso · Paralelo · Fecha de nacimiento · RUDE.
          Puedes añadir varias páginas. Word antiguo (.doc): conviértelo a .docx.
        </p>
        <Button
          variant="secondary"
          disabled={busy}
          onClick={() =>
            setRows((p) => [
              ...p,
              {
                key: crypto.randomUUID(),
                name: '',
                group: defaultGroup,
                birthDate: '',
                rude: '',
                include: true,
              },
            ])
          }
        >
          Añadir estudiante manualmente
        </Button>
      </div>
      <p role="status" className="text-sm">
        {busy ? 'Procesando… ' : ''}
        {status}
      </p>
      {error && (
        <p role="alert" className="text-danger">
          {error}
        </p>
      )}
      {namesText && (
        <section className="rounded-xl border border-primary/20 bg-card p-4 space-y-3">
          <h3 className="font-semibold">2. Dejar únicamente los nombres</h3>
          <p className="text-sm">
            No se reconoció una tabla de estudiantes. Borra títulos, sellos y otros textos. Deja un
            nombre completo por línea; todavía no se ha registrado a nadie.
          </p>
          <label className="block text-sm">
            Nombres para revisar
            <textarea
              className="block w-full border rounded-lg p-3 mt-2"
              rows={10}
              value={namesText}
              onChange={(e) => setNamesText(e.target.value)}
            />
          </label>
          <Button
            onClick={() => {
              setRows((previous) => [
                ...previous,
                ...namesText
                  .split(/\r?\n/)
                  .map((name) => name.trim().replace(/^\d+[.)\s-]+/, ''))
                  .filter(Boolean)
                  .map((name) => ({
                    key: crypto.randomUUID(),
                    name,
                    group: defaultGroup,
                    include: true,
                  })),
              ])
              setNamesText('')
            }}
          >
            Crear filas para revisar
          </Button>
          <Button
            variant="ghost"
            onClick={() => {
              setNamesText('')
              setStatus('Escaneo descartado.')
            }}
          >
            Descartar texto escaneado
          </Button>
        </section>
      )}
      {rows.length > 0 && (
        <>
          <h3 className="font-semibold">3. Revisar y guardar</h3>
          <Button
            variant="secondary"
            disabled={busy}
            onClick={() => {
              setRows([])
              setStatus('Borrador descartado. No se incorporaron estudiantes.')
            }}
          >
            Descartar toda la lista sin guardar
          </Button>
          <div className="flex gap-3 items-end flex-wrap">
            <label className="text-sm">
              Curso y paralelo para esta lista
              <input
                className="block rounded-lg border border-primary/20 bg-card px-3 py-2"
                value={defaultGroup}
                placeholder="4.º A"
                onChange={(e) => setDefaultGroup(e.target.value)}
              />
            </label>
            <Button
              variant="secondary"
              onClick={() => setRows((p) => p.map((r) => ({ ...r, group: defaultGroup })))}
            >
              Aplicar curso a las filas
            </Button>
          </div>
          <div className="overflow-x-auto rounded-xl border border-primary/15">
            <table className="w-full text-sm">
              <thead className="bg-primary/5">
                <tr>
                  {['Incluir', 'Nombre completo', 'Curso', 'Nacimiento', 'RUDE', 'Revisión'].map(
                    (s) => (
                      <th className="p-3 text-left" key={s}>
                        {s}
                      </th>
                    ),
                  )}
                </tr>
              </thead>
              <tbody>
                {rows.map((r) => {
                  const check = revisadas.find((v) => v.key === r.key)
                  return (
                    <tr key={r.key} className="border-t border-primary/10">
                      <td className="p-2">
                        <input
                          type="checkbox"
                          aria-label={`Incluir ${r.name || 'fila'}`}
                          checked={r.include !== false}
                          onChange={(e) => update(r.key, 'include', e.target.checked)}
                        />
                      </td>
                      {['name', 'group', 'birthDate', 'rude'].map((field) => (
                        <td className="p-2" key={field}>
                          <input
                            className="min-w-32 rounded-lg border border-primary/20 bg-card px-3 py-2"
                            aria-label={`${field} ${r.name}`}
                            type={field === 'birthDate' ? 'date' : 'text'}
                            value={r[field] || ''}
                            onChange={(e) => update(r.key, field, e.target.value)}
                          />
                        </td>
                      ))}
                      <td className="p-2 min-w-52">
                        <p>{check?.avisos.join('. ') || 'Revisar antes de confirmar'}</p>
                        {check?.avisos.some((a) => a.includes('repetido')) && (
                          <label className="block">
                            <input
                              type="checkbox"
                              checked={r.confirmedDuplicate || false}
                              onChange={(e) =>
                                setRows((p) =>
                                  p.map((v) =>
                                    v.key === r.key
                                      ? { ...v, confirmedDuplicate: e.target.checked }
                                      : v,
                                  ),
                                )
                              }
                            />{' '}
                            Confirmo que es otra persona
                          </label>
                        )}
                      </td>
                    </tr>
                  )
                })}
              </tbody>
            </table>
          </div>
          <Button disabled={busy} onClick={confirm}>
            Confirmar e incorporar {revisadas.length} estudiantes
          </Button>
        </>
      )}
    </section>
  )
}
