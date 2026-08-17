// ─────────────────────────────────────────────────────────────────────────────
// EVALUACIÓN CUALITATIVA — EDUCACIÓN ESPECIAL, MODALIDAD DIRECTA
//
// Ámbito: Discapacidad Intelectual en Modalidad Directa. NO se aplica al plan
// por etapas de Discapacidad Visual ni al plan modular de Técnica, que tienen
// instrumentos propios.
//
// Fuentes:
//  • R.M. 0186/2024 — Reglamento para la Evaluación de Procesos y Programas de
//    Atención Educativa de Estudiantes con Discapacidad y Dificultades en el
//    Aprendizaje, Modalidad Directa.
//  • Guía Curricular para la Atención Educativa a Estudiantes con Discapacidad
//    Intelectual (R.M. 1040/2022, publicada 2023).
//  • Guía Metodológica para la Planificación Educativa del ámbito de Educación
//    Especial.
//
// REGLA CENTRAL: en Modalidad Directa la evaluación es CUALITATIVA. No se usa
// la escala numérica de Educación Regular —copiarla entre subsistemas es uno de
// los errores que la normativa señala expresamente.
// ─────────────────────────────────────────────────────────────────────────────

/**
 * Los tres estados cualitativos con los que se registra el logro.
 * El orden es de menor a mayor logro: la UI y el .docx lo respetan.
 */
export const INDICADORES_CUALITATIVOS = [
  {
    codigo: 'N.A.O.',
    nombre: 'No alcanzó los objetivos planificados',
    // La guía insiste en esto porque el código se lee como veredicto sobre la
    // persona cuando en realidad interpela a la planificación.
    interpretacion:
      'Requiere reajustar metodología, apoyos, adaptaciones, materiales, tiempo o condiciones. No equivale a incapacidad permanente.',
  },
  {
    codigo: 'A.O.C.A.',
    nombre: 'Alcanzó los objetivos con apoyo',
    interpretacion:
      'Logra el objetivo con un apoyo identificado. Debe describirse CUÁL apoyo necesita y planificarse su retirada gradual.',
  },
  {
    codigo: 'A.O.S.A.',
    nombre: 'Alcanzó los objetivos sin apoyo',
    interpretacion:
      'Demuestra el objetivo sin apoyo educativo directo y con estabilidad en las situaciones comprobadas.',
  },
]

export const CODIGOS_INDICADOR = INDICADORES_CUALITATIVOS.map((i) => i.codigo)

/**
 * Escala de apoyos, de menor a mayor intensidad. Describe CÓMO se desempeñó,
 * y es lo que vuelve sustentable un A.O.C.A.: sin registrar el apoyo, ese
 * código no dice nada y no permite planificar su retirada.
 *
 * `SIN_OPORTUNIDAD` no es un nivel: marca que no hubo ocasión de observar, y
 * debe distinguirse de "no lo hizo".
 */
export const SIN_OPORTUNIDAD = 'N/O'

export const ESCALA_APOYOS = [
  { nivel: 0, etiqueta: 'Independiente', corta: 'Indep.' },
  { nivel: 1, etiqueta: 'Señal natural o referencia ambiental', corta: 'Señal natural' },
  { nivel: 2, etiqueta: 'Apoyo visual', corta: 'Visual' },
  { nivel: 3, etiqueta: 'Indicación verbal breve', corta: 'Verbal' },
  { nivel: 4, etiqueta: 'Gesto o modelado', corta: 'Modelado' },
  { nivel: 5, etiqueta: 'Ayuda física parcial', corta: 'Física parcial' },
  { nivel: 6, etiqueta: 'Ayuda física total', corta: 'Física total' },
]

export const NIVEL_INDEPENDIENTE = 0
export const NIVEL_MAXIMO_APOYO = 6

/**
 * Mínimos de generalización. La habilidad se considera adquirida cuando aparece
 * en más de un ambiente y con más de una persona: por eso el reglamento prohíbe
 * registrar A.O.S.A. a partir de una ejecución aislada.
 */
export const MIN_CONTEXTOS_GENERALIZACION = 2
export const MIN_PERSONAS_GENERALIZACION = 2

/**
 * Habilidades de la línea de base funcional (Independencia Personal).
 *
 * Se levanta observando al estudiante en rutinas REALES durante los primeros
 * días, sin anticipar ayudas que oculten su desempeño actual, y sin asignar un
 * nivel por lo que informa otra persona. Es la referencia contra la que se mide
 * el avance: el progreso se compara con la propia línea de base, nunca con el
 * desempeño de otros estudiantes.
 */
export const HABILIDADES_LINEA_BASE = [
  {
    id: 'comunicacion',
    habilidad: 'Comunicación',
    pregunta: '¿Cómo expresa «sí», «no», «ayuda», «baño», «agua», «terminé» y «me duele»?',
  },
  {
    id: 'lavado_manos',
    habilidad: 'Lavado de manos',
    pregunta: '¿Qué pasos inicia, completa u omite? ¿Con qué tipo de apoyo?',
  },
  {
    id: 'higiene_bucal',
    habilidad: 'Higiene bucal',
    pregunta: '¿Reconoce y utiliza los materiales de forma segura? ¿Qué tolera?',
  },
  {
    id: 'vestido',
    habilidad: 'Vestido',
    pregunta: '¿Identifica prendas? ¿Introduce brazos o piernas? ¿Maneja cierres o botones?',
  },
  {
    id: 'alimentacion',
    habilidad: 'Alimentación',
    pregunta: '¿Usa utensilios, bebe, mastica y limpia su espacio con seguridad?',
  },
  {
    id: 'secuencias',
    habilidad: 'Secuencias',
    pregunta: '¿Ordena dos, tres o más imágenes o acciones?',
  },
  {
    id: 'atencion',
    habilidad: 'Atención',
    pregunta: '¿Durante cuánto tiempo participa y qué facilita recuperar la atención?',
  },
  {
    id: 'interaccion',
    habilidad: 'Interacción',
    pregunta: '¿Espera turno, imita, coopera o solicita objetos?',
  },
  {
    id: 'regulacion',
    habilidad: 'Regulación sensorial y emocional',
    pregunta: '¿Qué sonidos, texturas, olores o movimientos facilitan o dificultan la actividad?',
  },
  {
    id: 'salud_seguridad',
    habilidad: 'Salud y seguridad',
    pregunta:
      '¿Existen alergias, dificultad de deglución, movilidad, crisis o medicación informada?',
  },
]

/** Las cuatro dimensiones del MESCP, para clasificar cada criterio observable. */
export const DIMENSIONES = ['Ser', 'Saber', 'Hacer', 'Decidir']
