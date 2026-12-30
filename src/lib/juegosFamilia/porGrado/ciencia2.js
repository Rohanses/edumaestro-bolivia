/**
 * Los juegos de Ciencias, Inglés, Valores, Música, Técnica, Artes y Educación
 * Física de 2.° de Primaria. Se bajan sólo para un niño de 2.° (porGrado.js).
 * Moldes: ver ../ciencias.js. Lo que se repite entre grados: bancosCiencia.js.
 */
import {
  AGUAYO,
  ANTES_AHORA,
  ARMA_PLATO,
  AYUDA_CASA,
  CRUZA_SEGURO,
  DONDE_VIVE_1,
  INTERNET,
  INVENTOS,
  QUIERE_DECIR,
  TRANSPORTE,
  efBasico,
  escucha,
  hacer,
} from './bancosCiencia.js'
import { ampliar } from '../ampliar.js'
import { MAS_2 } from './mas2.js'

const n2 = hacer(2, 'cn')

const CN_2 = [
  n2('cuida-dana', '🌎', '¿Cuida o daña?', 'canastas', '¿Esto cuida o daña a la Madre Tierra?', {
    grupos: {
      '💚 Cuida':
        '🌳 plantar un árbol|🚰 cerrar el grifo|🗑️ botar la basura en su lugar|💡 apagar la luz que no se usa|🪴 regar las plantas|🛍️ volver a usar las bolsas',
      '💔 Daña':
        '🔥 quemar basura|🏞️ tirar basura al río|🪓 cortar árboles sin plantar otros|🔥 chaquear el monte|💦 dejar el grifo abierto|🥾 pisar las plantas del parque',
    },
  }),
  n2('donde-vive', '🏞️', '¿Dónde vive?', 'parejas', 'Cada animal tiene su casa.', DONDE_VIVE_1),
  n2(
    'cierra-grifo',
    '🚰',
    'Cierra el grifo',
    'quehacer',
    '¿Qué harías para cuidar el agua en la casa y la escuela?',
    {
      casos: [
        [
          'En la escuela, el grifo del baño gotea.',
          'Le aviso a la profe o al portero.',
          'Lo dejo así.',
          'Lo abro del todo.',
        ],
        [
          'Me lavo las manos.',
          'Cierro el grifo mientras me pongo jabón.',
          'Dejo el agua correr todo el rato.',
          'No me lavo para no gastar.',
        ],
        [
          'Mamá lava las verduras.',
          'Usamos una fuente y luego esa agua riega las plantas.',
          'Las lavamos con la manguera abierta.',
          'Botamos el agua a la calle.',
        ],
        [
          'Me ducho.',
          'Me baño rápido y cierro la ducha al enjabonarme.',
          'Me quedo una hora bajo el agua.',
          'Dejo la ducha abierta al salir.',
        ],
        [
          'Mis amigos juegan a mojarse con el agua del tanque.',
          'Les digo que esa agua es para todos.',
          'Juego con ellos hasta vaciarlo.',
          'Abro otro grifo.',
        ],
        [
          'Veo que el tanque de agua está destapado.',
          'Pido a un adulto que lo tape.',
          'Echo piedritas adentro.',
          'Me meto a jugar.',
        ],
      ],
    },
  ),
  n2('lugar-seguro', '🧯', 'El lugar seguro', 'quehacer', '¿A dónde vas y qué haces?', {
    pregunta: '¿Qué haces?',
    casos: [
      [
        'Empieza a temblar en el aula.',
        'Me agacho, me cubro bajo una mesa firme y me sujeto.',
        'Corro por las gradas empujando.',
        'Me paro junto a la ventana.',
      ],
      [
        'Pasó el temblor.',
        'Salgo con calma por la ruta señalada al punto de encuentro.',
        'Vuelvo a buscar mis juguetes.',
        'Me escondo en el baño.',
      ],
      [
        'El agua empieza a entrar a la casa por la lluvia.',
        'Voy con un adulto a un lugar alto.',
        'Me quedo en el piso de abajo.',
        'Salgo a la calle inundada.',
      ],
      [
        'El río está crecido.',
        'No lo cruzo y me alejo de la orilla.',
        'Lo cruzo saltando piedras.',
        'Me acerco a mirar.',
      ],
      [
        'Hay humo de un incendio.',
        'Salgo agachado, sin correr, y aviso a un adulto.',
        'Me escondo debajo de la cama.',
        'Abro todas las puertas para mirar.',
      ],
      [
        'La ladera del cerro empieza a caerse con la lluvia.',
        'Me alejo de la ladera y aviso.',
        'Subo a ver de cerca.',
        'Me quedo jugando al pie del cerro.',
      ],
    ],
  }),
  n2(
    'senales-tiempo',
    '🌦️',
    'Las señales del tiempo',
    'parejas',
    '¿Qué tiempo anuncian estas señales?',
    {
      pregunta: '¿Qué anuncia {a}?',
      pares:
        '☁️ el cielo con nubes negras y bajas=que pronto va a llover|🌌 la noche de invierno sin una nube=helada en la mañana|🌪️ el viento fuerte con mucho polvo=un ventarrón|⚡ los relámpagos y truenos=una tormenta eléctrica|☀️ el cielo azul sin nubes en verano=un día de mucho sol|🐸 el sapo que canta mucho (dicen los abuelos)=que llegan las lluvias',
    },
  ),
  n2('estaciones', '🍂', 'Las cuatro estaciones', 'linea', 'Ordena lo que pasa durante el año.', {
    lineas: [
      {
        titulo: 'Las estaciones en Bolivia',
        pasos:
          'Verano: llueve mucho (diciembre a marzo)>Otoño: se cosecha (marzo a junio)>Invierno: frío y heladas (junio a septiembre)>Primavera: salen las flores (septiembre a diciembre)',
      },
      // Las dos rondas son del año (dueño, 21-12-2026: la de «Un día» no era de estaciones).
      {
        titulo: 'El año en el campo',
        pasos:
          'Verano: con las lluvias crecen las plantas>Otoño: se cosechan la papa y el maíz>Invierno: hace frío y se hace chuño con las heladas>Primavera: se prepara la tierra y se siembra',
      },
    ],
  }),
  n2(
    'arma-sentidos',
    '👃',
    'Arma los sentidos',
    'dibujo',
    'Une cada parte del cuerpo con su sentido.',
    {
      titulo: 'Mis cinco sentidos',
      pregunta: '¿Qué sentido es?',
      partes:
        '👀 Los ojos=vista|👂 Las orejas=oído|👃 La nariz=olfato|👅 La lengua=gusto|✋ La piel=tacto',
    },
  ),
  n2('con-que-senti', '👂', '¿Con qué lo sentí?', 'canastas', '¿Qué sentido usaste?', {
    pregunta: '¿Con qué sentido notas {a}?',
    grupos: {
      '👃 Olfato':
        '🍞 el olor del pan recién horneado|🌹 el perfume de la flor|💨 el humo de la cocina',
      '👂 Oído': '🎶 el sonido de la zampoña|🐕 el ladrido del perro|🌧️ la lluvia en el techo',
      '👅 Gusto': '🍑 lo dulce del achachairú|🥣 lo salado de la sopa|🍋 lo ácido del limón',
      '✋ Tacto': '🦙 lo suave de la lana de llama|🧊 lo frío del hielo|🪨 lo áspero de la piedra',
      '👀 Vista': '🌈 los colores del arcoíris|🌕 la luz de la luna',
    },
  }),
  n2('arma-plato', '🍽️', 'Arma el plato', 'canastas', 'Pon cada alimento en su grupo.', ARMA_PLATO),
  n2('muevete', '🤸', 'Muévete y siéntete bien', 'quehacer', '¿Qué harías para sentirte mejor?', {
    casos: [
      [
        'Estoy muy cansado después de jugar.',
        'Tomo agua y descanso un rato.',
        'Sigo corriendo sin parar.',
        'Tomo una gaseosa grande.',
      ],
      [
        'Estoy triste.',
        'Le cuento a alguien de mi familia cómo me siento.',
        'Me lo guardo y no hablo con nadie.',
        'Rompo mis cosas.',
      ],
      [
        'Estoy enojado con mi hermano.',
        'Respiro hondo y después hablamos.',
        'Le pego.',
        'Le grito muy feo.',
      ],
      [
        'Pasé toda la tarde sentado frente a la pantalla.',
        'Salgo a jugar y a moverme.',
        'Sigo otra hora más.',
        'Me acuesto a ver más videos.',
      ],
      [
        'Estoy nervioso por la prueba.',
        'Respiro despacio y repaso con calma.',
        'No duermo en toda la noche.',
        'Lloro sin pedir ayuda.',
      ],
      ['Mi amigo está solo en el recreo.', 'Lo invito a jugar.', 'Me río de él.', 'Lo dejo solo.'],
    ],
  }),
  n2(
    'necesita-planta',
    '🪴',
    '¿Qué necesita la planta?',
    'canastas',
    '¿La planta necesita esto para vivir?',
    {
      pregunta: '¿La planta necesita {a}?',
      grupos: {
        '✅ Sí lo necesita':
          '💧 agua|☀️ la luz del sol|🟫 tierra buena|💨 aire|📏 espacio para crecer',
        '❌ No lo necesita': '🛍️ plástico|🍬 dulces|🥤 gaseosa|🔊 ruido fuerte|🎨 pintura',
      },
    },
  ),
  n2('semilla-arbol', '🌳', 'De semilla a árbol', 'linea', 'Ordena cómo crece una planta.', {
    lineas: [
      {
        titulo: 'Así crece',
        pasos:
          'La semilla está en la tierra>Con el agua, la semilla se hincha>Sale la raíz>Sale el tallito con sus primeras hojas>La planta crece>Da flores>Da frutos con semillas nuevas',
      },
      {
        titulo: 'Vamos a plantar',
        pasos:
          'Hacemos un hoyo en la tierra>Ponemos la semilla>La tapamos con tierra>La regamos>Esperamos que brote',
      },
    ],
  }),
  n2(
    'animales-ayudan',
    '🐝',
    'Animales que ayudan',
    'parejas',
    'Cada animal ayuda a la naturaleza.',
    {
      pregunta: '¿Cómo ayuda {a}?',
      pares:
        '🐝 la abeja=lleva el polen de flor en flor|🐦 el pájaro=riega semillas cuando vuela|🪱 la lombriz=afloja y abona la tierra|🦇 el murciélago=come muchos mosquitos de noche|🐸 el sapo=come los bichos de la chacra|🦅 el cóndor=limpia el campo comiendo animales muertos',
    },
  ),
  n2(
    'duro-blando',
    '🪨',
    '¿Duro o blando?',
    'canastas',
    'Tócalo con la imaginación: ¿es duro o blando?',
    {
      grupos: {
        '🪨 Duro':
          '🪨 la piedra|🔩 el clavo|🪵 la madera de la mesa|🍾 el vidrio de la botella|🥄 la cuchara de metal',
        '☁️ Blando': '🧶 la lana|🧽 la esponja|🍞 la masa del pan|🛏️ la almohada|☁️ el algodón',
      },
    },
  ),
]

const s2 = hacer(2, 'cs')

const CS_2 = [
  s2(
    'ayuda-casa',
    '🏠',
    '¿Quién ayuda en casa?',
    'canastas',
    'En casa todos ayudamos, niñas y niños igual. ¿Quién lo hace?',
    AYUDA_CASA,
  ),
  s2(
    'reglas-curso',
    '🏫',
    'Las reglas del curso',
    'quehacer',
    'Para convivir bien en el curso, ¿qué harías?',
    {
      casos: [
        [
          'Quiero hablar en clase.',
          'Levanto la mano y espero mi turno.',
          'Grito más fuerte que todos.',
          'Interrumpo a la profe.',
        ],
        [
          'Un compañero no tiene lápiz.',
          'Le presto el mío.',
          'Me río de él.',
          'Escondo mis lápices.',
        ],
        [
          'Se me cae basura al piso.',
          'La recojo y la boto al basurero.',
          'La pateo debajo de la mesa.',
          'La dejo ahí.',
        ],
        [
          'Pierdo en un juego.',
          'Felicito al que ganó.',
          'Me enojo y rompo el juego.',
          'Digo que hizo trampa.',
        ],
        [
          'Mi compañera está hablando y yo quiero decir algo.',
          'Escucho y espero que termine.',
          'Le hablo encima.',
          'Me burlo de lo que dice.',
        ],
        [
          'Rompo sin querer el lápiz de mi amiga.',
          'Le pido disculpas y la ayudo.',
          'Digo que no fui yo.',
          'Lo escondo.',
        ],
      ],
    },
  ),
  s2(
    'antes-hoy',
    '🕯️',
    'Antes y ahora',
    'parejas',
    '¿Cómo era antes y cómo es ahora?',
    ANTES_AHORA,
  ),
  s2(
    'historia-barrio',
    '🏘️',
    'La historia de mi barrio',
    'linea',
    'Ordena cómo cambió la comunidad.',
    {
      lineas: [
        {
          titulo: 'Mi barrio',
          pasos:
            'Primero solo había campo y chacras>Llegaron las primeras familias e hicieron casas de adobe>Abrieron la escuela y la plaza>Llegaron el agua y la luz>Hoy hay calles, micros y más vecinos',
        },
        {
          titulo: 'Mi historia',
          pasos:
            'Nací>Aprendí a caminar>Fui al kínder>Entré a 1.° de Primaria>Ahora estoy en 2.° de Primaria',
        },
      ],
    },
  ),
  s2('transporte', '🚌', '¿Por tierra, aire o agua?', 'canastas', '¿Por dónde viaja?', TRANSPORTE),
  s2('quien-ayuda', '🚒', '¿Quién me ayuda?', 'parejas', 'Las instituciones de mi municipio.', {
    pregunta: '¿Quién te ayuda si {a}?',
    pares:
      '🤒 te enfermas=la posta de salud|🔥 hay un incendio=los bomberos|👜 te roban algo=la policía|🛣️ hay que arreglar la calle=la alcaldía|📚 quieres leer libros=la biblioteca|🧒 alguien te maltrata=la Defensoría de la Niñez',
  }),
  s2('saludos', '👋', 'Saludos de mi tierra', 'parejas', 'Une cada saludo con su idioma.', {
    pregunta: '¿Cómo se dice {a}?',
    pares:
      '👋 «¿cómo estás?» en quechua=Imaynalla|👋 «¿cómo estás?» en aymara=Kamisaki|👋 «¿cómo estás?» en guaraní=Mbaéichapa|🙏 «gracias» en quechua=Sulpayki|🙏 «gracias» en aymara=Yuspajara|🙏 «gracias» en guaraní=Yasoropai',
  }),
  s2(
    'cultura-instrumento',
    '🎻',
    '¿De qué cultura es?',
    'parejas',
    'Une cada instrumento con su lugar.',
    {
      pregunta: '¿De dónde es {a}?',
      pares:
        '🎻 el violín chiquitano=de la Chiquitanía, en Santa Cruz|🪈 la tarka=de los aymaras del altiplano|📯 el erke=de Tarija|🎺 el bajón=de los mojeños del Beni|🪕 el charango=de los Andes del norte de Potosí',
    },
  ),
  s2('cruza-seguro', '🚸', 'Cruza seguro', 'quehacer', 'Educación vial: ¿qué harías?', {
    casos: CRUZA_SEGURO,
  }),
  s2(
    'hecho-bolivia',
    '🇧🇴',
    'Hecho en Bolivia',
    'mapa',
    '¿De qué región de Bolivia viene este producto?',
    {
      pregunta: '¿De dónde viene {a}?',
      grupos: {
        '🏔️ Altiplano': '🌾 la quinua real|🥔 el chuño|🦙 la lana de alpaca|🐟 la trucha del lago',
        '⛰️ Valles': '🍑 el durazno|🍇 la uva de Tarija|🌽 el maíz',
        '🌴 Llanos y Amazonía': '🌰 la castaña|🍫 el cacao|🍚 el arroz|🥩 la carne del Beni',
      },
    },
  ),
  s2('ayni', '🤝', 'Ayni, minka o faena', 'canastas', '¿Qué forma de trabajo comunitario es?', {
    grupos: {
      '🤝 Ayni (hoy por ti, mañana por mí)':
        'Hoy te ayudo a sembrar y mañana tú me ayudas a mí.|Ayudo a mi vecino a techar su casa y él me ayudará con la mía.|Cocinamos para la fiesta de una familia y ellos lo harán en la nuestra.',
      '🌽 Minka (ayuda que se paga con productos)':
        'Ayudo a una familia en su cosecha y me pagan con papa.|Trabajo un día en la chacra del vecino y me da parte del maíz.',
      '🛠️ Faena (trabajo de toda la comunidad)':
        'Toda la comunidad limpia el canal de riego.|Los vecinos arreglan juntos el camino.|Todos pintamos juntos la escuela.',
    },
  }),
  s2('simbolos', '🇧🇴', 'Los símbolos de Bolivia', 'parejas', 'Une cada símbolo con cómo es.', {
    pregunta: '¿Cómo es {a}?',
    pares:
      '🇧🇴 la bandera=roja, amarilla y verde|🟥 la wiphala=cuadritos de siete colores|🌺 la kantuta=flor del altiplano, roja, amarilla y verde|🌸 el patujú=flor del oriente, roja, amarilla y verde|🛡️ el escudo=tiene el cerro de Potosí, la alpaca y el sol|🎵 el himno=empieza «Bolivianos, el hado propicio»|🎗️ la escarapela=se lleva en el pecho en las fechas cívicas',
  }),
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

const m2 = hacer(2, 'mus')

const MUS_2 = [
  m2(
    'fuerte-suave',
    '🔊',
    '¿Fuerte o suave?',
    'canastas',
    'La intensidad del sonido: ¿suena fuerte o suave?',
    {
      grupos: {
        '🔊 Fuerte': 'el trueno|la banda en el desfile|el bombo|la sirena de los bomberos',
        '🔉 Suave': 'un secreto al oído|la lluvia fina|el canto de un pajarito|la canción de cuna',
      },
    },
  ),
  m2(
    'figuras',
    '🎵',
    'Redonda, blanca, negra',
    'parejas',
    'Las figuras musicales y cuánto duran.',
    {
      pregunta: '¿Cuánto dura {a}?',
      pares:
        'la redonda=4 tiempos|la blanca=2 tiempos|la negra=1 tiempo|la corchea=medio tiempo|la semicorchea=un cuarto de tiempo',
    },
  ),
  m2('repite', '👏', 'Repite el ritmo', 'ritmo', 'Mira el ritmo, escúchalo y repítelo.', {
    patrones: [
      ['Dos y silencio', 'xx.xx.'],
      ['Paso de llama', 'x.xxx.xx'],
      ['Saltito', 'x..xx..x'],
    ],
  }),
  m2('pon-nota', '🎼', 'Pon la nota', 'dibujo', 'Las partes de la música escrita.', {
    titulo: 'El pentagrama',
    partes:
      '🎼 Cinco líneas y cuatro espacios donde se escribe la música=pentagrama|🔑 El signo del inicio que da nombre a las notas=clave de sol|📏 La raya que separa los compases=barra de compás|🔢 Los números del inicio, como 2/4=indicador de compás|🎵 El palito de la nota=plica',
  }),
  m2('baila', '💃', 'Baila libre', 'reto', 'A moverse con la música, en familia.', {
    pasos:
      'Pongan una canción boliviana que les guste.|Muévete como quieras: rápido si la música es rápida, lento si es lenta.|Cuando la música pare, ¡quédate como estatua!|Después, inventa un paso y enséñaselo a tu familia.',
    papa: 'Pare la música de vez en cuando. Baile con su hija o hijo.',
  }),
]

const t2 = hacer(2, 'tec')

const TEC_2 = [
  t2(
    'inventos',
    '🧶',
    'Inventos de nuestros pueblos',
    'parejas',
    'Tecnologías propias de las naciones y pueblos.',
    INVENTOS,
  ),
  t2('arma-robot', '🤖', 'Arma el robot', 'dibujo', 'Las partes de un robot.', {
    titulo: 'Mi robot',
    partes:
      '🧠 Piensa y da las órdenes=procesador|👀 Mira lo que hay alrededor=sensores|⚙️ Hace mover las ruedas=motor|🔋 Le da energía=batería|🦾 Agarra las cosas=pinza|🛞 Le sirven para avanzar=ruedas',
  }),
  t2(
    'internet',
    '🛡️',
    'Seguro en internet',
    'quehacer',
    'Navegar y hacer videollamadas con cuidado. ¿Qué harías?',
    { casos: INTERNET },
  ),
]

const a2 = hacer(2, 'art')

const ART_2 = [
  a2(
    'aguayo',
    '🧶',
    'Pinta el aguayo',
    'quehacer',
    'Los diseños de los pueblos repiten sus figuras. ¿Qué sigue?',
    {
      pregunta: '¿Qué sigue en el aguayo?',
      casos: AGUAYO,
    },
  ),
  a2(
    'repasa-letra',
    '🔤',
    'Repasa la letra',
    'pinta',
    'La caligrafía: repasa la letra grande con el dedo.',
    {
      lienzos: [
        ['La letra A', 'A'],
        ['La letra M', 'M'],
        ['La letra S', 'S'],
        ['La letra g', 'g'],
      ],
    },
  ),
  a2(
    'barquito',
    '⛵',
    'El barquito de papel',
    'reto',
    'Origami: dobla papel sin tijera ni pegamento.',
    {
      pasos:
        'Dobla una hoja por la mitad, de arriba hacia abajo.|Dobla las dos esquinas de arriba hacia el centro: queda un triángulo.|Dobla hacia arriba la tira de abajo, una de cada lado.|Abre por el medio y junta las puntas: queda un cuadrado.|Dobla las puntas de abajo hacia arriba, una de cada lado.|Abre otra vez por el medio y junta las puntas.|Tira con cuidado de las puntas de arriba hacia afuera: ¡listo el barquito!',
      papa: 'Ayude en los dobleces difíciles. Prueben si flota en una fuente con agua.',
    },
  ),
]

export const JUEGOS = ampliar(
  [...CN_2, ...CS_2, ...ING_2, ...VAL_2, ...MUS_2, ...TEC_2, ...ART_2, ...efBasico(2)],
  MAS_2,
)
