import { useState } from 'react'
import Button from '../ui/Button.jsx'
import Field from './Field.jsx'
import { FORMATOS, leerDocumento, proponerDocumento } from '../../lib/seguimiento/importar.js'
import { guardarArchivo, leerArchivo } from '../../lib/seguimiento/store.js'
import { descargar } from '../../lib/seguimiento/exportar.js'

export default function DocumentosAgenda({ userId, documents, students, onSave, client }) {
  const [draft, setDraft] = useState(null),
    [original, setOriginal] = useState(null),
    [busy, setBusy] = useState(false),
    [message, setMessage] = useState(''),
    [error, setError] = useState('')
  async function read(file) {
    if (!file) return
    setBusy(true)
    setError('')
    try {
      const parsed = await leerDocumento(file, setMessage)
      setOriginal(file)
      setDraft({
        ...proponerDocumento(parsed.text),
        filename: file.name,
        studentId: '',
        completed: false,
      })
      setMessage('Revisa el texto y confirma si existe un plazo o reunión.')
    } catch (e) {
      setError(e.message)
    } finally {
      setBusy(false)
    }
  }
  return (
    <section className="space-y-4">
      <h2 className="text-xl font-semibold">Documentos y agenda</h2>
      <p className="text-sm">
        Una fecha extraída no se convierte automáticamente en una cita. Confirma su significado y
        destinatario.
      </p>
      <div className="grid sm:grid-cols-2 gap-3">
        <label>
          Cargar documento
          <input
            className="block text-sm"
            type="file"
            accept={FORMATOS}
            disabled={busy}
            onChange={(e) => {
              read(e.target.files[0])
              e.target.value = ''
            }}
          />
        </label>
        <label>
          Escanear documento
          <input
            className="block text-sm"
            type="file"
            accept="image/*"
            capture="environment"
            disabled={busy}
            onChange={(e) => {
              read(e.target.files[0])
              e.target.value = ''
            }}
          />
        </label>
      </div>
      <p role="status">{message}</p>
      {error && (
        <p role="alert" className="text-danger">
          {error}
        </p>
      )}
      {draft && (
        <form
          className="space-y-3 rounded-xl bg-card border border-primary/15 p-4"
          onSubmit={async (e) => {
            e.preventDefault()
            setBusy(true)
            try {
              const id = crypto.randomUUID()
              await guardarArchivo(userId, id, original)
              const { suggestedDates: _dates, ...payload } = draft
              await onSave('document', payload, id)
              setDraft(null)
              setMessage('Documento registrado. El original está disponible en este equipo.')
            } catch (err) {
              setError(err.message)
            } finally {
              setBusy(false)
            }
          }}
        >
          <Field
            label="Título / asunto"
            required
            value={draft.title}
            onChange={(e) => setDraft((d) => ({ ...d, title: e.target.value }))}
          />
          <div className="grid sm:grid-cols-2 gap-3">
            <Field
              label="Tipo"
              options={['citación', 'informe', 'memorándum', 'solicitud', 'otro']}
              value={draft.type}
              onChange={(e) => setDraft((d) => ({ ...d, type: e.target.value }))}
            />
            <Field
              label="Estudiante relacionado (opcional)"
              options={[
                { value: '', label: 'Documento institucional' },
                ...students.map((s) => ({ value: s.id, label: s.name })),
              ]}
              value={draft.studentId}
              onChange={(e) => setDraft((d) => ({ ...d, studentId: e.target.value }))}
            />
          </div>
          <Field
            label="Texto extraído, editable"
            multiline
            value={draft.text}
            onChange={(e) => setDraft((d) => ({ ...d, text: e.target.value }))}
          />
          <p className="text-sm">
            Fechas detectadas: {draft.suggestedDates.join(', ') || 'ninguna'}
          </p>
          <div className="grid sm:grid-cols-2 gap-3">
            <Field
              label="Fecha confirmada para agenda (opcional)"
              type="date"
              value={draft.dueDate}
              onChange={(e) => setDraft((d) => ({ ...d, dueDate: e.target.value }))}
            />
            <Field
              label="Acción pendiente / motivo de la fecha"
              value={draft.action || ''}
              required={!!draft.dueDate}
              onChange={(e) => setDraft((d) => ({ ...d, action: e.target.value }))}
            />
          </div>
          <Button type="submit" loading={busy}>
            Confirmar documento y agenda
          </Button>
          <Button
            type="button"
            variant="ghost"
            disabled={busy}
            onClick={() => {
              setDraft(null)
              setOriginal(null)
              setMessage('Escaneo descartado sin guardar.')
            }}
          >
            Descartar escaneo
          </Button>
        </form>
      )}
      {documents
        .toSorted((a, b) => (a.dueDate || '9999').localeCompare(b.dueDate || '9999'))
        .map((d) => (
          <article key={d.id} className="rounded-xl bg-card border border-primary/15 p-4 space-y-2">
            <h3 className="font-medium">{d.title}</h3>
            <p className="text-sm">
              {d.type} · {d.dueDate || 'Sin fecha de agenda'} ·{' '}
              {d.completed ? 'Atendido' : 'Pendiente'}
            </p>
            <p>{d.action}</p>
            <details>
              <summary className="cursor-pointer">Ver texto</summary>
              <p className="whitespace-pre-wrap text-sm">{d.text}</p>
            </details>
            <div className="flex gap-2">
              <Button
                variant="secondary"
                onClick={async () => {
                  try {
                    const f = await leerArchivo(userId, d.id, client)
                    if (f) descargar(f, d.filename)
                    else
                      setError(
                        'No se pudo recuperar el original. Sincroniza desde el equipo donde se escaneó y comprueba la conexión.',
                      )
                  } catch (err) {
                    setError(err.message)
                  }
                }}
              >
                Descargar original
              </Button>
              <Button
                variant="ghost"
                onClick={() => onSave('document', { ...d, completed: !d.completed }, d.id)}
              >
                {d.completed ? 'Reabrir' : 'Marcar atendido'}
              </Button>
            </div>
          </article>
        ))}
    </section>
  )
}
