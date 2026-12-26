/**
 * Banco de preguntas de Matemática 5.° de Primaria, por tema.
 *
 * Mismas reglas que matematica4.js: cada tema se reconoce por las palabras del
 * contenido (oficial, de la ampliación o el que el maestro escribió), sin
 * dibujos y con notación boliviana (punto de miles, coma decimal). Los temas
 * siguen los contenidos de 5.° año de los Planes y Programas de Primaria
 * (RM 1040/2022): divisibilidad, fracciones, decimales, cuadriláteros, plano
 * cartesiano, razones y regla de tres, medidas de superficie y volumen,
 * potencias y gráficos.
 */

export const MATEMATICA_5 = [
  {
    id: 'numeros-grandes',
    nombre: 'Números naturales de hasta 9 cifras',
    fuertes: [
      /millon/,
      /valor posicional/,
      /lectura y escritura de numeros/,
      /nueve cifras|9 cifras/,
    ],
    debiles: [/numeros naturales/],
    no: [/fracci/, /decimal/],
    preguntas: [
      {
        p: '¿Cómo se escribe «dos millones trescientos mil cuarenta»?',
        o: ['2.300.040', '2.030.040', '2.300.400', '230.040'],
        r: '2.300.040',
      },
      {
        p: 'En 4.725.316, ¿cuánto vale la cifra 7?',
        o: ['7.000', '70.000', '700.000', '7.000.000'],
        r: '700.000',
      },
      {
        p: '¿Cuál es el sucesor de 1.999.999?',
        o: ['1.999.998', '2.000.000', '2.000.001', '1.000.000'],
        r: '2.000.000',
      },
      {
        p: '¿Cuál número es el mayor?',
        o: ['987.654', '1.002.003', '999.999', '1.000.300'],
        r: '1.002.003',
      },
      {
        p: 'Redondeado a la unidad de mil, 34.682 es:',
        o: ['34.000', '34.600', '35.000', '30.000'],
        r: '35.000',
      },
      {
        p: '¿Cuántas unidades de mil hay en un millón?',
        o: ['10', '100', '1.000', '10.000'],
        r: '1.000',
      },
    ],
  },
  {
    id: 'multiplos-divisores',
    nombre: 'Múltiplos, divisores, primos y compuestos',
    fuertes: [/multiplo/, /divisor/, /primos?\b/, /compuestos?/, /divisibilidad/],
    no: [/comun multiplo|mcm|comun divisor|mcd|factorial/],
    preguntas: [
      { p: '¿Cuál de estos números es primo?', o: ['9', '15', '17', '21'], r: '17' },
      { p: '¿Cuál es múltiplo de 6?', o: ['26', '32', '42', '50'], r: '42' },
      { p: '¿Cuántos divisores tiene el 12?', o: ['4', '5', '6', '12'], r: '6' },
      {
        p: 'Un número es divisible entre 3 cuando:',
        o: ['Termina en 3', 'La suma de sus cifras es múltiplo de 3', 'Es par', 'Termina en 0 o 5'],
        r: 'La suma de sus cifras es múltiplo de 3',
      },
      { p: '¿Qué número es divisible entre 5?', o: ['152', '253', '345', '514'], r: '345' },
      { p: '¿Cuál de estos números es compuesto?', o: ['2', '13', '19', '27'], r: '27' },
    ],
  },
  {
    id: 'mcm-mcd',
    nombre: 'Descomposición factorial, mcm y mcd',
    fuertes: [
      /comun multiplo/,
      /comun divisor/,
      /\bmcm\b/,
      /\bmcd\b/,
      /factorial/,
      /factores primos/,
    ],
    preguntas: [
      { p: '¿Cuál es el mínimo común múltiplo de 4 y 6?', o: ['2', '10', '12', '24'], r: '12' },
      { p: '¿Cuál es el máximo común divisor de 18 y 24?', o: ['2', '3', '6', '12'], r: '6' },
      {
        p: 'La descomposición en factores primos de 36 es:',
        o: ['4 x 9', '2² x 3²', '6 x 6', '2 x 18'],
        r: '2² x 3²',
      },
      {
        p: 'Un bus sale cada 10 minutos y otro cada 15. Si salen juntos a las 8:00, ¿a qué hora vuelven a salir juntos?',
        o: ['8:15', '8:25', '8:30', '9:00'],
        r: '8:30',
      },
      {
        p: 'Se quieren cortar dos cintas de 12 m y 20 m en trozos iguales lo más largos posible. ¿Cuánto mide cada trozo?',
        o: ['2 m', '4 m', '6 m', '8 m'],
        r: '4 m',
      },
      { p: '¿Cuál es el mcm de 3 y 5?', o: ['8', '15', '30', '1'], r: '15' },
    ],
  },
  {
    id: 'fracciones',
    nombre: 'Fracciones equivalentes, simplificación y comparación',
    fuertes: [
      /fracciones? equivalentes/,
      /simplificacion/,
      /amplificacion/,
      /fracciones? (homogeneas|heterogeneas|mixtas)/,
      /numero mixto/,
    ],
    debiles: [/fracci/],
    // «Adición de fracciones heterogéneas» es de operaciones, no de comparar.
    no: [
      /(adicion|sustraccion|suma|resta|multiplicacion|division|operaciones) (y [a-z]+ )?(de|con) fracciones/,
    ],
    preguntas: [
      { p: '¿Qué fracción es equivalente a 2/3?', o: ['3/4', '4/6', '2/6', '3/2'], r: '4/6' },
      { p: 'Simplificada al máximo, 12/18 es:', o: ['6/9', '4/6', '2/3', '3/2'], r: '2/3' },
      { p: '¿Cuál fracción es mayor?', o: ['1/2', '3/8', '5/8', '1/4'], r: '5/8' },
      { p: 'El número mixto 2 1/4 como fracción es:', o: ['3/4', '9/4', '7/4', '6/4'], r: '9/4' },
      {
        p: '¿Cuáles son fracciones homogéneas?',
        o: ['1/3 y 1/4', '2/5 y 3/5', '1/2 y 2/3', '3/4 y 4/3'],
        r: '2/5 y 3/5',
      },
      { p: 'Amplificar 3/5 por 2 da:', o: ['6/10', '5/7', '3/10', '6/5'], r: '6/10' },
    ],
  },
  {
    id: 'operaciones-fracciones',
    nombre: 'Adición, sustracción, multiplicación y división de fracciones',
    fuertes: [
      /(adicion|sustraccion|suma|resta|multiplicacion|division|operaciones) (y [a-z]+ )?(de|con) fracciones/,
      /fracciones.*(adicion|sustraccion|multiplicacion|division)/,
    ],
    preguntas: [
      { p: '¿Cuánto es 2/7 + 3/7?', o: ['5/14', '5/7', '6/7', '1/7'], r: '5/7' },
      { p: '¿Cuánto es 1/2 + 1/3?', o: ['2/5', '1/5', '5/6', '2/6'], r: '5/6' },
      { p: '¿Cuánto es 3/4 - 1/4?', o: ['1/2', '2/8', '1/4', '1'], r: '1/2' },
      { p: '¿Cuánto es 2/3 x 3/5?', o: ['6/8', '2/5', '5/15', '9/10'], r: '2/5' },
      { p: '¿Cuánto es 1/2 ÷ 1/4?', o: ['1/8', '2', '1/6', '4'], r: '2' },
      {
        p: 'Ana comió 1/4 de una torta y Luis 2/4. ¿Qué parte comieron entre los dos?',
        o: ['3/8', '3/4', '2/4', '1/2'],
        r: '3/4',
      },
    ],
  },
  {
    id: 'decimales',
    nombre: 'Números decimales y sus operaciones',
    fuertes: [/decimal/],
    preguntas: [
      {
        p: '¿Cómo se escribe «tres enteros y veinticinco centésimos»?',
        o: ['3,025', '3,25', '32,5', '3,5'],
        r: '3,25',
      },
      { p: '¿Cuánto es 4,5 + 2,35?', o: ['6,85', '6,4', '7,85', '6,40'], r: '6,85' },
      { p: '¿Cuánto es 10 - 3,6?', o: ['7,4', '6,4', '7,6', '6,6'], r: '6,4' },
      { p: '¿Cuánto es 2,5 x 4?', o: ['8', '10', '6,5', '100'], r: '10' },
      { p: '¿Cuál número es mayor?', o: ['0,8', '0,75', '0,09', '0,705'], r: '0,8' },
      {
        p: 'Un cuaderno cuesta Bs 7,50. ¿Cuánto cuestan 3 cuadernos?',
        o: ['Bs 21,50', 'Bs 22,50', 'Bs 21,00', 'Bs 24,50'],
        r: 'Bs 22,50',
      },
    ],
  },
  {
    id: 'cuadrilateros',
    nombre: 'Paralelogramos y cuadriláteros: clasificación, perímetro y área',
    fuertes: [/paralelogramo/, /cuadrilatero/, /figuras planas/, /perimetro/, /\barea/],
    no: [/volumen/, /superficie y volumen/],
    preguntas: [
      {
        p: '¿Cuál de estas figuras es un paralelogramo?',
        o: ['Trapecio', 'Rombo', 'Triángulo', 'Pentágono'],
        r: 'Rombo',
      },
      {
        p: '¿Cuál es el perímetro de un rectángulo de 8 cm de largo y 3 cm de ancho?',
        o: ['11 cm', '22 cm', '24 cm', '16 cm'],
        r: '22 cm',
      },
      {
        p: '¿Cuál es el área de un cuadrado de 5 cm de lado?',
        o: ['10 cm²', '20 cm²', '25 cm²', '15 cm²'],
        r: '25 cm²',
      },
      {
        p: 'Un cuadrilátero con sólo un par de lados paralelos es un:',
        o: ['Rectángulo', 'Rombo', 'Trapecio', 'Cuadrado'],
        r: 'Trapecio',
      },
      {
        p: '¿Cuál es el área de un rectángulo de 6 m por 4 m?',
        o: ['10 m²', '20 m²', '24 m²', '48 m²'],
        r: '24 m²',
      },
      { p: '¿Cuántos lados tiene un cuadrilátero?', o: ['3', '4', '5', '6'], r: '4' },
    ],
  },
  {
    id: 'paralelismo',
    nombre: 'Rectas paralelas, perpendiculares y secantes',
    fuertes: [/paralelismo/, /perpendicular/, /interseccion/, /rectas paralelas/, /secantes/],
    preguntas: [
      {
        p: 'Dos rectas que nunca se cortan son:',
        o: ['Perpendiculares', 'Paralelas', 'Secantes', 'Oblicuas'],
        r: 'Paralelas',
      },
      {
        p: 'Dos rectas perpendiculares forman un ángulo de:',
        o: ['45°', '90°', '180°', '60°'],
        r: '90°',
      },
      {
        p: 'En un rectángulo, los lados que se tocan son:',
        o: ['Paralelos', 'Perpendiculares', 'Iguales siempre', 'Curvos'],
        r: 'Perpendiculares',
      },
      {
        p: 'Las vías de un tren son un ejemplo de rectas:',
        o: ['Paralelas', 'Perpendiculares', 'Secantes', 'Curvas'],
        r: 'Paralelas',
      },
      {
        p: 'Dos rectas que se cortan en un punto son:',
        o: ['Paralelas', 'Secantes', 'Iguales', 'Horizontales'],
        r: 'Secantes',
      },
      {
        p: 'En un cubo, ¿cuántas aristas son paralelas a una arista dada (sin contarla)?',
        o: ['1', '2', '3', '4'],
        r: '3',
      },
    ],
  },
  {
    id: 'plano-cartesiano',
    nombre: 'Puntos y figuras en el plano cartesiano',
    fuertes: [/plano cartesiano/, /coordenadas/, /par ordenado/],
    preguntas: [
      {
        p: 'En el punto (3, 5), el 3 indica:',
        o: [
          'La posición vertical',
          'La posición horizontal',
          'La distancia al origen',
          'El cuadrante',
        ],
        r: 'La posición horizontal',
      },
      {
        p: '¿Cuál es el punto de origen del plano cartesiano?',
        o: ['(1, 1)', '(0, 0)', '(0, 1)', '(1, 0)'],
        r: '(0, 0)',
      },
      { p: 'El eje horizontal se llama eje:', o: ['Y', 'X', 'Z', 'Origen'], r: 'X' },
      {
        p: 'Desde (2, 1) avanzo 3 a la derecha. ¿A qué punto llego?',
        o: ['(5, 1)', '(2, 4)', '(5, 4)', '(3, 1)'],
        r: '(5, 1)',
      },
      {
        p: '¿Qué punto está sobre el eje Y?',
        o: ['(4, 0)', '(0, 4)', '(4, 4)', '(1, 2)'],
        r: '(0, 4)',
      },
      {
        p: 'Los puntos (1, 1), (4, 1), (4, 3) y (1, 3) forman un:',
        o: ['Triángulo', 'Rectángulo', 'Círculo', 'Pentágono'],
        r: 'Rectángulo',
      },
    ],
  },
  {
    id: 'razones-regla-de-tres',
    nombre: 'Razones, proporciones y regla de tres simple',
    fuertes: [/razon/, /proporcion/, /reglas? de tres/],
    preguntas: [
      {
        p: 'En un curso hay 12 niñas y 8 niños. ¿Cuál es la razón de niñas a niños?',
        o: ['8/12', '3/2', '2/3', '12/20'],
        r: '3/2',
      },
      {
        p: '¿Cuál es una proporción?',
        o: ['2/3 = 4/6', '2/3 = 3/4', '1/2 = 2/3', '3/5 = 5/3'],
        r: '2/3 = 4/6',
      },
      {
        p: 'Si 3 panes cuestan Bs 1,50, ¿cuánto cuestan 6 panes?',
        o: ['Bs 2', 'Bs 3', 'Bs 4,50', 'Bs 6'],
        r: 'Bs 3',
      },
      { p: 'En 2/5 = x/10, ¿cuánto vale x?', o: ['2', '4', '5', '8'], r: '4' },
      {
        p: 'Si 4 kg de papa cuestan Bs 12, ¿cuánto cuestan 10 kg?',
        o: ['Bs 24', 'Bs 30', 'Bs 40', 'Bs 48'],
        r: 'Bs 30',
      },
      {
        p: 'Un auto recorre 120 km en 2 horas. A la misma velocidad, ¿cuánto recorre en 5 horas?',
        o: ['240 km', '300 km', '360 km', '600 km'],
        r: '300 km',
      },
    ],
  },
  {
    id: 'medidas-superficie-volumen',
    nombre: 'Medidas de superficie y volumen',
    fuertes: [
      /metro cuadrado/,
      /metro cubico/,
      /medidas de (superficie|volumen)/,
      /superficie y volumen/,
      /sistema internacional de medidas/,
    ],
    preguntas: [
      {
        p: '¿Cuántos centímetros cuadrados hay en 1 metro cuadrado?',
        o: ['100', '1.000', '10.000', '1.000.000'],
        r: '10.000',
      },
      {
        p: '¿Cuántos decímetros cúbicos hay en 1 metro cúbico?',
        o: ['10', '100', '1.000', '10.000'],
        r: '1.000',
      },
      {
        p: '1 decímetro cúbico de agua equivale a:',
        o: ['1 mililitro', '1 litro', '10 litros', '100 litros'],
        r: '1 litro',
      },
      {
        p: '¿Qué unidad usarías para medir el terreno de una casa?',
        o: ['Metro cuadrado', 'Litro', 'Kilogramo', 'Metro cúbico'],
        r: 'Metro cuadrado',
      },
      { p: '3 m² son:', o: ['30 dm²', '300 dm²', '3.000 dm²', '30.000 dm²'], r: '300 dm²' },
      {
        p: 'El volumen de una caja de 2 m x 3 m x 1 m es:',
        o: ['6 m³', '5 m³', '6 m²', '12 m³'],
        r: '6 m³',
      },
    ],
  },
  {
    id: 'potencias',
    nombre: 'Potencias: términos y potencias de base 10',
    fuertes: [/potencia/],
    preguntas: [
      {
        p: 'En 5³, el número 5 se llama:',
        o: ['Exponente', 'Base', 'Potencia', 'Factor común'],
        r: 'Base',
      },
      { p: '¿Cuánto es 2³?', o: ['6', '8', '9', '5'], r: '8' },
      { p: '¿Cuánto es 10³?', o: ['30', '100', '1.000', '10.000'], r: '1.000' },
      { p: '¿Cuánto es 4²?', o: ['8', '16', '6', '42'], r: '16' },
      { p: '3 x 3 x 3 x 3 escrito como potencia es:', o: ['3 x 4', '4³', '3^4', '12'], r: '3^4' },
      {
        p: '7.000 escrito con potencia de base 10 es:',
        o: ['7 x 10²', '7 x 10³', '70 x 10³', '7 x 10^4'],
        r: '7 x 10³',
      },
    ],
  },
  {
    id: 'graficos',
    nombre: 'Pictogramas y gráficos de barras',
    fuertes: [/pictograma/, /grafico/, /estadistica/, /tablas? de (datos|frecuencia)/],
    preguntas: [
      {
        p: 'En un pictograma cada dibujo vale 5 estudiantes. Si hay 4 dibujos, ¿cuántos estudiantes son?',
        o: ['4', '9', '20', '45'],
        r: '20',
      },
      {
        p: 'En un gráfico de barras, la barra más alta muestra:',
        o: ['El dato menor', 'El dato mayor', 'El total', 'El promedio'],
        r: 'El dato mayor',
      },
      {
        p: 'Si la barra de «fútbol» llega a 12 y la de «vóley» a 8, ¿cuántos más prefieren fútbol?',
        o: ['4', '8', '12', '20'],
        r: '4',
      },
      {
        p: '¿Qué se escribe en el eje vertical de un gráfico de barras?',
        o: ['Los nombres de las categorías', 'Las cantidades', 'El título', 'Nada'],
        r: 'Las cantidades',
      },
      {
        p: 'Se preguntó a 30 estudiantes: 10 eligieron rojo, 15 azul y el resto verde. ¿Cuántos eligieron verde?',
        o: ['5', '10', '15', '25'],
        r: '5',
      },
      {
        p: 'Un pictograma usa:',
        o: ['Dibujos o símbolos', 'Sólo números', 'Fracciones', 'Ángulos'],
        r: 'Dibujos o símbolos',
      },
    ],
  },
]
