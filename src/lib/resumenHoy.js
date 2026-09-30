import { aISO } from './calendarioEscolar.js'
import { clasesDeHoy, proximaClase } from './hoyEnClase.js'
import { ausenciaEn } from './ausenciasCuaderno.js'

/**
 * Lo que Inicio necesita para decir «Hoy: 5° A a las 08:00 · pasar lista».
 *
 * POR QUÉ. Al abrir la app el maestro caía en Inicio, que hablaba del próximo
 * PDC, y para pasar lista tenía que ir al Cuaderno por el menú «Más» y bajar
 * hasta «Hoy» (revisión del recorrido, 30-09-2026). Rehacer en Inicio todo el
 * calendario del cuaderno —feriados, trimestres, fechas a mano— duplicaría la
 * lógica más delicada del cuaderno; en cambio, el cuaderno deja aquí, cada vez
 * que se guarda, sus cursos con sus fechas de clase y sus horas.
 *
 * Sin estudiantes: sólo el nombre del curso, cuántos son y cuántos tienen ya su
 * asistencia de hoy. Se guarda y se borra junto con el cuaderno del equipo.
 */
export const PREFIJO_HOY = 'cuaderno_hoy_v1:'

export function armarResumenHoy({
  grupos = [],
  fechasDe,
  diasPorCurso = {},
  horasPorCurso = {},
  marcas = {},
  ausencias = {},
  claveDe,
  ahora = new Date(),
}) {
  const hoy = aISO(ahora)
  return {
    v: 1,
    fecha: hoy,
    cursos: grupos.map((g) => ({
      id: g.id,
      label: g.label,
      shift: g.shift,
      total: g.students?.length ?? 0,
      // Sólo lo que viene: el pasado no le sirve a Inicio.
      fechas: (fechasDe?.(g) ?? []).filter((f) => f >= hoy),
      dias: diasPorCurso[g.id] ?? [],
      horas: horasPorCurso[g.id] ?? {},
      lista: Object.keys(marcas?.[g.id]?.[hoy] ?? {}).length,
      ausentes: (g.students ?? []).filter((s) => ausenciaEn(ausencias, g.id, claveDe(s, g), hoy))
        .length,
    })),
  }
}

/**
 * Lo de hoy según el resumen, con la misma regla que «Hoy en clase» del
 * cuaderno (`clasesDeHoy`). Las cuentas de lista y ausentes sólo valen si el
 * resumen es de hoy: las de otro día serían mentira.
 */
export function hoySegunResumen(resumen, ahora = new Date()) {
  if (!resumen?.cursos?.length) return null
  const deHoy = resumen.fecha === aISO(ahora)
  const grupos = resumen.cursos.map((c) => ({
    ...c,
    lista: deHoy ? c.lista : 0,
    ausentes: deHoy ? c.ausentes : 0,
  }))
  const porId = Object.fromEntries(grupos.map((c) => [c.id, c]))
  const fechasDe = (c) => porId[c.id]?.fechas ?? []
  const items = clasesDeHoy({
    grupos,
    diasPorCurso: Object.fromEntries(grupos.map((c) => [c.id, c.dias])),
    horasPorCurso: Object.fromEntries(grupos.map((c) => [c.id, c.horas])),
    mesesDe: () => [],
    fechasDe,
    ahora,
  }).filter((x) => !x.sinClaseHoy)
  return { items, proxima: items.length ? null : proximaClase({ grupos, fechasDe, ahora }) }
}

export function leerResumenHoy(userId) {
  if (!userId) return null
  try {
    return JSON.parse(localStorage.getItem(PREFIJO_HOY + userId) ?? 'null')
  } catch {
    return null
  }
}
