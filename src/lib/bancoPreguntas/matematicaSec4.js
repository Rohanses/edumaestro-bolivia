/**
 * Banco de preguntas de Matemática 4.° de Secundaria, por tema.
 *
 * Mismas reglas que matematicaSec1.js. Los temas siguen los contenidos del 4.°
 * año de los Planes y Programas de Secundaria (RM 1040/2022): sistemas de
 * ecuaciones, números complejos, función y ecuación cuadrática, inecuaciones,
 * logaritmos y exponenciales, sucesiones, matemática financiera y lógica.
 * Exponentes mayores que 3 con «^» y la unidad imaginaria como «i».
 * Sin «≤», «≥» ni subíndices, que la hoja no imprime: se escriben con palabras.
 */

export const MATEMATICA_SEC_4 = [
  {
    id: 'sistemas',
    nombre: 'Sistemas de ecuaciones',
    fuertes: [/sistemas? de ecuaciones de (primer|segundo) grado/],
    preguntas: [
      {
        p: 'Resuelve: x + y = 10 ; x - y = 4',
        o: ['x = 7, y = 3', 'x = 6, y = 4', 'x = 3, y = 7', 'x = 5, y = 5'],
        r: 'x = 7, y = 3',
      },
      {
        p: 'Resuelve: 2x + y = 11 ; x = 4',
        o: ['y = 3', 'y = 4', 'y = 7', 'y = 15'],
        r: 'y = 3',
      },
      {
        p: 'Resuelve: 3x + 2y = 12 ; x + 2y = 8',
        o: ['x = 2, y = 3', 'x = 4, y = 0', 'x = 3, y = 2', 'x = 1, y = 4'],
        r: 'x = 2, y = 3',
      },
      {
        p: 'En una tienda, 2 cuadernos y 1 lapicero cuestan Bs 17, y 1 cuaderno y 1 lapicero cuestan Bs 10. ¿Cuánto cuesta un cuaderno?',
        o: ['Bs 3', 'Bs 5', 'Bs 7', 'Bs 8'],
        r: 'Bs 7',
      },
      {
        p: '¿Qué método despeja una incógnita en una ecuación y la reemplaza en la otra?',
        o: ['Igualación', 'Sustitución', 'Reducción', 'Gráfico'],
        r: 'Sustitución',
      },
      {
        p: 'Si las dos rectas de un sistema son paralelas, el sistema:',
        o: [
          'Tiene una solución',
          'Tiene dos soluciones',
          'No tiene solución',
          'Tiene la solución (0, 0)',
        ],
        r: 'No tiene solución',
      },
    ],
  },
  {
    id: 'complejos',
    nombre: 'Números complejos',
    fuertes: [/numeros complejos/, /unidad imaginaria/, /imaginari/],
    preguntas: [
      { p: '¿Cuánto es i²?', o: ['1', '-1', 'i', '-i'], r: '-1' },
      { p: '¿Cuánto es i³?', o: ['1', '-1', 'i', '-i'], r: '-i' },
      {
        p: '¿Cuánto es (3 + 2i) + (1 - 5i)?',
        o: ['4 - 3i', '4 + 7i', '2 - 3i', '4 + 3i'],
        r: '4 - 3i',
      },
      { p: '¿Cuánto es (2 + i)(2 - i)?', o: ['3', '4', '5', '4 - i'], r: '5' },
      {
        p: 'En el número complejo 5 - 4i, ¿cuál es la parte imaginaria?',
        o: ['5', '-4', '4i', '-4i'],
        r: '-4',
      },
      {
        p: '¿Cuál es el conjugado de 7 + 3i?',
        o: ['-7 + 3i', '7 - 3i', '-7 - 3i', '3 + 7i'],
        r: '7 - 3i',
      },
    ],
  },
  {
    id: 'cuadratica',
    nombre: 'Función y ecuación cuadrática',
    fuertes: [/cuadratica/, /discriminante/, /raices de una ecuacion/],
    no: [/inecuacion/],
    preguntas: [
      {
        p: '¿Qué forma tiene la gráfica de y = x² - 4?',
        o: ['Una recta', 'Una parábola', 'Una circunferencia', 'Una hipérbola'],
        r: 'Una parábola',
      },
      {
        p: 'La parábola y = -2x² + 3 se abre hacia:',
        o: ['Arriba', 'Abajo', 'La derecha', 'La izquierda'],
        r: 'Abajo',
      },
      {
        p: '¿Cuál es el vértice de y = x² - 6x + 5?',
        o: ['(3, -4)', '(-3, 4)', '(6, 5)', '(3, 4)'],
        r: '(3, -4)',
      },
      {
        p: 'En x² - 7x + 10 = 0, ¿cuánto suman las dos raíces?',
        o: ['-7', '7', '10', '-10'],
        r: '7',
      },
      {
        p: '¿Cuánto vale el discriminante de x² + 4x + 4 = 0?',
        o: ['0', '4', '8', '32'],
        r: '0',
      },
      {
        p: '¿Dónde corta al eje Y la parábola y = x² + 3x - 2?',
        o: ['En (0, -2)', 'En (0, 3)', 'En (-2, 0)', 'En (0, 1)'],
        r: 'En (0, -2)',
      },
    ],
  },
  {
    id: 'inecuaciones',
    nombre: 'Desigualdades, intervalos e inecuaciones',
    fuertes: [/inecuacion/, /desigualdad/, /intervalo/],
    preguntas: [
      { p: 'Resuelve: 2x - 3 > 7', o: ['x > 2', 'x > 5', 'x < 5', 'x > 10'], r: 'x > 5' },
      {
        p: 'Resuelve: -3x es menor o igual que 12',
        o: [
          'x menor o igual que -4',
          'x mayor o igual que -4',
          'x menor o igual que 4',
          'x mayor o igual que 4',
        ],
        r: 'x mayor o igual que -4',
      },
      {
        p: '¿Qué intervalo representa a los números mayores o iguales que 2 y menores que 5?',
        o: ['(2, 5)', '[2, 5]', '[2, 5)', '(2, 5]'],
        r: '[2, 5)',
      },
      {
        p: 'Resuelve: |x| < 3',
        o: ['x < 3', '-3 < x < 3', 'x > -3', 'x < -3 o x > 3'],
        r: '-3 < x < 3',
      },
      {
        p: 'Resuelve: x² - 9 < 0',
        o: ['x < 3', 'x > 3', '-3 < x < 3', 'x < -3 o x > 3'],
        r: '-3 < x < 3',
      },
      {
        p: 'Al multiplicar los dos lados de una desigualdad por un número negativo:',
        o: [
          'Queda igual',
          'Se invierte el sentido',
          'Se vuelve igualdad',
          'Se elimina la incógnita',
        ],
        r: 'Se invierte el sentido',
      },
    ],
  },
  {
    id: 'logaritmos',
    nombre: 'Logaritmos',
    fuertes: [/logaritm/],
    preguntas: [
      { p: '¿Cuánto es el logaritmo en base 2 de 8?', o: ['2', '3', '4', '16'], r: '3' },
      { p: '¿Cuánto es el logaritmo en base 10 de 1.000?', o: ['2', '3', '10', '100'], r: '3' },
      {
        p: '¿Cuánto es el logaritmo de 1 en cualquier base?',
        o: ['0', '1', 'La base', 'No existe'],
        r: '0',
      },
      {
        p: 'log(a · b) es igual a:',
        o: ['log a · log b', 'log a + log b', 'log a - log b', 'b · log a'],
        r: 'log a + log b',
      },
      {
        p: 'log(a^n) es igual a:',
        o: ['n + log a', 'log a / n', 'n · log a', '(log a)^n'],
        r: 'n · log a',
      },
      {
        p: 'Resuelve: logaritmo en base 3 de x = 4',
        o: ['x = 12', 'x = 64', 'x = 81', 'x = 7'],
        r: 'x = 81',
      },
    ],
  },
  {
    id: 'exponencial',
    nombre: 'Función y ecuaciones exponenciales',
    fuertes: [/exponencial/, /propiedades de los exponentes/],
    preguntas: [
      { p: 'Resuelve: 2^x = 32', o: ['x = 4', 'x = 5', 'x = 6', 'x = 16'], r: 'x = 5' },
      { p: 'Resuelve: 3^(x + 1) = 27', o: ['x = 1', 'x = 2', 'x = 3', 'x = 9'], r: 'x = 2' },
      { p: '¿Cuánto vale y = 2^x cuando x = 0?', o: ['0', '1', '2', 'No existe'], r: '1' },
      {
        p: 'Una población de bacterias se duplica cada hora. Si hay 100, ¿cuántas habrá en 3 horas?',
        o: ['300', '600', '800', '1.600'],
        r: '800',
      },
      {
        p: 'La función y = (1/2)^x es:',
        o: ['Creciente', 'Decreciente', 'Constante', 'Una parábola'],
        r: 'Decreciente',
      },
      { p: 'Resuelve: 5^(2x) = 625', o: ['x = 1', 'x = 2', 'x = 4', 'x = 5'], r: 'x = 2' },
    ],
  },
  {
    id: 'sucesiones',
    nombre: 'Sucesiones y progresiones',
    fuertes: [/sucesi/, /progresi/, /sumatoria/, /fibonacci/],
    preguntas: [
      {
        p: '¿Cuál es el siguiente término de la sucesión de Fibonacci: 1, 1, 2, 3, 5, 8, ...?',
        o: ['10', '11', '13', '16'],
        r: '13',
      },
      {
        p: 'En la progresión aritmética 4, 7, 10, 13, ..., ¿cuál es el término 10?',
        o: ['28', '31', '34', '40'],
        r: '31',
      },
      {
        p: 'En la progresión geométrica 3, 6, 12, 24, ..., ¿cuál es la razón?',
        o: ['2', '3', '6', '12'],
        r: '2',
      },
      {
        p: '¿Cuánto suman los números del 1 al 100?',
        o: ['5.000', '5.050', '5.100', '10.100'],
        r: '5.050',
      },
      {
        p: 'En la progresión geométrica 2, 6, 18, ..., ¿cuál es el término 5?',
        o: ['54', '108', '162', '486'],
        r: '162',
      },
      {
        p: '¿Cuánto suma la serie infinita 1 + 1/2 + 1/4 + 1/8 + ...?',
        o: ['1', '1,5', '2', 'Infinito'],
        r: '2',
      },
    ],
  },
  {
    id: 'financiera',
    nombre: 'Matemática financiera: interés simple y compuesto',
    fuertes: [/interes/, /financier/, /valor del dinero/, /creditos, inversiones/, /descuentos/],
    preguntas: [
      {
        p: 'Se prestan Bs 1.000 al 5 % de interés simple anual por 2 años. ¿Cuánto es el interés?',
        o: ['Bs 50', 'Bs 100', 'Bs 105', 'Bs 1.100'],
        r: 'Bs 100',
      },
      {
        p: 'Con interés simple, ¿qué fórmula da el interés?',
        o: ['I = C · r · t', 'I = C + r + t', 'I = C / (r · t)', 'I = C · (1 + r)^t'],
        r: 'I = C · r · t',
      },
      {
        p: 'Bs 2.000 al 10 % de interés compuesto anual, ¿cuánto suman después de 2 años?',
        o: ['Bs 2.200', 'Bs 2.400', 'Bs 2.420', 'Bs 4.000'],
        r: 'Bs 2.420',
      },
      {
        p: 'En el interés compuesto, los intereses de cada período:',
        o: [
          'Se retiran',
          'Se suman al capital y también ganan interés',
          'Se pierden',
          'Se cobran sólo al final sobre el capital inicial',
        ],
        r: 'Se suman al capital y también ganan interés',
      },
      {
        p: 'Un capital de Bs 500 genera Bs 60 de interés simple en 2 años. ¿Cuál es la tasa anual?',
        o: ['3 %', '6 %', '12 %', '60 %'],
        r: '6 %',
      },
      {
        p: 'Un producto de Bs 400 se paga en 4 cuotas de Bs 110. ¿Cuánto se paga de más?',
        o: ['Bs 10', 'Bs 40', 'Bs 110', 'Bs 440'],
        r: 'Bs 40',
      },
    ],
  },
  {
    id: 'logica',
    nombre: 'Lógica proposicional',
    fuertes: [
      /proposicion/,
      /conectivos/,
      /tablas? de (valor de )?verdad/,
      /tautolog/,
      /equivalencia logica/,
    ],
    preguntas: [
      {
        p: '¿Cuál de estas expresiones es una proposición?',
        o: [
          '¿Qué hora es?',
          'Cierra la puerta',
          'La Paz es la sede de gobierno de Bolivia',
          '¡Qué frío!',
        ],
        r: 'La Paz es la sede de gobierno de Bolivia',
      },
      {
        p: 'Si p es verdadera y q es falsa, ¿cuál es el valor de «p y q»?',
        o: ['Verdadero', 'Falso', 'Depende', 'No se puede saber'],
        r: 'Falso',
      },
      {
        p: 'Si p es verdadera y q es falsa, ¿cuál es el valor de «p o q»?',
        o: ['Verdadero', 'Falso', 'Depende', 'No se puede saber'],
        r: 'Verdadero',
      },
      {
        p: 'La condicional «si p entonces q» es falsa sólo cuando:',
        o: [
          'p es falsa y q verdadera',
          'p es verdadera y q falsa',
          'las dos son falsas',
          'las dos son verdaderas',
        ],
        r: 'p es verdadera y q falsa',
      },
      {
        p: 'Una fórmula que es verdadera en todas las filas de su tabla de verdad es:',
        o: ['Una contradicción', 'Una contingencia', 'Una tautología', 'Una negación'],
        r: 'Una tautología',
      },
      {
        p: '¿Cuántas filas tiene la tabla de verdad de una fórmula con 3 proposiciones?',
        o: ['3', '6', '8', '9'],
        r: '8',
      },
    ],
  },
]
