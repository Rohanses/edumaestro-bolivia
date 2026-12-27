import { MOLDES } from './moldes.js'

/**
 * Matemática · Primaria 4° (1.er trimestre): la primera familia de guías fuera
 * de Educación Física (10-10-2026).
 *
 * Planes y Programas de Primaria 2023, 4.º año, 1.er trimestre: «Números
 * naturales de 4 y 5 dígitos», «Adición…» y «Sustracción de números naturales
 * con 4 y 5 dígitos» y «Figuras planas y cuerpos geométricos». La Ampliación
 * 2026 del catálogo suma «Polígonos…» y «Prismas, pirámides y cuerpos
 * redondos», que son los mismos contenidos partidos en dos.
 *
 * Desde el 27-12-2026 también el 2.º y el 3.er trimestre (pedido del dueño:
 * «iguala todo», que Matemática tenga lo que ya tiene Educación Física):
 * multiplicación y división, medidas y romanos, fracciones, decimales y
 * gráficos, 8 guías por trimestre. Y 5.° y 6.° de Primaria completos (18 y 19 guías), y 1.° a 3.° (17, 14 y 14).
 *
 * QUÉ TEMA RECIBE GUÍA. La familia ya no tiene su propio regex: un tema entra si
 * casa con alguna guía de SU grado. Antes había que mantener dos listas (la de
 * la familia y la de las guías) y la del 1.er trimestre excluía a mano a los
 * demás. Cuidado con los que se pisan: «Adición y sustracción de números
 * decimales» es de decimales, no de sumas (ver ADICION).
 *
 * Todo en el aula (molde «matematica»): no hay cancha ni lluvia. El plan B es
 * qué recortar si falta tiempo.
 *
 * Números con punto de mil (45.308), como en los textos escolares de Bolivia,
 * y el signo menos como guion: el «−» no está en la letra del PDF.
 */

export const FAMILIA_MATEMATICA = {
  id: 'matematica',
  nombre: 'Matemática',
  area: /matem[aá]tica/i,
  grados: [1, 2, 3, 4, 5, 6],
  // `grado` lo pasa familiaDeTema (index.js); sin él, vale cualquier grado.
  temas: {
    test: (tema, grado) =>
      (GUIAS_MATEMATICA[grado] ?? Object.values(GUIAS_MATEMATICA).flat()).some((g) =>
        g.tema.test(tema),
      ),
  },
  molde: MOLDES.matematica,
  // No es un deporte: «Armar mi trimestre» no la ofrece.
  deporte: false,
  lugar: 'aula',
  rotulos: { calentamiento: 'Cálculo mental', planB: 'Si falta tiempo' },
}

const PLAN_B =
  'El juego pasa al inicio de la clase siguiente. La explicación y los ejercicios guiados no se recortan.'

const NUMEROS =
  /n[uú]meros naturales de 4 y 5|valor posicional|n[uú]meros (naturales )?de 5 d[ií]gitos/i
const ADICION =
  /^adici[oó]n(?!.*decimal)|\bsumas?\b|propiedades de la adici|problemas simples y complejos de adici/i
const SUSTRACCION = /^sustracci[oó]n|\brestas?\b/i
const FIGURAS = /pol[ií]gono|tri[aá]ngul|cuadril[aá]ter|paralelogram|figuras planas/i
const CUERPOS = /cuerpos|prisma|pir[aá]mide/i

const G4 = [
  {
    id: 'ma4-valor-posicional',
    tema: NUMEROS,
    titulo: 'Leo y escribo números de 4 y 5 cifras',
    reto: '¿Cuántos habitantes tiene tu municipio? ¿Cómo se lee ese número?',
    calentamiento:
      'En cadena: el maestro dice un número y cada estudiante le suma 10, 100 o 1.000 en voz alta.',
    explicacion:
      'La tabla de valor posicional: unidad, decena, centena, unidad de mil y decena de mil. Con billetes de juguete (Bs 1, 10 y 100) o fichas se arma 23.405 y se lee; se muestra por qué el 0 ocupa un lugar aunque no valga nada.',
    ejercicios: [
      'Dictado de 5 números: se escriben con cifras en la tabla (6 min).',
      'Descomponer: 34.207 = 30.000 + 4.000 + 200 + 7 (7 min).',
      'Leer en parejas números de la vida real: población, precios, distancias (7 min).',
    ],
    juego:
      '«Formo el mayor»: con 5 tarjetas de cifras, cada pareja arma el número mayor y el menor posibles y los lee.',
    evaluacion: {
      hacer1: { que: 'Escribe con cifras los números dictados', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Descompone números según su valor posicional', medicion: 'niveles' },
      ser: { que: 'Respeta el turno al leer en voz alta', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi tabla de valor posicional',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe cada número en la tabla.', 'Una cifra en cada casilla.'],
          columnas: ['Número', 'DM', 'UM', 'C', 'D', 'U'],
          filas: [
            ['45.308', '', '', '', '', ''],
            ['20.740', '', '', '', '', ''],
            ['9.065', '', '', '', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe con letras cómo se lee cada número.'],
          rotulos: ['45.308:', '20.740:', '9.065:'],
        },
      ],
      bitacora: 'El número más grande que leí hoy: ________',
    },
    clave: [
      '45.308: 4 DM, 5 UM, 3 C, 0 D, 8 U. Cuarenta y cinco mil trescientos ocho.',
      '20.740: 2 DM, 0 UM, 7 C, 4 D, 0 U. Veinte mil setecientos cuarenta.',
      '9.065: 0 DM, 9 UM, 0 C, 6 D, 5 U. Nueve mil sesenta y cinco.',
    ],
  },
  {
    id: 'ma4-recta',
    tema: NUMEROS,
    titulo: 'Antecesor, sucesor y la recta numérica',
    reto: '¿Qué número viene justo antes de 10.000?',
    calentamiento: 'En ronda: contar de 1.000 en 1.000 hacia adelante y hacia atrás.',
    explicacion:
      'Antecesor (uno menos) y sucesor (uno más). La recta numérica con marcas de 1.000 en 1.000, en la pizarra o con tiza en el piso. Para comparar con >, < o = se mira primero la cifra de mayor valor.',
    ejercicios: [
      'Antecesor y sucesor de 5 números, por turnos en la pizarra (6 min).',
      'Ubicar números en una recta de 10.000 a 20.000 (7 min).',
      'Comparar pares de números con >, < o = (7 min).',
    ],
    juego:
      '«Ordénense»: cinco estudiantes con carteles de números se ordenan de menor a mayor; el curso revisa.',
    evaluacion: {
      hacer1: { que: 'Escribe el antecesor y el sucesor', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Compara números con >, < o =', medicion: 'niveles' },
      ser: { que: 'Ayuda a su pareja sin darle la respuesta', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Antes, después y en su lugar',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa el antecesor y el sucesor.'],
          columnas: ['Antecesor', 'Número', 'Sucesor'],
          filas: [
            ['', '12.500', ''],
            ['', '39.999', ''],
            ['', '70.000', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe >, < o = entre los dos números.'],
          rotulos: ['a) 45.210  ___  45.120', 'b) 9.999  ___  10.000', 'c) 80.300  ___  80.300'],
        },
      ],
      bitacora: 'Un número entre 20.000 y 30.000: ________',
    },
    clave: ['12.499 y 12.501 · 39.998 y 40.000 · 69.999 y 70.001', 'a) >   b) <   c) ='],
  },
  {
    id: 'ma4-adicion',
    tema: ADICION,
    titulo: 'Sumo números grandes y conozco sus propiedades',
    reto: '¿Da lo mismo sumar 2.500 + 1.300 que 1.300 + 2.500?',
    calentamiento: 'Completar a 1.000 (700 + ___ = 1.000) y sumar centenas exactas.',
    explicacion:
      'La suma en columnas, con las cifras alineadas por su valor, y la llevada. Las propiedades con ejemplos: conmutativa (el orden no cambia el total), asociativa (se pueden agrupar) y elemento neutro (sumar 0 no cambia el número).',
    ejercicios: [
      'Tres sumas con llevada, resueltas y explicadas en la pizarra (8 min).',
      'Comprobar la conmutativa: cada pareja suma en los dos órdenes (6 min).',
      'Agrupar para sumar rápido: 250 + 375 + 750 (6 min).',
    ],
    juego:
      '«Bingo de sumas»: el maestro dicta sumas; quien tiene el resultado en su cartón lo marca.',
    evaluacion: {
      hacer1: { que: 'Resuelve sumas con llevada', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Reconoce la propiedad que se usa', medicion: 'niveles' },
      ser: { que: 'Revisa su trabajo antes de entregar', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Sumas en columna',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Resuelve cada suma en tu cuaderno.', 'Escribe aquí sólo el resultado.'],
          columnas: ['Suma', 'Resultado'],
          filas: [
            ['24.358 + 13.471', ''],
            ['8.906 + 5.297', ''],
            ['36.040 + 0', ''],
          ],
        },
        {
          tipo: 'vf',
          instrucciones: ['Marca V si es verdad y F si es falso.'],
          frases: [
            '3.200 + 1.500 da lo mismo que 1.500 + 3.200.',
            'Sumar 0 a un número lo cambia.',
            '(200 + 300) + 100 da lo mismo que 200 + (300 + 100).',
          ],
        },
      ],
      bitacora: 'La propiedad que más me sirvió: ________',
    },
    clave: [
      '37.829 · 14.203 · 36.040 (elemento neutro)',
      'a) V, conmutativa   b) F, elemento neutro   c) V, asociativa',
    ],
  },
  {
    id: 'ma4-problemas-suma',
    tema: ADICION,
    titulo: 'Resuelvo problemas de suma',
    reto: '¿Cuánto juntó la feria del curso en dos días?',
    calentamiento: 'Sumar precios redondos del mercado: Bs 250 + Bs 130, Bs 400 + Bs 375.',
    explicacion:
      'Los pasos para resolver un problema: leo, subrayo los datos, pienso qué operación, resuelvo y respondo con una frase completa. Un problema del contexto en la pizarra, paso por paso.',
    ejercicios: [
      'Problema guiado en la pizarra con los cinco pasos (7 min).',
      'Dos problemas en parejas, cada uno con su respuesta escrita (8 min).',
      'Inventar un problema de suma con datos del curso (5 min).',
    ],
    juego:
      '«Mercado del curso»: con precios en la pizarra, cada grupo arma una compra y otro grupo la suma.',
    evaluacion: {
      hacer1: { que: 'Resuelve problemas con los cinco pasos', medicion: 'conteo', meta: 2 },
      hacer2: { que: 'Responde con una frase completa', medicion: 'cotejo' },
      ser: { que: 'Trabaja en equipo y escucha a los demás', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Problemas de la feria',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: [
            'Lee el problema y subraya los datos.',
            'El lunes la feria juntó Bs 1.245 y el martes Bs 2.380.',
            '¿Cuánto juntó en los dos días?',
          ],
          rotulos: ['Operación:', 'Respuesta:'],
        },
        {
          tipo: 'lineas',
          instrucciones: [
            'Una escuela tiene 12.430 libros y recibe 3.865 más.',
            '¿Cuántos libros tiene ahora?',
          ],
          rotulos: ['Operación:', 'Respuesta:'],
        },
      ],
      bitacora: 'El paso que más me ayudó: ________',
    },
    clave: [
      '1.245 + 2.380 = 3.625. La feria juntó Bs 3.625.',
      '12.430 + 3.865 = 16.295. Ahora tiene 16.295 libros.',
    ],
  },
  {
    id: 'ma4-sustraccion',
    tema: SUSTRACCION,
    titulo: 'Resto números grandes y compruebo',
    reto: 'Si tengo Bs 10.000 y gasto Bs 3.750, ¿cuánto me queda?',
    calentamiento: 'Restar centenas y millares exactos: 5.000 - 2.000, 900 - 400, 7.000 - 3.500.',
    explicacion:
      'La resta en columnas: minuendo, sustraendo y diferencia. Cuando la cifra de arriba es menor, se pide prestado a la de la izquierda. La prueba: diferencia + sustraendo = minuendo.',
    ejercicios: [
      'Tres restas con préstamo en la pizarra, explicando cada paso (8 min).',
      'Cada estudiante comprueba una resta con la suma (6 min).',
      'Encontrar el error en una resta mal hecha (6 min).',
    ],
    juego:
      '«Llego a cero»: desde 1.000, por turnos, cada pareja resta lo que marcan dos dados, por 10.',
    evaluacion: {
      hacer1: { que: 'Resuelve restas con préstamo', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Comprueba la resta con la suma', medicion: 'niveles' },
      ser: { que: 'Sigue intentando cuando se equivoca', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Resto y compruebo',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: [
            'Resuelve cada resta en tu cuaderno.',
            'Comprueba sumando la diferencia y el sustraendo.',
          ],
          columnas: ['Resta', 'Diferencia', 'Prueba'],
          filas: [
            ['48.625 - 17.314', '', ''],
            ['30.000 - 12.465', '', ''],
            ['9.204 - 3.578', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Explica con tus palabras para qué sirve la prueba.'],
          lineas: 2,
        },
      ],
      bitacora: 'Una resta que comprobé: ________',
    },
    clave: [
      '31.311 (31.311 + 17.314 = 48.625)',
      '17.535 (17.535 + 12.465 = 30.000)',
      '5.626 (5.626 + 3.578 = 9.204)',
    ],
  },
  {
    id: 'ma4-combinadas',
    tema: /^sustracci[oó]n|combinad/i,
    titulo: 'Sumas y restas combinadas',
    reto: '¿Qué se resuelve primero: lo de adentro del paréntesis o lo de afuera?',
    calentamiento: 'Cadenas de suma y resta en voz alta: 500 + 300 - 200 + 100.',
    explicacion:
      'Sin paréntesis se resuelve de izquierda a derecha; con paréntesis, primero lo de adentro. Un problema de dos pasos: lo que se compra y lo que sobra.',
    ejercicios: [
      'Dos operaciones con paréntesis, paso a paso en la pizarra (6 min).',
      'Un problema de dos pasos en parejas (8 min).',
      'Cada pareja explica al curso el camino que siguió (6 min).',
    ],
    juego:
      '«El camino del número»: un recorrido de sumas y restas en la pizarra; gana el equipo que llega al número final correcto.',
    evaluacion: {
      hacer1: { que: 'Resuelve operaciones combinadas en orden', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Resuelve un problema de dos pasos', medicion: 'niveles' },
      ser: { que: 'Explica su procedimiento a los demás', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Primero lo de adentro',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Resuelve en tu cuaderno y anota el resultado.'],
          columnas: ['Operación', 'Resultado'],
          filas: [
            ['(4.500 + 2.300) - 1.800', ''],
            ['15.000 - (6.200 + 3.400)', ''],
            ['8.750 - 2.250 + 1.000', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: [
            'Mariela tiene Bs 5.000 y compra una mochila de Bs 1.350.',
            'Luego compra cuadernos por Bs 480. ¿Cuánto le queda?',
          ],
          rotulos: ['Operación:', 'Respuesta:'],
        },
      ],
      bitacora: 'Lo que resuelvo primero: ________',
    },
    clave: ['5.000 · 5.400 · 7.500', '5.000 - 1.350 - 480 = 3.170. Le quedan Bs 3.170.'],
  },
  {
    id: 'ma4-poligonos',
    tema: FIGURAS,
    titulo: 'Polígonos y triángulos: los reconozco y mido su perímetro',
    reto: '¿Qué figuras planas ves en el aula?',
    calentamiento:
      'Sumar tres o cuatro números pequeños (12 + 8 + 15): así se calcula el perímetro.',
    explicacion:
      'Polígono: figura cerrada de lados rectos, con lados, vértices y ángulos. Triángulos por sus lados (equilátero, isósceles, escaleno) y cuadriláteros (cuadrado, rectángulo, rombo, trapecio). Perímetro: la suma de todos los lados.',
    ejercicios: [
      'Buscar polígonos en el aula y contar sus lados y vértices (6 min).',
      'Clasificar triángulos de cartulina por sus lados (6 min).',
      'Medir con regla el perímetro del cuaderno y de la mesa (8 min).',
    ],
    juego:
      '«Figuras con lana»: en grupos de 3 o 4, con una lana, forman un triángulo, un cuadrado y un rectángulo.',
    evaluacion: {
      hacer1: { que: 'Clasifica triángulos por sus lados', medicion: 'cotejo' },
      hacer2: { que: 'Calcula el perímetro midiendo los lados', medicion: 'conteo', meta: 3 },
      ser: { que: 'Cuida la regla y el material del grupo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Figuras y perímetros',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa la tabla.'],
          columnas: ['Figura', 'Lados', 'Vértices'],
          filas: [
            ['Triángulo', '', ''],
            ['Cuadrado', '', ''],
            ['Pentágono', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: [
            'Calcula el perímetro de cada figura.',
            'Un triángulo tiene lados de 5 cm, 5 cm y 3 cm.',
            'Un rectángulo mide 8 cm de largo y 4 cm de ancho.',
          ],
          rotulos: ['Triángulo:', 'Rectángulo:'],
        },
      ],
      bitacora: 'Un polígono que vi en mi casa: ________',
    },
    clave: [
      'Triángulo: 3 lados y 3 vértices · cuadrado: 4 y 4 · pentágono: 5 y 5',
      'Triángulo: 5 + 5 + 3 = 13 cm (isósceles) · rectángulo: 8 + 4 + 8 + 4 = 24 cm',
    ],
  },
  {
    id: 'ma4-cuerpos',
    tema: CUERPOS,
    titulo: 'Prismas, pirámides y cuerpos redondos',
    reto: '¿En qué se parece una caja de fósforos a una pirámide? ¿En qué no?',
    calentamiento: 'El maestro muestra un objeto y el curso dice rápido cuántas caras ve.',
    explicacion:
      'Los cuerpos geométricos tienen largo, ancho y alto. Prisma: dos bases iguales. Pirámide: una base y un vértice arriba. Cuerpos redondos: cilindro, cono y esfera. Sus elementos: caras, aristas y vértices.',
    ejercicios: [
      'Clasificar objetos traídos de casa: cajas, latas, pelotas, conos (7 min).',
      'Contar caras, aristas y vértices de un prisma y una pirámide (7 min).',
      'Armar un cubo con su plantilla desplegada (6 min).',
    ],
    juego:
      '«¿Qué cuerpo es?»: un estudiante toca un objeto con los ojos cerrados y lo describe; el curso adivina.',
    evaluacion: {
      hacer1: { que: 'Clasifica cuerpos en prismas, pirámides y redondos', medicion: 'cotejo' },
      hacer2: { que: 'Cuenta caras, aristas y vértices', medicion: 'conteo', meta: 3 },
      ser: { que: 'Trae y comparte su material', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Cuerpos de mi casa',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Cuenta y completa.'],
          columnas: ['Cuerpo', 'Caras', 'Aristas', 'Vértices'],
          filas: [
            ['Cubo', '', '', ''],
            ['Prisma triangular', '', '', ''],
            ['Pirámide cuadrada', '', '', ''],
          ],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja un objeto de tu casa con cada forma.'],
          cuadros: ['Prisma', 'Pirámide', 'Cilindro'],
        },
      ],
      bitacora: 'Un cuerpo redondo de mi casa: ________',
    },
    clave: [
      'Cubo: 6 caras, 12 aristas, 8 vértices',
      'Prisma triangular: 5 caras, 9 aristas, 6 vértices',
      'Pirámide cuadrada: 5 caras, 8 aristas, 5 vértices',
    ],
  },
]

// ── 2.º trimestre: multiplicación, división y medidas ────────────────────────
const MULTIPLICACION = /^(?!.*fracci).*multiplic/i
const DIVISION = /^(?!.*fracci).*divisi/i
const MEDIDAS = /medida|equivalenc|conversi/i
const ROMANOS = /romano/i
// ── 3.er trimestre: fracciones, decimales y gráficos ─────────────────────────
const FRACCIONES = /fracci/i
const FRACCIONES_OPERACIONES = /fracciones equivalentes|homog/i
const DECIMALES = /decimal/i
const GRAFICOS = /pictograma|gr[aá]fico/i

const G4_T2 = [
  {
    id: 'ma4-multiplicacion',
    tema: MULTIPLICACION,
    titulo: 'Multiplico por números de 2 y 3 cifras',
    reto: 'Un minibús lleva 23 pasajeros. ¿Cuántos lleva en 1.234 viajes?',
    calentamiento: 'Tablas en cadena: el maestro dice 7 × 8 y cada uno sigue con el siguiente.',
    explicacion:
      'La multiplicación es una suma repetida. Para multiplicar por 23 se multiplica por 3, luego por 20 (corriendo un lugar) y se suman los productos parciales. Términos: factores y producto.',
    ejercicios: [
      'Dos multiplicaciones resueltas paso a paso en la pizarra (8 min).',
      'En parejas: una multiplicación por 2 cifras y otra por 3 (7 min).',
      'Multiplicar por 10, 100 y 1.000: agregar ceros (5 min).',
    ],
    juego:
      '«Carrera de productos»: dos filas; el primero de cada fila resuelve en la pizarra y pasa la tiza.',
    evaluacion: {
      hacer1: { que: 'Resuelve multiplicaciones por 2 y 3 cifras', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Ordena los productos parciales', medicion: 'niveles' },
      ser: { que: 'Persevera cuando la cuenta es larga', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Multiplicaciones largas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Resuelve en tu cuaderno.', 'Escribe aquí el producto.'],
          columnas: ['Multiplicación', 'Producto'],
          filas: [
            ['1.234 × 23', ''],
            ['2.405 × 312', ''],
            ['215 × 104', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Completa.'],
          rotulos: ['45 × 10 =', '45 × 100 =', '45 × 1.000 ='],
        },
      ],
      bitacora: 'El paso que me costó más: ________',
    },
    clave: ['28.382 · 750.360 · 22.360', '450 · 4.500 · 45.000'],
  },
  {
    id: 'ma4-problemas-multiplicacion',
    tema: MULTIPLICACION,
    titulo: 'Resuelvo problemas de multiplicación',
    reto: '¿Cuántos días hay en 4 años sin bisiesto?',
    calentamiento: 'Dobles y mitades rápidos: 25, 50, 125, 250.',
    explicacion:
      'Cuándo se multiplica: cuando se repite la misma cantidad varias veces. Los cinco pasos del problema: leo, subrayo los datos, pienso la operación, resuelvo y respondo con una frase.',
    ejercicios: [
      'Un problema guiado en la pizarra con los cinco pasos (7 min).',
      'Dos problemas en parejas con respuesta escrita (8 min).',
      'Inventar un problema de multiplicación del mercado (5 min).',
    ],
    juego:
      '«La tienda por mayor»: cada grupo compra cajas de 12 o 24 productos y calcula cuántos lleva.',
    evaluacion: {
      hacer1: { que: 'Resuelve problemas con los cinco pasos', medicion: 'conteo', meta: 2 },
      hacer2: { que: 'Elige la operación correcta', medicion: 'cotejo' },
      ser: { que: 'Escucha la explicación de su pareja', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Problemas por mayor',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Una caja trae 12 cuadernos.', '¿Cuántos cuadernos hay en 1.250 cajas?'],
          rotulos: ['Operación:', 'Respuesta:'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Un año tiene 365 días.', '¿Cuántos días hay en 4 años sin bisiesto?'],
          rotulos: ['Operación:', 'Respuesta:'],
        },
      ],
      bitacora: 'Sé que tengo que multiplicar cuando: ________',
    },
    clave: ['1.250 × 12 = 15.000. Hay 15.000 cuadernos.', '365 × 4 = 1.460. Hay 1.460 días.'],
  },
  {
    id: 'ma4-division',
    tema: DIVISION,
    titulo: 'Divido entre números de 2 y 3 cifras',
    reto: 'Si repartimos 9.456 hojas entre 24 cursos, ¿cuántas le tocan a cada uno?',
    calentamiento: 'Mitades y tercios: ¿cuánto es la mitad de 480? ¿Y un tercio de 900?',
    explicacion:
      'La división es repartir en partes iguales. Términos: dividendo, divisor, cociente y residuo. Se toman cifras del dividendo hasta que alcance para el divisor. La prueba: cociente × divisor + residuo = dividendo.',
    ejercicios: [
      'Dos divisiones resueltas en la pizarra, explicando cada paso (8 min).',
      'En parejas: una división entre 2 cifras y su prueba (7 min).',
      'Encontrar el error en una división mal hecha (5 min).',
    ],
    juego: '«Reparto justo»: con semillas o tapas, cada grupo reparte 96 entre 8 y luego entre 12.',
    evaluacion: {
      hacer1: { que: 'Resuelve divisiones entre 2 y 3 cifras', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Comprueba con la prueba de la división', medicion: 'niveles' },
      ser: { que: 'Revisa su trabajo antes de entregar', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Divisiones y su prueba',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Resuelve en tu cuaderno.', 'Escribe el cociente y el residuo.'],
          columnas: ['División', 'Cociente', 'Residuo'],
          filas: [
            ['8.645 ÷ 35', '', ''],
            ['9.456 ÷ 24', '', ''],
            ['17.325 ÷ 105', '', ''],
          ],
        },
        {
          tipo: 'vf',
          instrucciones: ['Marca V si es verdad y F si es falso.'],
          frases: [
            'El residuo siempre es menor que el divisor.',
            'En 20 ÷ 4 el divisor es 20.',
            'Si 6 × 7 = 42, entonces 42 ÷ 7 = 6.',
          ],
        },
      ],
      bitacora: 'Para comprobar una división yo: ________',
    },
    clave: [
      '247, residuo 0 · 394, residuo 0 · 165, residuo 0',
      'a) V   b) F, el divisor es 4   c) V',
    ],
  },
  {
    id: 'ma4-problemas-division',
    tema: DIVISION,
    titulo: 'Resuelvo problemas de reparto',
    reto: '¿Cuántos buses de 120 asientos se necesitan para 36.000 personas?',
    calentamiento: 'Dividir entre 10 y 100: quitar ceros. 4.500 ÷ 10, 7.000 ÷ 100.',
    explicacion:
      'Cuándo se divide: cuando se reparte en partes iguales o se agrupa. Qué hacer con el residuo: a veces sobra, a veces obliga a sumar uno más (si sobran personas, hace falta otro bus).',
    ejercicios: [
      'Un problema guiado con los cinco pasos (7 min).',
      'Dos problemas en parejas, uno con residuo (8 min).',
      'Discutir: ¿qué hacemos con lo que sobra? (5 min).',
    ],
    juego:
      '«Formen grupos»: el maestro dice un número y el curso se agrupa; los que sobran son el residuo.',
    evaluacion: {
      hacer1: { que: 'Resuelve problemas de reparto', medicion: 'conteo', meta: 2 },
      hacer2: { que: 'Interpreta el residuo en el problema', medicion: 'niveles' },
      ser: { que: 'Trabaja en equipo y respeta turnos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Problemas de reparto',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Un bus tiene 120 asientos.', '¿Cuántos buses llevan a 36.000 personas?'],
          rotulos: ['Operación:', 'Respuesta:'],
        },
        {
          tipo: 'lineas',
          instrucciones: [
            'Se reparten 2.750 panes en 125 bolsas iguales.',
            '¿Cuántos panes van en cada bolsa?',
          ],
          rotulos: ['Operación:', 'Respuesta:'],
        },
      ],
      bitacora: 'Lo que sobra en una división se llama: ________',
    },
    clave: [
      '36.000 ÷ 120 = 300. Se necesitan 300 buses.',
      '2.750 ÷ 125 = 22. Van 22 panes en cada bolsa.',
    ],
  },
  {
    id: 'ma4-medidas-longitud',
    tema: MEDIDAS,
    titulo: 'Mido longitudes con el metro y con medidas de mi comunidad',
    reto: '¿Cuántas cuartas mide tu pupitre? ¿Y en centímetros?',
    calentamiento: 'Estimar a ojo: ¿cuánto mide la pizarra? ¿Y la puerta? Se anota en la pizarra.',
    explicacion:
      'Medidas no convencionales del contexto: cuarta, jeme, brazada, paso, pie; cambian según quién mide. El Sistema Internacional usa el metro: 1 m = 100 cm, 1 cm = 10 mm, 1 km = 1.000 m.',
    ejercicios: [
      'Medir el pupitre en cuartas y luego con la regla (7 min).',
      'Comparar: ¿por qué las cuartas de dos estudiantes no dan igual? (6 min).',
      'Convertir metros a centímetros y kilómetros a metros (7 min).',
    ],
    juego:
      '«Adivina la medida»: cada grupo estima un objeto, lo mide, y gana el que más se acercó.',
    evaluacion: {
      hacer1: { que: 'Mide con regla y con medidas del contexto', medicion: 'cotejo' },
      hacer2: { que: 'Convierte entre km, m y cm', medicion: 'conteo', meta: 4 },
      ser: { que: 'Cuida y comparte los instrumentos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mis medidas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Mide cada objeto de dos formas.'],
          columnas: ['Objeto', 'En cuartas', 'En centímetros'],
          filas: [
            ['Mi pupitre', '', ''],
            ['Mi cuaderno', '', ''],
            ['La puerta', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Completa.'],
          rotulos: ['3 m = ___ cm', '2 km = ___ m', '500 cm = ___ m', '40 mm = ___ cm'],
        },
      ],
      bitacora: 'Una medida que usan en mi casa: ________',
    },
    clave: [
      'La primera tabla depende de lo que midió cada estudiante.',
      '300 cm · 2.000 m · 5 m · 4 cm',
    ],
  },
  {
    id: 'ma4-medidas-masa',
    tema: MEDIDAS,
    titulo: 'Peso y capacidad: kilo, gramo, litro y la arroba',
    reto: '¿Qué pesa más: un kilo de papa o un kilo de algodón?',
    calentamiento: 'Ordenar del más liviano al más pesado objetos que el curso trae a la mesa.',
    explicacion:
      'La masa se mide en kilogramos y gramos: 1 kg = 1.000 g. La capacidad en litros: 1 L = 1.000 mL. En el mercado se usan la arroba (unas 25 libras, 11,5 kg) y el quintal (4 arrobas), medidas del contexto.',
    ejercicios: [
      'Leer etiquetas de productos: ¿cuántos gramos o mililitros trae? (7 min).',
      'Convertir kilos a gramos y litros a mililitros (7 min).',
      'Problema del mercado con arrobas y quintales (6 min).',
    ],
    juego:
      '«La balanza»: con una balanza de colgador hecha con un gancho, cada grupo compara dos bolsas.',
    evaluacion: {
      hacer1: { que: 'Convierte kg a g y L a mL', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Elige la unidad adecuada para medir', medicion: 'niveles' },
      ser: { que: 'Trae y comparte su material', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'En el mercado',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa.'],
          rotulos: ['2 kg = ___ g', '3.000 g = ___ kg', '5 L = ___ mL', '1 quintal = ___ arrobas'],
        },
        {
          tipo: 'tabla',
          instrucciones: ['Escribe con qué unidad lo medirías: kg, g, L o mL.'],
          columnas: ['Objeto', 'Unidad'],
          filas: [
            ['Una bolsa de arroz', ''],
            ['Un frasco de jarabe', ''],
            ['El agua de un turril', ''],
          ],
        },
      ],
      bitacora: 'En mi casa se compra por arroba: ________',
    },
    clave: ['2.000 g · 3 kg · 5.000 mL · 4 arrobas', 'kg · mL · L'],
  },
  {
    id: 'ma4-romanos',
    tema: ROMANOS,
    titulo: 'Leo y escribo números romanos hasta el mil',
    reto: '¿Dónde viste números romanos? ¿En un reloj, en un libro, en un monumento?',
    calentamiento: 'Recordar: I = 1, V = 5, X = 10. El curso escribe del 1 al 10 en romanos.',
    explicacion:
      'Los siete signos: I, V, X, L (50), C (100), D (500) y M (1.000). Reglas: un signo a la derecha suma (VI = 6); a la izquierda resta (IV = 4); no se repite un signo más de tres veces.',
    ejercicios: [
      'Escribir en romanos los números del curso: fecha, edad, grado (7 min).',
      'Pasar romanos a números: XLIV, XC, CD, DCCL (7 min).',
      'Encontrar errores: IIII, VV, IC (6 min).',
    ],
    juego:
      '«Reloj romano»: el maestro marca una hora en un reloj romano de cartón y el curso la lee.',
    evaluacion: {
      hacer1: { que: 'Escribe números en romanos', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Aplica las reglas de suma y resta', medicion: 'niveles' },
      ser: { que: 'Respeta el turno al responder', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Números romanos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe cada número en romanos.'],
          columnas: ['Número', 'En romanos'],
          filas: [
            ['14', ''],
            ['49', ''],
            ['90', ''],
            ['400', ''],
            ['1.000', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe qué número es.'],
          rotulos: ['XXVII =', 'LX =', 'CDXL =', 'DCCL ='],
        },
      ],
      bitacora: 'Escribo mi edad en romanos: ________',
    },
    clave: ['XIV · XLIX · XC · CD · M', '27 · 60 · 440 · 750'],
  },
  {
    id: 'ma4-equivalencias',
    tema: MEDIDAS,
    titulo: 'Equivalencias y conversiones de medidas',
    reto: 'Si caminas 2.500 m para llegar a la escuela, ¿son más o menos de 3 km?',
    calentamiento: 'Multiplicar y dividir entre 10, 100 y 1.000 en cadena.',
    explicacion:
      'Para pasar de una unidad mayor a una menor se multiplica (km a m: × 1.000); de una menor a una mayor se divide (cm a m: ÷ 100). La escalera de unidades en la pizarra: km, m, cm, mm; kg, g; L, mL.',
    ejercicios: [
      'Subir y bajar la escalera de unidades con ejemplos (7 min).',
      'Conversiones en parejas, una por cada unidad (7 min).',
      'Problema: el recorrido a la escuela en metros y en kilómetros (6 min).',
    ],
    juego: '«Dominó de equivalencias»: fichas con 1 km y 1.000 m, 1 kg y 1.000 g, que se juntan.',
    evaluacion: {
      hacer1: { que: 'Convierte medidas usando la escalera', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Explica si multiplica o divide', medicion: 'niveles' },
      ser: { que: 'Ayuda a su pareja sin darle la respuesta', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La escalera de medidas',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa.'],
          rotulos: [
            '4 km = ___ m',
            '2.500 m = ___ km',
            '350 cm = ___ m',
            '6 kg = ___ g',
            '7.500 mL = ___ L',
          ],
        },
        {
          tipo: 'vf',
          instrucciones: ['Marca V si es verdad y F si es falso.'],
          frases: ['1 km es más que 900 m.', '1 kg es igual a 100 g.', 'Medio litro son 500 mL.'],
        },
      ],
      bitacora: 'Para pasar de km a m yo: ________',
    },
    clave: ['4.000 m · 2,5 km · 3,5 m · 6.000 g · 7,5 L', 'a) V   b) F, son 1.000 g   c) V'],
  },
]

const G4_T3 = [
  {
    id: 'ma4-fracciones',
    tema: FRACCIONES,
    titulo: 'La fracción: partes iguales de un entero',
    reto: 'Si parto una marraqueta en 4 partes iguales y como 1, ¿qué parte comí?',
    calentamiento: 'Doblar una hoja en 2, en 4 y en 8: ¿cuántas partes salen cada vez?',
    explicacion:
      'Una fracción tiene numerador (las partes que tomo) y denominador (en cuántas partes iguales se dividió el entero). Se lee: 1/2 un medio, 1/3 un tercio, 3/4 tres cuartos, 5/8 cinco octavos.',
    ejercicios: [
      'Pintar fracciones en figuras dibujadas en la pizarra (7 min).',
      'Leer y escribir fracciones dictadas (6 min).',
      'Fracciones de una cantidad: 1/2 de 20 caramelos (7 min).',
    ],
    juego:
      '«La pizza del curso»: círculos de papel en partes; cada grupo arma la fracción que se dicta.',
    evaluacion: {
      hacer1: { que: 'Representa fracciones con dibujos', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Lee y escribe fracciones', medicion: 'niveles' },
      ser: { que: 'Comparte su material con el grupo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mis fracciones',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja una figura y pinta la fracción.'],
          cuadros: ['1/2', '3/4', '2/3'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe cómo se lee.'],
          rotulos: ['1/3 se lee:', '5/8 se lee:', '7/10 se lee:'],
        },
      ],
      bitacora: 'Una fracción que uso en mi casa: ________',
    },
    clave: [
      'Cada dibujo con las partes iguales y pintadas las que dice el numerador.',
      'Un tercio · cinco octavos · siete décimos',
    ],
  },
  {
    id: 'ma4-fracciones-equivalentes',
    tema: FRACCIONES_OPERACIONES,
    titulo: 'Fracciones equivalentes',
    reto: '¿Es lo mismo comer 1/2 marraqueta que 2/4 de marraqueta?',
    calentamiento: 'Doblar la misma hoja en 2 y luego en 4: ¿cuántos cuartos caben en un medio?',
    explicacion:
      'Dos fracciones son equivalentes si representan la misma parte del entero: 1/2 = 2/4 = 4/8. Se obtienen multiplicando o dividiendo el numerador y el denominador por el mismo número.',
    ejercicios: [
      'Tiras de papel: comparar 1/2, 2/4 y 4/8 (7 min).',
      'Completar fracciones equivalentes: 1/3 = ?/6 (7 min).',
      'Simplificar: 6/8, 4/12, 5/10 (6 min).',
    ],
    juego: '«Parejas iguales»: tarjetas con fracciones; gana quien junta dos equivalentes.',
    evaluacion: {
      hacer1: { que: 'Encuentra fracciones equivalentes', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Simplifica fracciones', medicion: 'niveles' },
      ser: { que: 'Espera su turno en el juego', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Fracciones que valen lo mismo',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa para que sean equivalentes.'],
          rotulos: ['1/2 = ___/6', '2/3 = ___/9', '3/4 = 6/___', '1/5 = 2/___'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Simplifica.'],
          rotulos: ['6/8 =', '4/12 =', '5/10 ='],
        },
      ],
      bitacora: 'Dos fracciones son equivalentes cuando: ________',
    },
    clave: ['3 · 6 · 8 · 10', '3/4 · 1/3 · 1/2'],
  },
  {
    id: 'ma4-fracciones-homogeneas',
    tema: FRACCIONES_OPERACIONES,
    titulo: 'Sumo y resto fracciones del mismo denominador',
    reto: 'Comí 2/8 de la torta y mi hermano 3/8. ¿Cuánto comimos entre los dos?',
    calentamiento: 'Contar de octavo en octavo: 1/8, 2/8, 3/8… hasta 8/8 = 1 entero.',
    explicacion:
      'Fracciones homogéneas: tienen el mismo denominador. Para sumarlas o restarlas se suman o restan los numeradores y se deja el mismo denominador: 2/8 + 3/8 = 5/8; 7/10 - 4/10 = 3/10.',
    ejercicios: [
      'Sumar fracciones con tiras de papel y luego con números (7 min).',
      'Restas de fracciones homogéneas en parejas (7 min).',
      'Problema de la torta: ¿cuánto queda? (6 min).',
    ],
    juego:
      '«Completa el entero»: con tarjetas de octavos, cada grupo junta fracciones hasta formar 8/8.',
    evaluacion: {
      hacer1: { que: 'Suma y resta fracciones homogéneas', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Resuelve un problema con fracciones', medicion: 'niveles' },
      ser: { que: 'Explica su respuesta con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La torta del curso',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Resuelve.'],
          columnas: ['Operación', 'Resultado'],
          filas: [
            ['2/8 + 3/8', ''],
            ['4/9 + 4/9', ''],
            ['7/10 - 4/10', ''],
            ['5/6 - 1/6', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Comimos 5/8 de la torta.', '¿Qué parte de la torta queda?'],
          rotulos: ['Operación:', 'Respuesta:'],
        },
      ],
      bitacora: 'Al sumar fracciones homogéneas el denominador: ________',
    },
    clave: ['5/8 · 8/9 · 3/10 · 4/6 (= 2/3)', '8/8 - 5/8 = 3/8. Queda 3/8 de la torta.'],
  },
  {
    id: 'ma4-decimales',
    tema: DECIMALES,
    titulo: 'Los números decimales: décimos y centésimos',
    reto: 'Un pan cuesta Bs 0,50. ¿Qué quiere decir ese 0,50?',
    calentamiento: 'Contar monedas: 10 monedas de 10 centavos, ¿cuánto suman?',
    explicacion:
      'Un entero se divide en 10 décimos (0,1) o en 100 centésimos (0,01). La coma separa la parte entera de la decimal. Con dinero: Bs 2,35 son 2 bolivianos y 35 centavos. 0,5 = 5/10 = 1/2.',
    ejercicios: [
      'Escribir precios del mercado con coma (6 min).',
      'Ubicar decimales en la tabla: unidad, décimo, centésimo (7 min).',
      'Comparar: ¿qué es mayor, 0,5 o 0,45? (7 min).',
    ],
    juego:
      '«La tienda con centavos»: cada grupo paga con monedas de juguete un precio con decimales.',
    evaluacion: {
      hacer1: { que: 'Lee y escribe números decimales', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Compara y ordena decimales', medicion: 'niveles' },
      ser: { que: 'Cuida el material de la tienda', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Precios con coma',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe cada cifra en su lugar.'],
          columnas: ['Número', 'Unidades', 'Décimos', 'Centésimos'],
          filas: [
            ['2,35', '', '', ''],
            ['0,8', '', '', ''],
            ['4,07', '', '', ''],
          ],
        },
        {
          tipo: 'vf',
          instrucciones: ['Marca V si es verdad y F si es falso.'],
          frases: [
            '0,5 es mayor que 0,45.',
            '0,1 es igual a 1/10.',
            'Bs 3,20 son 3 bolivianos y 2 centavos.',
          ],
        },
      ],
      bitacora: 'Un precio con decimales que vi: ________',
    },
    clave: [
      '2,35: 2 U, 3 d, 5 c · 0,8: 0 U, 8 d, 0 c · 4,07: 4 U, 0 d, 7 c',
      'a) V   b) V   c) F, son 3 bolivianos y 20 centavos',
    ],
  },
  {
    id: 'ma4-decimales-operaciones',
    tema: DECIMALES,
    titulo: 'Sumo y resto números decimales',
    reto: 'Compro un cuaderno de Bs 3,50 y un lápiz de Bs 2,25. ¿Cuánto pago?',
    calentamiento: 'Completar a un boliviano: 0,75 + ___ = 1; 0,40 + ___ = 1.',
    explicacion:
      'Para sumar o restar decimales se ponen en columna con las comas una debajo de otra, se completa con ceros si hace falta (3,5 = 3,50) y se opera como con números naturales; la coma baja en su lugar.',
    ejercicios: [
      'Dos sumas de precios en la pizarra, coma bajo coma (7 min).',
      'Restas de vuelto en parejas: pago Bs 10 (7 min).',
      'Encontrar el error de una suma con la coma mal puesta (6 min).',
    ],
    juego: '«El vuelto justo»: un estudiante es cajero y devuelve el cambio; el grupo comprueba.',
    evaluacion: {
      hacer1: { que: 'Suma y resta decimales coma bajo coma', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Calcula el vuelto de una compra', medicion: 'niveles' },
      ser: { que: 'Es honesto al dar y recibir el vuelto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Cuentas de la tienda',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Resuelve con la coma bajo la coma.'],
          columnas: ['Operación', 'Resultado'],
          filas: [
            ['3,5 + 2,25', ''],
            ['4,8 + 1,65', ''],
            ['10 - 3,75', ''],
            ['7,2 - 2,85', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Pago con Bs 10 una compra de Bs 6,40.', '¿Cuánto me dan de vuelto?'],
          rotulos: ['Operación:', 'Respuesta:'],
        },
      ],
      bitacora: 'Lo más importante al sumar decimales: ________',
    },
    clave: ['5,75 · 6,45 · 6,25 · 4,35', '10 - 6,40 = 3,60. Me dan Bs 3,60 de vuelto.'],
  },
  {
    id: 'ma4-pictogramas',
    tema: GRAFICOS,
    titulo: 'Recojo datos y armo un pictograma',
    reto: '¿Cuál es la fruta favorita del curso?',
    calentamiento: 'Contar de 2 en 2 y de 5 en 5, porque un dibujo puede valer 2 o 5.',
    explicacion:
      'Para un pictograma: se hace una pregunta, se cuentan las respuestas en una tabla de frecuencias con palitos, y cada dibujo vale una cantidad (la clave). Medio dibujo vale la mitad.',
    ejercicios: [
      'Encuesta de la fruta favorita con palitos en la pizarra (7 min).',
      'Pasar los palitos a una tabla de frecuencias (6 min).',
      'Dibujar el pictograma: cada fruta dibujada vale 2 votos (7 min).',
    ],
    juego:
      '«¿Qué dice el gráfico?»: el maestro muestra un pictograma y los grupos responden preguntas.',
    evaluacion: {
      hacer1: { que: 'Organiza datos en una tabla de frecuencias', medicion: 'cotejo' },
      hacer2: { que: 'Lee un pictograma con su clave', medicion: 'conteo', meta: 3 },
      ser: { que: 'Respeta la opinión de los demás en la encuesta', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La fruta favorita',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Anota los votos del curso.', 'Cada dibujo vale 2 votos.'],
          columnas: ['Fruta', 'Votos', 'Dibujos'],
          filas: [
            ['Plátano', '', ''],
            ['Manzana', '', ''],
            ['Naranja', '', ''],
            ['Papaya', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Si cada dibujo vale 2 votos, ¿cuántos votos son?'],
          rotulos: ['3 dibujos =', '5 dibujos =', '2 dibujos y medio ='],
        },
      ],
      bitacora: 'La fruta que ganó en el curso: ________',
    },
    clave: ['La tabla depende de los votos del curso: dibujos = votos ÷ 2.', '6 · 10 · 5'],
  },
  {
    id: 'ma4-barras',
    tema: GRAFICOS,
    titulo: 'El gráfico de barras',
    reto: '¿En qué mes cumplen años más estudiantes del curso?',
    calentamiento: 'Leer una tabla de la pizarra: ¿cuál es el mayor? ¿y el menor?',
    explicacion:
      'El gráfico de barras tiene dos ejes: en uno van las categorías y en el otro la cantidad con una escala pareja (de 1 en 1, de 2 en 2). La altura de cada barra es su frecuencia. Lleva título y nombres en los ejes.',
    ejercicios: [
      'Encuesta: ¿cómo llegas a la escuela? (a pie, minibús, bici) (6 min).',
      'Armar el gráfico de barras en papel cuadriculado (8 min).',
      'Responder: ¿cuántos más llegan a pie que en minibús? (6 min).',
    ],
    juego:
      '«Barras humanas»: el curso se forma en filas según su respuesta y se ve el gráfico vivo.',
    evaluacion: {
      hacer1: { que: 'Dibuja un gráfico de barras con escala', medicion: 'niveles' },
      hacer2: { que: 'Responde preguntas leyendo el gráfico', medicion: 'conteo', meta: 3 },
      ser: { que: 'Trabaja con orden y limpieza', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Cómo llego a la escuela',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Anota cuántos llegan de cada forma.'],
          columnas: ['Forma', 'Cantidad'],
          filas: [
            ['A pie', ''],
            ['Minibús', ''],
            ['Bicicleta', ''],
            ['Otro', ''],
          ],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja el gráfico de barras.', 'Ponle título y nombre a los ejes.'],
          cuadros: ['Mi gráfico de barras'],
        },
      ],
      bitacora: 'Lo que más me sorprendió del gráfico: ________',
    },
    clave: [
      'La tabla depende del curso.',
      'El gráfico: una barra por forma, alto según la cantidad, escala pareja, título y ejes.',
    ],
  },
  {
    id: 'ma4-circular-lineas',
    tema: GRAFICOS,
    titulo: 'El gráfico circular y el gráfico de líneas',
    reto: '¿Cómo cambió la temperatura de la mañana a la tarde?',
    calentamiento: 'Mitad, cuarto y tres cuartos de un círculo dibujado en la pizarra.',
    explicacion:
      'El gráfico circular muestra partes de un todo: la mitad del círculo es la mitad de los datos. El gráfico de líneas muestra cómo cambia algo con el tiempo: se marcan puntos y se unen con una línea.',
    ejercicios: [
      'Leer un gráfico circular de cómo se gasta el dinero de una familia (6 min).',
      'Marcar la temperatura de 4 horas del día y unir los puntos (8 min).',
      'Elegir: ¿qué gráfico sirve para cada pregunta? (6 min).',
    ],
    juego:
      '«¿Sube o baja?»: el maestro cuenta una historia y el curso dibuja con el brazo la línea.',
    evaluacion: {
      hacer1: { que: 'Lee un gráfico circular', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Construye un gráfico de líneas', medicion: 'niveles' },
      ser: { que: 'Participa y respeta el turno', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La temperatura del día',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Copia las temperaturas de la pizarra.'],
          columnas: ['Hora', 'Temperatura (°C)'],
          filas: [
            ['8:00', ''],
            ['10:00', ''],
            ['12:00', ''],
            ['14:00', ''],
          ],
        },
        {
          tipo: 'vf',
          instrucciones: ['Marca V si es verdad y F si es falso.'],
          frases: [
            'El gráfico circular muestra partes de un todo.',
            'El gráfico de líneas sirve para ver cómo cambia algo.',
            'La mitad del círculo es la cuarta parte de los datos.',
          ],
        },
      ],
      bitacora: 'El gráfico que más me gustó: ________',
    },
    clave: ['La tabla depende de las temperaturas del día.', 'a) V   b) V   c) F, es la mitad'],
  },
]

// ── Matemática 5.° de Primaria (27-12-2026) ──────────────────────────────────
// Contenidos de Planes y Programas 2023 y de la Ampliación 2026 del catálogo.
const MULTIPLOS = /m[uú]ltiplos y divisores|m[ií]nimo com[uú]n|m[aá]ximo com[uú]n/i
const FRACCIONES_5 = /fracci/i
const PARALELISMO = /paralelismo|intersecci/i
const PARALELOGRAMOS = /paralelogramo/i
const PLANO = /plano cartesiano/i
const RAZONES = /raz[oó]n|proporci/i
const REGLA_DE_TRES = /reglas? de tres/i
const MEDIDAS_5 = /^(?!.*tendencia).*(medida|superficie|volumen|per[ií]metro y [aá]rea)/i
const POTENCIA = /potencia/i
const DATOS_5 = /tallo|pictograma|barras simples/i

const G5 = [
  {
    id: 'ma5-multiplos',
    tema: MULTIPLOS,
    titulo: 'Múltiplos, divisores y números primos',
    reto: '¿De cuántas formas se pueden formar filas iguales con 24 estudiantes?',
    calentamiento: 'Contar de 6 en 6 y de 8 en 8 en cadena, hasta 60.',
    explicacion:
      'Los múltiplos de un número salen de multiplicarlo por 1, 2, 3… Un divisor lo divide exacto, sin residuo. Un número primo sólo tiene dos divisores: el 1 y él mismo (2, 3, 5, 7, 11…). Criterios: termina en 0, 2, 4, 6, 8 (es divisible entre 2); en 0 o 5 (entre 5).',
    ejercicios: [
      'Escribir los 10 primeros múltiplos de 6 (5 min).',
      'Buscar todos los divisores de 24 y de 36 con fichas en filas (8 min).',
      'La criba: tachar en la tabla del 1 al 30 hasta que queden los primos (7 min).',
    ],
    juego: '«Fizz-buzz boliviano»: en ronda se cuenta y en cada múltiplo de 3 se dice «¡chuño!».',
    evaluacion: {
      hacer1: { que: 'Encuentra los divisores de un número', medicion: 'conteo', meta: 2 },
      hacer2: { que: 'Reconoce los números primos', medicion: 'niveles' },
      ser: { que: 'Persevera hasta encontrar todos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Múltiplos y divisores',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa.'],
          rotulos: ['Divisores de 24:', 'Divisores de 36:', 'Primos menores que 30:'],
        },
        {
          tipo: 'vf',
          instrucciones: ['Marca V si es verdad y F si es falso.'],
          frases: ['42 es múltiplo de 6.', '9 es un número primo.', '5 es divisor de 35.'],
        },
      ],
      bitacora: 'Un número primo que me gusta: ________',
    },
    clave: [
      '24: 1, 2, 3, 4, 6, 8, 12, 24 · 36: 1, 2, 3, 4, 6, 9, 12, 18, 36',
      'Primos: 2, 3, 5, 7, 11, 13, 17, 19, 23, 29',
      'a) V   b) F, 9 = 3 × 3   c) V',
    ],
  },
  {
    id: 'ma5-mcm-mcd',
    tema: MULTIPLOS,
    titulo: 'Mínimo común múltiplo y máximo común divisor',
    reto: 'Un micro pasa cada 4 minutos y otro cada 6. Si pasan juntos ahora, ¿cuándo vuelven a coincidir?',
    calentamiento: 'Múltiplos de 4 y de 6 en la pizarra: ¿cuáles se repiten?',
    explicacion:
      'El m.c.m. es el menor múltiplo que comparten dos números (sirve para saber cuándo coinciden cosas). El M.C.D. es el mayor divisor que comparten (sirve para repartir en grupos iguales lo más grandes posible). Se encuentran con listas o descomponiendo en factores primos.',
    ejercicios: [
      'm.c.m. con listas de múltiplos: 4 y 6, 6 y 8 (7 min).',
      'M.C.D. con listas de divisores: 12 y 18, 24 y 36 (7 min).',
      'Decidir en dos problemas si se usa m.c.m. o M.C.D. (6 min).',
    ],
    juego:
      '«Los micros»: dos filas aplauden cada 4 y cada 6 tiempos; el curso grita cuando coinciden.',
    evaluacion: {
      hacer1: { que: 'Calcula el m.c.m. y el M.C.D.', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Elige m.c.m. o M.C.D. según el problema', medicion: 'niveles' },
      ser: { que: 'Explica su razonamiento a su pareja', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Cuándo coinciden',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Calcula.'],
          columnas: ['Números', 'm.c.m.', 'M.C.D.'],
          filas: [
            ['4 y 6', '', ''],
            ['12 y 18', '', ''],
            ['15 y 25', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: [
            'Un micro pasa cada 4 min y otro cada 6 min.',
            '¿En cuántos minutos vuelven a pasar juntos?',
          ],
          rotulos: ['Operación:', 'Respuesta:'],
        },
      ],
      bitacora: 'El m.c.m. me sirve para: ________',
    },
    clave: [
      '4 y 6: m.c.m. 12, M.C.D. 2 · 12 y 18: 36 y 6 · 15 y 25: 75 y 5',
      'm.c.m.(4, 6) = 12. Vuelven a coincidir en 12 minutos.',
    ],
  },
  {
    id: 'ma5-fracciones',
    tema: FRACCIONES_5,
    titulo: 'Fracciones propias, impropias y números mixtos',
    reto: 'Si comí 7 cuartos de marraqueta, ¿cuántas marraquetas enteras comí?',
    calentamiento: 'Leer fracciones de la pizarra y decir si son menores o mayores que un entero.',
    explicacion:
      'Propia: numerador menor que el denominador (menos de un entero). Impropia: numerador mayor (más de un entero). Número mixto: un entero y una fracción. Para pasar 7/4 a mixto se divide: 7 ÷ 4 = 1 y sobran 3, entonces 1 3/4.',
    ejercicios: [
      'Clasificar 8 fracciones en propias e impropias (5 min).',
      'Pasar impropias a mixtos con círculos dibujados (8 min).',
      'Pasar mixtos a impropias: 2 1/3 = 7/3 (7 min).',
    ],
    juego:
      '«¿Más o menos de uno?»: el maestro dice una fracción y el curso se para si es más de un entero.',
    evaluacion: {
      hacer1: { que: 'Convierte fracciones impropias y mixtos', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Clasifica fracciones', medicion: 'niveles' },
      ser: { que: 'Respeta el turno al responder', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Enteros y partes',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe como número mixto.'],
          columnas: ['Fracción', 'Número mixto'],
          filas: [
            ['7/4', ''],
            ['11/5', ''],
            ['9/2', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe como fracción impropia.'],
          rotulos: ['2 1/3 =', '1 5/6 =', '3 1/4 ='],
        },
      ],
      bitacora: 'Una fracción impropia es la que: ________',
    },
    clave: ['1 3/4 · 2 1/5 · 4 1/2', '7/3 · 11/6 · 13/4'],
  },
  {
    id: 'ma5-fracciones-operaciones',
    tema: FRACCIONES_5,
    titulo: 'Sumo y resto fracciones de distinto denominador',
    reto: 'Medio terreno es de papa y un tercio de haba. ¿Qué parte está sembrada?',
    calentamiento: 'Fracciones equivalentes rápidas: 1/2 = ?/6, 1/3 = ?/6.',
    explicacion:
      'Fracciones heterogéneas: de distinto denominador. Para sumarlas o restarlas se buscan equivalentes con el mismo denominador (el m.c.m. de los denominadores): 1/2 + 1/3 = 3/6 + 2/6 = 5/6.',
    ejercicios: [
      'Sumar con tiras de papel y luego con equivalentes (7 min).',
      'Restas en parejas buscando el m.c.m. (7 min).',
      'Problema del terreno: ¿qué parte falta sembrar? (6 min).',
    ],
    juego:
      '«Junta el entero»: con tarjetas de medios, tercios y sextos, cada grupo forma un entero.',
    evaluacion: {
      hacer1: { que: 'Suma y resta fracciones heterogéneas', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Busca el denominador común', medicion: 'niveles' },
      ser: { que: 'Ayuda a su pareja sin darle la respuesta', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El terreno de la familia',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Resuelve.'],
          columnas: ['Operación', 'Resultado'],
          filas: [
            ['1/2 + 1/3', ''],
            ['2/3 + 1/6', ''],
            ['3/4 - 1/2', ''],
            ['5/6 - 1/4', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['1/2 del terreno es papa y 1/3 es haba.', '¿Qué parte falta sembrar?'],
          rotulos: ['Operación:', 'Respuesta:'],
        },
      ],
      bitacora: 'Para sumar fracciones distintas primero: ________',
    },
    clave: ['5/6 · 5/6 · 1/4 · 7/12', '1 - 5/6 = 1/6. Falta sembrar 1/6 del terreno.'],
  },
  {
    id: 'ma5-paralelismo',
    tema: PARALELISMO,
    titulo: 'Rectas paralelas, perpendiculares y secantes',
    reto: '¿Qué calles de tu barrio nunca se cruzan?',
    calentamiento: 'Buscar en el aula líneas que no se cruzan y líneas que se cruzan.',
    explicacion:
      'Paralelas: nunca se cortan (los rieles del tren). Secantes: se cortan en un punto, la intersección. Perpendiculares: se cortan formando cuatro ángulos rectos. Se trazan con regla y escuadra.',
    ejercicios: [
      'Trazar paralelas con regla y escuadra (7 min).',
      'Trazar perpendiculares y comprobar el ángulo recto (7 min).',
      'Buscar en un plano del barrio calles paralelas y perpendiculares (6 min).',
    ],
    juego:
      '«Cuerpo de rectas»: en parejas, con los brazos, forman paralelas, secantes o perpendiculares.',
    evaluacion: {
      hacer1: { que: 'Traza paralelas y perpendiculares', medicion: 'niveles' },
      hacer2: { que: 'Reconoce rectas en el entorno', medicion: 'conteo', meta: 3 },
      ser: { que: 'Usa con cuidado la escuadra', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Rectas de mi barrio',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Traza con regla y escuadra.'],
          cuadros: ['Paralelas', 'Perpendiculares', 'Secantes'],
        },
        {
          tipo: 'vf',
          instrucciones: ['Marca V si es verdad y F si es falso.'],
          frases: [
            'Las rectas paralelas se cortan en un punto.',
            'Las perpendiculares forman ángulos rectos.',
            'El punto donde se cortan dos rectas es la intersección.',
          ],
        },
      ],
      bitacora: 'Dos calles paralelas de mi barrio: ________',
    },
    clave: [
      'Los trazos: paralelas sin cortarse, perpendiculares con ángulo recto.',
      'a) F, nunca se cortan   b) V   c) V',
    ],
  },
  {
    id: 'ma5-paralelogramos',
    tema: PARALELOGRAMOS,
    titulo: 'Clasifico paralelogramos y conozco sus propiedades',
    reto: '¿Un cuadrado es también un rectángulo?',
    calentamiento:
      'El maestro dibuja cuadriláteros y el curso dice cuántos pares de lados paralelos tienen.',
    explicacion:
      'Un paralelogramo tiene dos pares de lados paralelos. Sus lados y ángulos opuestos son iguales. Hay cuatro: cuadrado (4 lados iguales y 4 ángulos rectos), rectángulo (4 ángulos rectos), rombo (4 lados iguales) y romboide (ni lados ni ángulos todos iguales).',
    ejercicios: [
      'Recortar los cuatro paralelogramos y medir lados y ángulos (8 min).',
      'Tabla de propiedades: lados, ángulos y diagonales (7 min).',
      'Calcular el perímetro de un rectángulo de 8 cm por 5 cm (5 min).',
    ],
    juego: '«¿Quién soy?»: un estudiante da pistas de un paralelogramo y el curso adivina.',
    evaluacion: {
      hacer1: { que: 'Clasifica los paralelogramos', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Explica sus propiedades', medicion: 'niveles' },
      ser: { que: 'Trabaja con orden y limpieza', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Los cuatro paralelogramos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe Sí o No.'],
          columnas: ['Figura', '4 lados iguales', '4 ángulos rectos'],
          filas: [
            ['Cuadrado', '', ''],
            ['Rectángulo', '', ''],
            ['Rombo', '', ''],
            ['Romboide', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: [
            'Un rectángulo mide 8 cm de largo y 5 cm de ancho.',
            '¿Cuál es su perímetro?',
          ],
          rotulos: ['Operación:', 'Respuesta:'],
        },
      ],
      bitacora: 'El paralelogramo que más veo en mi casa: ________',
    },
    clave: [
      'Cuadrado: Sí, Sí · Rectángulo: No, Sí · Rombo: Sí, No · Romboide: No, No',
      '8 + 5 + 8 + 5 = 26. El perímetro es 26 cm.',
    ],
  },
  {
    id: 'ma5-plano-cartesiano',
    tema: PLANO,
    titulo: 'Ubico puntos en el plano cartesiano',
    reto: '¿Cómo le dices a alguien dónde está tu asiento en el aula sin señalarlo?',
    calentamiento: 'Juego de la batalla naval en la pizarra: fila y columna.',
    explicacion:
      'El plano cartesiano tiene dos ejes: el horizontal (x) y el vertical (y), que se cruzan en el origen (0, 0). Un punto se escribe (x, y): primero se avanza a la derecha y después se sube. (3, 2) es 3 a la derecha y 2 arriba.',
    ejercicios: [
      'Ubicar 5 puntos dictados en papel cuadriculado (7 min).',
      'Leer las coordenadas de puntos marcados en la pizarra (6 min).',
      'Unir puntos y descubrir la figura (7 min).',
    ],
    juego: '«Batalla naval»: en parejas, cada uno esconde 3 barcos y dispara con coordenadas.',
    evaluacion: {
      hacer1: { que: 'Ubica puntos con sus coordenadas', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Lee las coordenadas de un punto', medicion: 'niveles' },
      ser: { que: 'Juega limpio en la batalla naval', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi plano cartesiano',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: [
            'Dibuja los ejes y ubica los puntos.',
            'A(1, 1), B(5, 1), C(5, 4), D(1, 4).',
          ],
          cuadros: ['Mi plano'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Responde.'],
          rotulos: [
            'Al unir A, B, C y D se forma un:',
            'El punto (4, 0) está sobre el eje:',
            'El origen es el punto:',
          ],
        },
      ],
      bitacora: 'Las coordenadas de mi asiento: ________',
    },
    clave: [
      'A, B, C y D forman un rectángulo de 4 por 3.',
      'Rectángulo · eje x (horizontal) · (0, 0)',
    ],
  },
  {
    id: 'ma5-figuras-plano',
    tema: PLANO,
    titulo: 'Dibujo figuras en el plano cartesiano',
    reto: '¿Puedes dibujar la casa de tu familia sólo con coordenadas?',
    calentamiento: 'Dictado de coordenadas: el curso marca los puntos en el aire con el dedo.',
    explicacion:
      'Una figura en el plano se describe con las coordenadas de sus vértices. Si se suma lo mismo a todas las x, la figura se traslada a la derecha sin cambiar su forma. Así se arman dibujos, mapas y planos.',
    ejercicios: [
      'Dibujar un triángulo y un cuadrado dados sus vértices (7 min).',
      'Trasladar el cuadrado 3 lugares a la derecha (7 min).',
      'Cada pareja dicta los vértices de una figura y la otra la dibuja (6 min).',
    ],
    juego: '«Dibujo dictado»: el maestro dicta puntos y el curso descubre el dibujo escondido.',
    evaluacion: {
      hacer1: { que: 'Dibuja figuras dadas sus coordenadas', medicion: 'niveles' },
      hacer2: { que: 'Traslada una figura en el plano', medicion: 'cotejo' },
      ser: { que: 'Dicta con claridad a su pareja', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Figuras con coordenadas',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: [
            'Dibuja el triángulo A(1, 1), B(4, 1), C(1, 5).',
            'Luego muévelo 3 lugares a la derecha.',
          ],
          cuadros: ['Antes', 'Después'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe los vértices del triángulo después de moverlo.'],
          rotulos: ['A =', 'B =', 'C ='],
        },
      ],
      bitacora: 'La figura que dicté a mi pareja: ________',
    },
    clave: [
      'El triángulo rectángulo con el ángulo recto en A, igual antes y después.',
      'A(4, 1) · B(7, 1) · C(4, 5)',
    ],
  },
]

const G5_T2 = [
  {
    id: 'ma5-razones',
    tema: RAZONES,
    titulo: 'La razón: comparo dos cantidades',
    reto: 'En el curso hay 12 niñas y 18 niños. ¿Cómo comparamos esas cantidades?',
    calentamiento: 'Contar en el curso: ¿cuántos tienen chamarra y cuántos no?',
    explicacion:
      'Una razón compara dos cantidades dividiéndolas: 12 niñas por cada 18 niños es 12/18, que simplificada es 2/3 (2 niñas por cada 3 niños). Se lee «2 es a 3». Sirve en recetas, mapas y precios.',
    ejercicios: [
      'Escribir razones con datos del curso (6 min).',
      'Simplificar razones: 12/18, 10/25, 8/12 (7 min).',
      'Receta de api: 2 tazas de maíz por cada 5 de agua; ¿y para el doble? (7 min).',
    ],
    juego: '«Por cada…»: el maestro dice «3 niños por cada 1 pelota» y los grupos se forman así.',
    evaluacion: {
      hacer1: { que: 'Escribe y simplifica razones', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Interpreta una razón en una frase', medicion: 'niveles' },
      ser: { que: 'Participa en el conteo del curso', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Por cada…',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe la razón y simplifícala.'],
          columnas: ['Situación', 'Razón', 'Simplificada'],
          filas: [
            ['12 niñas y 18 niños', '', ''],
            ['10 goles en 25 tiros', '', ''],
            ['8 aprobados de 12', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe con palabras qué significa la razón 2/3 de la primera fila.'],
          rotulos: ['Significa:'],
        },
      ],
      bitacora: 'Una razón de mi casa: ________',
    },
    clave: ['12/18 = 2/3 · 10/25 = 2/5 · 8/12 = 2/3', 'Hay 2 niñas por cada 3 niños.'],
  },
  {
    id: 'ma5-proporciones',
    tema: RAZONES,
    titulo: 'Proporciones: dos razones iguales',
    reto: 'Si 3 panes cuestan Bs 2, ¿cuánto cuestan 9 panes?',
    calentamiento: 'Doble y triple de recetas: 2 tazas, 4 tazas, 6 tazas…',
    explicacion:
      'Una proporción es una igualdad de dos razones: 3/4 = 9/12. Propiedad fundamental: el producto de los extremos es igual al de los medios (3 × 12 = 4 × 9). Con ella se encuentra un término que falta.',
    ejercicios: [
      'Comprobar si dos razones forman proporción (6 min).',
      'Encontrar el término que falta con la propiedad fundamental (8 min).',
      'Problema de precios del mercado (6 min).',
    ],
    juego: '«Parejas proporcionales»: tarjetas con razones; se junta cada una con su igual.',
    evaluacion: {
      hacer1: { que: 'Encuentra el término que falta', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Comprueba si es proporción', medicion: 'niveles' },
      ser: { que: 'Revisa su trabajo antes de entregar', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Razones iguales',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Encuentra el número que falta.'],
          rotulos: ['3/4 = 9/___', '5/2 = ___/8', '6/9 = 2/___'],
        },
        {
          tipo: 'vf',
          instrucciones: ['¿Forman proporción? Marca V o F.'],
          frases: ['2/5 y 4/10', '3/4 y 4/5', '1/3 y 5/15'],
        },
      ],
      bitacora: 'La propiedad fundamental dice que: ________',
    },
    clave: ['12 · 20 · 3', 'a) V   b) F   c) V'],
  },
  {
    id: 'ma5-regla-de-tres',
    tema: REGLA_DE_TRES,
    titulo: 'La regla de tres simple directa',
    reto: 'Si 3 kg de papa cuestan Bs 24, ¿cuánto cuestan 7 kg?',
    calentamiento: 'Precios por unidad: si 2 cuestan Bs 10, ¿cuánto cuesta 1?',
    explicacion:
      'Dos magnitudes son directamente proporcionales si al aumentar una aumenta la otra en la misma razón (más kilos, más bolivianos). La regla de tres ordena los datos en dos filas y se resuelve multiplicando en cruz y dividiendo: x = 7 × 24 ÷ 3 = 56.',
    ejercicios: [
      'Un problema guiado: ordenar los datos y resolver en cruz (7 min).',
      'Dos problemas en parejas del mercado (8 min).',
      'Comprobar el resultado con el precio por kilo (5 min).',
    ],
    juego:
      '«El casero»: un estudiante vende y otro pregunta precios; el curso calcula con regla de tres.',
    evaluacion: {
      hacer1: { que: 'Resuelve problemas con regla de tres', medicion: 'conteo', meta: 2 },
      hacer2: { que: 'Ordena bien los datos', medicion: 'niveles' },
      ser: { que: 'Trabaja en equipo y escucha', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Compras en el mercado',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['3 kg de papa cuestan Bs 24.', '¿Cuánto cuestan 7 kg?'],
          rotulos: ['Datos:', 'Operación:', 'Respuesta:'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['5 cuadernos cuestan Bs 35.', '¿Cuánto cuestan 8 cuadernos?'],
          rotulos: ['Datos:', 'Operación:', 'Respuesta:'],
        },
      ],
      bitacora: 'Uso la regla de tres cuando: ________',
    },
    clave: ['7 × 24 ÷ 3 = 56. Cuestan Bs 56.', '8 × 35 ÷ 5 = 56. Cuestan Bs 56.'],
  },
  {
    id: 'ma5-problemas-proporcionalidad',
    tema: REGLA_DE_TRES,
    titulo: 'Problemas de proporcionalidad en la vida diaria',
    reto: 'Una receta de buñuelos para 4 personas lleva 2 huevos. ¿Y para 10 personas?',
    calentamiento: 'Mitades y dobles de cantidades de una receta.',
    explicacion:
      'Los cinco pasos con regla de tres: leo, identifico las dos magnitudes, compruebo que son directas (si una crece, la otra también), ordeno y resuelvo en cruz, respondo con una frase.',
    ejercicios: [
      'Receta de buñuelos para el curso (7 min).',
      'Distancia y tiempo: un minibús recorre 30 km en 40 min (7 min).',
      'Inventar un problema de proporcionalidad (6 min).',
    ],
    juego: '«Cocineros»: cada grupo ajusta una receta al número de integrantes de su familia.',
    evaluacion: {
      hacer1: { que: 'Resuelve problemas de proporcionalidad', medicion: 'conteo', meta: 2 },
      hacer2: { que: 'Explica por qué son magnitudes directas', medicion: 'niveles' },
      ser: { que: 'Comparte sus ideas con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Recetas y viajes',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Para 4 personas se usan 2 huevos.', '¿Cuántos huevos para 10 personas?'],
          rotulos: ['Operación:', 'Respuesta:'],
        },
        {
          tipo: 'lineas',
          instrucciones: [
            'Un minibús recorre 30 km en 40 minutos.',
            '¿Cuántos km recorre en 60 minutos?',
          ],
          rotulos: ['Operación:', 'Respuesta:'],
        },
      ],
      bitacora: 'Una receta de mi casa que puedo ajustar: ________',
    },
    clave: ['10 × 2 ÷ 4 = 5. Se usan 5 huevos.', '60 × 30 ÷ 40 = 45. Recorre 45 km.'],
  },
  {
    id: 'ma5-superficie',
    tema: MEDIDAS_5,
    titulo: 'Medidas de superficie: el metro cuadrado',
    reto: '¿Cuántas baldosas de un metro cuadrado caben en el aula?',
    calentamiento: 'Contar cuadraditos de una figura dibujada en papel cuadriculado.',
    explicacion:
      'La superficie se mide en unidades cuadradas: m², cm², km². 1 m² es un cuadrado de 1 m de lado y tiene 10.000 cm². El área del rectángulo es largo × ancho; la del cuadrado, lado × lado. Medidas del contexto: la hectárea (10.000 m²) y el tupu.',
    ejercicios: [
      'Armar un metro cuadrado con periódico y ver cuántos estudiantes caben (7 min).',
      'Calcular el área del pupitre y del cuaderno (7 min).',
      'Problemas: un terreno de 8 m por 5 m (6 min).',
    ],
    juego: '«Baldosas»: cada grupo cubre una figura con cuadrados de papel y cuenta su área.',
    evaluacion: {
      hacer1: { que: 'Calcula áreas de rectángulos y cuadrados', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Usa la unidad cuadrada correcta', medicion: 'niveles' },
      ser: { que: 'Cuida el material del grupo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Áreas de mi entorno',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Calcula el área.'],
          columnas: ['Figura', 'Medidas', 'Área'],
          filas: [
            ['Terreno', '8 m × 5 m', ''],
            ['Baldosa cuadrada', '6 cm de lado', ''],
            ['Pizarra', '3 m × 1 m', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Completa.'],
          rotulos: ['1 m² = ___ cm²', '1 hectárea = ___ m²'],
        },
      ],
      bitacora: 'El área de mi cuarto es más o menos: ________',
    },
    clave: ['40 m² · 36 cm² · 3 m²', '10.000 cm² · 10.000 m²'],
  },
  {
    id: 'ma5-volumen',
    tema: MEDIDAS_5,
    titulo: 'Medidas de volumen y capacidad',
    reto: '¿Cuántos cubitos de 1 cm caben en una caja de fósforos?',
    calentamiento: 'Apilar cubos o cajitas: ¿cuántos hay en total?',
    explicacion:
      'El volumen es el espacio que ocupa un cuerpo; se mide en unidades cúbicas: cm³, dm³, m³. El de una caja es largo × ancho × alto. 1 dm³ = 1 litro, por eso una caja de 10 cm de lado cabe un litro de agua.',
    ejercicios: [
      'Armar cajas con cubitos y contar su volumen (7 min).',
      'Calcular el volumen de cajas traídas de casa (7 min).',
      'Comprobar con agua: ¿cuántos litros caben en una caja? (6 min).',
    ],
    juego:
      '«La torre de cubos»: gana el grupo que arma la caja con el volumen que pide el maestro.',
    evaluacion: {
      hacer1: { que: 'Calcula el volumen de una caja', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Relaciona dm³ con litros', medicion: 'niveles' },
      ser: { que: 'Trae y comparte su material', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Cajas y litros',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Calcula el volumen.'],
          columnas: ['Caja', 'Medidas', 'Volumen'],
          filas: [
            ['Cajita', '4 cm × 3 cm × 2 cm', ''],
            ['Cubo', '5 cm de lado', ''],
            ['Caja de leche', '10 cm × 10 cm × 10 cm', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['¿Cuántos litros caben en la caja de leche?'],
          rotulos: ['Respuesta:'],
        },
      ],
      bitacora: 'Un objeto de mi casa que tiene volumen grande: ________',
    },
    clave: ['24 cm³ · 125 cm³ · 1.000 cm³', '1.000 cm³ = 1 dm³ = 1 litro.'],
  },
]

const G5_T3 = [
  {
    id: 'ma5-potencia',
    tema: POTENCIA,
    titulo: 'La potencia: una multiplicación abreviada',
    reto: 'Cada estudiante avisa a 2 compañeros, y cada uno a 2 más. ¿Cuántos saben en la 5.ª vuelta?',
    calentamiento: 'Multiplicar el mismo número varias veces: 2 × 2 × 2, 3 × 3.',
    explicacion:
      'La potencia abrevia una multiplicación de factores iguales: 2 × 2 × 2 = 2³ = 8. La base es el número que se repite y el exponente cuántas veces. Se lee: 5² cinco al cuadrado, 4³ cuatro al cubo.',
    ejercicios: [
      'Escribir multiplicaciones como potencias y al revés (6 min).',
      'Calcular cuadrados y cubos con cuadrados y cubos de papel (8 min).',
      'El problema de los avisos con potencias de 2 (6 min).',
    ],
    juego: '«La cadena de avisos»: el curso representa el problema de las potencias de 2.',
    evaluacion: {
      hacer1: { que: 'Calcula potencias', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Identifica base y exponente', medicion: 'niveles' },
      ser: { que: 'Participa en el juego con orden', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Potencias',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe como multiplicación y calcula.'],
          columnas: ['Potencia', 'Multiplicación', 'Resultado'],
          filas: [
            ['2³', '', ''],
            ['5²', '', ''],
            ['4³', '', ''],
            ['3 elevado a 4', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['En 6² escribe cuál es la base y cuál el exponente.'],
          rotulos: ['Base:', 'Exponente:'],
        },
      ],
      bitacora: 'Una potencia que calculé de memoria: ________',
    },
    clave: [
      '2 × 2 × 2 = 8 · 5 × 5 = 25 · 4 × 4 × 4 = 64 · 3 × 3 × 3 × 3 = 81',
      'Base 6, exponente 2 (6² = 36).',
    ],
  },
  {
    id: 'ma5-potencias-10',
    tema: POTENCIA,
    titulo: 'Potencias de base 10 y 100',
    reto: '¿Cuántos ceros tiene un millón?',
    calentamiento: 'Multiplicar por 10 en cadena: 10, 100, 1.000…',
    explicacion:
      'Las potencias de 10 tienen tantos ceros como dice el exponente: 10² = 100, 10³ = 1.000, 10 elevado a 6 = 1.000.000. 100² = 10.000. Sirven para escribir números grandes: 3.000 = 3 × 10³.',
    ejercicios: [
      'Tabla de potencias de 10 hasta el millón (6 min).',
      'Escribir números grandes con potencias de 10 (8 min).',
      'Calcular 100² y 100³ (6 min).',
    ],
    juego:
      '«¿Cuántos ceros?»: el maestro dice una potencia de 10 y el curso levanta tantos dedos como ceros.',
    evaluacion: {
      hacer1: { que: 'Calcula potencias de 10 y 100', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Escribe números con potencias de 10', medicion: 'niveles' },
      ser: { que: 'Espera su turno para responder', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Muchos ceros',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Calcula.'],
          rotulos: ['10³ =', '10 elevado a 5 =', '100² =', '10 elevado a 6 ='],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe con una potencia de 10.'],
          rotulos: ['3.000 = 3 × 10 elevado a ___', '500 = 5 × 10 elevado a ___'],
        },
      ],
      bitacora: 'Un número enorme que conozco: ________',
    },
    clave: ['1.000 · 100.000 · 10.000 · 1.000.000', '3 · 2'],
  },
  {
    id: 'ma5-tallo-hojas',
    tema: DATOS_5,
    titulo: 'El diagrama de tallo y hojas',
    reto: '¿Cuál fue la nota más repetida en la prueba del curso?',
    calentamiento: 'Ordenar de menor a mayor 8 números de la pizarra.',
    explicacion:
      'El diagrama de tallo y hojas ordena datos: el tallo es la decena y las hojas son las unidades. 45, 52 y 58 se escriben 4 | 5 y 5 | 2 8. Así se ve rápido el menor, el mayor y dónde se juntan más datos.',
    ejercicios: [
      'Recoger las edades de los papás del curso (inventadas si alguien prefiere) (6 min).',
      'Armar el tallo y hojas con esos datos (8 min).',
      'Responder: el menor, el mayor y la decena con más datos (6 min).',
    ],
    juego: '«Ordénense por tallo»: cada estudiante con un número se para en su fila de decena.',
    evaluacion: {
      hacer1: { que: 'Arma un diagrama de tallo y hojas', medicion: 'niveles' },
      hacer2: { que: 'Lee el menor, el mayor y la moda', medicion: 'conteo', meta: 3 },
      ser: { que: 'Respeta los datos de sus compañeros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Tallos y hojas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: [
            'Notas: 45, 52, 58, 61, 63, 67, 70, 74.',
            'Escribe las hojas de cada tallo.',
          ],
          columnas: ['Tallo', 'Hojas'],
          filas: [
            ['4', ''],
            ['5', ''],
            ['6', ''],
            ['7', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Responde.'],
          rotulos: ['La nota menor:', 'La nota mayor:', 'El tallo con más hojas:'],
        },
      ],
      bitacora: 'El diagrama me sirve para: ________',
    },
    clave: ['4 | 5 · 5 | 2 8 · 6 | 1 3 7 · 7 | 0 4', '45 · 74 · el 6 (tres hojas)'],
  },
  {
    id: 'ma5-pictogramas',
    tema: DATOS_5,
    titulo: 'Pictogramas con clave',
    reto: '¿Cuántos litros de leche vende la lechería del pueblo cada día?',
    calentamiento: 'Contar de 5 en 5 y de 10 en 10.',
    explicacion:
      'En un pictograma cada dibujo vale una cantidad que dice la clave (por ejemplo, un balde = 10 litros). Medio dibujo vale la mitad. Para leerlo se multiplica el número de dibujos por el valor de la clave.',
    ejercicios: [
      'Leer un pictograma de la venta de leche de la semana (6 min).',
      'Armar un pictograma con clave de 10 a partir de una tabla (8 min).',
      'Comparar días: ¿cuánto más se vendió el sábado? (6 min).',
    ],
    juego: '«¿Qué dice el gráfico?»: los grupos se hacen preguntas sobre su pictograma.',
    evaluacion: {
      hacer1: { que: 'Lee un pictograma con clave', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Construye un pictograma', medicion: 'niveles' },
      ser: { que: 'Trabaja con orden y limpieza', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La lechería',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Cada balde son 10 litros.', '¿Cuántos baldes dibujas?'],
          columnas: ['Día', 'Litros', 'Baldes'],
          filas: [
            ['Lunes', '40', ''],
            ['Miércoles', '25', ''],
            ['Sábado', '60', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Responde.'],
          rotulos: [
            '¿Cuántos litros más el sábado que el lunes?',
            '¿Cuántos litros en los tres días?',
          ],
        },
      ],
      bitacora: 'Un dato de mi comunidad para un pictograma: ________',
    },
    clave: ['4 baldes · 2 baldes y medio · 6 baldes', '20 litros más · 125 litros'],
  },
]

// ── Matemática 6.° de Primaria (27-12-2026) ──────────────────────────────────
// «Números enteros», «Adición de Z…» y «Multiplicación y división de números
// enteros» nombran los enteros: cada una va a sus guías, no a las de las otras.
// «Triángulos» lleva «ángulos» adentro: por eso ANGULOS mira la letra de antes.
const ENTEROS = /^(?!.*(multiplic|divisi|adici|sustracci)).*enteros/i
const ENTEROS_SUMA = /(adici[oó]n|sustracci[oó]n).*(enteros|\bde z\b)/i
const ENTEROS_PRODUCTO = /(multiplic|divisi).*enteros/i
const ANGULOS = /^(?!.*construcci)(.*[^a-z])?[aá]ngulo/i
const CONSTRUCCION_ANGULOS = /construcci[oó]n (y medici[oó]n )?de [aá]ngulos|bisectriz/i
const POLIGONOS_6 = /pol[ií]gono/i
const TRIANGULOS = /tri[aá]ngulo/i
const VOLUMEN_6 = /volumen/i
const COMBINADAS_6 = /combinad/i
const RAZONES_6 = /raz[oó]n|regla de tres|inversa/i
const PORCENTAJE = /por ciento|porcentaje|inter[eé]s/i
const MEDIDAS_6 = /medida/i
const POTENCIACION = /potenciaci/i
const RADICACION = /radicaci|ra[ií]z cuadrada/i
const ESTIMACION = /estimaci/i
const FRECUENCIAS = /frecuencia/i
const GRAFICOS_6 = /histograma|tallo|barras dobles/i

const G6 = [
  {
    id: 'ma6-enteros',
    tema: ENTEROS,
    titulo: 'Los números enteros: positivos, negativos y el cero',
    reto: 'En Potosí amaneció a -5 °C y en Santa Cruz a 18 °C. ¿Qué significa el signo menos?',
    calentamiento: 'Subir y bajar pisos en un edificio con sótano: piso 2, planta baja, sótano 1.',
    explicacion:
      'Los enteros (Z) son los positivos, los negativos y el cero. En la recta numérica los negativos van a la izquierda del 0. Un número es mayor cuanto más a la derecha está: -2 es mayor que -5. El opuesto de -8 es 8 y el valor absoluto es la distancia al cero.',
    ejercicios: [
      'Ubicar temperaturas de ciudades de Bolivia en una recta (7 min).',
      'Ordenar enteros de menor a mayor (6 min).',
      'Opuestos y valor absoluto (7 min).',
    ],
    juego:
      '«La recta viva»: estudiantes con carteles de enteros se ordenan en una recta en el piso.',
    evaluacion: {
      hacer1: { que: 'Ubica y ordena enteros en la recta', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Interpreta enteros en situaciones reales', medicion: 'niveles' },
      ser: { que: 'Participa con respeto en la recta viva', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Bajo cero',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Ordena de menor a mayor: 5, -3, 0, -7, 2.'],
          rotulos: ['Ordenados:'],
        },
        {
          tipo: 'vf',
          instrucciones: ['Marca V si es verdad y F si es falso.'],
          frases: [
            '-2 es mayor que -5.',
            'El opuesto de -8 es 8.',
            'El valor absoluto de -6 es -6.',
          ],
        },
      ],
      bitacora: 'Uso números negativos cuando: ________',
    },
    clave: ['-7, -3, 0, 2, 5', 'a) V   b) V   c) F, es 6'],
  },
  {
    id: 'ma6-adicion-enteros',
    tema: ENTEROS_SUMA,
    titulo: 'Sumo números enteros',
    reto: 'Tenía Bs 5 y debo Bs 8. ¿Cuál es mi saldo?',
    calentamiento: 'Avanzar y retroceder en la recta: estoy en 3 y retrocedo 5.',
    explicacion:
      'Con el mismo signo se suman y se deja el signo: (-4) + (-6) = -10. Con distinto signo se restan y se deja el signo del de mayor valor absoluto: (+5) + (-8) = -3. Un número más su opuesto da 0.',
    ejercicios: [
      'Sumas en la recta numérica, con flechas (7 min).',
      'Sumas con fichas de dos colores: una roja anula una azul (7 min).',
      'Problemas de saldos y deudas (6 min).',
    ],
    juego: '«Ganancias y deudas»: con tarjetas +5 y -3, cada pareja calcula su saldo final.',
    evaluacion: {
      hacer1: { que: 'Suma enteros con distinto signo', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Explica la regla de los signos de la suma', medicion: 'niveles' },
      ser: { que: 'Ayuda a su pareja sin darle la respuesta', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Saldos y deudas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Resuelve.'],
          columnas: ['Suma', 'Resultado'],
          filas: [
            ['(+5) + (-8)', ''],
            ['(-4) + (-6)', ''],
            ['(-12) + (+20)', ''],
            ['(+15) + (-15)', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: [
            'En la mañana hacía 4 °C y bajó 9 grados.',
            '¿Qué temperatura hace ahora?',
          ],
          rotulos: ['Operación:', 'Respuesta:'],
        },
      ],
      bitacora: 'Cuando los signos son distintos yo: ________',
    },
    clave: ['-3 · -10 · 8 · 0', '(+4) + (-9) = -5. Hace -5 °C.'],
  },
  {
    id: 'ma6-sustraccion-enteros',
    tema: ENTEROS_SUMA,
    titulo: 'Resto números enteros',
    reto: '¿Cuántos grados hay de diferencia entre -5 °C y 18 °C?',
    calentamiento: 'Opuestos rápidos: el maestro dice un entero y el curso su opuesto.',
    explicacion:
      'Restar un entero es sumar su opuesto: (+3) - (+7) = (+3) + (-7) = -4; (-5) - (-9) = (-5) + (+9) = 4. Así toda resta se vuelve una suma con la regla ya aprendida.',
    ejercicios: [
      'Convertir restas en sumas del opuesto (7 min).',
      'Restas en parejas, comprobando en la recta (7 min).',
      'Diferencias de temperatura entre ciudades (6 min).',
    ],
    juego:
      '«El ascensor»: el maestro dice piso de salida y de llegada; el curso dice cuántos pisos.',
    evaluacion: {
      hacer1: { que: 'Resta enteros sumando el opuesto', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Resuelve diferencias de temperatura', medicion: 'niveles' },
      ser: { que: 'Revisa su trabajo antes de entregar', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Diferencias',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Resuelve sumando el opuesto.'],
          columnas: ['Resta', 'Resultado'],
          filas: [
            ['(+3) - (+7)', ''],
            ['(-5) - (-9)', ''],
            ['(+6) - (-4)', ''],
            ['(-2) - (+8)', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: [
            'En Santa Cruz hay 18 °C y en Potosí -5 °C.',
            '¿Cuántos grados de diferencia hay?',
          ],
          rotulos: ['Operación:', 'Respuesta:'],
        },
      ],
      bitacora: 'Restar un entero es lo mismo que: ________',
    },
    clave: ['-4 · 4 · 10 · -10', '18 - (-5) = 23. Hay 23 grados de diferencia.'],
  },
  {
    id: 'ma6-angulos',
    tema: ANGULOS,
    titulo: 'Clasifico y mido ángulos',
    reto: '¿Qué ángulo forman las agujas del reloj a las 3 en punto?',
    calentamiento: 'Formar con los brazos ángulos agudos, rectos y obtusos.',
    explicacion:
      'Un ángulo tiene vértice y dos lados. Se mide en grados con el transportador. Agudo: menos de 90°. Recto: 90°. Obtuso: entre 90° y 180°. Llano: 180°. Complementarios suman 90° y suplementarios 180°.',
    ejercicios: [
      'Medir ángulos dibujados con el transportador (8 min).',
      'Clasificar ángulos del aula: puerta, ventana, tijera (6 min).',
      'Calcular complementarios y suplementarios (6 min).',
    ],
    juego:
      '«El reloj humano»: un estudiante es el centro y dos son agujas; el curso dice el ángulo.',
    evaluacion: {
      hacer1: { que: 'Mide ángulos con el transportador', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Clasifica ángulos', medicion: 'niveles' },
      ser: { que: 'Cuida y comparte el transportador', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Ángulos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe qué clase de ángulo es.'],
          columnas: ['Medida', 'Clase'],
          filas: [
            ['35°', ''],
            ['90°', ''],
            ['120°', ''],
            ['180°', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Completa.'],
          rotulos: ['El complementario de 30° es:', 'El suplementario de 70° es:'],
        },
      ],
      bitacora: 'Un ángulo recto de mi casa: ________',
    },
    clave: ['Agudo · recto · obtuso · llano', '60° · 110°'],
  },
  {
    id: 'ma6-construccion-angulos',
    tema: CONSTRUCCION_ANGULOS,
    titulo: 'Construyo ángulos y su bisectriz',
    reto: '¿Cómo se parte un ángulo en dos iguales sin medirlo?',
    calentamiento: 'Recordar las partes del transportador: centro, cero y escala.',
    explicacion:
      'Para trazar un ángulo: se dibuja un lado, se pone el centro del transportador en el vértice, el cero sobre el lado, se marca la medida y se une. La bisectriz divide un ángulo en dos iguales y se traza con compás.',
    ejercicios: [
      'Trazar ángulos de 45°, 60° y 135° (8 min).',
      'Trazar la bisectriz de un ángulo con compás (7 min).',
      'Comprobar midiendo las dos mitades (5 min).',
    ],
    juego:
      '«Dictado de ángulos»: el maestro dicta, todos trazan, y la pareja revisa con transportador.',
    evaluacion: {
      hacer1: { que: 'Traza ángulos con el transportador', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Traza la bisectriz con compás', medicion: 'niveles' },
      ser: { que: 'Trabaja con orden y precisión', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Trazo ángulos',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Traza cada ángulo con el transportador.'],
          cuadros: ['45°', '60°', '135°'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Traza la bisectriz del ángulo de 60°.', '¿Cuánto mide cada mitad?'],
          rotulos: ['Cada mitad mide:'],
        },
      ],
      bitacora: 'El paso más difícil al usar el transportador: ________',
    },
    clave: ['Los ángulos trazados con su medida exacta.', 'Cada mitad mide 30°.'],
  },
  {
    id: 'ma6-poligonos',
    tema: POLIGONOS_6,
    titulo: 'Polígonos regulares: lados, diagonales y perímetro',
    reto: '¿Por qué las celdas de un panal de abejas son hexágonos?',
    calentamiento: 'Nombrar polígonos por su número de lados: triángulo, cuadrilátero, pentágono…',
    explicacion:
      'Un polígono regular tiene todos sus lados y ángulos iguales. Su perímetro es el lado por el número de lados. Las diagonales unen vértices no vecinos: un polígono de n lados tiene n × (n - 3) ÷ 2. Sus ángulos interiores suman (n - 2) × 180°.',
    ejercicios: [
      'Trazar diagonales de un pentágono y un hexágono y contarlas (8 min).',
      'Perímetros de polígonos regulares (6 min).',
      'Suma de ángulos interiores partiendo en triángulos (6 min).',
    ],
    juego: '«Polígonos con lana»: cada grupo forma un polígono con una lana y lo nombra.',
    evaluacion: {
      hacer1: { que: 'Calcula perímetros y diagonales', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Clasifica polígonos regulares', medicion: 'niveles' },
      ser: { que: 'Trabaja en equipo con la lana', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Polígonos regulares',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Polígono', 'Lados', 'Diagonales'],
          filas: [
            ['Pentágono', '', ''],
            ['Hexágono', '', ''],
            ['Octágono', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Responde.'],
          rotulos: [
            'Perímetro de un hexágono regular de 4 cm de lado:',
            'Suma de los ángulos de un pentágono:',
          ],
        },
      ],
      bitacora: 'Un polígono regular que vi en la calle: ________',
    },
    clave: ['Pentágono: 5 lados, 5 diagonales · Hexágono: 6, 9 · Octágono: 8, 20', '24 cm · 540°'],
  },
  {
    id: 'ma6-triangulos',
    tema: TRIANGULOS,
    titulo: 'Los triángulos: clases y suma de sus ángulos',
    reto: 'Si recortas las tres puntas de un triángulo y las juntas, ¿qué ángulo forman?',
    calentamiento: 'Buscar triángulos en estructuras: techos, puentes, el teleférico.',
    explicacion:
      'Por sus lados: equilátero (3 iguales), isósceles (2 iguales) y escaleno (ninguno igual). Por sus ángulos: acutángulo, rectángulo y obtusángulo. Los tres ángulos de todo triángulo suman 180°.',
    ejercicios: [
      'Recortar las puntas de un triángulo y juntarlas en una recta (6 min).',
      'Clasificar triángulos por lados y por ángulos (7 min).',
      'Calcular el ángulo que falta (7 min).',
    ],
    juego:
      '«Triángulos con el cuerpo»: grupos de tres forman con cuerdas el triángulo que se dicta.',
    evaluacion: {
      hacer1: { que: 'Calcula el ángulo que falta', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Clasifica triángulos por lados y ángulos', medicion: 'niveles' },
      ser: { que: 'Comparte sus tijeras y materiales', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Las puntas del triángulo',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Calcula el ángulo que falta.'],
          columnas: ['Ángulo 1', 'Ángulo 2', 'Ángulo 3'],
          filas: [
            ['50°', '60°', ''],
            ['90°', '35°', ''],
            ['60°', '60°', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['¿Qué triángulo tiene sus tres lados iguales?'],
          rotulos: ['Respuesta:'],
        },
      ],
      bitacora: 'Los ángulos de un triángulo siempre suman: ________',
    },
    clave: ['70° · 55° · 60° (equilátero)', 'El triángulo equilátero.'],
  },
  {
    id: 'ma6-volumen',
    tema: VOLUMEN_6,
    titulo: 'Área y volumen del cubo y el paralelepípedo',
    reto: '¿Cuántos litros de agua caben en el tanque de la escuela?',
    calentamiento: 'Área de cuadrados y rectángulos de memoria: 3 × 3, 5 × 4.',
    explicacion:
      'El volumen de un paralelepípedo es largo × ancho × alto; el del cubo, arista × arista × arista. El área total es la suma de sus caras: en el cubo, 6 × arista × arista. 1 m³ = 1.000 litros.',
    ejercicios: [
      'Medir cajas y calcular su volumen (8 min).',
      'Área total de un cubo con su desarrollo plano (6 min).',
      'El tanque de agua: m³ y litros (6 min).',
    ],
    juego: '«La caja exacta»: cada grupo arma con cartulina una caja de 60 cm³.',
    evaluacion: {
      hacer1: { que: 'Calcula volúmenes y áreas totales', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Convierte m³ a litros', medicion: 'niveles' },
      ser: { que: 'Trae y comparte su material', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El tanque de agua',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Calcula.'],
          columnas: ['Cuerpo', 'Medidas', 'Volumen'],
          filas: [
            ['Cubo', '3 cm de arista', ''],
            ['Caja', '5 cm × 4 cm × 3 cm', ''],
            ['Tanque', '2 m × 1 m × 1 m', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Responde.'],
          rotulos: ['Área total del cubo de 3 cm:', 'Litros que caben en el tanque:'],
        },
      ],
      bitacora: 'El volumen de mi mochila es más o menos: ________',
    },
    clave: ['27 cm³ · 60 cm³ · 2 m³', '6 × 3 × 3 = 54 cm² · 2.000 litros'],
  },
]

const G6_T2 = [
  {
    id: 'ma6-producto-enteros',
    tema: ENTEROS_PRODUCTO,
    titulo: 'Multiplico y divido números enteros',
    reto: 'Si pierdo Bs 3 cada día durante 4 días, ¿cómo cambia mi dinero?',
    calentamiento: 'Tablas de multiplicar con aplausos.',
    explicacion:
      'Ley de los signos: signos iguales dan positivo, signos distintos dan negativo. (-5) × (-6) = 30; (-3) × (+4) = -12. En la división es igual: (-36) ÷ (-9) = 4; (+48) ÷ (-6) = -8.',
    ejercicios: [
      'Descubrir la ley de los signos con una tabla que se va completando (7 min).',
      'Multiplicaciones y divisiones en parejas (7 min).',
      'Problemas de pérdidas y ganancias (6 min).',
    ],
    juego: '«Signos al vuelo»: el maestro dice dos signos y el curso levanta + o -.',
    evaluacion: {
      hacer1: { que: 'Multiplica y divide enteros', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Aplica la ley de los signos', medicion: 'niveles' },
      ser: { que: 'Respeta el turno al responder', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La ley de los signos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Resuelve.'],
          columnas: ['Operación', 'Resultado'],
          filas: [
            ['(-3) × (+4)', ''],
            ['(-5) × (-6)', ''],
            ['(+7) × (-2)', ''],
            ['(-20) ÷ (+4)', ''],
            ['(-36) ÷ (-9)', ''],
            ['(+48) ÷ (-6)', ''],
          ],
        },
      ],
      bitacora: 'Menos por menos da: ________',
    },
    clave: ['-12 · 30 · -14 · -5 · 4 · -8'],
  },
  {
    id: 'ma6-combinadas',
    tema: COMBINADAS_6,
    titulo: 'Operaciones combinadas y su orden',
    reto: '¿Cuánto es 5 + 3 × 4? ¿32 o 17?',
    calentamiento: 'Cálculo mental de las cuatro operaciones.',
    explicacion:
      'El orden: primero lo que está entre paréntesis, después potencias, luego multiplicaciones y divisiones (de izquierda a derecha) y al final sumas y restas. 5 + 3 × 4 = 5 + 12 = 17; (5 + 3) × 4 = 32.',
    ejercicios: [
      'Resolver paso a paso en la pizarra, subrayando lo que va primero (8 min).',
      'Cada pareja resuelve tres y compara (7 min).',
      'Poner paréntesis para que dé un resultado dado (5 min).',
    ],
    juego:
      '«El paréntesis mágico»: gana el grupo que pone los paréntesis para llegar al número pedido.',
    evaluacion: {
      hacer1: { que: 'Resuelve operaciones combinadas en orden', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Explica qué operación va primero', medicion: 'niveles' },
      ser: { que: 'Revisa su trabajo antes de entregar', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: '¿Qué va primero?',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Resuelve en orden.'],
          columnas: ['Operación', 'Resultado'],
          filas: [
            ['5 + 3 × 4', ''],
            ['(5 + 3) × 4', ''],
            ['20 - 12 ÷ 4', ''],
            ['2 × (10 - 4) + 6', ''],
            ['36 ÷ (2 + 4) - 3', ''],
          ],
        },
      ],
      bitacora: 'Lo que hago primero en una operación combinada: ________',
    },
    clave: ['17 · 32 · 17 · 18 · 3'],
  },
  {
    id: 'ma6-regla-de-tres',
    tema: RAZONES_6,
    titulo: 'Regla de tres directa e inversa',
    reto: 'Si 4 albañiles hacen un muro en 12 días, ¿en cuántos días lo hacen 6?',
    calentamiento: '¿Si aumenta uno, aumenta o disminuye el otro? Ejemplos rápidos.',
    explicacion:
      'Directa: si una magnitud aumenta, la otra también (más kilos, más precio); se multiplica en cruz. Inversa: si una aumenta, la otra disminuye (más albañiles, menos días); se multiplica en línea y se divide: 4 × 12 ÷ 6 = 8.',
    ejercicios: [
      'Decidir si cada situación es directa o inversa (6 min).',
      'Un problema de cada tipo, guiado (8 min).',
      'Problemas en parejas (6 min).',
    ],
    juego:
      '«¿Directa o inversa?»: el maestro dice una situación y el curso se para (directa) o se agacha.',
    evaluacion: {
      hacer1: { que: 'Resuelve regla de tres directa e inversa', medicion: 'conteo', meta: 2 },
      hacer2: { que: 'Distingue si es directa o inversa', medicion: 'niveles' },
      ser: { que: 'Escucha el razonamiento de los demás', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Albañiles y grifos',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: [
            '4 albañiles hacen un muro en 12 días.',
            '¿En cuántos días lo hacen 6 albañiles?',
          ],
          rotulos: ['¿Directa o inversa?', 'Operación:', 'Respuesta:'],
        },
        {
          tipo: 'lineas',
          instrucciones: [
            '3 grifos llenan un tanque en 10 horas.',
            '¿En cuántas horas lo llenan 5 grifos?',
          ],
          rotulos: ['¿Directa o inversa?', 'Operación:', 'Respuesta:'],
        },
      ],
      bitacora: 'Una situación inversa de mi vida: ________',
    },
    clave: [
      'Inversa. 4 × 12 ÷ 6 = 8. Lo hacen en 8 días.',
      'Inversa. 3 × 10 ÷ 5 = 6. Lo llenan en 6 horas.',
    ],
  },
  {
    id: 'ma6-porcentaje',
    tema: PORCENTAJE,
    titulo: 'El tanto por ciento',
    reto: 'Una chamarra de Bs 150 tiene 20 % de descuento. ¿Cuánto pago?',
    calentamiento: 'Mitad, cuarto y décima parte de cantidades redondas.',
    explicacion:
      'El tanto por ciento es una razón sobre 100: 25 % es 25 de cada 100. Para calcularlo se multiplica la cantidad por el porcentaje y se divide entre 100. Atajos: 50 % es la mitad, 25 % la cuarta parte, 10 % la décima parte.',
    ejercicios: [
      'Calcular porcentajes con los atajos (6 min).',
      'Descuentos de una tienda (7 min).',
      'Porcentaje del curso: ¿qué % son niñas? (7 min).',
    ],
    juego:
      '«La rebaja»: cada grupo tiene un catálogo y un porcentaje de descuento; calcula el precio final.',
    evaluacion: {
      hacer1: { que: 'Calcula porcentajes de una cantidad', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Resuelve problemas de descuento', medicion: 'niveles' },
      ser: { que: 'Trabaja en equipo y respeta turnos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Rebajas',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Calcula.'],
          rotulos: ['25 % de 80 =', '10 % de 350 =', '50 % de 46 ='],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Una chamarra cuesta Bs 150 y tiene 20 % de descuento.', '¿Cuánto pago?'],
          rotulos: ['Operación:', 'Respuesta:'],
        },
      ],
      bitacora: 'Vi un descuento en: ________',
    },
    clave: ['20 · 35 · 23', '150 × 20 ÷ 100 = 30 de descuento; 150 - 30 = 120. Pago Bs 120.'],
  },
  {
    id: 'ma6-interes-simple',
    tema: PORCENTAJE,
    titulo: 'El interés simple',
    reto: 'Si ahorras Bs 1.000 en el banco al 5 % al año, ¿cuánto ganas en 2 años?',
    calentamiento: 'Calcular el 5 % y el 10 % de cantidades redondas.',
    explicacion:
      'El interés es lo que paga el banco por guardar el dinero (o lo que cobra por prestarlo). Interés simple = capital × tasa × tiempo ÷ 100. Con Bs 1.000 al 5 % anual por 2 años: 1.000 × 5 × 2 ÷ 100 = Bs 100.',
    ejercicios: [
      'Calcular el interés de un ahorro guiado (7 min).',
      'Comparar dos bancos con distinta tasa (7 min).',
      'Discutir: ¿conviene un préstamo con interés alto? (6 min).',
    ],
    juego:
      '«El banco del curso»: cada grupo es un banco y ofrece una tasa; los demás eligen el mejor.',
    evaluacion: {
      hacer1: { que: 'Calcula el interés simple', medicion: 'conteo', meta: 2 },
      hacer2: { que: 'Compara opciones de ahorro', medicion: 'niveles' },
      ser: { que: 'Valora el ahorro en la familia', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi ahorro',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Ahorro Bs 1.000 al 5 % anual durante 2 años.', '¿Cuánto interés gano?'],
          rotulos: ['Operación:', 'Respuesta:'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Ahorro Bs 2.000 al 3 % anual durante 1 año.', '¿Cuánto tengo al final?'],
          rotulos: ['Operación:', 'Respuesta:'],
        },
      ],
      bitacora: 'Ahorrar me sirve para: ________',
    },
    clave: ['1.000 × 5 × 2 ÷ 100 = 100. Gano Bs 100.', '2.000 × 3 × 1 ÷ 100 = 60; tengo Bs 2.060.'],
  },
  {
    id: 'ma6-escalas',
    tema: MEDIDAS_6,
    titulo: 'Proporcionalidad y medida: las escalas',
    reto: 'En el mapa, de La Paz a Oruro hay 3 cm. ¿Cuántos km son en la realidad?',
    calentamiento: 'Conversiones rápidas: 1 km = ___ m = ___ cm.',
    explicacion:
      'Una escala dice cuántas veces se achicó lo real: 1 : 100 significa que 1 cm del plano son 100 cm (1 m) reales. Se resuelve como una proporción. En el mapa de Bolivia con escala 1 : 7.000.000, 1 cm son 70 km.',
    ejercicios: [
      'Medir el aula y dibujar su plano a escala 1 : 50 (8 min).',
      'Distancias en un mapa de Bolivia con su escala (7 min).',
      'Convertir las distancias a km (5 min).',
    ],
    juego: '«Viaje por Bolivia»: cada grupo mide en el mapa una ruta y calcula los km reales.',
    evaluacion: {
      hacer1: { que: 'Calcula distancias reales con la escala', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Dibuja un plano a escala', medicion: 'niveles' },
      ser: { que: 'Trabaja con orden y precisión', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Planos y mapas',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escala 1 : 50. ¿Cuánto mide en la realidad?'],
          rotulos: ['4 cm en el plano =', '10 cm en el plano ='],
        },
        {
          tipo: 'lineas',
          instrucciones: [
            'Escala 1 : 7.000.000 (1 cm = 70 km).',
            '¿Cuántos km son 3 cm en el mapa?',
          ],
          rotulos: ['Respuesta:'],
        },
      ],
      bitacora: 'La escala de un mapa sirve para: ________',
    },
    clave: ['200 cm = 2 m · 500 cm = 5 m', '3 × 70 = 210 km'],
  },
]

const G6_T3 = [
  {
    id: 'ma6-potenciacion',
    tema: POTENCIACION,
    titulo: 'Potenciación y sus propiedades',
    reto: '¿Por qué 2³ × 2² no es 2 elevado a 6?',
    calentamiento: 'Cuadrados y cubos de memoria: 4², 3³, 10³.',
    explicacion:
      'Propiedades: producto de potencias de igual base, se suman los exponentes; cociente, se restan; potencia de una potencia, se multiplican; todo número elevado a 0 es 1. 2³ × 2² = 2 elevado a 5 = 32.',
    ejercicios: [
      'Comprobar cada propiedad desarrollando las multiplicaciones (8 min).',
      'Aplicar las propiedades en parejas (7 min).',
      'Encontrar el error en potencias mal resueltas (5 min).',
    ],
    juego: '«Dominó de potencias»: fichas con potencias y resultados que se juntan.',
    evaluacion: {
      hacer1: { que: 'Aplica las propiedades de la potenciación', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Explica por qué se suman los exponentes', medicion: 'niveles' },
      ser: { que: 'Persevera ante el error', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Propiedades de las potencias',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe como una sola potencia y calcula.'],
          columnas: ['Operación', 'Una potencia', 'Resultado'],
          filas: [
            ['2³ × 2²', '', ''],
            ['5³ ÷ 5', '', ''],
            ['(3²)²', '', ''],
            ['7 elevado a 0', '', ''],
          ],
        },
      ],
      bitacora: 'La propiedad que más me sirvió: ________',
    },
    clave: ['2 elevado a 5 = 32 · 5² = 25 · 3 elevado a 4 = 81 · 1'],
  },
  {
    id: 'ma6-radicacion',
    tema: RADICACION,
    titulo: 'La radicación: raíz cuadrada y cúbica',
    reto: 'Un terreno cuadrado tiene 49 m². ¿Cuánto mide cada lado?',
    calentamiento: 'Cuadrados perfectos: 1, 4, 9, 16, 25… en cadena.',
    explicacion:
      'La radicación es la operación inversa de la potenciación: la raíz cuadrada de 49 es 7 porque 7² = 49. La raíz cúbica de 27 es 3 porque 3³ = 27. Partes: radicando, índice y raíz.',
    ejercicios: [
      'Raíces cuadradas con cuadrados de papel cuadriculado (7 min).',
      'Raíces cúbicas con cubos (6 min).',
      'Problemas de terrenos cuadrados (7 min).',
    ],
    juego:
      '«¿Qué número al cuadrado?»: el maestro dice un cuadrado perfecto y el curso dice su raíz.',
    evaluacion: {
      hacer1: { que: 'Calcula raíces cuadradas y cúbicas exactas', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Relaciona raíz y potencia', medicion: 'niveles' },
      ser: { que: 'Participa con orden', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Raíces exactas',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Calcula.'],
          rotulos: [
            'Raíz cuadrada de 49 =',
            'Raíz cuadrada de 81 =',
            'Raíz cuadrada de 144 =',
            'Raíz cúbica de 27 =',
            'Raíz cúbica de 64 =',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Un terreno cuadrado tiene 49 m².', '¿Cuánto mide cada lado?'],
          rotulos: ['Respuesta:'],
        },
      ],
      bitacora: 'La raíz es lo contrario de: ________',
    },
    clave: ['7 · 9 · 12 · 3 · 4', 'Cada lado mide 7 m.'],
  },
  {
    id: 'ma6-estimacion-radicales',
    tema: ESTIMACION,
    titulo: 'Estimo raíces que no son exactas',
    reto: '¿Entre qué números está la raíz cuadrada de 50?',
    calentamiento: 'Cuadrados perfectos hasta el 144.',
    explicacion:
      'Si un número no es cuadrado perfecto, su raíz está entre dos enteros: 50 está entre 49 (7²) y 64 (8²), así que su raíz está entre 7 y 8, más cerca de 7. Se puede afinar probando 7,1 × 7,1.',
    ejercicios: [
      'Ubicar raíces entre dos enteros (7 min).',
      'Decidir a cuál entero está más cerca (6 min).',
      'Afinar con un decimal probando multiplicaciones (7 min).',
    ],
    juego: '«Caliente o frío»: el curso estima una raíz y el maestro dice si está cerca o lejos.',
    evaluacion: {
      hacer1: { que: 'Ubica una raíz entre dos enteros', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Estima con un decimal', medicion: 'niveles' },
      ser: { que: 'Acepta el error como parte del aprendizaje', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Raíces aproximadas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['¿Entre qué enteros está la raíz cuadrada?'],
          columnas: ['Número', 'Entre', 'Más cerca de'],
          filas: [
            ['50', '', ''],
            ['20', '', ''],
            ['90', '', ''],
          ],
        },
      ],
      bitacora: 'Para estimar una raíz primero busco: ________',
    },
    clave: [
      '50: entre 7 y 8, más cerca de 7 · 20: entre 4 y 5, más cerca de 4 · 90: entre 9 y 10, más cerca de 9',
    ],
  },
  {
    id: 'ma6-frecuencias',
    tema: FRECUENCIAS,
    titulo: 'Tablas de frecuencia con datos agrupados',
    reto: '¿En qué rango de notas está la mayoría del curso?',
    calentamiento: 'Ordenar 12 datos de menor a mayor.',
    explicacion:
      'Cuando hay muchos datos distintos se agrupan en intervalos del mismo ancho (40 a 49, 50 a 59…). La frecuencia es cuántos datos caen en cada intervalo; la suma de las frecuencias es el total de datos.',
    ejercicios: [
      'Agrupar 12 notas en intervalos de 10 (8 min).',
      'Completar la columna de frecuencias y comprobar el total (6 min).',
      'Responder: ¿qué intervalo tiene más datos? (6 min).',
    ],
    juego:
      '«Fila por intervalo»: cada estudiante con una tarjeta se pone en la fila de su intervalo.',
    evaluacion: {
      hacer1: { que: 'Agrupa datos en intervalos', medicion: 'niveles' },
      hacer2: { que: 'Completa la tabla de frecuencias', medicion: 'cotejo' },
      ser: { que: 'Trabaja con orden y limpieza', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Notas agrupadas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: [
            'Notas: 45, 48, 52, 55, 57, 61, 63, 64, 66, 72, 75, 88.',
            'Cuenta cuántas hay en cada intervalo.',
          ],
          columnas: ['Intervalo', 'Frecuencia'],
          filas: [
            ['40 a 49', ''],
            ['50 a 59', ''],
            ['60 a 69', ''],
            ['70 a 79', ''],
            ['80 a 89', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Responde.'],
          rotulos: ['Total de datos:', 'Intervalo con más notas:'],
        },
      ],
      bitacora: 'Agrupar datos sirve para: ________',
    },
    clave: ['2 · 3 · 4 · 2 · 1', '12 · de 60 a 69'],
  },
  {
    id: 'ma6-histograma',
    tema: GRAFICOS_6,
    titulo: 'El histograma y las barras dobles',
    reto: '¿Quiénes duermen más horas: las niñas o los niños del curso?',
    calentamiento: 'Leer un gráfico de barras de la pizarra.',
    explicacion:
      'El histograma dibuja una tabla de datos agrupados: las barras van pegadas porque los intervalos son seguidos. El gráfico de barras dobles compara dos grupos en cada categoría con dos colores y una leyenda.',
    ejercicios: [
      'Dibujar el histograma de las notas agrupadas (8 min).',
      'Encuesta de horas de sueño por niñas y niños (6 min).',
      'Dibujar las barras dobles con su leyenda (6 min).',
    ],
    juego: '«¿Qué dice el gráfico?»: cada grupo hace dos preguntas sobre el gráfico de otro.',
    evaluacion: {
      hacer1: { que: 'Construye un histograma', medicion: 'niveles' },
      hacer2: { que: 'Compara grupos con barras dobles', medicion: 'niveles' },
      ser: { que: 'Respeta los datos de sus compañeros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Gráficos que comparan',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: [
            'Dibuja el histograma de las notas agrupadas.',
            'Las barras van pegadas.',
          ],
          cuadros: ['Histograma'],
        },
        {
          tipo: 'vf',
          instrucciones: ['Marca V si es verdad y F si es falso.'],
          frases: [
            'En el histograma las barras van separadas.',
            'Las barras dobles comparan dos grupos.',
            'Un gráfico de barras dobles necesita una leyenda.',
          ],
        },
      ],
      bitacora: 'Lo que descubrí con las barras dobles: ________',
    },
    clave: [
      'El histograma con alturas 2, 3, 4, 2 y 1, barras pegadas.',
      'a) F, van pegadas   b) V   c) V',
    ],
  },
]

// ── Matemática 1.° a 3.° de Primaria (27-12-2026) ────────────────────────────
// Consignas todavía más cortas: el maestro las lee en voz alta y la página
// pide contar, pintar, unir o escribir un número, casi nunca una frase.
// «Números naturales», sin más, es el primer tema del año en los tres grados.
const NATURALES = /^n[uú]meros naturales$/i

const G1 = [
  {
    id: 'ma1-nociones',
    tema: /nociones (fundamentales|de cantidad|de espacio)/i,
    titulo: 'Muchos, pocos, arriba, abajo, antes y después',
    reto: '¿En qué caja hay más semillas?',
    calentamiento: 'Canción con movimientos: arriba, abajo, adelante, atrás.',
    explicacion:
      'Con objetos del aula se comparan cantidades (muchos, pocos, igual), posiciones (arriba, abajo, dentro, fuera, cerca, lejos) y el tiempo (antes, después, mañana, tarde y noche).',
    ejercicios: [
      'Comparar dos montones de tapas: ¿dónde hay más? (7 min).',
      'Seguir órdenes: pon el lápiz dentro, fuera, encima de la caja (7 min).',
      'Ordenar tres dibujos de un día: mañana, tarde y noche (6 min).',
    ],
    juego: '«Simón dice»: el maestro da órdenes de posición y el curso las cumple.',
    evaluacion: {
      hacer1: { que: 'Compara cantidades: más, menos, igual', medicion: 'cotejo' },
      hacer2: { que: 'Ubica objetos según la orden', medicion: 'niveles' },
      ser: { que: 'Espera su turno para jugar', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Más y menos',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja muchas pelotas en el primero.', 'Dibuja pocas en el segundo.'],
          cuadros: ['Muchas', 'Pocas'],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja lo que haces en la mañana y en la noche.'],
          cuadros: ['Mañana', 'Noche'],
        },
      ],
      bitacora: 'Hoy jugué a: ________',
    },
    clave: [
      'El primer cuadro con más pelotas que el segundo.',
      'Dibujos de la mañana y de la noche.',
    ],
  },
  {
    id: 'ma1-numeros-20',
    tema: NATURALES,
    titulo: 'Cuento, leo y escribo números hasta el 20',
    reto: '¿Cuántos estamos hoy en el aula?',
    calentamiento: 'Contar en voz alta del 1 al 20 aplaudiendo.',
    explicacion:
      'Cada número dice cuántos hay. Se cuenta tocando cada objeto una sola vez. El 0 es cuando no hay nada. Diez unidades forman una decena: 13 es una decena y 3 unidades.',
    ejercicios: [
      'Contar objetos y escribir el número (7 min).',
      'Agrupar 10 palitos con una liga: una decena (7 min).',
      'Unir cada número con su cantidad (6 min).',
    ],
    juego: '«Formen grupos de…»: el maestro dice un número y el curso se agrupa.',
    evaluacion: {
      hacer1: { que: 'Cuenta y escribe la cantidad', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Forma decenas con palitos', medicion: 'niveles' },
      ser: { que: 'Comparte los palitos con su grupo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Cuento y escribo',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja esa cantidad de bolitas.'],
          cuadros: ['5', '9', '12'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe el número que sigue.'],
          rotulos: ['7, 8, ___', '13, 14, ___', '18, 19, ___'],
        },
      ],
      bitacora: 'Mi número favorito: ________',
    },
    clave: ['5, 9 y 12 bolitas.', '9 · 15 · 20'],
  },
  {
    id: 'ma1-suma-un-digito',
    tema: /adici[oó]n.*un d[ií]gito/i,
    titulo: 'Sumo juntando',
    reto: 'Tengo 3 caramelos y me dan 4. ¿Cuántos tengo?',
    calentamiento: 'Mostrar dedos: 2 en una mano y 3 en la otra, ¿cuántos son?',
    explicacion:
      'Sumar es juntar. El signo + se lee «más» y el = «igual». Se cuenta todo junto con objetos y luego se escribe: 3 + 4 = 7. El orden no cambia el resultado.',
    ejercicios: [
      'Sumar con tapas sobre la mesa (7 min).',
      'Sumar con los dedos y escribir la suma (7 min).',
      'Dibujar una suma (6 min).',
    ],
    juego: '«Dados de sumar»: cada pareja lanza dos dados y suma los puntos.',
    evaluacion: {
      hacer1: { que: 'Resuelve sumas con objetos', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Escribe la suma con + y =', medicion: 'niveles' },
      ser: { que: 'Juega limpio con los dados', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Junto y cuento',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Suma.'],
          columnas: ['Suma', 'Resultado'],
          filas: [
            ['3 + 4', ''],
            ['5 + 2', ''],
            ['6 + 3', ''],
            ['4 + 4', ''],
          ],
        },
      ],
      bitacora: 'Sumar es: ________',
    },
    clave: ['7 · 7 · 9 · 8'],
  },
  {
    id: 'ma1-resta-un-digito',
    tema: /sustracci[oó]n.*un d[ií]gito/i,
    titulo: 'Resto quitando',
    reto: 'Tenía 8 globos y se reventaron 3. ¿Cuántos quedan?',
    calentamiento: 'Mostrar 5 dedos y esconder 2: ¿cuántos quedan?',
    explicacion:
      'Restar es quitar. El signo - se lee «menos». Se ponen los objetos, se quitan los que dice la resta y se cuentan los que quedan: 8 - 3 = 5.',
    ejercicios: [
      'Restar con tapas: poner y quitar (7 min).',
      'Tachar dibujos para restar (7 min).',
      'Problemas contados por el maestro (6 min).',
    ],
    juego:
      '«Los gatitos se van»: 9 estudiantes son gatitos; el maestro dice cuántos se van y el curso cuenta.',
    evaluacion: {
      hacer1: { que: 'Resuelve restas con objetos', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Escribe la resta con - y =', medicion: 'niveles' },
      ser: { que: 'Escucha a sus compañeros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Quito y cuento',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Resta.'],
          columnas: ['Resta', 'Resultado'],
          filas: [
            ['8 - 3', ''],
            ['6 - 2', ''],
            ['9 - 5', ''],
            ['7 - 7', ''],
          ],
        },
      ],
      bitacora: 'Restar es: ________',
    },
    clave: ['5 · 4 · 4 · 0'],
  },
  {
    id: 'ma1-figuras',
    tema: /figura/i,
    titulo: 'Las figuras de mi entorno',
    reto: '¿Qué forma tiene la ventana del aula?',
    calentamiento: 'Dibujar en el aire un círculo, un cuadrado y un triángulo.',
    explicacion:
      'Las figuras planas: círculo (redondo, sin puntas), triángulo (3 lados), cuadrado (4 lados iguales) y rectángulo (4 lados, dos largos y dos cortos). Se buscan en objetos del aula y de la casa.',
    ejercicios: [
      'Buscar figuras en el aula y nombrarlas (7 min).',
      'Clasificar figuras de cartulina por su forma (7 min).',
      'Contar lados y puntas (6 min).',
    ],
    juego:
      '«Corre a la figura»: figuras grandes en el piso; el maestro nombra una y todos corren a ella.',
    evaluacion: {
      hacer1: { que: 'Nombra las figuras planas', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Encuentra figuras en objetos', medicion: 'niveles' },
      ser: { que: 'Cuida las figuras de cartulina', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Figuras',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja cada figura.'],
          cuadros: ['Círculo', 'Triángulo', 'Cuadrado', 'Rectángulo'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['¿Cuántos lados tiene?'],
          rotulos: ['Triángulo:', 'Cuadrado:'],
        },
      ],
      bitacora: 'Una cosa redonda de mi casa: ________',
    },
    clave: ['Las cuatro figuras dibujadas.', 'Triángulo: 3 · Cuadrado: 4'],
  },
  {
    id: 'ma1-lineas',
    tema: /l[ií]neas|curvas|simetr/i,
    titulo: 'Líneas rectas, curvas y la simetría',
    reto: '¿La mariposa tiene sus dos alas iguales?',
    calentamiento: 'Caminar por el patio en línea recta y luego en curva.',
    explicacion:
      'Una línea recta no se dobla; una curva sí. Hay líneas abiertas y cerradas. Una figura es simétrica cuando, al doblarla por la mitad, las dos partes coinciden.',
    ejercicios: [
      'Trazar rectas con regla y curvas a mano (7 min).',
      'Doblar figuras de papel y ver si son simétricas (7 min).',
      'Completar la mitad de un dibujo simétrico (6 min).',
    ],
    juego: '«El espejo»: en parejas, uno hace un movimiento y el otro lo copia como espejo.',
    evaluacion: {
      hacer1: { que: 'Traza líneas rectas y curvas', medicion: 'niveles' },
      hacer2: { que: 'Completa un dibujo simétrico', medicion: 'cotejo' },
      ser: { que: 'Trabaja en pareja con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Rectas y curvas',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja una línea recta y una curva.'],
          cuadros: ['Recta', 'Curva'],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja una mariposa con sus dos alas iguales.'],
          cuadros: ['Mi mariposa'],
        },
      ],
      bitacora: 'Algo simétrico que vi: ________',
    },
    clave: ['Recta sin doblarse y curva.', 'Las dos alas iguales a cada lado.'],
  },
  {
    id: 'ma1-ordinales',
    tema: /ordinal/i,
    titulo: 'Primero, segundo, tercero…',
    reto: '¿Quién llegó primero a la fila?',
    calentamiento: 'Formar una fila de 5 y decir la posición de cada uno.',
    explicacion:
      'Los números ordinales dicen el lugar: primero (1.°), segundo (2.°), tercero (3.°), cuarto, quinto… hasta décimo (10.°).',
    ejercicios: [
      'Carrera de autitos y decir en qué lugar llegó cada uno (7 min).',
      'Pintar el tercer y el quinto objeto de una fila (7 min).',
      'Escribir ordinales con su abreviatura (6 min).',
    ],
    juego: '«La carrera»: cinco estudiantes corren y el curso dice quién fue primero, segundo…',
    evaluacion: {
      hacer1: { que: 'Dice la posición con ordinales', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Ubica el objeto según el ordinal', medicion: 'niveles' },
      ser: { que: 'Acepta ganar o perder en la carrera', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La fila',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja 5 niños en fila.', 'Pinta al tercero.'],
          cuadros: ['La fila'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe con letras.'],
          rotulos: ['1.°', '2.°', '5.°'],
        },
      ],
      bitacora: 'Hoy en la fila fui el: ________',
    },
    clave: ['El tercero pintado.', 'Primero · segundo · quinto'],
  },
  {
    id: 'ma1-numeros-50',
    tema: /ampliando.*\b50\b|decena y la unidad/i,
    titulo: 'Números hasta el 50: decenas y unidades',
    reto: '¿Cuántas decenas hay en 34?',
    calentamiento: 'Contar de 10 en 10 hasta 50.',
    explicacion:
      'Los números hasta 50 se forman con decenas y unidades. 34 son 3 decenas y 4 unidades. Con atados de 10 palitos y palitos sueltos se arma cada número.',
    ejercicios: [
      'Armar números con atados y sueltos (7 min).',
      'Escribir el número de un dibujo de decenas y unidades (7 min).',
      'Antes y después de un número (6 min).',
    ],
    juego:
      '«Banco de palitos»: un estudiante pide un número y el banco le entrega atados y sueltos.',
    evaluacion: {
      hacer1: { que: 'Forma números con decenas y unidades', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Dice el antes y el después', medicion: 'niveles' },
      ser: { que: 'Comparte los palitos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Atados y sueltos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Número', 'Decenas', 'Unidades'],
          filas: [
            ['34', '', ''],
            ['27', '', ''],
            ['50', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe el que va antes y el que va después.'],
          rotulos: ['___ 29 ___', '___ 40 ___'],
        },
      ],
      bitacora: 'Mi edad tiene ___ decenas y ___ unidades',
    },
    clave: ['34: 3 D, 4 U · 27: 2 D, 7 U · 50: 5 D, 0 U', '28 y 30 · 39 y 41'],
  },
  {
    id: 'ma1-suma-50',
    tema: /adici[oó]n.*\b50\b/i,
    titulo: 'Sumo números de dos cifras hasta el 50',
    reto: 'En un curso hay 21 niños y en otro 15. ¿Cuántos son en total?',
    calentamiento: 'Sumar decenas: 10 + 20, 20 + 20.',
    explicacion:
      'Para sumar números de dos cifras se suman primero las unidades y después las decenas, con la tabla de decenas y unidades: 21 + 15 = 36.',
    ejercicios: [
      'Sumar con atados y sueltos (7 min).',
      'Sumar en la tabla de D y U (7 min).',
      'Problemas contados por el maestro (6 min).',
    ],
    juego: '«La tiendita»: con monedas de 10 y de 1 de juguete, cada pareja paga dos productos.',
    evaluacion: {
      hacer1: { que: 'Suma números de dos cifras', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Ordena unidades bajo unidades', medicion: 'niveles' },
      ser: { que: 'Cuida el material de la tiendita', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Sumas de la tiendita',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Suma.'],
          columnas: ['Suma', 'Resultado'],
          filas: [
            ['21 + 15', ''],
            ['12 + 34', ''],
            ['30 + 18', ''],
          ],
        },
      ],
      bitacora: 'Primero sumo las: ________',
    },
    clave: ['36 · 46 · 48'],
  },
  {
    id: 'ma1-resta-50',
    tema: /sustracci[oó]n.*\b50\b/i,
    titulo: 'Resto números de dos cifras hasta el 50',
    reto: 'Tenía 45 figuritas y regalé 23. ¿Cuántas me quedan?',
    calentamiento: 'Restar decenas: 40 - 10, 30 - 20.',
    explicacion:
      'Para restar se quitan primero las unidades y después las decenas: 45 - 23 = 22. Se comprueba sumando: 22 + 23 = 45.',
    ejercicios: [
      'Restar con atados y sueltos (7 min).',
      'Restar en la tabla de D y U (7 min).',
      'Comprobar una resta con la suma (6 min).',
    ],
    juego:
      '«Figuritas»: cada pareja tiene 40 figuritas de papel y el maestro dice cuántas regalar.',
    evaluacion: {
      hacer1: { que: 'Resta números de dos cifras', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Comprueba con la suma', medicion: 'niveles' },
      ser: { que: 'Revisa su trabajo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Restas de figuritas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Resta.'],
          columnas: ['Resta', 'Resultado'],
          filas: [
            ['45 - 23', ''],
            ['38 - 16', ''],
            ['50 - 20', ''],
          ],
        },
      ],
      bitacora: 'Primero resto las: ________',
    },
    clave: ['22 · 22 · 30'],
  },
  {
    id: 'ma1-medidas',
    tema: /medida|reloj/i,
    titulo: 'Mido con mi cuerpo, el metro, el kilo, el litro y la hora',
    reto: '¿Cuántas cuartas mide tu mesa?',
    calentamiento: 'Comparar: ¿quién es más alto? ¿qué pesa más?',
    explicacion:
      'Se puede medir con el cuerpo: cuarta, pie, paso. El metro mide lo largo; el kilo, lo pesado; el litro, lo que cabe en una botella; el reloj marca la hora en punto.',
    ejercicios: [
      'Medir la mesa con cuartas y el aula con pasos (7 min).',
      'Comparar qué pesa más con las manos como balanza (7 min).',
      'Leer horas en punto en un reloj de cartón (6 min).',
    ],
    juego:
      '«Más largo, más corto»: el maestro muestra dos objetos y el curso dice cuál es más largo.',
    evaluacion: {
      hacer1: { que: 'Mide con partes del cuerpo', medicion: 'cotejo' },
      hacer2: { que: 'Lee la hora en punto', medicion: 'conteo', meta: 3 },
      ser: { que: 'Cuida el reloj de cartón', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mido',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Mide y escribe.'],
          rotulos: ['Mi mesa mide ___ cuartas', 'El aula mide ___ pasos'],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja un reloj que marque las 3 en punto.'],
          cuadros: ['Las 3 en punto'],
        },
      ],
      bitacora: 'Algo que pesa más que yo: ________',
    },
    clave: ['Las medidas dependen de cada estudiante.', 'Aguja corta en el 3 y larga en el 12.'],
  },
  {
    id: 'ma1-numeros-100',
    tema: /ampliando.*\b100\b|10 en 10|cantidades hasta 100/i,
    titulo: 'Números hasta el 100',
    reto: '¿Cuántos atados de 10 hacen 100?',
    calentamiento: 'Contar de 10 en 10 hasta 100 y de 5 en 5 hasta 50.',
    explicacion:
      'Hasta 100 seguimos con decenas y unidades. 10 decenas son una centena: 100. Se comparan números mirando primero las decenas: 67 es mayor que 59.',
    ejercicios: [
      'Completar la tabla del 1 al 100 (7 min).',
      'Comparar números con mayor, menor o igual (7 min).',
      'Ordenar cinco números (6 min).',
    ],
    juego:
      '«Adivina mi número»: el maestro piensa un número y el curso adivina con «mayor» o «menor».',
    evaluacion: {
      hacer1: { que: 'Ordena números hasta 100', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Compara números', medicion: 'niveles' },
      ser: { que: 'Respeta el turno al adivinar', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Hasta el 100',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe el que sigue.'],
          rotulos: ['68, 69, ___', '89, 90, ___', '97, 98, ___'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Ordena de menor a mayor: 67, 59, 100, 76.'],
          rotulos: ['Ordenados:'],
        },
      ],
      bitacora: 'El número más grande que sé: ________',
    },
    clave: ['70 · 91 · 99', '59, 67, 76, 100'],
  },
  {
    id: 'ma1-suma-100',
    tema: /adici[oó]n.*\b100\b/i,
    titulo: 'Sumo hasta el 100',
    reto: 'Una gallina puso 34 huevos y otra 42. ¿Cuántos son?',
    calentamiento: 'Sumar decenas exactas: 30 + 40, 50 + 20.',
    explicacion:
      'Se suman unidades con unidades y decenas con decenas. Si las unidades pasan de 9, se forma una decena más (llevada): 38 + 25 = 63.',
    ejercicios: [
      'Sumas sin llevar en la tabla (7 min).',
      'Sumas llevando con atados (7 min).',
      'Problemas de la granja (6 min).',
    ],
    juego: '«Lotería de sumas»: el maestro dicta sumas y quien tiene el resultado lo marca.',
    evaluacion: {
      hacer1: { que: 'Suma hasta 100', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Suma llevando', medicion: 'niveles' },
      ser: { que: 'Juega limpio en la lotería', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La granja',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Suma.'],
          columnas: ['Suma', 'Resultado'],
          filas: [
            ['34 + 42', ''],
            ['38 + 25', ''],
            ['56 + 17', ''],
          ],
        },
      ],
      bitacora: 'Cuando las unidades pasan de 9 yo: ________',
    },
    clave: ['76 · 63 · 73'],
  },
  {
    id: 'ma1-resta-100',
    tema: /sustracci[oó]n.*\b100\b/i,
    titulo: 'Resto hasta el 100',
    reto: 'Había 85 naranjas y se vendieron 32. ¿Cuántas quedan?',
    calentamiento: 'Restar decenas exactas: 90 - 30, 70 - 50.',
    explicacion:
      'Se restan unidades con unidades y decenas con decenas. Si arriba hay menos unidades, se desata una decena (préstamo): 52 - 27 = 25.',
    ejercicios: [
      'Restas sin préstamo en la tabla (7 min).',
      'Restas con préstamo desatando atados (7 min).',
      'Problemas del mercado (6 min).',
    ],
    juego: '«El mercado»: un estudiante vende naranjas de papel y el curso calcula cuántas quedan.',
    evaluacion: {
      hacer1: { que: 'Resta hasta 100', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Resta con préstamo', medicion: 'niveles' },
      ser: { que: 'Ayuda a su compañero', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Las naranjas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Resta.'],
          columnas: ['Resta', 'Resultado'],
          filas: [
            ['85 - 32', ''],
            ['52 - 27', ''],
            ['70 - 45', ''],
          ],
        },
      ],
      bitacora: 'Cuando arriba hay menos unidades yo: ________',
    },
    clave: ['53 · 25 · 25'],
  },
  {
    id: 'ma1-combinadas',
    tema: /combinad|problemas sencillos de suma/i,
    titulo: 'Sumo y resto en el mismo problema',
    reto: 'En el bus iban 20, subieron 8 y bajaron 5. ¿Cuántos van?',
    calentamiento: 'Suma y resta rápida con los dedos.',
    explicacion:
      'En un problema puede haber suma y resta. Se hace en el orden en que pasan las cosas: 20 + 8 = 28 y luego 28 - 5 = 23.',
    ejercicios: [
      'Representar el problema del bus con sillas (8 min).',
      'Resolver dos problemas paso a paso (7 min).',
      'Dibujar un problema de suma y resta (5 min).',
    ],
    juego: '«El bus del curso»: sillas en fila; el maestro cuenta quién sube y quién baja.',
    evaluacion: {
      hacer1: { que: 'Resuelve problemas de suma y resta', medicion: 'conteo', meta: 2 },
      hacer2: { que: 'Sigue el orden de lo que pasa', medicion: 'niveles' },
      ser: { que: 'Participa con orden en el juego', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El bus',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Iban 20. Subieron 8. Bajaron 5.', '¿Cuántos van?'],
          rotulos: ['Operación:', 'Respuesta:'],
        },
        {
          tipo: 'tabla',
          instrucciones: ['Resuelve.'],
          columnas: ['Operación', 'Resultado'],
          filas: [
            ['10 + 5 - 3', ''],
            ['30 - 10 + 4', ''],
          ],
        },
      ],
      bitacora: 'Primero hago lo que pasa: ________',
    },
    clave: ['20 + 8 - 5 = 23. Van 23.', '12 · 24'],
  },
  {
    id: 'ma1-estadistica',
    tema: /estad[ií]stica|conteo|gr[aá]fico|pictograma/i,
    titulo: 'Cuento con palitos y armo un gráfico',
    reto: '¿Qué color le gusta más al curso?',
    calentamiento: 'Contar palitos de 5 en 5: cuatro paraditos y uno cruzado.',
    explicacion:
      'Para saber qué le gusta más al curso se pregunta, se anota con palitos en una tabla de conteo y se pinta un cuadrito por cada voto en un gráfico de barras. La barra más alta es la que más votos tiene.',
    ejercicios: [
      'Votar el color favorito con palitos en la pizarra (7 min).',
      'Pintar un cuadrito por voto (7 min).',
      'Responder: ¿cuál ganó? ¿cuál tuvo menos? (6 min).',
    ],
    juego: '«Barras con el cuerpo»: el curso se forma en filas según su color favorito.',
    evaluacion: {
      hacer1: { que: 'Anota votos con palitos', medicion: 'cotejo' },
      hacer2: { que: 'Lee qué barra es más alta', medicion: 'conteo', meta: 2 },
      ser: { que: 'Respeta el gusto de los demás', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Colores favoritos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Anota los votos con palitos.'],
          columnas: ['Color', 'Palitos', 'Total'],
          filas: [
            ['Rojo', '', ''],
            ['Azul', '', ''],
            ['Verde', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Responde.'],
          rotulos: ['Ganó el color:'],
        },
      ],
      bitacora: 'Mi color favorito: ________',
    },
    clave: ['Depende de los votos del curso.', 'El color con más palitos.'],
  },
  {
    id: 'ma1-romanos',
    tema: /romano/i,
    titulo: 'Los números romanos del I al X',
    reto: '¿Qué números tiene el reloj de la iglesia?',
    calentamiento: 'Formar el I, el V y el X con los dedos y los brazos.',
    explicacion:
      'Los romanos escribían con letras: I = 1, V = 5 y X = 10. II = 2 y III = 3. Una I antes resta: IV = 4, IX = 9. Una I después suma: VI = 6.',
    ejercicios: [
      'Formar números romanos con palitos (7 min).',
      'Unir cada romano con su número (7 min).',
      'Leer las horas de un reloj romano (6 min).',
    ],
    juego: '«Palitos romanos»: el maestro dice un número y cada pareja lo arma con palitos.',
    evaluacion: {
      hacer1: { que: 'Escribe romanos del I al X', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Lee números romanos', medicion: 'niveles' },
      ser: { que: 'Comparte sus palitos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Romanos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe en romanos.'],
          columnas: ['Número', 'Romano'],
          filas: [
            ['3', ''],
            ['4', ''],
            ['6', ''],
            ['9', ''],
            ['10', ''],
          ],
        },
      ],
      bitacora: 'Mi edad en romanos: ________',
    },
    clave: ['III · IV · VI · IX · X'],
  },
]

const G2 = [
  {
    id: 'ma2-numeros-1000',
    tema: /^n[uú]meros naturales($| del 101)|recta num[eé]rica|antecesor, sucesor|valor posicional/i,
    titulo: 'Números hasta el 1.000: centenas, decenas y unidades',
    reto: '¿Cuántos estudiantes tiene toda la escuela? ¿Cómo se escribe ese número?',
    calentamiento: 'Contar de 100 en 100 hasta 1.000.',
    explicacion:
      'Diez decenas forman una centena (100). Los números hasta 999 tienen centenas, decenas y unidades: 345 son 3 C, 4 D y 5 U. Diez centenas son mil.',
    ejercicios: [
      'Armar números con billetes de juguete de 100, 10 y 1 (7 min).',
      'Escribir números en la tabla de C, D y U (7 min).',
      'Comparar números de tres cifras (6 min).',
    ],
    juego: '«El banco»: un estudiante pide un número y el banquero le da billetes de 100, 10 y 1.',
    evaluacion: {
      hacer1: { que: 'Escribe números en la tabla C, D, U', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Compara números de tres cifras', medicion: 'niveles' },
      ser: { que: 'Cuida los billetes de juguete', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Centenas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Número', 'C', 'D', 'U'],
          filas: [
            ['345', '', '', ''],
            ['208', '', '', ''],
            ['670', '', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe con cifras.'],
          rotulos: ['Cuatrocientos doce:', 'Novecientos cinco:'],
        },
      ],
      bitacora: 'Un número de tres cifras de mi casa: ________',
    },
    clave: ['345: 3, 4, 5 · 208: 2, 0, 8 · 670: 6, 7, 0', '412 · 905'],
  },
  {
    id: 'ma2-suma',
    tema: /adici/i,
    titulo: 'Sumo números de tres cifras',
    reto: 'En la feria se vendieron 245 empanadas el sábado y 318 el domingo. ¿Cuántas en total?',
    calentamiento: 'Sumar centenas exactas: 200 + 300, 400 + 500.',
    explicacion:
      'Se ordenan en columna: unidades bajo unidades, decenas bajo decenas, centenas bajo centenas. Se suma de derecha a izquierda; si una columna pasa de 9, se lleva a la siguiente.',
    ejercicios: [
      'Sumas sin llevar en la pizarra (6 min).',
      'Sumas llevando, con billetes de juguete (8 min).',
      'Problema de la feria (6 min).',
    ],
    juego: '«La feria»: cada grupo vende productos con precios y suma lo que vendió.',
    evaluacion: {
      hacer1: { que: 'Suma números de tres cifras llevando', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Ordena las cifras en columna', medicion: 'niveles' },
      ser: { que: 'Trabaja en equipo en la feria', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La feria',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Suma en tu cuaderno.', 'Escribe el resultado.'],
          columnas: ['Suma', 'Resultado'],
          filas: [
            ['245 + 318', ''],
            ['432 + 251', ''],
            ['387 + 146', ''],
          ],
        },
      ],
      bitacora: 'Cuando una columna pasa de 9 yo: ________',
    },
    clave: ['563 · 683 · 533'],
  },
  {
    id: 'ma2-patrones',
    tema: /patr[oó]n|secuencia/i,
    titulo: 'Patrones y secuencias de números',
    reto: '¿Qué número sigue: 5, 10, 15, 20…?',
    calentamiento: 'Aplaudir un ritmo y que el curso lo continúe.',
    explicacion:
      'Un patrón es una regla que se repite. En una secuencia de números se descubre cuánto se suma o se resta cada vez: 5, 10, 15 suma 5; 50, 45, 40 resta 5.',
    ejercicios: [
      'Continuar patrones de colores y figuras (6 min).',
      'Descubrir la regla de secuencias de números (8 min).',
      'Inventar una secuencia para la pareja (6 min).',
    ],
    juego: '«¿Qué sigue?»: el maestro dice una secuencia y el curso grita el número que sigue.',
    evaluacion: {
      hacer1: { que: 'Continúa secuencias numéricas', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Descubre la regla del patrón', medicion: 'niveles' },
      ser: { que: 'Escucha a su pareja', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: '¿Qué sigue?',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa la secuencia.'],
          rotulos: [
            '5, 10, 15, ___, ___',
            '2, 4, 6, ___, ___',
            '50, 45, 40, ___, ___',
            '100, 200, 300, ___, ___',
          ],
        },
      ],
      bitacora: 'La regla de mi secuencia: ________',
    },
    clave: ['20, 25 · 8, 10 · 35, 30 · 400, 500'],
  },
  {
    id: 'ma2-rectas',
    tema: /rectas|paralel|perpendic/i,
    titulo: 'Rectas paralelas y perpendiculares',
    reto: '¿Los rieles del tren se juntan alguna vez?',
    calentamiento: 'Buscar en el aula líneas que se cruzan y líneas que no.',
    explicacion:
      'Las rectas paralelas van juntas sin cruzarse nunca (los rieles). Las perpendiculares se cruzan formando una esquina recta (las esquinas de la pizarra).',
    ejercicios: [
      'Trazar paralelas con regla por los dos bordes (7 min).',
      'Buscar esquinas rectas con una escuadra de papel (7 min).',
      'Clasificar dibujos de rectas (6 min).',
    ],
    juego: '«Brazos rectos»: en parejas, con los brazos forman paralelas o perpendiculares.',
    evaluacion: {
      hacer1: { que: 'Traza rectas paralelas y perpendiculares', medicion: 'niveles' },
      hacer2: { que: 'Reconoce rectas en el entorno', medicion: 'conteo', meta: 3 },
      ser: { que: 'Usa la regla con cuidado', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Rectas',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Traza con regla.'],
          cuadros: ['Paralelas', 'Perpendiculares'],
        },
        {
          tipo: 'vf',
          instrucciones: ['Marca V si es verdad y F si es falso.'],
          frases: ['Las paralelas se cruzan.', 'La esquina de la mesa es perpendicular.'],
        },
      ],
      bitacora: 'Algo paralelo en mi casa: ________',
    },
    clave: ['Paralelas sin cruzarse y perpendiculares con esquina recta.', 'a) F   b) V'],
  },
  {
    id: 'ma2-simetria',
    tema: /simetr/i,
    titulo: 'La simetría',
    reto: '¿Tu cara es igual de los dos lados?',
    calentamiento: 'El juego del espejo en parejas.',
    explicacion:
      'Una figura es simétrica si una línea (el eje de simetría) la parte en dos mitades iguales que coinciden al doblarla. Las hojas, las mariposas y los aguayos tienen simetría.',
    ejercicios: [
      'Doblar figuras de papel y marcar su eje (7 min).',
      'Mancha de pintura doblada: la mariposa (7 min).',
      'Completar la otra mitad en papel cuadriculado (6 min).',
    ],
    juego: '«¿Es simétrico?»: el maestro muestra objetos y el curso dice sí o no.',
    evaluacion: {
      hacer1: { que: 'Traza el eje de simetría', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Completa la mitad que falta', medicion: 'niveles' },
      ser: { que: 'Limpia su lugar después de pintar', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mitades iguales',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja una figura simétrica y su eje.'],
          cuadros: ['Hoja', 'Mariposa', 'Aguayo'],
        },
      ],
      bitacora: 'Algo simétrico de la naturaleza: ________',
    },
    clave: ['Cada dibujo con sus dos mitades iguales y el eje marcado.'],
  },
  {
    id: 'ma2-figuras-cuerpos',
    tema: /figuras|cuerpos/i,
    titulo: 'Figuras planas y cuerpos geométricos',
    reto: '¿Una pelota es un círculo?',
    calentamiento: 'Tocar objetos y decir si son planos o tienen volumen.',
    explicacion:
      'Las figuras planas se dibujan en el papel: círculo, triángulo, cuadrado, rectángulo. Los cuerpos se pueden tocar por todos lados: esfera (pelota), cubo (dado), cilindro (lata), cono (cucurucho).',
    ejercicios: [
      'Clasificar objetos en figuras y cuerpos (7 min).',
      'Calcar las caras de un cubo y de una lata (7 min).',
      'Contar caras de cuerpos (6 min).',
    ],
    juego: '«La bolsa misteriosa»: tocar un cuerpo sin mirar y adivinar cuál es.',
    evaluacion: {
      hacer1: { que: 'Nombra figuras y cuerpos', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Relaciona cuerpos con sus caras', medicion: 'niveles' },
      ser: { que: 'Trae objetos de casa', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Figuras y cuerpos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe el cuerpo.'],
          columnas: ['Objeto', 'Cuerpo'],
          filas: [
            ['Pelota', ''],
            ['Dado', ''],
            ['Lata', ''],
            ['Cucurucho', ''],
          ],
        },
      ],
      bitacora: 'Un cuerpo geométrico de mi cocina: ________',
    },
    clave: ['Esfera · cubo · cilindro · cono'],
  },
  {
    id: 'ma2-resta',
    tema: /sustracci/i,
    titulo: 'Resto números de tres cifras',
    reto: 'Teníamos 500 hojas y usamos 235. ¿Cuántas quedan?',
    calentamiento: 'Restar centenas: 800 - 300, 600 - 200.',
    explicacion:
      'Se ordenan en columna y se resta de derecha a izquierda. Si arriba hay menos, se pide prestado a la columna de la izquierda: una decena son 10 unidades. Se comprueba sumando.',
    ejercicios: [
      'Restas sin préstamo (6 min).',
      'Restas con préstamo con billetes de juguete (8 min).',
      'Comprobar con la suma (6 min).',
    ],
    juego: '«El vuelto»: con Bs 500 de juguete, cada pareja compra y calcula su vuelto.',
    evaluacion: {
      hacer1: { que: 'Resta con préstamo', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Comprueba con la suma', medicion: 'niveles' },
      ser: { que: 'Es honesto con el vuelto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Las hojas del curso',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Resta en tu cuaderno.'],
          columnas: ['Resta', 'Resultado'],
          filas: [
            ['500 - 235', ''],
            ['684 - 352', ''],
            ['423 - 178', ''],
          ],
        },
      ],
      bitacora: 'Para comprobar una resta yo: ________',
    },
    clave: ['265 · 332 · 245'],
  },
  {
    id: 'ma2-fracciones',
    tema: /fracci/i,
    titulo: 'Medios, tercios y cuartos',
    reto: '¿Cómo partimos una marraqueta entre dos para que sea justo?',
    calentamiento: 'Doblar una hoja en 2 y en 4.',
    explicacion:
      'Una fracción es una parte de algo partido en partes iguales. Un medio (1/2): en 2 partes. Un tercio (1/3): en 3. Un cuarto (1/4): en 4. Si las partes no son iguales, no es fracción.',
    ejercicios: [
      'Partir figuras de papel en medios, tercios y cuartos (8 min).',
      'Pintar la fracción que se dicta (6 min).',
      'Decidir si un reparto es justo (6 min).',
    ],
    juego: '«Repartimos»: cada grupo reparte una plastilina en partes iguales.',
    evaluacion: {
      hacer1: { que: 'Pinta medios, tercios y cuartos', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Reconoce si las partes son iguales', medicion: 'niveles' },
      ser: { que: 'Reparte con justicia', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Partes iguales',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja y pinta la parte.'],
          cuadros: ['Un medio', 'Un tercio', 'Un cuarto'],
        },
      ],
      bitacora: 'Algo que repartí en mi casa: ________',
    },
    clave: ['Cada figura partida en 2, 3 y 4 partes iguales, con una pintada.'],
  },
  {
    id: 'ma2-medidas',
    tema: /subm[uú]ltiplo|medida/i,
    titulo: 'El centímetro, el mililitro y el minuto',
    reto: '¿Cuántos centímetros mide tu lápiz?',
    calentamiento: 'Estimar a ojo la medida de un lápiz.',
    explicacion:
      'Para medir cosas pequeñas el metro se parte en 100 centímetros (cm). Una cucharita tiene unos 5 mililitros (mL); un litro son 1.000 mL. Una hora tiene 60 minutos.',
    ejercicios: [
      'Medir objetos con la regla en cm (8 min).',
      'Leer cuántos mL trae una botella o un frasco (6 min).',
      'Contar un minuto en silencio con el reloj (6 min).',
    ],
    juego: '«Un minuto exacto»: todos cierran los ojos y se paran cuando creen que pasó un minuto.',
    evaluacion: {
      hacer1: { que: 'Mide en centímetros con la regla', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Elige la unidad adecuada', medicion: 'niveles' },
      ser: { que: 'Respeta el silencio en el juego', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mido cosas pequeñas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Mide con la regla.'],
          columnas: ['Objeto', 'Centímetros'],
          filas: [
            ['Mi lápiz', ''],
            ['Mi borrador', ''],
            ['Mi cuaderno', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Completa.'],
          rotulos: ['1 m = ___ cm', '1 L = ___ mL', '1 hora = ___ minutos'],
        },
      ],
      bitacora: 'Algo que dura un minuto: ________',
    },
    clave: ['Las medidas dependen de cada objeto.', '100 · 1.000 · 60'],
  },
  {
    id: 'ma2-ordinales',
    tema: /ordinal/i,
    titulo: 'Los números ordinales hasta el vigésimo',
    reto: '¿En qué lugar llegó el corredor número 13?',
    calentamiento: 'Fila del curso: cada uno dice su lugar.',
    explicacion:
      'Los ordinales dicen el lugar: primero, segundo… décimo, undécimo, duodécimo, decimotercero… vigésimo (20.°). Se abrevian con el número y un circulito: 13.°.',
    ejercicios: [
      'Fila del curso diciendo su ordinal (6 min).',
      'Escribir ordinales con letras y abreviatura (8 min).',
      'Leer el calendario: el decimoquinto día (6 min).',
    ],
    juego: '«La carrera de 20»: los estudiantes llegan a la meta y el curso dice su ordinal.',
    evaluacion: {
      hacer1: { que: 'Escribe ordinales hasta el 20.°', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Usa ordinales en situaciones reales', medicion: 'niveles' },
      ser: { que: 'Acepta su lugar en la carrera', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Los lugares',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe con letras.'],
          rotulos: ['10.°', '12.°', '15.°', '20.°'],
        },
      ],
      bitacora: 'Hoy en la fila fui el: ________',
    },
    clave: ['Décimo · duodécimo · decimoquinto · vigésimo'],
  },
  {
    id: 'ma2-romanos',
    tema: /romano/i,
    titulo: 'Los números romanos hasta el 50',
    reto: '¿Qué siglo dice XXI?',
    calentamiento: 'Repasar I, V y X con palitos.',
    explicacion:
      'Signos: I = 1, V = 5, X = 10, L = 50. Un signo a la derecha suma (XV = 15); a la izquierda resta (XL = 40). No se repite más de tres veces: 30 = XXX.',
    ejercicios: [
      'Escribir en romanos los números del 10 al 50 de 5 en 5 (7 min).',
      'Pasar romanos a números (7 min).',
      'Leer siglos y capítulos (6 min).',
    ],
    juego: '«Romanos con palitos»: cada pareja arma con palitos el número dictado.',
    evaluacion: {
      hacer1: { que: 'Escribe romanos hasta L', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Lee números romanos', medicion: 'niveles' },
      ser: { que: 'Comparte sus palitos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Romanos hasta el 50',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe en romanos.'],
          columnas: ['Número', 'Romano'],
          filas: [
            ['15', ''],
            ['24', ''],
            ['40', ''],
            ['50', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['¿Qué número es?'],
          rotulos: ['XXXVI =', 'XLIX ='],
        },
      ],
      bitacora: 'Mi edad en romanos: ________',
    },
    clave: ['XV · XXIV · XL · L', '36 · 49'],
  },
  {
    id: 'ma2-multiplicacion',
    tema: /multiplic/i,
    titulo: 'La multiplicación: sumas repetidas',
    reto: 'Hay 4 mesas con 3 niños en cada una. ¿Cuántos niños son?',
    calentamiento: 'Contar de 2 en 2, de 5 en 5 y de 10 en 10.',
    explicacion:
      'Multiplicar es sumar varias veces lo mismo: 3 + 3 + 3 + 3 = 4 × 3 = 12. El signo × se lee «por». Las tablas del 2, 5 y 10 se aprenden contando de tanto en tanto.',
    ejercicios: [
      'Armar grupos iguales con tapas y escribir la multiplicación (7 min).',
      'Pasar sumas repetidas a multiplicación (7 min).',
      'Tablas del 2, 5 y 10 cantadas (6 min).',
    ],
    juego:
      '«Grupos iguales»: el maestro dice «grupos de 3» y el curso cuenta cuántos son en total.',
    evaluacion: {
      hacer1: { que: 'Resuelve multiplicaciones con grupos', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Pasa sumas repetidas a multiplicación', medicion: 'niveles' },
      ser: { que: 'Participa en los grupos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Grupos iguales',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe como multiplicación y resuelve.'],
          columnas: ['Suma', 'Multiplicación', 'Resultado'],
          filas: [
            ['3 + 3 + 3 + 3', '', ''],
            ['5 + 5 + 5', '', ''],
            ['2 + 2 + 2 + 2 + 2', '', ''],
          ],
        },
      ],
      bitacora: 'La tabla que ya sé: ________',
    },
    clave: ['4 × 3 = 12 · 3 × 5 = 15 · 5 × 2 = 10'],
  },
  {
    id: 'ma2-division',
    tema: /divisi/i,
    titulo: 'La división: repartir en partes iguales',
    reto: 'Tengo 12 galletas para 3 amigos. ¿Cuántas le doy a cada uno?',
    calentamiento: 'Repartir tapas entre dos compañeros por turnos.',
    explicacion:
      'Dividir es repartir en partes iguales: 12 ÷ 3 = 4. El signo ÷ se lee «entre». Se comprueba con la multiplicación: 3 × 4 = 12.',
    ejercicios: [
      'Repartir tapas en platos de papel (8 min).',
      'Escribir la división de cada reparto (6 min).',
      'Comprobar con la multiplicación (6 min).',
    ],
    juego: '«El reparto justo»: cada grupo reparte semillas y otro grupo revisa si es justo.',
    evaluacion: {
      hacer1: { que: 'Reparte en partes iguales', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Escribe la división del reparto', medicion: 'niveles' },
      ser: { que: 'Reparte con justicia', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Repartimos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Resuelve.'],
          columnas: ['División', 'Resultado'],
          filas: [
            ['12 ÷ 3', ''],
            ['10 ÷ 2', ''],
            ['20 ÷ 5', ''],
          ],
        },
      ],
      bitacora: 'Dividir es: ________',
    },
    clave: ['4 · 5 · 4'],
  },
  {
    id: 'ma2-datos',
    tema: /registro de datos|gr[aá]fico|pictograma|tablas de frecuencia/i,
    titulo: 'Registro datos en pictogramas y barras',
    reto: '¿Qué mascota tienen más familias del curso?',
    calentamiento: 'Contar con palitos de 5 en 5.',
    explicacion:
      'Para registrar datos se pregunta, se anota en una tabla con palitos y se dibuja: en el pictograma, un dibujo por cada uno; en el gráfico de barras, un cuadrito pintado por cada uno.',
    ejercicios: [
      'Encuesta de mascotas con palitos (6 min).',
      'Pictograma de las mascotas (7 min).',
      'Gráfico de barras con los mismos datos (7 min).',
    ],
    juego: '«Barras vivas»: el curso se forma en filas según su mascota.',
    evaluacion: {
      hacer1: { que: 'Registra datos en una tabla', medicion: 'cotejo' },
      hacer2: { que: 'Lee un pictograma o una barra', medicion: 'conteo', meta: 3 },
      ser: { que: 'Respeta las respuestas de todos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Las mascotas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Anota cuántos tienen cada mascota.'],
          columnas: ['Mascota', 'Palitos', 'Total'],
          filas: [
            ['Perro', '', ''],
            ['Gato', '', ''],
            ['Gallina', '', ''],
            ['Ninguna', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Responde.'],
          rotulos: ['La mascota con más votos:'],
        },
      ],
      bitacora: 'Mi mascota o la que quisiera: ________',
    },
    clave: ['Depende de las respuestas del curso.', 'La de más palitos.'],
  },
]

const G3 = [
  {
    id: 'ma3-numeros-10000',
    tema: /^n[uú]meros naturales($| de cinco)|n[uú]meros de cinco d[ií]gitos/i,
    titulo: 'Números hasta el 10.000',
    reto: '¿Cuánto cuesta una bicicleta? ¿Cómo se lee ese número?',
    calentamiento: 'Contar de 1.000 en 1.000 hasta 10.000.',
    explicacion:
      'Diez centenas forman una unidad de mil (1.000). Los números hasta 9.999 tienen UM, C, D y U: 4.725 son 4 UM, 7 C, 2 D y 5 U. Se escribe un punto para separar los miles.',
    ejercicios: [
      'Armar números con billetes de juguete de 1.000, 100, 10 y 1 (7 min).',
      'Leer y escribir números dictados (7 min).',
      'Comparar y ordenar números de cuatro cifras (6 min).',
    ],
    juego: '«Precios del mercado»: cada grupo ordena de menor a mayor los precios de una lista.',
    evaluacion: {
      hacer1: { que: 'Escribe números de cuatro cifras', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Ordena números de cuatro cifras', medicion: 'niveles' },
      ser: { que: 'Cuida los billetes de juguete', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Miles',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Número', 'UM', 'C', 'D', 'U'],
          filas: [
            ['4.725', '', '', '', ''],
            ['3.060', '', '', '', ''],
            ['8.409', '', '', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Ordena de menor a mayor: 4.725, 3.060, 8.409, 3.600.'],
          rotulos: ['Ordenados:'],
        },
      ],
      bitacora: 'Un número de cuatro cifras que vi: ________',
    },
    clave: [
      '4.725: 4, 7, 2, 5 · 3.060: 3, 0, 6, 0 · 8.409: 8, 4, 0, 9',
      '3.060, 3.600, 4.725, 8.409',
    ],
  },
  {
    id: 'ma3-suma-resta',
    tema: /adici[oó]n y sustracci/i,
    titulo: 'Sumo y resto números de cuatro cifras',
    reto: 'Una familia ahorró Bs 2.350 y gastó Bs 1.475. ¿Cuánto le queda?',
    calentamiento: 'Sumar y restar centenas y millares exactos.',
    explicacion:
      'En columna, de derecha a izquierda: en la suma se lleva cuando una columna pasa de 9; en la resta se pide prestado a la columna de la izquierda. La resta se comprueba con la suma.',
    ejercicios: [
      'Dos sumas llevando en la pizarra (7 min).',
      'Dos restas con préstamo (7 min).',
      'Problema del ahorro (6 min).',
    ],
    juego: '«La alcancía»: cada grupo ahorra y gasta según tarjetas y calcula su saldo.',
    evaluacion: {
      hacer1: { que: 'Suma y resta números de cuatro cifras', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Comprueba la resta con la suma', medicion: 'niveles' },
      ser: { que: 'Revisa su trabajo antes de entregar', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La alcancía',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Resuelve en tu cuaderno.'],
          columnas: ['Operación', 'Resultado'],
          filas: [
            ['2.348 + 1.575', ''],
            ['4.609 + 2.394', ''],
            ['2.350 - 1.475', ''],
            ['7.000 - 3.256', ''],
          ],
        },
      ],
      bitacora: 'Para comprobar una resta yo: ________',
    },
    clave: ['3.923 · 7.003 · 875 · 3.744'],
  },
  {
    id: 'ma3-patrones',
    tema: /patr[oó]n|secuencia/i,
    titulo: 'Secuencias y patrones numéricos en tablas',
    reto: 'Si cada semana ahorro Bs 25, ¿cuánto tengo en la semana 6?',
    calentamiento: 'Contar de 25 en 25 hasta 200.',
    explicacion:
      'En una tabla de dos columnas se ve el patrón: semana 1, Bs 25; semana 2, Bs 50… cada vez se suman 25. Se descubre la regla y se continúa la tabla.',
    ejercicios: [
      'Completar tablas de ahorro y de precios (8 min).',
      'Descubrir la regla de una secuencia (6 min).',
      'Inventar una tabla con su regla (6 min).',
    ],
    juego: '«Adivina mi regla»: un estudiante dice tres números y el curso descubre la regla.',
    evaluacion: {
      hacer1: { que: 'Completa tablas con un patrón', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Explica la regla del patrón', medicion: 'niveles' },
      ser: { que: 'Escucha las reglas de los demás', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi ahorro',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Cada semana ahorro Bs 25.', 'Completa la tabla.'],
          columnas: ['Semana', 'Ahorro (Bs)'],
          filas: [
            ['1', '25'],
            ['2', '50'],
            ['3', ''],
            ['4', ''],
            ['6', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Completa: 120, 240, 360, ___, ___'],
          rotulos: ['La regla es:'],
        },
      ],
      bitacora: 'Un patrón que veo en mi casa: ________',
    },
    clave: ['75 · 100 · 150', '480, 600. La regla es sumar 120.'],
  },
  {
    id: 'ma3-angulos',
    tema: /^(?!.*clasificaci[oó]n de los)(.*[^a-z])?[aá]ngulo/i,
    titulo: 'El ángulo y sus partes',
    reto: '¿Qué forman las agujas del reloj a las 3 en punto?',
    calentamiento: 'Abrir y cerrar los brazos como un abanico.',
    explicacion:
      'Un ángulo es la abertura entre dos líneas que salen de un mismo punto. Partes: el vértice (el punto) y los lados (las líneas). Cuanto más abiertos los lados, más grande el ángulo. Se mide en grados con el transportador.',
    ejercicios: [
      'Formar ángulos con palitos y un clavito (7 min).',
      'Marcar vértice y lados en dibujos (6 min).',
      'Ordenar ángulos del más cerrado al más abierto (7 min).',
    ],
    juego:
      '«El reloj humano»: dos estudiantes son agujas y el curso dice si el ángulo crece o decrece.',
    evaluacion: {
      hacer1: { que: 'Señala vértice y lados', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Compara ángulos', medicion: 'niveles' },
      ser: { que: 'Usa con cuidado los materiales', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Ángulos',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja un ángulo y marca su vértice y sus lados.'],
          cuadros: ['Mi ángulo'],
        },
        {
          tipo: 'vf',
          instrucciones: ['Marca V si es verdad y F si es falso.'],
          frases: [
            'El vértice es el punto donde se juntan los lados.',
            'Un ángulo más abierto es más pequeño.',
          ],
        },
      ],
      bitacora: 'Un ángulo en mi casa: ________',
    },
    clave: ['El ángulo con vértice y lados marcados.', 'a) V   b) F, es más grande'],
  },
  {
    id: 'ma3-clasificacion-angulos',
    tema: /clasificaci[oó]n (de los [aá]ngulos|y medici)/i,
    titulo: 'Ángulos agudos, rectos y obtusos',
    reto: '¿La esquina de tu cuaderno es un ángulo recto?',
    calentamiento: 'Hacer una escuadra doblando una hoja dos veces.',
    explicacion:
      'El ángulo recto mide 90°, como la esquina de una hoja. El agudo es más cerrado (menos de 90°) y el obtuso más abierto (más de 90°). Se comparan con la escuadra de papel.',
    ejercicios: [
      'Buscar ángulos rectos en el aula con la escuadra de papel (7 min).',
      'Clasificar ángulos dibujados (7 min).',
      'Medir con el transportador ángulos de 30°, 90° y 120° (6 min).',
    ],
    juego:
      '«Ángulos con el cuerpo»: el maestro dice agudo, recto u obtuso y el curso lo hace con los brazos.',
    evaluacion: {
      hacer1: { que: 'Clasifica ángulos', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Mide con el transportador', medicion: 'niveles' },
      ser: { que: 'Comparte el transportador', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Clases de ángulos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe agudo, recto u obtuso.'],
          columnas: ['Ángulo', 'Clase'],
          filas: [
            ['30°', ''],
            ['90°', ''],
            ['120°', ''],
            ['60°', ''],
          ],
        },
      ],
      bitacora: 'Un ángulo recto de mi casa: ________',
    },
    clave: ['Agudo · recto · obtuso · agudo'],
  },
  {
    id: 'ma3-circulo',
    tema: /c[ií]rculo|circunferencia/i,
    titulo: 'Círculo y circunferencia: radio y diámetro',
    reto: '¿Cómo dibujamos un círculo grande en el patio sin compás?',
    calentamiento: 'Formar una ronda y ver que todos están a la misma distancia del centro.',
    explicacion:
      'La circunferencia es la línea redonda; el círculo es todo lo de adentro. El centro está en el medio. El radio va del centro a la circunferencia; el diámetro la cruza pasando por el centro y mide dos radios.',
    ejercicios: [
      'Trazar una circunferencia en el patio con una cuerda y una tiza (7 min).',
      'Trazar circunferencias con compás o con un hilo y un lápiz (7 min).',
      'Medir radio y diámetro (6 min).',
    ],
    juego:
      '«La ronda»: el curso forma un círculo; un estudiante en el centro mide el radio con pasos.',
    evaluacion: {
      hacer1: { que: 'Traza una circunferencia', medicion: 'niveles' },
      hacer2: { que: 'Mide radio y diámetro', medicion: 'conteo', meta: 2 },
      ser: { que: 'Trabaja en equipo en el patio', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Redondo',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Traza una circunferencia.', 'Marca el centro, un radio y un diámetro.'],
          cuadros: ['Mi circunferencia'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Si el radio mide 4 cm, ¿cuánto mide el diámetro?'],
          rotulos: ['Respuesta:'],
        },
      ],
      bitacora: 'Algo redondo de mi casa: ________',
    },
    clave: ['La circunferencia con centro, radio y diámetro marcados.', 'El diámetro mide 8 cm.'],
  },
  {
    id: 'ma3-perimetro',
    tema: /per[ií]metro/i,
    titulo: 'El perímetro: el contorno de una figura',
    reto: '¿Cuántos metros de alambre se necesitan para cercar la huerta?',
    calentamiento: 'Caminar por el borde del aula contando pasos.',
    explicacion:
      'El perímetro es la medida del contorno: se suman todos los lados. Un rectángulo de 5 m por 3 m tiene 5 + 3 + 5 + 3 = 16 m de perímetro.',
    ejercicios: [
      'Medir el contorno del pupitre con la regla (7 min).',
      'Calcular perímetros de figuras dibujadas (7 min).',
      'El problema de la huerta (6 min).',
    ],
    juego: '«Cerquemos»: cada grupo rodea un espacio con una cuerda y mide su perímetro.',
    evaluacion: {
      hacer1: { que: 'Calcula perímetros sumando lados', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Mide el contorno de objetos', medicion: 'niveles' },
      ser: { que: 'Trabaja en equipo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La huerta',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Calcula el perímetro.'],
          columnas: ['Figura', 'Lados', 'Perímetro'],
          filas: [
            ['Rectángulo', '5 m y 3 m', ''],
            ['Cuadrado', '4 cm', ''],
            ['Triángulo', '6, 5 y 4 cm', ''],
          ],
        },
      ],
      bitacora: 'El perímetro de mi cuarto es más o menos: ________',
    },
    clave: ['16 m · 16 cm · 15 cm'],
  },
  {
    id: 'ma3-area',
    tema: /[aá]reas?\b/i,
    titulo: 'El área: cuántos cuadritos caben',
    reto: '¿Cuántas baldosas cubren el piso del aula?',
    calentamiento: 'Contar cuadritos de figuras pintadas en papel cuadriculado.',
    explicacion:
      'El área es lo que ocupa una figura por dentro. Se mide contando cuántos cuadraditos iguales caben. En un rectángulo se cuentan filas por columnas: 4 filas de 3 son 12 cuadraditos.',
    ejercicios: [
      'Pintar figuras en papel cuadriculado y contar su área (8 min).',
      'Dos figuras con el mismo perímetro y distinta área (6 min).',
      'Cubrir el pupitre con hojas y contar (6 min).',
    ],
    juego: '«Baldosas»: cada grupo cubre una figura con cuadrados de papel.',
    evaluacion: {
      hacer1: { que: 'Calcula el área contando cuadraditos', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Distingue área y perímetro', medicion: 'niveles' },
      ser: { que: 'Cuida el material del grupo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Cuadritos',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja en cuadritos un rectángulo de 4 por 3.', 'Cuenta su área.'],
          cuadros: ['Mi rectángulo'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Responde.'],
          rotulos: ['Área del rectángulo de 4 por 3:', 'Área de un cuadrado de 5 por 5:'],
        },
      ],
      bitacora: 'El área es diferente del perímetro porque: ________',
    },
    clave: ['El rectángulo de 4 por 3 cuadritos.', '12 cuadritos · 25 cuadritos'],
  },
  {
    id: 'ma3-multiplicacion',
    tema: /multiplic/i,
    titulo: 'Multiplico por una cifra',
    reto: 'Una caja tiene 24 huevos. ¿Cuántos hay en 6 cajas?',
    calentamiento: 'Tablas del 6 al 9 cantadas.',
    explicacion:
      'Para multiplicar 24 × 6 se multiplica primero las unidades (4 × 6 = 24, escribo 4 y llevo 2) y luego las decenas (2 × 6 = 12, más 2 que llevo, 14): 144. Las tablas se practican cada día.',
    ejercicios: [
      'Multiplicaciones sin llevar (6 min).',
      'Multiplicaciones llevando (8 min).',
      'Problemas de cajas y paquetes (6 min).',
    ],
    juego: '«Tablas al dado»: cada pareja lanza dos dados y multiplica los números.',
    evaluacion: {
      hacer1: { que: 'Multiplica por una cifra llevando', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Usa la tabla de multiplicar', medicion: 'niveles' },
      ser: { que: 'Juega limpio con los dados', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Cajas de huevos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Resuelve en tu cuaderno.'],
          columnas: ['Multiplicación', 'Resultado'],
          filas: [
            ['24 × 6', ''],
            ['135 × 4', ''],
            ['208 × 3', ''],
          ],
        },
      ],
      bitacora: 'La tabla que más me cuesta: ________',
    },
    clave: ['144 · 540 · 624'],
  },
  {
    id: 'ma3-division',
    tema: /divisi/i,
    titulo: 'Divido entre una cifra',
    reto: 'Si repartimos 96 hojas entre 4 grupos, ¿cuántas le tocan a cada uno?',
    calentamiento: 'Divisiones de las tablas: 24 ÷ 6, 35 ÷ 5.',
    explicacion:
      'Se reparte de izquierda a derecha: 96 ÷ 4, primero 9 entre 4 da 2 y sobra 1; se baja el 6 y queda 16, que entre 4 da 4. Cociente 24. Se comprueba: 24 × 4 = 96.',
    ejercicios: [
      'Repartir con billetes de juguete (7 min).',
      'Divisiones exactas paso a paso (7 min).',
      'Divisiones con residuo (6 min).',
    ],
    juego: '«Reparto justo»: cada grupo reparte semillas y anota el residuo.',
    evaluacion: {
      hacer1: { que: 'Divide entre una cifra', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Comprueba con la multiplicación', medicion: 'niveles' },
      ser: { que: 'Reparte con justicia', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Repartos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Resuelve.'],
          columnas: ['División', 'Cociente', 'Residuo'],
          filas: [
            ['96 ÷ 4', '', ''],
            ['85 ÷ 5', '', ''],
            ['47 ÷ 3', '', ''],
          ],
        },
      ],
      bitacora: 'El residuo es: ________',
    },
    clave: ['24, residuo 0 · 17, residuo 0 · 15, residuo 2'],
  },
  {
    id: 'ma3-combinadas',
    tema: /combinad|cuatro operaciones/i,
    titulo: 'Operaciones combinadas',
    reto: 'Compro 3 cuadernos de Bs 5 y un lápiz de Bs 2. ¿Cuánto pago?',
    calentamiento: 'Cálculo mental de las cuatro operaciones.',
    explicacion:
      'Cuando hay varias operaciones, primero se hacen las multiplicaciones y divisiones, después sumas y restas. Si hay paréntesis, se resuelven primero: 3 × 5 + 2 = 17; (8 - 2) × 3 = 18.',
    ejercicios: [
      'Resolver paso a paso, subrayando lo que va primero (8 min).',
      'Problemas de compras (7 min).',
      'Comparar resultados con y sin paréntesis (5 min).',
    ],
    juego: '«La tiendita»: cada pareja arma una compra y la otra escribe la operación combinada.',
    evaluacion: {
      hacer1: { que: 'Resuelve operaciones combinadas', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Explica el orden de las operaciones', medicion: 'niveles' },
      ser: { que: 'Ayuda a su pareja sin darle la respuesta', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Compras',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Resuelve en orden.'],
          columnas: ['Operación', 'Resultado'],
          filas: [
            ['3 × 5 + 2', ''],
            ['(8 - 2) × 3', ''],
            ['20 - 12 ÷ 4', ''],
          ],
        },
      ],
      bitacora: 'Primero hago las: ________',
    },
    clave: ['17 · 18 · 17'],
  },
  {
    id: 'ma3-medidas',
    tema: /m[uú]ltiplos y subm|medida/i,
    titulo: 'Múltiplos y submúltiplos del metro, el litro y el gramo',
    reto: '¿Cuántos metros hay de tu casa a la escuela?',
    calentamiento: 'Recordar: 1 m = 100 cm.',
    explicacion:
      'Para distancias largas se usa el kilómetro: 1 km = 1.000 m. Para cosas pequeñas el centímetro y el milímetro. Para pesar, el kilogramo (1 kg = 1.000 g); para líquidos, el litro (1 L = 1.000 mL).',
    ejercicios: [
      'Elegir la unidad para medir cada cosa (6 min).',
      'Conversiones sencillas: km a m, kg a g (8 min).',
      'Leer etiquetas de productos (6 min).',
    ],
    juego: '«¿Con qué lo mido?»: el maestro nombra algo y el curso dice km, m, cm, kg, g, L o mL.',
    evaluacion: {
      hacer1: { que: 'Convierte medidas sencillas', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Elige la unidad adecuada', medicion: 'niveles' },
      ser: { que: 'Trae etiquetas de su casa', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Unidades de medida',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa.'],
          rotulos: ['2 km = ___ m', '3 kg = ___ g', '4 L = ___ mL', '5 m = ___ cm'],
        },
        {
          tipo: 'tabla',
          instrucciones: ['¿Con qué unidad lo mides?'],
          columnas: ['Cosa', 'Unidad'],
          filas: [
            ['El camino a La Paz', ''],
            ['Un lápiz', ''],
            ['Un balde de agua', ''],
          ],
        },
      ],
      bitacora: 'Una etiqueta de mi casa dice: ________',
    },
    clave: ['2.000 · 3.000 · 4.000 · 500', 'km · cm · L'],
  },
  {
    id: 'ma3-fracciones',
    tema: /fracci/i,
    titulo: 'Fracciones: leo, escribo y comparo',
    reto: '¿Qué es más: un medio o un cuarto de torta?',
    calentamiento: 'Doblar tiras de papel en 2, 3, 4 y 8 partes.',
    explicacion:
      'Una fracción tiene numerador (las partes que tomo) y denominador (en cuántas partes iguales está el entero). Entre fracciones con el mismo numerador, es mayor la de denominador menor: 1/2 es más que 1/4.',
    ejercicios: [
      'Leer y escribir fracciones con tiras (7 min).',
      'Comparar fracciones con tiras (7 min).',
      'Fracción de un grupo: 1/3 de 12 caramelos (6 min).',
    ],
    juego: '«La torta del curso»: círculos de papel en partes; los grupos comparan sus pedazos.',
    evaluacion: {
      hacer1: { que: 'Lee y escribe fracciones', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Compara fracciones', medicion: 'niveles' },
      ser: { que: 'Comparte las tiras con su grupo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Pedazos de torta',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja y pinta.'],
          cuadros: ['1/2', '1/4', '3/8'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe mayor o menor.'],
          rotulos: ['1/2 es ___ que 1/4', '1/3 es ___ que 1/2', '1/3 de 12 es ___'],
        },
      ],
      bitacora: 'Prefiero un pedazo de 1/2 o de 1/4 porque: ________',
    },
    clave: [
      'Cada figura en partes iguales con las pintadas que dice el numerador.',
      'mayor · menor · 4',
    ],
  },
  {
    id: 'ma3-graficos',
    tema: /gr[aá]fico|doble entrada|organizaci|encuestas/i,
    titulo: 'Tablas de doble entrada, barras y líneas',
    reto: '¿Cuántos niños y niñas del curso prefieren fútbol?',
    calentamiento: 'Leer una tabla de la pizarra.',
    explicacion:
      'Una tabla de doble entrada cruza dos datos: deporte favorito y si es niño o niña. Con ella se dibuja un gráfico de barras. El gráfico de líneas muestra cómo cambia algo con el tiempo, como las lluvias de cada mes.',
    ejercicios: [
      'Encuesta del deporte favorito por niñas y niños (6 min).',
      'Completar la tabla de doble entrada (7 min).',
      'Dibujar el gráfico de barras o de líneas (7 min).',
    ],
    juego: '«¿Qué dice la tabla?»: los grupos se hacen preguntas sobre su tabla.',
    evaluacion: {
      hacer1: { que: 'Completa una tabla de doble entrada', medicion: 'cotejo' },
      hacer2: { que: 'Dibuja y lee un gráfico', medicion: 'niveles' },
      ser: { que: 'Respeta las preferencias de todos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Deportes del curso',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Anota cuántos prefieren cada deporte.'],
          columnas: ['Deporte', 'Niñas', 'Niños', 'Total'],
          filas: [
            ['Fútbol', '', '', ''],
            ['Vóley', '', '', ''],
            ['Básquet', '', '', ''],
          ],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja el gráfico de barras del total.'],
          cuadros: ['Mi gráfico'],
        },
      ],
      bitacora: 'Lo que descubrí con la tabla: ________',
    },
    clave: [
      'La tabla depende del curso; el total es niñas + niños.',
      'Una barra por deporte, alta según el total.',
    ],
  },
]

// «Meses» de 4 en el orden del año (ver GUIAS_POR_MES en index.js): números y
// suma; resta y geometría; multiplicación y división; medidas y romanos;
// fracciones; decimales y gráficos.
// Temas que completan los 12 por trimestre (27-12-2026): los que ninguna guía
// cubría. Los que ya tenían una guía que les calza sólo sumaron su título a la
// expresión de esa guía.
const X1 = [
  {
    id: 'ma1-clasificacion',
    tema: /clasificaci[oó]n y seriaci/i,
    titulo: 'Clasifico y ordeno objetos',
    reto: '¿Cómo ordenarías estas tapitas?',
    calentamiento: 'Vaciar una bolsa de tapitas, botones o semillas sobre la mesa.',
    explicacion:
      'Clasificar es juntar los objetos que se parecen en algo: color, forma o tamaño. Seriar es ordenarlos siguiendo una regla: del más pequeño al más grande, del más corto al más largo. Siempre decimos qué regla usamos.',
    ejercicios: [
      'Clasificar tapitas por color (6 min).',
      'Clasificar las mismas tapitas por tamaño (7 min).',
      'Ordenar 5 palitos del más corto al más largo (7 min).',
    ],
    juego:
      '«¿Cuál es mi regla?»: un grupo forma un montón con una regla secreta y los demás adivinan.',
    evaluacion: {
      hacer1: { que: 'Clasifica objetos con un criterio', medicion: 'cotejo' },
      hacer2: { que: 'Ordena objetos por tamaño', medicion: 'conteo', meta: 5 },
      ser: { que: 'Comparte los materiales', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Clasifico y ordeno',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja tus objetos en dos grupos.'],
          cuadros: ['Grupo 1', 'Grupo 2'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Ordena del 1 al 4, del más pequeño al más grande.'],
          rotulos: ['___ elefante', '___ hormiga', '___ perro', '___ gato'],
        },
      ],
      bitacora: 'Cómo ordené mis juguetes en casa: ________',
    },
    clave: ['Grupos con un criterio claro.', '4 · 1 · 3 · 2'],
  },
  {
    id: 'ma1-patrones',
    tema: /patrones y secuencias/i,
    titulo: 'Patrones y secuencias',
    reto: '¿Qué sigue: rojo, azul, rojo, azul...?',
    calentamiento: 'Hacer con palmas y pisotones un ritmo: palma, palma, pie.',
    explicacion:
      'Un patrón es algo que se repite siempre igual. Si descubrimos qué se repite, podemos decir qué sigue. Hay patrones de colores, de formas, de sonidos y de números (2, 4, 6...).',
    ejercicios: [
      'Continuar patrones de colores con tapitas (7 min).',
      'Crear un patrón propio (6 min).',
      'Completar patrones de números (7 min).',
    ],
    juego:
      '«El tren de colores»: los niños forman una fila según el patrón de su polera y el curso dice quién sigue.',
    evaluacion: {
      hacer1: { que: 'Continúa un patrón', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Crea un patrón propio', medicion: 'cotejo' },
      ser: { que: 'Espera su turno en el juego', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Patrones',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa el patrón.'],
          rotulos: ['O X O X ___ ___', '1, 2, 1, 2, ___, ___', '2, 4, 6, ___, ___'],
        },
      ],
      bitacora: 'Un patrón que vi en mi casa: ________',
    },
    clave: ['O X · 1, 2 · 8, 10'],
  },
  {
    id: 'ma1-dinero',
    tema: /problemas con dinero en situaciones/i,
    titulo: 'El dinero en la vida diaria',
    reto: '¿Cuántas monedas de un boliviano necesitas para comprar un pan de Bs 2?',
    calentamiento: 'Mostrar monedas de 10 y 50 centavos, 1, 2 y 5 bolivianos.',
    explicacion:
      'En Bolivia usamos el boliviano (Bs). Hay monedas de 10, 20 y 50 centavos y de 1, 2 y 5 bolivianos, y billetes de 10, 20, 50, 100 y 200. Con el dinero compramos; si pagamos de más nos dan cambio.',
    ejercicios: [
      'Reconocer monedas y billetes (6 min).',
      'Pagar exacto en la tiendita (8 min).',
      'Calcular el cambio (6 min).',
    ],
    juego: '«La tiendita»: un niño vende y otro compra con monedas de papel; luego cambian de rol.',
    evaluacion: {
      hacer1: { que: 'Reconoce monedas y billetes', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Resuelve compras sencillas', medicion: 'conteo', meta: 4 },
      ser: { que: 'Es honesto al dar el cambio', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La tiendita',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['¿Cuánto pagas?'],
          columnas: ['Compro', 'Pago'],
          filas: [
            ['Un pan y un dulce (Bs 1 + Bs 1)', ''],
            ['Dos jugos (Bs 2 + Bs 2)', ''],
            ['Un cuaderno (Bs 5) con Bs 10, cambio', ''],
          ],
        },
      ],
      bitacora: 'Algo que compró mi familia y cuánto costó: ________',
    },
    clave: ['Bs 2 · Bs 4 · Bs 5'],
  },
]

const X2 = [
  {
    id: 'ma2-pares',
    tema: /pares e impares/i,
    titulo: 'Números pares e impares',
    reto: '¿Puedes repartir 7 caramelos entre 2 sin que sobre?',
    calentamiento: 'Formar parejas en el curso: ¿sobra alguien?',
    explicacion:
      'Un número es par si se puede repartir en dos grupos iguales sin que sobre nada: 2, 4, 6, 8, 10. Es impar si sobra uno: 1, 3, 5, 7, 9. Los pares terminan en 0, 2, 4, 6 u 8.',
    ejercicios: [
      'Repartir fichas en parejas y anotar (7 min).',
      'Pintar pares e impares en una tabla del 1 al 50 (7 min).',
      'Decir si un número grande es par (6 min).',
    ],
    juego:
      '«Parejas»: el maestro dice un número, los niños se agrupan en parejas y ven si sobra alguien.',
    evaluacion: {
      hacer1: { que: 'Distingue pares e impares', medicion: 'conteo', meta: 10 },
      hacer2: { que: 'Explica cómo lo sabe', medicion: 'niveles' },
      ser: { que: 'Trabaja en pareja con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Pares e impares',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Marca con X.'],
          columnas: ['Número', 'Par', 'Impar'],
          filas: [
            ['14', '', ''],
            ['27', '', ''],
            ['30', '', ''],
            ['45', '', ''],
          ],
        },
      ],
      bitacora: 'Cuántas personas hay en mi casa y si es par: ________',
    },
    clave: ['par · impar · par · impar'],
  },
  {
    id: 'ma2-dinero',
    tema: /sistema monetario/i,
    titulo: 'El sistema monetario boliviano',
    reto: '¿Cuántas monedas de Bs 1 hay en un billete de Bs 10?',
    calentamiento: 'Mostrar monedas y billetes de papel y ordenarlos de menor a mayor.',
    explicacion:
      'El boliviano (Bs) se divide en 100 centavos. Hay monedas de 10, 20 y 50 centavos y de 1, 2 y 5 bolivianos; billetes de 10, 20, 50, 100 y 200 bolivianos. Podemos formar una misma cantidad de varias maneras: Bs 10 = 2 de Bs 5 = 5 de Bs 2.',
    ejercicios: [
      'Formar Bs 10 de tres maneras (7 min).',
      'Sumar precios en la tiendita (7 min).',
      'Calcular el cambio (6 min).',
    ],
    juego: '«Mercadito»: los grupos tienen Bs 20 de papel para comprar y anotan lo que gastan.',
    evaluacion: {
      hacer1: { que: 'Forma cantidades con monedas y billetes', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Calcula el cambio', medicion: 'conteo', meta: 3 },
      ser: { que: 'Cuida su dinero y es honesto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi dinero',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Calcula.'],
          columnas: ['Compro', 'Pago con', 'Cambio'],
          filas: [
            ['Bs 7', 'Bs 10', ''],
            ['Bs 15', 'Bs 20', ''],
            ['Bs 32', 'Bs 50', ''],
          ],
        },
      ],
      bitacora: 'Cómo ahorro mi dinero: ________',
    },
    clave: ['Bs 3 · Bs 5 · Bs 18'],
  },
]

const X3 = [
  {
    id: 'ma3-cuerpos',
    tema: /cuerpos geom[eé]tricos/i,
    titulo: 'Los cuerpos geométricos y sus elementos',
    reto: '¿Qué forma tiene una lata de leche?',
    calentamiento: 'Mostrar una caja, una lata, una pelota y un cono de helado.',
    explicacion:
      'Los cuerpos geométricos ocupan espacio: cubo, prisma, pirámide, cilindro, cono y esfera. Sus elementos son las caras (superficies planas), las aristas (donde se juntan dos caras) y los vértices (las puntas). Los cuerpos redondos, como la esfera, ruedan.',
    ejercicios: [
      'Clasificar objetos por su forma (6 min).',
      'Contar caras, aristas y vértices de un cubo (8 min).',
      'Armar un cubo con un desarrollo de papel (6 min).',
    ],
    juego: '«¿Rueda o no rueda?»: los grupos prueban objetos y los clasifican.',
    evaluacion: {
      hacer1: { que: 'Nombra cuerpos geométricos', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Cuenta caras, aristas y vértices', medicion: 'conteo', meta: 3 },
      ser: { que: 'Trabaja con orden en el grupo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Cuerpos geométricos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Cuerpo', 'Caras', 'Aristas', 'Vértices'],
          filas: [
            ['Cubo', '', '', ''],
            ['Prisma triangular', '', '', ''],
            ['Pirámide cuadrada', '', '', ''],
          ],
        },
      ],
      bitacora: 'Un objeto de mi casa con forma de cilindro: ________',
    },
    clave: ['6, 12, 8 · 5, 9, 6 · 5, 8, 5'],
  },
  {
    id: 'ma3-dinero',
    tema: /problemas con dinero y presupuesto/i,
    titulo: 'El dinero y el presupuesto familiar',
    reto: '¿Alcanza Bs 50 para la compra de la semana?',
    calentamiento: 'Mostrar una lista de compras con precios.',
    explicacion:
      'Un presupuesto es planificar cuánto dinero tenemos (ingresos) y en qué lo gastamos (gastos). Sumamos los precios, restamos del dinero que tenemos y vemos si alcanza o si sobra para ahorrar.',
    ejercicios: [
      'Sumar una lista de compras (8 min).',
      'Calcular lo que sobra o falta (6 min).',
      'Armar un presupuesto con Bs 100 (6 min).',
    ],
    juego: '«Supermercado»: con Bs 100 de papel, los grupos compran lo necesario para un almuerzo.',
    evaluacion: {
      hacer1: { que: 'Suma y resta precios', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Arma un presupuesto sencillo', medicion: 'niveles' },
      ser: { que: 'Usa el dinero con responsabilidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi presupuesto',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Producto', 'Precio'],
          filas: [
            ['Arroz', 'Bs 12'],
            ['Aceite', 'Bs 15'],
            ['Pollo', 'Bs 28'],
            ['Total', ''],
            ['Sobra de Bs 100', ''],
          ],
        },
      ],
      bitacora: 'Algo que mi familia compra cada semana: ________',
    },
    clave: ['Bs 55 · Bs 45'],
  },
]

const X4 = [
  {
    id: 'ma4-lineas',
    tema: /l[ií]neas y puntos|semirrectas/i,
    titulo: 'Rectas, semirrectas y segmentos',
    reto: '¿Una recta tiene fin?',
    calentamiento: 'Estirar una lana entre dos niños y preguntar dónde termina.',
    explicacion:
      'Un punto marca un lugar y se nombra con letra mayúscula. La recta no tiene principio ni fin. La semirrecta tiene principio pero no fin, como un rayo de sol. El segmento tiene principio y fin: se puede medir. Las rectas pueden ser paralelas, secantes o perpendiculares.',
    ejercicios: [
      'Dibujar y nombrar puntos, rectas y segmentos (7 min).',
      'Medir segmentos con la regla (7 min).',
      'Encontrar líneas en el aula (6 min).',
    ],
    juego:
      '«Cazadores de líneas»: los grupos buscan en el aula segmentos, paralelas y perpendiculares.',
    evaluacion: {
      hacer1: { que: 'Distingue recta, semirrecta y segmento', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Mide segmentos', medicion: 'conteo', meta: 3 },
      ser: { que: 'Usa la regla con cuidado', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Líneas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe si tiene principio o fin.'],
          columnas: ['Línea', 'Principio', 'Fin'],
          filas: [
            ['Recta', '', ''],
            ['Semirrecta', '', ''],
            ['Segmento', '', ''],
          ],
        },
      ],
      bitacora: 'Una línea paralela que vi en mi casa: ________',
    },
    clave: ['no, no · sí, no · sí, sí'],
  },
]

const X5 = [
  {
    id: 'ma5-divisibilidad',
    tema: /criterios de divisibilidad/i,
    titulo: 'Criterios de divisibilidad',
    reto: '¿Cómo sabes si 135 se divide entre 5 sin hacer la división?',
    calentamiento: 'Cálculo mental: ¿cuáles de estos números terminan en 0 o en 5?',
    explicacion:
      'Un número es divisible entre otro si la división es exacta. Criterios: entre 2, si termina en cifra par; entre 3, si la suma de sus cifras es múltiplo de 3; entre 5, si termina en 0 o 5; entre 10, si termina en 0; entre 9, si la suma de sus cifras es múltiplo de 9.',
    ejercicios: [
      'Aplicar criterios a una lista de números (8 min).',
      'Comprobar con la división (6 min).',
      'Inventar números que cumplan dos criterios (6 min).',
    ],
    juego:
      '«El colador»: el maestro dice números y los grupos levantan tarjetas 2, 3, 5 o 10 si son divisibles.',
    evaluacion: {
      hacer1: { que: 'Aplica criterios de divisibilidad', medicion: 'conteo', meta: 8 },
      hacer2: { que: 'Comprueba con la división', medicion: 'niveles' },
      ser: { que: 'Revisa su trabajo antes de entregar', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Divisibilidad',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Marca con X.'],
          columnas: ['Número', '2', '3', '5', '10'],
          filas: [
            ['120', '', '', '', ''],
            ['75', '', '', '', ''],
            ['84', '', '', '', ''],
          ],
        },
      ],
      bitacora: 'Un número de mi casa que es divisible entre 5: ________',
    },
    clave: ['2, 3, 5, 10 · 3, 5 · 2, 3'],
  },
  {
    id: 'ma5-primos',
    tema: /primos y compuestos/i,
    titulo: 'Números primos y compuestos',
    reto: '¿Por qué el 7 solo se puede dividir entre 1 y 7?',
    calentamiento: 'Armar rectángulos con 12 fichas y luego con 7 fichas.',
    explicacion:
      'Un número primo tiene solo dos divisores: el 1 y él mismo (2, 3, 5, 7, 11, 13...). Un número compuesto tiene más de dos divisores (4, 6, 8, 9, 12...). El 1 no es primo ni compuesto. La criba de Eratóstenes ayuda a encontrar los primos hasta 100.',
    ejercicios: [
      'Buscar divisores de números del 1 al 20 (7 min).',
      'Hacer la criba de Eratóstenes hasta 50 (8 min).',
      'Descomponer números en factores primos (5 min).',
    ],
    juego:
      '«Rectángulos»: con fichas, los grupos ven qué números se pueden armar como rectángulo de más de una fila.',
    evaluacion: {
      hacer1: { que: 'Distingue primos y compuestos', medicion: 'conteo', meta: 10 },
      hacer2: { que: 'Descompone en factores primos', medicion: 'conteo', meta: 3 },
      ser: { que: 'Trabaja con paciencia', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Primos y compuestos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe sus divisores.'],
          columnas: ['Número', 'Divisores', 'Primo o compuesto'],
          filas: [
            ['11', '', ''],
            ['15', '', ''],
            ['17', '', ''],
            ['18', '', ''],
          ],
        },
      ],
      bitacora: 'El número primo más grande que encontré: ________',
    },
    clave: ['1, 11, primo · 1, 3, 5, 15, compuesto · 1, 17, primo · 1, 2, 3, 6, 9, 18, compuesto'],
  },
  {
    id: 'ma5-probabilidad',
    tema: /probabilidad/i,
    titulo: 'La probabilidad: seguro, posible e imposible',
    reto: '¿Mañana saldrá el sol?',
    calentamiento: 'Sacar sin mirar una tapita de una bolsa con 3 rojas y 1 azul.',
    explicacion:
      'Un suceso es seguro si siempre ocurre (al lanzar un dado sale un número del 1 al 6), posible si puede ocurrir o no (sale 6) e imposible si nunca ocurre (sale 7). Un suceso es más probable cuantas más veces puede ocurrir: con 3 rojas y 1 azul, es más probable sacar roja.',
    ejercicios: [
      'Clasificar sucesos (6 min).',
      'Hacer 20 extracciones y anotar (8 min).',
      'Comparar qué es más probable (6 min).',
    ],
    juego:
      '«Adivino»: antes de sacar una tapita, cada grupo predice el color; luego cuentan aciertos.',
    evaluacion: {
      hacer1: { que: 'Clasifica sucesos', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Registra resultados de un experimento', medicion: 'niveles' },
      ser: { que: 'Juega limpio', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Seguro, posible, imposible',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Clasifica.'],
          columnas: ['Suceso', 'Seguro, posible o imposible'],
          filas: [
            ['Sacar 7 en un dado', ''],
            ['Sacar par en un dado', ''],
            ['Que mañana sea un día', ''],
          ],
        },
        {
          tipo: 'tabla',
          instrucciones: ['Anota tus extracciones.'],
          columnas: ['Color', 'Veces'],
          filas: [
            ['Rojo', ''],
            ['Azul', ''],
          ],
        },
      ],
      bitacora: 'Algo imposible que se me ocurre: ________',
    },
    clave: ['imposible · posible · seguro', 'Más veces rojo.'],
  },
  {
    id: 'ma5-moda-promedio',
    tema: /moda y el promedio/i,
    titulo: 'La moda y el promedio',
    reto: '¿Cuál es el número de hermanos más común en el curso?',
    calentamiento: 'Preguntar cuántos hermanos tiene cada uno y anotarlo en la pizarra.',
    explicacion:
      'Las medidas de tendencia resumen un grupo de datos. La moda es el dato que más se repite. El promedio (media) se calcula sumando todos los datos y dividiendo entre cuántos datos hay. Por ejemplo, con 2, 4 y 6, el promedio es 12 ÷ 3 = 4.',
    ejercicios: [
      'Hallar la moda de los hermanos del curso (6 min).',
      'Calcular el promedio de 5 notas (8 min).',
      'Comparar moda y promedio (6 min).',
    ],
    juego:
      '«El promedio de saltos»: cada grupo salta, cuenta y calcula el promedio de saltos del grupo.',
    evaluacion: {
      hacer1: { que: 'Halla la moda', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Calcula el promedio', medicion: 'conteo', meta: 3 },
      ser: { que: 'Respeta los datos de sus compañeros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Moda y promedio',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Datos: 3, 5, 5, 7, 5.'],
          rotulos: ['Moda:', 'Suma:', 'Promedio:'],
        },
      ],
      bitacora: 'El dato que más se repite en mi familia: ________',
    },
    clave: ['5 · 25 · 5'],
  },
]

const X6 = [
  {
    id: 'ma6-perimetro-area',
    tema: /per[ií]metro y el [aá]rea/i,
    titulo: 'El perímetro y el área de figuras planas',
    reto: '¿Cuánta malla hace falta para cercar la huerta?',
    calentamiento: 'Medir el largo y el ancho de la mesa con la regla.',
    explicacion:
      'El perímetro es la medida del borde: se suman los lados. El área es la medida de la superficie: rectángulo = base × altura; cuadrado = lado × lado; triángulo = base × altura ÷ 2. El perímetro se da en cm o m; el área, en cm² o m² (centímetros cuadrados).',
    ejercicios: [
      'Calcular perímetro y área de la mesa (7 min).',
      'Resolver problemas de huerta y cancha (8 min).',
      'Comparar dos figuras de igual perímetro (5 min).',
    ],
    juego:
      '«La huerta del curso»: con cuerda y estacas, los grupos marcan una huerta en el patio y calculan.',
    evaluacion: {
      hacer1: { que: 'Calcula perímetros', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Calcula áreas', medicion: 'conteo', meta: 3 },
      ser: { que: 'Trabaja con precisión', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Perímetro y área',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Calcula.'],
          columnas: ['Figura', 'Perímetro', 'Área'],
          filas: [
            ['Rectángulo 8 × 5 m', '', ''],
            ['Cuadrado de 6 m', '', ''],
            ['Triángulo base 10 y altura 4', '-', ''],
          ],
        },
      ],
      bitacora: 'El área de mi cuarto aproximada: ________',
    },
    clave: ['26 m, 40 m² · 24 m, 36 m² · 20 m²'],
  },
  {
    id: 'ma6-circulo',
    tema: /circunferencia y el c[ií]rculo/i,
    titulo: 'La circunferencia y el círculo',
    reto: '¿Cuál es la diferencia entre un aro y una moneda?',
    calentamiento: 'Dibujar una circunferencia con una cuerda y una tiza en el patio.',
    explicacion:
      'La circunferencia es la línea curva cerrada cuyos puntos están a la misma distancia del centro; el círculo es la superficie que encierra. Elementos: centro, radio, diámetro (2 radios) y cuerda. La longitud de la circunferencia es pi × diámetro (pi vale unos 3,14); el área del círculo es pi × radio × radio.',
    ejercicios: [
      'Trazar circunferencias con compás (6 min).',
      'Medir radio y diámetro de objetos (7 min).',
      'Calcular longitud y área (7 min).',
    ],
    juego:
      '«Ronda geométrica»: el curso forma una circunferencia; un niño es el centro y otros miden el radio con pasos.',
    evaluacion: {
      hacer1: { que: 'Identifica elementos de la circunferencia', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Calcula longitud y área', medicion: 'conteo', meta: 2 },
      ser: { que: 'Usa el compás con cuidado', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Circunferencia y círculo',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Calcula (pi = 3,14).'],
          columnas: ['Radio', 'Diámetro', 'Longitud', 'Área'],
          filas: [
            ['5 cm', '', '', ''],
            ['10 cm', '', '', ''],
          ],
        },
      ],
      bitacora: 'Un objeto circular de mi casa y su diámetro: ________',
    },
    clave: ['10, 31,4, 78,5 · 20, 62,8, 314'],
  },
  {
    id: 'ma6-simetria',
    tema: /simetr[ií]a y las transformaciones/i,
    titulo: 'La simetría y las transformaciones en el plano',
    reto: '¿Por qué una mariposa se ve igual de los dos lados?',
    calentamiento: 'Doblar una hoja con una mancha de pintura y abrirla.',
    explicacion:
      'Una figura es simétrica si un eje la divide en dos partes iguales que coinciden al doblar. Las transformaciones mueven figuras sin cambiar su forma ni tamaño: traslación (deslizar), rotación (girar alrededor de un punto) y reflexión (como en un espejo). Se ven en los tejidos y aguayos.',
    ejercicios: [
      'Trazar ejes de simetría (6 min).',
      'Trasladar y reflejar figuras en cuadrícula (8 min).',
      'Encontrar transformaciones en un aguayo (6 min).',
    ],
    juego: '«Espejo humano»: en parejas, uno hace movimientos y el otro los refleja.',
    evaluacion: {
      hacer1: { que: 'Traza ejes de simetría', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Aplica traslación, rotación o reflexión', medicion: 'conteo', meta: 3 },
      ser: { que: 'Valora el arte de los tejidos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Simetría',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['¿Cuántos ejes de simetría tiene?'],
          columnas: ['Figura', 'Ejes'],
          filas: [
            ['Cuadrado', ''],
            ['Rectángulo', ''],
            ['Triángulo equilátero', ''],
            ['Círculo', ''],
          ],
        },
      ],
      bitacora: 'Un objeto simétrico de mi casa: ________',
    },
    clave: ['4 · 2 · 3 · infinitos'],
  },
  {
    id: 'ma6-media',
    tema: /media, la mediana/i,
    titulo: 'La media, la mediana y la moda',
    reto: '¿Cuál es la nota típica del curso?',
    calentamiento: 'Anotar en la pizarra la edad o la talla de 9 compañeros.',
    explicacion:
      'La media (promedio) se calcula sumando todos los datos y dividiendo entre la cantidad de datos. La mediana es el dato del medio cuando se ordenan. La moda es el dato que más se repite. Ayudan a resumir un conjunto de datos.',
    ejercicios: [
      'Calcular la media de 9 tallas (8 min).',
      'Ordenar y hallar la mediana (6 min).',
      'Encontrar la moda (6 min).',
    ],
    juego:
      '«El curso en números»: los grupos recogen un dato del curso y calculan media, mediana y moda.',
    evaluacion: {
      hacer1: { que: 'Calcula media, mediana y moda', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Interpreta los resultados', medicion: 'niveles' },
      ser: { que: 'Respeta los datos de sus compañeros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Media, mediana y moda',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Datos: 4, 7, 5, 7, 6, 8, 7.'],
          rotulos: ['Media:', 'Mediana:', 'Moda:'],
        },
      ],
      bitacora: 'Un dato de mi familia que se repite: ________',
    },
    clave: ['6,29 aprox. (44 ÷ 7) · 7 · 7'],
  },
]

export const GUIAS_MATEMATICA = {
  1: [...G1, ...X1],
  2: [...G2, ...X2],
  3: [...G3, ...X3],
  4: [...G4, ...G4_T2, ...G4_T3, ...X4],
  5: [...G5, ...G5_T2, ...G5_T3, ...X5],
  6: [...G6, ...G6_T2, ...G6_T3, ...X6],
}
