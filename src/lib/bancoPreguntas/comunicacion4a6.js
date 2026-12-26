/**
 * Bancos de preguntas de Comunicación y Lenguajes 4.°, 5.° y 6.° de Primaria.
 *
 * En los Planes y Programas (RM 1040/2022) cada contenido es un tipo de texto
 * («La fábula: comprensión lectora y producción escrita») y trae consigo su
 * ortografía y su gramática («Características, la moraleja; Palabras graves;
 * Los pronombres relativos…»). Por eso cada tema de aquí es el tipo de texto y
 * sus preguntas mezclan las dos cosas: qué es y para qué sirve ese texto, y lo
 * de lengua que se enseña con él. Así una prueba de «La fábula» pregunta por
 * la moraleja y por las palabras graves, como en el aula.
 *
 * Las de expresión oral (debate, declamación, teatro) se evalúan mejor en el
 * Hacer: aquí sólo se pregunta lo que se puede saber de ellas.
 * Lengua Originaria y Lengua Extranjera no tienen banco: cada región enseña
 * la suya.
 */

export const COMUNICACION_4 = [
  {
    id: 'cuento-fantastico',
    nombre: 'El cuento fantástico, el sustantivo y el punto',
    fuertes: [/cuento fantastico/],
    preguntas: [
      {
        p: 'Un cuento fantástico se caracteriza porque:',
        o: [
          'Tiene hechos imaginarios o mágicos',
          'Cuenta sólo noticias reales',
          'Da instrucciones',
          'Es una receta',
        ],
        r: 'Tiene hechos imaginarios o mágicos',
      },
      {
        p: 'Las partes de un cuento son:',
        o: [
          'Inicio, nudo y desenlace',
          'Título y firma',
          'Pregunta y respuesta',
          'Ingredientes y preparación',
        ],
        r: 'Inicio, nudo y desenlace',
      },
      {
        p: '¿Cuál es un sustantivo abstracto?',
        o: ['Alegría', 'Mesa', 'Perro', 'Árbol'],
        r: 'Alegría',
      },
      {
        p: '¿Cuál es un sustantivo concreto?',
        o: ['Pelota', 'Amor', 'Miedo', 'Bondad'],
        r: 'Pelota',
      },
      {
        p: 'El punto que se pone al terminar todo el texto es el punto:',
        o: ['Final', 'Seguido', 'Aparte', 'Y coma'],
        r: 'Final',
      },
      { p: '«Fruta» es hiperónimo de:', o: ['Manzana', 'Mesa', 'Correr', 'Azul'], r: 'Manzana' },
    ],
  },
  {
    id: 'noticia',
    nombre: 'La noticia, el género y número del sustantivo y las mayúsculas',
    fuertes: [/noticia/],
    preguntas: [
      {
        p: 'Una noticia informa sobre:',
        o: ['Un hecho real y reciente', 'Un sueño', 'Un cuento inventado', 'Una receta'],
        r: 'Un hecho real y reciente',
      },
      {
        p: 'El título de una noticia se llama:',
        o: ['Titular', 'Moraleja', 'Estrofa', 'Firma'],
        r: 'Titular',
      },
      {
        p: 'Una noticia responde a:',
        o: ['Qué, quién, cuándo, dónde y por qué', 'Sólo cómo me siento', 'Ingredientes', 'Rimas'],
        r: 'Qué, quién, cuándo, dónde y por qué',
      },
      { p: 'El plural de «lápiz» es:', o: ['Lápices', 'Lápizes', 'Lápiz', 'Lápizs'], r: 'Lápices' },
      {
        p: '¿Qué palabra debe ir siempre con mayúscula?',
        o: ['Cochabamba', 'mesa', 'perro', 'río'],
        r: 'Cochabamba',
      },
      {
        p: 'El femenino de «actor» es:',
        o: ['Actriz', 'Actora', 'Actoresa', 'Actrisa'],
        r: 'Actriz',
      },
    ],
  },
  {
    id: 'leyenda',
    nombre: 'La leyenda, sílabas tónicas y prefijos',
    fuertes: [/leyenda/],
    preguntas: [
      {
        p: 'Una leyenda es un relato que:',
        o: [
          'Mezcla hechos reales con fantasía y se cuenta de generación en generación',
          'Da una noticia de hoy',
          'Explica un experimento',
          'Enseña a cocinar',
        ],
        r: 'Mezcla hechos reales con fantasía y se cuenta de generación en generación',
      },
      {
        p: '¿Cuál es una leyenda boliviana?',
        o: ['La leyenda del Ekeko', 'Caperucita Roja', 'Pinocho', 'Blancanieves'],
        r: 'La leyenda del Ekeko',
      },
      { p: 'En «canción», la sílaba tónica es:', o: ['ción', 'can', 'ca', 'on'], r: 'ción' },
      { p: 'En «deshacer», el prefijo es:', o: ['des', 'hacer', 'cer', 'ha'], r: 'des' },
      { p: 'En «panadero», el sufijo es:', o: ['ero', 'pan', 'pa', 'ade'], r: 'ero' },
      {
        p: 'La sílaba que se pronuncia con más fuerza se llama:',
        o: ['Tónica', 'Átona', 'Final', 'Muda'],
        r: 'Tónica',
      },
    ],
  },
  {
    id: 'receta',
    nombre: 'La receta, las palabras agudas y el adjetivo',
    fuertes: [/receta/],
    preguntas: [
      {
        p: 'Las partes de una receta son:',
        o: [
          'Ingredientes y preparación',
          'Inicio, nudo y desenlace',
          'Estrofas y versos',
          'Titular y entrada',
        ],
        r: 'Ingredientes y preparación',
      },
      {
        p: 'Una receta es un texto:',
        o: ['Instructivo', 'Poético', 'Narrativo', 'Fantástico'],
        r: 'Instructivo',
      },
      { p: '¿Cuál es una palabra aguda?', o: ['Café', 'Mesa', 'Árbol', 'Pájaro'], r: 'Café' },
      {
        p: 'En «la sopa caliente», el adjetivo es:',
        o: ['Caliente', 'Sopa', 'La', 'Ninguno'],
        r: 'Caliente',
      },
      {
        p: '«Grandísimo» es un adjetivo en grado:',
        o: ['Superlativo', 'Positivo', 'Comparativo', 'Diminutivo'],
        r: 'Superlativo',
      },
      {
        p: '¿Qué conector de tiempo sirve para el último paso?',
        o: ['Finalmente', 'Pero', 'Porque', 'Aunque'],
        r: 'Finalmente',
      },
    ],
  },
  {
    id: 'fabula',
    nombre: 'La fábula, las palabras graves y los parónimos',
    fuertes: [/fabula/],
    preguntas: [
      {
        p: 'La enseñanza que deja una fábula se llama:',
        o: ['Moraleja', 'Titular', 'Rima', 'Estrofa'],
        r: 'Moraleja',
      },
      {
        p: 'En las fábulas los personajes suelen ser:',
        o: ['Animales que hablan', 'Sólo reyes', 'Científicos', 'Periodistas'],
        r: 'Animales que hablan',
      },
      { p: '¿Cuál es una palabra grave?', o: ['Árbol', 'Café', 'Canción', 'Pájaro'], r: 'Árbol' },
      {
        p: 'Las palabras graves llevan tilde cuando NO terminan en:',
        o: ['N, S o vocal', 'R o L', 'Consonante', 'Z'],
        r: 'N, S o vocal',
      },
      {
        p: '«Actitud» y «aptitud» son palabras:',
        o: ['Parónimas', 'Iguales', 'Antónimas', 'Agudas'],
        r: 'Parónimas',
      },
      {
        p: 'La fábula «La liebre y la tortuga» enseña que:',
        o: [
          'La constancia vale más que la rapidez',
          'Correr es malo',
          'Las tortugas vuelan',
          'Hay que dormir',
        ],
        r: 'La constancia vale más que la rapidez',
      },
    ],
  },
  {
    id: 'exposicion-carta',
    nombre: 'La exposición, la carta, las esdrújulas y los homófonos',
    fuertes: [/exposicion/, /\bla carta/],
    preguntas: [
      {
        p: 'Antes de exponer conviene:',
        o: [
          'Investigar, organizar y ensayar',
          'Improvisar todo',
          'Leer de espaldas',
          'No preparar nada',
        ],
        r: 'Investigar, organizar y ensayar',
      },
      {
        p: 'Una carta a la directora pidiendo permiso es una carta:',
        o: ['Formal', 'Informal', 'De amor', 'Poética'],
        r: 'Formal',
      },
      {
        p: 'La despedida de una carta va:',
        o: ['Al final, antes de la firma', 'Al inicio', 'En el sobre', 'En el título'],
        r: 'Al final, antes de la firma',
      },
      {
        p: '¿Cuál es una palabra esdrújula?',
        o: ['Música', 'Canción', 'Mesa', 'Reloj'],
        r: 'Música',
      },
      {
        p: 'Las palabras esdrújulas llevan tilde:',
        o: ['Siempre', 'Nunca', 'Sólo si terminan en N', 'A veces'],
        r: 'Siempre',
      },
      {
        p: '«Hola» y «ola» son palabras:',
        o: ['Homófonas', 'Antónimas', 'Sinónimas', 'Esdrújulas'],
        r: 'Homófonas',
      },
    ],
  },
  {
    id: 'reglas-de-juego',
    nombre: 'Reglas de juego, las comas y las clases de oraciones',
    fuertes: [/reglas de juego/],
    preguntas: [
      {
        p: 'Las reglas de un juego son un texto:',
        o: ['Instructivo', 'Poético', 'Fantástico', 'Periodístico'],
        r: 'Instructivo',
      },
      {
        p: 'En «compré pan, leche, huevos y fruta», las comas son:',
        o: ['Enumerativas', 'Vocativas', 'Explicativas', 'Finales'],
        r: 'Enumerativas',
      },
      {
        p: 'En «Juan, ven aquí», la coma es:',
        o: ['Vocativa', 'Enumerativa', 'Explicativa', 'Innecesaria'],
        r: 'Vocativa',
      },
      {
        p: '«¿Vienes al partido?» es una oración:',
        o: ['Interrogativa', 'Exclamativa', 'Enunciativa', 'Imperativa'],
        r: 'Interrogativa',
      },
      {
        p: '«¡Qué gol!» es una oración:',
        o: ['Exclamativa', 'Interrogativa', 'Enunciativa', 'Dubitativa'],
        r: 'Exclamativa',
      },
      {
        p: '«Vino» (bebida) y «vino» (de venir) son palabras:',
        o: ['Homógrafas', 'Antónimas', 'Esdrújulas', 'Sinónimas'],
        r: 'Homógrafas',
      },
    ],
  },
  {
    id: 'portada-revista',
    nombre: 'Portada de revista, sujeto y predicado y verbos en ger y gir',
    fuertes: [/portada de revista/, /revista/],
    preguntas: [
      {
        p: 'En la portada de una revista va:',
        o: [
          'El nombre, la imagen principal y los titulares',
          'Sólo la firma',
          'Los ingredientes',
          'La moraleja',
        ],
        r: 'El nombre, la imagen principal y los titulares',
      },
      {
        p: 'En «Mi hermana canta muy bien», el sujeto es:',
        o: ['Mi hermana', 'Canta', 'Muy bien', 'Bien'],
        r: 'Mi hermana',
      },
      {
        p: 'En «Los niños juegan en el patio», el núcleo del predicado es:',
        o: ['Juegan', 'Niños', 'Patio', 'Los'],
        r: 'Juegan',
      },
      {
        p: '¿Cómo se escribe correctamente?',
        o: ['Recoger', 'Recojer', 'Recojér', 'Recocer'],
        r: 'Recoger',
      },
      {
        p: '¿Cómo se escribe correctamente?',
        o: ['Elegir', 'Elejir', 'Elegír', 'Elijir'],
        r: 'Elegir',
      },
      {
        p: '«Tiene un corazón de oro» quiere decir que:',
        o: ['Es muy bueno', 'Es rico', 'Está enfermo', 'Brilla'],
        r: 'Es muy bueno',
      },
    ],
  },
  {
    id: 'comunicacion',
    nombre: 'La comunicación y la intención comunicativa',
    fuertes: [
      /^la comunicacion$/,
      /situaciones comunicativas/,
      /intencionalidad comunicativa/,
      /elementos de la comunicacion/,
    ],
    preguntas: [
      {
        p: 'Quien envía el mensaje se llama:',
        o: ['Emisor', 'Receptor', 'Canal', 'Código'],
        r: 'Emisor',
      },
      {
        p: 'Quien recibe el mensaje se llama:',
        o: ['Receptor', 'Emisor', 'Mensaje', 'Contexto'],
        r: 'Receptor',
      },
      {
        p: 'En una llamada por celular, el canal es:',
        o: ['El teléfono', 'La voz del vecino', 'El papel', 'La mesa'],
        r: 'El teléfono',
      },
      {
        p: 'Un aviso de «Prohibido fumar» tiene la intención de:',
        o: ['Ordenar o prohibir', 'Divertir', 'Contar un cuento', 'Rimar'],
        r: 'Ordenar o prohibir',
      },
      {
        p: 'El idioma que usan el emisor y el receptor es el:',
        o: ['Código', 'Canal', 'Mensaje', 'Ruido'],
        r: 'Código',
      },
      {
        p: 'Un chiste tiene la intención de:',
        o: ['Divertir', 'Informar una noticia', 'Dar instrucciones', 'Pedir permiso'],
        r: 'Divertir',
      },
    ],
  },
  {
    id: 'correo',
    nombre: 'El correo electrónico',
    fuertes: [/correo electronico/],
    preguntas: [
      {
        p: 'En el correo electrónico, el «asunto» indica:',
        o: ['De qué trata el mensaje', 'La fecha', 'La firma', 'La contraseña'],
        r: 'De qué trata el mensaje',
      },
      {
        p: '¿Cuál es una dirección de correo bien escrita?',
        o: ['ana.mamani@correo.bo', 'ana mamani correo', 'ana@', '@correo.bo ana'],
        r: 'ana.mamani@correo.bo',
      },
      {
        p: 'Para escribir a la maestra por correo conviene usar un lenguaje:',
        o: ['Respetuoso y claro', 'Con groserías', 'Sólo con emojis', 'Todo en mayúsculas'],
        r: 'Respetuoso y claro',
      },
      {
        p: 'Un archivo que se envía junto al correo se llama:',
        o: ['Adjunto', 'Asunto', 'Destinatario', 'Contraseña'],
        r: 'Adjunto',
      },
      {
        p: 'Mi contraseña del correo:',
        o: ['No se comparte con nadie', 'Se dice a todos', 'Se pega en la pared', 'Se publica'],
        r: 'No se comparte con nadie',
      },
      {
        p: 'Quien recibe el correo es el:',
        o: ['Destinatario', 'Remitente', 'Asunto', 'Adjunto'],
        r: 'Destinatario',
      },
    ],
  },
]

export const COMUNICACION_5 = [
  {
    id: 'folleto',
    nombre: 'El folleto, el diptongo y el hiato',
    fuertes: [/folleto/],
    preguntas: [
      {
        p: 'Un folleto sirve para:',
        o: [
          'Informar o promocionar algo en pocas páginas',
          'Contar un cuento largo',
          'Escribir poesía',
          'Dar una noticia de radio',
        ],
        r: 'Informar o promocionar algo en pocas páginas',
      },
      { p: '¿Qué palabra tiene diptongo?', o: ['Cielo', 'Poeta', 'País', 'Leer'], r: 'Cielo' },
      { p: '¿Qué palabra tiene hiato?', o: ['Día', 'Aire', 'Cuidado', 'Peine'], r: 'Día' },
      {
        p: '«Grande es a pequeño como alto es a...»',
        o: ['Bajo', 'Largo', 'Ancho', 'Gordo'],
        r: 'Bajo',
      },
      {
        p: 'Un sinónimo de «contento» es:',
        o: ['Alegre', 'Triste', 'Enojado', 'Cansado'],
        r: 'Alegre',
      },
      {
        p: 'En el diccionario, «adj.» significa:',
        o: ['Adjetivo', 'Adverbio', 'Adjunto', 'Antónimo'],
        r: 'Adjetivo',
      },
    ],
  },
  {
    id: 'poesia',
    nombre: 'La poesía, la declamación y la tilde diacrítica',
    fuertes: [/poesia/, /declamacion/, /poema/],
    preguntas: [
      {
        p: 'Cada línea de un poema se llama:',
        o: ['Verso', 'Estrofa', 'Párrafo', 'Título'],
        r: 'Verso',
      },
      {
        p: 'Un grupo de versos forma una:',
        o: ['Estrofa', 'Oración', 'Rima', 'Moraleja'],
        r: 'Estrofa',
      },
      {
        p: 'Cuando los versos terminan con sonidos iguales hay:',
        o: ['Rima', 'Diptongo', 'Hiato', 'Prosa'],
        r: 'Rima',
      },
      {
        p: '¿En qué oración «tú» lleva tilde bien puesta?',
        o: ['Tú eres mi amigo', 'Tú libro es nuevo', 'Mira tú casa', 'Es tú turno'],
        r: 'Tú eres mi amigo',
      },
      {
        p: '«Él» lleva tilde cuando es:',
        o: ['Pronombre', 'Artículo', 'Verbo', 'Adjetivo'],
        r: 'Pronombre',
      },
      {
        p: 'Al declamar es importante:',
        o: [
          'La entonación, los gestos y la expresión',
          'Leer muy rápido',
          'Mirar al piso',
          'Hablar bajito',
        ],
        r: 'La entonación, los gestos y la expresión',
      },
    ],
  },
  {
    id: 'articulo-debate',
    nombre: 'El artículo informativo, el debate y los determinantes',
    fuertes: [/articulo informativo/, /debate/],
    preguntas: [
      {
        p: 'Un artículo informativo explica:',
        o: ['Un tema con datos reales', 'Un sueño', 'Un chiste', 'Una moraleja'],
        r: 'Un tema con datos reales',
      },
      {
        p: 'En un debate, las personas:',
        o: [
          'Dan argumentos sobre un tema con opiniones distintas',
          'Cantan',
          'Recitan poemas',
          'Se pelean',
        ],
        r: 'Dan argumentos sobre un tema con opiniones distintas',
      },
      {
        p: 'La persona que dirige un debate es el:',
        o: ['Moderador', 'Público', 'Locutor', 'Autor'],
        r: 'Moderador',
      },
      {
        p: 'En «este libro», la palabra «este» es un determinante:',
        o: ['Demostrativo', 'Posesivo', 'Numeral', 'Indefinido'],
        r: 'Demostrativo',
      },
      {
        p: 'En «mi cuaderno», la palabra «mi» es un determinante:',
        o: ['Posesivo', 'Demostrativo', 'Numeral', 'Artículo'],
        r: 'Posesivo',
      },
      {
        p: 'Un argumento sirve para:',
        o: ['Defender una opinión con razones', 'Contar un cuento', 'Rimar', 'Saludar'],
        r: 'Defender una opinión con razones',
      },
    ],
  },
  {
    id: 'entrevista',
    nombre: 'La entrevista y la tilde de interrogativas',
    fuertes: [/entrevista/],
    preguntas: [
      {
        p: 'En una entrevista, la persona que pregunta es el:',
        o: ['Entrevistador', 'Entrevistado', 'Público', 'Locutor'],
        r: 'Entrevistador',
      },
      {
        p: 'Antes de una entrevista hay que:',
        o: ['Preparar las preguntas', 'No saber del tema', 'Improvisar todo', 'Grabar sin permiso'],
        r: 'Preparar las preguntas',
      },
      {
        p: '¿Qué oración está bien escrita?',
        o: ['¿Dónde vives?', '¿Donde vives?', 'Dónde vives?', '¿Dónde vives'],
        r: '¿Dónde vives?',
      },
      {
        p: '¿Qué oración está bien escrita?',
        o: ['¿Qué hora es?', '¿Que hora es?', 'Qué hora es', 'Que hora es?'],
        r: '¿Qué hora es?',
      },
      {
        p: 'En «Nosotros estudiamos», el verbo está en modo:',
        o: ['Indicativo', 'Imperativo', 'Subjuntivo', 'Infinitivo'],
        r: 'Indicativo',
      },
      {
        p: '«¡Estudia!» es un verbo en modo:',
        o: ['Imperativo', 'Indicativo', 'Subjuntivo', 'Pasado'],
        r: 'Imperativo',
      },
    ],
  },
  {
    id: 'cuna-radial',
    nombre: 'La cuña radial, el uso de B y V y la oración',
    fuertes: [/cuna radial/, /radial/],
    preguntas: [
      {
        p: 'Una cuña radial es:',
        o: [
          'Un mensaje corto que se pasa por la radio',
          'Un cuento largo',
          'Un libro',
          'Una carta',
        ],
        r: 'Un mensaje corto que se pasa por la radio',
      },
      {
        p: 'En una cuña radial se usan la voz, la música y:',
        o: ['Efectos de sonido', 'Fotografías', 'Dibujos', 'Mapas'],
        r: 'Efectos de sonido',
      },
      {
        p: '¿Cómo se escribe correctamente?',
        o: ['Bicicleta', 'Vicicleta', 'Bisicleta', 'Viscicleta'],
        r: 'Bicicleta',
      },
      {
        p: '¿Cómo se escribe correctamente?',
        o: ['Llevaba', 'Llebaba', 'Yevaba', 'Llevava'],
        r: 'Llevaba',
      },
      {
        p: 'En «El cóndor vuela alto», el sujeto es:',
        o: ['El cóndor', 'Vuela', 'Alto', 'Vuela alto'],
        r: 'El cóndor',
      },
      {
        p: 'Una oración tiene dos partes:',
        o: ['Sujeto y predicado', 'Inicio y final', 'Pregunta y respuesta', 'Verso y rima'],
        r: 'Sujeto y predicado',
      },
    ],
  },
  {
    id: 'reportaje',
    nombre: 'El reportaje, el uso de G y J y los conectores',
    fuertes: [/reportaje/],
    preguntas: [
      {
        p: 'Un reportaje es:',
        o: [
          'Un texto periodístico que investiga un tema a fondo',
          'Una poesía',
          'Una fábula',
          'Una receta',
        ],
        r: 'Un texto periodístico que investiga un tema a fondo',
      },
      {
        p: 'Un reportaje se diferencia de la noticia porque:',
        o: ['Es más largo y profundo', 'Es inventado', 'No tiene título', 'Es un poema'],
        r: 'Es más largo y profundo',
      },
      {
        p: '¿Cómo se escribe correctamente?',
        o: ['Mensaje', 'Mensage', 'Menzaje', 'Mensae'],
        r: 'Mensaje',
      },
      {
        p: '¿Cómo se escribe correctamente?',
        o: ['Gente', 'Jente', 'Gentte', 'Hente'],
        r: 'Gente',
      },
      {
        p: '¿Qué conector expresa finalidad?',
        o: ['Para que', 'Pero', 'Luego', 'O sea'],
        r: 'Para que',
      },
      {
        p: 'Un mapa conceptual sirve para:',
        o: ['Organizar las ideas principales', 'Dibujar países', 'Rimar', 'Contar chistes'],
        r: 'Organizar las ideas principales',
      },
    ],
  },
  {
    id: 'refranes',
    nombre: 'Refranes y proverbios, el uso de la H y la metáfora',
    fuertes: [/refranes/, /proverbios/],
    preguntas: [
      {
        p: '«Al que madruga, Dios lo ayuda» es un:',
        o: ['Refrán', 'Poema', 'Titular', 'Trabalenguas'],
        r: 'Refrán',
      },
      {
        p: '«Más vale tarde que nunca» quiere decir que:',
        o: [
          'Es mejor hacerlo tarde que no hacerlo',
          'Hay que llegar tarde',
          'Nunca hay que hacer nada',
          'El tiempo no importa',
        ],
        r: 'Es mejor hacerlo tarde que no hacerlo',
      },
      { p: '¿Cómo se escribe correctamente?', o: ['Hielo', 'Ielo', 'Yelo', 'Hyelo'], r: 'Hielo' },
      { p: '¿Cómo se escribe correctamente?', o: ['Huevo', 'Uevo', 'Güevo', 'Hueboo'], r: 'Huevo' },
      {
        p: '«Sus ojos son dos luceros» es una:',
        o: ['Metáfora', 'Noticia', 'Pregunta', 'Receta'],
        r: 'Metáfora',
      },
      {
        p: '«Blanco como la nieve» es un:',
        o: ['Símil', 'Refrán', 'Sustantivo', 'Verbo'],
        r: 'Símil',
      },
    ],
  },
  {
    id: 'comic',
    nombre: 'El cómic, el punto y coma y el adverbio',
    fuertes: [/comic/, /historieta/],
    preguntas: [
      {
        p: 'En el cómic, lo que dicen los personajes va en:',
        o: ['Globos o bocadillos', 'Notas al pie', 'El título', 'Estrofas'],
        r: 'Globos o bocadillos',
      },
      {
        p: 'Cada cuadro de un cómic se llama:',
        o: ['Viñeta', 'Párrafo', 'Verso', 'Capítulo'],
        r: 'Viñeta',
      },
      {
        p: '«¡Pum!» y «¡Crash!» en un cómic son:',
        o: ['Onomatopeyas', 'Sustantivos', 'Adjetivos', 'Títulos'],
        r: 'Onomatopeyas',
      },
      {
        p: 'En «corre rápidamente», la palabra «rápidamente» es un:',
        o: ['Adverbio', 'Adjetivo', 'Sustantivo', 'Verbo'],
        r: 'Adverbio',
      },
      { p: '¿Cuál es un adverbio de lugar?', o: ['Aquí', 'Ayer', 'Mucho', 'Bien'], r: 'Aquí' },
      {
        p: 'El punto y coma (;) separa ideas:',
        o: [
          'Relacionadas dentro de una oración',
          'Del título',
          'Sólo en preguntas',
          'De distintos libros',
        ],
        r: 'Relacionadas dentro de una oración',
      },
    ],
  },
  {
    id: 'lenguaje-lengua-habla',
    nombre: 'El lenguaje, la lengua y el habla; diálogo y narración',
    fuertes: [/el lenguaje, la lengua y el habla/, /lengua y el habla/, /dialogo/, /la narracion/],
    preguntas: [
      {
        p: 'El castellano, el aymara y el quechua son:',
        o: ['Lenguas', 'Hablas', 'Dialectos inventados', 'Códigos secretos'],
        r: 'Lenguas',
      },
      {
        p: 'El habla es:',
        o: [
          'La forma en que cada persona usa la lengua',
          'Un idioma oficial',
          'Un libro',
          'Una letra',
        ],
        r: 'La forma en que cada persona usa la lengua',
      },
      {
        p: 'El lenguaje es:',
        o: ['La capacidad de comunicarnos', 'Sólo escribir', 'Sólo hablar inglés', 'Un cuaderno'],
        r: 'La capacidad de comunicarnos',
      },
      {
        p: 'En un diálogo escrito, cada intervención empieza con:',
        o: ['Raya', 'Punto', 'Coma', 'Paréntesis'],
        r: 'Raya',
      },
      {
        p: 'Al narrar oralmente un cuento conviene cambiar:',
        o: ['El tono y la velocidad de la voz', 'De tema a cada rato', 'Nada', 'El final siempre'],
        r: 'El tono y la velocidad de la voz',
      },
      {
        p: 'Bolivia reconoce como oficiales:',
        o: [
          'El castellano y 36 idiomas de los pueblos indígenas',
          'Sólo el castellano',
          'Sólo el inglés',
          'Sólo el aymara',
        ],
        r: 'El castellano y 36 idiomas de los pueblos indígenas',
      },
    ],
  },
]

export const COMUNICACION_6 = [
  {
    id: 'cancion',
    nombre: 'La canción y la doble acentuación',
    fuertes: [/cancion/],
    preguntas: [
      {
        p: 'La parte de la canción que se repite se llama:',
        o: ['Coro o estribillo', 'Titular', 'Moraleja', 'Firma'],
        r: 'Coro o estribillo',
      },
      {
        p: 'Una canción tiene versos, estrofas y:',
        o: ['Ritmo', 'Ingredientes', 'Titulares', 'Viñetas'],
        r: 'Ritmo',
      },
      {
        p: '¿Qué palabra se puede escribir con dos acentuaciones correctas?',
        o: ['Período / periodo', 'Mesa / mésa', 'Casa / casá', 'Sol / sól'],
        r: 'Período / periodo',
      },
      {
        p: 'La intención de una canción de protesta es:',
        o: ['Expresar un reclamo o una opinión', 'Dar una receta', 'Informar el clima', 'Vender'],
        r: 'Expresar un reclamo o una opinión',
      },
      {
        p: 'Un cuadro SQA sirve para escribir:',
        o: [
          'Lo que sé, lo que quiero saber y lo que aprendí',
          'Sumas y restas',
          'Recetas',
          'Canciones',
        ],
        r: 'Lo que sé, lo que quiero saber y lo que aprendí',
      },
      {
        p: '¿Cuál es una canción tradicional boliviana?',
        o: ['Una morenada o un huayño', 'Un villancico inglés', 'Un rock japonés', 'Ninguna'],
        r: 'Una morenada o un huayño',
      },
    ],
  },
  {
    id: 'cuento-de-miedo',
    nombre: 'El cuento de miedo, el uso de C, S y Z y el sujeto',
    fuertes: [/cuento de miedo/, /cuento de terror/],
    preguntas: [
      {
        p: 'Un cuento de miedo busca que el lector sienta:',
        o: ['Suspenso y temor', 'Hambre', 'Sueño', 'Aburrimiento'],
        r: 'Suspenso y temor',
      },
      {
        p: 'Un recurso del cuento de miedo es:',
        o: [
          'Ambientes oscuros y misteriosos',
          'Ingredientes',
          'Datos de una encuesta',
          'Rimas alegres',
        ],
        r: 'Ambientes oscuros y misteriosos',
      },
      { p: '¿Cómo se escribe correctamente?', o: ['Peces', 'Pezes', 'Peses', 'Pecez'], r: 'Peces' },
      {
        p: '¿Cómo se escribe correctamente?',
        o: ['Cabeza', 'Cabesa', 'Caveza', 'Cabeca'],
        r: 'Cabeza',
      },
      {
        p: 'En «La vieja casa del cerro crujía», el núcleo del sujeto es:',
        o: ['Casa', 'Vieja', 'Cerro', 'Crujía'],
        r: 'Casa',
      },
      {
        p: 'Leer rápido para encontrar una idea es la técnica de:',
        o: ['Lectura rápida', 'Dictado', 'Copia', 'Memoria'],
        r: 'Lectura rápida',
      },
    ],
  },
  {
    id: 'mito',
    nombre: 'El mito, el uso de LL e Y y los conectores',
    fuertes: [/\bmito/],
    preguntas: [
      {
        p: 'Un mito explica:',
        o: [
          'El origen del mundo o de algo con dioses o seres sobrenaturales',
          'Una noticia de hoy',
          'Una receta',
          'Un experimento',
        ],
        r: 'El origen del mundo o de algo con dioses o seres sobrenaturales',
      },
      {
        p: '¿Cuál es un mito andino?',
        o: [
          'El origen de los Incas en el lago Titicaca',
          'La caperucita',
          'Pinocho',
          'Harry Potter',
        ],
        r: 'El origen de los Incas en el lago Titicaca',
      },
      {
        p: '¿Cómo se escribe correctamente?',
        o: ['Lluvia', 'Yuvia', 'Lluvía', 'Iluvia'],
        r: 'Lluvia',
      },
      { p: '¿Cómo se escribe correctamente?', o: ['Ayer', 'Aller', 'Ayér', 'Hayer'], r: 'Ayer' },
      {
        p: 'En «Juan y Ana», la palabra «y» es una:',
        o: ['Conjunción', 'Preposición', 'Verbo', 'Sustantivo'],
        r: 'Conjunción',
      },
      { p: '¿Cuál es una preposición?', o: ['Desde', 'Correr', 'Azul', 'Casa'], r: 'Desde' },
    ],
  },
  {
    id: 'oral',
    nombre: 'Mesa redonda, sociodrama, tertulia y discurso',
    fuertes: [/mesa redonda/, /sociodrama/, /tertulia/, /discurso/],
    preguntas: [
      {
        p: 'En una mesa redonda, varios expositores:',
        o: ['Dan su punto de vista sobre un tema', 'Comen juntos', 'Cantan', 'Juegan'],
        r: 'Dan su punto de vista sobre un tema',
      },
      {
        p: 'Un sociodrama representa:',
        o: [
          'Una situación de la vida real para reflexionar',
          'Un cuento de hadas',
          'Una receta',
          'Un partido',
        ],
        r: 'Una situación de la vida real para reflexionar',
      },
      {
        p: 'Un discurso debe tener:',
        o: ['Introducción, desarrollo y conclusión', 'Sólo un saludo', 'Ingredientes', 'Viñetas'],
        r: 'Introducción, desarrollo y conclusión',
      },
      {
        p: 'Para hablar en público conviene:',
        o: [
          'Mirar al público y hablar claro',
          'Leer de espaldas',
          'Hablar muy bajo',
          'Reírse todo el tiempo',
        ],
        r: 'Mirar al público y hablar claro',
      },
      {
        p: 'En una tertulia se conversa:',
        o: [
          'De forma amena sobre un tema, como un libro',
          'Gritando',
          'Sin turnos',
          'Sólo por escrito',
        ],
        r: 'De forma amena sobre un tema, como un libro',
      },
      {
        p: 'El lenguaje para un acto cívico debe ser:',
        o: ['Formal', 'Con groserías', 'Muy informal', 'En clave'],
        r: 'Formal',
      },
    ],
  },
  {
    id: 'expositivo-cientifico',
    nombre: 'El texto expositivo-científico, la X y la CC y el predicado',
    fuertes: [/expositivo/, /cientifico/],
    preguntas: [
      {
        p: 'Un texto expositivo-científico sirve para:',
        o: [
          'Explicar un tema con información comprobada',
          'Contar un cuento',
          'Rimar',
          'Dar opiniones sin datos',
        ],
        r: 'Explicar un tema con información comprobada',
      },
      {
        p: '¿Cómo se escribe correctamente?',
        o: ['Examen', 'Esamen', 'Eczamen', 'Exsamen'],
        r: 'Examen',
      },
      {
        p: '¿Cómo se escribe correctamente?',
        o: ['Lección', 'Lecsión', 'Leción', 'Lexión'],
        r: 'Lección',
      },
      {
        p: 'En «Los estudiantes leen un libro», el objeto directo es:',
        o: ['Un libro', 'Los estudiantes', 'Leen', 'Los'],
        r: 'Un libro',
      },
      {
        p: 'Parafrasear es:',
        o: [
          'Decir con mis palabras lo que dice el texto',
          'Copiar igual',
          'Inventar otro tema',
          'Leer en voz alta',
        ],
        r: 'Decir con mis palabras lo que dice el texto',
      },
      {
        p: 'En un texto científico se usa un lenguaje:',
        o: ['Preciso y objetivo', 'Con rimas', 'Con chistes', 'Muy emocional'],
        r: 'Preciso y objetivo',
      },
    ],
  },
  {
    id: 'afiche',
    nombre: 'El afiche, los dos puntos y la concordancia',
    fuertes: [/afiche/],
    preguntas: [
      {
        p: 'Un afiche combina:',
        o: [
          'Imagen y un texto breve llamativo',
          'Sólo texto largo',
          'Sólo números',
          'Versos y estrofas',
        ],
        r: 'Imagen y un texto breve llamativo',
      },
      {
        p: 'La frase corta y llamativa de un afiche es el:',
        o: ['Eslogan', 'Desenlace', 'Estribillo', 'Párrafo'],
        r: 'Eslogan',
      },
      {
        p: 'Los dos puntos se usan antes de:',
        o: ['Una enumeración', 'El punto final', 'Cada palabra', 'La firma siempre'],
        r: 'Una enumeración',
      },
      {
        p: '¿Qué oración tiene buena concordancia?',
        o: ['Las niñas juegan', 'Las niñas juega', 'La niñas juegan', 'Las niña juegan'],
        r: 'Las niñas juegan',
      },
      {
        p: '¿Qué oración tiene buena concordancia?',
        o: [
          'El perro negro ladra',
          'El perro negra ladra',
          'Los perro negro ladra',
          'El perros negro ladran',
        ],
        r: 'El perro negro ladra',
      },
      {
        p: 'Un afiche contra la basura tiene la intención de:',
        o: [
          'Convencer a cuidar el ambiente',
          'Contar un cuento',
          'Dar una receta',
          'Explicar un mito',
        ],
        r: 'Convencer a cuidar el ambiente',
      },
    ],
  },
  {
    id: 'novela-corta',
    nombre: 'La novela corta y el verbo: raíz y desinencia',
    fuertes: [/novela/],
    preguntas: [
      {
        p: 'Una novela corta se diferencia del cuento porque:',
        o: [
          'Es más larga y tiene más personajes y capítulos',
          'No tiene personajes',
          'Es un poema',
          'Es una noticia',
        ],
        r: 'Es más larga y tiene más personajes y capítulos',
      },
      { p: 'En «cantamos», la raíz es:', o: ['Cant', 'Amos', 'Canta', 'Mos'], r: 'Cant' },
      { p: 'En «comieron», la desinencia es:', o: ['Ieron', 'Com', 'Come', 'On'], r: 'Ieron' },
      {
        p: '«Ana llegó. Ella traía flores»: «ella» se refiere a Ana; esto es una:',
        o: ['Anáfora', 'Rima', 'Metáfora', 'Onomatopeya'],
        r: 'Anáfora',
      },
      {
        p: 'El personaje principal de una novela se llama:',
        o: ['Protagonista', 'Antagonista', 'Narrador', 'Lector'],
        r: 'Protagonista',
      },
      {
        p: 'El infinitivo de «durmió» es:',
        o: ['Dormir', 'Durmir', 'Duerme', 'Dormido'],
        r: 'Dormir',
      },
    ],
  },
  {
    id: 'autobiografia',
    nombre: 'La autobiografía, el testimonio y los tiempos del verbo',
    fuertes: [/autobiografia/, /testimonio/, /biografia/],
    preguntas: [
      {
        p: 'En una autobiografía, la persona escribe:',
        o: ['Sobre su propia vida', 'Sobre la vida de otro', 'Una receta', 'Un poema de amor'],
        r: 'Sobre su propia vida',
      },
      {
        p: 'Una autobiografía se escribe en:',
        o: ['Primera persona (yo)', 'Tercera persona (él)', 'Segunda persona (tú)', 'Sin personas'],
        r: 'Primera persona (yo)',
      },
      {
        p: 'Un testimonio cuenta:',
        o: ['Lo que una persona vivió o vio', 'Una fábula', 'Un invento', 'Una receta'],
        r: 'Lo que una persona vivió o vio',
      },
      {
        p: '«He comido» es una forma verbal:',
        o: ['Compuesta', 'Simple', 'Imperativa', 'Infinitiva'],
        r: 'Compuesta',
      },
      {
        p: 'Los paréntesis sirven para:',
        o: ['Añadir una aclaración', 'Terminar el texto', 'Hacer preguntas', 'Separar sílabas'],
        r: 'Añadir una aclaración',
      },
      {
        p: '«¡Ay!» y «¡Uf!» son:',
        o: ['Interjecciones', 'Sustantivos', 'Adverbios', 'Verbos'],
        r: 'Interjecciones',
      },
    ],
  },
  {
    id: 'texto-dramatico',
    nombre: 'El texto dramático y el teatro',
    fuertes: [/dramatico/, /teatro/],
    preguntas: [
      {
        p: 'Un texto dramático está escrito para ser:',
        o: [
          'Representado en un escenario',
          'Cantado en coro',
          'Publicado en el periódico',
          'Cocinado',
        ],
        r: 'Representado en un escenario',
      },
      {
        p: 'Las indicaciones entre paréntesis en una obra de teatro se llaman:',
        o: ['Acotaciones', 'Moralejas', 'Titulares', 'Estrofas'],
        r: 'Acotaciones',
      },
      {
        p: 'Las partes en que se divide una obra de teatro son:',
        o: ['Actos y escenas', 'Estrofas y versos', 'Capítulos y notas', 'Viñetas'],
        r: 'Actos y escenas',
      },
      {
        p: 'En el teatro, la historia avanza sobre todo por:',
        o: ['Los diálogos de los personajes', 'Las notas al pie', 'Los mapas', 'Las fotos'],
        r: 'Los diálogos de los personajes',
      },
      {
        p: 'Quien actúa un personaje es el:',
        o: ['Actor o actriz', 'Lector', 'Editor', 'Locutor'],
        r: 'Actor o actriz',
      },
      {
        p: 'En el teatro, la entonación y la expresividad sirven para:',
        o: ['Transmitir las emociones del personaje', 'Hablar más rápido', 'Esconderse', 'Nada'],
        r: 'Transmitir las emociones del personaje',
      },
    ],
  },
  {
    id: 'redaccion-redes',
    nombre: 'Plan de redacción y las redes sociales',
    fuertes: [/plan de redaccion/, /redes sociales/],
    preguntas: [
      {
        p: 'El primer paso para escribir un texto es:',
        o: ['Planificar: tema, propósito y lector', 'Pasarlo en limpio', 'Firmar', 'Imprimir'],
        r: 'Planificar: tema, propósito y lector',
      },
      {
        p: 'Antes de entregar un texto hay que:',
        o: ['Revisarlo y corregirlo', 'Borrarlo', 'Doblarlo', 'Nada'],
        r: 'Revisarlo y corregirlo',
      },
      {
        p: 'En las redes sociales no se debe publicar:',
        o: [
          'Mi dirección y mis datos personales',
          'Un saludo de cumpleaños',
          'Un dibujo mío',
          'Una frase bonita',
        ],
        r: 'Mi dirección y mis datos personales',
      },
      {
        p: 'Antes de compartir una noticia en redes conviene:',
        o: ['Verificar si es verdadera', 'Compartirla rápido', 'Cambiarla', 'Inventar más'],
        r: 'Verificar si es verdadera',
      },
      {
        p: 'Si alguien me molesta por internet, debo:',
        o: [
          'Contarlo a un adulto de confianza',
          'Responder con insultos',
          'Callar',
          'Darle mi contraseña',
        ],
        r: 'Contarlo a un adulto de confianza',
      },
      {
        p: 'Un borrador es:',
        o: [
          'La primera versión de un texto, que luego se corrige',
          'El texto final',
          'Una goma',
          'Un título',
        ],
        r: 'La primera versión de un texto, que luego se corrige',
      },
    ],
  },
]
