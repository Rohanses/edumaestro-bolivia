/**
 * Las tarjetas de los juegos de Ciencias Naturales (cn) y Ciencias Sociales (cs)
 * de 1.° a 6.° de Primaria. Formato de cada molde: ver ciencias.js.
 *
 * Reglas del plan (WXXCqt92wKfYekHQ3QraXr): los sistemas reproductores (5.°) y
 * la pubertad (6.°) NO llevan juego, van como lectura en familia (cartilla).
 * Violencia y drogas: sólo juegos de pedir ayuda y decir que no, nunca detalles.
 *
 * Los juegos «el de 2.°» del plan se repiten con su propio id por grado: la
 * cartilla sólo pone juegos del mismo grado.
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

// ── bancos que se repiten de un grado a otro ─────────────────────────────────
const DONDE_VIVE_1 = {
  pregunta: '¿Dónde vive {a}?',
  pares:
    '🦙 la llama=en el altiplano|🐬 el bufeo=en el río|🐒 el mono=en la selva|🪱 la lombriz=bajo la tierra|🐝 la abeja=en la colmena|🐦 el pajarito=en su nido|🐇 el conejo=en su madriguera',
}
const DONDE_VIVE_3 = {
  pregunta: '¿Dónde vive {a}?',
  pares:
    '🦙 la vicuña=en el altiplano frío|🦜 la paraba=en la selva|🐬 el bufeo=en los ríos de los llanos|🦅 el cóndor=en las montañas más altas|🐟 la trucha=en el lago Titicaca|🐻 el jucumari=en los bosques de los Yungas|🪱 la lombriz=bajo la tierra|🐢 el tatú=en el monte seco del Chaco',
}
const ARMA_PLATO = {
  pregunta: '¿Qué hace por ti {a}?',
  grupos: {
    '⚡ Da energía': '🍚 el arroz|🥔 la papa|🍞 el pan|🍝 el fideo|🌽 el maíz|🍠 la yuca',
    '💪 Ayuda a crecer':
      '🥚 el huevo|🥛 la leche|🍗 el pollo|🧀 el queso|🐟 el pescado|🫘 el frejol',
    '🛡️ Te protege':
      '🍊 la naranja|🥕 la zanahoria|🥬 la lechuga|🍅 el tomate|🍌 el plátano|🥭 la papaya',
  },
}
const ANTES_AHORA = {
  pregunta: '¿Qué usamos hoy en lugar de {a}?',
  pares:
    '🏺 el cántaro para traer agua=el grifo|🕯️ la vela=el foco|✉️ la carta=el celular|🔥 el fogón de leña=la cocina a gas|🧺 lavar a mano en el río=la lavadora|🐴 el caballo para viajar=el micro',
}
const TRANSPORTE = {
  pregunta: '¿Por dónde va {a}?',
  grupos: {
    '🛣️ Por tierra':
      '🚌 el micro|🚆 el tren|🚲 la bicicleta|🚐 el trufi|🛺 el mototaxi|🚚 el camión',
    '✈️ Por aire': '✈️ el avión|🚁 el helicóptero|🚡 el teleférico|🎈 el globo aerostático',
    '🚤 Por agua': '🚤 la lancha|🛶 la balsa de totora|⛴️ el barco|🚣 el bote',
  },
}
const CRUZA_SEGURO = [
  [
    'Quiero cruzar la calle.',
    'Miro a los dos lados y cruzo por el paso de cebra.',
    'Cruzo corriendo por donde sea.',
    'Cruzo mirando el celular.',
  ],
  [
    'El semáforo para peatones está en rojo.',
    'Espero a que se ponga en verde.',
    'Cruzo rápido igual.',
    'Me paro en medio de la calle.',
  ],
  [
    'Me bajo del micro.',
    'Bajo cuando ya paró, por el lado de la acera.',
    'Salto cuando todavía avanza.',
    'Bajo por el lado de los autos.',
  ],
  [
    'Mi pelota se fue a la calle.',
    'Pido a un adulto que la traiga.',
    'Corro detrás de ella sin mirar.',
    'Me tiro a la calle a buscarla.',
  ],
  [
    'Voy en el auto de mi familia.',
    'Me pongo el cinturón y voy en el asiento de atrás.',
    'Voy parado.',
    'Saco la cabeza por la ventana.',
  ],
  [
    'Salgo a pasear en bici.',
    'Me pongo el casco.',
    'Voy por el medio de la avenida.',
    'Llevo a un amigo parado en la bici.',
  ],
]
const MAPA_CAMBIO = {
  pregunta: '¿A qué país pasó {a}?',
  grupos: {
    '🇨🇱 Chile': '🌊 el Litoral, con Antofagasta y nuestro mar (Guerra del Pacífico)',
    '🇧🇷 Brasil': '🌳 el Acre (Guerra del Acre)|🗺️ tierras del Mato Grosso (tratado de 1867)',
    '🇵🇾 Paraguay': '🌵 el Chaco Boreal (Guerra del Chaco)',
    '🇦🇷 Argentina': '🏜️ la Puna de Atacama (tratado de 1898)',
    '🇵🇪 Perú': '🌲 tierras del noroeste (tratado de 1909)',
  },
}
const QUE_ENERGIA_4 = {
  pregunta: '¿Qué energía usa {a}?',
  grupos: {
    '💧 Del agua (hidráulica)': '🏞️ la represa|⚙️ el molino de agua|🌀 la turbina del río',
    '🔊 Del sonido (sonora)': '🎶 la zampoña|🥁 el tambor|📯 la bocina del micro',
    '💡 De la luz (lumínica)': '💡 el foco|🔦 la linterna|🚦 el semáforo',
  },
}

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

// ═════════════════════════ CIENCIAS SOCIALES ════════════════════════════════
const AYUDA_CASA = {
  pregunta: '¿Quién hace {a}?',
  grupos: {
    '🧒 Lo puedo hacer yo':
      '🧸 ordenar mis juguetes|🛏️ tender mi cama|🍽️ llevar mi plato a la cocina|🪴 regar las plantas',
    '👨‍👩‍👧 Lo hacemos entre todos':
      '🍲 cocinar|🧹 limpiar la casa|👕 lavar la ropa|👶 cuidar al hermanito',
    '🧑 Lo hace una persona adulta':
      '🔥 prender la cocina a gas|🚗 manejar el auto|💵 pagar la luz y el agua|🔪 usar el cuchillo grande',
  },
}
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

export const JUEGOS_CIENCIA = [
  ...CN_1,
  ...CN_2,
  ...CN_3,
  ...CN_4,
  ...CN_5,
  ...CN_6,
  ...CS_1,
  ...CS_2,
  ...CS_3,
  ...CS_4,
  ...CS_5,
  ...CS_6,
]
