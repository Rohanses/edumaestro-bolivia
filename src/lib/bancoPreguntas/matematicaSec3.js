/**
 * Banco de preguntas de Matemática 3.° de Secundaria, por tema.
 *
 * Mismas reglas que matematicaSec1.js. Los temas siguen los contenidos del 3.°
 * año de los Planes y Programas de Secundaria (RM 1040/2022): el año del
 * álgebra —productos y cocientes notables, factorización, fracciones
 * algebraicas, exponentes y radicales— y las ecuaciones hasta las de 2.° grado.
 * Raíces con palabras y exponentes mayores que 3 con «^»: la hoja no imprime
 * «√» ni «⁴».
 */

export const MATEMATICA_SEC_3 = [
  {
    id: 'operaciones-algebraicas',
    nombre: 'Términos semejantes y operaciones con expresiones algebraicas',
    fuertes: [/terminos semejantes/, /operaciones con expresiones algebraicas/],
    preguntas: [
      {
        p: 'Reduce: 7a - 3b + 2a + 5b',
        o: ['9a + 2b', '9a - 8b', '5a + 2b', '11ab'],
        r: '9a + 2b',
      },
      {
        p: '¿Cuánto es (2x² - 3x + 1) + (x² + 5x - 4)?',
        o: ['3x² + 2x - 3', '3x² - 8x + 5', 'x² + 2x - 3', '3x² + 2x + 5'],
        r: '3x² + 2x - 3',
      },
      {
        p: '¿Cuánto es (4m - 1)(m + 3)?',
        o: ['4m² + 11m - 3', '4m² + 12m - 3', '4m² - 3', '5m + 2'],
        r: '4m² + 11m - 3',
      },
      { p: '¿Cuánto es 12a³b² ÷ 4ab?', o: ['3a²b', '8a²b', '3a³b', '3a²b²'], r: '3a²b' },
      {
        p: '¿Cuánto es -(3x - 2y) + (x + y)?',
        o: ['-2x + 3y', '-2x - y', '4x - y', '-2x + y'],
        r: '-2x + 3y',
      },
      {
        p: 'Un terreno mide (x + 4) m de largo y x m de ancho. ¿Qué expresión da su área?',
        o: ['2x + 4', 'x² + 4', 'x² + 4x', '4x²'],
        r: 'x² + 4x',
      },
    ],
  },
  {
    id: 'ecuaciones-primer-grado',
    nombre: 'Ecuaciones de primer grado y problemas',
    fuertes: [/ecuaciones de primer grado/, /ecuaciones lineales/],
    preguntas: [
      { p: 'Resuelve: 4x - 7 = 2x + 9', o: ['x = 1', 'x = 4', 'x = 8', 'x = 16'], r: 'x = 8' },
      {
        p: 'Resuelve: 3(x - 2) = 2x + 5',
        o: ['x = 3', 'x = 7', 'x = 11', 'x = -1'],
        r: 'x = 11',
      },
      { p: 'Resuelve: 5 - 2x = 11', o: ['x = 3', 'x = -3', 'x = 8', 'x = -8'], r: 'x = -3' },
      {
        p: 'La suma de tres números consecutivos es 72. ¿Cuál es el mayor?',
        o: ['23', '24', '25', '26'],
        r: '25',
      },
      {
        p: 'Un comerciante vende un producto en Bs 84 ganando Bs 12 sobre su costo. Si x es el costo, ¿qué ecuación lo representa?',
        o: ['x - 12 = 84', 'x + 12 = 84', '12x = 84', 'x = 84 + 12'],
        r: 'x + 12 = 84',
      },
      {
        p: 'Hace 5 años Luis tenía la mitad de la edad que tendrá dentro de 7 años. ¿Cuántos años tiene hoy?',
        o: ['12', '15', '17', '19'],
        r: '17',
      },
    ],
  },
  {
    id: 'productos-notables',
    nombre: 'Productos notables',
    fuertes: [/productos notables/, /identidades algebraicas/],
    preguntas: [
      {
        p: '¿Cuánto es (x + 5)²?',
        o: ['x² + 25', 'x² + 10x + 25', 'x² + 5x + 25', '2x + 10'],
        r: 'x² + 10x + 25',
      },
      {
        p: '¿Cuánto es (2a - 3)²?',
        o: ['4a² - 9', '4a² - 12a + 9', '4a² - 6a + 9', '4a² + 12a - 9'],
        r: '4a² - 12a + 9',
      },
      {
        p: '¿Cuánto es (x + 7)(x - 7)?',
        o: ['x² - 49', 'x² + 49', 'x² - 14x - 49', 'x² - 14'],
        r: 'x² - 49',
      },
      {
        p: '¿Cuánto es (x + 2)(x + 6)?',
        o: ['x² + 12', 'x² + 8x + 12', 'x² + 6x + 8', 'x² + 12x + 8'],
        r: 'x² + 8x + 12',
      },
      {
        p: '¿Cuánto es (m + 1)³?',
        o: ['m³ + 1', 'm³ + 3m² + 3m + 1', 'm³ + 3m + 1', 'm³ + m² + m + 1'],
        r: 'm³ + 3m² + 3m + 1',
      },
      {
        p: 'Usando un producto notable, ¿cuánto es 101 x 99?',
        o: ['9.899', '9.999', '10.001', '10.099'],
        r: '9.999',
      },
    ],
  },
  {
    id: 'cocientes-binomio',
    nombre: 'Cocientes notables, triángulo de Pascal y binomio de Newton',
    fuertes: [/cocientes notables/, /triangulo de pascal/, /binomio/],
    preguntas: [
      { p: '¿Cuánto es (x² - 9) ÷ (x - 3)?', o: ['x - 3', 'x + 3', 'x² + 3', 'x + 9'], r: 'x + 3' },
      {
        p: '¿Cuánto es (a³ - 8) ÷ (a - 2)?',
        o: ['a² + 2a + 4', 'a² - 2a + 4', 'a² + 4', 'a² - 4'],
        r: 'a² + 2a + 4',
      },
      {
        p: '¿Cuál es la fila 4 del triángulo de Pascal (la de los coeficientes de (a + b)^4)?',
        o: ['1 3 3 1', '1 4 4 1', '1 4 6 4 1', '1 5 10 10 5 1'],
        r: '1 4 6 4 1',
      },
      {
        p: '¿Cuántos términos tiene el desarrollo de (x + y)^5?',
        o: ['4', '5', '6', '10'],
        r: '6',
      },
      {
        p: 'En el desarrollo de (x + 1)^4, ¿cuál es el coeficiente de x²?',
        o: ['1', '4', '6', '8'],
        r: '6',
      },
      {
        p: '¿Cuánto es (x³ + 1) ÷ (x + 1)?',
        o: ['x² + x + 1', 'x² - x + 1', 'x² + 1', 'x² - 1'],
        r: 'x² - x + 1',
      },
    ],
  },
  {
    id: 'factorizacion',
    nombre: 'Factorización',
    fuertes: [/factoriza/, /ruffini/],
    preguntas: [
      {
        p: 'Factoriza: 6x² + 9x',
        o: ['3x(2x + 3)', '6x(x + 9)', '3(2x² + 3)', 'x(6x + 3)'],
        r: '3x(2x + 3)',
      },
      {
        p: 'Factoriza: x² - 16',
        o: ['(x - 4)²', '(x + 4)(x - 4)', '(x - 8)(x + 2)', 'x(x - 16)'],
        r: '(x + 4)(x - 4)',
      },
      {
        p: 'Factoriza: x² + 7x + 12',
        o: ['(x + 3)(x + 4)', '(x + 2)(x + 6)', '(x + 12)(x + 1)', '(x - 3)(x - 4)'],
        r: '(x + 3)(x + 4)',
      },
      {
        p: 'Factoriza: x² - 10x + 25',
        o: ['(x + 5)²', '(x - 5)²', '(x - 25)(x + 1)', '(x - 5)(x + 5)'],
        r: '(x - 5)²',
      },
      {
        p: 'Factoriza: x² - x - 6',
        o: ['(x - 3)(x + 2)', '(x + 3)(x - 2)', '(x - 6)(x + 1)', '(x - 1)(x + 6)'],
        r: '(x - 3)(x + 2)',
      },
      {
        p: 'Al dividir x³ - 6x² + 11x - 6 entre (x - 1) por Ruffini, ¿cuál es el cociente?',
        o: ['x² - 5x + 6', 'x² - 6x + 11', 'x² + 5x + 6', 'x² - 7x + 6'],
        r: 'x² - 5x + 6',
      },
    ],
  },
  {
    id: 'fracciones-algebraicas',
    nombre: 'Fracciones algebraicas, MCM y MCD',
    fuertes: [
      /fracci(on|ones) algebraicas?/,
      /fracciones simples/,
      /simplificacion de fracciones/,
      /comun multiplo/,
      /comun divisor/,
    ],
    preguntas: [
      {
        p: 'Simplifica: (x² - 4) / (x + 2)',
        o: ['x + 2', 'x - 2', 'x - 4', '(x - 2)/2'],
        r: 'x - 2',
      },
      {
        p: '¿Cuál es el MCD de 12x²y y 18xy³?',
        o: ['6xy', '6x²y³', '36x²y³', '3xy'],
        r: '6xy',
      },
      {
        p: '¿Cuál es el MCM de 4a² y 6a?',
        o: ['2a', '12a', '12a²', '24a³'],
        r: '12a²',
      },
      {
        p: '¿Cuánto es 1/x + 2/x?',
        o: ['3/x', '3/2x', '2/x²', '3/x²'],
        r: '3/x',
      },
      {
        p: '¿Cuánto es (x/3) · (6/x²)?',
        o: ['2/x', '2x', '6/3x', 'x/2'],
        r: '2/x',
      },
      {
        p: 'Simplifica: (x² + 5x) / (x² - 25)',
        o: ['x/(x - 5)', 'x/(x + 5)', '5/(x - 5)', '1/5'],
        r: 'x/(x - 5)',
      },
    ],
  },
  {
    id: 'exponentes',
    nombre: 'Teoría de exponentes',
    fuertes: [
      /teoria de exponentes/,
      /propiedades de (la )?potenciacion/,
      /exponentes y sus propiedades/,
    ],
    preguntas: [
      { p: '¿Cuánto es x³ · x^5?', o: ['x^8', 'x^15', 'x²', '2x^8'], r: 'x^8' },
      { p: '¿Cuánto es (a²)³?', o: ['a^5', 'a^6', 'a^8', 'a^9'], r: 'a^6' },
      { p: '¿Cuánto es 2^-3?', o: ['-8', '-6', '1/8', '1/6'], r: '1/8' },
      {
        p: '¿Cuánto vale cualquier número distinto de 0 elevado a 0?',
        o: ['0', '1', 'El mismo número', 'No existe'],
        r: '1',
      },
      { p: '¿Cuánto es m^7 ÷ m²?', o: ['m^5', 'm^9', 'm^14', 'm^3,5'], r: 'm^5' },
      { p: '¿Cuánto es (3x²)²?', o: ['3x^4', '6x^4', '9x^4', '9x²'], r: '9x^4' },
    ],
  },
  {
    id: 'radicales',
    nombre: 'Radicales y sus operaciones',
    fuertes: [/radical/],
    preguntas: [
      {
        p: 'La raíz cuadrada de 72 es igual a:',
        o: [
          '6 por la raíz de 2',
          '8 por la raíz de 3',
          '2 por la raíz de 6',
          '36 por la raíz de 2',
        ],
        r: '6 por la raíz de 2',
      },
      {
        p: '¿Cuánto es la raíz de 8 más la raíz de 18?',
        o: ['La raíz de 26', '5 por la raíz de 2', '13 por la raíz de 2', '6 por la raíz de 2'],
        r: '5 por la raíz de 2',
      },
      {
        p: 'Introduce el factor: 3 por la raíz de 5 es igual a la raíz de:',
        o: ['15', '45', '8', '75'],
        r: '45',
      },
      { p: '¿Cuánto es la raíz cúbica de 27?', o: ['3', '9', '6', '13,5'], r: '3' },
      {
        p: '¿Cuánto es la raíz de 6 por la raíz de 6?',
        o: ['6', '12', '36', 'La raíz de 12'],
        r: '6',
      },
      {
        p: 'La raíz cuadrada de x^6 (con x positivo) es:',
        o: ['x²', 'x³', 'x^4', 'x^12'],
        r: 'x³',
      },
    ],
  },
  {
    id: 'racionalizacion',
    nombre: 'Racionalización',
    fuertes: [/racionalizacion/],
    preguntas: [
      {
        p: 'Al racionalizar 6 entre la raíz de 3, se obtiene:',
        o: ['2 por la raíz de 3', '6 por la raíz de 3', '3 por la raíz de 2', '2'],
        r: '2 por la raíz de 3',
      },
      {
        p: 'Para racionalizar 1 entre (la raíz de 5 menos 2), se multiplica por:',
        o: ['La raíz de 5', 'La raíz de 5 más 2', 'La raíz de 5 menos 2', '2'],
        r: 'La raíz de 5 más 2',
      },
      {
        p: '¿Cuánto es (la raíz de 7 más 2) por (la raíz de 7 menos 2)?',
        o: ['3', '5', '9', '11'],
        r: '3',
      },
      {
        p: 'Racionalizar una fracción quiere decir:',
        o: [
          'Quitar las raíces del denominador',
          'Quitar las raíces del numerador',
          'Simplificar el numerador',
          'Elevar al cuadrado',
        ],
        r: 'Quitar las raíces del denominador',
      },
      {
        p: 'Al racionalizar 10 entre la raíz de 5, se obtiene:',
        o: ['2 por la raíz de 5', '5 por la raíz de 2', '10', 'La raíz de 2'],
        r: '2 por la raíz de 5',
      },
      {
        p: '¿Cuánto es (la raíz de 3 más 1) al cuadrado?',
        o: ['4', '4 más 2 por la raíz de 3', '3 más la raíz de 3', '2 por la raíz de 3'],
        r: '4 más 2 por la raíz de 3',
      },
    ],
  },
  {
    id: 'ecuaciones-fraccionarias',
    nombre: 'Ecuaciones con fracciones y literales',
    fuertes: [
      /ecuaciones con coeficiente fraccionario/,
      /ecuaciones fraccionarias/,
      /ecuaciones literales/,
    ],
    preguntas: [
      { p: 'Resuelve: x/3 + 2 = 6', o: ['x = 4', 'x = 8', 'x = 12', 'x = 24'], r: 'x = 12' },
      { p: 'Resuelve: x/2 + x/3 = 10', o: ['x = 5', 'x = 6', 'x = 12', 'x = 60'], r: 'x = 12' },
      { p: 'Resuelve: 6/x = 2', o: ['x = 3', 'x = 4', 'x = 8', 'x = 12'], r: 'x = 3' },
      {
        p: 'Resuelve para x: ax + b = c',
        o: ['x = (c - b)/a', 'x = (c + b)/a', 'x = c - b - a', 'x = a(c - b)'],
        r: 'x = (c - b)/a',
      },
      {
        p: 'Resuelve: (x + 1)/4 = (x - 1)/2',
        o: ['x = 1', 'x = 2', 'x = 3', 'x = 5'],
        r: 'x = 3',
      },
      {
        p: 'De la fórmula d = v · t, despeja t:',
        o: ['t = d · v', 't = d/v', 't = v/d', 't = d - v'],
        r: 't = d/v',
      },
    ],
  },
  {
    id: 'segundo-grado',
    nombre: 'Ecuaciones de segundo grado',
    fuertes: [/ecuaciones? de (2do|segundo) grado/, /cuadratica/],
    preguntas: [
      {
        p: 'Resuelve: x² = 49',
        o: ['x = 7', 'x = 7 o x = -7', 'x = 24,5', 'x = 49'],
        r: 'x = 7 o x = -7',
      },
      {
        p: 'Resuelve: x² - 5x + 6 = 0',
        o: ['x = 2 o x = 3', 'x = -2 o x = -3', 'x = 1 o x = 6', 'x = 5 o x = 6'],
        r: 'x = 2 o x = 3',
      },
      {
        p: 'Resuelve: x² - 3x = 0',
        o: ['x = 3', 'x = 0 o x = 3', 'x = 0 o x = -3', 'x = 1 o x = 3'],
        r: 'x = 0 o x = 3',
      },
      {
        p: 'En ax² + bx + c = 0, el discriminante es:',
        o: ['b² - 4ac', 'b² + 4ac', '2a', '-b'],
        r: 'b² - 4ac',
      },
      {
        p: 'Si el discriminante es negativo, la ecuación de segundo grado:',
        o: [
          'Tiene dos soluciones reales',
          'Tiene una solución real',
          'No tiene soluciones reales',
          'Tiene infinitas soluciones',
        ],
        r: 'No tiene soluciones reales',
      },
      {
        p: 'Un terreno rectangular tiene 5 m más de largo que de ancho y su área es 84 m². ¿Cuánto mide el ancho?',
        o: ['5 m', '7 m', '12 m', '14 m'],
        r: '7 m',
      },
    ],
  },
]
