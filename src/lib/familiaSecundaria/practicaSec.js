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

export const JUEGOS_PRACTICA_SEC = lista.map((x) => x.juego)
export const PRACTICA_SEC = {}
for (const { juego, en } of lista) {
  const g = (PRACTICA_SEC[juego.grado] ??= {})
  ;(g[juego.area] ??= []).push([en[0], en[1], ['ciencia', juego.id]])
}
