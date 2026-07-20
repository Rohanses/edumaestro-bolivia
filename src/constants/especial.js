// ─────────────────────────────────────────────────────────────────────────────
// ÁMBITO DE EDUCACIÓN ESPECIAL — constantes (modalidad «Esp.»).
//
// Fuentes rectoras (elegidas por el usuario):
//  • Guía Metodológica para la Planificación Educativa de Maestras y Maestros
//    del Ámbito de Educación Especial (MinEdu, enero 2026) → estructura del PDC.
//  • Lineamientos Curriculares 2023 + Guía Curricular para la Atención
//    Educativa a Estudiantes con Discapacidad Intelectual 2023 (RM 1040/2022)
//    → currículo específico (niveles, áreas, contenidos).
//
// v1: área de atención DISCAPACIDAD INTELECTUAL, modalidad directa en Centros
// de Educación Especial (CEE), con el Currículo Específico de Independencia
// Personal y Social. El PDC (Guía 2026, 1.1.2.3) es trimestral:
//   Datos generales → Objetivo holístico ANUAL → Objetivo del trimestre →
//   tabla [Áreas · Contenidos · Estrategias metodológicas · Materiales
//   educativos · Criterios de evaluación · Resultados] → Adaptaciones
//   curriculares por estudiante → firmas.
// ─────────────────────────────────────────────────────────────────────────────

export const NIVEL_ESPECIAL = 'Especial'
export const ETIQUETA_ESPECIAL_CORTA = 'Esp.'

export const ENCABEZADO_ESPECIAL =
  'PLAN DE DESARROLLO CURRICULAR — ÁMBITO DE EDUCACIÓN ESPECIAL'

// Áreas de atención habilitadas. Cada una define su INSTRUMENTO según la Guía
// 2026: Discapacidad Intelectual → PDC trimestral por grado; Dificultades en el
// Aprendizaje → Plan Semestral INDIVIDUAL (por estudiante, modalidad directa).
// Las demás (visual, auditiva, física-motora, TEA, talento) entran después.
export const AREAS_ATENCION = ['Discapacidad Intelectual', 'Dificultades en el Aprendizaje']

// ── Dificultades en el Aprendizaje (Guía 2026, secc. 2.3) ────────────────────
// Plan Semestral del Programa de Atención, modalidad directa en CEE, individual
// (turno alterno al aula regular, máx. 1 año). El maestro prioriza SOLO las
// filas pertinentes al PAI del estudiante; no se abordan todas a la vez.
export const ENCABEZADO_DIFICULTADES =
  'PLAN SEMESTRAL — PROGRAMA DE ATENCIÓN PARA ESTUDIANTES CON DIFICULTADES EN EL APRENDIZAJE'

export const AREAS_DIFICULTADES = [
  'Funciones Motoras',
  'Funciones Cognitivas',
  'Funciones Ejecutivas',
  'Funciones Socioemocionales',
  'Lectura',
  'Escritura',
  'Razonamiento Lógico-Verbal',
  'Cálculo Matemático',
]

// Detalle de cada fila del cuadro oficial (ayuda en la UI).
export const DETALLE_AREAS_DIFICULTADES = {
  'Funciones Motoras': 'esquema corporal, motricidad fina/gruesa, lateralidad',
  'Funciones Cognitivas': 'atención sostenida, memoria de trabajo, percepción',
  'Funciones Ejecutivas': 'planificación, organización, inhibición, flexibilidad',
  'Funciones Socioemocionales': 'autoestima, autorregulación, adaptabilidad',
  Lectura: 'conciencia fonológica, decodificación, velocidad lectora',
  Escritura: 'grafía, ortografía, estructuración de textos',
  'Razonamiento Lógico-Verbal': 'comprensión, inferencia, secuenciación',
  'Cálculo Matemático': 'nociones numéricas, operaciones, resolución de problemas',
}

export const SEMESTRES = [1, 2]

// En el catálogo, los contenidos de Dificultades se guardan con grado='Único'
// (el programa es individual, sin grados) y trimestre = semestre (1-2).
export const GRADO_DIFICULTADES = 'Único'

export const OBJETIVO_DIFICULTADES =
  'Fortalecer las funciones básicas (motoras, cognitivas, ejecutivas y socioemocionales) e inducir la recuperación del rezago académico en lectura, escritura, razonamiento verbal y lógico y cálculo matemático, mediante una intervención intensiva y focalizada según el Plan de Atención Individual del estudiante.'

// Niveles ("programas") del Currículo Específico para Discapacidad Intelectual
// en modalidad directa, con sus años/grados y las áreas curriculares de cada
// uno (cuadros de carga horaria + desglose de la Guía Curricular 2023).
export const PROGRAMAS_ESPECIAL = {
  'Independencia Personal': {
    grados: ['1°', '2°'],
    etiquetaGrado: 'Año',
    edades: '4 a 6-9 años aprox.',
    areas: [
      'Comunicación y Lenguaje',
      'Actividades Básicas de la Vida Diaria',
      'Actividades Instrumentales de la Vida Diaria',
      'Funciones Básicas para el Aprendizaje',
      'Trabajo Comunitario y Conocimiento Social',
    ],
    objetivo:
      'Que las y los estudiantes adquieran, desarrollen y consoliden aprendizajes relacionados con la comunicación, la higiene, el vestido y la alimentación, las funciones cognitivas superiores y actitudes positivas hacia la relación social y el trabajo comunitario, para resolver diversas situaciones de carácter personal y social.',
  },
  'Independencia Social': {
    grados: ['1°', '2°', '3°', '4°', '5°', '6°'],
    etiquetaGrado: 'Grado',
    edades: '6-9 a 12-14 años aprox.',
    // Las Actividades de la Vida Diaria son TRANSVERSALES en este nivel (la
    // guía indica que no se desarrollan como área propia).
    areas: [
      'Valores, Espiritualidad y Religiones',
      'Comunicación y Lenguajes',
      'Matemática',
      'Ciencias Naturales',
      'Ciencias Sociales',
      'Educación Física y Deportiva',
      'Educación Musical',
      'Educación Plástica y Orientación Vocacional',
    ],
    objetivo:
      'Que las y los estudiantes desarrollen las dimensiones del ser en grupo y en comunidad mediante la organización educativa comunitaria y la interacción entre pares, alcanzando los objetivos de cada grado con desarrollo curricular diversificado y las Actividades de la Vida Diaria como eje transversal.',
  },
}

export const PROGRAMAS = Object.keys(PROGRAMAS_ESPECIAL)

export const TRIMESTRES_ESPECIAL = [1, 2, 3]

// Objetivo holístico anual de respaldo (el maestro redacta el suyo; este texto
// orienta desde el enfoque del ámbito: MESCP + educación inclusiva).
export const OBJETIVO_HOLISTICO_ESPECIAL =
  'Desarrollamos capacidades, potencialidades y habilidades de las y los estudiantes con discapacidad intelectual, mediante procesos educativos integrales y adaptados a sus características, necesidades y expectativas, promoviendo su independencia personal y social, la práctica de valores sociocomunitarios y la participación de la familia, para avanzar hacia su inclusión plena en la comunidad en el marco del Modelo Educativo Sociocomunitario Productivo.'
