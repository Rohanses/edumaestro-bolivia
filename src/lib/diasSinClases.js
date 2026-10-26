/**
 * Días sin clases imprevistos: reunión extraordinaria, paro, asueto, desfile…
 *
 * POR QUÉ. El usuario lo pidió (26-10-2026): cuando un día no se pasó clases,
 * marcarlo tenía que ser un toque, también para días que ya pasaron, y el
 * motivo tenía que quedar escrito en el registro de ese día.
 *
 * Lo que NO hace, a propósito: no corre las clases del PDC. «Si se perdió, se
 * perdió»: la clase de ese día queda como no dada y el maestro ve cómo la
 * repone. Lo único que se ofrece es avisar en la próxima clase que hay que
 * retomarla. Por eso esto vive aparte de `config.sinClase` (feriados y
 * descanso pedagógico, que se conocen de antemano y sí sacan la fecha del
 * calendario).
 *
 * Vale para todos los cursos del maestro: si no hubo clases, no las hubo para
 * nadie (decisión del usuario).
 *
 * diasSinClases = { [fecha ISO]: { motivo, detalle, retomar } }
 * La asistencia de ese día es «SC»: no se guarda por estudiante, se deduce de
 * aquí, y no entra en ningún conteo (ni falta ni asistencia).
 */

export const MOTIVOS_SIN_CLASES = [
  { valor: 'reunion', etiqueta: 'Reunión extraordinaria' },
  { valor: 'feriado', etiqueta: 'Feriado o asueto' },
  { valor: 'paro', etiqueta: 'Paro o movilización' },
  { valor: 'acto', etiqueta: 'Acto cívico o desfile' },
  { valor: 'clima', etiqueta: 'Clima o salud' },
  { valor: 'otro', etiqueta: 'Otro motivo' },
]

/** La marca de asistencia de un día sin clases. */
export const MARCA_SIN_CLASES = 'SC'

export const nombreMotivoSinClases = (m) =>
  MOTIVOS_SIN_CLASES.find((x) => x.valor === m)?.etiqueta ?? 'Sin clases'

/** «Reunión extraordinaria · Convocada por la Distrital»: lo que se lee en el registro. */
export function textoSinClases(dia) {
  if (!dia) return ''
  const detalle = String(dia.detalle ?? '').trim()
  // «Otro motivo» solo no dice nada: con detalle, el detalle es el motivo.
  if (dia.motivo === 'otro' && detalle) return detalle
  return [nombreMotivoSinClases(dia.motivo), detalle].filter(Boolean).join(' · ')
}

/** El día sin clases de esa fecha, o null. */
export const diaSinClases = (dias, fecha) => (fecha && dias?.[fecha]) || null

/** Guarda (o corrige) un día. Sin motivo no se guarda: el motivo es lo que pide la dirección. */
export function ponerDiaSinClases(dias, fecha, { motivo, detalle = '', retomar = false } = {}) {
  if (
    !/^\d{4}-\d{2}-\d{2}$/.test(String(fecha ?? '')) ||
    !MOTIVOS_SIN_CLASES.some((m) => m.valor === motivo)
  ) {
    return dias ?? {}
  }
  return {
    ...(dias ?? {}),
    [fecha]: {
      motivo,
      detalle: String(detalle ?? '')
        .trim()
        .slice(0, 140),
      retomar: Boolean(retomar),
    },
  }
}

/** «Sí hubo clases»: lo quita. */
export function quitarDiaSinClases(dias, fecha) {
  if (!dias?.[fecha]) return dias ?? {}
  const { [fecha]: _fuera, ...resto } = dias
  return resto
}

/** Los cursos que ya tenían lista pasada ese día (para preguntar antes de borrarla). */
export const cursosConListaEseDia = (marcas, fecha) =>
  Object.keys(marcas ?? {}).filter(
    (cursoId) => Object.keys(marcas[cursoId]?.[fecha] ?? {}).length > 0,
  )

/**
 * Borra la lista de ese día en todos los cursos: con «SC» no queda ni falta
 * ni asistencia. Sin esto, una F puesta antes de saber que no hubo clases
 * seguiría bajando la nota del Ser.
 */
export function sinListaEseDia(marcas, fecha) {
  const cursos = cursosConListaEseDia(marcas, fecha)
  if (!cursos.length) return marcas
  const salida = { ...marcas }
  for (const cursoId of cursos) {
    const { [fecha]: _fuera, ...resto } = salida[cursoId]
    salida[cursoId] = resto
  }
  return salida
}

/** Lo que se imprime en la casilla de un estudiante: «SC» si ese día no hubo clases. */
export const marcaDelDia = (marca, fecha, dias) =>
  diaSinClases(dias, fecha) ? MARCA_SIN_CLASES : marca

/** Los días sin clases de una lista de fechas, para la nota al pie del registro. */
export function notasSinClases(fechas = [], dias = {}) {
  return fechas
    .filter((f) => diaSinClases(dias, f))
    .map((f) => ({ fecha: f, texto: textoSinClases(dias[f]) }))
}

const tituloDe = (clase) => clase?.guia?.titulo || clase?.tema || ''

/**
 * Marca las clases de un periodo: la de un día sin clases lleva `sinClases`
 * (y no cambia nada más: ni su tema ni su fecha). Si el maestro eligió
 * retomarla, la PRÓXIMA clase con clases lleva `retomar` con lo que se perdió;
 * las demás siguen igual.
 */
export function conDiasSinClases(clases = [], dias = {}) {
  if (!dias || !Object.keys(dias).length) return clases
  const salida = clases.map((c) => {
    const dia = diaSinClases(dias, c.fecha)
    return dia ? { ...c, sinClases: { ...dia, texto: textoSinClases(dia) } } : c
  })
  const orden = salida
    .map((c, i) => i)
    .sort((a, b) => String(salida[a].fecha).localeCompare(String(salida[b].fecha)))
  let pendientes = []
  for (const i of orden) {
    const c = salida[i]
    if (c.sinClases) {
      if (c.sinClases.retomar && tituloDe(c))
        pendientes.push({ fecha: c.fecha, titulo: tituloDe(c) })
      continue
    }
    if (pendientes.length) {
      salida[i] = { ...c, retomar: pendientes }
      pendientes = []
    }
  }
  return salida
}
