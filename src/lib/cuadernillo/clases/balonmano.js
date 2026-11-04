/**
 * La página ilustrada de cada clase de balonmano (ver ../paginaClase.js).
 * Una entrada por guía, con el mismo id de guiasClase/balonmanoFeria.js.
 *
 * Las reglas que se repiten son las de la guía: el área es sólo del arquero,
 * 3 pasos con el balón en la mano y el balón no se toca con la pierna.
 */

/**
 * El brazo armado para el pase sobre el hombro y el lanzamiento. El
 * `lanzarArmar` común deja el balón delante de la cara; aquí el brazo va más
 * atrás y la cara queda libre para pintarla. `bmLanzaCarrera` es lo mismo con
 * las piernas de la carrera (la guía pide recibir, 3 pasos y lanzar).
 */
export const poses = {
  bmArmar: { t: -15, bA: [80, 0], bD: [-120, 30], pA: [-25, 10], pD: [30, 5] },
  bmLanzaCarrera: { t: -15, bA: [80, 0], bD: [-120, 30], pA: [-35, 70], pD: [45, 55], aire: 0.03 },
}

// El balón en la mano armada, detrás de la cabeza.
const ARMADO = { tipo: 'balon', en: 'manoD', dx: -0.05, dy: -0.05 }

export default {
  'bm4-fundamentos': {
    concepto:
      'En el balonmano el balón se juega con las manos: lo paso, lo recibo y lo lanzo al arco. Con el balón en la mano doy sólo 3 pasos.',
    claves: ['manos en W', 'paso y me muevo', 'máximo 3 pasos', 'brazo arriba al lanzar'],
    pasos: [
      {
        titulo: 'Recibo en W',
        texto: 'Manos abiertas delante del pecho, los pulgares casi juntos.',
        dibujo: {
          pose: 'recibir',
          x: 0.4,
          balon: { tipo: 'balon', en: 'manos', dx: 0.07 },
          flecha: { desde: [0.95, 0.3], hasta: [0.72, 0.38], comba: 0.1 },
        },
      },
      {
        titulo: 'Paso sobre el hombro',
        texto: 'Llevo el balón atrás y arriba, y lo suelto hacia mi compañero.',
        dibujo: {
          pose: 'bmArmar',
          x: 0.45,
          balon: ARMADO,
          flecha: { desde: [0.62, 0.25], hasta: [0.95, 0.25], comba: -0.15 },
        },
      },
      {
        titulo: 'Lanzo al arco',
        texto: 'Pie contrario adelante, brazo arriba y lanzo con fuerza.',
        dibujo: {
          pose: 'lanzarSoltar',
          x: 0.24,
          objetos: [{ tipo: 'arco', x: 0.62 }],
          balon: { tipo: 'balon', x: 0.8, y: 0.62 },
          flecha: { desde: [0.46, 0.3], hasta: [0.74, 0.58], comba: -0.15 },
        },
      },
    ],
    cancha: [
      'Paso de pecho y por encima del hombro, en parejas.',
      'Recibo con las dos manos en forma de W.',
      'Lanzo al arco desde 7 metros.',
      'Recibo, doy 3 pasos y paso.',
    ],
    marca: 'pinto un círculo por cada pase seguido de mi trío.',
    juego: '«Los 10 pases»: si tu equipo hace 10 pases seguidos sin que el rival toque el balón, gana un punto.',
    casa: {
      texto:
        'Con una pelota de papel o un globo, haz 10 pases con alguien de tu familia: de pecho y por encima del hombro.',
      registro: 'Sin que se caiga: ____ de 10',
      pregunta: '¿Cuántos pasos puedes dar con el balón en la mano?',
    },
    registro: {
      ser: 'Pasé el balón a todos mis compañeros.',
      saber: 'Puedo explicar la regla de los 3 pasos.',
      hacer: 'Pases seguidos de mi trío',
    },
  },

  'bm4-juego': {
    concepto:
      'Jugamos balonmano en equipo, con sus reglas: el área es sólo del arquero, doy 3 pasos con el balón y defiendo sin empujar.',
    claves: ['el área es del arquero', 'máximo 3 pasos', 'marco sin empujar', 'todos tocan el balón'],
    pasos: [
      {
        titulo: 'Respeto el área',
        texto: 'Lanzo desde fuera del área. Ahí adentro sólo entra el arquero.',
        dibujo: {
          personas: [
            { pose: 'bmArmar', x: 0.27 },
            { pose: 'portero', x: 0.84, espejo: true, escala: 0.85 },
          ],
          objetos: [
            { tipo: 'arco', x: 0.68 },
            { tipo: 'linea', x: 0.42 },
          ],
          balon: ARMADO,
        },
      },
      {
        titulo: 'Paso y me muevo',
        texto: 'Doy el pase y corro hacia el arco para recibir otra vez.',
        dibujo: {
          pose: 'correr',
          x: 0.4,
          pelo: 'largo',
          balon: { tipo: 'balon', x: 0.88, y: 0.35 },
          flechas: [
            { desde: [0.12, 0.35], hasta: [0.25, 0.35] },
            { desde: [0.62, 0.35], hasta: [0.82, 0.35], comba: -0.2 },
          ],
        },
      },
      {
        titulo: 'Marco sin empujar',
        texto: 'Me pongo delante del rival con los brazos arriba, sin tocarlo.',
        dibujo: {
          personas: [
            { pose: 'bmArmar', x: 0.28 },
            { pose: 'brazosArriba', x: 0.72, espejo: true, pelo: 'largo' },
          ],
          balon: ARMADO,
        },
      },
    ],
    cancha: [
      'Aprendo la regla: el área es sólo del arquero.',
      'Ataco: paso el balón y me muevo hacia el arco.',
      'Defiendo: marco sin tocar ni empujar.',
      'Juego un partido corto con las reglas.',
    ],
    juego: '«Partido 6 contra 6»: el gol vale si antes tocaron el balón 3 compañeros distintos.',
    casa: {
      texto:
        'Explica a tu familia 3 reglas del balonmano. Luego pásense una pelota de papel: con ella en la mano, 3 pasos como máximo.',
      pregunta: '¿Quién puede entrar al área del arquero?',
    },
    registro: {
      ser: 'Jugué sin empujar.',
      saber: 'Puedo explicar 3 reglas del balonmano.',
      hacer: 'Ataqué y defendí en el partido',
    },
  },

  'bm4-desmarque': {
    concepto:
      'Desmarcarme es escapar del rival que me cuida para quedar libre y recibir el balón. Así ayudo a mi equipo: es el ayni en el juego.',
    claves: ['amago y salgo', 'busco el espacio libre', 'pido el balón', 'paso al que está libre'],
    pasos: [
      {
        titulo: 'Amago',
        texto: 'Hago como que voy a un lado y el rival me sigue.',
        dibujo: {
          personas: [
            { pose: 'defensa', x: 0.22 },
            { pose: 'estocada', x: 0.7, pelo: 'largo' },
          ],
          flecha: { desde: [0.84, 0.85], hasta: [0.94, 0.45], comba: 0.3 },
        },
      },
      {
        titulo: 'Salgo al espacio libre',
        texto: 'Cambio rápido de dirección y corro adonde no hay nadie.',
        dibujo: {
          personas: [
            { pose: 'estocada', x: 0.27 },
            { pose: 'correr', x: 0.72, pelo: 'largo' },
          ],
          flecha: { desde: [0.42, 0.97], hasta: [0.95, 0.97] },
        },
      },
      {
        titulo: 'Recibo el balón',
        texto: 'Mi compañero me ve libre y me pasa. Lo recibo en W.',
        dibujo: {
          personas: [
            { pose: 'pasePecho', x: 0.16 },
            { pose: 'recibir', x: 0.86, espejo: true, pelo: 'largo' },
          ],
          balon: { tipo: 'balon', x: 0.52, y: 0.42 },
          flecha: { desde: [0.36, 0.2], hasta: [0.68, 0.2] },
        },
      },
    ],
    cancha: [
      'Amago y salgo al espacio libre.',
      'Paso el balón al compañero que se desmarcó.',
      'El balón pasa por todo el equipo antes de atacar.',
      'Jugamos 3 contra 2 hacia el arco.',
    ],
    juego: '«Gol del desmarque»: partido en el que el gol vale doble si nace de un desmarque.',
    casa: {
      texto:
        'Juega a «La sombra» con alguien de tu familia, caminando: tú cambias de dirección y el otro intenta seguirte de cerca.',
      pregunta: '¿Para qué sirve desmarcarse?',
    },
    registro: {
      ser: 'Confié en mi equipo y ayudé (ayni).',
      saber: 'Puedo explicar qué es desmarcarse.',
      hacer: 'Me desmarqué para recibir el balón',
    },
  },

  'bm4-lanzamiento': {
    concepto:
      'Lanzar es tirar el balón al arco con la mano para hacer gol. El arquero cuida el arco con los brazos y las piernas.',
    claves: ['brazo arriba', 'pie contrario adelante', 'miro la zona libre', 'lanzo con fuerza'],
    pasos: [
      {
        titulo: 'Armo el brazo',
        texto: 'Pie contrario adelante y el balón arriba, detrás de la cabeza.',
        dibujo: { pose: 'bmArmar', x: 0.45, balon: ARMADO },
      },
      {
        titulo: 'Lanzo en carrera',
        texto: 'Recibo, doy 3 pasos y lanzo antes de llegar al área.',
        dibujo: {
          pose: 'bmLanzaCarrera',
          x: 0.48,
          balon: ARMADO,
          flecha: { desde: [0.08, 0.6], hasta: [0.26, 0.6] },
        },
      },
      {
        titulo: 'Al arco',
        texto: 'Suelto el balón hacia la zona donde no está el arquero.',
        dibujo: {
          personas: [
            { pose: 'lanzarSoltar', x: 0.2 },
            { pose: 'portero', x: 0.9, espejo: true, escala: 0.8 },
          ],
          objetos: [{ tipo: 'arco', x: 0.6, t: 1.1 }],
          balon: { tipo: 'balon', x: 0.68, y: 0.8 },
          flecha: { desde: [0.42, 0.3], hasta: [0.64, 0.72], comba: -0.15 },
        },
      },
    ],
    cancha: [
      'Lanzo al arco desde 7 metros, con los pies en el piso.',
      'Lanzo en carrera: recibo, doy 3 pasos y lanzo.',
      'Hago de arquero: tapo con los brazos y las piernas.',
      'Lanzo a la zona que me dice mi compañero.',
    ],
    marca: 'pinto un círculo por cada lanzamiento al arco.',
    juego: '«Cambio de arquero»: partido en el que entra un arquero nuevo después de cada gol.',
    casa: {
      texto:
        'Dibuja un arco en una hoja y pégala en la pared. Lanza 10 veces una pelota de papel por encima del hombro.',
      registro: 'Al arco: ____ de 10',
      pregunta: '¿Dónde pones el brazo para lanzar?',
    },
    registro: {
      ser: 'Animé al arquero de mi equipo.',
      saber: 'Puedo explicar cómo se lanza al arco.',
      hacer: 'Lanzamientos al arco',
    },
  },
}
