/**
 * Banco de preguntas de Matemática 4.° de Primaria, por tema.
 *
 * POR QUÉ ASÍ. El usuario eligió (12-10-2026) un banco ya escrito antes que
 * preguntas generadas al momento: sin costo por uso, revisado de antemano y que
 * anda sin internet. Las preguntas no cuelgan de un título exacto del catálogo
 * porque el mismo tema llega con nombres distintos —el enunciado oficial («Los
 * Números decimales»), el de la ampliación («Adición y sustracción de números
 * decimales») o el que el maestro escribió en su PDC—: cada tema se reconoce
 * por sus palabras (ver bancoPreguntas/index.js).
 *
 * `fuertes` bastan para que un contenido traiga el tema; `debiles` sólo cuentan
 * si ningún otro tema reconoce el contenido con una fuerte: «Adición de números
 * naturales» es de adición, no de lectura de números. `no` descarta el tema: la
 * «adición de fracciones» no es la de números naturales.
 *
 * Cada pregunta: `p` el enunciado, `o` las alternativas, `r` la correcta (tal
 * cual está en `o`). Sin dibujos ni símbolos que la hoja impresa no muestre.
 * Notación boliviana: punto de miles (10.000) y coma decimal (2,5).
 */

const SIN_FRACCIONES = [/fracci/, /decimal/]

export const MATEMATICA_4 = [
  {
    id: 'lectura',
    nombre: 'Números de 4 y 5 cifras: lectura, antecesor y sucesor',
    fuertes: [/antecesor/, /sucesor/, /lectura y escritura de numeros/],
    debiles: [/numeros naturales/, /digitos/, /hasta 10\.000/],
    no: SIN_FRACCIONES,
    preguntas: [
      {
        p: '¿Cuál es el sucesor de 45.999?',
        o: ['45.998', '45.000', '46.000', '46.999'],
        r: '46.000',
      },
      {
        p: '¿Cuál es el antecesor de 30.000?',
        o: ['20.999', '29.000', '29.999', '30.001'],
        r: '29.999',
      },
      {
        p: '¿Cómo se escribe con cifras «cuarenta y dos mil trescientos cinco»?',
        o: ['4.235', '42.305', '42.350', '420.305'],
        r: '42.305',
      },
      {
        p: '¿Cómo se lee 70.408?',
        o: [
          'Siete mil cuatrocientos ocho',
          'Setenta mil cuarenta y ocho',
          'Setenta mil cuatrocientos ocho',
          'Setecientos cuatro mil ocho',
        ],
        r: 'Setenta mil cuatrocientos ocho',
      },
      {
        p: '¿Qué número va entre 18.499 y 18.501?',
        o: ['18.400', '18.498', '18.500', '18.510'],
        r: '18.500',
      },
      {
        p: 'El antecesor de un número es 9.999. ¿Cuál es el número?',
        o: ['9.000', '9.998', '10.000', '10.999'],
        r: '10.000',
      },
    ],
  },
  {
    id: 'posicional',
    nombre: 'Valor posicional',
    fuertes: [/valor posicional/, /centena de mil/, /unidad de millon/],
    preguntas: [
      { p: 'En 58.347, ¿qué valor tiene la cifra 8?', o: ['8', '80', '800', '8.000'], r: '8.000' },
      { p: 'En 304.612, ¿qué cifra está en la centena de mil?', o: ['0', '3', '4', '6'], r: '3' },
      {
        p: '¿Cuántas unidades tiene una unidad de millón?',
        o: ['1.000', '10.000', '100.000', '1.000.000'],
        r: '1.000.000',
      },
      {
        p: '¿Qué número forman 6 decenas de mil, 2 unidades de mil, 5 centenas y 9 unidades?',
        o: ['6.259', '62.509', '62.590', '625.009'],
        r: '62.509',
      },
      {
        p: '¿Cuál es la descomposición de 27.060?',
        o: ['20.000 + 7.000 + 60', '20.000 + 7.000 + 600', '2.000 + 700 + 60', '20.000 + 70 + 6'],
        r: '20.000 + 7.000 + 60',
      },
      {
        p: '¿Cuántas centenas de mil hay en una unidad de millón?',
        o: ['1', '10', '100', '1.000'],
        r: '10',
      },
    ],
  },
  {
    id: 'orden',
    nombre: 'Comparación y orden de números',
    fuertes: [/\bcompar/, /\borden/],
    no: SIN_FRACCIONES,
    preguntas: [
      { p: '¿Qué signo va entre 45.230 y 45.320? (45.230 __ 45.320)', o: ['<', '>', '='], r: '<' },
      { p: '¿Cuál es el número mayor?', o: ['9.999', '89.999', '90.000', '90.001'], r: '90.001' },
      { p: '¿Cuál es el número menor?', o: ['12.045', '12.054', '12.405', '12.450'], r: '12.045' },
      {
        p: '¿Qué lista está ordenada de menor a mayor?',
        o: [
          '3.508 – 3.580 – 3.805',
          '3.580 – 3.508 – 3.805',
          '3.805 – 3.580 – 3.508',
          '3.508 – 3.805 – 3.580',
        ],
        r: '3.508 – 3.580 – 3.805',
      },
      {
        p: 'Al comparar 67.391 con 67.319, ¿en qué cifra se ve cuál es mayor?',
        o: ['Decenas de mil', 'Unidades de mil', 'Centenas', 'Decenas'],
        r: 'Decenas',
      },
      {
        p: 'Un municipio tiene 24.870 habitantes y otro 24.087. ¿Cuál tiene más?',
        o: ['El de 24.870', 'El de 24.087', 'Tienen los mismos'],
        r: 'El de 24.870',
      },
    ],
  },
  {
    id: 'adicion',
    nombre: 'Adición y sus propiedades',
    fuertes: [/\badicion/, /\bsuma/, /conmutativa/, /asociativa/, /elemento neutro/],
    no: SIN_FRACCIONES,
    preguntas: [
      { p: '4.567 + 2.785 =', o: ['6.242', '7.252', '7.352', '7.452'], r: '7.352' },
      { p: '23.408 + 15.796 =', o: ['38.104', '38.204', '39.204', '39.214'], r: '39.204' },
      {
        p: '125 + 0 = 125. ¿Qué propiedad de la adición es?',
        o: ['Conmutativa', 'Asociativa', 'Elemento neutro'],
        r: 'Elemento neutro',
      },
      {
        p: '340 + 560 = 560 + 340. ¿Qué propiedad de la adición es?',
        o: ['Conmutativa', 'Asociativa', 'Elemento neutro'],
        r: 'Conmutativa',
      },
      {
        p: '(200 + 300) + 500 = 200 + (300 + 500). ¿Qué propiedad de la adición es?',
        o: ['Conmutativa', 'Asociativa', 'Elemento neutro'],
        r: 'Asociativa',
      },
      {
        p: 'Una cooperativa vendió 12.350 kg de papa en marzo y 9.875 kg en abril. ¿Cuántos kilos vendió en total?',
        o: ['21.225 kg', '22.115 kg', '22.225 kg', '23.225 kg'],
        r: '22.225 kg',
      },
    ],
  },
  {
    id: 'sustraccion',
    nombre: 'Sustracción y operaciones combinadas',
    fuertes: [/sustraccion/, /\bresta/, /combinadas/],
    no: SIN_FRACCIONES,
    preguntas: [
      { p: '8.000 - 2.645 =', o: ['5.355', '5.365', '5.455', '6.355'], r: '5.355' },
      { p: '50.312 - 27.508 =', o: ['22.804', '22.814', '23.804', '27.804'], r: '22.804' },
      { p: '3.500 + 1.200 - 800 =', o: ['2.500', '3.900', '4.700', '5.500'], r: '3.900' },
      { p: '10.000 - 4.000 + 2.500 =', o: ['3.500', '6.500', '8.500', '16.500'], r: '8.500' },
      {
        p: 'Si 7.450 - 2.380 = 5.070, ¿qué cuenta lo comprueba?',
        o: ['5.070 + 2.380 = 7.450', '5.070 - 2.380 = 2.690', '7.450 + 2.380 = 9.830'],
        r: '5.070 + 2.380 = 7.450',
      },
      {
        p: 'Doña Rosa tenía Bs 15.000 y gastó Bs 6.750 en semillas. ¿Cuánto le queda?',
        o: ['Bs 8.250', 'Bs 8.350', 'Bs 9.250', 'Bs 21.750'],
        r: 'Bs 8.250',
      },
      {
        p: 'Un camión lleva 12.000 kg. Descarga 4.500 kg y después carga 2.300 kg. ¿Cuántos kilos lleva ahora?',
        o: ['5.200 kg', '9.800 kg', '14.200 kg', '18.800 kg'],
        r: '9.800 kg',
      },
    ],
  },
  {
    id: 'tablas',
    nombre: 'Multiplicación: tablas del 6 al 9',
    fuertes: [/\btablas/],
    preguntas: [
      { p: '7 × 8 =', o: ['48', '54', '56', '63'], r: '56' },
      { p: '9 × 6 =', o: ['45', '54', '56', '63'], r: '54' },
      { p: '8 × 9 =', o: ['63', '64', '72', '81'], r: '72' },
      { p: '47 × 6 =', o: ['242', '272', '282', '288'], r: '282' },
      {
        p: 'En cada caja hay 35 huevos. ¿Cuántos huevos hay en 6 cajas?',
        o: ['180', '200', '210', '215'],
        r: '210',
      },
      { p: '¿Qué número multiplicado por 7 da 63?', o: ['6', '7', '8', '9'], r: '9' },
    ],
  },
  {
    id: 'multiplicacion',
    nombre: 'Multiplicación por varias cifras y sus propiedades',
    fuertes: [/multiplica/, /\bmultiplos/, /distributiva/, /exclusion del 9/],
    no: SIN_FRACCIONES,
    preguntas: [
      { p: '245 × 12 =', o: ['2.450', '2.840', '2.940', '3.940'], r: '2.940' },
      { p: '32 × 125 =', o: ['400', '3.750', '4.000', '4.125'], r: '4.000' },
      { p: '125 × 1.000 =', o: ['1.250', '12.500', '125.000', '1.250.000'], r: '125.000' },
      {
        p: '6 × (10 + 3) = 6 × 10 + 6 × 3. ¿Qué propiedad es?',
        o: ['Conmutativa', 'Asociativa', 'Distributiva', 'Elemento neutro'],
        r: 'Distributiva',
      },
      {
        p: '(2 × 5) × 7 = 2 × (5 × 7). ¿Qué propiedad es?',
        o: ['Conmutativa', 'Asociativa', 'Distributiva', 'Elemento neutro'],
        r: 'Asociativa',
      },
      { p: '¿Cuál es múltiplo de 7?', o: ['48', '49', '50', '51'], r: '49' },
      {
        p: 'Una granja recoge 144 huevos por día. ¿Cuántos recoge en 30 días?',
        o: ['432', '3.420', '4.220', '4.320'],
        r: '4.320',
      },
    ],
  },
  {
    id: 'division',
    nombre: 'División exacta e inexacta',
    fuertes: [/division/, /divisor/, /cociente/, /reparto/],
    no: SIN_FRACCIONES,
    preguntas: [
      { p: '84 ÷ 4 =', o: ['20', '21', '24', '41'], r: '21' },
      { p: '945 ÷ 9 =', o: ['15', '105', '150', '1.005'], r: '105' },
      { p: '1.250 ÷ 25 =', o: ['5', '50', '52', '500'], r: '50' },
      { p: '2.500 ÷ 125 =', o: ['2', '20', '25', '200'], r: '20' },
      { p: 'Al dividir 47 entre 5, ¿cuál es el residuo?', o: ['0', '1', '2', '3'], r: '2' },
      {
        p: '¿Cuál de estas divisiones es exacta?',
        o: ['36 ÷ 5', '42 ÷ 8', '54 ÷ 6', '29 ÷ 4'],
        r: '54 ÷ 6',
      },
      {
        p: 'Se reparten 1.236 kg de quinua en bolsas de 12 kg. ¿Cuántas bolsas se llenan?',
        o: ['13', '103', '130', '1.030'],
        r: '103',
      },
      {
        p: 'En una división el divisor es 8, el cociente 12 y el residuo 3. ¿Cuál es el dividendo?',
        o: ['23', '96', '99', '104'],
        r: '99',
      },
    ],
  },
  {
    id: 'romanos',
    nombre: 'Números romanos hasta el mil',
    fuertes: [/romanos/],
    preguntas: [
      { p: '¿Qué número es XIV?', o: ['14', '16', '41', '104'], r: '14' },
      {
        p: '¿Cómo se escribe 49 en números romanos?',
        o: ['IL', 'XLIX', 'XXXXIX', 'LIX'],
        r: 'XLIX',
      },
      { p: '¿Cómo se escribe 90 en números romanos?', o: ['LXL', 'XC', 'LXXXX', 'CX'], r: 'XC' },
      { p: '¿Qué número es CD?', o: ['150', '400', '500', '600'], r: '400' },
      { p: '¿Qué número es DCCLX?', o: ['560', '740', '760', '1.260'], r: '760' },
      { p: '¿Qué número es M?', o: ['50', '100', '500', '1.000'], r: '1.000' },
      { p: '¿Cuál de estas letras nunca se repite?', o: ['I', 'X', 'C', 'V'], r: 'V' },
    ],
  },
  {
    id: 'medidas',
    nombre: 'Medidas de longitud, masa y capacidad',
    fuertes: [
      /longitud/,
      /\bmasa\b/,
      /\bpeso\b/,
      /capacidad/,
      /no convencional/,
      /nypios/,
      /sistema internacional/,
      /\bmetros?\b/,
      /kilogram/,
      /\blitros?\b/,
      /^medidas\b/,
    ],
    debiles: [/medida/, /equivalencia/, /conversion/],
    preguntas: [
      { p: '1 kilómetro, ¿cuántos metros son?', o: ['10', '100', '1.000', '10.000'], r: '1.000' },
      { p: '3 metros, ¿cuántos centímetros son?', o: ['3', '30', '300', '3.000'], r: '300' },
      { p: '2 kilogramos, ¿cuántos gramos son?', o: ['20', '200', '2.000', '20.000'], r: '2.000' },
      { p: '1 litro, ¿cuántos mililitros son?', o: ['10', '100', '1.000', '10.000'], r: '1.000' },
      {
        p: '4.500 metros son…',
        o: ['45 km', '4 km y 50 m', '4 km y 500 m', '450 km'],
        r: '4 km y 500 m',
      },
      {
        p: '¿Con qué unidad medirías el agua de un turril?',
        o: ['Metro', 'Kilogramo', 'Litro', 'Hora'],
        r: 'Litro',
      },
      {
        p: 'En los mercados, ¿cuántas libras tiene una arroba?',
        o: ['4', '12', '25', '100'],
        r: '25',
      },
      {
        p: '¿Cuál es una medida no convencional?',
        o: ['El palmo', 'El metro', 'El kilogramo', 'El litro'],
        r: 'El palmo',
      },
    ],
  },
  {
    id: 'tiempo',
    nombre: 'Medidas de tiempo',
    fuertes: [/tiempo/, /\bhoras?\b/, /minutos/],
    preguntas: [
      { p: '1 hora, ¿cuántos minutos son?', o: ['24', '60', '100', '3.600'], r: '60' },
      { p: '3 horas, ¿cuántos minutos son?', o: ['120', '160', '180', '300'], r: '180' },
      { p: '240 segundos, ¿cuántos minutos son?', o: ['2', '4', '24', '40'], r: '4' },
      { p: '2 semanas, ¿cuántos días son?', o: ['7', '12', '14', '15'], r: '14' },
      { p: 'Un siglo, ¿cuántos años son?', o: ['10', '12', '100', '1.000'], r: '100' },
      { p: 'Un año, ¿cuántos meses tiene?', o: ['10', '12', '52', '365'], r: '12' },
      {
        p: 'La clase empieza a las 8:15 y dura 90 minutos. ¿A qué hora termina?',
        o: ['9:05', '9:15', '9:45', '10:15'],
        r: '9:45',
      },
    ],
  },
  {
    id: 'dinero',
    nombre: 'El dinero',
    fuertes: [/dinero/, /monetari/, /moneda/, /boliviano/],
    preguntas: [
      { p: '1 boliviano, ¿cuántos centavos son?', o: ['10', '50', '100', '1.000'], r: '100' },
      {
        p: 'Compro pan por Bs 3,50 y pago con Bs 5. ¿Cuánto me dan de cambio?',
        o: ['Bs 1,00', 'Bs 1,50', 'Bs 2,50', 'Bs 8,50'],
        r: 'Bs 1,50',
      },
      {
        p: 'Tengo 3 billetes de Bs 20 y 2 monedas de Bs 5. ¿Cuánto dinero tengo?',
        o: ['Bs 25', 'Bs 65', 'Bs 70', 'Bs 80'],
        r: 'Bs 70',
      },
      {
        p: 'Un cuaderno cuesta Bs 12. ¿Cuánto cuestan 8 cuadernos?',
        o: ['Bs 20', 'Bs 86', 'Bs 96', 'Bs 108'],
        r: 'Bs 96',
      },
      { p: '¿Cuántas monedas de 50 centavos hacen Bs 3?', o: ['3', '5', '6', '15'], r: '6' },
      {
        p: 'Bs 200 se reparten por igual entre 4 hermanos. ¿Cuánto recibe cada uno?',
        o: ['Bs 40', 'Bs 50', 'Bs 196', 'Bs 800'],
        r: 'Bs 50',
      },
    ],
  },
  {
    id: 'poligonos',
    nombre: 'Polígonos, triángulos y perímetro',
    fuertes: [
      /poligono/,
      /triangulo/,
      /cuadrilatero/,
      /paralelogramo/,
      /figuras planas/,
      /perimetro/,
    ],
    preguntas: [
      { p: '¿Cuántos lados tiene un pentágono?', o: ['4', '5', '6', '8'], r: '5' },
      {
        p: 'Un triángulo con sus tres lados iguales se llama…',
        o: ['Equilátero', 'Isósceles', 'Escaleno', 'Rectángulo'],
        r: 'Equilátero',
      },
      {
        p: 'Un triángulo con un ángulo recto se llama…',
        o: ['Acutángulo', 'Obtusángulo', 'Rectángulo', 'Equilátero'],
        r: 'Rectángulo',
      },
      {
        p: '¿Qué cuadrilátero tiene sólo un par de lados paralelos?',
        o: ['Cuadrado', 'Rombo', 'Trapecio', 'Rectángulo'],
        r: 'Trapecio',
      },
      {
        p: '¿Cuál NO es un polígono?',
        o: ['Triángulo', 'Círculo', 'Hexágono', 'Rombo'],
        r: 'Círculo',
      },
      {
        p: 'Un cuadrado mide 7 cm de lado. ¿Cuál es su perímetro?',
        o: ['14 cm', '21 cm', '28 cm', '49 cm'],
        r: '28 cm',
      },
      {
        p: 'Un terreno rectangular mide 12 m de largo y 5 m de ancho. ¿Cuál es su perímetro?',
        o: ['17 m', '29 m', '34 m', '60 m'],
        r: '34 m',
      },
      {
        p: 'Un triángulo tiene lados de 6 cm, 6 cm y 4 cm. ¿Cuál es su perímetro?',
        o: ['12 cm', '16 cm', '18 cm', '24 cm'],
        r: '16 cm',
      },
    ],
  },
  {
    id: 'area',
    nombre: 'Área de figuras planas',
    fuertes: [/\barea\b/, /superficie/],
    preguntas: [
      {
        p: '¿Cuál es el área de un rectángulo de 8 m de largo y 5 m de ancho?',
        o: ['13 m²', '26 m²', '40 m²', '45 m²'],
        r: '40 m²',
      },
      {
        p: '¿Cuál es el área de un cuadrado de 6 cm de lado?',
        o: ['12 cm²', '24 cm²', '36 cm²', '66 cm²'],
        r: '36 cm²',
      },
      { p: '¿Con qué unidad se mide el área?', o: ['m', 'm²', 'kg', 'litros'], r: 'm²' },
      {
        p: 'Un huerto mide 10 m por 7 m. ¿Cuántos metros cuadrados hay para sembrar?',
        o: ['17 m²', '34 m²', '70 m²', '77 m²'],
        r: '70 m²',
      },
      {
        p: 'Un patio cuadrado mide 9 m de lado. ¿Cuál es su área?',
        o: ['18 m²', '36 m²', '81 m²', '99 m²'],
        r: '81 m²',
      },
      {
        p: 'Una figura está formada por 12 cuadraditos de 1 cm² cada uno. ¿Cuál es su área?',
        o: ['1 cm²', '4 cm²', '12 cm²', '24 cm²'],
        r: '12 cm²',
      },
    ],
  },
  {
    id: 'cuerpos',
    nombre: 'Cuerpos geométricos',
    fuertes: [/prisma/, /piramide/, /cuerpos/, /paralelepipedo/, /cilindro/, /esfera/, /\bcono\b/],
    preguntas: [
      { p: '¿Cuántas caras tiene un cubo?', o: ['4', '6', '8', '12'], r: '6' },
      { p: '¿Cuántas aristas tiene un cubo?', o: ['6', '8', '12', '24'], r: '12' },
      {
        p: 'Una caja de zapatos tiene forma de paralelepípedo. ¿Cuántos vértices tiene?',
        o: ['6', '8', '10', '12'],
        r: '8',
      },
      {
        p: 'Una pirámide de base cuadrada, ¿cuántas caras tiene?',
        o: ['4', '5', '6', '8'],
        r: '5',
      },
      {
        p: '¿Qué cuerpo tiene la forma de una pelota?',
        o: ['Cono', 'Cilindro', 'Esfera', 'Pirámide'],
        r: 'Esfera',
      },
      {
        p: 'Una lata de leche tiene forma de…',
        o: ['Cubo', 'Cilindro', 'Cono', 'Prisma triangular'],
        r: 'Cilindro',
      },
      { p: '¿Cuál es un cuerpo redondo?', o: ['Cubo', 'Prisma', 'Pirámide', 'Cono'], r: 'Cono' },
    ],
  },
  {
    id: 'fracciones',
    nombre: 'Fracciones: clases, equivalentes, amplificación y reducción',
    fuertes: [/fracci/, /equivalentes/, /amplificacion/, /reduccion/],
    preguntas: [
      { p: 'En la fracción 3/8, ¿cuál es el denominador?', o: ['3', '5', '8', '11'], r: '8' },
      { p: '¿Cuál es una fracción impropia?', o: ['2/5', '7/4', '1/3', '3/8'], r: '7/4' },
      { p: '¿Cuál es una fracción aparente?', o: ['6/3', '5/4', '1/2', '3/7'], r: '6/3' },
      { p: '¿Qué fracción es equivalente a 1/2?', o: ['2/3', '3/6', '2/5', '1/4'], r: '3/6' },
      {
        p: 'Si amplificas 2/3 por 4, ¿qué fracción sale?',
        o: ['6/7', '8/12', '8/3', '2/12'],
        r: '8/12',
      },
      {
        p: 'Si reduces 10/15 a su mínima expresión, ¿qué fracción sale?',
        o: ['1/5', '2/3', '3/5', '5/3'],
        r: '2/3',
      },
      {
        p: '2 enteros y 1/4, como fracción impropia, es…',
        o: ['3/4', '6/4', '8/4', '9/4'],
        r: '9/4',
      },
      {
        p: 'Una torta se partió en 8 pedazos iguales y se comieron 3. ¿Qué fracción queda?',
        o: ['3/8', '5/8', '3/5', '8/5'],
        r: '5/8',
      },
    ],
  },
  {
    id: 'homogeneas',
    nombre: 'Operaciones con fracciones homogéneas',
    fuertes: [/homogeneas/],
    preguntas: [
      {
        p: '¿Cuáles son fracciones homogéneas?',
        o: ['2/5 y 3/5', '2/5 y 2/3', '1/4 y 1/2', '3/7 y 7/3'],
        r: '2/5 y 3/5',
      },
      { p: '2/7 + 3/7 =', o: ['1/7', '5/14', '5/7', '6/7'], r: '5/7' },
      { p: '3/5 + 4/5 =', o: ['1/5', '7/10', '7/5', '12/5'], r: '7/5' },
      { p: '8/9 - 5/9 =', o: ['3/0', '3/9', '3/18', '13/9'], r: '3/9' },
      { p: '2/5 × 3/5 =', o: ['5/10', '6/5', '5/25', '6/25'], r: '6/25' },
      { p: '6/7 ÷ 2/7 =', o: ['3', '3/7', '8/7', '12/49'], r: '3' },
      {
        p: 'Don Juan sembró papa en 3/10 de su terreno y haba en 4/10. ¿Qué parte del terreno sembró?',
        o: ['1/10', '7/20', '7/10', '12/10'],
        r: '7/10',
      },
    ],
  },
  {
    id: 'decimales',
    nombre: 'Números decimales',
    fuertes: [/decimal/],
    preguntas: [
      {
        p: '¿Cómo se lee 0,7?',
        o: ['Siete décimos', 'Siete centésimos', 'Siete enteros', 'Setenta décimos'],
        r: 'Siete décimos',
      },
      { p: '3/10 escrito como número decimal es…', o: ['0,03', '0,3', '3,0', '3,10'], r: '0,3' },
      {
        p: '25/100 escrito como número decimal es…',
        o: ['0,025', '0,25', '2,5', '25,0'],
        r: '0,25',
      },
      { p: '¿Cuál es el número mayor?', o: ['0,09', '0,405', '0,45', '0,5'], r: '0,5' },
      {
        p: 'En la recta numérica, ¿qué número está entre 1 y 2?',
        o: ['0,5', '1,5', '2,5', '12'],
        r: '1,5',
      },
      { p: '2,5 + 1,3 =', o: ['3,08', '3,8', '4,8', '38'], r: '3,8' },
      { p: '5,6 - 2,4 =', o: ['2,2', '3,02', '3,2', '8,0'], r: '3,2' },
      {
        p: 'Compro arroz por Bs 4,50 y azúcar por Bs 3,20. ¿Cuánto pago en total?',
        o: ['Bs 1,30', 'Bs 7,07', 'Bs 7,70', 'Bs 77'],
        r: 'Bs 7,70',
      },
    ],
  },
  {
    id: 'graficos',
    nombre: 'Datos, gráficos y patrones',
    fuertes: [/grafic/, /pictograma/, /\bbarras/, /\bdatos\b/, /patrones/],
    preguntas: [
      {
        p: '¿Qué gráfico usa dibujos para mostrar cantidades?',
        o: ['Pictograma', 'Gráfico de barras', 'Gráfico circular', 'Gráfico de líneas'],
        r: 'Pictograma',
      },
      {
        p: 'En un pictograma cada dibujo de mazorca vale 10 mazorcas. Si hay 4 dibujos, ¿cuántas mazorcas son?',
        o: ['4', '14', '40', '400'],
        r: '40',
      },
      {
        p: '¿Qué gráfico muestra mejor cómo cambia la temperatura día tras día?',
        o: ['Pictograma', 'Gráfico circular', 'Gráfico de líneas'],
        r: 'Gráfico de líneas',
      },
      {
        p: 'Un gráfico circular muestra a 40 estudiantes. La mitad del círculo es «fútbol». ¿Cuántos eligieron fútbol?',
        o: ['10', '20', '30', '40'],
        r: '20',
      },
      {
        p: 'Un gráfico de barras muestra las ventas: lunes 12, martes 18, miércoles 9. ¿Cuántas más se vendieron el martes que el miércoles?',
        o: ['3', '6', '9', '27'],
        r: '9',
      },
      { p: '¿Qué número sigue? 5, 10, 15, 20, …', o: ['21', '25', '30', '40'], r: '25' },
      { p: '¿Qué número sigue? 3, 6, 12, 24, …', o: ['27', '30', '36', '48'], r: '48' },
    ],
  },
  {
    id: 'lineas',
    nombre: 'Rectas, semirrectas y segmentos',
    fuertes: [
      /semirrecta/,
      /segmento/,
      /lineas y puntos/,
      /\brectas\b/,
      /paralel/,
      /perpendicular/,
    ],
    no: [/paralelogramo/],
    preguntas: [
      {
        p: 'Una línea que tiene principio y fin se llama…',
        o: ['Recta', 'Semirrecta', 'Segmento'],
        r: 'Segmento',
      },
      {
        p: 'Una línea que tiene principio pero no tiene fin se llama…',
        o: ['Recta', 'Semirrecta', 'Segmento'],
        r: 'Semirrecta',
      },
      {
        p: 'Una línea que no tiene principio ni fin se llama…',
        o: ['Recta', 'Semirrecta', 'Segmento'],
        r: 'Recta',
      },
      {
        p: 'Dos rectas que nunca se cortan son…',
        o: ['Paralelas', 'Perpendiculares', 'Secantes'],
        r: 'Paralelas',
      },
      {
        p: 'Dos rectas que se cortan formando un ángulo recto son…',
        o: ['Paralelas', 'Perpendiculares', 'Curvas'],
        r: 'Perpendiculares',
      },
      { p: '¿Cuántos puntos hacen falta para trazar una recta?', o: ['1', '2', '3', '4'], r: '2' },
    ],
  },
]
