/**
 * Banco de preguntas de Matemática 6.° de Primaria, por tema.
 *
 * Mismas reglas que matematica4.js. Los temas siguen los contenidos de 6.° año
 * de los Planes y Programas de Primaria (RM 1040/2022): números enteros y sus
 * operaciones, ángulos, polígonos y triángulos, volumen, razones y
 * proporciones, tanto por ciento, medidas, potenciación, radicación y tablas
 * de frecuencia. Las raíces se escriben con palabras («raíz cuadrada de 49»):
 * «√» no se imprime en la hoja.
 */

export const MATEMATICA_6 = [
  {
    id: 'enteros',
    nombre: 'Números enteros: recta numérica, orden y valor absoluto',
    fuertes: [/numeros negativos/, /valor absoluto/, /recta numerica/, /numeros enteros/],
    no: [/multiplicacion|division|adicion|sustraccion|operaciones/],
    preguntas: [
      { p: '¿Cuál número es menor?', o: ['-2', '0', '-7', '3'], r: '-7' },
      { p: '¿Cuál es el valor absoluto de -9?', o: ['-9', '0', '9', '1/9'], r: '9' },
      {
        p: 'En la recta numérica, ¿qué número está entre -3 y -1?',
        o: ['0', '-2', '2', '-4'],
        r: '-2',
      },
      {
        p: 'Una temperatura de 5 grados bajo cero se escribe:',
        o: ['5 °C', '-5 °C', '+5 °C', '0,5 °C'],
        r: '-5 °C',
      },
      { p: '¿Cuál es el opuesto de 6?', o: ['1/6', '-6', '0', '6'], r: '-6' },
      {
        p: 'Ordenados de menor a mayor:',
        o: ['-1, -4, 2, 0', '-4, -1, 0, 2', '0, -1, -4, 2', '2, 0, -1, -4'],
        r: '-4, -1, 0, 2',
      },
    ],
  },
  {
    id: 'adicion-enteros',
    nombre: 'Adición y sustracción de números enteros, signos de agrupación',
    fuertes: [
      /(adicion|sustraccion|suma|resta) (y [a-z]+ )?de (los )?(numeros enteros|z)\b/,
      /adicion de z/,
      /signos de agrupacion/,
    ],
    preguntas: [
      { p: '¿Cuánto es (-8) + 5?', o: ['-13', '-3', '3', '13'], r: '-3' },
      { p: '¿Cuánto es (-4) + (-6)?', o: ['-10', '-2', '2', '10'], r: '-10' },
      { p: '¿Cuánto es 7 - (-3)?', o: ['4', '-4', '10', '-10'], r: '10' },
      { p: '¿Cuánto es -2 - 5?', o: ['-7', '-3', '3', '7'], r: '-7' },
      { p: '¿Cuánto es 10 - (3 - 8)?', o: ['5', '15', '-1', '1'], r: '15' },
      {
        p: 'Un buzo está a -12 m y sube 5 m. ¿A qué profundidad queda?',
        o: ['-17 m', '-7 m', '7 m', '17 m'],
        r: '-7 m',
      },
    ],
  },
  {
    id: 'multiplicacion-enteros',
    nombre: 'Multiplicación, división y operaciones combinadas con enteros',
    fuertes: [
      /(multiplicacion|division) (y [a-z]+ )?de (los )?(numeros enteros|z)\b/,
      /operaciones combinadas/,
      /polinomios aritmeticos/,
    ],
    preguntas: [
      { p: '¿Cuánto es (-3) x 4?', o: ['-12', '12', '-7', '1'], r: '-12' },
      { p: '¿Cuánto es (-5) x (-2)?', o: ['-10', '10', '-7', '3'], r: '10' },
      { p: '¿Cuánto es (-20) ÷ 4?', o: ['-5', '5', '-16', '-80'], r: '-5' },
      { p: '¿Cuánto es (-18) ÷ (-3)?', o: ['-6', '6', '-15', '21'], r: '6' },
      { p: '¿Cuánto es 2 x (-3) + 10?', o: ['4', '-16', '16', '-4'], r: '4' },
      { p: 'Menos por menos da:', o: ['Menos', 'Más', 'Cero', 'Depende del número'], r: 'Más' },
    ],
  },
  {
    id: 'angulos',
    nombre: 'Ángulos: elementos, medición y clasificación',
    fuertes: [/angulos?/],
    no: [/triangulo|cuadrilatero/],
    preguntas: [
      { p: 'Un ángulo de 90° es:', o: ['Agudo', 'Recto', 'Obtuso', 'Llano'], r: 'Recto' },
      { p: 'Un ángulo de 130° es:', o: ['Agudo', 'Recto', 'Obtuso', 'Llano'], r: 'Obtuso' },
      {
        p: '¿Con qué instrumento se mide un ángulo?',
        o: ['Regla', 'Compás', 'Transportador', 'Escuadra'],
        r: 'Transportador',
      },
      { p: 'Un ángulo llano mide:', o: ['90°', '180°', '270°', '360°'], r: '180°' },
      {
        p: 'El punto donde se unen los lados de un ángulo se llama:',
        o: ['Vértice', 'Arista', 'Centro', 'Radio'],
        r: 'Vértice',
      },
      {
        p: 'Dos ángulos que suman 90° son:',
        o: ['Suplementarios', 'Complementarios', 'Opuestos', 'Llanos'],
        r: 'Complementarios',
      },
    ],
  },
  {
    id: 'poligonos',
    nombre: 'Polígonos regulares e irregulares',
    fuertes: [/poligono/],
    preguntas: [
      { p: '¿Cuántos lados tiene un hexágono?', o: ['5', '6', '7', '8'], r: '6' },
      {
        p: 'Un polígono regular tiene:',
        o: [
          'Todos sus lados y ángulos iguales',
          'Sólo lados curvos',
          'Lados distintos',
          'Sólo 3 lados',
        ],
        r: 'Todos sus lados y ángulos iguales',
      },
      {
        p: '¿Cómo se llama el polígono de 5 lados?',
        o: ['Hexágono', 'Pentágono', 'Octágono', 'Heptágono'],
        r: 'Pentágono',
      },
      {
        p: 'El perímetro de un hexágono regular de 4 cm de lado es:',
        o: ['16 cm', '20 cm', '24 cm', '28 cm'],
        r: '24 cm',
      },
      {
        p: '¿Cuál de estas figuras NO es un polígono?',
        o: ['Triángulo', 'Círculo', 'Cuadrado', 'Pentágono'],
        r: 'Círculo',
      },
      { p: '¿Cuántos lados tiene un octágono?', o: ['6', '7', '8', '10'], r: '8' },
    ],
  },
  {
    id: 'triangulos',
    nombre: 'Ángulos en triángulos y cuadriláteros',
    fuertes: [/triangulo/, /cuadrilatero/],
    preguntas: [
      {
        p: 'Los ángulos interiores de un triángulo suman:',
        o: ['90°', '180°', '270°', '360°'],
        r: '180°',
      },
      {
        p: 'Un triángulo tiene ángulos de 50° y 60°. ¿Cuánto mide el tercero?',
        o: ['60°', '70°', '80°', '90°'],
        r: '70°',
      },
      {
        p: 'Los ángulos interiores de un cuadrilátero suman:',
        o: ['180°', '270°', '360°', '540°'],
        r: '360°',
      },
      {
        p: 'Un triángulo con sus tres lados iguales es:',
        o: ['Escaleno', 'Isósceles', 'Equilátero', 'Rectángulo'],
        r: 'Equilátero',
      },
      {
        p: 'Un triángulo con un ángulo de 90° es:',
        o: ['Acutángulo', 'Rectángulo', 'Obtusángulo', 'Equilátero'],
        r: 'Rectángulo',
      },
      {
        p: 'Cada ángulo de un triángulo equilátero mide:',
        o: ['45°', '60°', '90°', '120°'],
        r: '60°',
      },
    ],
  },
  {
    id: 'volumen',
    nombre: 'Volumen del cubo y del paralelepípedo',
    fuertes: [/volumen/, /paralelepipedo/],
    preguntas: [
      {
        p: '¿Cuál es el volumen de un cubo de 3 cm de arista?',
        o: ['9 cm³', '18 cm³', '27 cm³', '12 cm³'],
        r: '27 cm³',
      },
      {
        p: 'Una caja mide 5 cm x 4 cm x 2 cm. ¿Cuál es su volumen?',
        o: ['11 cm³', '20 cm³', '40 cm³', '22 cm³'],
        r: '40 cm³',
      },
      {
        p: 'El volumen se mide en unidades:',
        o: ['Lineales', 'Cuadradas', 'Cúbicas', 'De tiempo'],
        r: 'Cúbicas',
      },
      {
        p: 'Un tanque de 1 m³ puede guardar:',
        o: ['10 litros', '100 litros', '1.000 litros', '10.000 litros'],
        r: '1.000 litros',
      },
      {
        p: 'Si la arista de un cubo es 2 m, su volumen es:',
        o: ['4 m³', '6 m³', '8 m³', '12 m³'],
        r: '8 m³',
      },
      {
        p: 'El volumen de un paralelepípedo se calcula:',
        o: ['Largo + ancho + alto', 'Largo x ancho x alto', 'Largo x ancho', '2 x (largo + ancho)'],
        r: 'Largo x ancho x alto',
      },
    ],
  },
  {
    id: 'proporcionalidad',
    nombre: 'Razones, proporciones y magnitudes directa e inversamente proporcionales',
    fuertes: [/razon/, /proporcion/, /reglas? de tres/, /magnitud/],
    no: [/unidades de (masa|capacidad)/, /proporcionalidad y medida/, /sistema internacional/],
    preguntas: [
      { p: 'En 3/4 = 9/x, ¿cuánto vale x?', o: ['9', '10', '12', '16'], r: '12' },
      {
        p: 'Si 5 cuadernos cuestan Bs 25, ¿cuánto cuestan 8?',
        o: ['Bs 30', 'Bs 35', 'Bs 40', 'Bs 45'],
        r: 'Bs 40',
      },
      {
        p: '4 obreros hacen un muro en 6 días. ¿En cuántos días lo harían 8 obreros?',
        o: ['3', '4', '8', '12'],
        r: '3',
      },
      {
        p: 'Más obreros y menos días para el mismo trabajo es una relación:',
        o: ['Directamente proporcional', 'Inversamente proporcional', 'Sin relación', 'Igual'],
        r: 'Inversamente proporcional',
      },
      {
        p: 'Más kilos de arroz y más precio es una relación:',
        o: ['Directamente proporcional', 'Inversamente proporcional', 'Sin relación', 'Contraria'],
        r: 'Directamente proporcional',
      },
      {
        p: 'La razón entre 15 y 20, simplificada, es:',
        o: ['3/4', '4/3', '15/35', '1/5'],
        r: '3/4',
      },
    ],
  },
  {
    id: 'porcentajes',
    nombre: 'Tanto por ciento e interés simple',
    fuertes: [/por ciento/, /porcentaje/, /interes simple/, /descuento/],
    preguntas: [
      { p: '¿Cuánto es el 10 % de 250?', o: ['2,5', '25', '50', '10'], r: '25' },
      { p: '¿Cuánto es el 50 % de 84?', o: ['24', '42', '48', '34'], r: '42' },
      {
        p: 'Una polera de Bs 80 tiene 25 % de descuento. ¿Cuánto se paga?',
        o: ['Bs 20', 'Bs 55', 'Bs 60', 'Bs 75'],
        r: 'Bs 60',
      },
      {
        p: 'De 40 estudiantes, 10 usan lentes. ¿Qué porcentaje es?',
        o: ['10 %', '25 %', '40 %', '4 %'],
        r: '25 %',
      },
      {
        p: 'Un precio de Bs 200 sube 10 %. ¿Cuál es el nuevo precio?',
        o: ['Bs 210', 'Bs 220', 'Bs 300', 'Bs 202'],
        r: 'Bs 220',
      },
      {
        p: 'Se prestan Bs 1.000 al 5 % anual de interés simple. ¿Cuánto interés se paga en 2 años?',
        o: ['Bs 50', 'Bs 100', 'Bs 150', 'Bs 1.100'],
        r: 'Bs 100',
      },
    ],
  },
  {
    id: 'medidas',
    nombre: 'Unidades de masa, capacidad y tiempo',
    fuertes: [
      /unidades de (masa|capacidad)/,
      /medidas de (tiempo|masa|capacidad)/,
      /proporcionalidad y medida/,
      /sistema internacional de medidas/,
    ],
    preguntas: [
      { p: '¿Cuántos gramos hay en 2,5 kg?', o: ['25', '250', '2.500', '25.000'], r: '2.500' },
      { p: '¿Cuántos mililitros hay en 1 litro?', o: ['10', '100', '1.000', '10.000'], r: '1.000' },
      { p: '¿Cuántos minutos hay en 3 horas y media?', o: ['180', '200', '210', '350'], r: '210' },
      {
        p: 'Media arroba equivale aproximadamente a:',
        o: ['1,5 kg', '5,75 kg', '11,5 kg', '25 kg'],
        r: '5,75 kg',
      },
      { p: '¿Cuántos litros hay en 3.500 mL?', o: ['0,35', '3,5', '35', '350'], r: '3,5' },
      {
        p: 'Un quintal pesa 46 kg. ¿Cuánto pesan 2 quintales?',
        o: ['46 kg', '82 kg', '92 kg', '100 kg'],
        r: '92 kg',
      },
    ],
  },
  {
    id: 'potenciacion',
    nombre: 'Potenciación y sus propiedades',
    fuertes: [/potencia/],
    preguntas: [
      { p: '¿Cuánto es 3^4?', o: ['12', '27', '64', '81'], r: '81' },
      { p: '2³ x 2² es igual a:', o: ['2^5', '2^6', '4^5', '2'], r: '2^5' },
      { p: '5^6 ÷ 5^4 es igual a:', o: ['5²', '5^10', '1', '5^24'], r: '5²' },
      {
        p: 'Todo número (distinto de 0) elevado a 0 es:',
        o: ['0', '1', 'El mismo número', '10'],
        r: '1',
      },
      { p: '¿Cuánto es (-2)³?', o: ['-6', '6', '-8', '8'], r: '-8' },
      { p: '(3²)³ es igual a:', o: ['3^5', '3^6', '9^5', '3^9'], r: '3^6' },
    ],
  },
  {
    id: 'radicacion',
    nombre: 'Radicación y estimación de raíces',
    fuertes: [/radicacion/, /radicales?/, /raiz/],
    preguntas: [
      { p: '¿Cuánto es la raíz cuadrada de 49?', o: ['6', '7', '8', '24,5'], r: '7' },
      { p: '¿Cuánto es la raíz cúbica de 27?', o: ['3', '9', '6', '13,5'], r: '3' },
      {
        p: 'La raíz cuadrada de 50 está entre:',
        o: ['5 y 6', '6 y 7', '7 y 8', '8 y 9'],
        r: '7 y 8',
      },
      {
        p: 'En la raíz cúbica de 8, el número 3 (cúbica) es el:',
        o: ['Radicando', 'Índice', 'Resultado', 'Exponente'],
        r: 'Índice',
      },
      { p: '¿Cuánto es la raíz cúbica de -8?', o: ['2', '-2', 'No existe', '-4'], r: '-2' },
      {
        p: 'Un terreno cuadrado tiene 144 m² de área. ¿Cuánto mide su lado?',
        o: ['12 m', '14 m', '36 m', '72 m'],
        r: '12 m',
      },
    ],
  },
  {
    id: 'estadistica',
    nombre: 'Tablas de frecuencia y gráficos',
    fuertes: [
      /frecuencia/,
      /histograma/,
      /grafico/,
      /tallo y hojas/,
      /estadistica/,
      /media aritmetica|promedio|moda|mediana/,
    ],
    preguntas: [
      {
        p: 'Notas de un estudiante: 6, 8, 8, 9, 9 y 9. ¿Cuál es la moda?',
        o: ['6', '8', '9', '8,2'],
        r: '9',
      },
      { p: '¿Cuál es el promedio de 4, 6 y 8?', o: ['5', '6', '7', '18'], r: '6' },
      {
        p: 'En una tabla, la frecuencia de un dato es:',
        o: ['Su valor', 'Las veces que se repite', 'El mayor de todos', 'Su posición'],
        r: 'Las veces que se repite',
      },
      {
        p: 'Un gráfico circular sirve sobre todo para mostrar:',
        o: ['Partes de un total', 'El paso del tiempo', 'Medidas de longitud', 'Ángulos rectos'],
        r: 'Partes de un total',
      },
      { p: '¿Cuál es la mediana de 3, 7, 9, 10 y 12?', o: ['7', '9', '8,2', '10'], r: '9' },
      {
        p: 'En un gráfico circular, la mitad del círculo representa:',
        o: ['25 %', '50 %', '75 %', '100 %'],
        r: '50 %',
      },
    ],
  },
]
