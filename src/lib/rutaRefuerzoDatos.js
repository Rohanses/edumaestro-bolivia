/**
 * Estrategia Nacional de Fortalecimiento de Logro de Aprendizajes (Ministerio
 * de Educación, 2026). Transcrito de los anexos que el usuario compartió el
 * 14-10-2026 (copia en la carpeta del proyecto, `_material-fuente/secuencias-2026/`):
 *
 * - Anexo 1 · aprendizajes fundamentales por grado: los CONTENIDOS que no
 *   pueden dejar de lograrse y que son la base del año siguiente. Esto es lo que
 *   se fortalece; los indicadores del Anexo 2 sólo sirven para verificarlo.
 * - Anexo 2 · indicadores de logro por grado, con casillas No logrado / En
 *   proceso / Logrado. Matemática: 3 por dominio = 9 por grado. Comunicación y
 *   Lenguajes: 1 por habilidad = 6 por grado. Inicial: 3 por dimensión.
 * - Anexo 3 · sugerencias para trabajar en cada grado. En Primaria son por
 *   dominio/habilidad y grado, las mismas para los tres grupos.
 * - Secuencia metodológica · el Ministerio publicó UNA por nivel, con objetivo
 *   y pasos distintos para cada grupo (Mate 3.° adición, CyL 2.° lectura fluida,
 *   Inicial 1.er año coordinación motriz).
 *
 * Inicial usa dos niveles (En proceso / Logrado), no tres: así viene en su
 * secuencia y en su Anexo 3.
 *
 * Los ids son estables (`mat-3-n2`): las marcas del cuaderno se guardan con
 * ellos, así que NO se renumeran si algún día se corrige un texto.
 */

const MAT = 'Matemática'
const CYL = 'Comunicación y Lenguajes'

const DOM_MAT = [
  ['n', 'Números y operaciones'],
  ['g', 'Geometría y medida'],
  ['e', 'Estadística y patrones'],
]
const HAB_CYL = [
  ['co', 'Comprensión oral'],
  ['eo', 'Expresión oral'],
  ['fl', 'Fluidez lectora'],
  ['cl', 'Comprensión lectora'],
  ['pt', 'Producción de textos'],
  ['go', 'Gramática y ortografía'],
]

// Anexo 2 · Matemática. [grado]: [números, geometría, estadística], 3 cada uno.
const IND_MAT = {
  1: [
    [
      'Lee y escribe los números naturales hasta dos dígitos.',
      'Compone y descompone decenas y unidades.',
      'Resuelve problemas sencillos de adición y sustracción hasta dos dígitos.',
    ],
    [
      'Identifica círculos, triángulos, cuadrados y rectángulos en objetos de su entorno.',
      'Clasifica figuras según su forma y características.',
      'Compara longitudes de objetos (largo, corto).',
    ],
    [
      'Organiza datos (imágenes, objetos) en pictogramas simples.',
      'Continúa secuencias de objetos, figuras o números.',
      'Completa elementos faltantes en secuencias simples.',
    ],
  ],
  2: [
    [
      'Resuelve problemas sencillos de adición y sustracción con números naturales con dos dígitos.',
      'Representa situaciones de multiplicación mediante cantidades iguales o sumas repetidas.',
      'Representa la división mediante repartos o agrupaciones iguales.',
    ],
    [
      'Identifica las figuras y cuerpos geométricos.',
      'Describe figuras y cuerpos geométricos según sus características.',
      'Mide y compara objetos según su longitud utilizando el metro, centímetro y milímetro.',
    ],
    [
      'Continúa secuencias numéricas y gráficas.',
      'Completa elementos faltantes en secuencias numéricas y gráficas.',
      'Lee información presentada en pictogramas.',
    ],
  ],
  3: [
    [
      'Resuelve adiciones y sustracciones con números naturales hasta tres dígitos.',
      'Resuelve multiplicaciones y divisiones con números naturales.',
      'Representa y resuelve adiciones y sustracciones de fracciones con igual denominador (homogéneas).',
    ],
    [
      'Identifica lados, vértices y ángulos en figuras geométricas.',
      'Identifica caras, aristas y vértices en cuerpos geométricos.',
      'Mide, compara y ordena medidas de longitud.',
    ],
    [
      'Representa y completa elementos faltantes en secuencias numéricas y gráficas.',
      'Lee información presentada en tablas y gráficos.',
      'Compara datos presentados en tablas y gráficos.',
    ],
  ],
  4: [
    [
      'Resuelve multiplicaciones con números naturales en situaciones problemáticas.',
      'Resuelve divisiones exactas con números naturales.',
      'Resuelve multiplicaciones de fracciones en situaciones problemáticas.',
    ],
    [
      'Identifica lados, vértices y ángulos en figuras geométricas.',
      'Clasifica figuras geométricas según sus lados y ángulos.',
      'Estima longitudes y masas utilizando instrumentos.',
    ],
    [
      'Continúa secuencias numéricas sencillas.',
      'Lee información presentada en tablas y gráficos.',
      'Interpreta información presentada en tablas y gráficos.',
    ],
  ],
  5: [
    [
      'Resuelve operaciones combinadas con números naturales aplicando el orden de las operaciones.',
      'Resuelve adiciones y sustracciones de fracciones heterogéneas.',
      'Resuelve problemas de fracciones en situaciones concretas.',
    ],
    [
      'Identifica ángulos y líneas paralelas en figuras geométricas.',
      'Reconoce líneas horizontales, verticales y diagonales.',
      'Convierte unidades de medida (metro, centímetro y milímetro).',
    ],
    [
      'Identifica patrones en secuencias numéricas.',
      'Completa secuencias numéricas y gráficas aplicando una regla de formación.',
      'Interpreta y compara datos presentados en tablas y gráficos de barras.',
    ],
  ],
  6: [
    [
      'Resuelve problemas con números naturales, decimales y fracciones.',
      'Representa números enteros en la recta numérica.',
      'Realiza operaciones con números enteros.',
    ],
    [
      'Calcula el perímetro de figuras geométricas (cuadriláteros y triángulos).',
      'Reconoce equivalencias entre unidades de longitud, masa y tiempo.',
      'Convierte unidades de medida utilizando equivalencias.',
    ],
    [
      'Completa secuencias numéricas aplicando una regla de formación.',
      'Interpreta información presentada en tablas y gráficos de barras y circulares.',
      'Representa datos en tablas y gráficos de barras.',
    ],
  ],
}

// Anexo 3 · Matemática. [grado]: [números, geometría, estadística].
const ACT_MAT = {
  1: [
    [
      'Representación de cantidades con semillas, tapitas o palitos y escritura del número correspondiente.',
      'Agrupación de objetos en decenas y unidades para componer y descomponer números.',
    ],
    [
      'Identificación y clasificación de círculos, triángulos, cuadrados y rectángulos presentes en objetos del aula según su forma.',
      'Comparación y ordenación de objetos del aula según su longitud, utilizando las expresiones largo, corto, más largo y más corto.',
    ],
    [
      'Observación y continuación de secuencias con objetos, colores o figuras, colocando los elementos que faltan siguiendo el patrón.',
      'Registro y representación de datos sencillos de la clase en un pictograma, respondiendo preguntas sobre la información.',
    ],
  ],
  2: [
    [
      'Formación de colecciones con igual cantidad de objetos y representación de multiplicaciones como sumas repetidas.',
      'Distribución de materiales mediante repartos o agrupaciones iguales para representar la división.',
    ],
    [
      'Medición de objetos y espacios utilizando metro, centímetro y milímetro.',
      'Registro, comparación y ordenación de medidas de longitud obtenidas de diferentes objetos.',
    ],
    [
      'Observación y descripción de secuencias de figuras y números, completando los elementos que faltan.',
      'Observación de tablas, pictogramas y gráficos sencillos respondiendo a preguntas como ¿cuántos hay?, ¿cuál tiene más? y ¿cuál tiene menos?',
    ],
  ],
  3: [
    [
      'Resolución de actividades con adición, sustracción, multiplicación y división mediante estaciones de trabajo.',
      'Representación y resolución de adiciones y sustracciones sencillas de fracciones mediante figuras divididas en partes iguales.',
    ],
    [
      'Identificación y descripción de lados, vértices, ángulos, caras y aristas de figuras y cuerpos geométricos.',
      'Estimación y comprobación de longitudes y masas de diferentes objetos mediante instrumentos de medida.',
    ],
    [
      'Creación y representación de secuencias numéricas y gráficas siguiendo una regla sencilla.',
      'Lectura e identificación de datos en tablas y gráficos, comparación de cantidades y respuesta a preguntas a partir de la información.',
    ],
  ],
  4: [
    [
      'Resolución de problemas que combinan dos o más operaciones básicas.',
      'Representación y uso de fracciones para expresar cantidades y resolver situaciones de reparto.',
    ],
    [
      'Clasificación y descripción de figuras geométricas según sus lados, vértices y ángulos, explicando el criterio utilizado.',
      'Construcción y descripción de cuerpos geométricos según sus caras, aristas y vértices.',
    ],
    [
      'Observación de una secuencia numérica, identificando la regla de formación y explicando cómo se obtiene cada término.',
      'Lectura, comparación e interpretación de información presentada en tablas y gráficos.',
    ],
  ],
  5: [
    [
      'Resolución de problemas que requieren varias operaciones con números naturales.',
      'Resolución de situaciones relacionadas con medidas, repartos y equivalencias mediante fracciones.',
    ],
    [
      'Identificación de ángulos, líneas paralelas y perpendiculares en objetos, construcciones y figuras del entorno.',
      'Construcción de figuras utilizando líneas paralelas, perpendiculares y diferentes tipos de ángulos.',
    ],
    [
      'Identificación y explicación de la regla de una secuencia numérica para completar los términos faltantes y continuarla.',
      'Obtención y comparación de información y respuesta a preguntas a partir de gráficos de barras.',
    ],
  ],
  6: [
    [
      'Ubicación de temperaturas y alturas mediante números enteros.',
      'Resolución de problemas de ganancias y pérdidas, ascensos y descensos o variaciones de temperatura con números enteros.',
    ],
    [
      'Cálculo del perímetro y el área de figuras geométricas a partir de medidas dadas u obtenidas.',
      'Establecimiento de equivalencias y conversión de unidades de longitud, masa, capacidad y tiempo en situaciones concretas.',
    ],
    [
      'Aplicación y explicación de reglas para completar y construir secuencias numéricas.',
      'Interpretación y comparación de información en tablas, gráficos de barras y circulares, obteniendo conclusiones a partir de los datos.',
    ],
  ],
}

// Anexo 2 · Comunicación y Lenguajes. [grado]: un indicador por habilidad, en el orden de HAB_CYL.
const IND_CYL = {
  1: [
    'Identifica la información principal en mensajes orales cortos y cotidianos al ejecutar instrucciones sencillas.',
    'Expresa oralmente sus ideas y necesidades básicas con claridad y volumen adecuado al participar en diálogos cotidianos con sus compañeros y docente.',
    'Lee en voz alta palabras y oraciones cortas, respetando una pronunciación clara.',
    'Identifica información explícita (personajes o hechos principales) en textos escritos muy cortos apoyados por imágenes.',
    'Escribe palabras y oraciones cortas relacionadas con su entorno, manteniendo una separación adecuada entre las palabras.',
    'Emplea la letra mayúscula al iniciar un escrito y al escribir nombres propios, así como el punto al final de oraciones cortas.',
  ],
  2: [
    'Ejecuta instrucciones orales de dos o tres pasos y responde preguntas de comprensión sobre relatos leídos en voz alta por el docente.',
    'Narra de forma oral hechos personales o historias breves respetando una secuencia temporal lógica (inicio, desarrollo y cierre).',
    'Lee textos cortos adecuados a su nivel con una velocidad y entonación comprensibles, respetando los signos de puntuación básicos (el punto y la coma).',
    'Extrae información explícita de textos escritos cortos, identificando correctamente a los personajes, el lugar y los acontecimientos principales.',
    'Escribe oraciones y textos breves sobre temas familiares, manteniendo la coherencia.',
    'Aplica normas ortográficas básicas en sus escritos, como el uso de mayúsculas en nombres propios y al inicio de oraciones, y el punto final.',
  ],
  3: [
    'Identifica la idea central y los detalles relevantes al escuchar exposiciones orales o relatos breves presentados en el aula.',
    'Describe objetos, lugares y narra experiencias o cuentos empleando un vocabulario variado.',
    'Lee textos en voz alta con precisión, fluidez y la entonación requerida según el propósito y los signos de puntuación presentes.',
    'Distingue la idea principal en textos escritos breves mediante la formulación y respuesta a preguntas de comprensión.',
    'Escribe textos breves (como cuentos cortos o descripciones) manteniendo una secuencia lógica.',
    'Emplea conectores (como «luego», «porque», «entonces») y aplica normas de acentuación y puntuación en sus producciones escritas.',
  ],
  4: [
    'Distingue ideas principales y la intención emocional o informativa al escuchar información o discursos orales.',
    'Expone temas breves y su punto de vista personal con ejemplos sencillos que fundamenten su postura.',
    'Lee de manera fluida y con la entonación adecuada textos narrativos, informativos y poéticos adaptados a su edad.',
    'Extrae información explícita, deduce datos implícitos y emite una opinión crítica argumentada sobre el contenido de textos narrativos, informativos y descriptivos.',
    'Redacta textos narrativos, informativos y descriptivos respetando la estructura básica de introducción, desarrollo y cierre.',
    'Utiliza correctamente la concordancia de género y número, aplicando reglas básicas de puntuación (coma enumerativa, punto) y acentuación en sus escritos.',
  ],
  5: [
    'Distingue con claridad qué es un hecho real y qué es solo una opinión personal al escuchar o leer textos sobre temas de su comunidad o entorno.',
    'Explica sus ideas y participa en conversaciones o pequeñas exposiciones de forma ordenada, dando razones sencillas para defender su punto de vista.',
    'Lee en voz alta con buena fluidez y entonación diferentes tipos de textos (como cuentos, noticias o instructivos), adaptándose a lo que el texto busca comunicar.',
    'Compara las lecturas identificando el tema y relacionando lo que tienen en común con sus experiencias personales.',
    'Escribe textos cortos manteniendo la coherencia (hablando de un solo tema de principio a fin) y respetando un orden lógico con inicio, desarrollo y cierre.',
    'Aplica correctamente las reglas para tildar palabras (agudas y graves), utiliza el punto y la coma, y cuida que sus oraciones tengan sentido completo al escribir.',
  ],
  6: [
    'Descubre la verdadera intención y los mensajes ocultos («entre líneas») al escuchar a otras personas, dando su opinión con respeto sobre lo que realmente quisieron decir.',
    'Expone y defiende sus puntos de vista con argumentos sólidos y coherentes en debates, mesas redondas o situaciones comunicativas formales e informales.',
    'Lee de manera autónoma, fluida, precisa y con la expresividad adecuada cualquier texto literario o informativo acorde a su año escolar.',
    'Identifica cómo están armados diferentes textos (como cuentos, explicaciones o cartas), entiende para qué los escribieron y saca sus propias conclusiones comparando una lectura con otra.',
    'Redacta textos propios estructurados lógicamente en párrafos, conectando sus ideas con cohesión y respaldando sus argumentos con ejemplos o datos pertinentes.',
    'Escribe sus textos cuidando la ortografía: tilda correctamente las palabras (incluso las que cambian de significado), usa bien los puntos y comas, y logra que sus oraciones tengan orden y sentido.',
  ],
}

// Anexo 3 · Comunicación y Lenguajes. [grado]: sugerencias por habilidad, en el orden de HAB_CYL.
const ACT_CYL = {
  1: [
    ['Juego de roles e instrucciones con apoyo visual.', 'Uso de imágenes para responder preguntas breves (¿qué es?, ¿qué hace?).'],
    ['Dinámica del «Mostrar y contar» expresando oraciones sencillas.', 'Práctica de saludos y fórmulas de cortesía.'],
    ['Lectura de sílabas y palabras con asociación de imágenes.', 'Lectura en eco y en pareja de oraciones cortas.'],
    ['Estrategia «Antes, durante y después» de la lectura.', 'Preguntas literales simples sobre ilustraciones y oraciones breves.'],
    ['Dictado al maestro y copia de palabras conocidas.', 'Escritura de oraciones simples con apoyo gráfico.'],
    ['Juegos de conciencia fonológica y asociación grafema-fonema.', 'Ejercitación del uso de mayúscula inicial y punto final.'],
  ],
  2: [
    ['Escucha guiada de relatos cortos con preguntas directas (¿quién?, ¿dónde?).', 'Juego de consignas orales para seguir 2 indicaciones en orden.'],
    ['Descripción oral de objetos, lugares y personajes con apoyo de tarjetas.', 'Juego de «adivina quién/qué».'],
    ['Lectura repetida y modelada de textos breves.', 'Práctica de silabeo remarcando los puntos finales.'],
    ['Organizadores gráficos del tipo: quién, qué y dónde.', 'Paráfrasis verbal del contenido leído.'],
    ['Talleres de escritura de oraciones completas.', 'Descripciones breves usando plantillas o guías de redacción.'],
    ['Aplicación de mayúsculas en nombres propios.', 'Colocación del punto y «muro de palabras» nuevas.'],
  ],
  3: [
    ['Lectura en voz alta por el maestro para identificar la idea central escuchada.', 'Elaboración de dibujos sobre lo escuchado.'],
    ['Narración de cuentos, anécdotas y relatos siguiendo un itinerario.', 'Recontado oral respetando inicio, nudo y desenlace.'],
    ['Lectura dramatizada (teatro de lectores).', 'Atención a la entonación de signos interrogativos y admirativos.'],
    ['Ordenamiento de secuencias de eventos (tarjetas de inicio a fin).', 'Identificación de la idea principal del texto.'],
    ['Redacción de párrafos narrativos.', 'Respuestas escritas a preguntas de desarrollo.'],
    ['Talleres de conectores temporales (luego, después, finalmente).', 'Ejercitación del uso de comas enumerativas.'],
  ],
  4: [
    ['Ejercicios de escucha con toma de apuntes breves.', 'Escucha de una noticia y respuesta a preguntas literales e inferenciales.'],
    ['Exposiciones breves con soporte de carteles.', 'Dinámicas para dar opiniones con una razón explícita.'],
    ['Lectura guiada de cuentos, noticias e instructivos.', 'Ajuste de la velocidad y el ritmo según el tipo de texto.'],
    ['Actividades de inferencia (deducción a partir de pistas del texto).', 'Formulación de predicciones antes de la lectura.'],
    ['Producción guiada de textos narrativos, descriptivos e instructivos.', 'Uso de borradores para revisar y mejorar el escrito.'],
    ['Clasificación gramatical con tarjetas (género/número).', 'Ejercitación de la tildación y uso de signos de puntuación.'],
  ],
  5: [
    ['Análisis de audios/noticias para clasificar afirmaciones entre hechos u opiniones.', 'Fundamentación oral del acuerdo o desacuerdo con lo escuchado.'],
    ['Presentación oral estructurada (introducción, desarrollo, cierre).', 'Interacciones respetando las normas de turno de palabra.'],
    ['Lectura silenciosa sostenida de 10 minutos.', 'Autoevaluación de ritmo e intensidad.'],
    ['Cuadros comparativos entre dos textos.', 'Elaboración de resúmenes mediante el subrayado de ideas.'],
    ['Redacción de cartas con estructura formal.', 'Adecuación del registro según el destinatario.'],
    ['Análisis sintáctico básico (identificación de sujeto y predicado).', 'Prácticas directas de las reglas de acentuación.'],
  ],
  6: [
    ['Debates guiados sobre audios o discursos escuchados.', 'Identificación de la intencionalidad del emisor y valoración crítica.'],
    ['Mesas redondas para defender posturas con argumentos y ejemplos.', 'Juegos de rol de personajes opuestos para generar debates.'],
    ['Lectura rápida para localizar datos específicos.', 'Búsqueda de información explícita en tiempo controlado.'],
    ['Fichas de análisis crítico para evaluar la validez de los argumentos.', 'Interpretación fundamentada del texto.'],
    ['Taller de escritores con guías de autorrevisión.', 'Coevaluación de ortografía, coherencia, cohesión y fundamentación.'],
    ['Combinación de oraciones usando conectores variados.', 'Listas de cotejo para la ortografía autónoma.'],
  ],
}

// Inicial · Anexo 2 por dimensión y año.
const DIM_INI = [
  ['mo', 'Motriz'],
  ['pl', 'Pensamiento y lenguaje'],
  ['sa', 'Socioafectivo'],
]
const IND_INI = {
  1: [
    [
      'Coordina movimientos (saltar con dos pies, caminar en línea recta, subir escaleras alternando ambos pies).',
      'Coordina el movimiento óculo-manual (pinza fina).',
      'Reconoce nociones espaciales (arriba, abajo, adentro, afuera, a un lado, al otro).',
    ],
    [
      'Comprende y ejecuta consignas de una orden.',
      'Usa frases simples para expresar ideas y necesidades.',
      'Clasifica y ordena objetos siguiendo una categoría.',
    ],
    [
      'Reconoce y expresa sus emociones.',
      'Interactúa, espera turnos y respeta acuerdos.',
      'Realiza acciones básicas de autonomía y autocuidado con apoyo (alimentación, higiene y vestimenta).',
    ],
  ],
  2: [
    [
      'Coordina movimientos (saltar con un pie, caminar de puntas, subir gradas sin apoyo).',
      'Realiza trazos y dibujos con pinza fina.',
      'Utiliza nociones espacio-temporales (arriba, abajo, afuera, adentro, izquierda, derecha, hoy, mañana, rápido, lento, antes, después).',
    ],
    [
      'Comprende y ejecuta consignas de dos o más órdenes.',
      'Usa frases complejas para expresar ideas y necesidades.',
      'Establece relaciones de número-cantidad y resuelve situaciones sencillas utilizando un razonamiento prelógico.',
    ],
    [
      'Expresa sus emociones verbalmente.',
      'Ayuda a sus compañeros y al adulto respetando acuerdos.',
      'Realiza acciones de autonomía y autocuidado por motivación propia.',
    ],
  ],
}

// Inicial · Anexo 3 («Sugerencia de apoyo para el desarrollo infantil»).
// OJO con los rótulos: el Anexo 3 titula sus columnas «Con desarrollo» y «En
// proceso», pero por contenido la columna «Con desarrollo» es la del apoyo
// (desplazamientos siguiendo consignas = el objetivo del grupo EN PROCESO de la
// secuencia de Inicial) y la columna «En proceso» es la de más reto («circuitos
// con mayor dificultad», «carreras con obstáculos» = grupo LOGRADO). Aquí se
// guardan por el grupo al que sirven: P = apoyo, L = fortalecimiento.
const ACT_INI = {
  1: [
    {
      P: [
        'Desplazamientos de caminar, correr, saltar y detenerse siguiendo consignas.',
        'Actividades de ensartar, modelar, rasgar y realizar trazos amplios.',
        'Realizar progresivamente actividades cotidianas de manera autónoma.',
      ],
      L: [
        'Carreras con obstáculos y diferentes recorridos.',
        'Actividades de precisión y coordinación grafomotora.',
        'Acompañamiento en rutinas de autocuidado.',
      ],
    },
    {
      P: [
        'Completar secuencias de imágenes, movimientos o acciones.',
        'Conversaciones mediante preguntas orientadoras.',
        'Establecer relaciones entre objetos, identificando semejanzas, diferencias y correspondencias.',
      ],
      L: [
        'Actividades de seguir consignas de uno o varios pasos.',
        'Cantar con y sin apoyo visual.',
        'Clasificar objetos según sus características: color, forma, tamaño, textura o utilidad.',
      ],
    },
    {
      P: [
        'Representación de emociones mediante gestos, movimiento y expresión corporal.',
        'Juegos para aprender a esperar turnos.',
        'Actividades para recuperar la calma.',
      ],
      L: [
        'Reconocimiento de emociones a través de cuentos.',
        'Juegos donde pueda esperar su turno y respetar acuerdos.',
      ],
    },
  ],
  2: [
    {
      P: [
        'Circuitos motores de caminar, saltar, trepar y mantener el equilibrio, brindando apoyo progresivo.',
        'Actividades de motricidad fina y representación gráfica en superficies amplias y con diversos materiales.',
        'Participación en rutinas y responsabilidades del aula.',
      ],
      L: [
        'Circuitos motores con mayor dificultad, incorporando nuevos materiales, obstáculos y formas de desplazamiento.',
        'Actividades de precisión, trazos y representaciones gráficas.',
        'Juegos de roles sobre situaciones de la vida cotidiana.',
      ],
    },
    {
      P: [
        'Juegos de atención y seguimiento de instrucciones.',
        'Relatos, rimas y canciones para ampliar vocabulario.',
        'Clasificar, ordenar, contar y relatar el proceso de una tarea.',
      ],
      L: [
        'Reconocer secuencias temporales en rutinas y actividades diarias.',
        'Narrar con apoyo visual, con espacios de expresión oral y preguntas.',
        'Comparar cantidades y reconocer dónde hay más, menos o igual.',
      ],
    },
    {
      P: [
        'Cuentos y dramatizaciones sobre diferentes emociones.',
        'Cooperar, respetar acuerdos y resolver situaciones cotidianas.',
        'Actuar con mayor autonomía ante situaciones de frustración.',
      ],
      L: [
        'Expresión de emociones mediante el dibujo, el movimiento y el juego simbólico.',
        'Juegos que impliquen esperar su turno y respetar el turno del otro.',
        'Juegos para expresar lo que siente y necesita.',
      ],
    },
  ],
}

// Las tres secuencias metodológicas del Ministerio: objetivo y pasos por grupo.
// Van atadas al indicador que verifican (su «4.° paso»).
export const SECUENCIAS = {
  'mat-3-n0': {
    titulo: 'Resolución de problemas · adición',
    N: {
      objetivo: 'Realizar adiciones a partir de situaciones cotidianas.',
      pasos: [
        'Utilizar objetos concretos.',
        'Juntar o agregar elementos.',
        'Contar los elementos.',
        'Representar con dibujos.',
        'Relacionar objetos con números.',
        'Resolver problemas sencillos de juntar o agregar.',
      ],
    },
    P: {
      objetivo: 'Fortalecer el procedimiento de la adición.',
      pasos: [
        'Representar situaciones mediante dibujos o esquemas.',
        'Utilizar diferentes estrategias de adición.',
        'Resolver problemas sencillos.',
      ],
    },
    L: {
      objetivo: 'Aplicar la adición en situaciones cotidianas.',
      pasos: [
        'Resolver problemas de adición.',
        'Justificar resultados.',
        'Aplicar la adición en situaciones complejas.',
        'Explicar y comunicar el razonamiento utilizado.',
      ],
    },
  },
  'cyl-2-fl': {
    titulo: 'Lectura fluida',
    N: {
      objetivo: 'Consolidar las bases del principio alfabético para la lectura.',
      pasos: [
        'Jugar con sonidos, repasar la correspondencia sonido-grafema y combinar sonidos, sílabas y palabras.',
        'Bingo de palabras que aparecen en la lectura.',
        'Leer con la maestra, paso a paso.',
      ],
    },
    P: {
      objetivo: 'Fortalecer la fluidez y acompañar en la comprensión.',
      pasos: [
        'Repetir la lectura por partes, intercalando palabras fáciles para los niños y difíciles para la maestra.',
        'Practicar la lectura en voz alta, dos o tres veces con el mismo texto.',
      ],
    },
    L: {
      objetivo: 'Fortalecer la comprensión lectora.',
      pasos: ['Realizar actividades de comprensión textual: responder preguntas y dibujar elementos presentes en el texto.'],
    },
  },
  'ini-1-mo0': {
    titulo: 'Coordina movimientos',
    P: {
      objetivo: 'Fortalecer juegos de desplazamiento (caminar, correr, saltar y detenerse siguiendo consignas).',
      pasos: [
        'Modelado: la maestra demuestra cómo hacer la acción.',
        'Acompañamiento cercano: hace el recorrido con apoyo verbal, gestual y físico de la maestra.',
        'Acompañamiento supervisado: hace la actividad con menos apoyo (sólo si hace falta).',
        'Seguimiento: muestra mayor autonomía.',
      ],
    },
    L: {
      objetivo: 'Desarrollar la coordinación mediante carreras con obstáculos guiados.',
      pasos: [
        'Nuevos desafíos: recorre un circuito con diferentes retos.',
        'Práctica supervisada: repite el circuito siguiendo las indicaciones de la maestra.',
        'Práctica autónoma: hace el circuito de manera independiente.',
        'Seguimiento: hace el circuito de forma fluida, autónoma y controlada.',
      ],
    },
  },
}

// Para los indicadores sin secuencia propia: lo que la infografía de la
// estrategia dice de cada estación («apoyo intensivo y personalizado»,
// «consolidación», «profundización y ampliación»), bajado al aula con el mismo
// orden que siguen las tres secuencias (concreto → gráfico → explicar).
// Anexo 1 · Matemática. [grado]: [números, geometría, estadística]. Copiado
// tal cual del cuadro del Ministerio (sin el guion inicial de cada línea).
const FUND_MAT = {
  1: [
    [
      'Lectura y escritura de números naturales mediante el sistema de numeración decimal.',
      'Resolución de adiciones y sustracciones con números naturales.',
    ],
    [
      'Reconocimiento de figuras geométricas básicas presentes en su entorno.',
      'Comparación y ordenación de magnitudes de longitud y masa.',
    ],
    [
      'Seriación y secuencias simples con objetos, figuras y números.',
      'Lectura de datos sencillos en pictogramas y representaciones gráficas.',
    ],
  ],
  2: [
    [
      'Resolución de problemas de adición y sustracción con números naturales.',
      'Comprensión básica de la multiplicación y la división.',
    ],
    [
      'Descripción de figuras y cuerpos geométricos identificando sus elementos principales.',
      'Medición y comparación de magnitudes (metro, centímetro y milímetro).',
    ],
    [
      'Descripción de secuencias numéricas y gráficas.',
      'Lectura de información presentada en tablas, pictogramas y gráficos sencillos.',
    ],
  ],
  3: [
    [
      'Multiplicación y división exacta de números naturales.',
      'Adición y sustracción de fracciones homogéneas en la resolución de problemas.',
    ],
    [
      'Representación de propiedades y elementos de figuras y cuerpos geométricos.',
      'Estimación y comparación de medidas de longitud.',
    ],
    [
      'Representación de secuencias numéricas y gráficas.',
      'Interpretación de la información en gráficos.',
    ],
  ],
  4: [
    [
      'Multiplicación y división exacta de números naturales.',
      'Multiplicación de fracciones con igual y diferente denominador.',
    ],
    [
      'Clasificación y descripción de figuras y cuerpos geométricos.',
      'Estimación y medición de magnitudes.',
    ],
    [
      'Secuencias numéricas mediante reglas sencillas de formación.',
      'Lectura de información en tablas y gráficos.',
    ],
  ],
  5: [
    [
      'Resolución de operaciones combinadas con números naturales.',
      'Adición y sustracción de fracciones heterogéneas.',
    ],
    [
      'Interpretación de ángulos, paralelismo y perpendicularidad en la resolución de problemas geométricos.',
      'Conversión de unidades de medida.',
    ],
    [
      'Identificación de patrones y secuencias numéricas.',
      'Interpretación de información en tablas y gráficos de barras.',
    ],
  ],
  6: [
    [
      'Resolución de problemas con números naturales, decimales y fracciones.',
      'Resolución de operaciones con números enteros.',
    ],
    [
      'Resolución de problemas de cálculo de áreas y perímetros de figuras geométricas.',
      'Conversión de unidades de medida.',
    ],
    [
      'Aplicación de reglas de patrones y secuencias numéricas.',
      'Lectura e interpretación de gráficos de barras y circulares.',
    ],
  ],
}

// Anexo 1 · Comunicación y Lenguajes. [grado]: uno por habilidad, en el orden
// de HAB_CYL.
const FUND_CYL = {
  1: [
    'Comprensión de mensajes orales sencillos (instrucciones cortas).',
    'Expresión oral con claridad en situaciones cotidianas.',
    'Lectura de palabras y oraciones cortas.',
    'Comprensión de textos escritos muy cortos.',
    'Escritura de palabras y oraciones cortas con sentido.',
    'Uso de mayúsculas, minúsculas y punto.',
  ],
  2: [
    'Comprensión de relatos e instrucciones de varios pasos.',
    'Narración de hechos y experiencias de forma ordenada.',
    'Lectura de textos cortos con fluidez.',
    'Comprensión de textos cortos (dónde, quiénes, qué).',
    'Escritura de oraciones y párrafos breves con sentido.',
    'Uso de mayúsculas, minúsculas, comas y punto.',
  ],
  3: [
    'Comprensión de la idea central de lo que escucha.',
    'Descripción y narración con vocabulario adecuado.',
    'Lectura con fluidez, precisión y entonación adecuada.',
    'Comprensión de textos distinguiendo ideas principales y detalles.',
    'Escritura de textos breves y organizados.',
    'Uso de conectores y normas básicas de escritura.',
  ],
  4: [
    'Discriminación de ideas, emociones e información.',
    'Exposición de temas y expresión de opiniones con fundamento.',
    'Lectura fluida de distintos tipos de texto.',
    'Comprensión literal, inferencial y crítica de tres tipos de texto.',
    'Producción de tres tipos de textos con estructura básica.',
    'Aplicación de concordancia y reglas básicas de acentuación y puntuación.',
  ],
  5: [
    'Comprensión, diferenciando hechos de opiniones.',
    'Exposiciones y diálogos argumentados organizados.',
    'Lectura fluida de distintos tipos de texto según su propósito.',
    'Comprensión y relación de información con la realidad.',
    'Producción de diversos tipos de texto con estructura clara.',
    'Uso de estructuras gramaticales y reglas de acentuación y puntuación.',
  ],
  6: [
    'Interpretación y valoración de distintos mensajes orales.',
    'Argumentación de ideas en distintos contextos.',
    'Lectura con fluidez de cualquier texto de su nivel.',
    'Comprensión y análisis de distintos tipos de textos.',
    'Producción de textos organizados y fundamentados.',
    'Empleo correcto de la lengua escrita.',
  ],
}

// Anexo 1 · Inicial. [año]: uno por dimensión, en el orden de DIM_INI.
const FUND_INI = {
  1: [
    'Coordina sus movimientos para desplazarse, orientarse en el espacio, explorar y manipular objetos, fortaleciendo el equilibrio, la coordinación y la autonomía en sus acciones cotidianas.',
    'Expresa ideas, necesidades, emociones de forma oral como gestual y a su vez establece nociones básicas del pensamiento lógico matemático.',
    'Reconoce y expresa sus emociones básicas interactuando con personas cercanas y pares, participando en acciones de convivencia, cuidado y autocuidado con apoyo adulto.',
  ],
  2: [
    'Controla e inhibe movimientos gruesos y finos, organizándolos en el espacio y el tiempo en diferentes situaciones motrices y actividades de la vida cotidiana.',
    'Construye el lenguaje de manera creativa comunicando ideas de forma oral y estableciendo relaciones espacio temporales para el pensamiento lógico matemático.',
    'Identifica, nombra y expresa emociones interactuando respetuosamente con sus pares y personas adultas con autonomía en acciones de cuidado, autocuidado y convivencia.',
  ],
}

export const ORIENTACION = {
  N: 'Apoyo intensivo y personalizado: material concreto, el maestro acompaña paso a paso y se practica con pocos ejercicios a la vez.',
  P: 'Consolidación: representar con dibujos o esquemas, práctica guiada y corrección inmediata de los errores.',
  L: 'Profundización y ampliación: problemas nuevos, explicar cómo lo resolvió y apoyar a un compañero.',
}

function armarMat() {
  const porGrado = {}
  for (const g of Object.keys(IND_MAT)) {
    porGrado[g] = DOM_MAT.map(([dk, dn], di) => ({
      id: dk,
      nombre: dn,
      actividades: ACT_MAT[g][di],
      fundamentales: FUND_MAT[g][di],
      indicadores: IND_MAT[g][di].map((texto, i) => ({ id: `mat-${g}-${dk}${i}`, texto })),
    }))
  }
  return porGrado
}
function armarCyl() {
  const porGrado = {}
  for (const g of Object.keys(IND_CYL)) {
    porGrado[g] = HAB_CYL.map(([hk, hn], hi) => ({
      id: hk,
      nombre: hn,
      actividades: ACT_CYL[g][hi],
      fundamentales: [FUND_CYL[g][hi]],
      indicadores: [{ id: `cyl-${g}-${hk}`, texto: IND_CYL[g][hi] }],
    }))
  }
  return porGrado
}
function armarIni() {
  const porGrado = {}
  for (const g of Object.keys(IND_INI)) {
    porGrado[g] = DIM_INI.map(([dk, dn], di) => ({
      id: dk,
      nombre: dn,
      actividades: ACT_INI[g][di],
      fundamentales: [FUND_INI[g][di]],
      indicadores: IND_INI[g][di].map((texto, i) => ({ id: `ini-${g}-${dk}${i}`, texto })),
    }))
  }
  return porGrado
}

/**
 * Las áreas que trae la estrategia. `niveles`: los grupos en que se divide el
 * curso (Inicial, dos).
 */
export const AREAS_REFUERZO = {
  mat: { clave: 'mat', nombre: MAT, nivel: 'Primaria', niveles: ['N', 'P', 'L'], grados: armarMat() },
  cyl: { clave: 'cyl', nombre: CYL, nivel: 'Primaria', niveles: ['N', 'P', 'L'], grados: armarCyl() },
  ini: {
    clave: 'ini',
    nombre: 'Desarrollo infantil',
    nivel: 'Inicial',
    niveles: ['P', 'L'],
    grados: armarIni(),
  },
}
