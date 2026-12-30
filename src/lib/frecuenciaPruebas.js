/**
 * Cada cuánto toma prueba escrita el maestro (pedido del dueño, 29-12-2026:
 * «el maestro debería elegir, podría ser uno por tema o uno por semana o por
 * mes»).
 *
 * Lo elige en el PDC paso a paso (se guarda en `formato_salida.pruebas`, el
 * mismo JSON donde ya viven el formato y el fortalecimiento: no hay columna
 * nueva) y el Cuaderno lo usa para proponer las pruebas del PDC, ya con su
 * fecha y su tema. Proponer, no crear: una prueba creada sola sería un
 * trabajo de Saber que el maestro no pidió y movería las notas.
 *
 * «Al mes» es una por PDC: un PDC son 4 semanas (3 PDC por trimestre).
 */
export const FRECUENCIAS = [
  { id: 'tema', texto: 'Una por tema', corto: 'por tema' },
  { id: 'semana', texto: 'Una por semana', corto: 'por semana' },
  { id: 'mes', texto: 'Una al mes', corto: 'al mes' },
]
export const esFrecuencia = (f) => FRECUENCIAS.some((x) => x.id === f)
export const textoFrecuencia = (f) => FRECUENCIAS.find((x) => x.id === f)?.texto ?? ''
export const cortoFrecuencia = (f) => FRECUENCIAS.find((x) => x.id === f)?.corto ?? ''

/** Lo elegido en un PDC guardado, o null. */
export const frecuenciaDelPdc = (pdc) => {
  const f = pdc?.formato_salida?.pruebas
  return esFrecuencia(f) ? f : null
}

const ultimaFecha = (t) => (t.fechas?.length ? t.fechas[t.fechas.length - 1] : (t.hasta ?? null))

const titulo = (temas) => {
  const t = `Prueba: ${temas.join(' · ')}`
  return t.length > 90 ? `${t.slice(0, 89)}…` : t
}

/**
 * Las pruebas que tocan en un trimestre según la frecuencia de cada PDC.
 * @param plan  planDelTrimestre(...) de un curso
 * @param frecuencia  la que elige el maestro en el Cuaderno; sin ella, la de cada PDC
 * @returns [{ num, semana, fecha, temas, titulo, frecuencia }] por fecha
 */
export function pruebasDelPlan(plan, { frecuencia = null } = {}) {
  const salida = []
  for (const num of [1, 2, 3]) {
    const f = esFrecuencia(frecuencia) ? frecuencia : frecuenciaDelPdc(plan?.porNumero?.[num])
    if (!f) continue
    const tramos = (plan?.avance ?? [])
      .filter((t) => t.num === num && t.tienePdc && ultimaFecha(t))
      .sort((a, b) => a.semana - b.semana)
    if (!tramos.length) continue
    // Grupos: cada semana, cada tema seguido o el PDC entero. La prueba va en
    // la ÚLTIMA clase del grupo, cuando ya se avanzó lo que evalúa.
    const grupos = []
    for (const t of tramos) {
      const previo = grupos[grupos.length - 1]
      const mismo =
        previo &&
        (f === 'mes' || (f === 'tema' && t.contenido && previo.at(-1).contenido === t.contenido))
      if (mismo) previo.push(t)
      else grupos.push([t])
    }
    for (const g of grupos) {
      const temas = [...new Set(g.map((t) => t.contenido).filter(Boolean))]
      const fin = g[g.length - 1]
      salida.push({
        num,
        semana: fin.semana,
        fecha: ultimaFecha(fin),
        temas,
        titulo: titulo(temas.length ? temas : [`PDC ${num}`]),
        frecuencia: f,
      })
    }
  }
  return salida.sort((a, b) => a.fecha.localeCompare(b.fecha))
}

/** ¿Ya hay una prueba escrita en esa fecha en ese curso? Entonces no se vuelve a proponer. */
export function yaHayPrueba(trabajos, cursoId, fecha) {
  return (trabajos?.[cursoId] ?? []).some((t) => t?.prueba && t.fecha === fecha)
}
