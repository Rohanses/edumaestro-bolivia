/**
 * Los juegos de Ciencias, Inglés, Valores, Música, Técnica, Artes y Educación
 * Física de 6.° de Primaria. Se bajan sólo para un niño de 6.° (porGrado.js).
 * Moldes: ver ../ciencias.js. Lo que se repite entre grados: bancosCiencia.js.
 */
import {
  CRUZA_SEGURO,
  INVENTOS,
  MAPA_CAMBIO,
  QUIERE_DECIR,
  escucha,
  hacer,
} from './bancosCiencia.js'
import { ampliar } from '../ampliar.js'
import { MAS_6 } from './mas6.js'

const n6 = hacer(6, 'cn')

const CN_6 = [
  n6('glandulas', '🧠', 'Arma las glándulas', 'dibujo', 'Pon cada glándula en su lugar.', {
    titulo: 'El sistema glandular',
    partes:
      '🧠 Pequeña, en la base del cerebro, dirige a las demás=hipófisis|🦋 En el cuello, con forma de mariposa=tiroides|⚡ Sobre los riñones, da la hormona del susto=suprarrenales|🍬 Hace la insulina que controla el azúcar=páncreas|💧 Dan la saliva en la boca=glándulas salivales|💦 En la piel, ayudan a enfriarte=glándulas sudoríparas',
  }),
  n6(
    'organizacion',
    '🔬',
    'De chico a grande',
    'linea',
    'Ordena de lo más chico a lo más grande.',
    {
      lineas: [
        { titulo: 'Los niveles de organización', pasos: 'Célula>Tejido>Órgano>Sistema>Organismo' },
        {
          titulo: 'Un ejemplo',
          pasos:
            'Una célula del músculo>El tejido muscular>El corazón>El sistema circulatorio>Todo tu cuerpo',
        },
      ],
    },
  ),
  n6(
    'microbios',
    '🦠',
    '¿Ayuda o enferma?',
    'canastas',
    'Hay microbios buenos y malos. ¿Este ayuda o enferma?',
    {
      grupos: {
        '😊 Nos ayuda':
          '🍞 la levadura del pan|🥣 las bacterias del yogur|🌱 los microbios que hacen abono|🫃 las bacterias buenas del intestino|🍶 la levadura que fermenta la chicha',
        '🤒 Nos enferma':
          '🤧 el virus de la gripe|💧 las bacterias del agua sucia|🚽 el microbio de la diarrea|🥬 los parásitos de la verdura mal lavada|🔴 el virus del sarampión',
      },
    },
  ),
  n6('arma-plato', '🍽️', 'Arma el plato', 'canastas', '¿Qué nutriente da más este alimento?', {
    pregunta: '¿Qué nutriente da más {a}?',
    grupos: {
      '🍞 Carbohidratos': '🍚 el arroz|🍞 el pan|🥔 la papa|🍝 el fideo',
      '💪 Proteínas': '🥚 el huevo|🥩 la carne|🫘 el frejol|🐟 el pescado',
      '🧈 Grasas': '🫗 el aceite|🧈 la mantequilla|🥑 la palta|🥜 el maní',
      '🍊 Vitaminas y minerales': '🍊 la naranja|🥕 la zanahoria|🥬 la acelga|🍋 el limón',
    },
  }),
  n6(
    'di-que-no',
    '🙅',
    'Di que no',
    'quehacer',
    'Decir que no también es ser valiente. ¿Qué harías?',
    {
      casos: [
        [
          'Un chico mayor me ofrece un cigarro.',
          'Digo «no, gracias» y me voy con mis amigos.',
          'Lo pruebo para quedar bien.',
          'Lo guardo para después.',
        ],
        [
          'En una fiesta me ofrecen alcohol «para probar».',
          'Digo que no y busco a un adulto de confianza.',
          'Tomo un poquito.',
          'Lo escondo y lo tomo en secreto.',
        ],
        [
          'Me dicen que si no pruebo soy miedoso.',
          'Me mantengo firme: decir que no es valiente.',
          'Pruebo para que no se burlen.',
          'Me enojo y peleo.',
        ],
        [
          'Un amigo me cuenta que alguien le ofrece pastillas.',
          'Le aconsejo contarlo y aviso a un adulto.',
          'Le digo que las pruebe.',
          'Me callo.',
        ],
        [
          'Encuentro una botella de alcohol en la casa.',
          'No la toco.',
          'La abro para probar.',
          'Se la llevo a mis amigos.',
        ],
        [
          'El grupo me presiona para hacer algo que no quiero.',
          'Busco amigos que me respeten.',
          'Hago lo que dicen aunque no quiera.',
          'Me quedo solo y no le cuento a nadie.',
        ],
      ],
    },
  ),
  n6(
    'viaje-gota',
    '💧',
    'El viaje de la gota en la cuenca',
    'linea',
    'Ordena el camino del agua en la cuenca.',
    {
      lineas: [
        {
          titulo: 'La cuenca',
          pasos:
            'La lluvia cae en las montañas>Corre por quebradas y riachuelos>Se junta en el río principal>El río recorre la cuenca>Llega a un lago o al océano',
        },
        {
          titulo: 'El ciclo del agua',
          pasos: 'Evaporación>Condensación>Precipitación>Escorrentía y filtración',
        },
      ],
    },
  ),
  n6('de-donde', '🌎', '¿De dónde es?', 'mapa', '¿En qué región de Sudamérica vive este animal?', {
    pregunta: '¿Dónde vive {a}?',
    grupos: {
      '🏔️ Los Andes': '🦅 el cóndor|🦙 la vicuña|🐻 el oso andino (jucumari)',
      '🌳 La Amazonía': '🐆 el jaguar|🦜 la paraba|🐬 el bufeo|🐍 la sicurí (anaconda)',
      '🌾 Chaco y pampas': '🐦 el ñandú|🐢 el tatú carreta',
      '🌊 Costa del Pacífico': '🐧 el pingüino de Humboldt|🦭 el lobo marino',
    },
  }),
  n6(
    'contenedor',
    '♻️',
    'El contenedor correcto',
    'canastas',
    '¿Es residuo orgánico o inorgánico?',
    {
      grupos: {
        '🍂 Orgánico':
          '🍌 la cáscara de plátano|🥗 los restos de comida|🍂 las hojas secas|🥚 la cáscara de huevo|🧉 la yerba del mate',
        '🧴 Inorgánico':
          '🧴 la botella de plástico|🥫 la lata|🍾 el vidrio roto|🛍️ la bolsa plástica|🔘 las tapitas',
      },
    },
  ),
  n6('amenaza-riesgo', '🏘️', '¿Amenaza o riesgo?', 'quehacer', '¿Qué hace más seguro al barrio?', {
    pregunta: '¿Qué hace más seguro al barrio?',
    casos: [
      [
        'El barrio está junto a un río que crece cada año.',
        'Hacer muros de defensa y no construir en la orilla.',
        'Construir más casas en la orilla.',
        'Tirar escombros al río.',
      ],
      [
        'Las casas están en una ladera sin árboles.',
        'Reforestar la ladera y hacer canales para el agua.',
        'Cortar los pocos arbustos que quedan.',
        'Hacer más casas arriba.',
      ],
      [
        'La escuela no tiene la salida de emergencia señalada.',
        'Señalizar la ruta y hacer simulacros.',
        'Cerrar la puerta con candado.',
        'Poner muebles en el pasillo.',
      ],
      [
        'Los vecinos queman basura en tiempo seco.',
        'Recoger la basura y no permitir la quema.',
        'Quemar más basura.',
        'Quemar en la noche para que no vean.',
      ],
      [
        'Nadie en la familia sabe qué hacer si tiembla.',
        'Hacer un plan familiar de emergencia.',
        'Esperar a que pase y ver.',
        'No hablar del tema.',
      ],
      [
        'La gente tira basura en los canales.',
        'Limpiar los canales para que el agua corra.',
        'Tapar los canales con más basura.',
        'Echar la basura del mercado.',
      ],
    ],
  }),
  n6(
    'minerales',
    '⛏️',
    'Minerales de Bolivia',
    'parejas',
    'Une cada mineral con su símbolo de la tabla periódica.',
    {
      pregunta: '¿Cuál es el símbolo de {a}?',
      pares:
        '⛏️ el estaño=Sn|🥈 la plata=Ag|🔋 el litio=Li|⚙️ el zinc=Zn|🥇 el oro=Au|🟠 el cobre=Cu|🔩 el hierro=Fe|🔘 el plomo=Pb',
    },
  ),
  n6('que-energia', '⚡', '¿Qué energía es?', 'canastas', '¿Qué clase de energía es?', {
    pregunta: '¿Qué energía hay en {a}?',
    grupos: {
      '⚡ Eléctrica':
        '🔌 el cable que llega a la casa|💡 el foco encendido|🌀 la licuadora enchufada',
      '🔋 Química': '🔋 la pila|🍎 la comida que nos da fuerza|🔥 el gas de la garrafa al quemarse',
      '☢️ Nuclear': '☀️ el Sol por dentro|🏭 una central nuclear|🪨 el uranio',
    },
  }),
  n6('quien-come', '🐆', '¿Quién se come a quién?', 'linea', 'Ordena la cadena alimenticia.', {
    lineas: [
      {
        titulo: 'En el altiplano',
        pasos:
          'El sol da energía>El pasto crece>La vicuña come el pasto>El puma caza a la vicuña>Los microbios descomponen los restos',
      },
      {
        titulo: 'En la chacra',
        pasos:
          'La planta de maíz>El ratón come el maíz>La víbora caza al ratón>El águila caza a la víbora',
      },
      {
        titulo: 'En el lago',
        pasos:
          'Las algas del lago>El carachi come algas>La trucha come carachis>El pescador pesca la trucha',
      },
    ],
  }),
  n6(
    'semilla-arbol',
    '🌸',
    'De flor a semilla',
    'linea',
    'Ordena cómo se reproducen las plantas.',
    {
      lineas: [
        {
          titulo: 'La flor se vuelve fruto',
          pasos:
            'La abeja lleva el polen a otra flor (polinización)>El polen fecunda la flor>La flor se convierte en fruto>El fruto guarda las semillas>La semilla cae y germina',
        },
        {
          titulo: 'Sembrar con semilla certificada',
          pasos: 'Elegir semilla certificada>Preparar la tierra>Sembrar>Regar y cuidar>Cosechar',
        },
      ],
    },
  ),
  n6(
    'atmosfera',
    '☁️',
    'Las capas de la atmósfera',
    'dibujo',
    'Pon cada capa en su lugar, de abajo hacia arriba.',
    {
      titulo: 'La atmósfera',
      partes:
        '☁️ La más baja: hay nubes y ahí vivimos=troposfera|🛡️ Tiene la capa de ozono que nos protege=estratosfera|☄️ Aquí se queman los meteoritos=mesosfera|🌌 Muy caliente, con auroras=termosfera|🛰️ La más alta, donde giran satélites=exosfera',
    },
  ),
  n6('sistema-solar', '🪐', 'Arma el sistema solar', 'dibujo', 'Pon cada planeta en su lugar.', {
    titulo: 'El sistema solar',
    pregunta: '¿Qué planeta es?',
    partes:
      // Planetas en 3D (dueño, 21-12-2026: «planetas de verdad», no 🔥 ☁️ 💍 🧊).
      '/familia/3d/planetas/mercurio.webp El más cercano al Sol=Mercurio|/familia/3d/planetas/venus.webp El más caliente, con nubes espesas=Venus|/familia/3d/planetas/tierra.webp Nuestro planeta=Tierra|/familia/3d/planetas/marte.webp El planeta rojo=Marte|/familia/3d/planetas/jupiter.webp El más grande=Júpiter|/familia/3d/planetas/saturno.webp El de los anillos famosos=Saturno|/familia/3d/planetas/urano.webp Gira «acostado»=Urano|/familia/3d/planetas/neptuno.webp El más lejano=Neptuno',
  }),
]

const s6 = hacer(6, 'cs')

const CS_6 = [
  s6(
    'abya-yala',
    '🌎',
    'Mayas, aztecas e incas',
    'mapa',
    '¿Dónde vivía cada pueblo del Abya Yala?',
    {
      pregunta: '¿Dónde vivían {a}?',
      grupos: {
        '🌴 Centroamérica y sur de México': 'los mayas',
        '🌵 Centro de México': 'los aztecas',
        '🏔️ Los Andes de Sudamérica': 'los incas',
        '🌳 Selvas y Chaco de Sudamérica': 'los guaraníes',
        '🏝️ Islas del Caribe': 'los taínos',
        '🌲 Sur de Chile y Argentina': 'los mapuches',
      },
    },
  ),
  s6(
    'mapa-cambio',
    '🗺️',
    'El mapa que cambió',
    'mapa',
    '¿A qué país pasó, por guerra o por tratado?',
    MAPA_CAMBIO,
  ),
  s6('historia', '📜', 'La historia en orden', 'linea', 'Ordena los hechos del siglo XX.', {
    lineas: [
      {
        titulo: 'El siglo XX',
        pasos:
          'Guerra del Chaco (1932-1935)>Revolución Nacional (1952)>Dictaduras militares (1964-1982)>Vuelve la democracia (1982)',
      },
      {
        titulo: 'El estaño y la Revolución',
        pasos:
          'Los barones del estaño (Patiño, Hochschild y Aramayo) se hacen muy ricos>Guerra del Chaco>Revolución de 1952: voto universal y nacionalización de las minas>Reforma agraria (1953)',
      },
    ],
  }),
  s6('cruza-seguro', '🚸', 'Cruza seguro', 'quehacer', 'Seguridad vial: ¿qué harías?', {
    casos: [
      ...CRUZA_SEGURO,
      [
        'Un amigo maneja la moto de su papá sin licencia y me invita.',
        'No subo y le digo que es peligroso.',
        'Subo sin casco.',
        'Le pido que acelere.',
      ],
    ],
  }),
  s6('bullying', '🛑', '¿Es bullying?', 'quehacer', '¿Qué harías si lo ves o te pasa?', {
    casos: [
      [
        'Todos los días se burlan de un compañero por su forma de hablar.',
        'Lo defiendo y aviso a un profesor.',
        'Me río con los demás.',
        'Lo grabo para subirlo.',
      ],
      [
        'A mí me esconden las cosas y me empujan siempre.',
        'Lo cuento a mi familia y al profesor.',
        'Me aguanto callado.',
        'Dejo de ir a la escuela sin decir por qué.',
      ],
      [
        'En el grupo de WhatsApp del curso se burlan de una compañera.',
        'No comparto, guardo la prueba y aviso.',
        'Reenvío los memes.',
        'Escribo algo peor.',
      ],
      [
        'No dejan jugar a una niña porque es nueva.',
        'La invito a jugar conmigo.',
        'Le digo que se vaya.',
        'Hago lo mismo que todos.',
      ],
      [
        'Me piden que deje de hablarle a alguien para «castigarlo».',
        'No lo hago: no excluyo a nadie.',
        'Lo hago para que no me excluyan.',
        'Convenzo a más gente.',
      ],
      [
        'Un compañero que molestaba pidió disculpas.',
        'Acepto y le doy otra oportunidad, con ayuda del profe.',
        'Me vengo de él.',
        'Le hago lo mismo.',
      ],
    ],
  }),
  s6(
    'democracia',
    '🗳️',
    '¿Representativa, participativa o comunitaria?',
    'canastas',
    'Las formas de democracia de la Constitución (Art. 11).',
    {
      grupos: {
        '🗳️ Representativa (elegimos quién decide)':
          'votar por el presidente|elegir a los diputados|elegir al alcalde',
        '🙋 Directa y participativa (el pueblo decide)':
          'el referéndum|la revocatoria de mandato|el cabildo|la consulta previa',
        '🧑‍🤝‍🧑 Comunitaria (normas propias de los pueblos)':
          'el ayllu elige a su autoridad originaria por turno|la comunidad nombra a su autoridad según sus costumbres|el cargo pasa de familia en familia, por rotación',
      },
    },
  ),
  s6(
    'elige',
    '🗳️',
    'Elige a tu representante',
    'quehacer',
    'La política como servicio: ¿qué harías?',
    {
      casos: [
        [
          'Hay elección del gobierno estudiantil.',
          'Escucho las propuestas y voto por la mejor.',
          'Voto por el más popular aunque no proponga nada.',
          'No voto y luego me quejo.',
        ],
        [
          'Un candidato regala cosas para que voten por él.',
          'Voto por propuestas, no por regalos.',
          'Voto por él por el regalo.',
          'Pido más regalos a todos.',
        ],
        [
          'Me eligieron delegado del curso.',
          'Escucho a todos y rindo cuentas.',
          'Decido solo lo que me conviene.',
          'Uso el dinero del curso para mí.',
        ],
        [
          'Ganó el candidato que no me gustaba.',
          'Respeto el resultado y vigilo que cumpla.',
          'Hago lo posible para que le vaya mal.',
          'Digo que hubo trampa sin pruebas.',
        ],
        [
          'Hay que decidir en qué gastar el dinero del curso.',
          'Hacemos una asamblea y votamos.',
          'Lo decide solo el delegado.',
          'Lo gastamos sin preguntar.',
        ],
        [
          'Alguien ofrece dinero por mi voto.',
          'Digo que no: el voto es libre y secreto.',
          'Acepto el dinero.',
          'Vendo también el voto de mi amigo.',
        ],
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

const m6 = hacer(6, 'mus')

const MUS_6 = [
  m6(
    'generos',
    '🪕',
    '¿Cueca, huayño o taquirari?',
    'parejas',
    'Los géneros de la música boliviana.',
    {
      pregunta: '¿Cómo es {a}?',
      pares:
        'la cueca=se baila en pareja con un pañuelo en la mano|el huayño=ritmo saltado de los Andes|el taquirari=ritmo alegre del oriente|la saya=tambores afrobolivianos de los Yungas|la morenada=matracas y trajes pesados bordados',
    },
  ),
  m6(
    'refran',
    '🗣️',
    'El refrán con ritmo',
    'ritmo',
    'Cada sílaba es una palmada y entre palabras va un silencio.',
    {
      patrones: [
        ['«A-gua que no has de be-ber»', 'xx.x.x.x.x.xx'],
        ['«Más va-le tar-de que nun-ca»', 'x.xx.xx.x.xx'],
        ['«Ca-mi-nan-te no hay ca-mi-no»', 'xxxx.x.x.xxx'],
      ],
    },
  ),
  m6(
    'historia-danza',
    '📜',
    'La historia de la danza',
    'linea',
    'Ordena cómo llegaron nuestras danzas a ser lo que son hoy.',
    {
      lineas: [
        {
          titulo: 'Nuestras danzas',
          pasos:
            'Los pueblos originarios bailan en sus fiestas agrícolas>Llegan de España instrumentos como la guitarra y el violín>Nacen danzas mestizas como la cueca>Hoy se bailan en las entradas folklóricas',
        },
        {
          titulo: 'Una entrada folklórica',
          pasos:
            'Los fraternos ensayan durante meses>Preparan los trajes y las máscaras>Bailan en la entrada por las calles>Llegan al santuario y terminan la fiesta',
        },
      ],
    },
  ),
]

const t6 = hacer(6, 'tec')

const TEC_6 = [
  t6(
    'inventos',
    '🧶',
    'Inventos de nuestros pueblos',
    'parejas',
    'Tecnologías propias de las naciones y pueblos.',
    INVENTOS,
  ),
  t6(
    'semaforo',
    '🚦',
    'Programa el semáforo',
    'linea',
    'Ordena el programa del semáforo, como en Arduino.',
    {
      lineas: [
        {
          titulo: 'El semáforo',
          pasos:
            'Verde: los autos avanzan>Amarillo: los autos se preparan para parar>Rojo: los autos paran y cruzan los peatones>Vuelve el verde',
        },
        {
          titulo: 'El programa',
          pasos:
            'Encender la luz verde>Esperar 10 segundos>Apagar verde y encender amarillo>Esperar 3 segundos>Apagar amarillo y encender rojo>Esperar 10 segundos>Repetir desde el inicio',
        },
      ],
    },
  ),
  t6('bloques', '🧩', 'Bloques para Kusi', 'camino', 'Llega a la meta con el programa más corto.', {
    max: 10,
    mapas: [
      'K.#...|..#.#.|....#.|.##...|....#M',
      'K#....|.#.##.|...#..|##...#|M..#..',
      '......|.####.|.#..#.|.#M.#.|.##.#.|K.....',
    ],
  }),
]

const a6 = hacer(6, 'art')

const ART_6 = [
  a6(
    'arte-pueblos',
    '🏺',
    'Arte de nuestros pueblos',
    'parejas',
    'El arte aymara, quechua, guaraní y colonial.',
    {
      pregunta: '¿Cómo es {a}?',
      pares:
        'el tejido jalq’a=animales fantásticos en rojo y negro|el tejido de Tarabuco=franjas con escenas de la vida y la fiesta|el keru de Tiwanaku=vaso de cerámica con figuras|la máscara de la diablada=diablo con cuernos, víboras y dragones|el barroco mestizo de Potosí=iglesias con sirenas y frutos tallados en piedra|los templos de Chiquitos=iglesias de madera pintada con columnas talladas',
    },
  ),
  a6(
    'sombrea',
    '✏️',
    'Sombrea como artista',
    'pinta',
    'Composición y sombreado: dale volumen con sombras.',
    {
      lienzos: [
        ['Sombrea la pelota', '⚽'],
        ['Sombrea la manzana', '🍎'],
        ['Sombrea la montaña', '⛰️'],
      ],
    },
  ),
  a6('artistas', '🖌️', 'Artistas de Bolivia', 'parejas', 'Cada artista con su obra.', {
    pregunta: '¿Quién fue o es {a}?',
    pares:
      'Melchor Pérez de Holguín=pintor del arte colonial en Potosí|Marina Núñez del Prado=escultora de figuras andinas en piedra y madera|Cecilio Guzmán de Rojas=pintor indigenista de «El beso del ídolo»|María Luisa Pacheco=pintora abstracta inspirada en los Andes|Walter Solón Romero=muralista y grabador de «El Quijote»|Roberto Mamani Mamani=pintor de colores intensos de la cultura aymara',
  }),
]

const e6 = hacer(6, 'ef')

const EF_6 = [
  e6(
    'antes-durante',
    '💧',
    '¿Antes, durante o después?',
    'canastas',
    'Higiene e hidratación al hacer deporte.',
    {
      pregunta: '¿Cuándo toca {a}?',
      grupos: {
        '⏮️ Antes':
          'calentar y estirar suave|comer algo liviano dos horas antes|ponerse ropa y zapatillas cómodas',
        '▶️ Durante': 'tomar sorbos de agua en las pausas|respirar con ritmo|respetar las reglas',
        '⏭️ Después':
          'estirar y enfriar caminando|bañarse y cambiarse de ropa|comer algo nutritivo',
      },
    },
  ),
  e6('jugada', '🏀', 'Arma la jugada', 'dibujo', 'El básquet: la cancha y el sistema de juego.', {
    titulo: 'El básquet',
    partes:
      '🏀 El aro con su red=canasta|🎯 Desde ahí se lanzan los tiros libres=línea de tiro libre|🌈 Desde detrás de ella, el tiro vale 3 puntos=línea de triple|⛹️ Hay cinco por equipo en la cancha=jugadores|🔁 Botar la pelota mientras avanzas=dribling|🧱 Tapar el paso al rival sin moverte=cortina',
  }),
  e6(
    'tactica',
    '♛',
    'Táctica del ajedrez',
    'quehacer',
    'El ajedrez de Kusi: buenas ideas para jugar.',
    {
      pregunta: '¿Qué es mejor?',
      casos: [
        [
          'Empieza la partida.',
          'Mover los peones del centro y sacar caballos y alfiles',
          'Sacar la dama en la primera jugada',
          'Mover solo las torres',
        ],
        [
          'Ya saqué mis piezas.',
          'Enrocar para proteger al rey',
          'Dejar al rey en el centro',
          'Mover el rey hacia adelante',
        ],
        [
          'El rival puede comer mi pieza gratis.',
          'Defenderla o moverla a un lugar seguro',
          'Dejarla ahí',
          'Mover un peón lejano',
        ],
        [
          'Puedo cambiar mi peón por su dama.',
          '¡Hacer el cambio: la dama vale mucho más!',
          'No cambiar nunca',
          'Retroceder el peón',
        ],
        [
          'Ataco dos piezas a la vez.',
          'Es una horquilla: una de las dos caerá',
          'Es una mala jugada',
          'Es jaque mate',
        ],
        [
          'Gané la partida.',
          'Doy la mano al rival y le agradezco',
          'Me burlo del rival',
          'Tiro las piezas',
        ],
      ],
    },
  ),
]

export const JUEGOS = ampliar(
  [...CN_6, ...CS_6, ...ING_6, ...VAL_6, ...MUS_6, ...TEC_6, ...ART_6, ...EF_6],
  MAS_6,
)
