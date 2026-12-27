/**
 * El vocabulario de cada deporte para la página «¡Juego y aprendo!» del
 * cuadernillo (pedido del usuario, 05-10-2026: «más didácticas: colorear, sopa
 * de letras, crucigramas, recortes punteados… que ya vengan elaboradas»).
 *
 * De aquí salen el crucigrama, la sopa, el «une con flechas» y el «completa la
 * palabra»: una sola lista por deporte, con su pista corta, de tú y sin
 * palabras difíciles. Las palabras van sin tilde ni espacios (entran en una
 * grilla); `muestra` es como se escriben de verdad.
 *
 * `color` es el del deporte en la cartilla: tonos medios, que en una fotocopia
 * en blanco y negro quedan en un gris donde el texto blanco se sigue leyendo.
 * `dibujo` es lo que se colorea (ver dibujos.js).
 */
const p = (palabra, pista, muestra = palabra) => ({ palabra, pista, muestra })

export const GLOSARIOS = {
  futbol: {
    color: [22, 128, 74],
    dibujo: 'futbol',
    puntos: 'balon',
    palabras: [
      p('BALON', 'Lo pateamos para hacer goles.', 'Balón'),
      p('ARCO', 'Ahí tiene que entrar el balón.', 'Arco'),
      p('PORTERO', 'Cuida el arco y puede usar las manos.', 'Portero'),
      p('PASE', 'Le doy el balón a un compañero.', 'Pase'),
      p('GOL', 'Cuando el balón entra al arco.', 'Gol'),
      p('FINTA', 'Engaño al rival con el cuerpo.', 'Finta'),
      p('REMATE', 'Patada fuerte hacia el arco.', 'Remate'),
      p('CANCHA', 'El lugar donde jugamos.', 'Cancha'),
      p('ARBITRO', 'Hace cumplir las reglas.', 'Árbitro'),
      p('EQUIPO', 'Jugamos juntos, como un…', 'Equipo'),
    ],
  },
  voleibol: {
    color: [214, 98, 18],
    dibujo: 'voleibol',
    puntos: 'balon',
    palabras: [
      p('RED', 'Separa los dos lados de la cancha.', 'Red'),
      p('SAQUE', 'Así empieza cada jugada.', 'Saque'),
      p('VOLEO', 'Golpe con los dedos, sobre la frente.', 'Voleo'),
      p('ANTEBRAZO', 'Con él hacemos el golpe bajo.', 'Antebrazo'),
      p('PUNTO', 'Lo ganas si el balón toca el piso del rival.', 'Punto'),
      p('PASE', 'Le doy el balón a un compañero.', 'Pase'),
      p('ROTACION', 'Cambiamos de lugar en la cancha.', 'Rotación'),
      p('BLOQUEO', 'Saltamos junto a la red con los brazos arriba.', 'Bloqueo'),
      p('DEDOS', 'Tocan el balón en el voleo.', 'Dedos'),
      p('EQUIPO', 'Jugamos juntos, como un…', 'Equipo'),
    ],
  },
  baloncesto: {
    color: [196, 84, 20],
    dibujo: 'baloncesto',
    puntos: 'balon',
    palabras: [
      p('CANASTA', 'Aro con red donde encestamos.', 'Canasta'),
      p('DRIBLE', 'Botar el balón mientras avanzo.', 'Drible'),
      p('PASE', 'Le doy el balón a un compañero.', 'Pase'),
      p('TABLERO', 'La tabla que está detrás del aro.', 'Tablero'),
      p('REBOTE', 'Atrapar el balón que no entró.', 'Rebote'),
      p('TIRO', 'Lanzo el balón hacia el aro.', 'Tiro'),
      p('BOTE', 'Cada vez que el balón toca el piso.', 'Bote'),
      p('DEFENSA', 'Cuido que el rival no enceste.', 'Defensa'),
      p('ARO', 'El círculo de metal de la canasta.', 'Aro'),
      p('EQUIPO', 'Jugamos juntos, como un…', 'Equipo'),
    ],
  },
  atletismo: {
    color: [180, 40, 60],
    dibujo: 'atletismo',
    puntos: 'medalla',
    palabras: [
      p('CARRERA', 'Competimos corriendo.', 'Carrera'),
      p('SALIDA', 'El momento en que partimos.', 'Salida'),
      p('META', 'La línea donde termina la carrera.', 'Meta'),
      p('RELEVO', 'Le paso el testigo a un compañero.', 'Relevo'),
      p('TESTIGO', 'El tubo que pasamos en el relevo.', 'Testigo'),
      p('SALTO', 'Me impulso y vuelo un momento.', 'Salto'),
      p('VALLA', 'Obstáculo que saltamos corriendo.', 'Valla'),
      p('LANZAR', 'Tirar la pelota lo más lejos posible.', 'Lanzar'),
      p('RITMO', 'La velocidad pareja de mis pasos.', 'Ritmo'),
      p('PISTA', 'El camino donde corremos.', 'Pista'),
    ],
  },
  ajedrez: {
    color: [70, 70, 150],
    dibujo: 'ajedrez',
    puntos: 'torre',
    palabras: [
      p('REY', 'Si queda en mate, se acaba la partida.', 'Rey'),
      p('DAMA', 'Se mueve en todas las direcciones.', 'Dama'),
      p('TORRE', 'Va en línea recta.', 'Torre'),
      p('ALFIL', 'Va en diagonal.', 'Alfil'),
      p('CABALLO', 'Salta en forma de L.', 'Caballo'),
      p('PEON', 'Avanza de a una casilla.', 'Peón'),
      p('JAQUE', 'Cuando atacan al rey.', 'Jaque'),
      p('MATE', 'Jaque sin salida.', 'Mate'),
      p('TABLERO', 'Tiene 64 casillas.', 'Tablero'),
      p('ENROQUE', 'El rey y la torre cambian de lugar.', 'Enroque'),
    ],
  },
  'tenis-mesa': {
    color: [24, 112, 168],
    dibujo: 'tenisMesa',
    puntos: 'paleta',
    palabras: [
      p('PALETA', 'Con ella golpeo la pelota.', 'Paleta'),
      p('PELOTA', 'Es chiquita, blanca o naranja.', 'Pelota'),
      p('RED', 'Divide la mesa en dos.', 'Red'),
      p('MESA', 'Donde rebota la pelota.', 'Mesa'),
      p('SAQUE', 'Así empieza cada punto.', 'Saque'),
      p('REVES', 'Golpe con el otro lado de la paleta.', 'Revés'),
      p('DERECHA', 'Golpe del lado de mi mano fuerte.', 'Derecha'),
      p('EFECTO', 'El giro que le doy a la pelota.', 'Efecto'),
      p('PUNTO', 'Lo gano si el rival no devuelve la pelota.', 'Punto'),
      p('BOTE', 'La pelota toca la mesa.', 'Bote'),
    ],
  },
  gimnasia: {
    color: [150, 50, 140],
    dibujo: 'gimnasia',
    puntos: 'estrella',
    palabras: [
      p('VOLTERETA', 'Giro hacia adelante sobre la espalda.', 'Voltereta'),
      p('EQUILIBRIO', 'Me quedo quieto sin caerme.', 'Equilibrio'),
      p('COLCHONETA', 'Donde giramos sin golpearnos.', 'Colchoneta'),
      p('SALTO', 'Me impulso y vuelo un momento.', 'Salto'),
      p('VELA', 'Piernas arriba, apoyado en los hombros.', 'Vela'),
      p('PUENTE', 'Arco con manos y pies en el piso.', 'Puente'),
      p('RUEDA', 'Giro de lado, con manos y pies.', 'Rueda'),
      p('POSTURA', 'La forma en que pongo mi cuerpo.', 'Postura'),
      p('ESTIRAR', 'Alargo mis músculos despacio.', 'Estirar'),
      p('GIRO', 'Doy una vuelta.', 'Giro'),
    ],
  },
  capacidades: {
    color: [200, 120, 10],
    dibujo: 'capacidades',
    puntos: 'corazon',
    palabras: [
      p('FUERZA', 'Me sirve para empujar y levantar.', 'Fuerza'),
      p('VELOCIDAD', 'Llegar rápido de un lugar a otro.', 'Velocidad'),
      p('RESISTENCIA', 'Aguantar mucho tiempo sin parar.', 'Resistencia'),
      p('ESTIRAR', 'Lo hago para ser más flexible.', 'Estirar'),
      p('PULSO', 'Los latidos que cuento en mi muñeca.', 'Pulso'),
      p('CORAZON', 'Late más rápido cuando corro.', 'Corazón'),
      p('AGILIDAD', 'Cambiar de dirección sin caerme.', 'Agilidad'),
      p('EQUILIBRIO', 'Me quedo quieto en un pie.', 'Equilibrio'),
      p('SALTAR', 'Despegar los dos pies del piso.', 'Saltar'),
      p('REACCION', 'Responder rápido a una señal.', 'Reacción'),
    ],
  },
  juegos: {
    color: [20, 140, 140],
    dibujo: 'juegos',
    puntos: 'estrella',
    palabras: [
      p('RONDA', 'Jugamos tomados de la mano en círculo.', 'Ronda'),
      p('CUERDA', 'Saltamos con ella.', 'Cuerda'),
      p('TROMPO', 'Lo hacemos bailar con una pita.', 'Trompo'),
      p('PELOTA', 'Rueda, rebota y se lanza.', 'Pelota'),
      p('EQUIPO', 'Jugamos juntos, como un…', 'Equipo'),
      p('REGLAS', 'Lo que todos respetamos al jugar.', 'Reglas'),
      p('TURNO', 'Esperar el momento de jugar.', 'Turno'),
      p('RESPETO', 'Tratar bien a todos, ganemos o perdamos.', 'Respeto'),
      p('AMIGOS', 'Con ellos juego en el recreo.', 'Amigos'),
      p('META', 'A donde tenemos que llegar.', 'Meta'),
    ],
  },
  salud: {
    color: [40, 140, 60],
    dibujo: 'salud',
    puntos: 'corazon',
    palabras: [
      p('AGUA', 'La tomo para hidratarme.', 'Agua'),
      p('FRUTA', 'Manzana, plátano o naranja.', 'Fruta'),
      p('HIGIENE', 'Lavarme las manos y el cuerpo.', 'Higiene'),
      p('DESCANSO', 'Dormir bien para recuperarme.', 'Descanso'),
      p('POSTURA', 'Sentarme derecho cuida mi espalda.', 'Postura'),
      p('CORAZON', 'Se hace fuerte cuando me muevo.', 'Corazón'),
      p('PULSO', 'Los latidos que cuento en mi muñeca.', 'Pulso'),
      p('JABON', 'Con él me lavo las manos.', 'Jabón'),
      p('ALIMENTO', 'Lo que como para tener energía.', 'Alimento'),
      p('ENERGIA', 'Lo que me da la comida para moverme.', 'Energía'),
    ],
  },
  balonmano: {
    color: [30, 100, 160],
    dibujo: 'balonmano',
    puntos: 'balon',
    palabras: [
      p('BALON', 'Lo lanzamos con la mano.', 'Balón'),
      p('ARCO', 'Ahí tiene que entrar el balón.', 'Arco'),
      p('AREA', 'Zona del portero que no se pisa.', 'Área'),
      p('PASE', 'Le doy el balón a un compañero.', 'Pase'),
      p('BOTE', 'El balón toca el piso.', 'Bote'),
      p('LANZAR', 'Tirar el balón hacia el arco.', 'Lanzar'),
      p('PORTERO', 'Cuida el arco.', 'Portero'),
      p('PASOS', 'Sólo puedo dar tres con el balón en la mano.', 'Pasos'),
      p('EQUIPO', 'Jugamos juntos, como un…', 'Equipo'),
      p('FINTA', 'Engaño al rival con el cuerpo.', 'Finta'),
    ],
  },
  feria: {
    color: [190, 140, 0],
    dibujo: 'feria',
    puntos: 'medalla',
    palabras: [
      p('MEDALLA', 'Premio que se cuelga en el cuello.', 'Medalla'),
      p('TROFEO', 'Copa que gana el mejor equipo.', 'Trofeo'),
      p('EQUIPO', 'Jugamos juntos, como un…', 'Equipo'),
      p('PUBLICO', 'Las personas que nos miran.', 'Público'),
      p('BANDERA', 'La llevamos en el desfile.', 'Bandera'),
      p('DESFILE', 'Caminamos en fila ante todos.', 'Desfile'),
      p('ESTACION', 'Lugar con un juego en la feria.', 'Estación'),
      p('APLAUSO', 'Lo que damos al terminar.', 'Aplauso'),
      p('ENSAYO', 'Practicamos antes de mostrar.', 'Ensayo'),
      p('FERIA', 'Fiesta donde mostramos lo aprendido.', 'Feria'),
    ],
  },
  // Matemática 4° (10-10-2026): las palabras del 1.er trimestre.
  matematica: {
    color: [92, 72, 170],
    dibujo: 'matematica',
    puntos: 'estrella',
    palabras: [
      p('SUMA', 'Juntamos dos cantidades.', 'Suma'),
      p('RESTA', 'Quitamos una cantidad a otra.', 'Resta'),
      p('CIFRA', 'Cada signo con que escribo un número.', 'Cifra'),
      p('DECENA', 'Diez unidades juntas.', 'Decena'),
      p('CENTENA', 'Cien unidades juntas.', 'Centena'),
      p('MILLAR', 'Mil unidades juntas.', 'Millar'),
      p('LADO', 'Cada línea recta de un polígono.', 'Lado'),
      p('VERTICE', 'Punto donde se juntan dos lados.', 'Vértice'),
      p('PRISMA', 'Cuerpo con dos bases iguales.', 'Prisma'),
      p('PERIMETRO', 'La suma de todos los lados.', 'Perímetro'),
    ],
  },
  // Comunicación y Lenguajes (27-12-2026): las palabras de los textos que se
  // leen y escriben en 4.° a 6.° de Primaria.
  comunicacion: {
    color: [176, 72, 60],
    dibujo: 'comunicacion',
    puntos: 'estrella',
    palabras: [
      p('TITULO', 'El nombre que va arriba del texto.', 'Título'),
      p('AUTOR', 'La persona que escribió el texto.', 'Autor'),
      p('VERSO', 'Cada línea de un poema.', 'Verso'),
      p('RIMA', 'Sonidos iguales al final de los versos.', 'Rima'),
      p('FABULA', 'Cuento de animales con moraleja.', 'Fábula'),
      p('LEYENDA', 'Relato que explica el origen de algo.', 'Leyenda'),
      p('NOTICIA', 'Informa un hecho real y reciente.', 'Noticia'),
      p('PARRAFO', 'Grupo de oraciones con una idea.', 'Párrafo'),
      p('DIALOGO', 'Conversación por turnos.', 'Diálogo'),
      p('LECTOR', 'La persona que lee.', 'Lector'),
    ],
  },
}

/** El glosario de una guía; el de juegos si su deporte no tiene uno. */
export const glosarioDe = (guia) => GLOSARIOS[guia?.familiaId] ?? GLOSARIOS.juegos
