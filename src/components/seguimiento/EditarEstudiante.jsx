import { useState } from 'react'
import Field from './Field.jsx'
import Button from '../ui/Button.jsx'
import { revisarEstudiantes } from '../../lib/seguimiento/domain.js'
export default function EditarEstudiante({ student, students, onSave, onClose }) {
  const [draft, setDraft] = useState(student),
    [error, setError] = useState(''),
    [busy, setBusy] = useState(false)
  return (
    <form
      className="rounded-xl border border-primary/20 bg-card p-4 space-y-3"
      onSubmit={async (e) => {
        e.preventDefault()
        setBusy(true)
        setError('')
        try {
          const [checked] = revisarEstudiantes(
            [draft],
            students.filter((s) => s.id !== draft.id),
          )
          const hardErrors = checked.avisos.filter((v) => !v.startsWith('Nombre repetido'))
          if (hardErrors.length) throw new Error(hardErrors.join('. '))
          await onSave('student', draft, draft.id)
          onClose()
        } catch (err) {
          setError(err.message)
        } finally {
          setBusy(false)
        }
      }}
    >
      <h3 className="font-semibold">Corregir registro de estudiante</h3>
      <div className="grid sm:grid-cols-2 gap-3">
        {[
          ['name', 'Nombre completo'],
          ['group', 'Curso y paralelo'],
          ['birthDate', 'Fecha de nacimiento'],
          ['rude', 'RUDE (opcional)'],
        ].map(([field, label]) => (
          <Field
            key={field}
            label={label}
            type={field === 'birthDate' ? 'date' : 'text'}
            value={draft[field] || ''}
            required={field === 'name' || field === 'group'}
            onChange={(e) => setDraft((d) => ({ ...d, [field]: e.target.value }))}
          />
        ))}
      </div>
      <label className="flex gap-2 text-sm">
        <input
          type="checkbox"
          onChange={(e) =>
            setDraft((d) => ({
              ...d,
              qrToken: e.target.checked ? crypto.randomUUID() : student.qrToken,
            }))
          }
        />{' '}
        Reemplazar la credencial QR extraviada. La anterior dejará de funcionar en este registro;
        sincroniza los otros equipos.
      </label>
      <p className="text-xs">
        La identidad y las evidencias del estudiante se conservan al corregir sus datos.
      </p>
      {error && (
        <p role="alert" className="text-danger">
          {error}
        </p>
      )}
      <div className="flex gap-2">
        <Button type="submit" loading={busy}>
          Guardar corrección
        </Button>
        <Button type="button" variant="secondary" onClick={onClose}>
          Cancelar
        </Button>
      </div>
    </form>
  )
}
