/**
 * Actividades prácticas de Secundaria (dueño, 30-12-2026: «en artes plásticas
 * no son preguntas son actividades prácticas… y para las demás materias que
 * requieran práctica»). Mismos moldes que Primaria (lib/juegosFamilia/
 * practica.js); el id termina en -s<grado>. Cada una va PRIMERO en el tema
 * `en`: [trimestre, tema].
 */
const lista = []
function act(g, area, en, id, emoji, nombre, molde, consigna, data) {
  lista.push({
    juego: { id: `${id}-s${g}`, grado: g, area, emoji, nombre, molde, consigna, data },
    en,
  })
}
const ej = (fase, emoji, nombre, como, cuanto) => ({ fase, emoji, nombre, como, ...cuanto })
const C = (meta, texto, explica, botes) => ({ meta, texto, explica, ...(botes ? { botes } : {}) })
const X = (titulo, materiales, prediccion, pasos, observa, explica, cuidado) => ({
  titulo,
  materiales,
  prediccion,
  pasos,
  observa,
  explica,
  ...(cuidado ? { cuidado } : {}),
})

// ════════════════════════ ARTES PLÁSTICAS Y VISUALES ═══════════════════════
act(
  1,
  'art',
  [1, 0],
  'circulo-practico',
  '🎨',
  'Arma el círculo cromático',
  'color',
  'Mezcla cada color del círculo con témperas virtuales.',
  {
    retos: [
      C(
        'r1 y1',
        'Prepara el secundario naranja.',
        'Primario + primario = secundario: rojo + amarillo = naranja.',
        'ryb',
      ),
      C('y1 b1', 'Prepara el secundario verde.', 'Amarillo + azul = verde.', 'ryb'),
      C('r1 b1', 'Prepara el secundario violeta.', 'Rojo + azul = violeta.', 'ryb'),
      C(
        'r1 y2',
        'Prepara el terciario amarillo anaranjado.',
        'Primario + secundario vecino = terciario. Por eso va el doble de amarillo.',
        'ryb',
      ),
      C(
        'y2 b1',
        'Prepara el terciario amarillo verdoso.',
        'Amarillo + verde: el doble de amarillo que de azul.',
        'ryb',
      ),
      C(
        'r2 b1',
        'Prepara el terciario rojo violáceo.',
        'Rojo + violeta: el doble de rojo que de azul.',
        'ryb',
      ),
    ],
  },
)
act(
  1,
  'art',
  [0, 0],
  'rotulado-s',
  '🔤',
  'Rotulado y trazos geométricos',
  'tecnica',
  'Mira el ejemplo y practica con el dedo.',
  {
    tecnicas: [
      [
        'Líneas paralelas para rotular',
        'tramado',
        'Las letras de un rótulo se apoyan en líneas guía paralelas.|Traza líneas rectas, todas a la misma distancia.|Mano firme, de un solo trazo.',
      ],
      [
        'Mandala geométrico',
        'mandala',
        'Un mandala se arma con círculos concéntricos y ejes.|Repite la misma forma en cada eje.|Usa los colores en orden para dar ritmo.',
      ],
      [
        'Monograma: decora la letra R',
        'R',
        'Repasa la letra con trazo grueso.|Decórala por dentro con líneas o puntos.|Un monograma es tu inicial con estilo propio.',
      ],
      [
        'Copia con retícula',
        'cuadricula',
        'La retícula ayuda a copiar y ampliar diseños.|Dibuja lo que hay en cada cuadro.|Respeta dónde cortan las líneas del dibujo.',
      ],
    ],
  },
)
act(
  2,
  'art',
  [1, 0],
  'valores-s',
  '🌗',
  'Escala de valores: tintes y sombras',
  'color',
  'Aclara u oscurece cada color.',
  {
    retos: [
      C(
        'r1 w1',
        'Haz un tinte del rojo (con blanco).',
        'Tinte = color + blanco. Sube el valor (más claro).',
        'rwk',
      ),
      C(
        'r1 w3',
        'Haz un tinte muy claro del rojo.',
        'Más blanco, más alto el valor. Así se pinta la zona de luz.',
        'rwk',
      ),
      C(
        'r2 k1',
        'Haz una sombra del rojo (con negro).',
        'Sombra = color + negro. Baja el valor (más oscuro).',
        'rwk',
      ),
      C(
        'b1 w2',
        'Haz el azul de la zona iluminada.',
        'En el claroscuro, la luz se pinta con tintes.',
        'bwk',
      ),
      C(
        'b2 k1',
        'Haz el azul de la zona en sombra.',
        'Y la sombra, con el mismo color más negro.',
        'bwk',
      ),
    ],
  },
)
act(
  2,
  'art',
  [1, 0],
  'claroscuro-s',
  '🍎',
  'Claroscuro para el bodegón',
  'tecnica',
  'Mira el ejemplo y practica con el dedo.',
  {
    tecnicas: [
      [
        'La esfera: luz, medio tono y sombra',
        'esfera',
        'Ubica la fuente de luz.|Brillo: deja el papel blanco.|Medio tono alrededor, sombra propia al lado opuesto.|Sombra proyectada en el piso.',
        'grises',
      ],
      [
        'El cubo: tres caras, tres valores',
        'cubo',
        'Cara de luz: la más clara.|Cara de medio tono.|Cara de sombra: la más oscura.',
        'grises',
      ],
      [
        'Escala de siete grises en cinco cajas',
        'degradado',
        'Del blanco al negro sin saltos bruscos.|Compara cada caja con la anterior.|Si dos se ven iguales, oscurece la segunda.',
        'grises',
      ],
      [
        'Sombra con tramado',
        'tramado',
        'Líneas paralelas para el medio tono.|Cruzadas para la sombra.|Más juntas, más oscuro.',
        'grises',
      ],
    ],
  },
)
act(
  3,
  'art',
  [1, 0],
  'armonias-s',
  '🎼',
  'Armonías de color',
  'color',
  'Mezcla colores para una armonía.',
  {
    retos: [
      C(
        'y1 b2',
        'Análogo del azul: azul verdoso.',
        'Los análogos son vecinos en el círculo: combinan con calma.',
        'ryb',
      ),
      C(
        'r1 b2',
        'Otro análogo del azul: azul violáceo.',
        'Azul, azul verdoso y azul violáceo forman una armonía análoga.',
        'ryb',
      ),
      C(
        'r1 y1',
        'El complementario del azul.',
        'El naranja está enfrente del azul: juntos dan el mayor contraste.',
        'ryb',
      ),
      C(
        'r1 b1 y1',
        'Mezcla un color con su complementario.',
        'Complementarios mezclados se neutralizan: sale un café grisáceo.',
        'ryb',
      ),
      C(
        'r1 b1 w2',
        'Un violeta pastel para el fondo.',
        'Los pasteles (tintes suaves) sirven de fondo sin robar atención.',
        'rbw',
      ),
    ],
  },
)
act(
  3,
  'art',
  [1, 0],
  'tecnicas-s3',
  '✏️',
  'Técnicas de dibujo',
  'tecnica',
  'Mira el ejemplo y practica con el dedo.',
  {
    tecnicas: [
      [
        'Puntillismo (como Seurat)',
        'puntillismo',
        'Sólo puntos, nunca líneas.|Puntos juntos para la sombra, separados para la luz.|Prueba con dos colores: de lejos se mezclan.',
      ],
      [
        'Tramado cruzado',
        'tramado',
        'Primera capa: rayas en diagonal.|Segunda capa: diagonal contraria.|Tercera capa sólo en la sombra más fuerte.',
        'grises',
      ],
      [
        'Texturas visuales',
        'textura',
        'Cada cuadro, una textura distinta.|Líneas onduladas, puntos, rayas, zigzag.|La textura visual imita cómo se siente un material.',
      ],
      [
        'Degradado continuo',
        'degradado',
        'Pasa del claro al oscuro sin que se noten saltos.|Aprieta cada vez un poco más.|Ese paso suave se llama esfumado.',
        'grises',
      ],
    ],
  },
)
act(
  4,
  'art',
  [0, 0],
  'perspectiva-s',
  '🛤️',
  'Perspectiva en la práctica',
  'tecnica',
  'Mira el ejemplo y practica con el dedo.',
  {
    tecnicas: [
      [
        'Perspectiva de un punto de fuga',
        'perspectiva',
        'Traza la línea de horizonte.|Marca el punto de fuga sobre ella.|Todas las líneas de profundidad van a ese punto.',
      ],
      [
        'El cubo en perspectiva',
        'cubo',
        'Las aristas verticales siguen verticales.|Las de profundidad van al punto de fuga.|Sombrea las caras para dar volumen.',
        'grises',
      ],
      [
        'Ampliar un logotipo con retícula',
        'cuadricula',
        'Dibuja una retícula sobre el logotipo.|Otra más grande en tu hoja.|Copia cuadro por cuadro.',
      ],
      [
        'Trazo seguro para el logotipo',
        'contorno',
        'El contorno de un logo es limpio y continuo.|Repasa sin levantar el dedo.|Si tiembla, borra y repite más lento.',
      ],
    ],
  },
)
act(
  4,
  'art',
  [1, 0],
  'piel-s',
  '🙂',
  'Los tonos de la piel para el retrato',
  'color',
  'Mezcla los colores del rostro.',
  {
    retos: [
      C(
        'r1 y1 w3',
        'Un tono de piel clara.',
        'La piel nace del naranja (rojo + amarillo) aclarado con blanco.',
        'rybwk',
      ),
      C(
        'r2 y2 b1 w1',
        'Un tono de piel morena.',
        'Un poco de azul baja la saturación del naranja y lo vuelve tostado.',
        'rybwk',
      ),
      C(
        'r2 y2 b1',
        'Un tono de piel oscura.',
        'Sin blanco y con algo de azul: un café cálido.',
        'rybwk',
      ),
      C(
        'r2 y1 w2',
        'El rosado de las mejillas.',
        'Más rojo que amarillo y blanco: el rubor.',
        'rybwk',
      ),
      C(
        'r1 y1 b1 k1',
        'La sombra bajo la nariz.',
        'La sombra de la piel es su mismo tono, más oscuro y apagado.',
        'rybwk',
      ),
    ],
  },
)
act(
  5,
  'art',
  [1, 0],
  'psicologia-color-s',
  '🧠',
  'Psicología del color',
  'color',
  'Prepara el color que transmite cada idea.',
  {
    retos: [
      C(
        'r2 y1',
        'Un color cálido que da energía, para un afiche de feria.',
        'Los cálidos (rojos, naranjas) se sienten cercanos y activos.',
        'rybwg',
      ),
      C(
        'y1 b2 w1',
        'Un color frío que da calma, para un consultorio.',
        'Los fríos (azules, verdes) se sienten lejanos y tranquilos.',
        'rybwg',
      ),
      C(
        'r1 g2',
        'Un rojo desaturado, que no grita.',
        'Bajar la saturación con gris vuelve sobrio un color fuerte.',
        'rgwk',
      ),
      C(
        'y1 b1 g1',
        'Un verde apagado, de naturaleza seca.',
        'Los colores desaturados se sienten tranquilos y antiguos.',
        'ybgw',
      ),
      C(
        'y1 w2',
        'Un amarillo suave para un ambiente alegre.',
        'El amarillo claro se asocia con luz y alegría.',
        'rywg',
      ),
    ],
  },
)
act(
  5,
  'art',
  [1, 0],
  'figura-humana-s',
  '🧍',
  'Figura humana: proporciones y volumen',
  'tecnica',
  'Mira el ejemplo y practica con el dedo.',
  {
    tecnicas: [
      [
        'Encaja la figura con retícula',
        'cuadricula',
        'Un adulto mide unas siete cabezas y media.|Usa la retícula para ubicar hombros, cintura y rodillas.|Primero formas simples, después los detalles.',
      ],
      [
        'El volumen de la cabeza',
        'esfera',
        'La cabeza parte de una esfera.|Luz de un lado, sombra del otro.|La sombra proyectada va debajo del mentón.',
        'grises',
      ],
      [
        'Línea de contorno expresiva',
        'contorno',
        'Una línea firme y continua.|Más gruesa en el lado de la sombra.|Más fina en el lado de la luz.',
      ],
      [
        'Sombras con trama',
        'tramado',
        'La trama sigue la forma del cuerpo.|Rayas curvas sobre lo redondo.|Cruzadas en la sombra más fuerte.',
        'grises',
      ],
    ],
  },
)
act(
  6,
  'art',
  [0, 0],
  'arquitectonico-s',
  '🏛️',
  'Dibujo arquitectónico',
  'tecnica',
  'Mira el ejemplo y practica con el dedo.',
  {
    tecnicas: [
      [
        'La calle en perspectiva',
        'perspectiva',
        'Horizonte a la altura de los ojos.|Fachadas y veredas van al punto de fuga.|Las ventanas se achican con la distancia.',
      ],
      [
        'Un volumen arquitectónico',
        'cubo',
        'Un edificio parte de un prisma.|Aristas verticales, rectas y paralelas.|Sombrea según el sol.',
        'grises',
      ],
      [
        'El plano sobre retícula',
        'cuadricula',
        'En el plano, un cuadro es una medida fija (por ejemplo 1 metro).|Dibuja muros siguiendo las líneas.|Así todo queda a escala.',
      ],
      [
        'Achurado de cortes',
        'tramado',
        'En un corte, el muro cortado se achura.|Rayas diagonales iguales y parejas.|No pases del contorno.',
        'grises',
      ],
    ],
  },
)
act(
  6,
  'art',
  [1, 0],
  'paleta-historieta-s',
  '💥',
  'La paleta de tu historieta',
  'color',
  'Prepara los colores de tus viñetas.',
  {
    retos: [
      C(
        'r1 y1',
        'El naranja de la explosión «¡BUM!».',
        'Los colores saturados y cálidos marcan la acción.',
        'rybwk',
      ),
      C(
        'b1 k1',
        'El azul oscuro de una escena de noche.',
        'Bajar el valor con negro crea la noche.',
        'rybwk',
      ),
      C(
        'r1 b1 g1',
        'El violeta apagado del villano.',
        'Desaturar un color lo vuelve misterioso.',
        'rbgwk',
      ),
      C('y1 b1 w1', 'El verde claro del héroe.', 'Un tinte claro se siente amable.', 'rybwk'),
      C(
        'w3 k1',
        'El gris del recuerdo (flashback).',
        'Sin color, la escena parece del pasado.',
        'wk',
      ),
    ],
  },
)

// ═══════════════════════ EDUCACIÓN FÍSICA Y DEPORTES ═══════════════════════
const PAPA =
  'Un espacio despejado, ropa cómoda y agua a mano. Si algo duele (no es cansancio, es dolor), se para.'
const ses = (ejercicios) => ({ ejercicios, papa: PAPA })

act(
  1,
  'ef',
  [0, 0],
  'sesion-atletismo-s',
  '🏃',
  'Sesión de capacidades físicas',
  'sesion',
  'Calentamiento, parte principal y vuelta a la calma.',
  ses([
    ej(
      'calienta',
      '🔁',
      'Movilidad de cuello a tobillos',
      'Círculos de cuello, hombros, cadera, rodillas y tobillos.|Cinco por lado.|Sin rebotes.',
      { seg: 40 },
    ),
    ej(
      'principal',
      '🪑',
      'Sentadilla con brazos al frente',
      'Pies al ancho de hombros.|Baja hasta que los muslos queden paralelos al piso.|Rodillas en la línea de los pies.',
      { reps: 12 },
    ),
    ej(
      'principal',
      '🧱',
      'Plancha frontal',
      'Antebrazos y puntas de pies en el piso.|Cuerpo recto como una tabla.|Aprieta el abdomen.',
      { seg: 20 },
    ),
    ej(
      'calma',
      '🦵',
      'Isquiotibiales sentado',
      'Piernas estiradas.|Lleva el pecho hacia las rodillas.|Mantén sin rebotar.',
      { seg: 30 },
    ),
  ]),
)
act(
  1,
  'ef',
  [1, 0],
  'sesion-futbol-s',
  '⚽',
  'Sesión de fundamentos de fútbol',
  'sesion',
  'Control, conducción y pase.',
  ses([
    ej(
      'calienta',
      '🕺',
      'Desplazamientos variados',
      'Trote, lateral, atrás y skipping.|Cambia cada 10 segundos.',
      { seg: 40 },
    ),
    ej(
      'principal',
      '🦶',
      'Dominio con el empeine',
      'Suelta la pelota y golpéala con el empeine.|Que suba a la altura de la rodilla.|Cuenta los toques seguidos.',
      { reps: 10 },
    ),
    ej(
      'principal',
      '🔀',
      'Conducción con cambio de dirección',
      'Conduce 5 pasos.|Frena con la planta y gira.|Vuelve con el otro pie.',
      { reps: 6 },
    ),
    ej('calma', '🧎', 'Cuádriceps de pie', 'Sostén el tobillo atrás.|Rodillas juntas.|Cambia.', {
      seg: 30,
    }),
  ]),
)
act(
  1,
  'ef',
  [2, 0],
  'sesion-postura-s',
  '🧍',
  'Sesión de postura y gimnasia',
  'sesion',
  'Una espalda fuerte y una buena postura.',
  ses([
    ej(
      'calienta',
      '🐈',
      'Gato y vaca',
      'En cuatro apoyos.|Arquea la espalda hacia arriba.|Luego bájala mirando al frente.',
      { reps: 8 },
    ),
    ej(
      'principal',
      '🦸',
      'Superman',
      'Boca abajo, brazos al frente.|Sube brazos y piernas a la vez.|Mantén dos segundos y baja.',
      { reps: 10 },
    ),
    ej(
      'principal',
      '🧱',
      'Pared: postura correcta',
      'Talones, glúteos, espalda y cabeza contra la pared.|Respira sin despegarte.',
      { seg: 30 },
    ),
    ej(
      'calma',
      '🧘',
      'Postura del niño',
      'De rodillas, siéntate en los talones.|Brazos estirados adelante.|Respira lento.',
      { seg: 30 },
    ),
  ]),
)
act(
  2,
  'ef',
  [0, 0],
  'sesion-resistencia-s',
  '🫀',
  'Sesión de resistencia y pulso',
  'sesion',
  'Entrena y mide cómo responde tu corazón.',
  ses([
    ej(
      'calienta',
      '🏃',
      'Trote suave en el lugar',
      'Trota sin apurarte.|Puedes hablar mientras trotas: ese es el ritmo.',
      { seg: 60 },
    ),
    ej(
      'principal',
      '⭐',
      'Jumping jacks',
      'Salta abriendo piernas y brazos.|Cierra.|Ritmo constante.',
      { seg: 30 },
    ),
    ej(
      'principal',
      '💓',
      'Toma tu pulso',
      'Dos dedos en el cuello, al costado.|Cuenta los latidos mientras corre el reloj.|Multiplica por 4: son tus latidos por minuto.',
      { seg: 15 },
    ),
    ej(
      'calma',
      '🌬️',
      'Respiración diafragmática',
      'Mano en el abdomen.|Toma aire inflando la barriga.|Bota el doble de lento.',
      { seg: 40 },
    ),
  ]),
)
act(
  2,
  'ef',
  [1, 0],
  'sesion-basquet-s',
  '🏀',
  'Sesión de fundamentos de básquet',
  'sesion',
  'Bote, pase y tiro.',
  ses([
    ej(
      'calienta',
      '🤾',
      'Pelota en ocho entre las piernas',
      'Piernas abiertas.|Pasa la pelota en forma de ocho entre ellas.|Sin dejarla caer.',
      { reps: 8 },
    ),
    ej(
      'principal',
      '🏀',
      'Bote bajo de protección',
      'Bota a la altura de la rodilla.|El otro brazo protege la pelota.|Mira al frente.',
      { seg: 30 },
    ),
    ej(
      'principal',
      '🎯',
      'Tiro con la técnica BEEF',
      'Base: pies firmes. Ojos al aro.|Codo debajo de la pelota.|Finaliza con la muñeca hacia abajo.',
      { reps: 10 },
    ),
    ej(
      'calma',
      '💪',
      'Tríceps tras la nuca',
      'Lleva una mano a la espalda por arriba.|Con la otra, empuja el codo suave.|Cambia.',
      { seg: 30 },
    ),
  ]),
)
act(
  2,
  'ef',
  [2, 0],
  'sesion-voley-s',
  '🏐',
  'Sesión de fundamentos de vóley',
  'sesion',
  'Voleo, recepción y saque.',
  ses([
    ej(
      'calienta',
      '🙆',
      'Círculos de brazos y muñecas',
      'Brazos adelante y atrás.|Luego muñecas.|Diez por lado.',
      { seg: 30 },
    ),
    ej(
      'principal',
      '🙌',
      'Autovoleo',
      'Manos en triángulo sobre la frente.|Golpea la pelota hacia arriba con los dedos.|Cuenta los seguidos.',
      { reps: 10 },
    ),
    ej(
      'principal',
      '🤲',
      'Recepción contra la pared',
      'Brazos juntos y estirados, piernas dobladas.|Golpea con los antebrazos.|El movimiento sale de las piernas.',
      { reps: 10 },
    ),
    ej(
      'calma',
      '🧘',
      'Estiramiento de hombro cruzado',
      'Brazo cruzado frente al pecho.|Presiona con el otro brazo.|Cambia.',
      { seg: 30 },
    ),
  ]),
)
act(
  3,
  'ef',
  [0, 0],
  'sesion-velocidad-s',
  '⚡',
  'Sesión de velocidad y reacción',
  'sesion',
  'Arranca rápido y frena bien.',
  ses([
    ej(
      'calienta',
      '🍑',
      'Talón a glúteo y skipping',
      'Diez segundos de cada uno.|Alterna.|Brazos activos.',
      { seg: 40 },
    ),
    ej(
      'principal',
      '🏁',
      'Salidas de reacción',
      'Posición de salida.|Al aplauso, arranca 10 metros.|Vuelve caminando.',
      { reps: 5 },
    ),
    ej(
      'principal',
      '↔️',
      'Carrera de ida y vuelta 4 × 5 m',
      'Marca dos líneas a 5 metros.|Toca cada línea con la mano.|Cuatro tramos.',
      { reps: 3 },
    ),
    ej(
      'calma',
      '🦶',
      'Gemelos en la pared',
      'Manos en la pared.|Pierna atrás estirada, talón al piso.|Cambia.',
      { seg: 30 },
    ),
  ]),
)
act(
  3,
  'ef',
  [1, 0],
  'sesion-reglamento-s',
  '🟨',
  'Sesión de juego limpio',
  'sesion',
  'Practica el gesto correcto que pide el reglamento.',
  ses([
    ej(
      'calienta',
      '🏃',
      'Trote con cambios de ritmo',
      'Trote suave.|Al aplauso, acelera tres pasos.|Vuelve al trote.',
      { seg: 40 },
    ),
    ej(
      'principal',
      '🤾',
      'Saque de banda correcto',
      'Pelota con las dos manos detrás de la cabeza.|Los dos pies en el piso.|Lanza por encima de la cabeza.',
      { reps: 8 },
    ),
    ej(
      'principal',
      '👣',
      'Pivote sin caminar',
      'Con la pelota en las manos, deja un pie fijo.|Gira con el otro pie.|Si mueves el pie fijo es «caminar» (falta).',
      { reps: 8 },
    ),
    ej(
      'calma',
      '🤝',
      'Estira y saluda',
      'Estira brazos y piernas.|Al terminar un partido se saluda al rival.|Es parte del juego limpio.',
      { seg: 30 },
    ),
  ]),
)
act(
  3,
  'ef',
  [2, 0],
  'sesion-gimnasia-s',
  '🤸',
  'Sesión de gimnasia de suelo',
  'sesion',
  'Fuerza y control del cuerpo.',
  ses([
    ej(
      'calienta',
      '🦀',
      'Paso de cangrejo',
      'Manos atrás y cadera arriba.|Avanza y retrocede.|Abdomen firme.',
      { seg: 30 },
    ),
    ej(
      'principal',
      '🌉',
      'Puente de glúteos',
      'Boca arriba, rodillas dobladas.|Sube la cadera.|Baja despacio.',
      { reps: 12 },
    ),
    ej(
      'principal',
      '🧍',
      'Equilibrio en pie con brazos arriba',
      'En un pie, el otro en la rodilla.|Brazos arriba juntos.|Mirada fija.',
      { seg: 20 },
    ),
    ej(
      'calma',
      '🐍',
      'Cobra suave',
      'Boca abajo, manos bajo los hombros.|Sube el pecho sin despegar la cadera.|Respira.',
      { seg: 30 },
    ),
  ]),
)
act(
  4,
  'ef',
  [0, 0],
  'sesion-sana-s',
  '💪',
  'Entrenamiento sano, sin atajos',
  'sesion',
  'El rendimiento se gana entrenando, no con sustancias.',
  ses([
    ej(
      'calienta',
      '🔥',
      'Calentamiento general',
      'Trote, movilidad y saltos suaves.|Sube la temperatura del cuerpo.',
      { seg: 60 },
    ),
    ej(
      'principal',
      '🙇',
      'Flexiones de brazos',
      'Manos al ancho de hombros.|Baja el pecho con el cuerpo recto.|Si cuesta, apoya las rodillas.',
      { reps: 10 },
    ),
    ej(
      'principal',
      '🦵',
      'Zancadas alternas',
      'Paso largo, baja la rodilla de atrás.|Rodilla de adelante sobre el tobillo.|Alterna.',
      { reps: 12 },
    ),
    ej(
      'calma',
      '💧',
      'Hidratación y respiración',
      'Toma agua a sorbos.|Respira hondo.|Tu marca de hoy es tuya, sin trampas.',
      { seg: 40 },
    ),
  ]),
)
act(
  4,
  'ef',
  [1, 0],
  'sesion-tactica-s4',
  '🧠',
  'Sesión de táctica individual',
  'sesion',
  'Las decisiones que usa un equipo.',
  ses([
    ej(
      'calienta',
      '🔔',
      'Reacción a dos señales',
      'Un aplauso: toca el piso.|Dos aplausos: salta.|Atento.',
      { seg: 40 },
    ),
    ej(
      'principal',
      '🛡️',
      'Desplazamiento defensivo',
      'Piernas flexionadas, peso adelante.|Pasos laterales sin cruzar los pies.|Ida y vuelta.',
      { reps: 6 },
    ),
    ej(
      'principal',
      '🎯',
      'Finta y salida',
      'Amaga a un lado con el hombro.|Sal rápido al otro lado.|Cambia de lado cada vez.',
      { reps: 8 },
    ),
    ej(
      'calma',
      '📝',
      'Analiza tu jugada',
      'Descansa.|Piensa: ¿cuándo conviene atacar y cuándo defender?|Cuéntaselo a alguien.',
      { seg: 40 },
    ),
  ]),
)
act(
  4,
  'ef',
  [2, 0],
  'sesion-prevencion-s4',
  '🩹',
  'Sesión para prevenir lesiones',
  'sesion',
  'Calentar y estirar bien evita la mayoría de lesiones.',
  ses([
    ej(
      'calienta',
      '🔁',
      'Movilidad de tobillo',
      'Apoya la punta del pie.|Haz círculos amplios.|Diez por lado.',
      { reps: 10 },
    ),
    ej(
      'principal',
      '🦶',
      'Equilibrio sobre una pierna con ojos cerrados',
      'Fortalece el tobillo y evita esguinces.|Un adulto cerca.|Cambia de pie.',
      { seg: 20 },
    ),
    ej(
      'principal',
      '🪑',
      'Sentadilla lenta',
      'Baja en tres segundos.|Sube en uno.|Rodillas alineadas con los pies.',
      { reps: 10 },
    ),
    ej(
      'calma',
      '🧊',
      'Repasa el RICE',
      'Si hay un golpe: Reposo, Hielo, Compresión, Elevación.|Repítelo en voz alta mientras estiras.',
      { seg: 30 },
    ),
  ]),
)
act(
  5,
  'ef',
  [0, 0],
  'sesion-circuito-s',
  '🔄',
  'Circuito funcional sin sustancias',
  'sesion',
  'Cuatro estaciones, el mejor suplemento es entrenar.',
  ses([
    ej(
      'calienta',
      '🔥',
      'Calentamiento progresivo',
      'Trote suave a moderado.|Movilidad de brazos y cadera.',
      { seg: 60 },
    ),
    ej(
      'principal',
      '⛰️',
      'Escaladores',
      'En posición de plancha alta.|Lleva rodillas al pecho, alternando rápido.|Espalda recta.',
      { seg: 30 },
    ),
    ej(
      'principal',
      '🚀',
      'Sentadilla con salto',
      'Baja a sentadilla.|Salta con fuerza.|Cae suave, rodillas flexionadas.',
      { reps: 10 },
    ),
    ej(
      'calma',
      '🧘',
      'Estiramiento global',
      'Brazos arriba, estírate.|Inclina a cada lado.|Respira lento.',
      { seg: 40 },
    ),
  ]),
)
act(
  5,
  'ef',
  [1, 0],
  'sesion-tactica-s5',
  '♟️',
  'Sesión de táctica colectiva',
  'sesion',
  'Moverse para el equipo.',
  ses([
    ej('calienta', '🏃', 'Carrera con giros', 'Trota y gira 180° al aplauso.|Sigue trotando.', {
      seg: 40,
    }),
    ej(
      'principal',
      '🔺',
      'Triangulación imaginaria',
      'Marca tres puntos en el piso.|Pasa de uno a otro como si pasaras la pelota.|Siempre a un espacio libre.',
      { reps: 8 },
    ),
    ej(
      'principal',
      '↩️',
      'Repliegue rápido',
      'Corre hacia adelante cinco pasos.|Al aplauso, vuelve corriendo a tu lugar.|Así se defiende.',
      { reps: 6 },
    ),
    ej(
      'calma',
      '🗣️',
      'Comunicación',
      'Practica en voz alta: «¡mía!», «¡suelta!», «¡cambio!».|En equipo, se habla.',
      { seg: 30 },
    ),
  ]),
)
act(
  5,
  'ef',
  [2, 0],
  'sesion-auxilios-s5',
  '⛑️',
  'Sesión de primeros auxilios',
  'sesion',
  'Practica lo que se hace ante una lesión.',
  ses([
    ej(
      'calienta',
      '🧠',
      'Repaso: PAS',
      'Proteger: que el lugar sea seguro.|Avisar: llamar al número de emergencias o a un adulto.|Socorrer: ayudar sin ponerse en riesgo.',
      { seg: 30 },
    ),
    ej(
      'principal',
      '🩹',
      'Vendaje del tobillo',
      'Con una venda o tela, envuelve el tobillo de alguien.|En forma de ocho, del pie hacia arriba.|Que no apriete los dedos.',
      { reps: 2 },
    ),
    ej(
      'principal',
      '🛏️',
      'Posición lateral de seguridad',
      'Practica con alguien acostado.|Brazo cercano en ángulo, rodilla lejana doblada.|Gira el cuerpo hacia ti.',
      { reps: 2 },
    ),
    ej(
      'calma',
      '🧊',
      'Hielo, nunca directo',
      'El hielo va envuelto en un trapo.|Quince minutos, no más.|Repítelo en voz alta.',
      { seg: 20 },
    ),
  ]),
)
act(
  6,
  'ef',
  [0, 0],
  'sesion-intervalos-s',
  '⏱️',
  'Entrenamiento por intervalos',
  'sesion',
  'Trabajo y descanso: la base del entrenamiento sano.',
  ses([
    ej(
      'calienta',
      '🔥',
      'Calentamiento de 3 fases',
      'Trote suave.|Movilidad articular.|Dos aceleraciones cortas.',
      { seg: 60 },
    ),
    ej(
      'principal',
      '⚡',
      'Intervalo de skipping intenso',
      'Lo más rápido que puedas.|Brazos activos.|Después se descansa.',
      { seg: 20 },
    ),
    ej(
      'principal',
      '🙇',
      'Flexiones con pausa abajo',
      'Baja, espera un segundo y sube.|Cuerpo recto.',
      { reps: 8 },
    ),
    ej(
      'calma',
      '💓',
      'Pulso de recuperación',
      'Toma tu pulso.|Si bajó rápido, tu corazón está entrenado.|Respira.',
      { seg: 30 },
    ),
  ]),
)
act(
  6,
  'ef',
  [1, 0],
  'sesion-estrategia-s',
  '🧭',
  'Sesión de estrategia y lectura del juego',
  'sesion',
  'Pensar antes de moverse.',
  ses([
    ej(
      'calienta',
      '👀',
      'Mirar y reaccionar',
      'Trota.|Cuando alguien levante una mano, corre hacia ese lado.|Mira siempre al frente.',
      { seg: 40 },
    ),
    ej(
      'principal',
      '📍',
      'Ocupar espacios',
      'Imagina la cancha dividida en tres.|Muévete a la zona vacía en cada señal.|No te amontones.',
      { reps: 8 },
    ),
    ej(
      'principal',
      '⚡',
      'Contraataque de tres toques',
      'Recupera (agáchate y toca el piso).|Gira y sprint de cinco pasos.|Gesto de pase o remate.',
      { reps: 6 },
    ),
    ej(
      'calma',
      '📋',
      'El plan de juego',
      'Piensa un plan: ¿cómo defenderías a un rival más rápido?|Cuéntalo en voz alta.',
      { seg: 40 },
    ),
  ]),
)
act(
  6,
  'ef',
  [2, 0],
  'sesion-rcp-s',
  '❤️',
  'Sesión de primeros auxilios: RCP',
  'sesion',
  'Practica el ritmo de la reanimación (sobre un cojín).',
  ses([
    ej(
      'calienta',
      '📞',
      'Llamar primero',
      'Practica qué dirías al llamar a emergencias.|Dónde estás, qué pasó, cuántas personas.',
      { seg: 30 },
    ),
    ej(
      'principal',
      '🫳',
      'Compresiones en un cojín',
      'Manos una sobre otra, brazos rectos.|Empuja fuerte en el centro del cojín.|Ritmo de 100 a 120 por minuto (cuenta rápido).',
      { reps: 30 },
    ),
    ej(
      'principal',
      '🔁',
      'Otra serie de 30',
      'Sin doblar los codos.|Deja que el cojín suba entre compresión y compresión.',
      { reps: 30 },
    ),
    ej(
      'calma',
      '🙏',
      'Tu papel',
      'En una emergencia real, llama primero y pide ayuda.|Practicar te da calma.',
      { seg: 30 },
    ),
  ]),
)

// ═══════════════════════════════ MÚSICA ════════════════════════════════════
act(
  1,
  'mus',
  [1, 0],
  'xilofono-pentagrama-s',
  '🎹',
  'Del pentagrama al xilófono',
  'melodia',
  'Lee las notas y tócalas.',
  {
    melodias: [
      ['Las notas del pentagrama, en orden', 'do re mi fa sol la si'],
      ['Do mayor completa', 'do re mi fa sol la si do2'],
      ['Notas en las líneas: mi, sol, si', 'mi sol si'],
      ['Notas en los espacios: fa, la, do', 'fa la do2'],
      ['Saltos de tercera', 'do mi re fa mi sol'],
    ],
  },
)
act(
  2,
  'mus',
  [1, 0],
  'xilofono-compas-s',
  '🎹',
  'Melodías con compás',
  'melodia',
  'Toca la melodía con su ritmo.',
  {
    melodias: [
      ['Himno de la alegría, primera frase', 'mi mi fa sol sol fa mi re do do re mi'],
      ['Un vals en tres tiempos', 'do mi sol do mi sol'],
      ['Una marcha en dos tiempos', 'sol do sol do'],
      ['Escala en terceras de bajada', 'do2 la si sol la fa sol mi'],
      ['Frase con silencio al final', 're mi fa mi re'],
    ],
  },
)
act(
  3,
  'mus',
  [1, 0],
  'solfeo-s',
  '🎹',
  'Solfeo en el xilófono',
  'melodia',
  'Canta el nombre de cada nota mientras la tocas.',
  {
    melodias: [
      ['Solfea la escala de ida y vuelta', 'do re mi fa sol fa mi re do'],
      ['Grados conjuntos', 'mi fa sol fa mi re'],
      ['Saltos de quinta', 'do sol re la'],
      ['El arpegio de do mayor', 'do mi sol do2 sol mi do'],
      ['Melodía en la menor', 'la si do2 si la sol la'],
    ],
  },
)
act(
  4,
  'mus',
  [0, 0],
  'interpretes-s',
  '🎹',
  'Toca como un intérprete',
  'melodia',
  'Toca motivos famosos de la música andina y universal.',
  {
    melodias: [
      ['Motivo andino pentatónico', 'la sol mi re mi sol la'],
      ['Oda a la alegría (Beethoven)', 'mi mi fa sol sol fa mi re do do re mi mi re re'],
      ['Motivo de cueca', 'sol la si la sol mi'],
      ['Motivo de morenada', 'la la sol fa mi mi'],
      ['Pregunta y respuesta', 'do mi sol mi do2 sol do'],
    ],
  },
)
act(
  5,
  'mus',
  [1, 0],
  'armaduras-s',
  '🎹',
  'Escalas y tonalidades',
  'melodia',
  'Toca escalas que suenan alegres y tristes.',
  {
    melodias: [
      ['Escala de do mayor (alegre)', 'do re mi fa sol la si do2'],
      ['Escala de la menor (triste), hasta el do', 'la si do2'],
      ['Pentacordio de fa', 'fa sol la si do2'],
      ['Pentacordio de do', 'do re mi fa sol'],
      ['Cadencia: sol a do', 'sol si re do mi sol'],
    ],
  },
)
act(
  6,
  'mus',
  [1, 0],
  'acordes-s',
  '🎹',
  'Intervalos y acordes',
  'melodia',
  'Toca cada intervalo y cada acorde nota por nota.',
  {
    melodias: [
      ['Intervalo de tercera mayor: do-mi', 'do mi do mi'],
      ['Intervalo de quinta: do-sol', 'do sol do sol'],
      ['Intervalo de octava: do-do', 'do do2 do do2'],
      ['Acorde de do mayor (I)', 'do mi sol'],
      ['Acorde de fa mayor (IV)', 'fa la do2'],
      ['Acorde de sol mayor (V)', 'sol si re'],
    ],
  },
)

// ═════════════════════ BIOLOGÍA, FÍSICA Y QUÍMICA ══════════════════════════
act(
  1,
  'bio',
  [2, 0],
  'exp-suelos-s',
  '🪨',
  'Experimenta con los suelos',
  'experimento',
  'Un experimento de laboratorio en casa.',
  {
    experimentos: [
      X(
        '¿Qué suelo deja pasar el agua?',
        'Dos botellas cortadas como embudo|Arena|Tierra de arcilla|Agua|Dos vasos',
        [
          '¿Por cuál suelo pasará más rápido el agua?',
          'Por la arena',
          'Por la arcilla',
          'Igual por los dos',
        ],
        'Llena un embudo con arena y otro con arcilla.|Ponlos sobre los vasos.|Echa la misma cantidad de agua en los dos.|Mide cuánta agua cae en un minuto.',
        ['¿Por cuál pasó más rápido?', 'Por la arena', 'Por la arcilla', 'Igual por los dos'],
        'La arena tiene granos grandes y espacios entre ellos: es permeable. La arcilla tiene granos muy finos que retienen el agua: es poco permeable. Por eso los cultivos necesitan una mezcla.',
      ),
      X(
        'Las capas del suelo en un frasco',
        'Un frasco con tapa|Tierra del jardín|Agua',
        [
          '¿Qué pasará al dejar reposar la tierra con agua?',
          'Se separa en capas',
          'Queda todo mezclado',
          'La tierra flota',
        ],
        'Llena un tercio del frasco con tierra.|Completa con agua y tápalo.|Agítalo fuerte un minuto.|Déjalo quieto un día.',
        ['¿Qué se ve?', 'Se separa en capas', 'Queda todo mezclado', 'La tierra flota'],
        'Lo pesado (piedritas, arena) se asienta primero; arriba queda el limo, la arcilla y, flotando, la materia orgánica. Así se ven los componentes del suelo.',
      ),
    ],
  },
)
act(
  2,
  'bio',
  [1, 0],
  'exp-separar-s',
  '🧂',
  'Separa mezclas',
  'experimento',
  'Un experimento de laboratorio en casa.',
  {
    experimentos: [
      X(
        'Filtrar agua turbia',
        'Agua con tierra|Un embudo o botella cortada|Un filtro de café o servilleta|Un vaso',
        ['¿Qué saldrá por el filtro?', 'Agua más clara', 'Agua igual de turbia', 'No sale nada'],
        'Pon el filtro dentro del embudo.|Echa el agua turbia despacio.|Mira lo que cae al vaso y lo que queda en el filtro.',
        ['¿Qué pasó?', 'Agua más clara', 'Agua igual de turbia', 'No sale nada'],
        'La filtración separa un sólido que no se disuelve de un líquido. El filtro deja pasar el agua y atrapa la tierra. (Ojo: filtrada no significa potable.)',
      ),
      X(
        'Separar arena y sal',
        'Arena|Sal|Agua|Un filtro|Un plato',
        [
          '¿Se puede volver a sacar la sal?',
          'Sí, evaporando el agua',
          'No, se perdió',
          'Sí, con un imán',
        ],
        'Mezcla arena y sal.|Agrega agua y revuelve: la sal se disuelve.|Filtra: la arena queda en el filtro.|Deja el agua en un plato al sol.',
        ['¿Qué quedó en el plato?', 'Sí, evaporando el agua', 'No, se perdió', 'Sí, con un imán'],
        'Se combinaron dos métodos: filtración (saca la arena) y evaporación (deja la sal). Así se obtiene sal en los salares.',
      ),
    ],
  },
)
act(
  3,
  'fis',
  [2, 0],
  'exp-ondas-s',
  '🌊',
  'Ondas y luz',
  'experimento',
  'Un experimento de laboratorio en casa.',
  {
    experimentos: [
      X(
        'El lápiz que se quiebra',
        'Un vaso transparente con agua|Un lápiz',
        [
          '¿Cómo se verá el lápiz dentro del agua?',
          'Como quebrado',
          'Igual que afuera',
          'Invisible',
        ],
        'Mete el lápiz inclinado en el vaso.|Míralo desde un costado, a la altura del agua.',
        ['¿Cómo se ve?', 'Como quebrado', 'Igual que afuera', 'Invisible'],
        'Es la refracción: la luz cambia de velocidad al pasar del agua al aire y se desvía. Por eso el lápiz parece quebrado.',
      ),
      X(
        'El teléfono de vasos',
        'Dos vasos de plástico|Un hilo de 5 metros|Una aguja (con un adulto)',
        [
          '¿Se escuchará la voz por el hilo?',
          'Sí, si el hilo está tenso',
          'No, el hilo no lleva sonido',
          'Sólo si está flojo',
        ],
        'Haz un huequito en cada vaso y ata el hilo.|Separen los vasos hasta tensar el hilo.|Uno habla, el otro escucha.|Prueben con el hilo flojo.',
        [
          '¿Qué pasó?',
          'Sí, si el hilo está tenso',
          'No, el hilo no lleva sonido',
          'Sólo si está flojo',
        ],
        'El sonido es una onda mecánica: necesita un medio. El hilo tenso vibra y lleva la onda; flojo, la vibración se pierde.',
        'La aguja la usa un adulto.',
      ),
    ],
  },
)
act(
  3,
  'qui',
  [1, 0],
  'exp-indicador-s',
  '🟣',
  'El indicador de col morada',
  'experimento',
  'Un experimento de laboratorio en casa.',
  {
    experimentos: [
      X(
        '¿Ácido o base?',
        'Hojas de col morada|Agua caliente|Vinagre|Bicarbonato|Tres vasos',
        [
          '¿De qué color se pondrá el agua de col con vinagre?',
          'Rosado',
          'Verde azulado',
          'Igual, morado',
        ],
        'Un adulto remoja la col picada en agua caliente 10 minutos y la cuela.|Pon el agua morada en tres vasos.|A uno échale vinagre, a otro bicarbonato, el tercero queda igual.',
        ['¿Qué color tomó con vinagre?', 'Rosado', 'Verde azulado', 'Igual, morado'],
        'La col morada tiene antocianinas, que cambian de color con el pH: rosado con ácidos (vinagre), verde azulado con bases (bicarbonato).',
        'El agua caliente la maneja un adulto.',
      ),
      X(
        'Neutralizar',
        'El agua de col con vinagre (rosada)|Bicarbonato|Una cuchara',
        [
          '¿Qué pasará si echas bicarbonato al vaso rosado?',
          'Burbujea y cambia de color',
          'No pasa nada',
          'Se vuelve negro',
        ],
        'Echa una pizca de bicarbonato al vaso rosado.|Revuelve y mira.|Agrega otra pizca.',
        ['¿Qué pasó?', 'Burbujea y cambia de color', 'No pasa nada', 'Se vuelve negro'],
        'Ácido + base = sal + agua (y aquí, gas CO₂). El color va hacia morado y verde porque el pH sube: es una neutralización.',
      ),
    ],
  },
)
act(
  4,
  'fis',
  [1, 0],
  'exp-caida-s',
  '🪶',
  'Caída libre',
  'experimento',
  'Un experimento de laboratorio en casa.',
  {
    experimentos: [
      X(
        '¿Cae primero lo más pesado?',
        'Un libro|Una hoja de papel',
        [
          'Si sueltas la hoja ENCIMA del libro, ¿cuál llega primero?',
          'Llegan juntos',
          'El libro',
          'La hoja',
        ],
        'Suelta el libro y la hoja separados: mira cuál llega primero.|Ahora pon la hoja encima del libro.|Suéltalos juntos.',
        ['Con la hoja encima, ¿qué pasó?', 'Llegan juntos', 'El libro', 'La hoja'],
        'Sin el aire que la frene, la hoja cae igual que el libro: en caída libre, todos los cuerpos caen con la misma aceleración (g ≈ 9,8 m/s²), sin importar su masa.',
      ),
      X(
        'La hoja arrugada',
        'Dos hojas de papel iguales|Una silla o mesa para soltarlas desde arriba',
        ['¿Cuál cae más rápido, la hoja lisa o la arrugada?', 'La arrugada', 'La lisa', 'Igual'],
        'Arruga una hoja hasta hacerla bola.|Suelta las dos desde la misma altura.',
        ['¿Cuál llegó primero?', 'La arrugada', 'La lisa', 'Igual'],
        'Tienen la misma masa, pero la lisa choca con más aire (más resistencia del aire). Por eso cae más lento.',
      ),
    ],
  },
)
act(
  4,
  'qui',
  [2, 0],
  'exp-reaccion-s',
  '🌋',
  'Una reacción química',
  'experimento',
  'Un experimento de laboratorio en casa.',
  {
    experimentos: [
      X(
        'El globo que se infla solo',
        'Una botella|Vinagre|Bicarbonato|Un globo|Un embudo',
        ['¿Qué pasará con el globo?', 'Se infla', 'Se revienta enseguida', 'Nada'],
        'Pon medio vaso de vinagre en la botella.|Con el embudo, mete dos cucharas de bicarbonato en el globo.|Pon el globo en la boca de la botella y levántalo para que caiga el polvo.',
        ['¿Qué pasó?', 'Se infla', 'Se revienta enseguida', 'Nada'],
        'El ácido acético del vinagre reacciona con el bicarbonato: se forman sustancias nuevas, entre ellas gas CO₂, que infla el globo. Hubo una reacción química.',
      ),
      X(
        '¿Se conserva la masa?',
        'Lo mismo del globo|Una balanza de cocina',
        [
          '¿Pesará distinto la botella después de la reacción (con el globo puesto)?',
          'Pesa igual',
          'Pesa más',
          'Pesa menos',
        ],
        'Pesa la botella con el vinagre y el globo con bicarbonato puesto.|Haz la reacción sin sacar el globo.|Pésala otra vez.',
        ['¿Qué marcó la balanza?', 'Pesa igual', 'Pesa más', 'Pesa menos'],
        'Ley de Lavoisier: la masa no se crea ni se destruye. El gas quedó dentro del globo, por eso pesa lo mismo.',
      ),
    ],
  },
)
act(
  5,
  'fis',
  [2, 0],
  'exp-fluidos-s',
  '🥚',
  'Fluidos y densidad',
  'experimento',
  'Un experimento de laboratorio en casa.',
  {
    experimentos: [
      X(
        'El huevo que flota',
        'Un vaso de agua|Un huevo crudo|Sal|Una cuchara',
        ['¿Qué pasará con el huevo al echar mucha sal?', 'Flota', 'Se hunde más', 'Se rompe'],
        'Pon el huevo en el agua: mira si flota.|Sácalo y disuelve cinco cucharadas de sal.|Vuelve a meter el huevo.',
        ['¿Qué pasó?', 'Flota', 'Se hunde más', 'Se rompe'],
        'La sal aumenta la densidad del agua y el empuje (principio de Arquímedes). Cuando el agua es más densa que el huevo, el huevo flota.',
      ),
      X(
        'El vaso que no se vacía',
        'Un vaso lleno de agua|Un cartón liso|Un lavaplatos',
        [
          '¿Qué pasará al voltear el vaso tapado con el cartón?',
          'El cartón no cae',
          'Se cae el agua',
          'El cartón sale volando',
        ],
        'Llena el vaso hasta el borde.|Tápalo con el cartón y sostenlo.|Voltea el vaso sobre el lavaplatos y suelta el cartón.',
        ['¿Qué pasó?', 'El cartón no cae', 'Se cae el agua', 'El cartón sale volando'],
        'La presión atmosférica empuja el cartón hacia arriba con más fuerza que el peso del agua.',
      ),
    ],
  },
)
act(
  5,
  'qui',
  [1, 0],
  'exp-soluciones-s',
  '🍬',
  'Soluciones saturadas',
  'experimento',
  'Un experimento de laboratorio en casa.',
  {
    experimentos: [
      X(
        '¿Cuánta azúcar se disuelve?',
        'Un vaso de agua fría|Azúcar|Una cucharita',
        [
          '¿Se disolverá todo el azúcar que eches?',
          'No, hay un límite',
          'Sí, siempre',
          'No se disuelve nada',
        ],
        'Echa una cucharita de azúcar y revuelve.|Repite contando las cucharitas.|Para cuando el azúcar quede en el fondo.',
        ['¿Qué pasó?', 'No, hay un límite', 'Sí, siempre', 'No se disuelve nada'],
        'La solución se saturó: el agua ya no puede disolver más soluto a esa temperatura. Eso es la solubilidad.',
      ),
      X(
        'El calor y la solubilidad',
        'Un vaso con agua tibia|Un vaso con agua fría|Azúcar',
        ['¿Dónde se disolverá más azúcar?', 'En el agua tibia', 'En el agua fría', 'Igual'],
        'Echa azúcar, cucharita por cucharita, en cada vaso.|Cuenta hasta que se sature cada uno.',
        ['¿Dónde se disolvió más?', 'En el agua tibia', 'En el agua fría', 'Igual'],
        'En la mayoría de los sólidos, más temperatura = más solubilidad.',
        'El agua tibia la prepara un adulto.',
      ),
    ],
  },
)
act(
  6,
  'fis',
  [0, 0],
  'exp-estatica-s',
  '⚡',
  'Electrostática',
  'experimento',
  'Un experimento de laboratorio en casa.',
  {
    experimentos: [
      X(
        'El chorro de agua que se dobla',
        'Un globo inflado|Un grifo con un chorro muy fino|Tu cabello seco',
        [
          '¿Qué pasará al acercar el globo frotado al chorro?',
          'El chorro se dobla',
          'No pasa nada',
          'El agua se congela',
        ],
        'Frota el globo en tu cabello 20 segundos.|Abre el grifo con un chorro delgado.|Acerca el globo sin tocar el agua.',
        ['¿Qué pasó?', 'El chorro se dobla', 'No pasa nada', 'El agua se congela'],
        'El globo se cargó por frotamiento. Las moléculas de agua son polares y son atraídas por la carga: inducción electrostática.',
      ),
      X(
        'Cargas que se repelen',
        'Dos globos inflados|Un hilo|Tu cabello',
        ['¿Qué pasará con dos globos frotados igual?', 'Se alejan', 'Se pegan', 'Nada'],
        'Ata cada globo a un hilo.|Frota los dos en tu cabello.|Cuélgalos cerca uno del otro.',
        ['¿Qué pasó?', 'Se alejan', 'Se pegan', 'Nada'],
        'Los dos tienen carga del mismo signo: cargas iguales se repelen (ley de Coulomb).',
      ),
    ],
  },
)
act(
  6,
  'bio',
  [0, 0],
  'exp-genetica-s',
  '🧬',
  'Genética en tu familia',
  'experimento',
  'Una investigación con tu familia.',
  {
    experimentos: [
      X(
        '¿Puedes enrollar la lengua?',
        'Tu familia|Una hoja para anotar',
        [
          '¿Todos en tu familia podrán enrollar la lengua?',
          'Algunos sí y otros no',
          'Todos sí',
          'Nadie',
        ],
        'Intenta enrollar la lengua en forma de U.|Pide a cada familiar que lo intente.|Anota quién puede y quién no.',
        ['¿Qué encontraste?', 'Algunos sí y otros no', 'Todos sí', 'Nadie'],
        'Es un rasgo hereditario (se ha usado como ejemplo de herencia, aunque influyen varios genes). Los rasgos pasan de padres a hijos por los genes, pero no todos los hijos los heredan igual.',
      ),
      X(
        'El lóbulo de la oreja',
        'Tu familia|Un espejo|Una hoja para anotar',
        [
          '¿Todos tendrán el lóbulo igual?',
          'Hay lóbulos libres y pegados',
          'Todos iguales',
          'Nadie tiene lóbulo',
        ],
        'Mira tu lóbulo en el espejo: ¿cuelga libre o está pegado?|Mira el de cada familiar.|Arma una tabla con abuelos, papás e hijos.',
        [
          '¿Qué encontraste?',
          'Hay lóbulos libres y pegados',
          'Todos iguales',
          'Nadie tiene lóbulo',
        ],
        'El fenotipo (lo que se ve) varía en la familia. Armar la tabla por generaciones es hacer un árbol genealógico de un rasgo.',
      ),
    ],
  },
)

// ═══════ Lo que faltaba (dueño, 30-12-2026: «quiero que todo sea haciendo») ═══════
// Cada tema de Artes y Música que sólo tenía preguntas lleva ahora su práctica.
act(
  2,
  'art',
  [0, 0],
  'letra-bloque',
  '🔤',
  'Dibuja letras y figuras planas',
  'tecnica',
  'La tipografía se dibuja sobre una cuadrícula. Practica las letras de bloque.',
  {
    tecnicas: [
      [
        'La cuadrícula de las letras',
        'cuadricula',
        'Toda letra de bloque cabe en la misma cuadrícula.|Repasa las líneas: la altura y el ancho son iguales para todas.|Así las letras de un cartel quedan parejas.',
      ],
      [
        'La A de palo',
        'A',
        'Dos líneas inclinadas que se juntan arriba.|Una línea recta en la mitad.|Mismo grosor en todos los trazos.',
      ],
      [
        'La M de bloque',
        'M',
        'Dos palos derechos a los lados.|Dos diagonales que bajan al centro.|Cuida que los dos lados sean iguales (simetría).',
      ],
      [
        'Figuras planas con contorno',
        'contorno',
        'Una figura plana sólo tiene largo y ancho.|Repasa el contorno con una línea continua.|Rellénala con un solo color plano, sin sombras.',
      ],
    ],
  },
)
act(
  2,
  'art',
  [2, 0],
  'disenos-precolombinos',
  '🏺',
  'Diseños precolombinos y estampados',
  'tecnica',
  'Los textiles y cerámicas de Tiwanaku y otras culturas repiten formas. Dibújalas.',
  {
    tecnicas: [
      [
        'La greca escalonada',
        'greca',
        'Es la forma escalonada de los textiles andinos.|Sube y avanza siempre la misma medida.|Repetida en fila, forma una franja de estampado.',
      ],
      [
        'La espiral',
        'espiral',
        'Aparece en cerámicas y petroglifos.|Empieza en el centro y abre las vueltas parejas.|Sin cruzar ninguna vuelta.',
      ],
      [
        'El estampado que se repite',
        'mandala',
        'Un estampado es un módulo que se repite.|Pinta cada parte con su color.|Repite el mismo orden de colores en cada vuelta.',
        'calidos',
      ],
      [
        'La textura del tejido',
        'textura',
        'Cada cuadro, una textura distinta: líneas, puntos, cruces, zigzag.|Así se imita el tejido en un dibujo.|Mantén la textura pareja en todo el cuadro.',
      ],
    ],
  },
)
act(
  3,
  'art',
  [0, 0],
  'trazo-curvas',
  '⭕',
  'Traza curvas y cónicas',
  'tecnica',
  'Practica las curvas con el dedo antes de hacerlas con compás.',
  {
    tecnicas: [
      [
        'La circunferencia',
        'puntillismo',
        'Todos sus puntos están a la misma distancia del centro.|Repasa la guía despacio, sin cambiar de radio.|Ciérrala justo donde empezaste.',
      ],
      [
        'La espiral',
        'espiral',
        'Cada vuelta se aleja un poco más del centro.|Empieza adentro y abre parejo.|No cruces las vueltas.',
      ],
      [
        'La onda (curva sinusoidal)',
        'onda',
        'Sube y baja con la misma altura.|Las lomas y los valles miden lo mismo.|Sin esquinas: la curva es continua.',
      ],
      [
        'La esfera y su sombra',
        'esfera',
        'Primero la circunferencia.|Sombrea el lado contrario a la luz, de claro a oscuro.|Debajo, la sombra que proyecta en el piso.',
        'grises',
      ],
    ],
  },
)
act(
  3,
  'art',
  [2, 0],
  'acrilico-saturacion',
  '🖌️',
  'Saturación y valor con acrílico',
  'color',
  'Con acrílico se aclara con blanco, se oscurece con negro y se apaga con gris. Pruébalo.',
  {
    retos: [
      C(
        'b1 w1',
        'Haz un azul claro (más valor).',
        'El blanco sube el valor: el color se aclara.',
        'bwk',
      ),
      C(
        'b1 k1',
        'Haz un azul oscuro (menos valor).',
        'El negro baja el valor: el color se oscurece.',
        'bwk',
      ),
      C(
        'r1 g1',
        'Apaga el rojo con gris (menos saturación).',
        'El gris quita fuerza al color sin aclararlo ni oscurecerlo mucho.',
        'rgw',
      ),
      C('y1 b1 w2', 'Haz un verde pastel.', 'Verde con mucho blanco: un tinte suave.', 'ybw'),
      C(
        'r1 y1 k1',
        'Haz un naranja quemado.',
        'Naranja con negro da una sombra del naranja.',
        'ryk',
      ),
    ],
  },
)
act(
  4,
  'art',
  [2, 0],
  'paleta-colonial',
  '⛪',
  'La paleta de la pintura colonial',
  'color',
  'Los pintores coloniales usaban tierras, ocres y rojos oscuros. Prepáralos.',
  {
    retos: [
      C(
        'y2 r1 w1',
        'Haz el ocre.',
        'Amarillo con un poco de rojo y blanco: el color de la tierra amarilla.',
        'ryw',
      ),
      C(
        'r2 y1 k1',
        'Haz el siena tostado.',
        'Rojo y amarillo oscurecidos con negro: una tierra rojiza.',
        'ryk',
      ),
      C(
        'r1 y1 b1 k1',
        'Haz el color sombra.',
        'Los tres primarios y negro: un café muy oscuro para las sombras.',
        'rybk',
      ),
      C(
        'r2 b1',
        'Haz el carmín de los mantos.',
        'Rojo con un poco de azul: un rojo profundo.',
        'rbk',
      ),
      C(
        'b2 k1',
        'Haz el azul del fondo oscuro.',
        'Azul con negro: el fondo que hace brillar las figuras (claroscuro).',
        'bwk',
      ),
    ],
  },
)
act(
  5,
  'art',
  [0, 0],
  'geometria-descriptiva',
  '📐',
  'Dibuja en tres dimensiones',
  'tecnica',
  'La geometría descriptiva pasa los cuerpos al papel. Practica cada paso.',
  {
    tecnicas: [
      [
        'La cuadrícula de proyección',
        'cuadricula',
        'Las vistas (frente, planta, perfil) se alinean en una cuadrícula.|Repasa las líneas guía.|Cada medida pasa de una vista a otra por la misma línea.',
      ],
      [
        'El cubo en perspectiva',
        'cubo',
        'Primero la cara de arriba (un rombo).|Baja las aristas verticales, todas iguales.|Cierra abajo con líneas paralelas a las de arriba.',
      ],
      [
        'Perspectiva con punto de fuga',
        'perspectiva',
        'El horizonte va a la altura de los ojos.|Todas las líneas que se alejan van al punto de fuga.|Las verticales se quedan verticales.',
      ],
      [
        'La esfera con luz y sombra',
        'esfera',
        'Decide de dónde viene la luz.|El brillo va hacia la luz; la sombra, al otro lado.|La sombra proyectada va en el piso, del lado contrario.',
        'grises',
      ],
    ],
  },
)
act(
  5,
  'art',
  [2, 0],
  'tecnicas-artistas',
  '🖼️',
  'Las técnicas de los artistas bolivianos',
  'tecnica',
  'Prueba la manera de trabajar de artistas que están en nuestros museos.',
  {
    tecnicas: [
      [
        'Como Melchor Pérez de Holguín: claroscuro',
        'degradado',
        'El pintor colonial de Potosí ponía figuras con luz sobre fondos oscuros.|Pasa de claro a oscuro, cuadro por cuadro.|El contraste fuerte da drama a la escena.',
        'grises',
      ],
      [
        'Como Mamani Mamani: color y contorno',
        'contorno',
        'Colores puros y bordes marcados.|Repasa el contorno con trazo grueso.|Rellena con colores vivos, uno al lado del otro.',
        'calidos',
      ],
      [
        'Como María Luisa Pacheco: los Andes',
        'greca',
        'Ella pintó montañas con formas geométricas.|Traza los picos con líneas rectas.|Rellena cada plano con un tono frío distinto.',
        'frios',
      ],
      [
        'Como Marina Núñez del Prado: volumen',
        'esfera',
        'Sus esculturas son de formas redondas y suaves.|Sombrea poco a poco para que se vea el volumen.|Sin bordes duros: la luz pasa suave a la sombra.',
        'grises',
      ],
    ],
  },
)
act(
  6,
  'art',
  [2, 0],
  'tecnica-ismos',
  '🎭',
  'Pinta como los «ismos»',
  'tecnica',
  'Cada movimiento del arte tiene su técnica. Pruébala con el dedo.',
  {
    tecnicas: [
      [
        'Puntos de color (neoimpresionismo)',
        'puntillismo',
        'Seurat pintaba con puntos de color puro, sin mezclar.|Pon puntos de dos colores juntos.|De lejos, el ojo los mezcla.',
        'calidos',
      ],
      [
        'Formas geométricas (cubismo)',
        'cubo',
        'Picasso y Braque mostraban un objeto desde varios lados a la vez.|Repasa el cubo cara por cara.|Pinta cada cara de un tono distinto.',
        'frios',
      ],
      [
        'El dibujo del sueño (surrealismo)',
        'espiral',
        'Dalí y Magritte pintaban escenas de sueño.|Empieza una espiral y deja que la mano siga sola.|Agrega algo que no debería estar ahí.',
      ],
      [
        'La arquitectura en perspectiva',
        'perspectiva',
        'Los edificios se dibujan con punto de fuga.|Las líneas de las ventanas van al punto.|Las paredes se quedan verticales.',
      ],
    ],
  },
)
act(
  1,
  'mus',
  [0, 0],
  'sikuri',
  '🎋',
  'Toca como una tropa de sikuris',
  'melodia',
  'La música originaria andina usa cinco notas (pentatónica) y el siku se toca entre dos (ira y arca).',
  {
    melodias: [
      ['La escala pentatónica', 'do re mi sol la'],
      ['Las notas de la ira', 'do mi sol do2'],
      ['Las notas de la arca', 're la re'],
      ['Ira y arca, una y una', 'do re mi la sol do2'],
      ['Bajada pentatónica', 'do2 la sol mi re do'],
    ],
  },
)
act(
  2,
  'mus',
  [0, 0],
  'armonia-colonial',
  '⛪',
  'Escalas y acordes de la música colonial',
  'melodia',
  'En la colonia llegó la música europea con escalas mayores y acordes. Tócalos.',
  {
    melodias: [
      ['Escala mayor de do', 'do re mi fa sol la si do2'],
      ['El acorde de do (do, mi, sol)', 'do mi sol do2'],
      ['El acorde de fa (fa, la, do)', 'fa la do2'],
      ['El acorde de sol (sol, si, re)', 'sol si re'],
      ['Cadencia: do, fa, sol, do', 'do mi sol fa la do2 sol si re do mi sol'],
    ],
  },
)
act(
  3,
  'mus',
  [0, 0],
  'compases-folclore',
  '🪘',
  'Los compases del folclore',
  'ritmo',
  'Los conjuntos folclóricos tocan en compases de 2, 3 o 6 tiempos. Repite cada uno.',
  {
    patrones: [
      ['Binario: un, dos', 'x.x.x.x.'],
      ['Ternario: un, dos, tres', 'x..x..x..'],
      ['Seis por ocho', 'x..x..x..x..'],
      ['Contratiempo', '.x.x.x.x'],
      ['Síncopa', 'x.xx.x'],
      ['Cierre con remate', 'x.x.xxx.'],
    ],
  },
)
act(
  4,
  'mus',
  [2, 0],
  'exp-ruido',
  '🔇',
  'Experimento: ¿qué tapa el ruido?',
  'experimento',
  'Un experimento de verdad, en casa, sobre el ruido.',
  {
    experimentos: [
      X(
        '¿Qué material tapa mejor el ruido?',
        'Un celular o radio con música baja|Una caja de cartón|Una toalla gruesa|Una almohada',
        ['¿Con qué se oirá menos?', 'Con la almohada', 'Con la caja de cartón', 'Igual con todos'],
        'Pon la música a un volumen bajo.|Tápala con la caja y escucha desde un metro.|Ahora envuélvela en la toalla y escucha.|Después ponla bajo la almohada y escucha.',
        ['¿Con qué se oyó menos?', 'Con la almohada', 'Con la caja de cartón', 'Igual con todos'],
        'Los materiales blandos y con aire adentro (espuma, tela) absorben el sonido. Por eso los estudios de grabación tienen paredes acolchadas.',
      ),
      X(
        '¿La distancia baja el ruido?',
        'Un celular o radio con música|Un adulto que ayude',
        ['¿Qué pasa al alejarte?', 'Se oye más bajo', 'Se oye igual', 'Se oye más fuerte'],
        'Pon la música a volumen medio.|Escucha a un paso.|Aléjate cinco pasos y escucha.|Aléjate diez pasos y escucha otra vez.',
        ['¿Qué pasó al alejarte?', 'Se oye más bajo', 'Se oye igual', 'Se oye más fuerte'],
        'El sonido pierde fuerza al alejarse de la fuente. Por eso alejarse del ruido (o bajar el volumen de los audífonos) cuida el oído.',
      ),
    ],
  },
)
act(
  5,
  'mus',
  [0, 0],
  'mayor-menor',
  '🎶',
  'Alegre o triste: mayor y menor',
  'melodia',
  'Los géneros usan escalas distintas: la mayor suena alegre; la menor, triste. Tócalas.',
  {
    melodias: [
      ['Escala mayor (alegre)', 'do re mi fa sol la si do2'],
      ['Inicio de la escala menor (triste)', 'la si do2'],
      ['Acorde mayor: do, mi, sol', 'do mi sol'],
      ['Acorde menor: la, do, mi', 'la do2 mi'],
      ['Pentatónica (andina)', 'do re mi sol la'],
    ],
  },
)
act(
  6,
  'mus',
  [0, 0],
  'clasicos',
  '🎻',
  'Toca a los clásicos',
  'melodia',
  'Melodías de la música universal que caben en el xilófono.',
  {
    melodias: [
      ['Beethoven: Himno a la alegría (inicio)', 'mi mi fa sol sol fa mi re do do re mi mi re re'],
      ['Canon «Martinillo» (renacimiento)', 'do re mi do do re mi do mi fa sol mi fa sol'],
      ['Arpegio clásico', 'do mi sol mi do mi sol mi'],
      ['Escala barroca', 'do re mi fa sol la si do2'],
      ['Beethoven: Himno a la alegría (final)', 'mi mi fa sol sol fa mi re do do re mi re do do'],
    ],
  },
)

// ═══════ Biología, Física y Química: un experimento en cada tema (dueño, 30-12-2026) ═══════
const E = (titulo, materiales, pregunta, ops, pasos, mira, explica, cuidado) =>
  X(titulo, materiales, [pregunta, ...ops], pasos, [mira, ...ops], explica, cuidado)
const exp = (g, area, en, id, emoji, nombre, ...xs) =>
  act(g, area, en, id, emoji, nombre, 'experimento', 'Un experimento de verdad, en casa.', {
    experimentos: xs,
  })
exp(
  1,
  'bio',
  [0, 0],
  'exp-moho-pan',
  '🍞',
  'La vida no aparece de la nada',
  E(
    'Pan tapado y destapado',
    'Dos rodajas de pan|Dos bolsas con cierre|Unas gotas de agua',
    '¿En cuál aparecerá moho primero?',
    ['En la que tocó el aire', 'En la bolsa cerrada desde el inicio', 'En las dos igual'],
    'Humedece apenas las dos rodajas.|Deja una al aire una hora y después ciérrala en su bolsa.|Cierra la otra en su bolsa enseguida.|Míralas cada día por una semana, sin abrir.',
    '¿En cuál apareció moho primero?',
    'El moho nace de esporas que vienen por el aire, no del pan. Como Redi y Pasteur demostraron, todo ser vivo viene de otro ser vivo (biogénesis).',
    'No abras ni huelas las bolsas con moho: bótalas cerradas.',
  ),
)
exp(
  1,
  'bio',
  [1, 0],
  'exp-cambios-materia',
  '🧊',
  'Cambios de estado en la cocina',
  E(
    'Hielo, agua y vapor',
    'Cubos de hielo|Una olla|La cocina y un adulto que ayude|Una tapa fría',
    '¿Qué aparecerá en la tapa fría sobre el vapor?',
    ['Gotas de agua', 'Hielo', 'Nada'],
    'Pon el hielo en la olla: es sólido.|Caliéntalo: se vuelve líquido (fusión).|Sigue hasta que hierva: sale vapor (evaporación).|El adulto pone la tapa fría encima del vapor.',
    '¿Qué apareció en la tapa?',
    'El vapor se enfría en la tapa y vuelve a ser líquido (condensación). Es la misma agua en tres estados: cambia la energía de sus partículas, no la sustancia.',
    'El vapor quema: que el adulto maneje la olla.',
  ),
)
exp(
  2,
  'bio',
  [0, 0],
  'exp-sabor-olfato',
  '👃',
  'El sabor necesita el olfato',
  E(
    'Manzana o papa',
    'Un pedazo de manzana|Un pedazo de papa cruda|Un pañuelo para los ojos|Alguien que ayude',
    '¿Distinguirás la manzana de la papa con la nariz tapada?',
    ['Me costará mucho', 'Muy fácil', 'Sabrán distinto a lo normal'],
    'Tápate los ojos.|Tápate la nariz con los dedos.|Que te den a probar un pedazo y luego el otro.|Di cuál es cuál; después repite sin tapar la nariz.',
    '¿Pudiste distinguirlos con la nariz tapada?',
    'La lengua sólo distingue dulce, salado, ácido, amargo y umami. Casi todo el «sabor» viene del olfato: los sentidos trabajan juntos.',
  ),
)
exp(
  2,
  'bio',
  [2, 0],
  'exp-fases-luna',
  '🌓',
  'Las fases de la Luna con una lámpara',
  E(
    'La Luna de una pelota',
    'Una lámpara sin pantalla|Una pelota pequeña en un palito|Un cuarto oscuro',
    '¿Verás siempre la pelota entera iluminada?',
    ['No, cambia según dónde esté', 'Sí, siempre entera', 'Nunca se ilumina'],
    'La lámpara es el Sol; tu cabeza, la Tierra; la pelota, la Luna.|Sostén la pelota con el brazo estirado.|Gira despacio sobre ti mismo, mirando la pelota.|Fíjate cuánto de la parte iluminada ves.',
    '¿Cómo viste la pelota al girar?',
    'La Luna siempre tiene medio lado iluminado por el Sol, pero desde la Tierra vemos más o menos de ese lado según su posición: luna nueva, cuarto creciente, llena y menguante.',
  ),
)
exp(
  3,
  'bio',
  [0, 0],
  'exp-caracol',
  '🐌',
  '¿Qué prefiere el caracol?',
  E(
    'Húmedo o seco',
    'Un caracol del jardín|Una bandeja|Un papel mojado|Un papel seco',
    '¿A qué lado irá el caracol?',
    ['Al húmedo', 'Al seco', 'Se quedará quieto'],
    'Pon el papel mojado en un lado de la bandeja y el seco en el otro.|Pon el caracol en el centro.|Observa diez minutos sin tocarlo.|Devuélvelo a donde lo encontraste.',
    '¿A dónde fue?',
    'El caracol respira por la piel y se seca fácil: busca la humedad. Cada animal tiene un cuerpo y un comportamiento adaptados a su medio.',
    'Trata al caracol con cuidado y lávate las manos.',
  ),
)
exp(
  3,
  'bio',
  [1, 0],
  'exp-galleta',
  '🍪',
  'Masticar ayuda a digerir',
  E(
    'Galleta entera y molida',
    'Dos galletas iguales|Dos vasos con agua|Una cuchara',
    '¿Cuál se deshará primero?',
    ['La molida', 'La entera', 'Las dos igual'],
    'Muele una galleta con la cuchara.|Echa la galleta molida en un vaso y la entera en el otro.|Revuelve los dos igual.|Mira cuál se deshace antes.',
    '¿Cuál se deshizo primero?',
    'Los dientes rompen la comida en pedacitos (digestión mecánica) y así las enzimas la digieren más rápido. Por eso hay que masticar bien.',
  ),
)
exp(
  3,
  'bio',
  [2, 0],
  'exp-erosion-sec',
  '⛰️',
  'Erosión: el agua moldea la litósfera',
  E(
    'Una montaña de arena',
    'Una bandeja|Arena húmeda|Una botella con agua',
    '¿Qué le pasará a la montaña con la «lluvia»?',
    ['Se forman surcos y baja arena', 'No le pasa nada', 'Crece'],
    'Arma una montaña de arena en la bandeja.|Echa agua despacio desde arriba, como lluvia.|Sigue echando agua dos minutos.|Mira la forma de la montaña y del fondo.',
    '¿Qué le pasó a la montaña?',
    'El agua de la hidrósfera arrastra partículas de la litósfera y forma valles y abanicos. Así se moldea el relieve durante miles de años.',
  ),
)
exp(
  4,
  'bio',
  [0, 0],
  'exp-biceps',
  '💪',
  'Los músculos trabajan en pareja',
  E(
    'Bíceps y tríceps',
    'Tu brazo|Un libro pesado',
    '¿Qué músculo se pone duro al doblar el brazo?',
    ['El bíceps, adelante', 'El tríceps, atrás', 'Ninguno'],
    'Pon la mano izquierda sobre el bíceps derecho (adelante del brazo).|Dobla el brazo derecho levantando el libro.|Ahora toca el tríceps (atrás) y estira el brazo hacia abajo empujando la mesa.',
    '¿Cuál se puso duro al doblar?',
    'Los músculos sólo jalan, no empujan: por eso trabajan en pareja. El bíceps dobla el codo (articulación) y el tríceps lo estira.',
  ),
)
exp(
  4,
  'bio',
  [1, 0],
  'exp-almidon-sec',
  '🥔',
  'Detecta una biomolécula',
  E(
    'El almidón con yodo',
    'Yodo del botiquín (povidona)|Papa cruda|Arroz cocido|Clara de huevo|Aceite|Un adulto que ayude',
    '¿Qué alimentos tienen almidón (un glúcido)?',
    ['La papa y el arroz', 'La clara y el aceite', 'Todos'],
    'Pon un poco de cada alimento en un plato.|Echa una gota de yodo en cada uno.|Espera un minuto: el azul oscuro indica almidón.',
    '¿Cuáles se pusieron azul oscuro?',
    'El almidón es un glúcido (biomolécula de energía). La clara es proteína y el aceite es lípido: no cambian de color con yodo.',
    'Esos alimentos ya no se comen.',
  ),
)
exp(
  4,
  'bio',
  [2, 0],
  'exp-manos-pan',
  '🦠',
  'Los microbios de las manos',
  E(
    'Pan tocado con manos sucias y limpias',
    'Tres rodajas de pan|Tres bolsas con cierre|Un marcador',
    '¿Qué pan tendrá más moho en una semana?',
    ['El de manos sucias', 'El de manos lavadas', 'El que nadie tocó'],
    'Toca una rodaja con las manos sin lavar y ciérrala en una bolsa.|Lávate con jabón, toca otra y ciérrala.|La tercera, ciérrala sin tocar.|Marca las bolsas y míralas cada día.',
    '¿Cuál tuvo más moho?',
    'Las manos llevan microorganismos que no vemos. Lavarse con jabón quita muchos: así se cortan cadenas de contagio en una epidemia.',
    'No abras las bolsas: bótalas cerradas.',
  ),
)
exp(
  5,
  'bio',
  [0, 0],
  'exp-respiracion-levadura',
  '🎈',
  'Metabolismo de la levadura',
  E(
    'Con azúcar y sin azúcar',
    'Dos botellas pequeñas|Levadura|Azúcar|Agua tibia|Dos globos',
    '¿Qué globo se inflará más?',
    ['El de la botella con azúcar', 'El de sin azúcar', 'Los dos igual'],
    'En las dos botellas pon agua tibia y levadura.|Echa dos cucharas de azúcar sólo en una.|Pon un globo en cada boca.|Compara en 30 minutos.',
    '¿Cuál se infló más?',
    'Las células de la levadura degradan el azúcar (catabolismo) para obtener energía y liberan CO₂. Sin azúcar no hay de dónde sacar energía.',
  ),
)
exp(
  5,
  'bio',
  [1, 0],
  'exp-apio-color',
  '🌿',
  'El tallo transporta el agua',
  E(
    'Apio o clavel con colorante',
    'Un tallo de apio con hojas o un clavel blanco|Un vaso con agua|Colorante de comida',
    '¿Qué le pasará a las hojas?',
    ['Se pintarán del color', 'Se secarán', 'Nada'],
    'Echa bastante colorante al agua.|Pon el tallo recién cortado en el vaso.|Déjalo un día.|Corta el tallo y mira los puntitos de color.',
    '¿Qué pasó con las hojas?',
    'El agua sube por los vasos del xilema desde la raíz hasta las hojas, donde se usa en la fotosíntesis y se evapora.',
  ),
)
exp(
  5,
  'bio',
  [2, 0],
  'exp-transpiracion',
  '🛍️',
  'Las plantas sudan',
  E(
    'Una bolsa en una rama',
    'Una planta con hojas al sol|Una bolsa plástica transparente|Una liga',
    '¿Qué aparecerá dentro de la bolsa?',
    ['Gotitas de agua', 'Polvo', 'Nada'],
    'Mete una rama con hojas en la bolsa.|Ciérrala con la liga, sin apretar la rama.|Déjala al sol dos horas.|Mira dentro de la bolsa.',
    '¿Qué apareció?',
    'Las hojas pierden agua por los estomas (transpiración). Por eso los bosques llevan humedad al aire y cuidan el agua de cada ecorregión.',
  ),
)
exp(
  6,
  'bio',
  [1, 0],
  'exp-signos-vitales',
  '🩺',
  'Toma los signos vitales',
  E(
    'Pulso y respiración en reposo',
    'Un reloj o celular|Un familiar que se deje medir|Papel para anotar',
    '¿Qué tendrá más por minuto: latidos o respiraciones?',
    ['Latidos', 'Respiraciones', 'Iguales'],
    'Pide al familiar que descanse sentado cinco minutos.|Cuenta su pulso en la muñeca durante 30 segundos y multiplica por 2.|Cuenta cuántas veces sube su pecho en 30 segundos y multiplica por 2.|Anota los dos números.',
    '¿Qué tuvo más?',
    'Un adulto en reposo tiene unos 60 a 100 latidos y 12 a 20 respiraciones por minuto. En primeros auxilios, revisar pulso y respiración es lo primero.',
  ),
)
exp(
  6,
  'bio',
  [2, 0],
  'exp-hormigas',
  '🐜',
  'Relaciones en el patio',
  E(
    'Azúcar y sal para las hormigas',
    'Una pizca de azúcar|Una pizca de sal|Dos papelitos|Un lugar con hormigas',
    '¿Dónde llegarán más hormigas?',
    ['Al azúcar', 'A la sal', 'Igual a los dos'],
    'Pon el azúcar en un papel y la sal en otro, separados.|Déjalos cerca de un camino de hormigas.|Observa diez minutos.|Recoge los papelitos al terminar.',
    '¿Dónde llegaron más?',
    'Las hormigas buscan energía (azúcar) y avisan a su colonia con olores. En el ecosistema, las hormigas se relacionan con plantas, pulgones y aves.',
  ),
)
exp(
  5,
  'fis',
  [0, 0],
  'exp-inercia',
  '🪙',
  'La moneda que no se mueve',
  E(
    'Inercia con una tarjeta',
    'Un vaso|Una tarjeta o cartulina|Una moneda',
    '¿Qué hará la moneda si jalas la tarjeta de golpe?',
    ['Caerá dentro del vaso', 'Saldrá volando con la tarjeta', 'Se quedará en el aire'],
    'Pon la tarjeta sobre el vaso y la moneda encima, al centro.|Con el dedo, dale un golpe rápido de costado a la tarjeta.|Mira dónde termina la moneda.',
    '¿Qué hizo la moneda?',
    'Primera ley de Newton: un cuerpo en reposo sigue en reposo si ninguna fuerza lo saca. La tarjeta salió tan rápido que casi no empujó a la moneda; la gravedad la hizo caer.',
  ),
)
exp(
  5,
  'fis',
  [1, 0],
  'exp-rebote',
  '⚽',
  'Energía potencial y cinética',
  E(
    'La pelota que rebota',
    'Una pelota|Una cinta métrica|Alguien que mire',
    '¿Desde dónde rebotará más alto?',
    ['Desde más alto', 'Desde más bajo', 'Igual'],
    'Suelta la pelota desde 50 cm y mira hasta dónde rebota.|Suéltala desde 1 m.|Suéltala desde 1,5 m.|Anota los rebotes.',
    '¿Desde dónde rebotó más alto?',
    'Arriba la pelota tiene energía potencial (mgh). Al caer se vuelve cinética. Nunca rebota a la misma altura: parte de la energía se va en calor y sonido.',
  ),
)
exp(
  3,
  'qui',
  [0, 0],
  'exp-clavo-oxido',
  '🔩',
  'Se forma un óxido',
  E(
    'El clavo en agua',
    'Tres clavos de hierro|Tres vasos|Agua|Aceite',
    '¿Qué clavo se oxidará más?',
    ['El de agua y aire', 'El cubierto de aceite', 'El seco'],
    'Pon un clavo seco en un vaso.|Otro en agua, sin cubrir todo.|Otro en agua con una capa de aceite encima.|Míralos en cinco días.',
    '¿Cuál se oxidó más?',
    'El hierro con oxígeno y agua forma óxido de hierro (Fe₂O₃): el óxido es metal + oxígeno. El aceite no deja pasar el oxígeno.',
  ),
)
exp(
  4,
  'qui',
  [1, 0],
  'exp-polar',
  '🫗',
  'Polar y no polar',
  E(
    'Agua, sal y aceite',
    'Dos vasos con agua|Sal|Aceite|Una cuchara',
    '¿Qué se mezclará con el agua?',
    ['La sal', 'El aceite', 'Los dos'],
    'Echa una cuchara de sal en un vaso y revuelve.|Echa una cuchara de aceite en el otro y revuelve.|Espera un minuto y mira.',
    '¿Qué se mezcló?',
    'La sal es iónica y el agua es polar: el agua separa sus iones y la disuelve. El aceite es covalente no polar: no se mezcla con el agua y flota.',
  ),
)
exp(
  6,
  'qui',
  [0, 0],
  'exp-hollin',
  '🕯️',
  'El carbono de la llama',
  E(
    'Hollín en una cuchara',
    'Una vela|Fósforos|Una cuchara de metal|Un adulto que ayude',
    '¿Qué quedará en la cuchara sobre la llama?',
    ['Una mancha negra', 'Agua', 'Nada'],
    'El adulto enciende la vela.|Pon la cuchara sobre la punta de la llama unos segundos.|Retírala y deja que se enfríe.|Mira la parte de abajo.',
    '¿Qué quedó en la cuchara?',
    'La cera es un hidrocarburo. Cuando no se quema completa, queda carbono puro: el hollín. Todos los compuestos orgánicos tienen carbono.',
    'Con fuego, siempre un adulto. La cuchara caliente quema.',
  ),
)
exp(
  6,
  'qui',
  [1, 0],
  'exp-vinagre-bicarbonato',
  '🫧',
  'Un ácido carboxílico en tu cocina',
  E(
    'Vinagre y bicarbonato',
    'Vinagre|Bicarbonato de sodio|Un vaso|Un plato',
    '¿Qué pasará al juntarlos?',
    ['Burbujea y suelta gas', 'Se congela', 'Nada'],
    'Pon el vaso sobre el plato.|Echa una cuchara de bicarbonato.|Echa medio vaso de vinagre.',
    '¿Qué pasó?',
    'El vinagre tiene ácido acético, un ácido carboxílico (función –COOH). Con el bicarbonato reacciona y libera CO₂: las burbujas.',
  ),
)
exp(
  6,
  'qui',
  [2, 0],
  'exp-amina-limon',
  '🐟',
  'El limón quita el olor a pescado',
  E(
    'Aminas y un ácido',
    'Un pedazo de pescado crudo|Medio limón|Dos platos',
    '¿Qué pedazo olerá menos en diez minutos?',
    ['El que tiene limón', 'El sin limón', 'Igual'],
    'Corta el pescado en dos pedazos.|Echa jugo de limón sólo en uno.|Espera diez minutos y huele los dos.',
    '¿Cuál olía menos?',
    'El olor del pescado viene de aminas, que son bases. El ácido del limón reacciona con ellas y forma sales que casi no huelen.',
    'Lávate las manos y cocina el pescado o guárdalo en frío.',
  ),
)

// ═══════ Retos para hacer (dueño, 30-12-2026: «todo haciendo») ═══════
// Cada tema de Secundaria que sólo tenía preguntas lleva un reto práctico.
const R = (g, area, en, id, emoji, nombre, consigna, pasos, papa) =>
  act(g, area, en, id, emoji, nombre, 'reto', consigna, { pasos, papa })
// ── Cosmovisiones, filosofía y psicología ──
R(
  1,
  'cos',
  [0, 0],
  'reto-observador',
  '🔍',
  'Psicólogo por un día',
  'Observa una conducta y explícala desde dos escuelas.',
  'Observa diez minutos cómo reacciona alguien de tu familia ante algo (una noticia, un juego).|Anota sólo lo que se ve: gestos, palabras, acciones.|Explícalo como conductista (qué estímulo lo provocó).|Explícalo como cognitivista (qué pudo pensar).',
  'Pide permiso a la persona y no compartas lo que anotaste.',
)
R(
  1,
  'cos',
  [1, 0],
  'reto-rueda-dimensiones',
  '🧭',
  'Mi rueda de dimensiones',
  'Evalúa tus dimensiones como persona.',
  'Dibuja un círculo con cinco partes: física, emocional, social, intelectual, espiritual.|Pinta cada parte del 1 al 10 según cómo estás.|Elige la más baja y escribe una acción para esta semana.|Escribe a qué adulto acudirías si vives violencia.',
  'Las líneas de ayuda contra la violencia son gratuitas: averigua la de tu municipio.',
)
R(
  1,
  'cos',
  [2, 0],
  'reto-inteligencias',
  '🧠',
  'Mis inteligencias',
  'Prueba las ocho inteligencias de Gardner.',
  'Haz una actividad corta de cada tipo: un cálculo, un dibujo, una canción, un ejercicio, una conversación, un diario, una planta, una lectura.|Puntúa del 1 al 5 cuánto disfrutaste cada una.|Escribe tus tres más altas.',
  'Nadie tiene una sola inteligencia: todas se pueden desarrollar.',
)
R(
  2,
  'cos',
  [0, 0],
  'reto-tiempo-pantalla',
  '📱',
  'Mi tiempo en redes',
  'Mide y decide cuánto tiempo pasas en redes.',
  'Revisa en tu celular el tiempo de pantalla de la semana.|Anota qué app usas más y cómo te sientes después.|Pon un límite diario para la semana siguiente.|Compara al final de la semana.',
  'La adolescencia es una etapa de cambios: el sueño y el descanso son importantes.',
)
R(
  2,
  'cos',
  [1, 0],
  'reto-semaforo-relacion',
  '🚦',
  'El semáforo de las relaciones',
  'Reconoce señales de una relación sana y una de riesgo.',
  'Escribe en verde tres señales de una relación sana: respeto, confianza, libertad.|En amarillo, señales de cuidado: celos, presión.|En rojo, señales de riesgo: control del celular, insultos, golpes.|Escribe a quién pedirías ayuda.',
  'Ninguna forma de amor justifica la violencia.',
)
R(
  2,
  'cos',
  [2, 0],
  'reto-memoria',
  '🧩',
  'Experimento de memoria',
  'Prueba cómo recuerda tu cerebro.',
  'Lee una lista de 15 palabras durante un minuto y tápala.|Escribe las que recuerdes.|Agrupa otra lista de 15 en categorías (frutas, animales, objetos) y repite.|Compara cuántas recordaste cada vez.',
  'Agrupar ayuda a la memoria: el cerebro organiza la información.',
)
R(
  3,
  'cos',
  [0, 0],
  'reto-proyecto-vida',
  '🎯',
  'Mi proyecto de vida',
  'Escribe tus metas a 1, 5 y 10 años.',
  'Escribe tres fortalezas y tres cosas por mejorar.|Escribe una meta para 1 año, otra para 5 y otra para 10.|Para cada meta, un primer paso concreto.|Compártelo con alguien de confianza.',
  'Una meta clara tiene un qué, un cuándo y un cómo.',
)
R(
  3,
  'cos',
  [1, 0],
  'reto-preguntas-filosofo',
  '❓',
  'Preguntas de filósofo',
  'Haz filosofía en la mesa familiar.',
  'Elige una pregunta: ¿qué es la felicidad?, ¿qué es la justicia?|Pregunta a tres personas de tu familia.|Compara sus respuestas con una idea de Oriente (Buda), de Occidente (Aristóteles) y del Abya Yala (suma qamaña).|Escribe tu propia respuesta.',
  'No hay respuestas equivocadas: se trata de dar razones.',
)
R(
  3,
  'cos',
  [2, 0],
  'reto-chakana',
  '✳️',
  'Dibuja la chakana',
  'Construye la cruz andina y sus significados.',
  'Dibuja la chakana sobre una cuadrícula.|Marca los cuatro lados: los puntos cardinales o los cuatro tiempos del año.|Escribe en el centro qué representa (el equilibrio).|Compárala con un símbolo amazónico que investigues.',
  'Pregunta en casa si conocen otros símbolos de los pueblos originarios.',
)
R(
  4,
  'cos',
  [0, 0],
  'reto-mayeutica',
  '🏛️',
  'Pregunta como Sócrates',
  'Usa la mayéutica en una conversación.',
  'Pregunta a alguien: «¿Qué es la valentía?».|Ante cada respuesta, pregunta «¿siempre?» o «¿por qué?» con un ejemplo.|Haz al menos cinco preguntas.|Anota cómo cambió su definición.',
  'Sócrates no daba respuestas: ayudaba a pensar con preguntas.',
)
R(
  4,
  'cos',
  [1, 0],
  'reto-fe-razon',
  '⚖️',
  'Fe y razón: un debate',
  'Organiza un debate respetuoso en casa.',
  'Plantea: ¿se puede conocer la verdad por la fe y por la razón a la vez?|Una persona defiende la fe, otra la razón; tú moderas.|Cada uno habla dos minutos.|Resume las ideas de Agustín y Tomás de Aquino que se parecen a las del debate.',
  'Se debate con argumentos, sin burlarse de creencias.',
)
R(
  4,
  'cos',
  [2, 0],
  'reto-pensador-latino',
  '🌎',
  'Una frase de un pensador de América',
  'Investiga y discute una idea latinoamericana.',
  'Elige un pensador: Franz Tamayo, Fausto Reinaga, José Martí o Paulo Freire.|Busca una frase suya.|Explícala con tus palabras.|Pregunta en casa si están de acuerdo y por qué.',
  'Cita siempre de dónde sacaste la frase.',
)
R(
  5,
  'cos',
  [0, 0],
  'reto-argumento',
  '🧾',
  'Detecta un argumento',
  'Encuentra premisas y conclusión en un anuncio.',
  'Busca un anuncio o un mensaje viral.|Escribe su conclusión (qué quiere que creas).|Escribe sus premisas (las razones que da).|Decide si las premisas son verdaderas y si la conclusión se sigue.',
  'Esta práctica ayuda a no caer en noticias falsas.',
)
R(
  5,
  'cos',
  [1, 0],
  'reto-tabla-verdad',
  '🔣',
  'Tablas de verdad con la familia',
  'Arma una tabla de verdad con frases de casa.',
  'p: «llueve»; q: «llevo paraguas».|Haz la tabla de p ∧ q y de p → q con V y F.|Agrega la lógica aymara: un tercer valor, «quizás».|Explica a tu familia una fila de la tabla.',
  'La lógica trivalente aymara admite lo posible, además de lo verdadero y lo falso.',
)
R(
  5,
  'cos',
  [2, 0],
  'reto-tesis-antitesis',
  '🔄',
  'Tesis, antítesis y síntesis',
  'Aplica la dialéctica a un problema de casa.',
  'Elige un desacuerdo familiar (ej.: celular en la mesa).|Escribe la tesis (una postura) y la antítesis (la contraria).|Busca juntos una síntesis que tome lo bueno de ambas.|Pruébenla una semana.',
  'La dialéctica avanza con el diálogo de posiciones opuestas.',
)
R(
  6,
  'cos',
  [0, 0],
  'reto-proyecto-comunitario',
  '🤝',
  'Un mini proyecto social',
  'Planifica una acción para tu barrio.',
  'Identifica un problema del barrio: basura, una plaza sucia, un vecino solo.|Escribe objetivo, actividades, responsables y fecha.|Invita a dos personas.|Realicen la acción y escriban qué lograron.',
  'Un proyecto pequeño bien hecho vale más que uno grande sin hacer.',
)
R(
  6,
  'cos',
  [1, 0],
  'reto-sentido',
  '✍️',
  'Carta a mi yo de 30 años',
  'Reflexiona sobre la libertad y el sentido de tu vida.',
  'Escribe una carta a ti mismo para dentro de 15 años.|Cuenta qué te da sentido hoy y qué decisiones libres tomaste.|Pregúntate qué esperas haber logrado.|Guárdala en un sobre cerrado.',
  'Frankl decía que el sentido se encuentra en lo que hacemos y amamos.',
)
R(
  6,
  'cos',
  [2, 0],
  'reto-dilema',
  '⚖️',
  'Un dilema moral',
  'Resuelve un dilema con argumentos éticos.',
  'Plantea un dilema: encuentras una billetera con dinero y el documento del dueño.|Responde desde la ética del deber, de las consecuencias y de la virtud.|Pregunta a tu familia qué harían.|Relaciónalo con la Controversia de Valladolid: ¿todos los seres humanos tienen la misma dignidad?',
  'Argumentar es dar razones, no sólo opinar.',
)
// ── Ciencias Sociales ──
R(
  1,
  'cs',
  [0, 0],
  'reto-reloj-geologico',
  '🕰️',
  'El año de la Tierra',
  'Pon la historia de la Tierra en un calendario.',
  'Imagina que la historia de la Tierra dura un año.|Los dinosaurios aparecen a mediados de diciembre.|Los humanos aparecen el 31 de diciembre a las 23:37.|Dibuja ese calendario y marca las eras.',
  'Esta comparación ayuda a entender el tiempo geológico.',
)
R(
  1,
  'cs',
  [1, 0],
  'reto-linea-humanidad',
  '🦴',
  'Línea del tiempo de la humanidad',
  'Ordena la evolución y las primeras civilizaciones.',
  'En una tira de papel larga marca: Australopithecus, Homo habilis, Homo sapiens, Neolítico, Mesopotamia, Egipto.|Dibuja un objeto de cada etapa.|Escribe qué cambió con la agricultura.',
  'Usa una escala: 1 cm = 10 000 años desde el Neolítico.',
)
R(
  1,
  'cs',
  [2, 0],
  'reto-mapa-recursos',
  '⛏️',
  'Mapa de recursos de Bolivia',
  'Dibuja dónde están los recursos naturales.',
  'Dibuja el mapa de Bolivia por departamentos.|Marca minerales, gas, bosques, agua y tierras de cultivo.|Agrega una cultura antigua en su lugar: Wankarani, Chiripa, Tiwanaku, Mojos.|Escribe qué recurso usaba cada una.',
  'Consulta un atlas o un libro de texto.',
)
R(
  2,
  'cs',
  [0, 0],
  'reto-quipu',
  '🪢',
  'Haz un quipu',
  'Registra datos como los incas.',
  'Toma una cuerda principal y cuelga cinco cuerdas.|Haz nudos para registrar un dato de tu casa (cuántos viven, cuántas gallinas, edades).|Cada nudo es una unidad; nudos más arriba, decenas.|Explica tu quipu.',
  'Los incas organizaron el Tawantinsuyo con caminos, quipus y ayllus.',
)
R(
  2,
  'cs',
  [1, 0],
  'reto-cronica-conquista',
  '📰',
  'Crónica desde dos lados',
  'Narra la conquista desde dos miradas.',
  'Escribe un párrafo de la conquista desde un español.|Escribe otro desde un indígena que vive la encomienda.|Compara las dos versiones.|Pregunta en casa cuál conocían.',
  'La historia cambia según quién la cuenta: busca fuentes de ambos lados.',
)
R(
  2,
  'cs',
  [2, 0],
  'reto-mita',
  '⛰️',
  'Las cuentas de la mita',
  'Calcula lo que significaba la mita de Potosí.',
  'Investiga cuántos meses trabajaba un mitayo y cuántas comunidades enviaban gente.|Calcula cuántos años de su vida pasaría en la mina si iba cada siete años.|Escribe una carta de un mitayo a su familia.',
  'La mita fue una de las formas de explotación más duras de la colonia.',
)
R(
  3,
  'cs',
  [0, 0],
  'reto-renacimiento',
  '🎨',
  'Un invento del islam y del Renacimiento',
  'Descubre lo que heredamos.',
  'Busca tres cosas que usamos que vienen del mundo islámico (los números, el álgebra, el azúcar…).|Busca tres del Renacimiento (la imprenta, la perspectiva…).|Arma una tabla con objeto, origen y uso actual.',
  'Muchos saberes viajaron entre culturas.',
)
R(
  3,
  'cs',
  [1, 0],
  'reto-revoluciones',
  '⚙️',
  'Antes y después de la máquina',
  'Compara la vida antes y después de la Revolución Industrial.',
  'Haz dos columnas: antes de 1750 y después de 1850.|Compara trabajo, transporte, ciudades y derechos.|Agrega qué ideas de la Revolución Francesa siguen en nuestra Constitución.',
  'Libertad, igualdad y fraternidad inspiraron muchas constituciones.',
)
R(
  3,
  'cs',
  [2, 0],
  'reto-republiqueta',
  '🗺️',
  'Mapa de las republiquetas',
  'Ubica las guerrillas de la independencia.',
  'Dibuja el territorio de Charcas.|Marca las republiquetas: La Laguna (Padilla y Azurduy), Ayopaya, Larecaja…|Escribe el nombre de una mujer que luchó en cada zona que encuentres.',
  'Juana Azurduy, Bartolina Sisa y muchas otras mujeres fueron protagonistas.',
)
R(
  4,
  'cs',
  [0, 0],
  'reto-presidentes',
  '🏛️',
  'Los primeros gobiernos',
  'Arma fichas de los primeros presidentes.',
  'Haz fichas de Bolívar, Sucre y Santa Cruz.|Escribe en cada una: años de gobierno y una obra.|Escribe por qué la Confederación Perú-Boliviana duró poco.',
  'Organiza las fichas en orden cronológico.',
)
R(
  4,
  'cs',
  [1, 0],
  'reto-litoral',
  '🌊',
  'El litoral que perdimos',
  'Calcula y dibuja la pérdida del Litoral.',
  'Busca la extensión del Litoral perdido en 1879-1884 (unos 120 000 km²).|Compárala con tu departamento.|Dibuja el mapa antes y después.|Escribe qué relación tuvo la plata y el salitre con esa guerra.',
  'Usa datos de un libro de texto o fuente oficial.',
)
R(
  4,
  'cs',
  [2, 0],
  'reto-mujeres-historia',
  '👩',
  'Mujeres de la historia de Bolivia',
  'Haz una galería de mujeres.',
  'Elige tres mujeres: Bartolina Sisa, Juana Azurduy, Adela Zamudio, Domitila Chungara.|Escribe una ficha de cada una.|Agrega un artículo de la Ley de la Madre Tierra que te parezca importante.',
  'Compara qué derechos no tenían ellas y hoy sí existen.',
)
R(
  4,
  'cs',
  [2, 1],
  'reto-red-apoyo',
  '🛡️',
  'Mi red de apoyo',
  'Prepara un plan contra la violencia de género.',
  'Escribe tres señales de violencia: control, aislamiento, insultos, golpes.|Escribe tres personas e instituciones a las que se puede pedir ayuda (FELCV, SLIM, Defensoría).|Averigua sus números en tu municipio.|Guárdalos en tu celular.',
  'Hablar del tema en familia previene. Si alguien está en peligro, llama al número de emergencias.',
)
R(
  5,
  'cs',
  [0, 0],
  'reto-fuentes',
  '🔎',
  'Historia crítica: compara fuentes',
  'Contrasta dos relatos de un mismo hecho del siglo XIX.',
  'Elige un hecho: la guerra civil de Estados Unidos o la industrialización inglesa.|Busca dos textos de autores distintos.|Escribe en qué coinciden y en qué no.|Decide cuál es más confiable y por qué.',
  'Revisa quién escribió, cuándo y para qué.',
)
R(
  5,
  'cs',
  [1, 0],
  'reto-crisis-29',
  '📉',
  'La crisis de 1929 en números',
  'Grafica la crisis económica.',
  'Busca el desempleo de Estados Unidos en 1929 y en 1933.|Haz un gráfico de barras.|Escribe cómo afectó a Bolivia la caída del precio del estaño.|Relaciónalo con el auge del fascismo.',
  'Usa fuentes confiables y cita los datos.',
)
R(
  5,
  'cs',
  [2, 0],
  'reto-chaco-carta',
  '✉️',
  'Carta desde el Chaco',
  'Escribe como un soldado de la Guerra del Chaco.',
  'Investiga cómo era la vida en el frente: sed, calor, distancia.|Escribe una carta de un soldado a su familia.|Pregunta en casa si algún bisabuelo fue al Chaco.|Agrega qué cambió en Bolivia después de la guerra.',
  'Muchas familias tienen recuerdos de la guerra: escúchalos.',
)
R(
  6,
  'cs',
  [0, 0],
  'reto-guerra-fria',
  '🧱',
  'Dos bloques en un mapa',
  'Pinta el mundo de la Guerra Fría.',
  'Dibuja o imprime un mapamundi.|Pinta de un color los países del bloque capitalista y de otro los del socialista.|Marca el Muro de Berlín y la crisis de los misiles.|Escribe cómo influyó en América Latina.',
  'Cita las fuentes que uses.',
)
R(
  6,
  'cs',
  [1, 0],
  'reto-entrevista-52',
  '🎙️',
  'Entrevista sobre la Revolución de 1952',
  'Recoge la memoria de tu familia.',
  'Prepara cinco preguntas sobre el voto universal, la reforma agraria y las minas.|Entrevista a un mayor de tu familia o barrio.|Graba o anota sus respuestas con su permiso.|Escribe un resumen de una página.',
  'Respeta lo que la persona no quiera contar.',
)
R(
  6,
  'cs',
  [2, 0],
  'reto-integracion',
  '🌐',
  'Bolivia en el mundo',
  'Investiga los organismos de integración.',
  'Haz una tabla: CAN, Mercosur, ONU, OEA.|Escribe qué hace cada uno y qué gana Bolivia.|Escribe un mensaje contra la discriminación para tu colegio.',
  'La interculturalidad empieza por respetar al otro.',
)
// ── Inglés ──
R(
  1,
  'ing',
  [1, 0],
  'reto-family-tree',
  '👪',
  'My family tree',
  'Presenta a tu familia en inglés.',
  'Dibuja tu árbol familiar.|Escribe: «This is my mother. She is 40 years old».|Describe la ropa típica de una persona: «She is wearing a pollera».|Preséntalo en voz alta.',
  'Practica los números al decir las edades.',
)
R(
  1,
  'ing',
  [2, 0],
  'reto-routine-video',
  '🎥',
  'My routine',
  'Cuenta tu rutina en inglés.',
  'Escribe seis frases de tu día: «I get up at 6», «I have breakfast»…|Practícalas en voz alta.|Grábate en audio o léelas a tu familia.|Canta una canción sencilla en inglés.',
  'Usa los conectores first, then, after that.',
)
R(
  2,
  'ing',
  [0, 0],
  'reto-carnival',
  '🎭',
  'Carnival in Bolivia',
  'Describe el carnaval en inglés.',
  'Escribe cinco frases sobre el carnaval de tu región: «People dance…».|Agrega dos sobre tu colegio y una sobre trabajo comunitario.|Léelas a alguien.',
  'Usa el presente simple: people dance, we eat.',
)
R(
  2,
  'ing',
  [2, 0],
  'reto-emotions',
  '😀',
  'How do you feel?',
  'Practica emociones y deportes en inglés.',
  'Pregunta a tres personas: «How do you feel today?».|Anota sus respuestas: happy, tired, sad, excited.|Pregunta: «What sport do you like?».|Haz una tabla con los resultados.',
  'Responder en una palabra está bien al principio.',
)
R(
  3,
  'ing',
  [0, 0],
  'reto-life-story',
  '📜',
  'A life story',
  'Escribe la historia de vida de un familiar.',
  'Entrevista a un familiar mayor en español.|Escribe cinco frases en inglés con was/were: «He was a farmer».|Agrega dónde vivía y qué hacía.|Léela en voz alta.',
  'Was con I/he/she/it; were con you/we/they.',
)
R(
  3,
  'ing',
  [1, 0],
  'reto-vacation',
  '🏖️',
  'My vacation',
  'Describe tus vacaciones y habilidades.',
  'Escribe cinco frases: «I can swim», «The lake is beautiful».|Usa tres adjetivos: big, cold, amazing.|Dibuja un lugar de vacaciones.|Preséntalo a tu familia.',
  'Can + verbo sin to: I can ride a bike.',
)
R(
  4,
  'ing',
  [1, 0],
  'reto-trip-brochure',
  '🧭',
  'A brochure of Bolivia',
  'Haz un folleto turístico en inglés.',
  'Elige un lugar: Salar de Uyuni, Lago Titicaca, Samaipata.|Escribe: dónde está, qué se puede hacer, cómo llegar.|Agrega dibujos.|Explícaselo a alguien como si fuera turista.',
  'Usa there is / there are.',
)
R(
  4,
  'ing',
  [2, 0],
  'reto-doctor',
  '🩺',
  'At the doctor',
  'Actúa una consulta médica en inglés.',
  'Uno es doctor y otro paciente.|Paciente: «I have a headache». Doctor: «You should rest».|Practiquen cinco problemas: stomachache, fever, cough…|Cambien de papel.',
  'Should sirve para dar consejos.',
)
R(
  5,
  'ing',
  [0, 0],
  'reto-hero-card',
  '🦸',
  'A Bolivian hero',
  'Haz una ficha de un personaje boliviano en inglés.',
  'Elige un personaje y su trabajo.|Escribe: «She was a teacher. She helped…».|Agrega tres trabajos que te gustarían: «I would like to be a…».|Preséntalo.',
  'Busca datos en español y escríbelos en inglés sencillo.',
)
R(
  5,
  'ing',
  [2, 0],
  'reto-safety-rules',
  '🔐',
  'Internet safety rules',
  'Escribe reglas de seguridad digital en inglés.',
  'Escribe cinco reglas: «Don’t share your password».|Agrega qué hacer ante el ciberacoso: «Tell an adult».|Haz un afiche y pégalo junto a la computadora.',
  'El imperativo negativo usa Don’t + verbo.',
)
R(
  6,
  'ing',
  [0, 0],
  'reto-will-plans',
  '🔮',
  'My plans',
  'Escribe tus planes con will.',
  'Escribe cinco planes para después del colegio: «I will study…».|Escribe tres acciones por el ambiente: «I will recycle».|Léelos a tu familia y pregúntales sus planes.',
  'Will + verbo para planes y predicciones.',
)
R(
  6,
  'ing',
  [1, 0],
  'reto-if-recipe',
  '🍳',
  'If you heat water…',
  'Explica cómo se hace algo con condicionales.',
  'Elige una receta sencilla.|Escribe los pasos en inglés: «First, boil the water».|Agrega tres condicionales: «If you heat water, it boils».|Hazla con tu familia leyendo los pasos.',
  'Zero conditional: if + presente, presente.',
)
R(
  6,
  'ing',
  [2, 0],
  'reto-translate',
  '🔁',
  'Translate a short text',
  'Traduce un texto sobre un personaje boliviano.',
  'Elige un párrafo corto en español sobre un personaje boliviano.|Tradúcelo al inglés sin traductor automático.|Después compáralo con uno y corrige.|Anota tres palabras nuevas.',
  'Traducir es entender el sentido, no palabra por palabra.',
)
// ── Lenguaje ──
R(
  1,
  'lyc',
  [1, 0],
  'reto-tradicion-oral',
  '📣',
  'Recopila un relato oral',
  'Rescata una leyenda de tu familia.',
  'Pide a un mayor que te cuente una leyenda, mito o cuento de su comunidad.|Grábalo con su permiso o toma notas.|Escríbelo respetando sus palabras.|Agrega de qué región y época es.',
  'Si lo cuenta en un idioma originario, escribe también la versión original.',
)
R(
  2,
  'lyc',
  [0, 0],
  'reto-analiza-oracion',
  '🧩',
  'Analiza oraciones de casa',
  'Encuentra sujeto y predicado en frases reales.',
  'Escribe cinco frases que escuchaste hoy en casa.|Subraya el sujeto y el predicado.|Marca el núcleo de cada uno.|Indica el género y el número de los sustantivos.',
  'Pregunta «¿quién?» al verbo para hallar el sujeto.',
)
R(
  2,
  'lyc',
  [0, 1],
  'reto-tildes-carteles',
  '✏️',
  'Corrige los carteles',
  'Busca errores de tilde en la calle o en redes.',
  'Fotografía o copia cinco carteles o publicaciones.|Revisa las tildes: aguda, grave, esdrújula.|Corrígelas y explica la regla.|Busca dos siglas y un acrónimo y escribe su significado.',
  'Las siglas no llevan tilde ni plural con s.',
)
R(
  2,
  'lyc',
  [1, 1],
  'reto-diacritica',
  '🎯',
  'Tilde diacrítica en mensajes',
  'Escribe mensajes que cambien de sentido con la tilde.',
  'Escribe pares: tú/tu, él/el, sé/se, más/mas, sí/si.|Haz una oración con cada uno.|Escribe un par de homófonas (hola/ola) y uno de homógrafas.|Envía un mensaje correcto a un familiar.',
  'La tilde diacrítica distingue palabras que se escriben igual.',
)
R(
  3,
  'lyc',
  [0, 0],
  'reto-verbos-receta',
  '🍲',
  'Los verbos de una receta',
  'Analiza los verbos de una receta familiar.',
  'Escribe una receta de tu casa.|Subraya los verbos.|Indica tiempo, modo y persona de cada uno.|Encuentra un enclítico (mézclalo) y un adverbio (despacio).',
  'Las recetas usan mucho el modo imperativo.',
)
R(
  4,
  'lyc',
  [0, 1],
  'reto-solicitud',
  '📝',
  'Escribe una solicitud real',
  'Redacta un documento de la vida social.',
  'Elige algo que necesites pedir (permiso, certificado).|Escribe la solicitud: lugar y fecha, destinatario, saludo, cuerpo, despedida, firma.|Haz también tu hoja de vida de una página.|Pide a un adulto que las revise.',
  'Usa un lenguaje formal y claro.',
)
R(
  4,
  'lyc',
  [1, 0],
  'reto-teatro-casa',
  '🎭',
  'Teatro en casa',
  'Representa una escena corta.',
  'Escribe una escena de una página con dos personajes y acotaciones.|Repartan los papeles en la familia.|Ensáyenla y represéntenla.|Di si es tragedia, comedia o drama.',
  'Las acotaciones van entre paréntesis y explican cómo actuar.',
)
R(
  5,
  'lyc',
  [0, 0],
  'reto-microcuento',
  '✒️',
  'Un microcuento de vanguardia',
  'Escribe como en el boom y las vanguardias.',
  'Lee un cuento corto de un autor del boom (Cortázar, García Márquez) o boliviano.|Escribe un microcuento de 100 palabras con un final sorpresivo.|Léelo en voz alta en casa.',
  'El boom mezcló lo real con lo fantástico.',
)
R(
  5,
  'lyc',
  [1, 0],
  'reto-critica-cine',
  '🎬',
  'Crítica de una película boliviana',
  'Mira y comenta cine boliviano.',
  'Mira una película boliviana con tu familia.|Escribe una crítica: argumento, personajes, mensaje, opinión.|Agrega su director y año.',
  'Puedes buscar películas de Jorge Sanjinés u otros directores.',
)
R(
  5,
  'lyc',
  [2, 0],
  'reto-mini-investigacion',
  '🔬',
  'Una mini investigación',
  'Haz el perfil de una investigación sobre tu barrio.',
  'Elige una pregunta: ¿cuánta basura produce una familia?|Escribe objetivo, hipótesis y método.|Recoge datos de tres casas.|Escribe una conclusión y dos referencias bibliográficas.',
  'Toda investigación empieza con una pregunta clara.',
)
R(
  6,
  'lyc',
  [0, 0],
  'reto-variaciones',
  '🗣️',
  'Así hablamos',
  'Registra variaciones de la lengua en tu familia.',
  'Anota diez palabras o expresiones de tu familia o región (ej.: «nomás», «ch’uspa»).|Escribe su significado y de qué idioma vienen.|Compara cómo se dicen en otra región.',
  'Las variaciones son parte de nuestra identidad lingüística.',
)
R(
  6,
  'lyc',
  [0, 1],
  'reto-concordancia',
  '🔧',
  'Corrige vicios de concordancia',
  'Encuentra errores en textos reales.',
  'Busca cinco frases con errores en noticias, carteles o redes (ej.: «hubieron problemas»).|Corrígelas.|Explica la regla.|Escribe bien el nombre de tres instituciones.',
  '«Haber» impersonal va siempre en singular: hubo problemas.',
)
R(
  6,
  'lyc',
  [1, 0],
  'reto-apa',
  '📚',
  'Referencias en APA',
  'Cita bien tus fuentes.',
  'Elige tres fuentes: un libro, un artículo web y un video.|Escribe la referencia de cada uno en APA (7.ª edición).|Escribe una cita textual corta con su referencia en el texto.',
  'Autor (año). Título. Editorial.',
)
R(
  6,
  'lyc',
  [1, 1],
  'reto-extranjerismos',
  '🌐',
  'Cazador de extranjerismos',
  'Busca palabras de otros idiomas.',
  'Anota diez palabras de otros idiomas que uses (delivery, chat, wifi).|Busca su equivalente en español si existe.|Indica cuáles son préstamos ya aceptados.|Escribe un mensaje sin extranjerismos innecesarios.',
  'La RAE recomienda usar el equivalente en español cuando existe.',
)
// ── Matemática ──
R(
  3,
  'mat',
  [0, 1],
  'reto-cuadrado-binomio',
  '🟩',
  'El cuadrado del binomio con papel',
  'Comprueba (a + b)² con recortes.',
  'Recorta un cuadrado de lado a = 5 cm y otro de lado b = 3 cm.|Recorta dos rectángulos de 5 × 3 cm.|Arma con las cuatro piezas un cuadrado de lado 8 cm.|Verifica: 25 + 15 + 15 + 9 = 64.',
  'Así se ve que (a + b)² = a² + 2ab + b².',
)
R(
  4,
  'mat',
  [0, 1],
  'reto-giro-complejo',
  '🔄',
  'Multiplicar por i es girar',
  'Comprueba en papel cuadriculado.',
  'Dibuja ejes: real (horizontal) e imaginario (vertical).|Marca el punto 3 + 2i.|Multiplícalo por i: obtienes −2 + 3i. Márcalo.|Repite dos veces y mira el giro de 90°.',
  'i² = −1: dos giros de 90° llevan al opuesto.',
)
R(
  4,
  'mat',
  [1, 1],
  'reto-papel-doblado',
  '📄',
  'Crecimiento exponencial con papel',
  'Dobla un papel y mide.',
  'Dobla una hoja por la mitad y cuenta las capas: 2.|Sigue doblando y anota: 4, 8, 16…|Escribe la fórmula: capas = 2ⁿ.|Calcula con logaritmos cuántos dobleces darían 1000 capas.',
  'log₂ 1000 ≈ 10: con diez dobleces habría más de mil capas.',
)
// ── Técnica Tecnológica ──
R(
  1,
  'tec',
  [1, 0],
  'reto-palanca',
  '🪚',
  'Una palanca casera',
  'Construye una máquina simple.',
  'Pon un lápiz debajo de una regla: es el punto de apoyo.|Pon una moneda en un extremo y empuja el otro.|Mueve el lápiz más cerca y más lejos de la moneda.|Anota cuándo cuesta menos levantarla.',
  'Cuanto más lejos del apoyo empujas, menos fuerza necesitas.',
)
R(
  1,
  'tec',
  [2, 0],
  'reto-plano-cuarto',
  '📐',
  'El plano de mi cuarto a escala',
  'Dibuja tu cuarto con escala.',
  'Mide tu cuarto y sus muebles con una cinta.|Elige una escala: 1:50 (1 cm = 50 cm).|Dibuja el plano con regla.|Rotula con letra técnica el nombre de cada mueble.',
  'Escribe la escala debajo del plano.',
)
R(
  2,
  'tec',
  [0, 0],
  'reto-contrasena',
  '🔑',
  'Contraseñas seguras',
  'Revisa la seguridad de tus cuentas.',
  'Revisa si tus contraseñas tienen más de 12 caracteres, mayúsculas, números y símbolos.|Cambia la más débil.|Activa la verificación en dos pasos en una cuenta.|Enseña a un familiar a hacerlo.',
  'Nunca compartas tus contraseñas.',
)
R(
  2,
  'tec',
  [1, 0],
  'reto-factura',
  '🧾',
  'Lee una factura',
  'Aprende a leer una factura y el NIT.',
  'Pide una factura de una compra de la familia.|Ubica el NIT del vendedor, el código de control o QR y el importe.|Calcula el 13 % de IVA incluido.|Explica por qué pedir factura ayuda al país.',
  'Los impuestos financian escuelas, salud y caminos.',
)
R(
  3,
  'tec',
  [0, 0],
  'reto-economia-plural',
  '🏪',
  'La economía de mi barrio',
  'Clasifica las unidades económicas.',
  'Haz una lista de diez negocios o actividades de tu barrio.|Clasifícalas: estatal, privada, comunitaria, social cooperativa.|Indica el sector: primario, secundario o terciario.',
  'La Constitución reconoce la economía plural.',
)
R(
  3,
  'tec',
  [1, 0],
  'reto-producto-region',
  '📦',
  'Un producto de mi región',
  'Diseña la etiqueta de un producto regional.',
  'Elige un producto de tu región: quinua, café, castaña, cerámica.|Diseña su etiqueta: nombre, origen, valor nutritivo o uso.|Escribe cómo se podría vender más.',
  'Darle valor agregado a un producto crea empleo.',
)
// ── Valores ──
R(
  1,
  'val',
  [0, 0],
  'reto-lugar-sagrado',
  '⛰️',
  'Un lugar sagrado',
  'Investiga un lugar sagrado de Bolivia.',
  'Elige un lugar: Tiwanaku, la Isla del Sol, Copacabana u otro.|Pregunta en casa qué significa para distintas creencias.|Haz una ficha con foto o dibujo.',
  'Respeta todas las espiritualidades.',
)
R(
  1,
  'val',
  [1, 0],
  'reto-valor-semana',
  '💎',
  'Un valor por semana',
  'Practica un valor y registra.',
  'Elige un valor: respeto, solidaridad, responsabilidad.|Escribe tres acciones concretas para la semana.|Cada noche anota si lo cumpliste.|Escribe un antivalor que quieras evitar.',
  'Los valores se demuestran con acciones.',
)
R(
  1,
  'val',
  [2, 0],
  'reto-huella-digital',
  '👣',
  'Mi huella digital',
  'Revisa lo que hay de ti en internet.',
  'Busca tu nombre en internet con un adulto.|Revisa qué fotos y datos tuyos son públicos.|Borra o haz privado lo que no quieras mostrar.|Escribe qué harías ante ciberacoso.',
  'Ante el ciberacoso: no respondas, guarda pruebas y avisa a un adulto.',
)
R(
  2,
  'val',
  [0, 0],
  'reto-publicidad',
  '📺',
  'Desarma un anuncio',
  'Analiza cómo te vende la publicidad.',
  'Elige un anuncio.|Escribe qué emoción usa y qué promete.|Decide si de verdad necesitas el producto.|Escribe tres cosas que te gustan de ti y que no se compran.',
  'La autoestima no depende de lo que tenemos.',
)
R(
  2,
  'val',
  [1, 0],
  'reto-saber-abuelos',
  '👵',
  'Lo que saben los abuelos',
  'Aprende algo de una persona mayor.',
  'Pide a un abuelo que te enseñe algo: una receta, un juego, una canción.|Aprende a hacerlo.|Escribe por qué es importante respetar a los mayores.|Agrega qué significa que Bolivia sea un Estado laico.',
  'El Estado laico respeta todas las creencias sin imponer ninguna.',
)
R(
  2,
  'val',
  [2, 0],
  'reto-fiesta-sincretismo',
  '🎊',
  'Sincretismo en una fiesta',
  'Encuentra la mezcla de creencias en una fiesta.',
  'Elige una fiesta: Gran Poder, Urkupiña, Carnaval de Oruro.|Anota qué elementos son andinos y cuáles cristianos.|Escribe qué vocación te atrae y si se relaciona con alguna tradición.',
  'El sincretismo es la mezcla de creencias distintas.',
)
R(
  3,
  'val',
  [0, 0],
  'reto-calendario-agricola',
  '🌾',
  'El calendario agrícola andino',
  'Arma el calendario de siembra y cosecha.',
  'Dibuja un círculo con los 12 meses.|Marca la siembra, la cosecha y las fiestas que van con ellas.|Pregunta en casa qué se siembra en tu región y cuándo.',
  'El Año Nuevo Andino Amazónico es el 21 de junio.',
)
R(
  3,
  'val',
  [1, 0],
  'reto-talentos',
  '🌟',
  'Mis talentos',
  'Descubre tus talentos con ayuda de otros.',
  'Pregunta a tres personas qué te sale bien.|Escribe tus talentos.|Busca dos carreras u oficios donde los usarías.|Habla con alguien que trabaje en uno de ellos.',
  'La vocación une lo que te gusta y lo que sabes hacer.',
)
R(
  3,
  'val',
  [2, 0],
  'reto-asertivo',
  '💬',
  'Mensajes asertivos',
  'Practica decir lo que sientes sin herir.',
  'Elige una situación que te molesta en casa.|Escribe un mensaje «yo»: «Me siento… cuando… y me gustaría…».|Díselo a la persona con calma.|Escribe cómo reaccionó.',
  'Asertivo no es agresivo ni pasivo.',
)
R(
  4,
  'val',
  [0, 0],
  'reto-derechos-caso',
  '📕',
  'Un caso con el Código Niña, Niño y Adolescente',
  'Aplica la ley a un caso.',
  'Lee un artículo del Código Niña, Niño y Adolescente sobre un derecho.|Inventa un caso donde se cumple y otro donde no.|Escribe qué institución ayuda (Defensoría de la Niñez).',
  'Conocer tus derechos te ayuda a defenderlos.',
)
R(
  4,
  'val',
  [1, 0],
  'reto-mitos-creacion',
  '🌅',
  'Mitos de la creación',
  'Compara mitos de distintas culturas.',
  'Busca tres mitos de la creación: andino (Wiracocha), guaraní y bíblico.|Haz una tabla de semejanzas y diferencias.|Comenta en casa qué valores comparten.',
  'El diálogo interreligioso busca lo común con respeto.',
)
R(
  4,
  'val',
  [2, 0],
  'reto-meditacion',
  '🧘',
  'Una práctica de Oriente',
  'Prueba cinco minutos de atención plena.',
  'Siéntate cómodo y cierra los ojos.|Cuenta diez respiraciones lentas.|Si te distraes, vuelve a contar.|Escribe cómo te sentiste y qué religión de Oriente usa prácticas así.',
  'El budismo y el taoísmo valoran la calma y la atención.',
)
R(
  5,
  'val',
  [0, 0],
  'reto-tabla-religiones',
  '📊',
  'Las grandes religiones',
  'Compara cuatro religiones.',
  'Haz una tabla: hinduismo, budismo, judaísmo, islam.|Escribe su origen, libro sagrado y una enseñanza.|Encuentra una enseñanza común a todas.',
  'Respeta todas las creencias.',
)
R(
  5,
  'val',
  [1, 0],
  'reto-primeras-comunidades',
  '📖',
  'Las primeras comunidades cristianas',
  'Investiga cómo vivían.',
  'Investiga cómo se organizaban las primeras comunidades cristianas.|Escribe tres prácticas: compartir bienes, ayudar a los pobres, reunirse.|Compáralas con una práctica comunitaria andina como el ayni.',
  'Busca semejanzas entre culturas con respeto.',
)
R(
  5,
  'val',
  [2, 0],
  'reto-fiesta-patronal',
  '🎺',
  'La fiesta patronal de mi barrio',
  'Investiga la religiosidad popular cerca de ti.',
  'Averigua la fiesta patronal de tu barrio o pueblo.|Pregunta qué advocación se celebra y cómo se organiza (pasantes, preste).|Escribe cómo une a la comunidad.',
  'Pregunta con respeto a quienes participan.',
)
R(
  6,
  'val',
  [0, 0],
  'reto-etica-trabajo',
  '💼',
  'Ética en el trabajo',
  'Entrevista a alguien sobre la ética de su profesión.',
  'Entrevista a un trabajador: ¿qué es lo correcto en tu trabajo?|Pregunta por un dilema que haya vivido.|Escribe un código de ética de cinco puntos para la profesión que te interesa.',
  'Agrega qué pasó con la evangelización en el Abya Yala y qué ética la acompañó o no.',
)
R(
  6,
  'val',
  [1, 0],
  'reto-carrera',
  '🎓',
  'Explora una carrera',
  'Investiga una carrera que te interese.',
  'Elige una carrera u oficio.|Averigua dónde se estudia, cuánto dura y qué materias tiene.|Habla con alguien que la ejerza.|Escribe tu proyecto de vida en cinco pasos.',
  'También hay carreras técnicas cortas e institutos.',
)
R(
  6,
  'val',
  [2, 0],
  'reto-decir-no',
  '✋',
  'Sé decir que no',
  'Practica cómo rechazar alcohol y drogas.',
  'Escribe tres formas de decir no: «No, gracias, no tomo», «Me tengo que ir».|Practícalas con alguien de confianza en un juego de roles.|Escribe a quién pedirías ayuda si un amigo tiene problemas.',
  'La presión del grupo es fuerte: practicar ayuda a resistirla.',
)

export const JUEGOS_PRACTICA_SEC = lista.map((x) => x.juego)
export const PRACTICA_SEC = {}
for (const { juego, en } of lista) {
  const g = (PRACTICA_SEC[juego.grado] ??= {})
  ;(g[juego.area] ??= []).push([en[0], en[1], ['ciencia', juego.id]])
}
