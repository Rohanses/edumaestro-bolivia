import { useState } from 'react'
import Button from '../ui/Button.jsx'
import Field from './Field.jsx'
import {
  MOTORES,
  SITUACIONES,
  AVISO_INICIAL,
  registroInicial,
  resumirInicial,
} from '../../lib/seguimiento/evaluacionInicial.js'
import { REFERENCIAS } from '../../lib/seguimiento/catalogo.js'
import { exportarInicial } from '../../lib/seguimiento/informeInicial.js'
import RutaApoyos from './RutaApoyos.jsx'
import { GraficoEvaluacion } from './GraficosAvance.jsx'
import GuiaEjercicio from './GuiaEjercicio.jsx'

export default function EvaluacionInicial({
  students,
  date,
  period,
  evidence,
  lessons,
  goals,
  onSave,
}) {
  const [studentId, setStudentId] = useState(students[0]?.id || '')
  const [motorId, setMotorId] = useState(MOTORES[0].id)
  const [session, setSession] = useState(null)
  const [draft, setDraft] = useState({
    date,
    context: '',
    answers: {},
    teacher: '',
    summary: '',
    followUp: 'Observar nuevamente',
    reviewDate: '',
    adaptations: '',
  })
  const [busy, setBusy] = useState(false)
  const [message, setMessage] = useState('')
  const [error, setError] = useState('')
  const [dirty, setDirty] = useState(false)
  const motor = session?.motorSnapshot || MOTORES.find((m) => m.id === motorId)
  const student = students.find((s) => s.id === studentId)
  const progress = resumirInicial(draft, motor)
  const history = evidence
    .filter(
      (e) => e.assessmentType === 'inicial' && e.studentId === studentId && e.motorId === motorId,
    )
    .toSorted((a, b) => b.date.localeCompare(a.date))
  function change(field, value) {
    if (busy) return
    setDirty(true)
    setDraft((d) => ({ ...d, [field]: value }))
    setMessage('')
  }
  function reset() {
    setSession(null)
    setDraft({
      date,
      context: '',
      answers: {},
      teacher: '',
      summary: '',
      followUp: 'Observar nuevamente',
      reviewDate: '',
      adaptations: '',
    })
    setDirty(false)
    setMessage('')
    setError('')
  }
  async function save(complete) {
    setBusy(true)
    setError('')
    try {
      const payload = registroInicial(
        { ...draft, studentId, period: session?.period || period },
        motor,
        complete,
      )
      const saved = await onSave('evidence', payload, session?.id)
      setSession(saved.payload)
      setDirty(false)
      setMessage(
        complete
          ? 'Registro finalizado. Revisa el informe antes de compartirlo.'
          : 'Borrador guardado. Puedes continuarlo después.',
      )
    } catch (e) {
      setError(e.message)
    } finally {
      setBusy(false)
    }
  }
  return (
    <section className="space-y-5">
      <div className="aula-panel space-y-4">
        <p className="aula-eyebrow">CONOCER EL PUNTO DE PARTIDA</p>
        <h2 className="text-2xl font-semibold">Evaluación inicial</h2>
        <p>
          Elige al estudiante y el ámbito. Demuestra la tarea, comprueba que la comprende y registra
          únicamente lo que observas.
        </p>
        <div className="grid sm:grid-cols-2 gap-4">
          <Field
            label="Estudiante de la evaluación inicial"
            disabled={dirty || busy}
            value={studentId}
            options={students.map((s) => ({ value: s.id, label: s.name }))}
            onChange={(e) => {
              reset()
              setStudentId(e.target.value)
            }}
          />
          <Field
            label="Prueba educativa"
            disabled={dirty || busy}
            value={motorId}
            options={MOTORES.map((m) => ({ value: m.id, label: m.name }))}
            onChange={(e) => {
              reset()
              setMotorId(e.target.value)
            }}
          />
        </div>
        <p className="aula-note">
          {AVISO_INICIAL} Propuesta de uso docente para 7–13 años; no es una referencia normativa
          por edad.
        </p>
        <p className="text-sm">
          <strong>Materiales:</strong> {motor.materials}
        </p>
        <p className="text-sm">
          Mantén las ayudas habituales, ofrece pausas y adapta la comunicación. No fuerces una
          actividad que no sea accesible. Detén la tarea ante dolor o malestar. Puedes completar
          este registro en varias sesiones, dejando anotadas las fechas.
        </p>
        {dirty && (
          <div>
            <p role="status">
              Tienes cambios sin guardar. Guarda el borrador antes de cambiar de estudiante o
              prueba.
            </p>
            <Button variant="ghost" disabled={busy} onClick={reset}>
              Descartar cambios sin guardar
            </Button>
          </div>
        )}
        {history.length > 0 && (
          <details>
            <summary>Retomar o consultar evaluaciones guardadas ({history.length})</summary>
            <div className="space-y-2 mt-3">
              {history.map((e) => (
                <Button
                  key={e.id}
                  variant="secondary"
                  disabled={dirty || busy}
                  onClick={() => {
                    setSession(e)
                    setDraft(e)
                    setMessage('')
                    setError('')
                  }}
                >
                  {e.date} · {e.assessmentComplete ? 'Finalizada' : 'Borrador'}
                </Button>
              ))}
            </div>
          </details>
        )}
        <Button variant="ghost" disabled={dirty || busy} onClick={reset}>
          Nueva aplicación de esta prueba
        </Button>
      </div>
      <div className="aula-panel space-y-4">
        <div className="grid sm:grid-cols-2 gap-3">
          <Field
            label="Fecha de evaluación"
            type="date"
            value={draft.date}
            onChange={(e) => change('date', e.target.value)}
          />
          <Field
            label="Docente que observa"
            value={draft.teacher}
            onChange={(e) => change('teacher', e.target.value)}
          />
        </div>
        <Field
          label="Condiciones de aplicación"
          multiline
          value={draft.context}
          onChange={(e) => change('context', e.target.value)}
          placeholder="Lugar, espacio, distancias, material, demostración, comprensión de consignas y oportunidades observadas."
        />
        <Field
          label="Apoyos y adaptaciones utilizados"
          multiline
          value={draft.adaptations}
          onChange={(e) => change('adaptations', e.target.value)}
          placeholder="Ayudas habituales, comunicación visual, pausas, acompañamiento…"
        />
        <div role="status" className="aula-note">
          {progress.answered} de {progress.total} ítems registrados · {progress.observed} observados
          · {progress.notObserved} con otro motivo. Completar el formulario no equivale a haber
          observado todas las tareas.
        </div>
        <GraficoEvaluacion draft={draft} motor={motor} />
      </div>
      {motor.items.map((item, index) => (
        <fieldset key={item.id} className="aula-panel space-y-3">
          <legend className="font-semibold px-2">
            {index + 1}. {item.name}
          </legend>
          <p>{item.task}</p>
          <GuiaEjercicio item={item} />
          <div className="initial-options">
            {[...item.levels, ...SITUACIONES].map((level) => (
              <label
                key={level.id}
                className={draft.answers[item.id]?.level === level.id ? 'selected' : ''}
              >
                <input
                  type="radio"
                  name={item.id}
                  value={level.id}
                  checked={draft.answers[item.id]?.level === level.id}
                  onChange={() =>
                    change('answers', {
                      ...draft.answers,
                      [item.id]: { ...draft.answers[item.id], level: level.id, date: draft.date },
                    })
                  }
                />
                <span>
                  <strong>{level.label}</strong>
                  <small>{level.description}</small>
                </span>
              </label>
            ))}
          </div>
          <Field
            label={`Observación o motivo: ${item.name}`}
            multiline
            value={draft.answers[item.id]?.note || ''}
            onChange={(e) =>
              change('answers', {
                ...draft.answers,
                [item.id]: { ...draft.answers[item.id], note: e.target.value, date: draft.date },
              })
            }
          />
          <p className="text-xs text-slate-600">
            <strong>Apoyo posible:</strong> {item.support}
          </p>
        </fieldset>
      ))}
      <div className="aula-panel space-y-4">
        <h3 className="text-xl font-semibold">Síntesis y siguiente paso</h3>
        <p className="text-sm">
          El informe mostrará logros observados, tareas por seguir explorando, apoyos y elementos
          sin observar. No tendrá un puntaje total ni un diagnóstico.
        </p>
        <Field
          label="Síntesis del docente"
          multiline
          value={draft.summary}
          onChange={(e) => change('summary', e.target.value)}
          placeholder="Qué facilitó participar, dificultades repetidas y su efecto en las actividades cotidianas."
        />
        <Field
          label="Seguimiento elegido por el docente"
          value={draft.followUp}
          options={[
            'Observar nuevamente',
            'Acordar apoyos con la familia',
            'Conversar con dirección y familia sobre una valoración profesional',
          ]}
          onChange={(e) => change('followUp', e.target.value)}
        />
        <Field
          label="Fecha acordada de revisión (opcional)"
          type="date"
          value={draft.reviewDate}
          onChange={(e) => change('reviewDate', e.target.value)}
        />
        {error && (
          <p role="alert" className="text-danger">
            {error}
          </p>
        )}
        {message && <p role="status">{message}</p>}
        <div className="flex flex-wrap gap-3">
          <Button variant="secondary" disabled={busy} onClick={() => save(false)}>
            Guardar borrador inicial
          </Button>
          <Button disabled={busy} onClick={() => save(true)}>
            Finalizar evaluación inicial
          </Button>
          <Button
            variant="secondary"
            disabled={busy || dirty || !session}
            onClick={async () => {
              setError('')
              try {
                await exportarInicial(student, session)
              } catch (e) {
                setError(e.message)
              }
            }}
          >
            Descargar informe inicial PDF
          </Button>
        </div>
        <p className="text-xs">
          El informe se descarga para revisión; no se envía automáticamente. Para orientar una
          consulta, comparte ejemplos concretos y las condiciones de observación. El profesional
          decidirá qué valoración procede.
        </p>
      </div>
      {session?.assessmentComplete && !dirty && (
        <RutaApoyos
          key={session.id}
          record={session}
          student={student}
          lessons={lessons}
          goals={goals}
          onSave={onSave}
        />
      )}
      <details className="aula-panel">
        <summary>Biblioteca de instrumentos y fuentes investigadas</summary>
        <p className="my-4 text-sm">
          Estas referencias no son las rúbricas originales anteriores. Sus ítems, baremos y
          diagnósticos no están digitalizados aquí.
        </p>
        {REFERENCIAS.map((r) => (
          <article className="border-t py-4 space-y-2" key={r.id}>
            <h3 className="font-semibold">
              {r.name} · {r.use}
            </h3>
            <p className="text-sm">
              {r.age}. {r.evidence}
            </p>
            <p className="text-sm">{r.limits}</p>
            <p className="text-xs">{r.license}</p>
            <a className="underline text-primary" href={r.source} target="_blank" rel="noreferrer">
              Consultar fuente original
            </a>
          </article>
        ))}
      </details>
    </section>
  )
}
