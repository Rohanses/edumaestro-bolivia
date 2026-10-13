/**
 * La página ilustrada de cada clase de salud (ver ../paginaClase.js). Una
 * entrada por guía, con el mismo id de guiasClase/salud.js.
 *
 * Los dos cuidados de la guía valen aquí igual: peso y talla son de cada uno
 * (nada de comparar ni de leerlos en voz alta) y la comida es energía para
 * jugar, nunca dieta. Las guías de salud no traen un juego con nombre: el
 * «juego» de cada hoja sale de su calentamiento o de sus ejercicios.
 */

// Poses que no están en figuras.js (misma forma que POSES).
export const poses = {
  // Echado de espaldas, con una mano sobre la barriga.
  salEchado: { t: -90, bA: [60, 0], bD: [100, -5], pA: [88, 0], pD: [92, 0] },
  // Las manos juntas al frente, lavándose.
  salLavarse: { t: 5, bA: [55, 75], bD: [60, 70], pA: [-4, 0], pD: [4, 0] },
  // La mano sobre la cabeza de la pareja, para marcar su talla.
  salMedir: { t: 0, bA: [-8, 6], bD: [125, 15], pA: [-4, 0], pD: [4, 0] },
  // La mano en la frente: «me duele la cabeza».
  salCabeza: { t: 0, bA: [-8, 6], bD: [150, 70], pA: [-4, 0], pD: [4, 0], brazoEncima: true },
  // Inclinado con las manos en las rodillas: cansado, sudando.
  salCansado: { t: 35, bA: [25, 0], bD: [30, 0], pA: [10, 25], pD: [20, 25] },
}

// Dos escenas que se repiten: medir la talla en parejas y lavarse.
const medirTalla = {
  personas: [
    { pose: 'parado', x: 0.3 },
    { pose: 'salMedir', x: 0.58, espejo: true, pelo: 'largo' },
  ],
  objetos: [{ tipo: 'cinta', x: 0.1 }],
}
const lavarse = (pelo = 'corto') => ({
  pose: 'salLavarse',
  x: 0.4,
  pelo,
  objetos: [{ tipo: 'jabon', x: 0.6, y: 0.45 }],
})

export default {
  'sa4-hidratacion': {
    concepto:
      'Mi cuerpo necesita agua para jugar. Cuando corro, sudo y respiro rápido, y pierdo agua. En la altura el aire es seco: tomo agua antes de tener sed.',
    claves: [
      'agua antes de la sed',
      'agua mejor que refresco',
      'traigo mi botella',
      'pausa de agua',
    ],
    pasos: [
      {
        titulo: 'Juego y pierdo agua',
        texto: 'Al correr sudo y respiro rápido: mi cuerpo pierde agua.',
        dibujo: { pose: 'correr', x: 0.4, flecha: { desde: [0.62, 0.35], hasta: [0.9, 0.35] } },
      },
      {
        titulo: 'Paro a tomar agua',
        texto: 'Entre estación y estación tomo unos tragos, aunque no tenga sed.',
        dibujo: { pose: 'beber', x: 0.4, pelo: 'largo', objetos: [{ tipo: 'vaso', x: 0.75 }] },
      },
      {
        titulo: 'Conozco las señales',
        texto: 'Boca seca, cansancio o dolor de cabeza: mi cuerpo me pide agua.',
        dibujo: { pose: 'salCabeza', x: 0.42, objetos: [{ tipo: 'vaso', x: 0.78 }] },
      },
    ],
    cancha: [
      'Hago el circuito de 3 estaciones, con agua entre cada una.',
      'Aprendo las señales: boca seca, cansancio, dolor de cabeza.',
      'Juego en equipos y paso por el puesto de agua.',
    ],
    juego:
      '«Puesto de agua»: jugamos en equipos y nadie sigue jugando sin pasar antes por el puesto de agua.',
    casa: {
      texto:
        'Durante 3 días, marca un palito por cada vaso de agua que tomas. Invita a tu familia a contar sus vasos también.',
      registro: 'Vasos de agua hoy: ____',
      pregunta: '¿Por qué en la altura hay que tomar agua antes de tener sed?',
    },
    registro: {
      ser: 'Traje mi botella de agua.',
      saber: 'Puedo nombrar 2 señales de que necesito agua.',
      hacer: 'Completé el circuito con mis pausas de agua',
    },
  },

  'sa4-medidas': {
    concepto:
      'Mi talla es cuánto mido y mi peso es cuánto peso. Cada cuerpo crece a su ritmo: mis medidas son mías y no las comparo con las de nadie.',
    claves: [
      'mis medidas son mías',
      'sin zapatos, derechito',
      'mido con cuidado',
      'me aseo al terminar',
    ],
    pasos: [
      {
        titulo: 'Me paro derecho',
        texto: 'Sin zapatos, con la espalda y los talones pegados a la pared.',
        dibujo: { pose: 'parado', x: 0.4, objetos: [{ tipo: 'cinta', x: 0.2 }] },
      },
      {
        titulo: 'Mi pareja me mide',
        texto: 'Marca justo encima de mi cabeza. El peso lo veo en privado con mi profe.',
        dibujo: medirTalla,
      },
      {
        titulo: 'Me aseo',
        texto: 'Me lavo las manos y me cambio la polera después de la clase.',
        dibujo: lavarse('largo'),
      },
    ],
    cancha: [
      'Mido la talla de mi pareja contra la pared, sin zapatos.',
      'Me peso en privado con mi profe y anoto sólo lo mío.',
      'Aprendo hábitos de higiene: manos, ropa y polera limpia.',
    ],
    juego:
      '«De pies a cabeza»: muevo cada parte del cuerpo que nombra mi profe, desde los pies hasta la cabeza.',
    casa: {
      texto:
        'Con tu familia, peguen un papel en una puerta y marquen la talla de cada uno con su nombre. Al final del año vuelvan a medirse.',
      pregunta: '¿Por qué no comparamos nuestras medidas con las de otros?',
    },
    registro: {
      ser: 'Respeté el cuerpo y los datos de los demás.',
      saber: 'Puedo decir 3 hábitos de higiene después del deporte.',
      hacer: 'Medí la talla de mi pareja con cuidado',
    },
  },

  'sa4-respiracion': {
    concepto:
      'El diafragma es el músculo que me hace respirar. Si respiro profundo, se infla mi barriga y llega más oxígeno, el combustible de mis músculos.',
    claves: ['aire por la nariz', 'se infla la barriga', 'suelto despacio', 'silencio y calma'],
    pasos: [
      {
        titulo: 'Mano en el ombligo',
        texto: 'Echado, pongo una mano en el ombligo y siento cómo sube y baja.',
        dibujo: { pose: 'salEchado', x: 0.5, pelo: 'largo' },
      },
      {
        titulo: 'Cuento en reposo',
        texto: 'Sentado y quieto, cuento cuántas veces respiro en un minuto.',
        dibujo: {
          pose: 'sentadoPiernasCruz',
          x: 0.45,
          objetos: [{ tipo: 'cronometro', x: 0.82, y: 0.35, t: 1.4 }],
        },
      },
      {
        titulo: 'Corro y me recupero',
        texto: 'Después de correr respiro más rápido. Con 5 respiraciones profundas me calmo.',
        dibujo: {
          pose: 'respirar',
          x: 0.42,
          flecha: { desde: [0.9, 0.08], hasta: [0.62, 0.18], comba: 0.2 },
        },
      },
    ],
    cancha: [
      'Respiro con la barriga, echado, con una mano en el ombligo.',
      'Cuento mis respiraciones en un minuto: quieto y después de correr.',
      'Juego a atrapar y me recupero con 5 respiraciones profundas.',
    ],
    juego: '«Atrapa y respira»: si me atrapan, hago 5 respiraciones profundas y vuelvo a jugar.',
    casa: {
      texto:
        'Antes de dormir, echado, pon un cuaderno sobre tu barriga y míralo subir y bajar 10 veces. Enséñaselo a tu familia.',
      pregunta: '¿Qué músculo te ayuda a respirar?',
    },
    registro: {
      ser: 'Guardé silencio en el ejercicio de calma.',
      saber: 'Puedo explicar qué hace el diafragma.',
      hacer: 'Respiré con el diafragma',
    },
  },

  'sa4-energia': {
    concepto:
      'Los alimentos son la energía para jugar. Unos dan energía (papa, quinua, maíz), otros ayudan a crecer (huevo, tarwi, habas) y otros protegen (frutas y verduras).',
    claves: ['como para jugar', 'alimentos de aquí', 'fruta y verdura', 'como antes de jugar'],
    pasos: [
      {
        titulo: 'Me dan energía',
        texto: 'La papa, la quinua y el maíz me dan energía para correr y saltar.',
        dibujo: { pose: 'correr', x: 0.4, flecha: { desde: [0.62, 0.35], hasta: [0.9, 0.35] } },
      },
      {
        titulo: 'Me ayudan a crecer',
        texto: 'El huevo, el tarwi, las habas y el queso me ayudan a crecer fuerte.',
        dibujo: {
          pose: 'festejar',
          x: 0.4,
          pelo: 'largo',
          objetos: [
            { tipo: 'huevo', x: 0.78 },
            { tipo: 'huevo', x: 0.88 },
          ],
        },
      },
      {
        titulo: 'Me protegen',
        texto: 'Las frutas y las verduras me cuidan para no enfermarme.',
        dibujo: {
          pose: 'parado',
          x: 0.38,
          objetos: [
            { tipo: 'manzana', x: 0.72 },
            { tipo: 'platano', x: 0.88 },
          ],
        },
      },
    ],
    cancha: [
      'Corro al rincón del grupo de alimentos que nombra mi profe.',
      'Hago el circuito de juegos con carteles de alimentos.',
      'Clasifico tarjetas de alimentos corriendo en relevos.',
    ],
    juego:
      '«Los alimentos»: cada rincón es un grupo; al silbato corro al que nombra mi profe sin equivocarme.',
    casa: {
      texto:
        'Con tu familia, miren el almuerzo y digan qué alimento da energía, cuál ayuda a crecer y cuál protege.',
      pregunta: '¿Qué alimento de tu casa te da energía para jugar?',
    },
    registro: {
      ser: 'Compartí con respeto lo que come mi familia.',
      saber: 'Puedo poner alimentos en sus 3 grupos.',
      hacer: 'Completé el circuito',
    },
  },

  'sa5-hidratacion': {
    concepto:
      'En una actividad larga pierdo agua al sudar y al respirar, y en la altura más. Tomo agua antes, durante y después: el agua es mejor que el refresco.',
    claves: [
      'antes, durante, después',
      'tragos pequeños',
      'agua, no refresco',
      'traigo mi botella',
    ],
    pasos: [
      {
        titulo: 'Tomo antes',
        texto: 'Antes de empezar tomo unos tragos de agua.',
        dibujo: { pose: 'beber', x: 0.4, objetos: [{ tipo: 'vaso', x: 0.75 }] },
      },
      {
        titulo: 'Paro cada 5 minutos',
        texto: 'En la actividad larga paro cada 5 minutos a tomar agua.',
        dibujo: {
          pose: 'trotar',
          x: 0.38,
          pelo: 'largo',
          objetos: [
            { tipo: 'cronometro', x: 0.82, y: 0.3, t: 1.4 },
            { tipo: 'vaso', x: 0.85 },
          ],
        },
      },
      {
        titulo: 'Tomo después',
        texto: 'Al terminar tomo agua otra vez. Elijo agua: el refresco tiene mucha azúcar.',
        dibujo: { pose: 'beber', x: 0.4, pelo: 'largo', objetos: [{ tipo: 'vaso', x: 0.75 }] },
      },
    ],
    cancha: [
      'Hago 15 minutos de actividad, con agua cada 5 minutos.',
      'Comparo cómo me siento con y sin pausa de agua.',
      'Juego en equipos con puesto de agua.',
    ],
    juego:
      '«Puesto de agua»: jugamos en equipos y todos pasamos por el puesto de agua antes de seguir.',
    casa: {
      texto:
        'Anota cuánta agua tomas antes, durante y después de jugar en casa. Pregunta a tu familia si toman agua o refresco al trabajar.',
      pregunta: '¿Por qué es mejor el agua que el refresco para hacer deporte?',
    },
    registro: {
      ser: 'Traje mi botella de agua.',
      saber: 'Puedo explicar cuándo y cuánto tomar agua.',
      hacer: 'Completé la actividad con mis pausas de agua',
    },
  },

  'sa5-medidas': {
    concepto:
      'Cada cuerpo crece a su ritmo. Comparo mi talla de hoy con la del año pasado, no con la de mi compañero. La higiene cuida mi cuerpo en el deporte.',
    claves: ['me comparo conmigo', 'mis datos son míos', 'pies limpios y secos', 'ropa limpia'],
    pasos: [
      {
        titulo: 'Mido a mi pareja',
        texto: 'Sin zapatos y contra la pared, marco justo encima de su cabeza.',
        dibujo: medirTalla,
      },
      {
        titulo: 'Me peso en privado',
        texto: 'El peso lo veo con mi profe y anoto sólo lo mío.',
        dibujo: { pose: 'parado', x: 0.35, objetos: [{ tipo: 'balanza', x: 0.75 }] },
      },
      {
        titulo: 'Cuido mis pies',
        texto: 'Pies limpios y secos, medias limpias: así no salen hongos.',
        dibujo: lavarse(),
      },
    ],
    cancha: [
      'Mido la talla de mi pareja contra la pared.',
      'Me peso en privado con mi profe.',
      'Aprendo a cuidar mis pies, mi ropa y mi aseo.',
    ],
    juego:
      '«De pies a cabeza»: muevo cada parte del cuerpo que nombra mi profe, desde los pies hasta la cabeza.',
    casa: {
      texto:
        'Pregunta a tu familia tu talla del año pasado (o busca una marca vieja en la puerta) y compárala con la de hoy.',
      registro: 'Crecí: ____ cm',
      pregunta: '¿Con quién comparas tu talla? ¿Por qué?',
    },
    registro: {
      ser: 'Respeté los datos de los demás.',
      saber: 'Puedo explicar cómo cuido mis pies en el deporte.',
      hacer: 'Medí con cuidado a mi pareja',
    },
  },

  'sa5-respiracion': {
    concepto:
      'Cuando juego fuerte o estoy nervioso, el corazón late rápido. Si respiro despacio, le digo a mi cuerpo que se calme y mi pulso baja.',
    claves: ['tomo aire en 4', 'suelto en 4', 'cuento mi pulso', 'calma antes de tirar'],
    pasos: [
      {
        titulo: 'Me tomo el pulso',
        texto: 'Cuento mis latidos 15 segundos y multiplico por 4.',
        dibujo: { pose: 'pulso', x: 0.4, objetos: [{ tipo: 'corazon', x: 0.8, y: 0.4, t: 1.6 }] },
      },
      {
        titulo: 'Respiro 4-4',
        texto: 'Tomo aire contando hasta 4 y lo suelto contando hasta 4.',
        dibujo: {
          pose: 'respirar',
          x: 0.42,
          pelo: 'largo',
          flecha: { desde: [0.9, 0.08], hasta: [0.62, 0.18], comba: 0.2 },
        },
      },
      {
        titulo: 'Respiro y tiro',
        texto: 'Antes del tiro libre respiro despacio y después tiro tranquilo.',
        dibujo: {
          pose: 'tiroSoltar',
          x: 0.3,
          escala: 0.85,
          balon: { tipo: 'basquet', x: 0.62, y: 0.15 },
          objetos: [{ tipo: 'canasta', x: 0.75 }],
        },
      },
    ],
    cancha: [
      'Me tomo el pulso después del juego.',
      'Respiro 4-4 durante 3 minutos.',
      'Me tomo el pulso otra vez: ¿bajó?',
      'Hago tiros libres con y sin respirar antes.',
    ],
    juego:
      '«Tiros con calma»: hago tiros libres con y sin respirar antes, y comparo cuándo encesto más.',
    casa: {
      texto:
        'Marcha rápido en el sitio 1 minuto, tómate el pulso, respira 4-4 y vuelve a tomártelo. Enséñaselo a tu familia.',
      registro: 'Mi pulso bajó de ____ a ____',
      pregunta: '¿Cuándo puedes usar la respiración 4-4?',
    },
    registro: {
      ser: 'Respeté el silencio del grupo.',
      saber: 'Puedo explicar por qué respirar despacio me calma.',
      hacer: 'Practiqué la respiración 4-4',
    },
  },

  'sa5-balance': {
    concepto:
      'Los alimentos son la energía de mi cuerpo. Cuanto más me muevo, más energía gasto y más rápido late mi corazón. Quinua, maíz, papa y tarwi rinden.',
    claves: [
      'más movimiento, más gasto',
      'mi pulso me avisa',
      'alimentos de mi región',
      'como para rendir',
    ],
    pasos: [
      {
        titulo: 'Camino',
        texto: 'Caminar gasta poca energía: mi pulso sube un poco.',
        dibujo: { pose: 'caminar', x: 0.42, flecha: { desde: [0.62, 0.45], hasta: [0.82, 0.45] } },
      },
      {
        titulo: 'Troto',
        texto: 'Trotar gasta más energía: mi pulso sube más.',
        dibujo: {
          pose: 'trotar',
          x: 0.4,
          pelo: 'largo',
          flecha: { desde: [0.62, 0.45], hasta: [0.88, 0.45] },
        },
      },
      {
        titulo: 'Corro',
        texto: 'Correr gasta mucha energía: mi corazón late fuerte.',
        dibujo: {
          pose: 'correr',
          x: 0.38,
          objetos: [{ tipo: 'corazon', x: 0.84, y: 0.3, t: 1.6 }],
        },
      },
    ],
    cancha: [
      'Camino, troto y corro: tres juegos de distinta intensidad.',
      'Me tomo el pulso al final de cada juego.',
      'Hago el relevo de tarjetas de alimentos de mi región.',
    ],
    juego:
      '«Relevo de alimentos»: por equipos, corro a traer una tarjeta con un alimento de mi región y vuelvo.',
    casa: {
      texto:
        'Con tu familia, nombren 3 alimentos de su región que dan energía. Pregunten cuál comían los abuelos para trabajar.',
      pregunta: '¿Qué juego gastó más energía? ¿Cómo lo supiste?',
    },
    registro: {
      ser: 'Valoré los alimentos de mi región.',
      saber: 'Puedo explicar por qué sube mi pulso al correr.',
      hacer: 'Participé en los tres juegos',
    },
  },

  'sa6-alimentacion': {
    concepto:
      'Un buen desayuno me da energía para el deporte: algo que dé energía, algo para crecer, algo que proteja y un líquido. Después de jugar, me aseo.',
    claves: [
      'desayuno antes de jugar',
      'alimentos de mi casa',
      'mis datos son míos',
      'me aseo al terminar',
    ],
    pasos: [
      {
        titulo: 'Armo mi desayuno',
        texto: 'Energía, crecer, proteger y un líquido: así armo mi desayuno.',
        dibujo: {
          pose: 'parado',
          x: 0.3,
          pelo: 'largo',
          objetos: [
            { tipo: 'vaso', x: 0.58 },
            { tipo: 'huevo', x: 0.72 },
            { tipo: 'manzana', x: 0.86 },
          ],
        },
      },
      {
        titulo: 'Me mido',
        texto: 'Talla en parejas; el peso, en privado con mi profe.',
        dibujo: medirTalla,
      },
      {
        titulo: 'Me aseo',
        texto: 'Termino el circuito en la estación de higiene: manos, cara y polera.',
        dibujo: lavarse(),
      },
    ],
    cancha: [
      'Mido la talla en parejas; el peso, en privado con mi profe.',
      'Hago el circuito de capacidades.',
      'Al final paso por las estaciones de higiene.',
    ],
    juego: '«Circuito de capacidades»: paso por todas las estaciones y termino en la de higiene.',
    casa: {
      texto:
        'Con tu familia, armen tu desayuno de deportista con lo que hay en casa: energía, crecer, proteger y un líquido.',
      pregunta: '¿Por qué conviene desayunar antes de hacer deporte?',
    },
    registro: {
      ser: 'Respeté los datos de los demás.',
      saber: 'Puedo armar un desayuno con los 4 grupos.',
      hacer: 'Completé el circuito',
    },
  },

  'sa6-termo': {
    concepto:
      'Cuando corro, mi cuerpo se calienta. El sudor me enfría, pero sin agua no hay sudor. Con el sol fuerte de la altura uso gorra y tomo agua.',
    claves: ['el sudor me enfría', 'sin agua no hay sudor', 'gorra y sombra', 'cuido al acalorado'],
    pasos: [
      {
        titulo: 'Corro y me caliento',
        texto: 'Con el esfuerzo mi cuerpo se calienta y se me pone roja la cara.',
        dibujo: { pose: 'correr', x: 0.4, flecha: { desde: [0.62, 0.35], hasta: [0.9, 0.35] } },
      },
      {
        titulo: 'Sudo y me enfrío',
        texto: 'El sudor sale por la piel y, al secarse, me enfría.',
        dibujo: { pose: 'salCansado', x: 0.42, pelo: 'largo' },
      },
      {
        titulo: 'Agua y sombra',
        texto: 'Repongo el agua que perdí y descanso a la sombra.',
        dibujo: { pose: 'beber', x: 0.4, objetos: [{ tipo: 'vaso', x: 0.75 }] },
      },
    ],
    cancha: [
      'Hago una actividad intensa de 10 minutos.',
      'Observo mi sudor, el color de mi cara y mi sed.',
      'Tomo agua y me recupero a la sombra.',
    ],
    juego: '«Pausa de agua»: jugamos y, a la señal, todos paramos a tomar agua a la sombra.',
    casa: {
      texto:
        'Cuando ayudes en casa o juegues al sol, fíjate cuándo empiezas a sudar. Recuerda a tu familia usar gorra y tomar agua.',
      pregunta: '¿Para qué sirve el sudor?',
    },
    registro: {
      ser: 'Cuidé a un compañero acalorado.',
      saber: 'Puedo explicar para qué sirve el sudor.',
      hacer: 'Me hidraté antes, durante y después',
    },
  },

  'sa6-respiracion': {
    concepto:
      'El oxígeno hace un camino: nariz, pulmones, sangre y músculos. Al correr, mis músculos piden más oxígeno y respiro más rápido.',
    claves: [
      'nariz, pulmones, sangre',
      'cuento con orden',
      'respiro con la barriga',
      'mi pareja anota',
    ],
    pasos: [
      {
        titulo: 'Cuento en reposo',
        texto: 'Quieto, cuento mis respiraciones y mi pulso en un minuto.',
        dibujo: { pose: 'pulso', x: 0.4, objetos: [{ tipo: 'corazon', x: 0.8, y: 0.4, t: 1.6 }] },
      },
      {
        titulo: 'Me esfuerzo 3 minutos',
        texto: 'Corro 3 minutos y vuelvo a contar: todo sube.',
        dibujo: {
          pose: 'correr',
          x: 0.4,
          pelo: 'largo',
          objetos: [{ tipo: 'cronometro', x: 0.85, y: 0.3, t: 1.4 }],
        },
      },
      {
        titulo: 'Me recupero',
        texto: 'Respiro con la barriga y cuento otra vez a los 3 minutos.',
        dibujo: {
          pose: 'respirar',
          x: 0.42,
          flecha: { desde: [0.9, 0.08], hasta: [0.62, 0.18], comba: 0.2 },
        },
      },
    ],
    cancha: [
      'Cuento mis respiraciones y mi pulso en reposo.',
      'Me esfuerzo 3 minutos y vuelvo a contar.',
      'Respiro con el diafragma para recuperarme.',
      'Cuento otra vez a los 3 minutos.',
    ],
    juego: '«Mi pareja cuenta»: uno se esfuerza y el otro cuenta y anota; después cambiamos.',
    casa: {
      texto:
        'Cuenta tus respiraciones en un minuto quieto y después de marchar rápido en el sitio. Explícale a tu familia por qué cambian.',
      pregunta: '¿Por qué respiras más rápido cuando corres?',
    },
    registro: {
      ser: 'Trabajé con orden en mi pareja.',
      saber: 'Puedo decir en orden el camino del oxígeno.',
      hacer: 'Medí mis respiraciones y mi pulso',
    },
  },

  'sa6-metabolismo': {
    concepto:
      'Mi cuerpo transforma los alimentos en energía. En un esfuerzo corto e intenso la gasto de golpe; en uno largo y suave, poco a poco. Como bien para rendir.',
    claves: ['corto e intenso', 'largo y suave', 'como para rendir', 'respeto todo cuerpo'],
    pasos: [
      {
        titulo: 'Corto e intenso',
        texto: 'Corro 20 metros a toda velocidad: me canso rápido.',
        dibujo: {
          pose: 'correr',
          x: 0.4,
          objetos: [
            { tipo: 'cono', x: 0.08 },
            { tipo: 'cono', x: 0.92 },
          ],
          flecha: { desde: [0.62, 0.35], hasta: [0.88, 0.35] },
        },
      },
      {
        titulo: 'Largo y suave',
        texto: 'Troto 8 minutos tranquilo: puedo seguir mucho rato.',
        dibujo: {
          pose: 'trotar',
          x: 0.38,
          pelo: 'largo',
          objetos: [{ tipo: 'cronometro', x: 0.82, y: 0.3, t: 1.4 }],
        },
      },
      {
        titulo: 'Comparo',
        texto: 'Levanto la mano y cuento a mi curso cómo me sentí en cada esfuerzo.',
        dibujo: { pose: 'saludar', x: 0.42 },
      },
    ],
    cancha: [
      'Corro 4 veces 20 metros a toda velocidad.',
      'Troto suave 8 minutos.',
      'Comparo cómo me sentí en cada esfuerzo.',
    ],
    juego: '«Corto o largo»: mi profe nombra un deporte y digo si es un esfuerzo corto o largo.',
    casa: {
      texto:
        'Pregunta a tu familia qué comen antes de un trabajo largo, como la cosecha. Escribe qué alimento ayuda en una carrera larga.',
      pregunta: '¿En qué se diferencia un esfuerzo corto de uno largo?',
    },
    registro: {
      ser: 'Hablé con respeto del cuerpo de los demás.',
      saber: 'Puedo dar un ejemplo de esfuerzo corto y uno largo.',
      hacer: 'Completé los dos tipos de esfuerzo',
    },
  },
}
