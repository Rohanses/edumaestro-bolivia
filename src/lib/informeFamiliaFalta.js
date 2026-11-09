// Va aparte de informeFamilia.js: la tarjeta del informe lo usa al abrir el
// Espacio familia, y aquel módulo (con sus datos) se baja recién al descargar.
/**
 * Cuánto le falta para que el informe salga completo (dueño, 09-11-2026:
 * «antes de descargar, que diga cuánto le falta; si no, saldrá incompleto»).
 *
 * Un aprendizaje está listo para el informe cuando tiene su antes y después:
 * - Con juego en Primaria: la prueba de inicio y la de cierre (la de cierre se
 *   abre al llegar a ⭐ o a las dos semanas). Si saltó la de inicio, ya no hay
 *   con qué comparar: basta con que haya jugado.
 * - Con juego en Secundaria (no hay prueba de cierre): al menos una ronda.
 * - En casa: al menos una actividad anotada.
 */
export function faltaParaInforme({ aprendizajes, prog = {}, nivel = 'Primaria' }) {
  const sec = nivel === 'Secundaria'
  const sinEmpezar = []
  const sinCierre = []
  let listos = 0
  for (const a of aprendizajes) {
    const h = prog[a.id]?.historial ?? []
    const texto = String(a.texto ?? '').replace(/\.$/, '')
    const juego = a.modo !== 'casa'
    const rondas = h.some((x) => !x.casa && typeof x.solo === 'number')
    const casa = h.some((x) => x.casa)
    const inicio = h.some((x) => x.tipo === 'inicio' && x.prueba)
    const cierre = h.some((x) => x.tipo === 'cierre' && x.prueba)
    if (!juego) {
      if (casa) listos += 1
      else sinEmpezar.push(texto)
    } else if (!h.length || (!rondas && !casa && !cierre)) sinEmpezar.push(texto)
    else if (!sec && inicio && !cierre) sinCierre.push(texto)
    else listos += 1
  }
  return {
    total: aprendizajes.length,
    listos,
    sinEmpezar,
    sinCierre,
    completo: listos === aprendizajes.length,
  }
}
