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
 * gráficos, 8 guías por trimestre. Y 5.° y 6.° de Primaria completos (18 y 19 guías).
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
  grados: [4, 5, 6],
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

const NUMEROS = /n[uú]meros naturales de 4 y 5|valor posicional/i
const ADICION = /^adici[oó]n(?!.*decimal)|\bsumas?\b/i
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
const MULTIPLICACION = /multiplic/i
const DIVISION = /divisi/i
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
const MEDIDAS_5 = /medida|superficie|volumen/i
const POTENCIA = /potencia/i
const DATOS_5 = /tallo|pictograma/i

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
const CONSTRUCCION_ANGULOS = /construcci[oó]n de [aá]ngulos|bisectriz/i
const POLIGONOS_6 = /pol[ií]gono/i
const TRIANGULOS = /tri[aá]ngulo/i
const VOLUMEN_6 = /volumen/i
const COMBINADAS_6 = /combinad/i
const RAZONES_6 = /raz[oó]n|regla de tres|inversa/i
const PORCENTAJE = /por ciento|porcentaje|inter[eé]s/i
const MEDIDAS_6 = /medida/i
const POTENCIACION = /potenciaci/i
const RADICACION = /radicaci/i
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

// «Meses» de 4 en el orden del año (ver GUIAS_POR_MES en index.js): números y
// suma; resta y geometría; multiplicación y división; medidas y romanos;
// fracciones; decimales y gráficos.
export const GUIAS_MATEMATICA = {
  4: [...G4, ...G4_T2, ...G4_T3],
  5: [...G5, ...G5_T2, ...G5_T3],
  6: [...G6, ...G6_T2, ...G6_T3],
}
