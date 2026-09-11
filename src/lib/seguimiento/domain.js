export const DIMENSIONES = [
  'Motricidad gruesa',
  'Motricidad fina',
  'Equilibrio',
  'Coordinación bilateral',
  'Orientación espacial',
  'Lateralidad',
  'Condición física',
  'Participación y bienestar',
]
export const PESOS = { SER: 10, SABER: 45, HACER: 40, AUTO: 5 }
export const ESTADOS = ['observado', 'no evaluado', 'adaptado', 'interrumpido']
export const hoy = () =>
  new Intl.DateTimeFormat('en-CA', { timeZone: 'America/La_Paz' }).format(new Date())
export const normalizar = (s) =>
  String(s ?? '')
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .trim()
    .toLowerCase()
    .replace(/\s+/g, ' ')

export function fechaValida(value) {
  if (!/^\d{4}-\d{2}-\d{2}$/.test(value || '')) return false
  const d = new Date(`${value}T12:00:00Z`)
  return Number.isFinite(d.getTime()) && d.toISOString().slice(0, 10) === value
}
export function edadMeses(nacimiento, fecha) {
  if (!fechaValida(nacimiento) || !fechaValida(fecha) || nacimiento > fecha) return null
  const [y, m, d] = nacimiento.split('-').map(Number)
  const [yy, mm, dd] = fecha.split('-').map(Number)
  return (yy - y) * 12 + mm - m - (dd < d ? 1 : 0)
}
export function revisarEstudiantes(rows, existentes = []) {
  const vistos = [...existentes]
  return rows.map((row) => {
    const avisos = []
    if (!row.name?.trim()) avisos.push('Falta el nombre')
    if (!row.group?.trim()) avisos.push('Falta el curso y paralelo')
    if (row.birthDate && (!fechaValida(row.birthDate) || row.birthDate > hoy()))
      avisos.push('Revisar fecha de nacimiento')
    if (row.rude && vistos.some((s) => s.rude === row.rude))
      avisos.push('RUDE repetido: revisar antes de importar')
    if (vistos.some((s) => normalizar(s.name) === normalizar(row.name)))
      avisos.push('Nombre repetido: confirmar si es otra persona')
    vistos.push(row)
    return { ...row, avisos }
  })
}
export function validarEvidencia(e) {
  if (
    !e.studentId ||
    !fechaValida(e.date) ||
    !DIMENSIONES.includes(e.domain) ||
    !e.activity?.trim()
  )
    throw new Error('Completa estudiante, fecha, ámbito y actividad.')
  if (!ESTADOS.includes(e.status)) throw new Error('Estado de evaluación no válido.')
  if (e.status === 'adaptado' && !e.adaptation?.trim())
    throw new Error('Describe la adaptación aplicada.')
  if (e.score !== '' && e.score != null) {
    if (
      !e.graded ||
      !Object.hasOwn(PESOS, e.gradeDimension) ||
      e.status !== 'observado' ||
      e.purpose !== 'curricular'
    )
      throw new Error('Solo una evidencia curricular observada puede aportar una nota.')
    if (!Number.isFinite(Number(e.score)) || Number(e.score) < 0 || Number(e.score) > 100)
      throw new Error('La nota debe estar entre 0 y 100.')
  }
  if (e.value !== '' && e.value != null && !Number.isFinite(Number(e.value)))
    throw new Error('La medida debe ser numérica.')
  return e
}
// La ausencia de evidencia nunca equivale a cero. No se redistribuyen pesos faltantes.
export function resumenNotas(evidencias, studentId, periodo) {
  const seleccion = evidencias.filter(
    (e) =>
      e.studentId === studentId &&
      e.period === periodo &&
      e.purpose === 'curricular' &&
      e.graded &&
      e.status === 'observado' &&
      e.score !== '' &&
      e.score != null,
  )
  const dimensiones = Object.entries(PESOS).map(([dimension, peso]) => {
    const notas = seleccion
      .filter((e) => e.gradeDimension === dimension)
      .map((e) => Number(e.score))
      .filter((n) => Number.isFinite(n) && n >= 0 && n <= 100)
    return {
      dimension,
      peso,
      cantidad: notas.length,
      promedio: notas.length ? notas.reduce((a, b) => a + b, 0) / notas.length : null,
    }
  })
  const completa = dimensiones.every((d) => d.promedio !== null)
  return {
    dimensiones,
    completa,
    total: completa
      ? Math.round(dimensiones.reduce((sum, d) => sum + (d.promedio * d.peso) / 100, 0) * 100) / 100
      : null,
  }
}
export function progreso(evidencias, studentId) {
  const grupos = new Map()
  for (const e of evidencias.filter(
    (v) =>
      v.studentId === studentId &&
      ['observado', 'adaptado'].includes(v.status) &&
      v.value !== '' &&
      v.value != null &&
      v.protocol,
  )) {
    // Una adaptación o instrumento distinto inicia otra serie; no se mezclan medidas.
    const key = JSON.stringify([e.domain, e.protocol, e.unit, e.adaptation || '', e.context || ''])
    if (!grupos.has(key)) grupos.set(key, [])
    grupos.get(key).push(e)
  }
  return [...grupos.values()].map((values) => {
    const sorted = values.toSorted(
      (a, b) => a.date.localeCompare(b.date) || a.id.localeCompare(b.id),
    )
    const inicio = sorted[0],
      ultimo = sorted.at(-1)
    return {
      domain: inicio.domain,
      protocol: inicio.protocol,
      unit: inicio.unit,
      inicio: Number(inicio.value),
      ultimo: Number(ultimo.value),
      cantidad: sorted.length,
      cambio: sorted.length > 1 ? Number(ultimo.value) - Number(inicio.value) : null,
      fechaInicial: inicio.date,
      fechaFinal: ultimo.date,
    }
  })
}
export function informeFamiliar(student, evidencias, objetivos, asistencias, periodo) {
  const e = evidencias.filter((v) => v.studentId === student.id && v.period === periodo)
  const a = asistencias.filter((v) => v.studentId === student.id && v.period === periodo)
  return {
    version: 1,
    studentId: student.id,
    nombre: student.name,
    curso: student.group,
    periodo,
    fecha: hoy(),
    notas: resumenNotas(e, student.id, periodo),
    progreso: progreso(e, student.id),
    asistencia: {
      presentes: a.filter((v) => v.status === 'A' || v.status === 'R').length,
      registros: a.length,
    },
    objetivos: objetivos
      .filter(
        (v) =>
          v.studentId === student.id &&
          !v.withdrawn &&
          (!v.sourceAssessmentId || v.shareFamily === true),
      )
      .map(({ domain, objective, activity, home, reviewDate, achieved }) => ({
        domain,
        objective,
        activity,
        home,
        reviewDate,
        achieved,
      })),
    // Lista permitida: no salen notas privadas, antecedentes, QR, RUDE ni documentos.
    evidencias: e
      .filter((v) => v.shareFamily)
      .map(({ date, domain, activity, feedback, status }) => ({
        date,
        domain,
        activity,
        feedback,
        status,
      })),
  }
}
export function obtenerAsistenciaQR(raw, students, group) {
  if (!raw.startsWith('pdcfaster:student:'))
    throw new Error('Este QR no es una credencial de estudiante.')
  const student = students.find((s) => s.qrToken === raw.slice(18))
  if (!student) throw new Error('Credencial desconocida o revocada.')
  if (student.group !== group) throw new Error('El estudiante pertenece a otro curso.')
  return student
}
