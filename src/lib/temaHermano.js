import { raices } from './momentosPorTema.js'

/**
 * El TEMA HERMANO de uno que no tiene secuencia didáctica.
 *
 * POR QUÉ. Los enunciados oficiales de los Planes y Programas que se cargaron el
 * 18-08-2026 (~2.400 en Secundaria) no traen secuencia; los temas redactados del
 * mismo grado, sí (el 100 %). Para esas semanas el autocompletado elegía cada
 * momento POR SEPARADO entre los de todas las secuencias del área, de cualquier
 * grado, con que compartieran una palabra: «División de la Química» salía con la
 * práctica de la división celular y la teoría de la división política de
 * Bolivia. 598 semanas así en 45 días (medido el 06-10-2026).
 *
 * Los temas redactados salieron de ese mismo programa, así que casi siempre hay
 * uno que trata lo mismo («Pisos ecológicos de Bolivia» ↔ «Los pisos ecológicos
 * de Bolivia»). Su secuencia ENTERA es coherente: sus cuatro momentos hablan de
 * lo mismo. Si no hay hermano claro, mejor el momento neutro que nombra el tema.
 *
 * CUÁNDO ES HERMANO. Tiene que nombrar al menos dos tercios de las palabras con
 * sentido del título (todas si son una o dos). Una sola palabra en común
 * —«división»— es justo el error que se quiere evitar.
 */

// Palabras que dicen el tipo de contenido pero no de qué trata: «Tipos de
// músculos» es de músculos. Sólo se descartan si queda alguna otra.
const DE_FORMA = new Set(
  'tipo cara impo conc defi clas estr func gene intr noci aspe prin elem fund'.split(' '),
)

function raicesDelTitulo(titulo) {
  const todas = raices(String(titulo ?? '').split('\n')[0])
  const conSentido = new Set([...todas].filter((r) => !DE_FORMA.has(r)))
  return conSentido.size ? conSentido : todas
}

/**
 * Cuántas raíces del título tiene que nombrar el hermano: todas con una o dos,
 * dos tercios después, y nunca más de tres. Los enunciados oficiales a veces son
 * listas («Enfermedades endémicas de las regiones malaria, dengue, chagas…») y
 * tres palabras propias en común ya son la misma cosa.
 */
export const necesarias = (n) => (n <= 2 ? n : Math.min(3, Math.ceil((n * 2) / 3)))

/**
 * @param tema        { id, titulo, descripcion, trimestre }
 * @param candidatos  temas del mismo nivel, área y grado CON secuencia
 * @param opciones    { usados: Set de ids que no se pueden repetir }
 * @returns el candidato elegido o null
 */
export function elegirHermano(tema, candidatos = [], { usados = new Set() } = {}) {
  const delTitulo = raicesDelTitulo(tema?.titulo)
  if (!delTitulo.size) return null
  const delTema = new Set([...delTitulo, ...raices(tema?.descripcion)])
  const minimo = necesarias(delTitulo.size)

  let mejor = null
  let puntaje = 0
  for (const c of candidatos) {
    if (!c?.id || c.id === tema?.id || usados.has(c.id)) continue
    const suyas = raices(`${c.titulo ?? ''} ${c.descripcion ?? ''}`)
    let enTitulo = 0
    for (const r of delTitulo) if (suyas.has(r)) enTitulo++
    if (enTitulo < minimo) continue
    // Y la mitad, al menos, en el TÍTULO del hermano: medido sobre el catálogo
    // real, los parecidos que sólo estaban en su descripción eran de otro tema
    // («Ecosistemas» → «El reino animal», cuya descripción nombra ecosistemas).
    const suTitulo = raices(c.titulo)
    let enSuTitulo = 0
    for (const r of delTitulo) if (suTitulo.has(r)) enSuTitulo++
    if (enSuTitulo < Math.ceil(minimo / 2)) continue
    let enTema = 0
    for (const r of delTema) if (suyas.has(r)) enTema++
    // Lo que cubre del título manda; el resto del tema desempata, y el mismo
    // trimestre gana a igualdad (es el orden en que el maestro lo dará).
    const s =
      enTitulo / delTitulo.size +
      (0.5 * enSuTitulo) / delTitulo.size +
      (0.3 * enTema) / delTema.size +
      (Number(c.trimestre) === Number(tema?.trimestre) ? 0.1 : 0)
    if (s > puntaje) {
      puntaje = s
      mejor = c
    }
  }
  return mejor
}
