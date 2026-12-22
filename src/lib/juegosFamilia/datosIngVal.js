/**
 * Inglés (ing) y Valores, espiritualidades y religiones (val), 1.° a 6.° de
 * Primaria (plan SZrj9jA92GR7nicALkkXLL). Moldes: ver ciencias.js.
 *
 * Inglés: Lengua Extranjera de Comunicación y Lenguajes, Planes y Programas
 * 2023. Las palabras se oyen con la voz del celular en inglés.
 * Valores: ritos, creencias y lugares sagrados se describen y comparan, nunca
 * se dice cuál es mejor.
 */
const hacer = (grado, area) => (id, emoji, nombre, molde, consigna, data) => ({
  id: `${id}-${grado}`,
  grado,
  area,
  emoji,
  nombre,
  molde,
  consigna,
  data,
})

const escucha = (pares, pregunta) => ({ lang: 'en-US', pares, pregunta })
const QUIERE_DECIR = '¿Qué quiere decir «{a}»?'

// ═══════════════════════════════ INGLÉS ═════════════════════════════════════
const i1 = hacer(1, 'ing')
const ING_1 = [
  i1('hello-kusi', '👋', 'Hello, Kusi', 'parejas', 'Los saludos en inglés.', {
    pregunta: QUIERE_DECIR,
    pares:
      'Hello=Hola|Good morning=Buenos días|Good night=Buenas noches|Goodbye=Adiós|Thank you=Gracias|Please=Por favor',
  }),
  i1(
    'count',
    '🔢',
    'Count with Kusi',
    'escucha',
    'Escucha el número en inglés y tócalo.',
    escucha(
      '1=one|2=two|3=three|5=five|7=seven|10=ten|12=twelve|15=fifteen|20=twenty',
      '¿Qué número escuchaste?',
    ),
  ),
  i1(
    'colores',
    '🎨',
    'Colores en inglés',
    'escucha',
    'Escucha el color y toca el que es.',
    escucha(
      '🔴=red|🔵=blue|🟡=yellow|🟢=green|🟠=orange|🟣=purple|⚫=black|⚪=white|🟤=brown',
      '¿Qué color escuchaste?',
    ),
  ),
  i1('simon', '🙆', 'Simon says', 'reto', 'Un juego para hacer en familia, de pie.', {
    pasos:
      'La mamá o el papá da órdenes en inglés: «stand up», «sit down», «jump», «clap your hands», «touch your head».|Si empieza con «Simon says…», el niño lo hace.|Si NO dice «Simon says», el niño se queda quieto.|Jueguen diez órdenes y después cambien: ahora el niño da las órdenes.',
    papa: 'Fíjese si entiende stand up, sit down, jump y clap.',
  }),
  i1('familia', '👨‍👩‍👧', 'The family', 'parejas', 'La familia en inglés.', {
    pregunta: QUIERE_DECIR,
    pares:
      'mother=mamá|father=papá|sister=hermana|brother=hermano|grandmother=abuela|grandfather=abuelo|baby=bebé',
  }),
  i1(
    'utiles',
    '✏️',
    'School things',
    'escucha',
    'Escucha y toca el útil de la escuela.',
    escucha('✏️=pencil|📕=book|🎒=bag|✂️=scissors|📏=ruler|🖍️=crayon|📓=notebook'),
  ),
  i1(
    'touch-nose',
    '👃',
    'Touch your nose',
    'escucha',
    'Escucha la parte del cuerpo y tócala.',
    escucha('👃=nose|👀=eyes|👂=ears|👄=mouth|✋=hand|🦶=foot|🦵=leg|💪=arm'),
  ),
  i1('canasta-frutas', '🧺', 'La canasta de frutas', 'canastas', '¿Es una fruta o un animal?', {
    pregunta: '¿«{a}» es fruta o animal?',
    grupos: {
      '🍎 Fruit (fruta)': 'apple|banana|orange|grapes|pineapple|strawberry',
      '🐾 Animal': 'dog|cat|bird|fish|llama|horse',
    },
  }),
  i1(
    'animals',
    '🐶',
    'Animals',
    'escucha',
    'Escucha el animal y tócalo.',
    escucha('🐶=dog|🐱=cat|🐦=bird|🐟=fish|🦙=llama|🐴=horse|🐮=cow'),
  ),
]

const i2 = hacer(2, 'ing')
const ING_2 = [
  i2('my-name', '🙋', 'My name is…', 'reto', 'Preséntate en inglés frente a tu familia.', {
    pasos:
      'Párate frente a tu familia.|Di: «Hello! My name is …»|Di: «I am … years old.»|Di: «I am from Bolivia.»|Termina con: «Nice to meet you!»',
    papa: 'Escuche si dice su nombre y su edad en inglés. Después preséntese usted también.',
  }),
  i2('food', '🍞', 'Food in English', 'parejas', 'Las comidas en inglés.', {
    pregunta: QUIERE_DECIR,
    pares:
      'bread=pan|water=agua|milk=leche|egg=huevo|rice=arroz|soup=sopa|chicken=pollo|cheese=queso',
  }),
  i2(
    'count',
    '🔢',
    'Count to 30',
    'escucha',
    'Escucha el número en inglés y tócalo.',
    escucha(
      '11=eleven|13=thirteen|16=sixteen|19=nineteen|21=twenty-one|24=twenty-four|27=twenty-seven|30=thirty',
      '¿Qué número escuchaste?',
    ),
  ),
  i2(
    'spell',
    '🔤',
    'Spell it',
    'escucha',
    'Escucha la letra en inglés y tócala.',
    escucha('A=A|E=E|I=I|G=G|J=J|H=H|R=R|Y=Y|W=W', '¿Qué letra escuchaste?'),
  ),
  i2(
    'shapes',
    '🔺',
    'Shapes',
    'escucha',
    'Escucha la figura y tócala.',
    escucha('⚪=circle|🟦=square|🔺=triangle|⭐=star|❤️=heart|🔷=diamond'),
  ),
  i2(
    'farm-jungle',
    '🐄',
    'Farm or jungle?',
    'canastas',
    '¿Este animal vive en la granja o en la selva?',
    {
      pregunta: '¿Dónde vive «{a}»?',
      grupos: {
        '🐄 Farm (granja)': 'cow|pig|hen|sheep|horse|duck',
        '🌴 Jungle (selva)': 'monkey|jaguar|parrot|snake|crocodile|toucan',
      },
    },
  ),
  i2('a-an', '🍏', 'A or an?', 'canastas', 'Antes de vocal va «an»; antes de consonante, «a».', {
    pregunta: '¿«a» o «an»? ___ {a}',
    grupos: {
      a: 'dog|cat|banana|book|house|pencil',
      an: 'apple|orange|egg|elephant|umbrella|ant',
    },
  }),
  i2(
    'run-jump',
    '🏃',
    'Run, jump, dance',
    'escucha',
    'Escucha la acción y tócala. ¡Después hazla!',
    escucha('🏃=run|🦘=jump|💃=dance|🏊=swim|🚶=walk|😴=sleep|🎤=sing'),
  ),
]

const i3 = hacer(3, 'ing')
const ING_3 = [
  i3('dress-kusi', '👕', 'Dress Kusi', 'dibujo', 'Viste a Kusi: pon cada prenda en inglés.', {
    titulo: 'La ropa de Kusi',
    pregunta: '¿Cómo se dice en inglés?',
    partes:
      '👕 polera=T-shirt|👖 pantalón=pants|👟 zapatillas=sneakers|🧢 gorra=cap|🧥 chamarra=jacket|🧦 medias=socks|👗 vestido=dress',
  }),
  i3(
    'count',
    '🔢',
    'Count to 50',
    'escucha',
    'Escucha el número en inglés y tócalo.',
    escucha(
      '30=thirty|32=thirty-two|35=thirty-five|40=forty|43=forty-three|46=forty-six|48=forty-eight|50=fifty',
      '¿Qué número escuchaste?',
    ),
  ),
  i3(
    'where-cat',
    '🐱',
    'Where is the cat?',
    'quehacer',
    'on = sobre · in = dentro de · under = debajo de',
    {
      pregunta: '¿Qué palabra va?',
      casos: [
        ['The cat is ___ the table. (sobre)', 'on', 'in', 'under'],
        ['The cat is ___ the box. (dentro de)', 'in', 'on', 'under'],
        ['The cat is ___ the bed. (debajo de)', 'under', 'on', 'in'],
        ['The ball is ___ the chair. (debajo de)', 'under', 'in', 'on'],
        ['The book is ___ the bag. (dentro de)', 'in', 'under', 'on'],
        ['The cup is ___ the table. (sobre)', 'on', 'under', 'in'],
      ],
    },
  ),
  i3(
    'house',
    '🏠',
    'My house',
    'escucha',
    'Escucha la parte de la casa y tócala.',
    escucha('🛏️=bedroom|🍳=kitchen|🛁=bathroom|🛋️=living room|🌳=garden|🚪=door|🪟=window'),
  ),
  i3('what-time', '🕒', 'What time is it?', 'parejas', '¿Qué hora marca el reloj?', {
    pregunta: 'What time is it? {a}',
    pares:
      "🕐=one o'clock|🕒=three o'clock|🕕=six o'clock|🕘=nine o'clock|🕛=twelve o'clock|🕜=half past one|🕞=half past three",
  }),
  i3(
    'school',
    '🏫',
    'My school',
    'escucha',
    'Escucha y toca lo que hay en la escuela.',
    escucha('👩‍🏫=teacher|🏫=school|🪑=chair|📚=books|🖊️=pen|⚽=ball|🔔=bell'),
  ),
]

const i4 = hacer(4, 'ing')
const ING_4 = [
  i4('to-be', '🙂', 'I am, you are', 'canastas', 'El verbo «to be»: am, is o are.', {
    pregunta: '¿Qué va? «{a} ___ happy»',
    grupos: {
      am: 'I',
      is: 'he|she|it|Kusi|my mother',
      are: 'you|we|they|my friends',
    },
  }),
  i4('can-fly', '🐦', 'Can a bird fly?', 'canastas', 'Can = puede. ¿Sí puede o no puede?', {
    grupos: {
      '✅ Yes, it can':
        'Can a bird fly?|Can a fish swim?|Can a monkey climb?|Can a dog run?|Can a frog jump?',
      "❌ No, it can't":
        'Can a fish walk?|Can a cat fly?|Can a horse fly?|Can a tree run?|Can a cow climb a tree?',
    },
  }),
  i4('my-your', '👜', 'My or your?', 'parejas', 'Los posesivos en inglés.', {
    pregunta: '¿Cuál es el posesivo de «{a}»?',
    pares: 'I=my|you=your|he=his|she=her|we=our|they=their|it=its',
  }),
  i4('every-day', '⏰', 'Every day I…', 'parejas', 'Lo que hago cada día, en inglés.', {
    pregunta: QUIERE_DECIR,
    pares:
      'I wake up=me despierto|I brush my teeth=me cepillo los dientes|I have breakfast=tomo el desayuno|I go to school=voy a la escuela|I do my homework=hago mi tarea|I go to bed=me voy a dormir',
  }),
  i4(
    'weather',
    '🌦️',
    'Weather today',
    'escucha',
    'Escucha cómo está el tiempo y toca el dibujo.',
    escucha('☀️=sunny|🌧️=rainy|☁️=cloudy|💨=windy|❄️=snowy|⛈️=stormy'),
  ),
  i4('months', '🗓️', 'Months in order', 'linea', 'Ordena los meses y los días en inglés.', {
    lineas: [
      { titulo: 'January to June', pasos: 'January>February>March>April>May>June' },
      { titulo: 'July to December', pasos: 'July>August>September>October>November>December' },
      {
        titulo: 'The days of the week',
        pasos: 'Monday>Tuesday>Wednesday>Thursday>Friday>Saturday>Sunday',
      },
    ],
  }),
]

const i5 = hacer(5, 'ing')
const ING_5 = [
  i5(
    'this-that',
    '👉',
    'This or that?',
    'canastas',
    'this / these = aquí cerca · that / those = allá lejos',
    {
      grupos: {
        'this (uno, cerca)': 'un libro aquí, en mi mano|un lápiz aquí, en mi mesa',
        'that (uno, lejos)': 'una casa allá, lejos|un avión allá arriba',
        'these (varios, cerca)': 'unos lápices aquí, en mi mesa|unas manzanas aquí, en mi canasta',
        'those (varios, lejos)': 'unas montañas allá, lejos|unos pájaros allá, en el árbol',
      },
    },
  ),
  i5(
    'sports',
    '⚽',
    'Sports',
    'escucha',
    'Escucha el deporte y tócalo.',
    escucha(
      '⚽=football|🏀=basketball|🏐=volleyball|🏊=swimming|🚴=cycling|🎾=tennis|🏓=table tennis|♟️=chess',
    ),
  ),
  i5('market', '🛒', 'At the market', 'parejas', 'Comprar en el mercado, en inglés.', {
    pregunta: QUIERE_DECIR,
    pares:
      'How much is it?=¿Cuánto cuesta?|I want two apples, please.=Quiero dos manzanas, por favor.|Here you are.=Aquí tiene.|It is ten bolivianos.=Son diez bolivianos.|Do you have bread?=¿Tiene pan?|Thank you, goodbye!=¡Gracias, adiós!',
  }),
  i5('my-day', '🗓️', 'My day', 'linea', 'Ordena el día de Kusi.', {
    lineas: [
      {
        titulo: 'My day',
        pasos:
          'I wake up at six thirty.>I have breakfast.>I go to school.>I have lunch.>I do my homework.>I have dinner.>I go to bed.',
      },
    ],
  }),
  i5('yesterday', '⏪', 'Yesterday I…', 'parejas', 'El pasado de los verbos.', {
    pregunta: '¿Cuál es el pasado de «{a}»?',
    pares: 'play=played|go=went|eat=ate|see=saw|have=had|walk=walked|drink=drank|write=wrote',
  }),
  i5(
    'history',
    '📜',
    "Bolivia's history in English",
    'linea',
    'Ordena la historia de Bolivia, en inglés.',
    {
      lineas: [
        {
          titulo: 'Bolivia',
          pasos:
            'Tiwanaku culture>The Spanish arrive>Bolivia is born (1825)>The Chaco War (1932)>The new Constitution (2009)',
        },
      ],
    },
  ),
]

const i6 = hacer(6, 'ing')
const ING_6 = [
  i6(
    'museum',
    '🏛️',
    'At the museum',
    'escucha',
    'Escucha y toca lo que ves en el museo.',
    escucha('🦖=dinosaur|🗿=statue|🖼️=painting|👑=crown|⚔️=sword|🪙=coin|🗺️=map'),
  ),
  i6('going-to', '🔮', "I'm going to…", 'parejas', 'El futuro con «going to».', {
    pregunta: QUIERE_DECIR,
    pares:
      "I'm going to study.=Voy a estudiar.|She is going to travel.=Ella va a viajar.|We are going to play football.=Vamos a jugar fútbol.|They are going to eat.=Ellos van a comer.|It is going to rain.=Va a llover.|He is going to sleep.=Él va a dormir.",
  }),
  i6('wh', '❓', 'Who, what, where?', 'parejas', 'Las palabras para preguntar.', {
    pregunta: QUIERE_DECIR,
    pares:
      'Who?=¿Quién?|What?=¿Qué?|Where?=¿Dónde?|When?=¿Cuándo?|Why?=¿Por qué?|How?=¿Cómo?|How many?=¿Cuántos?',
  }),
  i6(
    'jobs',
    '👩‍⚕️',
    'Jobs',
    'escucha',
    'Escucha el oficio y tócalo.',
    escucha(
      '👩‍⚕️=doctor|👨‍🏫=teacher|👩‍🍳=cook|👨‍🚒=firefighter|👮=police officer|👩‍🌾=farmer|👨‍🔧=mechanic|👩‍🚀=astronaut',
    ),
  ),
  i6('was-were', '🕰️', 'Was or were?', 'canastas', 'El pasado de «to be».', {
    pregunta: '¿Qué va? «{a} ___ at home»',
    grupos: {
      was: 'I|he|she|it|Kusi',
      were: 'you|we|they|my parents',
    },
  }),
  i6('diary', '📔', 'My diary', 'linea', 'Ordena la página del diario.', {
    lineas: [
      {
        titulo: 'Dear diary',
        pasos:
          'Dear diary,>Today I woke up early.>Then I went to school with my friends.>After school, I played football.>In the evening, I did my homework.>Good night!',
      },
    ],
  }),
]

// ═══════════════════════════════ VALORES ════════════════════════════════════
const AYUDA_MUTUA = [
  [
    'Mi vecina me prestó su pelota ayer. Hoy ella necesita ayuda con sus bolsas.',
    'La ayudo: hoy por ti, mañana por mí.',
    'Sigo jugando.',
    'Le digo que no es mi problema.',
  ],
  [
    'Mi amigo me ayudó con la tarea de matemática.',
    'Lo ayudo cuando él lo necesita.',
    'Nunca más le hablo.',
    'Le pido que me haga toda la tarea.',
  ],
  [
    'La abuela cocinó para todos.',
    'Ayudo a lavar los platos.',
    'Me voy a jugar.',
    'Me quejo de la comida.',
  ],
  [
    'En la chacra del tío están cosechando.',
    'Voy con mi familia a ayudar.',
    'Me quedo viendo el celular.',
    'Me llevo papas sin ayudar.',
  ],
  [
    'Mi compañera compartió su merienda conmigo.',
    'Otro día comparto la mía.',
    'Escondo mi merienda siempre.',
    'Le pido más.',
  ],
  [
    'Mi hermano ordenó mis juguetes.',
    'Le doy las gracias y ordeno los suyos.',
    'Los vuelvo a tirar.',
    'No digo nada.',
  ],
]
const v1 = hacer(1, 'val')
const VAL_1 = [
  v1('respetuoso', '🙏', '¿Respetuoso o no?', 'canastas', '¿Esto es respetuoso?', {
    grupos: {
      '💚 Es respetuoso':
        'saludar al llegar|pedir «por favor»|esperar mi turno|escuchar al que habla|cuidar las cosas de los demás',
      '💔 No es respetuoso':
        'empujar en la fila|burlarse de otro|gritar a los abuelos|tomar cosas sin pedir|interrumpir al que habla',
    },
  }),
  v1('hoy-por-ti', '🤝', 'Hoy por ti, mañana por mí', 'quehacer', 'La reciprocidad: ¿qué harías?', {
    casos: AYUDA_MUTUA,
  }),
  v1('todos-jugamos', '🧑‍🤝‍🧑', 'Todos jugamos', 'quehacer', 'Nadie se queda afuera. ¿Qué harías?', {
    casos: [
      [
        'Un niño nuevo mira cómo jugamos.',
        'Lo invito a jugar.',
        'Le digo que se vaya.',
        'Hago como que no lo veo.',
      ],
      [
        'Una compañera usa silla de ruedas.',
        'Buscamos un juego en el que todos participen.',
        'Jugamos sin ella.',
        'Nos reímos de ella.',
      ],
      [
        'Un amigo habla poco castellano.',
        'Le hablo despacio y le enseño el juego.',
        'Me burlo de cómo habla.',
        'No le hablo.',
      ],
      [
        'Somos muchos y la pelota es una sola.',
        'Hacemos turnos.',
        'Juega solo el dueño.',
        'Peleamos por la pelota.',
      ],
      [
        'Una niña quiere jugar fútbol.',
        'Juega con nosotros, igual que todos.',
        'Le digo que es juego de varones.',
        'La dejo de arquera siempre.',
      ],
      [
        'Un compañero pierde siempre en el juego.',
        'Lo animo y le enseño.',
        'Le digo que es malo.',
        'No lo dejo jugar más.',
      ],
    ],
  }),
  v1('seguro-inseguro', '🏠', '¿Seguro o inseguro?', 'canastas', '¿Este lugar es seguro para ti?', {
    grupos: {
      '✅ Seguro':
        'mi casa con mi familia|el aula con la profe|la plaza con un adulto|la casa de mis abuelos',
      '⚠️ Inseguro':
        'la calle de noche y solo|la orilla del río crecido|el auto de un desconocido|un lote vacío, solo|el borde de la carretera',
    },
  }),
]

const v2 = hacer(2, 'val')
const VAL_2 = [
  v2(
    'en-casa',
    '🏠',
    '¿Quién ayuda en casa?',
    'canastas',
    'Varones y mujeres ayudamos igual. ¿Quién lo hace?',
    {
      pregunta: '¿Quién puede {a}?',
      grupos: {
        '👨‍👩‍👧 Todos: niñas, niños, papá y mamá':
          'cocinar|barrer|lavar los platos|cuidar al bebé|regar las plantas|tender la cama',
        '🧑 Solo una persona adulta':
          'prender la cocina a gas|manejar el auto|usar el cuchillo grande',
      },
    },
  ),
  v2(
    'elementos',
    '🔥',
    'Los cuatro elementos',
    'parejas',
    'Agradecemos a la Madre Tierra por lo que nos da.',
    {
      pregunta: '¿Qué nos da {a}?',
      pares:
        '💧 el agua=la vida y el riego de la chacra|🟫 la tierra=los alimentos|🔥 el fuego=cuece la comida|💨 el aire=lo que respiramos|☀️ el sol=la luz del día',
    },
  ),
  v2(
    'distintos',
    '🌈',
    'Distintos e iguales',
    'quehacer',
    'Somos de culturas distintas y valemos igual. ¿Qué harías?',
    {
      casos: [
        [
          'Una compañera habla quechua en su casa.',
          'Le pido que me enseñe unas palabras.',
          'Le digo que hable «bien».',
          'Me río cuando habla.',
        ],
        [
          'Un amigo vino del oriente y tiene otro acento.',
          'Le pregunto cómo es su tierra.',
          'Lo imito para burlarme.',
          'No le hablo.',
        ],
        [
          'Una niña lleva pollera a la escuela.',
          'La trato igual que a todos.',
          'Me burlo de su ropa.',
          'No me siento a su lado.',
        ],
        [
          'En la casa de mi amigo celebran otra fiesta.',
          'Le pregunto con respeto cómo la celebran.',
          'Le digo que su fiesta es fea.',
          'Me burlo de su familia.',
        ],
        [
          'Un compañero come otra comida en el recreo.',
          'Le pregunto qué es y si le gusta.',
          'Le digo que da asco.',
          'Le boto la comida.',
        ],
        [
          'Un nuevo compañero es de otro país.',
          'Le doy la bienvenida.',
          'Le digo que se vuelva a su país.',
          'Lo dejo solo.',
        ],
      ],
    },
  ),
  v2('enojo', '😤', 'Cuando me enojo', 'quehacer', 'Enojarse pasa. ¿Qué haces con el enojo?', {
    casos: [
      [
        'Mi hermano rompió mi dibujo.',
        'Respiro hondo y le digo cómo me siento.',
        'Rompo sus cosas.',
        'Le pego.',
      ],
      [
        'Perdí en el juego.',
        'Cuento hasta diez y felicito al que ganó.',
        'Pateo el juego.',
        'Grito que hicieron trampa.',
      ],
      [
        'No me dejan ver la tele.',
        'Pregunto con calma cuándo podré verla.',
        'Hago berrinche.',
        'Tiro el control.',
      ],
      [
        'Un amigo me empujó sin querer.',
        'Le digo que tenga cuidado.',
        'Lo empujo más fuerte.',
        'Lo insulto.',
      ],
      [
        'Estoy muy enojado y no sé qué hacer.',
        'Me alejo un rato y hablo con un adulto.',
        'Grito a todos.',
        'Rompo algo.',
      ],
      [
        'Me castigaron y me parece injusto.',
        'Cuando me calmo, lo converso con mi familia.',
        'Le grito a mamá.',
        'Me escapo.',
      ],
    ],
  }),
]

const v3 = hacer(3, 'val')
const VAL_3 = [
  v3(
    'acuerdos',
    '📋',
    'Los acuerdos del curso',
    'quehacer',
    'Hicimos acuerdos para convivir. ¿Qué harías?',
    {
      casos: [
        [
          'El acuerdo es levantar la mano para hablar.',
          'Levanto la mano y espero.',
          'Hablo cuando quiero.',
          'Grito para que me oigan.',
        ],
        [
          'El acuerdo es cuidar el material del curso.',
          'Devuelvo las tijeras a su lugar.',
          'Me las llevo a casa.',
          'Las rompo jugando.',
        ],
        [
          'Un compañero no cumple el acuerdo de no correr en el aula.',
          'Le recuerdo el acuerdo con respeto.',
          'Corro con él.',
          'Le pongo zancadilla.',
        ],
        [
          'Queremos cambiar un acuerdo.',
          'Lo conversamos y votamos todos.',
          'Lo cambio yo solo.',
          'Dejo de cumplirlo sin decir nada.',
        ],
        [
          'El acuerdo es que niñas y niños usan la cancha por igual.',
          'Respeto los turnos de todos.',
          'Solo juegan los varones.',
          'Solo juegan los más grandes.',
        ],
        [
          'Me olvidé de cumplir un acuerdo.',
          'Pido disculpas y lo arreglo.',
          'Echo la culpa a otro.',
          'Digo que el acuerdo es tonto.',
        ],
      ],
    },
  ),
  v3('fiestas', '🎊', 'Fiestas y ofrendas de mi tierra', 'parejas', '¿En qué mes se celebra?', {
    pregunta: '¿Cuándo se celebra {a}?',
    pares:
      '🌱 la ofrenda a la Pachamama=en agosto|🕯️ Todos Santos=el 1 y 2 de noviembre|🌄 el Año Nuevo Andino=el 21 de junio|🏺 la Alasita=el 24 de enero|✝️ la fiesta de la Cruz=el 3 de mayo|⭐ la Navidad=el 25 de diciembre',
  }),
  v3(
    'lugares-sagrados',
    '⛰️',
    'Lugares sagrados de Bolivia',
    'mapa',
    'Lugares de fe y de historia. ¿En qué departamento están?',
    {
      pregunta: '¿En qué departamento está {a}?',
      grupos: {
        'La Paz': 'Tiwanaku|la Isla del Sol|el santuario de Copacabana',
        Cochabamba: 'el santuario de Urkupiña, en Quillacollo',
        Oruro: 'el santuario del Socavón',
        Chuquisaca: 'la Virgen de Guadalupe, en Sucre',
        'Santa Cruz': 'el santuario de Cotoca',
        Tarija: 'el santuario de Chaguaya',
      },
    },
  ),
  v3('me-gusta', '🪞', 'Lo que me gusta de mí', 'reto', 'Un momento para quererte, en familia.', {
    pasos:
      'Mírate en el espejo.|Di tres cosas que te gustan de ti.|Di una cosa que haces bien.|Di algo que quieres aprender este año.',
    papa: 'Escúchelo sin corregir y dígale una cosa más que usted admira de su hija o hijo.',
  }),
]

const v4 = hacer(4, 'val')
const VAL_4 = [
  v4('respira', '🌬️', 'Respira y cuenta', 'quehacer', 'El autocontrol: ¿qué harías?', {
    casos: [
      [
        'Siento que voy a explotar de rabia.',
        'Respiro hondo cinco veces antes de hablar.',
        'Grito lo primero que pienso.',
        'Golpeo la mesa.',
      ],
      [
        'Quiero comerme todos los dulces de la fiesta.',
        'Como uno y guardo para los demás.',
        'Me como todos a escondidas.',
        'Lloro hasta que me den más.',
      ],
      [
        'Mi amigo me provoca para pelear.',
        'Me alejo y cuento hasta diez.',
        'Peleo.',
        'Lo provoco yo también.',
      ],
      [
        'Quiero seguir jugando pero ya es hora de la tarea.',
        'Apago el juego y hago la tarea.',
        'Sigo jugando hasta la noche.',
        'Miento que ya la hice.',
      ],
      [
        'Me pongo nervioso antes de exponer.',
        'Respiro despacio y empiezo con calma.',
        'Me escapo del aula.',
        'No digo nada y me siento.',
      ],
      [
        'Alguien dijo algo que me dolió.',
        'Le digo con calma que eso me dolió.',
        'Le digo algo peor.',
        'Me lo guardo y lo odio.',
      ],
    ],
  }),
  v4(
    'me-hace-bien',
    '🌿',
    '¿Me hace bien?',
    'canastas',
    'Cuerpo, mente y espíritu: ¿esto te hace bien?',
    {
      grupos: {
        '💚 Me hace bien':
          'dormir bien|leer un cuento|jugar afuera|abrazar a mi familia|comer frutas|ayudar a alguien',
        '💔 No me hace bien':
          'pasar horas en el celular|guardarme la rabia|comer comida chatarra todos los días|dormir muy tarde|burlarme de otros',
      },
    },
  ),
  v4('su-lugar', '🫂', 'Ponte en su lugar', 'quehacer', 'La empatía: ¿qué harías?', {
    casos: [
      [
        'Un compañero llora porque perdió a su mascota.',
        'Lo acompaño y lo escucho.',
        'Le digo que no es para tanto.',
        'Me río.',
      ],
      [
        'A una niña se le cayó la bandeja en el recreo.',
        'La ayudo a recoger.',
        'Grito «¡uyyy!» con todos.',
        'Pateo su comida.',
      ],
      [
        'Mi abuelo camina despacio.',
        'Camino a su ritmo.',
        'Lo apuro de mala manera.',
        'Lo dejo atrás.',
      ],
      [
        'Un compañero no entiende el ejercicio.',
        'Le explico con paciencia.',
        'Le digo que es tonto.',
        'No le hago caso.',
      ],
      [
        'Mi amiga no fue invitada al cumpleaños.',
        'Pienso cómo se siente y la acompaño.',
        'Le cuento todo lo bonito que fue.',
        'Me burlo de ella.',
      ],
      [
        'Mi mamá llegó muy cansada.',
        'La ayudo con la cena.',
        'Le pido que juegue conmigo ya.',
        'Hago desorden.',
      ],
    ],
  }),
]

const v5 = hacer(5, 'val')
const VAL_5 = [
  v5('justo', '⚖️', '¿Justo o no?', 'canastas', 'La justicia social: ¿esto es justo?', {
    grupos: {
      '⚖️ Es justo':
        'que todos los niños vayan a la escuela|que niñas y niños tengan las mismas oportunidades|repartir el trabajo del grupo por igual|que la rampa deje entrar a todos',
      '🚫 No es justo':
        'cobrar más a alguien por ser del campo|que solo algunos tengan agua en el barrio|dejar fuera a alguien por su apellido|pagar menos a una mujer por el mismo trabajo',
    },
  }),
  v5(
    'dualidad',
    '☯️',
    'Parejas del mundo andino',
    'parejas',
    'En el mundo andino todo tiene su par.',
    {
      pregunta: '¿Cuál es el par de {a}?',
      pares:
        '☀️ el día=la noche|🌞 el sol=la luna|👫 el chacha (varón)=la warmi (mujer)|⬆️ arriba (alax pacha)=abajo (manqha pacha)|🔥 el calor=el frío|🌌 el cielo=la tierra',
    },
  ),
  v5('ceremonias', '🎆', 'Ceremonias de Bolivia', 'mapa', '¿En qué departamento se celebra?', {
    pregunta: '¿Dónde se celebra {a}?',
    grupos: {
      'La Paz': 'el Año Nuevo Andino en Tiwanaku|la Alasita',
      Beni: 'la Ichapekene Piesta de San Ignacio de Moxos',
      Chuquisaca: 'el Pujllay de Tarabuco',
      Potosí: 'el Tinku del norte de Potosí',
      Cochabamba: 'la fiesta de Urkupiña',
      Oruro: 'el Carnaval de Oruro',
    },
  }),
  v5(
    'arreglemos',
    '🕊️',
    'Arreglemos el problema',
    'quehacer',
    'Resolver conflictos hablando: ¿qué harías?',
    {
      casos: [
        [
          'Dos amigos quieren usar la misma computadora.',
          'Proponemos turnos de diez minutos.',
          'Gana el más fuerte.',
          'La apagamos para que nadie la use.',
        ],
        [
          'El grupo no se pone de acuerdo en el tema del trabajo.',
          'Cada uno da su idea y votamos.',
          'Decide el que grita más.',
          'Cada uno hace un trabajo distinto.',
        ],
        [
          'Mi amiga dice que le robé su lápiz.',
          'Buscamos juntas con calma y lo aclaramos.',
          'La insulto.',
          'Le quito otra cosa.',
        ],
        [
          'Mis hermanos pelean por el control de la tele.',
          'Les propongo elegir un programa cada uno.',
          'Escondo el control.',
          'Me uno a la pelea.',
        ],
        [
          'Dos vecinos discuten por el agua del canal.',
          'Que hablen con la junta vecinal y repartan turnos.',
          'Que se peleen.',
          'Que uno tape el canal.',
        ],
        [
          'Me equivoqué y lastimé a un compañero.',
          'Le pido disculpas y lo ayudo.',
          'Digo que fue su culpa.',
          'Me escondo.',
        ],
      ],
    },
  ),
]

const v6 = hacer(6, 'val')
const VAL_6 = [
  v6(
    'ayni',
    '🤝',
    'Ayni, minka o faena',
    'canastas',
    'Valores de los pueblos: ¿qué forma de trabajo comunitario es?',
    {
      grupos: {
        '🤝 Ayni (hoy por ti, mañana por mí)':
          'Hoy te ayudo a sembrar y mañana tú me ayudas a mí.|Ayudo a mi vecino a techar su casa y él me ayudará con la mía.',
        '🌽 Minka (ayuda que se paga con productos)':
          'Ayudo a una familia en su cosecha y me pagan con papa.|Trabajo un día en la chacra del vecino y me da parte del maíz.',
        '🛠️ Faena (trabajo de toda la comunidad)':
          'Toda la comunidad limpia el canal de riego.|Los vecinos arreglan juntos el camino.',
      },
    },
  ),
  v6(
    'honrado',
    '💎',
    '¿Honrado o no?',
    'canastas',
    'La transparencia y la honradez: ¿esto es honrado?',
    {
      grupos: {
        '💎 Honrado':
          'devolver el cambio que me dieron de más|decir la verdad aunque me cueste|entregar lo que encontré a la profe|rendir cuentas del dinero del curso',
        '🚫 No es honrado':
          'copiar en la prueba|quedarme con algo que no es mío|mentir para no tener problemas|usar el dinero del curso para mí',
      },
    },
  ),
  v6('calma', '🧘', 'Calma tu enojo', 'quehacer', 'Regular las emociones: ¿qué harías?', {
    casos: [
      [
        'Mi equipo perdió el partido por un error mío.',
        'Lo acepto y aprendo para la próxima.',
        'Culpo al árbitro y lo insulto.',
        'Dejo el equipo.',
      ],
      [
        'Me escribieron un mensaje ofensivo.',
        'No respondo en caliente; lo hablo con un adulto.',
        'Respondo con insultos.',
        'Lo reenvío a todos.',
      ],
      [
        'Siento celos porque mi amigo tiene otra amiga.',
        'Le digo cómo me siento sin reclamar.',
        'Hablo mal de ella.',
        'Dejo de hablarle a él.',
      ],
      [
        'Saqué una mala nota.',
        'Me calmo y pregunto qué puedo mejorar.',
        'Rompo la prueba.',
        'Le grito a la profe.',
      ],
      [
        'Estoy triste desde hace días.',
        'Se lo cuento a alguien de confianza.',
        'Me encierro y no hablo con nadie.',
        'Finjo que todo está bien.',
      ],
      [
        'Alguien me empuja en la fila.',
        'Le pido con firmeza que no lo haga.',
        'Lo empujo más fuerte.',
        'Lo amenazo.',
      ],
    ],
  }),
  v6(
    'ama-suwa',
    '🌄',
    'Ama suwa, ama llulla, ama qhilla',
    'parejas',
    'Principios de la Constitución (Art. 8). ¿Qué quiere decir?',
    {
      pregunta: QUIERE_DECIR,
      pares:
        'ama suwa=no seas ladrón|ama llulla=no seas mentiroso|ama qhilla=no seas flojo|suma qamaña=vivir bien|ñandereko=vida armoniosa|qhapaj ñan=camino o vida noble|ivi maraei=tierra sin mal',
    },
  ),
  v6('somos-distintos', '🌈', 'Somos distintos', 'quehacer', 'La tolerancia: ¿qué harías?', {
    casos: [
      [
        'Mi compañero tiene otra religión.',
        'Respeto su fe y él respeta la mía.',
        'Le digo que su religión está mal.',
        'No lo invito a nada.',
      ],
      [
        'En mi curso hay un compañero con discapacidad.',
        'Lo incluyo en el grupo de trabajo.',
        'Lo dejo de lado.',
        'Me burlo de él.',
      ],
      [
        'Alguien piensa distinto que yo sobre un tema.',
        'Escucho sus razones y doy las mías.',
        'Lo insulto.',
        'Me voy sin escuchar.',
      ],
      [
        'Una familia nueva en el barrio viene de otra región.',
        'La recibimos con amabilidad.',
        'Les decimos que se vayan.',
        'Hablamos mal de ellos.',
      ],
      [
        'Mi amiga se viste distinto a todas.',
        'Respeto cómo le gusta vestirse.',
        'Me burlo de su ropa.',
        'Le digo que se vista como todas.',
      ],
      [
        'Un pueblo indígena decide según sus propias normas.',
        'Respeto su autonomía.',
        'Digo que sus normas no valen.',
        'Me burlo de sus autoridades.',
      ],
    ],
  }),
]

export const JUEGOS_ING_VAL = [
  ...ING_1,
  ...ING_2,
  ...ING_3,
  ...ING_4,
  ...ING_5,
  ...ING_6,
  ...VAL_1,
  ...VAL_2,
  ...VAL_3,
  ...VAL_4,
  ...VAL_5,
  ...VAL_6,
]
