/**
 * Los juegos de Ciencias, Inglés, Valores, Música, Técnica, Artes y Educación
 * Física de 5.° de Primaria. Se bajan sólo para un niño de 5.° (porGrado.js).
 * Moldes: ver ../ciencias.js. Lo que se repite entre grados: bancosCiencia.js.
 */
import {
  INVENTOS,
  MAPA_CAMBIO,
  QUIERE_DECIR,
  VIENTO_CUERDA_PERCUSION,
  escucha,
  hacer,
} from './bancosCiencia.js'
import { ampliar } from '../ampliar.js'
import { MAS_5 } from './mas5.js'

const n5 = hacer(5, 'cn')

const CN_5 = [
  n5(
    'sube-montana',
    '⛰️',
    'Sube la montaña: ríos y cuencas',
    'mapa',
    '¿A qué cuenca de Bolivia pertenece?',
    {
      pregunta: '¿A qué cuenca pertenece {a}?',
      grupos: {
        '🏔️ Cuenca del Altiplano': '🌊 el lago Titicaca|🏞️ el río Desaguadero|🌊 el lago Poopó',
        '🌳 Cuenca del Amazonas':
          '🏞️ el río Beni|🏞️ el río Mamoré|🏞️ el río Madre de Dios|🏞️ el río Iténez',
        '🌾 Cuenca del Plata': '🏞️ el río Pilcomayo|🏞️ el río Bermejo|🏞️ el río Paraguay',
      },
    },
  ),
  n5('cuida-suelo', '🟫', '¿Cuida el suelo?', 'canastas', '¿Esto cuida el suelo o lo erosiona?', {
    grupos: {
      '💚 Cuida el suelo':
        '🪜 hacer terrazas en la ladera|🌳 plantar árboles en la ladera|🔄 rotar los cultivos|💩 usar abono natural|🌿 poner barreras de plantas',
      '💔 Lo daña':
        '🔥 quemar el monte|🪓 cortar los árboles de la ladera|🌽 sembrar siempre lo mismo|🐑 dejar que el ganado coma todo el pasto|🛍️ enterrar basura plástica',
    },
  }),
  n5('viaje-gota', '💧', 'El viaje de la gota', 'linea', 'Ordena el ciclo del agua.', {
    lineas: [
      {
        titulo: 'El ciclo del agua',
        pasos:
          'El sol calienta el agua (evaporación)>El vapor sube y se enfría (condensación)>Se forman las nubes>Cae la lluvia (precipitación)>El agua corre por los ríos o se filtra en la tierra>Llega al lago o al mar',
      },
      {
        titulo: 'El agua de mi casa',
        pasos:
          'Se toma el agua del río o la vertiente>Se limpia en la planta potabilizadora>Llega por cañerías a la casa>La usamos>Se va por el alcantarillado>Se trata antes de volver al río',
      },
    ],
  }),
  n5('evacuacion', '🚪', 'La ruta de evacuación', 'linea', 'Ordena el simulacro en la escuela.', {
    lineas: [
      {
        titulo: 'Suena la alarma',
        pasos:
          'Suena la alarma>Dejo todo y no corro>Sigo la ruta señalada por el pasillo>Bajo las gradas por la derecha, sin empujar>Llego al punto de encuentro en el patio>La profe cuenta que estemos todos',
      },
      {
        titulo: 'Plan de emergencia de la familia',
        pasos:
          'Vemos qué peligros hay cerca de la casa>Elegimos la salida y el punto de encuentro>Preparamos la mochila de emergencia>Practicamos juntos el simulacro',
      },
    ],
  }),
  n5(
    'mezcla',
    '🧪',
    '¿Se mezcla o no?',
    'canastas',
    '¿Se ve de un solo color o se ven sus partes?',
    {
      grupos: {
        '🥛 Homogénea (un solo aspecto)':
          '🧂 agua con sal|🍬 agua con azúcar|☕ café con leche|🧃 jugo en polvo con agua',
        '🧩 Heterogénea (se ven sus partes)':
          '🫗 agua con aceite|🪨 arena con piedras|🏖️ agua con arena|🥗 ensalada de frutas',
      },
    },
  ),
  n5('que-energia', '⚡', '¿Qué energía es?', 'canastas', '¿Qué clase de energía usa?', {
    pregunta: '¿Qué energía usa {a}?',
    grupos: {
      '☀️ Radiante (del sol)':
        '🔆 el panel solar|👕 la ropa que se seca al sol|🌱 la planta que crece con luz',
      '🧲 Magnética': '🧲 el imán de la refri|🧭 la brújula',
      '⚙️ Mecánica (movimiento)': '🚲 la bici en movimiento|🛝 el columpio|⚽ la pelota que rueda',
      '💧 Hidráulica (del agua)': '🏞️ la represa|⚙️ el molino de agua',
    },
  }),
  n5('arma-sistema', '🫁', 'Arma el sistema', 'dibujo', 'Pon cada órgano en su lugar.', {
    titulo: 'Respirar, circular y digerir',
    partes:
      '👃 Por aquí entra el aire=nariz|🫁 Aquí el aire deja el oxígeno en la sangre=pulmones|❤️ Bombea la sangre=corazón|🩸 Tubos que llevan la sangre por el cuerpo=venas y arterias|🦷 Aquí empieza la digestión=boca|🍽️ Mezcla la comida con jugos=estómago|🌀 Absorbe los nutrientes=intestino delgado',
  }),
  n5(
    'viaje-bocado',
    '🍽️',
    'El viaje del bocado',
    'linea',
    'Ordena el camino de la comida y del aire.',
    {
      lineas: [
        {
          titulo: 'La digestión',
          pasos:
            'En la boca se mastica>Por el esófago baja el bocado>En el estómago se mezcla con jugos>En el intestino delgado se absorben los nutrientes>En el intestino grueso se absorbe el agua>Se elimina lo que no sirve',
        },
        {
          titulo: 'La respiración',
          pasos:
            'El aire entra por la nariz>Baja por la tráquea>Pasa por los bronquios>Llega a los pulmones>La sangre lleva el oxígeno a todo el cuerpo',
        },
      ],
    },
  ),
  n5('arma-plato', '🍽️', 'Arma el plato', 'canastas', 'Pon cada alimento en su grupo.', {
    grupos: {
      '🌾 Cereales y tubérculos': '🍚 el arroz|🥔 la papa|🍞 el pan|🍠 la yuca',
      '🥕 Verduras': '🥕 la zanahoria|🥬 la lechuga|🥦 el brócoli|🎃 el zapallo',
      '🍊 Frutas': '🍊 la naranja|🍌 el plátano|🍎 la manzana|🍇 la uva',
      '🥩 Carnes, huevo y legumbres': '🥩 la carne de res|🥚 el huevo|🫘 el frejol|🐟 el pescado',
      '🥛 Lácteos': '🥛 la leche|🧀 el queso|🥣 el yogur',
    },
  }),
  n5(
    'natural-conv',
    '🌿',
    '¿Natural o convencional?',
    'canastas',
    '¿Es medicina natural o convencional? (siempre con un adulto)',
    {
      grupos: {
        '🌿 Medicina natural':
          '🌼 el mate de manzanilla|🌿 el mate de muña|🍃 la wira wira para la tos|🌱 el matico',
        '💉 Medicina convencional':
          '💉 la vacuna|🧴 el jarabe que receta el médico|💊 el antibiótico que receta el doctor|🩻 la radiografía',
      },
    },
  ),
  n5('fabrica-hoja', '🍃', 'La fábrica de la hoja', 'dibujo', '¿Qué entra y qué sale de la hoja?', {
    titulo: 'La fotosíntesis',
    partes:
      '☀️ La energía que usa la hoja=luz del sol|💧 Sube desde la raíz=agua|💨 El gas del aire que entra a la hoja=dióxido de carbono|🟢 Lo verde que atrapa la luz=clorofila|🫧 El gas que la hoja suelta y respiramos=oxígeno|🍬 El alimento que fabrica la planta=azúcar',
  }),
  n5(
    'salva-especie',
    '🦜',
    'Salva a la especie',
    'parejas',
    'Une cada animal en peligro con lo que lo cuida.',
    {
      pregunta: '¿Qué cuida a {a}?',
      pares:
        '🦜 la paraba barba azul=no sacar sus pichones para venderlos|🐻 el jucumari=cuidar los bosques de los Yungas|🐬 el bufeo=no ensuciar los ríos con mercurio|🦙 la vicuña=no cazarla: solo se esquila viva|🦅 el cóndor=no envenenar animales muertos|🐸 la rana gigante del Titicaca=no ensuciar el lago',
    },
  ),
  n5('fases-luna', '🌙', 'Las fases de la Luna', 'linea', 'Ordena las fases de la Luna.', {
    lineas: [
      {
        titulo: 'La Luna en un mes',
        pasos:
          'Luna nueva: casi no se ve>Cuarto creciente>Luna llena: se ve redonda>Cuarto menguante',
      },
      {
        titulo: 'El Sol en un día',
        pasos:
          'El sol sale por el este>Al mediodía está muy alto>Por la tarde baja hacia el oeste>Se oculta y es de noche',
      },
    ],
  }),
  n5(
    'agua-planeta',
    '🌊',
    '¿Dulce, salada o helada?',
    'canastas',
    '¿Cómo es el agua de este lugar?',
    {
      pregunta: '¿Cómo es el agua de {a}?',
      grupos: {
        '🌊 Salada': '🌊 el océano Pacífico|🌊 el océano Atlántico|🏝️ el mar|🦩 el lago Poopó',
        '💧 Dulce':
          '🚣 el lago Titicaca|🏞️ el río Mamoré|⛲ una vertiente|🕳️ el agua bajo la tierra',
        '🧊 Helada':
          '🏔️ el nevado Illimani|🏔️ el Huayna Potosí|🧊 los glaciares|🐧 el hielo de los polos',
      },
    },
  ),
]

const s5 = hacer(5, 'cs')

const CS_5 = [
  s5(
    'mapa-cambio',
    '🗺️',
    'El mapa que cambió',
    'mapa',
    '¿A qué país pasó este territorio de Bolivia?',
    MAPA_CAMBIO,
  ),
  s5(
    'historia',
    '📜',
    'La historia en orden',
    'linea',
    'Ordena los hechos, del más antiguo al más reciente.',
    {
      lineas: [
        {
          titulo: 'Las guerras',
          pasos:
            'Guerra del Pacífico (1879)>Guerra Federal (1898-1899)>Guerra del Acre (1899-1903)>Guerra del Chaco (1932-1935)',
        },
        {
          titulo: 'De Tiwanaku a Bolivia',
          pasos:
            'Florece Tiwanaku>Los incas llegan al Kollasuyo>Llegan los españoles>Nace Bolivia (1825)',
        },
      ],
    },
  ),
  s5('quien-fue', '🥁', '¿Quién fue?', 'parejas', 'Héroes de las guerras.', {
    pregunta: '¿Quién fue {a}?',
    pares:
      '🥁 Juancito Pinto=niño tambor en la Guerra del Pacífico|🇧🇴 Genoveva Ríos=niña que escondió la bandera boliviana en Antofagasta|🌉 Eduardo Abaroa=defendió el puente del Topáter en Calama|🛡️ Ladislao Cabrera=organizó la defensa de Calama|🧭 Germán Busch=explorador y héroe de la Guerra del Chaco',
  }),
  s5('dejo', '🗿', '¿Qué nos dejó?', 'parejas', 'Las culturas antes de la colonia.', {
    pregunta: '¿Qué nos dejaron {a}?',
    pares:
      '🗿 los de Tiwanaku=la Puerta del Sol|🌾 los mojos=lomas, canales y camellones en los llanos|🛤️ los incas=caminos de piedra (el Qhapaq Ñan)|🛶 los urus=balsas e islas de totora|🪨 los de Samaipata=una gran roca tallada (el Fuerte)',
  }),
  s5('colonia', '⛪', 'La colonia en orden', 'linea', 'Ordena los hechos de la colonia.', {
    lineas: [
      {
        titulo: 'La colonia',
        pasos:
          'Llegan los españoles al Kollasuyo>Se funda La Plata, hoy Sucre (1538)>Se descubre la plata del Cerro Rico de Potosí (1545)>Se funda La Paz (1548)>Rebelión de Túpac Katari (1781)',
      },
    ],
  }),
  s5(
    'quien-fue-libertad',
    '⚔️',
    '¿Quién fue? La independencia',
    'parejas',
    'Líderes de las rebeliones y la independencia.',
    {
      pregunta: '¿Quién fue {a}?',
      pares:
        '⚔️ Túpac Katari=cercó La Paz en 1781|👩 Bartolina Sisa=lideresa aymara, compañera de Túpac Katari|🗡️ Juana Azurduy=guerrillera de la independencia en Chuquisaca|🔥 Pedro Domingo Murillo=líder del grito libertario de La Paz en 1809|🇻🇪 Simón Bolívar=dio su nombre a Bolivia|🎖️ Antonio José de Sucre=ganó la batalla de Ayacucho',
    },
  ),
  s5(
    'de-1781-a-1825',
    '🗓️',
    'De 1781 a 1825',
    'linea',
    'Del cerco de La Paz a la fundación de Bolivia.',
    {
      lineas: [
        {
          titulo: 'Camino a la independencia',
          pasos:
            'Cerco de La Paz de Túpac Katari (1781)>Grito de Chuquisaca (25 de mayo de 1809)>Grito de La Paz (16 de julio de 1809)>Batalla de Ayacucho (1824)>Fundación de Bolivia (6 de agosto de 1825)',
        },
      ],
    },
  ),
  s5(
    'lideresas',
    '👩',
    '¿Quién fue? Mujeres lideresas',
    'parejas',
    'Mujeres que cambiaron Bolivia.',
    {
      pregunta: '¿Quién fue {a}?',
      pares:
        '👩 Bartolina Sisa=lideresa aymara de la rebelión de 1781|🗡️ Juana Azurduy=guerrillera de la independencia|✒️ Adela Zamudio=escritora y maestra que defendió los derechos de la mujer|⛏️ Domitila Chungara=lideresa minera que luchó por la democracia|🏛️ Lidia Gueiler=primera mujer presidenta de Bolivia',
    },
  ),
  s5(
    'constitucion',
    '📘',
    'Hacia la Constitución',
    'linea',
    'Ordena cómo nació la Constitución de 2009.',
    {
      lineas: [
        {
          titulo: 'La nueva Constitución',
          pasos:
            'Se elige la Asamblea Constituyente (2006)>La Asamblea escribe la nueva Constitución>El pueblo la aprueba en referéndum (enero de 2009)>Se promulga la Constitución (febrero de 2009)>Nace el Estado Plurinacional de Bolivia',
        },
      ],
    },
  ),
  s5(
    'derecho-deber',
    '📘',
    '¿Derecho o deber?',
    'canastas',
    'Según la Constitución, ¿es un derecho o un deber?',
    {
      grupos: {
        '🧒 Derecho':
          '🏫 a la educación|🏥 a la salud|💧 al agua|📛 a la identidad|🗣️ a expresarse libremente|🌳 a un medio ambiente sano',
        '📋 Deber':
          '⚖️ cumplir las leyes|🌎 cuidar el medio ambiente|🤝 respetar los derechos de los demás|🏛️ cuidar los bienes públicos|📚 formarse en la escuela|🗳️ votar al ser mayor de edad',
      },
    },
  ),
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

const m5 = hacer(5, 'mus')

const MUS_5 = [
  m5(
    'melodia-ritmo',
    '🎼',
    '¿Melodía, ritmo o armonía?',
    'canastas',
    'Los elementos de la música.',
    {
      grupos: {
        '🎵 Melodía (notas que suben y bajan)':
          'cantar una canción|tocar la quena|silbar una tonada',
        '🥁 Ritmo (golpes a tiempo)': 'aplaudir al compás|tocar el bombo|zapatear',
        '🎹 Armonía (varias notas a la vez)':
          'rasguear un acorde en el charango|un coro a varias voces|tocar varias teclas del piano juntas',
      },
    },
  ),
  m5(
    'familias',
    '🎻',
    'Viento, cuerda o percusión',
    'canastas',
    '¿A qué familia de instrumentos pertenece?',
    VIENTO_CUERDA_PERCUSION,
  ),
  m5(
    'compas',
    '🔢',
    'Cuenta el compás',
    'ritmo',
    'La palmada fuerte cae en el «uno» de cada compás.',
    {
      patrones: [
        ['Compás de 2: uno-dos', 'x.x.x.x.'],
        ['Compás de 3: uno-dos-tres', 'x..x..x..'],
        ['Compás de 4: uno-dos-tres-cuatro', 'x...x...'],
      ],
    },
  ),
]

const t5 = hacer(5, 'tec')

const TEC_5 = [
  t5(
    'inventos',
    '🧶',
    'Inventos de nuestros pueblos',
    'parejas',
    'Tecnologías propias de las naciones y pueblos.',
    INVENTOS,
  ),
  t5(
    'robot-avanza',
    '🤖',
    'El robot que avanza',
    'camino',
    'El robot sigue tus flechas: llévalo a la meta.',
    {
      mapas: [
        'K....|####.|.....|.####|....M',
        'K.#..|..#.#|#....|..#.#|M.#..',
        '.....|.###.|.#M#.|.#.#.|K#...',
      ],
    },
  ),
  t5(
    'bloques',
    '🧩',
    'Bloques para Kusi',
    'camino',
    'Como en la programación por bloques: llega con pocas flechas.',
    {
      max: 8,
      mapas: ['K...|.##.|...M', 'K#..|....|.#.M', '...M|.##.|K...'],
    },
  ),
]

const a5 = hacer(5, 'art')

const ART_5 = [
  a5(
    'claro-oscuro',
    '🌗',
    'Del claro al oscuro',
    'linea',
    'La escala de valores: ordena del más claro al más oscuro.',
    {
      lineas: [
        { titulo: 'Escala de grises', pasos: 'Blanco>Gris claro>Gris>Gris oscuro>Negro' },
        {
          titulo: 'Escala de azules',
          pasos: 'Celeste muy claro>Celeste>Azul>Azul marino>Azul casi negro',
        },
        { titulo: 'Escala de cafés', pasos: 'Beige>Ocre>Café claro>Café>Café oscuro' },
      ],
    },
  ),
  a5(
    'petroglifo',
    '🪨',
    'Copia el petroglifo',
    'pinta',
    'Diseños ancestrales: copia las figuras grabadas en piedra.',
    {
      lienzos: [
        ['La espiral del tiempo', 'espiral'],
        ['El zigzag del agua', 'zigzag'],
        ['La serpiente', 'onda'],
      ],
    },
  ),
  a5(
    'circulo',
    '🎨',
    'Arma el círculo cromático',
    'dibujo',
    'Primarios y secundarios en su lugar.',
    {
      titulo: 'El círculo cromático',
      pregunta: '¿Qué color es?',
      partes:
        '🔴 Primario; con el amarillo da naranja=rojo|🟡 Primario; con el azul da verde=amarillo|🔵 Primario; con el rojo da morado=azul|🟠 Secundario: rojo + amarillo=naranja|🟢 Secundario: amarillo + azul=verde|🟣 Secundario: azul + rojo=morado',
    },
  ),
]

const e5 = hacer(5, 'ef')

const EF_5 = [
  e5('formaciones', '🧍', 'Reto de la fila y la columna', 'reto', 'Las formaciones, en familia.', {
    pasos:
      '«¡En fila!»: uno detrás de otro, mirando la nuca del de adelante.|«¡En hilera!»: uno al lado del otro, hombro con hombro.|«¡En columna de dos!»: dos filas, una al lado de la otra.|«¡En círculo!»: tomados de la mano, todos mirando al centro.|Cambien de formación cada vez más rápido.',
    papa: 'Necesitan al menos tres personas: inviten a hermanos o primos.',
  }),
  e5(
    'falta',
    '🏀',
    '¿Falta o no? Básquet',
    'canastas',
    'Básquet: ¿es falta (o violación) o se puede?',
    {
      grupos: {
        '🟨 No se puede':
          'caminar con la pelota sin botarla|botar con las dos manos a la vez|empujar al que lanza|agarrar el brazo del rival',
        '✅ Se puede':
          'botar con una mano mientras avanzas|pasar la pelota a un compañero|saltar a bloquear sin tocar el brazo|pivotear con un pie fijo',
      },
    },
  ),
  e5('jaque-mate', '♚', 'Da jaque mate', 'quehacer', 'El ajedrez de Kusi: jaque y mate.', {
    pregunta: '¿Qué haces?',
    casos: [
      [
        'Tu rey está en jaque.',
        'Lo muevo, tapo el ataque o como la pieza que ataca',
        'Sigo jugando como si nada',
        'Muevo otra pieza cualquiera',
      ],
      [
        'El rey rival está en jaque y no tiene ninguna salida.',
        '¡Es jaque mate: gané!',
        'Es empate',
        'Hay que seguir',
      ],
      [
        'El rival no está en jaque pero no puede mover ninguna pieza.',
        'Es rey ahogado: empate',
        'Gané por jaque mate',
        'Pierde su turno y sigo yo',
      ],
      [
        'Ataco a la vez al rey y a la dama con mi caballo.',
        'Es una horquilla: el rival salva al rey y yo como la dama',
        'No sirve de nada',
        'Es empate',
      ],
      [
        'Solo me quedan el rey y la dama contra el rey rival.',
        'Acorralo al rey contra el borde para darle mate',
        'Ofrezco empate de una vez',
        'Muevo solo mi rey',
      ],
      [
        'El rival me ofrece tablas.',
        'Puedo aceptar (empate) o seguir jugando',
        'Tengo que aceptar',
        'Pierdo la partida',
      ],
    ],
  }),
]

export const JUEGOS = ampliar(
  [...CN_5, ...CS_5, ...ING_5, ...VAL_5, ...MUS_5, ...TEC_5, ...ART_5, ...EF_5],
  MAS_5,
)
