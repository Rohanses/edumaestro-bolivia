/**
 * Actividades prácticas de Primaria (dueño, 30-12-2026): Artes se aprende
 * pintando, Ed. Física moviéndose, Música tocando y Ciencias Naturales
 * experimentando, dentro de la plataforma y sin la cartilla del colegio.
 * Moldes en practica.js. Cada actividad va primero en el tema del trimestre
 * que dice `en`: [trimestre, tema] (0 = el primero).
 *
 * Seguridad (como en los retos de siempre): todo con cosas de la casa, lejos
 * de autos y escaleras; lo caliente, lo filoso y el vinagre, con un adulto.
 */
import { hacer } from './porGrado/bancosCiencia.js'
export { conPractica } from './practica.js'

const lista = []
/** Una actividad: el juego y dónde va en la cartilla. */
function act(g, area, en, id, emoji, nombre, molde, consigna, data) {
  const j = hacer(g, area)(id, emoji, nombre, molde, consigna, data)
  lista.push({ juego: j, en })
}
const ej = (fase, emoji, nombre, como, cuanto) => ({ fase, emoji, nombre, como, ...cuanto })
const C = (meta, texto, explica, botes) => ({ meta, texto, explica, ...(botes ? { botes } : {}) })

// ════════════════════════════════ ARTES ════════════════════════════════════
// 1.°
act(
  1,
  'art',
  [1, 0],
  'mezcla-frutas',
  '🍊',
  'Mezcla los colores de la fruta',
  'color',
  'Echa gotas de pintura hasta llegar al color.',
  {
    retos: [
      C('r1 y1', 'Haz el color de la naranja 🍊.', 'Rojo y amarillo hacen naranja.', 'ryb'),
      C('y1 b1', 'Haz el verde de la hoja 🍃.', 'Amarillo y azul hacen verde.', 'ryb'),
      C('r1 b1', 'Haz el violeta de la uva 🍇.', 'Rojo y azul hacen violeta.', 'ryb'),
      C(
        'r1 w2',
        'Haz el rosado del helado 🍦.',
        'Rojo con mucho blanco se vuelve rosado: el blanco aclara.',
        'ryw',
      ),
      C('b1 w3', 'Haz el celeste del cielo ☁️.', 'Azul con blanco hace celeste.', 'ybw'),
    ],
  },
)
act(
  1,
  'art',
  [0, 0],
  'manito-lineas',
  '✍️',
  'Mi mano dibuja líneas',
  'tecnica',
  'Mira cómo se hace y practica con el dedo.',
  {
    tecnicas: [
      [
        'Líneas rectas, una al lado de otra',
        'tramado',
        'Pon el dedo arriba del cuadro.|Baja derechito, sin levantar el dedo.|Haz otra línea al lado, sin tocar la primera.|Llena todo el cuadro de rayitas.',
      ],
      [
        'El contorno de la carita',
        'contorno',
        'Sigue la línea de puntos despacito.|No levantes el dedo hasta cerrar la forma.|Después pinta los ojos y la boca.',
      ],
      [
        'Puntitos de lluvia',
        'puntillismo',
        'Toca la pantalla sin arrastrar: sale un punto.|Llena el círculo de puntitos.|Pon más puntos en un lado: se ve más oscuro.',
      ],
      [
        'Las flores del mandala',
        'mandala',
        'Mira el ejemplo: cada pétalo tiene su color.|Pinta los pétalos, uno de cada color.|Repite los colores en orden, como un collar.',
      ],
    ],
  },
)
// 2.°
act(
  2,
  'art',
  [1, 0],
  'pinta-paisaje',
  '🏞️',
  'Los colores del paisaje',
  'color',
  'Prepara cada color del paisaje.',
  {
    retos: [
      C(
        'y2 b1',
        'Haz el verde claro del pasto 🌱.',
        'Más amarillo que azul da un verde claro, como el pasto.',
        'ybw',
      ),
      C('r1 y1 b1', 'Haz el café de la tierra 🟫.', 'Los tres primarios juntos hacen café.', 'ryb'),
      C(
        'w2 k1',
        'Haz el gris de la nube de lluvia 🌧️.',
        'Blanco con un poquito de negro hace gris.',
        'wk',
      ),
      C(
        'r1 y2',
        'Haz el naranja del atardecer 🌅.',
        'Más amarillo que rojo da un naranja clarito.',
        'ryw',
      ),
      C(
        'b2 k1',
        'Haz el azul de la noche 🌙.',
        'El negro oscurece: azul con negro es azul de noche.',
        'rbk',
      ),
    ],
  },
)
act(
  2,
  'art',
  [1, 0],
  'caligrafia',
  '🖋️',
  'Mi mejor letra',
  'tecnica',
  'Mira cómo se hace y practica con el dedo.',
  {
    tecnicas: [
      [
        'Repasa la letra a',
        'a',
        'Empieza por la bolita, arriba a la derecha.|Da la vuelta hacia la izquierda y ciérrala.|Sin levantar, baja con un palito.',
      ],
      [
        'Repasa la letra m',
        'm',
        'Baja con un palito.|Sube y haz un puente.|Haz otro puente igual al lado.',
      ],
      [
        'Olas para la mano suelta',
        'textura',
        'Mira el ejemplo de las olas.|Haz olas seguidas en un cuadro.|En otro cuadro, haz puntos en filas.',
      ],
      [
        'Líneas parejas para escribir',
        'tramado',
        'Haz rayitas derechas, todas del mismo largo.|Deja el mismo espacio entre una y otra.|Así practica tu mano para escribir parejo.',
      ],
    ],
  },
)
// 3.°
act(
  3,
  'art',
  [1, 0],
  'primarios',
  '🎨',
  'Primarios y secundarios',
  'color',
  'Mezcla y descubre los colores.',
  {
    retos: [
      C(
        'r1',
        'Pon solamente el rojo primario.',
        'El rojo es primario: no sale de mezclar otros colores.',
        'ryb',
      ),
      C(
        'r1 y1',
        'Haz el secundario entre rojo y amarillo.',
        'Naranja = rojo + amarillo. Es un color secundario.',
        'ryb',
      ),
      C('y1 b1', 'Haz el secundario entre amarillo y azul.', 'Verde = amarillo + azul.', 'ryb'),
      C('r1 b1', 'Haz el secundario entre azul y rojo.', 'Violeta = azul + rojo.', 'ryb'),
      C(
        'r1 y1 b1',
        'Mezcla los tres primarios a la vez.',
        'Los tres primarios juntos se ensucian y dan un café oscuro.',
        'ryb',
      ),
    ],
  },
)
act(
  3,
  'art',
  [0, 0],
  'luz-sombra',
  '🔦',
  'Luz y sombra con el dedo',
  'tecnica',
  'Mira cómo se hace y practica.',
  {
    tecnicas: [
      [
        'La sombra de la pelota',
        'esfera',
        'Mira de dónde viene la luz (el sol).|Deja blanco el lado del sol.|Pinta oscuro el lado contrario.|Abajo, pinta la sombra en el piso.',
        'grises',
      ],
      [
        'La silueta: sólo la forma oscura',
        'contorno',
        'Una silueta es la forma pintada toda oscura.|Repasa el contorno.|Rellena todo por dentro con negro.',
        'grises',
      ],
      [
        'De claro a oscuro',
        'degradado',
        'Mira el ejemplo: cinco cuadros.|Deja el primero casi blanco.|Pinta cada cuadro un poco más oscuro que el anterior.',
        'grises',
      ],
      [
        'El cubo con luz',
        'cubo',
        'Mira el ejemplo: el sol está arriba.|Pinta clara la cara de arriba.|Pinta medio oscura una cara y muy oscura la otra.',
        'grises',
      ],
    ],
  },
)
// 4.°
act(
  4,
  'art',
  [1, 0],
  'bodegon',
  '🍎',
  'Los colores del bodegón',
  'color',
  'Prepara cada color del bodegón.',
  {
    retos: [
      C(
        'r2 k1',
        'Haz el rojo de la manzana en la sombra.',
        'Una gota de negro oscurece el rojo: es su sombra.',
        'rywk',
      ),
      C('y2 b1 w1', 'Haz el verde claro de la pera 🍐.', 'Verde con blanco se aclara.', 'ybwk'),
      C(
        'y1 w1',
        'Haz el amarillo pálido del plátano 🍌.',
        'El blanco vuelve pálido al amarillo.',
        'rywk',
      ),
      C(
        'r1 y1 b1 w1',
        'Haz el café claro de la mesa de madera.',
        'Los tres primarios hacen café, y el blanco lo aclara.',
        'rybwk',
      ),
      C(
        'r1 w3',
        'Haz el rosado de la luz sobre la manzana.',
        'Donde da la luz, el rojo se ve casi rosado.',
        'rywk',
      ),
    ],
  },
)
act(
  4,
  'art',
  [0, 0],
  'sombreado',
  '✏️',
  'Sombrea los rostros',
  'tecnica',
  'Mira cómo se hace y practica.',
  {
    tecnicas: [
      [
        'Rayas para sombrear',
        'tramado',
        'Haz rayas diagonales juntas.|Donde quieras más sombra, junta más las rayas.|Encima, cruza otras rayas: queda más oscuro.',
        'grises',
      ],
      [
        'Copia la cara con cuadrícula',
        'cuadricula',
        'Mira qué hay en cada cuadro del ejemplo.|Dibuja cuadro por cuadro, no todo a la vez.|Así las partes quedan del tamaño correcto.',
      ],
      [
        'La escala de grises',
        'degradado',
        'Aprieta suave para el gris claro.|Aprieta un poco más en cada cuadro.|El último, lo más oscuro que puedas.',
        'grises',
      ],
      [
        'La cara feliz',
        'contorno',
        'Repasa la cara.|Los ojos son dos puntos.|La boca es una curva hacia arriba: está feliz.',
      ],
    ],
  },
)
// 5.°
act(
  5,
  'art',
  [2, 0],
  'terciarios',
  '🌈',
  'El círculo cromático: terciarios',
  'color',
  'Mezcla un primario con un secundario.',
  {
    retos: [
      C(
        'r2 y1',
        'Haz el rojo anaranjado.',
        'Rojo + naranja = rojo anaranjado: un color terciario.',
        'ryb',
      ),
      C('r1 y2', 'Haz el amarillo anaranjado.', 'Amarillo + naranja = amarillo anaranjado.', 'ryb'),
      C('y2 b1', 'Haz el amarillo verdoso.', 'Amarillo + verde = amarillo verdoso.', 'ryb'),
      C(
        'y1 b2',
        'Haz el azul verdoso.',
        'Azul + verde = azul verdoso, como el agua del lago.',
        'ryb',
      ),
      C('r1 b2', 'Haz el azul violáceo.', 'Azul + violeta = azul violáceo.', 'ryb'),
      C(
        'r2 b1',
        'Haz el rojo violáceo.',
        'Rojo + violeta = rojo violáceo, como la remolacha.',
        'ryb',
      ),
    ],
  },
)
act(
  5,
  'art',
  [0, 0],
  'volumen',
  '⚪',
  'Luz, sombra y volumen',
  'tecnica',
  'Mira cómo se hace y practica.',
  {
    tecnicas: [
      [
        'La esfera con brillo y sombra',
        'esfera',
        'Deja un punto blanco donde da el sol: es el brillo.|Alrededor, pinta gris claro.|Al otro lado, gris oscuro.|Abajo, la sombra que cae al piso.',
        'grises',
      ],
      [
        'El cubo de tres valores',
        'cubo',
        'Cada cara recibe distinta luz.|Arriba, la más clara.|Un costado medio, el otro muy oscuro.',
        'grises',
      ],
      [
        'Puntillismo: luz con puntos',
        'puntillismo',
        'Toca sin arrastrar para hacer puntos.|Pocos puntos separados: zona clara.|Muchos puntos juntos: zona oscura.',
      ],
      [
        'Valores para el mural',
        'degradado',
        'Un mural necesita claros y oscuros.|Pinta la escala de cinco valores.|Usa sólo grises.',
        'grises',
      ],
    ],
  },
)
// 6.°
act(
  6,
  'art',
  [1, 0],
  'saturacion',
  '🎚️',
  'Saturación y valor',
  'color',
  'Apaga, aclara u oscurece el color.',
  {
    retos: [
      C(
        'r1 g1',
        'Baja la saturación del rojo con gris.',
        'Saturación es cuán puro es el color. El gris lo apaga: queda un rojo más suave.',
        'rgwk',
      ),
      C(
        'b1 g2',
        'Haz un azul apagado, de cielo nublado.',
        'Mucho gris = poca saturación. El color parece cansado.',
        'bgwk',
      ),
      C('y1 b1 w2', 'Aclara el verde: haz un tinte.', 'Un tinte es un color con blanco.', 'ybwk'),
      C(
        'y1 b1 k1',
        'Oscurece el verde: haz una sombra.',
        'Una sombra (o matiz oscuro) es un color con negro.',
        'ybwk',
      ),
      C(
        'r2 y1 b1',
        'Apaga el rojo con su complementario, el verde.',
        'El complementario está al frente en el círculo: rojo y verde se apagan entre sí.',
        'ryb',
      ),
    ],
  },
)
act(
  6,
  'art',
  [1, 0],
  'composicion',
  '📐',
  'Composición y sombreado',
  'tecnica',
  'Mira cómo se hace y practica.',
  {
    tecnicas: [
      [
        'Perspectiva: el camino que se aleja',
        'perspectiva',
        'La línea del horizonte va a la altura de tus ojos.|Todas las líneas se juntan en un punto: el punto de fuga.|Lo lejano se dibuja más chico.',
      ],
      [
        'Tramado cruzado',
        'tramado',
        'Rayas en una dirección para la sombra suave.|Rayas cruzadas encima para la sombra fuerte.|Deja sin rayar la zona de luz.',
        'grises',
      ],
      [
        'Cuatro texturas',
        'textura',
        'Mira las cuatro texturas del ejemplo.|Haz una distinta en cada cuadro.|La textura cuenta cómo se siente la cosa: áspera, suave, lisa…',
      ],
      [
        'Copiar una obra con cuadrícula',
        'cuadricula',
        'Los pintores copian con cuadrícula.|Dibuja lo que hay en cada cuadro, uno por uno.|Al final, borra las líneas en tu papel.',
      ],
    ],
  },
)

// ═══════════════════════════ EDUCACIÓN FÍSICA ══════════════════════════════
const PAPA_EF =
  'Busquen un lugar despejado, sin muebles ni escaleras cerca. Que tome agua y pare si le duele algo.'
const sesion = (ejercicios) => ({ ejercicios, papa: PAPA_EF })

act(
  1,
  'ef',
  [0, 0],
  'sesion-equilibrio',
  '🤸',
  'Clase de equilibrio',
  'sesion',
  'Una clase corta, guiada paso a paso.',
  sesion([
    ej(
      'calienta',
      '🐸',
      'Saltos de sapito',
      'Agáchate con las manos en el piso.|Salta hacia adelante como sapito.|Cae suave, doblando las rodillas.',
      { reps: 6 },
    ),
    ej(
      'principal',
      '🦩',
      'El flamenco',
      'Párate en un pie.|Abre los brazos como alas.|Mira un punto fijo para no caerte.',
      { seg: 10 },
    ),
    ej(
      'principal',
      '🧍',
      'Camina por la línea',
      'Pon una cuerda o cinta en el piso.|Camina encima, un pie delante del otro.|Ve y vuelve sin salirte.',
      { reps: 3 },
    ),
    ej(
      'calma',
      '🌬️',
      'Respira como globo',
      'Siéntate tranquilo.|Inflas la barriga al tomar aire.|La desinflas despacio al botar el aire.',
      { seg: 20 },
    ),
  ]),
)
act(
  1,
  'ef',
  [1, 0],
  'sesion-carrera',
  '🏃',
  'Clase de mini atletismo',
  'sesion',
  'Corre, salta y lanza, paso a paso.',
  sesion([
    ej(
      'calienta',
      '🐢',
      'Trote de tortuga',
      'Trota despacito en tu lugar.|Mueve los brazos.|Respira por la nariz.',
      { seg: 20 },
    ),
    ej(
      'principal',
      '🐇',
      'Saltos de conejo',
      'Pies juntos.|Salta hacia adelante.|Cae con los dos pies a la vez.',
      { reps: 8 },
    ),
    ej(
      'principal',
      '🎯',
      'Lanza la media al balde',
      'Haz una pelota con medias.|Párate a tres pasos del balde.|Lanza con una mano, por arriba.',
      { reps: 5 },
    ),
    ej(
      'calma',
      '🐱',
      'Estira como gatito',
      'En cuatro patas.|Sube la espalda redonda.|Bájala despacio.',
      { seg: 15 },
    ),
  ]),
)
act(
  1,
  'ef',
  [2, 0],
  'sesion-pelota',
  '⚽',
  'Clase con pelota',
  'sesion',
  'Juega con la pelota, paso a paso.',
  sesion([
    ej(
      'calienta',
      '🙆',
      'Brazos de molino',
      'Haz círculos grandes con los brazos.|Primero hacia adelante.|Después hacia atrás.',
      { seg: 15 },
    ),
    ej(
      'principal',
      '🦶',
      'Toques con el pie',
      'Pon la pelota quieta.|Toca la pelota con la punta del pie.|Cambia de pie cada vez.',
      { reps: 10 },
    ),
    ej(
      'principal',
      '🤲',
      'Atrapa la pelota',
      'Un adulto te lanza la pelota suave.|Mira la pelota todo el tiempo.|Atrápala con las dos manos.',
      { reps: 6 },
    ),
    ej(
      'calma',
      '🌳',
      'El árbol',
      'Párate derecho.|Sube los brazos como ramas.|Muévete suave como con viento.',
      { seg: 15 },
    ),
  ]),
)
act(
  2,
  'ef',
  [0, 0],
  'sesion-equilibrio',
  '🤸',
  'Clase de gimnasia',
  'sesion',
  'Una clase corta, guiada paso a paso.',
  sesion([
    ej(
      'calienta',
      '🦘',
      'Saltos de canguro',
      'Pies juntos y rodillas dobladas.|Salta lo más alto que puedas.|Cae suave.',
      { reps: 8 },
    ),
    ej(
      'principal',
      '✈️',
      'El avión',
      'Párate en un pie.|Inclínate y estira la otra pierna atrás.|Abre los brazos como alas.',
      { seg: 10 },
    ),
    ej(
      'principal',
      '🥚',
      'La rueda del huevito',
      'Siéntate y abraza tus rodillas.|Rueda hacia atrás sobre la espalda.|Vuelve a sentarte.',
      { reps: 5 },
    ),
    ej(
      'calma',
      '🐍',
      'La cobra',
      'Acuéstate boca abajo.|Apoya las manos y sube el pecho.|Mira arriba y respira.',
      { seg: 15 },
    ),
  ]),
)
act(
  2,
  'ef',
  [1, 0],
  'sesion-carrera',
  '🏃',
  'Clase de carreras',
  'sesion',
  'Corre y salta, paso a paso.',
  sesion([
    ej(
      'calienta',
      '🦵',
      'Rodillas arriba',
      'Trota en tu lugar.|Sube las rodillas hasta la cintura.|Mueve los brazos.',
      { seg: 20 },
    ),
    ej(
      'principal',
      '🏁',
      'Salida rápida',
      'Agáchate como para correr.|Cuando el adulto diga «¡ya!», corre cinco pasos.|Vuelve caminando.',
      { reps: 5 },
    ),
    ej(
      'principal',
      '🪜',
      'Salta los obstáculos',
      'Pon tres cojines en fila.|Salta por encima de cada uno.|Cae con los dos pies.',
      { reps: 4 },
    ),
    ej(
      'calma',
      '🙇',
      'Toca tus pies',
      'Siéntate con las piernas estiradas.|Estira los brazos hacia los pies.|No rebotes: quédate quieto.',
      { seg: 15 },
    ),
  ]),
)
act(
  2,
  'ef',
  [2, 0],
  'sesion-pelota',
  '🏀',
  'Clase de pase y bote',
  'sesion',
  'Juega con la pelota, paso a paso.',
  sesion([
    ej(
      'calienta',
      '🔄',
      'Gira la cintura',
      'Manos en la cintura.|Haz círculos con la cadera.|Cambia de lado.',
      { seg: 15 },
    ),
    ej(
      'principal',
      '🏀',
      'Bota la pelota',
      'Bota la pelota con una mano.|Empuja con los dedos, no con la palma.|Mira adelante, no la pelota.',
      { reps: 10 },
    ),
    ej(
      'principal',
      '🤾',
      'Pase de pecho',
      'Sostén la pelota en el pecho.|Empújala con las dos manos hacia el adulto.|Recíbela con las dos manos.',
      { reps: 8 },
    ),
    ej(
      'calma',
      '😮‍💨',
      'Respira y cuenta',
      'Siéntate.|Toma aire contando hasta cuatro.|Bótalo contando hasta cuatro.',
      { seg: 20 },
    ),
  ]),
)
act(
  3,
  'ef',
  [0, 0],
  'sesion-gimnasia',
  '🤸',
  'Clase de gimnasia y equilibrio',
  'sesion',
  'Una clase corta, guiada paso a paso.',
  sesion([
    ej(
      'calienta',
      '⭐',
      'Saltos de estrella',
      'Salta abriendo piernas y brazos.|Salta cerrando.|Hazlo seguido.',
      { reps: 10 },
    ),
    ej(
      'principal',
      '🧘',
      'Equilibrio con ojos cerrados',
      'Párate en un pie.|Cierra los ojos.|Un adulto cerca por si te tambaleas.',
      { seg: 8 },
    ),
    ej(
      'principal',
      '🦀',
      'Camina como cangrejo',
      'Siéntate, manos atrás, pies adelante.|Sube la cadera.|Camina así hacia atrás.',
      { seg: 15 },
    ),
    ej(
      'calma',
      '🦋',
      'La mariposa',
      'Siéntate y junta las plantas de los pies.|Mueve las rodillas como alas.|Despacio.',
      { seg: 20 },
    ),
  ]),
)
act(
  3,
  'ef',
  [1, 0],
  'sesion-atletismo',
  '🏃',
  'Clase de velocidad y salto',
  'sesion',
  'Corre y salta, paso a paso.',
  sesion([
    ej(
      'calienta',
      '🍑',
      'Talones a la cola',
      'Trota en tu lugar.|Lleva los talones a la cola.|Brazos sueltos.',
      { seg: 20 },
    ),
    ej(
      'principal',
      '📏',
      'Salto largo sin carrera',
      'Pies juntos detrás de una línea.|Balancea los brazos.|Salta lo más lejos que puedas.',
      { reps: 4 },
    ),
    ej(
      'principal',
      '↔️',
      'Ida y vuelta',
      'Marca dos líneas a cinco pasos.|Corre, toca la línea y vuelve.|Lo más rápido que puedas.',
      { reps: 4 },
    ),
    ej(
      'calma',
      '🦵',
      'Estira la pierna',
      'Apóyate en la pared.|Lleva una pierna atrás con el talón al piso.|Cambia de pierna.',
      { seg: 20 },
    ),
  ]),
)
act(
  3,
  'ef',
  [2, 0],
  'sesion-futbol',
  '⚽',
  'Clase de fútbol',
  'sesion',
  'Juega con la pelota, paso a paso.',
  sesion([
    ej(
      'calienta',
      '🕺',
      'Pasos laterales',
      'Muévete de costado sin cruzar los pies.|Cuatro pasos a un lado.|Cuatro al otro.',
      { seg: 20 },
    ),
    ej(
      'principal',
      '🦶',
      'Conducción en zigzag',
      'Pon tres botellas en fila.|Lleva la pelota con el pie entre ellas.|Toques suaves.',
      { reps: 3 },
    ),
    ej(
      'principal',
      '🥅',
      'Pase con el borde interno',
      'Patea con el costado de adentro del pie.|Apunta a dos zapatos que hacen de arco.|Cambia de pie.',
      { reps: 8 },
    ),
    ej(
      'calma',
      '🧎',
      'Estira el muslo',
      'Párate en un pie (apóyate en la pared).|Toma tu otro pie atrás.|Cambia de pierna.',
      { seg: 20 },
    ),
  ]),
)
act(
  4,
  'ef',
  [0, 0],
  'sesion-capacidades',
  '💪',
  'Clase de capacidades físicas',
  'sesion',
  'Fuerza, velocidad, resistencia y flexibilidad.',
  sesion([
    ej(
      'calienta',
      '🔁',
      'Movilidad articular',
      'Gira el cuello despacio.|Gira hombros, muñecas y tobillos.|Cinco vueltas cada uno.',
      { seg: 30 },
    ),
    ej(
      'principal',
      '🪑',
      'Sentadillas (fuerza)',
      'Pies al ancho de los hombros.|Baja como para sentarte en una silla.|Sube con la espalda recta.',
      { reps: 10 },
    ),
    ej(
      'principal',
      '⚡',
      'Skipping (velocidad)',
      'Rodillas arriba, lo más rápido que puedas.|Brazos como corredor.|¡No pares!',
      { seg: 15 },
    ),
    ej(
      'calma',
      '🙆',
      'Flexibilidad lateral',
      'Brazo arriba.|Inclínate hacia el otro lado.|Cambia de lado.',
      { seg: 20 },
    ),
  ]),
)
act(
  4,
  'ef',
  [1, 0],
  'sesion-voley',
  '🏐',
  'Clase de vóley y básquet',
  'sesion',
  'Los golpes y pases, practicados.',
  sesion([
    ej(
      'calienta',
      '🤾',
      'Pelota alrededor del cuerpo',
      'Pasa la pelota alrededor de la cintura.|De una mano a la otra.|Luego al revés.',
      { seg: 20 },
    ),
    ej(
      'principal',
      '🙌',
      'Voleo contra la pared',
      'Manos arriba de la frente, en forma de triángulo.|Empuja la pelota con los dedos.|Sin agarrarla.',
      { reps: 8 },
    ),
    ej(
      'principal',
      '🏀',
      'Bote con la mano débil',
      'Bota con la mano que menos usas.|Rodillas un poco dobladas.|Mira adelante.',
      { reps: 12 },
    ),
    ej(
      'calma',
      '🧘',
      'Estira los brazos',
      'Cruza un brazo por delante del pecho.|Sujétalo con el otro.|Cambia.',
      { seg: 20 },
    ),
  ]),
)
act(
  4,
  'ef',
  [2, 0],
  'sesion-futsal',
  '⚽',
  'Clase de fútbol de salón',
  'sesion',
  'Controla, pasa y patea.',
  sesion([
    ej(
      'calienta',
      '🏃',
      'Trote con cambios',
      'Trota.|Cuando el adulto aplauda, cambia de dirección.|Atento a la señal.',
      { seg: 30 },
    ),
    ej(
      'principal',
      '👟',
      'Pisa la pelota',
      'Pon la planta del pie encima de la pelota.|Cambia de pie, rápido.|Sin que se escape.',
      { reps: 16 },
    ),
    ej(
      'principal',
      '🎯',
      'Remate a la botella',
      'Pon una botella a cinco pasos.|Patea con el empeine.|Trata de derribarla.',
      { reps: 6 },
    ),
    ej(
      'calma',
      '🦶',
      'Estira la pantorrilla',
      'Pie adelante con la punta arriba.|Inclínate un poco.|Cambia de pie.',
      { seg: 20 },
    ),
  ]),
)
act(
  5,
  'ef',
  [0, 0],
  'sesion-formaciones',
  '🧍',
  'Clase de formaciones y orden',
  'sesion',
  'Voces de mando, practicadas.',
  sesion([
    ej(
      'calienta',
      '🫡',
      '¡Firmes! y ¡descanso!',
      'Al oír «¡firmes!», talones juntos y brazos pegados.|Al oír «¡descanso!», abre los pies y manos atrás.|Que el adulto dé las voces.',
      { reps: 6 },
    ),
    ej(
      'principal',
      '↪️',
      'Giros a la derecha e izquierda',
      'Al oír «¡derecha!», gira sobre el talón derecho.|Al oír «¡izquierda!», sobre el izquierdo.|Pies juntos al terminar.',
      { reps: 8 },
    ),
    ej(
      'principal',
      '🥁',
      'Marcha en el lugar',
      'Levanta la rodilla izquierda con el brazo derecho.|Sigue el ritmo: un, dos, un, dos.|Espalda derecha.',
      { seg: 30 },
    ),
    ej(
      'calma',
      '😌',
      'Respiración en firmes',
      'De pie, quieto.|Toma aire en cuatro tiempos.|Bótalo en seis.',
      { seg: 20 },
    ),
  ]),
)
act(
  5,
  'ef',
  [1, 0],
  'sesion-atletismo',
  '🏃',
  'Clase de atletismo y básquet',
  'sesion',
  'Velocidad y lanzamiento, paso a paso.',
  sesion([
    ej(
      'calienta',
      '🦵',
      'Zancadas',
      'Da un paso largo.|Baja la rodilla de atrás cerca del piso.|Cambia de pierna.',
      { reps: 10 },
    ),
    ej(
      'principal',
      '🏁',
      'Salida baja',
      'Una rodilla al piso, manos detrás de la línea.|Al «¡ya!», sal corriendo 10 pasos.|Vuelve caminando.',
      { reps: 4 },
    ),
    ej(
      'principal',
      '🗑️',
      'Tiro al canasto',
      'Pon un balde en una silla.|Lanza la pelota con las dos manos desde el pecho.|Dobla las rodillas al lanzar.',
      { reps: 10 },
    ),
    ej(
      'calma',
      '🧎',
      'Estira la espalda',
      'De rodillas, siéntate en los talones.|Estira los brazos adelante en el piso.|Respira.',
      { seg: 20 },
    ),
  ]),
)
act(
  5,
  'ef',
  [2, 0],
  'sesion-tenis',
  '🏓',
  'Clase de coordinación',
  'sesion',
  'Ojo, mano y pie juntos.',
  sesion([
    ej(
      'calienta',
      '🤹',
      'Pasa la pelota de mano en mano',
      'Lanza la pelota de una mano a otra.|Cada vez un poco más alto.|Sin que caiga.',
      { reps: 12 },
    ),
    ej(
      'principal',
      '🏓',
      'Rebotes en la raqueta',
      'Usa una tapa de olla o un cartón como raqueta.|Haz rebotar una pelotita encima.|Mano firme.',
      { reps: 10 },
    ),
    ej(
      'principal',
      '🪢',
      'Saltar la cuerda',
      'Gira la cuerda con las muñecas.|Salta con los dos pies juntos.|Saltos bajitos.',
      { reps: 15 },
    ),
    ej(
      'calma',
      '🖐️',
      'Estira las muñecas',
      'Brazo adelante, palma arriba.|Con la otra mano, baja los dedos.|Cambia.',
      { seg: 20 },
    ),
  ]),
)
act(
  6,
  'ef',
  [0, 0],
  'sesion-ritmica',
  '🎀',
  'Clase de gimnasia rítmica',
  'sesion',
  'Movimiento con ritmo, paso a paso.',
  sesion([
    ej(
      'calienta',
      '💧',
      'Toma agua y mueve todo',
      'Antes de empezar, toma unos tragos de agua.|Mueve cuello, hombros, cadera y rodillas.|Al ritmo de una canción.',
      { seg: 30 },
    ),
    ej(
      'principal',
      '🎶',
      'Paso cruzado con palmas',
      'Paso al costado, cruza el otro pie por detrás.|Palmada en cada paso.|Ida y vuelta.',
      { reps: 8 },
    ),
    ej(
      'principal',
      '🎗️',
      'Ochos con la cinta',
      'Ata una cinta a un palito.|Dibuja un ocho grande en el aire.|Que la cinta no toque el piso.',
      { seg: 20 },
    ),
    ej(
      'calma',
      '🧼',
      'Estira y a lavarse',
      'Estira brazos y piernas despacio.|Después lávate las manos y la cara.|La higiene también es parte del deporte.',
      { seg: 20 },
    ),
  ]),
)
act(
  6,
  'ef',
  [1, 0],
  'sesion-sistemas',
  '🏐',
  'Clase de juego en equipo',
  'sesion',
  'Los fundamentos que usa tu equipo.',
  sesion([
    ej(
      'calienta',
      '🏃',
      'Trote y desplazamientos',
      'Trota adelante.|Luego de costado.|Luego hacia atrás, con cuidado.',
      { seg: 30 },
    ),
    ej(
      'principal',
      '🤲',
      'Recepción de antebrazos',
      'Junta las manos y estira los brazos.|Que el adulto te lance la pelota.|Devuélvela con los antebrazos, no con las manos.',
      { reps: 8 },
    ),
    ej(
      'principal',
      '🏀',
      'Pase picado',
      'Lanza la pelota para que rebote una vez en el piso.|Que llegue a la cintura del compañero.|Recíbela con dos manos.',
      { reps: 10 },
    ),
    ej(
      'calma',
      '🙆',
      'Estiramiento de hombros',
      'Junta las manos atrás de la espalda.|Estira los brazos.|Abre el pecho y respira.',
      { seg: 20 },
    ),
  ]),
)
act(
  6,
  'ef',
  [2, 0],
  'sesion-tactica',
  '🧠',
  'Clase de reacción y táctica',
  'sesion',
  'Piensa rápido y muévete.',
  sesion([
    ej(
      'calienta',
      '🔔',
      'Reacción a la señal',
      'Trota en tu lugar.|Si el adulto dice «¡piso!», toca el piso.|Si dice «¡arriba!», salta.',
      { seg: 30 },
    ),
    ej(
      'principal',
      '🛡️',
      'Posición de defensa',
      'Piernas abiertas y rodillas dobladas.|Brazos abiertos.|Muévete de costado sin cruzar los pies.',
      { seg: 20 },
    ),
    ej(
      'principal',
      '🎯',
      'Desmarque y pase',
      'Corre a un espacio libre.|Pide la pelota con la mano.|Recíbela y pásala rápido.',
      { reps: 8 },
    ),
    ej(
      'calma',
      '🗣️',
      '¿Qué hicimos bien?',
      'Siéntate a descansar.|Cuéntale al adulto qué te salió mejor.|Y qué quieres mejorar.',
      { seg: 30 },
    ),
  ]),
)

// ════════════════════════════════ MÚSICA ═══════════════════════════════════
act(
  1,
  'mus',
  [2, 0],
  'xilofono',
  '🎹',
  'Mi primer xilófono',
  'melodia',
  'Escucha y toca las notas.',
  {
    melodias: [
      ['Sube la escalera', 'do re mi'],
      ['Baja la escalera', 'mi re do'],
      ['El pajarito', 'sol mi sol mi'],
      ['La campanita', 'do sol do sol'],
      ['El sapito', 'do do re re mi'],
    ],
  },
)
act(
  2,
  'mus',
  [2, 0],
  'xilofono',
  '🎹',
  'Las notas del pentagrama',
  'melodia',
  'Escucha y toca las notas.',
  {
    melodias: [
      ['La escala completa', 'do re mi fa sol la si do2'],
      ['La escala de bajada', 'do2 si la sol fa mi re do'],
      ['Estrellita (inicio)', 'do do sol sol la la sol'],
      ['Saltos de rana', 'do mi sol do2'],
      ['Eco del cerro', 'sol sol mi mi do'],
    ],
  },
)
act(
  3,
  'mus',
  [0, 0],
  'xilofono-agudo',
  '🎹',
  'Agudo y grave en el xilófono',
  'melodia',
  'Las barras cortas suenan agudo; las largas, grave.',
  {
    melodias: [
      ['Del grave al agudo', 'do mi sol do2'],
      ['Del agudo al grave', 'do2 sol mi do'],
      ['Estrellita completa', 'do do sol sol la la sol fa fa mi mi re re do'],
      ['La subida del cóndor', 'do re mi fa sol la si do2'],
      ['Grave, agudo, grave', 'do do2 do do2 do'],
    ],
  },
)
act(
  4,
  'mus',
  [0, 0],
  'xilofono-canon',
  '🎹',
  'Toca el canon',
  'melodia',
  'Toca la melodía; en el canon, otro la empieza después.',
  {
    melodias: [
      ['Martinillo (1.ª parte)', 'do re mi do do re mi do'],
      ['Martinillo (2.ª parte)', 'mi fa sol mi fa sol'],
      ['Himno de la alegría (inicio)', 'mi mi fa sol sol fa mi re'],
      ['Himno de la alegría (final)', 'do do re mi mi re re'],
      ['El eco', 'sol fa mi sol fa mi'],
    ],
  },
)
act(
  5,
  'mus',
  [0, 0],
  'melodia',
  '🎹',
  'Melodía, ritmo y armonía',
  'melodia',
  'La melodía son notas una tras otra.',
  {
    melodias: [
      ['Himno de la alegría', 'mi mi fa sol sol fa mi re do do re mi mi re re'],
      ['El acorde de do, nota por nota', 'do mi sol'],
      ['El acorde de fa, nota por nota', 'fa la do2'],
      ['El acorde de sol, nota por nota', 'sol si re'],
      ['Pregunta y respuesta', 'do re mi sol mi re do'],
    ],
  },
)
act(
  6,
  'mus',
  [0, 0],
  'melodia',
  '🎹',
  'Melodías de nuestra tierra',
  'melodia',
  'Toca motivos de cinco notas, como en la música andina.',
  {
    melodias: [
      ['La escala andina (pentatónica)', 'do re mi sol la'],
      ['La pentatónica de bajada', 'la sol mi re do'],
      ['Motivo de huayño', 'la la sol mi sol la'],
      ['Motivo de sicuri', 'mi sol la sol mi re mi'],
      ['Cierre de la tarka', 're mi sol mi re do'],
    ],
  },
)

// ══════════════════════════ CIENCIAS NATURALES ═════════════════════════════
const X = (titulo, materiales, prediccion, pasos, observa, explica, cuidado) => ({
  titulo,
  materiales,
  prediccion,
  pasos,
  observa,
  explica,
  ...(cuidado ? { cuidado } : {}),
})

act(
  1,
  'cn',
  [1, 0],
  'exp-semilla',
  '🌱',
  'La semilla que despierta',
  'experimento',
  'Un experimento de verdad, en casa.',
  {
    experimentos: [
      X(
        'El frejol en el algodón',
        'Un frasco o vaso|Algodón|Tres frejoles|Agua',
        [
          '¿Qué crees que le pasará al frejol con agua?',
          'Le saldrá una raíz',
          'Se quedará igual',
          'Se volverá piedra',
        ],
        'Pon el algodón en el vaso.|Mójalo, que quede húmedo, no inundado.|Pon los frejoles encima, pegados al vidrio.|Míralos cada día, por cinco días.',
        ['¿Qué pasó con el frejol?', 'Le saldrá una raíz', 'Se quedará igual', 'Se volverá piedra'],
        'La semilla tiene una plantita dormida. Con agua y aire despierta: primero sale la raíz, que busca agua, y después el tallo, que busca la luz.',
      ),
      X(
        '¿Sin agua también crece?',
        'Dos vasos|Algodón|Cuatro frejoles|Agua',
        [
          '¿En qué vaso crecerá el frejol?',
          'En el vaso mojado',
          'En el vaso seco',
          'En los dos igual',
        ],
        'Pon algodón en los dos vasos.|Moja sólo uno.|Pon dos frejoles en cada vaso.|Míralos cada día, por cinco días.',
        ['¿Dónde creció?', 'En el vaso mojado', 'En el vaso seco', 'En los dos igual'],
        'Las semillas necesitan agua para germinar. En el vaso seco la semilla sigue dormida.',
      ),
    ],
  },
)
act(
  2,
  'cn',
  [1, 0],
  'exp-sentidos',
  '👃',
  'Detective de los sentidos',
  'experimento',
  'Un experimento de verdad, en casa.',
  {
    experimentos: [
      X(
        '¿Qué es sin mirar?',
        'Un pañuelo para tapar los ojos|Una cebolla|Un limón|Una canela|Un adulto que ayude',
        [
          '¿Podrás reconocer las cosas sólo oliendo?',
          'Sí, por el olor',
          'No, hay que mirar',
          'Sólo tocando',
        ],
        'Tápate los ojos con el pañuelo.|El adulto te acerca cada cosa a la nariz.|Di qué es cada una.|Después, mira y comprueba.',
        ['¿Las reconociste?', 'Sí, por el olor', 'No, hay que mirar', 'Sólo tocando'],
        'La nariz es el órgano del olfato. Cada cosa tiene su olor y el cerebro lo recuerda.',
      ),
      X(
        'La lengua y el sabor',
        'Un poco de azúcar|Un poco de sal|Un poco de limón|Una cucharita|Un vaso de agua',
        [
          '¿La sal, el azúcar y el limón saben igual?',
          'Cada uno tiene su sabor',
          'Saben igual',
          'No saben a nada',
        ],
        'Prueba una pizca de azúcar.|Toma agua.|Prueba una pizca de sal.|Toma agua y prueba una gota de limón.',
        ['¿Qué sentiste?', 'Cada uno tiene su sabor', 'Saben igual', 'No saben a nada'],
        'La lengua es el órgano del gusto: siente lo dulce, lo salado, lo ácido y lo amargo.',
      ),
    ],
  },
)
act(
  3,
  'cn',
  [1, 1],
  'exp-calor',
  '🌡️',
  'El calor cambia la materia',
  'experimento',
  'Un experimento de verdad, en casa.',
  {
    experimentos: [
      X(
        '¿Dónde se derrite primero el hielo?',
        'Dos cubitos de hielo|Dos platos|Un lugar con sol y uno con sombra',
        ['¿Cuál cubito se derretirá primero?', 'El del sol', 'El de la sombra', 'Los dos igual'],
        'Pon un cubito en cada plato.|Deja uno al sol y otro a la sombra.|Mira cada cinco minutos.',
        ['¿Cuál se derritió primero?', 'El del sol', 'El de la sombra', 'Los dos igual'],
        'El calor del sol hace que el hielo (sólido) se vuelva agua (líquido) más rápido. Esto se llama fusión.',
      ),
      X(
        'El agua que desaparece',
        'Un plato|Agua|Un marcador',
        [
          '¿Qué pasará con el agua del plato al sol?',
          'Bajará poco a poco',
          'Se quedará igual',
          'Se volverá hielo',
        ],
        'Pon un poco de agua en el plato.|Marca hasta dónde llega.|Déjalo al sol.|Mira en la tarde.',
        ['¿Qué pasó con el agua?', 'Bajará poco a poco', 'Se quedará igual', 'Se volverá hielo'],
        'El calor convierte el agua en vapor, que sube al aire y no se ve. Se llama evaporación.',
      ),
    ],
  },
)
act(
  4,
  'cn',
  [2, 1],
  'exp-materia',
  '⚖️',
  'Materia y energía en casa',
  'experimento',
  'Un experimento de verdad, en casa.',
  {
    experimentos: [
      X(
        '¿Flota o se hunde?',
        'Un balde con agua|Una piedra|Un corcho o tapa|Una llave|Una hoja',
        ['¿Qué crees que flota?', 'El corcho y la hoja', 'La piedra y la llave', 'Todos'],
        'Mete cada objeto al agua, uno por uno.|Fíjate cuál se queda arriba.|Sepáralos en dos grupos.',
        ['¿Qué flotó?', 'El corcho y la hoja', 'La piedra y la llave', 'Todos'],
        'Flota lo que es menos denso que el agua (más liviano para su tamaño). La piedra y la llave son más densas: se hunden.',
      ),
      X(
        'El imán que atrae',
        'Un imán de refrigerador|Clips|Una moneda|Un papel|Un lápiz',
        ['¿Qué crees que atrae el imán?', 'Los clips de metal', 'El papel', 'Todo'],
        'Acerca el imán a cada objeto.|Mira cuál se pega.|Anota los que sí y los que no.',
        ['¿Qué atrajo?', 'Los clips de metal', 'El papel', 'Todo'],
        'El imán atrae cosas de hierro o acero, como los clips. No atrae papel, madera ni plástico.',
      ),
    ],
  },
)
act(
  5,
  'cn',
  [0, 2],
  'exp-mezclas',
  '🧪',
  'Mezclas y energía',
  'experimento',
  'Un experimento de verdad, en casa.',
  {
    experimentos: [
      X(
        'Agua y aceite',
        'Un vaso transparente|Agua|Aceite|Una cuchara',
        [
          '¿Se mezclarán el agua y el aceite?',
          'No, el aceite queda arriba',
          'Sí, se juntan',
          'El aceite se hunde',
        ],
        'Llena medio vaso con agua.|Echa un poco de aceite.|Revuelve con la cuchara.|Espera un minuto y mira.',
        ['¿Qué pasó?', 'No, el aceite queda arriba', 'Sí, se juntan', 'El aceite se hunde'],
        'Es una mezcla heterogénea: se ven sus partes. El aceite es menos denso y queda arriba.',
      ),
      X(
        'La sal que se esconde',
        'Un vaso de agua|Sal|Una cuchara|Un plato',
        [
          '¿Adónde se va la sal en el agua?',
          'Se disuelve y sigue ahí',
          'Desaparece para siempre',
          'Se queda en el fondo',
        ],
        'Echa una cucharada de sal al agua y revuelve.|Pon un poco de esa agua en un plato.|Déjalo al sol dos días.',
        [
          '¿Qué quedó en el plato?',
          'Se disuelve y sigue ahí',
          'Desaparece para siempre',
          'Se queda en el fondo',
        ],
        'La sal se disolvió (mezcla homogénea). Al evaporarse el agua, los cristales de sal vuelven a aparecer.',
      ),
    ],
  },
)
act(
  6,
  'cn',
  [1, 2],
  'exp-energia',
  '⚡',
  'Materia y energía',
  'experimento',
  'Un experimento de verdad, en casa.',
  {
    experimentos: [
      X(
        'El globo que atrae papelitos',
        'Un globo inflado|Papelitos cortados|Tu cabello seco',
        ['¿Qué pasará con los papelitos?', 'Se pegan al globo', 'No pasa nada', 'Se mojan'],
        'Frota el globo en tu cabello por 20 segundos.|Acércalo a los papelitos sin tocarlos.|Mira.',
        ['¿Qué pasó?', 'Se pegan al globo', 'No pasa nada', 'Se mojan'],
        'Al frotar, el globo se carga de electricidad estática y atrae los papelitos.',
      ),
      X(
        'El aire caliente sube',
        'Una botella vacía|Un globo|Una olla con agua caliente',
        [
          '¿Qué pasará con el globo en la boca de la botella?',
          'Se infla solo',
          'Se desinfla',
          'No pasa nada',
        ],
        'Pon el globo en la boca de la botella.|Pon la botella en la olla con agua caliente.|Espera dos minutos.',
        ['¿Qué pasó?', 'Se infla solo', 'Se desinfla', 'No pasa nada'],
        'El calor hace que el aire de la botella se expanda (ocupa más espacio) y empuja al globo.',
        'El agua caliente la prepara un adulto.',
      ),
    ],
  },
)

/** Todos los juegos prácticos de Primaria (los registra cartillaPrimaria.js). */
// ═══════ Lo que faltaba (dueño, 30-12-2026: «quiero que todo sea haciendo») ═══════
// Cada tema de Artes y Música que sólo tenía preguntas lleva ahora su práctica.
act(
  2,
  'art',
  [0, 0],
  'disenos-pueblos',
  '🧶',
  'Dibuja los diseños de los pueblos',
  'tecnica',
  'Los tejidos y la cerámica repiten formas. Míralas y dibújalas con el dedo.',
  {
    tecnicas: [
      [
        'La greca escalonada de los tejidos',
        'greca',
        'Empieza abajo, a la izquierda.|Sube un escalón y avanza, sube otro y avanza.|Después baja igual, escalón por escalón.|Repite: así se hacen las grecas de los aguayos.',
      ],
      [
        'La onda del río',
        'onda',
        'Pon el dedo a la izquierda.|Sube suave como una loma y baja suave.|No hagas picos: la onda es redondita.',
      ],
      [
        'La espiral del caracol',
        'espiral',
        'Empieza en el centro, chiquito.|Da vueltas cada vez más grandes, sin tocar la vuelta anterior.|Termina afuera, sin levantar el dedo.',
      ],
      [
        'La flor de ocho pétalos',
        'mandala',
        'Primero el círculo de afuera.|Después el de adentro.|Pinta cada parte de un color y repite los colores en orden.',
      ],
    ],
  },
)
act(
  6,
  'art',
  [0, 0],
  'colores-aguayo',
  '🧣',
  'Los colores del aguayo',
  'color',
  'Prepara los colores fuertes de los tejidos de nuestros pueblos.',
  {
    retos: [
      C(
        'r1 y1',
        'Haz el naranja del aguayo.',
        'Rojo y amarillo en partes iguales dan naranja.',
        'ryb',
      ),
      C('y1 b1', 'Haz el verde de las franjas.', 'Amarillo y azul dan verde.', 'ryb'),
      C(
        'r2 b1',
        'Haz el magenta (fucsia).',
        'Mucho rojo y un poco de azul dan un rojo violáceo.',
        'rbw',
      ),
      C(
        'r1 y1 b1',
        'Haz el café de la cerámica.',
        'Los tres primarios juntos dan café, el color de la arcilla.',
        'ryb',
      ),
      C(
        'y2 r1 w1',
        'Haz el ocre de la tierra.',
        'Mucho amarillo, un poco de rojo y blanco dan ocre.',
        'ryw',
      ),
    ],
  },
)
act(
  6,
  'art',
  [2, 0],
  'como-artistas',
  '🖼️',
  'Dibuja como los artistas de Bolivia',
  'tecnica',
  'Cada artista tiene su forma de dibujar. Prueba la de cada uno.',
  {
    tecnicas: [
      [
        'Como Mamani Mamani: contorno fuerte',
        'contorno',
        'Mamani Mamani pinta con colores fuertes y bordes marcados.|Repasa el contorno con línea gruesa.|Pinta adentro con colores vivos, sin mezclar.',
        'calidos',
      ],
      [
        'Como Marina Núñez del Prado: curvas suaves',
        'onda',
        'Ella esculpió formas redondas, como montañas y cuerpos.|Dibuja la curva sin picos.|Repite la curva más abajo, siguiendo la primera.',
      ],
      [
        'Como María Luisa Pacheco: montañas',
        'greca',
        'Ella pintó los Andes con formas geométricas.|Dibuja los picos con líneas rectas.|Rellena cada pico con otro tono.',
        'frios',
      ],
      [
        'Luz y sombra en el rostro',
        'degradado',
        'Los retratos tienen un lado con luz y otro con sombra.|Pinta de claro a oscuro, cuadro por cuadro.|El paso entre un tono y otro debe ser suave.',
        'grises',
      ],
    ],
  },
)
act(
  2,
  'mus',
  [0, 0],
  'largos-cortos',
  '👏',
  'Largos y cortos con palmadas',
  'ritmo',
  'Escucha el ritmo y repítelo: un sonido corto es una palmada; uno largo, palmada y silencio.',
  {
    patrones: [
      ['Cortos: ta ta ta ta', 'xxxx'],
      ['Largos: taa taa', 'x.x.'],
      ['Corto, corto, largo', 'xxx.'],
      ['Largo, corto, corto', 'x.xx'],
      ['Muy largo y cortos', 'x...xx'],
      ['Corto, largo, corto', 'xx.x'],
    ],
  },
)
act(
  3,
  'mus',
  [1, 0],
  'como-quena',
  '🪈',
  'Toca como la quena',
  'melodia',
  'La quena y el siku usan pocas notas: do, re, mi, sol y la. Escucha y toca.',
  {
    melodias: [
      ['Las cinco notas andinas', 'do re mi sol la'],
      ['Bajando del cerro', 'la sol mi re do'],
      ['Eco de la quena', 'mi sol la sol mi'],
      ['Saludo al sol', 'do mi sol la sol mi do'],
      ['El viento en la puna', 're mi sol mi re do'],
    ],
  },
)
act(
  3,
  'mus',
  [2, 0],
  'paso-danza',
  '💃',
  'Marca el paso de la danza',
  'ritmo',
  'Las danzas tienen un pulso que se marca con los pies. Repítelo con palmadas.',
  {
    patrones: [
      ['Pulso de dos: un, dos', 'x.x.x.x.'],
      ['Pulso de tres: un, dos, tres', 'x..x..x..'],
      ['Zapateo rápido', 'xxxxxxxx'],
      ['Paso y descanso', 'xx..xx..'],
      ['Saltito y paso', 'x.xxx.xx'],
      ['Vuelta y zapateo', 'x...xxxx'],
    ],
  },
)
act(
  4,
  'mus',
  [1, 0],
  'ira-arca',
  '🎋',
  'Ira y arca: toca el siku',
  'melodia',
  'El siku se toca entre dos: uno tiene unas notas (ira) y el otro las demás (arca). Toca las dos partes.',
  {
    melodias: [
      ['Las notas de la ira', 'do mi sol'],
      ['Las notas de la arca', 're la do2'],
      ['Una y una, como en la tropa', 'do re mi la sol do2'],
      ['La pregunta y la respuesta', 'do mi sol re la do2'],
      ['La subida del sikuri', 'do re mi sol la do2'],
    ],
  },
)
act(
  5,
  'mus',
  [1, 0],
  'escalas-signos',
  '🎼',
  'Lee y toca las escalas',
  'melodia',
  'La escala son las notas en orden, como en el pentagrama. Escucha y tócala.',
  {
    melodias: [
      ['Escala de do mayor, subiendo', 'do re mi fa sol la si do2'],
      ['Escala de do mayor, bajando', 'do2 si la sol fa mi re do'],
      ['De tres en tres (terceras)', 'do mi re fa mi sol fa la'],
      ['El acorde de do: do, mi, sol', 'do mi sol mi do'],
      ['Saltos de quinta', 'do sol re la mi si'],
    ],
  },
)
act(
  6,
  'mus',
  [2, 0],
  'seis-por-ocho',
  '🥁',
  'El compás de seis por ocho',
  'ritmo',
  'En 6/8 se cuenta «uno-dos-tres, cuatro-cinco-seis», con fuerza en el 1 y el 4. Repítelo.',
  {
    patrones: [
      ['Los dos acentos: 1 y 4', 'x..x..'],
      ['Las seis corcheas', 'xxxxxx'],
      ['Largo y corto', 'x.xx.x'],
      ['Dos compases seguidos', 'x..x..x..x..'],
      ['El zapateo en seis', 'xx.xx.'],
      ['Silencio en el seis', 'xxxxx.'],
    ],
  },
)

export const JUEGOS_PRACTICA_PRI = lista.map((x) => x.juego)

/**
 * Dónde va cada uno: { [grado]: { [area]: [[trimestre, tema, ref]] } }. Va
 * PRIMERO en su tema: primero se aprende haciendo, después se juega.
 */
export const PRACTICA_PRI = {}
for (const { juego, en } of lista) {
  const g = (PRACTICA_PRI[juego.grado] ??= {})
  ;(g[juego.area] ??= []).push([en[0], en[1], ['ciencia', juego.id]])
}
