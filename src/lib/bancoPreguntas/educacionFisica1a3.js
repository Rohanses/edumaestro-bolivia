/**
 * Banco de preguntas de Educación Física 1.°, 2.° y 3.° de Primaria.
 *
 * Los Planes y Programas (RM 1040/2022) traen para los tres años los mismos
 * contenidos, con los mismos títulos: lo que cambia es la exigencia en la
 * cancha, no lo que se pregunta del SABER. Por eso es un solo banco para los
 * tres. Las preguntas son cortas y con tres alternativas, para leerlas en voz
 * alta, y preguntan reglas, cuidados y por qué se hace cada cosa; el HACER se
 * evalúa en la cancha. Cómo se reconocen los deportes: educacionFisicaComun.js.
 */
import { DEPORTE } from './educacionFisicaComun.js'

const BANCO = [
  {
    id: 'medidas-salud',
    nombre: 'Peso, talla, postura y buena alimentación',
    fuertes: [/antropom/, /alteraciones posturales/, /consumo de alimentos/],
    preguntas: [
      {
        p: 'Para saber cuánto pesamos usamos una:',
        o: ['Balanza', 'Regla', 'Pelota'],
        r: 'Balanza',
      },
      { p: 'La talla es lo que medimos de:', o: ['Alto', 'Peso', 'Rapidez'], r: 'Alto' },
      {
        p: 'Para sentarnos bien, la espalda va:',
        o: ['Derecha', 'Muy encorvada', 'Acostada'],
        r: 'Derecha',
      },
      {
        p: 'La mochila se lleva:',
        o: ['En los dos hombros', 'En un solo dedo', 'Arrastrando'],
        r: 'En los dos hombros',
      },
      {
        p: 'Antes de hacer deporte es mejor comer:',
        o: ['Una fruta', 'Muchos dulces', 'Papas fritas'],
        r: 'Una fruta',
      },
      { p: 'Después de correr debemos tomar:', o: ['Agua', 'Gaseosa', 'Nada nunca'], r: 'Agua' },
    ],
  },
  {
    id: 'juegos',
    nombre: 'Juegos motores, tradicionales y populares',
    fuertes: [/juegos motores/, /tradicional/],
    preguntas: [
      {
        p: 'Un juego tradicional de Bolivia es:',
        o: ['La rayuela (tunkuña)', 'El videojuego', 'El celular'],
        r: 'La rayuela (tunkuña)',
      },
      {
        p: 'En los juegos con los compañeros debemos:',
        o: ['Respetar las reglas', 'Hacer trampa', 'Empujar'],
        r: 'Respetar las reglas',
      },
      {
        p: 'Para jugar a la cuerda necesitamos:',
        o: ['Saltar a tiempo', 'Quedarnos quietos', 'Cerrar los ojos'],
        r: 'Saltar a tiempo',
      },
      {
        p: 'Si pierdo en un juego, lo correcto es:',
        o: ['Felicitar al otro', 'Enojarme y pegar', 'Irme llorando'],
        r: 'Felicitar al otro',
      },
      {
        p: 'Antes de jugar, el cuerpo se prepara con el:',
        o: ['Calentamiento', 'Almuerzo', 'Sueño'],
        r: 'Calentamiento',
      },
      {
        p: 'Las canicas, el trompo y la rayuela son juegos:',
        o: ['Tradicionales', 'Digitales', 'Prohibidos'],
        r: 'Tradicionales',
      },
    ],
  },
  {
    id: 'gimnasia',
    nombre: 'Gimnasia educativa: formaciones',
    deporte: DEPORTE.gimnasia,
    fuertes: [/gimnasi/, /formaciones/],
    preguntas: [
      {
        p: 'Ponerse uno detrás de otro es formar en:',
        o: ['Columna', 'Círculo', 'Desorden'],
        r: 'Columna',
      },
      {
        p: 'Ponerse uno al lado de otro es formar en:',
        o: ['Fila', 'Columna', 'Montón'],
        r: 'Fila',
      },
      {
        p: 'Cuando el profesor dice «firmes», debo:',
        o: ['Quedarme derecho y quieto', 'Correr', 'Sentarme'],
        r: 'Quedarme derecho y quieto',
      },
      {
        p: 'Para hacer un rol adelante, la cabeza:',
        o: ['Se mete hacia el pecho', 'Va hacia atrás', 'Toca el piso primero'],
        r: 'Se mete hacia el pecho',
      },
      { p: 'En la ronda formamos un:', o: ['Círculo', 'Cuadrado', 'Triángulo'], r: 'Círculo' },
      {
        p: 'Para no lastimarnos en la gimnasia usamos:',
        o: ['Colchonetas', 'Piedras', 'Vidrios'],
        r: 'Colchonetas',
      },
    ],
  },
  {
    id: 'atletismo',
    nombre: 'Mini atletismo: arrancada, carrera y relevos',
    deporte: DEPORTE.atletismo,
    fuertes: [/atletismo/, /arrancada/, /relevo/],
    preguntas: [
      {
        p: 'En la carrera, la salida se da con la palabra:',
        o: ['¡Ya!', '¡Alto!', '¡Siéntate!'],
        r: '¡Ya!',
      },
      {
        p: 'En una carrera de relevos se pasa un:',
        o: ['Testimonio (bastón)', 'Balón', 'Cuaderno'],
        r: 'Testimonio (bastón)',
      },
      {
        p: 'Al correr, los brazos:',
        o: ['Se mueven adelante y atrás', 'Van quietos arriba', 'Van en los bolsillos'],
        r: 'Se mueven adelante y atrás',
      },
      {
        p: 'Gana la carrera quien:',
        o: ['Llega primero a la meta', 'Sale antes de la señal', 'Empuja a otro'],
        r: 'Llega primero a la meta',
      },
      {
        p: 'Cada corredor debe ir por su:',
        o: ['Carril', 'Lado que quiera', 'Camino de tierra'],
        r: 'Carril',
      },
      {
        p: 'Salir antes de la señal es una:',
        o: ['Salida falsa', 'Buena salida', 'Meta'],
        r: 'Salida falsa',
      },
    ],
  },
  {
    id: 'basquet',
    nombre: 'Mini básquet',
    deporte: DEPORTE.basquet,
    fuertes: [DEPORTE.basquet],
    preguntas: [
      {
        p: 'En el básquet el balón se lleva:',
        o: ['Botándolo con la mano', 'Pateándolo', 'Abrazado corriendo'],
        r: 'Botándolo con la mano',
      },
      {
        p: 'Para hacer un punto el balón debe entrar en el:',
        o: ['Aro (canasta)', 'Arco', 'Hoyo del piso'],
        r: 'Aro (canasta)',
      },
      { p: 'Botar el balón se llama también:', o: ['Dribling', 'Saque', 'Gol'], r: 'Dribling' },
      {
        p: 'Al botar, la vista va:',
        o: ['Al frente, no al balón', 'Siempre al piso', 'Cerrada'],
        r: 'Al frente, no al balón',
      },
      {
        p: 'Caminar con el balón en las manos sin botarlo es:',
        o: ['Falta (pasos)', 'Gol', 'Correcto'],
        r: 'Falta (pasos)',
      },
      {
        p: 'Para pasar el balón a un compañero uso:',
        o: ['Las dos manos al pecho', 'La cabeza', 'El pie'],
        r: 'Las dos manos al pecho',
      },
    ],
  },
  {
    id: 'voley',
    nombre: 'Mini vóley: dedos y antebrazo',
    deporte: DEPORTE.voley,
    fuertes: [DEPORTE.voley, /digitacion/],
    preguntas: [
      {
        p: 'Si el balón viene alto, lo toco con:',
        o: ['Los dedos sobre la frente', 'El pie', 'El codo'],
        r: 'Los dedos sobre la frente',
      },
      {
        p: 'Si el balón viene bajo, lo toco con:',
        o: ['Los antebrazos juntos', 'La cabeza', 'Una mano cerrada'],
        r: 'Los antebrazos juntos',
      },
      {
        p: 'En el vóley el balón debe pasar por encima de la:',
        o: ['Red', 'Canasta', 'Portería'],
        r: 'Red',
      },
      {
        p: 'En el vóley el balón no puede:',
        o: ['Tocar el piso de mi lado', 'Pasar la red', 'Ir alto'],
        r: 'Tocar el piso de mi lado',
      },
      {
        p: 'Para recibir con antebrazo, las rodillas van:',
        o: ['Un poco dobladas', 'Muy rectas', 'En el piso'],
        r: 'Un poco dobladas',
      },
      {
        p: 'Tocar el balón con las yemas de los dedos se llama:',
        o: ['Digitación', 'Remate', 'Patada'],
        r: 'Digitación',
      },
    ],
  },
  {
    id: 'futbol',
    nombre: 'Fútbol: pase, recepción y conducción',
    deporte: DEPORTE.futbol,
    fuertes: [DEPORTE.futbol],
    preguntas: [
      {
        p: 'En el fútbol el balón se juega con:',
        o: ['Los pies', 'Las manos', 'Una raqueta'],
        r: 'Los pies',
      },
      {
        p: 'El único que puede tocar el balón con las manos es el:',
        o: ['Arquero', 'Delantero', 'Árbitro'],
        r: 'Arquero',
      },
      {
        p: 'Llevar el balón con el pie mientras corro es:',
        o: ['Conducir', 'Lanzar', 'Atrapar'],
        r: 'Conducir',
      },
      {
        p: 'Para un pase corto y preciso uso:',
        o: ['El borde interno del pie', 'La punta del pie', 'El talón'],
        r: 'El borde interno del pie',
      },
      {
        p: 'Parar y controlar el balón que me pasan es la:',
        o: ['Recepción', 'Conducción', 'Falta'],
        r: 'Recepción',
      },
      { p: 'Un gol es cuando el balón entra en el:', o: ['Arco', 'Aro', 'Hoyo'], r: 'Arco' },
    ],
  },
  {
    id: 'tenis-natacion',
    nombre: 'Tenis de mesa y natación',
    deporte: DEPORTE.tenis,
    fuertes: [DEPORTE.tenis, /natacion/],
    preguntas: [
      {
        p: 'En el tenis de mesa el balón se golpea con una:',
        o: ['Paleta (raqueta)', 'Mano abierta', 'Pierna'],
        r: 'Paleta (raqueta)',
      },
      {
        p: 'En el tenis de mesa juegan en dobles:',
        o: ['Dos contra dos', 'Uno contra uno', 'Tres contra tres'],
        r: 'Dos contra dos',
      },
      {
        p: 'La pelota del tenis de mesa debe pasar sobre la:',
        o: ['Red', 'Canasta', 'Línea del piso'],
        r: 'Red',
      },
      {
        p: 'En la piscina debemos entrar:',
        o: ['Con un adulto que nos cuide', 'Solos y corriendo', 'De cabeza sin mirar'],
        r: 'Con un adulto que nos cuide',
      },
      {
        p: 'Al borde de la piscina no se debe:',
        o: ['Correr', 'Caminar despacio', 'Sentarse'],
        r: 'Correr',
      },
      {
        p: 'En el agua, para flotar, el cuerpo va:',
        o: ['Relajado y estirado', 'Muy duro y encogido', 'Moviéndose sin parar'],
        r: 'Relajado y estirado',
      },
    ],
  },
  {
    id: 'ajedrez',
    nombre: 'Ajedrez: tablero, piezas y reglas básicas',
    deporte: DEPORTE.ajedrez,
    fuertes: [DEPORTE.ajedrez],
    preguntas: [
      { p: '¿Cuántos cuadros tiene el tablero de ajedrez?', o: ['64', '32', '100'], r: '64' },
      {
        p: 'La pieza más importante, que no se puede perder, es el:',
        o: ['Rey', 'Peón', 'Caballo'],
        r: 'Rey',
      },
      {
        p: 'La pieza que salta en forma de L es el:',
        o: ['Caballo', 'Alfil', 'Rey'],
        r: 'Caballo',
      },
      {
        p: 'La torre se mueve:',
        o: ['En línea recta', 'Sólo en diagonal', 'Saltando en L'],
        r: 'En línea recta',
      },
      {
        p: 'El alfil se mueve:',
        o: ['En diagonal', 'En línea recta', 'Saltando'],
        r: 'En diagonal',
      },
      {
        p: 'Al empezar la partida, mueven primero las piezas:',
        o: ['Blancas', 'Negras', 'Rojas'],
        r: 'Blancas',
      },
    ],
  },
]

// Los tres años comparten contenidos oficiales y, por eso, banco.
export const EDUCACION_FISICA_1 = BANCO
export const EDUCACION_FISICA_2 = BANCO
export const EDUCACION_FISICA_3 = BANCO
