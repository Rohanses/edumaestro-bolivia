/**
 * La página ilustrada de cada clase de voleibol (ver ../paginaClase.js).
 * Una entrada por guía, con el mismo id de guiasClase/voleibol.js.
 */
export default {
  'vo4-saque': {
    concepto:
      'El saque bajo es la forma de empezar cada punto. Golpeo el balón desde abajo, con la palma firme, para que pase por encima de la red.',
    claves: ['palma firme', 'pie contrario adelante', 'brazo como péndulo', 'miro el balón'],
    pasos: [
      {
        titulo: 'Me preparo',
        texto: 'Pie contrario adelante. El balón en la mano, a la altura de la cintura.',
        dibujo: { pose: 'saquePrepara', x: 0.42, balon: { tipo: 'voley', en: 'manoA', dy: -0.02 } },
      },
      {
        titulo: 'Llevo el brazo atrás',
        texto: 'El brazo que golpea va hacia atrás, como un péndulo.',
        dibujo: {
          pose: 'saqueAtras',
          x: 0.45,
          balon: { tipo: 'voley', en: 'manoA' },
          flecha: { desde: 'manoD', hasta: [0.18, 0.78], comba: 0.3 },
        },
      },
      {
        titulo: 'Golpeo con la palma',
        texto: 'Palma firme, desde abajo. El balón sale hacia la red.',
        dibujo: {
          pose: 'saqueGolpe',
          x: 0.35,
          balon: { tipo: 'voley', en: 'manoD', dx: 0.08, dy: -0.12 },
          flecha: { desde: [0.62, 0.42], hasta: [0.94, 0.1], comba: -0.2 },
        },
      },
    ],
    cancha: [
      'Practico el movimiento sin balón.',
      'Saco contra la pared, a 3 pasos.',
      'Saco a mi pareja, a 4 o 5 pasos.',
      'Saco por encima de la cuerda: 10 intentos.',
    ],
    marca: 'pinto un círculo por cada saque que pasa la cuerda.',
    juego: '«Bombardeo»: gana el equipo que deja más balones en el otro campo.',
    casa: {
      texto:
        'Con un globo o una pelota de papel, haz 10 saques bajos contra la pared. Alguien de tu familia cuenta cuántos salieron bien.',
      registro: 'Me salieron bien: ____ de 10',
      pregunta: '¿Con qué parte de la mano golpeas el balón?',
    },
    registro: {
      ser: 'Esperé mi turno y animé a mi equipo.',
      saber: 'Puedo explicar los 3 pasos del saque.',
      hacer: 'Saques que pasaron la cuerda',
    },
  },
}
