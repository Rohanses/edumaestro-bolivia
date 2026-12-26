/**
 * Banco de preguntas de Matemática 5.° de Secundaria, por tema.
 *
 * Mismas reglas que matematicaSec1.js. Los temas siguen los contenidos del 5.°
 * año de los Planes y Programas de Secundaria (RM 1040/2022): análisis
 * combinatorio, estadística, trigonometría y geometría analítica plana.
 * Ángulos en grados (°) y «pi» con letras: la hoja no imprime «π» ni «√».
 */

export const MATEMATICA_SEC_5 = [
  {
    id: 'conteo',
    nombre: 'Principios de conteo y factorial',
    fuertes: [/principios? (basicos )?de conteo/, /factorial/],
    preguntas: [
      { p: '¿Cuánto es 5! (factorial de 5)?', o: ['25', '60', '120', '720'], r: '120' },
      { p: '¿Cuánto es 0!?', o: ['0', '1', 'No existe', '10'], r: '1' },
      { p: '¿Cuánto es 7! ÷ 5!?', o: ['2', '35', '42', '2!'], r: '42' },
      {
        p: 'Tienes 3 poleras y 4 pantalones. ¿De cuántas formas distintas te puedes vestir?',
        o: ['7', '12', '24', '64'],
        r: '12',
      },
      {
        p: 'Una placa tiene 2 letras (de 26) seguidas de 1 dígito (de 10). ¿Cuántas placas distintas hay?',
        o: ['62', '520', '676', '6.760'],
        r: '6.760',
      },
      {
        p: '¿Cuántos números de 3 cifras se forman con 1, 2, 3, 4 y 5, si las cifras se pueden repetir?',
        o: ['15', '60', '125', '243'],
        r: '125',
      },
    ],
  },
  {
    id: 'combinatoria',
    nombre: 'Permutaciones, variaciones y combinaciones',
    fuertes: [/permutacion/, /variaciones/, /combinaciones/, /numeros combinatorios/],
    preguntas: [
      {
        p: '¿De cuántas formas se pueden ordenar 4 libros en un estante?',
        o: ['4', '16', '24', '256'],
        r: '24',
      },
      {
        p: 'De 6 candidatos se elige presidente y secretario. ¿Cuántas formas hay?',
        o: ['12', '15', '30', '36'],
        r: '30',
      },
      {
        p: 'De 6 estudiantes se elige un grupo de 2, sin importar el orden. ¿Cuántos grupos hay?',
        o: ['12', '15', '30', '36'],
        r: '15',
      },
      { p: '¿Cuánto es C(5, 2), combinaciones de 5 en 2?', o: ['10', '20', '25', '60'], r: '10' },
      {
        p: '¿Cuántas palabras distintas (con o sin sentido) se forman con las letras de AMA?',
        o: ['3', '6', '9', '2'],
        r: '3',
      },
      {
        p: '¿En qué caso importa el orden?',
        o: [
          'Elegir 3 frutas para un jugo',
          'Formar una comisión de 3',
          'El 1.°, 2.° y 3.° lugar de una carrera',
          'Elegir 2 colores para pintar',
        ],
        r: 'El 1.°, 2.° y 3.° lugar de una carrera',
      },
    ],
  },
  {
    id: 'estadistica',
    nombre: 'Estadística: datos, tablas y medidas',
    fuertes: [
      /estadistic/,
      /tendencia central/,
      /dispersion/,
      /tablas de frecuencia/,
      /cuartiles/,
      /tipos de variable/,
      /regresion/,
      /recoleccion y organizacion de datos/,
    ],
    preguntas: [
      { p: '¿Cuál es la media de 4, 6, 8, 10 y 12?', o: ['6', '8', '10', '40'], r: '8' },
      { p: '¿Cuál es la mediana de 3, 9, 5, 7 y 1?', o: ['3', '5', '7', '9'], r: '5' },
      { p: '¿Cuál es la moda de 2, 3, 3, 5, 3, 7, 5?', o: ['2', '3', '5', '7'], r: '3' },
      {
        p: '«El número de hermanos» es una variable:',
        o: ['Cualitativa', 'Cuantitativa discreta', 'Cuantitativa continua', 'Ordinal cualitativa'],
        r: 'Cuantitativa discreta',
      },
      {
        p: '¿Cuál es el rango de 12, 5, 20, 8 y 15?',
        o: ['8', '12', '15', '25'],
        r: '15',
      },
      {
        p: 'De 40 estudiantes, 10 prefieren fútbol. En un gráfico circular, ¿cuántos grados le tocan al fútbol?',
        o: ['10°', '40°', '90°', '144°'],
        r: '90°',
      },
    ],
  },
  {
    id: 'medida-angulos',
    nombre: 'Ángulos trigonométricos y sistemas de medición',
    fuertes: [
      /definicion de trigonometria/,
      /angulo trigonometrico/,
      /sistemas? de medicion de angulos/,
      /conversion de un sistema/,
      /longitud de arco/,
      /sector circular/,
    ],
    preguntas: [
      { p: '¿Cuántos grados son pi radianes?', o: ['90°', '180°', '270°', '360°'], r: '180°' },
      { p: '¿Cuántos radianes son 90°?', o: ['pi/4', 'pi/3', 'pi/2', '2pi'], r: 'pi/2' },
      { p: '¿Cuántos grados son pi/3 radianes?', o: ['30°', '45°', '60°', '120°'], r: '60°' },
      {
        p: 'Una vuelta completa mide:',
        o: ['pi radianes', '2pi radianes', '90°', '180°'],
        r: '2pi radianes',
      },
      {
        p: 'Con radio 6 cm y ángulo de 2 radianes, ¿cuánto mide el arco?',
        o: ['3 cm', '8 cm', '12 cm', '36 cm'],
        r: '12 cm',
      },
      {
        p: 'Un ángulo de 30° expresado en radianes es:',
        o: ['pi/6', 'pi/4', 'pi/3', 'pi/2'],
        r: 'pi/6',
      },
    ],
  },
  {
    id: 'razones-trigonometricas',
    nombre: 'Razones trigonométricas y triángulo rectángulo',
    fuertes: [
      /razones trigonometricas/,
      /angulos notables/,
      /circulo trigonometrico/,
      /funciones trigonometricas/,
      /triangulos rectangulos/,
      /teorema de pitagoras/,
    ],
    preguntas: [
      {
        p: 'En un triángulo rectángulo, el seno de un ángulo es:',
        o: [
          'Cateto opuesto / hipotenusa',
          'Cateto adyacente / hipotenusa',
          'Cateto opuesto / cateto adyacente',
          'Hipotenusa / cateto opuesto',
        ],
        r: 'Cateto opuesto / hipotenusa',
      },
      { p: '¿Cuánto es el seno de 30°?', o: ['0', '1/2', '1', '2'], r: '1/2' },
      { p: '¿Cuánto es la tangente de 45°?', o: ['0', '1/2', '1', 'No existe'], r: '1' },
      { p: '¿Cuánto es el coseno de 60°?', o: ['0', '1/2', '1', '2'], r: '1/2' },
      {
        p: 'Los catetos miden 3 y 4. ¿Cuánto vale el seno del ángulo opuesto al cateto 3?',
        o: ['3/4', '3/5', '4/5', '5/3'],
        r: '3/5',
      },
      {
        p: 'Una rampa de 10 m forma 30° con el suelo. ¿A qué altura llega?',
        o: ['3 m', '5 m', '8,66 m', '10 m'],
        r: '5 m',
      },
    ],
  },
  {
    id: 'seno-coseno',
    nombre: 'Teoremas del seno y del coseno',
    fuertes: [/teorema de(l)? seno/, /teorema de(l)? coseno/, /oblicuangulos/],
    preguntas: [
      {
        p: 'El teorema del seno dice que, en todo triángulo, a / sen A es igual a:',
        o: ['b / sen B', 'b · sen B', 'sen B / b', 'a / sen B'],
        r: 'b / sen B',
      },
      {
        p: 'El teorema del coseno sirve, sobre todo, cuando se conocen:',
        o: [
          'Dos ángulos y un lado',
          'Dos lados y el ángulo entre ellos',
          'Sólo los ángulos',
          'Un lado y la altura',
        ],
        r: 'Dos lados y el ángulo entre ellos',
      },
      {
        p: 'Si A = 90°, el teorema del coseno a² = b² + c² - 2bc · cos A se convierte en:',
        o: ['El teorema de Pitágoras', 'El teorema del seno', 'a = b + c', 'a² = 2bc'],
        r: 'El teorema de Pitágoras',
      },
      {
        p: 'En un triángulo, A = 30°, B = 90° y b = 10. ¿Cuánto mide a?',
        o: ['5', '8,66', '10', '20'],
        r: '5',
      },
      {
        p: 'Un triángulo oblicuángulo es el que:',
        o: [
          'Tiene un ángulo recto',
          'No tiene ningún ángulo recto',
          'Tiene dos lados iguales',
          'Tiene los tres lados iguales',
        ],
        r: 'No tiene ningún ángulo recto',
      },
      {
        p: 'Con b = 5, c = 8 y A = 60°, ¿cuánto vale a² por el teorema del coseno?',
        o: ['49', '64', '89', '129'],
        r: '49',
      },
    ],
  },
  {
    id: 'identidades',
    nombre: 'Identidades trigonométricas',
    fuertes: [/identidades/, /transformacion de (expresiones|suma)/],
    preguntas: [
      { p: '¿Cuánto es sen² x + cos² x?', o: ['0', '1', '2', 'tan x'], r: '1' },
      {
        p: 'tan x es igual a:',
        o: ['sen x · cos x', 'sen x / cos x', 'cos x / sen x', '1 / sen x'],
        r: 'sen x / cos x',
      },
      {
        p: 'sen 2x es igual a:',
        o: ['2 sen x', 'sen² x', '2 sen x cos x', 'sen x + cos x'],
        r: '2 sen x cos x',
      },
      {
        p: 'cos 2x es igual a:',
        o: ['cos² x - sen² x', '2 cos x', 'cos² x + sen² x', '1 + 2 sen x'],
        r: 'cos² x - sen² x',
      },
      { p: '1 + tan² x es igual a:', o: ['sec² x', 'csc² x', 'cos² x', '1'], r: 'sec² x' },
      {
        p: 'sen(a + b) es igual a:',
        o: [
          'sen a + sen b',
          'sen a cos b + cos a sen b',
          'sen a sen b - cos a cos b',
          'cos a cos b',
        ],
        r: 'sen a cos b + cos a sen b',
      },
    ],
  },
  {
    id: 'ecuaciones-trigonometricas',
    nombre: 'Ecuaciones trigonométricas',
    fuertes: [/ecuaci(on|ones) trigonometric/],
    preguntas: [
      {
        p: 'Resuelve entre 0° y 90°: sen x = 1/2',
        o: ['x = 30°', 'x = 45°', 'x = 60°', 'x = 90°'],
        r: 'x = 30°',
      },
      {
        p: 'Resuelve entre 0° y 180°: cos x = 0',
        o: ['x = 0°', 'x = 45°', 'x = 90°', 'x = 180°'],
        r: 'x = 90°',
      },
      {
        p: 'Resuelve entre 0° y 90°: 2 sen x - 1 = 0',
        o: ['x = 30°', 'x = 45°', 'x = 60°', 'x = 0°'],
        r: 'x = 30°',
      },
      {
        p: 'Resuelve entre 0° y 90°: tan x = 1',
        o: ['x = 30°', 'x = 45°', 'x = 60°', 'x = 90°'],
        r: 'x = 45°',
      },
      {
        p: 'Entre 0° y 360°, ¿cuántas soluciones tiene sen x = 1/2?',
        o: ['1', '2', '3', '4'],
        r: '2',
      },
      {
        p: 'Resuelve entre 0° y 360°: sen² x = 1',
        o: ['x = 90°', 'x = 90° o x = 270°', 'x = 0° o x = 180°', 'x = 45°'],
        r: 'x = 90° o x = 270°',
      },
    ],
  },
  {
    id: 'geometria-analitica',
    nombre: 'Distancia, pendiente y rectas en el plano',
    fuertes: [
      /distancia entre dos puntos/,
      /division de un segmento/,
      /area de un poligono/,
      /pendiente/,
      /angulo entre dos rectas/,
      /paralelismo y perpendicularidad/,
      /sistemas? de coordenadas/,
    ],
    preguntas: [
      {
        p: '¿Cuál es la distancia entre (1, 2) y (4, 6)?',
        o: ['3', '4', '5', '7'],
        r: '5',
      },
      {
        p: '¿Cuál es el punto medio entre (2, 4) y (8, 10)?',
        o: ['(3, 3)', '(5, 7)', '(6, 6)', '(10, 14)'],
        r: '(5, 7)',
      },
      {
        p: '¿Cuál es la pendiente de la recta que pasa por (1, 3) y (3, 7)?',
        o: ['1/2', '2', '4', '-2'],
        r: '2',
      },
      {
        p: 'Dos rectas son paralelas cuando sus pendientes:',
        o: ['Son iguales', 'Suman 0', 'Multiplicadas dan -1', 'Son opuestas'],
        r: 'Son iguales',
      },
      {
        p: 'Si una recta tiene pendiente 3, una perpendicular a ella tiene pendiente:',
        o: ['3', '-3', '1/3', '-1/3'],
        r: '-1/3',
      },
      {
        p: '¿Cuál es el área del triángulo con vértices (0, 0), (4, 0) y (0, 3)?',
        o: ['6', '7', '12', '5'],
        r: '6',
      },
    ],
  },
]
