/**
 * Educación Musical (mus) y Técnica Tecnológica (tec), 1.° a 6.° de Primaria
 * (plan SZrj9jA92GR7nicALkkXLL). Moldes: ver ciencias.js. Lo que se canta, se
 * toca o se baila va como «Reto en casa»: la familia marca que lo hicieron.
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

const VIENTO_CUERDA_PERCUSION = {
  grupos: {
    '🌬️ Viento (se sopla)': 'la zampoña|la quena|la tarka|el pinkillo|la trompeta',
    '🎸 Cuerda (se rasguea o frota)': 'el charango|la guitarra|el violín|el arpa|la bandola',
    '🥁 Percusión (se golpea)': 'el bombo|la caja|la wankara|las matracas|el tambor',
  },
}
const DANZAS = {
  pregunta: '¿De dónde es {a}?',
  grupos: {
    '🏔️ Altiplano y Andes': '👹 la diablada|🦙 la llamerada|✊ el tinku',
    '⛰️ Valles': '🧣 la cueca chapaca|💃 el bailecito',
    '🌴 Oriente': '🌴 el taquirari|🪶 los macheteros|🥁 la chovena',
    '🌿 Yungas': '🥁 la saya afroboliviana',
  },
}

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

// ═══════════════════════════════ TÉCNICA ════════════════════════════════════
const INVENTOS = {
  pregunta: '¿Para qué sirve {a}?',
  pares:
    'el telar=tejer aguayos y ponchos|las terrazas de cultivo=sembrar en las laderas sin que se lave la tierra|el chuño=guardar la papa por años|los camellones (suka kollus)=cultivar donde la tierra se inunda o hiela|la balsa de totora=navegar en el lago|la honda (q’urawa)=cuidar el ganado',
}
const INTERNET = [
  [
    'Un desconocido me pide fotos por el chat.',
    'No respondo, lo bloqueo y aviso a un adulto.',
    'Le mando las fotos.',
    'Sigo hablando en secreto.',
  ],
  [
    'En una videollamada de clase, alguien comparte algo feo.',
    'Salgo y le aviso a la profe.',
    'Lo grabo y lo comparto.',
    'Me río y sigo mirando.',
  ],
  [
    'Una página me pide mi contraseña para darme un premio.',
    'No la doy: es un engaño.',
    'La escribo para ganar.',
    'Doy la de mi mamá.',
  ],
  [
    'Quiero buscar información para la tarea.',
    'Uso páginas confiables y anoto de dónde la saqué.',
    'Copio lo primero que sale sin leer.',
    'Copio la tarea de otro.',
  ],
  [
    'Me llega un correo de alguien que no conozco con un archivo.',
    'No lo abro y le pregunto a un adulto.',
    'Lo abro de una vez.',
    'Lo reenvío a todos.',
  ],
  [
    'Un compañero publica una foto mía sin permiso.',
    'Le pido que la borre y aviso si no lo hace.',
    'Publico una foto fea de él.',
    'Lo insulto en los comentarios.',
  ],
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

export const JUEGOS_MUS_TEC = [
  ...MUS_1,
  ...MUS_2,
  ...MUS_3,
  ...MUS_4,
  ...MUS_5,
  ...MUS_6,
  ...TEC_1,
  ...TEC_2,
  ...TEC_3,
  ...TEC_4,
  ...TEC_5,
  ...TEC_6,
]
