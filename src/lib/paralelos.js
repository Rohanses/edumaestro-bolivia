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
      const ordenados = [...lista].sort((a, b) => String(a.parallel).localeCompare(String(b.parallel)))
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
