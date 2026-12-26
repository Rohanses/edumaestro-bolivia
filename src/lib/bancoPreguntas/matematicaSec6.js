/**
 * Banco de preguntas de Matemática 6.° de Secundaria, por tema.
 *
 * Mismas reglas que matematicaSec1.js. Los temas siguen los contenidos del 6.°
 * año de los Planes y Programas de Secundaria (RM 1040/2022): la recta y las
 * cónicas, la teoría de conjuntos y las nociones de cálculo. El tercer
 * trimestre es un repaso de los años anteriores con nombres generales
 * («Exponentes y radicales»); esos contenidos no traen preguntas de aquí.
 */

export const MATEMATICA_SEC_6 = [
  {
    id: 'recta',
    nombre: 'Ecuaciones de la recta y distancias',
    fuertes: [
      /ecuaciones de la recta/,
      /forma normal/,
      /distancia de un punto a una recta/,
      /rectas paralelas/,
    ],
    preguntas: [
      {
        p: '¿Cuál es la pendiente de la recta y = 3x - 5?',
        o: ['-5', '3', '5', '-3'],
        r: '3',
      },
      {
        p: '¿Qué recta pasa por (0, 2) y tiene pendiente 4?',
        o: ['y = 2x + 4', 'y = 4x + 2', 'y = 4x - 2', 'y = 2x - 4'],
        r: 'y = 4x + 2',
      },
      {
        p: '¿Qué recta pasa por (1, 1) y (3, 5)?',
        o: ['y = 2x - 1', 'y = 2x + 1', 'y = x', 'y = 4x - 3'],
        r: 'y = 2x - 1',
      },
      {
        p: '¿Cuál es la distancia del punto (0, 0) a la recta 3x + 4y - 10 = 0?',
        o: ['1', '2', '5', '10'],
        r: '2',
      },
      {
        p: 'La recta 2x - y + 3 = 0 escrita como y = mx + b es:',
        o: ['y = 2x + 3', 'y = -2x + 3', 'y = 2x - 3', 'y = x/2 + 3'],
        r: 'y = 2x + 3',
      },
      {
        p: '¿Dónde corta al eje X la recta y = 2x - 6?',
        o: ['En (0, -6)', 'En (3, 0)', 'En (-3, 0)', 'En (6, 0)'],
        r: 'En (3, 0)',
      },
    ],
  },
  {
    id: 'circunferencia',
    nombre: 'La circunferencia',
    fuertes: [/circunferencia/, /eje radical/],
    preguntas: [
      {
        p: '¿Cuál es el centro de (x - 2)² + (y + 3)² = 16?',
        o: ['(2, 3)', '(2, -3)', '(-2, 3)', '(-2, -3)'],
        r: '(2, -3)',
      },
      {
        p: '¿Cuál es el radio de (x - 2)² + (y + 3)² = 16?',
        o: ['2', '3', '4', '16'],
        r: '4',
      },
      {
        p: '¿Cuál es la ecuación de la circunferencia de centro (0, 0) y radio 5?',
        o: ['x² + y² = 5', 'x² + y² = 25', 'x² + y² = 10', '(x - 5)² + y² = 0'],
        r: 'x² + y² = 25',
      },
      {
        p: 'En x² + y² - 6x + 8y = 0, ¿cuál es el centro?',
        o: ['(3, -4)', '(-3, 4)', '(6, -8)', '(3, 4)'],
        r: '(3, -4)',
      },
      {
        p: '¿El punto (3, 4) está sobre la circunferencia x² + y² = 25?',
        o: ['Sí', 'No, está adentro', 'No, está afuera', 'No se puede saber'],
        r: 'Sí',
      },
      {
        p: 'La tangente a una circunferencia en un punto es perpendicular:',
        o: ['Al diámetro horizontal', 'Al radio en ese punto', 'Al eje X', 'A otra tangente'],
        r: 'Al radio en ese punto',
      },
    ],
  },
  {
    id: 'parabola',
    nombre: 'La parábola',
    fuertes: [/parabola/],
    preguntas: [
      {
        p: 'La parábola x² = 8y tiene su vértice en:',
        o: ['(0, 0)', '(0, 2)', '(2, 0)', '(0, 8)'],
        r: '(0, 0)',
      },
      {
        p: 'En x² = 4py, si x² = 8y, ¿cuánto vale p?',
        o: ['1', '2', '4', '8'],
        r: '2',
      },
      {
        p: '¿Dónde está el foco de x² = 8y?',
        o: ['(0, 2)', '(2, 0)', '(0, 8)', '(0, -2)'],
        r: '(0, 2)',
      },
      {
        p: 'La parábola y² = -12x se abre hacia:',
        o: ['Arriba', 'Abajo', 'La derecha', 'La izquierda'],
        r: 'La izquierda',
      },
      {
        p: 'Todo punto de una parábola está a la misma distancia:',
        o: [
          'Del centro y del vértice',
          'Del foco y de la directriz',
          'De los dos focos',
          'Del eje X y del eje Y',
        ],
        r: 'Del foco y de la directriz',
      },
      {
        p: 'Una antena parabólica concentra la señal en:',
        o: ['El vértice', 'El foco', 'La directriz', 'El eje'],
        r: 'El foco',
      },
    ],
  },
  {
    id: 'elipse-hiperbola',
    nombre: 'Elipse e hipérbola',
    fuertes: [/elipse/, /hiperbola/],
    preguntas: [
      {
        p: 'En la elipse x²/25 + y²/9 = 1, ¿cuánto mide el semieje mayor?',
        o: ['3', '5', '9', '25'],
        r: '5',
      },
      {
        p: 'En la elipse x²/25 + y²/9 = 1, ¿a qué distancia del centro están los focos?',
        o: ['3', '4', '5', '16'],
        r: '4',
      },
      {
        p: 'En una elipse, la suma de las distancias de cualquier punto a los dos focos es:',
        o: ['Variable', 'Constante', 'Cero', 'Igual al semieje menor'],
        r: 'Constante',
      },
      {
        p: 'En una hipérbola, ¿qué es constante para cualquier punto?',
        o: [
          'La suma de distancias a los focos',
          'La diferencia de distancias a los focos',
          'La distancia al centro',
          'La distancia a la directriz',
        ],
        r: 'La diferencia de distancias a los focos',
      },
      {
        p: '¿Qué ecuación es una hipérbola?',
        o: ['x²/4 + y²/9 = 1', 'x²/4 - y²/9 = 1', 'x² + y² = 9', 'y = x²'],
        r: 'x²/4 - y²/9 = 1',
      },
      {
        p: 'Las órbitas de los planetas alrededor del Sol tienen forma de:',
        o: ['Circunferencia exacta', 'Elipse', 'Parábola', 'Hipérbola'],
        r: 'Elipse',
      },
    ],
  },
  {
    id: 'conjuntos',
    nombre: 'Teoría de conjuntos',
    fuertes: [
      /conjunto, elemento/,
      /conjuntos? numericos/,
      /determinacion de un conjunto/,
      /diagramas de venn/,
      /conjuntos especiales/,
      /entre conjuntos/,
      /operaciones con conjuntos/,
      /cardinalidad/,
      /teoria de conjuntos/,
      /agrupamiento de elementos/,
    ],
    preguntas: [
      {
        p: 'Si A = {1, 2, 3} y B = {3, 4}, ¿cuál es la unión de A y B?',
        o: ['{3}', '{1, 2}', '{1, 2, 3, 4}', '{1, 2, 3, 3, 4}'],
        r: '{1, 2, 3, 4}',
      },
      {
        p: 'Si A = {1, 2, 3} y B = {3, 4}, ¿cuál es la intersección de A y B?',
        o: ['{3}', '{1, 2}', '{4}', 'El conjunto vacío'],
        r: '{3}',
      },
      {
        p: 'Si A = {1, 2, 3} y B = {3, 4}, ¿cuál es A - B?',
        o: ['{3}', '{1, 2}', '{4}', '{1, 2, 4}'],
        r: '{1, 2}',
      },
      {
        p: 'En un curso de 30, 18 juegan fútbol, 15 juegan vóley y 6 juegan los dos. ¿Cuántos no juegan ninguno?',
        o: ['0', '3', '6', '9'],
        r: '3',
      },
      {
        p: 'El conjunto {x / x es un número par entre 1 y 9} por extensión es:',
        o: ['{1, 3, 5, 7, 9}', '{2, 4, 6, 8}', '{2, 4, 6, 8, 10}', '{0, 2, 4, 6, 8}'],
        r: '{2, 4, 6, 8}',
      },
      {
        p: 'Un conjunto con un solo elemento se llama:',
        o: ['Vacío', 'Unitario', 'Universal', 'Infinito'],
        r: 'Unitario',
      },
    ],
  },
  {
    id: 'limites',
    nombre: 'Límites',
    fuertes: [/limites/, /analisis de funciones reales/],
    preguntas: [
      {
        p: '¿Cuál es el límite de 3x + 2 cuando x tiende a 4?',
        o: ['12', '14', '6', '4'],
        r: '14',
      },
      {
        p: '¿Cuál es el límite de (x² - 1)/(x - 1) cuando x tiende a 1?',
        o: ['0', '1', '2', 'No existe'],
        r: '2',
      },
      {
        p: '¿Cuál es el límite de 1/x cuando x tiende a infinito?',
        o: ['0', '1', 'Infinito', '-1'],
        r: '0',
      },
      {
        p: '¿Cuál es el límite de (2x² + 1)/(x²) cuando x tiende a infinito?',
        o: ['0', '1', '2', 'Infinito'],
        r: '2',
      },
      {
        p: '¿Cuál es el dominio de f(x) = 1/(x - 3)?',
        o: ['Todos los reales', 'Los reales menos 3', 'x > 3', 'x < 3'],
        r: 'Los reales menos 3',
      },
      {
        p: 'Al sustituir y obtener 0/0 en un límite, hay que:',
        o: [
          'Decir que el límite es 0',
          'Simplificar o factorizar la expresión',
          'Decir que no existe',
          'Cambiar el valor de x',
        ],
        r: 'Simplificar o factorizar la expresión',
      },
    ],
  },
  {
    id: 'derivadas',
    nombre: 'Derivadas',
    fuertes: [/derivada/],
    preguntas: [
      { p: '¿Cuál es la derivada de x³?', o: ['x²', '3x²', '3x³', 'x^4/4'], r: '3x²' },
      { p: '¿Cuál es la derivada de 5x + 7?', o: ['5', '7', '5x', '12'], r: '5' },
      {
        p: '¿Cuál es la derivada de una constante?',
        o: ['0', '1', 'La misma constante', 'x'],
        r: '0',
      },
      {
        p: '¿Cuál es la derivada de 2x² - 3x + 1?',
        o: ['4x - 3', '2x - 3', '4x² - 3', '4x + 1'],
        r: '4x - 3',
      },
      {
        p: 'La derivada de una función en un punto representa:',
        o: [
          'El área bajo la curva',
          'La pendiente de la recta tangente',
          'El valor máximo',
          'El punto de corte con el eje Y',
        ],
        r: 'La pendiente de la recta tangente',
      },
      {
        p: 'La posición de un móvil es s = t² (en metros). ¿Cuál es su velocidad cuando t = 3 s?',
        o: ['3 m/s', '6 m/s', '9 m/s', '2 m/s'],
        r: '6 m/s',
      },
    ],
  },
  {
    id: 'integrales',
    nombre: 'Integrales',
    fuertes: [/integral/],
    preguntas: [
      {
        p: '¿Cuál es la integral de 2x?',
        o: ['x² + C', '2x² + C', '2 + C', 'x + C'],
        r: 'x² + C',
      },
      { p: '¿Cuál es la integral de 5?', o: ['5x + C', '5 + C', '0', 'x/5 + C'], r: '5x + C' },
      {
        p: '¿Cuál es la integral de x²?',
        o: ['2x + C', 'x³ + C', 'x³/3 + C', 'x²/2 + C'],
        r: 'x³/3 + C',
      },
      {
        p: '¿Cuánto es la integral de 2x entre 0 y 3?',
        o: ['3', '6', '9', '18'],
        r: '9',
      },
      {
        p: 'La integral definida de una función positiva entre a y b representa:',
        o: [
          'La pendiente de la curva',
          'El área bajo la curva entre a y b',
          'El valor máximo',
          'La derivada',
        ],
        r: 'El área bajo la curva entre a y b',
      },
      {
        p: 'Integrar es la operación inversa de:',
        o: ['Multiplicar', 'Derivar', 'Factorizar', 'Elevar al cuadrado'],
        r: 'Derivar',
      },
    ],
  },
]
