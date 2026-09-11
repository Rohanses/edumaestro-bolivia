import { useState } from 'react'
import Button from '../ui/Button.jsx'
import Field from './Field.jsx'
import { ACTIVIDADES, REFERENCIAS } from '../../lib/seguimiento/catalogo.js'
import { DIMENSIONES, edadMeses, hoy } from '../../lib/seguimiento/domain.js'

export default function PerfilDesarrollo({ student, goals, supports, onSave, onDelete }) {
  const [domain, setDomain] = useState(DIMENSIONES[0]),
    [draft, setDraft] = useState(null),
    [note, setNote] = useState(''),
    [source, setSource] = useState('Observación docente'),
    [kind, setKind] = useState('Apoyo pedagógico'),
    [error, setError] = useState('')
  const months = edadMeses(student.birthDate, hoy()),
    suggestion = ACTIVIDADES.find((a) => a.domain === domain)
  async function addGoal(e) {
    e.preventDefault()
    setError('')
    try {
      await onSave('goal', { ...draft, studentId: student.id, domain, achieved: false })
      setDraft(null)
    } catch (err) {
      setError(err.message)
    }
  }
  return (
    <div className="space-y-5">
      <div className="rounded-2xl bg-card p-5 border border-primary/15">
        <h2 className="text-xl font-semibold">{student.name}</h2>
        <p>
          {student.group} ·{' '}
          {months === null
            ? 'Edad pendiente de confirmar'
            : `${Math.floor(months / 12)} años y ${months % 12} meses`}
        </p>
      </div>
      <section className="rounded-2xl bg-card p-5 border border-primary/15 space-y-3">
        <h3 className="text-lg font-semibold">Ruta de desarrollo</h3>
        <p className="text-sm">
          Elige un ámbito y adapta la propuesta a lo observado. Estas actividades son sugerencias
          pedagógicas; no prescripciones clínicas.
        </p>
        <Field
          label="Ámbito prioritario"
          options={DIMENSIONES}
          value={domain}
          onChange={(e) => {
            setDomain(e.target.value)
            setDraft(null)
          }}
        />
        <p>{suggestion.objective}</p>
        <p className="text-sm">{suggestion.activity}</p>
        <p className="text-sm text-slate-600">Apoyos: {suggestion.support}</p>
        <Button
          variant="secondary"
          onClick={() =>
            setDraft({
              objective: suggestion.objective,
              activity: suggestion.activity,
              home: suggestion.home,
              reviewDate: '',
              baseline: '',
            })
          }
        >
          Adaptar y fijar objetivo
        </Button>
        {draft && (
          <form onSubmit={addGoal} className="space-y-3 border-t border-primary/10 pt-3">
            {[
              ['baseline', 'Punto de partida observado'],
              ['objective', 'Objetivo observable'],
              ['activity', 'Actividad en clase'],
              ['home', 'Actividad voluntaria en casa'],
            ].map(([key, label]) => (
              <Field
                key={key}
                label={label}
                multiline
                value={draft[key]}
                required={key !== 'home'}
                onChange={(e) => setDraft((d) => ({ ...d, [key]: e.target.value }))}
              />
            ))}
            <Field
              label="Fecha de revisión"
              type="date"
              value={draft.reviewDate}
              required
              onChange={(e) => setDraft((d) => ({ ...d, reviewDate: e.target.value }))}
            />
            <Button type="submit">Guardar objetivo</Button>
          </form>
        )}
        {goals.map((g) => (
          <div className="border-t border-primary/10 pt-3" key={g.id}>
            <p className="font-medium">
              {g.achieved ? '✓ ' : ''}
              {g.objective}
            </p>
            <p className="text-sm">Punto de partida: {g.baseline}</p>
            <p className="text-sm">Revisar: {g.reviewDate}</p>
            {g.approvedAt && (
              <details>
                <summary>Apoyo de clase y revisiones{g.withdrawn ? ' · Retirado' : ''}</summary>
                <p>
                  {g.lessonDate}: {g.support}
                </p>
                <p>Qué observar: {g.reviewCriterion}</p>
                {(g.reviews || []).map((r) => (
                  <p key={r.id}>
                    {r.date} · {r.result}: {r.observation}. Condiciones: {r.conditions}
                  </p>
                ))}
              </details>
            )}
            <Button
              variant="ghost"
              onClick={() => onSave('goal', { ...g, achieved: !g.achieved }, g.id)}
            >
              {g.achieved ? 'Reabrir objetivo' : 'Marcar objetivo alcanzado'}
            </Button>
          </div>
        ))}
      </section>
      <section className="rounded-2xl bg-card p-5 border border-primary/15 space-y-3">
        <h3 className="text-lg font-semibold">Apoyos y antecedentes · privado</h3>
        <p className="text-sm">
          Registra hechos y procedencia. No se incluyen en el informe familiar automático. Ante
          peligro inmediato, activa ayuda humana; este registro no envía avisos de emergencia.
        </p>
        <form
          onSubmit={async (e) => {
            e.preventDefault()
            try {
              await onSave('support', { studentId: student.id, note, source, kind, date: hoy() })
              setNote('')
            } catch (err) {
              setError(err.message)
            }
          }}
          className="space-y-3"
        >
          <div className="grid sm:grid-cols-2 gap-3">
            <Field
              label="Tipo"
              options={[
                'Apoyo pedagógico',
                'Restricción de salud documentada',
                'Observación de bienestar',
                'Derivación / seguimiento',
              ]}
              value={kind}
              onChange={(e) => setKind(e.target.value)}
            />
            <Field
              label="Fuente y responsable"
              value={source}
              required
              onChange={(e) => setSource(e.target.value)}
            />
          </div>
          <Field
            label="Observación, apoyo o actuación y fecha"
            multiline
            required
            value={note}
            onChange={(e) => setNote(e.target.value)}
          />
          <Button type="submit">Guardar registro privado</Button>
        </form>
        {supports.map((s) => (
          <div key={s.id} className="border-t border-primary/10 pt-3">
            <p className="font-medium">
              {s.kind} · {s.date}
            </p>
            <p className="whitespace-pre-wrap">{s.note}</p>
            <p className="text-xs">Fuente: {s.source}</p>
            <Button variant="ghost" onClick={() => onDelete(s.id)}>
              Retirar registro
            </Button>
          </div>
        ))}
      </section>
      <section className="space-y-3">
        <h3 className="text-lg font-semibold">Referencias para seleccionar instrumentos</h3>
        <p className="text-sm">
          Biblioteca de referencia, revisada el 09/09/2026. Los instrumentos especializados
          requieren verificar edición, formación y permisos. No incluye baremos locales ni genera
          diagnósticos.
        </p>
        {REFERENCIAS.filter((r) => r.domains.includes(domain)).map((r) => (
          <details key={r.id} className="rounded-xl bg-card border border-primary/15 p-4">
            <summary className="font-medium cursor-pointer">
              {r.name} · {r.use}
            </summary>
            <div className="space-y-2 mt-3 text-sm">
              <p>
                Edad: {r.age}
                {months != null && r.minMonths && (months < r.minMonths || months > r.maxMonths)
                  ? ' · Fuera del rango indicado'
                  : ''}
              </p>
              <p>{r.evidence}</p>
              <p>{r.limits}</p>
              <p>Materiales: {r.resources}</p>
              <p>{r.license}</p>
              <a
                className="text-primary underline"
                href={r.source}
                target="_blank"
                rel="noreferrer"
              >
                Consultar fuente
              </a>
            </div>
          </details>
        ))}
      </section>
      {error && (
        <p role="alert" className="text-danger">
          {error}
        </p>
      )}
    </div>
  )
}
