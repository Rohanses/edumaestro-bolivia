import { useState } from 'react'
import Button from '../ui/Button.jsx'
import Field from './Field.jsx'
import { DIMENSIONES, validarEvidencia } from '../../lib/seguimiento/domain.js'
import { ApoyosClase } from './RutaApoyos.jsx'

export function ActividadClase({
  lesson,
  group,
  date,
  period,
  onSave,
  onNavigate,
  goals,
  students,
}) {
  const [draft, setDraft] = useState({
    learningObjective: '',
    practica: '',
    evidence: '',
    adaptations: '',
  })
  const [busy, setBusy] = useState(false)
  const [error, setError] = useState('')
  const prepared =
    lesson?.learningObjective ||
    lesson?.objective ||
    (lesson?.scheduledFromPdc ? lesson.content || 'Actividad del PDC' : '')
  return (
    <section className="aula-panel space-y-5">
      <p className="aula-eyebrow">LA ACTIVIDAD DE HOY</p>
      <h2 className="text-2xl font-semibold">
        {prepared || 'Prepara una actividad para este curso'}
      </h2>
      {!prepared ? (
        <form
          className="space-y-4"
          onSubmit={async (event) => {
            event.preventDefault()
            setBusy(true)
            setError('')
            try {
              await onSave(
                'lesson',
                { ...lesson, ...draft, group, date, period, content: draft.practica },
                lesson?.id,
              )
            } catch (e) {
              setError(e.message)
            } finally {
              setBusy(false)
            }
          }}
        >
          <p>
            Completa lo esencial para trabajar hoy. Puedes vincular el PDC y desarrollar la guía
            después.
          </p>
          {[
            ['learningObjective', 'Qué aprenderá el grupo'],
            ['practica', 'Qué actividad haremos'],
            ['evidence', 'En qué me fijaré'],
            ['adaptations', 'Materiales y apoyos necesarios (opcional)'],
          ].map(([key, label]) => (
            <Field
              key={key}
              label={label}
              multiline
              required={key !== 'adaptations'}
              value={draft[key]}
              onChange={(e) => setDraft((d) => ({ ...d, [key]: e.target.value }))}
            />
          ))}
          {error && <p role="alert">{error}</p>}
          <Button type="submit" loading={busy}>
            Guardar actividad de hoy
          </Button>
        </form>
      ) : (
        <>
          <p>{lesson.content}</p>
          {lesson.scheduledFromPdc && (
            <p className="aula-eyebrow">
              Plan {lesson.planIndex + 1} · Semana {lesson.weekIndex + 1}
            </p>
          )}
          {lesson.sourceMoments && (
            <div className="aula-help">
              <strong>Actividades del PDC</strong>
              <p className="whitespace-pre-wrap">{lesson.sourceMoments}</p>
            </div>
          )}
          {lesson.resources && (
            <p>
              <strong>Materiales:</strong> {lesson.resources}
            </p>
          )}
          <div className="aula-moments">
            {[
              ['practica', 'Practicar'],
              ['teoria', 'Comprender'],
              ['valoracion', 'Reflexionar'],
              ['produccion', 'Demostrar'],
            ]
              .filter(([key]) => lesson[key])
              .map(([key, label]) => (
                <article key={key}>
                  <h3>{label}</h3>
                  <p>{lesson[key] || 'Sin indicaciones registradas.'}</p>
                </article>
              ))}
          </div>
          {lesson.adaptations && (
            <div className="aula-help">
              <p>
                <strong>Adaptaciones previstas</strong>
                <br />
                {lesson.adaptations}
              </p>
            </div>
          )}
          {lesson.evidence && (
            <p>
              <strong>Qué observar:</strong> {lesson.evidence}
            </p>
          )}
        </>
      )}
      <div className="flex gap-3 flex-wrap">
        {lesson && (
          <ApoyosClase lesson={lesson} goals={goals} students={students} onSave={onSave} />
        )}
        <Button variant="secondary" onClick={() => onNavigate('Plan del trimestre')}>
          Organizar mis tres PDC
        </Button>
        <Button variant="secondary" onClick={() => onNavigate('Guía de clase')}>
          {lesson ? 'Abrir mi guía' : 'Preparar actividad'}
        </Button>
        <Button onClick={() => onNavigate('Observar')}>Continuar: observar al grupo →</Button>
      </div>
    </section>
  )
}

export function ObservarGrupo({ course, date, period, lesson, evidence, onSave, onNavigate }) {
  const [activity, setActivity] = useState(lesson?.evidence || lesson?.objective || '')
  const [domain, setDomain] = useState(DIMENSIONES[0])
  const [selected, setSelected] = useState(null)
  const [feedback, setFeedback] = useState('')
  const [busy, setBusy] = useState(false)
  const [error, setError] = useState('')
  async function submit(event) {
    event.preventDefault()
    setBusy(true)
    setError('')
    try {
      const payload = {
        studentId: selected.id,
        date,
        period,
        lessonId: lesson?.id || '',
        activity,
        domain,
        feedback,
        status: 'observado',
        purpose: 'curricular',
        protocol: 'Observación pedagógica libre v1',
        graded: false,
        score: '',
        shareFamily: false,
      }
      validarEvidencia(payload)
      await onSave('evidence', payload)
      setSelected(null)
      setFeedback('')
    } catch (e) {
      setError(e.message)
    } finally {
      setBusy(false)
    }
  }
  return (
    <section className="aula-panel space-y-5">
      <p className="aula-eyebrow">MIRAR · REGISTRAR · ACOMPAÑAR</p>
      <h2 className="text-2xl font-semibold">Una observación útil, en pocas palabras</h2>
      <p className="text-sm text-slate-600">
        Elige qué observas y toca a un estudiante. Registra lo que viste y el apoyo utilizado. Esta
        anotación no asigna una nota.
      </p>
      <div className="grid sm:grid-cols-2 gap-4">
        <Field
          label="Qué estamos practicando"
          value={activity}
          onChange={(e) => setActivity(e.target.value)}
          placeholder="Ej.: mantener el equilibrio al caminar sobre una línea"
        />
        <Field
          label="Ámbito observado"
          options={DIMENSIONES}
          value={domain}
          onChange={(e) => setDomain(e.target.value)}
        />
      </div>
      <div className="aula-student-grid">
        {course.map((s) => {
          const count = evidence.filter(
            (e) => e.studentId === s.id && e.date === date && e.period === period,
          ).length
          return (
            <button
              key={s.id}
              aria-pressed={selected?.id === s.id}
              onClick={() => {
                setSelected(s)
                setFeedback('')
                setError('')
              }}
            >
              <strong>{s.name}</strong>
              <span>{count ? `${count} evidencias hoy` : 'Sin observación hoy'}</span>
            </button>
          )
        })}
      </div>
      {selected && (
        <form onSubmit={submit} className="aula-note space-y-3">
          <h3 className="font-semibold">Observación de {selected.name}</h3>
          <Field
            label="Qué logró y qué apoyo necesitó"
            multiline
            required
            value={feedback}
            onChange={(e) => setFeedback(e.target.value)}
            placeholder="Describe una conducta concreta, sin etiquetas."
          />
          {error && <p role="alert">{error}</p>}
          <div className="flex gap-3">
            <Button type="submit" disabled={busy || !activity.trim()}>
              Guardar observación
            </Button>
            <Button type="button" variant="ghost" disabled={busy} onClick={() => setSelected(null)}>
              Cancelar
            </Button>
          </div>
        </form>
      )}
      <div className="flex flex-wrap gap-3">
        <Button variant="secondary" onClick={() => onNavigate('Evaluaciones')}>
          Evaluación detallada o con nota
        </Button>
        <Button onClick={() => onNavigate('Cierre')}>Continuar: cerrar clase →</Button>
      </div>
    </section>
  )
}

export function CierreClase({
  lesson,
  course,
  attendance,
  evidence,
  group,
  date,
  period,
  onSave,
  onNavigate,
}) {
  const [reflection, setReflection] = useState(lesson?.reflection || '')
  const [next, setNext] = useState(lesson?.nextStep || '')
  const [busy, setBusy] = useState(false)
  const [error, setError] = useState('')
  const ids = new Set(course.map((s) => s.id))
  const registered = attendance.filter((a) => ids.has(a.studentId) && a.date === date).length
  const observed = new Set(
    evidence
      .filter((e) => ids.has(e.studentId) && e.date === date && e.period === period)
      .map((e) => e.studentId),
  ).size
  return (
    <form
      className="aula-panel space-y-5"
      onSubmit={async (event) => {
        event.preventDefault()
        setBusy(true)
        setError('')
        try {
          await onSave(
            'lesson',
            {
              ...lesson,
              group,
              date,
              period,
              reflection,
              nextStep: next,
              closedAt: new Date().toISOString(),
            },
            lesson?.id,
          )
          onNavigate('Hoy')
        } catch (e) {
          setError(e.message)
        } finally {
          setBusy(false)
        }
      }}
    >
      <p className="aula-eyebrow">EL CIERRE TAMBIÉN ENSEÑA</p>
      <h2 className="text-2xl font-semibold">¿Qué nos llevamos de esta clase?</h2>
      <p>
        {registered} de {course.length} asistencias registradas · {observed} estudiantes con
        evidencia.
      </p>
      {registered < course.length && (
        <p className="aula-note">
          Quedan {course.length - registered} asistencias sin registrar. Se conservarán pendientes;
          no se convertirán en faltas.
        </p>
      )}
      <Field
        label="Lo que funcionó y lo que debo ajustar"
        multiline
        required
        value={reflection}
        onChange={(e) => setReflection(e.target.value)}
      />
      <Field
        label="Próximo paso para este curso"
        multiline
        value={next}
        onChange={(e) => setNext(e.target.value)}
        placeholder="Ej.: repetir la actividad con más espacio entre estaciones."
      />
      {error && <p role="alert">{error}</p>}
      <div className="flex flex-wrap gap-3">
        <Button type="submit" loading={busy}>
          Guardar cierre de clase
        </Button>
        <Button type="button" variant="secondary" onClick={() => onNavigate('Clase')}>
          Revisar asistencia
        </Button>
      </div>
      <p className="text-xs text-slate-500">
        Puedes volver a corregir el cierre. No se publicará ningún informe familiar automáticamente.
      </p>
    </form>
  )
}
