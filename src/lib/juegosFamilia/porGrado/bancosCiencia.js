/**
 * Lo que comparten los juegos de Ciencias Naturales, Ciencias Sociales,
 * Inglés, Valores, Música, Técnica, Artes y Educación Física de Primaria:
 * el molde de cada juego (`hacer`) y los bancos que se repiten de un grado a
 * otro. Los juegos de cada grado están en cienciaN.js y se bajan sólo cuando
 * entra un niño de ese grado (porGrado.js): antes el celular bajaba los seis.
 *
 * Reglas de los planes (WXXCqt92wKfYekHQ3QraXr, SZrj9jA92GR7nicALkkXLL): los
 * sistemas reproductores (5.°) y la pubertad (6.°) NO llevan juego, van como
 * lectura en familia. Violencia y drogas: sólo pedir ayuda y decir que no.
 * Inglés se oye con la voz del celular en inglés. Valores describe y compara
 * ritos y creencias, nunca dice cuál es mejor.
 */

export const hacer = (grado, area) => (id, emoji, nombre, molde, consigna, data) => ({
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
export const DONDE_VIVE_1 = {
  pregunta: '¿Dónde vive {a}?',
  pares:
    '🦙 la llama=en el altiplano|🐬 el bufeo=en el río|🐒 el mono=en la selva|🪱 la lombriz=bajo la tierra|🐝 la abeja=en la colmena|🐦 el pajarito=en su nido|🐇 el conejo=en su madriguera',
}

export const DONDE_VIVE_3 = {
  pregunta: '¿Dónde vive {a}?',
  pares:
    '🦙 la vicuña=en el altiplano frío|🦜 la paraba=en la selva|🐬 el bufeo=en los ríos de los llanos|🦅 el cóndor=en las montañas más altas|🐟 la trucha=en el lago Titicaca|🐻 el jucumari=en los bosques de los Yungas|🪱 la lombriz=bajo la tierra|🐢 el tatú=en el monte seco del Chaco',
}

export const ARMA_PLATO = {
  pregunta: '¿Qué hace por ti {a}?',
  grupos: {
    '⚡ Da energía': '🍚 el arroz|🥔 la papa|🍞 el pan|🍝 el fideo|🌽 el maíz|🍠 la yuca',
    '💪 Ayuda a crecer':
      '🥚 el huevo|🥛 la leche|🍗 el pollo|🧀 el queso|🐟 el pescado|🫘 el frejol',
    '🛡️ Te protege':
      '🍊 la naranja|🥕 la zanahoria|🥬 la lechuga|🍅 el tomate|🍌 el plátano|🥭 la papaya',
  },
}

export const ANTES_AHORA = {
  pregunta: '¿Qué usamos hoy en lugar de {a}?',
  pares:
    '🏺 el cántaro para traer agua=el grifo|🕯️ la vela=el foco|✉️ la carta=el celular|🔥 el fogón de leña=la cocina a gas|🧺 lavar a mano en el río=la lavadora|🐴 el caballo para viajar=el micro',
}

export const TRANSPORTE = {
  pregunta: '¿Por dónde va {a}?',
  grupos: {
    '🛣️ Por tierra':
      '🚌 el micro|🚆 el tren|🚲 la bicicleta|🚐 el trufi|🛺 el mototaxi|🚚 el camión',
    '✈️ Por aire': '✈️ el avión|🚁 el helicóptero|🚡 el teleférico|🎈 el globo aerostático',
    '🚤 Por agua': '🚤 la lancha|🛶 la balsa de totora|⛴️ el barco|🚣 el bote',
  },
}

export const CRUZA_SEGURO = [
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

export const MAPA_CAMBIO = {
  pregunta: '¿A qué país pasó {a}?',
  grupos: {
    '🇨🇱 Chile': '🌊 el Litoral, con Antofagasta y nuestro mar (Guerra del Pacífico)',
    '🇧🇷 Brasil': '🌳 el Acre (Guerra del Acre)|🗺️ tierras del Mato Grosso (tratado de 1867)',
    '🇵🇾 Paraguay': '🌵 el Chaco Boreal (Guerra del Chaco)',
    '🇦🇷 Argentina': '🏜️ la Puna de Atacama (tratado de 1898)',
    '🇵🇪 Perú': '🌲 tierras del noroeste (tratado de 1909)',
  },
}

export const QUE_ENERGIA_4 = {
  pregunta: '¿Qué energía usa {a}?',
  grupos: {
    '💧 Del agua (hidráulica)': '🏞️ la represa|⚙️ el molino de agua|🌀 la turbina del río',
    '🔊 Del sonido (sonora)': '🎶 la zampoña|🥁 el tambor|📯 la bocina del micro',
    '💡 De la luz (lumínica)': '💡 el foco|🔦 la linterna|🚦 el semáforo',
  },
}

// ═════════════════════════ CIENCIAS SOCIALES ════════════════════════════════
export const AYUDA_CASA = {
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

export const escucha = (pares, pregunta) => ({ lang: 'en-US', pares, pregunta })

export const QUIERE_DECIR = '¿Qué quiere decir «{a}»?'

// ═══════════════════════════════ VALORES ════════════════════════════════════
export const AYUDA_MUTUA = [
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

export const VIENTO_CUERDA_PERCUSION = {
  grupos: {
    '🌬️ Viento (se sopla)': 'la zampoña|la quena|la tarka|el pinkillo|la trompeta',
    '🎸 Cuerda (se rasguea o frota)': 'el charango|la guitarra|el violín|el arpa|la bandola',
    '🥁 Percusión (se golpea)': 'el bombo|la caja|la wankara|las matracas|el tambor',
  },
}

export const DANZAS = {
  pregunta: '¿De dónde es {a}?',
  grupos: {
    '🏔️ Altiplano y Andes': '👹 la diablada|🦙 la llamerada|✊ el tinku',
    '⛰️ Valles': '🧣 la cueca chapaca|💃 el bailecito',
    '🌴 Oriente': '🌴 el taquirari|🪶 los macheteros|🥁 la chovena',
    '🌿 Yungas': '🥁 la saya afroboliviana',
  },
}

// ═══════════════════════════════ TÉCNICA ════════════════════════════════════
export const INVENTOS = {
  pregunta: '¿Para qué sirve {a}?',
  pares:
    'el telar=tejer aguayos y ponchos|las terrazas de cultivo=sembrar en las laderas sin que se lave la tierra|el chuño=guardar la papa por años|los camellones (suka kollus)=cultivar donde la tierra se inunda o hiela|la balsa de totora=navegar en el lago|la honda (q’urawa)=cuidar el ganado',
}

export const INTERNET = [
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

export const MEZCLA = [
  ['🔵 azul + 🟡 amarillo =', '🟢 verde', '🟣 morado', '🟠 naranja'],
  ['🔴 rojo + 🟡 amarillo =', '🟠 naranja', '🟢 verde', '🟣 morado'],
  ['🔴 rojo + 🔵 azul =', '🟣 morado', '🟠 naranja', '🟢 verde'],
  ['⚪ blanco + 🔴 rojo =', '🩷 rosado', '🟤 marrón', '🟣 morado'],
  ['⚫ negro + ⚪ blanco =', '🩶 gris', '🟤 marrón', '🔵 azul'],
  ['🟢 verde + ⚪ blanco =', '🍏 verde claro', '🔵 azul oscuro', '🔴 rojo'],
]

export const AGUAYO = [
  ['🟥 🟨 🟥 🟨 🟥 …', '🟨', '🟥', '🟩'],
  ['🟩 🟩 🟦 🟩 🟩 🟦 🟩 🟩 …', '🟦', '🟩', '🟨'],
  ['🔶 🔷 🔶 🔷 🔶 …', '🔷', '🔶', '🟥'],
  ['🟥 🟧 🟨 🟥 🟧 🟨 🟥 🟧 …', '🟨', '🟥', '🟧'],
  ['⬛ 🟪 🟪 ⬛ 🟪 🟪 ⬛ …', '🟪', '⬛', '🟩'],
  ['🔺 🔻 🔺 🔻 🔺 …', '🔻', '🔺', '🔶'],
]

// ═══════════════════════════ EDUCACIÓN FÍSICA ═══════════════════════════════
export const AJEDREZ_PIEZAS = {
  pregunta: '¿Cómo se mueve {a}?',
  pares:
    'el peón=avanza una casilla hacia adelante (dos en su primera jugada)|la torre=en línea recta, a lo largo o a lo ancho|el alfil=en diagonal|la dama=en línea recta y en diagonal|el rey=una casilla en cualquier dirección|el caballo=en forma de L, saltando las piezas',
}

export const JUEGOS_ABUELOS = {
  pregunta: '¿Cómo se juega {a}?',
  pares:
    'el trompo=se hace girar con una piola|la rayuela=se salta en cuadros dibujados en el piso|la mancha=uno persigue y toca a los demás|las canicas=se lanzan para chocar otras bolitas|la soga=se salta mientras dos la hacen girar|las escondidas=uno cuenta y los demás se esconden',
}

export const EQUILIBRIO = {
  pasos:
    'Párate en un pie y cuenta hasta diez.|Cambia de pie y cuenta otra vez.|Camina sobre una línea en el piso, un pie delante del otro.|Ahora camina con los brazos abiertos, como un avión.|Termina con un saltito en dos pies.',
  papa: 'Busquen un lugar sin cosas que lo hagan tropezar. Cuente en voz alta con él.',
}

export const CARRERA = {
  pasos:
    'Marquen una salida y una meta a unos veinte pasos.|Calienta: trota suave y mueve los brazos.|A la voz de «¡ya!», corre hasta la meta.|Descansa un minuto y repite tres veces.|Al final, camina despacio y estira las piernas.',
  papa: 'Que el lugar no tenga piedras, pozos ni autos. Que tome agua al terminar.',
}

export const COMER_BIEN = {
  pregunta: '¿Qué hace por ti {a}?',
  grupos: {
    '⚡ Da energía': '🍚 el arroz|🥔 la papa|🍞 el pan|🍝 el fideo|🌽 el maíz|🍠 la yuca',
    '💪 Ayuda a crecer':
      '🥚 el huevo|🥛 la leche|🍗 el pollo|🧀 el queso|🐟 el pescado|🫘 el frejol',
    '🛡️ Te protege':
      '🍊 la naranja|🥕 la zanahoria|🥬 la lechuga|🍅 el tomate|🍌 el plátano|🥭 la papaya',
  },
}

export const efBasico = (g) => {
  const e = hacer(g, 'ef')
  return [
    e(
      'juegos-abuelos',
      '🪀',
      'Juegos de mis abuelos',
      'parejas',
      'Los juegos tradicionales.',
      JUEGOS_ABUELOS,
    ),
    e(
      'equilibrio',
      '🤸',
      'Reto del equilibrio',
      'reto',
      'Gimnasia en casa: ¿cuánto aguantas?',
      EQUILIBRIO,
    ),
    e(
      'carrera',
      '🏃',
      'Reto de la carrera',
      'reto',
      'Mini atletismo en el patio o en la cancha.',
      CARRERA,
    ),
    e(
      'come-bien',
      '🍽️',
      'Arma el plato',
      'canastas',
      'Para moverte bien hay que comer bien.',
      COMER_BIEN,
    ),
    e(
      'ajedrez',
      '♟️',
      'El ajedrez de Kusi',
      'parejas',
      'Cómo se mueve cada pieza del ajedrez.',
      AJEDREZ_PIEZAS,
    ),
  ]
}
