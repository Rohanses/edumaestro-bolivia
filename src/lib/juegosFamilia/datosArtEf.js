/**
 * Artes Plásticas y Visuales (art) y Educación Física y Deportes (ef), 1.° a 6.°
 * de Primaria (plan SZrj9jA92GR7nicALkkXLL). Moldes: ver ciencias.js.
 *
 * Lo que se modela, recorta o teje va como «Reto en casa», sin fotos del niño.
 * En Educación Física la pantalla sólo explica y cuenta: el ejercicio se hace
 * fuera. Peso y talla los mide el profe en la escuela: no llevan juego.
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

const MEZCLA = [
  ['🔵 azul + 🟡 amarillo =', '🟢 verde', '🟣 morado', '🟠 naranja'],
  ['🔴 rojo + 🟡 amarillo =', '🟠 naranja', '🟢 verde', '🟣 morado'],
  ['🔴 rojo + 🔵 azul =', '🟣 morado', '🟠 naranja', '🟢 verde'],
  ['⚪ blanco + 🔴 rojo =', '🩷 rosado', '🟤 marrón', '🟣 morado'],
  ['⚫ negro + ⚪ blanco =', '🩶 gris', '🟤 marrón', '🔵 azul'],
  ['🟢 verde + ⚪ blanco =', '🍏 verde claro', '🔵 azul oscuro', '🔴 rojo'],
]
const AGUAYO = [
  ['🟥 🟨 🟥 🟨 🟥 …', '🟨', '🟥', '🟩'],
  ['🟩 🟩 🟦 🟩 🟩 🟦 🟩 🟩 …', '🟦', '🟩', '🟨'],
  ['🔶 🔷 🔶 🔷 🔶 …', '🔷', '🔶', '🟥'],
  ['🟥 🟧 🟨 🟥 🟧 🟨 🟥 🟧 …', '🟨', '🟥', '🟧'],
  ['⬛ 🟪 🟪 ⬛ 🟪 🟪 ⬛ …', '🟪', '⬛', '🟩'],
  ['🔺 🔻 🔺 🔻 🔺 …', '🔻', '🔺', '🔶'],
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

// ═══════════════════════════ EDUCACIÓN FÍSICA ═══════════════════════════════
const AJEDREZ_PIEZAS = {
  pregunta: '¿Cómo se mueve {a}?',
  pares:
    'el peón=avanza una casilla hacia adelante (dos en su primera jugada)|la torre=en línea recta, a lo largo o a lo ancho|el alfil=en diagonal|la dama=en línea recta y en diagonal|el rey=una casilla en cualquier dirección|el caballo=en forma de L, saltando las piezas',
}
const JUEGOS_ABUELOS = {
  pregunta: '¿Cómo se juega {a}?',
  pares:
    'el trompo=se hace girar con una piola|la rayuela=se salta en cuadros dibujados en el piso|la mancha=uno persigue y toca a los demás|las canicas=se lanzan para chocar otras bolitas|la soga=se salta mientras dos la hacen girar|las escondidas=uno cuenta y los demás se esconden',
}
const EQUILIBRIO = {
  pasos:
    'Párate en un pie y cuenta hasta diez.|Cambia de pie y cuenta otra vez.|Camina sobre una línea en el piso, un pie delante del otro.|Ahora camina con los brazos abiertos, como un avión.|Termina con un saltito en dos pies.',
  papa: 'Busquen un lugar sin cosas que lo hagan tropezar. Cuente en voz alta con él.',
}
const CARRERA = {
  pasos:
    'Marquen una salida y una meta a unos veinte pasos.|Calienta: trota suave y mueve los brazos.|A la voz de «¡ya!», corre hasta la meta.|Descansa un minuto y repite tres veces.|Al final, camina despacio y estira las piernas.',
  papa: 'Que el lugar no tenga piedras, pozos ni autos. Que tome agua al terminar.',
}
const COMER_BIEN = {
  pregunta: '¿Qué hace por ti {a}?',
  grupos: {
    '⚡ Da energía': '🍚 el arroz|🥔 la papa|🍞 el pan|🍝 el fideo|🌽 el maíz|🍠 la yuca',
    '💪 Ayuda a crecer':
      '🥚 el huevo|🥛 la leche|🍗 el pollo|🧀 el queso|🐟 el pescado|🫘 el frejol',
    '🛡️ Te protege':
      '🍊 la naranja|🥕 la zanahoria|🥬 la lechuga|🍅 el tomate|🍌 el plátano|🥭 la papaya',
  },
}
const efBasico = (g) => {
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

export const JUEGOS_ART_EF = [
  ...ART_1,
  ...ART_2,
  ...ART_3,
  ...ART_4,
  ...ART_5,
  ...ART_6,
  ...efBasico(1),
  ...efBasico(2),
  ...efBasico(3),
  ...EF_4,
  ...EF_5,
  ...EF_6,
]
