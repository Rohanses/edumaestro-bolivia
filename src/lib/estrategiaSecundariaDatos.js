/**
 * Lo fijo de la Estrategia Nacional en Secundaria, copiado del documento del
 * Ministerio: «Estrategia Nacional de Fortalecimiento de Logro de Aprendizajes.
 * Orientaciones Metodológicas según Áreas de Saberes y Conocimientos»
 * (Dirección General de Educación Secundaria, Minedu 2026). Escrito a mano,
 * sin IA. Las 114 actividades del Anexo 1 están en
 * estrategiaSecundariaActividades.js (generado).
 *
 * A diferencia de Primaria, Secundaria NO tiene una lista de aprendizajes
 * fundamentales por año: el documento trabaja cinco capacidades, con cuatro
 * criterios de evaluación cada una (punto 5.1). Por eso aquí la unidad es la
 * capacidad con su criterio, y no se inventa una lista por año.
 */

// Punto 3: las cinco capacidades fundamentales y lo que se espera de cada una.
export const CAPACIDADES = [
  {
    k: 'lec',
    nombre: 'Lectura',
    descripcion:
      'Comprende, interpreta, evalúa y utiliza información de diversos tipos de textos para resolver situaciones, construir explicaciones y fundamentar decisiones.',
  },
  {
    k: 'esc',
    nombre: 'Escritura',
    descripcion:
      'Produce textos escritos y multimodales adecuados al propósito, destinatario, género y contexto, demostrando coherencia, cohesión, corrección lingüística y capacidad de revisión reflexiva.',
  },
  {
    k: 'ora',
    nombre: 'Comunicación oral',
    descripcion:
      'Comunica ideas de manera fluida, clara, pertinente y respetuosa; formula posturas, las sustenta con razones y evidencias, escucha diversas perspectivas, responde objeciones y reestructura sus argumentos.',
  },
  {
    k: 'log',
    nombre: 'Pensamiento lógico-matemático',
    descripcion:
      'Comprende y representa situaciones, identifica relaciones, formula estrategias, resuelve problemas, verifica resultados, modeliza fenómenos y comunica razonamientos matemáticos.',
  },
  {
    k: 'ind',
    nombre: 'Indagación científica',
    descripcion:
      'Formula preguntas de investigación, plantea hipótesis, diseña procedimientos, recoge y analiza evidencias, construye conclusiones y comunica resultados.',
  },
]

// Punto 5.1: criterios de evaluación por capacidad, tal cual.
export const CRITERIOS = {
  lec: [
    'Localiza e interpreta información explícita e implícita en textos complejos.',
    'Realiza inferencias contextuales y de intencionalidad del autor.',
    'Analiza críticamente textos evaluando la validez de los argumentos.',
    'Integra y sintetiza información procedente de distintas fuentes.',
  ],
  esc: [
    'Planifica la producción escrita según el propósito, género y destinatario.',
    'Organiza y desarrolla ideas con estructura lógica y jerarquizada.',
    'Escribe con coherencia, cohesión, adecuación y corrección lingüística.',
    'Revisa, edita y mejora sus textos de manera reflexiva.',
  ],
  ora: [
    'Expresa ideas con claridad, fluidez y corrección temática.',
    'Sustenta posiciones propias con razones sólidas y evidencias validadas.',
    'Escucha y responde asertivamente a otras perspectivas u objeciones.',
    'Usa recursos verbales, paraverbales y no verbales de manera pertinente.',
  ],
  log: [
    'Comprende y representa situaciones problemáticas del entorno.',
    'Aplica estrategias pertinentes de resolución y algoritmos matemáticos.',
    'Verifica procedimientos y comunica formalmente los resultados.',
    'Transfiere conceptos y modelos matemáticos a nuevas situaciones.',
  ],
  ind: [
    'Formula preguntas investigables y operacionalizables.',
    'Desarrolla procesos de indagación y diseños experimentales/de campo.',
    'Analiza evidencias cuantitativas y cualitativas de forma rigurosa.',
    'Construye y comunica conclusiones fundamentadas en evidencia.',
  ],
}

// Punto 5.2: los tres niveles de desempeño. Se guardan con las mismas letras
// que la Ruta de Primaria (N, P, L) para que el respaldo en la cuenta y el
// informe sirvan igual, pero en Secundaria el primero se llama «Inicial», no
// «No logrado».
export const NIVELES_SEC = {
  N: {
    etiqueta: 'Inicial',
    corto: 'I',
    descriptor:
      'Evidencia aprendizajes básicos y fragmentados, realizan actividades con apoyo frecuente y directo para comprender consignas o resolver tareas simples.',
    accion:
      'Ofrecer andamiaje individualizado, modelado paso a paso y tutoría entre pares para recuperar aprendizajes.',
  },
  P: {
    etiqueta: 'En proceso',
    corto: 'EP',
    descriptor:
      'Evidencia avances significativos y desarrolla las actividades con orientación general, práctica guiada y retroalimentación oportuna.',
    accion:
      'Brindar retroalimentación descriptiva, fomentar la autoevaluación y promover ejercicios de dificultad gradual.',
  },
  L: {
    etiqueta: 'Logrado',
    corto: 'L',
    descriptor:
      'Demuestra el aprendizaje esperado con autonomía, solidez y capacidad para aplicarlo de manera transferible en diferentes situaciones y contextos.',
    accion:
      'Promover actividades de profundización, transferencia a proyectos complejos y roles de monitoreo colaborativo.',
  },
}

// Punto 4: las orientaciones generales por capacidad. Son las que van cuando
// el Anexo 1 no trae actividad para el área (Lengua Extranjera, Lengua
// Originaria, o lógico-matemático en Biología-Geografía, Cosmovisiones y
// Valores). Se rotulan como orientación general, no como actividad del área.
// [qué se hace, evidencia]: la evidencia es una de las que el documento pone en
// la misma fila de la tabla.
export const GENERALES = {
  lec: [
    [
      'Lectura guiada e individual de fuentes secundarias, artículos científicos y documentos gráficos.',
      'Fichas de lectura analítica.',
    ],
    [
      'Análisis de la estructura textual: identificación de idea central, premisas y conclusiones en textos discontinuos y multimodales.',
      'Organizadores gráficos y esquemas conceptuales.',
    ],
    [
      'Taller de inferencias críticas y detección de sesgos o intencionalidad del autor.',
      'Resúmenes explicativos integrando múltiples fuentes.',
    ],
  ],
  esc: [
    [
      'Talleres de escritura: redacción de oraciones, tipos de párrafos y tipos de textos. Estructura argumentativa (Tesis - Argumento - Evidencia).',
      'Textos argumentativos y ensayos breves.',
    ],
    [
      'Ejercicios de reescritura y cohesión textual utilizando conectores lógicos e intercalación de citas bibliográficas.',
      'Artículos de opinión o infografías multimodales.',
    ],
    [
      'Talleres de coevaluación y edición entre pares enfocados en la corrección gramatical y adecuación al destinatario.',
      'Borradores corregidos y fichas de autorrevisión.',
    ],
  ],
  ora: [
    [
      'Círculos de debate y simulación de foro de discusión sobre problemáticas socio-productivas.',
      'Registros de participación y listas de cotejo de debate.',
    ],
    [
      'Disertaciones relámpago con apoyo visual sosteniendo una postura con evidencias.',
      'Audios o podcasts educativos breves.',
    ],
    [
      'Ejercicios de escucha activa: toma de apuntes, formulación de réplicas estructuradas y paráfrasis del argumento opuesto.',
      'Rúbricas de evaluación de expresión oral y recursos no verbales.',
    ],
  ],
  log: [
    [
      'Análisis y resolución de problemas contextualizados aplicados al entorno socio-productivo.',
      'Guías de problemas resueltos y fundamentados.',
    ],
    [
      'Interpretación, modelización e interrelación de datos en tablas, gráficos estadísticos y expresiones algebraicas.',
      'Interpretaciones escritas de datos estadísticos y gráficos.',
    ],
    [
      'Verificación y comunicación del procedimiento: exposición del razonamiento matemático empleado para validar resultados.',
      'Informes de modelación de situaciones reales.',
    ],
  ],
  ind: [
    [
      'Formulación de preguntas investigables a partir de observaciones directas o dilemas socio-ambientales.',
      'Registros y bitácoras de indagación.',
    ],
    [
      'Planteamiento de hipótesis de trabajo y diseño simplificado de protocolos experimentales o de campo.',
      'Diagramas de causa-efecto y conclusiones fundamentadas.',
    ],
    [
      'Recolección, sistematización de datos primarios/secundarios y contraste de evidencias para construir conclusiones válidas.',
      'Informes sintéticos de investigación escolar o de laboratorio.',
    ],
  ],
}

// Cómo se reconoce cada área de Secundaria por su nombre en el PDC o en el
// Cuaderno, y cómo la llama el documento. `lex` y `lor` no tienen actividades
// en el Anexo 1: usan las orientaciones generales.
export const AREAS_SEC = [
  ['bio', /biologia|geografia/, 'Biología-Geografía'],
  // Antes que Física: «Educación Física y Deportes» también dice «física».
  ['ef', /educacion fisica/, 'Educación Física'],
  ['fis', /fisica/, 'Física'],
  ['qui', /quimica/, 'Química'],
  ['mat', /matematic/, 'Matemáticas'],
  ['tec', /tecnica/, 'Técnica Tecnológica General'],
  ['lex', /extranjera/, 'Lengua Extranjera'],
  // Antes que Lengua Originaria: «Comunicación y Lenguajes: Lengua Castellana y
  // Originaria» es Comunicación.
  ['cyl', /comunicacion|lenguaje/, 'Comunicación y Lenguajes'],
  ['lor', /originaria/, 'Lengua Originaria'],
  ['cs', /ciencias sociales/, 'Ciencias Sociales'],
  ['apv', /artes plastic/, 'Artes Plásticas y Visuales'],
  ['mus', /musical/, 'Educación Musical'],
  ['cos', /cosmovision|filosof|psicolog/, 'Cosmovisiones, Filosofía y Psicología'],
  ['val', /valores|espiritual|religion/, 'Valores, Espiritualidades y Religiones'],
]

export const FUENTE_SEC =
  'Minedu (2026). Estrategia Nacional de Fortalecimiento de Logro de Aprendizajes. Orientaciones Metodológicas según Áreas de Saberes y Conocimientos (Educación Secundaria)'
