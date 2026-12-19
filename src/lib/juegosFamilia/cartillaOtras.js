/**
 * La cartilla de Inglés (ing) y de Valores, espiritualidades y religiones (val),
 * 1.° a 6.° de Primaria (plan SZrj9jA92GR7nicALkkXLL). Temas de los Planes y
 * Programas 2023 (RM 1040/2022); estas materias tienen pocas horas, así que
 * va un tema por trimestre. Juegos en datosIngVal.js.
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
