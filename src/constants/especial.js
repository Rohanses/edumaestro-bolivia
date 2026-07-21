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
// 2026 (ver CONFIG_ATENCION al final): Discapacidad Intelectual → PDC
// trimestral por grado; Dificultades en el Aprendizaje → Plan Semestral
// INDIVIDUAL; Discapacidad Visual → Plan Pedagógico Individual por Etapa.
// Las demás (auditiva, física-motora, TEA, talento) entran después.
export const AREAS_ATENCION = [
  'Discapacidad Intelectual',
  'Dificultades en el Aprendizaje',
  'Discapacidad Visual',
]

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

// ── Discapacidad Visual (Guía 2026, secc. 1.3 + Currículo Específico 2023) ───
// Instrumento propio: PLAN PEDAGÓGICO INDIVIDUAL POR ETAPA – ÁREA – PROGRAMA,
// semestral y POR ESTUDIANTE. Cada etapa dura de 30 a 60 días calendario y se
// planifica con [N° de etapa · Objetivo por producto · Contenido · Tiempo ·
// Actividades · Resultados]. El catálogo se guarda con grado='Único' y
// eje_articulador = programa (varias áreas se repiten entre programas).
export const ENCABEZADO_VISUAL =
  'PLAN PEDAGÓGICO INDIVIDUAL POR ETAPA – ÁREA – PROGRAMA'

// Grado de discapacidad visual según el carnet del Instituto Boliviano de la
// Ceguera (la discapacidad visual múltiple requiere confirmación certificada).
export const GRADOS_DISCAPACIDAD_VISUAL = [
  'Ceguera total',
  'Baja visión',
  'Discapacidad visual múltiple',
]

// Programas de la Modalidad Directa con sus Áreas de Aprendizaje (Currículo
// Específico 2023, secc. 3 + cuadro de carga horaria).
export const PROGRAMAS_VISUAL = {
  'Atención Temprana, Desarrollo Sensorial y Psicomotriz': {
    edades: '0 a 3-4 años · máx. 4 años · 16 h/mes',
    areas: [
      'Estimulación Temprana y Desarrollo Psicomotriz',
      'Lenguaje y Comunicación',
      'Preparación para las Actividades de la Vida Diaria',
    ],
    objetivo:
      'Brindar atención educativa oportuna a niñas y niños con ceguera o baja visión desde la edad temprana, estimulando el desarrollo sensorial, psicomotriz y comunicativo de manera integral, para posibilitar el desarrollo armónico de sus capacidades y su relación activa con el entorno.',
  },
  'Aprestamiento a los Procesos Educativos Regulares': {
    edades: '4 a 7 años · máx. 3 años · 48 h/mes agrupada o 16 h/mes individual',
    areas: [
      'Aprestamiento a la Comunicación Verbal y Escrita en Braille o Macrotipo',
      'Aprestamiento al Razonamiento Lógico',
      'Actividades de la Vida Diaria',
      'Orientación y Movilidad',
    ],
    objetivo:
      'Preparar a las y los estudiantes con discapacidad visual en la comunicación verbal y escrita en sistema Braille o macrotipo, el razonamiento lógico, las actividades de la vida diaria y la orientación y movilidad, para su nivelación e inclusión oportuna en los procesos educativos regulares.',
  },
  'Rehabilitación y/o Habilitación Funcional': {
    edades: '8 años en adelante · 24-32 h/mes',
    areas: [
      'Actividades de la Vida Diaria',
      'Orientación y Movilidad',
      'Lectura y Escritura en Braille, Signografía Matemática y Ábaco',
    ],
    objetivo:
      'Desarrollar procesos de rehabilitación y habilitación funcional en actividades de la vida diaria, orientación y movilidad y lectura y escritura en sistema Braille, signografía matemática y ábaco, para que las personas que adquirieron la discapacidad visual recuperen y consoliden su independencia y autonomía personal, familiar y social.',
  },
  'Atención a Estudiantes con Discapacidad Visual Múltiple': {
    edades: 'según momento educativo · 40-60 h/mes',
    areas: [
      'Estimulación y Desarrollo Psicomotriz',
      'Musicoterapia, Lenguaje y Comunicación',
      'Actividades de la Vida Diaria',
      'Razonamiento Lógico, Lenguaje y Comunicación',
      'Motricidad, Orientación y Movilidad',
      'Independencia y Transición a la Vida Adulta',
      'Tareas Educativas Diversificadas',
    ],
    objetivo:
      'Atender de manera personalizada a estudiantes con discapacidad visual múltiple a través de momentos educativos progresivos de estimulación, independencia personal y transición a la vida adulta, según sus necesidades, potencialidades y ritmos de aprendizaje.',
  },
  'Formación Técnico Productiva y Rehabilitación Profesional': {
    edades: '10 años en adelante · sujeto a la carrera técnica acreditada',
    areas: ['Formación Técnico Productiva y Rehabilitación Profesional'],
    objetivo:
      'Apoyar la formación técnico productiva laboral y la rehabilitación profesional de las personas con discapacidad visual, articulada con la educación técnica acreditada, para su inclusión sociolaboral y el disfrute de una vida adulta independiente.',
  },
  'Taller de Educación Física, Deportes y Recreación': {
    edades: '4 años en adelante · 16 h/mes',
    areas: ['Educación Física, Deportes y Recreación'],
    objetivo:
      'Fortalecer el desarrollo físico, la salud y la recreación de las y los estudiantes con discapacidad visual mediante actividades deportivas y recreativas adaptadas, consolidando el esquema corporal, la postura y la confianza en el movimiento.',
  },
  'Taller de Educación Musical': {
    edades: '4 años en adelante · 16 h/mes',
    areas: ['Educación Musical'],
    objetivo:
      'Desarrollar las aptitudes musicales y artísticas de las y los estudiantes con discapacidad visual mediante la exploración auditiva, rítmica, vocal e instrumental, como medio de expresión, comunicación y participación sociocomunitaria.',
  },
}

export const OBJETIVO_HOLISTICO_VISUAL =
  'Desarrollamos capacidades, potencialidades y habilidades de las y los estudiantes con ceguera, baja visión o discapacidad visual múltiple, mediante procesos educativos oportunos y pertinentes basados en el currículo específico, fortaleciendo el sistema Braille, la orientación y movilidad y las actividades de la vida diaria, para lograr su independencia y autonomía personal, familiar y social en el marco del Modelo Educativo Sociocomunitario Productivo.'

// ── Configuración por área de atención ───────────────────────────────────────
// Cada atención declara su instrumento oficial y los datos que la página, el
// editor y el generador .docx necesitan para ramificarse SIN banderas sueltas.
// instrumento: 'pdc-trimestral' (parrilla por áreas del trimestre) ·
// 'plan-semestral-individual' (misma parrilla, semestral y por estudiante) ·
// 'plan-pedagogico-etapas' (etapas de 30-60 días, semestral y por estudiante).
export const CONFIG_ATENCION = {
  'Discapacidad Intelectual': {
    instrumento: 'pdc-trimestral',
    encabezado: ENCABEZADO_ESPECIAL,
    titulo: null, // el editor muestra el programa elegido
    periodo: 'trimestre',
    periodos: TRIMESTRES_ESPECIAL,
    programas: PROGRAMAS_ESPECIAL,
    individual: false,
    conAdaptaciones: true,
    objetivoAnual: OBJETIVO_HOLISTICO_ESPECIAL,
    nota: 'Las demás áreas de atención se irán habilitando con sus guías curriculares.',
  },
  'Dificultades en el Aprendizaje': {
    instrumento: 'plan-semestral-individual',
    encabezado: ENCABEZADO_DIFICULTADES,
    titulo: 'Plan Semestral Individual',
    periodo: 'semestre',
    periodos: SEMESTRES,
    programas: null, // áreas fijas del cuadro oficial, sin programas
    areas: AREAS_DIFICULTADES,
    detalleAreas: DETALLE_AREAS_DIFICULTADES,
    grado: GRADO_DIFICULTADES,
    sufijoArea: 'Atención Directa', // pdcs.area = atención · sufijo
    individual: true,
    conAdaptaciones: true,
    objetivoAnual: OBJETIVO_HOLISTICO_ESPECIAL,
    objetivoPeriodo: OBJETIVO_DIFICULTADES,
    nota: 'Plan Semestral INDIVIDUAL (Guía 2026): intervención en turno alterno al aula regular, máximo un año.',
  },
  'Discapacidad Visual': {
    instrumento: 'plan-pedagogico-etapas',
    encabezado: ENCABEZADO_VISUAL,
    titulo: 'Plan Pedagógico Individual por Etapa',
    periodo: 'semestre',
    periodos: SEMESTRES,
    programas: PROGRAMAS_VISUAL,
    grado: 'Único',
    seleccionUnica: true, // el plan oficial es por UN área-programa
    individual: true,
    conAdaptaciones: false, // el formato oficial no lleva sección de adaptaciones
    objetivoAnual: OBJETIVO_HOLISTICO_VISUAL,
    nota: 'Plan Pedagógico Individual por Etapa – Área – Programa (Guía 2026): semestral, por estudiante, con etapas de 30 a 60 días.',
  },
}

export const configAtencion = (atencion) =>
  CONFIG_ATENCION[atencion] ?? CONFIG_ATENCION['Discapacidad Intelectual']

// Valores de pdcs.area que produce este ámbito (para filtros del Historial).
export const AREAS_GUARDADAS_ESPECIAL = Object.entries(CONFIG_ATENCION).flatMap(
  ([atencion, cfg]) =>
    cfg.programas
      ? Object.keys(cfg.programas).map((p) => `${atencion} · ${p}`)
      : [`${atencion} · ${cfg.sufijoArea}`],
)
