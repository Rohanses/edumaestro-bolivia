/**
 * Bancos de preguntas de Matemática 1.°, 2.° y 3.° de Primaria, por tema.
 *
 * Mismas reglas que matematica4.js. Los temas siguen los contenidos de 1.° a
 * 3.° año de los Planes y Programas de Primaria (RM 1040/2022). En 1.° y 2.°
 * las preguntas son cortas y sin dibujos, pensadas para que la maestra o el
 * maestro las lea en voz alta y el curso marque en la hoja: a esa edad la
 * lectura todavía no es pareja y una pregunta larga mide lectura, no
 * matemática.
 */

const SIN_FRACCIONES = [/fracci/, /decimal/]

export const MATEMATICA_1 = [
  {
    id: 'nociones',
    nombre: 'Nociones de cantidad, espacio y tiempo',
    fuertes: [
      /nociones? (fundamentales|de cantidad|de espacialidad|de temporalidad)/,
      /espacialidad/,
      /temporalidad/,
    ],
    preguntas: [
      {
        p: 'Si hoy es lunes, ¿qué día fue ayer?',
        o: ['Martes', 'Domingo', 'Sábado', 'Lunes'],
        r: 'Domingo',
      },
      {
        p: 'Si hoy es viernes, ¿qué día será mañana?',
        o: ['Jueves', 'Sábado', 'Domingo', 'Lunes'],
        r: 'Sábado',
      },
      {
        p: '¿Qué es lo contrario de «arriba»?',
        o: ['Delante', 'Abajo', 'Cerca', 'Lejos'],
        r: 'Abajo',
      },
      {
        p: '¿Qué es lo contrario de «cerca»?',
        o: ['Lejos', 'Junto', 'Delante', 'Arriba'],
        r: 'Lejos',
      },
      {
        p: '¿Dónde hay más: en 2 manzanas o en 7 manzanas?',
        o: ['En 2', 'En 7', 'Igual', 'En ninguna'],
        r: 'En 7',
      },
      {
        p: '¿Qué es lo contrario de «delante»?',
        o: ['Detrás', 'Abajo', 'Lejos', 'Encima'],
        r: 'Detrás',
      },
    ],
  },
  {
    id: 'numeros-100',
    nombre: 'Números hasta el 100: lectura, orden y recta numérica',
    fuertes: [
      /hasta el (50|100)/,
      /del 0 al 9/,
      /pares e impares/,
      /lectura y escritura de numeros/,
      /recta numerica/,
      /centena/,
    ],
    debiles: [/numeros naturales/],
    no: [/adicion|sustraccion|suma|resta/, ...SIN_FRACCIONES],
    preguntas: [
      { p: '¿Qué número va después del 9?', o: ['8', '10', '11', '19'], r: '10' },
      { p: '¿Qué número va antes del 30?', o: ['29', '31', '20', '40'], r: '29' },
      { p: '¿Cuál número es mayor?', o: ['45', '54', '39', '50'], r: '54' },
      { p: '¿Cuál es un número par?', o: ['3', '7', '8', '9'], r: '8' },
      { p: '«Sesenta y dos» se escribe:', o: ['26', '62', '602', '612'], r: '62' },
      { p: '¿Cuántas decenas hay en 70?', o: ['7', '70', '10', '17'], r: '7' },
    ],
  },
  {
    id: 'adicion',
    nombre: 'Adición hasta el 100',
    fuertes: [/adicion/, /suma/],
    no: SIN_FRACCIONES,
    preguntas: [
      { p: '¿Cuánto es 3 + 4?', o: ['6', '7', '8', '1'], r: '7' },
      { p: '¿Cuánto es 5 + 5?', o: ['9', '10', '11', '55'], r: '10' },
      { p: '¿Cuánto es 20 + 13?', o: ['23', '33', '43', '7'], r: '33' },
      { p: '¿Cuánto es 46 + 21?', o: ['25', '57', '67', '76'], r: '67' },
      { p: 'Tengo 6 canicas y me regalan 3. ¿Cuántas tengo?', o: ['3', '8', '9', '63'], r: '9' },
      {
        p: 'En el curso hay 14 niñas y 12 niños. ¿Cuántos son en total?',
        o: ['2', '24', '26', '36'],
        r: '26',
      },
    ],
  },
  {
    id: 'sustraccion',
    nombre: 'Sustracción hasta el 100',
    fuertes: [/sustraccion/, /resta/],
    no: SIN_FRACCIONES,
    preguntas: [
      { p: '¿Cuánto es 9 - 4?', o: ['4', '5', '6', '13'], r: '5' },
      { p: '¿Cuánto es 10 - 7?', o: ['2', '3', '4', '17'], r: '3' },
      { p: '¿Cuánto es 38 - 15?', o: ['13', '23', '33', '53'], r: '23' },
      { p: '¿Cuánto es 50 - 20?', o: ['20', '30', '40', '70'], r: '30' },
      { p: 'Tenía 8 panes y comí 2. ¿Cuántos me quedan?', o: ['5', '6', '10', '4'], r: '6' },
      {
        p: 'Había 25 globos y se reventaron 10. ¿Cuántos quedan?',
        o: ['10', '15', '20', '35'],
        r: '15',
      },
    ],
  },
  {
    id: 'figuras',
    nombre: 'Figuras geométricas, líneas y simetría',
    fuertes: [
      /figuras? geometricas/,
      /lineas (rectas|curvas|abiertas|cerradas)/,
      /lineas y curvas/,
      /simetria/,
      /^figuras$/,
    ],
    preguntas: [
      {
        p: '¿Qué figura tiene 3 lados?',
        o: ['Cuadrado', 'Triángulo', 'Círculo', 'Rectángulo'],
        r: 'Triángulo',
      },
      {
        p: '¿Qué figura no tiene esquinas?',
        o: ['Círculo', 'Cuadrado', 'Triángulo', 'Rombo'],
        r: 'Círculo',
      },
      { p: '¿Cuántos lados tiene un cuadrado?', o: ['3', '4', '5', '6'], r: '4' },
      {
        p: 'Una pelota tiene forma de:',
        o: ['Cuadrado', 'Círculo', 'Triángulo', 'Rectángulo'],
        r: 'Círculo',
      },
      {
        p: 'La puerta del aula tiene forma de:',
        o: ['Círculo', 'Triángulo', 'Rectángulo', 'Óvalo'],
        r: 'Rectángulo',
      },
      {
        p: 'Una línea que empieza y termina en el mismo punto es una línea:',
        o: ['Abierta', 'Cerrada', 'Recta', 'Corta'],
        r: 'Cerrada',
      },
    ],
  },
  {
    id: 'ordinales-romanos',
    nombre: 'Números ordinales y romanos',
    fuertes: [/ordinales/, /romanos/],
    preguntas: [
      {
        p: 'En una fila, el que está después del primero es el:',
        o: ['Tercero', 'Segundo', 'Cuarto', 'Último'],
        r: 'Segundo',
      },
      { p: '¿Cómo se escribe el número 5 en romano?', o: ['V', 'X', 'IV', 'I'], r: 'V' },
      { p: '¿Qué número es X en romano?', o: ['5', '10', '15', '20'], r: '10' },
      {
        p: 'El mes de marzo es el mes:',
        o: ['Primero', 'Segundo', 'Tercero', 'Cuarto'],
        r: 'Tercero',
      },
      { p: '¿Qué número es IV en romano?', o: ['4', '6', '3', '5'], r: '4' },
      {
        p: 'Llegué después del cuarto y antes del sexto. Soy el:',
        o: ['Tercero', 'Quinto', 'Séptimo', 'Segundo'],
        r: 'Quinto',
      },
    ],
  },
  {
    id: 'medidas',
    nombre: 'Medidas: el metro, el kilogramo y el litro',
    fuertes: [
      /sistema internacional de medidas/,
      /medidas de (longitud|masa|capacidad)/,
      /unidades basicas/,
    ],
    preguntas: [
      { p: '¿Con qué medimos la leche?', o: ['Metro', 'Litro', 'Kilogramo', 'Reloj'], r: 'Litro' },
      {
        p: '¿Con qué medimos lo largo de la mesa?',
        o: ['Metro', 'Litro', 'Kilogramo', 'Balanza'],
        r: 'Metro',
      },
      {
        p: '¿Con qué medimos cuánto pesan las papas?',
        o: ['Metro', 'Litro', 'Kilogramo', 'Regla'],
        r: 'Kilogramo',
      },
      {
        p: '¿Qué pesa más?',
        o: ['Una pluma', 'Una hoja', 'Una arroba de papa', 'Un lápiz'],
        r: 'Una arroba de papa',
      },
      {
        p: '¿Qué es más largo?',
        o: ['Un lápiz', 'Un borrador', 'Un pizarrón', 'Una tapa'],
        r: 'Un pizarrón',
      },
      { p: '¿Cuántos días tiene una semana?', o: ['5', '6', '7', '10'], r: '7' },
    ],
  },
  {
    id: 'estadistica',
    nombre: 'Tablas y gráficos de barras',
    fuertes: [
      /estadistica/,
      /grafico/,
      /tablas? de doble entrada/,
      /registro de datos/,
      /pictograma/,
    ],
    preguntas: [
      {
        p: 'En el gráfico, la barra más alta es la fruta que:',
        o: ['Menos gusta', 'Más gusta', 'No gusta', 'Es verde'],
        r: 'Más gusta',
      },
      {
        p: 'Si 5 prefieren pera y 3 prefieren uva, ¿cuántos más prefieren pera?',
        o: ['2', '3', '5', '8'],
        r: '2',
      },
      {
        p: 'Si 4 niños tienen perro y 6 tienen gato, ¿cuántos son en total?',
        o: ['2', '6', '10', '46'],
        r: '10',
      },
      {
        p: 'Para contar votos en una tabla usamos:',
        o: ['Palitos o marcas', 'Colores', 'Letras', 'Nada'],
        r: 'Palitos o marcas',
      },
      {
        p: 'Si la barra del lunes llega a 8 y la del martes a 5, ¿qué día hay más?',
        o: ['Lunes', 'Martes', 'Igual', 'Ninguno'],
        r: 'Lunes',
      },
      {
        p: 'Un gráfico de barras sirve para:',
        o: ['Comparar cantidades', 'Pintar', 'Sumar letras', 'Medir peso'],
        r: 'Comparar cantidades',
      },
    ],
  },
]

export const MATEMATICA_2 = [
  {
    id: 'numeros-1000',
    nombre: 'Números del 101 al 1.000',
    fuertes: [
      /del 101 al 1\.?000/,
      /recta numerica/,
      /lectura y escritura de numeros/,
      /valor posicional/,
    ],
    debiles: [/numeros naturales/],
    no: [/adicion|sustraccion|multiplicacion|division/, ...SIN_FRACCIONES],
    preguntas: [
      {
        p: '«Trescientos cuarenta y cinco» se escribe:',
        o: ['30045', '345', '354', '3405'],
        r: '345',
      },
      { p: '¿Cuántas centenas hay en 700?', o: ['7', '70', '700', '17'], r: '7' },
      { p: '¿Qué número va después del 599?', o: ['598', '600', '590', '610'], r: '600' },
      { p: '¿Cuál número es mayor?', o: ['409', '490', '904', '940'], r: '940' },
      { p: 'En 628, ¿cuánto vale el 2?', o: ['2', '20', '200', '28'], r: '20' },
      {
        p: '¿Cuál es el número que tiene 5 centenas, 3 decenas y 1 unidad?',
        o: ['135', '513', '531', '315'],
        r: '531',
      },
    ],
  },
  {
    id: 'adicion-sustraccion',
    nombre: 'Adición y sustracción de tres dígitos',
    fuertes: [/adicion/, /sustraccion/, /suma/, /resta/],
    no: [/multiplicacion|division/, ...SIN_FRACCIONES],
    preguntas: [
      { p: '¿Cuánto es 235 + 142?', o: ['377', '367', '387', '93'], r: '377' },
      { p: '¿Cuánto es 458 + 37?', o: ['485', '495', '828', '421'], r: '495' },
      { p: '¿Cuánto es 680 - 250?', o: ['330', '430', '420', '930'], r: '430' },
      { p: '¿Cuánto es 503 - 8?', o: ['495', '505', '485', '511'], r: '495' },
      {
        p: 'Juan tiene Bs 120 y gasta Bs 45. ¿Cuánto le queda?',
        o: ['Bs 75', 'Bs 85', 'Bs 165', 'Bs 65'],
        r: 'Bs 75',
      },
      {
        p: 'Si 7 + 0 = 7, el 0 se llama:',
        o: ['Elemento neutro', 'Sumando mayor', 'Resultado', 'Conmutativo'],
        r: 'Elemento neutro',
      },
    ],
  },
  {
    id: 'multiplicacion-division',
    nombre: 'Multiplicación y división de un dígito',
    fuertes: [/multiplicacion/, /division/],
    no: SIN_FRACCIONES,
    preguntas: [
      { p: '¿Cuánto es 3 x 4?', o: ['7', '12', '34', '1'], r: '12' },
      { p: '¿Cuánto es 5 x 6?', o: ['11', '25', '30', '56'], r: '30' },
      { p: '¿Cuánto es 18 ÷ 3?', o: ['5', '6', '15', '21'], r: '6' },
      {
        p: 'Hay 4 mesas con 3 niños en cada una. ¿Cuántos niños hay?',
        o: ['7', '12', '43', '1'],
        r: '12',
      },
      {
        p: 'Reparto 10 caramelos entre 2 niños por igual. ¿Cuántos recibe cada uno?',
        o: ['2', '5', '8', '12'],
        r: '5',
      },
      { p: '2 + 2 + 2 + 2 es lo mismo que:', o: ['2 x 4', '2 + 4', '4 - 2', '8 x 2'], r: '2 x 4' },
    ],
  },
  {
    id: 'fracciones',
    nombre: 'Noción de fracción: medio, tercio y cuarto',
    fuertes: [/fracci/],
    preguntas: [
      {
        p: 'Si parto una naranja en 2 partes iguales, cada parte es:',
        o: ['Un medio', 'Un tercio', 'Un cuarto', 'Un entero'],
        r: 'Un medio',
      },
      { p: 'Un cuarto se escribe:', o: ['1/2', '1/3', '1/4', '4/1'], r: '1/4' },
      {
        p: 'En 2/5, el número de abajo se llama:',
        o: ['Numerador', 'Denominador', 'Entero', 'Resultado'],
        r: 'Denominador',
      },
      { p: '¿Cuántos medios forman un entero?', o: ['1', '2', '3', '4'], r: '2' },
      {
        p: 'Una torta partida en 3 partes iguales: cada parte es:',
        o: ['Un medio', 'Un tercio', 'Un cuarto', 'Un quinto'],
        r: 'Un tercio',
      },
      {
        p: '¿Qué es más grande?',
        o: ['Un medio de pan', 'Un cuarto de pan', 'Un quinto de pan', 'Un tercio de pan'],
        r: 'Un medio de pan',
      },
    ],
  },
  {
    id: 'geometria',
    nombre: 'Rectas, figuras y cuerpos geométricos, simetría',
    fuertes: [
      /rectas paralelas/,
      /perpendiculares/,
      /cuerpos geometric/,
      /figuras y cuerpos/,
      /simetria/,
    ],
    preguntas: [
      {
        p: 'Dos rectas que nunca se juntan son:',
        o: ['Paralelas', 'Perpendiculares', 'Curvas', 'Cerradas'],
        r: 'Paralelas',
      },
      { p: 'Un dado tiene forma de:', o: ['Esfera', 'Cubo', 'Cono', 'Cilindro'], r: 'Cubo' },
      { p: 'Una pelota tiene forma de:', o: ['Esfera', 'Cubo', 'Pirámide', 'Prisma'], r: 'Esfera' },
      {
        p: 'Un tarro de leche tiene forma de:',
        o: ['Cono', 'Cilindro', 'Cubo', 'Esfera'],
        r: 'Cilindro',
      },
      {
        p: 'La línea que parte una figura en dos mitades iguales es el:',
        o: ['Eje de simetría', 'Lado', 'Vértice', 'Borde'],
        r: 'Eje de simetría',
      },
      { p: '¿Cuántas caras tiene un cubo?', o: ['4', '6', '8', '12'], r: '6' },
    ],
  },
  {
    id: 'medidas',
    nombre: 'Medidas de longitud, masa y capacidad',
    fuertes: [
      /sistema internacional de medidas/,
      /medidas de (longitud|masa|capacidad)/,
      /submultiplos/,
      /centimetro/,
    ],
    preguntas: [
      { p: '¿Cuántos centímetros tiene un metro?', o: ['10', '100', '1.000', '50'], r: '100' },
      {
        p: '¿Qué unidad usarías para medir un lápiz?',
        o: ['Kilómetro', 'Centímetro', 'Litro', 'Kilogramo'],
        r: 'Centímetro',
      },
      {
        p: 'Medio litro es lo mismo que:',
        o: ['100 mL', '250 mL', '500 mL', '1.000 mL'],
        r: '500 mL',
      },
      { p: '¿Cuántos gramos tiene un kilogramo?', o: ['10', '100', '1.000', '500'], r: '1.000' },
      { p: '¿Cuántos minutos tiene una hora?', o: ['30', '60', '100', '24'], r: '60' },
      { p: '¿Cuántos meses tiene un año?', o: ['10', '12', '7', '30'], r: '12' },
    ],
  },
  {
    id: 'ordinales-romanos',
    nombre: 'Números ordinales y romanos',
    fuertes: [/ordinales/, /romanos/],
    preguntas: [
      { p: '¿Qué número es XV en romano?', o: ['15', '5', '10', '16'], r: '15' },
      { p: '¿Cómo se escribe 20 en romano?', o: ['XX', 'XV', 'IIX', 'L'], r: 'XX' },
      { p: '¿Qué número es L en romano?', o: ['5', '10', '50', '100'], r: '50' },
      { p: '¿Qué número es IX en romano?', o: ['9', '11', '6', '4'], r: '9' },
      {
        p: 'El que llega después del décimo es el:',
        o: ['Noveno', 'Undécimo', 'Vigésimo', 'Octavo'],
        r: 'Undécimo',
      },
      {
        p: 'Diciembre es el mes:',
        o: ['Décimo', 'Undécimo', 'Duodécimo', 'Noveno'],
        r: 'Duodécimo',
      },
    ],
  },
  {
    id: 'estadistica',
    nombre: 'Gráficos de barras y pictogramas',
    fuertes: [/registro de datos/, /grafico/, /pictograma/, /estadistica/],
    preguntas: [
      {
        p: 'En un pictograma cada dibujo vale 2 niños. Si hay 5 dibujos, ¿cuántos niños son?',
        o: ['5', '7', '10', '25'],
        r: '10',
      },
      {
        p: 'Si la barra del fútbol llega a 9 y la del básquet a 4, ¿cuántos más eligen fútbol?',
        o: ['4', '5', '9', '13'],
        r: '5',
      },
      {
        p: 'La barra más baja muestra lo que:',
        o: ['Más se eligió', 'Menos se eligió', 'No existe', 'Es igual'],
        r: 'Menos se eligió',
      },
      {
        p: 'Si 6 niños eligen rojo, 4 azul y 2 verde, ¿cuántos son en total?',
        o: ['10', '12', '8', '6'],
        r: '12',
      },
      {
        p: 'Un pictograma muestra datos con:',
        o: ['Dibujos', 'Sumas', 'Restas', 'Letras'],
        r: 'Dibujos',
      },
      {
        p: 'Para ver qué fruta gusta más al curso conviene:',
        o: ['Un gráfico de barras', 'Un mapa', 'Una regla', 'Un reloj'],
        r: 'Un gráfico de barras',
      },
    ],
  },
]

export const MATEMATICA_3 = [
  {
    id: 'numeros-10000',
    nombre: 'Números del 1.001 al 10.000 y valor posicional',
    fuertes: [
      /del 1\.?001 al 10\.?000/,
      /valor posicional/,
      /recta numerica/,
      /lectura y escritura de numeros/,
    ],
    debiles: [/numeros naturales/],
    no: [/adicion|sustraccion|multiplicacion|division/, ...SIN_FRACCIONES],
    preguntas: [
      {
        p: '«Cuatro mil seiscientos ocho» se escribe:',
        o: ['4.680', '4.608', '46.008', '4.068'],
        r: '4.608',
      },
      { p: 'En 7.352, ¿cuánto vale el 7?', o: ['7', '70', '700', '7.000'], r: '7.000' },
      {
        p: '¿Qué número va después de 4.999?',
        o: ['4.998', '5.000', '5.999', '4.000'],
        r: '5.000',
      },
      { p: '¿Cuál número es mayor?', o: ['6.099', '6.909', '6.990', '6.009'], r: '6.990' },
      { p: '¿Cuántas centenas hay en 3.000?', o: ['3', '30', '300', '3.000'], r: '30' },
      {
        p: '2 unidades de mil, 4 decenas y 5 unidades es:',
        o: ['2.405', '2.045', '245', '2.450'],
        r: '2.045',
      },
    ],
  },
  {
    id: 'adicion-sustraccion',
    nombre: 'Adición y sustracción de cuatro dígitos',
    fuertes: [/adicion/, /sustraccion/, /suma/, /resta/],
    no: [/multiplicacion|division|combinadas|patrones/, ...SIN_FRACCIONES],
    preguntas: [
      { p: '¿Cuánto es 2.345 + 1.230?', o: ['3.575', '3.565', '1.115', '3.475'], r: '3.575' },
      { p: '¿Cuánto es 4.789 + 211?', o: ['4.990', '5.000', '4.900', '5.010'], r: '5.000' },
      { p: '¿Cuánto es 6.000 - 2.500?', o: ['3.500', '4.500', '3.000', '8.500'], r: '3.500' },
      { p: '¿Cuánto es 5.204 - 1.102?', o: ['4.102', '4.106', '6.306', '4.002'], r: '4.102' },
      {
        p: 'Una escuela tiene 1.250 estudiantes y llegan 340 más. ¿Cuántos son ahora?',
        o: ['1.490', '1.590', '910', '1.580'],
        r: '1.590',
      },
      {
        p: 'Un televisor cuesta Bs 3.200 y pago Bs 1.800. ¿Cuánto me falta?',
        o: ['Bs 1.400', 'Bs 1.600', 'Bs 5.000', 'Bs 2.400'],
        r: 'Bs 1.400',
      },
    ],
  },
  {
    id: 'patrones',
    nombre: 'Secuencias y patrones numéricos',
    fuertes: [/patron/, /secuencia/],
    preguntas: [
      { p: '¿Qué número sigue? 5, 10, 15, 20, ...', o: ['21', '25', '30', '22'], r: '25' },
      { p: '¿Qué número sigue? 100, 90, 80, 70, ...', o: ['60', '65', '50', '75'], r: '60' },
      { p: '¿Qué número sigue? 3, 6, 9, 12, ...', o: ['13', '14', '15', '16'], r: '15' },
      { p: '¿Qué número falta? 2, 4, __, 8, 10', o: ['5', '6', '7', '3'], r: '6' },
      {
        p: 'En 1.000, 2.000, 3.000, ... cada vez se suma:',
        o: ['100', '1.000', '10', '3.000'],
        r: '1.000',
      },
      { p: '¿Qué número sigue? 50, 45, 40, 35, ...', o: ['25', '30', '32', '20'], r: '30' },
    ],
  },
  {
    id: 'angulos',
    nombre: 'Ángulos: elementos, medida y clasificación',
    fuertes: [/angulos?/],
    preguntas: [
      { p: 'Un ángulo de 90° se llama:', o: ['Agudo', 'Recto', 'Obtuso', 'Llano'], r: 'Recto' },
      { p: 'Un ángulo menor que 90° es:', o: ['Agudo', 'Recto', 'Obtuso', 'Llano'], r: 'Agudo' },
      { p: 'Un ángulo de 120° es:', o: ['Agudo', 'Recto', 'Obtuso', 'Nulo'], r: 'Obtuso' },
      {
        p: 'Las esquinas de una hoja de cuaderno forman ángulos:',
        o: ['Agudos', 'Rectos', 'Obtusos', 'Llanos'],
        r: 'Rectos',
      },
      { p: 'Los ángulos se miden en:', o: ['Metros', 'Grados', 'Litros', 'Kilos'], r: 'Grados' },
      {
        p: 'El punto donde se juntan los lados de un ángulo es el:',
        o: ['Vértice', 'Radio', 'Centro', 'Eje'],
        r: 'Vértice',
      },
    ],
  },
  {
    id: 'circulo',
    nombre: 'Círculo y circunferencia: radio y diámetro',
    fuertes: [/circulo/, /circunferencia/, /diametro/, /radio\b/],
    preguntas: [
      {
        p: 'Si el radio de un círculo mide 4 cm, su diámetro mide:',
        o: ['2 cm', '4 cm', '8 cm', '16 cm'],
        r: '8 cm',
      },
      {
        p: 'Si el diámetro mide 10 cm, el radio mide:',
        o: ['5 cm', '10 cm', '20 cm', '2 cm'],
        r: '5 cm',
      },
      {
        p: 'El radio va desde el centro hasta:',
        o: ['El otro centro', 'La circunferencia', 'El diámetro', 'Afuera'],
        r: 'La circunferencia',
      },
      {
        p: 'La circunferencia es:',
        o: ['La línea curva que rodea al círculo', 'El centro', 'Un triángulo', 'Una recta'],
        r: 'La línea curva que rodea al círculo',
      },
      {
        p: 'Para dibujar una circunferencia se usa:',
        o: ['El compás', 'La escuadra', 'El transportador', 'La balanza'],
        r: 'El compás',
      },
      {
        p: 'El diámetro es igual a:',
        o: ['Dos radios', 'Un radio', 'Tres radios', 'Medio radio'],
        r: 'Dos radios',
      },
    ],
  },
  {
    id: 'perimetro-area',
    nombre: 'Perímetro y área de polígonos',
    fuertes: [/perimetro/, /\bareas?\b/],
    preguntas: [
      {
        p: '¿Cuál es el perímetro de un cuadrado de 5 cm de lado?',
        o: ['10 cm', '20 cm', '25 cm', '15 cm'],
        r: '20 cm',
      },
      {
        p: '¿Cuál es el perímetro de un rectángulo de 6 cm y 2 cm?',
        o: ['8 cm', '12 cm', '16 cm', '14 cm'],
        r: '16 cm',
      },
      {
        p: '¿Cuál es el área de un rectángulo de 4 cm por 3 cm?',
        o: ['7 cm²', '12 cm²', '14 cm²', '24 cm²'],
        r: '12 cm²',
      },
      {
        p: 'El perímetro es:',
        o: ['La suma de los lados', 'Lo de adentro', 'Un ángulo', 'El lado mayor'],
        r: 'La suma de los lados',
      },
      {
        p: 'Un triángulo tiene lados de 3, 4 y 5 cm. ¿Cuál es su perímetro?',
        o: ['9 cm', '12 cm', '20 cm', '60 cm'],
        r: '12 cm',
      },
      {
        p: '¿Cuál es el área de un cuadrado de 3 m de lado?',
        o: ['6 m²', '9 m²', '12 m²', '3 m²'],
        r: '9 m²',
      },
    ],
  },
  {
    id: 'multiplicacion',
    nombre: 'Multiplicación de números naturales',
    fuertes: [/multiplicacion/],
    no: [/division|combinadas/, ...SIN_FRACCIONES],
    preguntas: [
      { p: '¿Cuánto es 7 x 8?', o: ['54', '56', '48', '15'], r: '56' },
      { p: '¿Cuánto es 9 x 6?', o: ['54', '45', '56', '15'], r: '54' },
      { p: '¿Cuánto es 123 x 3?', o: ['369', '366', '126', '396'], r: '369' },
      { p: '¿Cuánto es 25 x 10?', o: ['35', '250', '2.500', '215'], r: '250' },
      { p: 'Si 4 x 5 = 20, entonces 5 x 4 es:', o: ['9', '20', '45', '1'], r: '20' },
      {
        p: 'Un cuaderno cuesta Bs 12. ¿Cuánto cuestan 5?',
        o: ['Bs 17', 'Bs 60', 'Bs 50', 'Bs 125'],
        r: 'Bs 60',
      },
    ],
  },
  {
    id: 'division',
    nombre: 'División: exacta, inexacta y prueba',
    fuertes: [/division/],
    no: [/multiplicacion|combinadas/, ...SIN_FRACCIONES],
    preguntas: [
      { p: '¿Cuánto es 48 ÷ 6?', o: ['6', '7', '8', '9'], r: '8' },
      { p: '¿Cuánto es 144 ÷ 12?', o: ['11', '12', '13', '14'], r: '12' },
      { p: 'En 17 ÷ 5, el residuo es:', o: ['2', '3', '5', '0'], r: '2' },
      {
        p: 'Una división exacta tiene residuo:',
        o: ['1', '0', 'Igual al divisor', 'Mayor que el divisor'],
        r: '0',
      },
      {
        p: 'Reparto 60 hojas entre 4 estudiantes. ¿Cuántas recibe cada uno?',
        o: ['12', '15', '16', '20'],
        r: '15',
      },
      {
        p: 'Para comprobar una división se hace: cociente x divisor + ...',
        o: ['Dividendo', 'Residuo', 'Cociente', 'Divisor'],
        r: 'Residuo',
      },
    ],
  },
  {
    id: 'combinadas',
    nombre: 'Operaciones combinadas',
    fuertes: [/operaciones combinadas/],
    preguntas: [
      { p: '¿Cuánto es 5 + 3 x 2?', o: ['16', '11', '13', '10'], r: '11' },
      { p: '¿Cuánto es (5 + 3) x 2?', o: ['16', '11', '13', '10'], r: '16' },
      { p: '¿Cuánto es 20 - 12 ÷ 4?', o: ['2', '17', '8', '5'], r: '17' },
      { p: '¿Cuánto es 10 x 2 - 5?', o: ['15', '0', '25', '10'], r: '15' },
      {
        p: 'Compro 3 panes a Bs 1 y una leche a Bs 6. ¿Cuánto pago?',
        o: ['Bs 7', 'Bs 9', 'Bs 10', 'Bs 18'],
        r: 'Bs 9',
      },
      {
        p: 'En una operación combinada sin paréntesis se resuelve primero:',
        o: ['La suma', 'La resta', 'La multiplicación y la división', 'Lo de la derecha'],
        r: 'La multiplicación y la división',
      },
    ],
  },
  {
    id: 'medidas',
    nombre: 'Medidas de longitud: múltiplos y submúltiplos del metro',
    fuertes: [
      /sistema internacional de medidas/,
      /multiplos y submultiplos/,
      /medidas? de longitud/,
      /kilometro/,
    ],
    preguntas: [
      { p: '¿Cuántos metros tiene un kilómetro?', o: ['10', '100', '1.000', '10.000'], r: '1.000' },
      { p: '¿Cuántos centímetros son 3 metros?', o: ['30', '300', '3.000', '13'], r: '300' },
      {
        p: '¿Qué unidad usarías para medir la distancia de La Paz a Oruro?',
        o: ['Centímetro', 'Metro', 'Kilómetro', 'Milímetro'],
        r: 'Kilómetro',
      },
      { p: '¿Cuántos milímetros tiene un centímetro?', o: ['10', '100', '1.000', '5'], r: '10' },
      {
        p: 'Una cuarta es una medida que se hace con:',
        o: ['La mano abierta', 'El pie', 'Una regla', 'Un reloj'],
        r: 'La mano abierta',
      },
      { p: 'Medio metro son:', o: ['5 cm', '50 cm', '500 cm', '25 cm'], r: '50 cm' },
    ],
  },
  {
    id: 'fracciones',
    nombre: 'Fracciones: términos, clasificación y simplificación',
    fuertes: [/fracci/],
    preguntas: [
      {
        p: 'En 3/8, el 3 se llama:',
        o: ['Denominador', 'Numerador', 'Entero', 'Cociente'],
        r: 'Numerador',
      },
      {
        p: '¿Cuáles son fracciones homogéneas?',
        o: ['1/4 y 3/4', '1/2 y 1/3', '2/5 y 2/7', '3/4 y 4/3'],
        r: '1/4 y 3/4',
      },
      { p: '2/4 simplificada es:', o: ['1/2', '1/4', '2/2', '4/2'], r: '1/2' },
      { p: '¿Qué fracción es mayor?', o: ['1/5', '3/5', '2/5', '4/5'], r: '4/5' },
      { p: '«Tres cuartos» se escribe:', o: ['4/3', '3/4', '3/5', '1/4'], r: '3/4' },
      { p: 'Una fracción aparente como 6/3 es igual a:', o: ['3', '2', '6', '18'], r: '2' },
    ],
  },
  {
    id: 'graficos',
    nombre: 'Tablas de doble entrada, gráficos de barras y de líneas',
    fuertes: [/grafico/, /tablas? de doble entrada/, /estadistica/],
    preguntas: [
      {
        p: 'Para mostrar cómo cambió la temperatura en la semana conviene un gráfico de:',
        o: ['Líneas', 'Dibujos', 'Mapa', 'Ángulos'],
        r: 'Líneas',
      },
      {
        p: 'En una tabla de doble entrada el dato se lee cruzando:',
        o: ['Una fila y una columna', 'Dos filas', 'Dos títulos', 'Nada'],
        r: 'Una fila y una columna',
      },
      {
        p: 'Si el lunes vendieron 20 panes y el martes 35, ¿cuántos más el martes?',
        o: ['5', '10', '15', '55'],
        r: '15',
      },
      {
        p: 'En un gráfico de barras, dos barras de la misma altura muestran:',
        o: ['Cantidades iguales', 'El total', 'Un error', 'La moda'],
        r: 'Cantidades iguales',
      },
      {
        p: 'En 4 días se juntaron 12, 8, 10 y 6 botellas. ¿Cuántas en total?',
        o: ['26', '36', '30', '34'],
        r: '36',
      },
      {
        p: 'El título de un gráfico sirve para saber:',
        o: ['De qué trata', 'Su color', 'Su tamaño', 'Quién lo hizo'],
        r: 'De qué trata',
      },
    ],
  },
]
