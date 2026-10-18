/**
 * Datos de «Trabajar la Estrategia Nacional desde tu materia»
 * (lib/estrategiaEnMateria.js). Escrito a mano, sin IA.
 *
 * - APRENDIZAJES: los aprendizajes fundamentales del Anexo 1 de la Estrategia
 *   Nacional de Fortalecimiento de Logro de Aprendizajes 2026, tal cual
 *   (Primaria, Matemática y Comunicación y Lenguajes). Son el mismo texto que
 *   el banco de fortalecimiento (bancoFortalecimientoDatos.js), copiado aquí
 *   porque ese banco pesa ~500 KB y este módulo va con el editor.
 * - QUE: lo que el estudiante tiene que HACER en cada aprendizaje de
 *   Matemática, en palabras de clase, para que la actividad de Música o de
 *   Educación Física diga «repartir en partes iguales» y no «comprensión
 *   básica de la multiplicación y la división».
 * - CONTEXTO: con qué material de cada materia se trabaja (qué se lee, qué se
 *   mide, dónde hay figuras…). Es lo que hace que la actividad salga «desde su
 *   tema y desde su materia» (pedido del usuario, 18-10-2026).
 * - PLANTILLAS: cuatro actividades por tipo de aprendizaje (una por semana,
 *   de menos a más), la atención por grupos y el criterio de verificación.
 *   Las de comprensión lectora y de datos toman sus ideas del banco de
 *   actividades transversales del usuario («Lectura con pistas», «Semáforo de
 *   comprensión», «Información y experiencia», «Datos del tema»).
 * - PROPIAS: las combinaciones materia × aprendizaje que piden una actividad
 *   escrita a propósito (la letra de la canción, el ritmo, las medidas del
 *   salto) en vez de la plantilla general.
 */

// [id, dominio, aprendizaje fundamental]
export const APRENDIZAJES = [
  [
    'mat-1-n-f0',
    'Números y operaciones',
    'Lectura y escritura de números naturales mediante el sistema de numeración decimal.',
  ],
  [
    'mat-1-n-f1',
    'Números y operaciones',
    'Resolución de adiciones y sustracciones con números naturales.',
  ],
  [
    'mat-1-g-f0',
    'Geometría y medida',
    'Reconocimiento de figuras geométricas básicas presentes en su entorno.',
  ],
  [
    'mat-1-g-f1',
    'Geometría y medida',
    'Comparación y ordenación de magnitudes de longitud y masa.',
  ],
  [
    'mat-1-e-f0',
    'Estadística y patrones',
    'Seriación y secuencias simples con objetos, figuras y números.',
  ],
  [
    'mat-1-e-f1',
    'Estadística y patrones',
    'Lectura de datos sencillos en pictogramas y representaciones gráficas.',
  ],
  [
    'mat-2-n-f0',
    'Números y operaciones',
    'Resolución de problemas de adición y sustracción con números naturales.',
  ],
  ['mat-2-n-f1', 'Números y operaciones', 'Comprensión básica de la multiplicación y la división.'],
  [
    'mat-2-g-f0',
    'Geometría y medida',
    'Descripción de figuras y cuerpos geométricos identificando sus elementos principales.',
  ],
  [
    'mat-2-g-f1',
    'Geometría y medida',
    'Medición y comparación de magnitudes (metro, centímetro y milímetro).',
  ],
  ['mat-2-e-f0', 'Estadística y patrones', 'Descripción de secuencias numéricas y gráficas.'],
  [
    'mat-2-e-f1',
    'Estadística y patrones',
    'Lectura de información presentada en tablas, pictogramas y gráficos sencillos.',
  ],
  ['mat-3-n-f0', 'Números y operaciones', 'Multiplicación y división exacta de números naturales.'],
  [
    'mat-3-n-f1',
    'Números y operaciones',
    'Adición y sustracción de fracciones homogéneas en la resolución de problemas.',
  ],
  [
    'mat-3-g-f0',
    'Geometría y medida',
    'Representación de propiedades y elementos de figuras y cuerpos geométricos.',
  ],
  ['mat-3-g-f1', 'Geometría y medida', 'Estimación y comparación de medidas de longitud.'],
  ['mat-3-e-f0', 'Estadística y patrones', 'Representación de secuencias numéricas y gráficas.'],
  ['mat-3-e-f1', 'Estadística y patrones', 'Interpretación de la información en gráficos.'],
  ['mat-4-n-f0', 'Números y operaciones', 'Multiplicación y división exacta de números naturales.'],
  [
    'mat-4-n-f1',
    'Números y operaciones',
    'Multiplicación de fracciones con igual y diferente denominador.',
  ],
  [
    'mat-4-g-f0',
    'Geometría y medida',
    'Clasificación y descripción de figuras y cuerpos geométricos.',
  ],
  ['mat-4-g-f1', 'Geometría y medida', 'Estimación y medición de magnitudes.'],
  [
    'mat-4-e-f0',
    'Estadística y patrones',
    'Secuencias numéricas mediante reglas sencillas de formación.',
  ],
  ['mat-4-e-f1', 'Estadística y patrones', 'Lectura de información en tablas y gráficos.'],
  [
    'mat-5-n-f0',
    'Números y operaciones',
    'Resolución de operaciones combinadas con números naturales.',
  ],
  ['mat-5-n-f1', 'Números y operaciones', 'Adición y sustracción de fracciones heterogéneas.'],
  [
    'mat-5-g-f0',
    'Geometría y medida',
    'Interpretación de ángulos, paralelismo y perpendicularidad en la resolución de problemas geométricos.',
  ],
  ['mat-5-g-f1', 'Geometría y medida', 'Conversión de unidades de medida.'],
  ['mat-5-e-f0', 'Estadística y patrones', 'Identificación de patrones y secuencias numéricas.'],
  [
    'mat-5-e-f1',
    'Estadística y patrones',
    'Interpretación de información en tablas y gráficos de barras.',
  ],
  [
    'mat-6-n-f0',
    'Números y operaciones',
    'Resolución de problemas con números naturales, decimales y fracciones.',
  ],
  ['mat-6-n-f1', 'Números y operaciones', 'Resolución de operaciones con números enteros.'],
  [
    'mat-6-g-f0',
    'Geometría y medida',
    'Resolución de problemas de cálculo de áreas y perímetros de figuras geométricas.',
  ],
  ['mat-6-g-f1', 'Geometría y medida', 'Conversión de unidades de medida.'],
  [
    'mat-6-e-f0',
    'Estadística y patrones',
    'Aplicación de reglas de patrones y secuencias numéricas.',
  ],
  [
    'mat-6-e-f1',
    'Estadística y patrones',
    'Lectura e interpretación de gráficos de barras y circulares.',
  ],
  [
    'cyl-1-co-f0',
    'Comprensión oral',
    'Comprensión de mensajes orales sencillos (instrucciones cortas).',
  ],
  ['cyl-1-eo-f0', 'Expresión oral', 'Expresión oral con claridad en situaciones cotidianas.'],
  ['cyl-1-fl-f0', 'Fluidez lectora', 'Lectura de palabras y oraciones cortas.'],
  ['cyl-1-cl-f0', 'Comprensión lectora', 'Comprensión de textos escritos muy cortos.'],
  ['cyl-1-pt-f0', 'Producción de textos', 'Escritura de palabras y oraciones cortas con sentido.'],
  ['cyl-1-go-f0', 'Gramática y ortografía', 'Uso de mayúsculas, minúsculas y punto.'],
  ['cyl-2-co-f0', 'Comprensión oral', 'Comprensión de relatos e instrucciones de varios pasos.'],
  ['cyl-2-eo-f0', 'Expresión oral', 'Narración de hechos y experiencias de forma ordenada.'],
  ['cyl-2-fl-f0', 'Fluidez lectora', 'Lectura de textos cortos con fluidez.'],
  ['cyl-2-cl-f0', 'Comprensión lectora', 'Comprensión de textos cortos (dónde, quiénes, qué).'],
  ['cyl-2-pt-f0', 'Producción de textos', 'Escritura de oraciones y párrafos breves con sentido.'],
  ['cyl-2-go-f0', 'Gramática y ortografía', 'Uso de mayúsculas, minúsculas, comas y punto.'],
  ['cyl-3-co-f0', 'Comprensión oral', 'Comprensión de la idea central de lo que escucha.'],
  ['cyl-3-eo-f0', 'Expresión oral', 'Descripción y narración con vocabulario adecuado.'],
  ['cyl-3-fl-f0', 'Fluidez lectora', 'Lectura con fluidez, precisión y entonación adecuada.'],
  [
    'cyl-3-cl-f0',
    'Comprensión lectora',
    'Comprensión de textos distinguiendo ideas principales y detalles.',
  ],
  ['cyl-3-pt-f0', 'Producción de textos', 'Escritura de textos breves y organizados.'],
  ['cyl-3-go-f0', 'Gramática y ortografía', 'Uso de conectores y normas básicas de escritura.'],
  ['cyl-4-co-f0', 'Comprensión oral', 'Discriminación de ideas, emociones e información.'],
  ['cyl-4-eo-f0', 'Expresión oral', 'Exposición de temas y expresión de opiniones con fundamento.'],
  ['cyl-4-fl-f0', 'Fluidez lectora', 'Lectura fluida de distintos tipos de texto.'],
  [
    'cyl-4-cl-f0',
    'Comprensión lectora',
    'Comprensión literal, inferencial y crítica de tres tipos de texto.',
  ],
  [
    'cyl-4-pt-f0',
    'Producción de textos',
    'Producción de tres tipos de textos con estructura básica.',
  ],
  [
    'cyl-4-go-f0',
    'Gramática y ortografía',
    'Aplicación de concordancia y reglas básicas de acentuación y puntuación.',
  ],
  ['cyl-5-co-f0', 'Comprensión oral', 'Comprensión, diferenciando hechos de opiniones.'],
  ['cyl-5-eo-f0', 'Expresión oral', 'Exposiciones y diálogos argumentados organizados.'],
  [
    'cyl-5-fl-f0',
    'Fluidez lectora',
    'Lectura fluida de distintos tipos de texto según su propósito.',
  ],
  ['cyl-5-cl-f0', 'Comprensión lectora', 'Comprensión y relación de información con la realidad.'],
  [
    'cyl-5-pt-f0',
    'Producción de textos',
    'Producción de diversos tipos de texto con estructura clara.',
  ],
  [
    'cyl-5-go-f0',
    'Gramática y ortografía',
    'Uso de estructuras gramaticales y reglas de acentuación y puntuación.',
  ],
  ['cyl-6-co-f0', 'Comprensión oral', 'Interpretación y valoración de distintos mensajes orales.'],
  ['cyl-6-eo-f0', 'Expresión oral', 'Argumentación de ideas en distintos contextos.'],
  ['cyl-6-fl-f0', 'Fluidez lectora', 'Lectura con fluidez de cualquier texto de su nivel.'],
  ['cyl-6-cl-f0', 'Comprensión lectora', 'Comprensión y análisis de distintos tipos de textos.'],
  ['cyl-6-pt-f0', 'Producción de textos', 'Producción de textos organizados y fundamentados.'],
  ['cyl-6-go-f0', 'Gramática y ortografía', 'Empleo correcto de la lengua escrita.'],
]

export const QUE = {
  'mat-1-n-f0': 'leer, escribir y contar números',
  'mat-1-n-f1': 'sumar y restar',
  'mat-1-g-f0': 'reconocer figuras geométricas',
  'mat-1-g-f1': 'comparar y ordenar longitudes y pesos',
  'mat-1-e-f0': 'continuar una secuencia',
  'mat-1-e-f1': 'leer un pictograma',
  'mat-2-n-f0': 'resolver un problema de suma o resta',
  'mat-2-n-f1': 'formar grupos iguales y repartir en partes iguales',
  'mat-2-g-f0': 'describir figuras y cuerpos por sus lados, caras y vértices',
  'mat-2-g-f1': 'medir y comparar en metros y centímetros',
  'mat-2-e-f0': 'describir una secuencia',
  'mat-2-e-f1': 'leer una tabla o un pictograma',
  'mat-3-n-f0': 'multiplicar y dividir',
  'mat-3-n-f1': 'sumar y restar fracciones de igual denominador',
  'mat-3-g-f0': 'representar figuras y cuerpos con sus elementos',
  'mat-3-g-f1': 'estimar y comparar longitudes',
  'mat-3-e-f0': 'representar una secuencia',
  'mat-3-e-f1': 'interpretar un gráfico',
  'mat-4-n-f0': 'multiplicar y dividir',
  'mat-4-n-f1': 'multiplicar fracciones',
  'mat-4-g-f0': 'clasificar y describir figuras y cuerpos geométricos',
  'mat-4-g-f1': 'estimar y medir',
  'mat-4-e-f0': 'formar una secuencia con una regla',
  'mat-4-e-f1': 'leer una tabla o un gráfico',
  'mat-5-n-f0': 'resolver operaciones combinadas',
  'mat-5-n-f1': 'sumar y restar fracciones de distinto denominador',
  'mat-5-g-f0': 'reconocer ángulos, rectas paralelas y perpendiculares',
  'mat-5-g-f1': 'convertir unidades de medida',
  'mat-5-e-f0': 'encontrar el patrón de una secuencia',
  'mat-5-e-f1': 'interpretar una tabla o un gráfico de barras',
  'mat-6-n-f0': 'resolver problemas con naturales, decimales y fracciones',
  'mat-6-n-f1': 'operar con números enteros (positivos y negativos)',
  'mat-6-g-f0': 'calcular áreas y perímetros',
  'mat-6-g-f1': 'convertir unidades de medida',
  'mat-6-e-f0': 'aplicar la regla de un patrón',
  'mat-6-e-f1': 'interpretar gráficos de barras y circulares',
}

/**
 * Con qué se trabaja en cada materia. `sobre` es el tema de la semana tal como
 * va dentro de una frase; las funciones lo reciben para las materias cuyo
 * material ES el tema (en Ciencias Naturales se lee sobre el tema; en Música,
 * la letra de la canción).
 */
export const CONTEXTO = {
  mus: {
    texto: () => 'la letra de la canción',
    hacer: 'cantar y tocar en grupo',
    objeto: () => 'la canción que aprendieron',
    escrito: 'una estrofa nueva para la canción',
    datos: () => 'los golpes, compases o instrumentos de la clase',
    objetos: 'los instrumentos musicales',
    medir: 'los instrumentos que arman con material del entorno',
    patron: 'el ritmo de la canción (palmas, pisadas, golpes)',
    registro: () => 'cuántos estudiantes prefieren cada canción o instrumento',
  },
  ef: {
    texto: () => 'las reglas del juego',
    hacer: 'realizar el ejercicio o el juego',
    objeto: () => 'el movimiento o el juego que practicaron',
    escrito: 'las reglas de un juego',
    datos: () => 'los resultados del juego (puntos, vueltas, equipos)',
    objetos: 'la cancha y el material deportivo',
    medir: 'distancias de carrera, salto o lanzamiento',
    patron: 'una serie de movimientos (salto, giro, palmada…)',
    registro: () => 'los resultados del grupo (tiempos, distancias o puntos)',
  },
  apv: {
    texto: () => 'los pasos de la técnica',
    hacer: 'avanzar con su obra',
    objeto: () => 'su obra y cómo la hicieron',
    escrito: 'una ficha que presente su obra',
    datos: () => 'los materiales de su obra',
    objetos: 'su obra y en obras de artistas bolivianos',
    medir: 'el formato y los materiales de su obra',
    patron: 'una guarda o cenefa decorativa',
    registro: () => 'los colores o materiales que usó cada grupo',
  },
  tec: {
    texto: () => 'los pasos del trabajo',
    hacer: 'realizar el trabajo del día',
    objeto: () => 'su trabajo y para qué sirve',
    escrito: 'los pasos de su trabajo',
    datos: () => 'los materiales y medidas del trabajo',
    objetos: 'las piezas y herramientas del trabajo',
    medir: 'las piezas y materiales del trabajo',
    patron: 'una serie de piezas o un diseño que se repite',
    registro: () => 'los materiales que usaron y cuántos',
  },
  ver: {
    texto: (sobre) => `un relato breve sobre ${sobre}`,
    hacer: 'realizar la actividad',
    objeto: () => 'una situación del relato',
    escrito: 'un mensaje sobre el valor trabajado',
    datos: () => 'situaciones de la vida del curso',
    objetos: 'el aula y la escuela',
    medir: 'objetos y espacios del aula',
    patron: 'los turnos y pasos de una actividad',
    registro: () => 'las opiniones del curso sobre el tema',
  },
  cn: {
    texto: (sobre) => `un texto corto sobre ${sobre}`,
    hacer: 'hacer la observación o el experimento',
    objeto: () => 'lo que observaron',
    escrito: 'el registro de su observación',
    datos: (sobre) => `lo que observan sobre ${sobre}`,
    objetos: 'plantas, animales y objetos del entorno',
    medir: 'plantas, objetos o materiales del tema',
    patron: 'los ciclos y cambios que estudian',
    registro: (sobre) => `lo que observan sobre ${sobre}`,
  },
  cs: {
    texto: (sobre) => `un relato o documento breve sobre ${sobre}`,
    hacer: 'realizar la actividad',
    objeto: () => 'un lugar, una persona o un hecho del tema',
    escrito: 'una noticia breve sobre el tema',
    datos: (sobre) => `datos de ${sobre}`,
    objetos: 'construcciones, tejidos y objetos de la comunidad',
    medir: 'distancias y lugares en el croquis o en el patio',
    patron: 'un tejido o diseño de su cultura',
    registro: (sobre) => `datos de ${sobre}`,
  },
  cyl: {
    texto: () => 'el texto de la clase',
    hacer: 'realizar la tarea',
    objeto: () => 'un personaje o un lugar del texto',
    escrito: 'un texto breve',
    datos: () => 'datos que aparecen en el texto',
    objetos: 'las imágenes del texto y el aula',
    medir: 'objetos que aparecen en el texto',
    patron: 'las sílabas y rimas del texto',
    registro: () => 'los gustos de lectura del curso',
  },
  mat: {
    texto: () => 'el enunciado del problema',
    hacer: 'resolver el ejercicio',
    objeto: () => 'cómo resolvieron el problema',
    escrito: 'un problema para otro grupo',
    datos: (sobre) => `situaciones de ${sobre}`,
    objetos: 'el aula y la escuela',
    medir: 'objetos del aula',
    patron: 'una serie de números o figuras',
    registro: () => 'datos del curso',
  },
}

/**
 * Qué aprendizajes encajan mejor con cada materia, en orden: salen primero en
 * la ventana con ★. Los demás del grado se pueden elegir igual.
 */
export const ENCAJAN = {
  mus: ['fl', 'pat', 'co', 'eo', 'num'],
  ef: ['med', 'dat', 'num', 'co'],
  apv: ['fig', 'med', 'pat', 'eo'],
  tec: ['med', 'fig', 'cl', 'num'],
  ver: ['co', 'eo', 'cl', 'pt'],
  cn: ['cl', 'dat', 'med', 'pt'],
  cs: ['cl', 'eo', 'dat', 'pt'],
  cyl: ['fl', 'cl', 'pt', 'eo', 'co', 'go'],
  mat: ['num', 'pat', 'dat', 'med', 'fig', 'cl'],
}

/**
 * Por tipo de aprendizaje: `acts` (una por semana), `apoyo` (las estaciones de
 * la Estrategia: quien aún no lo logra / quien ya lo logra) y `crit`. Cada
 * función recibe el contexto ya resuelto de la materia (`c`).
 */
export const PLANTILLAS = {
  co: {
    acts: [
      (c) =>
        `Escuchan una consigna de varios pasos para ${c.hacer} y la cumplen en orden, sin que se repita.`,
      (c) => `Escuchan una explicación breve sobre ${c.sobre} y responden quién, qué y dónde.`,
      (c) =>
        `Un estudiante da a su grupo instrucciones orales para ${c.hacer}; los demás las siguen y dicen si faltó un paso.`,
      (c) =>
        `Escuchan a un compañero contar lo que aprendió sobre ${c.sobre} y repiten la idea principal con sus palabras.`,
    ],
    apoyo:
      'Quien aún no lo logra recibe un paso a la vez y lo repite antes de hacerlo. Quien ya lo logra da las instrucciones a su grupo.',
    crit: (c) => `Comprende y sigue mensajes orales de varios pasos al ${c.hacer}.`,
  },
  eo: {
    acts: [
      (c) =>
        `Cuentan a su pareja, en orden (primero, después, al final), qué hicieron en la clase sobre ${c.sobre}.`,
      (c) => `Describen en voz alta ${c.objeto}, usando las palabras nuevas del tema.`,
      (c) =>
        `Cada grupo presenta al curso, en un minuto, ${c.objeto} y responde una pregunta de sus compañeros.`,
      (c) => `Dan su opinión sobre ${c.sobre} y la explican con un «porque…».`,
    ],
    apoyo:
      'Quien aún no lo logra cuenta con ayuda de preguntas (¿qué pasó primero?, ¿y después?). Quien ya lo logra presenta al curso y responde preguntas.',
    crit: (c) => `Se expresa oralmente con claridad y en orden al hablar de ${c.objeto}.`,
  },
  fl: {
    acts: [
      (c) =>
        `Leen en voz alta ${c.texto}: primero el maestro, después en coro y al final por parejas.`,
      (c) =>
        `Cada estudiante lee ${c.texto} a su pareja; la pareja le avisa si se saltó una palabra y vuelve a leer esa parte.`,
      (c) =>
        `Releen ${c.texto} tres veces, cada vez con menos trabas, y marcan un palito por cada lectura.`,
      (c) =>
        `Leen ${c.texto} en voz alta ante el grupo, respetando los puntos, las comas y la entonación.`,
    ],
    apoyo:
      'Quien aún silabea lee junto al maestro o a un compañero (lectura en eco). Quien ya lee con fluidez lee con entonación para todo el grupo.',
    crit: (c) => `Lee en voz alta ${c.texto} con fluidez, sin silabear y respetando las pausas.`,
  },
  cl: {
    acts: [
      (c) =>
        `Antes de leer ${c.texto}, miran el título y las imágenes y anticipan qué dirá; mientras leen señalan pistas y al final comprueban si acertaron.`,
      (c) =>
        `Leen ${c.texto} y marcan en verde lo que entienden, en amarillo lo que dudan y en rojo la palabra que no conocen; releen y explican la idea central.`,
      (c) =>
        `En una hoja dividida anotan qué dice ${c.texto} y qué saben ellos por su experiencia, y comparan.`,
      (c) => `Leen ${c.texto} y responden dónde, quiénes y qué, señalando la pista en el texto.`,
    ],
    apoyo:
      'Quien aún no lo logra lee con el maestro y responde una pregunta a la vez. Quien ya lo logra explica la idea central y hace una pregunta a otro grupo.',
    crit: (c) =>
      `Comprende ${c.texto}: responde preguntas sobre lo que dice y señala dónde está la respuesta.`,
  },
  pt: {
    acts: [
      (c) => `Escriben dos oraciones sobre lo que aprendieron hoy de ${c.sobre}.`,
      (c) => `Escriben un párrafo breve sobre ${c.objeto}, con inicio, desarrollo y cierre.`,
      (c) =>
        `Escriben ${c.escrito} y lo revisan con una pareja: ¿se entiende?, ¿tiene mayúscula y punto?`,
      () => 'Pasan en limpio su texto corregido y lo leen al curso.',
    ],
    apoyo:
      'Quien aún no lo logra completa oraciones empezadas o dicta y luego copia. Quien ya lo logra escribe un párrafo y corrige el de su pareja.',
    crit: (c) => `Escribe oraciones y textos breves con sentido sobre ${c.sobre}.`,
  },
  go: {
    acts: [
      (c) =>
        `En lo que escriben sobre ${c.sobre}, revisan que cada oración empiece con mayúscula y termine con punto.`,
      () =>
        'Corrigen en parejas un texto corto del tema que trae errores de mayúsculas, comas y punto.',
      () => 'Escriben tres oraciones del tema usando conectores (y, pero, porque, luego).',
      () => 'Revisan su escrito con una lista: mayúsculas, puntos, comas y tildes.',
    ],
    apoyo:
      'Quien aún no lo logra revisa una sola regla a la vez (primero las mayúsculas). Quien ya lo logra corrige el texto de su pareja y explica la regla.',
    crit: () =>
      'Aplica las normas de escritura (mayúsculas, puntuación y acentuación) en lo que escribe sobre el tema.',
  },
  num: {
    acts: [
      (c) =>
        `Resuelven un problema armado con ${c.datos} en el que tienen que ${c.que}, y explican cómo lo hicieron.`,
      (c) =>
        `En parejas inventan un problema con ${c.datos} para ${c.que}; otra pareja lo resuelve.`,
      (c) =>
        `Resuelven tres ejercicios cortos para ${c.que} con ${c.datos} y comprueban sus respuestas.`,
      (c) => `Explican al curso, paso a paso, cómo resolvieron un problema con ${c.datos}.`,
    ],
    apoyo:
      'Quien aún no lo logra resuelve con material concreto (semillas, palitos, tapas). Quien ya lo logra inventa un problema más difícil para otro grupo.',
    crit: (c) => `Resuelve problemas en los que tiene que ${c.que}, a partir de ${c.datos}.`,
  },
  fig: {
    acts: [
      (c) => `Buscan figuras y cuerpos geométricos en ${c.objetos} y los nombran.`,
      (c) =>
        `Describen una figura que encontraron en ${c.objetos} por sus lados, vértices o caras, sin decir su nombre, y el grupo la adivina.`,
      (c) => `Dibujan lo que encontraron en ${c.objetos} y lo usan para ${c.que}.`,
      () => 'Clasifican las figuras encontradas por su forma y explican su criterio.',
    ],
    apoyo:
      'Quien aún no lo logra trabaja con la figura recortada en la mano. Quien ya lo logra describe y compara dos figuras.',
    crit: (c) => `Usa las figuras y cuerpos de ${c.objetos} para ${c.que}.`,
  },
  med: {
    acts: [
      (c) =>
        `Antes de medir ${c.medir}, estiman la medida; luego miden y comparan con lo que estimaron.`,
      (c) => `Miden ${c.medir} con la unidad adecuada y anotan los resultados.`,
      (c) => `Usan las medidas de ${c.medir} para ${c.que}.`,
      () => 'Comparan sus medidas con las de otro grupo y explican por qué salieron distintas.',
    ],
    apoyo:
      'Quien aún no lo logra mide en pareja con una unidad sencilla (pasos, cuartas, regla). Quien ya lo logra calcula diferencias y convierte unidades.',
    crit: (c) => `Estima y mide ${c.medir} para ${c.que}.`,
  },
  pat: {
    acts: [
      (c) => `Descubren qué se repite en ${c.patron} y continúan la secuencia.`,
      (c) => `Representan con símbolos o números ${c.patron}, y otro grupo la lee.`,
      (c) => `Crean su propia secuencia a partir de ${c.patron} y explican la regla.`,
      (c) => `Usan ${c.patron} para ${c.que}.`,
    ],
    apoyo:
      'Quien aún no lo logra copia y continúa la secuencia con objetos. Quien ya lo logra crea una con su regla y la explica.',
    crit: (c) => `Identifica y continúa secuencias en ${c.patron}, explicando la regla.`,
  },
  dat: {
    acts: [
      (c) => `Registran en una tabla ${c.registro}.`,
      () => 'Con esos datos hacen un pictograma o un gráfico de barras.',
      () => 'Leen el gráfico y responden: ¿cuál es el mayor?, ¿cuál el menor?, ¿cuánto más?',
      (c) =>
        `Usan la tabla o el gráfico para ${c.que} y formulan dos preguntas que se respondan con los datos.`,
    ],
    apoyo:
      'Quien aún no lo logra completa una tabla ya armada. Quien ya lo logra arma el gráfico y hace preguntas a otro grupo.',
    crit: (c) => `Organiza en tablas y gráficos ${c.registro} y responde preguntas leyéndolos.`,
  },
}

/** Actividades escritas a propósito para una materia (pisan a la plantilla). */
export const PROPIAS = {
  'mus.fl': {
    acts: [
      () =>
        'Leen en voz alta la letra de la canción: primero en coro con el maestro, después por parejas y al final solos, marcando el pulso con palmas.',
      () =>
        'Cada fila lee un verso de la letra siguiendo el ritmo, sin silabear y respetando las pausas.',
      () =>
        'Cada estudiante lee a su grupo la letra de una canción de su comunidad que trajo escrita de casa.',
      () =>
        'Leen en voz alta los pasos para armar o tocar un instrumento y los siguen uno por uno.',
    ],
    apoyo:
      'Quien aún silabea lee junto al maestro o a un compañero. Quien ya lee con fluidez lee con expresión, como si cantara.',
  },
  'mus.pat': {
    acts: [
      () =>
        'Repiten y continúan secuencias de palmas y pisadas (palma, palma, pisada…) y las dibujan con símbolos en la pizarra.',
      () =>
        'Inventan un ritmo de cuatro golpes, lo escriben con símbolos y otro grupo lo lee y lo toca.',
      () => 'Cuentan los golpes de cada verso de la canción y descubren cuál se repite.',
      () => 'Tocan una secuencia que crece (1 golpe, 2 golpes, 3 golpes…) y dicen cuál sigue.',
    ],
    apoyo:
      'Quien aún no lo logra copia el ritmo del maestro. Quien ya lo logra crea uno y explica su regla.',
    crit: () =>
      'Continúa y describe una secuencia rítmica, diciendo cuál es la regla que se repite.',
  },
  'ef.med': {
    acts: [
      () =>
        'Antes de correr, estiman cuántos pasos hay en la distancia de la carrera; la miden con la wincha y comparan con lo que estimaron.',
      () =>
        'Miden su salto o su lanzamiento en metros y centímetros y lo comparan con el anterior: ¿cuántos centímetros más?',
      () => 'Estiman y miden las distancias del grupo y las ordenan de mayor a menor.',
      () => 'Miden la pista o la cancha y la dividen en tramos iguales para el juego.',
    ],
    apoyo:
      'Quien aún no lo logra mide en pareja, con la wincha marcada cada 10 cm. Quien ya lo logra calcula la diferencia entre dos medidas.',
  },
  'ef.dat': {
    acts: [
      () =>
        'Anotan los tiempos o los puntos de su equipo en una tabla y responden quién mejoró más.',
      () => 'Hacen un gráfico de barras con los resultados del grupo y dicen cuál es el más común.',
      () => 'Leen la tabla de resultados de otro grupo y la comparan con la suya.',
      () =>
        'Registran las vueltas o puntos de cada equipo y anuncian el resultado leyendo el gráfico.',
    ],
    apoyo:
      'Quien aún no lo logra completa una tabla ya hecha. Quien ya lo logra arma el gráfico y lo explica al curso.',
  },
  'ef.num': {
    acts: [
      () =>
        'Se forman en equipos iguales para el juego y calculan cuántos equipos salen y si sobra alguien.',
      () => 'Calculan los puntos de su equipo a partir de los resultados del juego.',
      () => 'Reparten el material deportivo en partes iguales entre los equipos y comprueban.',
      () => 'Inventan un problema con los resultados del juego para otro equipo.',
    ],
    apoyo:
      'Quien aún no lo logra cuenta y reparte con el material en la mano. Quien ya lo logra inventa un problema para otro equipo.',
  },
  'apv.fig': {
    acts: [
      () =>
        'Observan obras de artistas bolivianos y textiles de su región, y nombran las figuras geométricas que encuentran.',
      () => 'Componen una parte de su obra solo con figuras geométricas y nombran cada una.',
      (c) => `Usan las figuras de su obra para ${c.que}.`,
      () => 'Presentan su obra y explican qué figuras usaron y por qué.',
    ],
    apoyo:
      'Quien aún no lo logra trabaja con figuras recortadas. Quien ya lo logra combina figuras para formar otras nuevas.',
  },
}
