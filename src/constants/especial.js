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

// ── Jornada del Centro de Educación Especial ─────────────────────────────────
// En Modalidad Directa la jornada son CINCO periodos de 45 minutos al día, de
// lunes a viernes. El flujo de Educación Regular guarda en
// `pdcs.periodos_semana` la carga del ÁREA (2, 5, 11 h/sem según la RM); un
// plan de Especial cubre la jornada del Centro, no un área suelta, así que ese
// número no se hereda.
export const PERIODOS_DIARIOS_CEE = 5
export const PERIODOS_SEMANA_CEE = PERIODOS_DIARIOS_CEE * 5
export const MINUTOS_POR_PERIODO_CEE = 45

// El Plan Pedagógico por Etapas (Discapacidad Visual) es el único instrumento
// donde el docente declara la carga del estudiante, y la declara MENSUAL.
const SEMANAS_DEL_MES = 4

/**
 * Periodos por semana que se guardan para un plan de Educación Especial.
 *
 * Por defecto es la jornada del Centro. Si el instrumento pide horas
 * pedagógicas mensuales y el docente las escribió, manda su dato: es la carga
 * real de ese estudiante y contradecirla con la jornada sería inventarle horas.
 */
export function periodosSemanaEspecial(cfg, datos = {}) {
  const mensuales = Number(datos?.horas_mensuales)
  if (cfg?.instrumento === 'plan-pedagogico-etapas' && mensuales > 0) {
    return Math.max(1, Math.round(mensuales / SEMANAS_DEL_MES))
  }
  return PERIODOS_SEMANA_CEE
}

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
  'Discapacidad Auditiva',
  'Discapacidad Física Motora',
  'Educación Técnica Tecnológica Productiva',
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

// ── Discapacidad Auditiva (Guía 2026, secc. 1.4 + Currículo Específico 2023) ─
// Instrumento: PLAN ANUAL TRIMESTRALIZADO — grupal, por año de escolaridad,
// con las áreas del Currículo Base de Educación Regular ajustadas al Currículo
// Específico para personas sordas (enfoque bilingüe-bicultural: LSB como
// primera lengua, castellano escrito como segunda). Por trimestre, cada área
// lleva [Contenidos y ejes articuladores · Objetivo holístico · Actividades].
// El área de Comunicación y Lenguajes usa el banco específico (nivel Especial,
// eje_articulador = etapa educativa); las demás, el catálogo regular.
export const ENCABEZADO_AUDITIVA =
  'PLAN ANUAL TRIMESTRALIZADO — ATENCIÓN A ESTUDIANTES CON DISCAPACIDAD AUDITIVA'

export const AREA_ESPECIFICA_AUDITIVA = 'Comunicación y Lenguajes'

export const PROGRAMAS_AUDITIVA = {
  'Educación Primaria Comunitaria Vocacional': {
    grados: ['1°', '2°', '3°', '4°', '5°', '6°'],
    etiquetaGrado: 'Año',
    nivelCatalogo: 'Primaria',
    edades: 'Currículo Base de Primaria + Currículo Específico de personas sordas',
    areas: [
      'Comunicación y Lenguajes',
      'Valores, Espiritualidades y Religiones',
      'Ciencias Sociales',
      'Artes Plásticas y Visuales',
      'Educación Física y Deportes',
      'Educación Musical',
      'Ciencias Naturales',
      'Matemática',
      'Técnica Tecnológica',
    ],
    objetivo:
      'Desarrollamos los procesos educativos del Currículo Base de Educación Primaria Comunitaria Vocacional en concordancia con el Currículo Específico para personas sordas, con la Lengua de Señas Boliviana como primera lengua y el castellano escrito como segunda lengua, ajustados con los resultados de la evaluación diagnóstica de las y los estudiantes.',
  },
  'Educación Inicial en Familia Comunitaria': {
    grados: ['1°', '2°'],
    etiquetaGrado: 'Año',
    nivelCatalogo: 'Inicial',
    edades: 'Currículo Base de Inicial escolarizada + Currículo Específico de personas sordas',
    areas: [
      'Comunicación y Lenguajes',
      'Cosmos y Pensamiento',
      'Comunidad y Sociedad',
      'Vida Tierra Territorio',
      'Ciencia Tecnología y Producción',
    ],
    objetivo:
      'Iniciamos la formación escolarizada de las niñas y los niños sordos desde el enfoque bilingüe-bicultural, desarrollando la Lengua de Señas Boliviana, la identidad cultural Sorda y las capacidades de los campos de saberes del Currículo Base de Educación Inicial en Familia Comunitaria.',
  },
}

// Campo de saberes de cada área del Plan Anual Trimestralizado (cuadro de la
// Guía 2026, 1.4.1.2). En Inicial los campos son sus propias áreas.
export const CAMPO_POR_AREA = {
  // Áreas del Currículo Base regular (Plan Anual Trimestralizado de Auditiva).
  'Valores, Espiritualidades y Religiones': 'Cosmos y Pensamiento',
  'Comunicación y Lenguajes': 'Comunidad y Sociedad',
  'Ciencias Sociales': 'Comunidad y Sociedad',
  'Artes Plásticas y Visuales': 'Comunidad y Sociedad',
  'Educación Física y Deportes': 'Comunidad y Sociedad',
  'Educación Musical': 'Comunidad y Sociedad',
  'Ciencias Naturales': 'Vida Tierra Territorio',
  Matemática: 'Ciencia Tecnología y Producción',
  'Técnica Tecnológica': 'Ciencia Tecnología y Producción',
  // Los campos de Inicial son sus propias áreas.
  'Cosmos y Pensamiento': 'Cosmos y Pensamiento',
  'Comunidad y Sociedad': 'Comunidad y Sociedad',
  'Vida Tierra Territorio': 'Vida Tierra Territorio',
  'Ciencia Tecnología y Producción': 'Ciencia Tecnología y Producción',
  // Áreas del Currículo Específico de Discapacidad Intelectual — las usa el
  // IEP anual, que lleva la columna CAMPOS (Guía 2026, 1.1.2.4).
  // · Independencia Personal:
  'Comunicación y Lenguaje': 'Comunidad y Sociedad',
  'Actividades Básicas de la Vida Diaria': 'Vida Tierra Territorio',
  'Actividades Instrumentales de la Vida Diaria': 'Ciencia Tecnología y Producción',
  'Funciones Básicas para el Aprendizaje': 'Cosmos y Pensamiento',
  'Trabajo Comunitario y Conocimiento Social': 'Comunidad y Sociedad',
  // · Independencia Social (nombres propios del currículo específico):
  'Valores, Espiritualidad y Religiones': 'Cosmos y Pensamiento',
  'Educación Física y Deportiva': 'Comunidad y Sociedad',
  'Educación Plástica y Orientación Vocacional': 'Comunidad y Sociedad',
}

/** Campo de saberes y conocimientos al que pertenece un área ('' si no aplica). */
export const campoDeArea = (area) => CAMPO_POR_AREA[area] ?? ''

export const OBJETIVO_HOLISTICO_AUDITIVA =
  'Desarrollamos capacidades comunicativas, cognitivas y productivas de las y los estudiantes sordos mediante el enfoque bilingüe-bicultural, con la Lengua de Señas Boliviana como primera lengua y el castellano escrito como segunda lengua, articulando el Currículo Base con el Currículo Específico y la identidad cultural de la comunidad Sorda, para su formación integral y su participación plena en la familia, la escuela y la comunidad.'

// ── Discapacidad Física Motora (Guía 2026, secc. 1.5 + Programa de Atención
// Integral 2023) ─────────────────────────────────────────────────────────────
// Instrumento: PLAN DE DESARROLLO CURRICULAR SEMESTRALIZADO, en modalidad
// INDIVIDUAL (con datos del estudiante) o GRUPAL (con número de estudiantes +
// sección de adaptaciones). Reusa la parrilla de 5 columnas [Contenidos ·
// Orientaciones metodológicas · Recursos educativos · Criterios de evaluación ·
// Resultados]. El catálogo se guarda con grado='Único' y eje_articulador =
// programa (la atención no se organiza por grados sino por etapa/programa).
export const ENCABEZADO_FISICA =
  'PLAN DE DESARROLLO CURRICULAR SEMESTRALIZADO — DISCAPACIDAD FÍSICA MOTORA'

export const MODALIDADES_FISICA = ['Individual', 'Grupal']

export const PROGRAMAS_FISICA = {
  'Atención Educativa Temprana': {
    edades: '0 a 5 años · atención temprana individual y grupal',
    areas: [
      'Motricidad y Psicomotricidad',
      'Comunicación, Lenguaje y SAACs',
      'Desarrollo Cognitivo',
      'Socioafectiva y Autonomía Personal',
    ],
    objetivo:
      'Desarrollar de forma temprana e integral las capacidades sensoriomotoras, comunicativas, cognitivas y socioafectivas de las niñas y los niños con discapacidad física motora, mediante el manejo postural adecuado, la estimulación multisensorial y la participación de la familia, para potenciar sus funciones remanentes y compensatorias.',
  },
  'Aprestamiento a Procesos Educativos': {
    edades: 'medios de accesibilidad, aprestamiento escolar y SAACs',
    areas: [
      'Motricidad y Psicomotricidad',
      'Comunicación, Lenguaje y SAACs',
      'Desarrollo Cognitivo',
      'Socioafectiva y Autonomía Personal',
    ],
    objetivo:
      'Preparar a las y los estudiantes con discapacidad física motora para su inclusión en los procesos educativos, mediante los medios de accesibilidad, los sistemas aumentativos y alternativos de comunicación (SAACs) y el desarrollo de los prerrequisitos motores, cognitivos y sociales, con las adaptaciones ergonómicas y curriculares necesarias.',
  },
}

// ── Educación Técnica Tecnológica Productiva (Guía 2026, secc. 1.6 +
// Lineamientos de Formación Técnica Tecnológica Productiva 2023) ─────────────
// Instrumentos MODULARES: el maestro presenta el PLAN SEMESTRAL MODULAR
// (resumen del semestre: [Módulos · Objetivo holístico del módulo · Contenidos
// del módulo · Productos del módulo]) y DOS PLANES MODULARES por semestre
// (detalle de cada módulo: [Contenidos · Orientaciones metodológicas ·
// Recursos · Criterios de evaluación · Producto]).
// Carga horaria: 1.000 h por gestión = 2 semestres de 500 h, cada uno con 2
// módulos de 250 h. El catálogo se guarda con área = MÓDULO y
// eje_articulador = programa.
export const ENCABEZADO_TECNICA =
  'EDUCACIÓN TÉCNICA TECNOLÓGICA PRODUCTIVA — PLANIFICACIÓN MODULAR'

// Especialidades frecuentes en los Centros de Educación Especial (el maestro
// puede escribir otra: la especialidad acreditada varía por CEE).
export const ESPECIALIDADES_TECNICA = [
  'Repostería y panadería',
  'Corte y confección',
  'Carpintería',
  'Agropecuaria',
  'Computación',
  'Belleza y peluquería',
  'Artesanía y manualidades',
  'Gastronomía',
]

export const PROGRAMAS_TECNICA = {
  'Orientación Vocacional': {
    horas: '1.000 h/gestión · 4 módulos de 250 h (2 por semestre)',
    objetivo:
      'Desarrollar habilidades personales y sociales y aptitudes técnicas, a través de estrategias metodológicas y prácticas que permitan fortalecer la capacidad y potencialidad en la formación integral de las y los estudiantes con discapacidad intelectual, para identificar la orientación vocacional y proyectar el aprestamiento a la Educación Técnica Tecnológica Productiva.',
    modulos: [
      {
        nombre: 'Autoconocimiento, intereses y habilidades personales',
        semestre: 1,
        objetivo:
          'Desarrollamos el autoconocimiento de las y los estudiantes mediante el reconocimiento de sus intereses, habilidades y potencialidades, valorando sus capacidades personales, para orientar con seguridad su proyecto vocacional.',
        producto: 'Perfil personal de intereses y habilidades de cada estudiante.',
      },
      {
        nombre: 'Exploración de oficios y áreas ocupacionales',
        semestre: 1,
        objetivo:
          'Exploramos los oficios y áreas ocupacionales del contexto mediante visitas, demostraciones y prácticas vivenciales, asumiendo actitudes de respeto por el trabajo, para ampliar las opciones vocacionales de las y los estudiantes.',
        producto: 'Muestrario de oficios explorados con el registro de las preferencias.',
      },
      {
        nombre: 'Habilidades sociales y hábitos de trabajo',
        semestre: 2,
        objetivo:
          'Fortalecemos las habilidades sociales y los hábitos de trabajo mediante actividades prácticas y cooperativas, practicando la responsabilidad y la puntualidad, para favorecer el desempeño laboral futuro de las y los estudiantes.',
        producto: 'Registro de desempeño en hábitos laborales y trabajo en equipo.',
      },
      {
        nombre: 'Aptitudes técnicas y elección vocacional',
        semestre: 2,
        objetivo:
          'Identificamos las aptitudes técnicas de las y los estudiantes mediante prácticas exploratorias en las especialidades del Centro, valorando sus logros y esfuerzos, para concretar la elección de la especialidad técnica.',
        producto: 'Informe de orientación vocacional con la especialidad elegida.',
      },
    ],
  },
  'Aprestamiento a la Formación Técnica': {
    horas: '1.000 h/gestión · 4 módulos de 250 h (2 por semestre)',
    objetivo:
      'Fortalecer y concretizar capacidades y destrezas prácticas de la especialidad, a través del desarrollo de habilidades prácticas, cognitivas y productivas con la aplicación de materiales y herramientas de trabajo, que permitan la preparación de su aprestamiento a la formación técnica tecnológica para producir y contribuir a la economía personal y familiar.',
    modulos: [
      {
        nombre: 'Seguridad, higiene y organización del espacio de trabajo',
        semestre: 1,
        objetivo:
          'Desarrollamos prácticas de seguridad, higiene y organización en el taller mediante el uso correcto del espacio y los implementos de protección, asumiendo el cuidado de sí mismo y de los demás, para trabajar en condiciones seguras.',
        producto: 'Taller organizado y señalizado con las normas de seguridad aplicadas.',
      },
      {
        nombre: 'Manejo de herramientas y materiales básicos',
        semestre: 1,
        objetivo:
          'Desarrollamos el manejo de las herramientas y materiales básicos de la especialidad mediante prácticas guiadas con adaptaciones, valorando el cuidado de los instrumentos, para adquirir destrezas técnicas fundamentales.',
        producto: 'Muestrario de piezas elaboradas con las herramientas básicas.',
      },
      {
        nombre: 'Destrezas prácticas y procesos productivos sencillos',
        semestre: 2,
        objetivo:
          'Fortalecemos las destrezas prácticas de las y los estudiantes mediante la ejecución de procesos productivos sencillos y secuenciados, practicando la constancia en el trabajo, para elaborar productos con progresiva autonomía.',
        producto: 'Productos sencillos elaborados por las y los estudiantes.',
      },
      {
        nombre: 'Hábitos laborales y calidad del producto',
        semestre: 2,
        objetivo:
          'Consolidamos los hábitos laborales y el sentido de calidad mediante la revisión y mejora de los productos elaborados, asumiendo responsabilidad y compromiso, para acceder a la formación técnica de la especialidad.',
        producto: 'Productos terminados con su ficha de control de calidad.',
      },
    ],
  },
  'Especialidad Técnica Tecnológica Productiva': {
    horas: '1.000 h/gestión · 4 módulos de 250 h (2 por semestre)',
    conEspecialidad: true,
    objetivo:
      'Desarrollar conocimientos teórico-prácticos de la especialidad técnica acreditada, con las adaptaciones curriculares y metodológicas necesarias, para que las y los estudiantes con discapacidad logren una vida activa, productiva y satisfactoria con niveles progresivos de autonomía e inclusión sociolaboral.',
    modulos: [
      {
        nombre: 'Fundamentos de la especialidad y normas de seguridad',
        semestre: 1,
        objetivo:
          'Desarrollamos los fundamentos teórico-prácticos de la especialidad mediante el reconocimiento de sus procesos, herramientas y normas de seguridad, asumiendo el cuidado personal y colectivo, para iniciar la formación técnica con bases sólidas.',
        producto: 'Portafolio de fundamentos de la especialidad con las normas de seguridad.',
      },
      {
        nombre: 'Técnicas y procesos básicos de la especialidad',
        semestre: 1,
        objetivo:
          'Aplicamos las técnicas y procesos básicos de la especialidad mediante prácticas graduadas con adaptaciones, valorando la precisión y el orden en el trabajo, para elaborar productos de calidad creciente.',
        producto: 'Piezas o servicios elaborados aplicando las técnicas básicas.',
      },
      {
        nombre: 'Producción y control de calidad',
        semestre: 2,
        objetivo:
          'Desarrollamos procesos de producción con control de calidad mediante la planificación y ejecución de series de productos, practicando la responsabilidad y el trabajo cooperativo, para responder a las necesidades del contexto.',
        producto: 'Serie de productos terminados con su registro de control de calidad.',
      },
      {
        nombre: 'Emprendimiento, costos y comercialización',
        semestre: 2,
        objetivo:
          'Desarrollamos capacidades de emprendimiento mediante el cálculo de costos, la promoción y la comercialización de los productos, asumiendo iniciativa y compromiso, para contribuir a la economía personal, familiar y comunitaria.',
        producto: 'Plan de emprendimiento con costos y feria de comercialización.',
      },
    ],
  },
}

// Nombres de los módulos de un programa (opcionalmente filtrados por semestre:
// los módulos 1-2 son del primer semestre y los 3-4 del segundo).
export const modulosDePrograma = (programa, semestre = null) => {
  const mods = PROGRAMAS_TECNICA[programa]?.modulos ?? []
  const filtrados = semestre ? mods.filter((m) => m.semestre === Number(semestre)) : mods
  return filtrados.map((m) => m.nombre)
}

export const moduloPorNombre = (programa, nombre) =>
  (PROGRAMAS_TECNICA[programa]?.modulos ?? []).find((m) => m.nombre === nombre) ?? null

export const OBJETIVO_HOLISTICO_TECNICA =
  'Desarrollamos conocimientos teórico-prácticos y capacidades productivas de las y los estudiantes con discapacidad, mediante procesos formativos modulares en una especialidad técnica con las adaptaciones curriculares y metodológicas necesarias, promoviendo el trabajo digno, la autonomía y la inclusión sociolaboral, para contribuir a la economía personal, familiar y comunitaria en el marco del Modelo Educativo Sociocomunitario Productivo.'

export const OBJETIVO_HOLISTICO_FISICA =
  'Desarrollamos capacidades, potencialidades y funciones remanentes de las y los estudiantes con discapacidad física motora, mediante una atención educativa integral con adaptaciones ergonómicas, metodológicas y de acceso, la aplicación de sistemas aumentativos y alternativos de comunicación y el trabajo articulado con la familia y el equipo multidisciplinario, para promover su máxima autonomía, participación e inclusión en el marco del Modelo Educativo Sociocomunitario Productivo.'

// ── Columnas de la parrilla ──────────────────────────────────────────────────
// Casi todos los formatos de la Guía 2026 son la MISMA parrilla por área, con
// distintas columnas y etiquetas. Cada instrumento declara cuáles usa (null =
// no aparece), y el editor y el .docx se generan a partir de esta config.
export const COLUMNAS_PARRILLA = {
  contenidos: 'Contenidos',
  estrategias: 'Estrategias metodológicas',
  materiales: 'Materiales educativos',
  criterios: 'Criterios de evaluación',
  resultados: 'Resultados',
}

// Campos de la parrilla que un instrumento muestra, en orden.
export const camposParrilla = (cfg) => {
  const cols = cfg.columnas ?? COLUMNAS_PARRILLA
  return Object.keys(COLUMNAS_PARRILLA).filter((c) => cols[c])
}
export const etiquetaColumna = (cfg, campo) =>
  (cfg.columnas ?? COLUMNAS_PARRILLA)[campo] ?? COLUMNAS_PARRILLA[campo]

// Peso relativo de cada columna al repartir el ancho de la tabla del .docx.
// Los contenidos y las estrategias necesitan más espacio que los resultados.
const PESO_COLUMNA = {
  campos: 1.15,
  area: 1.4,
  contenidos: 2.05,
  estrategias: 2.35,
  materiales: 1.6,
  criterios: 1.9,
  resultados: 1.15,
}

/**
 * Anchos (en dxa) de las columnas de la parrilla para un instrumento, en el
 * mismo orden que se dibujan: [campos?] · área · columnas del instrumento.
 * Reparte `anchoTotal` proporcionalmente al peso de cada columna y ajusta el
 * redondeo en la última para que la suma sea EXACTA (si no, Word desalinea la
 * tabla).
 */
export function anchosParrilla(cfg, anchoTotal) {
  const columnas = [...(cfg.conCampos ? ['campos'] : []), 'area', ...camposParrilla(cfg)]
  const pesos = columnas.map((c) => PESO_COLUMNA[c] ?? 1)
  const total = pesos.reduce((a, b) => a + b, 0)
  const anchos = pesos.map((p) => Math.floor((anchoTotal * p) / total))
  const resto = anchoTotal - anchos.reduce((a, b) => a + b, 0)
  anchos[anchos.length - 1] += resto
  return anchos
}

// ── Instrumentos adicionales de Discapacidad Intelectual (Guía 2026) ─────────
// Una misma área de atención puede tener VARIOS instrumentos oficiales; el
// maestro elige cuál planifica. Cada uno sobrescribe lo que cambia respecto de
// la configuración base de su atención.
export const COMPONENTES_ATENCION_TEMPRANA = [
  'Atención temprana',
  'Detección temprana',
  'Orientación a la familia',
]

export const EJES_TVA = [
  'Autonomía y autodeterminación',
  'Habilidades sociales y vida en comunidad',
  'Aprestamiento sociolaboral',
  'Incorporación productiva sociofamiliar',
]

export const OBJETIVO_ATENCION_TEMPRANA =
  'Brindar atención educativa oportuna a niñas y niños con discapacidad intelectual desde los primeros años de vida, mediante la estimulación de sus capacidades, la detección temprana de sus necesidades y la orientación permanente a la familia, para favorecer su desarrollo integral y su inclusión educativa posterior.'

export const OBJETIVO_TVA =
  'Promover la autonomía, la autodeterminación y la participación social de las y los estudiantes con discapacidad intelectual mediante procesos integrales de transición a la vida adulta, orientados a la formación técnica, la incorporación productiva sociofamiliar y el ejercicio pleno de sus derechos.'

export const OBJETIVO_IEP =
  'Desarrollar procesos educativos personalizados para estudiantes con discapacidad intelectual grave o muy grave y discapacidad múltiple, priorizando, dosificando y adecuando objetivos y contenidos de los currículos de referencia, para responder a sus características, necesidades y potencialidades individuales.'

// Currículos que el IEP puede tomar como referencia (Guía 2026, 1.1.2.4).
export const CURRICULOS_REFERENCIA = [
  'Currículo Base del Sistema Educativo Plurinacional',
  'Currículo de Educación Regular',
  'Currículo Específico de Educación Especial',
  'Comportamientos centrales del desarrollo infantil',
]

// ── Configuración por área de atención ───────────────────────────────────────
// Cada atención declara su instrumento oficial y los datos que la página, el
// editor y el generador .docx necesitan para ramificarse SIN banderas sueltas.
// instrumento: 'pdc-trimestral' (parrilla por áreas del trimestre) ·
// 'plan-semestral-individual' (misma parrilla, semestral y por estudiante) ·
// 'plan-pedagogico-etapas' (etapas de 30-60 días, semestral y por estudiante) ·
// 'plan-anual-trimestralizado' (PAT de Auditiva) · 'pdc-semestral' (Física
// Motora) · 'plan-modular-semestral' (Técnica). Una atención puede ofrecer
// VARIOS instrumentos en `instrumentos` (ver INSTRUMENTOS_DI).
export const CONFIG_ATENCION = {
  'Discapacidad Intelectual': {
    instrumento: 'pdc-trimestral',
    encabezado: ENCABEZADO_ESPECIAL,
    titulo: null, // el editor muestra el programa elegido
    etiquetaProgramas: 'Nivel del currículo específico',
    periodo: 'trimestre',
    periodos: TRIMESTRES_ESPECIAL,
    programas: PROGRAMAS_ESPECIAL,
    individual: false,
    conAdaptaciones: true,
    objetivoAnual: OBJETIVO_HOLISTICO_ESPECIAL,
    nota: 'Elige el instrumento que vas a planificar: el PDC del trimestre, el Plan Anual, la Atención Temprana, un Itinerario personalizado o la Transición a la vida adulta.',
    // Instrumentos oficiales de esta atención (Guía 2026, 1.1.2.1 a 1.1.2.7).
    instrumentos: {
      'pdc-trimestral': {
        nombre: 'PDC del trimestre',
        descripcion: 'Plan de Desarrollo Curricular por trimestre (1.1.2.3), con materiales, criterios y adaptaciones.',
      },
      'plan-anual-di': {
        nombre: 'Plan Anual Trimestralizado',
        descripcion: 'Marco anual de Independencia Personal/Social (1.1.2.2): áreas, contenidos, estrategias y criterios por trimestre.',
        encabezado: 'PLAN ANUAL TRIMESTRALIZADO — INDEPENDENCIA PERSONAL / SOCIAL',
        titulo: 'Plan Anual Trimestralizado',
        conAdaptaciones: false,
        // El marco anual no lleva materiales ni resultados (Guía 2026, 1.1.2.2).
        columnas: { ...COLUMNAS_PARRILLA, materiales: null, resultados: null },
      },
      'plan-atencion-temprana': {
        nombre: 'Atención Temprana (semestral)',
        descripcion: 'Plan Semestral de Estimulación Temprana (1.1.2.1) por componentes: atención, detección y orientación a la familia.',
        encabezado: 'PLANIFICACIÓN SEMESTRAL — ATENCIÓN TEMPRANA',
        titulo: 'Plan Semestral de Atención Temprana',
        periodo: 'semestre',
        periodos: SEMESTRES,
        programas: null, // no usa los niveles de Independencia Personal/Social
        areas: COMPONENTES_ATENCION_TEMPRANA,
        etiquetaAreas: 'Componentes de la atención temprana',
        nombreSingularArea: 'Componente',
        grado: 'Único',
        sufijoArea: 'Atención Temprana',
        individual: true,
        conAdaptaciones: false,
        objetivoAnual: OBJETIVO_ATENCION_TEMPRANA,
        objetivoPeriodo: OBJETIVO_ATENCION_TEMPRANA,
        // Columnas del formato: contenidos · actividades · recursos · criterios · resultados.
        columnas: {
          ...COLUMNAS_PARRILLA,
          estrategias: 'Actividades',
          materiales: 'Recursos',
        },
      },
      'iep-anual': {
        nombre: 'IEP · Plan Anual',
        descripcion: 'Itinerario Educativo Personalizado anual (1.1.2.4) para discapacidad grave o múltiple, con campos, áreas y currículos de referencia.',
        encabezado: 'PLAN ANUAL TRIMESTRALIZADO — ITINERARIO EDUCATIVO PERSONALIZADO (IEP)',
        titulo: 'IEP · Plan Anual Trimestralizado',
        individual: true,
        conAdaptaciones: false,
        conCurriculosReferencia: true,
        conCampos: true, // el formato añade la columna CAMPOS antes de ÁREAS
        objetivoAnual: OBJETIVO_IEP,
        columnas: { ...COLUMNAS_PARRILLA, materiales: null, resultados: null },
      },
      'iep-pdc': {
        nombre: 'IEP · PDC del trimestre',
        descripcion: 'Plan de Desarrollo Curricular del Itinerario Educativo Personalizado (1.1.2.5), individual y con currículos de referencia.',
        encabezado: 'PLAN DE DESARROLLO CURRICULAR — ITINERARIO EDUCATIVO PERSONALIZADO (IEP)',
        titulo: 'IEP · Plan de Desarrollo Curricular',
        individual: true,
        conAdaptaciones: false,
        conCurriculosReferencia: true,
        objetivoAnual: OBJETIVO_IEP,
      },
      'tva-semestral': {
        nombre: 'Transición a la Vida Adulta',
        descripcion: 'Planificación semestral de la TVA (1.1.2.7) para estudiantes que concluyeron independencia personal y social.',
        encabezado: 'PLANIFICACIÓN SEMESTRAL — TRANSICIÓN A LA VIDA ADULTA (TVA)',
        titulo: 'Plan Semestral de Transición a la Vida Adulta',
        periodo: 'semestre',
        periodos: SEMESTRES,
        programas: null,
        areas: EJES_TVA,
        etiquetaAreas: 'Ejes de la transición a la vida adulta',
        nombreSingularArea: 'Eje',
        grado: 'Único',
        sufijoArea: 'Transición a la Vida Adulta',
        individual: false,
        conAdaptaciones: false,
        objetivoAnual: OBJETIVO_TVA,
        objetivoPeriodo: OBJETIVO_TVA,
        // El formato usa RECURSOS en lugar de MATERIALES EDUCATIVOS.
        columnas: { ...COLUMNAS_PARRILLA, materiales: 'Recursos' },
      },
    },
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
    etiquetaProgramas: 'Programa del currículo específico',
    programas: PROGRAMAS_VISUAL,
    grado: 'Único',
    seleccionUnica: true, // el plan oficial es por UN área-programa
    individual: true,
    conAdaptaciones: false, // el formato oficial no lleva sección de adaptaciones
    objetivoAnual: OBJETIVO_HOLISTICO_VISUAL,
    nota: 'Plan Pedagógico Individual por Etapa – Área – Programa (Guía 2026): semestral, por estudiante, con etapas de 30 a 60 días.',
  },
  'Discapacidad Auditiva': {
    instrumento: 'plan-anual-trimestralizado',
    encabezado: ENCABEZADO_AUDITIVA,
    titulo: 'Plan Anual Trimestralizado',
    etiquetaProgramas: 'Nivel educativo (Currículo Base + Currículo de personas sordas)',
    periodo: 'trimestre',
    periodos: TRIMESTRES_ESPECIAL,
    programas: PROGRAMAS_AUDITIVA,
    areaEspecifica: AREA_ESPECIFICA_AUDITIVA,
    individual: false,
    conAdaptaciones: false, // el PAT oficial no lleva sección de adaptaciones (el PDC de aula sí)
    objetivoAnual: OBJETIVO_HOLISTICO_AUDITIVA,
    nota: 'Plan Anual Trimestralizado (Guía 2026): áreas del Currículo Base ajustadas al Currículo Específico de personas sordas — Comunicación y Lenguajes se desarrolla en LSB (primera lengua) y castellano escrito (segunda lengua).',
  },
  'Discapacidad Física Motora': {
    instrumento: 'pdc-semestral',
    encabezado: ENCABEZADO_FISICA,
    titulo: 'PDC Semestralizado',
    etiquetaProgramas: 'Programa de atención',
    periodo: 'semestre',
    periodos: SEMESTRES,
    programas: PROGRAMAS_FISICA,
    grado: 'Único',
    ejePorPrograma: true, // el banco filtra por eje_articulador = programa
    modalidades: MODALIDADES_FISICA, // Individual (datos del estudiante) o Grupal (n° + adaptaciones)
    // individual y conAdaptaciones se derivan de la modalidad elegida (ver
    // resolverModalidad); estos son los valores por defecto (modalidad Individual).
    individual: true,
    conAdaptaciones: false,
    objetivoAnual: OBJETIVO_HOLISTICO_FISICA,
    nota: 'PDC Semestralizado (Guía 2026): modalidad individual (un estudiante) o grupal (varios, con adaptaciones por estudiante). Atención integral con adaptaciones ergonómicas y SAACs.',
  },
  'Educación Técnica Tecnológica Productiva': {
    instrumento: 'plan-modular-semestral',
    encabezado: ENCABEZADO_TECNICA,
    titulo: 'Plan Semestral Modular',
    etiquetaProgramas: 'Programa de formación técnica',
    etiquetaAreas: 'Módulos del semestre',
    periodo: 'semestre',
    periodos: SEMESTRES,
    programas: PROGRAMAS_TECNICA,
    grado: 'Único',
    ejePorPrograma: true, // el banco se guarda con área = módulo y eje = programa
    modulosPorSemestre: true, // los módulos 1-2 son del 1er semestre y 3-4 del 2°
    individual: false, // planificación grupal (número de estudiantes)
    conAdaptaciones: false, // el formato modular oficial no lleva sección de adaptaciones
    objetivoAnual: OBJETIVO_HOLISTICO_TECNICA,
    nota: 'Planificación modular (Guía 2026): 1.000 h por gestión en 2 semestres de 500 h, con 2 módulos de 250 h cada uno. Se genera el Plan Semestral Modular y el Plan Modular de cada módulo.',
  },
}

// Para las atenciones con modalidad Individual/Grupal (Física Motora), la
// modalidad elegida decide si el plan es por estudiante y si lleva la sección
// de adaptaciones. Devuelve { individual, conAdaptaciones } efectivos.
export function resolverModalidad(cfg, modalidad) {
  if (!cfg.modalidades) return { individual: cfg.individual, conAdaptaciones: cfg.conAdaptaciones }
  const esIndividual = modalidad === 'Individual'
  return { individual: esIndividual, conAdaptaciones: !esIndividual }
}

/**
 * Configuración efectiva de una atención. Si la atención ofrece varios
 * instrumentos oficiales (p. ej. Discapacidad Intelectual), el elegido
 * sobrescribe lo que cambie de la configuración base.
 */
export const configAtencion = (atencion, instrumentoId) => {
  const base = CONFIG_ATENCION[atencion] ?? CONFIG_ATENCION['Discapacidad Intelectual']
  const extra = instrumentoId ? base.instrumentos?.[instrumentoId] : null
  if (!extra) return base
  // nombre/descripcion se descartan a propósito (el prefijo _ lo declara):
  // son metadatos del selector, no configuración que deba pisar la base.
  const { nombre: _nombre, descripcion: _descripcion, ...overrides } = extra
  return { ...base, ...overrides, instrumento: instrumentoId }
}

/** Instrumentos disponibles de una atención: [{ id, nombre, descripcion }]. */
export const instrumentosDe = (atencion) => {
  const base = CONFIG_ATENCION[atencion]
  if (!base?.instrumentos) return []
  return Object.entries(base.instrumentos).map(([id, i]) => ({
    id,
    nombre: i.nombre,
    descripcion: i.descripcion,
  }))
}

/** Instrumento por defecto (el primero declarado) de una atención. */
export const instrumentoPorDefecto = (atencion) =>
  Object.keys(CONFIG_ATENCION[atencion]?.instrumentos ?? {})[0] ?? null

// Valores de pdcs.area que produce este ámbito (para filtros del Historial).
// Incluye los instrumentos que guardan un área propia (sufijoArea).
export const AREAS_GUARDADAS_ESPECIAL = [
  ...new Set(
    Object.entries(CONFIG_ATENCION).flatMap(([atencion, cfg]) => {
      const propios = cfg.programas
        ? Object.keys(cfg.programas).map((p) => `${atencion} · ${p}`)
        : [`${atencion} · ${cfg.sufijoArea}`]
      const deInstrumentos = Object.values(cfg.instrumentos ?? {})
        .filter((i) => i.sufijoArea)
        .map((i) => `${atencion} · ${i.sufijoArea}`)
      return [...propios, ...deInstrumentos]
    }),
  ),
]
