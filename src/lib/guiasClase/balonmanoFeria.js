import { MOLDES } from './moldes.js'

/**
 * Balonmano (4°) y la feria de cierre (4°, 5° y 6°) · 3.er trimestre.
 *
 * Planes y Programas de Primaria 2023, 4°: «Deportes de conjunto Balonmano
 * (Handball), juego recreativo de equipo». Reglas básicas usadas: nadie pisa
 * el área del arquero salvo él; con el balón en la mano, 3 pasos y 3 segundos;
 * el balón no se toca con la pierna.
 *
 * La feria cierra el año en los tres grados: los temas del catálogo la
 * describen igual —integrar los deportes del trimestre y compartirlos con la
 * escuela—, así que es una guía por grado con la misma forma.
 */
export const FAMILIA_BALONMANO = {
  id: 'balonmano',
  nombre: 'Balonmano',
  area: /educaci[oó]n f[ií]sica/i,
  grados: [4],
  temas: /balonmano|handball/i,
  molde: MOLDES.deportes,
}

export const FAMILIA_FERIA = {
  id: 'feria',
  nombre: 'Feria deportiva',
  area: /educaci[oó]n f[ií]sica/i,
  grados: [4, 5, 6],
  temas: /feria|clausura/i,
  molde: MOLDES.deportes,
}

const BALONMANO_4 = [
  {
    id: 'bm4-fundamentos',
    tema: /fundamentos/i,
    titulo: 'Balonmano: manejo del balón, pase y lanzamiento',
    reto: '¿Cuántos pases seguidos hace tu trío sin que caiga el balón?',
    calentamiento: 'Botar el balón caminando y trotando, con una mano y con la otra.',
    ejercicios: [
      'Pase de pecho y pase por encima del hombro en parejas (8 min).',
      'Recepción con las dos manos en forma de «W» (8 min).',
      'Lanzamiento en apoyo al arco desde 7 m (8 min).',
      'La regla de los 3 pasos: recibir, 3 pasos y pasar (8 min).',
    ],
    juego:
      '«Los 10 pases»: el equipo que hace 10 pases seguidos sin que el rival toque el balón gana un punto.',
    evaluacion: {
      hacer1: { que: 'Pases seguidos en tríos', medicion: 'conteo', meta: 10 },
      hacer2: { que: 'Respeta los 3 pasos', medicion: 'cotejo' },
      ser: { que: 'Pasa a todos sus compañeros', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y pases con pelota de papel sentados en círculo.',
    pagina: {
      titulo: 'Así se pasa',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja los dos pases que aprendimos.'],
          cuadros: ['Pase de pecho', 'Pase por encima del hombro'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe cuántos pasos puedes dar con el balón en la mano.'],
          lineas: 1,
        },
      ],
      bitacora: 'Pases seguidos de mi trío: ___',
    },
  },
  {
    id: 'bm4-juego',
    tema: /juego de equipo|recreativo|conjunto/i,
    titulo: 'Balonmano: juego recreativo de equipo',
    reto: 'Un partido en que todos tocan el balón antes de lanzar.',
    calentamiento:
      '«Balón al capitán»: dos equipos pasan el balón a su capitán, que está dentro de un aro.',
    ejercicios: [
      'El área del arquero: nadie la pisa, salvo él (6 min).',
      'Ataque: pasar y moverse hacia el arco (9 min).',
      'Defensa: marcar sin tocar ni empujar (9 min).',
      'Partido corto con las reglas básicas (8 min).',
    ],
    juego: 'Partido 6 contra 6: el gol vale si antes tocaron el balón 3 compañeros distintos.',
    evaluacion: {
      hacer1: { que: 'Participa en ataque y en defensa', medicion: 'cotejo' },
      hacer2: { que: 'Respeta el área del arquero y los 3 pasos', medicion: 'niveles' },
      ser: { que: 'Juega sin empujar', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y un partido de balonmano con tapas en la mesa.',
    pagina: {
      titulo: 'Las reglas del balonmano',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Lee cada frase.', 'Marca V si es verdad o F si es falso.'],
          frases: [
            'Puedo dar 3 pasos con el balón en la mano.',
            'Todos pueden entrar al área del arquero.',
            'El balón se juega con las manos.',
            'Puedo tocar el balón con la pierna.',
            'Empujar al rival es falta.',
          ],
        },
      ],
      bitacora: 'Goles de mi equipo: ___ · Pases que di: ___',
    },
  },
  {
    id: 'bm4-desmarque',
    tema: /trabajo de equipo|desmarque/i,
    titulo: 'Balonmano: desmarque y trabajo en equipo',
    reto: '¿Puedes quedar libre para recibir el balón?',
    calentamiento: '«La sombra»: uno corre y cambia de dirección; el otro lo sigue.',
    ejercicios: [
      'Desmarque: amagar y salir al espacio libre (8 min).',
      'Pase al compañero que se desmarcó (8 min).',
      'Rotación del balón por todo el equipo antes de atacar (8 min).',
      '3 contra 2 hacia el arco (8 min).',
    ],
    juego: 'Partido en que el gol vale doble si nace de un desmarque.',
    evaluacion: {
      hacer1: { que: 'Se desmarca para recibir', medicion: 'niveles' },
      hacer2: { que: 'Pasa al compañero libre', medicion: 'cotejo' },
      ser: { que: 'Confía en su equipo (ayni)', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y una jugada con fichas en la pizarra.',
    pagina: {
      titulo: 'Quedo libre',
      bloques: [
        {
          tipo: 'campo',
          instrucciones: [
            'Dibuja a 3 compañeros de tu equipo con círculos.',
            'Dibuja a 2 rivales con una X.',
            'Dibuja con flechas el pase al compañero libre.',
          ],
        },
      ],
      bitacora: 'Veces que me desmarqué y recibí: ___',
    },
  },
  {
    id: 'bm4-lanzamiento',
    tema: /balonmano|handball/i,
    titulo: 'Balonmano: lanzamiento y arquero',
    reto: '¿A qué zona del arco lanzas mejor?',
    calentamiento: 'Lanzamientos suaves a la pared con el brazo arriba.',
    ejercicios: [
      'Lanzamiento en apoyo desde 7 m (8 min).',
      'Lanzamiento en carrera con 3 pasos (8 min).',
      'El arquero: posición y bloqueo con brazos y piernas (8 min).',
      'Lanzar a la zona que dice el compañero (8 min).',
    ],
    juego: 'Partido con cambio de arquero cada gol.',
    evaluacion: {
      hacer1: { que: 'Lanzamientos que van al arco', medicion: 'conteo', meta: 10 },
      hacer2: { que: 'Lanza en carrera respetando los 3 pasos', medicion: 'cotejo' },
      ser: { que: 'Anima al arquero de su equipo', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y puntería con pelota de papel a un arco dibujado.',
    pagina: {
      titulo: 'Mis lanzamientos',
      bloques: [
        {
          tipo: 'arco',
          instrucciones: ['Escribe en cada círculo cuántos goles hiciste en esa zona.'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe dónde pones el brazo para lanzar.'],
          lineas: 2,
        },
      ],
      bitacora: 'Lanzamientos al arco: ___ de 10',
    },
  },
]

const feria = (grado, deportes) => ({
  id: `fe${grado}-feria`,
  tema: /feria|clausura/i,
  titulo: 'Feria deportiva de cierre',
  reto: 'Cada equipo enseña a otro curso lo que aprendió este año.',
  calentamiento: 'Calentamiento general dirigido por estudiantes del curso.',
  ejercicios: [
    `Estaciones de los deportes del trimestre: ${deportes} (24 min).`,
    'Cada estación la dirige un grupo del curso (8 min de preparación).',
  ],
  juego: 'Juego de integración con toda la escuela o con las familias invitadas.',
  evaluacion: {
    hacer1: { que: 'Dirige o demuestra su estación', medicion: 'niveles' },
    hacer2: { que: 'Participa en todas las estaciones', medicion: 'cotejo' },
    ser: { que: 'Convivencia y alegría', medicion: 'cotejo' },
  },
  lluvia: 'La feria se traslada al aula como exposición: cada grupo presenta su deporte.',
  pagina: {
    titulo: 'Mis logros del año',
    bloques: [
      {
        tipo: 'lineas',
        instrucciones: ['Escribe lo que lograste este año en Educación Física.'],
        rotulos: [
          'El deporte que más me gustó:',
          'Lo que mejor aprendí a hacer:',
          'Lo que quiero mejorar el próximo año:',
        ],
        lineas: 3,
      },
      {
        tipo: 'cuadros',
        instrucciones: ['Dibújate haciendo tu deporte favorito.'],
        cuadros: ['Yo en la feria'],
      },
    ],
    bitacora: 'Estaciones en las que participé: ___',
  },
})

export const GUIAS_BALONMANO = { 4: BALONMANO_4 }

export const GUIAS_FERIA = {
  4: [feria(4, 'fútbol de salón, balonmano y ajedrez')],
  5: [feria(5, 'fútbol, tenis de mesa y ajedrez')],
  6: [feria(6, 'fútbol, tenis de mesa y ajedrez')],
}
