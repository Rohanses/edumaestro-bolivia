/**
 * La página ilustrada de cada clase de fútbol (ver ../paginaClase.js).
 * Una entrada por guía, con el mismo id de guiasClase/futbol.js.
 *
 * El cabeceo se dibuja con balón liviano (`balon`, no `futbol`): la guía lo
 * exige así a esta edad y el dibujo no debe enseñar otra cosa.
 */

// Un arco a la derecha de la caja, donde termina el remate.
const ARCO = { tipo: 'arco', x: 0.62 }

export default {
  'fu4-finta': {
    concepto:
      'La finta es un engaño. Hago como que voy a salir por un lado y, cuando el rival se mueve hacia ahí, salgo por el otro con el balón.',
    claves: ['amago con el cuerpo', 'miro al rival', 'salgo rápido', 'balón cerca del pie'],
    pasos: [
      {
        titulo: 'Amago a un lado',
        texto: 'Muevo el cuerpo y el pie hacia un lado, como si fuera a salir por ahí.',
        dibujo: {
          personas: [
            { pose: 'conducir', x: 0.2 },
            { pose: 'defensa', x: 0.8, espejo: true, pelo: 'largo' },
          ],
          balon: { tipo: 'futbol', en: 'pieD', dx: 0.08 },
          flecha: { desde: [0.42, 0.85], hasta: [0.52, 0.4], comba: 0.3 },
        },
      },
      {
        titulo: 'El rival se engaña',
        texto: 'El rival se va hacia el lado del amago y deja libre el otro lado.',
        dibujo: {
          personas: [
            { pose: 'conducir', x: 0.2 },
            { pose: 'estocada', x: 0.74, espejo: true, pelo: 'largo' },
          ],
          balon: { tipo: 'futbol', en: 'pieD', dx: 0.08 },
          flecha: { desde: [0.62, 0.75], hasta: [0.54, 0.35], comba: -0.3 },
        },
      },
      {
        titulo: 'Salgo por el otro lado',
        texto: 'Cambio de dirección rápido y paso con el balón pegado al pie.',
        dibujo: {
          personas: [
            { pose: 'estocada', x: 0.24, espejo: true, pelo: 'largo' },
            { pose: 'correr', x: 0.74 },
          ],
          balon: { tipo: 'futbol', x: 0.9, y: 0.93 },
          flecha: { desde: [0.08, 0.97], hasta: [0.56, 0.97] },
        },
      },
    ],
    cancha: [
      'Amago y salgo por el otro lado frente a un cono, sin balón.',
      'Hago la finta con balón ante el cono, con los dos pies.',
      'Hago la finta ante un compañero que sólo me tapa el paso.',
      'Uno contra uno en un pasillo: paso la línea con el balón.',
    ],
    marca: 'pinto un círculo por cada finta que me sale.',
    juego: '«Pasa la línea»: 3 contra 2. El punto que llega después de una finta vale doble.',
    casa: {
      texto:
        'Con una pelota de papel, haz 10 fintas frente a alguien de tu familia que hace de rival. Cuenten cuántas veces lo engañaste.',
      registro: 'Lo engañé: ____ de 10',
      pregunta: '¿Por qué la finta engaña al rival?',
    },
    registro: {
      ser: 'Jugué sin empujar ni golpear.',
      saber: 'Puedo explicar para qué sirve una finta.',
      hacer: 'Fintas que me salieron',
    },
  },

  'fu4-regate': {
    concepto:
      'Regatear es avanzar con el balón entre conos o rivales, con toques cortos, sin que se escape. Uso los dos pies.',
    claves: ['toques cortos', 'balón pegado al pie', 'uso los dos pies', 'levanto la mirada'],
    pasos: [
      {
        titulo: 'Toco suave',
        texto: 'Toques cortos con el borde interno y el externo. El balón no se aleja.',
        dibujo: { pose: 'conducir', x: 0.42, balon: { tipo: 'futbol', en: 'pieD', dx: 0.08 } },
      },
      {
        titulo: 'Paso entre los conos',
        texto: 'Voy de un lado al otro de cada cono, con un pie y después con el otro.',
        dibujo: {
          pose: 'conducir',
          x: 0.4,
          balon: { tipo: 'futbol', en: 'pieD', dx: 0.08 },
          objetos: [
            { tipo: 'cono', x: 0.12 },
            { tipo: 'cono', x: 0.8 },
          ],
          flecha: { desde: [0.62, 0.55], hasta: [0.95, 0.55], comba: 0.4 },
        },
      },
      {
        titulo: 'Cambio de ritmo',
        texto: 'Lento entre los conos y rápido al salir hacia el arco.',
        dibujo: {
          pose: 'correr',
          x: 0.3,
          balon: { tipo: 'futbol', en: 'pieD', dx: 0.1 },
          objetos: [{ tipo: 'cono', x: 0.07 }, ARCO],
          flecha: { desde: [0.44, 0.08], hasta: [0.64, 0.08] },
        },
      },
    ],
    cancha: [
      'Hago slalom entre 6 conos con el pie derecho.',
      'Repito el slalom con el pie izquierdo.',
      'Voy lento entre los conos y rápido al salir.',
      '«El cuadrado»: conduzco con otros 3 sin chocar.',
    ],
    marca: 'pinto un círculo por cada cono que paso.',
    juego: '«Mini partido» 3 contra 3, sin arquero: el gol vale sólo si antes regateaste a un rival.',
    casa: {
      texto:
        'Pon 5 zapatos o botellas en fila. Pasa entre ellos con una pelota de papel, ida y vuelta, con un pie y después con el otro.',
      registro: 'Vueltas sin tocar nada: ____',
      pregunta: '¿Con qué partes del pie tocas el balón al regatear?',
    },
    registro: {
      ser: 'Esperé mi turno en la fila.',
      saber: 'Puedo decir con qué partes del pie regateo.',
      hacer: 'Conos que pasé en el slalom',
    },
  },

  'fu4-portero': {
    concepto:
      'El portero cuida el arco. Espera atento, con las rodillas flexionadas y las manos adelante, y ataja con las dos manos.',
    claves: ['rodillas flexionadas', 'manos adelante', 'manos en W', 'miro el balón'],
    pasos: [
      {
        titulo: 'Me pongo en espera',
        texto: 'Pies separados, rodillas flexionadas y las manos adelante.',
        dibujo: { pose: 'portero', x: 0.5, objetos: [{ tipo: 'arco', x: 0.08, t: 1.2 }] },
      },
      {
        titulo: 'Atajo con las manos en W',
        texto: 'Los pulgares casi se tocan detrás del balón, como una W.',
        dibujo: {
          pose: 'recibir',
          x: 0.4,
          balon: { tipo: 'futbol', en: 'manos', dx: 0.07 },
          flecha: { desde: [0.95, 0.3], hasta: [0.72, 0.38], comba: 0.1 },
        },
      },
      {
        titulo: 'Atajo el balón bajo',
        texto: 'Si viene rodando, me agacho, junto las manos y lo llevo al pecho.',
        dibujo: {
          pose: 'agachado',
          x: 0.42,
          balon: { tipo: 'futbol', en: 'manos', dx: 0.06, dy: 0.02 },
          flecha: { desde: [0.95, 0.92], hasta: [0.74, 0.92] },
        },
      },
    ],
    cancha: [
      'Practico la posición de espera.',
      'Atajo balones rodados, a media altura y altos.',
      'Atajo cuando mi compañero lanza a un lado sin avisar.',
      'Paso por el arco: atajo 5 tiros suaves.',
    ],
    marca: 'pinto un círculo por cada balón que atajo.',
    juego: '«Rey del arco»: si atajas 3 seguidos, te quedas en el arco; si te meten gol, pasas a tirar.',
    casa: {
      texto:
        'Alguien de tu familia te lanza 10 veces una pelota de papel o un globo, a un lado y al otro. Atájalo con las manos en W.',
      registro: 'Atajé: ____ de 10',
      pregunta: '¿Cómo pones las manos para atajar un balón alto?',
    },
    registro: {
      ser: 'Animé a mi compañero portero.',
      saber: 'Puedo explicar la posición de espera.',
      hacer: 'Balones que atajé',
    },
  },

  'fu4-partido': {
    concepto:
      'Hoy junto todo en un partido de fútbol de salón: la finta, el regate y la atajada. Juego con las reglas y con respeto.',
    claves: ['uso finta y regate', 'mano: sólo el portero', 'todos pasan por el arco', 'juego limpio'],
    pasos: [
      {
        titulo: 'Saludo al rival',
        texto: 'Antes de empezar, saludo al otro equipo y al árbitro.',
        dibujo: {
          personas: [
            { pose: 'saludar', x: 0.24 },
            { pose: 'saludar', x: 0.76, espejo: true, pelo: 'largo' },
          ],
          balon: { tipo: 'futbol', x: 0.5, y: 0.93 },
        },
      },
      {
        titulo: 'Uso lo que aprendí',
        texto: 'Con una finta o un regate paso al rival y voy al arco.',
        dibujo: {
          personas: [
            { pose: 'conducir', x: 0.26 },
            { pose: 'defensa', x: 0.76, espejo: true },
          ],
          balon: { tipo: 'futbol', en: 'pieD', dx: 0.08 },
          flecha: { desde: [0.42, 0.95], hasta: [0.95, 0.95], comba: 0.25 },
        },
      },
      {
        titulo: 'Paso por el arco',
        texto: 'Después de cada gol, cambia el portero. Todos atajamos.',
        dibujo: {
          pose: 'portero',
          x: 0.45,
          pelo: 'largo',
          objetos: [{ tipo: 'arco', x: 0.04, t: 1.2 }],
          balon: { tipo: 'futbol', x: 0.88, y: 0.4 },
          flecha: { desde: [0.82, 0.42], hasta: [0.68, 0.45] },
        },
      },
    ],
    cancha: [
      'Repaso la finta y el regate entre conos.',
      'Aprendo las reglas: saque de banda con el pie y el área.',
      'Juego partidos cortos de 5 contra 5.',
      'Después de cada gol, cambiamos de portero.',
    ],
    juego: '«Torneo relámpago»: partidos cortos donde todos juegan y todos atajan. Gana quien hace más goles.',
    casa: {
      texto:
        'Arma un arco con dos zapatos. Juega con tu familia con una pelota de papel: uno patea y otro ataja. Cambien cada 3 tiros.',
      pregunta: '¿Quién puede tocar el balón con la mano en el fútbol de salón?',
    },
    registro: {
      ser: 'Jugué limpio con el rival.',
      saber: 'Puedo decir 3 reglas del fútbol de salón.',
      hacer: 'Usé una finta o un regate en el partido',
    },
  },

  'fu5-golpeo': {
    concepto:
      'Golpeo el balón con la parte del pie que sirve: borde interno para el pase corto, empeine para el largo y punta sólo para despejar.',
    claves: ['apoyo al lado del balón', 'borde interno: corto', 'empeine: largo', 'miro el blanco'],
    pasos: [
      {
        titulo: 'Apoyo al lado',
        texto: 'El pie de apoyo va junto al balón y apunta adonde quiero mandarlo.',
        dibujo: { pose: 'patearArmar', x: 0.42, balon: { tipo: 'futbol', x: 0.6, y: 0.93 } },
      },
      {
        titulo: 'Pase con borde interno',
        texto: 'Para un pase corto y seguro, golpeo con el costado del pie.',
        dibujo: {
          pose: 'paseInterior',
          x: 0.3,
          balon: { tipo: 'futbol', en: 'pieD', dx: 0.08 },
          objetos: [
            { tipo: 'cono', x: 0.72 },
            { tipo: 'cono', x: 0.9 },
          ],
          flecha: { desde: [0.55, 0.88], hasta: [0.8, 0.88] },
        },
      },
      {
        titulo: 'Golpe con empeine',
        texto: 'Para llegar lejos, golpeo con los cordones y el tobillo firme.',
        dibujo: {
          pose: 'patear',
          x: 0.3,
          balon: { tipo: 'futbol', en: 'pieD', dx: 0.1, dy: -0.04 },
          flecha: { desde: [0.62, 0.55], hasta: [0.95, 0.15], comba: -0.2 },
        },
      },
    ],
    cancha: [
      'Paso con el borde interno por una puerta de conos.',
      'Con el empeine, doy un pase largo a un compañero lejos.',
      'Con la punta sólo despejo; comparo hacia dónde va.',
      'Tiro a las zonas del arco marcadas con conos.',
    ],
    marca: 'pinto un círculo por cada pase que cruza la puerta.',
    juego: '«Bolos»: con pases de borde interno derribamos botellas. Gana el equipo que tumba más.',
    casa: {
      texto:
        'Pon una botella de plástico a 3 pasos. Con una pelota de papel, haz 10 pases de borde interno para tumbarla.',
      registro: 'La tumbé: ____ de 10',
      pregunta: '¿Con qué parte del pie haces un pase largo?',
    },
    registro: {
      ser: 'Recogí y devolví los balones.',
      saber: 'Sé qué parte del pie usar en cada golpe.',
      hacer: 'Pases por la puerta de conos',
    },
  },

  'fu5-cabeceo': {
    concepto:
      'Cabecear es golpear el balón con la frente, con los ojos abiertos y el cuello firme. Lo practico con un globo o un balón liviano.',
    claves: ['con la frente', 'ojos abiertos', 'cuello firme', 'balón liviano'],
    pasos: [
      {
        titulo: 'Miro el balón',
        texto: 'Ojos abiertos. Sigo el balón que me lanza mi pareja.',
        dibujo: {
          pose: 'rodillasFlex',
          x: 0.36,
          balon: { tipo: 'balon', x: 0.86, y: 0.22 },
          flecha: { desde: [0.8, 0.22], hasta: [0.58, 0.2], comba: 0.15 },
        },
      },
      {
        titulo: 'Toco con la frente',
        texto: 'El balón toca la frente, no la coronilla. El cuello, firme.',
        dibujo: { pose: 'cabecear', x: 0.4, balon: { tipo: 'balon', en: 'cabeza', dx: 0.22, dy: -0.03 } },
      },
      {
        titulo: 'Lo mando adelante',
        texto: 'Doy un paso y empujo con el cuerpo. El balón vuelve a mi pareja.',
        dibujo: {
          personas: [
            { pose: 'cabecear', x: 0.25 },
            { pose: 'recibir', x: 0.8, espejo: true, pelo: 'largo' },
          ],
          balon: { tipo: 'balon', x: 0.5, y: 0.2 },
          flecha: { desde: [0.57, 0.2], hasta: [0.68, 0.34], comba: -0.2 },
        },
      },
    ],
    cancha: [
      'Con un globo, golpeo con la frente y los ojos abiertos.',
      'Sentado, devuelvo con la frente el balón que me lanzan.',
      'De pie, doy un paso adelante al cabecear.',
      'Giro el cuello para cabecear hacia un lado.',
    ],
    marca: 'pinto un círculo por cada cabeceo que llega.',
    juego: '«Cabeza-mano»: el balón se pasa lanzando con la mano y el gol sólo vale de cabeza.',
    casa: {
      texto:
        'Con un globo, cabecea 10 veces hacia las manos de alguien de tu familia. Siempre con la frente y con los ojos abiertos.',
      registro: 'Llegaron a sus manos: ____ de 10',
      pregunta: '¿Por qué se cabecea con la frente y no con la coronilla?',
    },
    registro: {
      ser: 'Lancé suave y cuidé a mi pareja.',
      saber: 'Puedo explicar con qué parte se cabecea.',
      hacer: 'Cabeceos que llegaron',
    },
  },

  'fu5-remate': {
    concepto:
      'Rematar es tirar al arco para hacer gol. Antes de patear, miro dónde está el portero y elijo a qué zona del arco voy a tirar.',
    claves: ['miro antes de tirar', 'elijo la zona', 'apoyo al lado', 'tobillo firme'],
    pasos: [
      {
        titulo: 'Miro el arco',
        texto: '¿Dónde está el portero? Elijo una zona libre del arco.',
        dibujo: {
          personas: [
            { pose: 'conducir', x: 0.2 },
            { pose: 'portero', x: 0.82, espejo: true, escala: 0.8 },
          ],
          objetos: [{ tipo: 'arco', x: 0.62, t: 1.1 }],
          balon: { tipo: 'futbol', en: 'pieD', dx: 0.08 },
        },
      },
      {
        titulo: 'Armo la pierna',
        texto: 'Pie de apoyo al lado del balón. La pierna que patea va atrás.',
        dibujo: { pose: 'patearArmar', x: 0.42, balon: { tipo: 'futbol', x: 0.6, y: 0.93 } },
      },
      {
        titulo: 'Remato a la zona',
        texto: 'Golpeo con el empeine y el balón va a la esquina que elegí.',
        dibujo: {
          pose: 'patear',
          x: 0.22,
          objetos: [ARCO],
          balon: { tipo: 'futbol', x: 0.82, y: 0.6 },
          flecha: { desde: [0.42, 0.85], hasta: [0.76, 0.62], comba: -0.15 },
        },
      },
    ],
    cancha: [
      'Remato con el balón quieto a las esquinas.',
      'Conduzco 10 metros y remato sin parar el balón.',
      'Hago una pared con un compañero y remato.',
      'Remato con portero: digo la zona antes de patear.',
    ],
    marca: 'pinto un círculo por cada remate que va al arco.',
    juego: '«Partido 4 contra 4»: el gol vale doble si antes dijiste a qué zona ibas a tirar.',
    casa: {
      texto:
        'Arma un arco con dos zapatos y marca 3 zonas con papelitos. Con una pelota de papel, di la zona y tira. Son 10 tiros.',
      registro: 'Acerté la zona: ____ de 10',
      pregunta: '¿Qué miras antes de rematar al arco?',
    },
    registro: {
      ser: 'Acepté el gol en contra sin enojarme.',
      saber: 'Puedo explicar cómo elijo la zona del arco.',
      hacer: 'Remates que fueron al arco',
    },
  },

  'fu5-minifutbol': {
    concepto:
      'En el mini fútbol juego en un equipo mixto: paso, conduzco y remato, y cumplo las reglas. Todas y todos tocan el balón.',
    claves: ['paso a todas y todos', 'conduzco con la vista', 'remato al arco', 'cumplo las reglas'],
    pasos: [
      {
        titulo: 'Paso a una compañera',
        texto: 'El balón pasa por niñas y niños antes de llegar al arco.',
        dibujo: {
          personas: [
            { pose: 'paseInterior', x: 0.22 },
            { pose: 'controlar', x: 0.8, espejo: true, pelo: 'largo' },
          ],
          balon: { tipo: 'futbol', x: 0.4, y: 0.93 },
          flecha: { desde: [0.47, 0.93], hasta: [0.68, 0.93] },
        },
      },
      {
        titulo: 'Conduzco hacia el arco',
        texto: 'El balón cerca del pie y la mirada arriba.',
        dibujo: {
          pose: 'conducir',
          x: 0.36,
          pelo: 'largo',
          balon: { tipo: 'futbol', en: 'pieD', dx: 0.08 },
          flecha: { desde: [0.6, 0.45], hasta: [0.92, 0.45] },
        },
      },
      {
        titulo: 'Remato',
        texto: 'Cerca del arco, remato a la zona libre.',
        dibujo: {
          pose: 'patear',
          x: 0.22,
          pelo: 'largo',
          objetos: [ARCO],
          balon: { tipo: 'futbol', x: 0.82, y: 0.6 },
          flecha: { desde: [0.42, 0.85], hasta: [0.76, 0.62], comba: -0.15 },
        },
      },
    ],
    cancha: [
      'Circuito: conduzco, paso, recibo y remato.',
      'Aprendo el saque de banda, el tiro libre y el córner.',
      'Juego partidos cortos en equipos mixtos.',
    ],
    juego: '«Mini torneo mixto»: el gol vale si antes tocaron el balón niñas y niños. Arbitra uno del curso.',
    casa: {
      texto:
        'Con tu familia, pásense una pelota de papel con el pie, en ronda. Cuenten los pases seguidos sin que se escape. Todos tocan.',
      registro: 'Pases seguidos: ____',
      pregunta: '¿Qué se cobra si el balón sale por el costado de la cancha?',
    },
    registro: {
      ser: 'Pasé el balón a todas y todos.',
      saber: 'Puedo explicar el saque de banda y el córner.',
      hacer: 'Hice el circuito sin perder el balón',
    },
  },

  'fu6-cabeceo': {
    concepto:
      'Con la cabeza también paso y tiro. Giro el cuello para mandar el balón: abajo y al arco para atacar, alto y lejos para defender.',
    claves: ['giro el cuello', 'ataque: abajo', 'defensa: alto y lejos', 'ojos abiertos'],
    pasos: [
      {
        titulo: 'Miro adónde va',
        texto: 'Antes de que llegue el balón, miro a mi compañero o al arco.',
        dibujo: {
          pose: 'rodillasFlex',
          x: 0.36,
          balon: { tipo: 'balon', x: 0.86, y: 0.22 },
          flecha: { desde: [0.8, 0.22], hasta: [0.58, 0.2], comba: 0.15 },
        },
      },
      {
        titulo: 'Giro el cuello',
        texto: 'Golpeo con la frente y giro la cabeza hacia el lado que quiero.',
        dibujo: { pose: 'cabecear', x: 0.4, balon: { tipo: 'balon', en: 'cabeza', dx: 0.22, dy: -0.03 } },
      },
      {
        titulo: 'Ataco o defiendo',
        texto: 'Para atacar, cabeceo abajo, al arco. Para defender, alto y lejos.',
        dibujo: {
          pose: 'cabecear',
          x: 0.22,
          objetos: [ARCO],
          balon: { tipo: 'balon', x: 0.8, y: 0.72 },
          flecha: { desde: [0.42, 0.2], hasta: [0.74, 0.66], comba: -0.15 },
        },
      },
    ],
    cancha: [
      'Cabeceo girando el cuello a la derecha y a la izquierda.',
      'En tríos: uno lanza y yo cabeceo hacia el otro.',
      'Cabeceo al arco un centro lanzado con la mano.',
      'Cabeceo para defender: alto y lejos.',
    ],
    marca: 'pinto un círculo por cada cabeceo a la zona pedida.',
    juego: '«Centro y cabeza»: el gol sólo vale si es de cabeza, después de un centro.',
    casa: {
      texto:
        'Con un globo, cabecea 10 veces hacia el lado que te pida alguien de tu familia: a la derecha o a la izquierda.',
      registro: 'Fueron al lado pedido: ____ de 10',
      pregunta: 'Para defender, ¿cabeceas alto o bajo? ¿Por qué?',
    },
    registro: {
      ser: 'Lancé con cuidado a mi compañero.',
      saber: 'Sé cuándo cabecear para atacar o para defender.',
      hacer: 'Cabeceos a la zona pedida',
    },
  },

  'fu6-remate': {
    concepto:
      'Un buen remate junta fuerza y dirección. Golpeo con el empeine y el tobillo firme, y decido si tiro fuerte o colocado.',
    claves: ['apoyo al lado del balón', 'tobillo firme', 'golpeo con el empeine', 'fuerza o colocación'],
    pasos: [
      {
        titulo: 'Apoyo al lado',
        texto: 'El pie de apoyo junto al balón y la rodilla encima de él.',
        dibujo: { pose: 'patearArmar', x: 0.42, balon: { tipo: 'futbol', x: 0.6, y: 0.93 } },
      },
      {
        titulo: 'Golpeo con el empeine',
        texto: 'Tobillo firme. Golpeo con los cordones, en el centro del balón.',
        dibujo: { pose: 'patear', x: 0.36, balon: { tipo: 'futbol', en: 'pieD', dx: 0.1, dy: -0.04 } },
      },
      {
        titulo: 'Sigo hacia el arco',
        texto: 'La pierna sigue el movimiento. El balón va fuerte y bajo.',
        dibujo: {
          pose: 'patear',
          x: 0.22,
          objetos: [ARCO],
          balon: { tipo: 'futbol', x: 0.8, y: 0.82 },
          flecha: { desde: [0.42, 0.85], hasta: [0.74, 0.82] },
        },
      },
    ],
    cancha: [
      'Practico el empeine: apoyo al lado y tobillo firme.',
      'Conduzco y remato con un defensor que me sigue.',
      'Remato de primera un pase que viene del costado.',
      'Remato con portero: elijo fuerza o colocación.',
    ],
    marca: 'pinto un círculo por cada remate fuerte al arco.',
    juego: '«Zona de remate»: 5 contra 5. El gol sólo vale si tiras desde la zona marcada.',
    casa: {
      texto:
        'Arma un arco con dos zapatos. Con una pelota de papel, haz 5 tiros fuertes y 5 colocados. Tu familia cuenta los que entran.',
      registro: 'Entraron: ____ de 10',
      pregunta: '¿Cuándo conviene tirar colocado y no fuerte?',
    },
    registro: {
      ser: 'Me esforcé en cada intento.',
      saber: 'Sé cuándo tirar fuerte y cuándo colocado.',
      hacer: 'Remates fuertes al arco',
    },
  },

  'fu6-golpeo': {
    concepto:
      'Ahora golpeo el balón en movimiento y con efecto. Si «envuelvo» el balón con el borde interno, el balón hace una curva.',
    claves: ['miro antes de pasar', 'envuelvo el balón', 'paso al espacio libre', 'corto o largo: decido'],
    pasos: [
      {
        titulo: 'Miro a mi compañero',
        texto: '¿Está cerca o lejos? ¿Hacia dónde corre? Así elijo el pase.',
        dibujo: {
          personas: [
            { pose: 'conducir', x: 0.22 },
            { pose: 'correr', x: 0.8, pelo: 'largo' },
          ],
          balon: { tipo: 'futbol', en: 'pieD', dx: 0.08 },
        },
      },
      {
        titulo: 'Envuelvo el balón',
        texto: 'Golpeo con el borde interno, por un costado del balón.',
        dibujo: {
          pose: 'paseInterior',
          x: 0.36,
          balon: { tipo: 'futbol', en: 'pieD', dx: 0.08 },
          flecha: { desde: [0.62, 0.85], hasta: [0.95, 0.8], comba: -0.45 },
        },
      },
      {
        titulo: 'El balón hace curva',
        texto: 'Rodea el cono y llega a mi compañero.',
        dibujo: {
          pose: 'paseInterior',
          x: 0.2,
          objetos: [{ tipo: 'cono', x: 0.58 }],
          balon: { tipo: 'futbol', x: 0.9, y: 0.93 },
          flecha: { desde: [0.36, 0.9], hasta: [0.84, 0.88], comba: -0.6 },
        },
      },
    ],
    cancha: [
      'Golpeo con el borde interno para que el balón haga curva.',
      'Doy un pase largo a un compañero que corre.',
      'Con un rival cerca, decido: pase corto o largo.',
      'Tiro con curva a la esquina del arco.',
    ],
    marca: 'pinto un círculo por cada pase largo que llega.',
    juego: '«Pase largo»: partido en el que el gol vale doble si nace de un pase largo.',
    casa: {
      texto:
        'Pon una botella en el piso. Con una pelota de papel y el borde interno, intenta que la pelota rodee la botella. Son 10 intentos.',
      registro: 'Hizo curva: ____ de 10',
      pregunta: '¿Con qué parte del pie haces que el balón haga curva?',
    },
    registro: {
      ser: 'Felicité el buen pase de mi compañero.',
      saber: 'Sé cuándo dar un pase corto o uno largo.',
      hacer: 'Pases largos que llegaron',
    },
  },

  'fu6-sistemas': {
    concepto:
      'Un sistema de juego dice dónde se ubica cada uno. Si cada quien cuida su lugar, el equipo ataca mejor y defiende mejor.',
    claves: ['cuido mi lugar', 'ataco por los costados', 'vuelvo rápido', 'cierro el centro'],
    pasos: [
      {
        titulo: 'Ocupo mi lugar',
        texto: 'En el 2-1-1: dos atrás, uno en el medio y uno adelante.',
        dibujo: {
          personas: [
            { pose: 'parado', x: 0.16, escala: 0.8 },
            { pose: 'parado', x: 0.5, escala: 0.8, pelo: 'largo' },
            { pose: 'parado', x: 0.84, escala: 0.8 },
          ],
          objetos: [
            { tipo: 'cono', x: 0.33, t: 0.8 },
            { tipo: 'cono', x: 0.67, t: 0.8 },
          ],
        },
      },
      {
        titulo: 'Abro la cancha',
        texto: 'Al atacar, nos abrimos a los costados para dejar espacio.',
        dibujo: {
          personas: [
            { pose: 'conducir', x: 0.25 },
            { pose: 'correr', x: 0.72, pelo: 'largo' },
          ],
          balon: { tipo: 'futbol', en: 'pieD', dx: 0.08 },
        },
      },
      {
        titulo: 'Vuelvo a defender',
        texto: 'Si perdemos el balón, vuelvo rápido y cierro el centro.',
        dibujo: {
          pose: 'correr',
          x: 0.6,
          espejo: true,
          objetos: [{ tipo: 'arco', x: 0.03, t: 1 }],
          flecha: { desde: [0.42, 0.3], hasta: [0.2, 0.3] },
        },
      },
    ],
    cancha: [
      'Me ubico en mi lugar del sistema 2-1-1, sin balón.',
      'Al atacar, ocupo los costados y abro espacios.',
      'Al defender, vuelvo rápido y cierro el centro.',
      'Jugamos y paramos para corregir los lugares.',
    ],
    juego: '«Partido del sistema»: 5 contra 5. Cada equipo escribe su sistema y debe cumplirlo todo el partido.',
    casa: {
      texto:
        'Con tapas o botones sobre la mesa, arma el sistema de tu equipo. Explica a tu familia quién ataca y quién defiende.',
      pregunta: '¿Qué hace tu equipo cuando pierde el balón?',
    },
    registro: {
      ser: 'Acepté el puesto que me tocó.',
      saber: 'Puedo explicar el sistema de mi equipo.',
      hacer: 'Ocupé mi lugar del sistema',
    },
  },
}
