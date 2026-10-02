import { actividadesDeTema } from './actividadesEvaluativas.js'
import { criteriosDelPdc } from './cuadernoPDC.js'

/**
 * La evaluación de CIERRE de un PDC: la última clase del mes (pedido del
 * usuario, 02-10-2026: «cada PDC debe tener una evaluación»).
 *
 * POR QUÉ. Cada PDC ya se evalúa clase a clase por sus criterios (Reglamento
 * de Evaluación, Art. 60: permanente y continua), pero el maestro no tenía un
 * instrumento para la última clase que cerrara el mes. Ésta lo arma con lo que
 * el PDC trabajó:
 *
 *   · Hacer: un circuito de estaciones con las metas de las guías del mes
 *     («saques válidos, meta 10»); sin guías, los criterios de Hacer del PDC.
 *   · Saber: una o dos preguntas cortas por tema del mes, del banco del área.
 *   · Ser: lo que se observa, de las guías o de los criterios de Ser.
 *
 * Es la evidencia final del PDC, no una nota aparte: se anota al evaluar esa
 * clase y entra con los criterios del PDC (la nota del trimestre no cambia de
 * forma: RM 0001/2026, Art. 29).
 */

const unicos = (lista, clave) => {
  const vistos = new Set()
  return lista.filter((x) => {
    const k = clave(x)
    if (!k || vistos.has(k)) return false
    vistos.add(k)
    return true
  })
}
const MEDIDA = {
  conteo: (e) => (e.meta ? `cuántos logra de ${e.meta}` : 'cuántos logra'),
  cotejo: () => 'Sí · En proceso · No',
  niveles: () => 'nivel 1, 2 o 3',
}

/**
 * @param mes   uno de `mesesDelCurso` (num, clases con tema y guía)
 * @param plan  el de `planDelTrimestre`, para los criterios del PDC
 */
export function evaluacionDeCierre({ mes, plan, area = '', nivel = '', grado = '' }) {
  const clases = mes?.clases ?? []
  const guias = unicos(clases.map((c) => c.guia).filter(Boolean), (g) => g.id ?? g.titulo)
  // También los que el PDC repite de otro (el mismo criterio de Ser en todos).
  const delPdc = (dim) => criteriosDelPdc(plan, mes?.num, dim).map(({ num, texto }) => ({ num, texto }))

  const estaciones = guias.length
    ? guias.slice(0, 4).map((g) => {
        const e = g.evaluacion?.hacer1 ?? {}
        return {
          que: `${g.titulo}: ${String(e.que ?? '').toLowerCase()}`,
          medida: (MEDIDA[e.medicion] ?? MEDIDA.cotejo)(e),
        }
      })
    : delPdc('hacer').map((c) => ({ que: c.texto, medida: MEDIDA.cotejo() }))

  const temas = unicos(
    clases.map((c) => (c.guia?.titulo || c.tema || '').trim()),
    (t) => t.toLowerCase(),
  ).slice(0, 4)
  const porTema = temas.length > 2 ? 1 : 2
  const preguntas = temas.flatMap((t) =>
    actividadesDeTema(t, { area, nivel, grado })
      .filter((a) => a.dimension === 'Saber' && a.tipo !== 'Criterio del PDC')
      .slice(0, porTema)
      .map((a) => a.enunciado),
  )

  const ser = guias.length
    ? unicos(guias.map((g) => g.evaluacion?.ser?.que).filter(Boolean), (t) => t.toLowerCase())
    : delPdc('ser').map((c) => c.texto)

  return {
    fecha:
      clases
        .map((c) => c.fecha)
        .sort()
        .at(-1) ?? '',
    estaciones,
    preguntas,
    ser,
    criterios: { ser: delPdc('ser'), saber: delPdc('saber'), hacer: delPdc('hacer') },
  }
}
