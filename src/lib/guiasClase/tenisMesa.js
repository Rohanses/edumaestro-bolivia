import { MOLDES } from './moldes.js'

/**
 * Tenis de mesa · Ed. Física Primaria 5° y 6° (3.er trimestre).
 *
 * Planes y Programas de Primaria 2023:
 *   5° · Iniciación al tenis de mesa, desde el respeto de las diferencias de género.
 *   6° · Tenis de mesa y su reglamento (deporte alternativo) y encuentros
 *        deportivos en la recreación corporal.
 *
 * SIN MESA TAMBIÉN SE PUEDE. Pocas unidades educativas tienen varias mesas, así
 * que cada guía supone la alternativa: dos pupitres juntos con una fila de
 * libros como red, y paletas de cartón duro o madera. Con 35 estudiantes se
 * trabaja por estaciones: unos en la «mesa», otros con ejercicios de pared.
 *
 * Reglas usadas (reglamento de la ITTF, simplificado): se juega a 11 puntos
 * con 2 de diferencia; el saque cambia cada 2 puntos; al sacar, la pelota se
 * lanza desde la palma abierta y bota una vez en cada campo.
 */
export const FAMILIA_TENIS_MESA = {
  id: 'tenis-mesa',
  nombre: 'Tenis de mesa',
  area: /educaci[oó]n f[ií]sica/i,
  grados: [5, 6],
  temas: /tenis de mesa/i,
  molde: MOLDES.deportes,
}

const SIN_MESA = 'Si no hay mesa: dos pupitres juntos y una fila de libros como red.'

const G5 = [
  {
    id: 'tm5-inicio',
    tema: /iniciaci/i,
    titulo: 'Iniciación: empuñadura, posición y golpe de derecha',
    reto: '¿Cuántos toques seguidos das a la pelota sin que caiga?',
    calentamiento: 'Movilidad de muñeca y hombro; desplazamientos laterales cortos. ' + SIN_MESA,
    ejercicios: [
      'Empuñadura «apretón de manos»: índice sobre la goma de atrás (5 min).',
      'Toques hacia arriba con la paleta, sin que caiga la pelota (9 min).',
      'Posición de espera: piernas flexionadas, paleta adelante (6 min).',
      'Golpe de derecha en parejas sobre la mesa, sin puntos (12 min).',
    ],
    juego:
      '«Peloteo récord»: parejas mixtas cuentan pases seguidos; se felicita a la pareja, no al más fuerte.',
    evaluacion: {
      hacer1: { que: 'Toques seguidos con la paleta', medicion: 'conteo', meta: 20 },
      hacer2: { que: 'Toma bien la paleta y mantiene la posición', medicion: 'cotejo' },
      ser: { que: 'Juega con compañeras y compañeros por igual', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y toques hacia arriba en el aula.',
    pagina: {
      titulo: 'Mi paleta',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: [
            'Dibuja tu mano tomando la paleta.',
            'Dibuja tu posición de espera frente a la mesa.',
          ],
          cuadros: ['Así tomo la paleta', 'Así espero la pelota'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe dónde va tu dedo índice.'],
          lineas: 1,
        },
      ],
      bitacora: 'Toques seguidos sin que caiga: ___',
    },
  },
  {
    id: 'tm5-servicio',
    tema: /servicio|saque/i,
    titulo: 'El servicio reglamentario',
    reto: '¿Cuántos saques de 10 entran en el campo del rival?',
    calentamiento: 'Lanzar la pelota desde la palma abierta y atraparla, 20 veces. ' + SIN_MESA,
    ejercicios: [
      'Lanzar la pelota hacia arriba desde la palma abierta (6 min).',
      'Saque: la pelota bota una vez en mi campo y otra en el del rival (10 min).',
      'Saques a la derecha y a la izquierda del rival (8 min).',
      'Saque y devolución en parejas (8 min).',
    ],
    juego: 'Mini partidos a 5 puntos; el saque cambia cada 2 puntos.',
    evaluacion: {
      hacer1: { que: 'Saques válidos', medicion: 'conteo', meta: 10 },
      hacer2: { que: 'Lanza desde la palma abierta', medicion: 'cotejo' },
      ser: { que: 'Cuenta los puntos con honestidad', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y práctica del lanzamiento con la palma abierta.',
    pagina: {
      titulo: 'Así se saca',
      bloques: [
        {
          tipo: 'mesa',
          instrucciones: [
            'Dibuja un punto donde bota la pelota en tu lado.',
            'Dibuja otro punto donde bota en el lado del rival.',
            'Une los puntos con una flecha.',
          ],
        },
        {
          tipo: 'vf',
          instrucciones: ['Marca V si es verdad o F si es falso.'],
          frases: [
            'Al sacar, la pelota bota una vez en cada lado.',
            'Se saca con la pelota escondida en el puño.',
            'El saque cambia cada 2 puntos.',
          ],
        },
      ],
      bitacora: 'Saques válidos: ___ de 10',
    },
  },
  {
    id: 'tm5-reves',
    tema: /rev[eé]s/i,
    titulo: 'El golpe de revés',
    reto: '¿Puedes pelotear 10 veces sólo de revés?',
    calentamiento:
      'Sombra: golpe de derecha y de revés sin pelota, frente al espejo del compañero. ' + SIN_MESA,
    ejercicios: [
      'El revés sin pelota: paleta frente al ombligo, codo adelante (6 min).',
      'Revés contra la pared (8 min).',
      'Revés en parejas sobre la mesa (9 min).',
      'Derecha y revés alternados según a dónde llega la pelota (9 min).',
    ],
    juego: 'Mini partidos a 7 puntos: el punto hecho de revés vale doble.',
    evaluacion: {
      hacer1: { que: 'Reveses seguidos', medicion: 'conteo', meta: 10 },
      hacer2: { que: 'Elige derecha o revés según la pelota', medicion: 'niveles' },
      ser: { que: 'Espera su turno en la mesa', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y golpes de sombra en el aula.',
    pagina: {
      titulo: '¿Derecha o revés?',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe «derecha» o «revés» en cada fila.'],
          columnas: ['Dónde llega la pelota', '¿Qué golpe uso?'],
          filas: [
            ['Por el lado de mi mano de la paleta', ''],
            ['Por el otro lado', ''],
            ['Justo frente a mi ombligo', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe qué golpe te cuesta más y por qué.'],
          lineas: 2,
        },
      ],
      bitacora: 'Reveses seguidos: ___',
    },
  },
  {
    id: 'tm5-partido',
    tema: /tenis de mesa/i,
    titulo: 'Mi primer partido de tenis de mesa',
    reto: 'Partido a 11 puntos con saque y cambio de saque bien hechos.',
    calentamiento: 'Peloteo libre de derecha y revés. ' + SIN_MESA,
    ejercicios: [
      'Repaso: saque, derecha y revés por estaciones (16 min).',
      'Reglas del partido: 11 puntos, 2 de diferencia, cambio de saque cada 2 (6 min).',
      'Partidos con árbitro del curso (10 min).',
    ],
    juego: 'Rotación de mesas: quien gana sube una mesa, quien pierde baja.',
    evaluacion: {
      hacer1: { que: 'Juega un partido completo con las reglas', medicion: 'cotejo' },
      hacer2: { que: 'Usa saque, derecha y revés', medicion: 'niveles' },
      ser: { que: 'Arbitra con justicia', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y arbitrar puntos dibujados en la pizarra.',
    pagina: {
      titulo: 'Mi planilla de partido',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Anota tus partidos.'],
          columnas: ['Partido', 'Mi rival', 'Mis puntos', 'Sus puntos'],
          filas: [
            ['1', '', '', ''],
            ['2', '', '', ''],
            ['3', '', '', ''],
          ],
        },
      ],
      bitacora: 'Partidos: ___ · Ganados: ___',
    },
  },
]

const G6 = [
  {
    id: 'tm6-reglamento',
    tema: /reglamento/i,
    titulo: 'El reglamento y los encuentros',
    reto: 'Un partido sin discusiones: el árbitro manda.',
    calentamiento: 'Peloteo libre de derecha y revés. ' + SIN_MESA,
    ejercicios: [
      'El partido: 11 puntos, 2 de diferencia, al mejor de 3 juegos (6 min).',
      'El saque legal y cuándo se repite (let) (8 min).',
      'Cómo arbitra un compañero: contar en voz alta y señalar el saque (6 min).',
      'Encuentros con árbitro rotativo (12 min).',
    ],
    juego: 'Encuentro por equipos: cada equipo suma los partidos de sus jugadores.',
    evaluacion: {
      hacer1: { que: 'Juega aplicando el reglamento', medicion: 'niveles' },
      hacer2: { que: 'Arbitra un partido', medicion: 'cotejo' },
      ser: { que: 'Acepta la decisión del árbitro', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y resolver jugadas dudosas en grupo.',
    pagina: {
      titulo: 'Soy árbitro de tenis de mesa',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Lee cada frase.', 'Marca V si es verdad o F si es falso.'],
          frases: [
            'Gana el juego quien llega primero a 11 con 2 de diferencia.',
            'Si el marcador está 10 a 10, gana quien hace el punto siguiente.',
            'El saque cambia cada 2 puntos.',
            'Si la pelota toca la red en el saque y entra, se repite.',
            'Se puede golpear la pelota antes de que bote en mi lado.',
          ],
        },
      ],
      bitacora: 'Partidos jugados: ___ · Partidos arbitrados: ___',
    },
  },
  {
    id: 'tm6-efectos',
    tema: /efecto/i,
    titulo: 'Efectos básicos: liftado y cortado',
    reto: '¿Puedes hacer que la pelota gire hacia adelante y hacia atrás?',
    calentamiento:
      'Hacer girar la pelota con los dedos sobre la mesa; toques hacia arriba rozando la pelota.',
    ejercicios: [
      'Liftado: la paleta sube rozando la pelota de abajo hacia arriba (9 min).',
      'Cortado: la paleta baja rozando la pelota por debajo (9 min).',
      'Reconocer el efecto del rival por cómo bota la pelota (7 min).',
      'Peloteo alternando liftado y cortado (7 min).',
    ],
    juego: 'Mini partidos a 7 puntos: el punto con efecto vale doble.',
    evaluacion: {
      hacer1: { que: 'Golpes con efecto que entran', medicion: 'conteo', meta: 10 },
      hacer2: { que: 'Reconoce y devuelve el efecto del rival', medicion: 'niveles' },
      ser: { que: 'Paciencia al aprender algo difícil', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y hacer girar la pelota con los dedos sobre el pupitre.',
    pagina: {
      titulo: 'Cómo gira la pelota',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: [
            'Dibuja una pelota en cada cuadro.',
            'Dibuja con una flecha hacia dónde gira.',
            'Dibuja la paleta: sube en el liftado, baja en el cortado.',
          ],
          cuadros: ['Liftado', 'Cortado'],
        },
      ],
      bitacora: 'Golpes con efecto que entraron: ___ de 10',
    },
  },
  {
    id: 'tm6-desplazamiento',
    tema: /desplazamiento|posicionamiento/i,
    titulo: 'Desplazamiento y posición frente a la mesa',
    reto: '¿Llegas a la pelota que te mandan a las esquinas?',
    calentamiento: 'Desplazamientos laterales cortos sin cruzar los pies, de un cono a otro.',
    ejercicios: [
      'Pasos laterales frente a la mesa sin pelota (6 min).',
      'El compañero lanza a las dos esquinas: llegar y devolver (9 min).',
      'Derecha en una esquina, revés en la otra (9 min).',
      'Volver al centro después de cada golpe (8 min).',
    ],
    juego: '«Las esquinas»: partido en que el punto que llega a una esquina vale doble.',
    evaluacion: {
      hacer1: { que: 'Pelotas de esquina que devuelve', medicion: 'conteo', meta: 10 },
      hacer2: { que: 'Vuelve al centro después de golpear', medicion: 'cotejo' },
      ser: { que: 'Se esfuerza en cada pelota', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y pasos laterales entre las filas del aula.',
    pagina: {
      titulo: 'Mi lugar en la mesa',
      bloques: [
        {
          tipo: 'mesa',
          instrucciones: [
            'Dibuja una X donde te paras al esperar.',
            'Dibuja flechas a las dos esquinas de tu lado.',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe por qué vuelves al centro después de golpear.'],
          lineas: 2,
        },
      ],
      bitacora: 'Pelotas de esquina que devolví: ___ de 10',
    },
  },
  {
    id: 'tm6-encuentro',
    tema: /tenis de mesa/i,
    titulo: 'Encuentro deportivo de tenis de mesa',
    reto: 'Todos juegan, todos arbitran.',
    calentamiento: 'Peloteo libre. ' + SIN_MESA,
    ejercicios: [
      'Organización del encuentro: grupos, horarios y árbitros (6 min).',
      'Partidos de grupo (26 min).',
    ],
    juego: 'Final del encuentro, arbitrada por el curso.',
    evaluacion: {
      hacer1: { que: 'Aplica saque, efecto y desplazamiento', medicion: 'niveles' },
      hacer2: { que: 'Cumple su turno de árbitro', medicion: 'cotejo' },
      ser: { que: 'Recreación y respeto', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y organizar el encuentro en el aula.',
    pagina: {
      titulo: 'Mi encuentro',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Anota tus partidos.'],
          columnas: ['Partido', 'Mi rival', 'Resultado'],
          filas: [
            ['1', '', ''],
            ['2', '', ''],
            ['3', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe qué golpe mejoraste este mes.'],
          lineas: 2,
        },
      ],
      bitacora: 'Partidos: ___ · Ganados: ___',
    },
  },
]

export const GUIAS_TENIS_MESA = { 5: G5, 6: G6 }
