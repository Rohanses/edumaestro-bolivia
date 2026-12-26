/**
 * Banco de preguntas de Matemática 2.° de Secundaria, por tema.
 *
 * Mismas reglas que matematicaSec1.js. Los temas siguen los contenidos del 2.°
 * año de los Planes y Programas de Secundaria (RM 1040/2022): números reales,
 * álgebra hasta ecuaciones de primer grado, triángulos y cuerpos geométricos.
 * Las raíces se escriben con palabras («raíz cuadrada de 2»): «√» no se imprime, y
 * los exponentes mayores que 3 van con «^» (x^4): la hoja sólo tiene «²» y «³».
 */

export const MATEMATICA_SEC_2 = [
  {
    id: 'operaciones-combinadas',
    nombre: 'Operaciones combinadas con enteros, racionales y decimales',
    fuertes: [
      /operaciones con (los )?numeros racionales/,
      /operaciones combinadas con numeros/,
      /problemas (con )?numeros racionales/,
    ],
    preguntas: [
      { p: '¿Cuánto es 2 + 3 x 4?', o: ['14', '20', '24', '9'], r: '14' },
      { p: '¿Cuánto es (-3) x 2 + 10 ÷ 5?', o: ['-8', '-4', '2', '4'], r: '-4' },
      { p: '¿Cuánto es 1/2 + 3/4 x 2?', o: ['5/2', '2', '9/4', '7/4'], r: '2' },
      { p: '¿Cuánto es 0,5 x 8 - 1,5?', o: ['2', '2,5', '3,5', '4'], r: '2,5' },
      { p: '¿Cuánto es [12 - (4 - 6)] ÷ 7?', o: ['1', '2', '-2', '14'], r: '2' },
      {
        p: 'Juan gasta 1/3 de sus Bs 90 en pasajes y la mitad de lo que le queda en almuerzo. ¿Cuánto le sobra?',
        o: ['Bs 15', 'Bs 30', 'Bs 45', 'Bs 60'],
        r: 'Bs 30',
      },
    ],
  },
  {
    id: 'irracionales',
    nombre: 'Números irracionales y racionalización',
    fuertes: [/irracional/, /racionalizacion/],
    preguntas: [
      {
        p: '¿Cuál de estos números es irracional?',
        o: ['0,25', '3/7', 'La raíz cuadrada de 2', 'La raíz cuadrada de 9'],
        r: 'La raíz cuadrada de 2',
      },
      {
        p: '¿Qué tienen los números irracionales en su expresión decimal?',
        o: [
          'Pocas cifras decimales',
          'Infinitas cifras sin período',
          'Un período que se repite',
          'Ninguna cifra decimal',
        ],
        r: 'Infinitas cifras sin período',
      },
      {
        p: '¿Cuánto es la raíz cuadrada de 3 por la raíz cuadrada de 3?',
        o: ['3', '6', '9', 'La raíz cuadrada de 6'],
        r: '3',
      },
      {
        p: 'La raíz cuadrada de 50 es igual a:',
        o: [
          '25 por la raíz de 2',
          '5 por la raíz de 2',
          '2 por la raíz de 5',
          '10 por la raíz de 5',
        ],
        r: '5 por la raíz de 2',
      },
      {
        p: 'Al racionalizar 1 entre la raíz cuadrada de 2, se obtiene:',
        o: ['La raíz de 2, entre 2', '2', '1/2', 'La raíz de 2'],
        r: 'La raíz de 2, entre 2',
      },
      {
        p: '¿Entre qué números enteros está la raíz cuadrada de 20?',
        o: ['Entre 3 y 4', 'Entre 4 y 5', 'Entre 5 y 6', 'Entre 9 y 10'],
        r: 'Entre 4 y 5',
      },
    ],
  },
  {
    id: 'reales',
    nombre: 'Números reales: orden y propiedades',
    fuertes: [/numeros reales/, /trascendent/],
    preguntas: [
      {
        p: '¿Qué conjunto reúne a los racionales y a los irracionales?',
        o: ['Los naturales', 'Los enteros', 'Los reales', 'Los decimales'],
        r: 'Los reales',
      },
      {
        p: 'La igualdad a + b = b + a es la propiedad:',
        o: ['Asociativa', 'Conmutativa', 'Distributiva', 'Del elemento neutro'],
        r: 'Conmutativa',
      },
      {
        p: 'La igualdad 3 x (4 + 5) = 3 x 4 + 3 x 5 es la propiedad:',
        o: ['Asociativa', 'Conmutativa', 'Distributiva', 'Del inverso'],
        r: 'Distributiva',
      },
      {
        p: '¿Cuál es el MAYOR de estos números?',
        o: ['3,14', '22/7', 'pi (3,14159...)', '3,1'],
        r: '22/7',
      },
      {
        p: '¿Cuál es el inverso multiplicativo de 4/5?',
        o: ['-4/5', '5/4', '-5/4', '1'],
        r: '5/4',
      },
      {
        p: 'El número pi es un número:',
        o: ['Natural', 'Entero', 'Racional', 'Irracional y trascendente'],
        r: 'Irracional y trascendente',
      },
    ],
  },
  {
    id: 'algebra-basica',
    nombre: 'Nociones de álgebra: variables, constantes y lenguaje algebraico',
    fuertes: [
      /nociones basicas de algebra/,
      /expresiones algebraicas y (la )?modelizacion/,
      /variables y constantes/,
      /lenguaje algebraico/,
    ],
    no: [/ecuacion/],
    preguntas: [
      {
        p: '«El doble de un número aumentado en 5» se escribe:',
        o: ['2x + 5', '2(x + 5)', 'x² + 5', '5x + 2'],
        r: '2x + 5',
      },
      {
        p: '«La mitad de un número» se escribe:',
        o: ['2x', 'x/2', 'x - 2', 'x²'],
        r: 'x/2',
      },
      {
        p: 'En la expresión 3x + 7, ¿cuál es la constante?',
        o: ['3', 'x', '7', '3x'],
        r: '7',
      },
      {
        p: '«La suma de dos números consecutivos» se escribe:',
        o: ['x + x', 'x + (x + 1)', '2x + 2', 'x(x + 1)'],
        r: 'x + (x + 1)',
      },
      {
        p: 'Un pasaje cuesta Bs 2,50. ¿Qué expresión da lo que se paga por n pasajes?',
        o: ['2,50 + n', '2,50n', 'n/2,50', 'n - 2,50'],
        r: '2,50n',
      },
      {
        p: '«El cuadrado de un número disminuido en 4» se escribe:',
        o: ['x² - 4', '(x - 4)²', '4 - x²', '2x - 4'],
        r: 'x² - 4',
      },
    ],
  },
  {
    id: 'terminos',
    nombre: 'Término algebraico y términos semejantes',
    fuertes: [/termino algebraico/, /terminos semejantes/, /reduccion de terminos/],
    preguntas: [
      { p: 'En el término -5x³, ¿cuál es el coeficiente?', o: ['5', '-5', '3', 'x'], r: '-5' },
      {
        p: '¿Cuál es semejante a 4a²b?',
        o: ['4ab²', '-7a²b', '4a²', '4a²b²'],
        r: '-7a²b',
      },
      { p: 'Reduce: 3x + 5x - 2x', o: ['6x', '10x', '8x', '6x³'], r: '6x' },
      {
        p: 'Reduce: 2a + 3b - a + 4b',
        o: ['a + 7b', '3a + 7b', '8ab', 'a + b'],
        r: 'a + 7b',
      },
      {
        p: 'En el término 7m²n, ¿cuál es la parte literal?',
        o: ['7', 'm²n', '7m', '2'],
        r: 'm²n',
      },
      {
        p: 'Reduce: 5y² - 3y + 2y² + y',
        o: ['7y² - 2y', '7y² - 4y', '5y', '3y² - 2y'],
        r: '7y² - 2y',
      },
    ],
  },
  {
    id: 'grado',
    nombre: 'Clasificación de expresiones algebraicas y grado',
    fuertes: [
      /clasificacion de (las )?expresiones algebraicas/,
      /grado (relativo|absoluto)/,
      /monomio/,
      /polinomio/,
    ],
    preguntas: [
      {
        p: '¿Cómo se llama una expresión algebraica de dos términos?',
        o: ['Monomio', 'Binomio', 'Trinomio', 'Polinomio de cuatro términos'],
        r: 'Binomio',
      },
      { p: '¿Cuál es el grado absoluto de 6x³y²?', o: ['2', '3', '5', '6'], r: '5' },
      { p: '¿Cuál es el grado absoluto de 5ab?', o: ['0', '1', '2', '5'], r: '2' },
      {
        p: '¿Cuál es el grado del polinomio 2x^4 + x² - 7?',
        o: ['2', '4', '6', '7'],
        r: '4',
      },
      {
        p: '¿Cuál de estas expresiones es un trinomio?',
        o: ['3x', 'x + 1', 'x² + 2x + 1', '5'],
        r: 'x² + 2x + 1',
      },
      {
        p: 'En 8x²y³, ¿cuál es el grado relativo respecto a y?',
        o: ['2', '3', '5', '8'],
        r: '3',
      },
    ],
  },
  {
    id: 'valor-numerico',
    nombre: 'Valor numérico',
    fuertes: [/valor numerico/],
    preguntas: [
      { p: 'Si x = 3, ¿cuánto vale 2x + 5?', o: ['10', '11', '13', '25'], r: '11' },
      { p: 'Si a = -2, ¿cuánto vale a² + 1?', o: ['-3', '3', '5', '-5'], r: '5' },
      { p: 'Si x = 4 e y = 1, ¿cuánto vale 3x - 2y?', o: ['8', '10', '12', '14'], r: '10' },
      { p: 'Si m = 5, ¿cuánto vale m² - 2m?', o: ['5', '15', '20', '35'], r: '15' },
      {
        p: 'El perímetro de un cuadrado es 4L. ¿Cuánto es si L = 7 cm?',
        o: ['11 cm', '21 cm', '28 cm', '49 cm'],
        r: '28 cm',
      },
      { p: 'Si x = 1/2, ¿cuánto vale 4x + 1?', o: ['2', '3', '4,5', '5'], r: '3' },
    ],
  },
  {
    id: 'operaciones-algebraicas',
    nombre: 'Operaciones con expresiones algebraicas',
    fuertes: [/operaciones (con expresiones )?algebraicas/, /operaciones con polinomios/],
    preguntas: [
      {
        p: '¿Cuánto es (3x + 2) + (5x - 7)?',
        o: ['8x - 5', '8x + 9', '2x - 5', '8x² - 5'],
        r: '8x - 5',
      },
      {
        p: '¿Cuánto es (6a - 4) - (2a - 3)?',
        o: ['4a - 7', '4a - 1', '8a - 7', '4a + 1'],
        r: '4a - 1',
      },
      { p: '¿Cuánto es (3x²) · (4x³)?', o: ['7x^5', '12x^5', '12x^6', '7x^6'], r: '12x^5' },
      {
        p: '¿Cuánto es 2x(x + 5)?',
        o: ['2x² + 5', '2x² + 10x', '3x + 10', '2x + 10'],
        r: '2x² + 10x',
      },
      { p: '¿Cuánto es 15x^4 ÷ 3x²?', o: ['5x²', '12x²', '5x^6', '5x^8'], r: '5x²' },
      {
        p: '¿Cuánto es (x + 3)(x + 2)?',
        o: ['x² + 6', 'x² + 5x + 6', 'x² + 6x + 5', '2x + 5'],
        r: 'x² + 5x + 6',
      },
    ],
  },
  {
    id: 'ecuaciones',
    nombre: 'Ecuaciones de primer grado',
    fuertes: [
      /igualdad, identidad y ecuacion/,
      /ecuaciones de primer grado/,
      /elementos de una ecuacion/,
      /resolucion de ecuaciones/,
    ],
    preguntas: [
      { p: 'Resuelve: x + 7 = 15', o: ['x = 7', 'x = 8', 'x = 22', 'x = 15'], r: 'x = 8' },
      { p: 'Resuelve: 3x = 27', o: ['x = 9', 'x = 24', 'x = 30', 'x = 81'], r: 'x = 9' },
      { p: 'Resuelve: 2x - 5 = 11', o: ['x = 3', 'x = 6', 'x = 8', 'x = 16'], r: 'x = 8' },
      {
        p: 'Resuelve: 5x + 3 = 2x + 18',
        o: ['x = 3', 'x = 5', 'x = 7', 'x = 21'],
        r: 'x = 5',
      },
      {
        p: 'En la ecuación 4x - 1 = 7, ¿qué es 4x - 1?',
        o: ['El primer miembro', 'El segundo miembro', 'La incógnita', 'La solución'],
        r: 'El primer miembro',
      },
      {
        p: '¿Cuál de estas igualdades es una identidad (se cumple para todo x)?',
        o: ['x + 2 = 5', '2(x + 1) = 2x + 2', '3x = 12', 'x - 4 = 0'],
        r: '2(x + 1) = 2x + 2',
      },
    ],
  },
  {
    id: 'problemas-ecuaciones',
    nombre: 'Problemas con ecuaciones de primer grado',
    fuertes: [/aplicacion de (las )?ecuaciones/, /problemas (con|de) ecuaciones/],
    preguntas: [
      {
        p: 'El triple de un número menos 4 es 20. ¿Cuál es el número?',
        o: ['6', '8', '16', '24'],
        r: '8',
      },
      {
        p: 'La suma de dos números consecutivos es 41. ¿Cuál es el menor?',
        o: ['19', '20', '21', '22'],
        r: '20',
      },
      {
        p: 'Ana tiene el doble de edad que su hermano. Entre los dos suman 36 años. ¿Cuántos años tiene Ana?',
        o: ['12', '18', '24', '27'],
        r: '24',
      },
      {
        p: 'Un taxi cobra Bs 5 de base y Bs 3 por kilómetro. Se pagó Bs 26. ¿Cuántos km se recorrieron?',
        o: ['5', '7', '9', '10'],
        r: '7',
      },
      {
        p: 'El perímetro de un rectángulo es 30 cm y el largo mide 9 cm. ¿Cuánto mide el ancho?',
        o: ['3 cm', '6 cm', '12 cm', '21 cm'],
        r: '6 cm',
      },
      {
        p: 'En un corral hay gallinas y conejos: 10 cabezas y 32 patas. ¿Cuántos conejos hay?',
        o: ['4', '5', '6', '8'],
        r: '6',
      },
    ],
  },
  {
    id: 'triangulos',
    nombre: 'Triángulos, ángulos internos y triángulo rectángulo',
    fuertes: [
      /triangulos? y su clasificacion/,
      /angulos internos/,
      /triangulo rectangulo/,
      /pitagoras/,
    ],
    preguntas: [
      {
        p: 'Dos ángulos de un triángulo miden 45° y 75°. ¿Cuánto mide el tercero?',
        o: ['50°', '60°', '70°', '120°'],
        r: '60°',
      },
      {
        p: 'Los catetos de un triángulo rectángulo miden 6 cm y 8 cm. ¿Cuánto mide la hipotenusa?',
        o: ['10 cm', '12 cm', '14 cm', '48 cm'],
        r: '10 cm',
      },
      {
        p: 'En un triángulo rectángulo, el lado opuesto al ángulo recto se llama:',
        o: ['Cateto', 'Hipotenusa', 'Altura', 'Mediana'],
        r: 'Hipotenusa',
      },
      {
        p: 'La hipotenusa mide 13 cm y un cateto 5 cm. ¿Cuánto mide el otro cateto?',
        o: ['8 cm', '12 cm', '18 cm', '144 cm'],
        r: '12 cm',
      },
      {
        p: 'Un triángulo isósceles tiene dos ángulos de 70°. ¿Cuánto mide el ángulo desigual?',
        o: ['20°', '40°', '70°', '110°'],
        r: '40°',
      },
      {
        p: 'Una escalera de 5 m se apoya en una pared con su pie a 3 m de ella. ¿A qué altura llega?',
        o: ['2 m', '4 m', '6 m', '8 m'],
        r: '4 m',
      },
    ],
  },
  {
    id: 'cuerpos',
    nombre: 'Espacio tridimensional y cuerpos geométricos',
    fuertes: [/espacio tridimensional/, /cuerpos geometricos/],
    no: [/volumen/],
    preguntas: [
      {
        p: '¿Cuántas caras tiene un cubo?',
        o: ['4', '6', '8', '12'],
        r: '6',
      },
      {
        p: '¿Cuántas aristas tiene un cubo?',
        o: ['6', '8', '10', '12'],
        r: '12',
      },
      {
        p: '¿Cuál de estos cuerpos es redondo (no es poliedro)?',
        o: ['Prisma', 'Pirámide', 'Cilindro', 'Cubo'],
        r: 'Cilindro',
      },
      {
        p: 'Una pirámide de base cuadrada tiene:',
        o: ['4 caras', '5 caras', '6 caras', '8 caras'],
        r: '5 caras',
      },
      {
        p: 'En un poliedro, caras + vértices = aristas + 2. Un prisma triangular tiene 5 caras y 6 vértices. ¿Cuántas aristas tiene?',
        o: ['7', '9', '11', '13'],
        r: '9',
      },
      {
        p: '¿Qué forma tiene una lata de sardinas cilíndrica vista desde arriba?',
        o: ['Cuadrado', 'Rectángulo', 'Círculo', 'Triángulo'],
        r: 'Círculo',
      },
    ],
  },
  {
    id: 'areas-volumenes',
    nombre: 'Áreas y volúmenes de cuerpos geométricos',
    fuertes: [/volumen/, /areas y volumenes/],
    preguntas: [
      {
        p: '¿Cuál es el volumen de un cubo de 3 cm de arista?',
        o: ['9 cm³', '18 cm³', '27 cm³', '54 cm³'],
        r: '27 cm³',
      },
      {
        p: '¿Cuál es el volumen de una caja de 5 cm x 4 cm x 2 cm?',
        o: ['11 cm³', '20 cm³', '40 cm³', '80 cm³'],
        r: '40 cm³',
      },
      {
        p: '¿Cuál es el área total de un cubo de 2 cm de arista?',
        o: ['8 cm²', '12 cm²', '24 cm²', '16 cm²'],
        r: '24 cm²',
      },
      {
        p: 'Usando 3,14, ¿cuál es el volumen de un cilindro de radio 1 m y altura 2 m?',
        o: ['3,14 m³', '6,28 m³', '12,56 m³', '2 m³'],
        r: '6,28 m³',
      },
      {
        p: 'Un tanque mide 2 m x 1 m x 1 m. ¿Cuántos litros caben? (1 m³ = 1.000 litros)',
        o: ['200 litros', '1.000 litros', '2.000 litros', '4.000 litros'],
        r: '2.000 litros',
      },
      {
        p: 'El volumen de una pirámide es un tercio del volumen del prisma de igual base y altura. Si el prisma tiene 30 cm³, ¿cuánto tiene la pirámide?',
        o: ['10 cm³', '15 cm³', '27 cm³', '90 cm³'],
        r: '10 cm³',
      },
    ],
  },
]
