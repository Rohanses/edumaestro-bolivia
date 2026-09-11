import { lazy, Suspense, useCallback, useEffect, useState } from 'react'
import { Link } from 'react-router-dom'
import { useAuth } from '../hooks/useAuth.js'
import { supabase } from '../lib/supabase.js'
import Button from '../components/ui/Button.jsx'
import Field from '../components/seguimiento/Field.jsx'
import InicioAula from '../components/seguimiento/InicioAula.jsx'
import {
  ActividadClase,
  ObservarGrupo,
  CierreClase,
} from '../components/seguimiento/RecorridoClase.jsx'
import '../components/seguimiento/aula.css'
import {
  listar,
  guardar,
  guardarCalendario,
  eliminar,
  sincronizar,
  resolverConflicto,
  porTipo,
  importarLote,
  cambiarPapelera,
} from '../lib/seguimiento/store.js'
import {
  hoy,
  obtenerAsistenciaQR,
  resumenNotas,
  informeFamiliar,
} from '../lib/seguimiento/domain.js'
import { credenciales, exportarCuaderno, exportarInforme } from '../lib/seguimiento/exportar.js'

const Importar = lazy(() => import('../components/seguimiento/ImportarEstudiantes.jsx'))
const CameraQR = lazy(() => import('../components/seguimiento/CameraQR.jsx'))
const Evaluar = lazy(() => import('../components/seguimiento/Evaluar.jsx'))
const Perfil = lazy(() => import('../components/seguimiento/PerfilDesarrollo.jsx'))
const Documentos = lazy(() => import('../components/seguimiento/DocumentosAgenda.jsx'))
const Concrecion = lazy(() => import('../components/seguimiento/Concrecion.jsx'))
const EditarEstudiante = lazy(() => import('../components/seguimiento/EditarEstudiante.jsx'))
const GestionRegistros = lazy(() => import('../components/seguimiento/GestionRegistros.jsx'))
const EvaluacionInicial = lazy(() => import('../components/seguimiento/EvaluacionInicial.jsx'))
const PlanTrimestre = lazy(() => import('../components/seguimiento/PlanTrimestre.jsx'))

export default function SeguimientoEducativo() {
  const { user } = useAuth()
  return user ? <EspacioEducativo key={user.id} userId={user.id} client={supabase} /> : null
}
export function EspacioEducativo({ userId, client }) {
  const [records, setRecords] = useState([]),
    [tab, setTab] = useState('Hoy'),
    [group, setGroup] = useState(''),
    [studentId, setStudentId] = useState(''),
    [date, setDate] = useState(hoy),
    [period, setPeriod] = useState('trimestre-1')
  const [camera, setCamera] = useState(false),
    [message, setMessage] = useState(''),
    [error, setError] = useState(''),
    [busy, setBusy] = useState(false),
    [conflicts, setConflicts] = useState([]),
    [editing, setEditing] = useState(null),
    [report, setReport] = useState(null),
    [email, setEmail] = useState(''),
    [verified, setVerified] = useState(false)
  const [editingStudent, setEditingStudent] = useState(null)
  const refresh = useCallback(async () => setRecords(await listar(userId, true)), [userId])
  useEffect(() => {
    let active = true
    listar(userId, true)
      .then((data) => {
        if (active) setRecords(data)
      })
      .catch(() => {
        if (active)
          setError(
            'No se pudo abrir el almacenamiento. Revisa el espacio disponible y los permisos del navegador.',
          )
      })
    return () => {
      active = false
    }
  }, [userId])
  const students = porTipo(records, 'student').toSorted((a, b) =>
      a.name.localeCompare(b.name, 'es'),
    ),
    attendance = porTipo(records, 'attendance'),
    evidence = porTipo(records, 'evidence'),
    goals = porTipo(records, 'goal'),
    lessons = porTipo(records, 'lesson'),
    supports = porTipo(records, 'support')
  const groups = [...new Set(students.map((s) => s.group))].sort(),
    currentGroup = groups.includes(group) ? group : groups[0] || '',
    course = students.filter((s) => s.group === currentGroup)
  const student = course.find((s) => s.id === studentId) || course[0]
  const lesson = lessons.find(
    (l) => l.group === currentGroup && l.date === date && l.period === period,
  )
  function navigate(target) {
    setTab(target)
    setCamera(false)
    setEditing(null)
    setReport(null)
  }
  const pending = records.filter((r) => r.dirty).length
  async function action(fn) {
    setError('')
    setBusy(true)
    try {
      return await fn()
    } catch (e) {
      setError(e.message)
      return null
    } finally {
      setBusy(false)
    }
  }
  async function save(kind, payload, id) {
    const row = await guardar(userId, kind, payload, id)
    await refresh()
    setMessage(
      'Guardado en este equipo. Sincroniza para disponer del registro en otros dispositivos.',
    )
    return row
  }
  async function sync() {
    await action(async () => {
      const result = await sincronizar(userId, client)
      setConflicts(result.conflictos)
      await refresh()
      setMessage(
        result.pendientes
          ? `${result.pendientes} cambios pendientes. Revisa los conflictos.`
          : 'Todos los registros están sincronizados.',
      )
    })
  }
  async function mark(s, status) {
    const id = `attendance:${s.id}:${date}`
    const existing = attendance.find((a) => a.id === id)
    if (existing?.status === status && existing?.period === period)
      return `${s.name}: ya registrado.`
    await save('attendance', { studentId: s.id, group: currentGroup, date, period, status }, id)
    return `${s.name}: asistencia registrada.`
  }
  function familyReport() {
    if (student) setReport(informeFamiliar(student, evidence, goals, attendance, period))
  }
  return (
    <main className="aula-shell max-w-6xl mx-auto space-y-5 pb-12">
      <header className="flex flex-wrap justify-between gap-4 items-start">
        <div>
          <p className="text-xs font-semibold tracking-widest uppercase text-primary">
            Educación física · seguimiento individual
          </p>
          <h1 className="text-3xl font-bold mt-1">Mi aula</h1>
          <p className="text-sm text-slate-600 mt-2">Cada clase cuenta. Cada estudiante importa.</p>
        </div>
        <div className="flex flex-wrap gap-2">
          <Button variant="secondary" loading={busy} onClick={sync}>
            Sincronizar{pending ? ` (${pending})` : ''}
          </Button>
          <Link to="/familias" className="text-sm text-primary underline self-center">
            Portal familiar
          </Link>
        </div>
      </header>
      <p role="status" className="text-sm text-primary">
        {message ||
          'Los cambios se guardan en este navegador por cuenta. Sincroniza antes de cambiar de equipo.'}
      </p>
      {error && (
        <p role="alert" className="rounded-xl border border-danger p-3 text-danger">
          {error}
        </p>
      )}
      {conflicts.length > 0 && (
        <section className="rounded-xl bg-card border border-primary p-4 space-y-3">
          <h2 className="font-semibold">Cambios en dos dispositivos</h2>
          <p className="text-sm">
            Hay versiones diferentes. Ninguna se sobrescribió automáticamente. El servidor conserva
            el historial de correcciones.
          </p>
          {conflicts.map((id) => (
            <div key={id} className="flex flex-wrap gap-2 items-center">
              <span className="text-sm">
                {records.find((r) => r.id === id)?.payload.name ||
                  records.find((r) => r.id === id)?.payload.activity ||
                  id}
              </span>
              {[true, false].map((local) => (
                <Button
                  key={String(local)}
                  variant="secondary"
                  onClick={() =>
                    action(async () => {
                      await resolverConflicto(userId, id, client, local)
                      setConflicts((p) => p.filter((v) => v !== id))
                      await refresh()
                    })
                  }
                >
                  {local ? 'Conservar este equipo' : 'Usar servidor'}
                </Button>
              ))}
            </div>
          ))}
        </section>
      )}
      <nav aria-label="Secciones de seguimiento" className="aula-navigation">
        {['Hoy', 'Clase', 'Estudiantes', 'Cuaderno'].map((name) => (
          <button
            key={name}
            onClick={() => navigate(name)}
            aria-current={tab === name ? 'page' : undefined}
          >
            {name}
          </button>
        ))}
        <details className="aula-tools">
          <summary>Más herramientas</summary>
          <div>
            {[
              'Evaluación inicial',
              'Plan del trimestre',
              'Evaluaciones',
              'Desarrollo',
              'Guía de clase',
              'Documentos',
            ].map((name) => (
              <button
                key={name}
                aria-current={tab === name ? 'page' : undefined}
                onClick={(e) => {
                  navigate(name)
                  e.currentTarget.closest('details').open = false
                }}
              >
                {name}
              </button>
            ))}
          </div>
        </details>
      </nav>
      {students.length > 0 && tab !== 'Estudiantes' && (
        <details key={tab} className="aula-settings" open={tab !== 'Hoy'}>
          <summary>
            Fecha y periodo · {date} · {period.replace('trimestre-', 'Trimestre ')}
          </summary>
          <div className="aula-context grid sm:grid-cols-3 gap-3">
            <Field
              label="Curso"
              value={currentGroup}
              options={groups}
              onChange={(e) => {
                setGroup(e.target.value)
                setStudentId('')
                setReport(null)
                setCamera(false)
              }}
            />
            <Field
              label="Fecha de clase"
              type="date"
              value={date}
              required
              onChange={(e) => {
                setDate(e.target.value)
                setCamera(false)
              }}
            />
            <Field
              label="Periodo"
              value={period}
              options={['trimestre-1', 'trimestre-2', 'trimestre-3']}
              onChange={(e) => {
                setPeriod(e.target.value)
                setReport(null)
              }}
            />
          </div>
        </details>
      )}
      {!students.length && tab !== 'Estudiantes' && (
        <section className="rounded-2xl bg-card border border-primary/15 p-8 space-y-4">
          <h2 className="text-xl font-semibold">Comienza con tu lista de estudiantes</h2>
          <p>
            Importa un archivo o fotografía la lista. Podrás revisar los datos antes de crear las
            credenciales.
          </p>
          <Button onClick={() => setTab('Estudiantes')}>Incorporar estudiantes</Button>
        </section>
      )}
      <Suspense fallback={<p role="status">Abriendo sección…</p>}>
        {tab === 'Plan del trimestre' && currentGroup && (
          <PlanTrimestre
            key={currentGroup + period}
            group={currentGroup}
            period={period}
            date={date}
            client={client}
            lessons={lessons}
            onSave={async (sessions) => {
              await guardarCalendario(userId, sessions)
              await refresh()
            }}
          />
        )}
        {tab === 'Evaluación inicial' && course.length > 0 && (
          <EvaluacionInicial
            lessons={lessons}
            goals={goals}
            key={currentGroup + period}
            students={course}
            date={date}
            period={period}
            evidence={evidence}
            onSave={save}
          />
        )}
        {students.length > 0 && tab === 'Hoy' && (
          <InicioAula
            groups={groups}
            currentGroup={currentGroup}
            students={students}
            attendance={attendance}
            evidence={evidence}
            lessons={lessons}
            date={date}
            period={period}
            onGroup={setGroup}
            onNavigate={navigate}
          />
        )}
        {course.length > 0 && ['Clase', 'Actividad', 'Observar', 'Cierre'].includes(tab) && (
          <nav className="aula-class-steps" aria-label="Pasos de la clase">
            {[
              ['Clase', 'Asistencia'],
              ['Actividad', 'Actividad'],
              ['Observar', 'Observar'],
              ['Cierre', 'Cerrar'],
            ].map(([target, label], i) => (
              <button
                key={target}
                aria-current={tab === target ? 'step' : undefined}
                onClick={() => navigate(target)}
              >
                <span>{i + 1}</span>
                {label}
              </button>
            ))}
          </nav>
        )}
        {course.length > 0 && tab === 'Actividad' && (
          <ActividadClase
            goals={goals}
            students={course}
            key={currentGroup + date + period}
            lesson={lesson}
            group={currentGroup}
            date={date}
            period={period}
            onSave={save}
            onNavigate={navigate}
          />
        )}
        {course.length > 0 && tab === 'Observar' && (
          <ObservarGrupo
            key={currentGroup + date + period}
            course={course}
            date={date}
            period={period}
            lesson={lesson}
            evidence={evidence}
            onSave={save}
            onNavigate={navigate}
          />
        )}
        {course.length > 0 && tab === 'Cierre' && (
          <CierreClase
            key={currentGroup + date + period}
            lesson={lesson}
            course={course}
            attendance={attendance}
            evidence={evidence}
            group={currentGroup}
            date={date}
            period={period}
            onSave={save}
            onNavigate={navigate}
          />
        )}

        {tab === 'Estudiantes' && (
          <>
            <details className="aula-maintenance">
              <summary>Corregir registros o abrir la papelera</summary>
              <GestionRegistros
                records={records.filter((r) => r.kind === 'student')}
                onChange={async (ids, deleted) => {
                  await cambiarPapelera(userId, ids, deleted)
                  await refresh()
                  setMessage(
                    deleted
                      ? 'Registros movidos a la papelera. Puedes restaurarlos.'
                      : 'Registros restaurados.',
                  )
                }}
              />
            </details>
            {editingStudent && (
              <EditarEstudiante
                key={editingStudent.id}
                student={editingStudent}
                students={students}
                onSave={save}
                onClose={() => setEditingStudent(null)}
              />
            )}
            <Importar
              students={students}
              onImport={async (rows) => {
                await importarLote(
                  userId,
                  rows.map((r) => ({
                    name: r.name.trim(),
                    group: r.group.trim(),
                    birthDate: r.birthDate || '',
                    rude: r.rude || '',
                    source: r.source || 'Registro manual',
                  })),
                )
                await refresh()
                setMessage(
                  'Estudiantes incorporados. Revisa el curso antes de imprimir las credenciales.',
                )
              }}
            />
            {students.length > 0 && (
              <>
                <Button variant="secondary" onClick={() => action(() => credenciales(students))}>
                  Descargar todas las credenciales QR
                </Button>
                <details className="rounded-xl bg-card p-4 border border-primary/15">
                  <summary className="font-medium cursor-pointer">
                    Revisar o corregir estudiantes registrados ({students.length})
                  </summary>
                  {students.map((s) => (
                    <div
                      key={s.id}
                      className="flex items-center justify-between gap-2 py-2 border-b border-primary/10"
                    >
                      <span className="text-sm">
                        {s.name} · {s.group}
                      </span>
                      <Button variant="ghost" onClick={() => setEditingStudent(s)}>
                        Corregir
                      </Button>
                    </div>
                  ))}
                </details>
              </>
            )}
          </>
        )}
        {tab === 'Clase' && course.length > 0 && (
          <section className="aula-panel space-y-4">
            <div className="aula-section-heading">
              <div>
                <p className="aula-eyebrow">EMPEZAMOS POR EL GRUPO</p>
                <h2>¿Quiénes nos acompañan hoy?</h2>
              </div>
              <Button onClick={() => navigate('Actividad')}>Continuar: actividad →</Button>
            </div>
            <div className="flex flex-wrap gap-3">
              <Button disabled={!date} onClick={() => setCamera((v) => !v)}>
                {camera ? 'Cerrar cámara' : 'Abrir cámara para asistencia'}
              </Button>
              <Button variant="secondary" onClick={() => action(() => credenciales(course))}>
                Credenciales de este curso
              </Button>
            </div>
            {camera && (
              <CameraQR
                onClose={() => setCamera(false)}
                onScan={async (raw) => mark(obtenerAsistenciaQR(raw, students, currentGroup), 'A')}
              />
            )}
            <p className="text-sm">
              A: presente · F: falta · R: retraso · L: licencia. Sin registrar no equivale a falta.
            </p>
            <div className="rounded-xl border border-primary/15 divide-y divide-primary/10 bg-card">
              {course.map((s) => {
                const a = attendance.find((v) => v.studentId === s.id && v.date === date)
                const count = supports.filter((v) => v.studentId === s.id).length
                return (
                  <div key={s.id} className="p-3 flex flex-wrap items-center justify-between gap-3">
                    <div>
                      <button
                        className="text-left font-medium text-primary"
                        onClick={() => {
                          setStudentId(s.id)
                          setTab('Desarrollo')
                        }}
                      >
                        {s.name}
                      </button>
                      <p className="text-xs text-slate-500">
                        {a ? `Estado: ${a.status}` : 'Sin registrar'}
                        {count ? ` · ${count} apoyos / antecedentes privados` : ''}
                      </p>
                    </div>
                    <div className="flex gap-2">
                      {['A', 'F', 'R', 'L'].map((status) => (
                        <button
                          key={status}
                          disabled={!date || busy}
                          aria-label={`${s.name}: ${status}`}
                          aria-pressed={a?.status === status}
                          onClick={() => action(() => mark(s, status))}
                          className={`min-w-11 min-h-11 rounded-lg border border-primary/20 ${a?.status === status ? 'bg-primary text-white' : 'bg-card text-primary'}`}
                        >
                          {status}
                        </button>
                      ))}
                    </div>
                  </div>
                )
              })}
            </div>
          </section>
        )}
        {tab === 'Evaluaciones' && course.length > 0 && (
          <>
            <Evaluar
              key={editing?.id || `${currentGroup}-${date}-${period}`}
              students={course}
              date={date}
              period={period}
              lessonId={lessons.find((l) => l.group === currentGroup && l.date === date)?.id || ''}
              evidence={editing}
              onSave={async (p, id) => {
                await save('evidence', p, id)
                setEditing(null)
              }}
            />
            <section className="space-y-2">
              <h2 className="font-semibold">Evidencias del periodo</h2>
              {evidence
                .filter((e) => e.period === period && course.some((s) => s.id === e.studentId))
                .toReversed()
                .map((e) => (
                  <div
                    key={e.id}
                    className="flex justify-between gap-3 border-b border-primary/10 py-2"
                  >
                    <p className="text-sm">
                      {students.find((s) => s.id === e.studentId)?.name} · {e.date}
                      <br />
                      {e.activity} · {e.status}
                    </p>
                    <Button
                      variant="ghost"
                      onClick={() =>
                        e.assessmentType === 'inicial'
                          ? navigate('Evaluación inicial')
                          : setEditing(e)
                      }
                    >
                      {e.assessmentType === 'inicial' ? 'Abrir evaluación inicial' : 'Corregir'}
                    </Button>
                  </div>
                ))}
            </section>
          </>
        )}
        {tab === 'Desarrollo' && student && (
          <>
            <Field
              label="Estudiante"
              value={student.id}
              options={course.map((s) => ({ value: s.id, label: s.name }))}
              onChange={(e) => setStudentId(e.target.value)}
            />
            <Perfil
              key={student.id}
              student={student}
              goals={goals.filter((g) => g.studentId === student.id)}
              supports={supports.filter((s) => s.studentId === student.id)}
              onSave={save}
              onDelete={(id) =>
                action(async () => {
                  await eliminar(userId, id)
                  await refresh()
                })
              }
            />
          </>
        )}
        {tab === 'Guía de clase' && currentGroup && (
          <Concrecion
            key={`${currentGroup}-${date}-${period}`}
            group={currentGroup}
            date={date}
            period={period}
            lessons={lessons.filter((l) => l.group === currentGroup && l.period === period)}
            onSave={save}
            client={client}
          />
        )}
        {tab === 'Documentos' && (
          <>
            <GestionRegistros
              records={records.filter((r) => r.kind === 'document')}
              onChange={async (ids, deleted) => {
                await cambiarPapelera(userId, ids, deleted)
                await refresh()
              }}
            />
            <Documentos
              userId={userId}
              documents={porTipo(records, 'document')}
              students={students}
              onSave={save}
              client={client}
            />
          </>
        )}
        {tab === 'Cuaderno' && student && (
          <section className="space-y-4">
            <h2 className="text-xl font-semibold">Cuaderno de seguimiento continuo</h2>
            <p className="text-sm">
              Todas las evidencias del trimestre alimentan el resumen. Los espacios del formato
              impreso no limitan el registro. Escala de Educación Regular: SER 10 · SABER 45 · HACER
              40 · AUTO 5.
            </p>
            <div className="flex flex-wrap gap-3">
              <Button
                onClick={() =>
                  action(() =>
                    exportarCuaderno({
                      students: course,
                      attendance,
                      evidence,
                      goals,
                      lessons: lessons.filter((l) => l.group === currentGroup),
                      period,
                    }),
                  )
                }
              >
                Descargar cuaderno Excel
              </Button>
              <Link to="/cuaderno" className="text-primary underline self-center text-sm">
                Formato imprimible tradicional
              </Link>
            </div>
            <div className="overflow-x-auto">
              <table className="w-full text-sm">
                <thead>
                  <tr>
                    {['Estudiante', 'SER', 'SABER', 'HACER', 'AUTO', 'Total'].map((h) => (
                      <th key={h} className="p-3 text-left bg-primary/5">
                        {h}
                      </th>
                    ))}
                  </tr>
                </thead>
                <tbody>
                  {course.map((s) => {
                    const n = resumenNotas(evidence, s.id, period)
                    return (
                      <tr key={s.id} className="border-b border-primary/10">
                        <td className="p-3">{s.name}</td>
                        {n.dimensiones.map((d) => (
                          <td className="p-3" key={d.dimension}>
                            {d.promedio === null
                              ? 'Pendiente'
                              : `${((d.promedio * d.peso) / 100).toFixed(1)} (${d.cantidad})`}
                          </td>
                        ))}
                        <td className="p-3">{n.total ?? 'Pendiente'}</td>
                      </tr>
                    )
                  })}
                </tbody>
              </table>
            </div>
            <div className="rounded-xl bg-card border border-primary/15 p-4 space-y-3">
              <h3 className="font-semibold">Informe individual para la familia</h3>
              <Field
                label="Estudiante del informe"
                options={course.map((s) => ({ value: s.id, label: s.name }))}
                value={student.id}
                onChange={(e) => {
                  setStudentId(e.target.value)
                  setReport(null)
                }}
              />
              <Button variant="secondary" onClick={familyReport}>
                Preparar informe para revisión
              </Button>
              {report && (
                <>
                  <div className="rounded-lg border border-primary/15 p-3 text-sm space-y-2">
                    <p className="font-semibold">
                      {report.nombre} · {report.periodo}
                    </p>
                    <p>
                      {report.notas.total == null
                        ? 'Calificación pendiente de evidencias'
                        : `Síntesis curricular: ${report.notas.total}/100`}
                    </p>
                    {report.objetivos.map((g, i) => (
                      <p key={i}>
                        {g.objective} · En casa: {g.home || 'Sin actividad asignada'}
                      </p>
                    ))}
                    {report.evidencias.map((e, i) => (
                      <p key={i}>
                        {e.date}: {e.activity} — {e.feedback}
                      </p>
                    ))}
                    <p>
                      Incluye {report.progreso.length} series de mediciones. No contiene
                      antecedentes privados ni documentos.
                    </p>
                  </div>
                  <Button variant="secondary" onClick={() => action(() => exportarInforme(report))}>
                    Descargar informe PDF
                  </Button>
                  <Field
                    label="Correo de la cuenta familiar verificada"
                    type="email"
                    value={email}
                    onChange={(e) => {
                      setEmail(e.target.value)
                      setVerified(false)
                    }}
                  />
                  <label className="flex gap-2 text-sm">
                    <input
                      type="checkbox"
                      checked={verified}
                      onChange={(e) => setVerified(e.target.checked)}
                    />{' '}
                    He verificado el vínculo familiar y la autorización para compartir este informe.
                  </label>
                  <Button
                    disabled={!verified || !email || busy}
                    onClick={() =>
                      action(async () => {
                        const { error } = await client.rpc('edu_publicar_informe', {
                          p_student: student.id,
                          p_email: email.trim(),
                          p_report: report,
                        })
                        if (error)
                          throw new Error(
                            'No se pudo publicar. Sincroniza el estudiante y comprueba que la familia tenga una cuenta con correo confirmado.',
                          )
                        setMessage('Informe disponible en el portal de esa familia.')
                        setVerified(false)
                      })
                    }
                  >
                    Publicar informe revisado
                  </Button>
                </>
              )}
            </div>
          </section>
        )}
      </Suspense>
    </main>
  )
}
