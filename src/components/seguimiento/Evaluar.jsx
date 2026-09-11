import { useState } from 'react'
import Button from '../ui/Button.jsx'
import Field from './Field.jsx'
import { DIMENSIONES, ESTADOS, validarEvidencia } from '../../lib/seguimiento/domain.js'
import { RUBRICA, NOTA_RUBRICA, ACTIVIDADES } from '../../lib/seguimiento/catalogo.js'

export default function Evaluar({ students, date, period, lessonId, onSave, evidence }) {
  const [draft, setDraft] = useState(
    evidence || {
      studentId: students[0]?.id || '',
      date,
      period,
      lessonId,
      purpose: 'diagnostica',
      domain: DIMENSIONES[0],
      activity: '',
      status: 'observado',
      protocol: 'Observación pedagógica v1',
      unit: '',
      value: '',
      context: '',
      adaptation: '',
      feedback: '',
      rubric: '',
      graded: false,
      gradeDimension: 'HACER',
      score: '',
      shareFamily: false,
    },
  )
  const [error, setError] = useState(''),
    [busy, setBusy] = useState(false)
  const change = (key) => (e) =>
    setDraft((d) => ({
      ...d,
      [key]: e.target.type === 'checkbox' ? e.target.checked : e.target.value,
    }))
  async function submit(e) {
    e.preventDefault()
    setError('')
    setBusy(true)
    try {
      const valid = {
        ...draft,
        score:
          draft.graded && draft.purpose === 'curricular' && draft.status === 'observado'
            ? draft.score
            : '',
        graded: draft.graded && draft.purpose === 'curricular' && draft.status === 'observado',
      }
      validarEvidencia(valid)
      if (valid.rubric === RUBRICA[3] && !valid.context.trim())
        throw new Error('Describe el otro contexto observado.')
      await onSave(valid, evidence?.id)
      if (!evidence) setDraft((d) => ({ ...d, value: '', score: '', feedback: '' }))
    } catch (err) {
      setError(err.message)
    } finally {
      setBusy(false)
    }
  }
  return (
    <form onSubmit={submit} className="rounded-2xl bg-card border border-primary/15 p-5 space-y-4">
      <h2 className="text-xl font-semibold">
        {evidence ? 'Corregir evidencia' : 'Registrar evaluación'}
      </h2>
      {!evidence && (
        <details className="rounded-lg bg-primary/5 p-3">
          <summary className="text-sm font-medium cursor-pointer">
            Preparar una observación inicial por ámbito
          </summary>
          <p className="text-xs my-2">
            Propuestas pedagógicas propias para explorar el punto de partida. No son baremos ni
            pruebas estandarizadas. Familiariza al estudiante con la tarea y registra el apoyo
            utilizado.
          </p>
          <div className="flex flex-wrap gap-2">
            {ACTIVIDADES.map((a) => (
              <Button
                type="button"
                variant="secondary"
                size="sm"
                key={a.domain}
                onClick={() =>
                  setDraft((d) => ({
                    ...d,
                    domain: a.domain,
                    activity: a.activity,
                    purpose: 'diagnostica',
                    protocol: `Observación pedagógica ${a.domain} v1`,
                    graded: false,
                    score: '',
                    context: '',
                    value: '',
                    unit: '',
                  }))
                }
              >
                {a.domain}
              </Button>
            ))}
          </div>
        </details>
      )}
      <div className="grid sm:grid-cols-2 lg:grid-cols-3 gap-3">
        <Field
          label="Estudiante"
          value={draft.studentId}
          options={[
            { value: '', label: 'Selecciona' },
            ...students.map((s) => ({ value: s.id, label: s.name })),
          ]}
          onChange={change('studentId')}
          required
        />
        <Field label="Fecha" type="date" value={draft.date} onChange={change('date')} required />
        <Field
          label="Finalidad"
          value={draft.purpose}
          options={[
            { value: 'diagnostica', label: 'Punto de partida / seguimiento' },
            { value: 'curricular', label: 'Aprendizaje curricular' },
          ]}
          onChange={change('purpose')}
        />
        <Field
          label="Ámbito"
          value={draft.domain}
          options={DIMENSIONES}
          onChange={change('domain')}
        />
        <Field label="Estado" value={draft.status} options={ESTADOS} onChange={change('status')} />
        <Field
          label="Valoración pedagógica"
          value={draft.rubric}
          options={['', ...RUBRICA]}
          onChange={change('rubric')}
        />
      </div>
      <Field
        label="Actividad y criterio observado"
        value={draft.activity}
        onChange={change('activity')}
        required
      />
      <div className="grid sm:grid-cols-3 gap-3">
        <Field
          label="Instrumento / protocolo y versión"
          value={draft.protocol}
          onChange={change('protocol')}
        />
        <Field
          label="Medida (opcional)"
          type="number"
          step="any"
          value={draft.value}
          onChange={change('value')}
        />
        <Field label="Unidad (cm, s, aciertos…)" value={draft.unit} onChange={change('unit')} />
      </div>
      <div className="grid sm:grid-cols-2 gap-3">
        <Field
          label="Condiciones / contexto de aplicación"
          value={draft.context}
          onChange={change('context')}
        />
        <Field
          label="Adaptación y apoyo utilizado"
          value={draft.adaptation}
          onChange={change('adaptation')}
          required={draft.status === 'adaptado'}
        />
      </div>
      <Field
        label="Devolución educativa"
        multiline
        value={draft.feedback}
        onChange={change('feedback')}
      />
      <p className="text-xs text-slate-500">{NOTA_RUBRICA}</p>
      {draft.purpose === 'curricular' && draft.status === 'observado' && (
        <div className="rounded-xl bg-primary/5 p-3 space-y-3">
          <label className="flex gap-2 text-sm">
            <input type="checkbox" checked={draft.graded} onChange={change('graded')} /> Incluir
            como evidencia para calificación
          </label>
          {draft.graded && (
            <div className="grid sm:grid-cols-2 gap-3">
              <Field
                label="Dimensión curricular"
                value={draft.gradeDimension}
                options={['SER', 'SABER', 'HACER', 'AUTO']}
                onChange={change('gradeDimension')}
              />
              <Field
                label="Resultado sobre 100 (AUTO: autoevaluación del estudiante)"
                type="number"
                min="0"
                max="100"
                step="0.01"
                value={draft.score}
                onChange={change('score')}
                required
              />
            </div>
          )}
          <p className="text-xs">
            La calificación usa las ponderaciones de Educación Regular del cuaderno. Las
            observaciones diagnósticas y las ausencias no generan notas.
          </p>
        </div>
      )}
      <label className="flex gap-2 text-sm">
        <input type="checkbox" checked={draft.shareFamily} onChange={change('shareFamily')} />{' '}
        Incluir esta devolución en el borrador de informe familiar
      </label>
      {error && (
        <p role="alert" className="text-danger">
          {error}
        </p>
      )}
      <Button type="submit" loading={busy}>
        Guardar evidencia{evidence ? ' corregida' : ''}
      </Button>
    </form>
  )
}
