import { MOLDES } from './moldes.js'

/**
 * Comunicación y Lenguajes · Primaria (27-12-2026): la segunda familia de aula,
 * después de Matemática. El dueño pidió «iguala todo»: que las demás áreas
 * tengan lo que ya tenía Educación Física, y lo que sólo tenía Ed. Física eran
 * estas guías de clase con su página del cuadernillo y su evaluación.
 *
 * DE DÓNDE SALEN. Los contenidos de Planes y Programas de Primaria 2023 (RM
 * 1040/2022) son tipos de texto («La fábula: comprensión lectora y producción
 * escrita») y la Ampliación 2026 del catálogo les suma un punto de gramática u
 * ortografía («La fábula y la moraleja», «La cuña radial y el uso de B y V»).
 * Una guía por tipo de texto, y el punto de gramática va dentro de esa guía:
 * así el PDC con el título oficial y el de la Ampliación eligen la misma clase.
 * Cuando el programa pide el mismo texto «escrito» y «oral» (la entrevista, la
 * cuña radial y el reportaje de 5.°), son dos guías.
 *
 * LA CLASE. Leer un texto modelo, descubrir su estructura, practicar y producir
 * uno propio (molde «lenguaje»). El Hacer 1 es la comprensión o la expresión
 * oral; el Hacer 2, la producción; el Saber, la página del cuadernillo. Los
 * textos modelo son cortos, bolivianos y sin nombres de estudiantes reales.
 *
 * Igual que en Matemática, un tema entra si casa con alguna guía de SU grado.
 * «Lengua Originaria (LO)» y «Lengua Extranjera (LE)» no tienen guía: cada
 * unidad educativa enseña otra lengua.
 */

const PLAN_B =
  'Lo que falte del texto propio se termina de tarea o al inicio de la clase siguiente. La lectura y el análisis no se recortan.'

const NO_ES_DEL_AREA = /lengua originaria|lengua extranjera/i
const C4 = [
  {
    id: 'cl4-cuento-fantastico',
    tema: /cuento fant[aá]stico/i,
    titulo: 'El cuento fantástico',
    reto: '¿Qué pasaría si un día el cóndor del Illimani pudiera hablar?',
    calentamiento:
      '«Palabras mágicas»: el maestro dice un objeto y el curso inventa un poder para él.',
    explicacion:
      'El cuento fantástico tiene hechos que no pasan en la vida real (animales que hablan, objetos mágicos). Su estructura: inicio (quién, dónde, cuándo), nudo (el problema) y desenlace (cómo se resuelve). Hiperónimo: la palabra general que agrupa a otras («animal» para cóndor, llama y vicuña).',
    ejercicios: [
      'Leer un cuento fantástico corto y marcar inicio, nudo y desenlace (8 min).',
      'Encontrar los hechos que no son reales (5 min).',
      'Hiperónimos: agrupar palabras bajo una más general (7 min).',
    ],
    juego: '«El cuento en cadena»: cada estudiante agrega una oración mágica al cuento del curso.',
    evaluacion: {
      hacer1: { que: 'Identifica inicio, nudo y desenlace', medicion: 'niveles' },
      hacer2: { que: 'Escribe un cuento fantástico corto', medicion: 'niveles' },
      ser: { que: 'Escucha y respeta las ideas de los demás', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi cuento fantástico',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Planifica tu cuento.'],
          columnas: ['Parte', 'Lo que pasa'],
          filas: [
            ['Inicio: quién, dónde, cuándo', ''],
            ['Nudo: el problema mágico', ''],
            ['Desenlace: cómo se resuelve', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe la palabra general (hiperónimo).'],
          rotulos: ['Cóndor, llama, vicuña:', 'Papa, oca, chuño:', 'Rojo, verde, amarillo:'],
        },
      ],
      bitacora: 'El poder mágico de mi personaje: ________',
    },
    clave: [
      'El plan con un hecho mágico en el nudo y un final que lo resuelve.',
      'Animales · tubérculos · colores',
    ],
  },
  {
    id: 'cl4-noticia',
    tema: /noticia/i,
    titulo: 'La noticia',
    reto: '¿Qué pasó esta semana en tu barrio que todos deberían saber?',
    calentamiento: 'Leer en voz alta un titular de periódico y adivinar de qué trata.',
    explicacion:
      'La noticia informa un hecho real y reciente. Partes: titular, entrada (lo más importante) y cuerpo (los detalles). Responde seis preguntas: qué, quién, cuándo, dónde, cómo y por qué. Se escribe en tercera persona, sin opinar.',
    ejercicios: [
      'Leer una noticia y subrayar las seis preguntas (8 min).',
      'Separar titular, entrada y cuerpo (5 min).',
      'Escribir el titular de un hecho del curso (7 min).',
    ],
    juego: '«El noticiero»: cada grupo presenta una noticia del curso como en la televisión.',
    evaluacion: {
      hacer1: {
        que: 'Responde qué, quién, cuándo, dónde, cómo y por qué',
        medicion: 'conteo',
        meta: 6,
      },
      hacer2: { que: 'Escribe una noticia con sus partes', medicion: 'niveles' },
      ser: { que: 'Informa con la verdad, sin burlas', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Noticias de mi barrio',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: [
            'Piensa un hecho real de tu barrio o escuela.',
            'Responde las preguntas.',
          ],
          columnas: ['Pregunta', 'Respuesta'],
          filas: [
            ['¿Qué pasó?', ''],
            ['¿Quién?', ''],
            ['¿Cuándo?', ''],
            ['¿Dónde?', ''],
            ['¿Cómo y por qué?', ''],
          ],
        },
        { tipo: 'lineas', instrucciones: ['Escribe el titular.'], rotulos: ['Titular:'] },
      ],
      bitacora: 'Una noticia que escuché en mi casa: ________',
    },
    clave: [
      'Respuestas de un hecho real, en tercera persona.',
      'Un titular corto que dice lo más importante.',
    ],
  },
  {
    id: 'cl4-leyenda',
    tema: /leyenda/i,
    titulo: 'La leyenda',
    reto: '¿Conoces alguna historia de tu pueblo que contaban los abuelos?',
    calentamiento: 'Escuchar el comienzo de la leyenda del Ekeko y adivinar cómo sigue.',
    explicacion:
      'La leyenda es un relato tradicional que mezcla hechos reales con fantásticos y explica el origen de un lugar, una costumbre o un ser. Se transmite de generación en generación. En Bolivia: el Ekeko, el lago Titicaca, la kantuta.',
    ejercicios: [
      'Leer una leyenda boliviana y decir qué explica (8 min).',
      'Separar lo real de lo fantástico (6 min).',
      'Contar en grupos una leyenda de la familia (6 min).',
    ],
    juego: '«Rueda de leyendas»: en ronda, cada grupo cuenta su leyenda con voz de abuelo.',
    evaluacion: {
      hacer1: { que: 'Explica qué origen cuenta la leyenda', medicion: 'niveles' },
      hacer2: { que: 'Escribe una leyenda de su comunidad', medicion: 'niveles' },
      ser: { que: 'Valora los relatos de su comunidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Leyendas de mi tierra',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Pregunta en tu casa por una leyenda.', 'Completa.'],
          columnas: ['Pregunta', 'Respuesta'],
          filas: [
            ['¿Cómo se llama?', ''],
            ['¿Qué origen explica?', ''],
            ['¿Qué parte es real?', ''],
            ['¿Qué parte es fantástica?', ''],
          ],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja la escena más importante.'],
          cuadros: ['Mi leyenda'],
        },
      ],
      bitacora: 'Me contó la leyenda: ________',
    },
    clave: [
      'La tabla con una leyenda de la familia o la comunidad.',
      'El dibujo de la escena principal.',
    ],
  },
  {
    id: 'cl4-correo',
    tema: /correo electr[oó]nico/i,
    titulo: 'El correo electrónico',
    reto: '¿Cómo le escribirías a un primo que vive lejos para contarle cómo estás?',
    calentamiento: 'Comparar en voz alta: ¿en qué se parecen una carta y un mensaje de celular?',
    explicacion:
      'El correo electrónico es una carta por internet. Partes: dirección del destinatario (con @), asunto, saludo, mensaje, despedida y nombre. Normas: asunto claro, trato respetuoso, revisar antes de enviar y nunca compartir contraseñas.',
    ejercicios: [
      'Leer un correo modelo y señalar sus partes (6 min).',
      'Escribir el asunto de tres correos distintos (6 min).',
      'Redactar un correo a un familiar en una hoja con el formato (8 min).',
    ],
    juego:
      '«El cartero digital»: cada estudiante escribe un correo en papel y el cartero lo entrega a otro.',
    evaluacion: {
      hacer1: { que: 'Reconoce las partes del correo', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Escribe un correo con trato respetuoso', medicion: 'niveles' },
      ser: { que: 'Cuida sus datos personales', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi correo',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe un correo a un familiar que vive lejos.'],
          rotulos: ['Para:', 'Asunto:', 'Saludo:', 'Mensaje:', 'Despedida:'],
        },
        {
          tipo: 'vf',
          instrucciones: ['Marca V si es verdad y F si es falso.'],
          frases: [
            'Puedo enviar mi contraseña por correo.',
            'El asunto dice de qué trata el correo.',
          ],
        },
      ],
      bitacora: 'A quién le escribiría un correo: ________',
    },
    clave: ['El correo con todas sus partes y trato respetuoso.', 'a) F, nunca   b) V'],
  },
  {
    id: 'cl4-receta',
    tema: /receta/i,
    titulo: 'La receta y los grados del adjetivo',
    reto: '¿Cómo se prepara el api morado de tu casa?',
    calentamiento: 'Nombrar ingredientes de una comida típica: salteña, sopa de maní, api.',
    explicacion:
      'La receta es un texto instructivo: título, ingredientes con cantidades y preparación en pasos numerados, con verbos en orden («lava», «hierve», «sirve»). Los grados del adjetivo: positivo (dulce), comparativo (más dulce que) y superlativo (dulcísimo, el más dulce).',
    ejercicios: [
      'Leer una receta y ordenar sus pasos desordenados (7 min).',
      'Subrayar los verbos que dan órdenes (5 min).',
      'Grados del adjetivo con los sabores de la receta (8 min).',
    ],
    juego: '«El chef dice»: el chef dicta pasos de una receta inventada y el curso los actúa.',
    evaluacion: {
      hacer1: { que: 'Ordena los pasos de una receta', medicion: 'niveles' },
      hacer2: { que: 'Escribe una receta con sus partes', medicion: 'niveles' },
      ser: { que: 'Valora las comidas de su familia', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La receta de mi casa',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe la receta de una comida de tu casa.'],
          rotulos: ['Título:', 'Ingredientes:', 'Paso 1:', 'Paso 2:', 'Paso 3:'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe el comparativo y el superlativo.'],
          rotulos: ['Rico:', 'Caliente:'],
        },
      ],
      bitacora: 'La comida que más me gusta preparar: ________',
    },
    clave: [
      'La receta con título, ingredientes y pasos con verbos que ordenan.',
      'Más rico que, riquísimo · más caliente que, calentísimo',
    ],
  },
  {
    id: 'cl4-fabula',
    tema: /f[aá]bula/i,
    titulo: 'La fábula y su moraleja',
    reto: '¿Qué aprendió el zorro cuando quiso engañar al cóndor?',
    calentamiento: 'Nombrar animales y decir qué defecto o virtud les damos en los cuentos.',
    explicacion:
      'La fábula es un relato corto en el que los animales hablan y actúan como personas. Termina con una moraleja: la enseñanza. Tiene inicio, problema y final. En los Andes hay muchas fábulas del zorro (el atoq).',
    ejercicios: [
      'Leer una fábula del zorro y descubrir su moraleja (8 min).',
      'Unir fábulas con su moraleja (6 min).',
      'Escribir una moraleja para un caso del curso (6 min).',
    ],
    juego: '«Teatro de fábulas»: grupos actúan una fábula y el curso adivina la moraleja.',
    evaluacion: {
      hacer1: { que: 'Descubre la moraleja de una fábula', medicion: 'niveles' },
      hacer2: { que: 'Escribe una fábula con moraleja', medicion: 'niveles' },
      ser: { que: 'Participa con respeto en el teatro', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi fábula',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Planifica tu fábula.'],
          columnas: ['Parte', 'Mi idea'],
          filas: [
            ['Animales y cómo son', ''],
            ['El problema', ''],
            ['El final', ''],
            ['La moraleja', ''],
          ],
        },
        { tipo: 'cuadros', instrucciones: ['Dibuja a tus animales.'], cuadros: ['Mis personajes'] },
      ],
      bitacora: 'Una moraleja que me sirve: ________',
    },
    clave: [
      'El plan con animales que actúan como personas y una moraleja que se desprende del final.',
    ],
  },
  {
    id: 'cl4-exposicion',
    tema: /^la exposici[oó]n/i,
    titulo: 'La exposición oral',
    reto: '¿Puedes explicar en dos minutos cómo se cultiva la papa?',
    calentamiento: 'Trabalenguas para soltar la lengua y la voz.',
    explicacion:
      'Exponer es explicar un tema a un público. Partes: introducción (saludo y tema), desarrollo (las ideas en orden) y conclusión (resumen y gracias). Se habla con voz clara, mirando al público y sin leer todo.',
    ejercicios: [
      'Elegir un tema y escribir tres ideas en una ficha (7 min).',
      'Ensayar en parejas con la ficha (6 min).',
      'Exposiciones de dos minutos (7 min).',
    ],
    juego: '«El micrófono»: un objeto pasa de mano en mano; quien lo tiene dice una idea del tema.',
    evaluacion: {
      hacer1: { que: 'Expone con voz clara mirando al público', medicion: 'niveles' },
      hacer2: { que: 'Ordena su exposición en tres partes', medicion: 'cotejo' },
      ser: { que: 'Escucha en silencio a quien expone', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi ficha para exponer',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Prepara tu exposición.'],
          rotulos: ['Tema:', 'Introducción:', 'Idea 1:', 'Idea 2:', 'Idea 3:', 'Conclusión:'],
        },
      ],
      bitacora: 'Lo que más me costó al exponer: ________',
    },
    clave: ['La ficha con introducción, tres ideas en orden y conclusión.'],
  },
  {
    id: 'cl4-reglas-juego',
    tema: /reglas de juego/i,
    titulo: 'Las reglas de juego',
    reto: '¿Cómo le explicarías a un niño de otro país cómo se juega a la rayuela?',
    calentamiento: 'Nombrar juegos tradicionales: rayuela, trompo, canicas, la soga.',
    explicacion:
      'Las reglas de juego son un texto instructivo: nombre del juego, número de jugadores, materiales, cómo se juega (pasos), quién gana. Se escriben con verbos claros y oraciones cortas, en orden.',
    ejercicios: [
      'Leer las reglas de un juego y jugarlo siguiendo el texto (8 min).',
      'Encontrar qué falta en unas reglas incompletas (5 min).',
      'Escribir en grupos las reglas de un juego tradicional (7 min).',
    ],
    juego:
      '«Juego sin explicar»: un grupo juega siguiendo sólo las reglas escritas por otro grupo.',
    evaluacion: {
      hacer1: { que: 'Sigue las reglas escritas de un juego', medicion: 'cotejo' },
      hacer2: { que: 'Escribe reglas claras y completas', medicion: 'niveles' },
      ser: { que: 'Juega limpio y respeta las reglas', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Las reglas de mi juego',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe las reglas de un juego tradicional.'],
          rotulos: [
            'Nombre del juego:',
            'Jugadores:',
            'Materiales:',
            'Cómo se juega:',
            '¿Quién gana?',
          ],
        },
      ],
      bitacora: 'El juego que juego con mi familia: ________',
    },
    clave: ['Las reglas con todas sus partes, en orden y con verbos claros.'],
  },
  {
    id: 'cl4-portada-revista',
    tema: /portada de revista/i,
    titulo: 'La portada de revista y el lenguaje figurado',
    reto: '¿Qué te hace querer abrir una revista?',
    calentamiento: 'Mirar portadas de revistas o periódicos y decir qué llama la atención.',
    explicacion:
      'La portada tiene nombre de la revista, imagen principal, titular grande, otros titulares, fecha y número. Usa lenguaje figurado para llamar la atención: «Bolivia, un tesoro de colores» no habla de un tesoro real. El sentido literal dice lo que las palabras dicen; el figurado, otra idea.',
    ejercicios: [
      'Señalar las partes de una portada (6 min).',
      'Separar frases literales y figuradas (6 min).',
      'Diseñar en grupos la portada de la revista del curso (8 min).',
    ],
    juego: '«¿Literal o figurado?»: el maestro dice frases y el curso levanta una o dos manos.',
    evaluacion: {
      hacer1: { que: 'Reconoce las partes de una portada', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Diseña una portada con lenguaje figurado', medicion: 'niveles' },
      ser: { que: 'Trabaja en equipo y comparte materiales', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La revista del curso',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Diseña la portada de la revista del curso.'],
          cuadros: ['Mi portada'],
        },
        {
          tipo: 'vf',
          instrucciones: ['¿Es lenguaje figurado? Marca V o F.'],
          frases: [
            '«Mi abuela tiene manos de oro».',
            '«El lago Titicaca está en La Paz».',
            '«La ciudad duerme en la noche».',
          ],
        },
      ],
      bitacora: 'El titular que inventé: ________',
    },
    clave: [
      'La portada con nombre, imagen, titulares, fecha y número.',
      'a) V   b) F, es literal   c) V',
    ],
  },
  {
    id: 'cl4-exposicion-grafica',
    tema: /apoyo gr[aá]fico/i,
    titulo: 'La exposición con apoyo gráfico',
    reto: '¿Se entiende mejor un tema con un papelógrafo o sólo hablando?',
    calentamiento: 'Mirar un papelógrafo y decir qué se entiende sin que nadie hable.',
    explicacion:
      'En la exposición con apoyo gráfico, el papelógrafo o lámina ayuda al público: título grande, pocas palabras clave, dibujos o esquemas y letra que se lea de lejos. El expositor explica, no lee la lámina.',
    ejercicios: [
      'Comparar una lámina con mucho texto y otra con palabras clave (5 min).',
      'Preparar en grupos un papelógrafo sobre un tema del área (10 min).',
      'Ensayar la exposición señalando la lámina (5 min).',
    ],
    juego: '«Adivina el tema»: cada grupo muestra su lámina sin hablar y el curso adivina el tema.',
    evaluacion: {
      hacer1: { que: 'Expone apoyándose en la lámina', medicion: 'niveles' },
      hacer2: { que: 'Prepara una lámina clara y legible', medicion: 'niveles' },
      ser: { que: 'Colabora con su grupo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi lámina',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Haz el borrador de tu lámina.', 'Pocas palabras y un dibujo.'],
          cuadros: ['Borrador'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tus palabras clave.'],
          rotulos: ['1:', '2:', '3:'],
        },
      ],
      bitacora: 'Lo que mejor salió de nuestra lámina: ________',
    },
    clave: ['El borrador con título, palabras clave y un dibujo o esquema.'],
  },
  {
    id: 'cl4-comunicacion',
    tema: /^la comunicaci[oó]n/i,
    titulo: 'La comunicación y su intención',
    reto: '¿Para qué sirve un letrero de «No pisar el césped»?',
    calentamiento: 'Mensajes sin palabras: el curso adivina gestos del maestro.',
    explicacion:
      'En la comunicación hay emisor (quien envía), receptor (quien recibe), mensaje, canal y código (la lengua, los gestos). Todo mensaje tiene una intención: informar, pedir u ordenar, expresar sentimientos o convencer.',
    ejercicios: [
      'Señalar emisor, receptor y mensaje en situaciones (7 min).',
      'Clasificar mensajes por su intención (7 min).',
      'Escribir un mensaje para cada intención (6 min).',
    ],
    juego: '«Teléfono descompuesto»: se ve cómo cambia el mensaje y se habla del canal.',
    evaluacion: {
      hacer1: { que: 'Identifica los elementos de la comunicación', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Reconoce la intención de un mensaje', medicion: 'niveles' },
      ser: { que: 'Se comunica con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: '¿Para qué es este mensaje?',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe la intención: informar, pedir, expresar o convencer.'],
          columnas: ['Mensaje', 'Intención'],
          filas: [
            ['«Mañana no hay clases».', ''],
            ['«Cierra la puerta, por favor».', ''],
            ['«¡Qué feliz estoy!».', ''],
            ['«Compra el jugo más rico del barrio».', ''],
          ],
        },
      ],
      bitacora: 'Un mensaje que recibí hoy: ________',
    },
    clave: ['Informar · pedir · expresar · convencer'],
  },
]
const C5 = [
  {
    id: 'cl5-folleto',
    tema: /folleto/i,
    titulo: 'El folleto, el diptongo y el hiato',
    reto: '¿Cómo invitarías a un turista a visitar tu municipio en una sola hoja?',
    calentamiento: 'Mirar un folleto de salud o turismo y decir qué ofrece.',
    explicacion:
      'El folleto informa o promociona algo en pocas hojas dobladas: título llamativo, imágenes, información corta en apartados y datos de contacto. Diptongo: dos vocales juntas en una sílaba (cie-lo, puer-ta). Hiato: dos vocales en sílabas distintas (dí-a, ma-íz, po-e-ta).',
    ejercicios: [
      'Analizar las partes de un folleto (6 min).',
      'Separar en sílabas y clasificar diptongos e hiatos (7 min).',
      'Diseñar en grupos un folleto turístico del municipio (7 min).',
    ],
    juego: '«Aplausos de sílabas»: el curso aplaude las sílabas y dice si hay diptongo o hiato.',
    evaluacion: {
      hacer1: { que: 'Clasifica diptongos e hiatos', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Diseña un folleto con sus partes', medicion: 'niveles' },
      ser: { que: 'Valora los lugares de su municipio', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi folleto',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Separa en sílabas y escribe D (diptongo) o H (hiato).'],
          columnas: ['Palabra', 'Sílabas', 'D o H'],
          filas: [
            ['cielo', '', ''],
            ['día', '', ''],
            ['maíz', '', ''],
            ['puerta', '', ''],
          ],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Diseña la tapa de tu folleto.'],
          cuadros: ['Tapa del folleto'],
        },
      ],
      bitacora: 'El lugar de mi municipio que recomiendo: ________',
    },
    clave: ['cie-lo D · dí-a H · ma-íz H · puer-ta D', 'La tapa con título llamativo e imagen.'],
  },
  {
    id: 'cl5-poesia',
    tema: /poes[ií]a/i,
    titulo: 'La poesía: verso, estrofa y rima',
    reto: '¿Qué palabras riman con «montaña»?',
    calentamiento: 'Juego de rimas: el maestro dice una palabra y el curso busca otra que rime.',
    explicacion:
      'El poema se escribe en versos (cada línea) agrupados en estrofas. La rima es la repetición de sonidos al final de los versos: consonante (vocales y consonantes iguales: canción, corazón) o asonante (sólo vocales: luna, cuna... casa, alma).',
    ejercicios: [
      'Leer un poema boliviano y contar versos y estrofas (7 min).',
      'Marcar las rimas y decir de qué tipo son (6 min).',
      'Escribir una estrofa de cuatro versos con rima (7 min).',
    ],
    juego: '«Rima o paga»: en ronda, quien no encuentra una rima paga con una prenda divertida.',
    evaluacion: {
      hacer1: { que: 'Identifica versos, estrofas y rima', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Escribe una estrofa con rima', medicion: 'niveles' },
      ser: { que: 'Respeta la creación de los demás', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi estrofa',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe una estrofa de 4 versos.', 'Haz que rimen el 2 y el 4.'],
          rotulos: ['Verso 1:', 'Verso 2:', 'Verso 3:', 'Verso 4:'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe palabras que rimen.'],
          rotulos: ['Montaña:', 'Corazón:'],
        },
      ],
      bitacora: 'Mi poema habla de: ________',
    },
    clave: [
      'Cuatro versos con rima entre el 2 y el 4.',
      'Montaña: caña, araña · Corazón: canción, emoción',
    ],
  },
  {
    id: 'cl5-declamacion',
    tema: /declamaci/i,
    titulo: 'La declamación',
    reto: '¿Cómo se dice un poema para que el público lo sienta?',
    calentamiento: 'Decir una misma frase con alegría, tristeza y enojo.',
    explicacion:
      'Declamar es decir un poema de memoria ante un público, con expresión. Se cuida la voz (volumen y tono), la pronunciación, las pausas en las comas y los puntos, la mirada y los gestos que acompañan el sentido.',
    ejercicios: [
      'Leer en voz alta un poema marcando pausas (6 min).',
      'Ensayar en parejas gestos y tono (7 min).',
      'Declamar una estrofa ante el curso (7 min).',
    ],
    juego: '«Emociones al poema»: el maestro dice una emoción y el curso dice el verso con ella.',
    evaluacion: {
      hacer1: { que: 'Declama con voz clara y pausas', medicion: 'niveles' },
      hacer2: { que: 'Acompaña con gestos y mirada', medicion: 'niveles' },
      ser: { que: 'Supera la vergüenza y se anima', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Preparo mi declamación',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: [
            'Copia la estrofa que vas a declamar.',
            'Marca con / donde harás una pausa.',
          ],
          rotulos: ['Mi estrofa:'],
        },
        {
          tipo: 'tabla',
          instrucciones: ['Evalúa tu ensayo: Sí o No.'],
          columnas: ['Lo que cuido', 'Sí o No'],
          filas: [
            ['Voz fuerte y clara', ''],
            ['Pausas en las comas', ''],
            ['Miro al público', ''],
          ],
        },
      ],
      bitacora: 'Lo que sentí al declamar: ________',
    },
    clave: [
      'La estrofa con las pausas marcadas en comas y puntos.',
      'La autoevaluación de su ensayo.',
    ],
  },
  {
    id: 'cl5-articulo',
    tema: /art[ií]culo informativo/i,
    titulo: 'El artículo informativo y la síntesis',
    reto: '¿Cómo contar en tres líneas lo que dice una página entera?',
    calentamiento: 'Decir en una frase de qué trata una película o un cuento conocido.',
    explicacion:
      'El artículo informativo explica un tema con datos reales: título, introducción, desarrollo en párrafos (cada uno con una idea principal) y conclusión. La síntesis reúne sólo las ideas principales con palabras propias.',
    ejercicios: [
      'Leer un artículo sobre el agua y subrayar la idea de cada párrafo (8 min).',
      'Escribir la síntesis en tres oraciones (7 min).',
      'Comparar síntesis en parejas (5 min).',
    ],
    juego: '«Telegrama»: cada grupo resume un párrafo en sólo diez palabras.',
    evaluacion: {
      hacer1: { que: 'Encuentra la idea principal de cada párrafo', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Escribe una síntesis con palabras propias', medicion: 'niveles' },
      ser: { que: 'Cuida el agua como dice el texto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi síntesis',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe la idea principal de cada párrafo.'],
          rotulos: ['Párrafo 1:', 'Párrafo 2:', 'Párrafo 3:'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe la síntesis en tres oraciones.'],
          rotulos: ['Síntesis:'],
        },
      ],
      bitacora: 'Un dato nuevo que aprendí: ________',
    },
    clave: [
      'Una idea principal por párrafo y una síntesis de tres oraciones con palabras propias.',
    ],
  },
  {
    id: 'cl5-debate',
    tema: /debate/i,
    titulo: 'El debate',
    reto: '¿Debería haber recreo más largo? ¿Por qué sí o por qué no?',
    calentamiento: 'Levantar la mano a favor o en contra de frases del maestro.',
    explicacion:
      'En el debate dos grupos defienden posturas distintas sobre un tema con argumentos (razones con ejemplos o datos). Un moderador da la palabra y cuida el tiempo. Se respeta el turno y se discuten las ideas, no las personas.',
    ejercicios: [
      'Elegir el tema y formar dos grupos (4 min).',
      'Preparar tres argumentos por grupo (8 min).',
      'Debate con moderador (8 min).',
    ],
    juego: '«Cambio de bando»: a mitad del debate cada grupo defiende la postura contraria.',
    evaluacion: {
      hacer1: { que: 'Defiende su postura con argumentos', medicion: 'niveles' },
      hacer2: { que: 'Responde a los argumentos del otro grupo', medicion: 'niveles' },
      ser: { que: 'Respeta el turno y las ideas ajenas', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mis argumentos',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe el tema y tu postura.', 'Luego tres argumentos.'],
          rotulos: ['Tema:', 'Mi postura:', 'Argumento 1:', 'Argumento 2:', 'Argumento 3:'],
        },
      ],
      bitacora: 'Un argumento del otro grupo que me hizo pensar: ________',
    },
    clave: ['Una postura clara y tres razones con ejemplos o datos.'],
  },
  {
    id: 'cl5-entrevista',
    tema: /entrevista.*(compr|escrit)/i,
    titulo: 'La entrevista escrita',
    reto: '¿Qué le preguntarías a la persona más antigua de tu barrio?',
    calentamiento: 'Preguntas abiertas y cerradas: ¿cuál se responde con sí o no?',
    explicacion:
      'La entrevista es un diálogo para obtener información. Por escrito tiene presentación del entrevistado, preguntas (P) y respuestas (R) y un cierre. Las preguntas abiertas (¿cómo?, ¿por qué?) dan más información que las cerradas.',
    ejercicios: [
      'Leer una entrevista y marcar P y R (6 min).',
      'Cambiar preguntas cerradas por abiertas (6 min).',
      'Escribir el cuestionario de una entrevista a un familiar (8 min).',
    ],
    juego:
      '«Conferencia de prensa»: el maestro es un personaje y el curso le hace preguntas abiertas.',
    evaluacion: {
      hacer1: { que: 'Formula preguntas abiertas', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Redacta una entrevista con P y R', medicion: 'niveles' },
      ser: { que: 'Pregunta con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi cuestionario',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe cinco preguntas abiertas para un familiar.'],
          rotulos: ['P1:', 'P2:', 'P3:', 'P4:', 'P5:'],
        },
      ],
      bitacora: 'A quién voy a entrevistar: ________',
    },
    clave: ['Cinco preguntas que empiezan con qué, cómo, por qué, cuándo o dónde.'],
  },
  {
    id: 'cl5-entrevista-oral',
    tema: /entrevista.*oral/i,
    titulo: 'La entrevista oral',
    reto: '¿Cómo se hace sentir cómodo a quien entrevistamos?',
    calentamiento: 'Saludos formales e informales: ¿cuál uso con una autoridad?',
    explicacion:
      'En la entrevista oral el entrevistador se presenta, explica para qué es la entrevista, pregunta en orden, escucha sin interrumpir, repregunta si algo no queda claro y agradece al final.',
    ejercicios: [
      'Ensayar en parejas una entrevista con el cuestionario (8 min).',
      'Observar a otra pareja y anotar qué hizo bien (6 min).',
      'Entrevistas frente al curso (6 min).',
    ],
    juego:
      '«Periodistas del recreo»: entrevistas de un minuto a compañeros sobre su juego favorito.',
    evaluacion: {
      hacer1: { que: 'Entrevista con orden y voz clara', medicion: 'niveles' },
      hacer2: { que: 'Escucha y repregunta', medicion: 'niveles' },
      ser: { que: 'Agradece y trata con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Lo que me contaron',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Anota las respuestas más importantes de tu entrevista.'],
          rotulos: ['Entrevistado:', 'Respuesta 1:', 'Respuesta 2:', 'Lo que más me sorprendió:'],
        },
      ],
      bitacora: 'Mi pregunta que dio la mejor respuesta: ________',
    },
    clave: ['Respuestas anotadas de una entrevista real, con lo más importante.'],
  },
  {
    id: 'cl5-cuna-radial',
    tema: /cu[nñ]a radial.*(compr|escrit|b y v)/i,
    titulo: 'La cuña radial y el uso de B y V',
    reto: '¿Qué anuncio de radio recuerdas? ¿Por qué se te quedó?',
    calentamiento: 'Escuchar o leer en voz alta una cuña y decir qué vende o pide.',
    explicacion:
      'La cuña radial es un mensaje corto (20 a 30 segundos) para la radio: frase llamativa, mensaje claro, datos (dónde, cuándo) y cierre. Se escribe el guion con voces, música y efectos. B: antes de consonante (blanco, brazo), en -aba (cantaba). V: después de n (invitar, enviar), en -ivo, -iva (activo).',
    ejercicios: [
      'Leer un guion de cuña y marcar voces y efectos (6 min).',
      'Completar palabras con B o V (6 min).',
      'Escribir en grupos el guion de una cuña para cuidar el agua (8 min).',
    ],
    juego: '«Radio del curso»: cada grupo «transmite» su cuña y el curso cronometra.',
    evaluacion: {
      hacer1: { que: 'Usa bien B y V', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Escribe el guion de una cuña', medicion: 'niveles' },
      ser: { que: 'Trabaja en equipo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi cuña',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa con B o V.'],
          rotulos: ['in___itar', 'canta___a', 'acti___o', '___lanco', 'en___iar', '___razo'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tu guion.'],
          rotulos: ['Música:', 'Voz 1:', 'Voz 2:', 'Cierre:'],
        },
      ],
      bitacora: 'El mensaje de nuestra cuña: ________',
    },
    clave: [
      'invitar · cantaba · activo · blanco · enviar · brazo',
      'El guion con música, voces y un mensaje claro.',
    ],
  },
  {
    id: 'cl5-cuna-oral',
    tema: /cu[nñ]a radial.*oral/i,
    titulo: 'La cuña radial: la voz',
    reto: '¿Cómo suena una voz que convence?',
    calentamiento: 'Decir «¡Ven a la feria!» susurrando, gritando y con entusiasmo.',
    explicacion:
      'En la radio sólo hay voz: se cuida el ritmo (ni muy rápido ni muy lento), el volumen, la entonación que transmite emoción, la pronunciación clara y el tiempo exacto de la cuña.',
    ejercicios: [
      'Leer la cuña en voz alta cuidando el ritmo (6 min).',
      'Grabarse con un celular o ensayar frente a la pareja (7 min).',
      'Presentar la cuña ajustada al tiempo (7 min).',
    ],
    juego: '«Locutores»: cada grupo presenta el pronóstico del clima como en la radio.',
    evaluacion: {
      hacer1: { que: 'Lee con ritmo y entonación', medicion: 'niveles' },
      hacer2: { que: 'Ajusta la cuña al tiempo', medicion: 'cotejo' },
      ser: { que: 'Escucha a los demás grupos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi voz en la radio',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Evalúa tu presentación: Sí o No.'],
          columnas: ['Lo que cuido', 'Sí o No'],
          filas: [
            ['Hablé claro', ''],
            ['Ni muy rápido ni muy lento', ''],
            ['Terminé a tiempo', ''],
          ],
        },
        { tipo: 'lineas', instrucciones: ['¿Qué mejorarías?'], rotulos: ['Mejoraría:'] },
      ],
      bitacora: 'Mi locutor favorito de la radio: ________',
    },
    clave: ['La autoevaluación con una mejora concreta.'],
  },
  {
    id: 'cl5-reportaje',
    tema: /reportaje.*(compr|escrit|conector)/i,
    titulo: 'El reportaje y los conectores',
    reto: '¿Cómo se vive la feria de tu zona? ¿Qué cuentan sus vendedores?',
    calentamiento: 'Unir dos oraciones con «y», «pero», «porque».',
    explicacion:
      'El reportaje investiga un tema en profundidad: titular, entrada, cuerpo con datos, testimonios de personas e imágenes, y cierre. Los conectores unen ideas: suma (además, también), contraste (pero, sin embargo), causa (porque, ya que), orden (primero, luego, finalmente).',
    ejercicios: [
      'Leer un reportaje y marcar datos y testimonios (7 min).',
      'Clasificar conectores y usarlos en oraciones (6 min).',
      'Planificar un reportaje del barrio en grupos (7 min).',
    ],
    juego: '«Conector perdido»: el maestro lee frases sin conector y el curso pone el que falta.',
    evaluacion: {
      hacer1: { que: 'Usa conectores en sus oraciones', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Planifica un reportaje con datos y testimonios', medicion: 'niveles' },
      ser: { que: 'Respeta a las personas que entrevista', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi reportaje',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Une las ideas con un conector.'],
          rotulos: [
            'Llovió mucho ___ la feria siguió.',
            'Llegamos tarde ___ no había micro.',
            '___ lavamos, luego pelamos.',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Planifica tu reportaje.'],
          rotulos: ['Tema:', 'A quién entrevistaré:', 'Datos que buscaré:'],
        },
      ],
      bitacora: 'El tema de mi barrio que investigaría: ________',
    },
    clave: [
      'pero / sin embargo · porque / ya que · primero',
      'Un plan con tema, testimonios y datos.',
    ],
  },
  {
    id: 'cl5-reportaje-oral',
    tema: /reportaje.*oral/i,
    titulo: 'El reportaje oral',
    reto: '¿Cómo presentan los reporteros de televisión desde la calle?',
    calentamiento: 'Imitar a un reportero que presenta un lugar del colegio.',
    explicacion:
      'En el reportaje oral el reportero presenta el tema, muestra el lugar, da la palabra a los entrevistados, comenta los datos y cierra con una conclusión. Habla al público mirando a la «cámara».',
    ejercicios: [
      'Repartir roles: reportero, entrevistados, camarógrafo (5 min).',
      'Ensayar el reportaje del recreo o la feria (8 min).',
      'Presentar ante el curso (7 min).',
    ],
    juego: '«En vivo»: cada grupo presenta un reportaje de dos minutos desde un rincón del aula.',
    evaluacion: {
      hacer1: { que: 'Presenta con voz clara y orden', medicion: 'niveles' },
      hacer2: { que: 'Integra testimonios y datos', medicion: 'niveles' },
      ser: { que: 'Cumple su rol en el grupo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Guion de mi reportaje',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe lo que dirá el reportero.'],
          rotulos: ['Presentación:', 'Pregunta al entrevistado:', 'Dato importante:', 'Cierre:'],
        },
      ],
      bitacora: 'Mi rol en el reportaje: ________',
    },
    clave: ['El guion con presentación, pregunta, dato y cierre.'],
  },
  {
    id: 'cl5-refranes',
    tema: /refranes/i,
    titulo: 'Refranes, símil y metáfora',
    reto: '¿Qué quiere decir «A quien madruga, Dios lo ayuda»?',
    calentamiento: 'El maestro dice el comienzo de un refrán y el curso lo completa.',
    explicacion:
      'Los refranes y proverbios son frases cortas y populares que dejan una enseñanza. Muchos usan comparaciones. El símil compara con «como» («blanco como la nieve»). La metáfora dice que algo ES otra cosa («tus ojos son luceros»).',
    ejercicios: [
      'Explicar con palabras propias cinco refranes (7 min).',
      'Separar símiles y metáforas (6 min).',
      'Preguntar en casa un refrán de la familia y crear un símil (7 min).',
    ],
    juego:
      '«Refranes partidos»: cada uno tiene media frase y busca a su compañero que la completa.',
    evaluacion: {
      hacer1: { que: 'Explica el sentido de un refrán', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Distingue símil y metáfora', medicion: 'niveles' },
      ser: { que: 'Valora la sabiduría de sus mayores', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Refranes de mi casa',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Explica qué quiere decir.'],
          rotulos: ['«Más vale tarde que nunca»:', '«En boca cerrada no entran moscas»:'],
        },
        {
          tipo: 'tabla',
          instrucciones: ['Escribe S (símil) o M (metáfora).'],
          columnas: ['Frase', 'S o M'],
          filas: [
            ['Corre como el viento.', ''],
            ['Su risa es música.', ''],
            ['Duerme como un lirón.', ''],
          ],
        },
      ],
      bitacora: 'El refrán favorito de mi familia: ________',
    },
    clave: ['Es mejor hacerlo tarde que no hacerlo · Callar a tiempo evita problemas', 'S · M · S'],
  },
  {
    id: 'cl5-dialogo',
    tema: /di[aá]logo/i,
    titulo: 'El diálogo',
    reto: '¿Cómo resolver hablando un problema con un compañero?',
    calentamiento: 'Saludo y respuesta en cadena, mirando a los ojos.',
    explicacion:
      'El diálogo es una conversación en la que dos o más personas se turnan para hablar y escuchar. Por escrito, cada intervención empieza con raya (—). Para dialogar bien: escuchar sin interrumpir, hablar con respeto y responder a lo que dijo el otro.',
    ejercicios: [
      'Leer un diálogo en parejas con entonación (6 min).',
      'Escribir un diálogo para resolver un conflicto del recreo (8 min).',
      'Representarlo ante el curso (6 min).',
    ],
    juego: '«La pelota de la palabra»: sólo habla quien tiene la pelota y la pasa al responder.',
    evaluacion: {
      hacer1: { que: 'Respeta los turnos al dialogar', medicion: 'cotejo' },
      hacer2: { que: 'Escribe un diálogo con raya', medicion: 'niveles' },
      ser: { que: 'Resuelve conflictos hablando', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Un diálogo para la paz',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: [
            'Dos compañeros quieren la misma pelota.',
            'Escribe su diálogo con raya (—).',
          ],
          rotulos: ['—', '—', '—', '—'],
        },
      ],
      bitacora: 'Un acuerdo al que llegué hablando: ________',
    },
    clave: ['Un diálogo con turnos, con raya, que termina en un acuerdo.'],
  },
  {
    id: 'cl5-comic',
    tema: /c[oó]mic/i,
    titulo: 'El cómic',
    reto: '¿Cómo se cuenta una historia sólo con dibujos y pocas palabras?',
    calentamiento: 'Mirar viñetas sin texto e inventar lo que dicen los personajes.',
    explicacion:
      'El cómic cuenta una historia en viñetas (cuadros) ordenadas. Usa globos: de diálogo (borde liso), de pensamiento (nube) y de grito (borde de picos); cartelas para el narrador y onomatopeyas para los sonidos (¡pum!, ¡splash!).',
    ejercicios: [
      'Identificar globos, cartelas y onomatopeyas en un cómic (6 min).',
      'Ordenar viñetas desordenadas (5 min).',
      'Crear un cómic de cuatro viñetas (9 min).',
    ],
    juego: '«Sonidos del cómic»: el maestro muestra una acción y el curso inventa la onomatopeya.',
    evaluacion: {
      hacer1: { que: 'Reconoce los elementos del cómic', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Crea un cómic de cuatro viñetas', medicion: 'niveles' },
      ser: { que: 'Comparte sus colores y materiales', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi cómic',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja tu historia en cuatro viñetas.', 'Usa globos y una onomatopeya.'],
          cuadros: ['1', '2', '3', '4'],
        },
      ],
      bitacora: 'Mi personaje se llama: ________',
    },
    clave: ['Cuatro viñetas en orden, con globos de diálogo y al menos una onomatopeya.'],
  },
  {
    id: 'cl5-narracion',
    tema: /narraci[oó]n/i,
    titulo: 'La narración oral',
    reto: '¿Quién de tu familia cuenta las mejores historias? ¿Cómo lo hace?',
    calentamiento: 'Contar en un minuto qué hiciste el fin de semana.',
    explicacion:
      'Narrar es contar hechos en orden: inicio, desarrollo y final. Al narrar en voz alta se usan conectores de tiempo (primero, después, de pronto, al final), cambios de voz para los personajes y pausas para crear suspenso.',
    ejercicios: [
      'Escuchar una narración y anotar los conectores de tiempo (6 min).',
      'Preparar la narración de una anécdota propia (7 min).',
      'Narrar ante un grupo pequeño (7 min).',
    ],
    juego:
      '«Cuentacuentos con objetos»: cada uno saca un objeto de una bolsa y lo mete a la historia.',
    evaluacion: {
      hacer1: { que: 'Narra en orden con conectores', medicion: 'niveles' },
      hacer2: { que: 'Usa la voz para crear suspenso', medicion: 'niveles' },
      ser: { que: 'Escucha con atención', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi anécdota',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Prepara tu anécdota.'],
          rotulos: ['Primero:', 'Después:', 'De pronto:', 'Al final:'],
        },
      ],
      bitacora: 'La historia que más me gusta escuchar en casa: ________',
    },
    clave: ['La anécdota en orden con conectores de tiempo.'],
  },
  {
    id: 'cl5-lengua-habla',
    tema: /lenguaje, la lengua y el habla/i,
    titulo: 'El lenguaje, la lengua y el habla',
    reto: '¿Por qué en Bolivia hay tantas formas de decir lo mismo?',
    calentamiento: 'Decir «niño» en las lenguas que conoce el curso (wawa, en quechua y aymara).',
    explicacion:
      'El lenguaje es la capacidad humana de comunicarse. La lengua es el idioma de un pueblo (castellano, aymara, quechua, guaraní…). El habla es cómo cada persona usa la lengua, con su tono y sus palabras. Bolivia reconoce 37 idiomas oficiales.',
    ejercicios: [
      'Clasificar ejemplos en lenguaje, lengua o habla (7 min).',
      'Listar palabras que se dicen distinto en cada región (7 min).',
      'Preguntar a la familia qué lenguas hablan o hablaban (6 min).',
    ],
    juego:
      '«¿Cómo se dice en tu casa?»: cada uno comparte una palabra de su región y el curso la aprende.',
    evaluacion: {
      hacer1: { que: 'Distingue lenguaje, lengua y habla', medicion: 'niveles' },
      hacer2: { que: 'Da ejemplos de la diversidad lingüística', medicion: 'conteo', meta: 3 },
      ser: { que: 'Respeta todas las formas de hablar', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Lenguas de Bolivia',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe lenguaje, lengua o habla.'],
          columnas: ['Ejemplo', 'Es'],
          filas: [
            ['El quechua', ''],
            ['Todas las personas pueden comunicarse', ''],
            ['Mi abuelo dice «ahorita» de su forma', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe lenguas que se hablan en tu familia.'],
          rotulos: ['Lenguas:'],
        },
      ],
      bitacora: 'Una palabra de otra lengua que aprendí: ________',
    },
    clave: ['Lengua · lenguaje · habla', 'Las lenguas de la familia del estudiante.'],
  },
]
const C6 = [
  {
    id: 'cl6-cancion',
    tema: /canci[oó]n/i,
    titulo: 'La canción: letra, estribillo y mensaje',
    reto: '¿Qué mensaje tiene tu canción boliviana favorita?',
    calentamiento: 'Cantar juntos el estribillo de una canción conocida.',
    explicacion:
      'La canción es un poema para cantar: estrofas que cuentan y un estribillo que se repite. Tiene un mensaje (amor a la tierra, alegría, denuncia). Para comprenderla: tema, sentimientos y palabras con sentido figurado.',
    ejercicios: [
      'Leer la letra de una canción boliviana y marcar estrofas y estribillo (7 min).',
      'Explicar su mensaje en una oración (5 min).',
      'Escribir una estrofa nueva con la misma melodía (8 min).',
    ],
    juego: '«Termina la canción»: el maestro canta el inicio y los grupos completan.',
    evaluacion: {
      hacer1: { que: 'Explica el mensaje de una canción', medicion: 'niveles' },
      hacer2: { que: 'Escribe una estrofa nueva', medicion: 'niveles' },
      ser: { que: 'Valora la música de su país', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi estrofa nueva',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe el nombre de una canción y su mensaje.'],
          rotulos: ['Canción:', 'Mensaje:'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe una estrofa nueva de cuatro versos.'],
          rotulos: ['1:', '2:', '3:', '4:'],
        },
      ],
      bitacora: 'La canción que canta mi familia: ________',
    },
    clave: ['El mensaje en una oración y una estrofa de cuatro versos sobre el mismo tema.'],
  },
  {
    id: 'cl6-cuento-miedo',
    tema: /cuento de miedo/i,
    titulo: 'El cuento de miedo y el uso de C, S y Z',
    reto: '¿Qué hace que un cuento dé miedo sin mostrar nada?',
    calentamiento: 'Leer con voz de misterio una frase: «La puerta se abrió sola…».',
    explicacion:
      'El cuento de miedo crea suspenso: ambiente oscuro, hechos extraños, sonidos y un final sorpresa. Ortografía: Z cambia a C ante e, i (luz, luces; lápiz, lápices); -ción viene de palabras con -to o -do (canción, atención); -sión de -so, -sor (confusión).',
    ejercicios: [
      'Leer un cuento de miedo y subrayar lo que crea suspenso (7 min).',
      'Plurales con Z y C; palabras con -ción y -sión (7 min).',
      'Escribir el inicio de un cuento de miedo (6 min).',
    ],
    juego:
      '«Linterna»: con luz baja, cada grupo cuenta una frase de miedo; el curso hace los sonidos.',
    evaluacion: {
      hacer1: { que: 'Usa bien C, S y Z', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Escribe un cuento con suspenso', medicion: 'niveles' },
      ser: { que: 'Cuida que el miedo sea un juego para todos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi cuento de miedo',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe el plural.'],
          rotulos: ['Luz:', 'Lápiz:', 'Voz:'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Completa con C o S.'],
          rotulos: ['can___ión', 'confu___ión', 'aten___ión'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe el inicio de tu cuento.'],
          rotulos: ['Inicio:'],
        },
      ],
      bitacora: 'El sonido más tenebroso de mi cuento: ________',
    },
    clave: [
      'Luces · lápices · voces',
      'canción · confusión · atención',
      'Un inicio con ambiente y suspenso.',
    ],
  },
  {
    id: 'cl6-mesa-redonda',
    tema: /mesa redonda/i,
    titulo: 'La mesa redonda',
    reto: '¿Qué podemos hacer para que el curso no bote basura en el patio?',
    calentamiento: 'Dar una opinión en una frase empezando con «Yo pienso que…».',
    explicacion:
      'En la mesa redonda varias personas exponen puntos de vista sobre un tema ante un público; un moderador presenta, da la palabra por tiempo igual y cierra con conclusiones. No es una pelea: se suman ideas.',
    ejercicios: [
      'Elegir tema y roles: moderador, participantes y público (5 min).',
      'Preparar la intervención de cada participante (7 min).',
      'Mesa redonda con preguntas del público (8 min).',
    ],
    juego:
      '«Reloj de arena»: cada participante habla sólo mientras cae la arena o corre el cronómetro.',
    evaluacion: {
      hacer1: { que: 'Expone su punto de vista con argumentos', medicion: 'niveles' },
      hacer2: { que: 'Cumple su rol en la mesa', medicion: 'cotejo' },
      ser: { que: 'Respeta el tiempo y las ideas de los demás', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi intervención',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Prepara lo que dirás.'],
          rotulos: ['Tema:', 'Mi rol:', 'Mi punto de vista:', 'Mi razón:', 'Una propuesta:'],
        },
      ],
      bitacora: 'La conclusión de la mesa: ________',
    },
    clave: ['Un punto de vista con una razón y una propuesta concreta.'],
  },
  {
    id: 'cl6-mito',
    tema: /\bmito\b/i,
    titulo: 'El mito',
    reto: '¿Cómo explicaban los pueblos antiguos el nacimiento del sol y la luna?',
    calentamiento: 'Escuchar el inicio del mito de Manco Kapac y Mama Ocllo.',
    explicacion:
      'El mito es un relato sagrado de los pueblos que explica el origen del mundo, de los seres humanos o de la naturaleza, con dioses y seres sobrenaturales. Se diferencia de la leyenda en que ésta tiene más de real y de lugar conocido.',
    ejercicios: [
      'Leer un mito andino o amazónico y decir qué origen explica (8 min).',
      'Comparar mito y leyenda en una tabla (6 min).',
      'Contar con palabras propias el mito en orden (6 min).',
    ],
    juego: '«Dioses y origen»: cada grupo inventa cómo nació una montaña de su región.',
    evaluacion: {
      hacer1: { que: 'Explica qué origen cuenta el mito', medicion: 'niveles' },
      hacer2: { que: 'Diferencia mito y leyenda', medicion: 'niveles' },
      ser: { que: 'Respeta las creencias de otros pueblos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mitos de mi tierra',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['', 'Mito', 'Leyenda'],
          filas: [
            ['Explica el origen de', '', ''],
            ['Sus personajes son', '', ''],
            ['Un ejemplo', '', ''],
          ],
        },
      ],
      bitacora: 'El mito que más me gustó: ________',
    },
    clave: [
      'Mito: el mundo o los seres, dioses, Manco Kapac · Leyenda: un lugar o costumbre, personas y seres, el Ekeko',
    ],
  },
  {
    id: 'cl6-sociodrama',
    tema: /sociodrama/i,
    titulo: 'El sociodrama',
    reto: '¿Cómo mostrar un problema del curso para que todos lo entiendan?',
    calentamiento: 'Estatuas: el curso se congela representando una emoción.',
    explicacion:
      'El sociodrama es una representación corta de un problema social real (discriminación, acoso, cuidado del agua) para analizarlo. Pasos: elegir el problema, repartir personajes, representarlo y conversar sobre cómo se resuelve.',
    ejercicios: [
      'Elegir un problema real y escribir su situación (5 min).',
      'Ensayar el sociodrama en grupos (8 min).',
      'Presentar y analizar con el curso (7 min).',
    ],
    juego: '«Final alternativo»: el curso pide cambiar el final y el grupo lo representa de nuevo.',
    evaluacion: {
      hacer1: { que: 'Representa su personaje con claridad', medicion: 'niveles' },
      hacer2: { que: 'Propone una solución al problema', medicion: 'niveles' },
      ser: { que: 'Trata los temas con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Nuestro sociodrama',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Planifica el sociodrama de tu grupo.'],
          rotulos: ['Problema:', 'Personajes:', 'Qué pasa:', 'Cómo se resuelve:'],
        },
      ],
      bitacora: 'Lo que aprendimos del problema: ________',
    },
    clave: ['Un problema real, personajes y una solución respetuosa.'],
  },
  {
    id: 'cl6-expositivo',
    tema: /expositivo/i,
    titulo: 'El texto expositivo-científico y el parafraseo',
    reto: '¿Cómo explicarías a un niño de 1.° de Primaria por qué llueve?',
    calentamiento: 'Decir con otras palabras una frase difícil del maestro.',
    explicacion:
      'El texto expositivo-científico explica un fenómeno con datos y vocabulario preciso: introducción, desarrollo (causas, procesos, ejemplos) y conclusión. Parafrasear es decir lo mismo con palabras propias, sin cambiar el sentido.',
    ejercicios: [
      'Leer un texto sobre el ciclo del agua y subrayar términos científicos (7 min).',
      'Parafrasear tres oraciones (7 min).',
      'Hacer un esquema del proceso (6 min).',
    ],
    juego:
      '«Traductores»: un grupo lee una frase científica y otro la dice como para un niño pequeño.',
    evaluacion: {
      hacer1: { que: 'Parafrasea sin cambiar el sentido', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Hace un esquema del texto', medicion: 'niveles' },
      ser: { que: 'Trabaja con atención y orden', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Con mis palabras',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe con tus palabras.'],
          rotulos: [
            '«El agua se evapora por el calor»:',
            '«El vapor se condensa en las nubes»:',
            '«El agua precipita como lluvia»:',
          ],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja el esquema del ciclo del agua.'],
          cuadros: ['Esquema'],
        },
      ],
      bitacora: 'Una palabra científica nueva: ________',
    },
    clave: [
      'El calor convierte el agua en vapor · el vapor se enfría y forma nubes · cae como lluvia',
      'El ciclo en orden.',
    ],
  },
  {
    id: 'cl6-afiche',
    tema: /afiche/i,
    titulo: 'El afiche',
    reto: '¿Qué afiche harías para que nadie bote basura en el río?',
    calentamiento: 'Mirar afiches de la escuela y decir cuál llama más la atención.',
    explicacion:
      'El afiche comunica un mensaje con imagen y pocas palabras: eslogan (frase corta que se recuerda), imagen central, texto breve y datos (quién, cuándo, dónde). Debe leerse de lejos en segundos.',
    ejercicios: [
      'Analizar dos afiches: ¿cuál se entiende más rápido? (5 min).',
      'Crear eslóganes para una campaña (6 min).',
      'Diseñar el afiche en grupos (9 min).',
    ],
    juego: '«Tres segundos»: se muestra un afiche tres segundos y el curso dice qué recuerda.',
    evaluacion: {
      hacer1: { que: 'Crea un eslogan claro', medicion: 'niveles' },
      hacer2: { que: 'Diseña un afiche con sus partes', medicion: 'niveles' },
      ser: { que: 'Cuida el medio ambiente', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi afiche',
      bloques: [
        { tipo: 'lineas', instrucciones: ['Escribe tu eslogan.'], rotulos: ['Eslogan:'] },
        { tipo: 'cuadros', instrucciones: ['Diseña tu afiche.'], cuadros: ['Mi afiche'] },
      ],
      bitacora: 'Dónde pegaría mi afiche: ________',
    },
    clave: ['Un eslogan corto y un afiche con imagen central, texto breve y datos.'],
  },
  {
    id: 'cl6-discurso',
    tema: /discurso/i,
    titulo: 'El discurso y hablar en público',
    reto: 'Si fueras presidente del curso, ¿qué dirías el primer día?',
    calentamiento: 'Respiración y postura: pararse firme, hombros sueltos, voz desde el estómago.',
    explicacion:
      'El discurso es un texto para decir ante un público con un propósito (agradecer, proponer, conmemorar). Partes: saludo a las autoridades y al público, introducción, cuerpo con ideas y cierre. Al decirlo: voz firme, pausas, mirada al público.',
    ejercicios: [
      'Leer un discurso modelo y marcar sus partes (6 min).',
      'Escribir un discurso corto de campaña o agradecimiento (8 min).',
      'Decirlo ante un grupo (6 min).',
    ],
    juego: '«El atril»: cada voluntario dice el saludo de su discurso como en un acto cívico.',
    evaluacion: {
      hacer1: { que: 'Habla en público con voz firme', medicion: 'niveles' },
      hacer2: { que: 'Escribe un discurso con sus partes', medicion: 'niveles' },
      ser: { que: 'Escucha con respeto a los oradores', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi discurso',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tu discurso.'],
          rotulos: ['Saludo:', 'Introducción:', 'Idea 1:', 'Idea 2:', 'Cierre:'],
        },
      ],
      bitacora: 'Lo que más me costó al hablar en público: ________',
    },
    clave: ['El discurso con saludo, introducción, dos ideas y cierre.'],
  },
  {
    id: 'cl6-novela',
    tema: /novela/i,
    titulo: 'La novela corta',
    reto: '¿En qué se diferencia una novela de un cuento?',
    calentamiento: 'Recordar el último libro largo que leyeron o les leyeron.',
    explicacion:
      'La novela es una narración más larga que el cuento, con más personajes, varios lugares y capítulos. Para seguirla: personajes principales y secundarios, tiempo y espacio, y el conflicto que se resuelve al final. Se lee por capítulos con un registro de lectura.',
    ejercicios: [
      'Leer el primer capítulo de una novela corta (8 min).',
      'Completar la ficha de personajes y lugares (6 min).',
      'Predecir qué pasará en el capítulo siguiente (6 min).',
    ],
    juego: '«El club de lectura»: en ronda, cada uno dice qué personaje le gustaría ser y por qué.',
    evaluacion: {
      hacer1: { que: 'Identifica personajes, tiempo y espacio', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Lleva su registro de lectura', medicion: 'niveles' },
      ser: { que: 'Cumple con su lectura diaria', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi registro de lectura',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa después de cada capítulo.'],
          columnas: ['Capítulo', 'Lo que pasó', 'Qué creo que pasará'],
          filas: [
            ['1', '', ''],
            ['2', '', ''],
            ['3', '', ''],
          ],
        },
      ],
      bitacora: 'El personaje que más me gusta: ________',
    },
    clave: ['El registro con lo que pasó y una predicción por capítulo.'],
  },
  {
    id: 'cl6-tertulia',
    tema: /tertulia/i,
    titulo: 'La tertulia literaria',
    reto: '¿Qué parte del libro te hizo sentir algo? ¿Por qué?',
    calentamiento: 'Leer en silencio un párrafo y marcar la frase favorita.',
    explicacion:
      'En la tertulia literaria el grupo conversa sobre una lectura: cada uno comparte el párrafo que eligió, lo lee y dice por qué le gustó o qué le recordó. Un moderador da la palabra; se escucha sin juzgar.',
    ejercicios: [
      'Elegir y marcar un párrafo de la lectura (6 min).',
      'Preparar qué dirá sobre su párrafo (5 min).',
      'Tertulia en ronda con moderador (9 min).',
    ],
    juego:
      '«La silla del lector»: quien se sienta en la silla lee su párrafo y los demás escuchan.',
    evaluacion: {
      hacer1: { que: 'Comparte su opinión sobre la lectura', medicion: 'niveles' },
      hacer2: { que: 'Relaciona la lectura con su vida', medicion: 'niveles' },
      ser: { que: 'Escucha sin juzgar', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi párrafo',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Prepara tu participación.'],
          rotulos: ['Libro:', 'Mi frase elegida:', 'Por qué la elegí:', 'Me recordó a:'],
        },
      ],
      bitacora: 'Una idea de un compañero que me gustó: ________',
    },
    clave: ['La frase elegida con una razón personal.'],
  },
  {
    id: 'cl6-autobiografia',
    tema: /autobiograf/i,
    titulo: 'La autobiografía y las interjecciones',
    reto: '¿Qué momentos de tu vida pondrías en un libro sobre ti?',
    calentamiento: 'Decir una fecha importante de la vida y por qué.',
    explicacion:
      'En la autobiografía la persona cuenta su propia vida en primera persona (yo), en orden: nacimiento y familia, infancia, hechos importantes, sueños para el futuro. Las interjecciones expresan emociones en una palabra: ¡ay!, ¡uf!, ¡bravo!, ¡ojalá!',
    ejercicios: [
      'Leer una autobiografía corta y marcar la primera persona (6 min).',
      'Hacer la línea de tiempo de la propia vida (7 min).',
      'Escribir un párrafo con dos interjecciones (7 min).',
    ],
    juego:
      '«Interjecciones en acción»: el maestro cuenta una situación y el curso grita la interjección.',
    evaluacion: {
      hacer1: { que: 'Ordena los hechos de su vida', medicion: 'niveles' },
      hacer2: { que: 'Escribe en primera persona', medicion: 'niveles' },
      ser: { que: 'Respeta la historia de cada compañero', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi vida',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Haz tu línea de tiempo.', 'Escribe sólo lo que quieras compartir.'],
          columnas: ['Año o edad', 'Lo que pasó'],
          filas: [
            ['Nací', ''],
            ['Infancia', ''],
            ['Un recuerdo importante', ''],
            ['Mi sueño', ''],
          ],
        },
        { tipo: 'lineas', instrucciones: ['Escribe dos interjecciones.'], rotulos: ['1:', '2:'] },
      ],
      bitacora: 'El recuerdo que más me gusta: ________',
    },
    clave: [
      'La línea de tiempo en orden, en primera persona.',
      'Dos interjecciones con signos de exclamación.',
    ],
  },
  {
    id: 'cl6-testimonio',
    tema: /testimonio/i,
    titulo: 'El testimonio',
    reto: '¿Qué vivieron tus abuelos que no está en los libros?',
    calentamiento: 'Escuchar una historia real contada por el maestro.',
    explicacion:
      'El testimonio es el relato de alguien que vivió o vio un hecho, contado en primera persona y con sus propias palabras. Sirve para conocer la historia de la comunidad. Se pide permiso a quien lo cuenta y se respeta su voz.',
    ejercicios: [
      'Leer un testimonio y distinguir lo que vio quien lo cuenta (6 min).',
      'Preparar preguntas para pedir un testimonio en casa (6 min).',
      'Contar oralmente un testimonio recogido (8 min).',
    ],
    juego:
      '«La voz de la comunidad»: en ronda, cada uno cuenta en una frase lo que le contó un mayor.',
    evaluacion: {
      hacer1: { que: 'Cuenta un testimonio con fidelidad', medicion: 'niveles' },
      hacer2: { que: 'Escribe el testimonio en primera persona', medicion: 'niveles' },
      ser: { que: 'Valora la memoria de sus mayores', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Un testimonio de mi familia',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Pide a un mayor que te cuente un hecho que vivió.'],
          rotulos: ['Quién lo cuenta:', 'Qué vivió:', 'Cuándo y dónde:', 'Lo que sintió:'],
        },
      ],
      bitacora: 'Lo que aprendí de mi familia: ________',
    },
    clave: ['Un hecho vivido por un familiar, con quién, qué, cuándo, dónde y sentimientos.'],
  },
  {
    id: 'cl6-texto-dramatico',
    tema: /texto dram[aá]tico/i,
    titulo: 'El texto dramático',
    reto: '¿Cómo se escribe una obra para que otros la puedan actuar?',
    calentamiento: 'Leer un diálogo en voz alta con dos voces distintas.',
    explicacion:
      'El texto dramático se escribe para representarse: lista de personajes, diálogos con el nombre de quien habla y acotaciones entre paréntesis que dicen cómo actuar o cómo es el lugar («(entra corriendo)»). Se divide en actos y escenas.',
    ejercicios: [
      'Leer una escena y señalar diálogos y acotaciones (6 min).',
      'Escribir una escena corta en grupos (9 min).',
      'Leerla en voz alta con los roles (5 min).',
    ],
    juego: '«Acotaciones locas»: el maestro lee una acotación y el voluntario la actúa.',
    evaluacion: {
      hacer1: { que: 'Reconoce diálogos y acotaciones', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Escribe una escena con acotaciones', medicion: 'niveles' },
      ser: { que: 'Colabora en la escritura grupal', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi escena',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tu escena.', 'Pon las acotaciones entre paréntesis.'],
          rotulos: ['Personajes:', 'Lugar:', 'PERSONAJE 1:', 'PERSONAJE 2:', 'PERSONAJE 1:'],
        },
      ],
      bitacora: 'El personaje que me gustaría actuar: ________',
    },
    clave: ['Una escena con personajes, diálogos con nombre y al menos una acotación.'],
  },
  {
    id: 'cl6-teatro',
    tema: /teatro/i,
    titulo: 'El teatro: representar una obra',
    reto: '¿Qué necesita una obra para que el público la disfrute?',
    calentamiento: 'Juegos de expresión corporal: caminar como un anciano, un gato, un robot.',
    explicacion:
      'Representar una obra necesita actores (voz, gesto, movimiento), director, escenografía, vestuario y utilería sencillos, y ensayo. En escena se habla hacia el público, no se le da la espalda y se respetan las entradas y salidas.',
    ejercicios: [
      'Repartir roles de la escena escrita (5 min).',
      'Ensayar con voz y movimiento (9 min).',
      'Presentar ante el curso (6 min).',
    ],
    juego: '«Congelados»: durante la escena el director grita «¡alto!» y todos se quedan quietos.',
    evaluacion: {
      hacer1: { que: 'Actúa con voz clara y gestos', medicion: 'niveles' },
      hacer2: { que: 'Cumple su rol en el montaje', medicion: 'cotejo' },
      ser: { que: 'Es buen público con los demás', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Nuestra obra',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Organiza el montaje.'],
          columnas: ['Rol', 'Quién'],
          filas: [
            ['Director', ''],
            ['Actores', ''],
            ['Escenografía', ''],
            ['Vestuario', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['¿Qué salió mejor en la presentación?'],
          rotulos: ['Respuesta:'],
        },
      ],
      bitacora: 'Lo que sentí en el escenario: ________',
    },
    clave: ['Los roles repartidos y una valoración de la presentación.'],
  },
  {
    id: 'cl6-plan-redaccion',
    tema: /plan de redacci/i,
    titulo: 'El plan de redacción',
    reto: '¿Por qué es más fácil escribir si primero hacemos un plan?',
    calentamiento: 'Ordenar tres oraciones desordenadas de un texto.',
    explicacion:
      'Antes de escribir se planifica: tema, propósito (para qué), destinatario (para quién), ideas principales en orden y tipo de texto. Después se escribe el borrador, se revisa (ortografía, orden, claridad) y se pasa en limpio.',
    ejercicios: [
      'Completar un plan de redacción para un tema dado (7 min).',
      'Escribir el borrador siguiendo el plan (8 min).',
      'Revisar el borrador de la pareja con una lista (5 min).',
    ],
    juego: '«El editor»: cada pareja busca tres errores en un texto del maestro.',
    evaluacion: {
      hacer1: { que: 'Completa un plan de redacción', medicion: 'cotejo' },
      hacer2: { que: 'Revisa y mejora su borrador', medicion: 'niveles' },
      ser: { que: 'Acepta las sugerencias de su pareja', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi plan',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa tu plan.'],
          rotulos: ['Tema:', 'Para qué escribo:', 'Para quién:', 'Idea 1:', 'Idea 2:', 'Idea 3:'],
        },
        {
          tipo: 'tabla',
          instrucciones: ['Revisa tu borrador: Sí o No.'],
          columnas: ['Reviso', 'Sí o No'],
          filas: [
            ['Las ideas están en orden', ''],
            ['Usé punto y mayúscula', ''],
          ],
        },
      ],
      bitacora: 'Lo que corregí en mi borrador: ________',
    },
    clave: ['El plan completo y la revisión del borrador.'],
  },
  {
    id: 'cl6-redes-sociales',
    tema: /redes sociales/i,
    titulo: 'Las redes sociales y la seguridad digital',
    reto: '¿Qué no deberías publicar nunca en internet?',
    calentamiento: 'Levantar la mano: ¿quién usa WhatsApp, TikTok o Facebook en casa?',
    explicacion:
      'Las redes sociales comunican rápido a mucha gente, pero lo que se publica queda. Seguridad: no compartir datos personales (dirección, colegio, contraseñas), no aceptar desconocidos, pensar antes de publicar, contar a un adulto si algo incomoda. El ciberacoso es violencia y se denuncia.',
    ejercicios: [
      'Analizar publicaciones: ¿segura o peligrosa? (7 min).',
      'Escribir un mensaje respetuoso para una red social (6 min).',
      'Crear normas del curso para usar internet (7 min).',
    ],
    juego: '«¿Lo publico?»: el maestro lee una publicación y el curso dice sí o no y por qué.',
    evaluacion: {
      hacer1: { que: 'Distingue publicaciones seguras y peligrosas', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Escribe mensajes respetuosos', medicion: 'niveles' },
      ser: { que: 'Cuida sus datos y los de otros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Seguro en internet',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['¿Es seguro publicarlo? Marca V o F.'],
          frases: [
            'La dirección de mi casa.',
            'Un dibujo que hice, sin mi nombre completo.',
            'Mi contraseña para que un amigo entre.',
            'La foto de un compañero sin su permiso.',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe una norma para usar las redes.'],
          rotulos: ['Norma:'],
        },
      ],
      bitacora: 'A quién le cuento si algo me incomoda: ________',
    },
    clave: ['a) F   b) V   c) F   d) F', 'Una norma de cuidado o respeto.'],
  },
]

export const GUIAS_COMUNICACION = { 4: C4, 5: C5, 6: C6 }

export const FAMILIA_COMUNICACION = {
  id: 'comunicacion',
  nombre: 'Comunicación y Lenguajes',
  area: /comunicaci[oó]n y lenguajes?/i,
  grados: [4, 5, 6],
  // `grado` lo pasa familiaDeTema (index.js); sin él, vale cualquier grado.
  temas: {
    test: (tema, grado) =>
      !NO_ES_DEL_AREA.test(tema) &&
      (GUIAS_COMUNICACION[grado] ?? Object.values(GUIAS_COMUNICACION).flat()).some((g) =>
        g.tema.test(tema),
      ),
  },
  molde: MOLDES.lenguaje,
  // No es un deporte: «Armar mi trimestre» no la ofrece.
  deporte: false,
  lugar: 'aula',
  rotulos: { calentamiento: 'Juego de palabras', planB: 'Si falta tiempo' },
}
