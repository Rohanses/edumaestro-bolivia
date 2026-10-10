// ─────────────────────────────────────────────────────────────────────────────
// GLOSARIO CANÓNICO (mantener la terminología pareja en toda la UI)
//   • PDC            → nombre FORMAL del artefacto ("Plan de Desarrollo Curricular").
//                      Usar en títulos, historial, encabezados del documento.
//   • plan           → referencia COLOQUIAL al PDC dentro del editor ("temas del plan",
//                      "armar el plan"). Es intencional; NO reemplazar por "PDC".
//   • borrador       → PDC en curso autoguardado (aún no guardado en el historial).
//   • Área / Campo   → área de saberes y conocimientos. Es "Campo" en Inicial y "Área"
//                      en Primaria/Secundaria → usar NOMBRE_AREA_POR_NIVEL, NUNCA "materia".
//   • tema           → contenido del catálogo que el plan desarrolla (1–3 por área).
//   • secuencia      → secuencia didáctica (Práctica·Teoría·Producción·Valoración) de un tema.
//   • objetivo holístico / objetivo de aprendizaje / criterio / adaptación → términos SEP, literales.
// ─────────────────────────────────────────────────────────────────────────────
export const NIVELES = ['Inicial', 'Primaria', 'Secundaria']

// Niveles que soportan múltiples áreas en un mismo PDC (mono-área en Secundaria).
export const NIVEL_ES_MULTIAREA = {
  Inicial: true,
  Primaria: true,
  Secundaria: false,
  // Un PDC de BTH es de UNA carrera, como el de Secundaria es de un área.
  BTH: false,
  // La planificación de CEA es de UN módulo de una carrera.
  CEA: false,
}

// Reparto HABITUAL de las áreas: las troncales las lleva el maestro de aula y
// las de ESPECIALIDAD un maestro especialista. Solo Primaria distingue; en
// Inicial los 4 campos son todos troncales (integrados). Según los Planes y
// Programas / Lineamientos del SEP y un PDC real de ejemplo, Lengua Originaria
// y Artes Plásticas son troncales y Valores es de especialidad.
//
// ⚠️ Esta lista agrupa la interfaz, NO restringe la selección. El reparto varía
// por unidad educativa —en escuelas rurales y pequeñas el mismo maestro suele
// dictar las troncales y además Educación Física o Música—, así que el docente
// elige las áreas que realmente dicta y todas salen en un solo documento.
export const AREAS_ESPECIALIDAD_POR_NIVEL = {
  Primaria: [
    'Educación Física y Deportes',
    'Educación Musical',
    'Técnica Tecnológica',
    'Valores, Espiritualidades y Religiones',
  ],
}

// En Inicial las "áreas" se llaman campos de saberes y conocimientos.
export const NOMBRE_AREA_POR_NIVEL = {
  Inicial: 'Campo',
  Primaria: 'Área',
  Secundaria: 'Área',
}

export const TRIMESTRES = [1, 2, 3]

// Grados válidos por nivel — DEBEN coincidir exactamente con la columna `grado`
// del catálogo (cat_contenidos), que usa '1°'..'6°'. El paralelo (A/B/C) va aparte.
// CEA tiene DOS rutas y cada una nombra sus etapas distinto: la técnica va por
// semestres correlativos y la humanística por años. Un facilitador de Matemática
// no debe ver «Técnico Medio I» ni uno de Gastronomía «Aprendizajes Avanzados»,
// así que las etapas dependen del ÁREA y no sólo del nivel (ver `gradosDe`).
export const ETAPAS_CEA_TECNICA = [
  'Técnico Básico',
  'Técnico Auxiliar',
  'Técnico Medio I',
  'Técnico Medio II',
]

export const ETAPAS_CEA_HUMANISTICA = [
  'Aprendizajes Elementales (1er. Año)',
  'Aprendizajes Avanzados (2do. Año)',
  'Aprendizajes Aplicados (3er. Año)',
  'Aprendizajes Complementarios (4to. Año)',
  'Aprendizajes Especializados (5to. Año)',
]

/** Las cuatro áreas de la formación humanística de EPJA. */
export const AREAS_CEA_HUMANISTICA = [
  'Comunicación y Lenguajes',
  'Matemática',
  'Ciencias Naturales',
  'Ciencias Sociales',
]

export const GRADOS_POR_NIVEL = {
  Inicial: ['1°', '2°'],
  Primaria: ['1°', '2°', '3°', '4°', '5°', '6°'],
  Secundaria: ['1°', '2°', '3°', '4°', '5°', '6°'],
  // CEA técnico: cuatro SEMESTRES correlativos, no años. Son las etapas de la
  // formación técnica de personas jóvenes y adultas (Planes y Programas Técnicos
  // EPJA 2023; Reglamento de Evaluación EPJA, art. 18).
  CEA: ETAPAS_CEA_TECNICA,
  // BTH sólo existe de 4° a 6°: la Técnica Tecnológica ESPECIALIZADA empieza en
  // 4° (Reglamento BTH, art. 13.b). De 1° a 3° es Técnica General, que ya está
  // en el catálogo de Secundaria.
  BTH: ['4°', '5°', '6°'],
}

export const NUMEROS_PDC = [1, 2, 3]

export const CARGAS_HORARIAS = [2, 4, 6]

export const ENCABEZADOS_NIVEL = {
  Inicial: 'EDUCACIÓN INICIAL EN FAMILIA COMUNITARIA',
  Primaria: 'EDUCACIÓN PRIMARIA COMUNITARIA VOCACIONAL',
  Secundaria: 'PLAN DE DESARROLLO CURRICULAR PARA EDUCACIÓN SECUNDARIA COMUNITARIA PRODUCTIVA',
  // BTH no es un nivel del sistema educativo: es Secundaria Comunitaria
  // Productiva con la especialidad técnica, así que su documento lleva el
  // encabezado de Secundaria (Reglamento BTH, arts. 12.b y 13).
  BTH: 'PLAN DE DESARROLLO CURRICULAR PARA EDUCACIÓN SECUNDARIA COMUNITARIA PRODUCTIVA',
  // CEA no entrega un PDC: entrega una PLANIFICACIÓN MODULAR (RM 0001/2026
  // Alternativa, art. 28.I.a.2). El encabezado es el del documento real que
  // firman en los Centros de Educación Alternativa.
  CEA: 'PLANIFICACIÓN MODULAR · EDUCACIÓN TÉCNICA TECNOLÓGICA PRODUCTIVA',
}

/**
 * La formación del CEA según la etapa: hasta el 06-10-2026 todo documento de
 * CEA decía «Educación Técnica Tecnológica Productiva», también el del
 * facilitador de Matemática de Aprendizajes Aplicados.
 */
export function formacionCEA(grado) {
  if (ETAPAS_CEA_HUMANISTICA.slice(0, 2).includes(grado))
    return 'EDUCACIÓN PRIMARIA DE PERSONAS JÓVENES Y ADULTAS'
  if (ETAPAS_CEA_HUMANISTICA.includes(grado))
    return 'EDUCACIÓN SECUNDARIA DE PERSONAS JÓVENES Y ADULTAS'
  return 'EDUCACIÓN TÉCNICA TECNOLÓGICA PRODUCTIVA'
}

/** El encabezado del documento; en CEA depende de la etapa (técnica o humanística). */
export function encabezadoDeNivel(nivel, grado) {
  if (nivel === 'CEA') return `PLANIFICACIÓN MODULAR · ${formacionCEA(grado)}`
  return ENCABEZADOS_NIVEL[nivel] || ''
}

/**
 * Áreas que la norma exige pero para las que el catálogo casi no tiene contenidos.
 * Lengua Originaria depende de la lengua de cada región (más de 30) y no hay una
 * fuente oficial única con que llenarla; decisión del usuario (2026-09-05 y
 * 2026-10-06): no se quita, pero va al margen, con un botón pequeño y avisando.
 */
export const AREAS_SIN_CATALOGO = ['Lengua Originaria']
export const sinCatalogo = (area) => AREAS_SIN_CATALOGO.includes(area)
// Hay unos pocos temas (Primaria 1° y 2°, en quechua; Secundaria 1° a 3°, que es
// hasta donde la norma desarrolla el área): por eso «casi», no «ninguno».
export const avisoSinCatalogo = (area) =>
  `Casi no tenemos contenidos de ${area} (solo unos pocos de los primeros años): puedes incluirla, pero lo más probable es que sus temas, objetivos y semanas los escribas tú.`

export const AREAS_POR_NIVEL = {
  Inicial: [
    'Cosmos y Pensamiento',
    'Comunidad y Sociedad',
    'Vida Tierra Territorio',
    'Ciencia Tecnología y Producción',
  ],
  Primaria: [
    'Comunicación y Lenguajes',
    'Lengua Originaria',
    'Matemática',
    'Ciencias Naturales',
    'Ciencias Sociales',
    'Educación Física y Deportes',
    'Educación Musical',
    'Artes Plásticas y Visuales',
    'Valores, Espiritualidades y Religiones',
    'Técnica Tecnológica',
  ],
  Secundaria: [
    'Comunicación y Lenguajes',
    'Lengua Originaria',
    'Lengua Extranjera',
    'Matemática',
    'Física',
    'Química',
    'Biología-Geografía',
    'Ciencias Sociales',
    'Cosmovisiones, Filosofía y Psicología',
    'Valores, Espiritualidades y Religiones',
    'Educación Física y Deportes',
    'Educación Musical',
    'Artes Plásticas y Visuales',
    'Técnica Tecnológica General',
  ],
  // Las 37 carreras de Técnica Tecnológica ESPECIALIZADA que desarrollan los
  // Planes y Programas del BTH 2023. El PDC de BTH es el de la carrera; las
  // áreas humanísticas del maestro de BTH se planifican eligiendo el nivel
  // Secundaria, que es donde viven.
  //
  // Antes eran catorce y estaban ordenadas por cuánto catálogo tenía cada una
  // detrás. Con 37 ese orden dejó de servir para lo que servía —encontrar la
  // propia—, así que van alfabéticas.
  BTH: [
    'Administración de Empresas',
    'Agroecología',
    'Agropecuaria',
    'Arte y Artesanía',
    'Belleza Integral',
    'Canto',
    'Carpintería en Madera y Metal',
    'Cerámica y Alfarería',
    'Comunicación',
    'Construcción Civil',
    'Contaduría General',
    'Danza Folklórica',
    'Diseño Gráfico',
    'Electricidad Industrial',
    'Electromecánica',
    'Electrónica',
    'Gastronomía',
    'Gestión Ambiental',
    'Instrumento Musical: Cuerda',
    'Instrumento Musical: Percusión',
    'Instrumento Musical: Viento',
    'Mecánica Automotriz',
    'Mecánica Industrial',
    'Mercadotecnia',
    'Química Industrial',
    'Robótica',
    'Salud y Primeros Auxilios',
    'Secretariado Ejecutivo',
    'Sistemas Informáticos',
    'Teatro',
    'Tejidos y Telares',
    'Textiles y Confecciones',
    'Traductor e Intérprete de Lengua Extranjera: Inglés',
    'Transformación de Alimentos',
    'Turismo y Hotelería',
    'Veterinaria y Zootecnia',
    'Viticultura y Enología',
  ],
  // Las 20 carreras técnicas que desarrollan los Planes y Programas de Educación
  // Técnica EPJA 2023, más las cuatro áreas humanísticas. Eran tres técnicas
  // hasta que se leyó el documento oficial entero.
  //
  // Las técnicas van por semestres y las humanísticas por años: cuál corresponde
  // lo decide `gradosDe(nivel, area)`, no el nivel.
  CEA: [
    'Agropecuaria',
    'Belleza Integral',
    'Construcción Civil',
    'Contaduría General',
    'Electricidad Industrial',
    'Electromecánica',
    'Electrónica',
    'Entrenador de Prácticas Deportivas',
    'Fruticultura',
    'Gastronomía',
    'Mecánica Automotriz',
    'Mecánica Industrial',
    'Medicina Tradicional',
    'Parvularia',
    'Secretariado Ejecutivo',
    'Sistemas Informáticos',
    'Tecnología de la Información Digital',
    'Textil y Confección',
    'Turismo',
    'Viticultura y Enología',
    ...AREAS_CEA_HUMANISTICA,
  ],
}

export const OBJETIVOS_HOLISTICOS = {
  Inicial:
    'Fortalecemos los valores socio comunitarios en la interrelación Intracultural, Intercultural y plurilingüismo en armonía y complementariedad con la Madre Tierra, desarrollando capacidades y habilidades lingüísticas, cognitivas, socioafectivas, psicomotrices, artísticas y creativas, a través de la observación, exploración, experimentación e investigación, para asumir actitudes inclusivas, de autonomía y toma de decisiones.',
  Primaria:
    'Fortalecemos la práctica de valores sociocomunitarios y principios ético-morales, en el desarrollo del pensamiento crítico; lectura comprensiva, escritura creativa; el pensamiento lógico matemático, resolución de problemas; a través de la convivencia comunitaria biocéntrica; la sensibilidad en las manifestaciones culturales de arte, música, danza, deporte; el uso adecuado de las Tecnologías de Información y Comunicación, la exploración, experimentación e investigación para contribuir a la educación intracultural, intercultural y plurilingüe del Estado Plurinacional, en complementariedad, diálogo de saberes, conocimientos propios y universales.',
  Secundaria:
    'Formamos integralmente a las y los estudiantes con identidad cultural, valores socio comunitarios, espiritualidad y consciencia crítica, articulando la educación científica, humanística, técnica, tecnológica y artística a través de procesos productivos de acuerdo a las vocaciones y potencialidades de las regiones en el marco de la descolonización, interculturalidad, y plurilingüismo, para que contribuyan a la conservación, protección de la Madre Tierra y salud comunitaria, la construcción de una sociedad democrática, inclusiva y libre de violencia.',
}

// Contenidos orientativos del currículum SEP (referencia para la IA y placeholders)
export const CONTENIDOS_SEP = {
  'Matemática-Primaria': [
    'Números naturales y el sistema de numeración decimal',
    'Adición y sustracción en la resolución de problemas cotidianos',
    'Figuras geométricas en el entorno comunitario',
    'Medidas de longitud, peso y capacidad en actividades productivas',
  ],
  'Comunicación y Lenguajes-Primaria': [
    'La comunicación oral y escrita en la familia y la comunidad',
    'Lectura comprensiva de textos narrativos',
    'Producción de textos escritos con intención comunicativa',
    'Textos literarios de la tradición oral boliviana',
  ],
  'Educación Física y Deportes-Primaria': [
    'Habilidades motrices básicas: caminar, correr, saltar, lanzar',
    'Mini atletismo: carreras de velocidad y relevos',
    'Juegos tradicionales y recreativos de la comunidad',
    'Higiene y cuidado del cuerpo en la actividad física',
  ],
}

/**
 * Las etapas que puede elegir un maestro, según su nivel y su área.
 *
 * Sólo CEA necesita el área: sus dos rutas —técnica y humanística— nombran las
 * etapas de forma distinta y no se mezclan. En los demás niveles el área da
 * igual y manda `GRADOS_POR_NIVEL`.
 */
export function gradosDe(nivel, area = '') {
  if (nivel === 'CEA') {
    return AREAS_CEA_HUMANISTICA.includes(area) ? ETAPAS_CEA_HUMANISTICA : ETAPAS_CEA_TECNICA
  }
  return GRADOS_POR_NIVEL[nivel] ?? GRADOS_POR_NIVEL.Primaria
}
