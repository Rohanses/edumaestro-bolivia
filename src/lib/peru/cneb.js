import { DESEMPENOS, ESTANDARES, PENDIENTES } from './cnebDesempenosDatos.js'

/**
 * Lo fijo del Currículo Nacional de Educación Básica (CNEB, Perú, 2016) para la
 * prueba de Primaria: competencias y capacidades de Comunicación y Matemática,
 * los ciclos por grado y los enfoques transversales con sus valores.
 *
 * POR QUÉ sólo esto: competencias, capacidades y enfoques son los mismos en
 * todos los grados y vienen del documento general del CNEB. Los DESEMPEÑOS sí
 * cambian por grado y deben cargarse con el texto literal del Programa
 * curricular de Primaria; van en su propio archivo (paso aparte), no aquí.
 */

export const GRADOS_PRIMARIA = ['1.º', '2.º', '3.º', '4.º', '5.º', '6.º']

/** Ciclo de la Educación Básica Regular al que pertenece cada grado de Primaria. */
export function cicloDeGrado(grado) {
  const n = Number(String(grado).match(/\d/)?.[0])
  if (n === 1 || n === 2) return 'III'
  if (n === 3 || n === 4) return 'IV'
  if (n === 5 || n === 6) return 'V'
  return null
}

export const AREAS = {
  Comunicación: [
    {
      id: 'oral',
      nombre: 'Se comunica oralmente en su lengua materna',
      capacidades: [
        'Obtiene información del texto oral',
        'Infiere e interpreta información del texto oral',
        'Adecúa, organiza y desarrolla las ideas de forma coherente y cohesionada',
        'Utiliza recursos no verbales y paraverbales de forma estratégica',
        'Interactúa estratégicamente con distintos interlocutores',
        'Reflexiona y evalúa la forma, el contenido y contexto del texto oral',
      ],
    },
    {
      id: 'lee',
      nombre: 'Lee diversos tipos de textos escritos en su lengua materna',
      capacidades: [
        'Obtiene información del texto escrito',
        'Infiere e interpreta información del texto',
        'Reflexiona y evalúa la forma, el contenido y contexto del texto',
      ],
    },
    {
      id: 'escribe',
      nombre: 'Escribe diversos tipos de textos en su lengua materna',
      capacidades: [
        'Adecúa el texto a la situación comunicativa',
        'Organiza y desarrolla las ideas de forma coherente y cohesionada',
        'Utiliza convenciones del lenguaje escrito de forma pertinente',
        'Reflexiona y evalúa la forma, el contenido y contexto del texto escrito',
      ],
    },
  ],
  Matemática: [
    {
      id: 'cantidad',
      nombre: 'Resuelve problemas de cantidad',
      capacidades: [
        'Traduce cantidades a expresiones numéricas',
        'Comunica su comprensión sobre los números y las operaciones',
        'Usa estrategias y procedimientos de estimación y cálculo',
        'Argumenta afirmaciones sobre las relaciones numéricas y las operaciones',
      ],
    },
    {
      id: 'regularidad',
      nombre: 'Resuelve problemas de regularidad, equivalencia y cambio',
      capacidades: [
        'Traduce datos y condiciones a expresiones algebraicas y gráficas',
        'Comunica su comprensión sobre las relaciones algebraicas',
        'Usa estrategias y procedimientos para encontrar equivalencias y reglas generales',
        'Argumenta afirmaciones sobre relaciones de cambio y equivalencia',
      ],
    },
    {
      id: 'forma',
      nombre: 'Resuelve problemas de forma, movimiento y localización',
      capacidades: [
        'Modela objetos con formas geométricas y sus transformaciones',
        'Comunica su comprensión sobre las formas y relaciones geométricas',
        'Usa estrategias y procedimientos para orientarse en el espacio',
        'Argumenta afirmaciones sobre relaciones geométricas',
      ],
    },
    {
      id: 'datos',
      nombre: 'Resuelve problemas de gestión de datos e incertidumbre',
      capacidades: [
        'Representa datos con gráficos y medidas estadísticas o probabilísticas',
        'Comunica su comprensión de los conceptos estadísticos y probabilísticos',
        'Usa estrategias y procedimientos para recopilar y procesar datos',
        'Sustenta conclusiones o decisiones con base en la información obtenida',
      ],
    },
  ],
}

export function competenciasDe(area) {
  return AREAS[area] ?? []
}

export function competencia(area, id) {
  return competenciasDe(area).find((c) => c.id === id) ?? null
}

/** Enfoques transversales del CNEB y los valores que el docente elige en cada uno. */
export const ENFOQUES = [
  {
    nombre: 'Enfoque de derechos',
    valores: ['Conciencia de derechos', 'Libertad y responsabilidad', 'Diálogo y concertación'],
  },
  {
    nombre: 'Enfoque inclusivo o de atención a la diversidad',
    valores: ['Respeto por las diferencias', 'Equidad en la enseñanza', 'Confianza en la persona'],
  },
  {
    nombre: 'Enfoque intercultural',
    valores: ['Respeto a la identidad cultural', 'Justicia', 'Diálogo intercultural'],
  },
  { nombre: 'Enfoque igualdad de género', valores: ['Igualdad y dignidad', 'Justicia', 'Empatía'] },
  {
    nombre: 'Enfoque ambiental',
    valores: [
      'Solidaridad planetaria y equidad intergeneracional',
      'Justicia y solidaridad',
      'Respeto a toda forma de vida',
    ],
  },
  {
    nombre: 'Enfoque orientación al bien común',
    valores: ['Equidad y justicia', 'Solidaridad', 'Empatía', 'Responsabilidad'],
  },
  {
    nombre: 'Enfoque búsqueda de la excelencia',
    valores: ['Flexibilidad y apertura', 'Superación personal'],
  },
]

export const INSTRUMENTOS = [
  'Lista de cotejo',
  'Rúbrica',
  'Escala de valoración',
  'Registro anecdótico',
]

// ── Estándares y desempeños por grado (pieza 3 del plan) ─────────────────────
// Texto LITERAL del Programa curricular de Educación Primaria (Minedu), extraído
// con scripts/peru/extraer-programa-primaria.py. Cada fila lleva su página impresa.

const numeroDeGrado = (grado) => String(grado ?? '').match(/\d/)?.[0] ?? ''

/** Desempeños del grado para una competencia: [{ texto, estado, pagina }]. */
export function desempenosDe(competenciaId, grado) {
  return DESEMPENOS[competenciaId]?.[numeroDeGrado(grado)] ?? []
}

/** Estándar del ciclo del grado (lo que se espera al terminar el ciclo). */
export function estandarDe(competenciaId, grado) {
  return ESTANDARES[competenciaId]?.[cicloDeGrado(grado)] ?? null
}

/** ¿Faltan los desempeños de este grado en la base del plan? */
export function desempenosPendientes(competenciaId, grado) {
  return PENDIENTES.includes(
    `${competenciaId}:desempeno:${cicloDeGrado(grado) ?? ''}:${numeroDeGrado(grado)}`,
  )
}
