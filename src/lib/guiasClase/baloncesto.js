import { MOLDES } from './moldes.js'

/**
 * Baloncesto · Ed. Física Primaria 4°, 5° y 6° (2.º trimestre). Dos meses por
 * grado desde el 08-10-2026: el 2.º, para quien lo trabaja todo un trimestre.
 *
 * Planes y Programas de Primaria 2023:
 *   4° · Mini baloncesto: posiciones y desplazamientos, pase, recepción y
 *        dribling con reglas específicas.
 *   5° · Mini baloncesto: movimientos, parada de 1 y de 2 tiempos, cambio de
 *        dirección, con equidad e igualdad de género.
 *   6° · Baloncesto: sistemas de juego, táctica ofensiva y defensiva (bases para
 *        la organización de campeonatos).
 *
 * Reglas usadas: caminar con el balón es «pasos»; driblar, parar y volver a
 * driblar es «dobles»; el contacto con el rival es falta.
 */
export const FAMILIA_BALONCESTO = {
  id: 'baloncesto',
  nombre: 'Baloncesto',
  area: /educaci[oó]n f[ií]sica/i,
  grados: [4, 5, 6],
  temas: /baloncesto|b[aá]squet/i,
  molde: MOLDES.deportes,
}

const CANCHA = { tipo: 'diagrama', nombre: 'canchaBasquet' }

const G4 = [
  {
    id: 'bk4-dribling',
    tema: /dribl/i,
    titulo: 'Mini baloncesto: dribling en movimiento',
    reto: '¿Puedes driblar entre los conos sin mirar el balón?',
    calentamiento: 'Botar el balón quieto con una mano y con la otra; luego caminando.',
    ejercicios: [
      'Bote con la yema de los dedos, no con la palma (6 min).',
      'Dribling caminando y trotando en línea recta (8 min).',
      'Slalom entre conos cambiando de mano (9 min).',
      'Dribling mirando al frente: el maestro muestra dedos y se dicen en voz alta (9 min).',
    ],
    juego:
      '«Roba-balón»: todos driblan en un cuadrado y tratan de tocar el balón de otro sin perder el suyo.',
    evaluacion: {
      hacer1: { que: 'Conos superados driblando', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Dribla con las dos manos y mirando al frente', medicion: 'niveles' },
      ser: { que: 'Juega sin empujar', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y bote de un balón de papel sobre el pupitre.',
    pagina: {
      titulo: 'Así se dribla',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibújate driblando.', 'Dibuja tu mano con los dedos abiertos.'],
          cuadros: ['Yo driblando', 'Mi mano'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe por qué no hay que mirar el balón.'],
          lineas: 2,
        },
      ],
      bitacora: 'Conos que pasé driblando: ___ de 6',
    },
  },
  {
    id: 'bk4-pase',
    tema: /pase|recepci/i,
    titulo: 'Mini baloncesto: pase y recepción',
    reto: '¿Cuántos pases seguidos hace tu trío corriendo?',
    calentamiento: 'Pase de pecho en parejas quietos; recepción con las manos en «W».',
    ejercicios: [
      'Pase de pecho y pase picado (8 min).',
      'Pase por encima de la cabeza (6 min).',
      'Pases en carrera por parejas a lo largo de la cancha (9 min).',
      'Pasar al espacio donde va el compañero, no donde está (9 min).',
    ],
    juego: '«Los 10 pases»: gana el equipo que hace 10 pases sin que el rival toque el balón.',
    evaluacion: {
      hacer1: { que: 'Pases seguidos en carrera', medicion: 'conteo', meta: 10 },
      hacer2: { que: 'Elige el pase según el defensor', medicion: 'niveles' },
      ser: { que: 'Pasa a todos sus compañeros', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y pases con pelota de papel en círculo.',
    pagina: {
      titulo: 'Tres pases',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja los tres pases que aprendimos.'],
          cuadros: ['De pecho', 'Picado', 'Sobre la cabeza'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe cuándo conviene el pase picado.'],
          lineas: 2,
        },
      ],
      bitacora: 'Pases seguidos de mi trío: ___',
    },
  },
  {
    id: 'bk4-posiciones',
    tema: /posiciones|desplazamientos/i,
    titulo: 'Posiciones y desplazamientos en la cancha',
    reto: '¿Conoces las zonas de la cancha de básquet?',
    calentamiento: 'Desplazamientos defensivos laterales; carrera hacia atrás.',
    ejercicios: [
      'Las líneas y zonas de la cancha (6 min).',
      'Posición básica: piernas flexionadas, espalda recta (6 min).',
      'Desplazamiento defensivo sin cruzar los pies (10 min).',
      'Ataque: ocupar los lados y el centro (10 min).',
    ],
    juego: 'Mini partido 3 contra 3 a una canasta.',
    evaluacion: {
      hacer1: { que: 'Se desplaza sin cruzar los pies', medicion: 'cotejo' },
      hacer2: { que: 'Ocupa su espacio en el juego', medicion: 'niveles' },
      ser: { que: 'Respeta las reglas', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y desplazamientos laterales entre filas.',
    pagina: {
      titulo: 'La cancha de básquet',
      bloques: [
        {
          ...CANCHA,
          instrucciones: ['Colorea de azul la zona de tiro libre.', 'Encierra el aro.'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe cuántos jugadores tiene cada equipo en la cancha.'],
          lineas: 1,
        },
      ],
      bitacora: 'Partidos jugados: ___',
    },
  },
  {
    id: 'bk4-minibasquet',
    tema: /mini baloncesto|baloncesto/i,
    titulo: 'Mini baloncesto con reglas',
    reto: 'Un partido sin pasos ni dobles.',
    calentamiento: 'Dribling libre y pases en parejas.',
    ejercicios: [
      'Repaso: dribling, pase y recepción por estaciones (12 min).',
      'Reglas: pasos, dobles y falta (8 min).',
      'Lanzamiento a la canasta desde cerca (12 min).',
    ],
    juego: 'Partidos cortos 4 contra 4 con árbitro del curso.',
    evaluacion: {
      hacer1: { que: 'Juega sin pasos ni dobles', medicion: 'niveles' },
      hacer2: { que: 'Usa dribling y pase en el partido', medicion: 'cotejo' },
      ser: { que: 'Acepta lo que cobra el árbitro', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y arbitrar jugadas dibujadas.',
    pagina: {
      titulo: 'Soy árbitro de básquet',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Lee cada frase.', 'Marca V si es verdad o F si es falso.'],
          frases: [
            'Puedo caminar con el balón en las manos.',
            'Driblar, parar y volver a driblar es «dobles».',
            'Empujar al rival es falta.',
            'Puedo driblar con una mano y luego con la otra.',
            'El balón se juega con los pies.',
          ],
        },
      ],
      bitacora: 'Canastas: ___ · Pases: ___',
    },
  },
  // ── 2.º mes (08-10-2026): lanzar, entrar en bandeja y jugar 3 contra 3 ──
  {
    id: 'bk4-lanzamiento',
    tema: /lanzamiento a la canasta/i,
    titulo: 'El lanzamiento a la canasta',
    reto: '¿Cuántas canastas encestas desde cerca en 10 intentos?',
    calentamiento:
      'Lanzar el balón hacia arriba y atraparlo con las dos manos; movilidad de muñecas.',
    ejercicios: [
      'Posición de tiro: pies separados, codo debajo del balón, mano de apoyo al costado (6 min).',
      'Tiro sin aro: lanzar hacia arriba y atrapar, terminando con la muñeca hacia abajo (8 min).',
      'Tiro desde muy cerca del aro, de frente (9 min).',
      'Tiro desde distintos lugares cerca del aro (9 min).',
    ],
    juego:
      '«La vuelta al aro»: cada uno lanza desde 5 lugares marcados; el que encesta avanza al siguiente.',
    evaluacion: {
      hacer1: { que: 'Canastas desde cerca', medicion: 'conteo', meta: 10 },
      hacer2: { que: 'Lanza con el codo debajo del balón', medicion: 'cotejo' },
      ser: { que: 'Espera su turno para lanzar', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y lanzar bolitas de papel a una caja.',
    pagina: {
      titulo: 'Así lanzo',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja los 3 pasos del lanzamiento.'],
          cuadros: ['1. Me preparo', '2. Estiro el brazo', '3. Muñeca hacia abajo'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe dónde va el codo al lanzar.'],
          lineas: 1,
        },
      ],
      bitacora: 'Canastas desde cerca: ___ de 10',
    },
  },
  {
    id: 'bk4-bandeja',
    tema: /bandeja/i,
    titulo: 'La entrada en bandeja',
    reto: '¿Haces la entrada en bandeja con dos pasos y sin pasos de más?',
    calentamiento: 'Saltos de un pie con la rodilla arriba; caminar contando «uno, dos, salto».',
    ejercicios: [
      'Sin balón: «uno, dos y salto» con la rodilla arriba (6 min).',
      'Con el balón en las manos: dos pasos y dejar el balón en el tablero (8 min).',
      'Un bote, dos pasos y bandeja (9 min).',
      'Bandeja después de recibir un pase (9 min).',
    ],
    juego: 'Relevo de bandejas: cada canasta suma un punto para el equipo.',
    evaluacion: {
      hacer1: { que: 'Bandejas que entran', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Hace sólo dos pasos antes de lanzar', medicion: 'cotejo' },
      ser: { que: 'Anima a sus compañeros del relevo', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y el «uno, dos, salto» sin balón en el pasillo.',
    pagina: {
      titulo: 'La bandeja',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Lee cada frase.', 'Marca V si es verdad o F si es falso.'],
          frases: [
            'En la bandeja doy dos pasos antes de lanzar.',
            'Puedo dar cuatro pasos con el balón en las manos.',
            'Dejo el balón suave en el tablero.',
            'Salto mirando el aro.',
            'La bandeja se lanza desde la mitad de la cancha.',
          ],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja tus dos pasos y el salto.'],
          cuadros: ['Uno, dos, salto'],
        },
      ],
      bitacora: 'Bandejas que entraron: ___ de 5',
    },
  },
  {
    id: 'bk4-tres',
    tema: /3 contra 3/i,
    titulo: 'Mini básquet 3 contra 3: reglas y puntos',
    reto: 'Un partido 3 contra 3 a 7 puntos sin pasos ni dobles.',
    calentamiento: 'Dribling libre; al silbato, pase al compañero más cercano.',
    ejercicios: [
      'Las reglas del 3 contra 3: pasos, dobles, falta y saque de fondo (6 min).',
      'Cómo se cuentan los puntos: canasta = 2 puntos, tiro libre = 1 (6 min).',
      'Partidos cortos a una canasta, cambiando de rival (12 min).',
      'Los que esperan son árbitros: cobran pasos y dobles (8 min).',
    ],
    juego: 'Liga relámpago 3 contra 3 a una canasta.',
    evaluacion: {
      hacer1: { que: 'Canastas en el partido', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Juega sin pasos ni dobles', medicion: 'cotejo' },
      ser: { que: 'Acepta lo que cobra el árbitro', medicion: 'cotejo' },
    },
    lluvia: 'La ficha de las reglas y arbitrar jugadas dibujadas.',
    pagina: {
      titulo: 'Las reglas del 3 contra 3',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Lee cada jugada.', 'Escribe cuántos puntos vale o si es falta.'],
          columnas: ['Jugada', '¿Puntos o falta?'],
          filas: [
            ['Encesto en el partido', ''],
            ['Encesto un tiro libre', ''],
            ['Camino con el balón en las manos', ''],
            ['Empujo al rival', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Anota el resultado de tu mejor partido.'],
          rotulos: ['Mi equipo', 'El rival'],
          lineas: 2,
        },
      ],
      bitacora: 'Partidos jugados: ___ · Canastas: ___',
    },
  },
  {
    id: 'bk4-festival',
    tema: /festival de mini b[aá]squet/i,
    titulo: 'Festival de mini básquet: juego limpio',
    reto: 'Todos juegan, todos lanzan y todos saludan al rival.',
    calentamiento: 'Cada equipo hace su calentamiento con su grito de equipo.',
    ejercicios: [
      'Festival 3 contra 3 a una canasta, partidos de 5 min; los equipos rotan.',
      'Los que esperan son árbitros y anotadores.',
    ],
    juego: 'Reconocimiento al juego limpio: cada equipo elige a otro que jugó con respeto.',
    evaluacion: {
      hacer1: { que: 'Juega sin pasos ni dobles', medicion: 'cotejo' },
      hacer2: { que: 'Usa dribling, pase y lanzamiento', medicion: 'niveles' },
      ser: { que: 'Juego limpio: saluda y acepta el resultado', medicion: 'cotejo' },
    },
    lluvia: 'La ficha del festival y una ronda de preguntas sobre las reglas.',
    pagina: {
      titulo: 'Mi festival de básquet',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Responde con tus palabras.'],
          rotulos: ['¿Con quién jugué?', '¿Qué hice bien?', '¿Qué voy a mejorar?'],
          lineas: 3,
        },
      ],
      bitacora: 'Partidos jugados: ___ · Canastas: ___',
    },
  },
]

const G5 = [
  {
    id: 'bk5-paradas',
    tema: /parada|movimientos/i,
    titulo: 'Paradas de 1 y 2 tiempos',
    reto: '¿Paras sin hacer pasos?',
    calentamiento: 'Trote con cambios de ritmo al silbato.',
    ejercicios: [
      'Parada en 1 tiempo: los dos pies a la vez (8 min).',
      'Parada en 2 tiempos: un pie y luego el otro (8 min).',
      'Pie de pivote: girar sin despegarlo (8 min).',
      'Recibir en carrera, parar y pasar (8 min).',
    ],
    juego: 'Partido 3 contra 3: tras cada parada correcta el equipo suma un punto extra.',
    evaluacion: {
      hacer1: { que: 'Paradas correctas sin pasos', medicion: 'conteo', meta: 10 },
      hacer2: { que: 'Pivotea sin despegar el pie', medicion: 'cotejo' },
      ser: { que: 'Juega en equipos mixtos con respeto', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y paradas en el pasillo.',
    pagina: {
      titulo: 'Paro y pivoteo',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja tus pies en cada parada.'],
          cuadros: ['Parada en 1 tiempo', 'Parada en 2 tiempos'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe qué es el pie de pivote.'],
          lineas: 2,
        },
      ],
      bitacora: 'Paradas sin pasos: ___ de 10',
    },
  },
  {
    id: 'bk5-fintas',
    tema: /fintas?/i,
    titulo: 'Fintas de movimiento',
    reto: '¿Engañas al defensor antes de pasar?',
    calentamiento: '«El espejo»: uno se mueve y el otro lo imita.',
    ejercicios: [
      'Finta de pase: amagar el pase y driblar (8 min).',
      'Finta de tiro: amagar el tiro y pasar (8 min).',
      'Finta de cuerpo antes de salir driblando (8 min).',
      'Uno contra uno a una canasta (8 min).',
    ],
    juego: 'Partido: la canasta que nace de una finta vale doble.',
    evaluacion: {
      hacer1: { que: 'Supera al defensor con una finta', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Elige bien la finta', medicion: 'niveles' },
      ser: { que: 'Acepta cuando lo engañan', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y fintas sin balón.',
    pagina: {
      titulo: 'Mi finta',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja tu finta en 3 cuadros.'],
          cuadros: ['1. Amago', '2. El defensor se engaña', '3. Salgo'],
        },
      ],
      bitacora: 'Fintas que me salieron: ___ de 5',
    },
  },
  {
    id: 'bk5-cambios',
    tema: /cambios? de direcci/i,
    titulo: 'Cambios de dirección rápidos',
    reto: '¿Cambias de mano y de dirección sin perder el balón?',
    calentamiento: 'Carrera en zigzag entre conos, sin balón.',
    ejercicios: [
      'Cambio de mano por delante (crossover) quieto (8 min).',
      'Zigzag driblando con cambio de mano en cada cono (8 min).',
      'Apoyo fuerte del pie de afuera para girar (8 min).',
      'Cambio de dirección ante un defensor pasivo (8 min).',
    ],
    juego: '«El zorro y las gallinas»: el zorro dribla y persigue; los demás esquivan driblando.',
    evaluacion: {
      hacer1: { que: 'Cambios de mano sin perder el balón', medicion: 'conteo', meta: 10 },
      hacer2: { que: 'Cambia de dirección con el pie de afuera', medicion: 'niveles' },
      ser: { que: 'Juega con equidad en equipos mixtos', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y cambios de dirección sin balón.',
    pagina: {
      titulo: 'Mi zigzag',
      bloques: [
        {
          ...CANCHA,
          instrucciones: [
            'Dibuja 5 conos en la cancha.',
            'Dibuja tu camino en zigzag hasta el aro.',
          ],
        },
      ],
      bitacora: 'Cambios de mano sin perder el balón: ___ de 10',
    },
  },
  {
    id: 'bk5-ataque',
    tema: /ofensiv|ataque/i,
    titulo: 'Táctica ofensiva básica',
    reto: '¿Tu equipo ocupa todos los espacios?',
    calentamiento: 'Pases en triángulo con desplazamiento.',
    ejercicios: [
      'Desmarque: alejarse del defensor y volver al balón (8 min).',
      'Pasar y cortar hacia el aro (8 min).',
      'Ocupar los espacios vacíos (8 min).',
      '3 contra 2 hacia la canasta (8 min).',
    ],
    juego: 'Partido 4 contra 4: la canasta vale si tocaron el balón 3 jugadores.',
    evaluacion: {
      hacer1: { que: 'Se desmarca para recibir', medicion: 'niveles' },
      hacer2: { que: 'Pasa y corta al aro', medicion: 'cotejo' },
      ser: { que: 'Se comunica con su equipo', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y jugadas con fichas.',
    pagina: {
      titulo: 'Pasar y cortar',
      bloques: [
        {
          ...CANCHA,
          instrucciones: [
            'Dibuja a 3 compañeros con círculos.',
            'Dibuja el pase con una línea.',
            'Dibuja el corte al aro con una flecha.',
          ],
        },
      ],
      bitacora: 'Canastas de mi equipo: ___',
    },
  },
  // ── 2.º mes (08-10-2026): tiro libre, bandeja por los dos lados y rebote ──
  {
    id: 'bk5-tirolibre',
    tema: /tiro libre/i,
    titulo: 'El tiro libre',
    reto: '¿Cuántos tiros libres encestas de 10?',
    calentamiento: 'Movilidad de muñecas y hombros; lanzamientos suaves contra la pared.',
    ejercicios: [
      'Rutina del tiro libre: pies detrás de la línea, botar 2 veces, respirar (6 min).',
      'Tiro desde la mitad de la distancia (8 min).',
      'Tiro libre desde la línea (9 min).',
      'Competencia de tiros libres en parejas (9 min).',
    ],
    juego: '«La vuelta al mundo»: tiros desde 5 lugares alrededor del aro; quien encesta avanza.',
    evaluacion: {
      hacer1: { que: 'Tiros libres encestados', medicion: 'conteo', meta: 10 },
      hacer2: { que: 'Cumple su rutina antes de lanzar', medicion: 'cotejo' },
      ser: { que: 'Respeta al que está lanzando', medicion: 'cotejo' },
    },
    lluvia: 'La ficha del cuadernillo y lanzar papeles a una caja desde una línea.',
    pagina: {
      titulo: 'Mi tiro libre',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Lee cada frase.', 'Marca V si es verdad o F si es falso.'],
          frases: [
            'El tiro libre vale 1 punto.',
            'Puedo pisar la línea al lanzar.',
            'Antes de lanzar, preparo mi rutina.',
            'Los demás jugadores pueden distraerme.',
            'Termino con la muñeca hacia abajo.',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tu rutina antes del tiro libre.'],
          rotulos: ['1.', '2.', '3.'],
          lineas: 3,
        },
      ],
      bitacora: 'Tiros libres encestados: ___ de 10',
    },
  },
  {
    id: 'bk5-bandeja',
    tema: /bandeja/i,
    titulo: 'La entrada en bandeja por los dos lados',
    reto: '¿Haces la bandeja con la mano derecha y con la izquierda?',
    calentamiento: '«Uno, dos, salto» sin balón, por los dos lados.',
    ejercicios: [
      'Bandeja por la derecha: un bote, dos pasos y lanzar con la derecha (8 min).',
      'Bandeja por la izquierda: con la mano izquierda (8 min).',
      'Bandeja después de un cambio de dirección (8 min).',
      'Bandeja después de recibir un pase en carrera (8 min).',
    ],
    juego: 'Relevo de bandejas: una por cada lado.',
    evaluacion: {
      hacer1: { que: 'Bandejas que entran por los dos lados', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Usa la mano del lado por el que entra', medicion: 'cotejo' },
      ser: { que: 'Anima a su equipo en el relevo', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y practicar los pasos sin balón.',
    pagina: {
      titulo: 'Bandeja por los dos lados',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja tus pies en cada bandeja.'],
          cuadros: ['Por la derecha', 'Por la izquierda'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe con qué mano lanzas cuando entras por la izquierda.'],
          lineas: 1,
        },
      ],
      bitacora: 'Bandejas que entraron: ___ de 6',
    },
  },
  {
    id: 'bk5-rebote',
    tema: /rebote/i,
    titulo: 'El rebote',
    reto: '¿Tu equipo gana el balón después del tiro?',
    calentamiento: 'Saltos con los brazos arriba; atrapar un balón lanzado alto.',
    ejercicios: [
      'Atrapar el balón en lo más alto del salto, con las dos manos (8 min).',
      'Ponerse entre el rival y el aro: cerrar el rebote (8 min).',
      'Rebote y pase rápido al compañero de afuera (8 min).',
      '2 contra 2 al rebote: gana quien atrapa (8 min).',
    ],
    juego: 'Partido donde el rebote atrapado vale un punto extra.',
    evaluacion: {
      hacer1: { que: 'Rebotes atrapados', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Se pone entre el rival y el aro', medicion: 'cotejo' },
      ser: { que: 'Disputa el balón sin empujar', medicion: 'cotejo' },
    },
    lluvia: 'La ficha del cuadernillo y atrapar pelotas lanzadas al aire en el aula.',
    pagina: {
      titulo: 'Gano el rebote',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Lee cada acción.', 'Escribe «sí» o «no».'],
          columnas: ['¿Se puede?', 'Sí o no'],
          filas: [
            ['Atrapar el balón con las dos manos', ''],
            ['Empujar al rival para ganar el balón', ''],
            ['Ponerme entre el rival y el aro', ''],
            ['Pasar rápido después del rebote', ''],
          ],
        },
      ],
      bitacora: 'Rebotes atrapados: ___ de 5',
    },
  },
  {
    id: 'bk5-festival',
    tema: /festival de mini b[aá]squet/i,
    titulo: 'Festival de mini básquet: equipos mixtos',
    reto: 'Equipos mixtos: todos juegan el mismo tiempo y todos lanzan.',
    calentamiento: 'Cada equipo hace su calentamiento con su grito de equipo.',
    ejercicios: [
      'Festival 3 contra 3 con equipos mixtos, partidos de 6 min.',
      'Los que esperan son árbitros, anotadores y cronometristas.',
    ],
    juego: 'Reconocimiento al equipo que mejor compartió el balón.',
    evaluacion: {
      hacer1: { que: 'Juega sin pasos ni dobles', medicion: 'cotejo' },
      hacer2: { que: 'Usa lo aprendido: bandeja, tiro y rebote', medicion: 'niveles' },
      ser: { que: 'Juega con equidad en equipos mixtos', medicion: 'cotejo' },
    },
    lluvia: 'La ficha del festival y una ronda de preguntas sobre las reglas.',
    pagina: {
      titulo: 'Mi festival de básquet',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Responde con tus palabras.'],
          rotulos: ['¿Con quién jugué?', '¿Qué hice bien?', '¿Qué voy a mejorar?'],
          lineas: 3,
        },
      ],
      bitacora: 'Partidos jugados: ___ · Canastas: ___',
    },
  },
]

const G6 = [
  {
    id: 'bk6-ofensivo',
    tema: /ofensivos?$|sistemas de juego ofens/i,
    titulo: 'Sistemas de juego ofensivos',
    reto: 'Abrir la cancha, pasar rápido y desmarcarse.',
    calentamiento: 'Pases en movimiento en «ocho».',
    ejercicios: [
      'Abrir la cancha: dos en los lados, uno arriba, dos abajo (8 min).',
      'Circulación rápida del balón (8 min).',
      'Pasar y cortar, reemplazar al que cortó (8 min).',
      '5 contra 0 y luego 5 contra 5 (8 min).',
    ],
    juego: 'Partido: la canasta vale doble si se ve el sistema.',
    evaluacion: {
      hacer1: { que: 'Ocupa su lugar en el sistema', medicion: 'cotejo' },
      hacer2: { que: 'Circula el balón rápido', medicion: 'niveles' },
      ser: { que: 'Coopera sin buscar el lucimiento', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y el sistema con fichas.',
    pagina: {
      titulo: 'Nuestro sistema de ataque',
      bloques: [
        {
          ...CANCHA,
          instrucciones: [
            'Dibuja a tus 5 compañeros en su lugar.',
            'Escribe el nombre de cada uno.',
          ],
        },
      ],
      bitacora: 'Veces que usamos el sistema: ___',
    },
  },
  {
    id: 'bk6-defensa',
    tema: /defensiv/i,
    titulo: 'Tácticas defensivas: individual y zona',
    reto: '¿Tu equipo cierra los espacios al rival?',
    calentamiento: 'Desplazamientos defensivos y reacción al silbato.',
    ejercicios: [
      'Defensa individual: cada uno marca a uno (8 min).',
      'Defensa en zona: cada uno cuida un espacio (8 min).',
      'Hablar en defensa: «tengo», «cambio», «ayuda» (8 min).',
      'Partido comparando las dos defensas (8 min).',
    ],
    juego: 'Partido con cambio de defensa cada 3 minutos.',
    evaluacion: {
      hacer1: { que: 'Mantiene su marca o su zona', medicion: 'niveles' },
      hacer2: { que: 'Habla con su equipo al defender', medicion: 'cotejo' },
      ser: { que: 'Defiende sin faltas', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y comparar defensas en la pizarra.',
    pagina: {
      titulo: 'Individual o zona',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa el cuadro con tus palabras.'],
          columnas: ['', 'Individual', 'Zona'],
          filas: [
            ['¿A quién cuido?', '', ''],
            ['¿Cuándo conviene?', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe qué palabras usamos para hablar en defensa.'],
          lineas: 2,
        },
      ],
      bitacora: 'Balones recuperados: ___',
    },
  },
  {
    id: 'bk6-sistemas',
    tema: /sistemas y t[aá]ctica|sistemas de juego, t[aá]ctica/i,
    titulo: 'Sistemas y táctica ofensiva y defensiva',
    reto: 'Atacar con sistema, defender con orden.',
    calentamiento: 'Rondo de pases con defensor.',
    ejercicios: [
      'Transición: de atacar a defender en 3 segundos (8 min).',
      'Ataque con sistema contra defensa en zona (12 min).',
      'Ataque contra defensa individual (12 min).',
    ],
    juego: 'Partido 5 contra 5 con tiempo muerto obligatorio para ajustar.',
    evaluacion: {
      hacer1: { que: 'Aplica el sistema del equipo', medicion: 'niveles' },
      hacer2: { que: 'Vuelve a defender a tiempo', medicion: 'cotejo' },
      ser: { que: 'Acepta el rol que le toca', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y plan de juego en la pizarra.',
    pagina: {
      titulo: 'Plan de juego',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa el plan de tu equipo.'],
          rotulos: ['Cómo atacamos:', 'Cómo defendemos:', 'Qué hacemos al perder el balón:'],
          lineas: 3,
        },
      ],
      bitacora: 'Veces que cumplimos el plan: ___',
    },
  },
  {
    id: 'bk6-campeonato',
    // Antes casaba con cualquier tema que dijera «básquet» y le ganaba a las
    // guías del 2.º mes (08-10-2026): sólo campeonato u organización.
    tema: /campeonato|organizaci/i,
    titulo: 'Organizamos un campeonato',
    reto: 'El curso organiza su propio campeonato de básquet.',
    calentamiento: 'Lo dirigen los capitanes de cada equipo.',
    ejercicios: [
      'Armar equipos parejos y mixtos (6 min).',
      'Roles: árbitros, anotadores, cronometristas (6 min).',
      'Primera fecha del campeonato (20 min).',
    ],
    juego: 'Partidos del campeonato con árbitros del curso.',
    evaluacion: {
      hacer1: { que: 'Juega aplicando sistema y reglas', medicion: 'niveles' },
      hacer2: { que: 'Cumple su rol en la organización', medicion: 'cotejo' },
      ser: { que: 'Juego limpio', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y armar el fixture en el aula.',
    pagina: {
      titulo: 'El fixture del campeonato',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: [
            'Escribe los partidos: todos juegan contra todos.',
            'Anota los resultados.',
          ],
          columnas: ['Fecha', 'Equipo', 'contra', 'Resultado'],
          filas: [
            ['1', '', '', ''],
            ['1', '', '', ''],
            ['2', '', '', ''],
            ['2', '', '', ''],
            ['3', '', '', ''],
            ['3', '', '', ''],
          ],
        },
      ],
      bitacora: 'Partidos de mi equipo: ___ · Ganados: ___',
    },
  },
  // ── 2.º mes (08-10-2026): contraataque, pantalla y tiro de media distancia ──
  {
    id: 'bk6-contraataque',
    tema: /contraataque/i,
    titulo: 'El contraataque',
    reto: '¿Llega tu equipo a la canasta antes de que el rival se arme?',
    calentamiento: 'Carreras de ida y vuelta: al silbato, cambiar de dirección.',
    ejercicios: [
      'Primer pase rápido después del rebote (8 min).',
      'Correr por los carriles: dos por los lados y uno por el centro (8 min).',
      '2 contra 1 y 3 contra 2 en contraataque (8 min).',
      'Volver a defender rápido después de perder el balón (8 min).',
    ],
    juego: 'Partido donde la canasta de contraataque vale doble.',
    evaluacion: {
      hacer1: { que: 'Contraataques que terminan en tiro', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Corre por su carril', medicion: 'cotejo' },
      ser: { que: 'Pasa al compañero mejor ubicado', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y dibujar el contraataque en la pizarra.',
    pagina: {
      titulo: 'Nuestro contraataque',
      bloques: [
        {
          ...CANCHA,
          instrucciones: [
            'Dibuja con flechas los 3 carriles del contraataque.',
            'Marca con una X a quien lleva el balón.',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe por qué conviene correr rápido después del rebote.'],
          lineas: 2,
        },
      ],
      bitacora: 'Contraataques de mi equipo: ___',
    },
  },
  {
    id: 'bk6-pantalla',
    tema: /pantalla/i,
    titulo: 'La pantalla o cortina',
    reto: '¿Libera tu equipo a un compañero con una pantalla?',
    calentamiento: 'Desplazamientos y paradas en 1 tiempo, firmes y con los pies separados.',
    ejercicios: [
      'La pantalla: me paro firme, quieto y sin empujar, al costado del defensor (8 min).',
      'El compañero pasa rozando la pantalla y queda libre (8 min).',
      'Pantalla y pase al compañero libre (8 min).',
      '2 contra 2 usando la pantalla (8 min).',
    ],
    juego: 'Partido donde la canasta después de una pantalla vale doble.',
    evaluacion: {
      hacer1: { que: 'Pantallas bien puestas, quieto y sin empujar', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Usa la pantalla del compañero para quedar libre', medicion: 'cotejo' },
      ser: { que: 'Pone la pantalla sin empujar', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y la pantalla con fichas.',
    pagina: {
      titulo: 'La pantalla',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Lee cada frase.', 'Marca V si es verdad o F si es falso.'],
          frases: [
            'En la pantalla me quedo quieto.',
            'Puedo empujar al defensor para liberar a mi compañero.',
            'Mi compañero pasa rozando la pantalla.',
            'La pantalla sirve para que un compañero quede libre.',
            'En la pantalla me muevo para chocar al rival.',
          ],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja una pantalla: tú, el defensor y tu compañero que pasa.'],
          cuadros: ['La pantalla'],
        },
      ],
      bitacora: 'Pantallas que puse: ___',
    },
  },
  {
    id: 'bk6-mediadistancia',
    tema: /media distancia/i,
    titulo: 'El tiro de media distancia',
    reto: '¿Cuántos tiros encestas desde la zona de tiro libre y los costados?',
    calentamiento: 'Movilidad de muñecas; tiros cortos cerca del aro.',
    ejercicios: [
      'Tiro con un salto pequeño desde cerca (8 min).',
      'Tiro desde 5 puntos de media distancia (8 min).',
      'Recibir, parar en 1 tiempo y tirar (8 min).',
      'Tiro después de una pantalla (8 min).',
    ],
    juego: 'Concurso de tiro por equipos desde 5 puntos.',
    evaluacion: {
      hacer1: { que: 'Tiros encestados de media distancia', medicion: 'conteo', meta: 10 },
      hacer2: { que: 'Para en 1 tiempo y tira equilibrado', medicion: 'cotejo' },
      ser: { que: 'Celebra los aciertos de su equipo', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y lanzamientos a una caja desde distintos lugares.',
    pagina: {
      titulo: 'Mis puntos de tiro',
      bloques: [
        {
          ...CANCHA,
          instrucciones: [
            'Marca 5 puntos desde donde tiraste.',
            'Escribe en cada punto cuántos encestaste.',
          ],
        },
      ],
      bitacora: 'Tiros encestados: ___ de 10',
    },
  },
  {
    id: 'bk6-festival',
    tema: /festival de b[aá]squet/i,
    titulo: 'Festival de básquet 3 contra 3',
    reto: 'Gana el equipo que mejor usa el contraataque y la pantalla, con juego limpio.',
    calentamiento: 'Cada equipo hace su calentamiento con su grito de equipo.',
    ejercicios: [
      'Festival 3 contra 3 a una canasta, partidos de 6 min.',
      'Los equipos que esperan arbitran, anotan y cronometran.',
    ],
    juego: 'Final y reconocimiento al juego limpio.',
    evaluacion: {
      hacer1: { que: 'Aplica contraataque o pantalla en el partido', medicion: 'cotejo' },
      hacer2: { que: 'Cumple su rol cuando espera', medicion: 'niveles' },
      ser: { que: 'Juego limpio', medicion: 'cotejo' },
    },
    lluvia: 'La ficha del festival y una ronda de preguntas sobre las reglas.',
    pagina: {
      titulo: 'Mi festival de básquet',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Responde con tus palabras.'],
          rotulos: ['¿Con quién jugué?', '¿Qué hice bien?', '¿Qué voy a mejorar?'],
          lineas: 3,
        },
      ],
      bitacora: 'Partidos jugados: ___ · Canastas: ___',
    },
  },
]

export const GUIAS_BALONCESTO = { 4: G4, 5: G5, 6: G6 }
