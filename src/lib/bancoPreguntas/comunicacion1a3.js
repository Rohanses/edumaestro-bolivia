/**
 * Bancos de preguntas de Comunicación y Lenguajes 1.°, 2.° y 3.° de Primaria.
 *
 * Mismas reglas que comunicacion4a6.js: un tema por tipo de texto oficial
 * (RM 1040/2022), con preguntas de comprensión y de la gramática de ese
 * contenido. En 1.° y 2.° cada pregunta trae su texto corto entre comillas
 * y tres alternativas, porque el maestro la lee en voz alta. Lengua Originaria
 * y Lengua Extranjera no tienen banco: sus preguntas no son de castellano.
 */

export const COMUNICACION_1 = [
  {
    id: 'narrativo',
    nombre: 'Texto narrativo',
    fuertes: [/texto narrativo/],
    preguntas: [
      {
        p: '«Pedro perdió su pelota en el parque.» ¿Qué perdió Pedro?',
        o: ['Su pelota', 'Su gato', 'Su gorra'],
        r: 'Su pelota',
      },
      {
        p: '«Lupe fue al mercado con su abuela.» ¿Con quién fue Lupe?',
        o: ['Con su abuela', 'Con su papá', 'Sola'],
        r: 'Con su abuela',
      },
      {
        p: '«El zorro tenía hambre y buscó comida.» ¿Qué buscó el zorro?',
        o: ['Comida', 'Agua', 'Su casa'],
        r: 'Comida',
      },
      {
        p: 'Un cuento empieza muchas veces con:',
        o: ['Había una vez', 'Fin', 'Ingredientes'],
        r: 'Había una vez',
      },
      {
        p: '«Llovió mucho y Juan se mojó.» ¿Por qué se mojó Juan?',
        o: ['Porque llovió', 'Porque se bañó', 'Porque jugó'],
        r: 'Porque llovió',
      },
      {
        p: 'Los personajes de un cuento son:',
        o: ['Quienes hacen las cosas', 'Los dibujos del borde', 'Las páginas'],
        r: 'Quienes hacen las cosas',
      },
    ],
  },
  {
    id: 'instructivo',
    nombre: 'Texto instructivo',
    fuertes: [/texto instructivo/],
    preguntas: [
      {
        p: 'Una receta nos dice:',
        o: ['Cómo preparar una comida', 'Un cuento', 'Una canción'],
        r: 'Cómo preparar una comida',
      },
      {
        p: '«Primero lava tus manos. Luego come.» ¿Qué se hace primero?',
        o: ['Lavar las manos', 'Comer', 'Dormir'],
        r: 'Lavar las manos',
      },
      {
        p: '«Toma el lápiz y dibuja un sol.» ¿Qué debes dibujar?',
        o: ['Un sol', 'Una casa', 'Un perro'],
        r: 'Un sol',
      },
      {
        p: 'Para seguir instrucciones debo:',
        o: ['Escuchar con atención', 'Hablar mientras', 'Taparme los oídos'],
        r: 'Escuchar con atención',
      },
      { p: '«Abre tu cuaderno en la página 5.» ¿En qué página?', o: ['5', '3', '10'], r: '5' },
      {
        p: 'Las reglas de un juego son un texto:',
        o: ['Instructivo', 'De cuento', 'De poesía'],
        r: 'Instructivo',
      },
    ],
  },
  {
    id: 'palabras-oraciones',
    nombre: 'Lectura y escritura de palabras y oraciones',
    fuertes: [/texto corto/, /palabras y oraciones/],
    preguntas: [
      { p: '¿Con qué letra empieza «mamá»?', o: ['M', 'P', 'S'], r: 'M' },
      { p: '¿Con qué letra empieza «sol»?', o: ['S', 'L', 'O'], r: 'S' },
      { p: '¿Cuántas sílabas tiene «ca-sa»?', o: ['1', '2', '3'], r: '2' },
      {
        p: '¿Cuál es una oración?',
        o: ['El gato duerme.', 'gato el', 'duerme'],
        r: 'El gato duerme.',
      },
      { p: 'Una oración empieza con:', o: ['Mayúscula', 'Punto', 'Número'], r: 'Mayúscula' },
      { p: 'Al final de una oración va un:', o: ['Punto', 'Dibujo', 'Número'], r: 'Punto' },
    ],
  },
  {
    id: 'literario',
    nombre: 'Texto literario: rimas, adivinanzas y canciones',
    fuertes: [/texto literario/],
    preguntas: [
      { p: '¿Qué palabra rima con «gato»?', o: ['Pato', 'Perro', 'Sol'], r: 'Pato' },
      { p: '¿Qué palabra rima con «luna»?', o: ['Cuna', 'Casa', 'Mesa'], r: 'Cuna' },
      {
        p: '«Blanca por dentro, amarilla en el centro.» ¿Qué es?',
        o: ['El huevo', 'La leche', 'El pan'],
        r: 'El huevo',
      },
      {
        p: '«Tiene orejas largas y salta.» ¿Qué animal es?',
        o: ['El conejo', 'El pez', 'La vaca'],
        r: 'El conejo',
      },
      {
        p: 'Una adivinanza es:',
        o: ['Un juego para adivinar algo', 'Una receta', 'Una carta'],
        r: 'Un juego para adivinar algo',
      },
      { p: 'Una canción se puede:', o: ['Cantar', 'Comer', 'Pintar con agua'], r: 'Cantar' },
    ],
  },
  {
    id: 'descriptivo',
    nombre: 'Texto descriptivo',
    fuertes: [/texto descriptivo/],
    preguntas: [
      {
        p: '«Mi perro es grande y café.» ¿De qué color es el perro?',
        o: ['Café', 'Blanco', 'Negro'],
        r: 'Café',
      },
      {
        p: '«La manzana es roja y dulce.» ¿Cómo es la manzana?',
        o: ['Roja y dulce', 'Verde y ácida', 'Azul'],
        r: 'Roja y dulce',
      },
      { p: '¿Qué palabra dice cómo es algo?', o: ['Grande', 'Correr', 'Mesa'], r: 'Grande' },
      { p: 'Lo contrario de «alto» es:', o: ['Bajo', 'Largo', 'Gordo'], r: 'Bajo' },
      {
        p: '«El sol es amarillo y caliente.» ¿Cómo es el sol?',
        o: ['Amarillo y caliente', 'Azul y frío', 'Verde'],
        r: 'Amarillo y caliente',
      },
      {
        p: 'Para describir a mi mamá digo:',
        o: ['Cómo es ella', 'Cuántos años tengo yo', 'Qué hora es'],
        r: 'Cómo es ella',
      },
    ],
  },
]

export const COMUNICACION_2 = [
  {
    id: 'sustantivo',
    nombre: 'El sustantivo',
    fuertes: [/sustantivo/],
    preguntas: [
      {
        p: 'El sustantivo es la palabra que nombra:',
        o: ['Personas, animales y cosas', 'Acciones', 'Colores'],
        r: 'Personas, animales y cosas',
      },
      { p: '¿Cuál es un sustantivo?', o: ['Mesa', 'Correr', 'Bonito'], r: 'Mesa' },
      { p: '«Bolivia» es un sustantivo:', o: ['Propio', 'Común', 'De acción'], r: 'Propio' },
      {
        p: 'Los sustantivos propios se escriben con:',
        o: ['Mayúscula', 'Minúscula', 'Números'],
        r: 'Mayúscula',
      },
      { p: 'El plural de «flor» es:', o: ['Flores', 'Flors', 'Flore'], r: 'Flores' },
      { p: '«Perro» es un sustantivo:', o: ['Común', 'Propio', 'Verbo'], r: 'Común' },
    ],
  },
  {
    id: 'oracion',
    nombre: 'La oración',
    fuertes: [/oracion/],
    preguntas: [
      { p: '«La niña canta.» ¿Quién canta?', o: ['La niña', 'El niño', 'Nadie'], r: 'La niña' },
      { p: '«El perro ladra.» ¿Qué hace el perro?', o: ['Ladra', 'Duerme', 'Come'], r: 'Ladra' },
      {
        p: 'Ordena: «come / Ana / pan»',
        o: ['Ana come pan.', 'pan Ana come', 'come pan Ana'],
        r: 'Ana come pan.',
      },
      {
        p: 'Una oración tiene:',
        o: ['Sentido completo', 'Una sola letra', 'Sólo números'],
        r: 'Sentido completo',
      },
      { p: '¿Qué signos lleva una pregunta?', o: ['¿ ?', '¡ !', '. .'], r: '¿ ?' },
      {
        p: '¿Qué signos lleva una oración que expresa alegría o sorpresa?',
        o: ['¡ !', '¿ ?', ', ,'],
        r: '¡ !',
      },
    ],
  },
  {
    id: 'acento',
    nombre: 'El acento',
    fuertes: [/acento/],
    preguntas: [
      { p: 'En «ca-MI-sa», la sílaba más fuerte es:', o: ['mi', 'ca', 'sa'], r: 'mi' },
      { p: 'En «ár-bol», la sílaba más fuerte es:', o: ['ár', 'bol', 'Ninguna'], r: 'ár' },
      {
        p: 'La sílaba que suena más fuerte se llama sílaba:',
        o: ['Tónica', 'Átona', 'Larga'],
        r: 'Tónica',
      },
      { p: '¿Qué palabra lleva tilde?', o: ['Café', 'Casa', 'Mesa'], r: 'Café' },
      { p: 'En «pe-LO-ta», la sílaba tónica es:', o: ['lo', 'pe', 'ta'], r: 'lo' },
      {
        p: 'La tilde es una rayita que va sobre una:',
        o: ['Vocal', 'Consonante', 'Coma'],
        r: 'Vocal',
      },
    ],
  },
  {
    id: 'invitacion',
    nombre: 'La invitación',
    fuertes: [/invitacion/],
    preguntas: [
      {
        p: 'Una invitación sirve para:',
        o: ['Invitar a alguien a un evento', 'Contar un cuento', 'Dar una receta'],
        r: 'Invitar a alguien a un evento',
      },
      {
        p: 'Una invitación debe decir:',
        o: ['Día, hora y lugar', 'Sólo un dibujo', 'Una adivinanza'],
        r: 'Día, hora y lugar',
      },
      {
        p: '«Te invito a mi cumpleaños el sábado a las 3.» ¿Qué día es?',
        o: ['Sábado', 'Lunes', 'Domingo'],
        r: 'Sábado',
      },
      {
        p: 'En la invitación del cumpleaños, ¿a qué hora es la fiesta?',
        o: ['A las 3', 'A las 8', 'A las 12'],
        r: 'A las 3',
      },
      {
        p: 'Al final de una invitación va:',
        o: ['Quién invita', 'Una pregunta', 'Un precio'],
        r: 'Quién invita',
      },
      {
        p: 'Una invitación se escribe con:',
        o: ['Letra clara y amable', 'Letra que no se entiende', 'Insultos'],
        r: 'Letra clara y amable',
      },
    ],
  },
  {
    id: 'historieta-dialogo',
    nombre: 'La historieta y el diálogo',
    fuertes: [/historieta/, /dialogo/],
    preguntas: [
      {
        p: 'En una historieta, lo que dicen los personajes va en:',
        o: ['Globos', 'El título', 'La portada'],
        r: 'Globos',
      },
      {
        p: 'Una historieta se cuenta con:',
        o: ['Dibujos y textos cortos', 'Sólo números', 'Sólo letras sin dibujos'],
        r: 'Dibujos y textos cortos',
      },
      {
        p: 'Cada cuadro de la historieta se llama:',
        o: ['Viñeta', 'Página', 'Párrafo'],
        r: 'Viñeta',
      },
      {
        p: 'Un diálogo es una conversación entre:',
        o: ['Dos o más personas', 'Una sola persona', 'Nadie'],
        r: 'Dos o más personas',
      },
      {
        p: 'En un diálogo, para que todos entiendan, hay que:',
        o: ['Esperar mi turno para hablar', 'Hablar todos a la vez', 'Gritar'],
        r: 'Esperar mi turno para hablar',
      },
      {
        p: 'En el diálogo escrito, antes de lo que dice cada uno va una:',
        o: ['Raya', 'Coma', 'Tilde'],
        r: 'Raya',
      },
    ],
  },
  {
    id: 'descriptivo',
    nombre: 'Textos descriptivos',
    fuertes: [/descriptivo/],
    preguntas: [
      {
        p: 'Describir es decir:',
        o: ['Cómo es algo o alguien', 'Qué hora es', 'Cuánto cuesta'],
        r: 'Cómo es algo o alguien',
      },
      {
        p: '«Mi gato es negro, pequeño y juguetón.» ¿Cómo es el gato?',
        o: ['Negro y pequeño', 'Blanco y grande', 'Gris y flojo'],
        r: 'Negro y pequeño',
      },
      {
        p: 'Las palabras que dicen cómo es algo, como «alto» o «rojo», son:',
        o: ['Adjetivos', 'Verbos', 'Números'],
        r: 'Adjetivos',
      },
      { p: '¿Qué palabra describe?', o: ['Suave', 'Saltar', 'Mesa'], r: 'Suave' },
      {
        p: 'Para describir a una persona digo su:',
        o: ['Pelo, ojos y forma de ser', 'Número de teléfono', 'Precio'],
        r: 'Pelo, ojos y forma de ser',
      },
      {
        p: '«La llama tiene lana suave y cuello largo.» ¿Qué tiene largo?',
        o: ['El cuello', 'Las orejas', 'La cola'],
        r: 'El cuello',
      },
    ],
  },
  {
    id: 'argumentativo',
    nombre: 'Textos argumentativos',
    fuertes: [/argumentativo/],
    preguntas: [
      {
        p: 'Dar una opinión es decir:',
        o: ['Lo que yo pienso', 'Un número', 'Una receta'],
        r: 'Lo que yo pienso',
      },
      {
        p: '«Me gusta el recreo porque juego con mis amigos.» ¿Por qué le gusta?',
        o: ['Porque juega con sus amigos', 'Porque come', 'Porque duerme'],
        r: 'Porque juega con sus amigos',
      },
      {
        p: 'Para dar una razón usamos la palabra:',
        o: ['Porque', 'Había una vez', 'Fin'],
        r: 'Porque',
      },
      {
        p: '¿Cuál es una opinión?',
        o: ['Creo que el verde es el color más bonito', 'El sol sale de día', 'Tengo dos manos'],
        r: 'Creo que el verde es el color más bonito',
      },
      {
        p: 'Si no estoy de acuerdo con un compañero, debo:',
        o: ['Decirlo con respeto', 'Insultarlo', 'Pegarle'],
        r: 'Decirlo con respeto',
      },
      {
        p: '«Debemos cuidar el agua porque sin ella no hay vida.» ¿Qué debemos cuidar?',
        o: ['El agua', 'El fuego', 'La basura'],
        r: 'El agua',
      },
    ],
  },
  {
    id: 'informativo',
    nombre: 'Textos informativos',
    fuertes: [/informativo/],
    preguntas: [
      {
        p: 'Un texto informativo nos cuenta:',
        o: ['Algo que pasó o un dato real', 'Un cuento de hadas', 'Una adivinanza'],
        r: 'Algo que pasó o un dato real',
      },
      {
        p: '¿Dónde leemos noticias?',
        o: ['En el periódico', 'En un recetario', 'En un cancionero'],
        r: 'En el periódico',
      },
      {
        p: 'Un aviso de la escuela dice:',
        o: ['Qué va a pasar y cuándo', 'Un chiste', 'Un poema'],
        r: 'Qué va a pasar y cuándo',
      },
      {
        p: '«Mañana no hay clases por la lluvia.» ¿Por qué no hay clases?',
        o: ['Por la lluvia', 'Por una fiesta', 'Por el sol'],
        r: 'Por la lluvia',
      },
      {
        p: 'El título de una noticia está:',
        o: ['Arriba, con letras grandes', 'Al final', 'Escondido'],
        r: 'Arriba, con letras grandes',
      },
      {
        p: 'Un afiche sirve para:',
        o: ['Informar o invitar a mucha gente', 'Escribir un diario secreto', 'Hacer cuentas'],
        r: 'Informar o invitar a mucha gente',
      },
    ],
  },
  {
    id: 'poesia',
    nombre: 'La poesía',
    fuertes: [/poesia/, /poema/],
    preguntas: [
      { p: 'Cada línea de una poesía se llama:', o: ['Verso', 'Párrafo', 'Título'], r: 'Verso' },
      { p: 'Un grupo de versos forma una:', o: ['Estrofa', 'Oración', 'Página'], r: 'Estrofa' },
      { p: 'Cuando dos versos terminan igual, tienen:', o: ['Rima', 'Tilde', 'Coma'], r: 'Rima' },
      { p: '¿Qué palabra rima con «corazón»?', o: ['Canción', 'Mesa', 'Árbol'], r: 'Canción' },
      {
        p: 'Al recitar una poesía debemos hablar:',
        o: ['Claro y con sentimiento', 'Muy bajito', 'Corriendo'],
        r: 'Claro y con sentimiento',
      },
      {
        p: 'La persona que escribe poesías se llama:',
        o: ['Poeta', 'Cocinero', 'Doctor'],
        r: 'Poeta',
      },
    ],
  },
  {
    id: 'cuento-leyenda',
    nombre: 'El cuento y la leyenda',
    fuertes: [/el cuento/, /leyenda/],
    preguntas: [
      {
        p: 'Las partes del cuento son inicio, nudo y:',
        o: ['Desenlace', 'Título', 'Dibujo'],
        r: 'Desenlace',
      },
      {
        p: 'En el nudo del cuento pasa:',
        o: ['El problema', 'El final feliz', 'El título'],
        r: 'El problema',
      },
      {
        p: 'Una leyenda cuenta:',
        o: ['Una historia antigua de un lugar', 'Cómo hacer una torta', 'Una noticia de hoy'],
        r: 'Una historia antigua de un lugar',
      },
      {
        p: 'Las leyendas se contaban de padres a hijos:',
        o: ['Hablando', 'Por celular', 'Por correo'],
        r: 'Hablando',
      },
      {
        p: 'Una leyenda boliviana es la del:',
        o: ['Ekeko', 'Lobo feroz', 'Gato con botas'],
        r: 'Ekeko',
      },
      {
        p: 'Los cuentos son historias:',
        o: ['Inventadas', 'Que pasaron ayer en el barrio', 'De precios'],
        r: 'Inventadas',
      },
    ],
  },
  {
    id: 'autobiografia',
    nombre: 'La autobiografía',
    fuertes: [/autobiografia/],
    preguntas: [
      {
        p: 'En una autobiografía escribo sobre:',
        o: ['Mi propia vida', 'La vida de un animal', 'Un invento'],
        r: 'Mi propia vida',
      },
      { p: 'Una autobiografía se escribe con la palabra:', o: ['Yo', 'Ellos', 'Ustedes'], r: 'Yo' },
      {
        p: 'En mi autobiografía puedo contar:',
        o: ['Dónde nací y qué me gusta', 'El precio del pan', 'Una receta'],
        r: 'Dónde nací y qué me gusta',
      },
      {
        p: '«Nací en Oruro en 2019.» ¿Dónde nació?',
        o: ['En Oruro', 'En Tarija', 'En Pando'],
        r: 'En Oruro',
      },
      {
        p: 'Los hechos de una autobiografía se cuentan en orden de:',
        o: ['Tiempo', 'Tamaño', 'Color'],
        r: 'Tiempo',
      },
      {
        p: 'Una foto de cuando era bebé sirve para:',
        o: ['Acompañar mi autobiografía', 'Una receta', 'Un afiche de venta'],
        r: 'Acompañar mi autobiografía',
      },
    ],
  },
  {
    id: 'instructivo',
    nombre: 'Textos instructivos',
    fuertes: [/instructivo/],
    preguntas: [
      {
        p: 'Un texto instructivo enseña a:',
        o: ['Hacer algo paso a paso', 'Contar un cuento', 'Opinar'],
        r: 'Hacer algo paso a paso',
      },
      {
        p: 'Una receta tiene ingredientes y:',
        o: ['Preparación', 'Personajes', 'Rimas'],
        r: 'Preparación',
      },
      {
        p: 'Los pasos de una receta van:',
        o: ['En orden', 'Desordenados', 'Al revés'],
        r: 'En orden',
      },
      {
        p: 'Palabras que ordenan los pasos son:',
        o: ['Primero, luego, al final', 'Había una vez', 'Colorín colorado'],
        r: 'Primero, luego, al final',
      },
      {
        p: '«Mezcla la harina con el agua.» ¿Qué se mezcla con el agua?',
        o: ['La harina', 'El azúcar', 'La sal'],
        r: 'La harina',
      },
      {
        p: 'Las instrucciones de un juego dicen:',
        o: ['Cómo se juega', 'Quién lo inventó sólo', 'Cuánto pesa'],
        r: 'Cómo se juega',
      },
    ],
  },
]

export const COMUNICACION_3 = [
  {
    id: 'comunicacion',
    nombre: 'La comunicación verbal y no verbal',
    fuertes: [/comunicacion verbal/, /no verbal/],
    preguntas: [
      {
        p: 'La comunicación verbal usa:',
        o: ['Palabras', 'Sólo gestos', 'Sólo colores'],
        r: 'Palabras',
      },
      {
        p: 'Un semáforo es comunicación:',
        o: ['No verbal', 'Verbal escrita', 'Oral'],
        r: 'No verbal',
      },
      {
        p: 'Levantar el pulgar para decir «bien» es comunicación:',
        o: ['No verbal', 'Verbal', 'Escrita'],
        r: 'No verbal',
      },
      {
        p: 'En la comunicación, quien envía el mensaje es el:',
        o: ['Emisor', 'Receptor', 'Canal'],
        r: 'Emisor',
      },
      { p: 'Quien recibe el mensaje es el:', o: ['Receptor', 'Emisor', 'Código'], r: 'Receptor' },
      { p: 'Una carta es comunicación verbal:', o: ['Escrita', 'Oral', 'No verbal'], r: 'Escrita' },
    ],
  },
  {
    id: 'cuento-anecdota',
    nombre: 'El cuento y la anécdota',
    fuertes: [/el cuento/, /anecdota/],
    preguntas: [
      {
        p: 'Una anécdota cuenta:',
        o: ['Algo real y curioso que nos pasó', 'Un invento', 'Una receta'],
        r: 'Algo real y curioso que nos pasó',
      },
      {
        p: 'La diferencia entre cuento y anécdota es que la anécdota:',
        o: ['Pasó de verdad', 'Tiene dragones', 'No tiene personajes'],
        r: 'Pasó de verdad',
      },
      {
        p: 'Las partes del cuento son:',
        o: ['Inicio, nudo y desenlace', 'Título y precio', 'Versos y estrofas'],
        r: 'Inicio, nudo y desenlace',
      },
      {
        p: 'El lugar donde pasa el cuento se llama:',
        o: ['Escenario', 'Personaje', 'Final'],
        r: 'Escenario',
      },
      {
        p: 'El personaje más importante del cuento es el:',
        o: ['Protagonista', 'Lector', 'Título'],
        r: 'Protagonista',
      },
      { p: 'Una anécdota se cuenta en tiempo:', o: ['Pasado', 'Futuro', 'Ninguno'], r: 'Pasado' },
    ],
  },
  {
    id: 'oral',
    nombre: 'La exposición y el lenguaje oral',
    fuertes: [/la exposicion/, /el lenguaje/],
    preguntas: [
      {
        p: 'Antes de una exposición debo:',
        o: ['Preparar el tema', 'Improvisar todo', 'No leer nada'],
        r: 'Preparar el tema',
      },
      { p: 'Al exponer debo mirar a:', o: ['El público', 'El piso', 'La pared'], r: 'El público' },
      {
        p: 'Un apoyo para la exposición es un:',
        o: ['Papelógrafo con dibujos', 'Celular con juegos', 'Caramelo'],
        r: 'Papelógrafo con dibujos',
      },
      {
        p: 'Al exponer, el volumen de la voz debe ser:',
        o: ['Claro para que todos oigan', 'Muy bajo', 'Gritando'],
        r: 'Claro para que todos oigan',
      },
      { p: 'El lenguaje sirve para:', o: ['Comunicarnos', 'Pelear', 'Nada'], r: 'Comunicarnos' },
      {
        p: 'Al terminar la exposición, el público puede:',
        o: ['Hacer preguntas', 'Irse corriendo', 'Gritar'],
        r: 'Hacer preguntas',
      },
    ],
  },
  {
    id: 'instructivo',
    nombre: 'Textos instructivos',
    fuertes: [/instructivo/],
    preguntas: [
      {
        p: 'Los verbos de un instructivo suelen dar órdenes, como:',
        o: ['Corta, mezcla, pega', 'Corrió, comió', 'Había, era'],
        r: 'Corta, mezcla, pega',
      },
      {
        p: 'En un instructivo, la lista de lo que se necesita se llama:',
        o: ['Materiales', 'Personajes', 'Estrofas'],
        r: 'Materiales',
      },
      {
        p: 'Los pasos de un instructivo suelen ir:',
        o: ['Numerados', 'Sin orden', 'En verso'],
        r: 'Numerados',
      },
      {
        p: 'Un manual para armar un juguete es un texto:',
        o: ['Instructivo', 'Narrativo', 'Poético'],
        r: 'Instructivo',
      },
      {
        p: 'Si me salto un paso de la receta:',
        o: ['Puede salir mal', 'Sale mejor', 'No importa'],
        r: 'Puede salir mal',
      },
      {
        p: 'Los dibujos de un instructivo sirven para:',
        o: ['Entender mejor los pasos', 'Adornar sólo', 'Nada'],
        r: 'Entender mejor los pasos',
      },
    ],
  },
  {
    id: 'historieta',
    nombre: 'La historieta',
    fuertes: [/historieta/],
    preguntas: [
      {
        p: 'Cada cuadro de una historieta se llama:',
        o: ['Viñeta', 'Estrofa', 'Párrafo'],
        r: 'Viñeta',
      },
      {
        p: 'Un globo con forma de nube indica que el personaje:',
        o: ['Piensa', 'Grita', 'Duerme'],
        r: 'Piensa',
      },
      {
        p: 'Palabras como «¡PUM!» o «¡CRASH!» son:',
        o: ['Onomatopeyas', 'Sustantivos', 'Adjetivos'],
        r: 'Onomatopeyas',
      },
      {
        p: 'Las viñetas se leen de:',
        o: ['Izquierda a derecha y de arriba abajo', 'Abajo a arriba', 'Derecha a izquierda'],
        r: 'Izquierda a derecha y de arriba abajo',
      },
      {
        p: 'Un globo con bordes en punta indica que el personaje:',
        o: ['Grita', 'Piensa', 'Susurra'],
        r: 'Grita',
      },
      {
        p: 'El texto en un recuadro que cuenta lo que pasa se llama:',
        o: ['Cartela', 'Globo', 'Onomatopeya'],
        r: 'Cartela',
      },
    ],
  },
  {
    id: 'literario',
    nombre: 'Textos literarios',
    fuertes: [/literario/],
    preguntas: [
      { p: 'Es un texto literario:', o: ['Un poema', 'Una factura', 'Un horario'], r: 'Un poema' },
      {
        p: 'Los textos literarios buscan:',
        o: ['Emocionar y hacer imaginar', 'Cobrar una deuda', 'Informar precios'],
        r: 'Emocionar y hacer imaginar',
      },
      { p: 'Una fábula termina con una:', o: ['Moraleja', 'Receta', 'Firma'], r: 'Moraleja' },
      {
        p: 'En las fábulas, los personajes suelen ser:',
        o: ['Animales que hablan', 'Números', 'Máquinas'],
        r: 'Animales que hablan',
      },
      {
        p: '«Tus ojos son dos luceros» es una:',
        o: ['Comparación poética', 'Noticia', 'Instrucción'],
        r: 'Comparación poética',
      },
      {
        p: 'Quien escribe un texto literario es el:',
        o: ['Autor', 'Lector', 'Editor de periódico'],
        r: 'Autor',
      },
    ],
  },
  {
    id: 'descriptivo',
    nombre: 'Textos descriptivos',
    fuertes: [/descriptivo/],
    preguntas: [
      {
        p: 'Describir a una persona por fuera es describir su aspecto:',
        o: ['Físico', 'De carácter', 'De precio'],
        r: 'Físico',
      },
      {
        p: '«Es generosa y alegre» describe su:',
        o: ['Carácter', 'Altura', 'Ropa'],
        r: 'Carácter',
      },
      {
        p: 'En «el río caudaloso», la palabra que describe es:',
        o: ['Caudaloso', 'El', 'Río'],
        r: 'Caudaloso',
      },
      {
        p: 'Para describir un lugar usamos los:',
        o: ['Cinco sentidos', 'Números', 'Verbos en futuro'],
        r: 'Cinco sentidos',
      },
      {
        p: 'Los adjetivos deben concordar con el sustantivo; lo correcto es:',
        o: ['Las casas blancas', 'Las casas blanco', 'La casas blanca'],
        r: 'Las casas blancas',
      },
      {
        p: 'Un texto descriptivo responde a la pregunta:',
        o: ['¿Cómo es?', '¿Cuánto cuesta?', '¿Qué hora es?'],
        r: '¿Cómo es?',
      },
    ],
  },
  {
    id: 'leyenda-mito',
    nombre: 'La leyenda y el mito',
    fuertes: [/leyenda/, /el mito/],
    preguntas: [
      {
        p: 'Un mito explica, por ejemplo:',
        o: [
          'El origen del mundo o de algo natural',
          'Cómo hacer una torta',
          'El horario de clases',
        ],
        r: 'El origen del mundo o de algo natural',
      },
      {
        p: 'Los personajes de los mitos suelen ser:',
        o: ['Dioses y seres sobrenaturales', 'Sólo niños de hoy', 'Números'],
        r: 'Dioses y seres sobrenaturales',
      },
      {
        p: 'Una leyenda mezcla hechos reales con:',
        o: ['Hechos imaginarios', 'Recetas', 'Noticias'],
        r: 'Hechos imaginarios',
      },
      {
        p: 'La leyenda del Illimani cuenta el origen de:',
        o: ['Unas montañas', 'Un río del mar', 'Una fruta'],
        r: 'Unas montañas',
      },
      {
        p: 'Los mitos y leyendas se transmiten de generación en generación de forma:',
        o: ['Oral', 'Sólo por internet', 'Secreta'],
        r: 'Oral',
      },
      {
        p: 'El mito de Manco Kápac y Mama Ocllo cuenta que salieron del lago:',
        o: ['Titicaca', 'Poopó', 'Uru Uru'],
        r: 'Titicaca',
      },
    ],
  },
  {
    id: 'verbo',
    nombre: 'El verbo',
    fuertes: [/el verbo/],
    preguntas: [
      {
        p: 'El verbo es la palabra que indica:',
        o: ['Una acción', 'Un nombre', 'Un color'],
        r: 'Una acción',
      },
      { p: '¿Cuál es un verbo?', o: ['Saltar', 'Mesa', 'Azul'], r: 'Saltar' },
      {
        p: '«Ayer jugué fútbol.» El verbo está en tiempo:',
        o: ['Pasado', 'Presente', 'Futuro'],
        r: 'Pasado',
      },
      {
        p: '«Mañana viajaré a Sucre.» El verbo está en tiempo:',
        o: ['Futuro', 'Pasado', 'Presente'],
        r: 'Futuro',
      },
      { p: '«Yo como fruta.» El verbo es:', o: ['Como', 'Yo', 'Fruta'], r: 'Como' },
      {
        p: 'Los verbos en infinitivo terminan en:',
        o: ['-ar, -er, -ir', '-ado, -ido', '-mente'],
        r: '-ar, -er, -ir',
      },
    ],
  },
  {
    id: 'cientifico',
    nombre: 'El texto científico',
    fuertes: [/cientifico/],
    preguntas: [
      {
        p: 'Un texto científico explica:',
        o: ['Fenómenos de la naturaleza con datos', 'Un cuento de hadas', 'Una canción'],
        r: 'Fenómenos de la naturaleza con datos',
      },
      {
        p: 'Un texto científico usa un lenguaje:',
        o: ['Claro y preciso', 'Con rimas', 'Con insultos'],
        r: 'Claro y preciso',
      },
      {
        p: '«El agua hierve a 100 grados al nivel del mar.» Es un dato:',
        o: ['Científico', 'Inventado', 'Poético'],
        r: 'Científico',
      },
      {
        p: 'Los gráficos y tablas en un texto científico sirven para:',
        o: ['Mostrar los datos', 'Adornar sólo', 'Nada'],
        r: 'Mostrar los datos',
      },
      {
        p: 'Un experimento sirve para:',
        o: ['Comprobar una idea', 'Contar un chiste', 'Pintar'],
        r: 'Comprobar una idea',
      },
      {
        p: 'Un texto científico se encuentra en:',
        o: ['Una enciclopedia', 'Un cancionero', 'Un libro de chistes'],
        r: 'Una enciclopedia',
      },
    ],
  },
  {
    id: 'prevencion-violencia',
    nombre: 'Textos sobre la prevención de la violencia',
    fuertes: [/violencia/],
    preguntas: [
      {
        p: 'Un texto sobre prevención de la violencia busca:',
        o: ['Que vivamos sin violencia', 'Que haya peleas', 'Vender algo'],
        r: 'Que vivamos sin violencia',
      },
      {
        p: 'Si alguien me trata mal, debo:',
        o: ['Contarlo a un adulto de confianza', 'Callarme siempre', 'Tratarlo igual'],
        r: 'Contarlo a un adulto de confianza',
      },
      {
        p: 'Una forma de buen trato es:',
        o: ['Pedir por favor y dar las gracias', 'Poner apodos', 'Empujar'],
        r: 'Pedir por favor y dar las gracias',
      },
      {
        p: 'Un afiche contra la violencia lleva:',
        o: ['Un mensaje corto y una imagen', 'Una receta', 'Una lista de precios'],
        r: 'Un mensaje corto y una imagen',
      },
      {
        p: 'Burlarse siempre de un compañero es:',
        o: ['Violencia', 'Un juego bueno', 'Amistad'],
        r: 'Violencia',
      },
      {
        p: 'Para resolver un problema con un amigo es mejor:',
        o: ['Dialogar', 'Pelear', 'No hablarle nunca'],
        r: 'Dialogar',
      },
    ],
  },
  {
    id: 'oracion',
    nombre: 'La oración y sus clases',
    fuertes: [/oracion/],
    preguntas: [
      {
        p: 'Las partes de la oración son sujeto y:',
        o: ['Predicado', 'Título', 'Verso'],
        r: 'Predicado',
      },
      {
        p: '«Los niños juegan en el patio.» El sujeto es:',
        o: ['Los niños', 'Juegan', 'En el patio'],
        r: 'Los niños',
      },
      {
        p: '«¿Vienes mañana?» es una oración:',
        o: ['Interrogativa', 'Exclamativa', 'Enunciativa'],
        r: 'Interrogativa',
      },
      {
        p: '«¡Qué lindo día!» es una oración:',
        o: ['Exclamativa', 'Interrogativa', 'Enunciativa'],
        r: 'Exclamativa',
      },
      {
        p: '«Hoy llueve.» es una oración:',
        o: ['Enunciativa', 'Exclamativa', 'Interrogativa'],
        r: 'Enunciativa',
      },
      {
        p: '«No me gusta el frío.» es una oración enunciativa:',
        o: ['Negativa', 'Afirmativa', 'Interrogativa'],
        r: 'Negativa',
      },
    ],
  },
  {
    id: 'tilde',
    nombre: 'La tilde',
    fuertes: [/tilde/],
    preguntas: [
      {
        p: 'Las palabras agudas llevan la fuerza en la:',
        o: ['Última sílaba', 'Primera sílaba', 'Penúltima sílaba'],
        r: 'Última sílaba',
      },
      {
        p: 'Las agudas llevan tilde cuando terminan en:',
        o: ['N, S o vocal', 'R o L', 'Cualquier letra'],
        r: 'N, S o vocal',
      },
      { p: '¿Qué palabra está bien escrita?', o: ['Canción', 'Cancion', 'Cáncion'], r: 'Canción' },
      { p: '«Mesa» es una palabra:', o: ['Grave', 'Aguda', 'Esdrújula'], r: 'Grave' },
      {
        p: 'Las esdrújulas, como «pájaro», llevan tilde:',
        o: ['Siempre', 'Nunca', 'A veces'],
        r: 'Siempre',
      },
      { p: '¿Qué palabra es esdrújula?', o: ['Música', 'Camión', 'Árbol'], r: 'Música' },
    ],
  },
  {
    id: 'carta',
    nombre: 'La carta',
    fuertes: [/la carta/],
    preguntas: [
      {
        p: 'Las partes de la carta son lugar y fecha, saludo, cuerpo, despedida y:',
        o: ['Firma', 'Moraleja', 'Estrofa'],
        r: 'Firma',
      },
      { p: '«Querida abuelita:» es el:', o: ['Saludo', 'Cuerpo', 'Despedida'], r: 'Saludo' },
      {
        p: 'En el cuerpo de la carta va:',
        o: ['El mensaje', 'La firma', 'La fecha'],
        r: 'El mensaje',
      },
      {
        p: '«Con cariño, tu nieta Rosa» es la:',
        o: ['Despedida', 'Fecha', 'Saludo'],
        r: 'Despedida',
      },
      {
        p: '«Cochabamba, 10 de mayo de 2026» es el lugar y la:',
        o: ['Fecha', 'Firma', 'Despedida'],
        r: 'Fecha',
      },
      {
        p: 'La persona que recibe la carta es el:',
        o: ['Destinatario', 'Remitente', 'Cartero'],
        r: 'Destinatario',
      },
    ],
  },
]
