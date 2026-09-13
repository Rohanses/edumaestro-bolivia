/**
 * Formatos de salida del PDC.
 *
 * El maestro elige con qué tabla quiere su documento. No es una preferencia
 * estética: distintas direcciones distritales piden distintas columnas, y hasta
 * ahora la app imponía una sola por nivel.
 *
 * Los tres comparten las columnas de trabajo (contenidos, momentos, recursos,
 * criterios) y se diferencian en la quinta:
 *
 *   A · Períodos          — cuántos períodos ocupa cada semana.
 *   B · Perfiles de salida — qué debe lograr el estudiante al terminar el año,
 *                            según los Planes y Programas 2023.
 *   C · Globalizado        — la tabla de 5 columnas de Inicial, donde la
 *                            primera agrupa los campos en vez de repetir el
 *                            objetivo. Queda para el final.
 *
 * `columnas` es la fuente de verdad de la miniatura: se dibuja desde aquí, así
 * que no puede desfasarse del documento como sí lo haría una imagen fija. Los
 * `ancho` son los MISMOS twips que usa docxGenerator, para que la proporción
 * de la miniatura sea la del papel y no una aproximación a ojo.
 */

// El de siempre EN CADA NIVEL. Inicial NO elige: su documento es siempre el
// globalizado —la tabla oficial de 5 columnas—, así que es su único formato y
// el selector ni siquiera aparece. Quien tuviera guardado otro id recibe el
// globalizado igual, porque `formatoValido` cae al de por defecto.
export const FORMATO_POR_DEFECTO = {
  Inicial: 'globalizado',
  Primaria: 'periodos',
  Secundaria: 'periodos',
  BTH: 'periodos',
  CEA: 'modulos',
}

export const formatoPorDefecto = (nivel) => FORMATO_POR_DEFECTO[nivel] ?? 'periodos'

export const FORMATOS_PDC = {
  periodos: {
    id: 'periodos',
    letra: 'A',
    nombre: 'Con períodos',
    resumen: 'El formato de siempre. La quinta columna dice cuántos períodos ocupa cada semana.',
    // Contenidos era la columna más angosta con el texto más largo: cada semana
    // se estiraba hacia abajo mientras Recursos quedaba en blanco. Medido sobre
    // PDC reales, así un PDC de un área baja de 3 hojas a 2. Estos anchos son
    // los del Word Y los de la vista previa: se definen sólo aquí.
    columnas: [
      { etiqueta: 'Objetivo de aprendizaje', ancho: 1350, fusionada: true },
      { etiqueta: 'Contenidos', ancho: 2300 },
      { etiqueta: 'Momentos del proceso formativo', ancho: 3050 },
      { etiqueta: 'Recursos', ancho: 1350 },
      { etiqueta: 'Períodos', ancho: 600, destacada: true },
      { etiqueta: 'Criterios de evaluación', ancho: 1816 },
    ],
    niveles: ['Primaria', 'Secundaria', 'BTH'],
  },

  perfiles: {
    id: 'perfiles',
    letra: 'B',
    nombre: 'Con perfiles de salida',
    resumen:
      'El mismo que A, pero en vez de los períodos muestra los perfiles de salida del año, tal como vienen en los Planes y Programas.',
    columnas: [
      { etiqueta: 'Objetivo de aprendizaje', ancho: 1200, fusionada: true },
      { etiqueta: 'Contenidos', ancho: 1500 },
      { etiqueta: 'Momentos del proceso formativo', ancho: 2500 },
      { etiqueta: 'Recursos', ancho: 1300 },
      { etiqueta: 'Perfiles de salida', ancho: 2100, destacada: true, fusionada: true },
      { etiqueta: 'Criterios de evaluación', ancho: 1866 },
    ],
    // Primaria y Secundaria toman los perfiles de cat_perfiles_salida (por área).
    // Inicial ya no aparece aquí: su documento es SIEMPRE el globalizado, que
    // trae los perfiles en su propia columna.
    niveles: ['Primaria', 'Secundaria', 'BTH'],
  },

  // El documento de CEA NO es un PDC. Los Centros de Educación Alternativa
  // entregan una PLANIFICACIÓN MODULAR (RM 0001/2026 Alternativa, art. 28.I.a.2)
  // con otras columnas: la unidad temática encabeza, la metodología reúne los
  // cuatro momentos y la evaluación va por dimensiones —con DECIDIR, que en
  // Educación Regular no lleva criterio pero en EPJA tiene 10 puntos propios
  // (RM 0183/2024, art. 13)—. Los anchos salen del documento real que usan los
  // facilitadores.
  modulos: {
    id: 'modulos',
    letra: 'M',
    nombre: 'Planificación modular (CEA)',
    resumen:
      'El formato de los Centros de Educación Alternativa: unidad temática, contenidos mínimos, metodología por momentos, recursos, tiempo y evaluación por dimensiones.',
    columnas: [
      { etiqueta: 'Unidad temática', ancho: 1800, fusionada: true },
      { etiqueta: 'Contenidos mínimos', ancho: 2000 },
      { etiqueta: 'Metodología', ancho: 2600 },
      { etiqueta: 'Recursos educativos', ancho: 1700 },
      { etiqueta: 'Tiempo', ancho: 900, destacada: true },
      { etiqueta: 'Evaluación', ancho: 1466 },
    ],
    niveles: ['CEA'],
  },

  // Los DOS instrumentos que usan hoy los CEA, tomados de planificaciones reales
  // de la gestion 2025 (CEA Villa Montes, con sello del Viceministerio). No
  // compiten entre si: la MODULAR planifica el modulo completo del semestre y la
  // de AULA/TALLER planifica como se desarrolla en clase.
  //
  // SIN PSP, y eso es deliberado: los ejemplos de 2025 encabezan con el «TITULO
  // DEL PSP» y traen una columna «Actividades articuladas al PSP», pero en 2026
  // el PSP ya no se maneja —la RM 0001/2026 centralizo la planificacion en el
  // POA—. Donde iba el PSP va el objetivo del POA del centro, y las actividades
  // se articulan a el.
  modular_semestre: {
    id: 'modular_semestre',
    letra: 'M',
    nombre: 'Planificación modular',
    resumen:
      'El módulo completo del semestre: unidades temáticas, temas generadores, actividades articuladas al POA, producto y tiempo.',
    columnas: [
      { etiqueta: 'Contenidos', ancho: 2400, fusionada: true },
      { etiqueta: 'Temas generadores', ancho: 2000 },
      { etiqueta: 'Actividades articuladas al POA', ancho: 2200 },
      { etiqueta: 'Producto', ancho: 2400, destacada: true },
      { etiqueta: 'Tiempo', ancho: 1466 },
    ],
    // FUERA DEL SELECTOR hasta que este pulido: es el unico de los tres que no
    // se reviso columna por columna, y un facilitador podria elegirlo sin saber
    // que esta a medias. El codigo que lo dibuja se queda —funciona— y volver a
    // ofrecerlo es devolver 'CEA' a esta lista.
    niveles: [],
  },

  aula_taller: {
    id: 'aula_taller',
    letra: 'T',
    nombre: 'Planificación aula/taller',
    resumen:
      'El desarrollo en clase: unidades temáticas, momentos metodológicos, estrategias con sus técnicas y procedimientos, recursos y criterios por dimensión.',
    columnas: [
      { etiqueta: 'Contenidos', ancho: 2200, fusionada: true },
      { etiqueta: 'Momentos metodológicos', ancho: 1500 },
      { etiqueta: 'Técnicas', ancho: 1500 },
      { etiqueta: 'Procedimiento', ancho: 2200 },
      { etiqueta: 'Recursos materiales', ancho: 1500 },
      { etiqueta: 'Criterios de evaluación', ancho: 1566 },
    ],
    niveles: ['CEA'],
  },

  globalizado: {
    id: 'globalizado',
    letra: 'C',
    nombre: 'Globalizado (Inicial)',
    resumen:
      'Cinco columnas: la primera agrupa los campos y sus áreas en vez de repetir el objetivo. Una fila por semana.',
    columnas: [
      { etiqueta: 'Campos y sus áreas de saberes', ancho: 2200, fusionada: true },
      { etiqueta: 'Perfiles de salida', ancho: 1800 },
      { etiqueta: 'Momentos del proceso formativo', ancho: 3300 },
      { etiqueta: 'Recursos', ancho: 1600 },
      { etiqueta: 'Criterios de evaluación', ancho: 1566 },
    ],
    niveles: ['Inicial'],
  },
}

/** Los formatos que puede elegir un nivel, en orden A · B · C. */
export function formatosDeNivel(nivel) {
  return Object.values(FORMATOS_PDC).filter((f) => f.niveles.includes(nivel))
}

/** El formato guardado, o el de siempre si no aplica a este nivel. */
export function formatoValido(id, nivel) {
  const f = FORMATOS_PDC[id]
  return f && f.niveles.includes(nivel) ? f.id : formatoPorDefecto(nivel)
}

// ─────────────────────────────────────────────────────────────────────────────
// ORIENTACIÓN DEL PAPEL
//
// El mismo documento en hoja girada: no cambia el contenido ni las columnas,
// sólo el ancho que cada una tiene para respirar. Se añadió porque muchas
// direcciones distritales reciben el PDC apaisado y la app sólo sabía vertical.
//
// Vale para todos los niveles que arma la página del PDC: Educación Regular
// (Inicial, Primaria, Secundaria), BTH —que entrega el PDC de Secundaria— y CEA,
// cuya planificación modular sale de las mismas funciones y por tanto de la
// misma sección de página.
//
// Especial, Modular y Multigrado tienen su propio generador y su propia página,
// así que se resuelven aparte (ver `orientacion` en sus docxGenerator*).
// ─────────────────────────────────────────────────────────────────────────────

export const ORIENTACIONES = [
  {
    id: 'vertical',
    nombre: 'Vertical',
    resumen: 'La hoja de siempre, en pie.',
  },
  {
    id: 'horizontal',
    nombre: 'Horizontal',
    resumen: 'La hoja acostada: las mismas columnas, con más espacio a lo ancho.',
  },
]

const NIVELES_CON_ORIENTACION = ['Inicial', 'Primaria', 'Secundaria', 'BTH', 'CEA']

/** ¿Este nivel puede elegir cómo va la hoja? */
export const puedeElegirOrientacion = (nivel) => NIVELES_CON_ORIENTACION.includes(nivel)

/** La orientación guardada, o la de siempre si no aplica a este nivel. */
export function orientacionValida(id, nivel) {
  if (!puedeElegirOrientacion(nivel)) return 'vertical'
  return ORIENTACIONES.some((o) => o.id === id) ? id : 'vertical'
}
