// ─────────────────────────────────────────────────────────────────────────────
// AULA MULTIGRADO (multiaño) de EDUCACIÓN PRIMARIA COMUNITARIA VOCACIONAL.
//
// No confundir con la Modalidad de Atención Modular Multigrado de Secundaria
// (ver constants/modular.js): allí un equipo de maestros por CAMPO rota entre
// comunidades por rotes. Aquí es UNA maestra o maestro que atiende en la misma
// aula a estudiantes de dos o más años de escolaridad, típicamente en el área
// rural dispersa.
//
// Fuentes:
//  • Planes y Programas de Educación Primaria Comunitaria Vocacional 2023
//    (R.M. 1040/2022) — perfiles y contenidos por año y trimestre.
//  • R.M. 0001/2026 — gestión 2026: aula rural/multigrado, evaluación,
//    prohibición de celulares durante el desarrollo educativo.
//  • docs/referencias/pdc-multigrado-2026.md — apoyado en normativa boliviana
//    verificable (RM 0001/2026, RM 0190/2024, ABC del Currículo, Currículo Base
//    y Regionalizado). De ahí salen la gradualidad, la matriz de atención y la
//    lista de verificación.
//  • docs/referencias/plan-clase-multigrado-2026.md — material de plan de clase
//    (atención simultánea/directa/indirecta, rotación, errores frecuentes). NO
//    es normativa: sus referencias pedagógicas son de Perú y UNESCO.
//  • El PDC multigrado oficial LLENO (U.E. Jesús de Manquiri) y su plantilla,
//    en _material-fuente/…/00-prioridad-a/: son el formato que se entrega.
//  • Plantilla_Multigrado_2026.docx — formato del documento que se entrega.
//
// REGLA CENTRAL de la modalidad: un PDC multigrado NO es la suma de varios
// planes monogrado. Parte de un núcleo común (experiencia, problema o producto)
// y diferencia demanda, mediación y evidencia por año de escolaridad.
// ─────────────────────────────────────────────────────────────────────────────

export const NIVEL_MULTIGRADO = 'Multigrado'

// Etiquetas para la UI: corta para chips/pills, media para títulos.
export const ETIQUETA_MULTIGRADO_CORTA = 'Multi.'
export const ETIQUETA_MULTIGRADO = 'Multigrado'

export const ENCABEZADO_MULTIGRADO =
  'PLAN DE DESARROLLO CURRICULAR (PDC) — EDUCACIÓN PRIMARIA COMUNITARIA VOCACIONAL — MULTIGRADO'

export const ANIOS_MULTIGRADO = ['1°', '2°', '3°', '4°', '5°', '6°']

// Mínimo de estudiantes por año o aula multigrado en el área rural (R.M.
// 0001/2026). Las unidades de población dispersa, difícil acceso o
// vulnerabilidad pueden funcionar hasta con un estudiante con justificación
// distrital, así que esto es informativo: nunca bloquea la creación del PDC.
export const MIN_ESTUDIANTES_RURAL = 8

// Cómo se presentan los años en el documento. La plantilla oficial abre una
// columna por año; la guía propone agruparlos por nivel de demanda cuando son
// muchos. Lo elige el maestro al crear el PDC.
export const MODOS_AGRUPAMIENTO = {
  anio: {
    etiqueta: 'Una columna por año',
    ayuda: 'Como la plantilla oficial. Recomendado con 2 o 3 años.',
  },
  grupo: {
    etiqueta: 'Agrupados por nivel',
    ayuda: 'Junta 1°-2°, 3°-4° y 5°-6°. Útil cuando atiendes muchos años.',
  },
}

// Agrupamiento por nivel de demanda: es como agrupa el ejemplo de
// diferenciación del Anexo B de `docs/referencias/pdc-multigrado-2026.md`
// (1.º-2.º, 3.º-4.º, 5.º-6.º). Un año que no caiga en ningún
// grupo —no debería pasar— se muestra solo.
export const GRUPOS_POR_NIVEL = [
  { etiqueta: '1° y 2°', anios: ['1°', '2°'] },
  { etiqueta: '3° y 4°', anios: ['3°', '4°'] },
  { etiqueta: '5° y 6°', anios: ['5°', '6°'] },
]

/**
 * La ESCALERA DE DEMANDA por año de escolaridad.
 *
 * La progresión —reconocer y representar → describir, relacionar y comparar →
 * analizar, argumentar y proponer— es la «Comprobación de gradualidad» de
 * `docs/referencias/pdc-multigrado-2026.md` §9, y los contenidos y perfiles de
 * cada año salen de los Planes y Programas de Primaria 2023 (RM 1040/2022).
 *
 * Es lo que permite generar el plan diferenciado SIN inventar nada: un mismo
 * contenido del catálogo, leído con los verbos y la evidencia del año, produce
 * el criterio de ese año. Cambia la demanda cognitiva, no el tema.
 */
export const DEMANDA_POR_ANIO = {
  '1°': {
    verbos: 'Reconoce, nombra y representa con apoyo',
    evidencia: 'dibujo rotulado, conteo y explicación oral',
    ser: 'Cumple su rol con recordatorio y cuida los materiales',
  },
  '2°': {
    verbos: 'Describe, ordena y aplica un procedimiento básico',
    evidencia: 'texto breve, tabla simple y cálculo',
    ser: 'Cumple su rol y ayuda a un compañero',
  },
  '3°': {
    verbos: 'Explica relaciones, compara y justifica',
    evidencia: 'informe corto, gráfico y argumento',
    ser: 'Propone y sostiene un acuerdo del grupo',
  },
  '4°': {
    verbos: 'Describe, clasifica y resuelve operaciones de su año',
    evidencia: 'ficha descriptiva y registro verificado',
    ser: 'Asume una responsabilidad y rinde cuenta de ella',
  },
  '5°': {
    verbos: 'Entrevista, compara y organiza datos',
    evidencia: 'entrevista escrita y tabla comparativa',
    ser: 'Coordina a su equipo y cuida la participación de todos',
  },
  '6°': {
    verbos: 'Investiga, interpreta datos y argumenta',
    evidencia: 'informe con gráfico y recomendaciones',
    ser: 'Organiza el seguimiento del acuerdo y comunica los resultados',
  },
}

/**
 * Los cinco ejes de diferenciación. Son lo que `docs/referencias/
 * pdc-multigrado-2026.md` §3 exige que varíe entre años —«la profundidad del
 * conocimiento, el razonamiento solicitado, el tipo de producto, la autonomía y
 * el apoyo requerido»—, y no sólo la cantidad de ejercicios: qué se mantiene
 * COMÚN para toda
 * el aula y qué cambia por año. El maestro elige uno al armar el plan; queda
 * escrito en las orientaciones metodológicas para que el director vea el
 * criterio, y evita el error de "el mismo ejercicio para todos".
 */
export const EJES_DIFERENCIACION = [
  {
    id: 'pregunta',
    comun: 'El contexto o problema',
    diferencia: 'La pregunta cognitiva',
    ejemplo: 'Identificar usos · explicar el ciclo · analizar datos y proponer mejoras.',
  },
  {
    id: 'material',
    comun: 'El material concreto',
    diferencia: 'La cantidad y la representación',
    ejemplo: 'Contar y agrupar · multiplicar · fracciones y porcentajes.',
  },
  {
    id: 'texto',
    comun: 'El texto base o relato',
    diferencia: 'La extensión, el vocabulario y la respuesta',
    ejemplo: 'Escuchar y dibujar · leer párrafos · contrastar fuentes y argumentar.',
  },
  {
    id: 'producto',
    comun: 'El producto colectivo',
    diferencia: 'La responsabilidad y el criterio de calidad',
    ejemplo: 'Ilustrar · redactar recomendaciones · justificar con datos.',
  },
  {
    id: 'valoracion',
    comun: 'La valoración',
    diferencia: 'La forma de expresión',
    ejemplo: 'Señalar una práctica · explicar consecuencias · asumir un compromiso.',
  },
]

export const EJE_POR_DEFECTO = 'pregunta'

// Bloque modelo, según la matriz operativa de atención multigrado
// (`docs/referencias/pdc-multigrado-2026.md` §12): el inicio y el cierre son
// simultáneos con todo el grupo y en medio el maestro rota. La apertura y el
// cierre son comunes; en medio
// rota la atención directa por grupo.
export const MINUTOS_BLOQUE = 100
export const SEMANAS_MULTIGRADO = 4

// ─────────────────────────────────────────────────────────────────────────────
// EJEMPLOS DE NÚCLEO COMÚN
//
// El núcleo es el campo que más traba a la maestra: el editor lo exige y sin él
// el PDC es la suma de varios planes monogrado, pero redactarlo de cero cuesta.
// Estos ejemplos son un punto de partida, NO un catálogo para elegir y entregar:
// un núcleo copiado tal cual no describe ninguna comunidad concreta. La UI los
// presenta como «adáptalos», y el campo sigue siendo de texto libre.
//
// Criterio con el que están escritos (los tres filtros de la guía multigrado):
//   1. Lo pueden vivir 1° y 6° a la vez  → no es un tema de un solo año.
//   2. Sale algo tangible                → hay experiencia o producto, no título.
//   3. Da para exigir distinto por año   → sostiene la escalera de demanda.
// Forma: sustantivo concreto + qué se hace con él.
//
// La categoría «Convivencia» importa desde la RM 0001/2026: el PDC absorbió la
// intencionalidad del Plan de Convivencia Pacífica y Armónica, y este campo es
// donde aterriza en multigrado.
// ─────────────────────────────────────────────────────────────────────────────
export const NUCLEOS_SUGERIDOS = [
  {
    categoria: 'Producción y territorio',
    ejemplos: [
      'El huerto escolar: lo sembramos, lo medimos y lo cuidamos entre todos',
      'La papa de nuestra comunidad: de la siembra a la mesa',
      'El ganado de la familia: lo contamos, lo alimentamos y lo cuidamos',
      'La feria de la comunidad: qué vendemos, a cuánto y para quién',
    ],
  },
  {
    categoria: 'Agua y medio ambiente',
    ejemplos: [
      'El agua que usamos: conocerla, medirla y cuidarla',
      'La basura de nuestra escuela: de dónde viene y a dónde va',
      'Los árboles de nuestro entorno: los reconocemos, los plantamos y los protegemos',
    ],
  },
  {
    categoria: 'Cultura y lengua',
    ejemplos: [
      'Los saberes de nuestros abuelos: los escuchamos, los escribimos y los compartimos',
      'Nuestra lengua originaria en la escuela: la hablamos, la escribimos y la enseñamos',
      'La fiesta de nuestra comunidad: su historia, sus números y sus colores',
    ],
  },
  {
    categoria: 'Salud y alimentación',
    ejemplos: [
      'Lo que comemos cada día: qué nos alimenta y qué nos enferma',
      'El botiquín de plantas de la comunidad: cuáles son y para qué sirven',
    ],
  },
  {
    categoria: 'Convivencia',
    ejemplos: [
      'El recreo que queremos: acuerdos para jugar sin lastimarnos',
      'Nuestra aula multigrado: cómo nos ayudamos entre grandes y pequeños',
    ],
  },
]
