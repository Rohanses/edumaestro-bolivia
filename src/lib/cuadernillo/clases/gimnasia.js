/**
 * La página ilustrada de cada clase de gimnasia (ver ../paginaClase.js).
 * Una entrada por guía, con el mismo id de guiasClase/gimnasia.js.
 */

// Poses propias de la gimnasia (misma forma que POSES en ../figuras.js).
export const poses = {
  gimFirmes: { t: 0, bA: [-2, 0], bD: [2, 0], pA: [-1, 0], pD: [1, 0] },
  gimDescanso: { t: 0, bA: [-45, 35], bD: [-40, 40], pA: [-12, 0], pD: [12, 0] },
  gimVoz: { t: 0, bA: [-5, 5], bD: [110, 85], pA: [-4, 0], pD: [4, 0] },
  gimMarcha: { t: 0, bA: [35, 20], bD: [-30, 10], pA: [-5, 0], pD: [70, 80] },
  gimCubrir: { t: 0, bA: [-5, 5], bD: [90, 0], pA: [-2, 0], pD: [2, 0] },
  gimTronco: { t: 90, bA: [92, 0], bD: [88, 0], pA: [-90, 0], pD: [-88, 0] },
  gimBolita: { t: -110, bA: [175, 70], bD: [180, 70], pA: [195, 115], pD: [200, 115] },
  gimSentadoV: { t: -40, bA: [115, 0], bD: [120, 0], pA: [100, 0], pD: [106, 0], sentado: true },
  gimC: { t: -25, bA: [95, 40], bD: [100, 40], pA: [125, 145], pD: [130, 145], sentado: true },
  gimApoyo: { t: 55, bA: [75, 0], bD: [80, 0], pA: [0, 90], pD: [5, 90] },
  gimDanza: { t: -3, bA: [-70, 10], bD: [165, 10], pA: [-3, 0], pD: [25, 0] },
}

export default {
  'gi4-posiciones': {
    concepto:
      'Las posiciones fundamentales son la base de la gimnasia: firmes, descanso, piernas abiertas, cuclillas y sentado. Con la espalda recta, mi cuerpo está listo.',
    claves: ['espalda recta', 'mirada al frente', 'quieto como estatua', 'cambio al silbato'],
    pasos: [
      {
        titulo: 'Me pongo en firmes',
        texto: 'Talones juntos, brazos pegados al cuerpo y mirada al frente.',
        dibujo: { pose: 'gimFirmes', x: 0.5 },
      },
      {
        titulo: 'Paso a descanso',
        texto: 'Separo un poco los pies y llevo las manos atrás.',
        dibujo: { pose: 'gimDescanso', x: 0.5, pelo: 'largo' },
      },
      {
        titulo: 'Bajo a cuclillas',
        texto: 'Doblo las rodillas y bajo con la espalda recta.',
        dibujo: { pose: 'agachado', x: 0.45 },
      },
    ],
    cancha: [
      'Hago firmes, descanso, piernas abiertas, cuclillas y sentado.',
      'Cambio de posición cuando suena el silbato.',
      'Con mi pareja reviso la espalda recta y la mirada.',
      'Hago 4 posiciones en el orden que dice mi profe.',
    ],
    juego: '«Estatuas gimnásticas»: cuando para la música, quedo quieto en la posición que se nombró. Gana quien no se mueve.',
    casa: {
      texto:
        'Juega a las estatuas con tu familia: uno nombra una posición y todos la hacen. ¿Quién aguanta en firmes 30 segundos sin moverse?',
      registro: 'Segundos en firmes: ____',
      pregunta: '¿Cómo van los pies y los brazos en la posición de firmes?',
    },
    registro: {
      ser: 'Corregí a mi pareja con respeto.',
      saber: 'Puedo nombrar las posiciones fundamentales.',
      hacer: 'Tomé bien las posiciones fundamentales',
    },
  },
  'gi4-derivadas': {
    concepto:
      'De una posición básica salen otras: son las derivadas. Desde firmes puedo subir los brazos o llevarlos al frente. ¡Y puedo inventar más!',
    claves: ['parto de la básica', 'muevo una parte', 'vuelvo a la básica', 'invento la mía'],
    pasos: [
      {
        titulo: 'Parto de firmes',
        texto: 'Me pongo en firmes, quieto y derecho.',
        dibujo: { pose: 'gimFirmes', x: 0.5 },
      },
      {
        titulo: 'Muevo los brazos',
        texto: 'Arriba, al frente o a los lados: así nace una derivada.',
        dibujo: {
          pose: 'gimCubrir',
          x: 0.4,
          flecha: { desde: [0.72, 0.42], hasta: [0.55, 0.05], comba: 0.35 },
        },
      },
      {
        titulo: 'Invento una nueva',
        texto: 'Desde piernas abiertas o sentado, creo otra posición.',
        dibujo: { pose: 'estirarLado', x: 0.5, pelo: 'largo' },
      },
    ],
    cancha: [
      'Desde firmes: brazos arriba, al frente y a los lados.',
      'Desde piernas abiertas: flexiono el tronco y giro la cintura.',
      'Desde sentado: piernas juntas, abiertas y cruzadas.',
      'Con mi pareja inventamos una derivada y la enseñamos.',
    ],
    juego: '«Simón dice» con posiciones derivadas: hago sólo lo que «Simón dice». Gana quien no se equivoca.',
    casa: {
      texto:
        'Enseña a tu familia una posición básica y dos derivadas. Luego ellos inventan una y tú la copias. Jueguen 10 minutos.',
      pregunta: '¿Qué es una posición derivada? Da un ejemplo.',
    },
    registro: {
      ser: 'Participé con alegría.',
      saber: 'Puedo explicar qué es una posición derivada.',
      hacer: 'Hice las posiciones derivadas',
    },
  },
  'gi4-voces': {
    concepto:
      'La voz de mando tiene dos partes: la preventiva me avisa («¡Atención!») y la ejecutiva me dice cuándo moverme («¡Firmes!»). Así el curso se mueve a la vez.',
    claves: ['escucho el aviso', 'me muevo en la orden', 'todos a la vez', 'voz fuerte y clara'],
    pasos: [
      {
        titulo: 'Escucho la preventiva',
        texto: '«¡Atención!»: me preparo, pero todavía no me muevo.',
        dibujo: {
          personas: [
            { pose: 'gimVoz', x: 0.25, pelo: 'largo' },
            { pose: 'gimFirmes', x: 0.72, espejo: true },
          ],
        },
      },
      {
        titulo: 'Me muevo en la ejecutiva',
        texto: '«¡Firmes!»: ahora sí, todos a la vez.',
        dibujo: {
          personas: [
            { pose: 'gimFirmes', x: 0.25, escala: 0.9 },
            { pose: 'gimFirmes', x: 0.5, escala: 0.9, pelo: 'largo' },
            { pose: 'gimFirmes', x: 0.75, escala: 0.9 },
          ],
        },
      },
      {
        titulo: 'Doy la voz de mando',
        texto: 'Hablo fuerte y claro a mi columna.',
        dibujo: { pose: 'gimVoz', x: 0.45 },
      },
    ],
    cancha: [
      'Aprendo las dos partes: preventiva y ejecutiva.',
      'Firmes, descanso, a la derecha, a la izquierda, media vuelta.',
      'Doy una voz de mando a mi columna.',
      'Marcho y hago alto con voces de mando.',
    ],
    juego: '«El comandante»: un compañero da voces de mando. Si me equivoco, paso a ser el comandante.',
    casa: {
      texto:
        'Sé el comandante en tu casa: da 10 voces de mando a tu familia (firmes, descanso, media vuelta). Luego cambien: tú obedeces.',
      pregunta: '¿Cuáles son las dos partes de una voz de mando?',
    },
    registro: {
      ser: 'Estuve atento y con disciplina.',
      saber: 'Puedo explicar la voz preventiva y la ejecutiva.',
      hacer: 'Respondí bien a las voces de mando',
    },
  },
  'gi4-orden': {
    concepto:
      'En una fila estamos hombro con hombro; en una columna, uno detrás del otro. También formamos círculos. Formar rápido y en orden nos ayuda en cada clase.',
    claves: ['fila: hombro con hombro', 'columna: uno tras otro', 'busco mi lugar', 'sin empujar'],
    pasos: [
      {
        titulo: 'Formo la columna',
        texto: 'Uno detrás del otro. Con el brazo estirado mido la distancia.',
        dibujo: {
          personas: [
            { pose: 'gimCubrir', x: 0.2, escala: 0.9 },
            { pose: 'gimCubrir', x: 0.5, escala: 0.9, pelo: 'largo' },
            { pose: 'gimFirmes', x: 0.8, escala: 0.9 },
          ],
        },
      },
      {
        titulo: 'Paso a círculo',
        texto: 'Nos damos las manos y abrimos hasta formar un círculo.',
        dibujo: {
          personas: [
            { pose: 'gimCubrir', x: 0.3 },
            { pose: 'gimCubrir', x: 0.7, espejo: true, pelo: 'largo' },
          ],
          flecha: { desde: [0.2, 0.08], hasta: [0.8, 0.08], comba: -0.25 },
        },
      },
      {
        titulo: 'Formo a la voz',
        texto: 'Escucho la voz de mando y busco mi lugar rápido.',
        dibujo: {
          personas: [
            { pose: 'gimVoz', x: 0.25, pelo: 'largo' },
            { pose: 'trotar', x: 0.72, espejo: true },
          ],
        },
      },
    ],
    cancha: [
      'Aprendo la diferencia entre fila y columna.',
      'Paso de columna a círculo y a semicírculo.',
      'Formamos por equipos contra el reloj.',
      'Formamos con voces de mando.',
    ],
    juego: '«La figura secreta»: mi profe muestra un dibujo y lo formamos con el cuerpo. Gana el equipo más rápido.',
    casa: {
      texto:
        'Con tu familia, formen una fila, una columna y un círculo. Tomen el tiempo de cada una. ¿Cuál les salió más rápido?',
      pregunta: '¿Qué diferencia hay entre una fila y una columna?',
    },
    registro: {
      ser: 'Trabajé en equipo sin empujar.',
      saber: 'Puedo explicar la diferencia entre fila y columna.',
      hacer: 'Ocupé mi lugar en cada formación',
    },
  },
  'gi5-giros': {
    concepto:
      'Un giro es dar una vuelta sobre mi propio eje. De pie giro un cuarto, media o una vuelta; en el suelo ruedo como tronco. Encadenarlos sin perder el equilibrio es el reto.',
    claves: ['miro un punto fijo', 'cuerpo recto', 'giro despacio', 'termino en firmes'],
    pasos: [
      {
        titulo: 'Giro de pie',
        texto: 'Un cuarto, media o una vuelta. Al terminar miro un punto fijo.',
        dibujo: {
          pose: 'gimFirmes',
          x: 0.5,
          flechas: [
            { desde: [0.25, 0.75], hasta: [0.75, 0.75], comba: -0.25 },
            { desde: [0.75, 0.62], hasta: [0.25, 0.62], comba: -0.25 },
          ],
        },
      },
      {
        titulo: 'Ruedo como tronco',
        texto: 'Acostado, brazos arriba y cuerpo recto, ruedo de lado.',
        dibujo: {
          pose: 'gimTronco',
          x: 0.45,
          pelo: 'largo',
          objetos: [{ tipo: 'colchoneta', x: 0.04 }],
          flecha: { desde: [0.3, 0.45], hasta: [0.7, 0.45], comba: -0.3 },
        },
      },
      {
        titulo: 'Termino en firmes',
        texto: 'Me levanto y quedo quieto en firmes, sin tambalear.',
        dibujo: { pose: 'gimFirmes', x: 0.5 },
      },
    ],
    cancha: [
      'Giro de pie un cuarto, media y una vuelta completa.',
      'Ruedo en el suelo como tronco.',
      'Encadeno: giro de pie, bajo y ruedo como tronco.',
      'Hago una secuencia de 3 giros y termino en firmes.',
    ],
    juego: '«La brújula»: mi profe dice norte, sur, este u oeste y giro hacia allí. Gana quien no se equivoca.',
    casa: {
      texto:
        'En un lugar despejado, enseña a tu familia «La brújula»: elijan dónde queda el norte y giren al oír cada punto. Jueguen 10 minutos.',
      pregunta: '¿Qué haces para no marearte cuando giras?',
    },
    registro: {
      ser: 'Seguí intentando aunque me mareé o me equivoqué.',
      saber: 'Puedo explicar un giro de pie y uno en el suelo.',
      hacer: 'Encadené 3 giros sin perder el equilibrio',
    },
  },
  'gi5-formaciones': {
    concepto:
      'En una formación gimnástica, el equipo arma una figura con el cuerpo. Usamos sólo apoyos bajos, en rodillas y manos, para que nadie se lastime.',
    claves: ['sólo apoyos bajos', 'espalda como mesa', 'subo despacio', 'cuido a mi equipo'],
    pasos: [
      {
        titulo: 'Me pongo de base',
        texto: 'En rodillas y manos, con la espalda recta como una mesa.',
        dibujo: { pose: 'gatear', x: 0.5, objetos: [{ tipo: 'colchoneta', x: 0.05 }] },
      },
      {
        titulo: 'Mi compañero se apoya',
        texto: 'Pone las manos en mi espalda, despacio y sin saltar.',
        dibujo: {
          personas: [
            { pose: 'gatear', x: 0.62 },
            { pose: 'gimApoyo', x: 0.3, pelo: 'largo' },
          ],
          objetos: [{ tipo: 'colchoneta', x: 0.05 }],
        },
      },
      {
        titulo: 'Aguantamos 5 segundos',
        texto: 'Quietos, contamos hasta 5 y bajamos con cuidado.',
        dibujo: {
          personas: [
            { pose: 'gatear', x: 0.55 },
            { pose: 'gimApoyo', x: 0.23, pelo: 'largo' },
          ],
          objetos: [
            { tipo: 'colchoneta', x: 0.03 },
            { tipo: 'cronometro', x: 0.88, y: 0.25 },
          ],
        },
      },
    ],
    cancha: [
      'Formamos en el suelo un triángulo, una estrella y un círculo.',
      'En rodillas y manos, mi compañero apoya sus manos en mi espalda.',
      'Pirámide baja de 3: dos abajo y uno arriba, en rodillas.',
      'Con mi equipo inventamos una formación y la presentamos.',
    ],
    juego: '«Concurso de formaciones»: gana la formación más creativa y segura.',
    casa: {
      texto:
        'Con tu familia, echados en el piso, formen con sus cuerpos una letra, una estrella o un triángulo. Inventen 3 figuras y dibújenlas.',
      pregunta: '¿Por qué en la pirámide sólo usamos rodillas y manos?',
    },
    registro: {
      ser: 'Confié en mi equipo y cuidé a mis compañeros.',
      saber: 'Puedo decir 2 reglas para que nadie se lastime.',
      hacer: 'Cumplí mi lugar en la formación',
    },
  },
  'gi5-orden': {
    concepto:
      'Marchar es caminar todos al mismo paso. Nos alineamos por estatura, cubrimos la distancia y seguimos el ritmo de las palmas. Así el curso se mueve como uno solo.',
    claves: ['me alineo', 'cubro la distancia', 'sigo las palmas', 'giro sin perder el paso'],
    pasos: [
      {
        titulo: 'Me alineo',
        texto: 'Por estatura. Con el brazo estirado mido la distancia.',
        dibujo: {
          personas: [
            { pose: 'gimCubrir', x: 0.3 },
            { pose: 'gimFirmes', x: 0.68, pelo: 'largo', escala: 0.9 },
          ],
        },
      },
      {
        titulo: 'Marcho al paso',
        texto: 'Rodilla arriba y brazo contrario, al ritmo de las palmas.',
        dibujo: { pose: 'gimMarcha', x: 0.45, flecha: { desde: [0.62, 0.15], hasta: [0.92, 0.15] } },
      },
      {
        titulo: 'Giro en marcha',
        texto: '«¡A la derecha!»: giro y sigo marchando sin parar.',
        dibujo: {
          pose: 'gimMarcha',
          x: 0.4,
          pelo: 'largo',
          flecha: { desde: [0.6, 0.15], hasta: [0.85, 0.75], comba: -0.35 },
        },
      },
    ],
    cancha: [
      'Me alineo por estatura y cubro la distancia.',
      'Marcho al paso con palmas de ritmo.',
      'Giro en marcha a la derecha y a la izquierda.',
      'Paso de columna a filas y a círculo marchando.',
    ],
    juego: '«El desfile»: mi equipo presenta un recorrido de marcha con voces de mando. Gana el que marcha más parejo.',
    casa: {
      texto:
        'Con tu familia, marchen por la casa al ritmo de palmas o de una canción. Uno da las voces: «¡Alto!», «¡A la derecha!». Cambien de comandante.',
      pregunta: '¿Para qué sirve marchar todos al mismo paso?',
    },
    registro: {
      ser: 'Estuve atento y en orden.',
      saber: 'Puedo explicar para qué sirve marchar al paso.',
      hacer: 'Marché al paso del grupo',
    },
  },
  'gi5-calentamiento': {
    concepto:
      'El calentamiento prepara el cuerpo para el ejercicio y ayuda a evitar lesiones. Tiene tres etapas: movilidad, activación y ejercicios específicos.',
    claves: ['primero movilidad', 'luego activación', 'al final, específico', 'dirijo con voz clara'],
    pasos: [
      {
        titulo: 'Muevo articulaciones',
        texto: 'Movilidad: cuello, hombros, cadera, rodillas y tobillos.',
        dibujo: {
          pose: 'estirarArriba',
          x: 0.5,
          flechas: [
            { desde: [0.3, 0.3], hasta: [0.3, 0.05], comba: -0.4 },
            { desde: [0.7, 0.05], hasta: [0.7, 0.3], comba: -0.4 },
          ],
        },
      },
      {
        titulo: 'Activo el cuerpo',
        texto: 'Activación: trote suave y saltitos para subir el pulso.',
        dibujo: { pose: 'trotar', x: 0.42, pelo: 'largo', flecha: { desde: [0.62, 0.15], hasta: [0.92, 0.15] } },
      },
      {
        titulo: 'Hago lo específico',
        texto: 'Ejercicios parecidos a lo que haremos en la clase.',
        dibujo: { pose: 'estocada', x: 0.45 },
      },
    ],
    cancha: [
      'Aprendo las etapas: movilidad, activación y específico.',
      'Con mi equipo preparo un calentamiento de 5 minutos.',
      'Dos equipos dirigen su calentamiento al curso.',
    ],
    juego: '«Juego libre»: el equipo que mejor calentó elige el juego de todo el curso.',
    casa: {
      texto:
        'Dirige un calentamiento de 5 minutos para tu familia: 2 ejercicios de movilidad, 2 de activación y 1 específico. Luego cambien de guía.',
      pregunta: '¿Cuáles son las 3 etapas del calentamiento, en orden?',
    },
    registro: {
      ser: 'Escuché al equipo que dirigía.',
      saber: 'Puedo ordenar las etapas del calentamiento.',
      hacer: 'Dirigí una etapa del calentamiento',
    },
  },
  'gi6-rodamientos': {
    concepto:
      'Un rodamiento es rodar sobre la espalda redonda, siempre en colchoneta. El mentón va al pecho para cuidar el cuello. Si ruedo recto, no me tuerzo a un lado.',
    claves: ['mentón al pecho', 'espalda redonda', 'sólo en colchoneta', 'ruedo recto'],
    pasos: [
      {
        titulo: 'Me pongo en cuclillas',
        texto: 'Manos en la colchoneta, al ancho de los hombros.',
        dibujo: { pose: 'agachado', x: 0.35, objetos: [{ tipo: 'colchoneta', x: 0.05 }] },
      },
      {
        titulo: 'Mentón al pecho',
        texto: 'Meto la cabeza y apoyo la espalda, nunca la cabeza.',
        dibujo: {
          pose: 'rolloPrepara',
          x: 0.4,
          objetos: [{ tipo: 'colchoneta', x: 0.05 }],
          flecha: { desde: [0.3, 0.35], hasta: [0.75, 0.6], comba: -0.4 },
        },
      },
      {
        titulo: 'Ruedo y me levanto',
        texto: 'Rodillas al pecho, ruedo recto y quedo en cuclillas.',
        dibujo: {
          pose: 'gimC',
          x: 0.45,
          pelo: 'largo',
          objetos: [{ tipo: 'colchoneta', x: 0.05 }],
          flecha: { desde: [0.2, 0.3], hasta: [0.8, 0.3], comba: -0.3 },
        },
      },
    ],
    cancha: [
      'Practico la posición en C: mentón y rodillas al pecho.',
      'Rodamiento adelante desde cuclillas, con ayuda.',
      'Rodamiento atrás desde sentado, con ayuda en la cadera.',
      'Rodamiento lateral, como tronco.',
    ],
    juego: '«Circuito de colchonetas»: paso por colchonetas y obstáculos blandos, con cuidado y sin empujar.',
    casa: {
      texto:
        'Sin colchoneta no se rueda. Sobre una frazada, sentado, abraza tus rodillas con el mentón al pecho y mécete atrás y adelante 10 veces.',
      registro: 'Mecedoras con mentón al pecho: ____',
      pregunta: '¿Por qué el mentón va al pecho en el rodamiento?',
    },
    registro: {
      ser: 'Ayudé y cuidé a mi compañero.',
      saber: 'Puedo explicar por qué el mentón va al pecho.',
      hacer: 'Rodamiento adelante en línea recta',
    },
  },
  'gi6-colchoneta': {
    concepto:
      'En la colchoneta practico el rodamiento en C, con el cuerpo agrupado, y en V, con las piernas abiertas. También equilibrios como el avión. Unidos forman una secuencia.',
    claves: ['C: me hago bolita', 'V: piernas abiertas', 'mentón al pecho', 'pido ayuda si dudo'],
    pasos: [
      {
        titulo: 'Me equilibro',
        texto: 'Avión o vela: aguanto 5 segundos sin moverme.',
        dibujo: { pose: 'avion', x: 0.5, pelo: 'largo' },
      },
      {
        titulo: 'Ruedo en C',
        texto: 'Me hago bolita: rodillas y mentón al pecho.',
        dibujo: {
          pose: 'gimC',
          x: 0.45,
          objetos: [{ tipo: 'colchoneta', x: 0.05 }],
          flecha: { desde: [0.2, 0.3], hasta: [0.8, 0.3], comba: -0.3 },
        },
      },
      {
        titulo: 'Ruedo en V',
        texto: 'Piernas abiertas y estiradas; al final empujo con las manos.',
        dibujo: {
          pose: 'gimSentadoV',
          x: 0.45,
          pelo: 'largo',
          objetos: [{ tipo: 'colchoneta', x: 0.05 }],
        },
      },
    ],
    cancha: [
      'Hago equilibrios: avión y vela con apoyo de manos.',
      'Rodamiento en C adelante y atrás.',
      'Rodamiento en V adelante, con ayuda.',
      'Uno un equilibrio con un rodamiento.',
    ],
    juego: '«Estaciones de colchoneta»: por grupos, cambiamos de estación cada 3 minutos.',
    casa: {
      texto:
        'En el piso, sin rodar: aguanta el avión 5 segundos con cada pierna y siéntate en V con las piernas abiertas. Tu familia cuenta los segundos.',
      registro: 'Segundos en avión: ____',
      pregunta: '¿Qué diferencia hay entre el rodamiento en C y en V?',
    },
    registro: {
      ser: 'Superé el miedo con ayuda.',
      saber: 'Puedo explicar la posición en C y en V.',
      hacer: 'Hice el rodamiento en C y en V',
    },
  },
  'gi6-ritmica': {
    concepto:
      'La gimnasia rítmica une los movimientos del cuerpo con la música. Hoy juntamos pasos de una danza de nuestra región con saltos, giros y equilibrios.',
    claves: ['sigo el ritmo', 'cuento los tiempos', 'me luzco al bailar', 'respeto la danza'],
    pasos: [
      {
        titulo: 'Bailo el paso básico',
        texto: 'Aprendo el paso de una danza que todos conocen.',
        dibujo: { pose: 'gimDanza', x: 0.45, pelo: 'largo' },
      },
      {
        titulo: 'Agrego un elemento',
        texto: 'Un salto, un giro o un equilibrio, al ritmo de la música.',
        dibujo: { pose: 'equilibrio', x: 0.4, extras: [{ tipo: 'baston', en: 'manoD' }] },
      },
      {
        titulo: 'Lo presentamos',
        texto: 'Mi grupo une 4 pasos y 2 elementos, y los muestra al curso.',
        dibujo: {
          personas: [
            { pose: 'gimDanza', x: 0.3, pelo: 'largo' },
            { pose: 'gimDanza', x: 0.7, espejo: true },
          ],
        },
      },
    ],
    cancha: [
      'Aprendo pasos básicos de una danza conocida.',
      'Hago saltos, giros y equilibrios al ritmo.',
      'Con mi grupo uno 4 pasos de danza y 2 elementos.',
      'Presentamos nuestra secuencia al curso.',
    ],
    juego: '«Presentación final»: cada grupo muestra su secuencia y todos la aplaudimos.',
    casa: {
      texto:
        'Pregunta a tu familia qué danza de tu región conocen. Que te enseñen un paso; tú les enseñas un giro o un equilibrio. Bailen juntos.',
      pregunta: '¿Qué danza usamos y de qué región es?',
    },
    registro: {
      ser: 'Valoré las danzas de mi cultura.',
      saber: 'Puedo nombrar la danza que usamos y su región.',
      hacer: 'Seguí el ritmo de la música',
    },
  },
  'gi6-rutina': {
    concepto:
      'Una rutina es una serie de elementos unidos sin parar. Elijo 5: un giro, dos rodamientos y dos equilibrios, y los presento con orden y creatividad.',
    claves: ['elijo 5 elementos', 'los uno sin parar', 'empiezo y acabo firme', 'presento con orgullo'],
    pasos: [
      {
        titulo: 'Empiezo con un giro',
        texto: 'Desde firmes doy una vuelta y miro un punto fijo.',
        dibujo: {
          pose: 'gimFirmes',
          x: 0.5,
          flechas: [
            { desde: [0.25, 0.75], hasta: [0.75, 0.75], comba: -0.25 },
            { desde: [0.75, 0.62], hasta: [0.25, 0.62], comba: -0.25 },
          ],
        },
      },
      {
        titulo: 'Ruedo dos veces',
        texto: 'Un rodamiento en C y otro en V, en la colchoneta.',
        dibujo: {
          pose: 'gimC',
          x: 0.45,
          pelo: 'largo',
          objetos: [{ tipo: 'colchoneta', x: 0.05 }],
          flecha: { desde: [0.2, 0.3], hasta: [0.8, 0.3], comba: -0.3 },
        },
      },
      {
        titulo: 'Me equilibro y saludo',
        texto: 'Un avión, otro equilibrio, y termino con los brazos arriba.',
        dibujo: { pose: 'avion', x: 0.5 },
      },
    ],
    cancha: [
      'Elijo 5 elementos: 1 giro, 2 rodamientos, 2 equilibrios.',
      'Ensayo mi rutina con ayuda de una pareja.',
      'Presento mi rutina al grupo.',
    ],
    juego: '«Muestra final»: el curso comenta lo mejor de cada rutina.',
    casa: {
      texto:
        'Dibuja tu rutina en 5 cuadros y explícasela a tu familia. En casa practica sólo los giros y los equilibrios: sin colchoneta no se rueda.',
      pregunta: '¿Qué elementos tiene tu rutina y en qué orden van?',
    },
    registro: {
      ser: 'Presenté con creatividad y respeté a los demás.',
      saber: 'Puedo explicar el orden de mi rutina.',
      hacer: 'Presenté mi rutina completa',
    },
  },
}
