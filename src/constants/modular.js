// ─────────────────────────────────────────────────────────────────────────────
// MODALIDAD DE ATENCIÓN MODULAR MULTIGRADO (Secundaria) — constantes.
//
// Fuente: Diplomado "Formación de Maestras/os de Educación Secundaria
// Comunitaria Productiva bajo la Estrategia Formativa Modular" (Módulos 1-4,
// MinEdu 2017) + formato real de PDC modular. Ajustado a lineamientos 2026
// (dimensiones Ser/Saber/Hacer, sin Decidir).
//
// Rasgos de la modalidad (Módulos 1 y 4):
//  • Un maestro por CAMPO de saberes atiende un aula multigrado (varios años
//    de escolaridad a la vez) y ROTA entre comunidades por bimestres: 4 rotes
//    por gestión (~50 días c/u), con 5 días de desplazamiento entre rotes.
//  • Se PLANIFICA por campo pero se CALIFICA por área (Módulo 1).
//  • Momentos: Práctica y Valoración comunes a todos los años; Teoría y
//    Producción específicas por año (Módulo 4). El formato de PDC lo simplifica
//    en "Actividades de inicio" (comunes) + "Actividades de aprendizaje" (por año).
// ─────────────────────────────────────────────────────────────────────────────

export const NIVEL_MODULAR = 'Modular'

// Etiquetas para la UI: corta para chips/pills, media para títulos.
export const ETIQUETA_MODULAR_CORTA = 'Mod.'
export const ETIQUETA_MODULAR = 'Modular'

export const ENCABEZADO_MODULAR =
  'PLAN DE DESARROLLO CURRICULAR PARA LA MODALIDAD DE ATENCIÓN MODULAR MULTIGRADO DE EDUCACIÓN SECUNDARIA COMUNITARIA PRODUCTIVA'

// Objetivo holístico de NIVEL (uno solo para todo el PDC modular, no por área).
// Texto del formato oficial (idéntico al de Secundaria regular).
export const OBJETIVO_HOLISTICO_MODULAR =
  'Formamos integralmente a las y los estudiantes con identidad cultural, valores sociocomunitarios, espiritualidad y consciencia crítica, articulando la educación científica, humanística, técnica, tecnológica y artística a través de procesos productivos de acuerdo a las vocaciones y potencialidades de las regiones en el marco de la descolonización, interculturalidad, y plurilingüismo, para que contribuyan a la conservación, protección de la Madre Tierra y salud comunitaria, la construcción de una sociedad democrática, inclusiva y libre de violencia.'

// Mapeo OFICIAL modular campo → áreas (Módulo 2, distinto al de Secundaria
// regular): Música/Artes van en Cosmos y Pensamiento; Física, Química y
// Ed. Física en Vida Tierra Territorio; Matemática y Técnica en CTyP.
// Los nombres de área son EXACTOS a AREAS_POR_NIVEL.Secundaria (catálogo).
export const CAMPOS_MODULAR = {
  'Cosmos y Pensamiento': [
    'Cosmovisiones, Filosofía y Psicología',
    'Valores, Espiritualidades y Religiones',
    'Artes Plásticas y Visuales',
    'Educación Musical',
  ],
  'Comunidad y Sociedad': [
    'Comunicación y Lenguajes',
    'Lengua Extranjera',
    'Lengua Originaria',
    'Ciencias Sociales',
  ],
  'Vida Tierra Territorio': [
    'Biología-Geografía',
    'Física',
    'Química',
    'Educación Física y Deportes',
  ],
  'Ciencia Tecnología y Producción': ['Matemática', 'Técnica Tecnológica General'],
}

export const CAMPOS = Object.keys(CAMPOS_MODULAR)

// Años de escolaridad: selección LIBRE (en la práctica los años se unen según
// la matrícula real de cada comunidad; el ejemplo oficial une 1°,2°,4°,5°,6°).
// Los bloques del programa (1°-3° / 4°-6°) van como sugerencia rápida.
export const ANIOS_MODULAR = ['1°', '2°', '3°', '4°', '5°', '6°']
export const BLOQUES_SUGERIDOS = [
  { etiqueta: '1° a 3°', anios: ['1°', '2°', '3°'] },
  { etiqueta: '4° a 6°', anios: ['4°', '5°', '6°'] },
]

// Rotes: 4 por gestión ≈ bimestres (Módulo 1: "periodos de un bimestre
// (50 días)"; la rotación a la otra comunidad ocurre al finalizar). `meses` es
// el rango típico del calendario escolar, solo como sugerencia de fechas.
export const ROTES = [
  { n: 1, nombre: 'PRIMERO', meses: 'feb–abr', trimestre: 1 },
  { n: 2, nombre: 'SEGUNDO', meses: 'abr–jun', trimestre: 2 },
  { n: 3, nombre: 'TERCERO', meses: 'jul–sep', trimestre: 2 },
  { n: 4, nombre: 'CUARTO', meses: 'sep–nov', trimestre: 3 },
]

export const nombreRote = (n) => ROTES.find((r) => r.n === Number(n))?.nombre ?? String(n)

// Semanas lectivas del PDC dentro del rote (el ejemplo oficial usa 5; el resto
// del bimestre son desplazamiento y sesiones del maestro).
export const SEMANAS_MIN = 4
export const SEMANAS_MAX = 6
export const SEMANAS_DEFAULT = 5

/**
 * Trimestre del catálogo para alimentar el PDC modular.
 * Prioridad: fecha de inicio del rote (T1 feb–abr, T2 may–ago, T3 sep–dic);
 * si no hay fecha, el trimestre típico del rote elegido.
 */
export function trimestreModular({ fecha_inicio, rote }) {
  if (fecha_inicio) {
    const mes = Number(String(fecha_inicio).slice(5, 7))
    if (mes >= 1 && mes <= 4) return 1
    if (mes >= 5 && mes <= 8) return 2
    if (mes >= 9) return 3
  }
  return ROTES.find((r) => r.n === Number(rote))?.trimestre ?? 1
}
