/**
 * La página ilustrada de cada clase de capacidades físicas (ver
 * ../paginaClase.js). Una entrada por guía, con el mismo id de
 * guiasClase/capacidadesJuegos.js.
 *
 * Las marcas son del estudiante contra sí mismo, como manda la guía: nada de
 * «quién saltó más», sólo «mi salto de hoy».
 */

// Poses que no están en figuras.js (misma forma que POSES).
export const poses = {
  // Sentado con las piernas estiradas, manos hacia los pies (flexibilidad).
  capSentadoAlcance: { t: 25, bA: [84, 0], bD: [88, 0], pA: [90, 0], pD: [92, 0] },
  // Flexión de brazos apoyando las rodillas.
  capFlexion: { t: 48, bA: [0, 0], bD: [5, 0], pA: [-38, 105], pD: [-36, 105] },
  // Palmas al compás, frente al pecho.
  capPalmas: { t: 0, bA: [95, 35], bD: [70, 30], pA: [-4, 0], pD: [4, 0] },
  // Caminar con los brazos abiertos (equilibrio); en el banco, a su altura.
  capCaminarBrazos: { t: 0, bA: [-85, 0], bD: [85, 0], pA: [-15, 8], pD: [15, 4] },
  capBanco: { t: 0, bA: [-85, 0], bD: [85, 0], pA: [-15, 8], pD: [15, 4], aire: 0.17 },
  // Salida rápida, el primer paso tras la señal.
  capSalida: { t: 35, bA: [-30, 60], bD: [40, 60], pA: [-25, 50], pD: [45, 80] },
  // Botar el balón parado en un pie.
  capBotarPie: { t: 10, bA: [-60, 10], bD: [25, 30], pA: [0, 0], pD: [55, 100] },
  // Ciempiés: los brazos al frente, sobre los hombros del de adelante.
  capCiempies: { t: 2, bA: [80, 5], bD: [85, 5], pA: [-18, 8], pD: [18, 4] },
  // El guía da la mano a quien camina con los ojos cerrados.
  capGuia: { t: 0, bA: [-8, 6], bD: [70, 0], pA: [-12, 6], pD: [12, 4] },
}

export default {
  'ca4-circuito': {
    concepto:
      'Mi cuerpo tiene capacidades: fuerza, velocidad, coordinación y flexibilidad. En un circuito paso por 4 estaciones y trabajo una en cada una.',
    claves: [
      'una estación a la vez',
      'espero mi turno',
      'hago bien cada ejercicio',
      'respiro y sigo',
    ],
    pasos: [
      {
        titulo: 'Salto con fuerza',
        texto: 'Saltos a pies juntos sobre una línea: fuerza en las piernas.',
        dibujo: {
          pose: 'saltar',
          x: 0.45,
          escala: 0.82,
          objetos: [{ tipo: 'linea', x: 0.3, t: 1.2 }],
          flecha: { desde: [0.2, 0.75], hasta: [0.75, 0.75], comba: 0.35 },
        },
      },
      {
        titulo: 'Corro rápido',
        texto: 'Carreras cortas de 10 metros: velocidad.',
        dibujo: {
          pose: 'correr',
          x: 0.4,
          objetos: [
            { tipo: 'cono', x: 0.1 },
            { tipo: 'cono', x: 0.9 },
          ],
          flecha: { desde: [0.6, 0.35], hasta: [0.85, 0.35] },
        },
      },
      {
        titulo: 'Estiro sin doblar',
        texto: 'Toco la punta de los pies con las rodillas estiradas: flexibilidad.',
        dibujo: { pose: 'tocarPies', x: 0.42, pelo: 'largo' },
      },
    ],
    cancha: [
      'Estación 1: saltos a pies juntos sobre una línea.',
      'Estación 2: carreras de 10 metros.',
      'Estación 3: salto la soga baja con un pie.',
      'Estación 4: toco la punta de los pies sin doblar las rodillas.',
    ],
    juego:
      '«Conciencia corporal»: con los ojos cerrados, toco la parte del cuerpo que nombra mi profe.',
    casa: {
      texto:
        'Arma un circuito de 4 estaciones en tu patio o tu cuarto: saltos, sentadillas, equilibrio y estiramiento. Enséñaselo a tu familia y háganlo juntos.',
      pregunta: '¿Qué capacidad trabajas cuando corres 10 metros?',
    },
    registro: {
      ser: 'Esperé mi turno en cada estación.',
      saber: 'Puedo nombrar la capacidad de cada estación.',
      hacer: 'Completé las 4 estaciones',
    },
  },

  'ca4-fuerza': {
    concepto:
      'La fuerza explosiva es la fuerza que sale de golpe, como en un salto. Si llevo los brazos atrás y después adelante, salto más lejos.',
    claves: [
      'rodillas dobladas',
      'brazos atrás',
      'impulso con los brazos',
      'caigo con los dos pies',
    ],
    pasos: [
      {
        titulo: 'Me agacho',
        texto: 'Pies juntos detrás de la línea. Doblo las rodillas y llevo los brazos atrás.',
        dibujo: {
          pose: 'rodillasFlex',
          x: 0.3,
          objetos: [{ tipo: 'linea', x: 0.32, t: 1 }],
          flecha: { desde: 'manoD', hasta: [0.12, 0.45], comba: -0.3 },
        },
      },
      {
        titulo: 'Salto adelante',
        texto: 'Lanzo los brazos adelante y empujo el piso con fuerza.',
        dibujo: {
          pose: 'saltoLargo',
          x: 0.45,
          flecha: { desde: [0.2, 0.8], hasta: [0.9, 0.75], comba: 0.35 },
        },
      },
      {
        titulo: 'Caigo con los dos pies',
        texto: 'Caigo con las rodillas dobladas y sin irme atrás. Mido mi salto.',
        dibujo: { pose: 'sentadilla', x: 0.5, pelo: 'largo', objetos: [{ tipo: 'cono', x: 0.85 }] },
      },
    ],
    cancha: [
      'Salto a pies juntos desde parado: 3 intentos.',
      'Salto hacia arriba y toco una marca en la pared.',
      'Lanzo el balón con las dos manos desde el pecho.',
      'Tiro de la soga con mi equipo, en equipos parejos.',
    ],
    juego:
      '«La cinchada»: dos equipos mixtos tiran de una soga; gana el que lleva al otro a su lado sin soltarla.',
    casa: {
      texto:
        'Con tu familia, marca una línea con un zapato. Salta a pies juntos 3 veces y que alguien mida con pasos hasta dónde llegaste. Compara con tu primer salto.',
      registro: 'Mi mejor salto: ____ pasos',
      pregunta: '¿Qué haces con los brazos para saltar más lejos?',
    },
    registro: {
      ser: 'Jugué limpio en la cinchada.',
      saber: 'Puedo explicar cómo me ayudan los brazos a saltar.',
      hacer: 'Mi mejor salto a pies juntos (contra mí mismo)',
    },
  },

  'ca4-equilibrio': {
    concepto:
      'El equilibrio es no caerme, quieto o caminando. Con los brazos abiertos y la mirada fija en un punto, mi cuerpo se mantiene firme.',
    claves: ['miro un punto fijo', 'brazos abiertos', 'pasos cortos', 'despacio y tranquilo'],
    pasos: [
      {
        titulo: 'Me paro en un pie',
        texto: 'Levanto un pie, abro los brazos y miro un punto fijo. Cuento los segundos.',
        dibujo: { pose: 'equilibrio', x: 0.45 },
      },
      {
        titulo: 'Camino sobre la línea',
        texto: 'Paso a paso, un pie delante del otro, sin salirme.',
        dibujo: {
          pose: 'capCaminarBrazos',
          x: 0.4,
          pelo: 'largo',
          objetos: [{ tipo: 'linea', x: 0.08, t: 2.4 }],
          flecha: { desde: [0.62, 0.95], hasta: [0.92, 0.95] },
        },
      },
      {
        titulo: 'Paso por el banco',
        texto: 'Subo al banco bajo y lo cruzo despacio, con los brazos abiertos.',
        dibujo: {
          pose: 'capBanco',
          x: 0.45,
          escala: 0.85,
          objetos: [{ tipo: 'banco', x: 0.12, t: 1.4 }],
        },
      },
    ],
    cancha: [
      'Me paro en un pie, con los ojos abiertos y luego cerrados.',
      'Camino sobre una línea o un banco bajo.',
      'Camino sobre la línea con un objeto en la cabeza.',
      'Hago el circuito de equilibrio con obstáculos bajos.',
    ],
    marca: 'pinto un círculo por cada segundo en un pie.',
    juego:
      '«Las garzas»: al silbato todos quedan en un pie; el que se cae ayuda a cuidar a los demás.',
    casa: {
      texto:
        'Párate en un pie mientras alguien de tu familia cuenta los segundos. Prueba con el otro pie y con los ojos cerrados, cerca de una pared.',
      registro: 'Segundos en un pie: ____',
      pregunta: '¿Por qué es más difícil con los ojos cerrados?',
    },
    registro: {
      ser: 'Tuve paciencia y me concentré.',
      saber: 'Puedo decir qué me ayuda a no caerme.',
      hacer: 'Segundos en un pie',
    },
  },

  'ca4-ritmo': {
    concepto:
      'La coordinación es mover brazos y piernas juntos y a tiempo. Con una cueca o un huayño sigo el compás y armo una secuencia con mi grupo.',
    claves: [
      'escucho el tiempo fuerte',
      'cuento hasta 8',
      'brazos y piernas juntos',
      'sonrío y disfruto',
    ],
    pasos: [
      {
        titulo: 'Escucho y aplaudo',
        texto: 'Escucho la música y doy palmas en el tiempo fuerte.',
        dibujo: { pose: 'capPalmas', x: 0.42, pelo: 'largo' },
      },
      {
        titulo: 'Doy pasos al compás',
        texto: 'Camino al ritmo: un paso por cada tiempo.',
        dibujo: {
          pose: 'caminar',
          x: 0.42,
          flecha: { desde: [0.64, 0.5], hasta: [0.9, 0.5] },
        },
      },
      {
        titulo: 'Armo mi secuencia',
        texto: 'Con mi grupo juntamos 8 tiempos de movimientos y los presentamos.',
        dibujo: {
          escala: 0.85,
          personas: [
            { pose: 'brazosArriba', x: 0.3 },
            { pose: 'festejar', x: 0.7, espejo: true, pelo: 'largo' },
          ],
        },
      },
    ],
    cancha: [
      'Doy palmas y pasos al compás de una cueca o un huayño.',
      'Repito una secuencia de 4 movimientos al ritmo.',
      'Con mi grupo creo una secuencia de 8 tiempos.',
      'Presentamos la secuencia al curso.',
    ],
    juego:
      '«Estatuas musicales»: bailo con música folclórica y, cuando para, me quedo quieto como estatua.',
    casa: {
      texto:
        'Pon una música boliviana que le guste a tu familia. Enséñales tu secuencia de 8 tiempos y bailen juntos.',
      pregunta: '¿Qué música usamos en la clase y de dónde es?',
    },
    registro: {
      ser: 'Valoré la música de mi cultura.',
      saber: 'Puedo contar los 8 tiempos de mi secuencia.',
      hacer: 'Seguí el compás de la música',
    },
  },

  'ca4-reaccion': {
    concepto:
      'La velocidad de reacción es cuánto tardo en moverme después de una señal. Unas señales las oigo (silbato) y otras las veo (la mano de mi profe).',
    claves: ['atento a la señal', 'salgo de una vez', 'miro y escucho', 'respeto las reglas'],
    pasos: [
      {
        titulo: 'Estoy atento',
        texto: 'Espero la señal quieto y concentrado, sin adelantarme.',
        dibujo: {
          pose: 'rodillasFlex',
          x: 0.35,
          objetos: [{ tipo: 'silbato', x: 0.8, y: 0.3, t: 2.2 }],
        },
      },
      {
        titulo: 'Salgo rápido',
        texto: 'Al oír o ver la señal, salgo corriendo de una vez.',
        dibujo: {
          pose: 'capSalida',
          x: 0.35,
          pelo: 'largo',
          flecha: { desde: [0.6, 0.4], hasta: [0.9, 0.4] },
        },
      },
      {
        titulo: 'Atrapo la bandera',
        texto: 'Cuando dicen mi número, corro y robo la bandera antes que el otro.',
        dibujo: {
          personas: [
            { pose: 'correr', x: 0.25 },
            { pose: 'correr', x: 0.82, espejo: true, pelo: 'largo' },
          ],
          objetos: [{ tipo: 'bandera', x: 0.5, t: 0.9 }],
        },
      },
    ],
    cancha: [
      'Salgo corriendo cuando suena el silbato.',
      'Salgo cuando mi profe baja la mano.',
      'Salgo sentado, echado o de espaldas.',
      'En parejas, atrapo una regla que mi compañero suelta.',
    ],
    juego:
      '«La bandera»: cada uno tiene un número; al oírlo, corro a robar la bandera. Gana quien la lleva a su lado.',
    casa: {
      texto:
        'Juega con tu familia a atrapar una regla o un lápiz largo: alguien lo suelta sin avisar y tú lo atrapas. Hazlo 10 veces.',
      registro: 'Lo atrapé: ____ de 10',
      pregunta: '¿A qué señal reaccionas más rápido: la que ves o la que oyes?',
    },
    registro: {
      ser: 'Respeté las reglas del juego.',
      saber: 'Puedo explicar qué es la velocidad de reacción.',
      hacer: 'Reaccioné a señales que veo y que oigo',
    },
  },

  'ca5-circuito': {
    concepto:
      'Las capacidades condicionales son resistencia, velocidad, fuerza y flexibilidad. En 4 estaciones descubro en cuál soy más fuerte y cuál me cuesta más.',
    claves: [
      'trote sin parar',
      'técnica antes que rapidez',
      'estiro sin rebotes',
      'mi equipo suma',
    ],
    pasos: [
      {
        titulo: 'Troto sin parar',
        texto: 'Resistencia: troto 3 minutos y todavía puedo hablar.',
        dibujo: {
          pose: 'trotar',
          x: 0.4,
          pelo: 'largo',
          flecha: { desde: [0.62, 0.5], hasta: [0.9, 0.5] },
        },
      },
      {
        titulo: 'Hago fuerza',
        texto: 'Fuerza: sentadillas y flexiones apoyando las rodillas.',
        dibujo: { pose: 'capFlexion', x: 0.45 },
      },
      {
        titulo: 'Estiro 15 segundos',
        texto: 'Flexibilidad: estiro despacio y me quedo quieto 15 segundos.',
        dibujo: { pose: 'estocada', x: 0.45, pelo: 'largo' },
      },
    ],
    cancha: [
      'Resistencia: troto 3 minutos sin parar.',
      'Velocidad: carreras de 20 metros.',
      'Fuerza: sentadillas y flexiones apoyando las rodillas.',
      'Flexibilidad: estiramientos de 15 segundos.',
    ],
    juego:
      '«Todos suman»: juego cooperativo; el equipo junta las repeticiones de todos y gana si llega a la meta.',
    casa: {
      texto:
        'Con tu familia: 10 sentadillas, 1 minuto de marcha en el sitio y 3 estiramientos de 15 segundos. Anoten quién lo completó.',
      pregunta: '¿Qué capacidad trabajas cuando troto 3 minutos sin parar?',
    },
    registro: {
      ser: 'Cooperé con mi equipo.',
      saber: 'Puedo nombrar las 4 capacidades condicionales.',
      hacer: 'Completé las 4 estaciones',
    },
  },

  'ca5-cooperativos': {
    concepto:
      'En un juego cooperativo nadie gana solo: el equipo llega junto. Cada uno pone su fuerza, su velocidad o su equilibrio para ayudar. Eso es el ayni.',
    claves: [
      'nadie se queda atrás',
      'nos ponemos de acuerdo',
      'ayudo al que lo necesita',
      'llegamos juntos',
    ],
    pasos: [
      {
        titulo: 'Somos un ciempiés',
        texto: 'Nos tomamos de los hombros y avanzamos al mismo paso.',
        dibujo: {
          // El de adelante va primero para que las manos del de atrás queden encima.
          personas: [
            { pose: 'caminar', x: 0.62 },
            { pose: 'capCiempies', x: 0.34, pelo: 'largo' },
          ],
          flecha: { desde: [0.75, 0.25], hasta: [0.95, 0.25] },
        },
      },
      {
        titulo: 'Llevamos el balón',
        texto: 'Entre dos llevamos el balón sin usar las manos.',
        dibujo: {
          personas: [
            { pose: 'parado', x: 0.36 },
            { pose: 'parado', x: 0.66, espejo: true, pelo: 'largo' },
          ],
          balon: { tipo: 'balon', x: 0.51, y: 0.5 },
        },
      },
      {
        titulo: 'Cabemos en la isla',
        texto: 'Quitan aros y todo el equipo se ayuda para caber en los que quedan.',
        dibujo: {
          personas: [
            { pose: 'parado', x: 0.37 },
            { pose: 'parado', x: 0.63, espejo: true, pelo: 'largo' },
          ],
          objetos: [{ tipo: 'aro', x: 0.5, t: 1.4 }],
        },
      },
    ],
    cancha: [
      'Carrera de ciempiés: el equipo tomado de los hombros.',
      'Llevo un balón con mi pareja sin usar las manos.',
      'Relevos llevando a un compañero de la mano.',
      'Reto de flexibilidad en parejas.',
    ],
    juego:
      '«Islas»: van quitando aros y todo el equipo debe caber en los que quedan. Ganamos si nadie queda afuera.',
    casa: {
      texto:
        'Con alguien de tu familia, lleven un globo o una pelota de papel entre las espaldas sin usar las manos, de un lado al otro del cuarto.',
      pregunta: '¿Qué es el ayni? Da un ejemplo de la clase.',
    },
    registro: {
      ser: 'Hice ayni: ayudé a quien lo necesitaba.',
      saber: 'Puedo explicar qué es el ayni.',
      hacer: 'Participé en todos los retos',
    },
  },

  'ca5-flexibilidad': {
    concepto:
      'La flexibilidad es mover mis articulaciones con amplitud. Se gana estirando despacio y sin rebotes: al final de la clase llego más lejos.',
    claves: [
      'despacio, sin rebotes',
      'respiro al estirar',
      'me quedo quieto',
      'no duele, tira suave',
    ],
    pasos: [
      {
        titulo: 'Me mido al inicio',
        texto: 'Sentado, con las piernas estiradas, llevo las manos hacia los pies.',
        dibujo: {
          pose: 'capSentadoAlcance',
          x: 0.32,
          flecha: { desde: 'manos', hasta: [0.88, 0.85] },
        },
      },
      {
        titulo: 'Estiro sin rebotes',
        texto: 'Llego hasta donde tira suave y me quedo quieto, respirando.',
        dibujo: { pose: 'tocarPies', x: 0.42, pelo: 'largo' },
      },
      {
        titulo: 'Salto la soga',
        texto: 'Coordinación: salto la soga con distintos pasos.',
        dibujo: { pose: 'saltarCuerda', x: 0.5, extras: [{ tipo: 'cuerdaSaltar' }] },
      },
    ],
    cancha: [
      'Mido mi flexibilidad sentado, con una regla.',
      'Hago estiramientos quieto, sin rebotes.',
      'Salto la soga con distintos pasos.',
      'Me vuelvo a medir y comparo.',
    ],
    juego:
      '«El espejo»: en parejas, uno hace movimientos lentos de estiramiento y el otro los copia igualito.',
    casa: {
      texto:
        'Sentado en el piso, estira las piernas y lleva las manos a los pies, despacio. Que alguien de tu familia mire si llegas más lejos tras 3 intentos.',
      pregunta: '¿Por qué no hay que estirar con rebotes?',
    },
    registro: {
      ser: 'Tuve paciencia con mi cuerpo.',
      saber: 'Puedo explicar por qué se estira sin rebotes.',
      hacer: 'Mejoré mi flexibilidad en la clase',
    },
  },

  'ca6-equilibrio': {
    concepto:
      'El equilibrio estático es quedarme quieto sin caer, como el flamenco. El dinámico es no caerme mientras me muevo, como al cruzar un banco.',
    claves: ['miro un punto fijo', 'abdomen firme', 'brazos que ayudan', 'tomo agua a tiempo'],
    pasos: [
      {
        titulo: 'Quieto: el avión',
        texto: 'Equilibrio estático: me inclino, estiro una pierna atrás y aguanto.',
        dibujo: { pose: 'avion', x: 0.5, pelo: 'largo' },
      },
      {
        titulo: 'En movimiento',
        texto: 'Equilibrio dinámico: cruzo el banco bajo sin caerme.',
        dibujo: {
          pose: 'capBanco',
          x: 0.45,
          escala: 0.85,
          objetos: [{ tipo: 'banco', x: 0.12, t: 1.4 }],
          flecha: { desde: [0.68, 0.45], hasta: [0.94, 0.45] },
        },
      },
      {
        titulo: 'Con balón',
        texto: 'Boto el balón parado en un pie.',
        dibujo: {
          pose: 'capBotarPie',
          x: 0.4,
          balon: { tipo: 'balon', en: 'manoD', dy: 0.2 },
        },
      },
    ],
    cancha: [
      'Equilibrio quieto: avión, flamenco y sobre una línea.',
      'Equilibrio en movimiento: camino sobre un banco bajo.',
      'Boto el balón parado en un pie.',
      'Tomo agua antes, durante y después.',
    ],
    marca: 'pinto un círculo por cada segundo en equilibrio.',
    juego: '«Las garzas con balón»: en un pie, nos pasamos un balón en círculo sin bajar el pie.',
    casa: {
      texto:
        'Haz el avión y el flamenco cerca de una pared. Que alguien de tu familia cuente tus segundos. Después enséñale a hacerlo.',
      registro: 'Segundos en el avión: ____',
      pregunta: '¿Qué diferencia hay entre equilibrio estático y dinámico?',
    },
    registro: {
      ser: 'Tomé agua sin que me lo recuerden.',
      saber: 'Puedo dar un ejemplo de equilibrio estático y uno dinámico.',
      hacer: 'Segundos de equilibrio estático',
    },
  },

  'ca6-avanzado': {
    concepto:
      'Mi cuerpo sabe dónde está cada parte aunque no mire: los pies, los tobillos y el oído me avisan. Con los ojos cerrados lo pongo a prueba.',
    claves: ['siento mis pies', 'abdomen firme', 'recupero sin caer', 'guío con cuidado'],
    pasos: [
      {
        titulo: 'Cierro los ojos',
        texto: 'En un pie y con los ojos cerrados, siento cómo mis pies me sostienen.',
        dibujo: { pose: 'equilibrio', x: 0.45, pelo: 'largo' },
      },
      {
        titulo: 'Sobre algo blando',
        texto: 'En la colchoneta o una chompa doblada cuesta más: me afirmo.',
        dibujo: { pose: 'equilibrio', x: 0.45, objetos: [{ tipo: 'colchoneta', x: 0.2, t: 0.8 }] },
      },
      {
        titulo: 'Guío a mi compañero',
        texto: 'Mi compañero cruza la soga con los ojos cerrados y yo lo guío de la mano.',
        dibujo: {
          personas: [
            { pose: 'capCaminarBrazos', x: 0.32 },
            { pose: 'capGuia', x: 0.7, espejo: true, pelo: 'largo' },
          ],
          objetos: [{ tipo: 'linea', x: 0.05, t: 2.5 }],
        },
      },
    ],
    cancha: [
      'Me paro en un pie con los ojos cerrados.',
      'Me equilibro sobre una colchoneta o una chompa doblada.',
      'Aguanto en un pie mientras mi compañero me empuja suave.',
      'Hago el circuito de equilibrio a baja altura.',
    ],
    marca: 'pinto un círculo por cada segundo con ojos cerrados.',
    juego:
      '«La cuerda floja»: recorro una soga en el suelo con los ojos cerrados y un guía; gano si no piso fuera.',
    casa: {
      texto:
        'Junto a una pared, párate en un pie con los ojos cerrados. Alguien de tu familia cuenta los segundos y te cuida para que no te caigas.',
      registro: 'Segundos con ojos cerrados: ____',
      pregunta: '¿Qué partes del cuerpo te ayudan a no caerte?',
    },
    registro: {
      ser: 'Guié con cuidado a mi compañero.',
      saber: 'Puedo decir qué partes del cuerpo me ayudan.',
      hacer: 'Segundos con los ojos cerrados',
    },
  },

  'ca6-evaluacion': {
    concepto:
      'Hoy tomo mis marcas en 4 pruebas. No me comparo con nadie: el próximo trimestre trato de superar mi propia marca.',
    claves: ['me comparo conmigo', 'buena técnica', 'doy lo mejor', 'anoto mi marca'],
    pasos: [
      {
        titulo: 'Flexibilidad',
        texto: 'Sentado, llevo las manos hacia los pies y mido con la regla.',
        dibujo: { pose: 'capSentadoAlcance', x: 0.32, pelo: 'largo' },
      },
      {
        titulo: 'Salto y fuerza',
        texto: 'Salto a pies juntos y hago flexiones apoyando las rodillas en 30 s.',
        dibujo: {
          pose: 'capFlexion',
          x: 0.45,
          objetos: [{ tipo: 'cronometro', x: 0.15, y: 0.3, t: 1.4 }],
        },
      },
      {
        titulo: 'Resistencia',
        texto: 'Troto sin parar mientras puedo hablar. Cuento los minutos.',
        dibujo: {
          pose: 'trotar',
          x: 0.4,
          flecha: { desde: [0.62, 0.5], hasta: [0.9, 0.5] },
        },
      },
    ],
    cancha: [
      'Flexibilidad: sentado, manos hacia los pies, con regla.',
      'Fuerza de piernas: salto a pies juntos.',
      'Fuerza de brazos: flexiones apoyando las rodillas en 30 segundos.',
      'Resistencia: minutos de trote sin parar, pudiendo hablar.',
    ],
    juego:
      '«Juego libre»: el curso elige un juego y lo jugamos todos, con las reglas que acordamos.',
    casa: {
      texto:
        'Cuéntale a tu familia tus 4 marcas de hoy. Elijan juntos una prueba para practicar 10 minutos cada semana.',
      pregunta: '¿Con quién comparas tu marca de hoy? ¿Por qué?',
    },
    registro: {
      ser: 'Me comparé conmigo mismo, no con otros.',
      saber: 'Puedo decir qué capacidad mide cada prueba.',
      hacer: 'Completé las 4 pruebas',
    },
  },
}
