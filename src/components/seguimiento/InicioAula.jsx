import Button from '../ui/Button.jsx'

export default function InicioAula({
  groups,
  currentGroup,
  students,
  attendance,
  evidence,
  lessons,
  date,
  period,
  onGroup,
  onNavigate,
}) {
  const course = students.filter((s) => s.group === currentGroup)
  const ids = new Set(course.map((s) => s.id))
  const registered = attendance.filter((a) => ids.has(a.studentId) && a.date === date).length
  const observed = new Set(
    evidence
      .filter((e) => ids.has(e.studentId) && e.date === date && e.period === period)
      .map((e) => e.studentId),
  ).size
  const lesson = lessons.find(
    (l) => l.group === currentGroup && l.date === date && l.period === period,
  )
  const next = lesson?.closedAt
    ? 'Cierre'
    : registered < course.length
      ? 'Clase'
      : !(lesson?.learningObjective || lesson?.objective)
        ? 'Actividad'
        : 'Actividad'
  return (
    <div className="aula-home">
      <section className="aula-courses" aria-label="Mis cursos">
        <div className="aula-section-heading">
          <h2>¿Con qué curso trabajamos?</h2>
          <span>
            {students.length} estudiantes · {groups.length} cursos
          </span>
        </div>
        <div className="aula-course-list">
          {groups.map((group) => (
            <button
              key={group}
              className="aula-course"
              aria-pressed={currentGroup === group}
              onClick={() => onGroup(group)}
            >
              <strong>{group}</strong>
              <span>{students.filter((s) => s.group === group).length} estudiantes</span>
            </button>
          ))}
        </div>
      </section>
      <div className="aula-home-grid">
        <section className="aula-feature">
          <svg className="aula-court" viewBox="0 0 200 260" fill="none" aria-hidden="true">
            <rect x="15" y="15" width="170" height="230" rx="4" />
            <path d="M15 130h170M60 15v42h80V15M60 245v-42h80v42" />
            <circle cx="100" cy="130" r="32" />
            <circle cx="100" cy="130" r="3" />
          </svg>
          <p className="aula-eyebrow">TU CLASE · {currentGroup}</p>
          <h2>
            {lesson?.closedAt
              ? 'Una clase registrada. Un paso más.'
              : `Vamos con ${currentGroup}. Tu clase empieza aquí.`}
          </h2>
          <p>
            {lesson?.learningObjective ||
              lesson?.objective ||
              'Empieza por la asistencia. Después tendrás a mano la actividad, las observaciones y el cierre.'}
          </p>
          <button className="aula-feature-action" onClick={() => onNavigate(next)}>
            {lesson?.closedAt
              ? 'Revisar el cierre'
              : registered
                ? 'Continuar mi clase'
                : 'Empezar mi clase'}{' '}
            <span aria-hidden="true">→</span>
          </button>
          <div className="aula-feature-foot">
            <span>{course.length - registered} asistencias por registrar</span>
            <span>{observed} estudiantes con evidencia hoy</span>
          </div>
        </section>
        <section className="aula-panel aula-route">
          <p className="aula-eyebrow">UN PASO A LA VEZ</p>
          <h2>El recorrido de hoy</h2>
          {[
            [
              'Evaluación inicial',
              'Conocer el punto de partida',
              `${new Set(evidence.filter((e) => ids.has(e.studentId) && e.assessmentType === 'inicial' && e.assessmentComplete && e.period === period).map((e) => e.studentId)).size} estudiantes con algún registro inicial finalizado`,
              false,
            ],
            [
              'Clase',
              'Tomar asistencia',
              `${registered} de ${course.length} registrados`,
              registered === course.length,
            ],
            [
              'Actividad',
              'Dar la clase',
              lesson?.learningObjective || lesson?.objective
                ? 'Guía preparada'
                : 'Prepara tu actividad',
              !!(lesson?.learningObjective || lesson?.objective),
            ],
            [
              'Observar',
              'Registrar lo que observas',
              `${observed} estudiantes con evidencia`,
              observed > 0,
            ],
            [
              'Cierre',
              'Cerrar y preparar lo siguiente',
              lesson?.closedAt ? 'Cierre guardado' : 'Una breve reflexión',
              !!lesson?.closedAt,
            ],
          ].map(([target, title, detail, done], i) => (
            <button className="aula-route-item" key={target} onClick={() => onNavigate(target)}>
              <span className={`aula-step-number ${done ? 'is-done' : ''}`}>
                {done ? '✓' : i + 1}
              </span>
              <span>
                <strong>{title}</strong>
                <small>{detail}</small>
              </span>
              <span aria-hidden="true">→</span>
            </button>
          ))}
        </section>
      </div>
      <div className="aula-shortcuts">
        {[
          [
            'Desarrollo',
            'Acompañar a un estudiante',
            'Revisa sus objetivos, apoyos y próximos pasos.',
            '↗',
          ],
          [
            'Cuaderno',
            'Ver el avance del curso',
            'Consulta evidencias, notas e informes familiares.',
            '▤',
          ],
          [
            'Plan del trimestre',
            'Organizar el trimestre',
            'Conecta tres PDC y revisa las fechas de cada clase.',
            '+',
          ],
        ].map(([target, title, description, icon]) => (
          <button className="aula-shortcut" key={target} onClick={() => onNavigate(target)}>
            <span className="aula-shortcut-icon" aria-hidden="true">
              {icon}
            </span>
            <strong>{title}</strong>
            <span>{description}</span>
          </button>
        ))}
      </div>
      <div className="aula-help">
        <p>
          <strong>Tu registro se construye mientras enseñas.</strong> La asistencia y las evidencias
          alimentan el cuaderno. Tú revisas la información antes de compartirla.
        </p>
        <Button variant="ghost" onClick={() => onNavigate('Documentos')}>
          Documentos y agenda →
        </Button>
      </div>
    </div>
  )
}
