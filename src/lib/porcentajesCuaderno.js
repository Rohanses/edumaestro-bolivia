import { claveEstudiante, esMarca } from './asistenciaCuaderno.js'
import { diaSinClases } from './diasSinClases.js'

/**
 * El panel de porcentajes del cuaderno (pedido del dueño, 30-10-2026): cómo va
 * un curso en un mes o un trimestre, en números que se leen de un vistazo.
 *
 *   · Asistencia: (A + R) sobre (A + R + F). La licencia (L) y el día sin clases
 *     (SC) no cuentan: no son faltas, igual que en la nota del Ser.
 *   · Entregas: sólo los trabajos que se califican «Entregó o no» (Sí · En
 *     proceso · No). Los de puntaje dicen otra cosa —cuánto sacó—, no si entregó.
 *   · Necesitan apoyo: quien entregó completas menos de la mitad de las tareas
 *     en que se le marcó algo. En blanco no es «No»: no se cuenta.
 *
 * Todo sale de lo que el maestro ya marcó en el equipo; no hace falta señal.
 */

const pct = (parte, total) => (total ? Math.round((parte / total) * 100) : null)

/** ¿La fecha está en el rango? Sin rango, todas. */
const enRango = (f, { desde, hasta } = {}) => (!desde || f >= desde) && (!hasta || f <= hasta)

export function porcentajesDelCurso({
  curso,
  fechas = [],
  rango = {},
  marcasCurso = {},
  diasSinClases = {},
  trabajosCurso = [],
  notasCurso = {},
  fotosPorTrabajo = {},
}) {
  const estudiantes = curso?.students ?? []
  const claves = estudiantes.map((s) => claveEstudiante(s, curso))

  // Asistencia
  const asis = { A: 0, R: 0, F: 0, L: 0 }
  for (const f of fechas.filter((x) => enRango(x, rango))) {
    if (diaSinClases(diasSinClases, f)) continue
    for (const c of claves) {
      const m = marcasCurso?.[f]?.[c]
      if (esMarca(m)) asis[m] += 1
    }
  }
  const asistencia = { ...asis, pct: pct(asis.A + asis.R, asis.A + asis.R + asis.F) }

  // Entregas
  const delRango = trabajosCurso
    .filter((t) => enRango(t.fecha, rango))
    .sort((a, b) => b.fecha.localeCompare(a.fecha))
  const deEntrega = delRango.filter((t) => t.medicion === 'entrega')
  const total = { S: 0, P: 0, N: 0 }
  const porEstudiante = new Map(claves.map((c) => [c, { S: 0, marcadas: 0 }]))
  const porTrabajo = deEntrega.map((t) => {
    const cuenta = { S: 0, P: 0, N: 0 }
    for (const c of claves) {
      const m = String(notasCurso?.[t.fecha]?.[c]?.[`trabajo:${t.id}`] ?? '').toUpperCase()
      if (!(m in cuenta)) continue
      cuenta[m] += 1
      total[m] += 1
      const e = porEstudiante.get(c)
      e.marcadas += 1
      if (m === 'S') e.S += 1
    }
    const marcados = cuenta.S + cuenta.P + cuenta.N
    return {
      id: t.id,
      titulo: t.titulo,
      fecha: t.fecha,
      ...cuenta,
      marcados,
      pct: pct(cuenta.S, marcados),
      fotos: fotosPorTrabajo?.[t.id] ?? 0,
    }
  })
  const marcadas = total.S + total.P + total.N
  const entregas = {
    ...total,
    marcadas,
    trabajos: deEntrega.length,
    pctS: pct(total.S, marcadas),
    pctP: pct(total.P, marcadas),
    pctN: pct(total.N, marcadas),
  }

  const apoyo = estudiantes
    .map((s, i) => {
      const e = porEstudiante.get(claves[i])
      return { nombre: s.name, clave: claves[i], completas: e.S, marcadas: e.marcadas, pct: pct(e.S, e.marcadas) }
    })
    .filter((e) => e.marcadas > 0 && e.pct < 50)
    .sort((a, b) => a.pct - b.pct || a.nombre.localeCompare(b.nombre))

  // Fotos: de todos los trabajos del rango, sobre lo que podría haber.
  const fotos = delRango.reduce((t, x) => t + (fotosPorTrabajo?.[x.id] ?? 0), 0)
  const posibles = delRango.length * estudiantes.length

  return {
    asistencia,
    entregas,
    porTrabajo,
    apoyo,
    fotos: { cantidad: fotos, posibles, pct: pct(fotos, posibles) },
  }
}

const MESES = ['enero', 'febrero', 'marzo', 'abril', 'mayo', 'junio', 'julio', 'agosto', 'septiembre', 'octubre', 'noviembre', 'diciembre']

/**
 * Los rangos para elegir: cada mes con clases y cada trimestre, del más
 * reciente al más viejo. [{ id, etiqueta, desde, hasta }]
 */
export function rangosDelPanel({ fechas = [], periodos = [] }) {
  const meses = [...new Set(fechas.map((f) => f.slice(0, 7)))].sort().reverse()
  const salida = meses.map((m) => ({
    id: `mes:${m}`,
    etiqueta: MESES[Number(m.slice(5, 7)) - 1].replace(/^./, (c) => c.toUpperCase()),
    desde: `${m}-01`,
    hasta: `${m}-31`,
  }))
  for (const p of periodos) {
    const suyas = [...(p.fechas ?? [])].sort()
    if (!suyas.length) continue
    salida.push({ id: `periodo:${p.id}`, etiqueta: p.label ?? p.id, desde: suyas[0], hasta: suyas[suyas.length - 1] })
  }
  return salida
}
