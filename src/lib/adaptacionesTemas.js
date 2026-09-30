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
 * La necesidad como se lee en el documento: «Discapacidad visual», «Dificultad
 * de aprendizaje (dislexia)». Sin el subtipo, «Discapacidad» no dice qué barrera
 * se atiende y la dirección no puede revisar si la adaptación corresponde.
 */
export function nombreNecesidad(e) {
  if (!e) return ''
  const tipo = e.tipo === 'Otro' ? e.tipoOtro || 'Otro' : e.tipo || ''
  const sub = String(e.subtipo ?? '')
    .trim()
    .toLowerCase()
  if (!tipo || !sub) return tipo
  return e.tipo === 'Discapacidad' ? `${tipo} ${sub}` : `${tipo} (${sub})`
}

/**
 * Cómo se rotula una fila de la tabla: «Estudiante 2» o, si varios comparten la
 * necesidad y la adaptación, «3 estudiantes». Una fila por necesidad, no por
 * estudiante: con tres TDAH en el curso la tabla repetía tres veces lo mismo.
 */
export function etiquetaFila(e, i) {
  const n = Number(e?.cantidad) || 1
  return n > 1 ? `${n} estudiantes` : `Estudiante ${i + 1}`
}

/** La necesidad con cuántos la comparten, para las tablas sin columna de rótulo. */
export const necesidadConCantidad = (e) =>
  (Number(e?.cantidad) || 1) > 1
    ? `${nombreNecesidad(e)} (${e.cantidad} estudiantes)`
    : nombreNecesidad(e)

/**
 * Los estudiantes que de verdad tienen algo escrito. Lo usan el Word y la vista
 * previa: si no hay ninguno, la tabla de adaptaciones significativas no se
 * imprime. Sus filas en blanco solas ocupaban una hoja casi vacía al final.
 */
export const estudiantesConAdaptacion = (significativas) =>
  Array.isArray(significativas)
    ? significativas.filter(
        (e) =>
          // Los temas solos no cuentan: se marcan al abrir la tarjeta, y 16 PDC
          // guardaron así a un «estudiante» sin necesidad ni adaptación.
          e && (e.tipo || e.adaptacion || e.criterio || e.barrera || e.indicador),
      )
    : []
