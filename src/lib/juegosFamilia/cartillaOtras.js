/**
 * La cartilla de Inglés (ing) y de Valores, espiritualidades y religiones (val),
 * 1.° a 6.° de Primaria (plan SZrj9jA92GR7nicALkkXLL). Temas de los Planes y
 * Programas 2023 (RM 1040/2022); estas materias tienen pocas horas, así que
 * va un tema por trimestre. Juegos en porGrado/cienciaN.js.
 *
 * Valores reusa «¿Cómo se siente?» de Lenguaje (ya existía): suma a su
 * aprendizaje como siempre.
 */
const temas = (g, tris) =>
  tris.map((tri) =>
    tri.map(([titulo, sub, ids]) => ({
      titulo,
      sub,
      juegos: ids.map((id) => (Array.isArray(id) ? id : ['ciencia', `${id}-${g}`])),
    })),
  )

export const CARTILLA_OTRAS = {
  1: {
    art: temas(1, [
      [['Trazo, punto y línea', 'Trazo, punto y línea, dibujo de la familia', ['sigue-linea']]],
      [['Colores y simetría', 'Líneas, colores, simetría', ['pinta-dedo', 'espejo']]],
      [['Modelado', 'Plastilina, reciclaje, recortado', ['plastilina']]],
    ]),
    ef: temas(1, [
      [
        [
          'Juegos tradicionales y gimnasia',
          'Juegos de los abuelos, equilibrio',
          ['juegos-abuelos', 'equilibrio'],
        ],
      ],
      [
        [
          'Mini atletismo y comer bien',
          'Mini atletismo, mini básquet, mini vóley, alimentación',
          ['carrera', 'come-bien'],
        ],
      ],
      [['Ajedrez y deportes', 'Fútbol, tenis de mesa, natación, ajedrez', ['ajedrez']]],
    ]),
    mus: temas(1, [
      [
        [
          'Sonidos, el himno y rondas',
          'Respiración, Himno Nacional, sonidos de la naturaleza',
          ['que-suena', 'himno'],
        ],
      ],
      [['Juegos rítmicos', 'Ritmos con el cuerpo, instrumentos reciclados', ['repite', 'maraca']]],
      [['Orquesta rítmica', 'Orquesta rítmica y coro', ['orquesta']]],
    ]),
    tec: temas(1, [
      [['Herramientas y su cuidado', 'Herramientas, origami, aparatos del contexto', ['segura']]],
      [['Herramientas de la chacra y la cocina', 'Herramientas del contexto', ['herramientas']]],
      [
        [
          'La computadora',
          'Partes de la computadora, programas sencillos',
          ['arma-compu', 'lleva-kusi'],
        ],
      ],
    ]),
    ing: temas(1, [
      [
        [
          'Saludos, números y colores',
          'Hello, números del 1 al 20, colores',
          ['hello-kusi', 'count', 'colores'],
        ],
      ],
      [
        [
          'Órdenes, familia y útiles',
          'Stand up, sit down; la familia; útiles escolares',
          ['simon', 'familia', 'utiles'],
        ],
      ],
      [
        [
          'El cuerpo, las frutas y los animales',
          'Partes del cuerpo, frutas y animales',
          ['touch-nose', 'canasta-frutas', 'animals'],
        ],
      ],
    ]),
    val: temas(1, [
      [
        [
          'Respeto y emociones',
          'Respeto, emociones, mitos y costumbres',
          [['cyl-1-co-f0', 'co-siente'], 'respetuoso'],
        ],
      ],
      [['Reciprocidad e identidad', 'Reciprocidad, creencias e identidad', ['hoy-por-ti']]],
      [
        [
          'Inclusión y lugares seguros',
          'Inclusión, amistad, autoestima, lugares seguros e inseguros',
          ['todos-jugamos', 'seguro-inseguro'],
        ],
      ],
    ]),
  },
  2: {
    art: temas(2, [
      [['Diseños de los pueblos', 'Paisajes, figuras, diseños de los pueblos', ['aguayo']]],
      [['Caligrafía y pintura', 'Caligrafía, técnicas de pintura', ['repasa-letra']]],
      [['Origami y modelado', 'Modelado, origami, tejido con fibras', ['barquito']]],
    ]),
    ef: temas(2, [
      [
        [
          'Juegos tradicionales y gimnasia',
          'Juegos de los abuelos, equilibrio',
          ['juegos-abuelos', 'equilibrio'],
        ],
      ],
      [
        [
          'Mini atletismo y comer bien',
          'Mini atletismo, mini básquet, mini vóley, alimentación',
          ['carrera', 'come-bien'],
        ],
      ],
      [['Ajedrez y deportes', 'Fútbol, tenis de mesa, natación, ajedrez', ['ajedrez']]],
    ]),
    mus: temas(2, [
      [['Fuerte y suave', 'Sonidos fuertes y suaves, largos y cortos', ['fuerte-suave']]],
      [['Figuras rítmicas', 'Redonda, blanca, negra; ritmos', ['figuras', 'repite']]],
      [['El pentagrama y la danza', 'Pentagrama y claves, danza libre', ['pon-nota', 'baila']]],
    ]),
    tec: temas(2, [
      [['Tecnologías propias', 'Tecnologías de las naciones y pueblos', ['inventos']]],
      [['El robot', 'Dibujo de un robot, procesador de textos', ['arma-robot']]],
      [['Navegar seguros', 'Navegadores, videollamadas, seguridad', ['internet']]],
    ]),
    ing: temas(2, [
      [['Me presento', 'Presentarse, comidas, números hasta 30', ['my-name', 'food', 'count']]],
      [
        [
          'El abecedario, figuras y animales',
          'Letras en inglés, figuras, animales',
          ['spell', 'shapes', 'farm-jungle'],
        ],
      ],
      [['A y an, acciones', 'Artículos a y an, verbos de acción', ['a-an', 'run-jump']]],
    ]),
    val: temas(2, [
      [
        [
          'Equidad y la Madre Tierra',
          'Equidad entre hombre y mujer; agua, tierra, fuego y aire',
          ['en-casa', 'elementos'],
        ],
      ],
      [
        [
          'Diversidad cultural',
          'Diversidad cultural, lugares sagrados, ritualidades',
          ['distintos'],
        ],
      ],
      [
        [
          'Convivencia y la ira',
          'Convivencia, manejar el enojo',
          ['enojo', ['cyl-2-co-f0', 'co-siente']],
        ],
      ],
    ]),
  },
  3: {
    art: temas(3, [
      [['Luz y sombra', 'Contorno, silueta, luz y sombra', ['sombra']]],
      [['Colores primarios y secundarios', 'Escuadras y compás, mezcla de colores', ['mezcla']]],
      [['Collage y reciclaje', 'Escultura con papel, collage, reciclaje', ['collage']]],
    ]),
    ef: temas(3, [
      [
        [
          'Juegos tradicionales y gimnasia',
          'Juegos de los abuelos, equilibrio',
          ['juegos-abuelos', 'equilibrio'],
        ],
      ],
      [
        [
          'Mini atletismo y comer bien',
          'Mini atletismo, mini básquet, mini vóley, alimentación',
          ['carrera', 'come-bien'],
        ],
      ],
      [['Ajedrez y deportes', 'Fútbol, tenis de mesa, natación, ajedrez', ['ajedrez']]],
    ]),
    mus: temas(3, [
      [['Agudo y grave', 'Voz, cualidades del sonido', ['agudo-grave']]],
      [['Instrumentos de viento', 'Instrumentos de viento de mi región', ['viento']]],
      [['Danzas tradicionales', 'Notas y figuras, danzas tradicionales', ['danzas']]],
    ]),
    tec: temas(3, [
      [['Tecnologías propias', 'Tecnologías de las naciones y pueblos', ['inventos']]],
      [['Robots y programas', 'El robot, programar caminos', ['arma-robot', 'camino']]],
      [['Navegar seguros', 'Navegadores, videollamadas, seguridad', ['internet']]],
    ]),
    ing: temas(3, [
      [
        [
          'Ropa y números hasta 50',
          'La ropa, trajes típicos, números hasta 50',
          ['dress-kusi', 'count'],
        ],
      ],
      [
        [
          'La casa y la hora',
          'Dónde está, partes de la casa, la hora',
          ['where-cat', 'house', 'what-time'],
        ],
      ],
      [['Mi escuela', 'Repaso: la escuela en inglés', ['school']]],
    ]),
    val: temas(3, [
      [['Normas y acuerdos', 'Igualdad de oportunidades, normas y acuerdos', ['acuerdos']]],
      [['Símbolos y ritos de las fiestas', 'Diversidad cultural, fiestas y ofrendas', ['fiestas']]],
      [
        [
          'Lugares sagrados y autoestima',
          'Lugares sagrados, vestimentas, autoestima',
          ['lugares-sagrados', 'me-gusta'],
        ],
      ],
    ]),
  },
  4: {
    art: temas(4, [
      [['Rostros y emociones', 'Rostros, movimiento, sombreado', ['caras']]],
      [['Diseños y tangram', 'Diseños de los pueblos, tangram, bodegón', ['tangram']]],
      [['Relieve con semillas', 'Modelado y relieve con semillas', ['semillas']]],
    ]),
    ef: temas(4, [
      [
        [
          'Capacidades físicas',
          'Hidratación, capacidades físicas, voces de mando',
          ['capacidades', 'voces'],
        ],
      ],
      [['Vóley y básquet', 'Relevos, saltos, básquet y vóley', ['cancha']]],
      [['Fútbol de salón y ajedrez', 'Fútbol de salón, balonmano, ajedrez', ['falta', 'jugadas']]],
    ]),
    mus: temas(4, [
      [['Canto y cánones', 'Técnica vocal, cánones', ['canon']]],
      [['Instrumentos autóctonos', 'Escritura musical, familias de instrumentos', ['familias']]],
      [
        [
          'Leer ritmos y danzas',
          'Pentagrama, danzas de los ciclos agrícolas',
          ['lee-ritmo', 'danza-fiesta'],
        ],
      ],
    ]),
    tec: temas(4, [
      [['Tecnologías propias', 'Tecnologías de las naciones y pueblos', ['inventos']]],
      [['Circuitos y motores', 'Motores, pilas, plano de un robot', ['foco']]],
      [['Redes sociales', 'Redes sociales y plataformas', ['publico']]],
    ]),
    ing: temas(4, [
      [['To be, can y can’t', 'Verbo to be, pronombres, can y can’t', ['to-be', 'can-fly']]],
      [['Posesivos y presente', 'My, your; lo que hago cada día', ['my-your', 'every-day']]],
      [
        [
          'Clima, meses y días',
          'Estaciones, clima, meses y días de la semana',
          ['weather', 'months'],
        ],
      ],
    ]),
    val: temas(4, [
      [
        [
          'Identidad y autocontrol',
          'Reciprocidad entre mujer y varón, identidad, autocontrol',
          ['respira'],
        ],
      ],
      [['El vivir bien', 'Cuerpo, mente y espíritu; normas de la comunidad', ['me-hace-bien']]],
      [['Cultura de paz', 'Igualdad y cultura de paz', ['su-lugar']]],
    ]),
  },
  5: {
    art: temas(5, [
      [['Luz, sombra y volumen', 'Valores de luz, mural', ['claro-oscuro']]],
      [['Diseños ancestrales', 'Petroglifos, diseños ancestrales', ['petroglifo']]],
      [['El círculo cromático', 'Círculo cromático, maquetas', ['circulo']]],
    ]),
    ef: temas(5, [
      [['Formaciones', 'Capacidades físicas, formaciones', ['formaciones']]],
      [['Atletismo y básquet', 'Atletismo, básquet y vóley', ['falta']]],
      [['Ajedrez: jaque y mate', 'Fútbol, tenis de mesa, ajedrez', ['jaque-mate']]],
    ]),
    mus: temas(5, [
      [['Melodía, ritmo y armonía', 'Los elementos de la música', ['melodia-ritmo']]],
      [
        [
          'Clasificar instrumentos',
          'Signos musicales, clasificación de instrumentos',
          ['familias'],
        ],
      ],
      [['Compases', 'Compases de 2, 3 y 4 tiempos', ['compas']]],
    ]),
    tec: temas(5, [
      [['Tecnologías propias', 'Tecnologías de las naciones y pueblos', ['inventos']]],
      [['El robot móvil', 'Motores y robot móvil', ['robot-avanza']]],
      [
        [
          'Programación por bloques',
          'Aplicaciones en línea, programación por bloques',
          ['bloques'],
        ],
      ],
    ]),
    ing: temas(5, [
      [
        [
          'This, that, these, those y deportes',
          'Demostrativos, deportes, la casa',
          ['this-that', 'sports'],
        ],
      ],
      [
        [
          'Comprar y mi rutina',
          'Datos personales, comprar en el mercado, rutina diaria',
          ['market', 'my-day'],
        ],
      ],
      [
        [
          'El pasado y nuestra historia',
          'Verbos en pasado, historia de Bolivia',
          ['yesterday', 'history'],
        ],
      ],
    ]),
    val: temas(5, [
      [
        [
          'Justicia social y dualidad',
          'Justicia social, diversidad religiosa, dualidad y paridad',
          ['justo', 'dualidad'],
        ],
      ],
      [
        [
          'Ceremonias de nuestro país',
          'Bien común, ceremonias, pueblos del Abya Yala',
          ['ceremonias'],
        ],
      ],
      [['Resolver conflictos', 'Quién soy, Madre Tierra y ser humano, conflictos', ['arreglemos']]],
    ]),
  },
  6: {
    art: temas(6, [
      [['Arte de nuestros pueblos', 'Arte aymara, quechua, guaraní y colonial', ['arte-pueblos']]],
      [['Composición y sombreado', 'Composición, técnicas de sombreado', ['sombrea']]],
      [['Artistas bolivianos', 'Artistas de Bolivia y sus obras', ['artistas']]],
    ]),
    ef: temas(6, [
      [['Higiene e hidratación', 'Higiene, hidratación, gimnasia rítmica', ['antes-durante']]],
      [['Sistemas de juego', 'Sistemas de juego en básquet y vóley', ['jugada']]],
      [['Táctica', 'Táctica de fútbol, ajedrez', ['tactica']]],
    ]),
    mus: temas(6, [
      [['Géneros de la música boliviana', 'Polifonía, géneros bolivianos', ['generos']]],
      [['Ritmos con refranes', 'Escritura musical, ritmos con refranes', ['refran']]],
      [['Historia de las danzas', 'Compás de 6/8, historia de las danzas', ['historia-danza']]],
    ]),
    tec: temas(6, [
      [['Tecnologías propias', 'Tecnologías de las naciones y pueblos', ['inventos']]],
      [['Electrónica y el semáforo', 'Electrónica, Arduino, semáforo con luces', ['semaforo']]],
      [['Programar con condiciones', 'Hojas de cálculo, aplicaciones, programación', ['bloques']]],
    ]),
    ing: temas(6, [
      [['Museos y futuro', 'At the museum, going to', ['museum', 'going-to']]],
      [['Preguntas y oficios', 'Who, what, where; oficios', ['wh', 'jobs']]],
      [['Was, were y mi diario', 'Pasado de to be, mi diario', ['was-were', 'diary']]],
    ]),
    val: temas(6, [
      [['Valores de los pueblos', 'Valores del Abya Yala, ritos y ofrendas', ['ayni']]],
      [
        [
          'Honradez y emociones',
          'Transparencia y honradez, regular emociones',
          ['honrado', 'calma'],
        ],
      ],
      [
        [
          'Tolerancia e identidad',
          'Tolerancia, autonomía de los pueblos, identidad',
          ['ama-suwa', 'somos-distintos'],
        ],
      ],
    ]),
  },
}
