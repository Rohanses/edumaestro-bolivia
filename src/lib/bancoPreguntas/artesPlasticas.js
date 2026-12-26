/**
 * Bancos de preguntas de Artes Plásticas y Visuales de Primaria: uno para 1.°
 * a 3.° y otro para 4.° a 6.°.
 *
 * Mismas reglas que educacionMusical.js: los contenidos (RM 1040/2022) vuelven
 * por espiral (línea, color, dibujo, modelado, caligrafía), así que el banco
 * va por tramo y cada tema se reconoce por las palabras del título. La hoja
 * pregunta lo que tiene una sola respuesta: colores primarios y secundarios,
 * instrumentos de dibujo, técnicas por su nombre, obras y artistas de Bolivia.
 * Lo que se crea con las manos se evalúa en el HACER. En 1.° a 3.° son tres
 * alternativas, para leer en voz alta.
 */

const PRIMEROS = [
  {
    id: 'punto-linea',
    nombre: 'El punto, la línea y el trazo',
    fuertes: [/el punto/, /lineas?\b/, /trazo/, /trazado de lineas/, /garabato/],
    preguntas: [
      {
        p: 'La línea que va de un lado al otro, como el horizonte, es:',
        o: ['Horizontal', 'Vertical', 'Curva'],
        r: 'Horizontal',
      },
      {
        p: 'La línea que va de arriba abajo, como un poste, es:',
        o: ['Vertical', 'Horizontal', 'Ondulada'],
        r: 'Vertical',
      },
      {
        p: 'La línea que sube y baja como las olas es:',
        o: ['Ondulada', 'Recta', 'Vertical'],
        r: 'Ondulada',
      },
      { p: 'Para trazar una línea recta usamos la:', o: ['Regla', 'Goma', 'Tijera'], r: 'Regla' },
      {
        p: 'Muchos puntos juntos pueden formar una:',
        o: ['Línea', 'Piedra', 'Canción'],
        r: 'Línea',
      },
      {
        p: 'La línea inclinada es como:',
        o: ['Un tobogán', 'El piso', 'Un poste'],
        r: 'Un tobogán',
      },
    ],
  },
  {
    id: 'color',
    nombre: 'El color y las técnicas de pintura',
    fuertes: [/color/, /tono/, /pintura/, /pictoric/, /temperas/],
    preguntas: [
      {
        p: 'Los colores primarios son rojo, amarillo y:',
        o: ['Azul', 'Verde', 'Negro'],
        r: 'Azul',
      },
      { p: 'Si mezclo amarillo y azul obtengo:', o: ['Verde', 'Rojo', 'Blanco'], r: 'Verde' },
      { p: 'Si mezclo rojo y amarillo obtengo:', o: ['Naranja', 'Morado', 'Gris'], r: 'Naranja' },
      { p: 'Si mezclo rojo y azul obtengo:', o: ['Violeta', 'Verde', 'Amarillo'], r: 'Violeta' },
      { p: 'Para pintar con témpera usamos un:', o: ['Pincel', 'Martillo', 'Clavo'], r: 'Pincel' },
      {
        p: 'Al color blanco le sumo negro y obtengo:',
        o: ['Gris', 'Rosado', 'Celeste'],
        r: 'Gris',
      },
    ],
  },
  {
    id: 'simetria',
    nombre: 'Simetría y asimetría',
    fuertes: [/simetria/],
    preguntas: [
      {
        p: 'Algo es simétrico cuando sus dos mitades son:',
        o: ['Iguales', 'Muy distintas', 'De otro color'],
        r: 'Iguales',
      },
      {
        p: 'Una mariposa con las alas iguales es:',
        o: ['Simétrica', 'Asimétrica', 'Redonda'],
        r: 'Simétrica',
      },
      {
        p: 'Para hacer una pintura simétrica, doblo el papel por la:',
        o: ['Mitad', 'Esquina', 'Punta'],
        r: 'Mitad',
      },
      {
        p: 'Algo asimétrico tiene sus lados:',
        o: ['Diferentes', 'Iguales', 'Transparentes'],
        r: 'Diferentes',
      },
      {
        p: 'La línea que divide una figura en dos mitades iguales es el:',
        o: ['Eje de simetría', 'Borde', 'Fondo'],
        r: 'Eje de simetría',
      },
      { p: 'Nuestra cara es casi:', o: ['Simétrica', 'Cuadrada', 'Triangular'], r: 'Simétrica' },
    ],
  },
  {
    id: 'dibujo',
    nombre: 'El dibujo: la familia, el paisaje, contorno, luz y sombra',
    fuertes: [/dibujo/, /contorno/, /luz y la sombra/],
    preguntas: [
      {
        p: 'La línea que rodea por fuera una figura es el:',
        o: ['Contorno', 'Centro', 'Color'],
        r: 'Contorno',
      },
      {
        p: 'Una silueta es la figura pintada:',
        o: ['Toda de un solo color oscuro', 'Con muchos colores', 'Transparente'],
        r: 'Toda de un solo color oscuro',
      },
      {
        p: 'La sombra de un objeto se forma en el lado:',
        o: ['Contrario a la luz', 'Donde está la luz', 'De arriba siempre'],
        r: 'Contrario a la luz',
      },
      {
        p: 'Un paisaje con cerros, ríos y árboles es un paisaje:',
        o: ['Natural', 'Urbano', 'Marino'],
        r: 'Natural',
      },
      { p: 'Para dibujar primero usamos el:', o: ['Lápiz', 'Pegamento', 'Plastilina'], r: 'Lápiz' },
      {
        p: 'Dibujar mirando el objeto real es dibujar del:',
        o: ['Natural', 'Recuerdo', 'Sueño'],
        r: 'Natural',
      },
    ],
  },
  {
    id: 'modelado',
    nombre: 'Modelado y escultura',
    fuertes: [/tridimensional/, /modelado/, /escultura/, /formas volumetricas/],
    preguntas: [
      {
        p: 'Para modelar un animal podemos usar:',
        o: ['Plastilina', 'Agua', 'Arena seca'],
        r: 'Plastilina',
      },
      {
        p: 'Una figura que se puede ver por todos lados es:',
        o: ['Tridimensional', 'Plana', 'Un dibujo'],
        r: 'Tridimensional',
      },
      {
        p: 'La greda o arcilla es un material:',
        o: ['Blando para modelar', 'Duro como piedra', 'Líquido'],
        r: 'Blando para modelar',
      },
      {
        p: 'Hacer una bolita con plastilina es:',
        o: ['Amasar y redondear', 'Cortar', 'Pintar'],
        r: 'Amasar y redondear',
      },
      {
        p: 'Una escultura tiene alto, ancho y:',
        o: ['Profundidad', 'Sonido', 'Olor'],
        r: 'Profundidad',
      },
      {
        p: 'Para que la arcilla se endurezca la dejamos:',
        o: ['Secar', 'En el agua', 'En la nevera'],
        r: 'Secar',
      },
    ],
  },
  {
    id: 'manualidades',
    nombre: 'Manualidades, origami, collage y tejido',
    fuertes: [
      /manualidades/,
      /decoraciones con papel/,
      /origami/,
      /collage/,
      /trenzado/,
      /recortado/,
    ],
    preguntas: [
      {
        p: 'El origami es el arte de:',
        o: ['Doblar papel', 'Pintar paredes', 'Cantar'],
        r: 'Doblar papel',
      },
      {
        p: 'Un collage se hace:',
        o: ['Pegando recortes de papel y otros materiales', 'Sólo con lápiz', 'Con plastilina'],
        r: 'Pegando recortes de papel y otros materiales',
      },
      {
        p: 'Con botellas y cajas usadas hacemos manualidades con material:',
        o: ['Reciclado', 'Nuevo', 'Comestible'],
        r: 'Reciclado',
      },
      {
        p: 'Para recortar con cuidado usamos tijeras de:',
        o: ['Punta redonda', 'Punta afilada', 'Cocina'],
        r: 'Punta redonda',
      },
      {
        p: 'Cruzar tres tiras de lana una sobre otra es hacer una:',
        o: ['Trenza', 'Pelota', 'Pintura'],
        r: 'Trenza',
      },
      { p: 'El aguayo es un ejemplo de:', o: ['Tejido', 'Escultura', 'Origami'], r: 'Tejido' },
    ],
  },
  {
    id: 'caligrafia',
    nombre: 'Caligrafía',
    fuertes: [/caligrafia/],
    preguntas: [
      {
        p: 'La caligrafía es el arte de escribir con letra:',
        o: ['Clara y bonita', 'Rápida y fea', 'Muy pequeña'],
        r: 'Clara y bonita',
      },
      {
        p: 'Para una buena caligrafía el lápiz se toma con:',
        o: ['Tres dedos', 'El puño cerrado', 'Toda la mano abierta'],
        r: 'Tres dedos',
      },
      {
        p: 'Las letras deben quedar:',
        o: ['Sobre el renglón', 'Flotando', 'Encima de otras'],
        r: 'Sobre el renglón',
      },
      { p: 'Entre palabra y palabra dejamos un:', o: ['Espacio', 'Punto', 'Dibujo'], r: 'Espacio' },
      {
        p: 'Para escribir bien, el cuaderno va:',
        o: ['Sobre la mesa', 'En las rodillas', 'En el piso'],
        r: 'Sobre la mesa',
      },
      {
        p: 'La letra que se usa al inicio de un nombre es:',
        o: ['Mayúscula', 'Minúscula', 'Número'],
        r: 'Mayúscula',
      },
    ],
  },
  {
    id: 'geometria',
    nombre: 'Figuras geométricas, escuadras y compás',
    fuertes: [/figuras geometricas/, /geometric/, /circulo/, /compas/, /escuadras/],
    preguntas: [
      { p: 'Para trazar un círculo usamos el:', o: ['Compás', 'Martillo', 'Pincel'], r: 'Compás' },
      {
        p: 'Una figura de tres lados es un:',
        o: ['Triángulo', 'Cuadrado', 'Círculo'],
        r: 'Triángulo',
      },
      {
        p: 'Una figura de cuatro lados iguales es un:',
        o: ['Cuadrado', 'Triángulo', 'Óvalo'],
        r: 'Cuadrado',
      },
      {
        p: 'La escuadra sirve para trazar líneas:',
        o: ['Rectas y ángulos', 'Curvas solamente', 'Onduladas'],
        r: 'Rectas y ángulos',
      },
      {
        p: 'Los tejidos de los pueblos originarios tienen muchos dibujos:',
        o: ['Geométricos', 'De autos', 'De letras inglesas'],
        r: 'Geométricos',
      },
      { p: 'Un círculo no tiene:', o: ['Esquinas', 'Borde', 'Centro'], r: 'Esquinas' },
    ],
  },
]

const ULTIMOS = [
  {
    id: 'dibujo-sombreado',
    nombre: 'Dibujo artístico, luz, sombra y sombreado',
    fuertes: [
      /dibujo artistico/,
      /dibujo infantil/,
      /sombr/,
      /degradacion tonal/,
      /expresiones faciales/,
      /figura humana/,
      /dibujo creativo/,
    ],
    preguntas: [
      {
        p: 'El sombreado de líneas cruzadas se llama:',
        o: ['Achurado', 'Puntillismo', 'Difuminado', 'Collage'],
        r: 'Achurado',
      },
      {
        p: 'El sombreado hecho sólo con puntos se llama:',
        o: ['Puntillismo', 'Achurado', 'Calado', 'Tallado'],
        r: 'Puntillismo',
      },
      {
        p: 'Pasar del tono oscuro al claro poco a poco es la:',
        o: ['Degradación tonal', 'Simetría', 'Saturación', 'Proporción'],
        r: 'Degradación tonal',
      },
      {
        p: 'La zona de un objeto que recibe más luz se llama:',
        o: ['Luz o brillo', 'Sombra propia', 'Sombra proyectada', 'Fondo'],
        r: 'Luz o brillo',
      },
      {
        p: 'La sombra que un objeto deja sobre la mesa es la sombra:',
        o: ['Proyectada', 'Propia', 'Brillante', 'Primaria'],
        r: 'Proyectada',
      },
      {
        p: 'El sombreado sirve para dar sensación de:',
        o: ['Volumen', 'Sonido', 'Movimiento rápido', 'Olor'],
        r: 'Volumen',
      },
    ],
  },
  {
    id: 'color',
    nombre: 'El color: círculo cromático, saturación y pintura',
    fuertes: [/color/, /cromatico/, /pintura/, /follaje/, /acrilico/, /bodegon/],
    preguntas: [
      {
        p: 'Los colores secundarios son naranja, verde y:',
        o: ['Violeta', 'Azul', 'Rojo', 'Amarillo'],
        r: 'Violeta',
      },
      {
        p: 'En el círculo cromático, el color complementario del rojo es el:',
        o: ['Verde', 'Naranja', 'Amarillo', 'Violeta'],
        r: 'Verde',
      },
      {
        p: 'Los colores cálidos son:',
        o: ['Rojo, naranja y amarillo', 'Azul, verde y violeta', 'Blanco y negro', 'Gris y café'],
        r: 'Rojo, naranja y amarillo',
      },
      {
        p: 'Un color saturado es un color:',
        o: ['Puro e intenso', 'Mezclado con mucho gris', 'Transparente', 'Negro'],
        r: 'Puro e intenso',
      },
      {
        p: 'Una pintura de frutas, vasijas y objetos sobre una mesa se llama:',
        o: ['Bodegón', 'Retrato', 'Paisaje', 'Caricatura'],
        r: 'Bodegón',
      },
      {
        p: 'Pintar el cielo y las nubes de un paisaje es pintar el:',
        o: ['Celaje', 'Follaje', 'Bodegón', 'Retrato'],
        r: 'Celaje',
      },
    ],
  },
  {
    id: 'geometria',
    nombre: 'Dibujo técnico: escuadras, transportador y tangram',
    fuertes: [
      /dibujo tecnico/,
      /tangram/,
      /transportador/,
      /angulos/,
      /escuadras/,
      /instrumentos geometricos/,
      /poligonos/,
    ],
    preguntas: [
      {
        p: 'Para medir ángulos usamos el:',
        o: ['Transportador', 'Compás', 'Pincel', 'Tangram'],
        r: 'Transportador',
      },
      {
        p: 'Un ángulo recto mide:',
        o: ['90 grados', '45 grados', '180 grados', '360 grados'],
        r: '90 grados',
      },
      { p: '¿Cuántas piezas tiene el tangram?', o: ['7', '5', '9', '12'], r: '7' },
      {
        p: 'Un polígono de cinco lados es un:',
        o: ['Pentágono', 'Hexágono', 'Cuadrado', 'Triángulo'],
        r: 'Pentágono',
      },
      {
        p: 'Las escuadras que se usan en dibujo técnico son la de 45 grados y la de:',
        o: ['30 y 60 grados', '90 y 180 grados', '10 y 20 grados', '100 grados'],
        r: '30 y 60 grados',
      },
      {
        p: 'Los petroglifos son dibujos tallados en:',
        o: ['Piedra', 'Papel', 'Tela', 'Vidrio'],
        r: 'Piedra',
      },
    ],
  },
  {
    id: 'letras',
    nombre: 'Caligrafía, letras y carátulas',
    fuertes: [/caligrafia/, /letras/, /caratulas/],
    preguntas: [
      {
        p: 'La letra molde es la que se escribe:',
        o: ['Separada, como la de imprenta', 'Unida, como la cursiva', 'Sin forma', 'Al revés'],
        r: 'Separada, como la de imprenta',
      },
      {
        p: 'La letra cursiva se escribe:',
        o: ['Con las letras unidas', 'Con letras separadas', 'Sólo en mayúsculas', 'Con números'],
        r: 'Con las letras unidas',
      },
      {
        p: 'En una carátula no puede faltar:',
        o: ['El título y el nombre del estudiante', 'Una receta', 'Un chiste', 'El precio'],
        r: 'El título y el nombre del estudiante',
      },
      {
        p: 'Calar una letra es:',
        o: [
          'Recortar su interior para que quede hueca',
          'Pintarla de negro',
          'Escribirla pequeña',
          'Borrarla',
        ],
        r: 'Recortar su interior para que quede hueca',
      },
      {
        p: 'Para que las letras de un título queden del mismo alto conviene trazar:',
        o: ['Líneas guía con regla', 'Círculos', 'Nada', 'Sombras'],
        r: 'Líneas guía con regla',
      },
      {
        p: 'La caligrafía cuida la forma, el tamaño y la:',
        o: ['Inclinación de las letras', 'Música', 'Rapidez sólo', 'Tinta roja'],
        r: 'Inclinación de las letras',
      },
    ],
  },
  {
    id: 'culturas',
    nombre: 'El arte de los pueblos y los artistas de Bolivia',
    fuertes: [/culturas/, /pueblos/, /ancestrales/, /colonial/, /artistas bolivianos/],
    preguntas: [
      {
        p: 'La Puerta del Sol es una obra de la cultura:',
        o: ['Tiwanaku', 'Maya', 'Egipcia', 'Romana'],
        r: 'Tiwanaku',
      },
      {
        p: 'Marina Núñez del Prado fue una famosa:',
        o: ['Escultora boliviana', 'Futbolista', 'Presidenta', 'Cantante de ópera'],
        r: 'Escultora boliviana',
      },
      {
        p: 'Melchor Pérez de Holguín fue un pintor del arte:',
        o: ['Colonial (barroco) de Potosí', 'Digital', 'Tiwanakota', 'Moderno de Europa'],
        r: 'Colonial (barroco) de Potosí',
      },
      {
        p: "Los tejidos jalq'a, con animales fantásticos, son de:",
        o: ['Chuquisaca', 'Pando', 'Beni', 'Oruro'],
        r: 'Chuquisaca',
      },
      {
        p: 'Las iglesias pintadas de las misiones de Chiquitos son arte del período:',
        o: ['Colonial', 'Tiwanaku', 'Actual', 'Inca'],
        r: 'Colonial',
      },
      {
        p: 'Los diseños de las cerámicas de los pueblos originarios suelen ser:',
        o: ['Geométricos y de la naturaleza', 'Letras en inglés', 'Autos y aviones', 'Sin dibujo'],
        r: 'Geométricos y de la naturaleza',
      },
    ],
  },
  {
    id: 'escultura',
    nombre: 'Escultura, modelado, maqueta y tallado',
    fuertes: [/escultura/, /modelado/, /maquet/, /orfebreria/, /tallado/, /relieve/],
    preguntas: [
      {
        p: 'La orfebrería es el arte de trabajar:',
        o: ['Metales como el oro y la plata', 'Papel', 'Tela', 'Plastilina sólo'],
        r: 'Metales como el oro y la plata',
      },
      {
        p: 'Una maqueta es:',
        o: ['Un modelo pequeño de algo grande', 'Un dibujo plano', 'Una canción', 'Un tejido'],
        r: 'Un modelo pequeño de algo grande',
      },
      {
        p: 'Para tallar en jabón quitamos material con:',
        o: ['Un palito o cuchillo sin filo', 'Agua caliente', 'Pegamento', 'Témpera'],
        r: 'Un palito o cuchillo sin filo',
      },
      {
        p: 'Un relieve es una figura que sobresale de:',
        o: ['Una superficie plana', 'El aire', 'El agua', 'Una canción'],
        r: 'Una superficie plana',
      },
      {
        p: 'Esculpir quitando material de un bloque es una técnica:',
        o: ['Sustractiva', 'Aditiva', 'Pictórica', 'Digital'],
        r: 'Sustractiva',
      },
      {
        p: 'Modelar sumando trozos de arcilla es una técnica:',
        o: ['Aditiva', 'Sustractiva', 'De grabado', 'De calado'],
        r: 'Aditiva',
      },
    ],
  },
  {
    id: 'composicion',
    nombre: 'Composición y técnicas mixtas',
    fuertes: [/composicion/, /tecnicas mixtas/, /encuadre/, /diversos materiales/, /manualidades/],
    preguntas: [
      {
        p: 'Componer una obra es:',
        o: ['Ordenar los elementos dentro del espacio', 'Romperla', 'Copiarla', 'Venderla'],
        r: 'Ordenar los elementos dentro del espacio',
      },
      {
        p: 'Una técnica mixta usa:',
        o: ['Varios materiales a la vez', 'Un solo lápiz', 'Sólo agua', 'Nada'],
        r: 'Varios materiales a la vez',
      },
      {
        p: 'Elegir qué parte de la escena entra en el dibujo es el:',
        o: ['Encuadre', 'Sombreado', 'Calado', 'Relieve'],
        r: 'Encuadre',
      },
      {
        p: 'El elemento más importante de una composición suele ir en el:',
        o: ['Centro de interés', 'Borde cortado', 'Reverso de la hoja', 'Margen'],
        r: 'Centro de interés',
      },
      {
        p: 'Encajar un dibujo es:',
        o: [
          'Trazar primero formas simples que lo contienen',
          'Pintarlo de una vez',
          'Pegarlo en una caja',
          'Borrarlo',
        ],
        r: 'Trazar primero formas simples que lo contienen',
      },
      {
        p: 'Usar semillas y cortezas en una obra es usar materiales:',
        o: ['Del contexto', 'Tóxicos', 'Importados', 'Digitales'],
        r: 'Del contexto',
      },
    ],
  },
]

// Un banco por tramo: 1.° a 3.° comparten uno y 4.° a 6.° el otro.
export const ARTES_PLASTICAS_1 = PRIMEROS
export const ARTES_PLASTICAS_2 = PRIMEROS
export const ARTES_PLASTICAS_3 = PRIMEROS
export const ARTES_PLASTICAS_4 = ULTIMOS
export const ARTES_PLASTICAS_5 = ULTIMOS
export const ARTES_PLASTICAS_6 = ULTIMOS
