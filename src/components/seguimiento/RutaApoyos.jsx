import { useState } from 'react'
import Button from '../ui/Button.jsx'
import Field from './Field.jsx'
import { PorcentajeRegistro } from './GraficosAvance.jsx'
import {
  proponerApoyos,
  aprobarApoyo,
  registrarRevision,
} from '../../lib/seguimiento/rutaApoyos.js'

export default function RutaApoyos({ record, student, lessons, goals, onSave }) {
  const [draft, setDraft] = useState(null)
  const [busy, setBusy] = useState(false)
  const [error, setError] = useState('')
  const [message, setMessage] = useState('')
  const suggestions = proponerApoyos(record)
  const classes = lessons
    .filter(
      (l) =>
        l.group === student.group &&
        l.period === record.period &&
        l.date >= record.date &&
        !l.closedAt,
    )
    .toSorted((a, b) => a.date.localeCompare(b.date))
  const linked = goals.filter((g) => g.sourceAssessmentId === record.id)
  return (
    <section className="aula-panel space-y-4">
      <p className="aula-eyebrow">DEL PUNTO DE PARTIDA A LA PRÓXIMA CLASE</p>
      <h3 className="text-xl font-semibold">Apoyos para probar en clase</h3>
      <PorcentajeRegistro
        label="Apoyos activos con revisión"
        count={linked.filter((g) => !g.withdrawn && g.reviews?.length).length}
        total={linked.filter((g) => !g.withdrawn).length}
      />
      <p>
        Revisa una propuesta y ajústala al objetivo de tu PDC. Se añadirá como apoyo individual; el
        contenido del plan se conserva. Son sugerencias educativas, no tratamientos.
      </p>
      {!suggestions.length && (
        <p>
          No hay propuestas para estos resultados. Los ítems sin observar no se interpretan como
          dificultades; puedes completar su observación en otra aplicación.
        </p>
      )}
      {suggestions.map((s) => (
        <article className="border-t pt-3 space-y-2" key={s.sourceItemId}>
          <p>
            <strong>Origen:</strong> {s.baseline}
          </p>
          <p>
            <strong>Apoyo posible:</strong> {s.support}
          </p>
          <Button
            variant="secondary"
            disabled={busy || !!draft}
            onClick={() => {
              setDraft(s)
              setError('')
              setMessage('')
            }}
          >
            Revisar propuesta:{' '}
            {record.motorSnapshot.items.find((i) => i.id === s.sourceItemId).name}
          </Button>
        </article>
      ))}
      {draft && (
        <form
          className="space-y-3 border-t pt-4"
          onSubmit={async (e) => {
            e.preventDefault()
            setBusy(true)
            setError('')
            try {
              await onSave(
                'goal',
                aprobarApoyo(
                  draft,
                  classes.find((l) => l.id === draft.lessonId),
                  student,
                  goals,
                ),
              )
              setDraft(null)
              setMessage('Apoyo añadido. Lo encontrarás en la actividad de esa clase.')
            } catch (err) {
              setError(err.message)
            } finally {
              setBusy(false)
            }
          }}
        >
          <fieldset disabled={busy} className="space-y-3">
            <legend className="font-semibold">Tu propuesta revisada</legend>
            <p className="text-sm">
              Observación del {draft.sourceDate} · {draft.sourceVersion}. Condiciones:{' '}
              {draft.sourceContext}. Ayudas registradas:{' '}
              {draft.sourceAdaptations || 'Sin consignar'}.
            </p>
            {draft.sourceNote && <p>{draft.sourceNote}</p>}
            {[
              ['objective', 'Objetivo individual'],
              ['activity', 'Actividad que incorporaré'],
              ['support', 'Apoyo que probaré'],
              ['reviewCriterion', 'Qué observaré para revisar el apoyo'],
            ].map(([key, label]) => (
              <Field
                key={key}
                label={label}
                multiline
                required
                value={draft[key]}
                onChange={(e) => setDraft({ ...draft, [key]: e.target.value })}
              />
            ))}
            <Field
              label="Clase donde probaré el apoyo"
              required
              value={draft.lessonId}
              options={[
                { value: '', label: 'Seleccionar clase' },
                ...classes.map((l) => ({
                  value: l.id,
                  label: `${l.date} · ${l.content || l.learningObjective || 'Clase preparada'}`,
                })),
              ]}
              onChange={(e) => setDraft({ ...draft, lessonId: e.target.value })}
            />
            {!classes.length && (
              <p>
                Prepara una actividad o carga tus PDC en «Organizar el trimestre» y vuelve a esta
                evaluación guardada.
              </p>
            )}
            <Field
              label="Fecha para revisar este apoyo"
              required
              type="date"
              value={draft.reviewDate}
              onChange={(e) => setDraft({ ...draft, reviewDate: e.target.value })}
            />
            <Button type="submit">Aprobar y añadir a la clase</Button>
            <Button type="button" variant="ghost" onClick={() => setDraft(null)}>
              Cancelar propuesta
            </Button>
          </fieldset>
        </form>
      )}
      {linked.map((g) => (
        <article key={g.id} className="border-t pt-3">
          <strong>{g.objective}</strong>
          <p>
            Clase: {g.lessonDate} · Revisar: {g.reviewDate} ·{' '}
            {g.withdrawn ? 'Retirado' : 'Aprobado por el docente'}
          </p>
          <p>{g.reviews?.length || 0} revisiones registradas</p>
          {!g.withdrawn && (
            <Button
              variant="ghost"
              disabled={busy}
              onClick={async () => {
                setBusy(true)
                setError('')
                try {
                  await onSave('goal', { ...g, withdrawn: true }, g.id)
                } catch (e) {
                  setError(e.message)
                } finally {
                  setBusy(false)
                }
              }}
            >
              Retirar este apoyo de la clase
            </Button>
          )}
        </article>
      ))}
      {message && <p role="status">{message}</p>}
      {error && <p role="alert">{error}</p>}
    </section>
  )
}

export function ApoyosClase({ lesson, goals, students, onSave }) {
  const linked = goals.filter((g) => g.lessonId === lesson?.id && g.approvedAt && !g.withdrawn)
  if (!linked.length) return null
  return (
    <section className="space-y-4">
      <h3 className="text-xl font-semibold">Apoyos individuales de esta clase</h3>
      <PorcentajeRegistro
        label="Apoyos de esta clase revisados"
        count={linked.filter((g) => g.reviews?.length).length}
        total={linked.length}
      />
      <p>
        Comprueba las condiciones actuales antes de aplicar cada apoyo. Registrar que ayudó no marca
        automáticamente el objetivo como alcanzado.
      </p>
      {linked.map((goal) => (
        <RevisionApoyo
          key={goal.id}
          goal={goal}
          name={students.find((s) => s.id === goal.studentId)?.name || 'Estudiante'}
          onSave={onSave}
        />
      ))}
    </section>
  )
}

function RevisionApoyo({ goal, name, onSave }) {
  const [draft, setDraft] = useState({
    date: goal.lessonDate,
    result: '',
    conditions: '',
    observation: '',
  })
  const [busy, setBusy] = useState(false)
  const [error, setError] = useState('')
  return (
    <article className="aula-panel space-y-3 min-w-0">
      <h4 className="font-semibold">
        {name} · {goal.objective}
      </h4>
      <p>{goal.activity}</p>
      <p>
        <strong>Apoyo acordado:</strong> {goal.support}
      </p>
      <p>
        <strong>Qué observar:</strong> {goal.reviewCriterion}
      </p>
      <details>
        <summary>Observación de origen y condiciones</summary>
        <p>
          {goal.sourceDate}: {goal.baseline}
        </p>
        <p>
          {goal.sourceContext} · {goal.sourceAdaptations}
        </p>
      </details>
      <details>
        <summary>Registrar cómo resultó el apoyo</summary>
        <form
          className="space-y-3 mt-3"
          onSubmit={async (e) => {
            e.preventDefault()
            setBusy(true)
            setError('')
            try {
              await onSave('goal', registrarRevision(goal, draft), goal.id)
              setDraft({ ...draft, result: '', observation: '', conditions: '' })
            } catch (err) {
              setError(err.message)
            } finally {
              setBusy(false)
            }
          }}
        >
          <fieldset disabled={busy} className="space-y-3">
            <Field
              label={`Fecha de revisión de ${name}`}
              type="date"
              required
              value={draft.date}
              onChange={(e) => setDraft({ ...draft, date: e.target.value })}
            />
            <Field
              label={`Resultado del apoyo para ${name}`}
              required
              value={draft.result}
              options={['', 'Ayudó', 'Ayudó en parte', 'Necesita ajustes', 'No se pudo observar']}
              onChange={(e) => setDraft({ ...draft, result: e.target.value })}
            />
            <Field
              label={`Condiciones y ayudas utilizadas para ${name}`}
              multiline
              required
              value={draft.conditions}
              onChange={(e) => setDraft({ ...draft, conditions: e.target.value })}
            />
            <Field
              label={`Qué observé y qué ajustaré para ${name}`}
              multiline
              required
              value={draft.observation}
              onChange={(e) => setDraft({ ...draft, observation: e.target.value })}
            />
            <Button type="submit">Guardar revisión del apoyo</Button>
          </fieldset>
          {error && <p role="alert">{error}</p>}
        </form>
      </details>
      {(goal.reviews || []).map((r) => (
        <p key={r.id} role="status">
          <strong>
            {r.date} · {r.result}
          </strong>
          <br />
          {r.observation}
          <br />
          Condiciones: {r.conditions}
        </p>
      ))}
    </article>
  )
}
