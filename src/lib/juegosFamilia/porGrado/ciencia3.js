/**
 * Los juegos de Ciencias, Inglés, Valores, Música, Técnica, Artes y Educación
 * Física de 3.° de Primaria. Se bajan sólo para un niño de 3.° (porGrado.js).
 * Moldes: ver ../ciencias.js. Lo que se repite entre grados: bancosCiencia.js.
 */
import {
  ARMA_PLATO,
  DANZAS,
  DONDE_VIVE_3,
  INTERNET,
  INVENTOS,
  MEZCLA,
  efBasico,
  escucha,
  hacer,
} from './bancosCiencia.js'
import { ampliar } from '../ampliar.js'
import { MAS_3 } from './mas3.js'

const n3 = hacer(3, 'cn')

const CN_3 = [
  n3('sube-montana', '⛰️', 'Sube la montaña', 'mapa', '¿En qué piso ecológico vive o crece?', {
    pregunta: '¿Dónde vive o crece {a}?',
    grupos: {
      '🏔️ Altiplano': '🦙 la vicuña|🌾 la quinua|🦅 el cóndor|🌿 la totora del lago',
      '⛰️ Valle': '🍑 el durazno|🌽 el maíz|🍇 la uva|🌳 el molle',
      '🌿 Yungas': '☕ el café|🍊 la mandarina|🐻 el jucumari|🍌 el plátano',
      '🌴 Llanos': '🐬 el bufeo|🦜 la paraba|🐊 el lagarto|🐄 el ganado del Beni',
    },
  }),
  n3(
    'donde-vive',
    '🏞️',
    '¿Dónde vive?',
    'parejas',
    'Más animales de Bolivia y su casa.',
    DONDE_VIVE_3,
  ),
  n3(
    'agua-segura',
    '💧',
    'El agua segura',
    'quehacer',
    '¿Qué harías para tomar agua sin enfermarte?',
    {
      casos: [
        [
          'El agua del grifo salió turbia.',
          'La hiervo antes de tomarla.',
          'La tomo así nomás.',
          'Le pongo azúcar y la tomo.',
        ],
        [
          'Tengo sed en el campo y veo un charco.',
          'Espero y tomo agua hervida que traje.',
          'Tomo del charco.',
          'Tomo agua del canal de riego.',
        ],
        [
          'Voy a comer.',
          'Me lavo las manos con agua y jabón.',
          'Como con las manos sucias.',
          'Solo me soplo las manos.',
        ],
        [
          'Vamos a comer fruta.',
          'La lavamos con agua limpia.',
          'La comemos sin lavar.',
          'La limpiamos con la polera.',
        ],
        [
          'Usé el baño.',
          'Echo agua o jalo la cadena y me lavo las manos.',
          'Salgo sin lavarme las manos.',
          'Me seco las manos en la ropa sin lavarlas.',
        ],
        [
          'El agua hervida ya se enfrió.',
          'La guardo en un recipiente limpio y tapado.',
          'La dejo destapada al sol.',
          'La mezclo con agua del charco.',
        ],
      ],
    },
  ),
  n3(
    'mochila',
    '🎒',
    'La mochila de emergencia',
    'canastas',
    '¿Esto va en la mochila de emergencia?',
    {
      pregunta: '¿Llevas {a} en la mochila de emergencia?',
      grupos: {
        '🎒 Sí, va':
          '💧 agua embotellada|🔦 una linterna|🩹 un botiquín|📢 un silbato|🧥 ropa abrigada|🍪 comida que no se daña',
        '🚫 No va':
          '📺 el televisor|🎮 la consola de juegos|🍲 una olla grande|🧸 todos los juguetes|🪞 el espejo grande',
      },
    },
  ),
  n3('dia-ano', '🌍', 'Día, noche y año', 'dibujo', '¿Cómo se mueven la Tierra y la Luna?', {
    titulo: 'La Tierra y el Sol',
    pregunta: '¿Qué es?',
    partes:
      '🔄 La Tierra gira sobre sí misma en un día=rotación|☀️ La Tierra da una vuelta alrededor del Sol en un año=traslación|🌞 La mitad de la Tierra que mira al Sol=el día|🌑 La mitad de la Tierra que no mira al Sol=la noche|⭐ La estrella que nos da luz y calor=el Sol|🌙 Gira alrededor de la Tierra=la Luna',
  }),
  n3('ciclo-rana', '🐸', 'El ciclo de vida', 'linea', 'Ordena cómo crece cada animal.', {
    lineas: [
      {
        titulo: 'La rana',
        pasos:
          'Huevos en el agua>Renacuajo con cola>Renacuajo con patas de atrás>Ranita con cuatro patas y cola corta>Rana adulta',
      },
      { titulo: 'La mariposa', pasos: 'Huevo en la hoja>Oruga que come hojas>Crisálida>Mariposa' },
      { titulo: 'La gallina', pasos: 'Huevo>El pollito rompe la cáscara>Pollito>Gallina' },
    ],
  }),
  n3(
    'semilla-arbol',
    '🌳',
    'De semilla a árbol',
    'linea',
    'Ordena cómo crece y cómo se reforesta.',
    {
      lineas: [
        {
          titulo: 'Así crece',
          pasos:
            'La semilla está en la tierra>Sale la raíz>Sale el tallito con sus primeras hojas>La planta crece>Da flores>Da frutos con semillas nuevas',
        },
        {
          titulo: 'Reforestamos el cerro',
          pasos:
            'Elegimos plantas nativas, como la queñua o el molle>Cavamos el hoyo>Plantamos el plantín>Lo regamos>Lo cuidamos mientras crece',
        },
      ],
    },
  ),
  n3(
    'huesos',
    '🦴',
    '¿Tiene huesos?',
    'canastas',
    '¿Este animal tiene columna y huesos por dentro?',
    {
      grupos: {
        '🦴 Vertebrado (con huesos)':
          '🦅 el cóndor|🦎 el lagarto|🦙 la llama|🐸 el sapo|🐟 el pez|🐕 el perro|🐍 la víbora',
        '🐛 Invertebrado (sin huesos)':
          '🕷️ la araña|🪱 el gusano|🦋 la mariposa|🐌 el caracol|🐜 la hormiga|🐙 el pulpo',
      },
    },
  ),
  n3('estados', '🧊', '¿Sólido, líquido o gas?', 'canastas', '¿En qué estado está?', {
    grupos: {
      '🧊 Sólido': '🧊 el hielo|🪨 la piedra|🥄 la cuchara|🥔 el chuño',
      '💧 Líquido': '🍵 el api caliente|🥛 la leche|🏞️ el agua del río|🫗 el aceite',
      '💨 Gas':
        '♨️ el vapor de la olla|🎈 el aire del globo|🚿 el vapor de la ducha caliente|🌬️ el aire que respiramos',
    },
  }),
  n3('calor', '🔥', '¿Qué hace el calor?', 'parejas', '¿Qué le pasa con el calor?', {
    pregunta: '¿Qué le pasa a {a} con el calor?',
    pares:
      '🧊 el hielo al sol=se vuelve agua|♨️ el agua en la olla al fuego=hierve y sale vapor|🧈 la mantequilla en la sartén=se pone líquida|🍞 la masa del pan en el horno=se infla y se cuece|👕 la ropa mojada al sol=se seca|🕯️ la vela encendida=su cera se derrite y gotea',
  }),
  n3('cuerpo-dentro', '❤️', 'El cuerpo por dentro', 'dibujo', 'Pon cada órgano en su lugar.', {
    titulo: 'Mi cuerpo por dentro',
    partes:
      '🧠 Piensa y manda las órdenes=cerebro|❤️ Bombea la sangre a todo el cuerpo=corazón|🫁 Toman el aire cuando respiras=pulmones|🍽️ Recibe la comida y la mezcla=estómago|🌀 Es largo y enrollado y saca lo bueno de la comida=intestino|🦴 Sostienen el cuerpo=huesos',
  }),
  n3('arma-plato', '🍽️', 'Arma el plato', 'canastas', 'Pon cada alimento en su grupo.', ARMA_PLATO),
  n3('me-cuido', '🛡️', 'Me cuido y cuido a otros', 'quehacer', '¿Qué harías para estar seguro?', {
    casos: [
      [
        'Un desconocido me ofrece dulces para que suba a su auto.',
        'Digo que no, me alejo y aviso a un adulto de confianza.',
        'Subo porque los dulces son ricos.',
        'Me quedo hablando con él.',
      ],
      [
        'Mis amigos juegan con fósforos.',
        'No juego y aviso a un adulto.',
        'Juego también.',
        'Les traigo papel para quemar.',
      ],
      [
        'Encuentro pastillas en la mesa.',
        'No las toco y aviso a un adulto.',
        'Me las como porque parecen dulces.',
        'Se las doy a mi hermanito.',
      ],
      [
        'Veo un cable pelado en el piso.',
        'No lo toco y aviso.',
        'Lo toco para ver qué pasa.',
        'Lo piso con los pies mojados.',
      ],
      [
        'Me caigo y me raspo la rodilla.',
        'Lavo la herida con agua limpia y aviso.',
        'Me pongo tierra encima.',
        'No le digo a nadie.',
      ],
      [
        'Un compañero se siente mal en clase.',
        'Aviso a la profe.',
        'Me río de él.',
        'Lo dejo solo.',
      ],
    ],
  }),
]

const s3 = hacer(3, 'cs')

const CS_3 = [
  s3(
    'municipio',
    '🏛️',
    '¿Quién hace qué en el municipio?',
    'parejas',
    'Une cada autoridad con lo que hace.',
    {
      pregunta: '¿Qué hace {a}?',
      pares:
        '🧑‍💼 el alcalde=dirige el gobierno municipal|🏛️ el concejo municipal=hace las leyes del municipio y vigila al alcalde|🏘️ la junta vecinal=representa a los vecinos del barrio|👮 la policía=cuida la seguridad|🚒 los bomberos=apagan incendios y rescatan|🏥 la posta de salud=atiende a los enfermos',
    },
  ),
  s3(
    'elige',
    '🗳️',
    'Elige a tu representante',
    'quehacer',
    'Hay elección en el curso. ¿Qué harías?',
    {
      casos: [
        [
          'Hay que elegir al presidente del curso.',
          'Cada uno vota en secreto por quien quiere.',
          'Vota solo el más grande.',
          'Elige la profe sin preguntar.',
        ],
        [
          'Un amigo me pide votar por él a cambio de dulces.',
          'Voto por quien creo que hará un buen trabajo.',
          'Voto por él por los dulces.',
          'Le pido más dulces.',
        ],
        [
          'Ganó alguien por quien no voté.',
          'Respeto el resultado y colaboro.',
          'Me enojo y no ayudo en nada.',
          'Pido que se repita hasta que gane el mío.',
        ],
        [
          'Quiero ser candidata.',
          'Cuento mis propuestas a mis compañeros.',
          'Hablo mal de los otros candidatos.',
          'Regalo cosas para que voten por mí.',
        ],
        [
          'Alguien quiere votar dos veces.',
          'Le digo que cada uno vota una sola vez.',
          'Lo ayudo a votar dos veces.',
          'Voto tres veces yo.',
        ],
        [
          'El representante elegido no cumple lo que prometió.',
          'Le recordamos sus promesas con respeto.',
          'Le gritamos y lo empujamos.',
          'No decimos nada nunca.',
        ],
      ],
    },
  ),
  s3('produccion', '🐄', '¿Agricultura, ganadería o industria?', 'canastas', '¿Qué actividad es?', {
    grupos: {
      '🌾 Agricultura': '🥔 sembrar papa|🌽 cosechar maíz|🌾 cultivar quinua|🍇 cuidar las uvas',
      '🐄 Ganadería': '🦙 criar llamas|🐄 ordeñar vacas|🐑 criar ovejas|🐔 criar gallinas',
      '🏭 Industria':
        '🍝 fabricar fideos|🧱 hacer ladrillos en la fábrica|🥤 embotellar refrescos|🧵 hacer telas en una fábrica',
    },
  }),
  s3(
    'lugares',
    '📍',
    'Lugares famosos de Bolivia',
    'mapa',
    '¿En qué departamento está este lugar?',
    {
      pregunta: '¿En qué departamento está {a}?',
      grupos: {
        'La Paz': '🗿 Tiwanaku',
        Potosí: '🧂 el salar de Uyuni',
        Chuquisaca: '🏛️ la Casa de la Libertad',
        Cochabamba: '✝️ el Cristo de la Concordia',
        'Santa Cruz': '⛪ las misiones jesuíticas de Chiquitos',
        Oruro: '🎭 el Carnaval con la Diablada',
        Tarija: '🍇 el valle de los viñedos',
        Beni: '🌾 los llanos de Moxos',
        Pando: '🌰 los bosques de castaña',
      },
    },
  ),
  s3('fecha-hecho', '🗓️', 'La fecha y su hecho', 'parejas', '¿Qué se celebra en esta fecha?', {
    pregunta: '¿Qué se celebra el {a}?',
    pares:
      '🗓️ 6 de agosto=la independencia de Bolivia|🗓️ 16 de julio=el aniversario de La Paz|🗓️ 14 de septiembre=el aniversario de Cochabamba|🗓️ 24 de septiembre=el aniversario de Santa Cruz|🗓️ 25 de mayo=el aniversario de Chuquisaca|🗓️ 10 de febrero=el aniversario de Oruro|🗓️ 10 de noviembre=el aniversario de Potosí|🗓️ 15 de abril=el aniversario de Tarija|🗓️ 18 de noviembre=el aniversario del Beni',
  }),
  s3(
    'convivir',
    '🤝',
    'Convivir seguros',
    'quehacer',
    'Dialogar es mejor que pelear. ¿Qué harías?',
    {
      casos: [
        [
          'Hay una pelea en el recreo.',
          'Me alejo y aviso a un profesor.',
          'Me meto a pelear.',
          'Grito «¡pelea, pelea!».',
        ],
        [
          'Alguien me molesta todos los días.',
          'Le digo que pare y lo cuento a un adulto.',
          'Me quedo callado siempre.',
          'Lo molesto más fuerte.',
        ],
        [
          'Dos amigos discuten por la pelota.',
          'Les propongo jugar por turnos.',
          'Me llevo la pelota.',
          'Les digo que se peguen.',
        ],
        [
          'No estoy de acuerdo con la idea del grupo.',
          'Doy mi opinión con respeto y escucho.',
          'Me voy enojado.',
          'Rompo el trabajo.',
        ],
        [
          'Llegó un compañero nuevo y no conoce a nadie.',
          'Lo invito a jugar.',
          'Me burlo de su forma de hablar.',
          'No lo dejo sentarse.',
        ],
        [
          'Alguien dice una mentira sobre mí.',
          'Hablo con calma y pido ayuda a la profe.',
          'Digo una mentira peor de él.',
          'Le pego.',
        ],
      ],
    },
  ),
  s3(
    'noticia-publicidad',
    '📰',
    '¿Noticia o publicidad?',
    'canastas',
    '¿Te informa o te quiere vender algo?',
    {
      grupos: {
        '📰 Noticia (informa)':
          'Hoy llovió fuerte en Cochabamba y se inundaron dos calles.|La alcaldía inauguró una escuela nueva.|La selección ganó su partido 2 a 1.|Mañana habrá corte de agua en la zona sur.',
        '📢 Publicidad (quiere vender)':
          '¡Compra la gaseosa más rica del mundo!|Zapatillas con descuento, ¡solo hoy!|Con este champú tu pelo brillará como nunca.|¡Llama ya y llévate dos por uno!',
      },
    },
  ),
  s3(
    'capitales',
    '🏙️',
    'Departamentos y capitales',
    'parejas',
    'Une cada departamento con su capital.',
    {
      pregunta: '¿Cuál es la capital de {a}?',
      pares:
        'Chuquisaca=Sucre|La Paz=La Paz|Cochabamba=Cochabamba|Oruro=Oruro|Potosí=Potosí|Tarija=Tarija|Santa Cruz=Santa Cruz de la Sierra|Beni=Trinidad|Pando=Cobija',
    },
  ),
  s3(
    'recursos',
    '⛏️',
    '¿Se acaba o se renueva?',
    'canastas',
    'Los recursos naturales: ¿se acaban o se renuevan?',
    {
      grupos: {
        '♻️ Se renueva (si lo cuidamos)':
          '💧 el agua|🌳 el bosque|🌬️ el viento|☀️ la luz del sol|🐟 los peces del lago',
        '⛏️ Se acaba': '🔥 el gas natural|⛏️ el estaño|🥈 la plata|🛢️ el petróleo|⚙️ el zinc',
      },
    },
  ),
  s3(
    'pueblos',
    '🧑‍🤝‍🧑',
    'Pueblos de Bolivia',
    'mapa',
    '¿En qué región vive tradicionalmente este pueblo?',
    {
      pregunta: '¿Dónde vive el pueblo {a}?',
      grupos: {
        '🏔️ Altiplano': 'aymara|uru',
        '⛰️ Valles': 'quechua',
        '🌾 Chaco': 'guaraní|weenhayek',
        '🌴 Llanos y Amazonía': 'mojeño|chiquitano|tacana',
      },
    },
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

const m3 = hacer(3, 'mus')

const MUS_3 = [
  m3(
    'agudo-grave',
    '🎶',
    '¿Agudo o grave?',
    'canastas',
    'La altura del sonido: ¿es agudo (fino) o grave (grueso)?',
    {
      grupos: {
        '🐦 Agudo (fino)':
          'el silbido|el canto del pajarito|el pito del árbitro|el llanto de un bebé',
        '🐻 Grave (grueso)': 'el bombo|el trueno|el mugido de la vaca|la tuba de la banda',
      },
    },
  ),
  m3(
    'viento',
    '🪈',
    'Zampoña, quena, tarka',
    'parejas',
    'Los instrumentos de viento de los Andes.',
    {
      pregunta: '¿Cómo es {a}?',
      pares:
        'la zampoña (siku)=tubos de caña atados en filas|la quena=flauta de caña con una muesca para soplar|la tarka=flauta de madera, de sonido fuerte|el pinkillo=flauta de caña de las fiestas de lluvia|el pututu=cuerno de toro que se sopla para llamar',
    },
  ),
  m3('danzas', '💃', 'Danzas de Bolivia', 'mapa', '¿De qué región es esta danza?', DANZAS),
]

const t3 = hacer(3, 'tec')

const TEC_3 = [
  t3(
    'inventos',
    '🧶',
    'Inventos de nuestros pueblos',
    'parejas',
    'Tecnologías propias de las naciones y pueblos.',
    INVENTOS,
  ),
  t3('arma-robot', '🤖', 'Arma el robot', 'dibujo', 'Las partes de un robot.', {
    titulo: 'Mi robot',
    partes:
      '🧠 Piensa y da las órdenes=procesador|👀 Mira lo que hay alrededor=sensores|⚙️ Hace mover las ruedas=motor|🔋 Le da energía=batería|🦾 Agarra las cosas=pinza|🛞 Le sirven para avanzar=ruedas|💡 Avisan con luz=LED',
  }),
  t3(
    'camino',
    '🦙',
    'Kusi esquiva las piedras',
    'camino',
    'Programa el camino sin chocar con las piedras.',
    {
      mapas: ['K..#|.#..|...#|#..M', 'K#..|.#.#|...M|##..', '....|K##.|...#|.#M.'],
    },
  ),
  t3(
    'internet',
    '🛡️',
    'Seguro en internet',
    'quehacer',
    'Navegar y hacer videollamadas con cuidado. ¿Qué harías?',
    { casos: INTERNET },
  ),
]

const a3 = hacer(3, 'art')

const ART_3 = [
  a3(
    'sombra',
    '🌳',
    '¿Dónde va la sombra?',
    'quehacer',
    'La luz y la sombra: la sombra cae al otro lado de la luz.',
    {
      pregunta: '¿Dónde cae la sombra?',
      casos: [
        [
          '☀️ El sol está a la izquierda del árbol.',
          'A la derecha del árbol',
          'A la izquierda del árbol',
          'Encima del árbol',
        ],
        [
          '☀️ El sol está a la derecha de la casa.',
          'A la izquierda de la casa',
          'A la derecha de la casa',
          'No hay sombra',
        ],
        [
          '🔦 La linterna alumbra la pelota desde arriba.',
          'Debajo de la pelota',
          'Encima de la pelota',
          'Al lado de la linterna',
        ],
        [
          '🕯️ La vela está delante de mi mano.',
          'Detrás de mi mano, en la pared',
          'Delante de la vela',
          'En el techo',
        ],
        [
          '☀️ Es mediodía y el sol está justo arriba.',
          'Una sombra cortita, a mis pies',
          'Una sombra muy larga',
          'No hay sombra nunca',
        ],
        [
          '🌅 Atardece y el sol está bajito.',
          'Una sombra muy larga',
          'Una sombra cortita',
          'Ninguna sombra',
        ],
      ],
    },
  ),
  a3(
    'mezcla',
    '🎨',
    'Mezcla colores',
    'quehacer',
    'Colores primarios y secundarios: ¿qué color sale?',
    {
      pregunta: '¿Qué color sale?',
      casos: MEZCLA,
    },
  ),
  a3('collage', '🖼️', 'Collage de mi tierra', 'reto', 'Un collage con material reciclado.', {
    pasos:
      'Junta revistas, papeles de colores, hojas secas y semillas.|Dibuja con lápiz un paisaje de tu tierra en una hoja.|Recorta o rasga pedacitos de papel.|Pégalos sobre el dibujo, llenando cada parte con un color.|Ponle un título a tu collage.',
    papa: 'Que use tijera de punta redonda. Pregúntele qué lugar de su tierra hizo.',
  }),
]

export const JUEGOS = ampliar(
  [...CN_3, ...CS_3, ...ING_3, ...VAL_3, ...MUS_3, ...TEC_3, ...ART_3, ...efBasico(3)],
  MAS_3,
)
