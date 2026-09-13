/**
 * Los temas del plan que adapta un estudiante.
 *
 * Se guardan como TEXTO con saltos de línea, no como arreglo: es lo que ya
 * imprimen el documento (`parrafosMulti`) y la vista previa
 * (`whitespace-pre-line`), así que varios temas salen como varias líneas en la
 * celda «CONTENIDO» sin tocar el generador. Y los PDC guardados con un solo
 * tema —todos los de hasta hoy— siguen abriéndose sin migrar nada.
 *
 * Vive fuera del componente porque es lógica pura y así se prueba sin montar
 * la ventana entera.
 */

/** Los temas marcados, sin líneas en blanco. */
export const temasDeAdaptacion = (estudiante) =>
  String(estudiante?.contenido ?? '')
    .split('\n')
    .map((t) => t.trim())
    .filter(Boolean)

/**
 * Marca o desmarca un tema conservando el ORDEN DEL PLAN.
 *
 * El orden importa: la celda del documento se lee junto a las semanas, y una
 * lista en otro orden obliga al director a buscar. Los temas que ya no están en
 * el plan —un PDC clonado, un tema que se quitó después de adaptarlo— se
 * conservan al final en vez de perderse.
 */
export function alternarTemaAdaptado(estudiante, titulo, contenidosDelPlan = []) {
  const actuales = temasDeAdaptacion(estudiante)
  const siguientes = actuales.includes(titulo)
    ? actuales.filter((t) => t !== titulo)
    : [...actuales, titulo]
  const orden = contenidosDelPlan.map((c) => c?.titulo).filter(Boolean)
  return [
    ...orden.filter((t) => siguientes.includes(t)),
    ...siguientes.filter((t) => !orden.includes(t)),
  ].join('\n')
}

/**
 * Los estudiantes que de verdad tienen algo escrito. Lo usan el Word y la vista
 * previa: si no hay ninguno, la tabla de adaptaciones significativas no se
 * imprime. Sus filas en blanco solas ocupaban una hoja casi vacía al final.
 */
export const estudiantesConAdaptacion = (significativas) =>
  Array.isArray(significativas)
    ? significativas.filter(
        (e) =>
          e && (e.contenido || e.tipo || e.adaptacion || e.criterio || e.barrera || e.indicador),
      )
    : []
