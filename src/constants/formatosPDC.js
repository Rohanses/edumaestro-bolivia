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

// El de siempre EN CADA NIVEL: Inicial pasó a la tabla globalizada en agosto y
// Primaria/Secundaria nunca la usaron. Quien no elija nada recibe exactamente
// lo que venía recibiendo.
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
    columnas: [
      { etiqueta: 'Objetivo de aprendizaje', ancho: 1400, fusionada: true },
      { etiqueta: 'Contenidos', ancho: 1600 },
      { etiqueta: 'Momentos del proceso formativo', ancho: 3100 },
      { etiqueta: 'Recursos', ancho: 1700 },
      { etiqueta: 'Períodos', ancho: 600, destacada: true },
      { etiqueta: 'Criterios de evaluación', ancho: 2066 },
    ],
    niveles: ['Inicial', 'Primaria', 'Secundaria', 'BTH'],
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
    // Inicial toma los perfiles de constants/perfilesInicial.js (por grado);
    // Primaria y Secundaria de la tabla cat_perfiles_salida (por área).
    niveles: ['Inicial', 'Primaria', 'Secundaria', 'BTH'],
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

  // «Planificacion Semestral por Modulos - Educacion Tecnica Tecnologica
  // Productiva», de la Guia Metodologica para la Planificacion Curricular en los
  // Centros de Educacion Alternativa (Viceministerio de Educacion Alternativa y
  // Especial, p. 33).
  //
  // OJO CON LLAMARLO «OFICIAL»: esa guia es de 2018 y esta marcada como
  // «Documento de trabajo». Los Lineamientos y los Planes y Programas de 2023
  // describen los componentes del modulo pero NO traen plantilla tabulada, y la
  // RM 0001/2026 solo nombra el instrumento. No se encontro una plantilla
  // posterior que la reemplace ni una que la derogue, asi que se ofrece por su
  // fuente y su año, sin afirmar vigencia que no se pudo verificar.
  //
  // Organiza por CAMPO de saberes y remata en el PRODUCTO del modulo —lo que
  // distingue a la formacion productiva—, mientras que el formato que usan los
  // centros organiza por unidad tematica y momentos. Los dos circulan: el
  // facilitador elige el que le pide su direccion distrital.
  semestral: {
    id: 'semestral',
    letra: 'S',
    nombre: 'Semestral por módulos',
    resumen:
      'De la Guía Metodológica del Viceministerio (2018): campos de saberes, tema generador, módulo y temas, objetivo holístico del módulo y producto. Úsalo si tu dirección distrital te pide esta plantilla.',
    columnas: [
      { etiqueta: 'Campos de saberes y conocimientos', ancho: 2000, fusionada: true },
      { etiqueta: 'Tema generador', ancho: 1900 },
      { etiqueta: 'Módulo y temas', ancho: 2600 },
      { etiqueta: 'Objetivo holístico del módulo', ancho: 2400 },
      { etiqueta: 'Producto', ancho: 1566, destacada: true },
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
