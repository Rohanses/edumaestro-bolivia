/**
 * Qué se CALIFICA en cada clase de Voleibol 4°-6°, y con qué instrumento.
 *
 * POR QUÉ (07-10-2026). La guía evaluaba casi sólo el desempeño físico y con
 * escalas de apreciación («1, 2, 3»): el cuaderno, las lecciones y las fichas no
 * tenían dónde contar, aunque el SABER vale 45 de 100 (RM 0001/2026, Art. 29).
 * Investigado con el usuario: la evaluación de EF que se apoya en la impresión
 * del maestro es el problema más documentado del área (AIESEP, 2020), y lo
 * fiable en clase son las LISTAS DE COTEJO con conductas observables y, en lo
 * escrito, las CLAVES de respuesta.
 *
 * Por eso aquí no hay niveles: cada cosa se cuenta. Una ficha, por aciertos
 * sobre la clave; un gesto, por los puntos del cotejo que cumple; una marca, por
 * cuántos logra de los intentos. Dos maestros que miran al mismo estudiante
 * ponen la misma nota.
 *
 * Cada evidencia va a una de las 5 casillas de su dimensión (ver evidencias.js).
 * La clase 4 de cada mes es la EVALUACIÓN DEL PDC: lección de 5 preguntas con
 * clave + circuito de estaciones + revisión del cuaderno.
 */

/** Lo de cada clase, por id de guía (voleibol.js). */
export const EVIDENCIAS_VOLEIBOL = {
  // ── 4.° · el gesto ──
  'vo4-saque': {
    enClase: {
      casilla: 'tecnica',
      que: 'El saque bajo',
      puntos: [
        'Pie contrario adelante',
        'Brazo en péndulo, de atrás hacia adelante',
        'Golpea con la palma firme',
      ],
    },
    casa: {
      casilla: 'resumen',
      puntos: [
        'Dibujó los 3 pasos en orden',
        'Escribió con qué parte de la mano golpea (la palma)',
        'Puso fecha y título',
      ],
    },
    reto: {
      que: 'Haz 20 saques contra una pared de tu casa.',
      anota: 'Saques que salieron bien: ___ de 20',
    },
  },
  'vo4-voleo': {
    enClase: {
      casilla: 'tecnica',
      que: 'El voleo de dedos',
      puntos: [
        'Piernas flexionadas, debajo del balón',
        'Manos en triángulo sobre la frente',
        'Empuja estirando brazos y piernas',
      ],
    },
    casa: {
      casilla: 'fichas',
      // La tabla de la página: alto, bajo, rápido y fuerte, suave y alto.
      clave: ['Dedos', 'Antebrazo', 'Antebrazo', 'Dedos'],
    },
    explica: { que: 'Cuándo se usa dedos y cuándo antebrazo' },
    reto: {
      que: 'Volea con los dedos un globo o una pelota liviana. Haz 3 intentos.',
      anota: 'Mi récord de toques seguidos: ___',
    },
  },
  'vo4-fundamentos': {
    enClase: {
      casilla: 'juego',
      que: 'El mini vóley 3 contra 3',
      puntos: [
        'Hace la secuencia saque, recepción y pase',
        'Usa los 2 toques de su campo',
        'Elige dedos o antebrazo según cómo viene el balón',
      ],
    },
    casa: {
      casilla: 'fichas',
      // 8 palabras de la sopa + el orden de la jugada.
      clave: [
        'SAQUE',
        'VOLEO',
        'ANTEBRAZO',
        'RED',
        'PUNTO',
        'EQUIPO',
        'DEDOS',
        'PASE',
        'Primero: el saque',
        'Después: la recepción',
        'Al final: el pase al otro lado',
      ],
    },
    explica: { que: 'Las 3 partes de una jugada' },
    reto: {
      que: 'Juega «el balón no cae» con alguien de tu familia: cuenten los pases seguidos.',
      anota: 'Nuestro récord de pases: ___',
    },
  },

  // ── 5.° · la cancha ──
  'vo5-rotacion': {
    enClase: {
      casilla: 'juego',
      que: 'La rotación en el partido',
      puntos: [
        'Rota en el sentido de las agujas del reloj',
        'Ocupa su zona durante la jugada',
        'Va a la zona que dice el maestro',
      ],
    },
    casa: {
      casilla: 'fichas',
      clave: [
        'Zona 1: atrás a la derecha',
        'Zona 2: adelante a la derecha',
        'Zona 3: adelante al centro',
        'Zona 4: adelante a la izquierda',
        'Zona 5: atrás a la izquierda',
        'Zona 6: atrás al centro',
        'Flechas en el sentido del reloj',
        'Se saca desde la zona 1',
      ],
    },
    reto: {
      que: 'Dibuja en el patio (o con 6 tapas en la mesa) las 6 zonas y rota a tu familia.',
      anota: 'Rotaciones sin equivocarnos: ___',
    },
  },
  'vo5-colocacion': {
    enClase: {
      casilla: 'tecnica',
      que: 'La colocación',
      puntos: [
        'Se ubica debajo del balón antes de tocarlo',
        'Manos en triángulo sobre la frente',
        'Extiende brazos y piernas hacia el blanco',
      ],
    },
    casa: {
      casilla: 'resumen',
      puntos: [
        'Dibujó los 3 momentos en orden',
        'Escribió una zona en cada cuadro',
        'Puso fecha y título',
      ],
    },
    explica: { que: 'Qué hace el colocador y desde qué zona' },
    reto: {
      que: 'Volea 10 veces hacia un balde o una caja a 2 metros.',
      anota: 'Balones que entraron: ___ de 10',
    },
  },
  'vo5-saques': {
    enClase: {
      casilla: 'juego',
      que: 'El saque dirigido en el partido',
      puntos: [
        'Dice a qué zona va su saque antes de sacar',
        'Saca desde detrás de la línea de fondo',
        'Rota después de recuperar el saque',
      ],
    },
    casa: {
      casilla: 'fichas',
      // Verdadero o falso, en el orden de la página.
      clave: ['V', 'F', 'V', 'F', 'V', 'F'],
    },
    explica: { que: 'Una regla del saque o de la rotación' },
    reto: {
      que: 'Pega 3 papeles en una pared y saca apuntando a cada uno.',
      anota: 'Saques que tocaron el papel elegido: ___ de 10',
    },
  },

  // ── 6.° · el equipo ──
  'vo6-ataque': {
    enClase: {
      casilla: 'tecnica',
      que: 'El remate sencillo',
      puntos: [
        'Carrera de 3 pasos',
        'Salta con impulso de los brazos',
        'Golpea arriba con el brazo extendido',
      ],
    },
    casa: {
      casilla: 'resumen',
      puntos: [
        'Marcó al que recibe, al que coloca y al que ataca',
        'Unió con flechas el camino del balón',
        'Explicó qué hace el colocador',
      ],
    },
    reto: {
      que: 'Practica la carrera de 3 pasos y el salto 10 veces.',
      anota: 'Veces que lo hice completo: ___ de 10',
    },
  },
  'vo6-defensa': {
    enClase: {
      casilla: 'tecnica',
      que: 'La recepción en defensa',
      puntos: [
        'Posición baja, piernas flexionadas',
        'Brazos juntos formando la «tabla»',
        'Se desplaza hacia el balón antes de tocarlo',
      ],
    },
    casa: {
      casilla: 'resumen',
      puntos: [
        'Completó las 6 casillas del cuadro',
        'Distingue atacar de defender',
        'Escribió qué mira del atacante',
      ],
    },
    explica: { que: 'Qué es la cobertura y para qué sirve' },
    reto: {
      que: 'Que alguien de tu familia te lance 10 balones suaves: recíbelos de antebrazo.',
      anota: 'Recepciones que subieron bien: ___ de 10',
    },
  },
  'vo6-sistemas': {
    enClase: {
      casilla: 'juego',
      que: 'El plan de juego en el partido',
      puntos: [
        'Ocupa su lugar del plan',
        'Pasa de atacar a defender a tiempo',
        'Pide el balón o avisa a su equipo',
      ],
    },
    casa: {
      casilla: 'resumen',
      puntos: [
        'Escribió un nombre en cada zona',
        'Marcó al colocador',
        'Completó quién ataca, cómo reciben y cómo defienden',
      ],
    },
    explica: { que: 'El plan de juego de su equipo' },
    reto: {
      que: 'Explica a alguien de tu familia el plan de tu equipo con tapas o piedritas.',
      anota: 'Firma de quien escuchó el plan: ________',
    },
  },

  // ── 2.º mes (08-10-2026) ──
  'vo4-recepcion': {
    enClase: {
      casilla: 'tecnica',
      que: 'La recepción de antebrazo',
      puntos: [
        'Brazos juntos formando la tabla',
        'Piernas flexionadas, debajo del balón',
        'El balón va hacia el compañero',
      ],
    },
    casa: {
      casilla: 'fichas',
      // Verdadero o falso, en el orden de la página («alto» se recibe de dedos).
      clave: ['V', 'F', 'V', 'V', 'F'],
    },
    reto: {
      que: 'Con alguien de tu familia: uno lanza el balón y el otro lo recibe de antebrazo, 20 veces.',
      anota: 'Recepciones que subieron bien: ___ de 20',
    },
  },
  'vo4-espera': {
    enClase: {
      casilla: 'tecnica',
      que: 'La posición de espera y el desplazamiento',
      puntos: [
        'Piernas separadas y flexionadas',
        'Brazos adelante, listos',
        'Se desplaza al costado sin cruzar los pies',
      ],
    },
    casa: {
      casilla: 'resumen',
      puntos: [
        'Dibujó la posición de espera',
        'Dibujó el desplazamiento al costado',
        'Escribió 2 cosas de la posición de espera',
      ],
    },
    explica: { que: 'Cómo es la posición de espera' },
    reto: {
      que: 'Juega al espejo con alguien de tu familia: 3 minutos sin cruzar los pies.',
      anota: 'Minutos que jugamos: ___',
    },
  },
  'vo4-dos': {
    enClase: {
      casilla: 'juego',
      que: 'El partido 2 contra 2',
      puntos: [
        'Saca desde detrás de la línea',
        'Usa sólo 2 toques en su lado',
        'Cuenta bien los puntos del partido',
      ],
    },
    casa: {
      casilla: 'fichas',
      // La tabla: cae en el campo rival, agarra, 3 toques, el rival no devuelve.
      clave: ['Punto', 'Falta', 'Falta', 'Punto'],
    },
    explica: { que: 'Las reglas del 2 contra 2' },
    reto: {
      que: 'Enséñale a alguien de tu familia a jugar 2 contra 2 con un globo.',
      anota: 'Puntos que hicimos: ___',
    },
  },
  'vo5-recepcion': {
    enClase: {
      casilla: 'tecnica',
      que: 'La recepción del saque',
      puntos: [
        'Brazos juntos y piernas flexionadas',
        'Orienta los brazos hacia la zona 3',
        'Dice «¡mía!» antes de recibir',
      ],
    },
    casa: {
      casilla: 'resumen',
      puntos: ['Dibujó el semicírculo', 'Marcó la zona 3', 'Explicó quién recibe'],
    },
    reto: {
      que: 'Que alguien de tu familia te lance 10 balones: recíbelos apuntando a una cubeta.',
      anota: 'Balones que llegaron a la cubeta: ___ de 10',
    },
  },
  'vo5-arbitro': {
    enClase: {
      casilla: 'juego',
      que: 'Arbitrar un partido',
      puntos: [
        'Hace la señal correcta',
        'Usa el silbato o la palmada a tiempo',
        'Explica la falta al jugador',
      ],
    },
    casa: {
      casilla: 'fichas',
      clave: ['F', 'V', 'F', 'V', 'V'],
    },
    explica: { que: 'Una falta del vóley y su señal' },
    reto: {
      que: 'Enseña a alguien de tu familia 3 señales del árbitro.',
      anota: 'Señales que enseñé: ___ de 3',
    },
  },
  'vo5-cuatro': {
    enClase: {
      casilla: 'juego',
      que: 'El 4 contra 4 con tres toques',
      puntos: ['Usa los tres toques', 'Rota a tiempo', 'Ocupa su zona en la jugada'],
    },
    casa: {
      casilla: 'fichas',
      clave: ['Recepción', 'Colocación', 'Ataque o pase'],
    },
    reto: {
      que: 'Con tu familia, cuenten cuántos toques seguidos logran con un globo, uno por persona.',
      anota: 'Nuestro récord: ___',
    },
  },
  'vo6-bloqueo': {
    enClase: {
      casilla: 'tecnica',
      que: 'El bloqueo',
      puntos: [
        'Salta con los brazos arriba y las manos firmes',
        'Se ubica frente al atacante',
        'No toca la red',
      ],
    },
    casa: {
      casilla: 'fichas',
      clave: ['V', 'F', 'V', 'F', 'V'],
    },
    reto: {
      que: 'Practica 10 saltos de bloqueo frente a una pared, sin tocarla.',
      anota: 'Saltos sin tocar la pared: ___ de 10',
    },
  },
  'vo6-remate': {
    enClase: {
      casilla: 'tecnica',
      que: 'El remate dirigido',
      puntos: [
        'Carrera de 3 pasos',
        'Golpea arriba con la mano abierta',
        'Dirige el balón a la zona pedida',
      ],
    },
    casa: {
      casilla: 'resumen',
      puntos: [
        'Marcó las zonas libres',
        'Dibujó la flecha del remate',
        'Explicó por qué a una zona libre',
      ],
    },
    explica: { que: 'Cómo se elige a dónde rematar' },
    reto: {
      que: 'Con una pelota liviana, golpea 10 veces hacia un papel pegado en la pared.',
      anota: 'Golpes al papel: ___ de 10',
    },
  },
  'vo6-organizacion': {
    enClase: {
      casilla: 'juego',
      que: 'La primera fecha del campeonato',
      puntos: [
        'Cumple su rol (árbitro, anotador o capitán)',
        'Juega en su lugar del sistema',
        'Respeta el fixture y los turnos',
      ],
    },
    casa: {
      casilla: 'resumen',
      puntos: ['Completó el fixture', 'Escribió su rol', 'Explicó qué hace en su rol'],
    },
    explica: { que: 'Cómo funciona un fixture todos contra todos' },
    reto: {
      que: 'Busca con tu familia un campeonato de tu barrio o de la tele y mira cómo está organizado.',
      anota: 'Cuántos equipos tiene: ___',
    },
  },
}

/**
 * La evaluación del PDC de cada grado (clase 4 del mes): la lección de 5
 * preguntas con su clave y las estaciones del circuito.
 *
 * Las preguntas son de opción o de respuesta corta y única: se corrigen con la
 * clave, sin interpretar. Donde la respuesta es abierta, la clave dice qué se
 * acepta.
 */
export const EVALUACION_PDC_VOLEIBOL = {
  4: {
    guias: ['vo4-saque', 'vo4-voleo', 'vo4-fundamentos', 'vo4-torneo'],
    titulo: 'Fundamentos del mini vóley',
    leccion: [
      {
        p: '¿Desde dónde se saca?',
        opciones: ['Desde la red', 'Desde detrás de la línea de fondo', 'Desde el centro'],
        r: 'Desde detrás de la línea de fondo',
      },
      {
        p: '¿Con qué parte de la mano golpeas en el saque bajo?',
        opciones: ['Con los dedos', 'Con la palma firme', 'Con el puño cerrado'],
        r: 'Con la palma firme',
      },
      {
        p: 'Un balón viene alto, por encima de tu cabeza. ¿Con qué lo tocas?',
        opciones: ['Con los dedos', 'Con el antebrazo'],
        r: 'Con los dedos',
      },
      {
        p: 'Ordena la jugada: pase, saque, recepción.',
        r: 'Saque, recepción, pase',
      },
      {
        p: 'Escribe una regla de juego limpio de nuestro torneo.',
        r: 'Cualquier regla de respeto: esperar el turno, saludar al rival, aceptar al árbitro, ayudar al compañero.',
        abierta: true,
      },
    ],
    estaciones: [
      { que: 'Saques que pasan la cuerda', intentos: 10 },
      { que: 'Voleos de dedos seguidos (máximo 10)', intentos: 10 },
      { que: 'Secuencia saque, recepción y pase en tríos', intentos: 3 },
    ],
  },
  5: {
    guias: ['vo5-rotacion', 'vo5-colocacion', 'vo5-saques', 'vo5-torneo'],
    titulo: 'Posiciones, voleo y saques',
    leccion: [
      {
        p: '¿En qué sentido rota el equipo?',
        opciones: ['Como las agujas del reloj', 'Al revés de las agujas del reloj'],
        r: 'Como las agujas del reloj',
      },
      { p: '¿Desde qué zona se saca?', r: 'Desde la zona 1' },
      {
        p: '¿Qué hace el colocador?',
        opciones: ['Remata', 'Levanta el balón para el ataque', 'Saca'],
        r: 'Levanta el balón para el ataque',
      },
      {
        p: '¿Cuándo rota tu equipo?',
        opciones: ['Cuando pierde un punto', 'Cuando recupera el saque', 'Cada 5 minutos'],
        r: 'Cuando recupera el saque',
      },
      {
        p: '¿Verdadero o falso? Un jugador puede tocar el balón 2 veces seguidas.',
        opciones: ['Verdadero', 'Falso'],
        r: 'Falso',
      },
    ],
    estaciones: [
      { que: 'Colocaciones que llegan al blanco', intentos: 10 },
      { que: 'Saques que llegan a la zona pedida', intentos: 10 },
      { que: 'Rota las 6 posiciones sin equivocarse', intentos: 6 },
    ],
  },
  6: {
    guias: ['vo6-ataque', 'vo6-defensa', 'vo6-sistemas', 'vo6-torneo'],
    titulo: 'Sistemas de ataque y defensa',
    leccion: [
      {
        p: '¿Cuántos toques puede usar un equipo antes de pasar el balón?',
        opciones: ['2', '3', '5'],
        r: '3',
      },
      {
        p: 'Ordena el ataque: colocación, remate, recepción.',
        r: 'Recepción, colocación, remate',
      },
      { p: '¿En qué zona suele estar el colocador?', r: 'En la zona 3' },
      {
        p: '¿Qué es la cobertura?',
        opciones: [
          'Acercarse al que ataca por si el balón rebota',
          'Tapar la red con las manos',
          'Sacar muy fuerte',
        ],
        r: 'Acercarse al que ataca por si el balón rebota',
      },
      {
        p: '¿Qué miras del atacante para saber adónde irá el balón?',
        r: 'Su brazo, sus hombros o hacia dónde mira.',
        abierta: true,
      },
    ],
    estaciones: [
      { que: 'Jugadas de 3 toques completas', intentos: 5 },
      { que: 'Balones defendidos', intentos: 10 },
      { que: 'Remates que pasan la cuerda', intentos: 5 },
    ],
  },
}

/** El 2.º mes (08-10-2026): del gesto al juego, con su propia lección. */
export const EVALUACION_PDC_VOLEIBOL_2 = {
  4: {
    guias: ['vo4-recepcion', 'vo4-espera', 'vo4-dos', 'vo4-festival'],
    titulo: 'Recepción y juego en el mini vóley',
    leccion: [
      {
        p: '¿Cómo pones los brazos para recibir?',
        opciones: ['Separados', 'Juntos formando una tabla', 'Arriba de la cabeza'],
        r: 'Juntos formando una tabla',
      },
      { p: '¿Qué dices antes de recibir el balón?', r: '¡Mía!' },
      {
        p: 'En la posición de espera, las piernas están…',
        opciones: ['Estiradas', 'Flexionadas'],
        r: 'Flexionadas',
      },
      {
        p: 'En el 2 contra 2, ¿cuántos toques tiene cada lado?',
        opciones: ['1', '2', '3'],
        r: '2',
      },
      {
        p: 'Si agarras el balón con las manos, ¿es punto o falta?',
        opciones: ['Punto', 'Falta'],
        r: 'Falta',
      },
    ],
    estaciones: [
      { que: 'Recepciones que llegan al compañero', intentos: 10 },
      { que: 'Balones a los que llega a tiempo', intentos: 10 },
      { que: 'Saques válidos', intentos: 5 },
    ],
  },
  5: {
    guias: ['vo5-recepcion', 'vo5-arbitro', 'vo5-cuatro', 'vo5-festival'],
    titulo: 'Recepción, reglas y tres toques',
    leccion: [
      {
        p: '¿En qué formación recibe tu equipo el saque?',
        opciones: ['En fila', 'En semicírculo', 'Todos en la red'],
        r: 'En semicírculo',
      },
      { p: '¿A qué zona va la recepción?', r: 'A la zona 3' },
      {
        p: '¿Cuántos toques puede usar un equipo?',
        opciones: ['2', '3', '4'],
        r: '3',
      },
      {
        p: 'Tocar la red con la mano es…',
        opciones: ['Punto', 'Falta'],
        r: 'Falta',
      },
      {
        p: 'Ordena los toques: colocación, ataque, recepción.',
        r: 'Recepción, colocación, ataque',
      },
    ],
    estaciones: [
      { que: 'Recepciones que llegan a la zona 3', intentos: 10 },
      { que: 'Jugadas de tres toques', intentos: 5 },
      { que: 'Señales correctas como árbitro', intentos: 5 },
    ],
  },
  6: {
    guias: ['vo6-bloqueo', 'vo6-remate', 'vo6-organizacion', 'vo6-campeonato'],
    titulo: 'Bloqueo, remate y campeonato',
    leccion: [
      {
        p: 'En el bloqueo, ¿cómo van las manos?',
        opciones: ['Firmes y con los dedos abiertos', 'Cerradas en puño', 'Detrás de la espalda'],
        r: 'Firmes y con los dedos abiertos',
      },
      {
        p: '¿Se puede tocar la red al bloquear?',
        opciones: ['Sí', 'No'],
        r: 'No',
      },
      {
        p: '¿A dónde conviene rematar?',
        opciones: ['Al jugador mejor ubicado', 'A una zona libre del rival'],
        r: 'A una zona libre del rival',
      },
      {
        p: 'En un fixture «todos contra todos», ¿con quién juega cada equipo?',
        opciones: ['Una vez con cada uno', 'Sólo con uno'],
        r: 'Una vez con cada uno',
      },
      {
        p: 'Nombra 2 roles del campeonato además de jugador.',
        r: 'Dos de estos: árbitro, anotador, juez de línea o capitán.',
        abierta: true,
      },
    ],
    estaciones: [
      { que: 'Bloqueos con las manos firmes', intentos: 5 },
      { que: 'Remates a la zona pedida', intentos: 5 },
      { que: 'Jugadas de 3 toques completas', intentos: 5 },
    ],
  },
}
