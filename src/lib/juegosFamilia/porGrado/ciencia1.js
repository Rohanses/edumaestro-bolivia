/**
 * Los juegos de Ciencias, Inglés, Valores, Música, Técnica, Artes y Educación
 * Física de 1.° de Primaria. Se bajan sólo para un niño de 1.° (porGrado.js).
 * Moldes: ver ../ciencias.js. Lo que se repite entre grados: bancosCiencia.js.
 */
import {
  ANTES_AHORA,
  AYUDA_CASA,
  AYUDA_MUTUA,
  DONDE_VIVE_1,
  QUIERE_DECIR,
  TRANSPORTE,
  efBasico,
  escucha,
  hacer,
} from './bancosCiencia.js'
import { ampliar } from '../ampliar.js'
import { MAS_1 } from './mas1.js'

// ═════════════════════════ CIENCIAS NATURALES ═══════════════════════════════
const n1 = hacer(1, 'cn')

const CN_1 = [
  n1('arma-cuerpo', '🧍', 'Arma el cuerpo', 'dibujo', 'Pon cada nombre en su lugar del cuerpo.', {
    titulo: 'Mi cuerpo',
    partes:
      '🙂 Está arriba de todo y con ella piensas (en quechua: uma)=cabeza|👀 Con ellos miras (en quechua: ñawi)=ojos|👂 Con ellas escuchas (en quechua: rinri)=orejas|💪 Con ellos abrazas=brazos|✋ Al final del brazo, con cinco dedos (en quechua: maki)=manos|🦵 Con ellas caminas y corres=piernas|🦶 Al final de la pierna, para pararte (en quechua: chaki)=pies|👃 Con ella hueles (en quechua: sinqa)=nariz',
  }),
  n1(
    'antes-ahora',
    '👶',
    'Antes y ahora',
    'linea',
    'Ordena cómo crecemos, de lo primero a lo último.',
    {
      lineas: [
        {
          titulo: 'Así crecí',
          pasos:
            'Soy bebé: tomo leche y no tengo dientes>Gateo y me salen los primeros dientes>Camino y digo mis primeras palabras>Voy al kínder y corro>Voy a la escuela y se me caen los dientes de leche',
        },
        { titulo: 'Toda la vida', pasos: 'Bebé>Niña o niño>Joven>Persona adulta>Abuela o abuelo' },
      ],
    },
  ),
  n1('sano', '🧼', '¿Sano o no?', 'canastas', '¿Esto te ayuda a estar sano?', {
    grupos: {
      '💚 Me hace bien':
        '🧼 lavarme las manos antes de comer|😴 dormir temprano|🍎 comer fruta|💧 tomar agua|🪥 cepillarme los dientes|⚽ jugar al aire libre|🛁 bañarme',
      '💔 No me hace bien':
        '🍬 comer solo dulces|🤚 comer sin lavarme las manos|📺 ver tele hasta muy tarde|🥤 tomar mucha gaseosa|😬 no cepillarme los dientes',
    },
  }),
  n1('dia-noche', '🌗', '¿De día o de noche?', 'canastas', '¿Esto pasa de día o de noche?', {
    grupos: {
      '☀️ De día':
        '☀️ brilla el sol|🎒 vamos a la escuela|🍲 almorzamos|🐓 el gallo canta al amanecer|🌻 el girasol mira al sol',
      '🌙 De noche':
        '🌙 sale la luna|⭐ vemos las estrellas|😴 dormimos|🦉 el búho sale a cazar|🏮 se encienden los faroles de la calle',
    },
  }),
  n1('arma-planta', '🌱', 'Arma la planta', 'dibujo', 'Pon cada nombre en su lugar de la planta.', {
    titulo: 'Mi planta',
    partes:
      '🟫 Está bajo la tierra y toma el agua=raíz|🌿 Sostiene la planta y lleva el agua=tallo|🍃 Es verde y toma la luz del sol=hoja|🌸 Es de colores y atrae a las abejas=flor|🍎 Guarda las semillas y muchos se comen=fruto|🌰 De ella nace una planta nueva=semilla',
  }),
  n1(
    'para-que-planta',
    '🌿',
    '¿Para qué sirve la planta?',
    'canastas',
    '¿Para qué sirve esta planta?',
    {
      grupos: {
        '🍽️ Se come': '🥔 la papa|🌽 el maíz|🌾 la quinua|🥕 la zanahoria|🫛 el haba',
        '🌼 Cura (mate o remedio casero)':
          '🌼 la manzanilla|🌿 la muña|🍃 la wira wira|🌱 el matico',
        '🌳 Da sombra': '🌳 el molle|🌲 el pino|🌳 el sauce|🌳 el toborochi',
      },
    },
  ),
  n1(
    'casa-monte',
    '🦙',
    '¿De casa o del monte?',
    'canastas',
    '¿Este animal vive con la familia o en el monte?',
    {
      grupos: {
        '🏠 Animal de casa':
          '🐕 el perro|🐈 el gato|🐔 la gallina|🐄 la vaca|🐹 el cuy|🐑 la oveja|🦙 la llama',
        '🌳 Animal silvestre':
          '🐻 el jucumari|🦜 la paraba|🦌 la vicuña|🦅 el cóndor|🐆 el jaguar|🐢 el tatú',
      },
    },
  ),
  n1('hecho-de', '🏺', '¿De qué está hecho?', 'parejas', '¿De qué material está hecho?', {
    pregunta: '¿De qué está hecho {a}?',
    pares:
      '🏺 el cántaro=de barro|🪑 la silla del aula=de madera|🍾 la botella=de vidrio|🧶 la chompa=de lana|🥄 la cuchara=de metal|🪣 el balde=de plástico|📓 el cuaderno=de papel',
  }),
  n1('donde-vive', '🏞️', '¿Dónde vive?', 'parejas', 'Cada animal tiene su casa.', DONDE_VIVE_1),
  n1(
    'agua-cuidamos',
    '🚰',
    'El agua que cuidamos',
    'quehacer',
    '¿Qué harías para cuidar el agua?',
    {
      casos: [
        [
          'El grifo quedó abierto y nadie lo usa.',
          'Lo cierro bien.',
          'Lo dejo correr.',
          'Juego con el chorro.',
        ],
        [
          'Veo basura junto al río.',
          'Aviso a un adulto y no tiro más basura.',
          'Tiro mi basura también.',
          'Empujo la basura al agua.',
        ],
        [
          'Me cepillo los dientes.',
          'Uso un vaso con agua.',
          'Dejo el grifo abierto todo el rato.',
          'Lleno el lavamanos hasta arriba.',
        ],
        [
          'Hay una gotera en el baño.',
          'Le aviso a mamá o papá.',
          'No digo nada.',
          'Abro más el grifo.',
        ],
        [
          'Sobró agua limpia en la jarra.',
          'Riego las plantas con ella.',
          'La boto al piso.',
          'La echo a la basura.',
        ],
        [
          'Vamos a lavar la bici.',
          'Usamos un balde de agua.',
          'Dejamos la manguera abierta toda la tarde.',
          'Mejor la lavamos en el río con jabón.',
        ],
      ],
    },
  ),
  n1(
    'que-hacemos',
    '⛈️',
    '¿Qué hacemos si…?',
    'quehacer',
    'El tiempo cambia. ¿Qué haces para cuidarte?',
    {
      pregunta: '¿Qué haces?',
      casos: [
        [
          'Empieza a llover muy fuerte.',
          'Me quedo bajo techo con un adulto.',
          'Salgo a jugar en los charcos grandes.',
          'Me voy solo al río a mirar.',
        ],
        [
          'Cae granizo.',
          'Entro a la casa y me alejo de las ventanas.',
          'Me quedo afuera recogiendo granizo.',
          'Me subo al techo.',
        ],
        [
          'Hay helada en la mañana.',
          'Me abrigo con chompa, gorro y guantes.',
          'Salgo en polera.',
          'Me mojo el pelo y salgo.',
        ],
        [
          'Hay rayos y truenos.',
          'Me quedo en un lugar cerrado, lejos de los árboles.',
          'Me paro debajo de un árbol solo.',
          'Subo al cerro a verlos.',
        ],
        [
          'Sopla un viento fuerte con polvo.',
          'Me tapo la nariz y la boca y entro.',
          'Miro el viento con los ojos abiertos.',
          'Corro contra el viento.',
        ],
        [
          'El sol quema mucho al mediodía.',
          'Me pongo gorra, tomo agua y busco sombra.',
          'Juego horas al sol sin gorra.',
          'No tomo agua en todo el día.',
        ],
      ],
    },
  ),
]

const s1 = hacer(1, 'cs')

const CS_1 = [
  s1(
    'ayuda-casa',
    '🏠',
    '¿Quién ayuda en casa?',
    'canastas',
    'En casa todos ayudamos. ¿Quién lo hace?',
    AYUDA_CASA,
  ),
  s1('mi-familia', '👨‍👩‍👧', 'Mi familia', 'dibujo', 'Arma el árbol de la familia.', {
    titulo: 'El árbol de mi familia',
    pregunta: '¿Quién es?',
    partes:
      '👵 La mamá de tu mamá=abuela|👴 El papá de tu papá=abuelo|👩 La hermana de tu mamá=tía|👨 El hermano de tu papá=tío|👦 El hijo de tu tía=primo|👧 La hija de tus papás=hermana',
  }),
  s1(
    'antes-hoy',
    '🕯️',
    'Antes y ahora',
    'parejas',
    '¿Cómo era antes y cómo es ahora?',
    ANTES_AHORA,
  ),
  s1('servicio', '🚰', '¿Qué servicio es?', 'parejas', 'Los servicios básicos de mi comunidad.', {
    pregunta: '¿Qué servicio nos da {a}?',
    pares:
      '🚰 el grifo=agua potable|💡 el foco=luz eléctrica|🚛 el carro basurero=recojo de basura|🚽 el baño con desagüe=alcantarillado|📞 el teléfono=comunicación|🏥 la posta=salud',
  }),
  s1('fiestas', '🎉', 'Fiestas de mi tierra', 'parejas', 'Une cada fiesta con lo que tiene.', {
    pregunta: '¿Qué hay en {a}?',
    pares:
      "🏺 la Alasita=miniaturas y el Ekeko|🎭 el Carnaval=agua, serpentina y comparsas|🕯️ Todos Santos=t'antawawas y la mesa para las almas|⭐ la Navidad=el pesebre y los buñuelos|💃 el Gran Poder=la morenada por las calles de La Paz|⛪ la fiesta de Urkupiña=la peregrinación a Quillacollo",
  }),
  s1('que-harias', '🧭', '¿Qué harías?', 'quehacer', 'Para estar seguro, ¿qué harías?', {
    casos: [
      [
        'Me pierdo en la feria.',
        'Me quedo quieto y pido ayuda a una vendedora o a un policía.',
        'Me voy solo a buscar la casa.',
        'Me voy con el primero que me llama.',
      ],
      [
        'Un desconocido me llama para que vaya con él.',
        'No voy y busco a mi familia.',
        'Voy a ver qué quiere.',
        'Le digo dónde vivo.',
      ],
      [
        'Estoy solo y alguien que no conozco toca la puerta.',
        'No abro y llamo a mi familia.',
        'Abro la puerta.',
        'Le digo que estoy solo.',
      ],
      [
        'Quiero cruzar la calle.',
        'Cruzo de la mano de un adulto por el paso de cebra.',
        'Cruzo corriendo solo.',
        'Cruzo por detrás del micro.',
      ],
      [
        'Un desconocido me pide mi dirección por el celular.',
        'No se la doy y le cuento a mi familia.',
        'Se la doy.',
        'Le mando una foto de mi casa.',
      ],
      [
        'Veo un perro bravo en la calle.',
        'Me alejo despacio, sin correr.',
        'Le tiro piedras.',
        'Me acerco a tocarlo.',
      ],
    ],
  }),
  s1('derecho-deber', '📋', '¿Derecho o deber?', 'canastas', '¿Es un derecho o un deber?', {
    grupos: {
      '🧒 Es mi derecho':
        '🏫 ir a la escuela|📛 tener un nombre|⚽ jugar|🤗 que me cuiden y protejan|🏥 que me atiendan si me enfermo|🏠 vivir en familia',
      '📋 Es mi deber':
        '📚 hacer mis tareas|🤝 respetar a los demás|🎒 cuidar mis cosas|🧹 ayudar en casa|🌳 cuidar la naturaleza|🗣️ decir la verdad',
    },
  }),
  s1('transporte', '🚌', '¿Por tierra, aire o agua?', 'canastas', '¿Por dónde viaja?', TRANSPORTE),
  s1('trabajo', '🧑‍🌾', '¿Qué usa para trabajar?', 'parejas', 'Cada trabajo usa sus herramientas.', {
    pregunta: '¿Qué usa {a} para trabajar?',
    pares:
      '🧑‍🌾 la agricultora=el azadón|🧑‍🍳 el panadero=el horno|🚌 el chofer=el volante|🩺 la doctora=el estetoscopio|🪚 el carpintero=el serrucho|🧵 la costurera=la máquina de coser|🧱 el albañil=los ladrillos',
  }),
  s1(
    'aguayo',
    '🧶',
    'Pinta el aguayo',
    'quehacer',
    'Los tejidos repiten sus figuras. ¿Qué sigue en el diseño?',
    {
      pregunta: '¿Qué sigue en el aguayo?',
      casos: [
        ['🟥 🟨 🟥 🟨 🟥 …', '🟨', '🟥', '🟩'],
        ['🟩 🟩 🟦 🟩 🟩 🟦 🟩 🟩 …', '🟦', '🟩', '🟨'],
        ['🔶 🔷 🔶 🔷 🔶 …', '🔷', '🔶', '🟥'],
        ['🟥 🟧 🟨 🟥 🟧 🟨 🟥 🟧 …', '🟨', '🟥', '🟧'],
        ['⬛ 🟪 🟪 ⬛ 🟪 🟪 ⬛ …', '🟪', '⬛', '🟩'],
        ['🔺 🔻 🔺 🔻 🔺 …', '🔻', '🔺', '🔶'],
      ],
    },
  ),
]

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

// ═══════════════════════════════ MÚSICA ═════════════════════════════════════
const m1 = hacer(1, 'mus')

const MUS_1 = [
  m1('que-suena', '🐓', '¿Qué suena?', 'escucha', 'Escucha el sonido y toca quién lo hace.', {
    lang: 'es-ES',
    pregunta: '¿Quién hace ese sonido?',
    pares:
      '🐓=kikirikí|🐄=muuu|🐕=guau guau|🐱=miau|🐸=croac croac|🐑=beee|🌧️=plic, plic, plic|🔔=din, don',
  }),
  m1('himno', '🇧🇴', 'Canta el himno', 'reto', 'Para cantar en familia, con respeto.', {
    pasos:
      'Párate derecho, con las manos a los costados.|Respira por la nariz antes de empezar.|Canta la primera estrofa: «Bolivianos, el hado propicio…».|Canta con voz clara, sin gritar.',
    papa: 'Canten juntos. Fíjese si respira entre frases y canta sin gritar.',
  }),
  m1(
    'repite',
    '👏',
    'Repite el ritmo',
    'ritmo',
    'Mira el ritmo, escúchalo y repítelo con palmadas.',
    {
      patrones: [
        ['Como la lluvia', 'xx.x'],
        ['El tambor de Kusi', 'x.x.'],
        ['Las palmas', 'xxx.'],
      ],
    },
  ),
  m1('maraca', '🪇', 'Tu maraca de botella', 'reto', 'Un instrumento con material reciclado.', {
    pasos:
      'Busca una botella de plástico vacía, con tapa.|Pon adentro un puñado de arroz, maíz o piedritas.|Tápala bien y decórala con cinta o papel de colores.|Toca tu maraca siguiendo una canción de la radio.',
    papa: 'Ayude a tapar bien la botella. Que la toque fuerte y suave.',
  }),
  m1('orquesta', '🥁', 'La orquesta de Kusi', 'ritmo', 'La orquesta toca. ¡Repite su ritmo!', {
    patrones: [
      ['La orquesta', 'xx.xx.'],
      ['El bombo y la caja', 'x.xx.x'],
      ['La banda del desfile', 'xxx.x.'],
    ],
  }),
]

const t1 = hacer(1, 'tec')

const TEC_1 = [
  t1(
    'segura',
    '✂️',
    '¿Segura o peligrosa?',
    'canastas',
    'Las herramientas y su cuidado: ¿puedes usarla solo?',
    {
      grupos: {
        '✅ La puedo usar':
          '✂️ la tijera de punta redonda|📏 la regla|🧴 el pegamento en barra|✏️ el lápiz|🖍️ los crayones',
        '⚠️ Solo con un adulto':
          '🔪 el cuchillo|🔨 el martillo|🪚 el serrucho|♨️ la plancha caliente|📌 las tachuelas',
      },
    },
  ),
  t1(
    'herramientas',
    '🛠️',
    'La herramienta y su trabajo',
    'parejas',
    'Herramientas de la chacra y de la cocina.',
    {
      pregunta: '¿Para qué sirve {a}?',
      pares:
        'la pala=cavar la tierra|la olla=cocinar|el arado=abrir surcos para sembrar|la escoba=barrer|el martillo=clavar|la aguja=coser|el rastrillo=juntar las hojas',
    },
  ),
  t1('arma-compu', '🖥️', 'Arma la compu', 'dibujo', 'Las partes de la computadora.', {
    titulo: 'La computadora',
    partes:
      '🖥️ Donde ves las imágenes=monitor|⌨️ Con él escribes letras=teclado|🖱️ Lo mueves para señalar=mouse|🔊 Por ellos sale el sonido=parlantes|🖨️ Saca en papel lo que hiciste=impresora|📦 La caja con el cerebro de la compu=CPU',
  }),
  t1(
    'lleva-kusi',
    '🦙',
    'Lleva a Kusi a casa',
    'camino',
    'Programa el camino: usa flechas para llevar a Kusi a su casa.',
    {
      mapas: ['K..|...|..M', 'K..|##.|M..', '..K|.#.|M..'],
    },
  ),
]

// ═══════════════════════════════ ARTES ══════════════════════════════════════
const a1 = hacer(1, 'art')

const ART_1 = [
  a1(
    'sigue-linea',
    '✏️',
    'Sigue la línea',
    'pinta',
    'Repasa la línea punteada con el dedo, sin salirte.',
    {
      lienzos: [
        ['La línea recta', 'linea'],
        ['El zigzag de la montaña', 'zigzag'],
        ['La ola del lago', 'onda'],
        ['El caracol', 'espiral'],
      ],
    },
  ),
  a1('pinta-dedo', '🖐️', 'Pinta al dedo', 'pinta', 'Pinta el dibujo con tus colores favoritos.', {
    lienzos: [
      ['La flor', '🌸'],
      ['Kusi, la llama', '🦙'],
      ['El sol', '☀️'],
    ],
  }),
  a1('espejo', '🦋', 'Completa el espejo', 'pinta', 'La simetría: pinta igual los dos lados.', {
    lienzos: [
      ['La mariposa', '🦋'],
      ['La hoja', '🍃'],
      ['El corazón', '❤️'],
    ],
  }),
  a1('plastilina', '🦙', 'Tu llama de plastilina', 'reto', 'A modelar con las manos.', {
    pasos:
      'Haz una bola grande para el cuerpo.|Haz un cilindro largo para el cuello y pégalo al cuerpo.|Haz cuatro patitas y pégalas abajo.|Haz la cabeza con dos orejas puntiagudas.|Ponle una borla de color en las orejas, como las llamas de fiesta.',
    papa: 'Si no hay plastilina, sirve masa de harina con sal. Pregúntele cómo se llama su llama.',
  }),
]

export const JUEGOS = ampliar(
  [...CN_1, ...CS_1, ...ING_1, ...VAL_1, ...MUS_1, ...TEC_1, ...ART_1, ...efBasico(1)],
  MAS_1,
)
