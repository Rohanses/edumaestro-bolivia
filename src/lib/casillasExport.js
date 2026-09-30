import { casillasDelRegistro } from './notasDeClase.js'
import { combinarCasillas } from './registroEnPapel.js'

/**
 * Las casillas del registro para el EXCEL: lo pasado del papel junto con lo que
 * salió de las clases (meses confirmados), en la forma en que el Excel escribe
 * el papel («saber:0» → «31»).
 *
 * POR QUÉ. El PDF del registro ya juntaba las dos cosas (`combinarCasillas`),
 * pero el Excel sólo escribía lo del papel: las notas tomadas en clase con la
 * app —y las tareas a distancia y los trabajos— no llegaban al Excel, y los dos
 * documentos daban notas distintas (revisión del 30-09-2026).
 *
 * @param manual  casillas[curso][periodo] (lo del papel)
 * @param clases  las de `clasesDelPeriodo` de ese curso y periodo
 * @returns { [clave]: { 'ser:k', 'saber:k', 'hacer:k', participacion, auto } }
 */
export function casillasParaExcel({
  curso,
  manual = {},
  clases = [],
  notasCurso,
  confirmado = () => true,
  claveDe,
}) {
  const salida = {}
  for (const s of curso?.students ?? []) {
    const clave = claveDe(s, curso)
    const suyas = manual?.[clave]
    const auto = clases.length
      ? casillasDelRegistro({ notasCurso, clave, clases, confirmado })
      : null
    const hayAuto = ['ser', 'saber', 'hacer'].some((d) => Object.keys(auto?.[d] ?? {}).length)
    if (!hayAuto) {
      if (suyas) salida[clave] = suyas
      continue
    }
    const c = combinarCasillas({ auto, manual: suyas })
    const fila = {}
    for (const dim of ['ser', 'saber', 'hacer'])
      for (const [k, v] of Object.entries(c[dim])) fila[`${dim}:${k}`] = String(v)
    if (suyas?.participacion) fila.participacion = suyas.participacion
    if (suyas?.auto) fila.auto = suyas.auto
    salida[clave] = fila
  }
  return salida
}
