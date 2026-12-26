import { esMarca } from './asistenciaCuaderno.js'
import { diaSinClases } from './diasSinClases.js'
import { tipoDeObservacion } from './observacionesSer.js'
import { APROBACION } from './notasDelTrimestre.js'

/**
 * La ficha de UN estudiante (análisis del Cuaderno, 25-12-2026): todo lo que
 * el maestro ya registró de él, junto, para la reunión con su familia.
 *
 * POR QUÉ. La asistencia estaba en Pasar lista, las tareas en «Tareas y
 * fotos», las notas en «Notas del trimestre» y lo del Ser en Observaciones:
 * para contestarle a una mamá «¿cómo va mi hijo?» había que abrir cuatro
 * pantallas y sumar a mano. Aquí no se calcula nada nuevo: la asistencia cuenta
 * como el Panel de porcentajes (A + R sobre A + R + F; L y SC no cuentan) y las
 * notas son las mismas filas de «Notas del trimestre».
 */

const pct = (parte, total) => (total ? Math.round((parte / total) * 100) : null)
const ddmm = (f) => `${f.slice(8, 10)}/${f.slice(5, 7)}`

/** Cómo quedó un trabajo para el estudiante: entregó · en proceso · no presentó · sin marcar. */
export function estadoDeTrabajo(marca) {
  const m = String(marca ?? '').trim().toUpperCase()
  if (!m) return 'sin-marcar'
  if (m === 'S') return 'entrego'
  if (m === 'P') return 'en-proceso'
  if (m === 'N' || m === 'NP') return 'no-presento'
  // Un puntaje: lo entregó (cuánto sacó va a la nota).
  return Number.isFinite(Number(m)) ? 'entrego' : 'sin-marcar'
}

/**
 * @param periodos [{ id, label, fechas }] — todos los de la gestión
 * @param filaDe   (periodoId) => la fila de «Notas del trimestre» del estudiante, o null
 */
export function fichaDelEstudiante({
  curso,
  estudiante,
  clave,
  hoy,
  periodos = [],
  marcasCurso = {},
  diasSinClases = {},
  trabajosCurso = [],
  notasCurso = {},
  filaDe = () => null,
  observaciones = [],
  necesidad = '',
}) {
  // Asistencia de toda la gestión, sólo de lo que ya pasó.
  const fechas = [...new Set(periodos.flatMap((p) => p.fechas ?? []))].filter((f) => f <= hoy).sort()
  const asis = { A: 0, R: 0, F: 0, L: 0 }
  const faltas = []
  for (const f of fechas) {
    if (diaSinClases(diasSinClases, f)) continue
    const m = marcasCurso?.[f]?.[clave]
    if (!esMarca(m) || !(m in asis)) continue
    asis[m] += 1
    if (m === 'F') faltas.push(f)
  }
  const cuentan = asis.A + asis.R + asis.F
  const asistencia = { ...asis, clases: cuentan, pct: pct(asis.A + asis.R, cuentan), ultimasFaltas: faltas.slice(-5).reverse() }

  // Tareas y trabajos que ya pasaron (las pruebas van en las notas).
  const tareas = { total: 0, entrego: 0, enProceso: 0, noPresento: 0, sinMarcar: 0, pendientes: [] }
  for (const t of [...(trabajosCurso ?? [])].filter((x) => !x.prueba && x.fecha <= hoy).sort((a, b) => a.fecha.localeCompare(b.fecha))) {
    const estado = estadoDeTrabajo(notasCurso?.[t.fecha]?.[clave]?.[`trabajo:${t.id}`])
    tareas.total += 1
    if (estado === 'entrego') tareas.entrego += 1
    else if (estado === 'en-proceso') tareas.enProceso += 1
    else if (estado === 'no-presento') {
      tareas.noPresento += 1
      tareas.pendientes.push({ titulo: t.titulo, fecha: t.fecha })
    } else tareas.sinMarcar += 1
  }
  tareas.pendientes = tareas.pendientes.slice(-3).reverse()

  // Notas por trimestre: las mismas de «Notas del trimestre».
  const notas = periodos.map((p) => {
    const fila = filaDe(p.id)
    return {
      id: p.id,
      label: p.label,
      nota: fila?.nota ?? null,
      ser: fila?.ser ?? null,
      saber: fila?.saber ?? null,
      hacer: fila?.hacer ?? null,
      auto: fila?.auto ?? null,
      valoracion: fila?.valoracion ?? '',
    }
  })

  // Observaciones del Ser.
  const obs = [...(observaciones ?? [])]
    .map((o) => ({ fecha: o.f, tipo: tipoDeObservacion(o.t) }))
    .filter((o) => o.tipo && o.fecha)
    .sort((a, b) => b.fecha.localeCompare(a.fecha))
  const conteo = new Map()
  for (const o of obs) conteo.set(o.tipo.id, { ...o.tipo, veces: (conteo.get(o.tipo.id)?.veces ?? 0) + 1 })
  const resumenObs = [...conteo.values()].sort((a, b) => Number(b.positiva) - Number(a.positiva) || b.veces - a.veces)

  return {
    nombre: estudiante?.name ?? '',
    curso: curso?.label ?? '',
    necesidad,
    asistencia,
    tareas,
    notas,
    observaciones: {
      positivas: obs.filter((o) => o.tipo.positiva).length,
      mejorar: obs.filter((o) => !o.tipo.positiva).length,
      resumen: resumenObs,
    },
  }
}

/** La última nota con número (la del trimestre más reciente que la tenga). */
export const ultimaNota = (ficha) => [...(ficha?.notas ?? [])].reverse().find((n) => n.nota !== null) ?? null

/**
 * El mensaje a la familia por WhatsApp. Como el de «Necesitan ayuda»: sin notas
 * exactas (el mensaje se reenvía), con lo bueno primero y pidiendo conversar.
 */
export function mensajeDeLaFicha(ficha, { maestro = '', area = '' } = {}) {
  const quien = [maestro && `${maestro.trim()},`, 'docente', area && `de ${area.trim()}`, ficha.curso && `(${ficha.curso})`]
    .filter(Boolean)
    .join(' ')
  const partes = []
  const a = ficha.asistencia
  if (a.clases) partes.push(`asistió a ${a.A + a.R} de ${a.clases} clases`)
  const t = ficha.tareas
  if (t.total - t.sinMarcar > 0) partes.push(`entregó ${t.entrego} de ${t.total - t.sinMarcar} tareas`)
  const buenas = ficha.observaciones.resumen.filter((o) => o.positiva).slice(0, 2)
  if (buenas.length) partes.push(`en clase se destacó porque ${buenas.map((o) => o.texto.toLowerCase()).join(' y ')}`)
  const nota = ultimaNota(ficha)
  const comoVa = nota
    ? nota.nota >= APROBACION
      ? ' Va aprobando el área.'
      : ' Necesita reforzar algunos temas para aprobar el área.'
    : ''
  const pendientes = t.pendientes.length
    ? ` Tiene pendiente: ${t.pendientes.map((p) => `«${p.titulo}» (${ddmm(p.fecha)})`).join(', ')}.`
    : ''
  const lista = partes.length > 1 ? `${partes.slice(0, -1).join(', ')} y ${partes.at(-1)}` : (partes[0] ?? '')
  return (
    `Buen día. Le saluda ${quien}. ` +
    `Le cuento cómo va ${ficha.nombre}${lista ? `: ${lista}.` : '.'}` +
    comoVa +
    pendientes +
    ' Si desea, podemos conversar. Gracias.'
  )
}
