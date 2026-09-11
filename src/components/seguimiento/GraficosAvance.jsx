export function PorcentajeRegistro({ count, total, label }) {
  const percent = total > 0 ? Math.round((count / total) * 100) : null
  return (
    <div className="aula-percent-card">
      <div
        className="aula-percent-ring"
        style={{ '--portion': (percent || 0) + '%' }}
        aria-hidden="true"
      >
        <span>{percent === null ? '—' : percent + '%'}</span>
      </div>
      <div>
        <h4>{label}</h4>
        <p>{total ? `${count} de ${total}` : 'Sin registros para calcular'}</p>
        <span className="sr-only">{percent === null ? '' : percent + '%'}</span>
      </div>
    </div>
  )
}

export function GraficoEvaluacion({ draft, motor }) {
  const categories = [
    ['logrado', 'Realiza lo acordado', '#147d78'],
    ['parcial', 'Realiza parte de la tarea', '#3177c9'],
    ['explorando', 'Necesita otra propuesta', '#b67b18'],
    ['otros', 'No observado / no realizado / interrumpido', '#7a899e'],
    ['pendiente', 'Pendiente de registrar', '#d9e2ef'],
  ].map(([id, label, color]) => ({
    id,
    label,
    color,
    count: motor.items.filter((item) => {
      const value = draft.answers?.[item.id]?.level
      return id === 'pendiente'
        ? !value
        : id === 'otros'
          ? ['no_observado', 'no_realizado', 'interrumpido'].includes(value)
          : value === id
    }).length,
  }))
  const total = motor.items.length
  const pending = categories.find((c) => c.id === 'pendiente').count
  return (
    <section
      className="aula-evaluation-chart"
      aria-label="Avance y distribución de esta evaluación"
    >
      <PorcentajeRegistro count={total - pending} total={total} label="Ítems registrados" />
      <div className="min-w-0">
        <h3 className="font-semibold">Lo registrado en esta aplicación</h3>
        <div className="aula-distribution" aria-hidden="true">
          {categories.map((c) => (
            <span
              key={c.id}
              style={{ width: (total ? (c.count / total) * 100 : 0) + '%', background: c.color }}
            />
          ))}
        </div>
        <ul className="aula-chart-legend">
          {categories.map((c) => (
            <li key={c.id}>
              <span className="aula-chart-dot" style={{ background: c.color }} aria-hidden="true" />
              <span>{c.label}</span>
              <strong>
                {c.count}/{total} · {total ? Math.round((c.count / total) * 100) : 0}%
              </strong>
            </li>
          ))}
        </ul>
        <p className="aula-chart-note">
          Porcentajes sobre los {total} ítems de esta ficha, redondeados. Describen el registro, no
          una nota, capacidad global ni diagnóstico.
        </p>
      </div>
    </section>
  )
}
