// La regla del dueño (2026-11-24): el curso se dice con su nivel, «1.° A de
// Secundaria». Las listas leídas del SIE, de Excel o pegadas arman la etiqueta
// como «Secundaria · 1° A» y así quedó guardada en los cuadernos de cada
// maestro; por eso se rehace al mostrarla, desde nivel, grado y paralelo, sin
// tocar lo guardado.
const VACIO = new Set(['', 'PENDIENTE'])

export function etiquetaDeCurso(grupo) {
  if (!grupo) return ''
  const grado = String(grupo.grade ?? '').replace(/[^0-9]/g, '')
  const nivel = String(grupo.level ?? '').trim()
  if (!grado || !nivel || nivel === 'Nivel por confirmar') return grupo.label ?? ''
  const paralelo = String(grupo.parallel ?? '').trim()
  return `${grado}.° ${VACIO.has(paralelo) ? '' : `${paralelo} `}de ${nivel}`
}

/** Los mismos datos del cuaderno, con cada curso rotulado como se dice. */
export function conCursosLegibles(data) {
  if (!data?.groups?.length) return data
  let cambio = false
  const groups = data.groups.map((g) => {
    const label = etiquetaDeCurso(g)
    if (label === g.label) return g
    cambio = true
    return { ...g, label }
  })
  return cambio ? { ...data, groups } : data
}
