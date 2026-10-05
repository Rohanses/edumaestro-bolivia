import { textoParalelos } from './cuadernoPDC.js'

/**
 * Los cursos del cuaderno agrupados por grado: 4° A, 4° B y 4° C son UN grado
 * con tres paralelos (pedido del usuario, 05-10-2026: «se avanza lo mismo con
 * los tres; lo único diferente son las notas, calificaciones y asistencias»).
 * Los documentos que son iguales para todos —la guía, el cuadernillo, la
 * autoevaluación, las evaluaciones— salen en UN PDF del grado; las listas con
 * nombres van una por paralelo dentro de él.
 *
 * Sólo los grados con dos o más paralelos: con uno, el grado es el curso.
 * @returns [{ clave, etiqueta, cursos }]
 */
export function gruposDeParalelos(cursos = []) {
  const porGrado = new Map()
  for (const c of cursos) {
    const k = `${String(c.level ?? '').toLowerCase()}|${String(c.grade ?? '').match(/\d+/)?.[0] ?? c.grade}`
    if (!porGrado.has(k)) porGrado.set(k, [])
    porGrado.get(k).push(c)
  }
  return [...porGrado.entries()]
    .filter(([, lista]) => lista.length > 1)
    .map(([k, lista]) => {
      const ordenados = [...lista].sort((a, b) =>
        String(a.parallel).localeCompare(String(b.parallel)),
      )
      return { clave: `todos|${k}`, etiqueta: etiquetaDeGrupo(ordenados), cursos: ordenados }
    })
}

/** «Primaria 4° A, B y C»: el nombre del primer curso con todos sus paralelos. */
export function etiquetaDeGrupo(cursos = []) {
  if (cursos.length <= 1) return cursos[0]?.label ?? ''
  const primero = cursos[0]
  const letras = cursos.map((c) => String(c.parallel ?? '').trim()).filter(Boolean)
  const base = String(primero.label ?? '').replace(
    new RegExp(`\\s*${String(primero.parallel ?? '').trim()}\\s*$`),
    '',
  )
  return `${base} ${textoParalelos(letras)}`.trim()
}

/**
 * «Un mismo PDC para 4° A, B y C» en el cuaderno (pedido del usuario,
 * 05-10-2026): los paralelos de un grado marcado usan los PDC del primero (el A).
 * Sirve con lo que el maestro ya tiene: si hizo un PDC por paralelo, desde ahora
 * cuenta el de 4° A en los tres, y el cuadernillo, la guía y las evaluaciones
 * salen en un solo documento. Donde el primero no tiene PDC, cada uno sigue con
 * el suyo. Notas y asistencia no se tocan: son de cada paralelo.
 *
 * @param planes   { [cursoId]: { [periodoId]: { elegidos, plan } } }
 * @param juntos   { [clave del grupo]: true }
 * @param rehacer  (curso, periodoId, elegidos) → plan
 */
export function unirPlanesDeParalelos(planes, grupos = [], juntos = {}, rehacer) {
  const salida = { ...planes }
  for (const grupo of grupos) {
    if (!juntos?.[grupo.clave]) continue
    const [primero, ...resto] = grupo.cursos
    for (const curso of resto) {
      salida[curso.id] = Object.fromEntries(
        Object.entries(planes[curso.id] ?? {}).map(([periodoId, x]) => {
          const delPrimero = planes[primero.id]?.[periodoId]?.elegidos ?? {}
          const elegidos = { ...(x?.elegidos ?? {}) }
          for (const num of [1, 2, 3]) if (delPrimero[num]) elegidos[num] = delPrimero[num]
          return [
            periodoId,
            { elegidos, plan: rehacer(curso, periodoId, elegidos), deParalelo: primero.label },
          ]
        }),
      )
    }
  }
  return salida
}

/** Los paralelos de un grupo que tienen notas con un PDC distinto del que usarían juntos. */
export function conNotasDeOtroPdc(planes, grupo, notas = {}) {
  const [primero, ...resto] = grupo.cursos
  return resto.filter((c) => {
    if (!Object.keys(notas?.[c.id] ?? {}).length) return false
    return Object.entries(planes[c.id] ?? {}).some(([periodoId, x]) => {
      const delPrimero = planes[primero.id]?.[periodoId]?.elegidos ?? {}
      return [1, 2, 3].some(
        (n) => delPrimero[n] && x?.elegidos?.[n] && delPrimero[n].id !== x.elegidos[n].id,
      )
    })
  })
}
