/**
 * Los juegos de Ciencias, Inglés, Valores, Música, Técnica, Artes y Educación
 * Física de 4.° de Primaria. Se bajan sólo para un niño de 4.° (porGrado.js).
 * Moldes: ver ../ciencias.js. Lo que se repite entre grados: bancosCiencia.js.
 */
import {
  INVENTOS,
  QUE_ENERGIA_4,
  QUIERE_DECIR,
  VIENTO_CUERDA_PERCUSION,
  escucha,
  hacer,
} from './bancosCiencia.js'
import { ampliar } from '../ampliar.js'
import { MAS_4 } from './mas4.js'

const n4 = hacer(4, 'cn')

const CN_4 = [
  n4('esqueleto', '💀', 'Arma el esqueleto', 'dibujo', 'Pon cada hueso en su lugar.', {
    titulo: 'El esqueleto',
    partes:
      '💀 Protege el cerebro=cráneo|🦴 Te sostiene derecho, de la nuca a la cadera=columna vertebral|🫁 Protegen el corazón y los pulmones=costillas|💪 Hueso del brazo, del hombro al codo=húmero|🦵 El hueso más largo, en el muslo=fémur|🪑 Hueso de la cadera que une las piernas con el tronco=pelvis',
  }),
  n4('hueso-musculo', '💪', '¿Hueso o músculo?', 'canastas', '¿Es un hueso o un músculo?', {
    grupos: {
      '🦴 Hueso': 'el fémur|el cráneo|las costillas|la columna vertebral|el húmero|la rótula',
      '💪 Músculo':
        'el bíceps|los abdominales|los gemelos de la pantorrilla|los glúteos|el cuádriceps|el diafragma',
    },
  }),
  n4(
    'mensaje-cerebro',
    '🧠',
    'El mensaje al cerebro',
    'linea',
    'Ordena cómo viaja el mensaje por los nervios.',
    {
      lineas: [
        {
          titulo: 'Toco algo caliente',
          pasos:
            'Toco la olla caliente>La piel siente el calor>Los nervios llevan el aviso>La médula y el cerebro dan la orden>Los músculos retiran la mano',
        },
        {
          titulo: 'Atrapo la pelota',
          pasos:
            'Veo venir la pelota>Los ojos mandan el mensaje por los nervios>El cerebro decide atraparla>Los músculos de los brazos se mueven>Atrapo la pelota',
        },
      ],
    },
  ),
  n4(
    'natural-procesado',
    '🥕',
    '¿Natural o procesado?',
    'canastas',
    '¿Este alimento viene así de la naturaleza o pasó por una fábrica?',
    {
      grupos: {
        '🌽 Natural':
          '🍎 la manzana|🌽 el choclo|🥚 el huevo|🥕 la zanahoria|🌾 la quinua en grano|🥔 la papa',
        '🏭 Procesado':
          '🌭 la salchicha|🥤 la gaseosa|🍪 las galletas de paquete|🍟 las papas fritas de bolsa|🍜 el fideo instantáneo|🧃 el jugo en caja',
      },
    },
  ),
  n4(
    'contagio',
    '🤧',
    'Corta el contagio',
    'quehacer',
    '¿Qué harías para no contagiar ni contagiarte?',
    {
      casos: [
        [
          'Tengo que toser y hay gente cerca.',
          'Toso en el pliegue del codo.',
          'Toso sobre la mesa.',
          'Toso en la mano y saludo.',
        ],
        [
          'Llegué a casa de la calle.',
          'Me lavo las manos con agua y jabón.',
          'Como algo sin lavarme.',
          'Me toco los ojos.',
        ],
        [
          'Tengo fiebre y gripe.',
          'Descanso en casa y aviso a mi familia.',
          'Voy a jugar con todos.',
          'Comparto mi vaso.',
        ],
        [
          'Mi amigo me presta la botella de la que ya tomó.',
          'Uso mi propio vaso o botella.',
          'Tomo de la misma.',
          'Se la paso a otro.',
        ],
        [
          'Hay agua estancada en llantas viejas del patio.',
          'La vaciamos para que no críen mosquitos.',
          'La dejamos así.',
          'Echamos más agua.',
        ],
        [
          'Me raspé y la herida está sucia.',
          'La lavo con agua limpia y jabón.',
          'La dejo así.',
          'Me rasco con las uñas sucias.',
        ],
      ],
    },
  ),
  n4('pide-ayuda', '🙋', 'Pide ayuda', 'quehacer', 'Tu cuerpo es tuyo. ¿Qué harías?', {
    casos: [
      [
        'Alguien me toca de una forma que me hace sentir mal.',
        'Digo «¡no!», me alejo y lo cuento a un adulto de confianza.',
        'Me lo guardo como un secreto.',
        'Pienso que es mi culpa.',
      ],
      [
        'Una persona me pide guardar un secreto que me incomoda.',
        'Lo cuento a mamá, papá o la profe.',
        'Lo guardo aunque me sienta mal.',
        'No vuelvo a hablar con nadie.',
      ],
      [
        'Veo que a un compañero lo golpean.',
        'Aviso a la profe o a un adulto.',
        'Miro y me río.',
        'Grabo con el celular y lo comparto.',
      ],
      [
        'Alguien me amenaza por mensajes.',
        'No respondo y se lo muestro a un adulto.',
        'Lo amenazo yo también.',
        'Borro todo y no digo nada.',
      ],
      [
        'No tengo a quién contarle en casa.',
        'Hablo con la profe o voy a la Defensoría de la Niñez.',
        'Me quedo callado para siempre.',
        'Pienso que nadie me puede ayudar.',
      ],
      [
        'Me siento con miedo por algo que me pasó.',
        'Pido ayuda: hablar alivia.',
        'Me aguanto solo.',
        'Me escapo de la casa.',
      ],
    ],
  }),
  n4('capas-tierra', '🌍', 'Las capas de la Tierra', 'dibujo', 'Pon cada nombre en su lugar.', {
    titulo: 'La Tierra por dentro',
    partes:
      '🟤 La capa de afuera, donde vivimos=corteza|🟠 La capa del medio, de roca muy caliente que se mueve=manto|🔴 El centro, la parte más caliente=núcleo|🌋 La montaña por donde sale la roca derretida=volcán|🔥 La roca derretida que sale del volcán=lava|🌬️ El aire que envuelve la Tierra=atmósfera',
  }),
  n4(
    'dentro-fuera',
    '🌋',
    '¿Por dentro o por fuera?',
    'canastas',
    '¿Este cambio viene de adentro de la Tierra o de afuera?',
    {
      grupos: {
        '🌋 Fenómeno interno':
          '📳 el sismo|🌋 la erupción del volcán|🏔️ la formación de las montañas|🧩 el movimiento de las placas',
        '🌬️ Fenómeno externo':
          '🌬️ el viento que desgasta las rocas|🌧️ la lluvia que lava el suelo|🏞️ el río que forma valles|🧊 el hielo que rompe las piedras|🟫 la mazamorra',
      },
    },
  ),
  n4(
    'calienta',
    '🌡️',
    '¿Calienta el planeta?',
    'canastas',
    '¿Esto calienta el planeta o ayuda a cuidarlo?',
    {
      grupos: {
        '🔥 Calienta el planeta':
          '🔥 chaquear el monte|🚗 ir en auto a todas partes|🗑️ quemar basura|🪓 cortar bosques|💡 dejar luces prendidas',
        '🌱 Ayuda a cuidarlo':
          '🚲 ir en bicicleta|🌳 plantar árboles|🚶 caminar|♻️ reciclar|🌲 cuidar los bosques',
      },
    },
  ),
  n4(
    'agua-segura',
    '💧',
    'Agua segura',
    'quehacer',
    '¿Qué harías para que el agua de tu casa sea segura?',
    {
      casos: [
        [
          'No sabemos si el agua del grifo es potable.',
          'La hervimos unos minutos antes de tomarla.',
          'La tomamos fría del grifo.',
          'La dejamos al sol destapada.',
        ],
        [
          'Guardamos agua hervida.',
          'En un recipiente limpio y tapado.',
          'En un balde sin tapa.',
          'En la botella de un químico.',
        ],
        [
          'El tanque de agua del techo nunca se limpia.',
          'Pedimos que lo limpien y lo tapen.',
          'Lo dejamos así.',
          'Le echamos basura.',
        ],
        [
          'Hay una fuga de agua en la calle.',
          'Avisamos a la empresa de agua o a la alcaldía.',
          'Jugamos en el charco.',
          'No hacemos nada.',
        ],
        [
          'Lavamos las verduras para la ensalada.',
          'Con agua segura, una por una.',
          'Con agua del canal de riego.',
          'Sin lavarlas.',
        ],
        [
          'Usamos agua de lluvia para regar.',
          'Está bien para las plantas, no para tomar.',
          'La tomamos sin hervir.',
          'La usamos para preparar el refresco.',
        ],
      ],
    },
  ),
  n4(
    'contenedor',
    '♻️',
    'El contenedor correcto',
    'canastas',
    '¿En qué contenedor va? (los colores cambian según el municipio)',
    {
      grupos: {
        '🍌 Orgánico':
          '🍌 la cáscara de plátano|🥗 los restos de comida|🍂 las hojas secas|🥚 la cáscara de huevo',
        '🧴 Plástico': '🧴 la botella de plástico|🛍️ la bolsa plástica|🥤 el vaso desechable',
        '📦 Papel y cartón': '📦 la caja de cartón|📰 el periódico|📄 la hoja usada',
        '🍾 Vidrio': '🍾 la botella de vidrio|🫙 el frasco de mermelada',
      },
    },
  ),
  n4(
    'mapa-amenazas',
    '🗺️',
    'Mapa de amenazas',
    'mapa',
    'Mira el barrio: ¿qué riesgo hay en cada lugar?',
    {
      pregunta: '¿Qué riesgo tiene {a}?',
      grupos: {
        '🌊 Inundación':
          '🏠 la casa junto al río|🛣️ la calle en la parte más baja|🌾 la chacra en la orilla',
        '⛰️ Deslizamiento':
          '🏚️ la casa al pie de la ladera sin árboles|🛤️ el camino en la pendiente con grietas|🧱 el muro de tierra en el cerro',
        '✅ Lugar seguro':
          '🌳 la plaza en lo alto|🏫 la escuela firme, lejos del río|🏟️ la cancha amplia sin cables',
      },
    },
  ),
  n4('sobrevive', '🌵', '¿Cómo sobrevive?', 'parejas', 'Cada ser vivo se adapta a su lugar.', {
    pregunta: '¿Cómo sobrevive {a}?',
    pares:
      '🦙 la vicuña=su lana fina la abriga del frío|🌵 el cactus=guarda agua en su tallo|🐬 el bufeo=se guía por sonidos en el río turbio|🦅 el cóndor=planea con sus alas grandes sin cansarse|🐢 el tatú=se protege con su caparazón|🐸 la rana=respira también por la piel',
  }),
  n4(
    'clasifica',
    '🐾',
    'Clasifica seres vivos',
    'canastas',
    '¿A qué grupo de animales pertenece?',
    {
      grupos: {
        '🐾 Mamífero': '🦙 la llama|🐆 el jaguar|🦇 el murciélago|🐬 el bufeo|🐢 el tatú',
        '🐦 Ave': '🦜 la paraba|🦅 el cóndor|🐦 el picaflor|🦆 el pato',
        '🦎 Reptil': '🐊 el lagarto|🐍 la víbora|🐢 la tortuga|🦎 la iguana',
        '🐸 Anfibio': '🐸 el sapo|🐸 la rana',
        '🐟 Pez': '🐟 la trucha|🐟 el surubí|🐟 el pacú',
      },
    },
  ),
  n4('ciclo-hielo', '🧊', 'El ciclo del hielo', 'linea', 'Ordena los cambios de estado del agua.', {
    lineas: [
      {
        titulo: 'Los cambios de estado',
        pasos:
          'Fusión: el hielo se vuelve agua>Evaporación: el agua se vuelve vapor>Condensación: el vapor se vuelve gotitas>Solidificación: el agua se vuelve hielo',
      },
      {
        titulo: 'El viaje del agua',
        pasos:
          'El sol calienta el agua del lago>El vapor sube>Se forman las nubes>Llueve>El agua corre al río y vuelve al lago',
      },
    ],
  }),
  n4(
    'que-energia',
    '⚡',
    '¿Qué energía es?',
    'canastas',
    '¿Qué clase de energía usa?',
    QUE_ENERGIA_4,
  ),
]

const s4 = hacer(4, 'cs')

const CS_4 = [
  s4(
    'gobernacion-alcaldia',
    '🏛️',
    '¿Gobernación o alcaldía?',
    'canastas',
    '¿Es del departamento o del municipio?',
    {
      grupos: {
        '🏛️ Gobernación (departamento)':
          '🧑‍💼 el gobernador|🏛️ la Asamblea Legislativa Departamental|🛣️ las carreteras entre provincias|🏥 los hospitales más grandes del departamento',
        '🏢 Alcaldía (municipio)':
          '🧑‍💼 el alcalde|🏛️ el concejo municipal|🚛 el recojo de basura|🌳 las plazas y parques|🥛 el desayuno escolar',
      },
    },
  ),
  s4(
    'turisticos',
    '🧳',
    'Lugares turísticos',
    'mapa',
    '¿En qué departamento está este lugar turístico?',
    {
      pregunta: '¿En qué departamento está {a}?',
      grupos: {
        'La Paz': '🚣 el lago Titicaca|⛪ Copacabana',
        Potosí: '🦖 el parque Toro Toro|🧂 el salar de Uyuni',
        Chuquisaca: "🦕 las huellas de dinosaurio de Cal Orck'o",
        'Santa Cruz': '🌳 el parque Amboró|🗿 el Fuerte de Samaipata',
        Cochabamba: '🏛️ las ruinas de Incallajta',
        Oruro: '🏔️ el nevado Sajama|⛪ el santuario del Socavón',
      },
    },
  ),
  s4('protegeme', '🙋', 'Pide ayuda', 'quehacer', 'Nadie merece ser lastimado. ¿Qué harías?', {
    casos: [
      [
        'En casa de un amigo, los grandes le pegan seguido.',
        'Le digo que no es su culpa y avisamos a la profe.',
        'Le digo que se aguante.',
        'Me río de él.',
      ],
      [
        'Me gritan e insultan todos los días.',
        'Lo cuento a un adulto de confianza o a la Defensoría de la Niñez.',
        'Pienso que me lo merezco.',
        'Me lo guardo para siempre.',
      ],
      [
        'Un adulto me pide que no cuente lo que me hace.',
        'Lo cuento igual: ese secreto no se guarda.',
        'Lo guardo porque me lo pidió.',
        'Hago como que no pasó.',
      ],
      [
        'Veo que en la calle maltratan a un niño.',
        'Aviso a un adulto o a la policía.',
        'Sigo caminando.',
        'Lo grabo y lo subo a internet.',
      ],
      [
        'Mi amiga me cuenta que tiene miedo de volver a su casa.',
        'La escucho y buscamos juntas a la profe.',
        'Le digo que exagera.',
        'Se lo cuento a todos para burlarnos.',
      ],
      [
        'Me siento triste y asustado por algo que pasa en casa.',
        'Hablo con alguien de confianza.',
        'No hablo con nadie.',
        'Me escapo solo.',
      ],
    ],
  }),
  s4(
    'derechos-tierra',
    '🌎',
    'Derechos de la Madre Tierra',
    'parejas',
    'Une cada derecho con cómo lo cuidamos.',
    {
      pregunta: '¿Cómo cuidamos el {a}?',
      pares:
        '💧 derecho al agua=no ensuciando ríos ni lagos|💨 derecho al aire limpio=no quemando basura ni el monte|🐾 derecho a la vida=no matando animales sin necesidad|🌈 derecho a la diversidad de la vida=cuidando muchas clases de plantas y animales|🌱 derecho a la restauración=volviendo a plantar donde se cortó|🧪 derecho a vivir libre de contaminación=no tirando basura ni químicos',
    },
  ),
  s4(
    'sectores',
    '🏭',
    '¿Primaria, secundaria o terciaria?',
    'canastas',
    '¿Qué clase de actividad económica es?',
    {
      grupos: {
        '🌾 Primaria (se saca de la naturaleza)':
          '🌾 cosechar quinua|🎣 pescar en el lago|⛏️ sacar estaño de la mina|🦙 criar llamas',
        '🏭 Secundaria (se transforma)':
          '🍫 hacer chocolate con el cacao|🧀 hacer queso con la leche|🧱 fabricar ladrillos|🧶 tejer chompas de alpaca',
        '🛒 Terciaria (servicios)':
          '🛒 vender en la tienda|👩‍🏫 enseñar en la escuela|🚌 manejar el micro|🩺 atender en la posta',
      },
    },
  ),
  s4(
    'danza-region',
    '💃',
    '¿De dónde es la danza?',
    'mapa',
    '¿De qué región de Bolivia es esta danza?',
    {
      pregunta: '¿De dónde es {a}?',
      grupos: {
        '🏔️ Altiplano y Andes': '👹 la diablada|🦙 la llamerada|✊ el tinku',
        '⛰️ Valles': '🧣 la cueca chapaca|💃 el bailecito',
        '🌴 Oriente': '🌴 el taquirari|🪶 los macheteros|🥁 la chovena',
        '🌿 Yungas': '🥁 la saya afroboliviana',
      },
    },
  ),
  s4(
    'luchas',
    '✊',
    'Las luchas en orden',
    'linea',
    'Ordena los hechos, del más antiguo al más reciente.',
    {
      lineas: [
        {
          titulo: 'Luchas sociales',
          pasos:
            'Marcha por el Territorio y la Dignidad (1990)>Guerra del Agua en Cochabamba (2000)>Guerra del Gas (2003)',
        },
        {
          titulo: 'La historia de Bolivia',
          pasos:
            'Nace Bolivia (1825)>Guerra del Chaco (1932-1935)>Revolución Nacional (1952)>Nueva Constitución (2009)',
        },
      ],
    },
  ),
  s4(
    'pueblos',
    '🧑‍🤝‍🧑',
    'Pueblos de tierras altas y bajas',
    'mapa',
    '¿Es un pueblo de tierras altas o de tierras bajas?',
    {
      pregunta: '¿Dónde vive el pueblo {a}?',
      grupos: {
        '🏔️ Tierras altas': 'aymara|quechua|uru|chipaya',
        '🌴 Tierras bajas': 'guaraní|mojeño|chiquitano|tacana|ayoreo|guarayo|yuracaré|weenhayek',
      },
    },
  ),
  s4(
    'migracion',
    '🧳',
    '¿Por qué se fue?',
    'canastas',
    'La migración: ¿por qué se fue esta persona?',
    {
      grupos: {
        '💼 Por trabajo':
          'Don Juan se fue a Santa Cruz porque allá había trabajo en la zafra.|Rosa se mudó a El Alto para trabajar de costurera.',
        '📚 Por estudios':
          'Ana fue a la ciudad para entrar a la universidad.|Pedro se fue a Cochabamba para estudiar en el instituto.',
        '🌵 Por sequía o desastre':
          'La familia dejó su chacra porque no llovió en dos años.|La inundación se llevó la casa de la familia Mamani.',
        '👨‍👩‍👧 Para estar con su familia':
          'Luis viajó a España, donde vive su mamá.|La abuela se mudó con su hijo para que la cuide.',
      },
    },
  ),
  s4(
    'internet',
    '📱',
    'Seguro en internet',
    'quehacer',
    'Para cuidarte de la trata y de los engaños, ¿qué harías?',
    {
      casos: [
        [
          'Alguien que no conozco me escribe y me pide fotos.',
          'No respondo, lo bloqueo y le aviso a un adulto.',
          'Le mando las fotos.',
          'Sigo hablando en secreto.',
        ],
        [
          'Por internet me ofrecen un trabajo con mucho dinero en otra ciudad.',
          'No acepto y le cuento a mi familia.',
          'Voy sin decirle a nadie.',
          'Le doy mis datos.',
        ],
        [
          'Un «amigo» de un juego en línea quiere conocerme en persona.',
          'No voy y se lo cuento a mis papás.',
          'Voy solo.',
          'Le doy mi dirección.',
        ],
        [
          'Me piden mi contraseña o mi dirección.',
          'Nunca las doy.',
          'Las doy si me lo pide amable.',
          'Las publico en mi perfil.',
        ],
        [
          'Veo algo en internet que me asusta.',
          'Lo cierro y se lo cuento a un adulto.',
          'Lo comparto con mis amigos.',
          'Sigo mirando solo.',
        ],
        [
          'Alguien me insulta en un grupo.',
          'No respondo, guardo una captura y aviso.',
          'Lo insulto peor.',
          'Me quedo callado y triste.',
        ],
      ],
    },
  ),
  s4('justo', '⚖️', '¿Justo o no?', 'canastas', '¿Esto es justo o no es justo?', {
    grupos: {
      '⚖️ Es justo':
        'repartir la merienda por igual|que niñas y niños tengan los mismos turnos para jugar|elegir al delegado votando|devolver el cambio que sobró',
      '🚫 No es justo':
        'pagar para saltarse la fila|copiar en la prueba|que solo las niñas laven los platos|cobrar de más a un abuelito|dejar fuera a alguien por su ropa|dar un trabajo al amigo aunque no sepa hacerlo',
    },
  }),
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

const m4 = hacer(4, 'mus')

const MUS_4 = [
  m4(
    'canon',
    '🎤',
    'Canta en canon',
    'reto',
    'Un canon: la misma canción, empezada en tiempos distintos.',
    {
      pasos:
        'Elijan una ronda que conozcan, como «Martinillo».|La mamá o el papá empieza a cantar.|Cuando llega a la segunda frase, el niño empieza desde el principio.|Sigan cantando sin perderse: ¡eso es un canon!',
      papa: 'Si se pierde, empiecen otra vez más despacio.',
    },
  ),
  m4(
    'familias',
    '🎻',
    'Viento, cuerda o percusión',
    'canastas',
    '¿A qué familia de instrumentos pertenece?',
    VIENTO_CUERDA_PERCUSION,
  ),
  m4('lee-ritmo', '📖', 'Lee el ritmo', 'ritmo', 'Lee el ritmo de izquierda a derecha y tócalo.', {
    patrones: [
      ['Negras y silencios', 'x.x.xx.x'],
      ['La danza del maíz', 'xx.xx.x.'],
      ['Ritmo de carnaval', 'x.xxx.xx'],
    ],
  }),
  m4(
    'danza-fiesta',
    '🎭',
    'La danza y su fiesta',
    'parejas',
    'Danzas que acompañan las fiestas del año.',
    {
      pregunta: '¿En qué fiesta se baila {a}?',
      pares:
        'la diablada=el Carnaval de Oruro|el pujllay=el Carnaval de Tarabuco|la morenada=el Gran Poder de La Paz|el tinku=la fiesta de la Cruz en el norte de Potosí|los macheteros=la fiesta de San Ignacio de Moxos|los chunchos=San Roque, en Tarija',
    },
  ),
]

const t4 = hacer(4, 'tec')

const TEC_4 = [
  t4(
    'inventos',
    '🧶',
    'Inventos de nuestros pueblos',
    'parejas',
    'Tecnologías propias de las naciones y pueblos.',
    INVENTOS,
  ),
  t4('foco', '💡', 'Prende el foco', 'dibujo', 'Arma un circuito: pila, cable y foco.', {
    titulo: 'El circuito',
    partes:
      '🔋 Da la energía=pila|〰️ Lleva la corriente=cable|💡 Se enciende cuando pasa la corriente=foco|🔘 Abre o cierra el circuito=interruptor|➕ El lado positivo de la pila=polo positivo|➖ El lado negativo de la pila=polo negativo',
  }),
  t4('publico', '📲', '¿Lo publico o no?', 'canastas', 'Redes sociales: ¿esto se puede publicar?', {
    grupos: {
      '✅ Lo puedo publicar':
        'un dibujo que hice|una foto del paisaje|una felicitación a mi amiga|un poema que escribí',
      '🚫 No lo publico':
        'mi dirección|la foto de mi amigo sin su permiso|mi contraseña|una foto con mi uniforme y el nombre de mi escuela|un chisme de otra persona',
    },
  }),
]

const a4 = hacer(4, 'art')

const ART_4 = [
  a4(
    'caras',
    '🙂',
    '¿Cómo se siente la cara?',
    'pinta',
    'Los rostros: dibuja cada cara con su emoción.',
    {
      lienzos: [
        ['Una cara alegre', '😊'],
        ['Una cara triste', '😢'],
        ['Una cara sorprendida', '😮'],
        ['Una cara enojada', '😠'],
      ],
    },
  ),
  a4('tangram', '🔷', 'Tangram', 'quehacer', 'El tangram: siete piezas para armar figuras.', {
    pregunta: 'Responde:',
    casos: [
      ['¿Cuántas piezas tiene el tangram?', '7', '5', '9'],
      ['¿Cuántos triángulos tiene en total?', '5', '3', '4'],
      ['¿Cuántos triángulos grandes tiene?', '2', '1', '3'],
      ['¿Qué pieza tiene cuatro lados iguales?', 'El cuadrado', 'El romboide', 'El triángulo'],
      [
        '¿Qué pieza parece un cuadrado estirado y torcido?',
        'El romboide',
        'El cuadrado',
        'El triángulo mediano',
      ],
      ['¿Cuántos triángulos pequeños tiene?', '2', '1', '3'],
    ],
  }),
  a4('semillas', '🌽', 'Tu animal de semillas', 'reto', 'Un relieve con semillas de la cocina.', {
    pasos:
      'Dibuja un animal grande en un cartón.|Pon pegamento en una parte del dibujo.|Pega encima semillas: maíz, frejol, lenteja o quinua.|Usa una semilla distinta para cada parte del animal.|Deja secar y muéstraselo a tu familia.',
    papa: 'Use semillas que ya no sirvan para cocinar. Cuide que los más chiquitos no se las lleven a la boca.',
  }),
]

const e4 = hacer(4, 'ef')

const EF_4 = [
  e4(
    'capacidades',
    '💪',
    '¿Fuerza, velocidad, flexibilidad o resistencia?',
    'canastas',
    'Las capacidades físicas.',
    {
      grupos: {
        '💪 Fuerza': 'hacer planchas|lanzar la pelota lejos|trepar la soga',
        '⚡ Velocidad': 'correr 50 metros|reaccionar rápido al silbato|atrapar una pelota que cae',
        '🤸 Flexibilidad': 'tocar la punta de los pies|hacer el puente|abrir las piernas estiradas',
        '🏃 Resistencia':
          'correr diez minutos sin parar|subir el cerro caminando|nadar varias piscinas',
      },
    },
  ),
  e4(
    'voces',
    '📢',
    'Reto de las voces de mando',
    'reto',
    'Las voces de mando, como en la formación.',
    {
      pasos:
        '«¡Atención!»: firmes, talones juntos y brazos a los costados.|«¡Descanso!»: abre un poco los pies y pon las manos atrás.|«¡Derecha!»: gira hacia la derecha.|«¡Izquierda!»: gira hacia la izquierda.|«¡Media vuelta!»: gira hasta mirar atrás.',
      papa: 'Dé las voces en desorden y cada vez más rápido.',
    },
  ),
  e4('cancha', '🏐', 'Arma la cancha', 'dibujo', 'El vóley: la cancha y sus golpes.', {
    titulo: 'El vóley',
    partes:
      '🕸️ Divide la cancha en dos=red|📏 Detrás de ella se hace el saque=línea de fondo|🧍 Hay seis por equipo en la cancha=jugadores|🔢 Se gana llegando a 25 puntos=set|🙌 Golpe con los dedos, encima de la frente=voleo|👐 Golpe con los antebrazos juntos=recepción',
  }),
  e4('falta', '🟨', '¿Falta o no?', 'canastas', 'Fútbol de salón: ¿es falta o se puede?', {
    grupos: {
      '🟨 Es falta':
        'empujar a un rival|tocar la pelota con la mano (sin ser arquero)|jalar la camiseta|poner zancadilla',
      '✅ Se puede':
        'quitar la pelota con el pie, sin tocar al rival|cabecear la pelota|que el arquero agarre la pelota en su área|pasar la pelota a un compañero',
    },
  }),
  e4(
    'jugadas',
    '♞',
    'Jugadas especiales del ajedrez',
    'quehacer',
    'El ajedrez de Kusi: jugadas especiales.',
    {
      pregunta: '¿Qué es?',
      casos: [
        [
          'El enroque',
          'Mover el rey dos casillas hacia la torre y pasar la torre a su otro lado',
          'Comer dos piezas a la vez',
          'Cambiar un peón por una dama',
        ],
        [
          'La coronación',
          'Cuando un peón llega al final del tablero y se cambia por otra pieza',
          'Cuando el rey sale de su casilla',
          'Cuando se come al caballo',
        ],
        [
          'El jaque',
          'Atacar al rey: tiene que salvarse en la siguiente jugada',
          'Ganar la partida',
          'Empatar',
        ],
        [
          'El jaque mate',
          'El rey está atacado y no tiene cómo salvarse: se gana',
          'El rey se mueve dos casillas',
          'Se cambian todas las piezas',
        ],
        [
          'El rey ahogado',
          'No está en jaque pero no puede mover nada: es empate',
          'El rey está en jaque mate',
          'Se pierde la dama',
        ],
        [
          'Comer una pieza',
          'Mover tu pieza a la casilla de una pieza rival y sacarla',
          'Saltar dos casillas',
          'Mover dos piezas a la vez',
        ],
      ],
    },
  ),
]

export const JUEGOS = ampliar(
  [...CN_4, ...CS_4, ...ING_4, ...VAL_4, ...MUS_4, ...TEC_4, ...ART_4, ...EF_4],
  MAS_4,
)
