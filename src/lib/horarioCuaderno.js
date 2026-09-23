/**
 * El horario del maestro dentro del cuaderno pedagógico.
 *
 * POR QUÉ. El Art. 6 de la RM 0001/2026 dice que el cuaderno debe contener «los
 * cuadros de filiación, asistencia, evaluación, HORARIO, centralizadores
 * trimestrales, autoevaluaciones…». Era lo único de esa lista que faltaba.
 *
 * Y sirve para más que imprimir una hoja: con la hora de cada clase se sabe
 * cuántos periodos por semana lleva cada curso —y si cuadran con la carga
 * horaria oficial del área— y, más adelante, qué clase toca ahora al pasar lista.
 *
 * La hora pedagógica es de 40 minutos (Art. 7); en unidades educativas nocturnas,
 * de 35. Aquí no se inventan horarios: si el maestro no escribe la hora, el
 * cuaderno sigue funcionando con los días, como hasta ahora.
 */

const DIAS = ['Domingo', 'Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado']

export const nombreDia = (dia) => DIAS[Number(dia)] ?? ''

/** Minutos de la hora pedagógica según el turno (Art. 7 de la RM 0001/2026). */
export const minutosDeHoraPedagogica = (turno) => (/noch|noct/i.test(String(turno ?? '')) ? 35 : 40)

/** '08:00' → 480. null si no es una hora válida. */
export function aMinutos(hora) {
  const m = String(hora ?? '').match(/^(\d{1,2}):(\d{2})$/)
  if (!m) return null
  const h = Number(m[1])
  const min = Number(m[2])
  if (h > 23 || min > 59) return null
  return h * 60 + min
}

export const aHora = (minutos) =>
  `${String(Math.floor(minutos / 60)).padStart(2, '0')}:${String(minutos % 60).padStart(2, '0')}`

/**
 * Los periodos (horas pedagógicas) de un bloque. Se redondea al más cercano:
 * 08:00 a 09:20 son 2 periodos de 40 minutos, y 08:00 a 09:30 también —el
 * recreo entra en el bloque y nadie da media hora pedagógica.
 */
export function periodosDeBloque({ inicio, fin }, minutosPorPeriodo = 40) {
  const a = aMinutos(inicio)
  const b = aMinutos(fin)
  if (a === null || b === null || b <= a) return 0
  return Math.max(1, Math.round((b - a) / minutosPorPeriodo))
}

/**
 * Los bloques de un curso: un día de clase con su hora, si el maestro la escribió.
 * `horas` = { [dia]: { inicio, fin } }.
 */
export function bloquesDeCurso({ dias = [], horas = {}, turno } = {}) {
  const minutos = minutosDeHoraPedagogica(turno)
  return [...dias]
    .map(Number)
    .sort((a, b) => ((a + 6) % 7) - ((b + 6) % 7)) // de lunes a domingo
    .map((dia) => {
      const h = horas?.[dia] ?? {}
      return {
        dia,
        inicio: aMinutos(h.inicio) === null ? '' : h.inicio,
        fin: aMinutos(h.fin) === null ? '' : h.fin,
        periodos: periodosDeBloque(h, minutos),
      }
    })
}

/** Periodos por semana de un curso (0 si todavía no escribió horas). */
export const periodosSemana = (bloques = []) => bloques.reduce((s, b) => s + b.periodos, 0)

/**
 * ¿La carga del horario cuadra con la oficial del área y grado?
 * Devuelve null cuando no hay con qué comparar: el aviso sólo aparece si los dos
 * datos existen, para no molestar a quien todavía no escribió su horario.
 */
export function avisoCarga({ periodos, oficial }) {
  if (!periodos || !oficial) return null
  const diferencia = periodos - oficial
  if (diferencia === 0) return null
  return { diferencia, oficial, periodos, faltan: diferencia < 0 }
}

/**
 * La rejilla semanal para imprimir: una fila por franja horaria distinta y una
 * columna por día en que el maestro da clase. Dos cursos a la misma hora el
 * mismo día comparten celda (pasa en multigrado y en cursos combinados).
 */
export function rejillaHorario(porCurso = []) {
  const celdas = []
  for (const { label, bloques } of porCurso) {
    for (const b of bloques) {
      if (!b.inicio || !b.fin) continue
      celdas.push({ ...b, label })
    }
  }
  const dias = [...new Set(celdas.map((c) => c.dia))].sort((a, b) => ((a + 6) % 7) - ((b + 6) % 7))
  const franjas = [...new Set(celdas.map((c) => `${c.inicio}-${c.fin}`))].sort(
    (a, b) => aMinutos(a.split('-')[0]) - aMinutos(b.split('-')[0]),
  )
  const filas = franjas.map((franja) => {
    const [inicio, fin] = franja.split('-')
    const porDia = {}
    for (const dia of dias) {
      porDia[dia] = celdas
        .filter((c) => c.dia === dia && `${c.inicio}-${c.fin}` === franja)
        .map((c) => c.label)
        .join(' / ')
    }
    return { inicio, fin, porDia }
  })
  return { dias, filas, vacia: filas.length === 0 }
}
