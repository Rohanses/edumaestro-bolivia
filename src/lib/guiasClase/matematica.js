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
 * POR QUÉ SÓLO EL 1.ER TRIMESTRE. Los temas del 2.º y 3.º (multiplicación,
 * división, medidas, fracciones, decimales y gráficos) quedan SIN guía a
 * propósito: el regex de abajo los excluye. «Multiplicación de números
 * naturales…» y «Adición y sustracción de números decimales» nombran lo mismo
 * que los del 1.º, y sin la exclusión se llevaban una guía de sumas.
 *
 * Todo en el aula (molde «matematica»): no hay cancha ni lluvia. El plan B es
 * qué recortar si falta tiempo.
 *
 * Números con punto de mil (45.308), como en los textos escolares de Bolivia,
 * y el signo menos como guion: el «−» no está en la letra del PDF.
 */
const TEMAS_T1 =
  /n[uú]meros naturales de 4 y 5|valor posicional|^adici[oó]n|^sustracci[oó]n|\bsumas?\b|\brestas?\b|combinad|pol[ií]gono|tri[aá]ngul|cuadril[aá]ter|paralelogram|figuras planas|cuerpos (geom|redond)|prisma|pir[aá]mide/i
const OTROS_TRIMESTRES = /multiplic|divisi|fracci|decimal|romano|medida|gr[aá]fico|pictograma/i

export const FAMILIA_MATEMATICA = {
  id: 'matematica',
  nombre: 'Matemática',
  area: /matem[aá]tica/i,
  grados: [4],
  temas: { test: (tema) => TEMAS_T1.test(tema) && !OTROS_TRIMESTRES.test(tema) },
  molde: MOLDES.matematica,
  // No es un deporte: «Armar mi trimestre» no la ofrece.
  deporte: false,
  lugar: 'aula',
  rotulos: { calentamiento: 'Cálculo mental', planB: 'Si falta tiempo' },
}

const PLAN_B =
  'El juego pasa al inicio de la clase siguiente. La explicación y los ejercicios guiados no se recortan.'

const NUMEROS = /n[uú]meros naturales de 4 y 5|valor posicional/i
const ADICION = /^adici[oó]n|\bsumas?\b/i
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

// Dos «meses» de 4 en el orden del trimestre (ver GUIAS_POR_MES en index.js):
// números y suma; resta y geometría.
export const GUIAS_MATEMATICA = { 4: G4 }
