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

// ═══════ Ciencias Naturales: un experimento en cada tema (dueño, 30-12-2026) ═══════
// Antes 35 temas sólo tenían preguntas. Cosas de la casa; lo peligroso, con un adulto.
const E = (titulo, materiales, pregunta, ops, pasos, mira, explica, cuidado) =>
  X(titulo, materiales, [pregunta, ...ops], pasos, [mira, ...ops], explica, cuidado)
const exp = (g, en, id, emoji, nombre, ...xs) =>
  act(g, 'cn', en, id, emoji, nombre, 'experimento', 'Un experimento de verdad, en casa.', {
    experimentos: xs,
  })
// 1.°
exp(
  1,
  [0, 0],
  'exp-cuanto-mido',
  '📏',
  '¿Cuánto mido?',
  E(
    'Mi marca en la pared',
    'Una puerta o pared|Un lápiz|Un adulto que ayude',
    '¿Quién es más alto en tu casa?',
    ['El adulto', 'Yo', 'Somos iguales'],
    'Párate derecho, pegado a la puerta, sin zapatos.|Que el adulto marque con el lápiz sobre tu cabeza.|Ahora marca la altura del adulto.|Compara las dos marcas.',
    '¿Quién es más alto?',
    'Los niños crecen poco a poco. Si marcas otra vez en unos meses, verás que tu marca subió: tu cuerpo crece.',
  ),
)
exp(
  1,
  [0, 1],
  'exp-dia-noche',
  '🌗',
  'El día y la noche con una linterna',
  E(
    'La pelota y la linterna',
    'Una pelota|Una linterna|Un cuarto oscuro',
    '¿La luz alumbra toda la pelota?',
    ['Sólo un lado', 'Toda la pelota', 'Nada'],
    'Apaga la luz del cuarto.|Alumbra la pelota con la linterna: la linterna es el Sol.|Mira qué lado tiene luz y cuál está oscuro.|Gira la pelota despacio.',
    '¿Qué parte tenía luz?',
    'La Tierra es como la pelota: el lado que mira al Sol tiene día y el otro lado tiene noche. Como la Tierra gira, el día y la noche se turnan.',
  ),
)
exp(
  1,
  [1, 1],
  'exp-flota',
  '🛁',
  '¿Flota o se hunde?',
  E(
    'La tina de las cosas',
    'Un balde con agua|Una piedra|Un corcho o tapa plástica|Una llave|Una hoja',
    '¿Qué pasará con la piedra?',
    ['Se hundirá', 'Flotará', 'Se derretirá'],
    'Llena el balde con agua.|Pon la piedra en el agua.|Ahora pon la tapa, la llave y la hoja, una por una.|Separa lo que flota de lo que se hunde.',
    '¿Qué pasó con la piedra?',
    'Los materiales pesados para su tamaño, como la piedra y el metal, se hunden. Los livianos, como el plástico, el corcho y la hoja, flotan.',
  ),
)
exp(
  1,
  [2, 0],
  'exp-agua-turbia',
  '🫙',
  'El agua turbia se aclara',
  E(
    'Agua con tierra',
    'Un frasco con agua|Una cuchara de tierra',
    '¿Qué pasará si la dejas quieta?',
    ['La tierra se irá abajo', 'Seguirá turbia siempre', 'La tierra subirá'],
    'Echa la tierra al frasco con agua.|Revuelve: el agua queda turbia.|Déjala quieta media hora.|Mira el frasco sin moverlo.',
    '¿Qué pasó con la tierra?',
    'La tierra pesa más que el agua y se va al fondo. Así se limpia un poco el agua de los ríos y lagunas, pero esa agua todavía no se puede tomar: hay que hervirla.',
  ),
)
exp(
  1,
  [2, 1],
  'exp-helada',
  '🧊',
  'Hagamos una helada',
  E(
    'El agua en el congelador',
    'Un vasito con agua|El congelador',
    '¿Qué le pasará al agua con mucho frío?',
    ['Se volverá hielo', 'Se volverá vapor', 'Seguirá igual'],
    'Llena el vasito con agua.|Ponlo en el congelador.|Espera tres horas.|Sácalo y tócalo.',
    '¿Qué le pasó al agua?',
    'Con mucho frío el agua se vuelve hielo. En las noches de helada pasa lo mismo con el agua de las plantas y los charcos.',
  ),
)
// 2.°
exp(
  2,
  [0, 0],
  'exp-suelo-aire',
  '🫧',
  'El suelo tiene aire',
  E(
    'Tierra en el agua',
    'Un vaso con agua|Un puñado de tierra seca',
    '¿Qué saldrá de la tierra?',
    ['Burbujas de aire', 'Fuego', 'Nada'],
    'Llena el vaso con agua.|Echa la tierra seca de golpe.|Mira de cerca el vaso.',
    '¿Qué salió de la tierra?',
    'Entre los granitos de tierra hay aire. Al entrar el agua, el aire sale en burbujas. Las raíces y los gusanitos necesitan ese aire.',
  ),
)
exp(
  2,
  [0, 1],
  'exp-sombra',
  '🌞',
  'Mi sombra cambia',
  E(
    'La sombra en el patio',
    'El patio con sol|Una tiza o piedrita',
    '¿Tu sombra será igual en la mañana y al mediodía?',
    ['Cambia de tamaño', 'Siempre igual', 'Desaparece'],
    'En la mañana, párate en el patio y que alguien marque dónde termina tu sombra.|Al mediodía, párate en el mismo lugar y marca otra vez.|Compara las dos marcas.',
    '¿Cómo fue tu sombra?',
    'En la mañana el Sol está bajo y la sombra es larga. Al mediodía el Sol está alto y la sombra es corta. Así se sabía la hora antes de los relojes.',
  ),
)
exp(
  2,
  [1, 1],
  'exp-corazon',
  '❤️',
  'Mi corazón y el ejercicio',
  E(
    'Siente tu corazón',
    'Un reloj o celular|Un adulto que ayude',
    '¿Cómo latirá tu corazón después de saltar?',
    ['Más rápido', 'Más lento', 'Igual'],
    'Pon la mano en tu pecho y siente el corazón.|Salta 20 veces en tu lugar.|Pon otra vez la mano en el pecho.',
    '¿Cómo latía después de saltar?',
    'Al moverte, tus músculos necesitan más sangre y el corazón late más rápido. Moverse cada día hace fuerte al corazón.',
  ),
)
exp(
  2,
  [2, 0],
  'exp-luz-planta',
  '🌱',
  '¿La planta necesita luz?',
  E(
    'Dos plantitas',
    'Dos plantitas iguales en macetas|Una caja',
    '¿Qué planta estará mejor en una semana?',
    ['La que tiene luz', 'La de la caja', 'Las dos igual'],
    'Pon una planta junto a la ventana.|Tapa la otra con la caja.|Riega las dos igual.|Míralas en una semana.',
    '¿Cuál estaba mejor?',
    'Las plantas hacen su alimento con la luz del Sol. Sin luz se ponen pálidas y débiles. Por eso los bosques necesitan sol, agua y suelo.',
  ),
)
exp(
  2,
  [2, 1],
  'exp-hielo-sol',
  '☀️',
  'Sólido y líquido',
  E(
    'El hielo al sol',
    'Dos cubos de hielo|Dos platos',
    '¿Cuál se derretirá primero?',
    ['El del sol', 'El de la sombra', 'Los dos igual'],
    'Pon un hielo en un plato al sol.|Pon el otro en la sombra.|Míralos cada cinco minutos.',
    '¿Cuál se derritió primero?',
    'El hielo es agua sólida. Con calor se vuelve líquida. El sol da más calor que la sombra, por eso ese hielo se derrite antes.',
  ),
)
// 3.°
exp(
  3,
  [0, 0],
  'exp-arriba-frio',
  '🏔️',
  'Sol y sombra, como en los pisos ecológicos',
  E(
    '¿Dónde está más tibio?',
    'Dos vasos con agua del grifo|Un lugar con sol|Un lugar con sombra',
    '¿Qué agua estará más tibia en una hora?',
    ['La del sol', 'La de la sombra', 'Las dos igual'],
    'Llena los dos vasos con la misma agua.|Pon uno al sol y otro a la sombra.|Espera una hora.|Mete el dedo en cada uno.',
    '¿Cuál estaba más tibia?',
    'Donde llega más calor, la temperatura sube. En las montañas, arriba hace más frío y abajo más calor: por eso cada piso ecológico tiene plantas y animales distintos.',
  ),
)
exp(
  3,
  [0, 1],
  'exp-filtro',
  '🧪',
  'Un filtro de agua',
  E(
    'Arena, piedras y algodón',
    'Una botella plástica cortada|Algodón|Arena|Piedritas|Agua con tierra|Un adulto que ayude',
    '¿Cómo saldrá el agua por el filtro?',
    ['Más clara', 'Más sucia', 'No saldrá'],
    'Pide al adulto que corte la botella; pon la boca hacia abajo.|Pon algodón, después arena y arriba piedritas.|Echa despacio el agua con tierra.|Mira el agua que sale abajo.',
    '¿Cómo salió el agua?',
    'Las capas atrapan la tierra y el agua sale más clara. Pero todavía tiene microbios: el agua segura para tomar se hierve o se clora.',
    'No tomes el agua del filtro.',
  ),
)
exp(
  3,
  [1, 0],
  'exp-papa-brota',
  '🥔',
  'La papa que brota',
  E(
    'Una papa con ojitos',
    'Una papa con ojitos|Un frasco con agua|Tres palillos',
    '¿Qué le saldrá a la papa?',
    ['Raíces y brotes', 'Pelo', 'Nada'],
    'Clava los palillos en la papa.|Ponla sobre el frasco, con la mitad dentro del agua.|Déjala junto a la ventana.|Mírala cada día por diez días.',
    '¿Qué le salió?',
    'De los ojitos de la papa nace una planta nueva, con raíces y tallos. Así empieza el ciclo de vida de una planta de papa.',
  ),
)
exp(
  3,
  [2, 0],
  'exp-pulmones',
  '🎈',
  'El aire de mis pulmones',
  E(
    'Infla un globo',
    'Un globo|Una cinta para medir o una pita',
    '¿Podrás inflar el globo en un solo soplo?',
    ['Un poco, no todo', 'Todo de una vez', 'Nada'],
    'Respira hondo por la nariz.|Sopla todo tu aire en el globo, de una sola vez.|Aprieta la boca del globo y mira su tamaño.',
    '¿Cuánto se infló?',
    'Ese aire estaba en tus pulmones. Los pulmones toman el aire, el cuerpo usa el oxígeno y botamos el aire usado. Hacer ejercicio ayuda a que trabajen mejor.',
  ),
)
exp(
  3,
  [2, 1],
  'exp-lavado-manos',
  '🧼',
  'El jabón espanta los microbios',
  E(
    'Pimienta y jabón',
    'Un plato con agua|Pimienta molida|Jabón líquido',
    '¿Qué hará la pimienta al tocar el jabón?',
    ['Se alejará', 'Se juntará', 'Nada'],
    'Echa la pimienta sobre el agua: son los microbios.|Moja un dedo en jabón.|Toca el centro del agua con ese dedo.',
    '¿Qué hizo la pimienta?',
    'El jabón empuja la pimienta, como empuja la suciedad y los microbios de las manos. Por eso lavarse con jabón nos protege.',
  ),
)
// 4.°
exp(
  4,
  [0, 0],
  'exp-reaccion',
  '📏',
  'Atrapa la regla',
  E(
    'El tiempo de reacción',
    'Una regla larga|Un adulto que ayude',
    '¿Mejorarás si lo intentas varias veces?',
    ['Sí, la atrapo antes', 'No, siempre igual', 'Me sale peor'],
    'El adulto sostiene la regla colgando, con el cero entre tus dedos abiertos.|Sin avisar, la suelta.|Atrápala lo más rápido que puedas y lee el número.|Hazlo cinco veces.',
    '¿Qué pasó al repetirlo?',
    'Tus ojos ven la regla, el nervio lleva el aviso al cerebro y el cerebro manda a los músculos de los dedos. Con práctica, ese camino se hace más rápido.',
  ),
)
exp(
  4,
  [0, 1],
  'exp-grasa-papel',
  '🍟',
  'La grasa escondida',
  E(
    'La mancha en el papel',
    'Una hoja de papel|Una papa frita o galleta|Un pedazo de manzana',
    '¿Cuál dejará una mancha transparente?',
    ['La papa frita', 'La manzana', 'Ninguna'],
    'Frota la papa frita en una parte del papel.|Frota la manzana en otra parte.|Espera diez minutos a que se seque el agua.|Mira el papel contra la luz.',
    '¿Cuál dejó la mancha?',
    'La grasa deja una mancha que no se seca. Los alimentos procesados y fritos tienen mucha grasa; las frutas, casi nada.',
  ),
)
exp(
  4,
  [0, 2],
  'exp-huevo-tierra',
  '🥚',
  'La Tierra como un huevo',
  E(
    'Las capas del huevo duro',
    'Un huevo duro|Un cuchillo y un adulto que ayude',
    '¿Cuántas capas tendrá por dentro?',
    ['Tres', 'Una', 'Ninguna'],
    'Pide al adulto que corte el huevo duro por la mitad, con cáscara.|Mira la cáscara, la clara y la yema.|Compáralas con la corteza, el manto y el núcleo de la Tierra.',
    '¿Cuántas capas viste?',
    'La cáscara delgada es como la corteza, donde vivimos. La clara es como el manto y la yema, como el núcleo. La Tierra también tiene capas.',
  ),
)
exp(
  4,
  [1, 0],
  'exp-invernadero',
  '🫙',
  'El efecto invernadero en un frasco',
  E(
    'Frasco tapado y destapado',
    'Dos frascos de vidrio|Una tapa o bolsa plástica|Agua|Un lugar con sol',
    '¿Qué agua se calentará más?',
    ['La del frasco tapado', 'La del destapado', 'Las dos igual'],
    'Pon la misma agua en los dos frascos.|Tapa uno con la bolsa plástica.|Ponlos al sol una hora.|Toca el agua de cada uno.',
    '¿Cuál se calentó más?',
    'La bolsa atrapa el calor, como algunos gases atrapan el calor del Sol alrededor de la Tierra. Si hay demasiados de esos gases, el planeta se calienta.',
  ),
)
exp(
  4,
  [1, 1],
  'exp-que-se-pudre',
  '♻️',
  '¿Qué se descompone?',
  E(
    'Enterrados en una maceta',
    'Una maceta con tierra|Una cáscara de plátano|Un pedazo de bolsa plástica',
    '¿Qué habrá cambiado en dos semanas?',
    ['La cáscara', 'El plástico', 'Los dos igual'],
    'Entierra la cáscara y el plástico en la maceta, separados.|Riega un poco cada dos días.|En dos semanas, desentiérralos con cuidado.',
    '¿Qué cambió?',
    'La cáscara es orgánica: los microbios la deshacen y se vuelve abono. El plástico es inorgánico y dura cientos de años. Por eso separamos la basura.',
    'Lávate las manos al terminar.',
  ),
)
exp(
  4,
  [2, 0],
  'exp-picos',
  '🐦',
  'Los picos de las aves',
  E(
    'Pinza, cuchara y palitos',
    'Una pinza de ropa|Una cuchara|Dos palitos|Granos de arroz|Agua en un plato',
    '¿Qué «pico» sirve mejor para tomar agua?',
    ['La cuchara', 'La pinza', 'Los palitos'],
    'La pinza, la cuchara y los palitos son tres picos.|Intenta tomar arroz con cada uno.|Intenta tomar agua con cada uno.',
    '¿Cuál sirvió mejor para el agua?',
    'Cada ave tiene el pico que le sirve para lo que come: el pato, uno ancho para el agua; el picaflor, uno largo para las flores. Eso es adaptarse.',
  ),
)
// 5.°
exp(
  5,
  [0, 0],
  'exp-erosion',
  '🌧️',
  'La lluvia se lleva el suelo',
  E(
    'Tierra con y sin pasto',
    'Dos bandejas|Tierra|Un poco de pasto con raíz|Una regadera o botella con agujeros',
    '¿De qué bandeja se escapará más tierra?',
    ['De la sin pasto', 'De la con pasto', 'Igual'],
    'Pon tierra en las dos bandejas, inclinadas.|En una, planta el pasto con su raíz.|Riega las dos como lluvia fuerte.|Mira el agua que baja.',
    '¿De dónde se escapó más tierra?',
    'Las raíces sujetan el suelo. Sin plantas, la lluvia arrastra la tierra: eso es la erosión. Por eso es importante cuidar las plantas en las cuencas.',
  ),
)
exp(
  5,
  [0, 1],
  'exp-ciclo-bolsa',
  '💧',
  'El ciclo del agua en una bolsa',
  E(
    'Una bolsa en la ventana',
    'Una bolsa con cierre|Un poco de agua|Cinta adhesiva|Una ventana con sol',
    '¿Qué pasará en la parte de arriba de la bolsa?',
    ['Se formarán gotitas', 'Se secará toda', 'Nada'],
    'Echa un poco de agua en la bolsa y ciérrala.|Pégala en la ventana con sol.|Mírala en dos horas.',
    '¿Qué pasó arriba?',
    'El sol evapora el agua, el vapor sube, se enfría y forma gotitas (condensación) que bajan como lluvia (precipitación). Es el ciclo del agua.',
  ),
)
exp(
  5,
  [1, 0],
  'exp-pulso',
  '💓',
  'Mi pulso antes y después',
  E(
    'Cuenta tus latidos',
    'Un reloj o celular con segundero|Papel y lápiz para anotar',
    '¿Cómo será tu pulso después de correr?',
    ['Más rápido', 'Más lento', 'Igual'],
    'Pon dos dedos en tu muñeca o cuello y cuenta los latidos en 15 segundos.|Corre en tu lugar un minuto.|Cuenta otra vez 15 segundos.|Multiplica cada número por cuatro.',
    '¿Cómo fue el pulso después?',
    'El sistema respiratorio toma más oxígeno y el circulatorio lo lleva más rápido a los músculos. Los sistemas del cuerpo trabajan juntos.',
  ),
)
exp(
  5,
  [1, 1],
  'exp-almidon',
  '🍞',
  '¿Qué alimentos tienen almidón?',
  E(
    'Gotas de yodo',
    'Yodo del botiquín (povidona)|Una rodaja de papa|Un pedazo de pan|Un pedazo de manzana|Un adulto que ayude',
    '¿Cuál se pondrá azul oscuro?',
    ['La papa y el pan', 'La manzana', 'Ninguno'],
    'Pon los tres alimentos en un plato.|El adulto echa una gota de yodo en cada uno.|Espera un minuto y mira el color.',
    '¿Cuáles se pusieron azul oscuro?',
    'El yodo se pone azul oscuro con el almidón. La papa y el pan tienen mucho almidón: dan energía. Una dieta equilibrada combina energía, proteínas, frutas y verduras.',
    'El yodo no se come: bota esos pedazos.',
  ),
)
exp(
  5,
  [2, 0],
  'exp-hoja-burbujas',
  '🍃',
  'La hoja que respira',
  E(
    'Una hoja bajo el agua',
    'Un vaso transparente con agua|Una hoja recién cortada|Un lugar con sol',
    '¿Qué saldrá de la hoja con el sol?',
    ['Burbujitas', 'Humo', 'Nada'],
    'Llena el vaso con agua.|Hunde la hoja; pon una piedrita encima.|Déjala al sol una hora.|Mira la hoja de cerca.',
    '¿Qué salió de la hoja?',
    'Con la luz, la hoja hace fotosíntesis: fabrica su alimento y bota oxígeno. Esas burbujitas son oxígeno, el mismo que respiramos.',
  ),
)
exp(
  5,
  [2, 1],
  'exp-huevo-sal',
  '🥚',
  'Agua dulce y agua salada',
  E(
    'El huevo que flota',
    'Un vaso con agua|Un huevo crudo|Sal|Una cuchara',
    '¿Qué pasará con el huevo al echar mucha sal?',
    ['Flotará', 'Se hundirá más', 'Se romperá'],
    'Pon el huevo en el agua dulce: se hunde.|Sácalo y echa seis cucharas de sal; revuelve.|Pon otra vez el huevo.',
    '¿Qué pasó con el huevo?',
    'El agua salada es más densa que la dulce y empuja más hacia arriba. Por eso en el mar se flota más fácil que en un lago de agua dulce.',
  ),
)
// 6.°
exp(
  6,
  [0, 0],
  'exp-levadura',
  '🎈',
  'Los microorganismos inflan un globo',
  E(
    'Levadura con azúcar',
    'Una botella pequeña|Un sobre de levadura|Dos cucharas de azúcar|Agua tibia|Un globo',
    '¿Qué le pasará al globo?',
    ['Se inflará solo', 'Se reventará', 'Nada'],
    'Echa en la botella el agua tibia, la levadura y el azúcar.|Agita y pon el globo en la boca de la botella.|Espera media hora.',
    '¿Qué le pasó al globo?',
    'La levadura está hecha de microorganismos vivos (hongos). Comen el azúcar y botan un gas que infla el globo. Así se hace crecer el pan.',
  ),
)
exp(
  6,
  [0, 1],
  'exp-azucar-bebida',
  '🥤',
  'El azúcar de una bebida',
  E(
    'Las cucharitas escondidas',
    'Una botella de gaseosa o jugo con etiqueta|Una cucharita|Azúcar|Un plato',
    '¿Cuántas cucharitas de azúcar tendrá la botella?',
    ['Más de cinco', 'Una', 'Ninguna'],
    'Busca en la etiqueta los gramos de azúcar de la botella.|Divide entre 4: una cucharita tiene unos 4 gramos.|Pon esas cucharitas de azúcar en el plato.',
    '¿Cuántas cucharitas fueron?',
    'Muchas bebidas tienen tanto azúcar como seis o más cucharitas. Demasiada azúcar daña los dientes y la salud: el agua es la mejor bebida.',
  ),
)
exp(
  6,
  [1, 0],
  'exp-cuenca',
  '🏞️',
  'Una cuenca en la mesa',
  E(
    'Papel arrugado y agua',
    'Una hoja de papel|Marcadores lavables|Un rociador o goteros con agua',
    '¿A dónde irá el agua?',
    ['A la parte más baja', 'A la parte más alta', 'Se quedará quieta'],
    'Arruga el papel y estíralo un poco: son montañas.|Pinta con marcador las cumbres.|Rocía agua encima, como lluvia.|Mira por dónde corren los colores.',
    '¿A dónde fue el agua?',
    'El agua baja por las laderas y se junta en el punto más bajo, como un río. Todo el terreno que manda agua al mismo río es una cuenca.',
  ),
)
exp(
  6,
  [1, 1],
  'exp-basura-dia',
  '🗑️',
  'La basura de un día',
  E(
    'Separa y compara',
    'Dos bolsas|Guantes|La basura de la cocina de un día|Un adulto que ayude',
    '¿Qué habrá más: orgánico o inorgánico?',
    ['Orgánico', 'Inorgánico', 'Igual'],
    'Ponte guantes.|En una bolsa pon lo orgánico (cáscaras, restos de comida).|En otra, lo inorgánico (plástico, papel, latas).|Compara qué bolsa está más llena.',
    '¿Qué hubo más?',
    'En las casas, casi la mitad de la basura es orgánica y puede volverse abono. Separar la basura reduce lo que va al botadero y evita riesgos.',
    'Lávate bien las manos al terminar.',
  ),
)
exp(
  6,
  [2, 0],
  'exp-semilla-abierta',
  '🫘',
  'Lo que hay dentro de una semilla',
  E(
    'Un frejol remojado',
    'Dos frejoles|Un vaso con agua|Una lupa si tienes',
    '¿Qué habrá dentro del frejol?',
    ['Una plantita', 'Agua', 'Nada'],
    'Deja los frejoles en agua toda la noche.|Quítales la cáscara con cuidado.|Ábrelos por la mitad.|Busca la plantita y las dos mitades de alimento.',
    '¿Qué encontraste?',
    'La semilla tiene un embrión (la plantita) y su alimento (los cotiledones). La planta adulta la produce después de la flor: así se reproducen las plantas.',
  ),
)
exp(
  6,
  [2, 1],
  'exp-aire-ocupa',
  '🥛',
  'El aire ocupa lugar',
  E(
    'El papel que no se moja',
    'Un vaso|Un papel arrugado|Un balde con agua',
    '¿Se mojará el papel?',
    ['No, queda seco', 'Sí, se moja', 'Se deshace'],
    'Pega el papel arrugado al fondo del vaso.|Pon el vaso boca abajo, bien derecho.|Húndelo en el balde y sácalo derecho.|Toca el papel.',
    '¿Se mojó el papel?',
    'El vaso estaba lleno de aire, y el aire no deja entrar el agua. El aire es materia: ocupa lugar y pesa. La atmósfera es una capa de aire alrededor de la Tierra.',
  ),
)

// ═══════ Retos para hacer en casa (dueño, 30-12-2026: «todo haciendo») ═══════
// Sociales, Inglés, Técnica y Valores: cada tema que sólo tenía preguntas lleva
// un reto con la familia. El adulto acompaña; nada se sube ni se guarda.
const R = (g, area, en, id, emoji, nombre, consigna, pasos, papa) =>
  act(g, area, en, id, emoji, nombre, 'reto', consigna, { pasos, papa })
// ── Ciencias Sociales ──
R(
  1,
  'cs',
  [0, 0],
  'reto-arbol-familia',
  '👨‍👩‍👧',
  'El árbol de mi familia',
  'Dibuja a tu familia y lo que hace cada uno.',
  'Dibuja un árbol grande en una hoja.|En cada rama, dibuja a una persona de tu familia.|Pregunta a cada uno qué hace en casa y anótalo con ayuda.|Muéstrale el árbol a tu familia.',
  'Ayude a escribir los nombres. Todas las familias son distintas: dibujen a quienes viven con el niño.',
)
R(
  1,
  'cs',
  [0, 1],
  'reto-mapa-casa',
  '🏠',
  'El mapa de mi casa',
  'Dibuja tu casa y los servicios que tiene.',
  'Camina por tu casa con un adulto.|Busca dónde llega el agua, la luz y dónde va la basura.|Dibuja tu casa con esos lugares.|Pregunta a un abuelo cómo era antes, sin esos servicios.',
  'Converse sobre cómo era la vida antes del agua potable o la luz en su comunidad.',
)
R(
  1,
  'cs',
  [1, 0],
  'reto-costumbre',
  '🎉',
  'Una costumbre de mi familia',
  'Aprende una costumbre de tu comunidad.',
  'Pregunta a un abuelo o abuela una costumbre o fiesta de tu comunidad.|Pregunta qué se hace, qué se come y qué se canta.|Dibuja esa costumbre.|Cuéntasela a otra persona de la familia.',
  'Comparta una tradición que usted vivió de niño.',
)
R(
  1,
  'cs',
  [1, 1],
  'reto-camino-seguro',
  '🚸',
  'Mi camino seguro',
  'Conoce los lugares y personas seguras.',
  'Con un adulto, camina de tu casa a la tienda o a la escuela.|Mira dónde se cruza la calle y dónde hay peligro.|Aprende el nombre y el número de un adulto de confianza.|Repite: «Si me pierdo, busco a un policía o a una señora con niños».',
  'Ayude a memorizar el número de teléfono de un familiar.',
)
R(
  1,
  'cs',
  [2, 0],
  'reto-oficios',
  '🧑‍🌾',
  'Los trabajos de mi barrio',
  'Descubre cómo trabaja la gente cerca de tu casa.',
  'Sal a caminar con un adulto.|Cuenta cuántos trabajos ves: vendedor, chofer, albañil, agricultor…|Pregunta a uno qué hace en su trabajo.|Dibuja el trabajo que más te gustó y el transporte que usa.',
  'Salude y pida permiso antes de que el niño pregunte.',
)
R(
  2,
  'cs',
  [0, 0],
  'reto-tareas-casa',
  '🧹',
  'Todos ayudamos en casa',
  'Repartan las tareas de la casa entre todos.',
  'Hagan una lista de las tareas: cocinar, lavar, barrer, cuidar plantas.|Escriban quién hace cada una.|Vean si alguien hace demasiado.|Repartan de nuevo para que todos ayuden, niños y niñas, hombres y mujeres.',
  'Las tareas de la casa son de todos, no sólo de las mujeres.',
)
R(
  2,
  'cs',
  [0, 1],
  'reto-entrevista-abuelo',
  '👴',
  'Entrevista a un mayor',
  'Descubre cómo era tu comunidad antes.',
  'Busca a un abuelo, abuela o vecino mayor.|Pregúntale: ¿cómo era la comunidad cuando eras niño?|Pregúntale: ¿qué cambió?|Dibuja el antes y el ahora.',
  'Ayude a formular las preguntas y a escuchar con respeto.',
)
R(
  2,
  'cs',
  [1, 0],
  'reto-instituciones',
  '🏛️',
  'Los lugares que nos ayudan',
  'Conoce las instituciones de tu municipio.',
  'Con un adulto, busca en tu barrio: posta de salud, escuela, policía, alcaldía.|Dibuja cada lugar.|Escribe al lado para qué sirve.|Pregunta cómo llega la gente: a pie, en micro, en bicicleta.',
  'Puede hacerlo en un paseo o recordando los lugares que conocen.',
)
R(
  2,
  'cs',
  [1, 1],
  'reto-saludos',
  '👋',
  'Saludo en otro idioma',
  'Aprende a saludar como en otros pueblos de Bolivia.',
  'Aprende a saludar en quechua: «Imaynalla».|En aymara: «Kamisaki».|En guaraní: «Mba’éichapa».|Saluda a tu familia en los tres idiomas.',
  'Si en su familia hablan un idioma originario, enseñe al niño un saludo y una palabra más.',
)
R(
  2,
  'cs',
  [2, 0],
  'reto-ayni',
  '🤝',
  'Hagamos ayni',
  'Ayuda y recibe ayuda, como en el ayni.',
  'Elige a un vecino o familiar que necesite ayuda.|Ayúdale en algo sencillo: regar, barrer, cargar.|Otro día, esa persona te ayuda a ti.|Conversen: así se trabaja en comunidad.',
  'El ayni es ayuda que se devuelve. La minka y la faena son trabajos de todos para la comunidad.',
)
R(
  3,
  'cs',
  [0, 0],
  'reto-eleccion',
  '🗳️',
  'Elección en la familia',
  'Elijan con votos, como en democracia.',
  'Propongan dos o tres opciones: qué cocinar el domingo o qué juego jugar.|Cada uno escribe su voto en un papelito, en secreto.|Cuenten los votos.|Gana la mayoría y todos lo respetan.',
  'Explique que así se eligen autoridades del municipio.',
)
R(
  3,
  'cs',
  [0, 1],
  'reto-producto-provincia',
  '🌽',
  'Lo que produce mi provincia',
  'Descubre qué se produce cerca de ti.',
  'Revisa con un adulto los alimentos de la cocina.|Pregunta cuáles se producen en tu provincia o departamento.|Dibuja un mapa sencillo con esos productos.|Agrega un lugar cultural o turístico que conozcas.',
  'En el mercado se puede preguntar de dónde vienen los productos.',
)
R(
  3,
  'cs',
  [1, 0],
  'reto-fecha-civica',
  '📅',
  'El calendario cívico de mi casa',
  'Marca las fechas importantes del departamento.',
  'Busca un calendario.|Con un adulto, marca la fecha cívica de tu departamento.|Pregunta qué se recuerda ese día.|Dibuja cómo se celebra.',
  'Cada departamento tiene su fecha; puede buscarla juntos.',
)
R(
  3,
  'cs',
  [1, 1],
  'reto-dialogo',
  '🗣️',
  'Resolver hablando',
  'Practica cómo arreglar un problema con diálogo.',
  'Piensen en una pelea que tuvieron en casa.|Cada uno cuenta qué sintió, sin gritar ni interrumpir.|Busquen juntos una solución.|Escriban la solución en un papel y pónganla en la pared.',
  'Dé el ejemplo hablando con calma.',
)
R(
  3,
  'cs',
  [2, 1],
  'reto-recursos',
  '♻️',
  'Recursos que se acaban y que vuelven',
  'Separa los recursos de tu casa.',
  'Busca en tu casa cosas hechas de: madera, metal, plástico, papel, lana.|Separa las que vienen de recursos renovables (árboles, animales) y no renovables (minerales, petróleo).|Elige una forma de ahorrar uno de ellos.',
  'Hablen de algún pueblo originario de su región y cómo cuida sus recursos.',
)
R(
  4,
  'cs',
  [0, 0],
  'reto-guia-turistica',
  '🗺️',
  'Guía turística de mi departamento',
  'Prepara una mini guía de tu departamento.',
  'Elige tres lugares de tu departamento que conozcas o quieras conocer.|Dibuja cada uno y escribe por qué vale la pena visitarlo.|Pregunta en casa cuál es la autoridad que gobierna el departamento.|Presenta tu guía a la familia.',
  'Pueden usar fotos o recuerdos de viajes.',
)
R(
  4,
  'cs',
  [0, 1],
  'reto-adulto-confianza',
  '🛡️',
  'Mi red de confianza',
  'Sabe a quién pedir ayuda.',
  'Dibuja tu mano.|En cada dedo escribe el nombre de un adulto de confianza.|Memoriza el número de uno de ellos.|Conversen: si alguien te hace daño o te da miedo, se lo dices a uno de ellos.',
  'Escuche sin juzgar. La línea gratuita de ayuda a la niñez existe en su municipio: averigüe el número.',
)
R(
  4,
  'cs',
  [0, 2],
  'reto-cadena-producto',
  '🏭',
  'Del campo a mi mesa',
  'Sigue el camino de un producto.',
  'Elige un producto: pan, leche o ropa.|Dibuja en tres cuadros: de dónde sale (primario), cómo se transforma (secundario) y cómo llega a ti (terciario).|Pregunta en casa quién trabaja en cada paso.',
  'Ejemplo: trigo (agricultor), pan (panadero), tienda (vendedor).',
)
R(
  4,
  'cs',
  [1, 0],
  'reto-historia-familia',
  '✊',
  'La historia que vivió mi familia',
  'Pregunta qué recuerda tu familia de las luchas sociales.',
  'Pregunta a un adulto si recuerda la Guerra del Agua (2000), la Guerra del Gas (2003) o la Marcha Indígena (1990).|Pregúntale qué pasó y por qué la gente se organizó.|Escribe tres frases con lo que te contó.',
  'Cuente lo que recuerde o lo que le contaron. Está bien tener opiniones distintas.',
)
R(
  4,
  'cs',
  [2, 0],
  'reto-migracion',
  '🧳',
  '¿De dónde viene mi familia?',
  'Descubre si tu familia migró.',
  'Pregunta dónde nacieron tus papás y tus abuelos.|Marca esos lugares en un mapa de Bolivia (dibujado o impreso).|Pregunta por qué se mudaron, si lo hicieron.|Cuenta a tu familia el viaje de tus antepasados.',
  'Muchas familias migraron del campo a la ciudad o entre tierras altas y bajas.',
)
R(
  4,
  'cs',
  [2, 1],
  'reto-no-confio',
  '🚫',
  'No acepto lo que me da un desconocido',
  'Practica qué hacer si un desconocido te ofrece algo.',
  'Jueguen: el adulto hace de desconocido y ofrece un dulce o un trabajo fácil.|Practica decir «No, gracias» y alejarte.|Practica contarlo enseguida a un adulto de confianza.|Hablen de no dar datos personales por internet.',
  'La trata de personas engaña con ofertas de trabajo o regalos. Practicar ayuda a reaccionar.',
)
R(
  5,
  'cs',
  [0, 0],
  'reto-mapa-perdidas',
  '🗺️',
  'El mapa de Bolivia que cambió',
  'Dibuja cómo cambió el territorio.',
  'Busca un mapa de Bolivia en 1825 y uno de hoy (en un libro o en internet con un adulto).|Calca o dibuja los dos.|Pinta lo que se perdió y escribe en qué guerra o tratado: Pacífico (Litoral), Acre, Chaco.|Comenta con tu familia qué significó perder el mar.',
  'Ayude a buscar los mapas en fuentes confiables.',
)
R(
  5,
  'cs',
  [0, 1],
  'reto-tiwanaku',
  '🗿',
  'Construye una puerta de Tiwanaku',
  'Haz con cartón una pieza de una cultura antigua.',
  'Mira una foto de la Puerta del Sol de Tiwanaku.|Recorta un rectángulo de cartón.|Dibuja la figura del centro y los dibujos alrededor.|Escribe detrás: dónde está y qué cultura la hizo.',
  'Hablen también de los mojos y sus lomas, y de los caminos incas.',
)
R(
  5,
  'cs',
  [1, 0],
  'reto-linea-colonia',
  '⏳',
  'Línea del tiempo de la colonia',
  'Ordena los hechos en una cuerda.',
  'Escribe en papelitos: llegada de los españoles, fundación de Potosí, la mita, rebelión de Túpac Katari, independencia.|Cuelga una cuerda y pon los papelitos en orden con ganchos.|Explica la línea a tu familia.',
  'Túpac Katari y Bartolina Sisa cercaron La Paz en 1781.',
)
R(
  5,
  'cs',
  [1, 1],
  'reto-acta-independencia',
  '📜',
  'Escribe un acta como en 1825',
  'Imagina que firmas la independencia.',
  'Averigua dónde y cuándo se fundó Bolivia (Chuquisaca, 6 de agosto de 1825).|Escribe un acta corta: qué se decide y por qué.|Firma con tu familia como si fueran diputados.',
  'Hablen de Juana Azurduy y de las republiquetas.',
)
R(
  5,
  'cs',
  [2, 0],
  'reto-lideresa',
  '👩‍⚖️',
  'Una mujer que cambió la historia',
  'Investiga a una lideresa boliviana.',
  'Elige una: Bartolina Sisa, Juana Azurduy, Domitila Chungara u otra.|Busca con un adulto tres datos de su vida.|Dibújala y escribe su frase o su lucha.|Presenta su historia en casa.',
  'Puede elegir también una lideresa de su comunidad.',
)
R(
  5,
  'cs',
  [2, 1],
  'reto-constitucion-casa',
  '⚖️',
  'La constitución de mi casa',
  'Escriban derechos y deberes de la familia.',
  'Lean juntos un artículo de la Constitución sobre los derechos de la niñez.|Escriban tres derechos de cada miembro de la casa.|Escriban tres deberes de cada uno.|Fírmenla y péguenla en la pared.',
  'Los derechos van con deberes: eso también dice la Constitución.',
)
R(
  6,
  'cs',
  [0, 1],
  'reto-tratados',
  '🤝',
  'Los tratados que costaron territorio',
  'Arma una tabla de pérdidas territoriales.',
  'Haz una tabla: territorio, año, con quién, guerra o tratado.|Busca con un adulto los datos del Acre, el Litoral, el Chaco y otros.|Colorea en un mapa cada territorio con un color.',
  'Use un libro de texto o fuentes oficiales.',
)
R(
  6,
  'cs',
  [1, 0],
  'reto-1952',
  '⛏️',
  'Lo que cambió en 1952',
  'Pregunta qué cambió con la Revolución Nacional.',
  'Aprende tres medidas de 1952: voto universal, reforma agraria, nacionalización de las minas.|Pregunta a un abuelo si sus padres votaron por primera vez o recibieron tierra.|Escribe una noticia de periódico de esa época.',
  'Si la familia tiene recuerdos de las dictaduras, puede contarlos con cuidado.',
)
R(
  6,
  'cs',
  [1, 1],
  'reto-acoso',
  '🛑',
  'Un plan contra el bullying',
  'Piensa qué hacer si ves acoso.',
  'Conversen: ¿qué es el bullying?|Escribe tres cosas que puedes hacer si lo ves: no reír, acompañar al que sufre, avisar a un adulto.|Escribe una regla de seguridad vial que cumplas al ir al colegio.|Comparte tu plan con la familia.',
  'Pregunte con calma si el niño vivió algo así y escúchelo.',
)
R(
  6,
  'cs',
  [2, 0],
  'reto-asamblea',
  '🙋',
  'Una asamblea en casa',
  'Practica la democracia participativa y comunitaria.',
  'Elijan un tema de la casa para decidir.|Una persona dirige; todos piden la palabra.|Primero buscan consenso, como en la democracia comunitaria.|Si no hay acuerdo, votan, como en la representativa.',
  'Explique la diferencia entre votar, participar y decidir en comunidad.',
)
// ── Inglés ──
R(
  4,
  'ing',
  [0, 0],
  'reto-i-can',
  '💪',
  'I can, I can’t',
  'Muestra en inglés lo que puedes hacer.',
  'Elige cinco acciones: jump, run, sing, swim, dance.|Hazlas frente a tu familia y di: «I can jump».|Si no puedes, di: «I can’t swim».|Ahora pregunta a otro: «Can you dance?».',
  'No importa la pronunciación perfecta: importa decirlo en voz alta.',
)
R(
  4,
  'ing',
  [1, 0],
  'reto-my-day',
  '⏰',
  'My day',
  'Cuenta tu día en inglés.',
  'Dibuja tres cosas que haces cada día.|Escribe debajo: «I wake up», «I go to school», «I play».|Agrega «my»: «my bed», «my school».|Léelo en voz alta a tu familia.',
  'Repita las frases con el niño.',
)
R(
  5,
  'ing',
  [1, 0],
  'reto-market',
  '🛒',
  'At the market',
  'Juega a comprar en inglés.',
  'Arma una tienda con cosas de la cocina.|Uno vende y otro compra: «How much is it?» «It’s five bolivianos».|Di tu nombre y tu edad al vendedor: «My name is…, I am … years old».|Cambien de papel.',
  'Pueden usar monedas de verdad o de papel.',
)
R(
  5,
  'ing',
  [2, 0],
  'reto-yesterday',
  '📖',
  'Yesterday I…',
  'Cuenta en pasado lo que hiciste ayer.',
  'Piensa en tres cosas que hiciste ayer.|Escríbelas en pasado: «I played», «I visited», «I watched».|Agrega un hecho de la historia de Bolivia: «Bolivia was founded in 1825».|Léelas en voz alta.',
  'Los verbos regulares terminan en -ed en pasado.',
)
R(
  6,
  'ing',
  [2, 0],
  'reto-diary',
  '📔',
  'My diary',
  'Escribe tu diario en inglés tres días.',
  'Cada noche escribe dos frases: «Today I was happy», «We were at home».|Usa «was» con I, he, she; «were» con we, you, they.|Al tercer día, léele tu diario a alguien.',
  'Si no sabe una palabra, búsquela con el niño en un diccionario.',
)
// ── Técnica Tecnológica ──
R(
  1,
  'tec',
  [0, 0],
  'reto-origami',
  '🐸',
  'La rana de papel',
  'Haz una figura de origami.',
  'Toma una hoja cuadrada.|Dóblala por la mitad y vuelve a abrirla.|Con un adulto, sigue los dobleces de la rana saltarina.|Hazla saltar apretando la colita.',
  'Hay muchos videos de «rana de origami». Guarde las tijeras lejos de los chiquitos.',
)
R(
  1,
  'tec',
  [1, 0],
  'reto-herramientas-casa',
  '🔧',
  'Las herramientas de mi casa',
  'Conoce y cuida las herramientas.',
  'Con un adulto, busca tres herramientas de la cocina y tres del patio o la chacra.|Pregunta para qué sirve cada una.|Pregunta cuál es peligrosa y cómo se guarda.|Dibújalas en dos columnas: cocina y chacra.',
  'Que el niño sólo mire y señale las herramientas con filo.',
)
R(
  2,
  'tec',
  [0, 0],
  'reto-tecnologia-abuela',
  '🧺',
  'La tecnología de los abuelos',
  'Descubre una técnica de nuestros pueblos.',
  'Pregunta a un mayor cómo se hacía algo antes: tejer, guardar papa (chuño), hacer adobe.|Pide que te muestre o te explique los pasos.|Dibuja los pasos en orden.',
  'Las tecnologías propias también son tecnología.',
)
R(
  2,
  'tec',
  [1, 0],
  'reto-robot-reciclado',
  '🤖',
  'Mi robot reciclado',
  'Construye un robot con cajas.',
  'Junta cajas, tapas y botellas limpias.|Arma el cuerpo, la cabeza y los brazos con cinta.|Ponle un nombre.|Escribe en la computadora o en un papel qué sabe hacer tu robot.',
  'Si tienen computadora, ayude a abrir un procesador de textos para escribir.',
)
R(
  2,
  'tec',
  [2, 0],
  'reto-reglas-internet',
  '🔐',
  'Reglas para usar internet',
  'Hagan un acuerdo de internet en familia.',
  'Escriban juntos tres reglas: con quién hablo, cuánto tiempo, qué no comparto.|Prueben una videollamada con un familiar conocido.|Peguen las reglas cerca del celular o la computadora.',
  'Nunca compartir dirección, fotos ni contraseñas con desconocidos.',
)
R(
  3,
  'tec',
  [0, 0],
  'reto-adobe',
  '🧱',
  'Un mini adobe',
  'Haz un ladrillo de barro como nuestros pueblos.',
  'Mezcla tierra, un poco de agua y paja o pasto seco.|Llena una cajita de fósforos con la mezcla.|Sácalo y déjalo secar al sol tres días.|Compáralo con uno sin paja: ¿cuál se rompe menos?',
  'La paja hace más fuerte el adobe. Lávense las manos al terminar.',
)
R(
  3,
  'tec',
  [2, 0],
  'reto-videollamada',
  '📹',
  'Una videollamada segura',
  'Aprende a usar una videollamada con cuidado.',
  'Con un adulto, abre una aplicación de videollamada.|Llama a un familiar conocido.|Aprende a apagar la cámara y el micrófono.|Conversen: sólo llamo a gente que conozco.',
  'Revise la configuración de privacidad junto al niño.',
)
R(
  4,
  'tec',
  [0, 0],
  'reto-telar',
  '🧶',
  'Un telar de cartón',
  'Teje como en las tecnologías propias.',
  'Corta un cartón y hazle cortes en dos lados.|Pasa lana de arriba abajo por los cortes.|Teje otra lana pasando por encima y por debajo.|Cambia de color para hacer franjas.',
  'Use tijeras usted; el niño teje.',
)
R(
  4,
  'tec',
  [1, 0],
  'reto-circuito',
  '💡',
  'Un circuito con pila',
  'Prende un foquito con una pila.',
  'Consigan una pila de 1,5 V, un foquito de linterna y dos cables o papel aluminio.|Toca un polo de la pila con un cable y el otro polo con otro cable.|Junta los cables con el foquito.|Dibuja el circuito: pila, cables, foco.',
  'Use sólo pilas pequeñas, nunca el enchufe de la pared.',
)
R(
  4,
  'tec',
  [2, 0],
  'reto-perfil-seguro',
  '📱',
  'Revisa la privacidad',
  'Revisen juntos una red social.',
  'Con un adulto, abran la configuración de privacidad de una red que use la familia.|Revisen quién puede ver las publicaciones.|Conversen qué no se publica: dirección, colegio, ubicación.|Escriban dos reglas para usar redes.',
  'Muchas redes piden 13 años o más. Acompañe al niño.',
)
R(
  5,
  'tec',
  [0, 0],
  'reto-chuno',
  '🥔',
  'Cómo se hace el chuño',
  'Conoce una técnica de conservación andina.',
  'Pregunta a un mayor cómo se hace el chuño o la tunta.|Ordena los pasos: helar, pisar, secar.|Prueba en casa: congela una papa pequeña una noche y descongélala de día.|Mira cómo cambia.',
  'El chuño es una tecnología para guardar alimento por años.',
)
R(
  6,
  'tec',
  [0, 0],
  'reto-sistema-riego',
  '🚿',
  'Un riego por goteo',
  'Construye un riego como en la chacra.',
  'Haz un agujerito en la tapa de una botella (que lo haga un adulto).|Llénala de agua y ponla boca abajo junto a una planta.|Mira cuánto tarda en vaciarse.|Compara con regar con jarra.',
  'El goteo ahorra agua: así riegan muchas comunidades.',
)
R(
  6,
  'tec',
  [1, 0],
  'reto-semaforo-papel',
  '🚦',
  'Programa un semáforo',
  'Escribe el programa de un semáforo.',
  'Dibuja un semáforo con tres luces.|Escribe los pasos como un programa: «encender verde, esperar 5 segundos, apagar verde, encender amarillo…».|Pide a tu familia que haga de semáforo con papeles de colores siguiendo tu programa.',
  'Así se piensa antes de programar con Arduino.',
)
// ── Valores, espiritualidades y religiones ──
R(
  1,
  'val',
  [1, 0],
  'reto-dar-recibir',
  '🎁',
  'Dar y recibir',
  'Practica la reciprocidad en casa.',
  'Haz algo bueno por alguien de tu familia sin que te lo pidan.|Fíjate cómo se siente.|Cuando alguien haga algo por ti, dale las gracias y devuélvele un favor.',
  'La reciprocidad es dar y recibir: el ayni empieza en casa.',
)
R(
  1,
  'val',
  [2, 0],
  'reto-amigo-nuevo',
  '🤗',
  'Incluyo a todos',
  'Invita a jugar a alguien que está solo.',
  'Piensa en un niño que juega solo en el barrio o la escuela.|Invítalo a jugar contigo.|Dibuja algo que te gusta de ti mismo.|Dibuja un lugar seguro y uno inseguro de tu barrio.',
  'Converse sobre los lugares donde el niño se siente seguro.',
)
R(
  2,
  'val',
  [0, 0],
  'reto-cuidar-elementos',
  '🌍',
  'Cuido el agua, la tierra, el aire y el fuego',
  'Haz algo por cada elemento.',
  'Agua: cierra el grifo al cepillarte.|Tierra: planta una semilla o cuida una planta.|Aire: no quemes basura.|Fuego: aprende con un adulto a apagar un fósforo con cuidado.',
  'En casa, niñas y niños hacen las mismas tareas: eso es equidad.',
)
R(
  2,
  'val',
  [1, 0],
  'reto-fiesta-cultura',
  '🪅',
  'Una fiesta de otra cultura',
  'Conoce cómo celebran otros pueblos.',
  'Pregunta en casa por una fiesta de otra región de Bolivia.|Busca cómo se celebra, qué ropa se usa y qué música.|Dibuja la fiesta.|Cuenta qué tiene de parecido con las fiestas de tu familia.',
  'Respetar las ritualidades de otros es parte de la diversidad cultural.',
)
R(
  3,
  'val',
  [0, 0],
  'reto-acuerdos',
  '📋',
  'Nuestros acuerdos',
  'Escriban las normas de la casa juntos.',
  'Cada uno propone una norma justa para todos.|Escriban cinco normas en un cartel.|Escriban qué pasa si alguien no la cumple.|Fírmenlo todos.',
  'Las normas acordadas se cumplen mejor que las impuestas.',
)
R(
  3,
  'val',
  [1, 0],
  'reto-ofrenda',
  '🌼',
  'Los símbolos de nuestras fiestas',
  'Arma un cartel de símbolos de una fiesta.',
  'Elige una fiesta: Todos Santos, Alasita, Carnaval u otra.|Pregunta qué significan sus objetos (t’antawawas, miniaturas, serpentinas…).|Dibújalos y escribe su significado.',
  'Cada familia celebra a su manera: respete las distintas creencias.',
)
R(
  4,
  'val',
  [0, 0],
  'reto-semaforo-emocion',
  '🚥',
  'El semáforo de las emociones',
  'Aprende a calmarte antes de actuar.',
  'Rojo: cuando te enojes, para.|Amarillo: respira hondo tres veces y piensa.|Verde: di lo que sientes con calma.|Practica con tu familia una situación que te enoja.',
  'Practicarlo en calma ayuda a usarlo cuando hay enojo.',
)
R(
  4,
  'val',
  [1, 0],
  'reto-vivir-bien',
  '🌿',
  'Un día de vivir bien',
  'Cuida tu cuerpo, tu mente y tu espíritu.',
  'Cuerpo: come una fruta y muévete 20 minutos.|Mente: lee o aprende algo nuevo.|Espíritu: agradece algo o pasa un rato en la naturaleza.|Al final del día, dibuja cómo te sentiste.',
  'Hágalo junto al niño.',
)
R(
  4,
  'val',
  [2, 0],
  'reto-paz',
  '🕊️',
  'Un buzón de la paz',
  'Arreglen problemas con palabras.',
  'Hagan un buzón con una caja.|Cuando alguien tenga un problema, escribe un papel y lo pone en el buzón.|Una vez a la semana, léanlo y busquen una solución sin gritos.',
  'Igualdad: todos pueden poner papeles, chicos y grandes.',
)
R(
  5,
  'val',
  [0, 0],
  'reto-justo',
  '⚖️',
  'Repartir con justicia',
  'Practica la justicia social con un reparto.',
  'Repartan algo en casa: fruta, tareas o tiempo de juego.|Primero repártanlo igual para todos.|Después piensen: ¿alguien necesita más? (el más chico, el que trabajó más).|Conversen qué es más justo.',
  'La justicia no siempre es dar igual, sino dar lo que cada uno necesita.',
)
R(
  5,
  'val',
  [1, 0],
  'reto-ceremonia',
  '🔥',
  'Una ceremonia de mi país',
  'Investiga una ceremonia de Bolivia.',
  'Elige una: Año Nuevo Andino Amazónico (21 de junio), una ch’alla, una misa de fiesta patronal u otra.|Pregunta en casa qué se hace y por qué.|Dibújala y escribe qué bien común busca.',
  'Hablen con respeto de todas las creencias.',
)
R(
  5,
  'val',
  [2, 0],
  'reto-mediador',
  '🤲',
  'Soy mediador',
  'Ayuda a resolver un conflicto.',
  'Cuando dos hermanos o amigos discutan, propone ayudar.|Pide que cada uno cuente su versión sin interrumpir.|Pregunta: ¿qué podemos hacer para que los dos estén bien?|Anota el acuerdo.',
  'Si hay violencia, el niño debe pedir ayuda a un adulto, no mediar.',
)
R(
  6,
  'val',
  [0, 0],
  'reto-valores-pueblos',
  '🏔️',
  'Ama sua, ama llulla, ama qhilla',
  'Practica tres valores de los pueblos andinos.',
  'Aprende su significado: no seas ladrón, no seas mentiroso, no seas flojo.|Durante tres días, cumple uno cada día.|Anota cómo te fue.|Pregunta en casa por otros valores de los pueblos del Abya Yala.',
  'Son principios de la Constitución (artículo 8).',
)
R(
  6,
  'val',
  [1, 0],
  'reto-honestidad',
  '🪙',
  'El reto de la honradez',
  'Sé transparente toda una semana.',
  'Si encuentras algo que no es tuyo, devuélvelo.|Si te equivocas, dilo tú primero.|Cuando sientas rabia o tristeza, nómbrala: «Estoy enojado porque…».|Al final de la semana, conversen cómo te fue.',
  'Felicite cuando el niño diga la verdad aunque cueste.',
)
R(
  6,
  'val',
  [2, 0],
  'reto-diferente',
  '🌈',
  'Respeto lo diferente',
  'Conoce a alguien distinto a ti.',
  'Conversa con alguien de otra cultura, religión o edad.|Pregúntale qué es importante para él o ella.|Escribe tres cosas en las que son distintos y tres en las que se parecen.|Cuenta en casa qué aprendiste.',
  'La tolerancia empieza por escuchar.',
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
