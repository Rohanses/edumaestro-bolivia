import { useState } from 'react'
import Button from '../ui/Button.jsx'
import Field from './Field.jsx'
import { exportarGuia } from '../../lib/seguimiento/exportar.js'
import { areasDelPlan, desdePlan } from '../../lib/seguimiento/concrecion.js'

export default function Concrecion({ group, date, period, lessons, onSave, client }) {
  const [pdcs, setPdcs] = useState([]),
    [error, setError] = useState(''),
    [busy, setBusy] = useState(false)
  const [draft, setDraft] = useState(() => ({
    group,
    date,
    period,
    pdcId: '',
    objective: '',
    content: '',
    practica: '',
    teoria: '',
    valoracion: '',
    produccion: '',
    evidence: '',
    adaptations: '',
    reflection: '',
    ...lessons.find((lesson) => lesson.date === date && lesson.period === period),
  }))
  async function load() {
    setBusy(true)
    setError('')
    const { data, error } = await client
      .from('pdcs')
      .select(
        'id,grado,area,objetivo_aprendizaje,pdc_areas,semanas,criterios,formato_salida,created_at',
      )
      .order('created_at', { ascending: false })
      .limit(100)
    if (error) setError('No se pudieron cargar tus PDC. Puedes completar la guía manualmente.')
    else setPdcs(data || [])
    setBusy(false)
  }
  function selectPdc(id, areaIndex = 0, weekIndex = 0) {
    const p = pdcs.find((v) => v.id === id)
    if (p)
      setDraft((d) => ({
        group: d.group,
        date: d.date,
        period: d.period,
        ...desdePlan(p, areaIndex, weekIndex),
      }))
  }
  const selectedPdc = pdcs.find((p) => p.id === draft.pdcId),
    areas = areasDelPlan(selectedPdc),
    weeks = areas[draft.areaIndex || 0]?.semanas || []
  return (
    <section className="space-y-4">
      <h2 className="text-xl font-semibold">Guía de concreción y registro de clase</h2>
      <p className="text-sm">
        Conserva el objetivo del PDC y concreta lo enseñado, la evidencia y los apoyos. La reflexión
        se completa después de la clase.
      </p>
      <Button variant="secondary" loading={busy} onClick={load}>
        Consultar mis PDC guardados
      </Button>
      <form
        className="rounded-xl bg-card border border-primary/15 p-4 space-y-3"
        onSubmit={async (e) => {
          e.preventDefault()
          setBusy(true)
          try {
            const saved = await onSave('lesson', draft, draft.id)
            setDraft((d) => ({ ...d, id: saved.id }))
            setError('')
          } catch (err) {
            setError(err.message)
          } finally {
            setBusy(false)
          }
        }}
      >
        {pdcs.length > 0 && (
          <Field
            label="PDC de origen"
            value={draft.pdcId}
            options={[
              { value: '', label: 'Seleccionar' },
              ...pdcs.map((p) => ({
                value: p.id,
                label: `${p.grado || ''} · ${p.area || 'PDC'} · ${p.created_at?.slice(0, 10)}`,
              })),
            ]}
            onChange={(e) => selectPdc(e.target.value)}
          />
        )}
        {areas.length > 0 && (
          <div className="grid sm:grid-cols-2 gap-3">
            <Field
              label="Área del PDC"
              options={areas.map((a, i) => ({ value: i, label: a.area || `Área ${i + 1}` }))}
              value={draft.areaIndex || 0}
              onChange={(e) => selectPdc(draft.pdcId, Number(e.target.value), 0)}
            />
            <Field
              label="Semana del PDC"
              options={weeks.map((_, i) => ({ value: i, label: `Semana ${i + 1}` }))}
              value={draft.weekIndex || 0}
              onChange={(e) => selectPdc(draft.pdcId, draft.areaIndex || 0, Number(e.target.value))}
            />
          </div>
        )}
        {(draft.sourceMoments || draft.sourceCriteria) && (
          <details className="text-sm rounded-lg bg-primary/5 p-3">
            <summary className="cursor-pointer">
              Consultar momentos y criterios del PDC de origen
            </summary>
            <p className="whitespace-pre-wrap mt-2">{draft.sourceMoments}</p>
            <p className="whitespace-pre-wrap mt-2">{draft.sourceCriteria}</p>
            <p className="mt-2">
              Distribuye las actividades en los campos correspondientes. Cambiar de PDC o semana
              inicia una nueva guía.
            </p>
          </details>
        )}
        <div className="grid sm:grid-cols-2 gap-3">
          <Field
            label="Curso"
            required
            value={draft.group}
            onChange={(e) => setDraft((d) => ({ ...d, group: e.target.value }))}
          />
          <Field
            label="Fecha"
            type="date"
            required
            value={draft.date}
            onChange={(e) => setDraft((d) => ({ ...d, date: e.target.value }))}
          />
        </div>
        {[
          ['objective', 'Objetivo holístico del PDC (conservar literalmente)'],
          ['learningObjective', 'Objetivo de aprendizaje'],
          ['content', 'Contenido'],
          ['practica', 'Práctica · actividad y organización'],
          ['teoria', 'Teoría · comprensión y diálogo'],
          ['valoracion', 'Valoración · reflexión'],
          ['produccion', 'Producción · aplicación'],
          ['evidence', 'Evidencia y criterio de evaluación'],
          ['adaptations', 'Adaptaciones, materiales y seguridad'],
          ['reflection', 'Registro de lo realizado y ajustes para la próxima clase'],
        ].map(([key, label]) => (
          <Field
            key={key}
            label={label}
            multiline
            value={draft[key] || ''}
            required={['objective', 'content', 'evidence'].includes(key)}
            onChange={(e) => setDraft((d) => ({ ...d, [key]: e.target.value }))}
          />
        ))}
        <div className="flex gap-3">
          <Button type="submit" loading={busy}>
            Guardar en el cuaderno
          </Button>
          <Button type="button" variant="secondary" onClick={() => exportarGuia(draft)}>
            Descargar guía Word
          </Button>
        </div>
      </form>
      {error && (
        <p role="alert" className="text-danger">
          {error}
        </p>
      )}
      {lessons.map((l) => (
        <div key={l.id} className="flex justify-between gap-3 border-t border-primary/15 py-3">
          <p>
            {l.date} · {l.content}
          </p>
          <Button variant="ghost" onClick={() => setDraft(l)}>
            Abrir y completar
          </Button>
        </div>
      ))}
    </section>
  )
}
