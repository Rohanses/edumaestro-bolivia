/**
 * Banco de preguntas de Matemática 1.° de Secundaria, por tema.
 *
 * Mismas reglas que el de 4.° de Primaria (ver matematica4.js): cada tema se
 * reconoce por las palabras del contenido del PDC, no por un título exacto;
 * `p` enunciado, `o` alternativas, `r` la correcta tal cual está en `o`.
 *
 * Los temas siguen los contenidos del 1.° año de los Planes y Programas de
 * Secundaria (RM 1040/2022): enteros, geometría plana, plano cartesiano,
 * racionales y decimales, proporcionalidad y triángulos.
 *
 * Sólo letras que la hoja impresa dibuja (WinAnsi): «-» para restar y negativos,
 * «x» para multiplicar, «^» para los exponentes de 10, «²» y «³», y nunca «√» ni «π», que salen como
 * basura: se escriben «raíz cuadrada de» y «3,14». Coma decimal y punto de miles.
 */

export const MATEMATICA_SEC_1 = [
  {
    id: 'enteros',
    nombre: 'Números enteros: conjunto, recta numérica y orden',
    fuertes: [
      /(origen|conjunto) de los numeros enteros/,
      /numeros enteros en la recta/,
      /orden de los numeros enteros/,
      /valor absoluto/,
    ],
    debiles: [/numeros enteros/],
    preguntas: [
      {
        p: 'Una temperatura de 5 grados bajo cero en El Alto se escribe:',
        o: ['5', '-5', '+5', '0,5'],
        r: '-5',
      },
      {
        p: '¿Cuál es el valor absoluto de -12?',
        o: ['-12', '0', '12', '1/12'],
        r: '12',
      },
      {
        p: '¿Cuál de estos números es el MENOR?',
        o: ['-3', '-8', '0', '2'],
        r: '-8',
      },
      {
        p: 'En la recta numérica, ¿qué número está 4 lugares a la izquierda de 1?',
        o: ['5', '-4', '-3', '3'],
        r: '-3',
      },
      {
        p: '¿Cuál es el opuesto de 7?',
        o: ['-7', '7', '1/7', '0'],
        r: '-7',
      },
      {
        p: '¿Qué orden es correcto, de menor a mayor?',
        o: ['-1, -5, 0, 3', '-5, -1, 0, 3', '0, -1, -5, 3', '3, 0, -1, -5'],
        r: '-5, -1, 0, 3',
      },
    ],
  },
  {
    id: 'operaciones-enteros',
    nombre: 'Operaciones con números enteros',
    fuertes: [
      /operaciones con numeros enteros/,
      /calculo mental con numeros enteros/,
      /(adicion|sustraccion|multiplicacion|division|potenciacion|radicacion) de (los )?numeros enteros/,
    ],
    preguntas: [
      { p: '¿Cuánto es (-8) + 5?', o: ['-13', '-3', '3', '13'], r: '-3' },
      { p: '¿Cuánto es (-6) - (-10)?', o: ['-16', '-4', '4', '16'], r: '4' },
      { p: '¿Cuánto es (-4) x (-7)?', o: ['-28', '-11', '11', '28'], r: '28' },
      { p: '¿Cuánto es (-36) ÷ 9?', o: ['-4', '4', '-27', '27'], r: '-4' },
      { p: '¿Cuánto es (-2)³?', o: ['-8', '-6', '6', '8'], r: '-8' },
      {
        p: 'Un buzo está a 15 m bajo el nivel del lago y sube 9 m. ¿A qué nivel queda?',
        o: ['-24 m', '-6 m', '6 m', '24 m'],
        r: '-6 m',
      },
    ],
  },
  {
    id: 'geometria-basica',
    nombre: 'Recta, semirrecta y segmento',
    fuertes: [
      /definiciones basicas de geometria/,
      /semi ?rr?ecta/,
      /operaciones con segmentos/,
      /\bsegmentos?\b/,
    ],
    no: [/poligonos/, /cartesiano/],
    preguntas: [
      {
        p: '¿Qué figura tiene un punto de origen y se extiende sin fin en un solo sentido?',
        o: ['La recta', 'La semirrecta', 'El segmento', 'El ángulo'],
        r: 'La semirrecta',
      },
      {
        p: '¿Qué figura tiene dos extremos y se puede medir?',
        o: ['La recta', 'La semirrecta', 'El segmento', 'El plano'],
        r: 'El segmento',
      },
      {
        p: 'Si AB = 7 cm y BC = 5 cm, con A, B y C en ese orden sobre una recta, ¿cuánto mide AC?',
        o: ['2 cm', '5 cm', '12 cm', '35 cm'],
        r: '12 cm',
      },
      {
        p: 'Un segmento de 18 cm se divide en dos partes iguales. ¿Cuánto mide cada parte?',
        o: ['6 cm', '9 cm', '12 cm', '36 cm'],
        r: '9 cm',
      },
      {
        p: '¿Cuántas rectas pasan por dos puntos distintos?',
        o: ['Ninguna', 'Una sola', 'Dos', 'Infinitas'],
        r: 'Una sola',
      },
      {
        p: 'Si AC = 20 cm y AB = 8 cm, con B entre A y C, ¿cuánto mide BC?',
        o: ['8 cm', '12 cm', '20 cm', '28 cm'],
        r: '12 cm',
      },
    ],
  },
  {
    id: 'angulos',
    nombre: 'Ángulos: definición y clasificación',
    fuertes: [/angulo/],
    no: [/triangulo/],
    preguntas: [
      {
        p: '¿Cómo se llama un ángulo que mide 90°?',
        o: ['Agudo', 'Recto', 'Obtuso', 'Llano'],
        r: 'Recto',
      },
      {
        p: 'Un ángulo de 130° es:',
        o: ['Agudo', 'Recto', 'Obtuso', 'Llano'],
        r: 'Obtuso',
      },
      {
        p: '¿Cuál es el complemento de un ángulo de 35°?',
        o: ['55°', '65°', '145°', '325°'],
        r: '55°',
      },
      {
        p: '¿Cuál es el suplemento de un ángulo de 110°?',
        o: ['20°', '70°', '90°', '250°'],
        r: '70°',
      },
      {
        p: '¿Cuántos grados mide un ángulo llano?',
        o: ['90°', '180°', '270°', '360°'],
        r: '180°',
      },
      {
        p: 'A las 3 en punto, ¿qué ángulo forman las agujas del reloj?',
        o: ['30°', '45°', '90°', '180°'],
        r: '90°',
      },
    ],
  },
  {
    id: 'cartesiano',
    nombre: 'Plano cartesiano y par ordenado',
    fuertes: [
      /plano cartesiano/,
      /par(es)? ordenados?/,
      /distancias? entre (dos )?puntos/,
      /rectas paralelas y perpendiculares/,
      /puntos, segmentos, rectas y poligonos/,
    ],
    preguntas: [
      {
        p: 'En el par ordenado (3, -2), ¿cuál es la abscisa?',
        o: ['-2', '3', '1', '5'],
        r: '3',
      },
      {
        p: '¿En qué cuadrante está el punto (-4, 5)?',
        o: ['Primero', 'Segundo', 'Tercero', 'Cuarto'],
        r: 'Segundo',
      },
      {
        p: '¿Qué distancia hay entre los puntos (2, 1) y (9, 1)?',
        o: ['2', '7', '9', '11'],
        r: '7',
      },
      {
        p: '¿Qué distancia hay entre los puntos (0, -3) y (0, 4)?',
        o: ['1', '3', '4', '7'],
        r: '7',
      },
      {
        p: '¿Dónde está el punto (0, 0)?',
        o: ['En el eje X', 'En el origen', 'En el primer cuadrante', 'En el eje Y, arriba'],
        r: 'En el origen',
      },
      {
        p: 'Dos rectas que se cortan formando ángulos de 90° son:',
        o: ['Paralelas', 'Perpendiculares', 'Coincidentes', 'Curvas'],
        r: 'Perpendiculares',
      },
    ],
  },
  {
    id: 'racionales',
    nombre: 'Números racionales: fracciones, recta y orden',
    fuertes: [
      /(origen|conjunto) de los numeros racionales/,
      /numeros racionales en la recta/,
      /orden de los numeros racionales/,
      /simplificacion de fracciones/,
      /fracciones propias/,
      /fracciones equivalentes/,
    ],
    debiles: [/numeros racionales/, /fracciones/],
    preguntas: [
      {
        p: '¿Cuál es la fracción 18/24 simplificada al máximo?',
        o: ['9/12', '6/8', '3/4', '2/3'],
        r: '3/4',
      },
      {
        p: '¿Cuál de estas fracciones es impropia?',
        o: ['2/5', '7/9', '9/4', '1/3'],
        r: '9/4',
      },
      {
        p: '¿Cómo se escribe 11/4 como número mixto?',
        o: ['2 1/4', '2 3/4', '3 1/4', '1 7/4'],
        r: '2 3/4',
      },
      {
        p: '¿Cuál es MAYOR?',
        o: ['2/3', '3/5', '1/2', '4/9'],
        r: '2/3',
      },
      {
        p: '¿Qué fracción es equivalente a 2/5?',
        o: ['4/10', '4/5', '2/10', '5/2'],
        r: '4/10',
      },
      {
        p: '¿Entre qué números enteros está -3/2 en la recta numérica?',
        o: ['Entre 0 y 1', 'Entre 1 y 2', 'Entre -1 y 0', 'Entre -2 y -1'],
        r: 'Entre -2 y -1',
      },
    ],
  },
  {
    id: 'operaciones-racionales',
    nombre: 'Operaciones con números racionales',
    fuertes: [
      /operaciones con (los )?numeros racionales/,
      /(adicion|suma|sustraccion|resta|multiplicacion|division) de fracciones/,
      /operaciones con fracciones/,
    ],
    preguntas: [
      { p: '¿Cuánto es 1/2 + 1/3?', o: ['2/5', '1/6', '5/6', '2/6'], r: '5/6' },
      { p: '¿Cuánto es 3/4 - 1/6?', o: ['2/10', '7/12', '1/3', '1/2'], r: '7/12' },
      { p: '¿Cuánto es 2/3 x 9/4?', o: ['3/2', '11/7', '18/7', '8/27'], r: '3/2' },
      { p: '¿Cuánto es 5/6 ÷ 5/3?', o: ['1/2', '2', '25/18', '3/6'], r: '1/2' },
      { p: '¿Cuánto es (2/3)²?', o: ['4/6', '4/9', '2/9', '4/3'], r: '4/9' },
      {
        p: 'De un terreno, 1/4 se siembra con papa y 2/5 con haba. ¿Qué parte se sembró?',
        o: ['3/9', '3/20', '13/20', '7/20'],
        r: '13/20',
      },
    ],
  },
  {
    id: 'decimales',
    nombre: 'Números decimales y fracción generatriz',
    fuertes: [/decimal/, /fraccion generatriz/],
    preguntas: [
      {
        p: '¿Cuál es la fracción generatriz de 0,75?',
        o: ['3/4', '7/5', '75/10', '1/75'],
        r: '3/4',
      },
      {
        p: '¿Cuál es la fracción generatriz de 0,333...?',
        o: ['3/10', '1/3', '33/10', '3/100'],
        r: '1/3',
      },
      { p: '¿Cuánto es 4,25 + 1,8?', o: ['4,43', '5,05', '6,05', '6,33'], r: '6,05' },
      { p: '¿Cuánto es 2,5 x 1,2?', o: ['2,7', '3', '3,7', '30'], r: '3' },
      { p: '¿Cuál de estos números es el MAYOR?', o: ['0,9', '0,85', '0,099', '0,89'], r: '0,9' },
      {
        p: 'Un cuaderno cuesta Bs 7,50. ¿Cuánto cuestan 4 cuadernos?',
        o: ['Bs 28,00', 'Bs 28,50', 'Bs 30,00', 'Bs 30,50'],
        r: 'Bs 30,00',
      },
    ],
  },
  {
    id: 'notacion-cientifica',
    nombre: 'Notación científica',
    fuertes: [/notacion cientifica/],
    preguntas: [
      {
        p: '¿Cómo se escribe 45.000 en notación científica?',
        o: ['45 x 10^3', '4,5 x 10^3', '4,5 x 10^4', '0,45 x 10^5'],
        r: '4,5 x 10^4',
      },
      {
        p: '¿Qué número es 3,2 x 10^3?',
        o: ['320', '3.200', '32.000', '0,0032'],
        r: '3.200',
      },
      {
        p: '¿Cómo se escribe 0,0007 en notación científica?',
        o: ['7 x 10^-4', '7 x 10^4', '0,7 x 10^-3', '7 x 10^-3'],
        r: '7 x 10^-4',
      },
      {
        p: '¿Cuál de estas expresiones SÍ está en notación científica?',
        o: ['12 x 10^5', '0,6 x 10^2', '6,1 x 10^8', '61 x 10^-2'],
        r: '6,1 x 10^8',
      },
      {
        p: '¿Cuánto es (2 x 10^3) x (3 x 10^2)?',
        o: ['5 x 10^5', '6 x 10^5', '6 x 10^6', '5 x 10^6'],
        r: '6 x 10^5',
      },
      {
        p: 'Bolivia tiene unos 12.000.000 de habitantes. En notación científica son:',
        o: ['1,2 x 10^6', '1,2 x 10^7', '12 x 10^7', '1,2 x 10^8'],
        r: '1,2 x 10^7',
      },
    ],
  },
  {
    id: 'razones',
    nombre: 'Razones y proporciones',
    fuertes: [/razon(es)? y proporcion/, /proporciones/, /proporcionalidad/],
    preguntas: [
      {
        p: 'En un curso hay 12 mujeres y 18 varones. ¿Cuál es la razón entre mujeres y varones?',
        o: ['2/3', '3/2', '12/30', '1/6'],
        r: '2/3',
      },
      { p: 'En la proporción 3/5 = x/20, ¿cuánto vale x?', o: ['8', '12', '15', '100'], r: '12' },
      {
        p: '¿Cuál de estas igualdades es una proporción?',
        o: ['2/3 = 4/9', '4/6 = 6/9', '3/4 = 4/5', '5/2 = 2/5'],
        r: '4/6 = 6/9',
      },
      {
        p: 'En una proporción, el producto de los extremos es igual al producto de:',
        o: ['Los medios', 'Los antecedentes', 'Los consecuentes', 'Las razones'],
        r: 'Los medios',
      },
      {
        p: 'Una receta usa 2 tazas de harina por cada 3 huevos. ¿Cuántas tazas para 9 huevos?',
        o: ['4', '5', '6', '8'],
        r: '6',
      },
      {
        p: 'En un mapa, 1 cm representa 5 km. ¿Cuántos km son 7 cm?',
        o: ['12 km', '25 km', '35 km', '57 km'],
        r: '35 km',
      },
    ],
  },
  {
    id: 'porcentaje',
    nombre: 'Porcentaje',
    fuertes: [/porcentaje/, /tanto por ciento/],
    preguntas: [
      { p: '¿Cuánto es el 25 % de 80?', o: ['8', '20', '25', '55'], r: '20' },
      { p: '¿Cuánto es el 10 % de 350?', o: ['3,5', '35', '45', '340'], r: '35' },
      {
        p: 'Una chamarra de Bs 200 tiene 15 % de descuento. ¿Cuánto se paga?',
        o: ['Bs 30', 'Bs 170', 'Bs 185', 'Bs 230'],
        r: 'Bs 170',
      },
      {
        p: 'De 40 estudiantes, 10 llegaron tarde. ¿Qué porcentaje llegó tarde?',
        o: ['10 %', '25 %', '40 %', '75 %'],
        r: '25 %',
      },
      { p: '¿Qué fracción es el 50 %?', o: ['1/5', '1/4', '1/2', '2/5'], r: '1/2' },
      {
        p: 'Un precio de Bs 50 sube un 20 %. ¿Cuál es el precio nuevo?',
        o: ['Bs 52', 'Bs 60', 'Bs 70', 'Bs 100'],
        r: 'Bs 60',
      },
    ],
  },
  {
    id: 'regla-de-tres',
    nombre: 'Regla de tres simple y compuesta',
    fuertes: [/regla de tres/],
    preguntas: [
      {
        p: 'Si 3 kg de arroz cuestan Bs 24, ¿cuánto cuestan 5 kg?',
        o: ['Bs 30', 'Bs 35', 'Bs 40', 'Bs 45'],
        r: 'Bs 40',
      },
      {
        p: '4 albañiles hacen un muro en 6 días. ¿En cuántos días lo hacen 8 albañiles?',
        o: ['3 días', '4 días', '10 días', '12 días'],
        r: '3 días',
      },
      {
        p: 'Un auto recorre 180 km con 15 litros. ¿Cuántos km recorre con 20 litros?',
        o: ['200 km', '220 km', '240 km', '260 km'],
        r: '240 km',
      },
      {
        p: '¿Cómo es la proporcionalidad entre trabajadores y días para terminar una obra?',
        o: ['Directa', 'Inversa', 'No hay relación', 'Siempre igual'],
        r: 'Inversa',
      },
      {
        p: '6 obreros trabajando 8 horas diarias hacen una obra en 10 días. ¿En cuántos días la hacen 4 obreros trabajando 8 horas diarias?',
        o: ['12 días', '15 días', '6 días', '20 días'],
        r: '15 días',
      },
      {
        p: '2 grifos llenan un tanque en 6 horas. ¿Cuánto tardan 3 grifos iguales?',
        o: ['3 horas', '4 horas', '9 horas', '12 horas'],
        r: '4 horas',
      },
    ],
  },
  {
    id: 'triangulos',
    nombre: 'Triángulos: clasificación y congruencia',
    fuertes: [/triangulos? y su clasificacion/, /clasificacion de (los )?triangulos/, /congruen/],
    debiles: [/triangulo/],
    preguntas: [
      {
        p: '¿Cuánto suman los ángulos interiores de un triángulo?',
        o: ['90°', '180°', '270°', '360°'],
        r: '180°',
      },
      {
        p: 'Un triángulo con sus tres lados iguales se llama:',
        o: ['Isósceles', 'Escaleno', 'Equilátero', 'Rectángulo'],
        r: 'Equilátero',
      },
      {
        p: 'Dos ángulos de un triángulo miden 50° y 60°. ¿Cuánto mide el tercero?',
        o: ['50°', '60°', '70°', '110°'],
        r: '70°',
      },
      {
        p: 'Un triángulo que tiene un ángulo de 90° es:',
        o: ['Acutángulo', 'Rectángulo', 'Obtusángulo', 'Equilátero'],
        r: 'Rectángulo',
      },
      {
        p: 'Si dos triángulos tienen sus tres lados respectivamente iguales, son congruentes por el criterio:',
        o: ['LLL', 'AAA', 'LAL', 'ALA'],
        r: 'LLL',
      },
      {
        p: 'Dos triángulos congruentes tienen:',
        o: [
          'Sólo la misma forma',
          'La misma forma y el mismo tamaño',
          'Sólo el mismo perímetro',
          'Distinta forma',
        ],
        r: 'La misma forma y el mismo tamaño',
      },
    ],
  },
  {
    id: 'semejanza',
    nombre: 'Semejanza de triángulos y puntos notables',
    fuertes: [/semejan/, /puntos notables/, /rectas notables/],
    preguntas: [
      {
        p: 'Dos triángulos semejantes tienen:',
        o: [
          'El mismo tamaño',
          'La misma forma y lados proporcionales',
          'Lados iguales y ángulos distintos',
          'El mismo perímetro',
        ],
        r: 'La misma forma y lados proporcionales',
      },
      {
        p: 'Un triángulo tiene lados 3, 4 y 5. Uno semejante tiene el lado menor 6. ¿Cuánto mide su lado mayor?',
        o: ['7', '8', '10', '15'],
        r: '10',
      },
      {
        p: 'Un poste de 3 m da una sombra de 2 m. A la misma hora, un árbol da 8 m de sombra. ¿Cuánto mide el árbol?',
        o: ['10 m', '12 m', '16 m', '24 m'],
        r: '12 m',
      },
      {
        p: '¿Dónde se cortan las tres medianas de un triángulo?',
        o: ['Baricentro', 'Ortocentro', 'Incentro', 'Circuncentro'],
        r: 'Baricentro',
      },
      {
        p: '¿Dónde se cortan las tres alturas de un triángulo?',
        o: ['Baricentro', 'Ortocentro', 'Incentro', 'Circuncentro'],
        r: 'Ortocentro',
      },
      {
        p: 'El punto donde se cortan las tres bisectrices es el centro de la circunferencia inscrita. Se llama:',
        o: ['Baricentro', 'Ortocentro', 'Incentro', 'Circuncentro'],
        r: 'Incentro',
      },
    ],
  },
  {
    id: 'perimetro-area',
    nombre: 'Perímetro, áreas, círculo y circunferencia',
    fuertes: [/perimetro/, /areas? de (las )?figuras/, /circulo/, /circunferencia/],
    preguntas: [
      {
        p: '¿Cuál es el perímetro de un rectángulo de 8 cm de largo y 5 cm de ancho?',
        o: ['13 cm', '26 cm', '40 cm', '80 cm'],
        r: '26 cm',
      },
      {
        p: '¿Cuál es el área de un triángulo de base 10 cm y altura 6 cm?',
        o: ['16 cm²', '30 cm²', '60 cm²', '32 cm²'],
        r: '30 cm²',
      },
      {
        p: '¿Cuál es el perímetro de un hexágono regular de 4 cm de lado?',
        o: ['10 cm', '16 cm', '20 cm', '24 cm'],
        r: '24 cm',
      },
      {
        p: 'Usando 3,14, ¿cuál es la longitud de una circunferencia de 5 cm de radio?',
        o: ['15,7 cm', '31,4 cm', '78,5 cm', '25 cm'],
        r: '31,4 cm',
      },
      {
        p: 'Usando 3,14, ¿cuál es el área de un círculo de 10 cm de radio?',
        o: ['31,4 cm²', '62,8 cm²', '314 cm²', '100 cm²'],
        r: '314 cm²',
      },
      {
        p: 'Un terreno cuadrado tiene 12 m de lado. ¿Cuál es su área?',
        o: ['48 m²', '124 m²', '144 m²', '24 m²'],
        r: '144 m²',
      },
    ],
  },
]
