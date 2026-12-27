/**
 * Qué se CALIFICA en cada clase de Básquet 4°-6°, y con qué instrumento.
 *
 * Mismo modelo que el vóley (voleibolEvaluacion.js, 07-10-2026): nada a ojo,
 * todo se cuenta. Un gesto, por los puntos del cotejo que cumple; una ficha,
 * por aciertos sobre la clave; una marca, por cuántos logra de los intentos.
 * Pedido del usuario (08-10-2026): «mejora básquet también, todo esto en los
 * mismos cursos, en los PDC y guías».
 *
 * Las clases de partido o festival (bk4-minibasquet, bk6-campeonato y los
 * festivales) no llevan evidencia propia: son la clase de evaluación del PDC.
 */

/** Lo de cada clase, por id de guía (baloncesto.js). */
export const EVIDENCIAS_BALONCESTO = {
  // ── 4.° · 1.º mes: dribling, pase y posiciones ──
  'bk4-dribling': {
    enClase: {
      casilla: 'tecnica',
      que: 'El dribling',
      puntos: [
        'Bota con los dedos abiertos, no con la palma',
        'Mira al frente, no al balón',
        'El balón no sube más arriba de la cintura',
      ],
    },
    casa: {
      casilla: 'resumen',
      puntos: [
        'Se dibujó driblando',
        'Dibujó la mano con los dedos abiertos',
        'Escribió por qué no mira el balón',
      ],
    },
    reto: {
      que: 'Dribla en tu patio 1 minuto con la derecha y 1 minuto con la izquierda.',
      anota: 'Veces que se me escapó el balón: ___',
    },
  },
  'bk4-pase': {
    enClase: {
      casilla: 'tecnica',
      que: 'El pase de pecho y el picado',
      puntos: [
        'Sale del pecho con las dos manos',
        'Estira los brazos hacia el compañero',
        'En el picado, el balón pica más cerca del compañero',
      ],
    },
    casa: {
      casilla: 'resumen',
      puntos: [
        'Dibujó los tres pases',
        'Escribió cuándo conviene el picado',
        'Puso fecha y título',
      ],
    },
    explica: { que: 'Cuándo conviene cada pase' },
    reto: {
      que: 'Haz 20 pases de pecho contra una pared y atrapa el balón.',
      anota: 'Pases que atrapé sin que caiga: ___ de 20',
    },
  },
  'bk4-posiciones': {
    enClase: {
      casilla: 'juego',
      que: 'Las posiciones y los desplazamientos',
      puntos: [
        'Se desplaza al costado sin cruzar los pies',
        'Ocupa su espacio sin amontonarse',
        'Vuelve a su lugar cuando su equipo pierde el balón',
      ],
    },
    casa: {
      casilla: 'resumen',
      puntos: [
        'Coloreó la zona de tiro libre',
        'Encerró el aro',
        'Escribió cuántos jugadores hay (5)',
      ],
    },
    reto: {
      que: 'Haz 3 veces el desplazamiento lateral de un lado a otro de tu cuarto.',
      anota: 'Veces que lo hice sin cruzar los pies: ___ de 3',
    },
  },
  // ── 4.° · 2.º mes: lanzamiento, bandeja y 3 contra 3 ──
  'bk4-lanzamiento': {
    enClase: {
      casilla: 'tecnica',
      que: 'El lanzamiento a la canasta',
      puntos: [
        'Pies separados, mirando el aro',
        'Codo debajo del balón',
        'Termina con la muñeca hacia abajo',
      ],
    },
    casa: {
      casilla: 'resumen',
      puntos: [
        'Dibujó los 3 pasos en orden',
        'Escribió dónde va el codo (debajo del balón)',
        'Puso fecha y título',
      ],
    },
    reto: {
      que: 'Lanza 20 bolitas de papel a una caja desde 2 pasos.',
      anota: 'Bolitas que entraron: ___ de 20',
    },
  },
  'bk4-bandeja': {
    enClase: {
      casilla: 'tecnica',
      que: 'La entrada en bandeja',
      puntos: [
        'Da sólo dos pasos con el balón en las manos',
        'Salta con la rodilla arriba',
        'Deja el balón suave en el tablero',
      ],
    },
    casa: {
      casilla: 'fichas',
      // Verdadero o falso, en el orden de la página.
      clave: ['V', 'F', 'V', 'V', 'F'],
    },
    reto: {
      que: 'Practica el «uno, dos, salto» sin balón, 10 veces.',
      anota: 'Veces que lo hice con dos pasos: ___ de 10',
    },
  },
  'bk4-tres': {
    enClase: {
      casilla: 'juego',
      que: 'El partido 3 contra 3',
      puntos: [
        'Juega sin pasos ni dobles',
        'Pasa el balón a sus compañeros',
        'Cuenta bien los puntos del partido',
      ],
    },
    casa: {
      casilla: 'fichas',
      // La tabla: canasta, tiro libre, caminar con el balón, empujar.
      clave: ['2 puntos', '1 punto', 'Falta', 'Falta'],
    },
    explica: { que: 'Las reglas del 3 contra 3' },
    reto: {
      que: 'Explícale a alguien de tu familia qué son los pasos y los dobles.',
      anota: 'A quién se lo expliqué: ___',
    },
  },

  // ── 5.° · 1.º mes: paradas, fintas, cambios de dirección y ataque ──
  'bk5-paradas': {
    enClase: {
      casilla: 'tecnica',
      que: 'Las paradas y el pivote',
      puntos: [
        'Para en 1 tiempo con los dos pies a la vez',
        'Para en 2 tiempos: un pie y luego el otro',
        'Pivotea sin despegar el pie de pivote',
      ],
    },
    casa: {
      casilla: 'resumen',
      puntos: [
        'Dibujó los pies en las dos paradas',
        'Escribió qué es el pie de pivote',
        'Puso fecha y título',
      ],
    },
    reto: {
      que: 'Corre, para en 1 tiempo y pivotea, 10 veces en tu patio.',
      anota: 'Paradas sin dar pasos de más: ___ de 10',
    },
  },
  'bk5-fintas': {
    enClase: {
      casilla: 'tecnica',
      que: 'La finta',
      puntos: [
        'Amaga hacia un lado con el cuerpo',
        'Sale rápido hacia el otro lado',
        'Protege el balón con el cuerpo al salir',
      ],
    },
    casa: {
      casilla: 'resumen',
      puntos: ['Dibujó la finta en 3 cuadros', 'Los cuadros van en orden', 'Puso fecha y título'],
    },
    explica: { que: 'Cómo engaño al defensor' },
    reto: {
      que: 'Haz 10 fintas frente a alguien de tu familia: amaga y sal hacia el otro lado.',
      anota: 'Fintas que lo engañaron: ___ de 10',
    },
  },
  'bk5-cambios': {
    enClase: {
      casilla: 'tecnica',
      que: 'El cambio de dirección driblando',
      puntos: [
        'Cambia de mano por delante del cuerpo',
        'Apoya fuerte el pie de afuera para girar',
        'No pierde el balón en el zigzag',
      ],
    },
    casa: {
      casilla: 'resumen',
      puntos: [
        'Dibujó los 5 conos',
        'Dibujó el camino en zigzag hasta el aro',
        'Puso fecha y título',
      ],
    },
    reto: {
      que: 'Dribla en zigzag entre 5 objetos de tu casa, ida y vuelta.',
      anota: 'Mi tiempo o mis vueltas sin perder el balón: ___',
    },
  },
  'bk5-ataque': {
    enClase: {
      casilla: 'juego',
      que: 'Pasar y cortar en el partido',
      puntos: [
        'Se aleja del defensor para recibir',
        'Después de pasar, corta hacia el aro',
        'Ocupa un espacio vacío',
      ],
    },
    casa: {
      casilla: 'resumen',
      puntos: [
        'Dibujó a 3 compañeros',
        'Dibujó el pase con una línea',
        'Dibujó el corte con una flecha',
      ],
    },
    explica: { que: 'Qué es pasar y cortar' },
    reto: {
      que: 'Con fichas o tapitas, muestra a tu familia la jugada de pasar y cortar.',
      anota: 'A quién se la mostré: ___',
    },
  },
  // ── 5.° · 2.º mes: tiro libre, bandeja por los dos lados y rebote ──
  'bk5-tirolibre': {
    enClase: {
      casilla: 'tecnica',
      que: 'El tiro libre',
      puntos: [
        'Pies detrás de la línea, sin pisarla',
        'Hace su rutina antes de lanzar',
        'Termina con la muñeca hacia abajo',
      ],
    },
    casa: {
      casilla: 'fichas',
      // Verdadero o falso, en el orden de la página.
      clave: ['V', 'F', 'V', 'F', 'V'],
    },
    reto: {
      que: 'Lanza 20 bolitas de papel a una caja desde una línea, con tu rutina.',
      anota: 'Bolitas que entraron: ___ de 20',
    },
  },
  'bk5-bandeja': {
    enClase: {
      casilla: 'tecnica',
      que: 'La bandeja por los dos lados',
      puntos: [
        'Dos pasos y salto por la derecha',
        'Dos pasos y salto por la izquierda',
        'Lanza con la mano del lado por el que entra',
      ],
    },
    casa: {
      casilla: 'resumen',
      puntos: [
        'Dibujó los pies en las dos bandejas',
        'Escribió la mano correcta (la izquierda)',
        'Puso fecha y título',
      ],
    },
    explica: { que: 'Con qué mano lanzo en cada lado' },
    reto: {
      que: 'Practica los pasos de la bandeja sin balón: 10 por cada lado.',
      anota: 'Lado que me sale mejor: ___',
    },
  },
  'bk5-rebote': {
    enClase: {
      casilla: 'juego',
      que: 'El rebote',
      puntos: [
        'Se pone entre el rival y el aro',
        'Atrapa con las dos manos, en lo alto del salto',
        'Pasa rápido después de atrapar',
      ],
    },
    casa: {
      casilla: 'fichas',
      // La tabla: dos manos, empujar, ponerse entre el rival y el aro, pasar rápido.
      clave: ['Sí', 'No', 'Sí', 'Sí'],
    },
    reto: {
      que: 'Lanza una pelota alto y atrápala con las dos manos en lo más alto del salto, 20 veces.',
      anota: 'Veces que la atrapé arriba: ___ de 20',
    },
  },

  // ── 6.° · 1.º mes: sistemas ofensivos y defensivos ──
  'bk6-ofensivo': {
    enClase: {
      casilla: 'juego',
      que: 'El sistema de ataque',
      puntos: [
        'Ocupa su lugar al abrir la cancha',
        'Pasa rápido, sin quedarse con el balón',
        'Reemplaza al compañero que cortó',
      ],
    },
    casa: {
      casilla: 'resumen',
      puntos: [
        'Dibujó a los 5 compañeros en su lugar',
        'Escribió el nombre de cada uno',
        'Puso fecha y título',
      ],
    },
    reto: {
      que: 'Mira un partido de básquet (en la tele, el celular o tu barrio) y cuenta cuántos pases hace un equipo antes de tirar.',
      anota: 'Pases antes del tiro: ___',
    },
  },
  'bk6-defensa': {
    enClase: {
      casilla: 'juego',
      que: 'La defensa individual y en zona',
      puntos: [
        'Mantiene su marca o su zona',
        'Habla en defensa: «tengo», «cambio», «ayuda»',
        'Defiende sin hacer falta',
      ],
    },
    casa: {
      casilla: 'resumen',
      puntos: [
        'Escribió a quién cuida en cada defensa',
        'Escribió cuándo conviene cada una',
        'Anotó las palabras de la defensa',
      ],
    },
    explica: { que: 'La diferencia entre individual y zona' },
    reto: {
      que: 'Haz 3 series de 20 segundos de desplazamiento defensivo, sin cruzar los pies.',
      anota: 'Series completas: ___ de 3',
    },
  },
  'bk6-sistemas': {
    enClase: {
      casilla: 'juego',
      que: 'Atacar con sistema y volver a defender',
      puntos: [
        'Aplica el sistema del equipo al atacar',
        'Vuelve a defender en 3 segundos al perder el balón',
        'Cumple el rol que le toca',
      ],
    },
    casa: {
      casilla: 'resumen',
      puntos: [
        'Escribió cómo atacan',
        'Escribió cómo defienden',
        'Escribió qué hacen al perder el balón',
      ],
    },
    reto: {
      que: 'Explica a alguien de tu familia el plan de juego de tu equipo.',
      anota: 'A quién se lo expliqué: ___',
    },
  },
  // ── 6.° · 2.º mes: contraataque, pantalla y media distancia ──
  'bk6-contraataque': {
    enClase: {
      casilla: 'juego',
      que: 'El contraataque',
      puntos: [
        'Da el primer pase rápido después del rebote',
        'Corre por su carril',
        'Pasa al compañero mejor ubicado',
      ],
    },
    casa: {
      casilla: 'resumen',
      puntos: [
        'Dibujó los 3 carriles con flechas',
        'Marcó con una X a quien lleva el balón',
        'Escribió por qué conviene correr rápido',
      ],
    },
    reto: {
      que: 'Haz 5 piques de 10 metros, ida y vuelta, lo más rápido que puedas.',
      anota: 'Piques completos: ___ de 5',
    },
  },
  'bk6-pantalla': {
    enClase: {
      casilla: 'tecnica',
      que: 'La pantalla',
      puntos: [
        'Se para firme y quieto, al costado del defensor',
        'No empuja ni se mueve para chocar',
        'Después de la pantalla, se abre para recibir',
      ],
    },
    casa: {
      casilla: 'fichas',
      // Verdadero o falso, en el orden de la página.
      clave: ['V', 'F', 'V', 'V', 'F'],
    },
    explica: { que: 'Para qué sirve la pantalla' },
    reto: {
      que: 'Con fichas o tapitas, muestra a tu familia cómo una pantalla deja libre a un compañero.',
      anota: 'A quién se la mostré: ___',
    },
  },
  'bk6-mediadistancia': {
    enClase: {
      casilla: 'tecnica',
      que: 'El tiro de media distancia',
      puntos: [
        'Recibe y para en 1 tiempo, equilibrado',
        'Codo debajo del balón, mirando el aro',
        'Termina con la muñeca hacia abajo',
      ],
    },
    casa: {
      casilla: 'resumen',
      puntos: [
        'Marcó 5 puntos de tiro en la cancha',
        'Escribió cuántos encestó en cada uno',
        'Puso fecha y título',
      ],
    },
    reto: {
      que: 'Lanza 20 bolitas de papel a una caja desde 5 lugares distintos.',
      anota: 'Bolitas que entraron: ___ de 20',
    },
  },
}

/**
 * La evaluación del PDC de cada mes: lección de 5 preguntas con clave y
 * circuito de estaciones. `guias` dice a qué mes pertenece cada bloque.
 */
export const EVALUACION_PDC_BALONCESTO = {
  4: {
    guias: ['bk4-dribling', 'bk4-pase', 'bk4-posiciones', 'bk4-minibasquet'],
    titulo: 'Dribling, pase y reglas del mini básquet',
    leccion: [
      {
        p: '¿Con qué parte de la mano driblas?',
        opciones: ['Con la palma', 'Con los dedos abiertos', 'Con el puño'],
        r: 'Con los dedos abiertos',
      },
      {
        p: 'Cuando driblas, ¿adónde miras?',
        opciones: ['Al balón', 'Al frente'],
        r: 'Al frente',
      },
      {
        p: 'Hay un defensor con los brazos arriba entre tú y tu compañero. ¿Qué pase usas?',
        opciones: ['De pecho', 'Picado', 'Sobre la cabeza'],
        r: 'Picado',
      },
      {
        p: '¿Cuántos jugadores tiene cada equipo en la cancha?',
        opciones: ['3', '5', '11'],
        r: '5',
      },
      {
        p: 'Driblar, parar y volver a driblar, ¿es dobles o se puede?',
        opciones: ['Es dobles', 'Se puede'],
        r: 'Es dobles',
      },
    ],
    estaciones: [
      { que: 'Conos superados driblando', intentos: 6 },
      { que: 'Pases de pecho que llegan al compañero', intentos: 10 },
      { que: 'Desplazamientos laterales sin cruzar los pies', intentos: 3 },
    ],
  },
  5: {
    guias: ['bk5-paradas', 'bk5-fintas', 'bk5-cambios', 'bk5-ataque'],
    titulo: 'Paradas, fintas y ataque',
    leccion: [
      {
        p: 'En la parada en 1 tiempo, los pies caen…',
        opciones: ['Los dos a la vez', 'Uno y luego el otro'],
        r: 'Los dos a la vez',
      },
      { p: '¿Qué pie no se puede despegar cuando pivoteas?', r: 'El pie de pivote' },
      {
        p: 'En una finta, primero amagas hacia un lado y luego…',
        opciones: ['Sales hacia el mismo lado', 'Sales hacia el otro lado', 'Te quedas quieto'],
        r: 'Sales hacia el otro lado',
      },
      {
        p: 'Para cambiar de dirección, ¿qué pie apoyas fuerte?',
        opciones: ['El de afuera', 'El de adentro'],
        r: 'El de afuera',
      },
      {
        p: 'Después de pasar el balón, ¿qué haces?',
        opciones: ['Me quedo quieto', 'Corto hacia el aro', 'Pido el balón de vuelta sin moverme'],
        r: 'Corto hacia el aro',
      },
    ],
    estaciones: [
      { que: 'Paradas correctas sin pasos', intentos: 10 },
      { que: 'Cambios de mano en zigzag sin perder el balón', intentos: 10 },
      { que: 'Fintas que superan al defensor', intentos: 5 },
    ],
  },
  6: {
    guias: ['bk6-ofensivo', 'bk6-defensa', 'bk6-sistemas', 'bk6-campeonato'],
    titulo: 'Sistemas de ataque y de defensa',
    leccion: [
      {
        p: 'En la defensa en zona, ¿qué cuidas?',
        opciones: ['A un rival', 'Un espacio de la cancha'],
        r: 'Un espacio de la cancha',
      },
      {
        p: 'En la defensa individual, ¿qué cuidas?',
        opciones: ['A un rival', 'Un espacio de la cancha'],
        r: 'A un rival',
      },
      {
        p: 'Escribe una palabra que usamos para hablar en defensa.',
        r: '«Tengo», «cambio» o «ayuda».',
      },
      {
        p: 'Al perder el balón, ¿en cuántos segundos volvemos a defender?',
        opciones: ['3', '10', '24'],
        r: '3',
      },
      {
        p: 'Escribe un rol que se cumple en un campeonato además de jugar.',
        r: 'Árbitro, anotador o cronometrista.',
        abierta: true,
      },
    ],
    estaciones: [
      { que: 'Pases seguidos sin perder el balón (5 contra 0)', intentos: 10 },
      { que: 'Series de desplazamiento defensivo sin cruzar los pies', intentos: 3 },
      { que: 'Tiros encestados desde cerca', intentos: 10 },
    ],
  },
}

/** El 2.º mes (08-10-2026): lanzamiento, bandeja, rebote, contraataque y pantalla. */
export const EVALUACION_PDC_BALONCESTO_2 = {
  4: {
    guias: ['bk4-lanzamiento', 'bk4-bandeja', 'bk4-tres', 'bk4-festival'],
    titulo: 'Lanzamiento, bandeja y 3 contra 3',
    leccion: [
      {
        p: 'Al lanzar, ¿dónde va el codo?',
        opciones: ['Afuera, abierto', 'Debajo del balón', 'Arriba de la cabeza'],
        r: 'Debajo del balón',
      },
      {
        p: 'En la entrada en bandeja, ¿cuántos pasos das con el balón en las manos?',
        opciones: ['1', '2', '4'],
        r: '2',
      },
      {
        p: '¿Cuántos puntos vale una canasta en el partido?',
        opciones: ['1', '2', '3'],
        r: '2',
      },
      {
        p: 'Si caminas con el balón en las manos, ¿es punto o falta?',
        opciones: ['Punto', 'Falta'],
        r: 'Falta',
      },
      {
        p: 'Escribe una regla de juego limpio del festival.',
        r: 'Cualquier regla de respeto: saludar al rival, aceptar al árbitro, que todos jueguen, ayudar al compañero.',
        abierta: true,
      },
    ],
    estaciones: [
      { que: 'Canastas desde cerca', intentos: 10 },
      { que: 'Bandejas con dos pasos que entran', intentos: 5 },
      { que: 'Pases de pecho que llegan al compañero', intentos: 10 },
    ],
  },
  5: {
    guias: ['bk5-tirolibre', 'bk5-bandeja', 'bk5-rebote', 'bk5-festival'],
    titulo: 'Tiro libre, bandeja y rebote',
    leccion: [
      {
        p: '¿Cuántos puntos vale un tiro libre?',
        opciones: ['1', '2', '3'],
        r: '1',
      },
      {
        p: 'Al lanzar un tiro libre, ¿puedes pisar la línea?',
        opciones: ['Sí', 'No'],
        r: 'No',
      },
      {
        p: 'Si entras en bandeja por la izquierda, ¿con qué mano lanzas?',
        opciones: ['Con la derecha', 'Con la izquierda'],
        r: 'Con la izquierda',
      },
      {
        p: 'Para ganar el rebote, ¿dónde te pones?',
        opciones: ['Detrás del rival', 'Entre el rival y el aro', 'Lejos del aro'],
        r: 'Entre el rival y el aro',
      },
      {
        p: 'En los equipos mixtos del festival, ¿quiénes juegan?',
        opciones: ['Sólo los que mejor juegan', 'Todos, el mismo tiempo'],
        r: 'Todos, el mismo tiempo',
      },
    ],
    estaciones: [
      { que: 'Tiros libres encestados', intentos: 10 },
      { que: 'Bandejas que entran, 3 por cada lado', intentos: 6 },
      { que: 'Rebotes atrapados con las dos manos', intentos: 5 },
    ],
  },
  6: {
    guias: ['bk6-contraataque', 'bk6-pantalla', 'bk6-mediadistancia', 'bk6-festival'],
    titulo: 'Contraataque, pantalla y tiro',
    leccion: [
      {
        p: 'En el contraataque, ¿por cuántos carriles corre el equipo?',
        opciones: ['1', '3', '5'],
        r: '3',
      },
      {
        p: '¿Cuándo empieza el contraataque?',
        opciones: ['Cuando el rival ya está defendiendo', 'Apenas recuperamos el balón'],
        r: 'Apenas recuperamos el balón',
      },
      {
        p: 'En la pantalla, ¿qué haces?',
        opciones: ['Empujo al defensor', 'Me quedo quieto y firme', 'Corro detrás del balón'],
        r: 'Me quedo quieto y firme',
      },
      { p: '¿Para qué sirve la pantalla?', r: 'Para que un compañero quede libre.' },
      {
        p: 'Antes del tiro de media distancia, ¿cómo paras?',
        opciones: ['En 1 tiempo, equilibrado', 'Corriendo, sin parar'],
        r: 'En 1 tiempo, equilibrado',
      },
    ],
    estaciones: [
      { que: 'Tiros encestados desde 5 puntos de media distancia', intentos: 10 },
      { que: 'Contraataques 2 contra 1 que terminan en tiro', intentos: 5 },
      { que: 'Pantallas bien puestas, quieto y sin empujar', intentos: 5 },
    ],
  },
}
