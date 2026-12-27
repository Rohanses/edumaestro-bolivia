import { MOLDES } from './moldes.js'

/**
 * Comunicación y Lenguajes · Primaria (27-12-2026): la segunda familia de aula,
 * después de Matemática. El dueño pidió «iguala todo»: que las demás áreas
 * tengan lo que ya tenía Educación Física, y lo que sólo tenía Ed. Física eran
 * estas guías de clase con su página del cuadernillo y su evaluación.
 *
 * DE DÓNDE SALEN. Los contenidos de Planes y Programas de Primaria 2023 (RM
 * 1040/2022) son tipos de texto («La fábula: comprensión lectora y producción
 * escrita») y la Ampliación 2026 del catálogo les suma un punto de gramática u
 * ortografía («La fábula y la moraleja», «La cuña radial y el uso de B y V»).
 * Una guía por tipo de texto, y el punto de gramática va dentro de esa guía:
 * así el PDC con el título oficial y el de la Ampliación eligen la misma clase.
 * Cuando el programa pide el mismo texto «escrito» y «oral» (la entrevista, la
 * cuña radial y el reportaje de 5.°), son dos guías.
 *
 * LA CLASE. Leer un texto modelo, descubrir su estructura, practicar y producir
 * uno propio (molde «lenguaje»). El Hacer 1 es la comprensión o la expresión
 * oral; el Hacer 2, la producción; el Saber, la página del cuadernillo. Los
 * textos modelo son cortos, bolivianos y sin nombres de estudiantes reales.
 *
 * En 1.° a 3.° el catálogo es más de letras, gramática y ortografía («Las letras
 * r y rr», «Uso de la mp y la mb», «El subrayado»), y cada punto tiene su guía:
 * la clase es corta y concreta, con la página para escribir.
 *
 * Igual que en Matemática, un tema entra si casa con alguna guía de SU grado.
 * «Lengua Originaria (LO)» y «Lengua Extranjera (LE)» no tienen guía: cada
 * unidad educativa enseña otra lengua.
 */

const PLAN_B =
  'Lo que falte del texto propio se termina de tarea o al inicio de la clase siguiente. La lectura y el análisis no se recortan.'

const NO_ES_DEL_AREA = /lengua originaria|lengua extranjera/i
// 1.° de Primaria: el año de la lectoescritura. Casi todo el catálogo son letras
// y sílabas («Lectura y escritura de palabras con las letras m, p, l»), así que
// la clase es de leer y escribir palabras, no de analizar textos largos.
const C1 = [
  {
    id: 'cl1-vocales',
    tema: /\bvocales\b/i,
    titulo: 'Las vocales',
    reto: '¿Con qué vocal empieza tu nombre?',
    calentamiento:
      '«La vocal escondida»: el maestro dice una palabra y el curso grita su primera vocal.',
    explicacion:
      'Las vocales son cinco: a, e, i, o, u. Suenan solas y están en todas las palabras. Se escriben con un trazo que empieza arriba y sin levantar el lápiz. Cada una tiene mayúscula y minúscula: A a, E e, I i, O o, U u.',
    ejercicios: [
      'Repasar en el aire y en la mesa el trazo de cada vocal (6 min).',
      'Encerrar la vocal con que empieza cada dibujo (7 min).',
      'Completar palabras con la vocal que falta: s_l, l_na, _so (7 min).',
    ],
    juego:
      '«Las cinco casas»: cinco rincones con una vocal; el maestro dice una palabra y todos van a la casa de su primera vocal, caminando.',
    evaluacion: {
      hacer1: { que: 'Reconoce las cinco vocales al oírlas', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Escribe las vocales con el trazo correcto', medicion: 'niveles' },
      ser: { que: 'Espera su turno para hablar', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mis cinco vocales',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe la vocal que falta.'],
          rotulos: ['s _ l', 'l _ na', '_ so', 'p _ pa', 'm _ sa'],
        },
        {
          tipo: 'tabla',
          instrucciones: ['Escribe cada vocal en mayúscula y en minúscula.'],
          columnas: ['Mayúscula', 'Minúscula'],
          filas: [
            ['A', ''],
            ['E', ''],
            ['I', ''],
            ['O', ''],
            ['U', ''],
          ],
        },
      ],
      bitacora: 'La vocal de mi nombre: ________',
    },
    clave: ['sol · luna · oso · papa · mesa', 'a · e · i · o · u'],
  },
  {
    id: 'cl1-letras-mpl',
    tema: /\bm, p,? (y )?l\b/i,
    titulo: 'Las letras m, p y l',
    reto: '¿Cuántas palabras puedes armar con ma, pa y la?',
    calentamiento: 'Cantar «ma, me, mi, mo, mu» con palmadas, y luego con p y l.',
    explicacion:
      'Cuando la m, la p o la l se juntan con una vocal forman una sílaba: ma, pe, li, po, lu. Con sílabas armamos palabras: ma + má = mamá; pa + lo = palo; lu + na = luna. Leemos juntando los sonidos.',
    ejercicios: [
      'Leer en coro las sílabas de la pizarra (5 min).',
      'Unir sílabas para formar palabras: ma-no, pe-lo, lo-ma (8 min).',
      'Escribir el nombre de tres dibujos (7 min).',
    ],
    juego:
      '«Sílabas que se buscan»: cada niño tiene una tarjeta con una sílaba y busca al compañero con quien forma una palabra.',
    evaluacion: {
      hacer1: { que: 'Lee sílabas y palabras con m, p y l', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Escribe palabras con m, p y l', medicion: 'niveles' },
      ser: { que: 'Ayuda al compañero que no encuentra su pareja', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Leo y escribo con m, p y l',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Une las sílabas y escribe la palabra.'],
          columnas: ['Sílabas', 'Palabra'],
          filas: [
            ['ma + no', ''],
            ['pa + lo', ''],
            ['lu + na', ''],
            ['pe + lo', ''],
            ['lo + ma', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe una palabra que empiece con:'],
          rotulos: ['m:', 'p:', 'l:'],
        },
      ],
      bitacora: 'Una palabra con m de mi casa: ________',
    },
    clave: ['mano · palo · luna · pelo · loma', 'Por ejemplo: mesa · papa · lana'],
  },
  {
    id: 'cl1-letras-sdn',
    tema: /\bs, d,? (y )?n\b/i,
    titulo: 'Las letras s, d y n',
    reto: '¿Qué palabras conoces que empiecen como «sol», «dedo» y «nido»?',
    calentamiento: '«La serpiente dice sss»: alargar el sonido de la s, luego la n y la d.',
    explicacion:
      'La s suena como un silbido (sa, se, si, so, su), la d se dice con la lengua detrás de los dientes (da, de, di, do, du) y la n suena por la nariz (na, ne, ni, no, nu). Con ellas y las que ya sabemos leemos más palabras: sapo, dado, nena, mesa, nido.',
    ejercicios: [
      'Leer en coro las sílabas con s, d y n (5 min).',
      'Leer palabras y unirlas con su dibujo (8 min).',
      'Escribir una oración corta: «El sapo es de Ana» (7 min).',
    ],
    juego:
      '«Lotería de palabras»: el maestro lee una palabra y quien la tenga en su cartilla la tapa con una semilla.',
    evaluacion: {
      hacer1: { que: 'Lee palabras con s, d y n', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Escribe una oración corta', medicion: 'niveles' },
      ser: { que: 'Cuida el material del curso', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Leo y escribo con s, d y n',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa con la sílaba que falta: sa, do, ni.'],
          rotulos: ['___po', 'da___', '___do'],
        },
        {
          tipo: 'vf',
          instrucciones: ['Lee y marca V si es verdad o F si no lo es.'],
          frases: ['El sapo salta.', 'El dado es una fruta.', 'El nido es de los pájaros.'],
        },
      ],
      bitacora: 'Escribí esta palabra con s: ________',
    },
    clave: ['sapo · dado · nido', 'V · F · V'],
  },
  {
    id: 'cl1-letra-y-enlace',
    tema: /letra y como|elemento de enlace/i,
    titulo: 'La letra y que une palabras',
    reto: '¿Cómo dices que te gustan dos frutas a la vez?',
    calentamiento: '«Mamá y papá»: el maestro dice un nombre y el curso agrega «y» con otro.',
    explicacion:
      'La y sola sirve para unir dos palabras o dos ideas: «pan y leche», «Ana y Luis juegan». Se lee como i. Antes de la y y después de ella dejamos un espacio.',
    ejercicios: [
      'Leer frases con y y señalarla (5 min).',
      'Unir dos dibujos con y: «sol y luna» (8 min).',
      'Escribir lo que le gusta comer usando y (7 min).',
    ],
    juego:
      '«El tren de la y»: cada niño dice una palabra y el siguiente agrega «y» con otra, sin repetir.',
    evaluacion: {
      hacer1: { que: 'Usa la y para unir dos palabras', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Escribe frases con y y espacios entre palabras', medicion: 'niveles' },
      ser: { que: 'Escucha a quien habla antes que él', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La y une',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Une las dos palabras con y.'],
          rotulos: ['sol ___ luna', 'mamá ___ papá', 'pan ___ leche'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe dos cosas que te gustan, unidas con y.'],
          rotulos: ['Me gustan:'],
        },
      ],
      bitacora: 'Mi frase con y: ________',
    },
    clave: ['y · y · y', 'Por ejemplo: Me gustan la papa y el queso.'],
  },
  {
    id: 'cl1-trazos',
    tema: /direccionalidad|trazos previos/i,
    titulo: 'Trazos antes de escribir',
    reto: '¿Puedes dibujar en el aire el camino de una hormiga?',
    calentamiento: 'Mover los brazos en el aire: líneas rectas, curvas, olas y espirales.',
    explicacion:
      'Para escribir bien, la mano aprende primero los caminos: de izquierda a derecha y de arriba hacia abajo. Hay trazos rectos, curvos, en ola y en puente. Se toma el lápiz con tres dedos y se apoya el brazo en la mesa.',
    ejercicios: [
      'Repasar con el dedo líneas en la mesa (5 min).',
      'Seguir caminos punteados de izquierda a derecha (8 min).',
      'Copiar una fila de olas y puentes sin salirse (7 min).',
    ],
    juego:
      '«El lápiz viajero»: el maestro narra un viaje (sube la montaña, cruza el río) y todos lo dibujan sin levantar el lápiz.',
    evaluacion: {
      hacer1: { que: 'Toma el lápiz con tres dedos', medicion: 'cotejo' },
      hacer2: { que: 'Traza de izquierda a derecha sin salirse', medicion: 'niveles' },
      ser: { que: 'Termina su trabajo con paciencia', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Los caminos de mi lápiz',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Copia cada trazo hasta el final de la línea.'],
          rotulos: ['| | | |', '/ / / /', '( ( ( (', 'o o o o', 'n n n n'],
        },
      ],
      bitacora: 'El trazo que más me gustó: ________',
    },
    clave: ['Trazos parejos, de izquierda a derecha, sin levantar el lápiz en cada uno.'],
  },
  {
    id: 'cl1-instrucciones',
    tema: /instructivo|instrucciones orales/i,
    titulo: 'Escuchamos y seguimos instrucciones',
    reto: '¿Puedes hacer tres cosas seguidas sin olvidarte de ninguna?',
    calentamiento: '«Simón dice» con dos y tres órdenes seguidas.',
    explicacion:
      'Una instrucción dice qué hacer y en qué orden. Palabras que ayudan: primero, después, al final. Para seguirla hay que escuchar hasta el final antes de empezar. Un texto instructivo, como una receta, tiene materiales y pasos.',
    ejercicios: [
      'Escuchar una instrucción y dibujar lo que pide (6 min).',
      'Ordenar tres dibujos de una receta sencilla: lavar, pelar, comer (7 min).',
      'Dar a un compañero una instrucción de dos pasos (7 min).',
    ],
    juego:
      '«El robot»: un niño da órdenes cortas y su pareja, que es el robot, las cumple al pie de la letra.',
    evaluacion: {
      hacer1: { que: 'Sigue una instrucción de tres pasos', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Da una instrucción clara con primero y después', medicion: 'niveles' },
      ser: { que: 'Escucha hasta el final antes de actuar', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Primero, después, al final',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe 1, 2 y 3 para ordenar los pasos.'],
          columnas: ['Paso', 'Número'],
          filas: [
            ['Comer la mandarina', ''],
            ['Lavarse las manos', ''],
            ['Pelar la mandarina', ''],
          ],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja: un sol arriba y una casa abajo.'],
          cuadros: ['Mi dibujo'],
        },
      ],
      bitacora: 'Una instrucción que me dan en casa: ________',
    },
    clave: ['3 · 1 · 2', 'El sol dibujado encima de la casa.'],
  },
  {
    id: 'cl1-imagenes',
    tema: /lectura de im[aá]genes/i,
    titulo: 'Leemos imágenes',
    reto: '¿Qué está pasando en este dibujo?',
    calentamiento: '«Veo, veo»: adivinar un objeto del aula por su color y forma.',
    explicacion:
      'Una imagen también se lee: miramos quién está, dónde está, qué hace y qué pasará después. Al contarlo decimos oraciones completas: «La niña riega las plantas en el patio».',
    ejercicios: [
      'Mirar una lámina y nombrar todo lo que hay (5 min).',
      'Responder quién, dónde y qué hace (8 min).',
      'Contar a la pareja qué pasará después (7 min).',
    ],
    juego:
      '«La foto congelada»: un grupo se queda quieto como en una foto y el curso cuenta qué está pasando.',
    evaluacion: {
      hacer1: { que: 'Dice quién, dónde y qué hace', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Cuenta la imagen con oraciones completas', medicion: 'niveles' },
      ser: { que: 'Habla con voz clara frente al curso', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Lo que veo',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja a tu familia haciendo algo juntos.'],
          cuadros: ['Mi familia'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Responde sobre tu dibujo.'],
          rotulos: ['¿Quiénes están?', '¿Dónde están?', '¿Qué hacen?'],
        },
      ],
      bitacora: 'Lo que pasa después en mi dibujo: ________',
    },
    clave: ['Respuestas que coinciden con su dibujo, en oraciones cortas.'],
  },
  {
    id: 'cl1-letras-tbfn',
    tema: /\bt, b, f,? (y )?ñ/i,
    titulo: 'Las letras t, b, f y ñ',
    reto: '¿Sabes una palabra con ñ? En Bolivia hay muchas: ñandú, ñusta, piña.',
    calentamiento: 'Sonidos con el cuerpo: t (lengua), b (labios), f (soplar), ñ (nariz).',
    explicacion:
      'Nuevas sílabas: ta, te, ti, to, tu; ba, be, bi, bo, bu; fa, fe, fi, fo, fu; ña, ñe, ñi, ño, ñu. La ñ es una letra del castellano que lleva una rayita arriba. Palabras: tomate, bota, foca, niño, piña.',
    ejercicios: [
      'Leer en coro las sílabas nuevas (5 min).',
      'Completar palabras con la sílaba que falta (8 min).',
      'Escribir el nombre de cuatro dibujos (7 min).',
    ],
    juego:
      '«Bingo de sílabas»: cartillas con sílabas; el maestro dice una palabra y se marca su primera sílaba.',
    evaluacion: {
      hacer1: { que: 'Lee palabras con t, b, f y ñ', medicion: 'conteo', meta: 8 },
      hacer2: { que: 'Escribe palabras con las letras nuevas', medicion: 'niveles' },
      ser: { que: 'Celebra cuando un compañero acierta', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Leo y escribo con t, b, f y ñ',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa con: to, bo, fo, ña.'],
          rotulos: ['___mate', '___ta', '___ca', 'pi___'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe una palabra con ñ.'],
          rotulos: ['Mi palabra:'],
        },
      ],
      bitacora: 'La letra nueva que más me costó: ________',
    },
    clave: ['tomate · bota · foca · piña', 'Por ejemplo: niño, año, uña'],
  },
  {
    id: 'cl1-letras-llvk',
    tema: /\bll, v,? (y )?k\b/i,
    titulo: 'Las letras ll, v y k',
    reto: '¿Qué animal de Bolivia empieza con ll?',
    calentamiento: '«La llama llama»: decir palabras con ll al ritmo de palmas.',
    explicacion:
      'La ll son dos eles juntas que forman un solo sonido: llama, lluvia, pollo. La v suena igual que la b: vaca, uva, vela. La k se usa en pocas palabras: kilo, kiosco, kantuta. Cada sílaba se forma con una vocal.',
    ejercicios: [
      'Leer palabras con ll, v y k (6 min).',
      'Separar en sílabas: llu-via, va-ca, ki-lo (7 min).',
      'Escribir una oración con la palabra llama (7 min).',
    ],
    juego: '«Busca tu letra»: tarjetas con palabras en el piso; cada grupo recoge las de su letra.',
    evaluacion: {
      hacer1: { que: 'Lee palabras con ll, v y k', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Separa palabras en sílabas', medicion: 'niveles' },
      ser: { que: 'Trabaja en grupo sin pelear', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Leo con ll, v y k',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Separa en sílabas.'],
          columnas: ['Palabra', 'Sílabas'],
          filas: [
            ['llama', ''],
            ['vaca', ''],
            ['kilo', ''],
            ['pollo', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe una oración con la palabra llama.'],
          rotulos: ['Oración:'],
        },
      ],
      bitacora: 'Una palabra con v: ________',
    },
    clave: ['lla-ma · va-ca · ki-lo · po-llo', 'Por ejemplo: La llama come pasto.'],
  },
  {
    id: 'cl1-letras-chzy',
    tema: /d[ií]grafo ch|\bch\b/i,
    titulo: 'La ch, la z y la y',
    reto: '¿Cuántas cosas de comida conoces con ch? Choclo, chuño, charque...',
    calentamiento: '«El tren chu-chu»: decir palabras con ch moviendo los brazos.',
    explicacion:
      'La ch es un dígrafo: dos letras con un solo sonido (choclo, chuño, leche). La z suena como s: zapato, zorro, taza. La y con vocal suena como ll: yo, yuca, payaso. Las leemos y las escribimos en palabras y en textos cortos.',
    ejercicios: [
      'Leer palabras con ch, z y y (6 min).',
      'Leer un texto corto y encerrar las palabras con ch (7 min).',
      'Escribir tres alimentos con ch (7 min).',
    ],
    juego:
      '«El mercado»: cada niño ofrece un producto con ch, z o y, y los demás adivinan su letra.',
    evaluacion: {
      hacer1: { que: 'Lee palabras con ch, z y y en un texto', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Escribe palabras con ch, z y y', medicion: 'niveles' },
      ser: { que: 'Respeta el turno en el juego', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Leo con ch, z y y',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa con: cho, za, yu.'],
          rotulos: ['___clo', '___pato', '___ca'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tres comidas que tengan ch.'],
          rotulos: ['1.', '2.', '3.'],
        },
      ],
      bitacora: 'Mi comida favorita con ch: ________',
    },
    clave: ['choclo · zapato · yuca', 'Por ejemplo: chuño, charque, leche'],
  },
  {
    id: 'cl1-letras-xwh',
    tema: /\bx, w,? (y )?h\b/i,
    titulo: 'Las letras x, w y h',
    reto: '¿Hay una letra que no suena? ¡Sí, la h!',
    calentamiento: '«La letra muda»: decir hola, huevo y helado tapándose la boca.',
    explicacion:
      'La h no suena: hola, huevo, hilo. La x suena como cs: taxi, examen; en nombres de lugares puede sonar distinto. La w se usa en palabras de otros idiomas y del quechua y aymara: wawa, wiphala. Son letras que se usan poco, pero hay que conocerlas.',
    ejercicios: [
      'Leer palabras con x, w y h (6 min).',
      'Escribir la h que falta: _ola, _uevo, _ilo (7 min).',
      'Leer una oración con wawa y wiphala (7 min).',
    ],
    juego:
      '«¿Suena o no suena?»: el maestro escribe palabras; si la h no suena, todos se tapan la boca.',
    evaluacion: {
      hacer1: { que: 'Lee palabras con x, w y h', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Escribe la h en las palabras que la llevan', medicion: 'niveles' },
      ser: { que: 'Valora las palabras de las lenguas originarias', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Letras que se usan poco',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe la h que falta.'],
          rotulos: ['_ola', '_uevo', '_ilo', '_elado'],
        },
        {
          tipo: 'vf',
          instrucciones: ['Marca V o F.'],
          frases: ['La h no suena.', 'Wawa quiere decir bebé.', 'Taxi se escribe con j.'],
        },
      ],
      bitacora: 'Una palabra con w que conozco: ________',
    },
    clave: ['hola · huevo · hilo · helado', 'V · V · F'],
  },
  {
    id: 'cl1-oraciones',
    tema: /texto corto|formamos oraciones/i,
    titulo: 'Formamos oraciones',
    reto: '¿Puedes decir algo de tu mascota en una sola oración?',
    calentamiento:
      '«La oración más larga»: el curso agrega una palabra cada vez: «El gato... el gato duerme... el gato duerme en la cama».',
    explicacion:
      'Una oración es un grupo de palabras que dice algo completo. Empieza con mayúscula y termina con punto. Entre palabra y palabra dejamos un espacio. «Mi perro come pan.»',
    ejercicios: [
      'Ordenar palabras para formar una oración (7 min).',
      'Leer oraciones cortas y unirlas con su dibujo (6 min).',
      'Escribir una oración sobre un dibujo, con mayúscula y punto (7 min).',
    ],
    juego:
      '«Las palabras desordenadas»: cada niño es una palabra con su cartel y el grupo se acomoda en orden.',
    evaluacion: {
      hacer1: { que: 'Lee oraciones cortas', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Escribe una oración con mayúscula y punto', medicion: 'niveles' },
      ser: { que: 'Colabora con su grupo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mis oraciones',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Ordena las palabras y escribe la oración.'],
          rotulos: ['come / perro / Mi / pan', 'sol / El / sale', 'mamá / Mi / teje'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe una oración sobre tu mascota o un animal.'],
          rotulos: ['Oración:'],
        },
      ],
      bitacora: 'Me acordé de la mayúscula y el punto: sí / no',
    },
    clave: [
      'Mi perro come pan. · El sol sale. · Mi mamá teje.',
      'Una oración con mayúscula y punto.',
    ],
  },
  {
    id: 'cl1-narrativo-escucha',
    tema: /narrativo: escucha/i,
    titulo: 'Escuchamos un cuento',
    reto: '¿Qué cuento te contaban cuando eras más pequeño?',
    calentamiento:
      'Sentados en ronda, imitar los sonidos que aparecen en el cuento (viento, perro, lluvia).',
    explicacion:
      'Un cuento cuenta lo que le pasa a un personaje. Tiene un comienzo («Había una vez...»), un problema y un final. Para entenderlo escuchamos en silencio y después decimos quién estaba, qué pasó y cómo terminó.',
    ejercicios: [
      'Escuchar un cuento corto leído por el maestro (6 min).',
      'Responder en voz alta quién, qué pasó y cómo terminó (7 min).',
      'Dibujar la parte que más le gustó y contarla (7 min).',
    ],
    juego:
      '«El final cambiado»: el maestro cuenta un final distinto y el curso levanta la mano si escucha algo que no era así.',
    evaluacion: {
      hacer1: { que: 'Dice quién, qué pasó y cómo terminó', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Cuenta la parte que más le gustó', medicion: 'niveles' },
      ser: { que: 'Escucha en silencio el cuento', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El cuento que escuché',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja el comienzo, el problema y el final.'],
          cuadros: ['Comienzo', 'Problema', 'Final'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe el nombre del personaje.'],
          rotulos: ['Personaje:'],
        },
      ],
      bitacora: 'Le contaré el cuento a: ________',
    },
    clave: [
      'Tres dibujos en orden que muestran comienzo, problema y final.',
      'El nombre del personaje principal.',
    ],
  },
  {
    id: 'cl1-narrativo-lectura',
    tema: /narrativo: lectura|cuento corto/i,
    titulo: 'Leemos y contamos un cuento',
    reto: '¿Qué pasaría si un zorro y un cóndor fueran amigos?',
    calentamiento: 'Mirar la tapa del libro y adivinar de qué trata.',
    explicacion:
      'Al leer un cuento buscamos los personajes, el lugar y lo que pasa. Después lo contamos con nuestras palabras usando «primero», «después» y «al final». Entre todos también podemos escribir un cuento: cada uno aporta una oración.',
    ejercicios: [
      'Leer en pareja un cuento corto (7 min).',
      'Ordenar tres imágenes del cuento (6 min).',
      'Escribir entre todos un cuento corto en la pizarra y copiarlo (7 min).',
    ],
    juego: '«El cuento en cadena»: cada niño dice una oración que sigue el cuento del curso.',
    evaluacion: {
      hacer1: { que: 'Ordena los hechos del cuento', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Aporta una oración al cuento del curso', medicion: 'niveles' },
      ser: { que: 'Respeta las ideas de los demás', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Nuestro cuento',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe lo que pasó en el cuento.'],
          columnas: ['Parte', 'Lo que pasó'],
          filas: [
            ['Primero', ''],
            ['Después', ''],
            ['Al final', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tu oración para el cuento del curso.'],
          rotulos: ['Mi oración:'],
        },
      ],
      bitacora: 'El personaje que más me gustó: ________',
    },
    clave: ['Tres hechos del cuento en orden.', 'Una oración que continúa el cuento.'],
  },
  {
    id: 'cl1-literario',
    tema: /texto literario/i,
    titulo: 'Poemas y canciones',
    reto: '¿Qué canción sabes de memoria?',
    calentamiento: 'Cantar una canción infantil con gestos.',
    explicacion:
      'Los poemas y las canciones son textos literarios: juegan con los sonidos y las palabras. Tienen versos (cada renglón) y muchas veces riman: «La luna en la laguna / se mira una por una». Se leen con ritmo y con sentimiento.',
    ejercicios: [
      'Leer en coro un poema corto (5 min).',
      'Encontrar las palabras que riman (8 min).',
      'Completar un verso con una palabra que rime (7 min).',
    ],
    juego:
      '«Rima o no rima»: el maestro dice dos palabras; si riman, aplauden; si no, se quedan quietos.',
    evaluacion: {
      hacer1: { que: 'Lee el poema con ritmo', medicion: 'niveles' },
      hacer2: { que: 'Encuentra palabras que riman', medicion: 'conteo', meta: 4 },
      ser: { que: 'Participa con alegría', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Palabras que riman',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe una palabra que rime.'],
          columnas: ['Palabra', 'Rima con'],
          filas: [
            ['luna', ''],
            ['gato', ''],
            ['casa', ''],
            ['flor', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Completa el verso.'],
          rotulos: ['El ratón come un ...'],
        },
      ],
      bitacora: 'Mi verso favorito: ________',
    },
    clave: ['Por ejemplo: cuna · pato · masa · sol (o amor)', 'Por ejemplo: jamón, melón'],
  },
  {
    id: 'cl1-descriptivo',
    tema: /descriptivo|describimos/i,
    titulo: 'Describimos personas y cosas',
    reto: '¿Cómo es tu juguete favorito? Dilo sin decir su nombre.',
    calentamiento: '«¿Quién es?»: el maestro describe a un personaje conocido y el curso adivina.',
    explicacion:
      'Describir es decir cómo es algo: su color, tamaño, forma y para qué sirve. Para una persona: cómo es por fuera (alta, de pelo negro) y cómo es por dentro (alegre, amable). Usamos palabras como grande, pequeño, suave, redondo.',
    ejercicios: [
      'Tocar un objeto escondido en una bolsa y decir cómo es (6 min).',
      'Leer una descripción corta y dibujar lo que dice (7 min).',
      'Escribir tres palabras que describan a su mascota o a un animal (7 min).',
    ],
    juego:
      '«La bolsa misteriosa»: un niño toca un objeto sin verlo y lo describe; el curso adivina.',
    evaluacion: {
      hacer1: { que: 'Describe un objeto con tres características', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Escribe palabras que describen', medicion: 'niveles' },
      ser: { que: 'Describe a los demás con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Así es',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja tu juguete o un animal.'],
          cuadros: ['Mi dibujo'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe cómo es.'],
          rotulos: ['Color:', 'Tamaño:', 'Es:'],
        },
      ],
      bitacora: 'Una palabra bonita para describir a mi mamá: ________',
    },
    clave: ['Tres palabras que describen el dibujo (color, tamaño y una cualidad).'],
  },
  {
    id: 'cl1-comprension',
    tema: /comprendemos textos/i,
    titulo: 'Comprendemos lo que leemos',
    reto: '¿Puedes contar lo que leíste sin mirar?',
    calentamiento: 'Leer el título y adivinar de qué trata el texto.',
    explicacion:
      'Para comprender un texto lo leemos despacio y nos preguntamos: ¿de quién habla?, ¿qué pasa?, ¿dónde? Si una palabra no la entendemos, miramos el dibujo o preguntamos. Al final lo decimos con nuestras palabras.',
    ejercicios: [
      'Leer en silencio un texto de cinco oraciones (6 min).',
      'Responder tres preguntas sobre el texto (7 min).',
      'Marcar verdadero o falso (7 min).',
    ],
    juego:
      '«Pregunta relámpago»: el maestro hace preguntas del texto y gana el equipo que responde con oraciones completas.',
    evaluacion: {
      hacer1: { que: 'Responde preguntas sobre el texto', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Cuenta el texto con sus palabras', medicion: 'niveles' },
      ser: { que: 'Lee en silencio sin molestar', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Leo y comprendo',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: [
            'Lee: «Luis vive en el campo. Tiene una oveja.',
            'La oveja se llama Nube. Es blanca y suave.»',
          ],
          rotulos: ['¿Dónde vive Luis?', '¿Qué animal tiene?', '¿Cómo se llama?'],
        },
        {
          tipo: 'vf',
          instrucciones: ['Marca V o F.'],
          frases: ['La oveja es negra.', 'Luis vive en el campo.'],
        },
      ],
      bitacora: 'La palabra nueva que aprendí: ________',
    },
    clave: ['En el campo · Una oveja · Nube', 'F · V'],
  },
  {
    id: 'cl1-voz-alta',
    tema: /voz alta|entonaci[oó]n/i,
    titulo: 'Leemos en voz alta',
    reto: '¿Cómo suena una pregunta? ¿Y una sorpresa?',
    calentamiento: 'Decir «¡Hola!» feliz, triste, con miedo y con sueño.',
    explicacion:
      'Al leer en voz alta respetamos los signos: en el punto hacemos una pausa, con ¿? preguntamos y con ¡! decimos con fuerza. Leemos despacio, con voz clara, para que todos entiendan.',
    ejercicios: [
      'Escuchar al maestro leer con entonación (5 min).',
      'Leer en pareja oraciones con ¿? y ¡! (8 min).',
      'Leer un párrafo corto al grupo (7 min).',
    ],
    juego: '«La radio»: por turnos, un niño lee una oración como si hablara en la radio.',
    evaluacion: {
      hacer1: { que: 'Lee con pausa en los puntos', medicion: 'niveles' },
      hacer2: { que: 'Cambia la voz en preguntas y exclamaciones', medicion: 'niveles' },
      ser: { que: 'Escucha y anima a quien lee', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Leo con mi voz',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe si es pregunta o exclamación.'],
          columnas: ['Oración', 'Es...'],
          filas: [
            ['¿Dónde está mi gato?', ''],
            ['¡Qué lindo día!', ''],
            ['¿Vamos al río?', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe una pregunta para tu maestro.'],
          rotulos: ['Mi pregunta:'],
        },
      ],
      bitacora: 'Leí en voz alta para: ________',
    },
    clave: ['Pregunta · Exclamación · Pregunta', 'Una pregunta entre ¿ y ?'],
  },
  {
    id: 'cl1-trabalenguas',
    tema: /trabalenguas|juegos de palabras/i,
    titulo: 'Trabalenguas y rimas',
    reto: '¿Puedes decir «tres tristes tigres» muy rápido?',
    calentamiento: 'Decir un trabalenguas cada vez más rápido.',
    explicacion:
      'Los trabalenguas repiten sonidos para que sea difícil decirlos rápido. Las rimas terminan igual. Las adivinanzas describen algo sin nombrarlo. Son juegos de palabras que ayudan a pronunciar bien y a divertirse.',
    ejercicios: [
      'Aprender un trabalenguas en coro (6 min).',
      'Resolver dos adivinanzas (6 min).',
      'Inventar una rima con su nombre (8 min).',
    ],
    juego: '«El campeón del trabalenguas»: por grupos, dicen el trabalenguas sin equivocarse.',
    evaluacion: {
      hacer1: { que: 'Dice un trabalenguas sin equivocarse', medicion: 'niveles' },
      hacer2: { que: 'Inventa una rima', medicion: 'niveles' },
      ser: { que: 'No se burla cuando otro se equivoca', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Juego con palabras',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: [
            'Adivina: «Blanca por dentro, verde por fuera.',
            'Si no sabes, espera.» ¿Qué es?',
          ],
          rotulos: ['Respuesta:'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe una rima con tu nombre.'],
          rotulos: ['Mi rima:'],
        },
      ],
      bitacora: 'El trabalenguas que enseñaré en casa: ________',
    },
    clave: ['La pera', 'Por ejemplo: Me llamo Rosa y soy cariñosa.'],
  },
  {
    id: 'cl1-r-rr',
    tema: /\br y rr\b/i,
    titulo: 'La r y la rr',
    reto: '¿Cómo suena un motor? ¡Rrrrr!',
    calentamiento: 'Imitar el motor de un auto con rrr y el de una pera con r suave.',
    explicacion:
      'La r suena fuerte al comienzo de una palabra (ratón, rosa) y suave entre vocales (pera, loro). Entre vocales, para que suene fuerte, se escribe rr: perro, carro, burro. La rr nunca va al comienzo.',
    ejercicios: [
      'Leer pares: pero y perro, caro y carro (6 min).',
      'Clasificar palabras por sonido fuerte o suave (7 min).',
      'Completar con r o rr (7 min).',
    ],
    juego:
      '«Fuerte o suave»: si la palabra suena fuerte, los niños se ponen de pie; si suena suave, se sientan.',
    evaluacion: {
      hacer1: { que: 'Distingue el sonido fuerte y suave', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Escribe r o rr donde va', medicion: 'conteo', meta: 6 },
      ser: { que: 'Trabaja con orden', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'r o rr',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa con r o rr.'],
          rotulos: ['pe__o (animal)', 'lo__o', 'ca__o', '__atón', 'pe__a (fruta)', 'bu__o'],
        },
      ],
      bitacora: 'Una palabra con rr: ________',
    },
    clave: ['perro · loro · carro · ratón · pera · burro'],
  },
  {
    id: 'cl1-articulos',
    tema: /art[ií]culos/i,
    titulo: 'Los artículos',
    reto: '¿Se dice «el mesa» o «la mesa»?',
    calentamiento: 'El maestro muestra objetos y el curso dice el o la.',
    explicacion:
      'Los artículos van delante del nombre: el, la, los, las, un, una. El y un van con nombres masculinos (el perro, un libro); la y una con femeninos (la casa, una flor); los y las cuando son varios.',
    ejercicios: [
      'Decir el artículo de objetos del aula (5 min).',
      'Completar con el, la, los o las (8 min).',
      'Cambiar un artículo por un o una (7 min).',
    ],
    juego:
      '«Los dos equipos»: un equipo es el y otro la; cuando el maestro dice un nombre, se pone de pie el equipo que va con él.',
    evaluacion: {
      hacer1: { que: 'Usa el artículo que va con el nombre', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Escribe frases con artículo y nombre', medicion: 'niveles' },
      ser: { que: 'Participa en el juego', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'el, la, los, las',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe el, la, los o las.'],
          rotulos: ['___ casa', '___ perros', '___ sol', '___ flores'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe un o una.'],
          rotulos: ['___ libro', '___ mesa'],
        },
      ],
      bitacora: 'Escribí: el ________ y la ________',
    },
    clave: ['la · los · el · las', 'un · una'],
  },
  {
    id: 'cl1-c-q',
    tema: /\bc, q\b|ce-ci/i,
    titulo: 'La c, la q y ce, ci',
    reto: '¿Por qué «queso» se escribe con qu?',
    calentamiento: 'Decir palabras que empiecen con ca, que, qui, co, cu.',
    explicacion:
      'El sonido k se escribe con c en ca, co, cu (casa, cola, cuna) y con qu en que, qui (queso, quinua): la u no suena. La c con e o i suena como s: cebolla, cielo.',
    ejercicios: [
      'Leer palabras con ca, que, qui, co, cu (6 min).',
      'Completar con c o qu (7 min).',
      'Leer ce y ci en palabras: cena, cine (7 min).',
    ],
    juego:
      '«La tiendita»: cada niño pide un producto con c o qu y el vendedor dice cómo se escribe.',
    evaluacion: {
      hacer1: { que: 'Lee palabras con c y qu', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Escribe c o qu donde va', medicion: 'conteo', meta: 6 },
      ser: { que: 'Ayuda a su compañero', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'c o qu',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa con c o qu.'],
          rotulos: ['__eso', '__asa', '__inua', '__una', '__ola', '__ena (comida de la noche)'],
        },
      ],
      bitacora: 'Una palabra con ce o ci: ________',
    },
    clave: ['queso · casa · quinua · cuna · cola · cena'],
  },
  {
    id: 'cl1-g-j',
    tema: /\bg, j\b|gue-gui|ge-gi/i,
    titulo: 'La g, la j y gue, gui',
    reto: '¿Cómo se escribe guitarra?',
    calentamiento: 'Hacer sonar una guitarra imaginaria diciendo «gui, gui».',
    explicacion:
      'La g suena suave en ga, go, gu (gato, gota, gusano). Para gue y gui ponemos una u que no suena: guerra, guitarra. La j suena fuerte siempre: jarra, jugo, ají. La g con e o i suena como j: gente, girasol.',
    ejercicios: [
      'Leer palabras con ga, gue, gui, go, gu (6 min).',
      'Completar con g, gu o j (7 min).',
      'Escribir el nombre de dibujos (7 min).',
    ],
    juego:
      '«Suave o fuerte»: si suena suave (g), aplauden bajito; si suena fuerte (j), golpean la mesa.',
    evaluacion: {
      hacer1: { que: 'Lee palabras con g, gu y j', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Escribe g, gu o j donde va', medicion: 'conteo', meta: 6 },
      ser: { que: 'Mantiene el orden en el juego', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'g, gu o j',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa con g, gu o j.'],
          rotulos: ['__ato', '__itarra', '__ugo', '__usano', 'a__í'],
        },
      ],
      bitacora: 'Una palabra con gui: ________',
    },
    clave: ['gato · guitarra · jugo · gusano · ají'],
  },
  {
    id: 'cl1-grupos-bl',
    tema: /\bbl, br, pl, pr\b/i,
    titulo: 'Grupos bl, br, pl, pr',
    reto: '¿Qué se pone en la mesa para comer? ¡Un plato!',
    calentamiento: 'Decir rápido: bla, ble, bli, blo, blu; luego bra, pla, pra.',
    explicacion:
      'A veces dos consonantes van juntas en la misma sílaba: bl (blusa), br (brazo), pl (plato), pr (primo). Se leen juntas, sin vocal en medio: pla, no pa-la.',
    ejercicios: [
      'Leer sílabas y palabras con los grupos (6 min).',
      'Completar con bl, br, pl o pr (7 min).',
      'Escribir una oración con plato (7 min).',
    ],
    juego: '«Pesca de palabras»: tarjetas en una caja; cada niño saca una y la lee en voz alta.',
    evaluacion: {
      hacer1: { que: 'Lee palabras con bl, br, pl y pr', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Escribe el grupo que falta', medicion: 'conteo', meta: 5 },
      ser: { que: 'Espera su turno', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'bl, br, pl, pr',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa con bl, br, pl o pr.'],
          rotulos: ['__ato', '__azo', '__usa', '__imo', 'ha__ar'],
        },
      ],
      bitacora: 'Mi palabra con pl: ________',
    },
    clave: ['plato · brazo · blusa · primo · hablar'],
  },
  {
    id: 'cl1-grupos-cl',
    tema: /\bcl, cr, gl, gr\b/i,
    titulo: 'Grupos cl, cr, gl, gr',
    reto: '¿Qué hace la rana? ¡Croac!',
    calentamiento: 'Imitar animales: el grillo (gri gri), la rana (croac).',
    explicacion:
      'Más grupos de dos consonantes: cl (clavo), cr (crema), gl (globo), gr (grillo). Se leen juntas: glo-bo, gri-llo.',
    ejercicios: [
      'Leer palabras con cl, cr, gl y gr (6 min).',
      'Separar en sílabas: glo-bo, cla-vo (7 min).',
      'Escribir el nombre de cuatro dibujos (7 min).',
    ],
    juego: '«El globo que no cae»: se pasa un globo y quien lo toca dice una palabra con un grupo.',
    evaluacion: {
      hacer1: { que: 'Lee palabras con cl, cr, gl y gr', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Separa en sílabas', medicion: 'conteo', meta: 4 },
      ser: { que: 'Cuida a sus compañeros en el juego', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'cl, cr, gl, gr',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Separa en sílabas.'],
          columnas: ['Palabra', 'Sílabas'],
          filas: [
            ['globo', ''],
            ['clavo', ''],
            ['grillo', ''],
            ['crema', ''],
          ],
        },
      ],
      bitacora: 'Mi palabra con gr: ________',
    },
    clave: ['glo-bo · cla-vo · gri-llo · cre-ma'],
  },
  {
    id: 'cl1-grupos-fl',
    tema: /\bfl y fr\b/i,
    titulo: 'Grupos fl y fr',
    reto: '¿Qué fruta te gusta más?',
    calentamiento: 'Oler una flor imaginaria y decir «flor» soplando la f.',
    explicacion:
      'fl y fr se leen juntas: flor, flauta, fresa, fruta. La f se sopla y enseguida se dice la l o la r.',
    ejercicios: [
      'Leer palabras con fl y fr (6 min).',
      'Unir palabras con su dibujo (7 min).',
      'Escribir dos frutas y una flor (7 min).',
    ],
    juego: '«El mercado de frutas»: cada niño dice una fruta; si tiene fr, todos aplauden.',
    evaluacion: {
      hacer1: { que: 'Lee palabras con fl y fr', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Escribe palabras con fl y fr', medicion: 'niveles' },
      ser: { que: 'Participa con entusiasmo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'fl y fr',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa con fl o fr.'],
          rotulos: ['__or', '__esa', '__auta', '__uta'],
        },
      ],
      bitacora: 'Mi fruta favorita: ________',
    },
    clave: ['flor · fresa · flauta · fruta'],
  },
  {
    id: 'cl1-grupos-tr',
    tema: /\btl, tr,? (y )?dr\b/i,
    titulo: 'Grupos tl, tr y dr',
    reto: '¿Qué hace un tren? ¡Tru, tru!',
    calentamiento: 'Formar un tren por el aula diciendo «tra, tre, tri, tro, tru».',
    explicacion:
      'tr (tren, trigo), dr (dragón, ladrillo) y tl (atleta) se leen juntas. Escuchamos bien para no confundir tr con dr.',
    ejercicios: [
      'Leer palabras con tl, tr y dr (6 min).',
      'Completar con tr o dr (7 min).',
      'Escribir una oración con tren (7 min).',
    ],
    juego:
      '«El tren»: el maestro dice palabras; si tiene tr, el tren avanza; si tiene dr, se detiene.',
    evaluacion: {
      hacer1: { que: 'Distingue tr de dr al leer', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Escribe tr o dr donde va', medicion: 'conteo', meta: 4 },
      ser: { que: 'Camina con cuidado en el tren', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'tl, tr, dr',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa con tr o dr.'],
          rotulos: ['__en', '__igo', 'la__illo', '__agón'],
        },
        { tipo: 'lineas', instrucciones: ['Escribe una oración con tren.'], rotulos: ['Oración:'] },
      ],
      bitacora: 'Mi palabra con dr: ________',
    },
    clave: ['tren · trigo · ladrillo · dragón', 'Por ejemplo: El tren lleva minerales.'],
  },
  {
    id: 'cl1-dieresis',
    tema: /g[uü]e y g[uü]i|di[eé]resis/i,
    titulo: 'güe, güi: la diéresis',
    reto: '¿Cómo se escribe pingüino?',
    calentamiento: 'Caminar como pingüinos diciendo «güi, güi».',
    explicacion:
      'En gue y gui la u no suena. Si queremos que suene, le ponemos dos puntitos encima: la diéresis (ü). Así: pingüino, cigüeña, paragüero.',
    ejercicios: [
      'Leer pares: guiso y pingüino (6 min).',
      'Poner la diéresis donde falta (7 min).',
      'Escribir pingüino y cigüeña (7 min).',
    ],
    juego:
      '«¿Suena la u?»: si la u suena, los niños se ponen los dedos como dos puntitos sobre la cabeza.',
    evaluacion: {
      hacer1: { que: 'Reconoce cuándo suena la u', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Escribe la diéresis donde va', medicion: 'conteo', meta: 4 },
      ser: { que: 'Pide ayuda cuando la necesita', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'güe y güi',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe «sí» si la u suena.'],
          columnas: ['Palabra', '¿Suena la u?'],
          filas: [
            ['guitarra', ''],
            ['pingüino', ''],
            ['guiso', ''],
            ['cigüeña', ''],
          ],
        },
      ],
      bitacora: 'Escribí con diéresis: ________',
    },
    clave: ['no · sí · no · sí'],
  },
  {
    id: 'cl1-carta',
    tema: /carta sencilla|el mensaje/i,
    titulo: 'El mensaje y la carta',
    reto: '¿A quién le escribirías una carta?',
    calentamiento: 'Pasar un mensaje secreto al oído y ver si llega igual.',
    explicacion:
      'Una carta lleva: el lugar y la fecha, el saludo («Querida abuela:»), lo que queremos decir y la despedida con nuestro nombre. Un mensaje es más corto: dice algo importante en pocas palabras.',
    ejercicios: [
      'Leer una carta corta y encontrar sus partes (6 min).',
      'Escribir un mensaje para un compañero (7 min).',
      'Escribir una carta de tres oraciones a su familia (7 min).',
    ],
    juego:
      '«El cartero»: cada niño deja su mensaje en el buzón del curso y el cartero los reparte.',
    evaluacion: {
      hacer1: { que: 'Reconoce las partes de la carta', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Escribe una carta corta con saludo y despedida', medicion: 'niveles' },
      ser: { que: 'Escribe mensajes amables', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi carta',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe una carta a alguien de tu familia.'],
          rotulos: ['Lugar y fecha:', 'Saludo:', 'Lo que quiero decir:', 'Despedida y nombre:'],
        },
      ],
      bitacora: 'Le entregaré mi carta a: ________',
    },
    clave: ['Carta con lugar y fecha, saludo, mensaje y despedida con su nombre.'],
  },
]

// 2.° de Primaria: ya leen y escriben; el catálogo mezcla tipos de texto
// (la invitación, la historieta, la leyenda) con gramática básica (sustantivo,
// adjetivo, verbo, acento). Una guía por cada uno.
const C2 = [
  {
    id: 'cl2-sustantivo',
    tema: /^(nombre o )?(el )?sustantivo/i,
    titulo: 'El sustantivo',
    reto: '¿Cuántas cosas del aula puedes nombrar en un minuto?',
    calentamiento:
      '«Nombra rápido»: el maestro dice una letra y el curso nombra cosas que empiecen con ella.',
    explicacion:
      'El sustantivo es la palabra que nombra personas, animales, cosas y lugares. Puede ser común (niño, río, ciudad) o propio (Ana, Pilcomayo, Sucre); el propio va con mayúscula. Tiene género (gato, gata) y número (gato, gatos).',
    ejercicios: [
      'Subrayar los sustantivos de cinco oraciones (7 min).',
      'Clasificar en comunes y propios (6 min).',
      'Cambiar el género y el número de cinco sustantivos (7 min).',
    ],
    juego:
      '«Basta»: en una tabla escriben una persona, un animal, una cosa y un lugar con la misma letra.',
    evaluacion: {
      hacer1: { que: 'Reconoce sustantivos en oraciones', medicion: 'conteo', meta: 8 },
      hacer2: { que: 'Escribe sustantivos propios con mayúscula', medicion: 'niveles' },
      ser: { que: 'Juega limpio en el «Basta»', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Nombro todo',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe un sustantivo común y uno propio.'],
          columnas: ['Tipo', 'Común', 'Propio'],
          filas: [
            ['Persona', '', ''],
            ['Animal', '', ''],
            ['Lugar', '', ''],
          ],
        },
        {
          tipo: 'tabla',
          instrucciones: ['Escribe en femenino y en plural.'],
          columnas: ['Palabra', 'Femenino', 'Plural'],
          filas: [
            ['gato', '', ''],
            ['niño', '', ''],
            ['profesor', '', ''],
          ],
        },
      ],
      bitacora: 'Un sustantivo propio de mi familia: ________',
    },
    clave: [
      'Por ejemplo: niña / Ana · perro / Firulais · ciudad / Sucre',
      'gata, gatos · niña, niños · profesora, profesores',
    ],
  },
  {
    id: 'cl2-invitacion',
    tema: /invitaci[oó]n/i,
    titulo: 'La invitación',
    reto: '¿Qué tiene que decir una invitación para que todos lleguen a la fiesta?',
    calentamiento: 'Mostrar una invitación real y adivinar para qué es.',
    explicacion:
      'La invitación es un texto corto para pedir a alguien que venga a un evento. Lleva: a quién se invita, qué evento es, el día, la hora, el lugar y quién invita. Se escribe con letra clara y con cariño.',
    ejercicios: [
      'Leer una invitación y encontrar sus datos (7 min).',
      'Corregir una invitación a la que le falta la hora (6 min).',
      'Escribir una invitación para la hora cívica del curso (7 min).',
    ],
    juego:
      '«El invitado misterioso»: cada niño escribe una invitación y el grupo adivina para qué evento es.',
    evaluacion: {
      hacer1: { que: 'Encuentra los datos de la invitación', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Escribe una invitación completa', medicion: 'niveles' },
      ser: { que: 'Invita a todos sin dejar a nadie fuera', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi invitación',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe una invitación para tu familia.'],
          rotulos: ['Para:', 'Te invito a:', 'Día y hora:', 'Lugar:', 'Te invita:'],
        },
      ],
      bitacora: 'Entregaré mi invitación a: ________',
    },
    clave: ['Invitación con los cinco datos completos y claros.'],
  },
  {
    id: 'cl2-oracion',
    tema: /^la oraci[oó]n/i,
    titulo: 'La oración: sujeto y predicado',
    reto: '¿De quién se habla en «La llama come pasto»?',
    calentamiento: 'El maestro dice un sujeto («Mi abuela...») y el curso inventa qué hace.',
    explicacion:
      'La oración dice algo con sentido completo. Tiene dos partes: el sujeto (de quién se habla: «La llama») y el predicado (lo que se dice de él: «come pasto»). Empieza con mayúscula y termina con punto.',
    ejercicios: [
      'Separar sujeto y predicado en cinco oraciones (8 min).',
      'Completar oraciones con el sujeto o el predicado que falta (6 min).',
      'Escribir tres oraciones sobre su familia (6 min).',
    ],
    juego:
      '«Mitades locas»: unas tarjetas tienen sujetos y otras predicados; se juntan al azar y se leen.',
    evaluacion: {
      hacer1: { que: 'Separa sujeto y predicado', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Escribe oraciones completas', medicion: 'niveles' },
      ser: { que: 'Se ríe con los demás, no de los demás', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Sujeto y predicado',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Separa el sujeto y el predicado.'],
          columnas: ['Oración', 'Sujeto', 'Predicado'],
          filas: [
            ['La llama come pasto.', '', ''],
            ['Mi hermano juega fútbol.', '', ''],
            ['El río lleva agua.', '', ''],
          ],
        },
        { tipo: 'lineas', instrucciones: ['Escribe una oración sobre ti.'], rotulos: ['Oración:'] },
      ],
      bitacora: 'Mi oración más larga: ________',
    },
    clave: [
      'La llama / come pasto · Mi hermano / juega fútbol · El río / lleva agua',
      'Una oración con mayúscula y punto.',
    ],
  },
  {
    id: 'cl2-historieta',
    tema: /historieta/i,
    titulo: 'La historieta',
    reto: '¿Cómo sabes lo que dice un personaje en una historieta?',
    calentamiento: 'Mirar una historieta sin texto e inventar qué dicen.',
    explicacion:
      'La historieta cuenta una historia con dibujos en cuadros llamados viñetas, que se leen de izquierda a derecha. Lo que dicen los personajes va en globos; lo que piensan, en globos de nube. Tiene inicio, problema y final.',
    ejercicios: [
      'Leer una historieta y ordenar sus viñetas (7 min).',
      'Escribir lo que dicen los personajes en globos vacíos (7 min).',
      'Planificar una historieta de tres viñetas (6 min).',
    ],
    juego:
      '«Viñetas vivas»: un grupo representa tres viñetas quietas y el curso dice qué está pasando.',
    evaluacion: {
      hacer1: { que: 'Ordena las viñetas de una historieta', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Dibuja y escribe una historieta de tres viñetas', medicion: 'niveles' },
      ser: { que: 'Comparte sus colores y materiales', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi historieta',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja tu historieta en tres viñetas con globos.'],
          cuadros: ['Inicio', 'Problema', 'Final'],
        },
      ],
      bitacora: 'El nombre de mi personaje: ________',
    },
    clave: ['Tres viñetas en orden, con al menos un globo de diálogo.'],
  },
  {
    id: 'cl2-descriptivo-oral',
    tema: /descriptivos?: expresi/i,
    titulo: 'Describimos en voz alta',
    reto: '¿Puedes describir tu casa para que la imaginemos?',
    calentamiento: '«Adivina quién»: un niño describe a un animal sin nombrarlo.',
    explicacion:
      'Describir es decir cómo es algo o alguien. Vamos en orden: de lo general a los detalles (cómo es por fuera, de qué color, qué tamaño, qué hace). Al hablar miramos al público, usamos voz clara y palabras precisas.',
    ejercicios: [
      'Observar una lámina y anotar cinco características (7 min).',
      'Ordenar la descripción de lo general a lo particular (6 min).',
      'Describir oralmente a la pareja un objeto escondido (7 min).',
    ],
    juego: '«El retrato hablado»: un niño describe y el grupo dibuja; al final comparan.',
    evaluacion: {
      hacer1: { que: 'Describe en orden y con detalles', medicion: 'niveles' },
      hacer2: { que: 'Habla con voz clara mirando al público', medicion: 'niveles' },
      ser: { que: 'Describe a las personas con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Así lo describo',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Prepara la descripción de tu lugar favorito.'],
          columnas: ['Pregunta', 'Respuesta'],
          filas: [
            ['¿Qué lugar es?', ''],
            ['¿Cómo es?', ''],
            ['¿Qué hay?', ''],
            ['¿Por qué me gusta?', ''],
          ],
        },
      ],
      bitacora: 'Describí mi lugar a: ________',
    },
    clave: ['Respuestas que van de lo general (qué lugar) a los detalles.'],
  },
  {
    id: 'cl2-descriptivo',
    tema: /^textos? descriptivos?$/i,
    titulo: 'El texto descriptivo',
    reto: '¿Cómo es el animal más lindo de Bolivia?',
    calentamiento: 'Decir tres palabras que describan el día de hoy.',
    explicacion:
      'El texto descriptivo dice cómo es una persona, un animal, un lugar o un objeto. Usa adjetivos (grande, suave, alegre) y va en orden: primero cómo es en general, después sus partes y al final lo que hace o para qué sirve.',
    ejercicios: [
      'Leer la descripción de la vicuña y subrayar los adjetivos (7 min).',
      'Completar una descripción con adjetivos (6 min).',
      'Escribir la descripción de su mascota o de un animal (7 min).',
    ],
    juego:
      '«El zoológico de palabras»: el maestro dice un animal y cada grupo junta la mayor cantidad de adjetivos.',
    evaluacion: {
      hacer1: { que: 'Encuentra los adjetivos de una descripción', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Escribe una descripción en orden', medicion: 'niveles' },
      ser: { que: 'Cuida a los animales', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Describo un animal',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe sobre un animal que conoces.'],
          rotulos: ['Animal:', '¿Cómo es su cuerpo?', '¿Qué come?', '¿Dónde vive?'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tres adjetivos para él.'],
          rotulos: ['Adjetivos:'],
        },
      ],
      bitacora: 'El adjetivo que más usé: ________',
    },
    clave: ['Descripción en orden con al menos tres adjetivos.'],
  },
  {
    id: 'cl2-argumentativo',
    tema: /argumentativos?$|doy mi opini/i,
    titulo: 'Doy mi opinión',
    reto: '¿Es mejor el recreo largo o corto? ¿Por qué?',
    calentamiento: '«Me gusta porque...»: cada niño dice algo que le gusta y por qué.',
    explicacion:
      'Opinar es decir lo que pensamos de algo y dar una razón: «Creo que debemos cuidar el agua porque sin ella no hay vida». Se usan palabras como creo que, pienso que, porque. Escuchamos también las opiniones distintas.',
    ejercicios: [
      'Escuchar dos opiniones y encontrar sus razones (7 min).',
      'Completar «Pienso que... porque...» (6 min).',
      'Dar su opinión al curso sobre un tema del aula (7 min).',
    ],
    juego:
      '«Lado a lado»: el maestro dice una idea; los que están de acuerdo van a un lado y explican por qué.',
    evaluacion: {
      hacer1: { que: 'Da una opinión con una razón', medicion: 'niveles' },
      hacer2: { que: 'Usa porque para justificar', medicion: 'cotejo' },
      ser: { que: 'Respeta opiniones distintas a la suya', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Yo opino',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa con tu opinión y una razón.'],
          rotulos: [
            'Pienso que el recreo...',
            'porque...',
            'Creo que cuidar el agua...',
            'porque...',
          ],
        },
      ],
      bitacora: 'Una opinión distinta que escuché: ________',
    },
    clave: ['Cada opinión con una razón introducida por «porque».'],
  },
  {
    id: 'cl2-argumentativo-escrito',
    tema: /argumentativos?: lectura/i,
    titulo: 'Leemos y escribimos una opinión',
    reto: '¿Qué le dirías al alcalde para que arregle el parque?',
    calentamiento: 'Leer un cartel «¡No botes basura!» y decir por qué lo pusieron.',
    explicacion:
      'Un texto argumentativo quiere convencer. Tiene la opinión (lo que pienso), las razones (por qué lo pienso) y un cierre (lo que pido o propongo). Las razones se ordenan con primero, además y por eso.',
    ejercicios: [
      'Leer un texto corto y subrayar la opinión y las razones (7 min).',
      'Ordenar las partes de un texto revuelto (6 min).',
      'Escribir un texto corto con opinión, dos razones y cierre (7 min).',
    ],
    juego:
      '«El abogado»: cada grupo defiende una idea con dos razones; el curso vota la más convincente.',
    evaluacion: {
      hacer1: { que: 'Encuentra la opinión y las razones', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Escribe una opinión con dos razones', medicion: 'niveles' },
      ser: { que: 'Argumenta sin gritar ni ofender', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Te quiero convencer',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe por qué hay que cuidar el parque.'],
          rotulos: ['Mi opinión:', 'Primero, porque...', 'Además, porque...', 'Por eso pido:'],
        },
      ],
      bitacora: 'A quién quiero convencer: ________',
    },
    clave: ['Opinión, dos razones con «primero» y «además», y un pedido al final.'],
  },
  {
    id: 'cl2-informativo',
    tema: /informativos?/i,
    titulo: 'El texto informativo',
    reto: '¿Sabías que el cóndor puede volar sin mover las alas?',
    calentamiento: 'Decir un dato que aprendieron en la televisión o la radio.',
    explicacion:
      'El texto informativo cuenta datos reales sobre un tema: un animal, un lugar, un hecho. Tiene un título, explica el tema con información verdadera y a veces trae imágenes. No cuenta cuentos ni opiniones.',
    ejercicios: [
      'Leer un texto informativo sobre el cóndor (7 min).',
      'Anotar tres datos que aprendieron (6 min).',
      'Distinguir datos reales de fantasías (7 min).',
    ],
    juego:
      '«Verdadero o inventado»: el maestro dice frases sobre animales y el curso decide si son datos o fantasía.',
    evaluacion: {
      hacer1: { que: 'Saca tres datos del texto', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Escribe un texto informativo corto', medicion: 'niveles' },
      ser: { que: 'Busca información verdadera', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Datos de verdad',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V si es dato real o F si es inventado.'],
          frases: [
            'El cóndor es un ave.',
            'Las llamas hablan.',
            'El lago Titicaca está en Bolivia.',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tres datos de un animal que conoces.'],
          rotulos: ['1.', '2.', '3.'],
        },
      ],
      bitacora: 'Un dato nuevo que aprendí hoy: ________',
    },
    clave: ['V · F · V', 'Tres datos reales del animal.'],
  },
  {
    id: 'cl2-poesia',
    tema: /poes[ií]a/i,
    titulo: 'La poesía',
    reto: '¿Qué sientes cuando miras la luna?',
    calentamiento: 'Leer un poema corto en coro, bajito y luego fuerte.',
    explicacion:
      'La poesía expresa sentimientos con palabras bonitas. Se escribe en versos (renglones) que se agrupan en estrofas. Para decirla en voz alta: buena postura, voz clara, pausa al final de cada verso y gestos que acompañen lo que se siente.',
    ejercicios: [
      'Contar los versos y las estrofas de un poema (6 min).',
      'Leer el poema con distintas emociones (7 min).',
      'Memorizar y decir una estrofa (7 min).',
    ],
    juego:
      '«El poeta del día»: por turnos, dicen una estrofa con un gesto; el curso adivina el sentimiento.',
    evaluacion: {
      hacer1: { que: 'Reconoce versos y estrofas', medicion: 'conteo', meta: 2 },
      hacer2: { que: 'Dice un poema con expresión', medicion: 'niveles' },
      ser: { que: 'Escucha con respeto a quien recita', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi poema',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe un poema de cuatro versos a tu mamá o tu escuela.'],
          rotulos: ['Verso 1:', 'Verso 2:', 'Verso 3:', 'Verso 4:'],
        },
      ],
      bitacora: 'El sentimiento de mi poema: ________',
    },
    clave: ['Cuatro versos, uno por renglón, que expresan un sentimiento.'],
  },
  {
    id: 'cl2-rima',
    tema: /^la rima/i,
    titulo: 'La rima en los poemas',
    reto: '¿Qué palabra rima con «corazón»?',
    calentamiento: '«Cadena de rimas»: cada niño dice una palabra que rime con la anterior.',
    explicacion:
      'Dos versos riman cuando sus últimas palabras suenan igual desde la última vocal fuerte: canción y corazón, luna y cuna. La rima da música al poema.',
    ejercicios: [
      'Encontrar las rimas de un poema (6 min).',
      'Unir palabras que riman (6 min).',
      'Completar versos con una palabra que rime (8 min).',
    ],
    juego:
      '«Rima relámpago»: el maestro lanza una palabra y el equipo que dice una rima primero gana un punto.',
    evaluacion: {
      hacer1: { que: 'Encuentra palabras que riman', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Escribe versos que riman', medicion: 'niveles' },
      ser: { que: 'Celebra las rimas de otros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Busco la rima',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe una palabra que rime.'],
          columnas: ['Palabra', 'Rima'],
          filas: [
            ['corazón', ''],
            ['estrella', ''],
            ['ratón', ''],
            ['montaña', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Completa: «En el cielo brilla una estrella,'],
          rotulos: ['y en mi casa...'],
        },
      ],
      bitacora: 'Mi rima favorita: ________',
    },
    clave: ['Por ejemplo: canción · bella · cajón · araña', 'Un verso que termina en -ella.'],
  },
  {
    id: 'cl2-cuento',
    tema: /^el cuento/i,
    titulo: 'El cuento',
    reto: '¿Qué pasaría si tu mochila pudiera volar?',
    calentamiento: 'Escuchar el comienzo de un cuento y adivinar el final.',
    explicacion:
      'El cuento es una historia corta con personajes, un lugar y un tiempo. Tiene inicio (quién, dónde), nudo (el problema) y desenlace (cómo se resuelve). Empieza muchas veces con «Había una vez».',
    ejercicios: [
      'Leer un cuento y marcar inicio, nudo y desenlace (8 min).',
      'Responder quiénes son los personajes y dónde pasa (5 min).',
      'Planificar un cuento propio (7 min).',
    ],
    juego:
      '«La caja de cuentos»: cada grupo saca un personaje, un lugar y un problema e inventa el cuento.',
    evaluacion: {
      hacer1: { que: 'Identifica inicio, nudo y desenlace', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Escribe un cuento corto con sus partes', medicion: 'niveles' },
      ser: { que: 'Trabaja en equipo con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi cuento',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Planifica tu cuento.'],
          columnas: ['Parte', 'Lo que pasa'],
          filas: [
            ['Inicio: quién y dónde', ''],
            ['Nudo: el problema', ''],
            ['Desenlace: el final', ''],
          ],
        },
      ],
      bitacora: 'El título de mi cuento: ________',
    },
    clave: ['Plan con personaje y lugar, un problema y su solución.'],
  },
  {
    id: 'cl2-acento',
    tema: /^el acento|agudas y esdr/i,
    titulo: 'El acento',
    reto: '¿Dónde suena más fuerte la palabra «camión»?',
    calentamiento: 'Decir el nombre de cada uno golpeando la mesa en la sílaba más fuerte.',
    explicacion:
      'En cada palabra hay una sílaba que suena más fuerte: la sílaba tónica. Si es la última, la palabra es aguda (ca-mión, re-loj); si es la antepenúltima, esdrújula (pá-ja-ro). Las esdrújulas siempre llevan tilde; las agudas, cuando terminan en n, s o vocal.',
    ejercicios: [
      'Encontrar la sílaba fuerte de diez palabras (7 min).',
      'Clasificar en agudas y esdrújulas (6 min).',
      'Poner tilde donde falta (7 min).',
    ],
    juego: '«El tambor»: el maestro dice una palabra y el curso golpea en la sílaba tónica.',
    evaluacion: {
      hacer1: { que: 'Encuentra la sílaba tónica', medicion: 'conteo', meta: 8 },
      hacer2: { que: 'Pone tilde a esdrújulas y agudas', medicion: 'conteo', meta: 6 },
      ser: { que: 'Revisa su trabajo antes de entregarlo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La sílaba fuerte',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe si es aguda o esdrújula.'],
          columnas: ['Palabra', 'Aguda o esdrújula'],
          filas: [
            ['camión', ''],
            ['pájaro', ''],
            ['reloj', ''],
            ['música', ''],
            ['papá', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe con tilde.'],
          rotulos: ['lampara:', 'raton:', 'medico:'],
        },
      ],
      bitacora: 'Mi nombre es palabra: ________',
    },
    clave: ['aguda · esdrújula · aguda · esdrújula · aguda', 'lámpara · ratón · médico'],
  },
  {
    id: 'cl2-graves',
    tema: /palabras graves/i,
    titulo: 'Las palabras graves',
    reto: '¿Por qué «árbol» lleva tilde y «mesa» no?',
    calentamiento: 'Aplaudir las sílabas de «mesa», «lápiz» y «casa».',
    explicacion:
      'Las palabras graves tienen la sílaba fuerte en la penúltima: me-sa, ár-bol, lá-piz. Llevan tilde cuando NO terminan en n, s o vocal: árbol, lápiz, fácil. Mesa, joven y lunes no llevan.',
    ejercicios: [
      'Separar en sílabas y marcar la fuerte (7 min).',
      'Decidir si llevan tilde (7 min).',
      'Buscar tres graves en un texto (6 min).',
    ],
    juego: '«¿Lleva o no lleva?»: tarjetas con palabras graves; los grupos las ponen en dos cajas.',
    evaluacion: {
      hacer1: { que: 'Reconoce palabras graves', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Pone tilde a las graves que la llevan', medicion: 'conteo', meta: 4 },
      ser: { que: 'Pide ayuda y ayuda', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Palabras graves',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe «sí» si lleva tilde.'],
          columnas: ['Palabra', '¿Tilde?'],
          filas: [
            ['arbol', ''],
            ['mesa', ''],
            ['lapiz', ''],
            ['casa', ''],
            ['facil', ''],
          ],
        },
      ],
      bitacora: 'Una grave con tilde: ________',
    },
    clave: ['árbol sí · mesa no · lápiz sí · casa no · fácil sí'],
  },
  {
    id: 'cl2-autobiografia',
    tema: /autobiograf/i,
    titulo: 'La autobiografía',
    reto: '¿Qué es lo más importante que te ha pasado en la vida?',
    calentamiento: 'Mostrar (o dibujar) una foto de cuando eran bebés y adivinar quién es.',
    explicacion:
      'La autobiografía es la historia de la propia vida contada por uno mismo, en primera persona (yo nací, yo viví). Va en orden: dónde y cuándo nací, mi familia, lo que me gusta y lo que sueño. Cada uno cuenta sólo lo que quiere contar.',
    ejercicios: [
      'Leer una autobiografía corta y encontrar el yo (6 min).',
      'Ordenar hechos de una vida en una línea de tiempo (7 min).',
      'Escribir tres datos de su vida (7 min).',
    ],
    juego:
      '«Adivina de quién es»: cada niño escribe un dato de su vida en un papel y el curso adivina.',
    evaluacion: {
      hacer1: { que: 'Ordena hechos en el tiempo', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Escribe su autobiografía corta en primera persona', medicion: 'niveles' },
      ser: { que: 'Respeta la historia de cada compañero', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi historia',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tu historia en primera persona.'],
          rotulos: ['Nací en:', 'Mi familia:', 'Me gusta:', 'Cuando sea grande:'],
        },
      ],
      bitacora: 'Leeré mi historia a: ________',
    },
    clave: ['Datos propios escritos con «yo», en orden.'],
  },
  {
    id: 'cl2-leyenda',
    tema: /leyenda/i,
    titulo: 'La leyenda',
    reto: '¿Por qué crees que el lago Titicaca está donde está?',
    calentamiento: 'Escuchar la primera parte de una leyenda boliviana.',
    explicacion:
      'La leyenda es una historia que contaban los abuelos y que mezcla cosas reales con fantásticas. Explica el origen de un lugar, una planta o una costumbre: la kantuta, el Ekeko, el lago Titicaca. La concordancia: el sustantivo y el adjetivo van en el mismo género y número («las flores rojas»).',
    ejercicios: [
      'Leer una leyenda y decir qué explica (7 min).',
      'Separar lo real de lo fantástico (6 min).',
      'Corregir frases sin concordancia: «los niña alegre» (7 min).',
    ],
    juego: '«Los abuelos cuentan»: cada grupo cuenta al curso una leyenda que conozca su familia.',
    evaluacion: {
      hacer1: { que: 'Dice qué explica la leyenda', medicion: 'niveles' },
      hacer2: { que: 'Corrige la concordancia', medicion: 'conteo', meta: 4 },
      ser: { que: 'Valora las historias de su comunidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La leyenda',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe lo real y lo fantástico de la leyenda leída.'],
          columnas: ['Real', 'Fantástico'],
          filas: [
            ['', ''],
            ['', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Corrige la frase.'],
          rotulos: ['los niña alegre:', 'la flores rojo:'],
        },
      ],
      bitacora: 'Una leyenda que conoce mi familia: ________',
    },
    clave: ['Un lugar o planta real y un hecho mágico.', 'las niñas alegres · las flores rojas'],
  },
  {
    id: 'cl2-instructivo',
    tema: /instructivos?/i,
    titulo: 'El texto instructivo',
    reto: '¿Cómo se prepara un api? ¿Qué va primero?',
    calentamiento: 'Explicar con mímica cómo se lavan las manos.',
    explicacion:
      'El texto instructivo dice cómo hacer algo. Tiene título, materiales o ingredientes, y pasos numerados en orden. Los verbos dan órdenes: lava, corta, mezcla. Si falta un paso, no sale.',
    ejercicios: [
      'Leer una receta y encontrar sus partes (6 min).',
      'Ordenar los pasos de una receta revuelta (7 min).',
      'Escribir cómo hacer un avión de papel (7 min).',
    ],
    juego: '«Sigue mis pasos»: un grupo lee instrucciones y el otro las hace al pie de la letra.',
    evaluacion: {
      hacer1: { que: 'Ordena los pasos de un instructivo', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Escribe un instructivo con materiales y pasos', medicion: 'niveles' },
      ser: { que: 'Sigue las instrucciones con cuidado', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Paso a paso',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe cómo lavarse las manos.'],
          rotulos: ['Materiales:', '1.', '2.', '3.', '4.'],
        },
      ],
      bitacora: 'Una receta de mi casa: ________',
    },
    clave: ['Agua y jabón · mojar, enjabonar, frotar y enjuagar (en orden).'],
  },
  {
    id: 'cl2-dialogo',
    tema: /di[aá]logo/i,
    titulo: 'El diálogo',
    reto: '¿Cómo se habla para entenderse sin pelear?',
    calentamiento: 'Saludarse en parejas de tres maneras distintas.',
    explicacion:
      'En un diálogo dos o más personas hablan por turnos. Para dialogar bien: escuchar sin interrumpir, responder a lo que dijo el otro y hablar con amabilidad. Por escrito, cada intervención empieza en un renglón nuevo con raya (-).',
    ejercicios: [
      'Leer un diálogo en parejas (6 min).',
      'Completar un diálogo al que le faltan respuestas (7 min).',
      'Representar un diálogo en la tienda (7 min).',
    ],
    juego: '«El teléfono»: en parejas, una llamada inventada; el curso adivina con quién hablan.',
    evaluacion: {
      hacer1: { que: 'Respeta los turnos al dialogar', medicion: 'cotejo' },
      hacer2: { que: 'Escribe un diálogo con rayas', medicion: 'niveles' },
      ser: { que: 'Habla con amabilidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Conversamos',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe un diálogo entre tú y la casera del mercado.'],
          rotulos: ['- Yo:', '- Casera:', '- Yo:', '- Casera:'],
        },
      ],
      bitacora: 'Dialogué con: ________',
    },
    clave: ['Cuatro intervenciones con raya que se responden entre sí.'],
  },
  {
    id: 'cl2-adjetivo',
    tema: /adjetivo calificativo|^concordancia/i,
    titulo: 'El adjetivo',
    reto: '¿Cómo es tu mejor amigo? Dilo en una palabra.',
    calentamiento: '«El objeto misterioso»: decir cómo es un objeto escondido.',
    explicacion:
      'El adjetivo dice cómo es el sustantivo: casa grande, perro juguetón. Concuerda con él en género y número: niña alegre, niños alegres. Los antónimos son palabras de significado contrario: grande y pequeño, alto y bajo.',
    ejercicios: [
      'Subrayar adjetivos en oraciones (6 min).',
      'Escribir el antónimo de cinco adjetivos (7 min).',
      'Corregir la concordancia de frases (7 min).',
    ],
    juego:
      '«El espejo»: el maestro dice un adjetivo y el curso responde con su antónimo y un gesto.',
    evaluacion: {
      hacer1: { que: 'Reconoce adjetivos', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Escribe antónimos y frases con concordancia', medicion: 'conteo', meta: 5 },
      ser: { que: 'Usa adjetivos amables para los demás', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: '¿Cómo es?',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe el antónimo.'],
          columnas: ['Adjetivo', 'Antónimo'],
          filas: [
            ['grande', ''],
            ['alto', ''],
            ['frío', ''],
            ['alegre', ''],
            ['rápido', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe un adjetivo para tu amigo.'],
          rotulos: ['Mi amigo es:'],
        },
      ],
      bitacora: 'Un adjetivo bonito para mí: ________',
    },
    clave: [
      'pequeño · bajo · caliente · triste · lento',
      'Un adjetivo que concuerda (amigo alegre, amiga alegre).',
    ],
  },
  {
    id: 'cl2-verbo',
    tema: /^el verbo/i,
    titulo: 'El verbo',
    reto: '¿Qué hiciste esta mañana antes de venir?',
    calentamiento: '«Mímica de acciones»: un niño actúa y el curso dice la acción.',
    explicacion:
      'El verbo es la palabra que dice la acción: correr, comer, jugar. Cambia según la persona (yo juego, tú juegas, él juega) y el tiempo: ayer jugué (pasado), hoy juego (presente), mañana jugaré (futuro).',
    ejercicios: [
      'Subrayar los verbos de un texto (6 min).',
      'Conjugar un verbo con yo, tú, él (7 min).',
      'Escribir lo que hizo ayer, hace hoy y hará mañana (7 min).',
    ],
    juego:
      '«Ayer, hoy, mañana»: el maestro dice un verbo y un tiempo y el curso lo dice en ese tiempo.',
    evaluacion: {
      hacer1: { que: 'Reconoce verbos en un texto', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Conjuga en pasado, presente y futuro', medicion: 'conteo', meta: 3 },
      ser: { que: 'Participa sin vergüenza', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Acciones',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe el verbo jugar.'],
          columnas: ['Persona', 'Presente'],
          filas: [
            ['yo', ''],
            ['tú', ''],
            ['él / ella', ''],
            ['nosotros', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe el verbo comer en cada tiempo.'],
          rotulos: ['Ayer yo...', 'Hoy yo...', 'Mañana yo...'],
        },
      ],
      bitacora: 'Mi verbo favorito: ________',
    },
    clave: ['juego · juegas · juega · jugamos', 'comí · como · comeré'],
  },
  {
    id: 'cl2-abecedario',
    tema: /abecedario|orden alfab/i,
    titulo: 'El abecedario y el orden alfabético',
    reto: '¿Quién va primero en la lista del curso? ¿Por qué?',
    calentamiento: 'Cantar el abecedario y aplaudir en las vocales.',
    explicacion:
      'El abecedario tiene 27 letras, de la a a la z, con la ñ después de la n. Ordenar alfabéticamente es poner palabras según su primera letra; si empiezan igual, se mira la segunda. Así están el diccionario y la lista del curso.',
    ejercicios: [
      'Completar las letras que faltan del abecedario (6 min).',
      'Ordenar cinco palabras alfabéticamente (7 min).',
      'Ordenar palabras que empiezan con la misma letra (7 min).',
    ],
    juego:
      '«La fila alfabética»: cada niño recibe una palabra y el curso se forma en orden alfabético.',
    evaluacion: {
      hacer1: { que: 'Dice el abecedario en orden', medicion: 'niveles' },
      hacer2: { que: 'Ordena palabras alfabéticamente', medicion: 'conteo', meta: 5 },
      ser: { que: 'Se forma en la fila con orden', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'De la a a la z',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Ordena alfabéticamente: pera, auto, mesa, luna, gato.'],
          rotulos: ['1.', '2.', '3.', '4.', '5.'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe la letra que sigue.'],
          rotulos: ['a, b, ...', 'm, n, ...', 'x, y, ...'],
        },
      ],
      bitacora: 'La primera letra de mi apellido: ________',
    },
    clave: ['auto · gato · luna · mesa · pera', 'c · ñ · z'],
  },
  {
    id: 'cl2-familia-palabras',
    tema: /familia de palabras/i,
    titulo: 'Familia de palabras',
    reto: '¿Qué tienen en común pan, panadero y panadería?',
    calentamiento: 'Decir palabras que «sean familia» de flor.',
    explicacion:
      'Una familia de palabras comparte la misma raíz. La palabra primitiva no viene de otra (pan) y las derivadas salen de ella (panadero, panadería, panecillo).',
    ejercicios: [
      'Encontrar la raíz común de tres palabras (6 min).',
      'Separar primitivas de derivadas (7 min).',
      'Formar la familia de mar y de zapato (7 min).',
    ],
    juego:
      '«El árbol familiar»: en la pizarra, la primitiva es el tronco y los grupos le agregan ramas.',
    evaluacion: {
      hacer1: { que: 'Distingue primitivas y derivadas', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Forma familias de palabras', medicion: 'conteo', meta: 6 },
      ser: { que: 'Aporta ideas al grupo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Familias de palabras',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe dos derivadas.'],
          columnas: ['Primitiva', 'Derivadas'],
          filas: [
            ['flor', ''],
            ['mar', ''],
            ['zapato', ''],
            ['leche', ''],
          ],
        },
      ],
      bitacora: 'La familia de mi palabra favorita: ________',
    },
    clave: ['florero, florería · marino, marea · zapatero, zapatilla · lechero, lechería'],
  },
  {
    id: 'cl2-articulos',
    tema: /art[ií]culos determinados/i,
    titulo: 'Artículos determinados e indeterminados',
    reto: '¿Es lo mismo «el perro» que «un perro»?',
    calentamiento: 'El maestro muestra objetos y el curso dice el artículo.',
    explicacion:
      'Los artículos determinados (el, la, los, las) hablan de algo conocido: «el perro de Ana». Los indeterminados (un, una, unos, unas) hablan de algo no conocido: «vi un perro». Concuerdan en género y número con el sustantivo.',
    ejercicios: [
      'Clasificar artículos en dos columnas (6 min).',
      'Completar un texto con el artículo adecuado (7 min).',
      'Cambiar determinados por indeterminados (7 min).',
    ],
    juego:
      '«¿Conocido o no?»: el maestro dice una frase y el curso decide si el artículo es determinado.',
    evaluacion: {
      hacer1: { que: 'Clasifica los artículos', medicion: 'conteo', meta: 8 },
      hacer2: { que: 'Usa el artículo que concuerda', medicion: 'conteo', meta: 6 },
      ser: { que: 'Trabaja con atención', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'el, un, la, una',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Cambia el artículo determinado por uno indeterminado.'],
          rotulos: ['el libro:', 'la casa:', 'los perros:', 'las flores:'],
        },
      ],
      bitacora: 'Una frase con «unos»: ________',
    },
    clave: ['un libro · una casa · unos perros · unas flores'],
  },
  {
    id: 'cl2-mayuscula',
    tema: /may[uú]scula/i,
    titulo: 'El uso de la mayúscula',
    reto: '¿Por qué «Bolivia» empieza con letra grande?',
    calentamiento: 'Escribir en el aire la mayúscula de su nombre.',
    explicacion:
      'Se escribe con mayúscula: al comienzo de un escrito, después de un punto, y en los nombres propios de personas, animales, lugares y ríos (Ana, Firulais, Cochabamba, Mamoré).',
    ejercicios: [
      'Encontrar las mayúsculas de un texto y decir por qué (6 min).',
      'Corregir un texto sin mayúsculas (7 min).',
      'Escribir los nombres de su familia y su ciudad (7 min).',
    ],
    juego:
      '«El detective de mayúsculas»: cada grupo busca errores de mayúscula en un cartel del maestro.',
    evaluacion: {
      hacer1: { que: 'Explica por qué va la mayúscula', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Corrige mayúsculas en un texto', medicion: 'conteo', meta: 6 },
      ser: { que: 'Revisa su escritura', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Letra grande',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Corrige: «ana vive en potosí. su perro se llama toby.»'],
          rotulos: ['Corregido:'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe con mayúscula.'],
          rotulos: ['Tu nombre:', 'Tu ciudad:', 'Un río de Bolivia:'],
        },
      ],
      bitacora: 'Hoy usé la mayúscula en: ________',
    },
    clave: [
      'Ana vive en Potosí. Su perro se llama Toby.',
      'Nombres propios con mayúscula inicial.',
    ],
  },
  {
    id: 'cl2-sinonimos',
    tema: /sin[oó]nimos/i,
    titulo: 'Sinónimos y analogías',
    reto: '¿Cómo dices «contento» sin decir «contento»?',
    calentamiento: 'Decir otra palabra para bonito, rápido y casa.',
    explicacion:
      'Los sinónimos son palabras que significan lo mismo o casi lo mismo: contento y alegre, casa y hogar. Una analogía es una relación entre dos pares: perro es a ladrar como gato es a maullar.',
    ejercicios: [
      'Unir palabras con su sinónimo (6 min).',
      'Cambiar una palabra repetida por un sinónimo (7 min).',
      'Completar analogías (7 min).',
    ],
    juego: '«Memoria de sinónimos»: tarjetas boca abajo; se gana el par si son sinónimos.',
    evaluacion: {
      hacer1: { que: 'Encuentra sinónimos', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Completa analogías', medicion: 'conteo', meta: 3 },
      ser: { que: 'Juega respetando las reglas', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Otra forma de decirlo',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe un sinónimo.'],
          columnas: ['Palabra', 'Sinónimo'],
          filas: [
            ['contento', ''],
            ['casa', ''],
            ['bonito', ''],
            ['rápido', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Completa la analogía.'],
          rotulos: ['Perro es a ladrar como gato es a...', 'Pájaro es a volar como pez es a...'],
        },
      ],
      bitacora: 'Un sinónimo nuevo que aprendí: ________',
    },
    clave: ['alegre · hogar · lindo · veloz', 'maullar · nadar'],
  },
  {
    id: 'cl2-conectores-secuencia',
    tema: /conectores de secuencia/i,
    titulo: 'Conectores de secuencia',
    reto: '¿Cómo cuentas tu mañana en orden?',
    calentamiento: 'Contar con mímica: primero me levanto, luego me lavo...',
    explicacion:
      'Los conectores de secuencia ordenan lo que pasa: primero, luego, después, más tarde, finalmente. Ayudan a que el lector entienda el orden de los hechos.',
    ejercicios: [
      'Subrayar los conectores de un relato (6 min).',
      'Ordenar hechos con los conectores (7 min).',
      'Escribir su mañana con cuatro conectores (7 min).',
    ],
    juego:
      '«El relato ordenado»: cuatro niños con carteles de conectores se ponen en orden y cuentan una historia.',
    evaluacion: {
      hacer1: { que: 'Reconoce conectores de secuencia', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Escribe un relato con conectores', medicion: 'niveles' },
      ser: { que: 'Colabora con el grupo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Primero, luego, finalmente',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Cuenta tu mañana.'],
          rotulos: ['Primero...', 'Luego...', 'Después...', 'Finalmente...'],
        },
      ],
      bitacora: 'El conector que más usé: ________',
    },
    clave: ['Cuatro hechos en orden, cada uno con su conector.'],
  },
  {
    id: 'cl2-conectores-contraste',
    tema: /conectores de contraste/i,
    titulo: 'Conectores de contraste',
    reto: '¿Qué palabra usas cuando algo no sale como esperabas?',
    calentamiento: 'Completar: «Quería jugar, pero...».',
    explicacion:
      'Los conectores de contraste unen dos ideas opuestas: pero, sin embargo, aunque. «Llovía, pero fuimos a la escuela.» «Aunque estaba cansado, terminó su tarea.»',
    ejercicios: [
      'Encontrar el contraste en cinco oraciones (6 min).',
      'Unir dos ideas con pero o aunque (7 min).',
      'Escribir tres oraciones con contraste (7 min).',
    ],
    juego: '«Pero...»: el maestro dice una idea y cada niño la termina con «pero».',
    evaluacion: {
      hacer1: { que: 'Reconoce conectores de contraste', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Une ideas opuestas con conectores', medicion: 'conteo', meta: 3 },
      ser: { que: 'Escucha a sus compañeros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'pero, aunque, sin embargo',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Une las ideas con pero o aunque.'],
          rotulos: [
            'Hacía frío / salimos al patio:',
            'Estudié / la prueba fue difícil:',
            'Es pequeño / es fuerte:',
          ],
        },
      ],
      bitacora: 'Mi oración con «sin embargo»: ________',
    },
    clave: [
      'Hacía frío, pero salimos al patio. · Aunque estudié, la prueba fue difícil. · Es pequeño, pero es fuerte.',
    ],
  },
  {
    id: 'cl2-signos',
    tema: /interrogaci[oó]n y exclamaci/i,
    titulo: 'Signos de interrogación y exclamación',
    reto: '¿Cómo sabes si alguien pregunta o grita en un texto?',
    calentamiento: 'Decir «ya llegó» como pregunta, como sorpresa y como noticia.',
    explicacion:
      'Los signos de interrogación (¿?) encierran una pregunta: ¿Cómo estás? Los de exclamación (¡!) encierran una emoción: ¡Qué alegría! En castellano se escriben al comienzo y al final.',
    ejercicios: [
      'Leer oraciones con la entonación correcta (6 min).',
      'Poner los signos que faltan (7 min).',
      'Escribir dos preguntas y dos exclamaciones (7 min).',
    ],
    juego: '«Pregunta o emoción»: el maestro lee y el curso levanta la tarjeta ¿? o ¡!.',
    evaluacion: {
      hacer1: { que: 'Lee con la entonación de cada signo', medicion: 'niveles' },
      hacer2: { que: 'Escribe los dos signos, al inicio y al final', medicion: 'conteo', meta: 4 },
      ser: { que: 'Participa con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: '¿? y ¡!',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Pon los signos que faltan.'],
          rotulos: ['Cómo te llamas', 'Qué lindo día', 'Dónde vives', 'Ganamos'],
        },
      ],
      bitacora: 'Una pregunta para mi familia: ________',
    },
    clave: ['¿Cómo te llamas? · ¡Qué lindo día! · ¿Dónde vives? · ¡Ganamos!'],
  },
  {
    id: 'cl2-ce-ci',
    tema: /\bce ?- ?ci\b/i,
    titulo: 'Uso de ce y ci',
    reto: '¿Por qué «cielo» suena como s?',
    calentamiento: 'Decir palabras con ce y ci: cena, cine, cebolla.',
    explicacion:
      'La c con e o i suena como s: cena, cebolla, cielo, cine. Con a, o, u suena como k: casa, cosa, cuna. Muchas palabras con ce y ci se aprenden leyendo.',
    ejercicios: [
      'Leer palabras con ce y ci (5 min).',
      'Completar con ce o ci (8 min).',
      'Escribir una oración con cebolla y cielo (7 min).',
    ],
    juego: '«Bingo de ce y ci»: cartillas con palabras; el maestro dicta y se marcan.',
    evaluacion: {
      hacer1: { que: 'Lee palabras con ce y ci', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Escribe ce o ci donde va', medicion: 'conteo', meta: 6 },
      ser: { que: 'Espera su turno', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'ce y ci',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa con ce o ci.'],
          rotulos: ['__bolla', '__elo', '__na', '__ne', 'do__', 'ga__la'],
        },
      ],
      bitacora: 'Mi palabra con ci: ________',
    },
    clave: ['cebolla · cielo · cena · cine · doce · gacela'],
  },
  {
    id: 'cl2-mapa-conceptual',
    tema: /mapa conceptual/i,
    titulo: 'El mapa conceptual',
    reto: '¿Cómo ordenarías todo lo que sabes de los animales en una sola hoja?',
    calentamiento: 'Decir palabras que van con «escuela».',
    explicacion:
      'El mapa conceptual organiza ideas: arriba va el tema principal, abajo las ideas que dependen de él, unidas con líneas y palabras de enlace (son, tienen, viven en). Sirve para estudiar y recordar.',
    ejercicios: [
      'Leer un mapa conceptual y explicarlo (6 min).',
      'Completar un mapa con las palabras que faltan (7 min).',
      'Armar un mapa de «Los animales» (7 min).',
    ],
    juego:
      '«El mapa humano»: cada niño es una idea y el grupo se ubica en forma de mapa con lanas.',
    evaluacion: {
      hacer1: { que: 'Explica un mapa conceptual', medicion: 'niveles' },
      hacer2: { que: 'Arma un mapa con tema e ideas', medicion: 'niveles' },
      ser: { que: 'Organiza su trabajo con orden', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi mapa',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa el mapa de «Los animales».'],
          columnas: ['Tema', 'Pueden ser', 'Ejemplo'],
          filas: [
            ['Los animales', 'domésticos', ''],
            ['', 'salvajes', ''],
          ],
        },
      ],
      bitacora: 'Un tema para mi próximo mapa: ________',
    },
    clave: ['Domésticos: perro, gato · Salvajes: jaguar, cóndor'],
  },
  {
    id: 'cl2-homografos',
    tema: /hom[oó]grafos/i,
    titulo: 'Palabras homógrafas',
    reto: '¿Qué significa «vela»? ¿Hay más de una respuesta?',
    calentamiento: 'Mostrar el dibujo de una vela de cumpleaños y el de un barco con vela.',
    explicacion:
      'Las palabras homógrafas se escriben igual pero significan cosas distintas: vela (para alumbrar) y vela (de barco); llama (fuego) y llama (animal). Se entiende cuál es por el resto de la oración.',
    ejercicios: [
      'Explicar los dos significados de cinco palabras (7 min).',
      'Escribir el significado en cada oración (7 min).',
      'Dibujar los dos sentidos de llama (6 min).',
    ],
    juego:
      '«Dos dibujos, una palabra»: el maestro dice una palabra y cada mitad del curso dibuja un significado.',
    evaluacion: {
      hacer1: { que: 'Da dos significados de una palabra', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Usa el contexto para elegir el significado', medicion: 'conteo', meta: 4 },
      ser: { que: 'Comparte sus ideas', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Iguales pero distintas',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['¿Qué significa la palabra en cada oración?'],
          rotulos: [
            'La llama come pasto:',
            'La llama de la vela quema:',
            'El banco de la plaza:',
            'Mamá va al banco:',
          ],
        },
      ],
      bitacora: 'Otra palabra con dos significados: ________',
    },
    clave: ['animal · fuego · asiento · lugar del dinero'],
  },
]

// 3.° de Primaria: tipos de texto (anécdota, mito, carta, texto científico),
// gramática (verbo, pronombres, clases de oraciones), ortografía (mp, mb, nv,
// tilde) y técnicas de estudio (subrayado, resumen, mapa semántico).
const C3 = [
  {
    id: 'cl3-comunicacion',
    tema: /comunicaci[oó]n verbal/i,
    titulo: 'Comunicación verbal y no verbal',
    reto: '¿Se puede decir «tengo frío» sin hablar?',
    calentamiento: '«Mímica»: un niño expresa una emoción sin palabras y el curso adivina.',
    explicacion:
      'Comunicarse es compartir ideas y sentimientos. La comunicación verbal usa palabras, habladas o escritas. La no verbal usa gestos, miradas, señales, colores y sonidos (el semáforo, el silbato, un abrazo). Para comunicarse hay emisor, mensaje y receptor.',
    ejercicios: [
      'Clasificar ejemplos en verbales y no verbales (6 min).',
      'Identificar emisor, mensaje y receptor en tres situaciones (7 min).',
      'Inventar una señal para el curso y explicarla (7 min).',
    ],
    juego:
      '«Sin palabras»: en grupos, transmitir un mensaje sólo con gestos; el otro grupo lo escribe.',
    evaluacion: {
      hacer1: { que: 'Distingue comunicación verbal y no verbal', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Reconoce emisor, mensaje y receptor', medicion: 'conteo', meta: 3 },
      ser: { que: 'Usa gestos respetuosos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Nos comunicamos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe «verbal» o «no verbal».'],
          columnas: ['Ejemplo', 'Tipo'],
          filas: [
            ['Una carta', ''],
            ['El semáforo', ''],
            ['Un saludo con la mano', ''],
            ['Una llamada', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Mamá me dice: «Lávate las manos».'],
          rotulos: ['Emisor:', 'Mensaje:', 'Receptor:'],
        },
      ],
      bitacora: 'Un gesto que usa mi familia: ________',
    },
    clave: ['verbal · no verbal · no verbal · verbal', 'Mamá · Lávate las manos · yo'],
  },
  {
    id: 'cl3-cuento',
    tema: /^el cuento/i,
    titulo: 'El cuento',
    reto: '¿Qué haría un zorrino si perdiera su olor?',
    calentamiento: '«Tres palabras»: con tres palabras al azar, inventar el comienzo de un cuento.',
    explicacion:
      'El cuento es una narración corta con personajes, lugar y tiempo. Tiene inicio, nudo y desenlace. El narrador cuenta los hechos; los personajes hablan en diálogos con raya. Para escribir uno: plan, borrador y versión final.',
    ejercicios: [
      'Leer un cuento y marcar inicio, nudo y desenlace (8 min).',
      'Identificar personajes principales y secundarios (5 min).',
      'Planificar un cuento propio (7 min).',
    ],
    juego:
      '«Dados de cuentos»: cada cara tiene un personaje o lugar; con tres tiradas se inventa un cuento.',
    evaluacion: {
      hacer1: { que: 'Reconoce las partes del cuento', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Escribe un cuento con plan y borrador', medicion: 'niveles' },
      ser: { que: 'Respeta el turno de los demás', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Escribo mi cuento',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Planifica tu cuento.'],
          columnas: ['Parte', 'Mi idea'],
          filas: [
            ['Personajes', ''],
            ['Lugar y tiempo', ''],
            ['Problema', ''],
            ['Solución', ''],
          ],
        },
        { tipo: 'lineas', instrucciones: ['Escribe el comienzo.'], rotulos: ['Había una vez...'] },
      ],
      bitacora: 'El título de mi cuento: ________',
    },
    clave: [
      'Plan completo con un problema y su solución.',
      'Comienzo que presenta personaje y lugar.',
    ],
  },
  {
    id: 'cl3-anecdota',
    tema: /an[eé]cdota/i,
    titulo: 'La anécdota',
    reto: '¿Qué cosa graciosa o rara te pasó alguna vez?',
    calentamiento: 'El maestro cuenta una anécdota corta de su infancia.',
    explicacion:
      'La anécdota es un relato breve de algo real, curioso o divertido que nos pasó o que le pasó a alguien. Se cuenta en primera persona y en pasado, en orden: qué pasó, dónde, con quién y cómo terminó.',
    ejercicios: [
      'Leer una anécdota y responder qué, dónde, con quién (7 min).',
      'Ordenar una anécdota revuelta (6 min).',
      'Escribir el borrador de una anécdota propia (7 min).',
    ],
    juego: '«¿Verdad o mentira?»: cada niño cuenta una anécdota y el curso adivina si es real.',
    evaluacion: {
      hacer1: { que: 'Cuenta una anécdota en orden', medicion: 'niveles' },
      hacer2: { que: 'Escribe una anécdota en pasado', medicion: 'niveles' },
      ser: { que: 'Escucha sin burlarse', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Me pasó a mí',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe una anécdota tuya.'],
          rotulos: ['¿Qué pasó?', '¿Dónde?', '¿Con quién?', '¿Cómo terminó?'],
        },
      ],
      bitacora: 'Contaré mi anécdota a: ________',
    },
    clave: ['Hechos reales, en pasado y en orden.'],
  },
  {
    id: 'cl3-exposicion',
    tema: /exposici[oó]n/i,
    titulo: 'La exposición oral',
    reto: '¿Qué sabes tú que podrías enseñar al curso?',
    calentamiento: 'Decir en 30 segundos qué es lo que más le gusta hacer.',
    explicacion:
      'Exponer es explicar un tema a otros. Partes: saludo y tema (introducción), lo que sé (desarrollo) y lo que aprendimos (cierre). Se prepara con una ficha de palabras clave y un dibujo o lámina. Se habla con voz alta, mirando al público.',
    ejercicios: [
      'Elegir un tema y anotar tres ideas (6 min).',
      'Hacer la ficha con palabras clave (7 min).',
      'Ensayar la exposición con la pareja (7 min).',
    ],
    juego:
      '«El minuto del experto»: por turnos, cada niño explica algo que sabe hacer en un minuto.',
    evaluacion: {
      hacer1: { que: 'Expone con introducción, desarrollo y cierre', medicion: 'niveles' },
      hacer2: { que: 'Usa su ficha sin leerla toda', medicion: 'niveles' },
      ser: { que: 'Escucha y pregunta con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi ficha para exponer',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Prepara tu exposición.'],
          rotulos: ['Mi tema:', 'Idea 1:', 'Idea 2:', 'Idea 3:', 'Para cerrar:'],
        },
      ],
      bitacora: 'Me sentí al exponer: ________',
    },
    clave: ['Tema, tres ideas cortas y un cierre.'],
  },
  {
    id: 'cl3-instructivo',
    tema: /instructivos?/i,
    titulo: 'Textos instructivos',
    reto: '¿Podrías explicar un juego para que lo juegue alguien que nunca lo vio?',
    calentamiento: 'Seguir una instrucción de tres pasos sin equivocarse.',
    explicacion:
      'El texto instructivo enseña a hacer algo: recetas, reglas de juego, manuales. Tiene título, materiales y pasos numerados. Usa verbos que ordenan (mezcla, corta) o en infinitivo (mezclar). Los dibujos ayudan a entender.',
    ejercicios: [
      'Leer un instructivo y marcar sus partes (6 min).',
      'Encontrar el paso que falta (6 min).',
      'Escribir las reglas de un juego del patio (8 min).',
    ],
    juego:
      '«Constructores»: un niño da instrucciones para armar una figura con bloques y otro la arma sin ver el modelo.',
    evaluacion: {
      hacer1: { que: 'Sigue instrucciones escritas', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Escribe un instructivo con pasos numerados', medicion: 'niveles' },
      ser: { que: 'Explica con paciencia', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Cómo se juega',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe las reglas de tu juego favorito.'],
          rotulos: ['Juego:', 'Materiales:', '1.', '2.', '3.', 'Gana quien:'],
        },
      ],
      bitacora: 'Jugué este juego con: ________',
    },
    clave: ['Materiales, pasos numerados con verbos y cómo se gana.'],
  },
  {
    id: 'cl3-lenguaje',
    tema: /^el lenguaje/i,
    titulo: 'El lenguaje y sus formas',
    reto: '¿Cuántas formas hay de decir «te quiero»?',
    calentamiento:
      'Decir «hola» en castellano, en el idioma originario de la región y con un gesto.',
    explicacion:
      'El lenguaje es la capacidad de comunicarnos. Puede ser verbal (oral o escrito) o no verbal (gestos, imágenes, señales). En Bolivia hay 37 idiomas oficiales: hablar en uno u otro es igual de valioso. Al hablar cuidamos el volumen, la claridad y el respeto.',
    ejercicios: [
      'Clasificar ejemplos en oral, escrito y no verbal (6 min).',
      'Contar oralmente un recuerdo con voz clara (7 min).',
      'Escribir el mismo mensaje en palabras y en dibujo (7 min).',
    ],
    juego:
      '«El mismo mensaje»: un grupo lo dice, otro lo escribe y otro lo dibuja; el curso compara.',
    evaluacion: {
      hacer1: { que: 'Reconoce formas del lenguaje', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Se expresa oralmente con claridad', medicion: 'niveles' },
      ser: { que: 'Valora los idiomas de Bolivia', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Muchas formas de decir',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe oral, escrito o no verbal.'],
          columnas: ['Ejemplo', 'Forma'],
          filas: [
            ['Un cuento contado', ''],
            ['Un letrero', ''],
            ['Un aplauso', ''],
            ['Un mensaje de texto', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe «hola» en otro idioma de Bolivia.'],
          rotulos: ['Hola:'],
        },
      ],
      bitacora: 'Un idioma que hablan en mi familia: ________',
    },
    clave: [
      'oral · escrito · no verbal · escrito',
      'Por ejemplo: kamisaraki (aymara), imaynalla (quechua)',
    ],
  },
  {
    id: 'cl3-historieta',
    tema: /historieta/i,
    titulo: 'La historieta',
    reto: '¿Cómo dibujas un grito? ¿Y un pensamiento?',
    calentamiento: 'Mostrar globos de distintas formas y adivinar qué expresan.',
    explicacion:
      'La historieta cuenta con viñetas (cuadros) que se leen en orden. Los globos muestran lo que dicen (globo normal), piensan (nube) o gritan (con picos). Las onomatopeyas imitan sonidos: ¡pum!, ¡zas! Hay un narrador en el recuadro de arriba.',
    ejercicios: [
      'Leer una historieta y nombrar sus elementos (6 min).',
      'Unir cada globo con lo que expresa (6 min).',
      'Hacer una historieta de cuatro viñetas (8 min).',
    ],
    juego:
      '«El globo correcto»: el maestro dice una frase y el curso dibuja en el aire el globo que va.',
    evaluacion: {
      hacer1: { que: 'Reconoce viñetas, globos y onomatopeyas', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Crea una historieta de cuatro viñetas', medicion: 'niveles' },
      ser: { que: 'Cuida y comparte materiales', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi historieta',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja tu historieta con globos y una onomatopeya.'],
          cuadros: ['Viñeta 1', 'Viñeta 2', 'Viñeta 3', 'Viñeta 4'],
        },
      ],
      bitacora: 'La onomatopeya que usé: ________',
    },
    clave: ['Cuatro viñetas en orden con globos y al menos una onomatopeya.'],
  },
  {
    id: 'cl3-literario',
    tema: /textos? literarios?/i,
    titulo: 'Textos literarios',
    reto: '¿Qué tienen en común un cuento, un poema y una adivinanza?',
    calentamiento: 'Decir una adivinanza, un trabalenguas y una copla.',
    explicacion:
      'Los textos literarios son creados para emocionar y hacer imaginar, no para informar. Hay narrativos (cuento, fábula, leyenda), líricos (poemas, coplas) y dramáticos (obras de teatro). Usan palabras bonitas y comparaciones: «sus ojos como estrellas».',
    ejercicios: [
      'Clasificar textos en narrativos, líricos o dramáticos (7 min).',
      'Encontrar comparaciones en un poema (6 min).',
      'Escribir una copla de cuatro versos (7 min).',
    ],
    juego:
      '«La feria literaria»: cada grupo presenta un texto (cuento, poema o diálogo) y el curso dice qué tipo es.',
    evaluacion: {
      hacer1: { que: 'Clasifica textos literarios', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Escribe una copla con comparación', medicion: 'niveles' },
      ser: { que: 'Aprecia lo que escriben otros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Leo y creo',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe narrativo, lírico o dramático.'],
          columnas: ['Texto', 'Tipo'],
          filas: [
            ['Un poema a la madre', ''],
            ['La leyenda del Ekeko', ''],
            ['Una obra de títeres', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe una copla a tu escuela.'],
          rotulos: ['Verso 1:', 'Verso 2:', 'Verso 3:', 'Verso 4:'],
        },
      ],
      bitacora: 'Mi texto literario favorito: ________',
    },
    clave: ['lírico · narrativo · dramático', 'Cuatro versos con una comparación.'],
  },
  {
    id: 'cl3-descriptivo',
    tema: /descriptivos?/i,
    titulo: 'Textos descriptivos',
    reto: '¿Puedes retratar a alguien sólo con palabras?',
    calentamiento: '«Retrato hablado»: describir a un personaje famoso hasta que lo adivinen.',
    explicacion:
      'Describir es retratar con palabras. Se observa con orden: de lo general a lo particular, de arriba hacia abajo. Se usan adjetivos y comparaciones. Al describir personas, se cuenta cómo son por fuera y por dentro, con respeto.',
    ejercicios: [
      'Leer la descripción de un paisaje y dibujarla (7 min).',
      'Agregar adjetivos a una descripción pobre (6 min).',
      'Describir un lugar de su comunidad (7 min).',
    ],
    juego: '«El dibujante ciego»: uno describe una lámina y la pareja la dibuja sin verla.',
    evaluacion: {
      hacer1: { que: 'Describe con orden', medicion: 'niveles' },
      hacer2: { que: 'Usa adjetivos y comparaciones', medicion: 'conteo', meta: 5 },
      ser: { que: 'Describe a los demás con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Retrato con palabras',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Describe un lugar de tu comunidad.'],
          rotulos: [
            'Lugar:',
            'Cómo es en general:',
            'Qué hay cerca:',
            'Colores y sonidos:',
            'Se parece a:',
          ],
        },
      ],
      bitacora: 'La comparación más bonita que escribí: ________',
    },
    clave: ['Descripción en orden con adjetivos y una comparación con «como».'],
  },
  {
    id: 'cl3-leyenda',
    tema: /leyenda/i,
    titulo: 'La leyenda',
    reto: '¿Qué historias se cuentan de tu pueblo o de tu ciudad?',
    calentamiento: 'Escuchar la leyenda de la kantuta.',
    explicacion:
      'La leyenda es un relato tradicional que mezcla hechos reales y fantásticos. Explica el origen de algo de nuestra tierra. Tiene personajes, lugar conocido y un mensaje. Se cuenta de abuelos a nietos y cambia un poco cada vez.',
    ejercicios: [
      'Leer una leyenda y anotar qué explica (7 min).',
      'Separar lo real de lo fantástico (6 min).',
      'Recontar la leyenda con sus palabras (7 min).',
    ],
    juego:
      '«El narrador de la comunidad»: un niño cuenta una leyenda que le contaron en casa y el curso le pregunta.',
    evaluacion: {
      hacer1: { que: 'Explica qué origen cuenta la leyenda', medicion: 'niveles' },
      hacer2: { que: 'Recuenta la leyenda en orden', medicion: 'niveles' },
      ser: { que: 'Valora las historias de su comunidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Relatos de nuestra tierra',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa sobre la leyenda que leíste.'],
          columnas: ['Pregunta', 'Respuesta'],
          filas: [
            ['¿Qué explica?', ''],
            ['¿Dónde pasa?', ''],
            ['Algo real', ''],
            ['Algo fantástico', ''],
          ],
        },
      ],
      bitacora: 'Una leyenda que me contaron en casa: ________',
    },
    clave: ['Respuestas tomadas de la leyenda leída, con un hecho real y uno mágico.'],
  },
  {
    id: 'cl3-verbo',
    tema: /^el verbo$/i,
    titulo: 'El verbo',
    reto: '¿Cuántas acciones haces desde que te levantas?',
    calentamiento: '«Estatuas en acción»: el maestro dice un verbo y todos lo actúan.',
    explicacion:
      'El verbo expresa acciones (correr), estados (estar) o fenómenos (llover). Su forma base es el infinitivo, que termina en -ar, -er o -ir: cantar, comer, vivir. Cambia según la persona y el tiempo.',
    ejercicios: [
      'Subrayar los verbos de un texto (6 min).',
      'Escribir el infinitivo de verbos conjugados (7 min).',
      'Clasificar verbos en -ar, -er, -ir (7 min).',
    ],
    juego: '«Las tres cajas»: tarjetas con verbos; cada grupo las pone en la caja -ar, -er o -ir.',
    evaluacion: {
      hacer1: { que: 'Reconoce verbos en un texto', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Escribe el infinitivo', medicion: 'conteo', meta: 6 },
      ser: { que: 'Trabaja en orden con su grupo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Acciones',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe el infinitivo y su terminación.'],
          columnas: ['Verbo', 'Infinitivo', '-ar, -er o -ir'],
          filas: [
            ['corrió', '', ''],
            ['canto', '', ''],
            ['vivimos', '', ''],
            ['saltan', '', ''],
          ],
        },
      ],
      bitacora: 'Un verbo que hago todos los días: ________',
    },
    clave: ['correr -er · cantar -ar · vivir -ir · saltar -ar'],
  },
  {
    id: 'cl3-tiempos-verbales',
    tema: /tiempos verbales/i,
    titulo: 'Los tiempos verbales',
    reto: '¿Qué hiciste ayer, qué haces hoy y qué harás mañana?',
    calentamiento:
      'Línea del tiempo en el piso: ayer, hoy, mañana; saltar según el verbo que dice el maestro.',
    explicacion:
      'El verbo dice cuándo ocurre la acción: pasado (ayer jugué), presente (hoy juego) y futuro (mañana jugaré). Palabras como ayer, hoy y mañana ayudan a saber el tiempo.',
    ejercicios: [
      'Clasificar verbos por su tiempo (6 min).',
      'Cambiar oraciones de presente a pasado y futuro (7 min).',
      'Escribir tres oraciones sobre su fin de semana (7 min).',
    ],
    juego: '«Salta al tiempo»: el maestro dice un verbo y los niños saltan a ayer, hoy o mañana.',
    evaluacion: {
      hacer1: { que: 'Reconoce el tiempo del verbo', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Conjuga en los tres tiempos', medicion: 'conteo', meta: 6 },
      ser: { que: 'Juega con cuidado', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Ayer, hoy, mañana',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe el verbo en cada tiempo (yo).'],
          columnas: ['Verbo', 'Pasado', 'Presente', 'Futuro'],
          filas: [
            ['comer', '', '', ''],
            ['saltar', '', '', ''],
            ['escribir', '', '', ''],
          ],
        },
      ],
      bitacora: 'Mañana yo ________',
    },
    clave: ['comí, como, comeré · salté, salto, saltaré · escribí, escribo, escribiré'],
  },
  {
    id: 'cl3-cientifico',
    tema: /cient[ií]fico/i,
    titulo: 'El texto científico',
    reto: '¿Por qué la papa se pone verde al sol?',
    calentamiento: 'Hacer una pregunta curiosa sobre la naturaleza.',
    explicacion:
      'El texto científico explica fenómenos de la naturaleza con datos comprobados. Tiene título, explicación clara, palabras técnicas y a veces dibujos o tablas. No usa opiniones. Para entenderlo: leer, subrayar las palabras nuevas y buscar su significado.',
    ejercicios: [
      'Leer un texto sobre el ciclo del agua (7 min).',
      'Subrayar palabras técnicas y explicarlas (6 min).',
      'Escribir lo que aprendieron en tres oraciones (7 min).',
    ],
    juego: '«Pequeños científicos»: cada grupo explica un experimento sencillo con sus pasos.',
    evaluacion: {
      hacer1: { que: 'Explica el tema del texto científico', medicion: 'niveles' },
      hacer2: { que: 'Escribe un texto corto con datos', medicion: 'niveles' },
      ser: { que: 'Pregunta con curiosidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Leo como científico',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Explica el ciclo del agua en orden.'],
          rotulos: ['1. Evaporación:', '2. Condensación:', '3. Precipitación:'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe una palabra técnica nueva.'],
          rotulos: ['Palabra y significado:'],
        },
      ],
      bitacora: 'Una pregunta que me quedó: ________',
    },
    clave: ['El agua sube como vapor · forma nubes · cae como lluvia.'],
  },
  {
    id: 'cl3-mito',
    tema: /\bmito\b/i,
    titulo: 'El mito',
    reto: '¿Cómo creían los antiguos que nació el sol?',
    calentamiento: 'Escuchar el comienzo del mito de Wiracocha y el lago Titicaca.',
    explicacion:
      'El mito es un relato antiguo que explica el origen del mundo, de los seres humanos o de la naturaleza. Sus personajes son dioses o seres sobrenaturales. Se diferencia de la leyenda porque la leyenda cuenta hechos de un lugar con personajes más humanos.',
    ejercicios: [
      'Leer un mito andino y decir qué explica (7 min).',
      'Comparar mito y leyenda en una tabla (6 min).',
      'Responder preguntas literales e inferenciales (7 min).',
    ],
    juego: '«¿Mito o leyenda?»: el maestro cuenta un resumen y los grupos deciden qué es.',
    evaluacion: {
      hacer1: { que: 'Explica qué origen cuenta el mito', medicion: 'niveles' },
      hacer2: { que: 'Diferencia mito y leyenda', medicion: 'conteo', meta: 3 },
      ser: { que: 'Respeta las creencias de los pueblos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mitos de nuestros pueblos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Compara.'],
          columnas: ['', 'Mito', 'Leyenda'],
          filas: [
            ['¿Qué explica?', '', ''],
            ['Personajes', '', ''],
            ['Ejemplo', '', ''],
          ],
        },
      ],
      bitacora: 'El mito que más me gustó: ________',
    },
    clave: [
      'Mito: origen del mundo, dioses, Wiracocha · Leyenda: un lugar o costumbre, personas, la kantuta',
    ],
  },
  {
    id: 'cl3-violencia',
    tema: /violencia|abuela grillo/i,
    titulo: 'Leemos para prevenir la violencia',
    reto: '¿Qué haces cuando alguien te trata mal?',
    calentamiento:
      '«Semáforo de trato»: el maestro dice una situación y el curso muestra verde (buen trato) o rojo.',
    explicacion:
      'Algunos textos nos ayudan a pensar en cómo nos tratamos. En «La abuela Grillo» un pueblo quiere quedarse con el canto de la abuela, que trae la lluvia, sólo para sí. Leer nos permite decir qué está bien y qué no, y a quién pedir ayuda: la familia, el maestro, la Defensoría.',
    ejercicios: [
      'Leer el texto y responder qué pasa y por qué (8 min).',
      'Distinguir acciones de buen trato y de maltrato (6 min).',
      'Escribir un mensaje de buen trato para el curso (6 min).',
    ],
    juego: '«El círculo del buen trato»: cada niño dice algo bueno de su compañero de la derecha.',
    evaluacion: {
      hacer1: { que: 'Comprende el mensaje del texto', medicion: 'niveles' },
      hacer2: { que: 'Escribe un mensaje de buen trato', medicion: 'niveles' },
      ser: { que: 'Trata bien a sus compañeros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Buen trato',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V si es buen trato y F si no lo es.'],
          frases: [
            'Ayudar a quien se cae.',
            'Poner apodos que duelen.',
            'Pedir permiso para tomar algo.',
            'Empujar en la fila.',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe a quién puedes pedir ayuda.'],
          rotulos: ['Puedo pedir ayuda a:'],
        },
      ],
      bitacora: 'Mi mensaje de buen trato: ________',
    },
    clave: ['V · F · V · F', 'Por ejemplo: mi familia, mi maestro, la Defensoría de la Niñez.'],
  },
  {
    id: 'cl3-oracion',
    tema: /^la oraci[oó]n$/i,
    titulo: 'La oración',
    reto: '¿Es una oración «el perro grande»?',
    calentamiento: 'El maestro dice frases y el curso decide si están completas.',
    explicacion:
      'La oración es un conjunto de palabras con sentido completo. Tiene sujeto (de quién se habla) y predicado (lo que se dice). El núcleo del sujeto es un sustantivo y el del predicado, un verbo. Empieza con mayúscula y termina con punto.',
    ejercicios: [
      'Separar frases y oraciones (6 min).',
      'Encontrar sujeto, predicado y sus núcleos (8 min).',
      'Completar frases para que sean oraciones (6 min).',
    ],
    juego:
      '«Arma la oración»: cada grupo recibe palabras sueltas y arma la oración más larga posible.',
    evaluacion: {
      hacer1: { que: 'Distingue frase y oración', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Encuentra los núcleos', medicion: 'conteo', meta: 4 },
      ser: { que: 'Colabora en su grupo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Sujeto y predicado',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe el núcleo del sujeto y del predicado.'],
          columnas: ['Oración', 'Núcleo sujeto', 'Núcleo predicado'],
          filas: [
            ['El cóndor vuela alto.', '', ''],
            ['Mi abuela teje aguayos.', '', ''],
            ['Los niños cantan.', '', ''],
          ],
        },
      ],
      bitacora: 'Escribí esta oración: ________',
    },
    clave: ['cóndor / vuela · abuela / teje · niños / cantan'],
  },
  {
    id: 'cl3-clases-oraciones',
    tema: /clases de oraciones|oraci[oó]n y sus clases/i,
    titulo: 'Clases de oraciones',
    reto: '¿Cómo pides algo, cómo preguntas y cómo te sorprendes?',
    calentamiento: 'Decir la misma idea como afirmación, pregunta y exclamación.',
    explicacion:
      'Según lo que queremos decir, las oraciones son: enunciativas (afirman o niegan: «Hoy llueve», «No hay clases»), interrogativas (preguntan: ¿Vienes?), exclamativas (emoción: ¡Qué frío!), imperativas (ordenan: Cierra la puerta) y desiderativas (deseo: Ojalá gane).',
    ejercicios: [
      'Clasificar diez oraciones (7 min).',
      'Transformar una oración en las cinco clases (7 min).',
      'Escribir una de cada clase (6 min).',
    ],
    juego:
      '«La ruleta de oraciones»: gira la ruleta con las clases y el niño dice una oración de esa clase.',
    evaluacion: {
      hacer1: { que: 'Clasifica oraciones', medicion: 'conteo', meta: 8 },
      hacer2: { que: 'Escribe oraciones de cada clase', medicion: 'conteo', meta: 5 },
      ser: { que: 'Da órdenes con amabilidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Cinco clases',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe la clase de oración.'],
          columnas: ['Oración', 'Clase'],
          filas: [
            ['¿Dónde vives?', ''],
            ['Ojalá salga el sol.', ''],
            ['Cierra la ventana.', ''],
            ['¡Qué rico!', ''],
            ['El río crece.', ''],
          ],
        },
      ],
      bitacora: 'Mi oración desiderativa: ________',
    },
    clave: ['interrogativa · desiderativa · imperativa · exclamativa · enunciativa'],
  },
  {
    id: 'cl3-tilde',
    tema: /\btilde\b/i,
    titulo: 'La tilde',
    reto: '¿Es lo mismo «papa» que «papá»?',
    calentamiento: 'Decir papa y papá, sabana y sábana, golpeando la sílaba fuerte.',
    explicacion:
      'La tilde marca la sílaba fuerte. Agudas (fuerte la última) llevan tilde si terminan en n, s o vocal: camión. Graves (penúltima) si NO terminan en n, s o vocal: árbol. Esdrújulas (antepenúltima) siempre: brújula. Leerla bien cambia el significado.',
    ejercicios: [
      'Leer pares de palabras que cambian con la tilde (6 min).',
      'Clasificar en agudas, graves y esdrújulas (7 min).',
      'Poner tilde donde falta en un texto (7 min).',
    ],
    juego:
      '«El juez de la tilde»: el maestro escribe palabras y los grupos levantan la tarjeta «sí lleva» o «no lleva».',
    evaluacion: {
      hacer1: { que: 'Lee la sílaba tónica correctamente', medicion: 'niveles' },
      hacer2: { que: 'Aplica las reglas de la tilde', medicion: 'conteo', meta: 8 },
      ser: { que: 'Corrige con respeto los errores de otros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Con tilde o sin tilde',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Clasifica y escribe con tilde si va.'],
          columnas: ['Palabra', 'Clase', 'Bien escrita'],
          filas: [
            ['cancion', '', ''],
            ['arbol', '', ''],
            ['brujula', '', ''],
            ['mesa', '', ''],
            ['reloj', '', ''],
          ],
        },
      ],
      bitacora: 'Una palabra que cambia con tilde: ________',
    },
    clave: ['aguda, canción · grave, árbol · esdrújula, brújula · grave, mesa · aguda, reloj'],
  },
  {
    id: 'cl3-carta',
    tema: /\bcarta\b/i,
    titulo: 'La carta',
    reto: '¿A quién le escribirías una carta que tardara una semana en llegar?',
    calentamiento: 'Leer una carta corta del maestro al curso.',
    explicacion:
      'La carta es un mensaje escrito para alguien que está lejos. Partes: lugar y fecha, destinatario y saludo («Querida tía:»), cuerpo (lo que queremos contar), despedida y firma. El sobre lleva el nombre y la dirección.',
    ejercicios: [
      'Señalar las partes de una carta (6 min).',
      'Ordenar una carta revuelta (6 min).',
      'Escribir una carta a un familiar (8 min).',
    ],
    juego: '«El correo del curso»: cada niño escribe una nota amable a un compañero sorteado.',
    evaluacion: {
      hacer1: { que: 'Reconoce las partes de la carta', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Escribe una carta con todas sus partes', medicion: 'niveles' },
      ser: { que: 'Escribe mensajes amables', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi carta',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe una carta a alguien que quieres.'],
          rotulos: ['Lugar y fecha:', 'Saludo:', 'Cuerpo:', '', 'Despedida:', 'Firma:'],
        },
      ],
      bitacora: 'Mi carta es para: ________',
    },
    clave: ['Carta con lugar y fecha, saludo, cuerpo, despedida y firma.'],
  },
  {
    id: 'cl3-caligrama',
    tema: /caligrama/i,
    titulo: 'El caligrama',
    reto: '¿Se puede escribir un poema con forma de árbol?',
    calentamiento: 'Mostrar un caligrama y adivinar de qué trata sólo por su forma.',
    explicacion:
      'El caligrama es un poema cuyas palabras forman el dibujo de lo que dice: un poema a la lluvia escrito en gotas, uno al sol en rayos. Primero se escribe el poema y después se acomoda sobre el contorno del dibujo.',
    ejercicios: [
      'Leer un caligrama siguiendo su forma (5 min).',
      'Escribir un poema corto de cuatro versos (8 min).',
      'Acomodar el poema en un dibujo (7 min).',
    ],
    juego: '«Galería de caligramas»: se cuelgan y el curso adivina el tema antes de leerlos.',
    evaluacion: {
      hacer1: { que: 'Lee un caligrama', medicion: 'cotejo' },
      hacer2: { que: 'Crea un caligrama con su poema', medicion: 'niveles' },
      ser: { que: 'Valora la creatividad de otros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi caligrama',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tu poema primero.'],
          rotulos: ['Tema:', 'Verso 1:', 'Verso 2:', 'Verso 3:', 'Verso 4:'],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja el contorno y escribe el poema encima.'],
          cuadros: ['Mi caligrama'],
        },
      ],
      bitacora: 'La forma de mi caligrama: ________',
    },
    clave: ['Un poema de cuatro versos escrito sobre la forma de su tema.'],
  },
  {
    id: 'cl3-pronombres',
    tema: /pronombres/i,
    titulo: 'Los pronombres personales',
    reto: '¿Cómo cuentas algo sin repetir el nombre de la persona?',
    calentamiento: 'Señalar: yo (a sí mismo), tú (al compañero), él o ella (a otro).',
    explicacion:
      'Los pronombres personales reemplazan al nombre para no repetirlo: yo, tú, él, ella, nosotros, nosotras, ustedes, ellos, ellas. «Ana juega. Ana ríe.» se dice mejor «Ana juega. Ella ríe.»',
    ejercicios: [
      'Señalar pronombres en un texto (6 min).',
      'Reemplazar nombres repetidos por pronombres (8 min).',
      'Escribir oraciones con cinco pronombres (6 min).',
    ],
    juego:
      '«¿Quién es?»: el maestro dice «ella salta» y todas las niñas saltan; «nosotros» y todos.',
    evaluacion: {
      hacer1: { que: 'Reconoce pronombres', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Reemplaza nombres por pronombres', medicion: 'conteo', meta: 4 },
      ser: { que: 'Participa con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'yo, tú, él',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Cambia el nombre subrayado por un pronombre.'],
          rotulos: [
            'Luis come. Luis duerme.',
            'Ana y Sara cantan. Ana y Sara bailan.',
            'Mi papá y yo vamos. Mi papá y yo volvemos.',
          ],
        },
      ],
      bitacora: 'El pronombre que uso para mí: ________',
    },
    clave: ['Él duerme. · Ellas bailan. · Nosotros volvemos.'],
  },
  {
    id: 'cl3-series',
    tema: /series de palabras/i,
    titulo: 'Series de palabras',
    reto: '¿Qué palabra no va: perro, gato, mesa, vaca?',
    calentamiento:
      '«El intruso»: el maestro dice cuatro palabras y el curso encuentra la que no va.',
    explicacion:
      'Una serie es un grupo de palabras que tienen una relación: son frutas, son herramientas, son colores. Encontrar la relación ayuda a pensar y a ordenar el vocabulario.',
    ejercicios: [
      'Encontrar el intruso en cinco series (6 min).',
      'Nombrar la relación de cada serie (7 min).',
      'Completar series con dos palabras más (7 min).',
    ],
    juego:
      '«Categorías»: el maestro dice una categoría y por turnos se nombra una palabra sin repetir.',
    evaluacion: {
      hacer1: { que: 'Encuentra la palabra que no va', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Nombra la relación de una serie', medicion: 'conteo', meta: 4 },
      ser: { que: 'Espera su turno', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: '¿Cuál no va?',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe la palabra que no va y la relación.'],
          columnas: ['Serie', 'No va', 'Son...'],
          filas: [
            ['perro, gato, mesa, vaca', '', ''],
            ['rojo, azul, pera, verde', '', ''],
            ['martillo, sierra, sol, clavo', '', ''],
          ],
        },
      ],
      bitacora: 'Una serie que inventé: ________',
    },
    clave: ['mesa, animales · pera, colores · sol, herramientas'],
  },
  {
    id: 'cl3-articulo-sustantivo',
    tema: /art[ií]culo y el sustantivo/i,
    titulo: 'Artículo y sustantivo van de acuerdo',
    reto: '¿Por qué suena mal «los casa»?',
    calentamiento: 'El maestro dice frases sin concordancia y el curso las corrige.',
    explicacion:
      'El artículo y el sustantivo deben coincidir en género (masculino o femenino) y número (singular o plural): el perro, los perros, la casa, las casas. Ojo con palabras como «el agua» (femenina, pero va con el por sonido).',
    ejercicios: [
      'Corregir frases sin concordancia (7 min).',
      'Unir artículos con sustantivos (6 min).',
      'Escribir un párrafo y revisar la concordancia (7 min).',
    ],
    juego: '«Parejas»: cada niño tiene un artículo o un sustantivo y busca a su pareja correcta.',
    evaluacion: {
      hacer1: { que: 'Detecta errores de concordancia', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Escribe con concordancia', medicion: 'niveles' },
      ser: { que: 'Revisa su escritura', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'De acuerdo',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Corrige.'],
          rotulos: ['los casa:', 'la perros:', 'el flores:', 'las libro:'],
        },
      ],
      bitacora: 'Revisé la concordancia de: ________',
    },
    clave: ['las casas · los perros · las flores · los libros (o el libro)'],
  },
  {
    id: 'cl3-coma',
    tema: /\bla coma\b/i,
    titulo: 'La coma y el punto y aparte',
    reto: '¿Qué cambia entre «Vamos a comer, niños» y «Vamos a comer niños»?',
    calentamiento: 'Leer una frase sin comas y luego con comas.',
    explicacion:
      'La coma marca una pausa corta: separa elementos de una lista (papa, oca, chuño) y el nombre de a quién hablamos (Ana, ven). El punto y aparte termina un párrafo: lo que sigue empieza en otro renglón, con otra idea.',
    ejercicios: [
      'Poner comas en listas (6 min).',
      'Separar un texto en dos párrafos (7 min).',
      'Escribir una lista de compras con comas (7 min).',
    ],
    juego:
      '«La pausa»: un niño lee y el curso aplaude en cada coma y golpea la mesa en cada punto.',
    evaluacion: {
      hacer1: { que: 'Usa comas en una enumeración', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Separa un texto en párrafos', medicion: 'niveles' },
      ser: { que: 'Lee respetando pausas', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Pausas',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Pon las comas.'],
          rotulos: [
            'Compré papa oca chuño y queso.',
            'Luis ven a jugar.',
            'Tengo lápiz goma regla y cuaderno.',
          ],
        },
      ],
      bitacora: 'Mi lista con comas: ________',
    },
    clave: ['papa, oca, chuño y queso · Luis, ven a jugar. · lápiz, goma, regla y cuaderno'],
  },
  {
    id: 'cl3-diminutivos',
    tema: /diminutiv/i,
    titulo: 'Diminutivos y aumentativos',
    reto: '¿Cómo le dices a un perro muy pequeño? ¿Y a uno muy grande?',
    calentamiento: 'Decir el nombre de objetos en chiquito: casita, mesita.',
    explicacion:
      'Los diminutivos indican algo pequeño o con cariño: -ito, -ita, -illo (casita, perrito). Los aumentativos indican algo grande: -ón, -ona, -ote, -azo (casona, perrazo, librote).',
    ejercicios: [
      'Formar diminutivos de diez palabras (6 min).',
      'Formar aumentativos (7 min).',
      'Escribir una oración con un diminutivo y un aumentativo (7 min).',
    ],
    juego:
      '«Pequeño o grande»: el maestro dice una palabra y el gesto (manos juntas o separadas) indica cuál formar.',
    evaluacion: {
      hacer1: { que: 'Forma diminutivos', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Forma aumentativos', medicion: 'conteo', meta: 5 },
      ser: { que: 'Usa los diminutivos con cariño, no para burlarse', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Chiquito y grandote',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe el diminutivo y el aumentativo.'],
          columnas: ['Palabra', 'Diminutivo', 'Aumentativo'],
          filas: [
            ['casa', '', ''],
            ['perro', '', ''],
            ['libro', '', ''],
            ['zapato', '', ''],
          ],
        },
      ],
      bitacora: 'Mi palabra en diminutivo: ________',
    },
    clave: ['casita, casona · perrito, perrazo · librito, librote · zapatito, zapatón'],
  },
  {
    id: 'cl3-silabas',
    tema: /tris[ií]labas|tetras[ií]labas/i,
    titulo: 'Palabras trisílabas y tetrasílabas',
    reto: '¿Cuántas sílabas tiene tu nombre?',
    calentamiento: 'Aplaudir las sílabas de los nombres del curso.',
    explicacion:
      'Según cuántas sílabas tienen, las palabras son: monosílabas (sol), bisílabas (ca-sa), trisílabas (pe-lo-ta) y tetrasílabas (ma-ri-po-sa). Separamos sílabas aplaudiendo.',
    ejercicios: [
      'Separar en sílabas diez palabras (7 min).',
      'Clasificar por número de sílabas (6 min).',
      'Buscar dos trisílabas y dos tetrasílabas en un texto (7 min).',
    ],
    juego:
      '«Aplausos»: el maestro dice una palabra y el curso aplaude sus sílabas; quien se equivoca da un salto.',
    evaluacion: {
      hacer1: { que: 'Separa palabras en sílabas', medicion: 'conteo', meta: 8 },
      hacer2: { que: 'Clasifica por número de sílabas', medicion: 'conteo', meta: 6 },
      ser: { que: 'Participa con alegría', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Cuento sílabas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Separa y cuenta las sílabas.'],
          columnas: ['Palabra', 'Sílabas', 'Cuántas'],
          filas: [
            ['pelota', '', ''],
            ['mariposa', '', ''],
            ['sol', '', ''],
            ['ventana', '', ''],
            ['bicicleta', '', ''],
          ],
        },
      ],
      bitacora: 'Mi nombre tiene ___ sílabas.',
    },
    clave: ['pe-lo-ta 3 · ma-ri-po-sa 4 · sol 1 · ven-ta-na 3 · bi-ci-cle-ta 5'],
  },
  {
    id: 'cl3-mp-mb',
    tema: /\bmp\b|\bmb\b/i,
    titulo: 'Uso de mp y mb',
    reto: '¿Se escribe «canpo» o «campo»?',
    calentamiento: 'Decir palabras con mp y mb: campo, tambor, sombra.',
    explicacion:
      'Antes de p y de b siempre se escribe m, nunca n: campo, tiempo, lámpara, tambor, hombre, sombrero.',
    ejercicios: [
      'Completar con m o n (7 min).',
      'Buscar palabras con mp y mb en un texto (6 min).',
      'Escribir una oración con tres palabras con mb (7 min).',
    ],
    juego:
      '«El tambor»: cada vez que el maestro dice una palabra con mb o mp, el curso toca un tambor imaginario.',
    evaluacion: {
      hacer1: { que: 'Escribe m antes de p y b', medicion: 'conteo', meta: 8 },
      hacer2: { que: 'Encuentra palabras con mp y mb', medicion: 'conteo', meta: 4 },
      ser: { que: 'Revisa su ortografía', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'm antes de p y b',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa con m o n.'],
          rotulos: ['ca_po', 'ta_bor', 'so_bra', 'tie_po', 'cara_bola', 'co_prar'],
        },
      ],
      bitacora: 'Mi palabra con mb: ________',
    },
    clave: ['campo · tambor · sombra · tiempo · carambola · comprar'],
  },
  {
    id: 'cl3-adjetivo',
    tema: /adjetivo/i,
    titulo: 'Género y número del adjetivo',
    reto: '¿Se dice «las llamas blanco» o «las llamas blancas»?',
    calentamiento: 'Describir un objeto con un adjetivo y cambiarlo a plural.',
    explicacion:
      'El adjetivo dice cómo es el sustantivo y concuerda con él en género y número: gato negro, gata negra, gatos negros. Algunos adjetivos no cambian de género: alegre, feliz, grande.',
    ejercicios: [
      'Cambiar el género y el número de adjetivos (7 min).',
      'Corregir frases sin concordancia (6 min).',
      'Describir un animal con cuatro adjetivos (7 min).',
    ],
    juego:
      '«El adjetivo viajero»: el maestro dice un sustantivo y el curso agrega un adjetivo que concuerde.',
    evaluacion: {
      hacer1: { que: 'Cambia género y número del adjetivo', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Escribe frases con concordancia', medicion: 'niveles' },
      ser: { que: 'Usa adjetivos respetuosos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Así son',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Masculino', 'Femenino', 'Plural'],
          filas: [
            ['blanco', '', ''],
            ['bonito', '', ''],
            ['alegre', '', ''],
          ],
        },
      ],
      bitacora: 'Cuatro adjetivos para mi mascota: ________',
    },
    clave: ['blanca, blancos · bonita, bonitos · alegre, alegres'],
  },
  {
    id: 'cl3-nv-nf',
    tema: /\bnv\b|\bnf\b/i,
    titulo: 'Uso de nv y nf',
    reto: '¿Se escribe «enbío» o «envío»?',
    calentamiento: 'Decir palabras con nv y nf: invierno, enfermo.',
    explicacion:
      'Después de n se escribe v, no b: invierno, envase, invitar, convivir. Antes de f se escribe n, no m: enfermo, confianza, infancia.',
    ejercicios: [
      'Completar con nv o nb (7 min).',
      'Completar con nf o mf (6 min).',
      'Escribir una invitación usando invitar y convivir (7 min).',
    ],
    juego: '«El dictado relámpago»: cinco palabras dictadas; se corrigen entre parejas.',
    evaluacion: {
      hacer1: { que: 'Escribe v después de n', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Escribe n antes de f', medicion: 'conteo', meta: 4 },
      ser: { que: 'Corrige con respeto al compañero', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'nv y nf',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa con nv o nf.'],
          rotulos: ['i__ierno', 'e__ermo', 'co__ivir', 'co__ianza', 'e__ase', 'i__ancia'],
        },
      ],
      bitacora: 'Una palabra con nv: ________',
    },
    clave: ['invierno · enfermo · convivir · confianza · envase · infancia'],
  },
  {
    id: 'cl3-conectores-causa',
    tema: /conectores de causa/i,
    titulo: 'Conectores de causa',
    reto: '¿Por qué llegaste tarde? Responde con una sola oración.',
    calentamiento: 'Completar: «No salí al recreo porque...».',
    explicacion:
      'Los conectores de causa explican por qué pasa algo: porque, ya que, puesto que, debido a. «No hubo clases porque llovió mucho.»',
    ejercicios: [
      'Encontrar la causa y el efecto en cinco oraciones (7 min).',
      'Unir ideas con porque y ya que (6 min).',
      'Escribir tres causas de algo que le pasó (7 min).',
    ],
    juego: '«¿Por qué?»: un niño dice un hecho y otro inventa la causa con un conector.',
    evaluacion: {
      hacer1: { que: 'Reconoce causa y efecto', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Usa conectores de causa', medicion: 'conteo', meta: 3 },
      ser: { que: 'Escucha las explicaciones de otros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Porque, ya que',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Une las ideas con porque o ya que.'],
          rotulos: [
            'Me abrigué / hacía frío:',
            'Las plantas crecen / las regamos:',
            'Estoy feliz / es mi cumpleaños:',
          ],
        },
      ],
      bitacora: 'Estoy aquí porque ________',
    },
    clave: [
      'Me abrigué porque hacía frío. · Las plantas crecen porque las regamos. · Estoy feliz ya que es mi cumpleaños.',
    ],
  },
  {
    id: 'cl3-subrayado',
    tema: /subrayado/i,
    titulo: 'El subrayado',
    reto: '¿Cómo encuentras lo más importante de un texto?',
    calentamiento: 'Leer un párrafo y decir en una palabra de qué trata.',
    explicacion:
      'Subrayar es marcar sólo las ideas importantes de un texto. Primero se lee todo, después se pregunta «¿de qué trata?» y se subraya la idea principal de cada párrafo. No se subraya todo: sólo lo necesario para recordar.',
    ejercicios: [
      'Leer un texto corto completo (5 min).',
      'Subrayar la idea principal de cada párrafo (8 min).',
      'Comparar con la pareja lo que subrayaron (7 min).',
    ],
    juego: '«El subrayado justo»: gana el grupo que subraya lo importante con menos palabras.',
    evaluacion: {
      hacer1: { que: 'Encuentra la idea principal', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Subraya sólo lo importante', medicion: 'niveles' },
      ser: { que: 'Trabaja con concentración', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Lo importante',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: [
            'Lee: «La llama vive en el altiplano. Da lana y carne.',
            'Sirve para cargar. Es un animal muy útil.»',
          ],
          rotulos: ['La idea principal es:'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe dos ideas secundarias.'],
          rotulos: ['1.', '2.'],
        },
      ],
      bitacora: 'Subrayé ___ palabras.',
    },
    clave: ['La llama es un animal muy útil.', 'Da lana y carne · sirve para cargar'],
  },
  {
    id: 'cl3-resumen',
    tema: /resumen/i,
    titulo: 'El resumen',
    reto: '¿Puedes contar una película en tres oraciones?',
    calentamiento: 'Contar lo que hizo ayer en una sola oración.',
    explicacion:
      'Resumir es decir lo mismo en menos palabras. Se lee el texto, se subrayan las ideas principales y se escriben con nuestras palabras, en orden, sin agregar opiniones ni detalles sin importancia.',
    ejercicios: [
      'Leer un texto y subrayar las ideas principales (7 min).',
      'Escribir un resumen de tres oraciones (8 min).',
      'Comparar resúmenes en pareja (5 min).',
    ],
    juego: '«El telegrama»: resumir una noticia en diez palabras como máximo.',
    evaluacion: {
      hacer1: { que: 'Selecciona las ideas principales', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Escribe un resumen corto y en orden', medicion: 'niveles' },
      ser: { que: 'Acepta sugerencias de su pareja', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'En pocas palabras',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Resume en tres oraciones el último cuento que leíste.'],
          rotulos: ['1.', '2.', '3.'],
        },
      ],
      bitacora: 'Mi resumen tiene ___ palabras.',
    },
    clave: ['Tres oraciones en orden con inicio, problema y final, sin detalles.'],
  },
  {
    id: 'cl3-mapa-semantico',
    tema: /mapa sem[aá]ntico/i,
    titulo: 'El mapa semántico',
    reto: '¿Qué palabras se te vienen a la mente con «agua»?',
    calentamiento: 'Lluvia de ideas con la palabra «escuela».',
    explicacion:
      'El mapa semántico organiza lo que sabemos de un tema: en el centro va el tema y alrededor, en grupos, las ideas relacionadas (qué es, dónde está, para qué sirve, cómo cuidarlo). Ayuda a estudiar y a planificar un texto.',
    ejercicios: [
      'Lluvia de ideas sobre el agua (5 min).',
      'Agrupar las ideas en categorías (8 min).',
      'Dibujar el mapa semántico (7 min).',
    ],
    juego: '«La araña de ideas»: el tema en el centro y cada grupo agrega una pata con una idea.',
    evaluacion: {
      hacer1: { que: 'Agrupa ideas por categorías', medicion: 'niveles' },
      hacer2: { que: 'Arma un mapa semántico', medicion: 'niveles' },
      ser: { que: 'Aporta ideas al grupo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi mapa del agua',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa el mapa semántico del agua.'],
          columnas: ['Categoría', 'Ideas'],
          filas: [
            ['¿Qué es?', ''],
            ['¿Dónde está?', ''],
            ['¿Para qué sirve?', ''],
            ['¿Cómo la cuido?', ''],
          ],
        },
      ],
      bitacora: 'Otro tema para un mapa: ________',
    },
    clave: ['Por ejemplo: un líquido · ríos, lagos · beber, cocinar · cerrar el grifo'],
  },
]

const C4 = [
  {
    id: 'cl4-cuento-fantastico',
    tema: /cuento fant[aá]stico/i,
    titulo: 'El cuento fantástico',
    reto: '¿Qué pasaría si un día el cóndor del Illimani pudiera hablar?',
    calentamiento:
      '«Palabras mágicas»: el maestro dice un objeto y el curso inventa un poder para él.',
    explicacion:
      'El cuento fantástico tiene hechos que no pasan en la vida real (animales que hablan, objetos mágicos). Su estructura: inicio (quién, dónde, cuándo), nudo (el problema) y desenlace (cómo se resuelve). Hiperónimo: la palabra general que agrupa a otras («animal» para cóndor, llama y vicuña).',
    ejercicios: [
      'Leer un cuento fantástico corto y marcar inicio, nudo y desenlace (8 min).',
      'Encontrar los hechos que no son reales (5 min).',
      'Hiperónimos: agrupar palabras bajo una más general (7 min).',
    ],
    juego: '«El cuento en cadena»: cada estudiante agrega una oración mágica al cuento del curso.',
    evaluacion: {
      hacer1: { que: 'Identifica inicio, nudo y desenlace', medicion: 'niveles' },
      hacer2: { que: 'Escribe un cuento fantástico corto', medicion: 'niveles' },
      ser: { que: 'Escucha y respeta las ideas de los demás', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi cuento fantástico',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Planifica tu cuento.'],
          columnas: ['Parte', 'Lo que pasa'],
          filas: [
            ['Inicio: quién, dónde, cuándo', ''],
            ['Nudo: el problema mágico', ''],
            ['Desenlace: cómo se resuelve', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe la palabra general (hiperónimo).'],
          rotulos: ['Cóndor, llama, vicuña:', 'Papa, oca, chuño:', 'Rojo, verde, amarillo:'],
        },
      ],
      bitacora: 'El poder mágico de mi personaje: ________',
    },
    clave: [
      'El plan con un hecho mágico en el nudo y un final que lo resuelve.',
      'Animales · tubérculos · colores',
    ],
  },
  {
    id: 'cl4-noticia',
    tema: /noticia/i,
    titulo: 'La noticia',
    reto: '¿Qué pasó esta semana en tu barrio que todos deberían saber?',
    calentamiento: 'Leer en voz alta un titular de periódico y adivinar de qué trata.',
    explicacion:
      'La noticia informa un hecho real y reciente. Partes: titular, entrada (lo más importante) y cuerpo (los detalles). Responde seis preguntas: qué, quién, cuándo, dónde, cómo y por qué. Se escribe en tercera persona, sin opinar.',
    ejercicios: [
      'Leer una noticia y subrayar las seis preguntas (8 min).',
      'Separar titular, entrada y cuerpo (5 min).',
      'Escribir el titular de un hecho del curso (7 min).',
    ],
    juego: '«El noticiero»: cada grupo presenta una noticia del curso como en la televisión.',
    evaluacion: {
      hacer1: {
        que: 'Responde qué, quién, cuándo, dónde, cómo y por qué',
        medicion: 'conteo',
        meta: 6,
      },
      hacer2: { que: 'Escribe una noticia con sus partes', medicion: 'niveles' },
      ser: { que: 'Informa con la verdad, sin burlas', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Noticias de mi barrio',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: [
            'Piensa un hecho real de tu barrio o escuela.',
            'Responde las preguntas.',
          ],
          columnas: ['Pregunta', 'Respuesta'],
          filas: [
            ['¿Qué pasó?', ''],
            ['¿Quién?', ''],
            ['¿Cuándo?', ''],
            ['¿Dónde?', ''],
            ['¿Cómo y por qué?', ''],
          ],
        },
        { tipo: 'lineas', instrucciones: ['Escribe el titular.'], rotulos: ['Titular:'] },
      ],
      bitacora: 'Una noticia que escuché en mi casa: ________',
    },
    clave: [
      'Respuestas de un hecho real, en tercera persona.',
      'Un titular corto que dice lo más importante.',
    ],
  },
  {
    id: 'cl4-leyenda',
    tema: /leyenda/i,
    titulo: 'La leyenda',
    reto: '¿Conoces alguna historia de tu pueblo que contaban los abuelos?',
    calentamiento: 'Escuchar el comienzo de la leyenda del Ekeko y adivinar cómo sigue.',
    explicacion:
      'La leyenda es un relato tradicional que mezcla hechos reales con fantásticos y explica el origen de un lugar, una costumbre o un ser. Se transmite de generación en generación. En Bolivia: el Ekeko, el lago Titicaca, la kantuta.',
    ejercicios: [
      'Leer una leyenda boliviana y decir qué explica (8 min).',
      'Separar lo real de lo fantástico (6 min).',
      'Contar en grupos una leyenda de la familia (6 min).',
    ],
    juego: '«Rueda de leyendas»: en ronda, cada grupo cuenta su leyenda con voz de abuelo.',
    evaluacion: {
      hacer1: { que: 'Explica qué origen cuenta la leyenda', medicion: 'niveles' },
      hacer2: { que: 'Escribe una leyenda de su comunidad', medicion: 'niveles' },
      ser: { que: 'Valora los relatos de su comunidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Leyendas de mi tierra',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Pregunta en tu casa por una leyenda.', 'Completa.'],
          columnas: ['Pregunta', 'Respuesta'],
          filas: [
            ['¿Cómo se llama?', ''],
            ['¿Qué origen explica?', ''],
            ['¿Qué parte es real?', ''],
            ['¿Qué parte es fantástica?', ''],
          ],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja la escena más importante.'],
          cuadros: ['Mi leyenda'],
        },
      ],
      bitacora: 'Me contó la leyenda: ________',
    },
    clave: [
      'La tabla con una leyenda de la familia o la comunidad.',
      'El dibujo de la escena principal.',
    ],
  },
  {
    id: 'cl4-correo',
    tema: /correo electr[oó]nico/i,
    titulo: 'El correo electrónico',
    reto: '¿Cómo le escribirías a un primo que vive lejos para contarle cómo estás?',
    calentamiento: 'Comparar en voz alta: ¿en qué se parecen una carta y un mensaje de celular?',
    explicacion:
      'El correo electrónico es una carta por internet. Partes: dirección del destinatario (con @), asunto, saludo, mensaje, despedida y nombre. Normas: asunto claro, trato respetuoso, revisar antes de enviar y nunca compartir contraseñas.',
    ejercicios: [
      'Leer un correo modelo y señalar sus partes (6 min).',
      'Escribir el asunto de tres correos distintos (6 min).',
      'Redactar un correo a un familiar en una hoja con el formato (8 min).',
    ],
    juego:
      '«El cartero digital»: cada estudiante escribe un correo en papel y el cartero lo entrega a otro.',
    evaluacion: {
      hacer1: { que: 'Reconoce las partes del correo', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Escribe un correo con trato respetuoso', medicion: 'niveles' },
      ser: { que: 'Cuida sus datos personales', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi correo',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe un correo a un familiar que vive lejos.'],
          rotulos: ['Para:', 'Asunto:', 'Saludo:', 'Mensaje:', 'Despedida:'],
        },
        {
          tipo: 'vf',
          instrucciones: ['Marca V si es verdad y F si es falso.'],
          frases: [
            'Puedo enviar mi contraseña por correo.',
            'El asunto dice de qué trata el correo.',
          ],
        },
      ],
      bitacora: 'A quién le escribiría un correo: ________',
    },
    clave: ['El correo con todas sus partes y trato respetuoso.', 'a) F, nunca   b) V'],
  },
  {
    id: 'cl4-receta',
    tema: /receta/i,
    titulo: 'La receta y los grados del adjetivo',
    reto: '¿Cómo se prepara el api morado de tu casa?',
    calentamiento: 'Nombrar ingredientes de una comida típica: salteña, sopa de maní, api.',
    explicacion:
      'La receta es un texto instructivo: título, ingredientes con cantidades y preparación en pasos numerados, con verbos en orden («lava», «hierve», «sirve»). Los grados del adjetivo: positivo (dulce), comparativo (más dulce que) y superlativo (dulcísimo, el más dulce).',
    ejercicios: [
      'Leer una receta y ordenar sus pasos desordenados (7 min).',
      'Subrayar los verbos que dan órdenes (5 min).',
      'Grados del adjetivo con los sabores de la receta (8 min).',
    ],
    juego: '«El chef dice»: el chef dicta pasos de una receta inventada y el curso los actúa.',
    evaluacion: {
      hacer1: { que: 'Ordena los pasos de una receta', medicion: 'niveles' },
      hacer2: { que: 'Escribe una receta con sus partes', medicion: 'niveles' },
      ser: { que: 'Valora las comidas de su familia', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La receta de mi casa',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe la receta de una comida de tu casa.'],
          rotulos: ['Título:', 'Ingredientes:', 'Paso 1:', 'Paso 2:', 'Paso 3:'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe el comparativo y el superlativo.'],
          rotulos: ['Rico:', 'Caliente:'],
        },
      ],
      bitacora: 'La comida que más me gusta preparar: ________',
    },
    clave: [
      'La receta con título, ingredientes y pasos con verbos que ordenan.',
      'Más rico que, riquísimo · más caliente que, calentísimo',
    ],
  },
  {
    id: 'cl4-fabula',
    tema: /f[aá]bula/i,
    titulo: 'La fábula y su moraleja',
    reto: '¿Qué aprendió el zorro cuando quiso engañar al cóndor?',
    calentamiento: 'Nombrar animales y decir qué defecto o virtud les damos en los cuentos.',
    explicacion:
      'La fábula es un relato corto en el que los animales hablan y actúan como personas. Termina con una moraleja: la enseñanza. Tiene inicio, problema y final. En los Andes hay muchas fábulas del zorro (el atoq).',
    ejercicios: [
      'Leer una fábula del zorro y descubrir su moraleja (8 min).',
      'Unir fábulas con su moraleja (6 min).',
      'Escribir una moraleja para un caso del curso (6 min).',
    ],
    juego: '«Teatro de fábulas»: grupos actúan una fábula y el curso adivina la moraleja.',
    evaluacion: {
      hacer1: { que: 'Descubre la moraleja de una fábula', medicion: 'niveles' },
      hacer2: { que: 'Escribe una fábula con moraleja', medicion: 'niveles' },
      ser: { que: 'Participa con respeto en el teatro', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi fábula',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Planifica tu fábula.'],
          columnas: ['Parte', 'Mi idea'],
          filas: [
            ['Animales y cómo son', ''],
            ['El problema', ''],
            ['El final', ''],
            ['La moraleja', ''],
          ],
        },
        { tipo: 'cuadros', instrucciones: ['Dibuja a tus animales.'], cuadros: ['Mis personajes'] },
      ],
      bitacora: 'Una moraleja que me sirve: ________',
    },
    clave: [
      'El plan con animales que actúan como personas y una moraleja que se desprende del final.',
    ],
  },
  {
    id: 'cl4-exposicion',
    tema: /^la exposici[oó]n/i,
    titulo: 'La exposición oral',
    reto: '¿Puedes explicar en dos minutos cómo se cultiva la papa?',
    calentamiento: 'Trabalenguas para soltar la lengua y la voz.',
    explicacion:
      'Exponer es explicar un tema a un público. Partes: introducción (saludo y tema), desarrollo (las ideas en orden) y conclusión (resumen y gracias). Se habla con voz clara, mirando al público y sin leer todo.',
    ejercicios: [
      'Elegir un tema y escribir tres ideas en una ficha (7 min).',
      'Ensayar en parejas con la ficha (6 min).',
      'Exposiciones de dos minutos (7 min).',
    ],
    juego: '«El micrófono»: un objeto pasa de mano en mano; quien lo tiene dice una idea del tema.',
    evaluacion: {
      hacer1: { que: 'Expone con voz clara mirando al público', medicion: 'niveles' },
      hacer2: { que: 'Ordena su exposición en tres partes', medicion: 'cotejo' },
      ser: { que: 'Escucha en silencio a quien expone', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi ficha para exponer',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Prepara tu exposición.'],
          rotulos: ['Tema:', 'Introducción:', 'Idea 1:', 'Idea 2:', 'Idea 3:', 'Conclusión:'],
        },
      ],
      bitacora: 'Lo que más me costó al exponer: ________',
    },
    clave: ['La ficha con introducción, tres ideas en orden y conclusión.'],
  },
  {
    id: 'cl4-reglas-juego',
    tema: /reglas del? juego/i,
    titulo: 'Las reglas de juego',
    reto: '¿Cómo le explicarías a un niño de otro país cómo se juega a la rayuela?',
    calentamiento: 'Nombrar juegos tradicionales: rayuela, trompo, canicas, la soga.',
    explicacion:
      'Las reglas de juego son un texto instructivo: nombre del juego, número de jugadores, materiales, cómo se juega (pasos), quién gana. Se escriben con verbos claros y oraciones cortas, en orden.',
    ejercicios: [
      'Leer las reglas de un juego y jugarlo siguiendo el texto (8 min).',
      'Encontrar qué falta en unas reglas incompletas (5 min).',
      'Escribir en grupos las reglas de un juego tradicional (7 min).',
    ],
    juego:
      '«Juego sin explicar»: un grupo juega siguiendo sólo las reglas escritas por otro grupo.',
    evaluacion: {
      hacer1: { que: 'Sigue las reglas escritas de un juego', medicion: 'cotejo' },
      hacer2: { que: 'Escribe reglas claras y completas', medicion: 'niveles' },
      ser: { que: 'Juega limpio y respeta las reglas', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Las reglas de mi juego',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe las reglas de un juego tradicional.'],
          rotulos: [
            'Nombre del juego:',
            'Jugadores:',
            'Materiales:',
            'Cómo se juega:',
            '¿Quién gana?',
          ],
        },
      ],
      bitacora: 'El juego que juego con mi familia: ________',
    },
    clave: ['Las reglas con todas sus partes, en orden y con verbos claros.'],
  },
  {
    id: 'cl4-portada-revista',
    tema: /portada de revista/i,
    titulo: 'La portada de revista y el lenguaje figurado',
    reto: '¿Qué te hace querer abrir una revista?',
    calentamiento: 'Mirar portadas de revistas o periódicos y decir qué llama la atención.',
    explicacion:
      'La portada tiene nombre de la revista, imagen principal, titular grande, otros titulares, fecha y número. Usa lenguaje figurado para llamar la atención: «Bolivia, un tesoro de colores» no habla de un tesoro real. El sentido literal dice lo que las palabras dicen; el figurado, otra idea.',
    ejercicios: [
      'Señalar las partes de una portada (6 min).',
      'Separar frases literales y figuradas (6 min).',
      'Diseñar en grupos la portada de la revista del curso (8 min).',
    ],
    juego: '«¿Literal o figurado?»: el maestro dice frases y el curso levanta una o dos manos.',
    evaluacion: {
      hacer1: { que: 'Reconoce las partes de una portada', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Diseña una portada con lenguaje figurado', medicion: 'niveles' },
      ser: { que: 'Trabaja en equipo y comparte materiales', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La revista del curso',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Diseña la portada de la revista del curso.'],
          cuadros: ['Mi portada'],
        },
        {
          tipo: 'vf',
          instrucciones: ['¿Es lenguaje figurado? Marca V o F.'],
          frases: [
            '«Mi abuela tiene manos de oro».',
            '«El lago Titicaca está en La Paz».',
            '«La ciudad duerme en la noche».',
          ],
        },
      ],
      bitacora: 'El titular que inventé: ________',
    },
    clave: [
      'La portada con nombre, imagen, titulares, fecha y número.',
      'a) V   b) F, es literal   c) V',
    ],
  },
  {
    id: 'cl4-exposicion-grafica',
    tema: /apoyo gr[aá]fico/i,
    titulo: 'La exposición con apoyo gráfico',
    reto: '¿Se entiende mejor un tema con un papelógrafo o sólo hablando?',
    calentamiento: 'Mirar un papelógrafo y decir qué se entiende sin que nadie hable.',
    explicacion:
      'En la exposición con apoyo gráfico, el papelógrafo o lámina ayuda al público: título grande, pocas palabras clave, dibujos o esquemas y letra que se lea de lejos. El expositor explica, no lee la lámina.',
    ejercicios: [
      'Comparar una lámina con mucho texto y otra con palabras clave (5 min).',
      'Preparar en grupos un papelógrafo sobre un tema del área (10 min).',
      'Ensayar la exposición señalando la lámina (5 min).',
    ],
    juego: '«Adivina el tema»: cada grupo muestra su lámina sin hablar y el curso adivina el tema.',
    evaluacion: {
      hacer1: { que: 'Expone apoyándose en la lámina', medicion: 'niveles' },
      hacer2: { que: 'Prepara una lámina clara y legible', medicion: 'niveles' },
      ser: { que: 'Colabora con su grupo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi lámina',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Haz el borrador de tu lámina.', 'Pocas palabras y un dibujo.'],
          cuadros: ['Borrador'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tus palabras clave.'],
          rotulos: ['1:', '2:', '3:'],
        },
      ],
      bitacora: 'Lo que mejor salió de nuestra lámina: ________',
    },
    clave: ['El borrador con título, palabras clave y un dibujo o esquema.'],
  },
  {
    id: 'cl4-comunicacion',
    tema: /^la comunicaci[oó]n/i,
    titulo: 'La comunicación y su intención',
    reto: '¿Para qué sirve un letrero de «No pisar el césped»?',
    calentamiento: 'Mensajes sin palabras: el curso adivina gestos del maestro.',
    explicacion:
      'En la comunicación hay emisor (quien envía), receptor (quien recibe), mensaje, canal y código (la lengua, los gestos). Todo mensaje tiene una intención: informar, pedir u ordenar, expresar sentimientos o convencer.',
    ejercicios: [
      'Señalar emisor, receptor y mensaje en situaciones (7 min).',
      'Clasificar mensajes por su intención (7 min).',
      'Escribir un mensaje para cada intención (6 min).',
    ],
    juego: '«Teléfono descompuesto»: se ve cómo cambia el mensaje y se habla del canal.',
    evaluacion: {
      hacer1: { que: 'Identifica los elementos de la comunicación', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Reconoce la intención de un mensaje', medicion: 'niveles' },
      ser: { que: 'Se comunica con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: '¿Para qué es este mensaje?',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe la intención: informar, pedir, expresar o convencer.'],
          columnas: ['Mensaje', 'Intención'],
          filas: [
            ['«Mañana no hay clases».', ''],
            ['«Cierra la puerta, por favor».', ''],
            ['«¡Qué feliz estoy!».', ''],
            ['«Compra el jugo más rico del barrio».', ''],
          ],
        },
      ],
      bitacora: 'Un mensaje que recibí hoy: ________',
    },
    clave: ['Informar · pedir · expresar · convencer'],
  },
]
const C5 = [
  {
    id: 'cl5-folleto',
    tema: /folleto/i,
    titulo: 'El folleto, el diptongo y el hiato',
    reto: '¿Cómo invitarías a un turista a visitar tu municipio en una sola hoja?',
    calentamiento: 'Mirar un folleto de salud o turismo y decir qué ofrece.',
    explicacion:
      'El folleto informa o promociona algo en pocas hojas dobladas: título llamativo, imágenes, información corta en apartados y datos de contacto. Diptongo: dos vocales juntas en una sílaba (cie-lo, puer-ta). Hiato: dos vocales en sílabas distintas (dí-a, ma-íz, po-e-ta).',
    ejercicios: [
      'Analizar las partes de un folleto (6 min).',
      'Separar en sílabas y clasificar diptongos e hiatos (7 min).',
      'Diseñar en grupos un folleto turístico del municipio (7 min).',
    ],
    juego: '«Aplausos de sílabas»: el curso aplaude las sílabas y dice si hay diptongo o hiato.',
    evaluacion: {
      hacer1: { que: 'Clasifica diptongos e hiatos', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Diseña un folleto con sus partes', medicion: 'niveles' },
      ser: { que: 'Valora los lugares de su municipio', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi folleto',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Separa en sílabas y escribe D (diptongo) o H (hiato).'],
          columnas: ['Palabra', 'Sílabas', 'D o H'],
          filas: [
            ['cielo', '', ''],
            ['día', '', ''],
            ['maíz', '', ''],
            ['puerta', '', ''],
          ],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Diseña la tapa de tu folleto.'],
          cuadros: ['Tapa del folleto'],
        },
      ],
      bitacora: 'El lugar de mi municipio que recomiendo: ________',
    },
    clave: ['cie-lo D · dí-a H · ma-íz H · puer-ta D', 'La tapa con título llamativo e imagen.'],
  },
  {
    id: 'cl5-poesia',
    tema: /poes[ií]a/i,
    titulo: 'La poesía: verso, estrofa y rima',
    reto: '¿Qué palabras riman con «montaña»?',
    calentamiento: 'Juego de rimas: el maestro dice una palabra y el curso busca otra que rime.',
    explicacion:
      'El poema se escribe en versos (cada línea) agrupados en estrofas. La rima es la repetición de sonidos al final de los versos: consonante (vocales y consonantes iguales: canción, corazón) o asonante (sólo vocales: luna, cuna... casa, alma).',
    ejercicios: [
      'Leer un poema boliviano y contar versos y estrofas (7 min).',
      'Marcar las rimas y decir de qué tipo son (6 min).',
      'Escribir una estrofa de cuatro versos con rima (7 min).',
    ],
    juego: '«Rima o paga»: en ronda, quien no encuentra una rima paga con una prenda divertida.',
    evaluacion: {
      hacer1: { que: 'Identifica versos, estrofas y rima', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Escribe una estrofa con rima', medicion: 'niveles' },
      ser: { que: 'Respeta la creación de los demás', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi estrofa',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe una estrofa de 4 versos.', 'Haz que rimen el 2 y el 4.'],
          rotulos: ['Verso 1:', 'Verso 2:', 'Verso 3:', 'Verso 4:'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe palabras que rimen.'],
          rotulos: ['Montaña:', 'Corazón:'],
        },
      ],
      bitacora: 'Mi poema habla de: ________',
    },
    clave: [
      'Cuatro versos con rima entre el 2 y el 4.',
      'Montaña: caña, araña · Corazón: canción, emoción',
    ],
  },
  {
    id: 'cl5-declamacion',
    tema: /declamaci/i,
    titulo: 'La declamación',
    reto: '¿Cómo se dice un poema para que el público lo sienta?',
    calentamiento: 'Decir una misma frase con alegría, tristeza y enojo.',
    explicacion:
      'Declamar es decir un poema de memoria ante un público, con expresión. Se cuida la voz (volumen y tono), la pronunciación, las pausas en las comas y los puntos, la mirada y los gestos que acompañan el sentido.',
    ejercicios: [
      'Leer en voz alta un poema marcando pausas (6 min).',
      'Ensayar en parejas gestos y tono (7 min).',
      'Declamar una estrofa ante el curso (7 min).',
    ],
    juego: '«Emociones al poema»: el maestro dice una emoción y el curso dice el verso con ella.',
    evaluacion: {
      hacer1: { que: 'Declama con voz clara y pausas', medicion: 'niveles' },
      hacer2: { que: 'Acompaña con gestos y mirada', medicion: 'niveles' },
      ser: { que: 'Supera la vergüenza y se anima', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Preparo mi declamación',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: [
            'Copia la estrofa que vas a declamar.',
            'Marca con / donde harás una pausa.',
          ],
          rotulos: ['Mi estrofa:'],
        },
        {
          tipo: 'tabla',
          instrucciones: ['Evalúa tu ensayo: Sí o No.'],
          columnas: ['Lo que cuido', 'Sí o No'],
          filas: [
            ['Voz fuerte y clara', ''],
            ['Pausas en las comas', ''],
            ['Miro al público', ''],
          ],
        },
      ],
      bitacora: 'Lo que sentí al declamar: ________',
    },
    clave: [
      'La estrofa con las pausas marcadas en comas y puntos.',
      'La autoevaluación de su ensayo.',
    ],
  },
  {
    id: 'cl5-articulo',
    tema: /art[ií]culo informativo/i,
    titulo: 'El artículo informativo y la síntesis',
    reto: '¿Cómo contar en tres líneas lo que dice una página entera?',
    calentamiento: 'Decir en una frase de qué trata una película o un cuento conocido.',
    explicacion:
      'El artículo informativo explica un tema con datos reales: título, introducción, desarrollo en párrafos (cada uno con una idea principal) y conclusión. La síntesis reúne sólo las ideas principales con palabras propias.',
    ejercicios: [
      'Leer un artículo sobre el agua y subrayar la idea de cada párrafo (8 min).',
      'Escribir la síntesis en tres oraciones (7 min).',
      'Comparar síntesis en parejas (5 min).',
    ],
    juego: '«Telegrama»: cada grupo resume un párrafo en sólo diez palabras.',
    evaluacion: {
      hacer1: { que: 'Encuentra la idea principal de cada párrafo', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Escribe una síntesis con palabras propias', medicion: 'niveles' },
      ser: { que: 'Cuida el agua como dice el texto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi síntesis',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe la idea principal de cada párrafo.'],
          rotulos: ['Párrafo 1:', 'Párrafo 2:', 'Párrafo 3:'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe la síntesis en tres oraciones.'],
          rotulos: ['Síntesis:'],
        },
      ],
      bitacora: 'Un dato nuevo que aprendí: ________',
    },
    clave: [
      'Una idea principal por párrafo y una síntesis de tres oraciones con palabras propias.',
    ],
  },
  {
    id: 'cl5-debate',
    tema: /debate/i,
    titulo: 'El debate',
    reto: '¿Debería haber recreo más largo? ¿Por qué sí o por qué no?',
    calentamiento: 'Levantar la mano a favor o en contra de frases del maestro.',
    explicacion:
      'En el debate dos grupos defienden posturas distintas sobre un tema con argumentos (razones con ejemplos o datos). Un moderador da la palabra y cuida el tiempo. Se respeta el turno y se discuten las ideas, no las personas.',
    ejercicios: [
      'Elegir el tema y formar dos grupos (4 min).',
      'Preparar tres argumentos por grupo (8 min).',
      'Debate con moderador (8 min).',
    ],
    juego: '«Cambio de bando»: a mitad del debate cada grupo defiende la postura contraria.',
    evaluacion: {
      hacer1: { que: 'Defiende su postura con argumentos', medicion: 'niveles' },
      hacer2: { que: 'Responde a los argumentos del otro grupo', medicion: 'niveles' },
      ser: { que: 'Respeta el turno y las ideas ajenas', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mis argumentos',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe el tema y tu postura.', 'Luego tres argumentos.'],
          rotulos: ['Tema:', 'Mi postura:', 'Argumento 1:', 'Argumento 2:', 'Argumento 3:'],
        },
      ],
      bitacora: 'Un argumento del otro grupo que me hizo pensar: ________',
    },
    clave: ['Una postura clara y tres razones con ejemplos o datos.'],
  },
  {
    id: 'cl5-entrevista',
    tema: /entrevista.*(compr|escrit)/i,
    titulo: 'La entrevista escrita',
    reto: '¿Qué le preguntarías a la persona más antigua de tu barrio?',
    calentamiento: 'Preguntas abiertas y cerradas: ¿cuál se responde con sí o no?',
    explicacion:
      'La entrevista es un diálogo para obtener información. Por escrito tiene presentación del entrevistado, preguntas (P) y respuestas (R) y un cierre. Las preguntas abiertas (¿cómo?, ¿por qué?) dan más información que las cerradas.',
    ejercicios: [
      'Leer una entrevista y marcar P y R (6 min).',
      'Cambiar preguntas cerradas por abiertas (6 min).',
      'Escribir el cuestionario de una entrevista a un familiar (8 min).',
    ],
    juego:
      '«Conferencia de prensa»: el maestro es un personaje y el curso le hace preguntas abiertas.',
    evaluacion: {
      hacer1: { que: 'Formula preguntas abiertas', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Redacta una entrevista con P y R', medicion: 'niveles' },
      ser: { que: 'Pregunta con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi cuestionario',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe cinco preguntas abiertas para un familiar.'],
          rotulos: ['P1:', 'P2:', 'P3:', 'P4:', 'P5:'],
        },
      ],
      bitacora: 'A quién voy a entrevistar: ________',
    },
    clave: ['Cinco preguntas que empiezan con qué, cómo, por qué, cuándo o dónde.'],
  },
  {
    id: 'cl5-entrevista-oral',
    tema: /entrevista.*oral/i,
    titulo: 'La entrevista oral',
    reto: '¿Cómo se hace sentir cómodo a quien entrevistamos?',
    calentamiento: 'Saludos formales e informales: ¿cuál uso con una autoridad?',
    explicacion:
      'En la entrevista oral el entrevistador se presenta, explica para qué es la entrevista, pregunta en orden, escucha sin interrumpir, repregunta si algo no queda claro y agradece al final.',
    ejercicios: [
      'Ensayar en parejas una entrevista con el cuestionario (8 min).',
      'Observar a otra pareja y anotar qué hizo bien (6 min).',
      'Entrevistas frente al curso (6 min).',
    ],
    juego:
      '«Periodistas del recreo»: entrevistas de un minuto a compañeros sobre su juego favorito.',
    evaluacion: {
      hacer1: { que: 'Entrevista con orden y voz clara', medicion: 'niveles' },
      hacer2: { que: 'Escucha y repregunta', medicion: 'niveles' },
      ser: { que: 'Agradece y trata con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Lo que me contaron',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Anota las respuestas más importantes de tu entrevista.'],
          rotulos: ['Entrevistado:', 'Respuesta 1:', 'Respuesta 2:', 'Lo que más me sorprendió:'],
        },
      ],
      bitacora: 'Mi pregunta que dio la mejor respuesta: ________',
    },
    clave: ['Respuestas anotadas de una entrevista real, con lo más importante.'],
  },
  {
    id: 'cl5-cuna-radial',
    tema: /cu[nñ]a radial.*(compr|escrit|b y v)/i,
    titulo: 'La cuña radial y el uso de B y V',
    reto: '¿Qué anuncio de radio recuerdas? ¿Por qué se te quedó?',
    calentamiento: 'Escuchar o leer en voz alta una cuña y decir qué vende o pide.',
    explicacion:
      'La cuña radial es un mensaje corto (20 a 30 segundos) para la radio: frase llamativa, mensaje claro, datos (dónde, cuándo) y cierre. Se escribe el guion con voces, música y efectos. B: antes de consonante (blanco, brazo), en -aba (cantaba). V: después de n (invitar, enviar), en -ivo, -iva (activo).',
    ejercicios: [
      'Leer un guion de cuña y marcar voces y efectos (6 min).',
      'Completar palabras con B o V (6 min).',
      'Escribir en grupos el guion de una cuña para cuidar el agua (8 min).',
    ],
    juego: '«Radio del curso»: cada grupo «transmite» su cuña y el curso cronometra.',
    evaluacion: {
      hacer1: { que: 'Usa bien B y V', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Escribe el guion de una cuña', medicion: 'niveles' },
      ser: { que: 'Trabaja en equipo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi cuña',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa con B o V.'],
          rotulos: ['in___itar', 'canta___a', 'acti___o', '___lanco', 'en___iar', '___razo'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tu guion.'],
          rotulos: ['Música:', 'Voz 1:', 'Voz 2:', 'Cierre:'],
        },
      ],
      bitacora: 'El mensaje de nuestra cuña: ________',
    },
    clave: [
      'invitar · cantaba · activo · blanco · enviar · brazo',
      'El guion con música, voces y un mensaje claro.',
    ],
  },
  {
    id: 'cl5-cuna-oral',
    tema: /cu[nñ]a radial.*oral/i,
    titulo: 'La cuña radial: la voz',
    reto: '¿Cómo suena una voz que convence?',
    calentamiento: 'Decir «¡Ven a la feria!» susurrando, gritando y con entusiasmo.',
    explicacion:
      'En la radio sólo hay voz: se cuida el ritmo (ni muy rápido ni muy lento), el volumen, la entonación que transmite emoción, la pronunciación clara y el tiempo exacto de la cuña.',
    ejercicios: [
      'Leer la cuña en voz alta cuidando el ritmo (6 min).',
      'Grabarse con un celular o ensayar frente a la pareja (7 min).',
      'Presentar la cuña ajustada al tiempo (7 min).',
    ],
    juego: '«Locutores»: cada grupo presenta el pronóstico del clima como en la radio.',
    evaluacion: {
      hacer1: { que: 'Lee con ritmo y entonación', medicion: 'niveles' },
      hacer2: { que: 'Ajusta la cuña al tiempo', medicion: 'cotejo' },
      ser: { que: 'Escucha a los demás grupos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi voz en la radio',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Evalúa tu presentación: Sí o No.'],
          columnas: ['Lo que cuido', 'Sí o No'],
          filas: [
            ['Hablé claro', ''],
            ['Ni muy rápido ni muy lento', ''],
            ['Terminé a tiempo', ''],
          ],
        },
        { tipo: 'lineas', instrucciones: ['¿Qué mejorarías?'], rotulos: ['Mejoraría:'] },
      ],
      bitacora: 'Mi locutor favorito de la radio: ________',
    },
    clave: ['La autoevaluación con una mejora concreta.'],
  },
  {
    id: 'cl5-reportaje',
    tema: /reportaje.*(compr|escrit|conector)/i,
    titulo: 'El reportaje y los conectores',
    reto: '¿Cómo se vive la feria de tu zona? ¿Qué cuentan sus vendedores?',
    calentamiento: 'Unir dos oraciones con «y», «pero», «porque».',
    explicacion:
      'El reportaje investiga un tema en profundidad: titular, entrada, cuerpo con datos, testimonios de personas e imágenes, y cierre. Los conectores unen ideas: suma (además, también), contraste (pero, sin embargo), causa (porque, ya que), orden (primero, luego, finalmente).',
    ejercicios: [
      'Leer un reportaje y marcar datos y testimonios (7 min).',
      'Clasificar conectores y usarlos en oraciones (6 min).',
      'Planificar un reportaje del barrio en grupos (7 min).',
    ],
    juego: '«Conector perdido»: el maestro lee frases sin conector y el curso pone el que falta.',
    evaluacion: {
      hacer1: { que: 'Usa conectores en sus oraciones', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Planifica un reportaje con datos y testimonios', medicion: 'niveles' },
      ser: { que: 'Respeta a las personas que entrevista', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi reportaje',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Une las ideas con un conector.'],
          rotulos: [
            'Llovió mucho ___ la feria siguió.',
            'Llegamos tarde ___ no había micro.',
            '___ lavamos, luego pelamos.',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Planifica tu reportaje.'],
          rotulos: ['Tema:', 'A quién entrevistaré:', 'Datos que buscaré:'],
        },
      ],
      bitacora: 'El tema de mi barrio que investigaría: ________',
    },
    clave: [
      'pero / sin embargo · porque / ya que · primero',
      'Un plan con tema, testimonios y datos.',
    ],
  },
  {
    id: 'cl5-reportaje-oral',
    tema: /reportaje.*oral/i,
    titulo: 'El reportaje oral',
    reto: '¿Cómo presentan los reporteros de televisión desde la calle?',
    calentamiento: 'Imitar a un reportero que presenta un lugar del colegio.',
    explicacion:
      'En el reportaje oral el reportero presenta el tema, muestra el lugar, da la palabra a los entrevistados, comenta los datos y cierra con una conclusión. Habla al público mirando a la «cámara».',
    ejercicios: [
      'Repartir roles: reportero, entrevistados, camarógrafo (5 min).',
      'Ensayar el reportaje del recreo o la feria (8 min).',
      'Presentar ante el curso (7 min).',
    ],
    juego: '«En vivo»: cada grupo presenta un reportaje de dos minutos desde un rincón del aula.',
    evaluacion: {
      hacer1: { que: 'Presenta con voz clara y orden', medicion: 'niveles' },
      hacer2: { que: 'Integra testimonios y datos', medicion: 'niveles' },
      ser: { que: 'Cumple su rol en el grupo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Guion de mi reportaje',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe lo que dirá el reportero.'],
          rotulos: ['Presentación:', 'Pregunta al entrevistado:', 'Dato importante:', 'Cierre:'],
        },
      ],
      bitacora: 'Mi rol en el reportaje: ________',
    },
    clave: ['El guion con presentación, pregunta, dato y cierre.'],
  },
  {
    id: 'cl5-refranes',
    tema: /refranes/i,
    titulo: 'Refranes, símil y metáfora',
    reto: '¿Qué quiere decir «A quien madruga, Dios lo ayuda»?',
    calentamiento: 'El maestro dice el comienzo de un refrán y el curso lo completa.',
    explicacion:
      'Los refranes y proverbios son frases cortas y populares que dejan una enseñanza. Muchos usan comparaciones. El símil compara con «como» («blanco como la nieve»). La metáfora dice que algo ES otra cosa («tus ojos son luceros»).',
    ejercicios: [
      'Explicar con palabras propias cinco refranes (7 min).',
      'Separar símiles y metáforas (6 min).',
      'Preguntar en casa un refrán de la familia y crear un símil (7 min).',
    ],
    juego:
      '«Refranes partidos»: cada uno tiene media frase y busca a su compañero que la completa.',
    evaluacion: {
      hacer1: { que: 'Explica el sentido de un refrán', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Distingue símil y metáfora', medicion: 'niveles' },
      ser: { que: 'Valora la sabiduría de sus mayores', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Refranes de mi casa',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Explica qué quiere decir.'],
          rotulos: ['«Más vale tarde que nunca»:', '«En boca cerrada no entran moscas»:'],
        },
        {
          tipo: 'tabla',
          instrucciones: ['Escribe S (símil) o M (metáfora).'],
          columnas: ['Frase', 'S o M'],
          filas: [
            ['Corre como el viento.', ''],
            ['Su risa es música.', ''],
            ['Duerme como un lirón.', ''],
          ],
        },
      ],
      bitacora: 'El refrán favorito de mi familia: ________',
    },
    clave: ['Es mejor hacerlo tarde que no hacerlo · Callar a tiempo evita problemas', 'S · M · S'],
  },
  {
    id: 'cl5-dialogo',
    tema: /di[aá]logo/i,
    titulo: 'El diálogo',
    reto: '¿Cómo resolver hablando un problema con un compañero?',
    calentamiento: 'Saludo y respuesta en cadena, mirando a los ojos.',
    explicacion:
      'El diálogo es una conversación en la que dos o más personas se turnan para hablar y escuchar. Por escrito, cada intervención empieza con raya (—). Para dialogar bien: escuchar sin interrumpir, hablar con respeto y responder a lo que dijo el otro.',
    ejercicios: [
      'Leer un diálogo en parejas con entonación (6 min).',
      'Escribir un diálogo para resolver un conflicto del recreo (8 min).',
      'Representarlo ante el curso (6 min).',
    ],
    juego: '«La pelota de la palabra»: sólo habla quien tiene la pelota y la pasa al responder.',
    evaluacion: {
      hacer1: { que: 'Respeta los turnos al dialogar', medicion: 'cotejo' },
      hacer2: { que: 'Escribe un diálogo con raya', medicion: 'niveles' },
      ser: { que: 'Resuelve conflictos hablando', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Un diálogo para la paz',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: [
            'Dos compañeros quieren la misma pelota.',
            'Escribe su diálogo con raya (—).',
          ],
          rotulos: ['—', '—', '—', '—'],
        },
      ],
      bitacora: 'Un acuerdo al que llegué hablando: ________',
    },
    clave: ['Un diálogo con turnos, con raya, que termina en un acuerdo.'],
  },
  {
    id: 'cl5-comic',
    tema: /c[oó]mic/i,
    titulo: 'El cómic',
    reto: '¿Cómo se cuenta una historia sólo con dibujos y pocas palabras?',
    calentamiento: 'Mirar viñetas sin texto e inventar lo que dicen los personajes.',
    explicacion:
      'El cómic cuenta una historia en viñetas (cuadros) ordenadas. Usa globos: de diálogo (borde liso), de pensamiento (nube) y de grito (borde de picos); cartelas para el narrador y onomatopeyas para los sonidos (¡pum!, ¡splash!).',
    ejercicios: [
      'Identificar globos, cartelas y onomatopeyas en un cómic (6 min).',
      'Ordenar viñetas desordenadas (5 min).',
      'Crear un cómic de cuatro viñetas (9 min).',
    ],
    juego: '«Sonidos del cómic»: el maestro muestra una acción y el curso inventa la onomatopeya.',
    evaluacion: {
      hacer1: { que: 'Reconoce los elementos del cómic', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Crea un cómic de cuatro viñetas', medicion: 'niveles' },
      ser: { que: 'Comparte sus colores y materiales', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi cómic',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja tu historia en cuatro viñetas.', 'Usa globos y una onomatopeya.'],
          cuadros: ['1', '2', '3', '4'],
        },
      ],
      bitacora: 'Mi personaje se llama: ________',
    },
    clave: ['Cuatro viñetas en orden, con globos de diálogo y al menos una onomatopeya.'],
  },
  {
    id: 'cl5-narracion',
    tema: /narraci[oó]n/i,
    titulo: 'La narración oral',
    reto: '¿Quién de tu familia cuenta las mejores historias? ¿Cómo lo hace?',
    calentamiento: 'Contar en un minuto qué hiciste el fin de semana.',
    explicacion:
      'Narrar es contar hechos en orden: inicio, desarrollo y final. Al narrar en voz alta se usan conectores de tiempo (primero, después, de pronto, al final), cambios de voz para los personajes y pausas para crear suspenso.',
    ejercicios: [
      'Escuchar una narración y anotar los conectores de tiempo (6 min).',
      'Preparar la narración de una anécdota propia (7 min).',
      'Narrar ante un grupo pequeño (7 min).',
    ],
    juego:
      '«Cuentacuentos con objetos»: cada uno saca un objeto de una bolsa y lo mete a la historia.',
    evaluacion: {
      hacer1: { que: 'Narra en orden con conectores', medicion: 'niveles' },
      hacer2: { que: 'Usa la voz para crear suspenso', medicion: 'niveles' },
      ser: { que: 'Escucha con atención', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi anécdota',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Prepara tu anécdota.'],
          rotulos: ['Primero:', 'Después:', 'De pronto:', 'Al final:'],
        },
      ],
      bitacora: 'La historia que más me gusta escuchar en casa: ________',
    },
    clave: ['La anécdota en orden con conectores de tiempo.'],
  },
  {
    id: 'cl5-lengua-habla',
    tema: /lenguaje, la lengua y el habla/i,
    titulo: 'El lenguaje, la lengua y el habla',
    reto: '¿Por qué en Bolivia hay tantas formas de decir lo mismo?',
    calentamiento: 'Decir «niño» en las lenguas que conoce el curso (wawa, en quechua y aymara).',
    explicacion:
      'El lenguaje es la capacidad humana de comunicarse. La lengua es el idioma de un pueblo (castellano, aymara, quechua, guaraní…). El habla es cómo cada persona usa la lengua, con su tono y sus palabras. Bolivia reconoce 37 idiomas oficiales.',
    ejercicios: [
      'Clasificar ejemplos en lenguaje, lengua o habla (7 min).',
      'Listar palabras que se dicen distinto en cada región (7 min).',
      'Preguntar a la familia qué lenguas hablan o hablaban (6 min).',
    ],
    juego:
      '«¿Cómo se dice en tu casa?»: cada uno comparte una palabra de su región y el curso la aprende.',
    evaluacion: {
      hacer1: { que: 'Distingue lenguaje, lengua y habla', medicion: 'niveles' },
      hacer2: { que: 'Da ejemplos de la diversidad lingüística', medicion: 'conteo', meta: 3 },
      ser: { que: 'Respeta todas las formas de hablar', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Lenguas de Bolivia',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe lenguaje, lengua o habla.'],
          columnas: ['Ejemplo', 'Es'],
          filas: [
            ['El quechua', ''],
            ['Todas las personas pueden comunicarse', ''],
            ['Mi abuelo dice «ahorita» de su forma', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe lenguas que se hablan en tu familia.'],
          rotulos: ['Lenguas:'],
        },
      ],
      bitacora: 'Una palabra de otra lengua que aprendí: ________',
    },
    clave: ['Lengua · lenguaje · habla', 'Las lenguas de la familia del estudiante.'],
  },
]
const C6 = [
  {
    id: 'cl6-cancion',
    tema: /canci[oó]n/i,
    titulo: 'La canción: letra, estribillo y mensaje',
    reto: '¿Qué mensaje tiene tu canción boliviana favorita?',
    calentamiento: 'Cantar juntos el estribillo de una canción conocida.',
    explicacion:
      'La canción es un poema para cantar: estrofas que cuentan y un estribillo que se repite. Tiene un mensaje (amor a la tierra, alegría, denuncia). Para comprenderla: tema, sentimientos y palabras con sentido figurado.',
    ejercicios: [
      'Leer la letra de una canción boliviana y marcar estrofas y estribillo (7 min).',
      'Explicar su mensaje en una oración (5 min).',
      'Escribir una estrofa nueva con la misma melodía (8 min).',
    ],
    juego: '«Termina la canción»: el maestro canta el inicio y los grupos completan.',
    evaluacion: {
      hacer1: { que: 'Explica el mensaje de una canción', medicion: 'niveles' },
      hacer2: { que: 'Escribe una estrofa nueva', medicion: 'niveles' },
      ser: { que: 'Valora la música de su país', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi estrofa nueva',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe el nombre de una canción y su mensaje.'],
          rotulos: ['Canción:', 'Mensaje:'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe una estrofa nueva de cuatro versos.'],
          rotulos: ['1:', '2:', '3:', '4:'],
        },
      ],
      bitacora: 'La canción que canta mi familia: ________',
    },
    clave: ['El mensaje en una oración y una estrofa de cuatro versos sobre el mismo tema.'],
  },
  {
    id: 'cl6-cuento-miedo',
    tema: /cuento de miedo/i,
    titulo: 'El cuento de miedo y el uso de C, S y Z',
    reto: '¿Qué hace que un cuento dé miedo sin mostrar nada?',
    calentamiento: 'Leer con voz de misterio una frase: «La puerta se abrió sola…».',
    explicacion:
      'El cuento de miedo crea suspenso: ambiente oscuro, hechos extraños, sonidos y un final sorpresa. Ortografía: Z cambia a C ante e, i (luz, luces; lápiz, lápices); -ción viene de palabras con -to o -do (canción, atención); -sión de -so, -sor (confusión).',
    ejercicios: [
      'Leer un cuento de miedo y subrayar lo que crea suspenso (7 min).',
      'Plurales con Z y C; palabras con -ción y -sión (7 min).',
      'Escribir el inicio de un cuento de miedo (6 min).',
    ],
    juego:
      '«Linterna»: con luz baja, cada grupo cuenta una frase de miedo; el curso hace los sonidos.',
    evaluacion: {
      hacer1: { que: 'Usa bien C, S y Z', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Escribe un cuento con suspenso', medicion: 'niveles' },
      ser: { que: 'Cuida que el miedo sea un juego para todos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi cuento de miedo',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe el plural.'],
          rotulos: ['Luz:', 'Lápiz:', 'Voz:'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Completa con C o S.'],
          rotulos: ['can___ión', 'confu___ión', 'aten___ión'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe el inicio de tu cuento.'],
          rotulos: ['Inicio:'],
        },
      ],
      bitacora: 'El sonido más tenebroso de mi cuento: ________',
    },
    clave: [
      'Luces · lápices · voces',
      'canción · confusión · atención',
      'Un inicio con ambiente y suspenso.',
    ],
  },
  {
    id: 'cl6-mesa-redonda',
    tema: /mesa redonda/i,
    titulo: 'La mesa redonda',
    reto: '¿Qué podemos hacer para que el curso no bote basura en el patio?',
    calentamiento: 'Dar una opinión en una frase empezando con «Yo pienso que…».',
    explicacion:
      'En la mesa redonda varias personas exponen puntos de vista sobre un tema ante un público; un moderador presenta, da la palabra por tiempo igual y cierra con conclusiones. No es una pelea: se suman ideas.',
    ejercicios: [
      'Elegir tema y roles: moderador, participantes y público (5 min).',
      'Preparar la intervención de cada participante (7 min).',
      'Mesa redonda con preguntas del público (8 min).',
    ],
    juego:
      '«Reloj de arena»: cada participante habla sólo mientras cae la arena o corre el cronómetro.',
    evaluacion: {
      hacer1: { que: 'Expone su punto de vista con argumentos', medicion: 'niveles' },
      hacer2: { que: 'Cumple su rol en la mesa', medicion: 'cotejo' },
      ser: { que: 'Respeta el tiempo y las ideas de los demás', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi intervención',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Prepara lo que dirás.'],
          rotulos: ['Tema:', 'Mi rol:', 'Mi punto de vista:', 'Mi razón:', 'Una propuesta:'],
        },
      ],
      bitacora: 'La conclusión de la mesa: ________',
    },
    clave: ['Un punto de vista con una razón y una propuesta concreta.'],
  },
  {
    id: 'cl6-mito',
    tema: /\bmitos?\b/i,
    titulo: 'El mito',
    reto: '¿Cómo explicaban los pueblos antiguos el nacimiento del sol y la luna?',
    calentamiento: 'Escuchar el inicio del mito de Manco Kapac y Mama Ocllo.',
    explicacion:
      'El mito es un relato sagrado de los pueblos que explica el origen del mundo, de los seres humanos o de la naturaleza, con dioses y seres sobrenaturales. Se diferencia de la leyenda en que ésta tiene más de real y de lugar conocido.',
    ejercicios: [
      'Leer un mito andino o amazónico y decir qué origen explica (8 min).',
      'Comparar mito y leyenda en una tabla (6 min).',
      'Contar con palabras propias el mito en orden (6 min).',
    ],
    juego: '«Dioses y origen»: cada grupo inventa cómo nació una montaña de su región.',
    evaluacion: {
      hacer1: { que: 'Explica qué origen cuenta el mito', medicion: 'niveles' },
      hacer2: { que: 'Diferencia mito y leyenda', medicion: 'niveles' },
      ser: { que: 'Respeta las creencias de otros pueblos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mitos de mi tierra',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['', 'Mito', 'Leyenda'],
          filas: [
            ['Explica el origen de', '', ''],
            ['Sus personajes son', '', ''],
            ['Un ejemplo', '', ''],
          ],
        },
      ],
      bitacora: 'El mito que más me gustó: ________',
    },
    clave: [
      'Mito: el mundo o los seres, dioses, Manco Kapac · Leyenda: un lugar o costumbre, personas y seres, el Ekeko',
    ],
  },
  {
    id: 'cl6-sociodrama',
    tema: /sociodrama/i,
    titulo: 'El sociodrama',
    reto: '¿Cómo mostrar un problema del curso para que todos lo entiendan?',
    calentamiento: 'Estatuas: el curso se congela representando una emoción.',
    explicacion:
      'El sociodrama es una representación corta de un problema social real (discriminación, acoso, cuidado del agua) para analizarlo. Pasos: elegir el problema, repartir personajes, representarlo y conversar sobre cómo se resuelve.',
    ejercicios: [
      'Elegir un problema real y escribir su situación (5 min).',
      'Ensayar el sociodrama en grupos (8 min).',
      'Presentar y analizar con el curso (7 min).',
    ],
    juego: '«Final alternativo»: el curso pide cambiar el final y el grupo lo representa de nuevo.',
    evaluacion: {
      hacer1: { que: 'Representa su personaje con claridad', medicion: 'niveles' },
      hacer2: { que: 'Propone una solución al problema', medicion: 'niveles' },
      ser: { que: 'Trata los temas con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Nuestro sociodrama',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Planifica el sociodrama de tu grupo.'],
          rotulos: ['Problema:', 'Personajes:', 'Qué pasa:', 'Cómo se resuelve:'],
        },
      ],
      bitacora: 'Lo que aprendimos del problema: ________',
    },
    clave: ['Un problema real, personajes y una solución respetuosa.'],
  },
  {
    id: 'cl6-expositivo',
    tema: /expositivo/i,
    titulo: 'El texto expositivo-científico y el parafraseo',
    reto: '¿Cómo explicarías a un niño de 1.° de Primaria por qué llueve?',
    calentamiento: 'Decir con otras palabras una frase difícil del maestro.',
    explicacion:
      'El texto expositivo-científico explica un fenómeno con datos y vocabulario preciso: introducción, desarrollo (causas, procesos, ejemplos) y conclusión. Parafrasear es decir lo mismo con palabras propias, sin cambiar el sentido.',
    ejercicios: [
      'Leer un texto sobre el ciclo del agua y subrayar términos científicos (7 min).',
      'Parafrasear tres oraciones (7 min).',
      'Hacer un esquema del proceso (6 min).',
    ],
    juego:
      '«Traductores»: un grupo lee una frase científica y otro la dice como para un niño pequeño.',
    evaluacion: {
      hacer1: { que: 'Parafrasea sin cambiar el sentido', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Hace un esquema del texto', medicion: 'niveles' },
      ser: { que: 'Trabaja con atención y orden', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Con mis palabras',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe con tus palabras.'],
          rotulos: [
            '«El agua se evapora por el calor»:',
            '«El vapor se condensa en las nubes»:',
            '«El agua precipita como lluvia»:',
          ],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja el esquema del ciclo del agua.'],
          cuadros: ['Esquema'],
        },
      ],
      bitacora: 'Una palabra científica nueva: ________',
    },
    clave: [
      'El calor convierte el agua en vapor · el vapor se enfría y forma nubes · cae como lluvia',
      'El ciclo en orden.',
    ],
  },
  {
    id: 'cl6-afiche',
    tema: /afiche/i,
    titulo: 'El afiche',
    reto: '¿Qué afiche harías para que nadie bote basura en el río?',
    calentamiento: 'Mirar afiches de la escuela y decir cuál llama más la atención.',
    explicacion:
      'El afiche comunica un mensaje con imagen y pocas palabras: eslogan (frase corta que se recuerda), imagen central, texto breve y datos (quién, cuándo, dónde). Debe leerse de lejos en segundos.',
    ejercicios: [
      'Analizar dos afiches: ¿cuál se entiende más rápido? (5 min).',
      'Crear eslóganes para una campaña (6 min).',
      'Diseñar el afiche en grupos (9 min).',
    ],
    juego: '«Tres segundos»: se muestra un afiche tres segundos y el curso dice qué recuerda.',
    evaluacion: {
      hacer1: { que: 'Crea un eslogan claro', medicion: 'niveles' },
      hacer2: { que: 'Diseña un afiche con sus partes', medicion: 'niveles' },
      ser: { que: 'Cuida el medio ambiente', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi afiche',
      bloques: [
        { tipo: 'lineas', instrucciones: ['Escribe tu eslogan.'], rotulos: ['Eslogan:'] },
        { tipo: 'cuadros', instrucciones: ['Diseña tu afiche.'], cuadros: ['Mi afiche'] },
      ],
      bitacora: 'Dónde pegaría mi afiche: ________',
    },
    clave: ['Un eslogan corto y un afiche con imagen central, texto breve y datos.'],
  },
  {
    id: 'cl6-discurso',
    tema: /discurso/i,
    titulo: 'El discurso y hablar en público',
    reto: 'Si fueras presidente del curso, ¿qué dirías el primer día?',
    calentamiento: 'Respiración y postura: pararse firme, hombros sueltos, voz desde el estómago.',
    explicacion:
      'El discurso es un texto para decir ante un público con un propósito (agradecer, proponer, conmemorar). Partes: saludo a las autoridades y al público, introducción, cuerpo con ideas y cierre. Al decirlo: voz firme, pausas, mirada al público.',
    ejercicios: [
      'Leer un discurso modelo y marcar sus partes (6 min).',
      'Escribir un discurso corto de campaña o agradecimiento (8 min).',
      'Decirlo ante un grupo (6 min).',
    ],
    juego: '«El atril»: cada voluntario dice el saludo de su discurso como en un acto cívico.',
    evaluacion: {
      hacer1: { que: 'Habla en público con voz firme', medicion: 'niveles' },
      hacer2: { que: 'Escribe un discurso con sus partes', medicion: 'niveles' },
      ser: { que: 'Escucha con respeto a los oradores', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi discurso',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tu discurso.'],
          rotulos: ['Saludo:', 'Introducción:', 'Idea 1:', 'Idea 2:', 'Cierre:'],
        },
      ],
      bitacora: 'Lo que más me costó al hablar en público: ________',
    },
    clave: ['El discurso con saludo, introducción, dos ideas y cierre.'],
  },
  {
    id: 'cl6-novela',
    tema: /novela/i,
    titulo: 'La novela corta',
    reto: '¿En qué se diferencia una novela de un cuento?',
    calentamiento: 'Recordar el último libro largo que leyeron o les leyeron.',
    explicacion:
      'La novela es una narración más larga que el cuento, con más personajes, varios lugares y capítulos. Para seguirla: personajes principales y secundarios, tiempo y espacio, y el conflicto que se resuelve al final. Se lee por capítulos con un registro de lectura.',
    ejercicios: [
      'Leer el primer capítulo de una novela corta (8 min).',
      'Completar la ficha de personajes y lugares (6 min).',
      'Predecir qué pasará en el capítulo siguiente (6 min).',
    ],
    juego: '«El club de lectura»: en ronda, cada uno dice qué personaje le gustaría ser y por qué.',
    evaluacion: {
      hacer1: { que: 'Identifica personajes, tiempo y espacio', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Lleva su registro de lectura', medicion: 'niveles' },
      ser: { que: 'Cumple con su lectura diaria', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi registro de lectura',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa después de cada capítulo.'],
          columnas: ['Capítulo', 'Lo que pasó', 'Qué creo que pasará'],
          filas: [
            ['1', '', ''],
            ['2', '', ''],
            ['3', '', ''],
          ],
        },
      ],
      bitacora: 'El personaje que más me gusta: ________',
    },
    clave: ['El registro con lo que pasó y una predicción por capítulo.'],
  },
  {
    id: 'cl6-tertulia',
    tema: /tertulia/i,
    titulo: 'La tertulia literaria',
    reto: '¿Qué parte del libro te hizo sentir algo? ¿Por qué?',
    calentamiento: 'Leer en silencio un párrafo y marcar la frase favorita.',
    explicacion:
      'En la tertulia literaria el grupo conversa sobre una lectura: cada uno comparte el párrafo que eligió, lo lee y dice por qué le gustó o qué le recordó. Un moderador da la palabra; se escucha sin juzgar.',
    ejercicios: [
      'Elegir y marcar un párrafo de la lectura (6 min).',
      'Preparar qué dirá sobre su párrafo (5 min).',
      'Tertulia en ronda con moderador (9 min).',
    ],
    juego:
      '«La silla del lector»: quien se sienta en la silla lee su párrafo y los demás escuchan.',
    evaluacion: {
      hacer1: { que: 'Comparte su opinión sobre la lectura', medicion: 'niveles' },
      hacer2: { que: 'Relaciona la lectura con su vida', medicion: 'niveles' },
      ser: { que: 'Escucha sin juzgar', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi párrafo',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Prepara tu participación.'],
          rotulos: ['Libro:', 'Mi frase elegida:', 'Por qué la elegí:', 'Me recordó a:'],
        },
      ],
      bitacora: 'Una idea de un compañero que me gustó: ________',
    },
    clave: ['La frase elegida con una razón personal.'],
  },
  {
    id: 'cl6-autobiografia',
    tema: /autobiograf/i,
    titulo: 'La autobiografía y las interjecciones',
    reto: '¿Qué momentos de tu vida pondrías en un libro sobre ti?',
    calentamiento: 'Decir una fecha importante de la vida y por qué.',
    explicacion:
      'En la autobiografía la persona cuenta su propia vida en primera persona (yo), en orden: nacimiento y familia, infancia, hechos importantes, sueños para el futuro. Las interjecciones expresan emociones en una palabra: ¡ay!, ¡uf!, ¡bravo!, ¡ojalá!',
    ejercicios: [
      'Leer una autobiografía corta y marcar la primera persona (6 min).',
      'Hacer la línea de tiempo de la propia vida (7 min).',
      'Escribir un párrafo con dos interjecciones (7 min).',
    ],
    juego:
      '«Interjecciones en acción»: el maestro cuenta una situación y el curso grita la interjección.',
    evaluacion: {
      hacer1: { que: 'Ordena los hechos de su vida', medicion: 'niveles' },
      hacer2: { que: 'Escribe en primera persona', medicion: 'niveles' },
      ser: { que: 'Respeta la historia de cada compañero', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi vida',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Haz tu línea de tiempo.', 'Escribe sólo lo que quieras compartir.'],
          columnas: ['Año o edad', 'Lo que pasó'],
          filas: [
            ['Nací', ''],
            ['Infancia', ''],
            ['Un recuerdo importante', ''],
            ['Mi sueño', ''],
          ],
        },
        { tipo: 'lineas', instrucciones: ['Escribe dos interjecciones.'], rotulos: ['1:', '2:'] },
      ],
      bitacora: 'El recuerdo que más me gusta: ________',
    },
    clave: [
      'La línea de tiempo en orden, en primera persona.',
      'Dos interjecciones con signos de exclamación.',
    ],
  },
  {
    id: 'cl6-testimonio',
    tema: /testimonio/i,
    titulo: 'El testimonio',
    reto: '¿Qué vivieron tus abuelos que no está en los libros?',
    calentamiento: 'Escuchar una historia real contada por el maestro.',
    explicacion:
      'El testimonio es el relato de alguien que vivió o vio un hecho, contado en primera persona y con sus propias palabras. Sirve para conocer la historia de la comunidad. Se pide permiso a quien lo cuenta y se respeta su voz.',
    ejercicios: [
      'Leer un testimonio y distinguir lo que vio quien lo cuenta (6 min).',
      'Preparar preguntas para pedir un testimonio en casa (6 min).',
      'Contar oralmente un testimonio recogido (8 min).',
    ],
    juego:
      '«La voz de la comunidad»: en ronda, cada uno cuenta en una frase lo que le contó un mayor.',
    evaluacion: {
      hacer1: { que: 'Cuenta un testimonio con fidelidad', medicion: 'niveles' },
      hacer2: { que: 'Escribe el testimonio en primera persona', medicion: 'niveles' },
      ser: { que: 'Valora la memoria de sus mayores', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Un testimonio de mi familia',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Pide a un mayor que te cuente un hecho que vivió.'],
          rotulos: ['Quién lo cuenta:', 'Qué vivió:', 'Cuándo y dónde:', 'Lo que sintió:'],
        },
      ],
      bitacora: 'Lo que aprendí de mi familia: ________',
    },
    clave: ['Un hecho vivido por un familiar, con quién, qué, cuándo, dónde y sentimientos.'],
  },
  {
    id: 'cl6-texto-dramatico',
    tema: /texto dram[aá]tico/i,
    titulo: 'El texto dramático',
    reto: '¿Cómo se escribe una obra para que otros la puedan actuar?',
    calentamiento: 'Leer un diálogo en voz alta con dos voces distintas.',
    explicacion:
      'El texto dramático se escribe para representarse: lista de personajes, diálogos con el nombre de quien habla y acotaciones entre paréntesis que dicen cómo actuar o cómo es el lugar («(entra corriendo)»). Se divide en actos y escenas.',
    ejercicios: [
      'Leer una escena y señalar diálogos y acotaciones (6 min).',
      'Escribir una escena corta en grupos (9 min).',
      'Leerla en voz alta con los roles (5 min).',
    ],
    juego: '«Acotaciones locas»: el maestro lee una acotación y el voluntario la actúa.',
    evaluacion: {
      hacer1: { que: 'Reconoce diálogos y acotaciones', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Escribe una escena con acotaciones', medicion: 'niveles' },
      ser: { que: 'Colabora en la escritura grupal', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi escena',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tu escena.', 'Pon las acotaciones entre paréntesis.'],
          rotulos: ['Personajes:', 'Lugar:', 'PERSONAJE 1:', 'PERSONAJE 2:', 'PERSONAJE 1:'],
        },
      ],
      bitacora: 'El personaje que me gustaría actuar: ________',
    },
    clave: ['Una escena con personajes, diálogos con nombre y al menos una acotación.'],
  },
  {
    id: 'cl6-teatro',
    tema: /teatro/i,
    titulo: 'El teatro: representar una obra',
    reto: '¿Qué necesita una obra para que el público la disfrute?',
    calentamiento: 'Juegos de expresión corporal: caminar como un anciano, un gato, un robot.',
    explicacion:
      'Representar una obra necesita actores (voz, gesto, movimiento), director, escenografía, vestuario y utilería sencillos, y ensayo. En escena se habla hacia el público, no se le da la espalda y se respetan las entradas y salidas.',
    ejercicios: [
      'Repartir roles de la escena escrita (5 min).',
      'Ensayar con voz y movimiento (9 min).',
      'Presentar ante el curso (6 min).',
    ],
    juego: '«Congelados»: durante la escena el director grita «¡alto!» y todos se quedan quietos.',
    evaluacion: {
      hacer1: { que: 'Actúa con voz clara y gestos', medicion: 'niveles' },
      hacer2: { que: 'Cumple su rol en el montaje', medicion: 'cotejo' },
      ser: { que: 'Es buen público con los demás', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Nuestra obra',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Organiza el montaje.'],
          columnas: ['Rol', 'Quién'],
          filas: [
            ['Director', ''],
            ['Actores', ''],
            ['Escenografía', ''],
            ['Vestuario', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['¿Qué salió mejor en la presentación?'],
          rotulos: ['Respuesta:'],
        },
      ],
      bitacora: 'Lo que sentí en el escenario: ________',
    },
    clave: ['Los roles repartidos y una valoración de la presentación.'],
  },
  {
    id: 'cl6-plan-redaccion',
    tema: /plan de redacci/i,
    titulo: 'El plan de redacción',
    reto: '¿Por qué es más fácil escribir si primero hacemos un plan?',
    calentamiento: 'Ordenar tres oraciones desordenadas de un texto.',
    explicacion:
      'Antes de escribir se planifica: tema, propósito (para qué), destinatario (para quién), ideas principales en orden y tipo de texto. Después se escribe el borrador, se revisa (ortografía, orden, claridad) y se pasa en limpio.',
    ejercicios: [
      'Completar un plan de redacción para un tema dado (7 min).',
      'Escribir el borrador siguiendo el plan (8 min).',
      'Revisar el borrador de la pareja con una lista (5 min).',
    ],
    juego: '«El editor»: cada pareja busca tres errores en un texto del maestro.',
    evaluacion: {
      hacer1: { que: 'Completa un plan de redacción', medicion: 'cotejo' },
      hacer2: { que: 'Revisa y mejora su borrador', medicion: 'niveles' },
      ser: { que: 'Acepta las sugerencias de su pareja', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi plan',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa tu plan.'],
          rotulos: ['Tema:', 'Para qué escribo:', 'Para quién:', 'Idea 1:', 'Idea 2:', 'Idea 3:'],
        },
        {
          tipo: 'tabla',
          instrucciones: ['Revisa tu borrador: Sí o No.'],
          columnas: ['Reviso', 'Sí o No'],
          filas: [
            ['Las ideas están en orden', ''],
            ['Usé punto y mayúscula', ''],
          ],
        },
      ],
      bitacora: 'Lo que corregí en mi borrador: ________',
    },
    clave: ['El plan completo y la revisión del borrador.'],
  },
  {
    id: 'cl6-redes-sociales',
    tema: /redes sociales/i,
    titulo: 'Las redes sociales y la seguridad digital',
    reto: '¿Qué no deberías publicar nunca en internet?',
    calentamiento: 'Levantar la mano: ¿quién usa WhatsApp, TikTok o Facebook en casa?',
    explicacion:
      'Las redes sociales comunican rápido a mucha gente, pero lo que se publica queda. Seguridad: no compartir datos personales (dirección, colegio, contraseñas), no aceptar desconocidos, pensar antes de publicar, contar a un adulto si algo incomoda. El ciberacoso es violencia y se denuncia.',
    ejercicios: [
      'Analizar publicaciones: ¿segura o peligrosa? (7 min).',
      'Escribir un mensaje respetuoso para una red social (6 min).',
      'Crear normas del curso para usar internet (7 min).',
    ],
    juego: '«¿Lo publico?»: el maestro lee una publicación y el curso dice sí o no y por qué.',
    evaluacion: {
      hacer1: { que: 'Distingue publicaciones seguras y peligrosas', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Escribe mensajes respetuosos', medicion: 'niveles' },
      ser: { que: 'Cuida sus datos y los de otros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Seguro en internet',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['¿Es seguro publicarlo? Marca V o F.'],
          frases: [
            'La dirección de mi casa.',
            'Un dibujo que hice, sin mi nombre completo.',
            'Mi contraseña para que un amigo entre.',
            'La foto de un compañero sin su permiso.',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe una norma para usar las redes.'],
          rotulos: ['Norma:'],
        },
      ],
      bitacora: 'A quién le cuento si algo me incomoda: ________',
    },
    clave: ['a) F   b) V   c) F   d) F', 'Una norma de cuidado o respeto.'],
  },
]

// Temas que completan los 12 por trimestre en 4.° a 6.° (27-12-2026): gramática,
// ortografía y técnicas de estudio que ninguna guía de tipo de texto cubría.
const K4 = [
  {
    id: 'cl4-sustantivo',
    tema: /el sustantivo: g[eé]nero/i,
    titulo: 'El sustantivo: género y número',
    reto: '¿Se dice «la mesa» o «el mesa»?',
    calentamiento: 'Nombrar cosas del aula y decir «el» o «la» antes de cada una.',
    explicacion:
      'El sustantivo nombra personas, animales, cosas, lugares o ideas. Tiene género: masculino (el niño, el árbol) o femenino (la niña, la flor). Y número: singular, uno (el libro), o plural, varios (los libros). Para el plural se agrega -s o -es: lápiz, lápices.',
    ejercicios: [
      'Clasificar sustantivos por género (6 min).',
      'Pasar sustantivos a plural (7 min).',
      'Escribir oraciones cambiando género y número (7 min).',
    ],
    juego:
      '«Cambia la tarjeta»: el maestro dice un sustantivo y los grupos lo dicen en femenino o plural.',
    evaluacion: {
      hacer1: { que: 'Identifica género y número', medicion: 'conteo', meta: 8 },
      hacer2: { que: 'Forma plurales correctamente', medicion: 'conteo', meta: 5 },
      ser: { que: 'Corrige con respeto los errores de otros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Género y número',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Singular', 'Plural'],
          filas: [
            ['el pez', ''],
            ['la canción', ''],
            ['el árbol', ''],
            ['la luz', ''],
          ],
        },
      ],
      bitacora: 'Cinco sustantivos de mi casa: ________',
    },
    clave: ['los peces · las canciones · los árboles · las luces'],
  },
  {
    id: 'cl4-clases-sustantivo',
    tema: /clases de sustantivos/i,
    titulo: 'Clases de sustantivos',
    reto: '¿«Bolivia» y «país» se escriben igual?',
    calentamiento: 'Escribir en la pizarra: perro, Firulais, jauría.',
    explicacion:
      'Sustantivos comunes nombran en general (río, ciudad) y van con minúscula. Propios nombran uno en particular (Pilcomayo, Sucre) y van con mayúscula. Individuales nombran uno (árbol, oveja). Colectivos nombran un grupo en singular (bosque, rebaño, enjambre).',
    ejercicios: [
      'Clasificar sustantivos en común o propio (6 min).',
      'Unir individuales con su colectivo (7 min).',
      'Escribir un párrafo con los cuatro tipos (7 min).',
    ],
    juego:
      '«Colectivos»: el maestro dice «oveja» y el grupo que primero dice «rebaño» gana un punto.',
    evaluacion: {
      hacer1: { que: 'Clasifica sustantivos', medicion: 'conteo', meta: 8 },
      hacer2: { que: 'Relaciona individuales y colectivos', medicion: 'conteo', meta: 4 },
      ser: { que: 'Participa con entusiasmo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Clases de sustantivos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe el colectivo.'],
          columnas: ['Individual', 'Colectivo'],
          filas: [
            ['árbol', ''],
            ['oveja', ''],
            ['abeja', ''],
            ['pez', ''],
          ],
        },
      ],
      bitacora: 'Un sustantivo propio de mi comunidad: ________',
    },
    clave: ['bosque · rebaño · enjambre · cardumen'],
  },
  {
    id: 'cl4-punto-mayusculas',
    tema: /el punto y las may[uú]sculas/i,
    titulo: 'El punto y las mayúsculas',
    reto: '¿Dónde termina una oración?',
    calentamiento: 'Leer en voz alta un texto sin puntos y ver qué pasa.',
    explicacion:
      'El punto indica el final de una oración. Hay punto seguido (sigue el mismo tema en la misma línea), punto y aparte (cambia de idea, nuevo párrafo) y punto final (termina el texto). Después del punto se escribe con mayúscula. También van con mayúscula los nombres propios.',
    ejercicios: [
      'Poner puntos a un texto (7 min).',
      'Corregir mayúsculas (6 min).',
      'Escribir un texto de dos párrafos (7 min).',
    ],
    juego:
      '«Semáforo del punto»: al leer, el curso se detiene en cada punto; quien sigue de largo pierde.',
    evaluacion: {
      hacer1: { que: 'Usa el punto correctamente', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Usa mayúsculas correctamente', medicion: 'conteo', meta: 5 },
      ser: { que: 'Revisa su escritura', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El punto',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Pon los puntos y mayúsculas.'],
          rotulos: ['mi perro se llama toby le gusta correr en la plaza'],
        },
      ],
      bitacora: 'Cuántos puntos tiene mi texto: ________',
    },
    clave: ['Mi perro se llama Toby. Le gusta correr en la plaza.'],
  },
  {
    id: 'cl4-silabas',
    tema: /s[ií]labas t[oó]nicas/i,
    titulo: 'Sílabas tónicas y átonas',
    reto: '¿Dónde suena más fuerte «camión»?',
    calentamiento: 'Aplaudir las sílabas de su nombre y golpear más fuerte la que suena más.',
    explicacion:
      'Todas las palabras tienen una sílaba que suena más fuerte: la sílaba tónica (ca-MIÓN, ME-sa). Las demás son átonas. A veces la tónica lleva tilde y a veces no.',
    ejercicios: [
      'Separar en sílabas y marcar la tónica (8 min).',
      'Clasificar palabras por la posición de la tónica (6 min).',
      'Leer con énfasis (6 min).',
    ],
    juego: '«Golpe fuerte»: el curso aplaude sílabas y da un pisotón en la tónica.',
    evaluacion: {
      hacer1: { que: 'Identifica la sílaba tónica', medicion: 'conteo', meta: 8 },
      hacer2: { que: 'Separa en sílabas', medicion: 'conteo', meta: 8 },
      ser: { que: 'Escucha con atención', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La sílaba fuerte',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Separa y marca la tónica.'],
          columnas: ['Palabra', 'Sílabas', 'Tónica'],
          filas: [
            ['ventana', '', ''],
            ['árbol', '', ''],
            ['canción', '', ''],
            ['pájaro', '', ''],
          ],
        },
      ],
      bitacora: 'La sílaba tónica de mi nombre: ________',
    },
    clave: ['ven-ta-na, ta · ár-bol, ár · can-ción, ción · pá-ja-ro, pá'],
  },
  {
    id: 'cl4-acentuacion',
    tema: /agudas, graves y esdr[uú]julas/i,
    titulo: 'Palabras agudas, graves y esdrújulas',
    reto: '¿Por qué «sofá» lleva tilde y «mesa» no?',
    calentamiento: 'Repasar la sílaba tónica con aplausos.',
    explicacion:
      'Según su sílaba tónica: agudas, la última (ca-fé, re-loj): llevan tilde si terminan en n, s o vocal. Graves, la penúltima (ár-bol, me-sa): llevan tilde si NO terminan en n, s o vocal. Esdrújulas, la antepenúltima (mú-si-ca): siempre llevan tilde.',
    ejercicios: [
      'Clasificar palabras (8 min).',
      'Decidir si llevan tilde (7 min).',
      'Corregir un texto (5 min).',
    ],
    juego:
      '«Tres casas»: tres zonas del aula; los niños corren a la casa aguda, grave o esdrújula.',
    evaluacion: {
      hacer1: { que: 'Clasifica palabras por su acento', medicion: 'conteo', meta: 9 },
      hacer2: { que: 'Aplica las reglas de la tilde', medicion: 'conteo', meta: 6 },
      ser: { que: 'Revisa con paciencia', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Agudas, graves y esdrújulas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Clasifica.'],
          columnas: ['Palabra', 'Aguda, grave o esdrújula'],
          filas: [
            ['canción', ''],
            ['lápiz', ''],
            ['número', ''],
            ['papel', ''],
          ],
        },
      ],
      bitacora: 'Una esdrújula que uso mucho: ________',
    },
    clave: ['aguda · grave · esdrújula · aguda'],
  },
  {
    id: 'cl4-prefijos',
    tema: /prefijos y sufijos/i,
    titulo: 'Prefijos y sufijos: formamos palabras',
    reto: '¿Qué cambia entre «hacer» y «deshacer»?',
    calentamiento: 'Escribir «feliz», «infeliz», «felicidad».',
    explicacion:
      'Muchas palabras se forman agregando partes a una raíz. El prefijo va antes y cambia el significado: des- (deshacer), in- (inútil), re- (releer), pre- (prever). El sufijo va después: -ero (panadero), -ito (perrito), -dad (bondad), -mente (rápidamente).',
    ejercicios: [
      'Separar prefijo, raíz y sufijo (7 min).',
      'Formar palabras nuevas (7 min).',
      'Escribir su significado (6 min).',
    ],
    juego:
      '«Fábrica de palabras»: con tarjetas de raíces, prefijos y sufijos, los grupos forman la mayor cantidad.',
    evaluacion: {
      hacer1: { que: 'Identifica prefijos y sufijos', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Forma palabras nuevas', medicion: 'conteo', meta: 6 },
      ser: { que: 'Trabaja en equipo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Formamos palabras',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Forma palabras.'],
          columnas: ['Raíz', 'Con prefijo', 'Con sufijo'],
          filas: [
            ['hacer', '', ''],
            ['leer', '', ''],
            ['pan', '', ''],
          ],
        },
      ],
      bitacora: 'Una palabra nueva que formé: ________',
    },
    clave: ['deshacer · releer · panadero'],
  },
  {
    id: 'cl4-pronombres',
    tema: /pronombres relativos/i,
    titulo: 'Los pronombres relativos',
    reto: '¿Cómo unir «Tengo un perro» y «El perro es negro»?',
    calentamiento: 'Unir dos oraciones cortas en una sola en la pizarra.',
    explicacion:
      'Los pronombres reemplazan al sustantivo para no repetirlo. Los relativos (que, quien, cual, cuyo, donde) unen dos oraciones y se refieren a algo ya dicho: «Tengo un perro que es negro». «La niña con quien juego vive aquí».',
    ejercicios: [
      'Subrayar pronombres relativos (6 min).',
      'Unir pares de oraciones (8 min).',
      'Escribir tres oraciones propias (6 min).',
    ],
    juego: '«Une las piezas»: los grupos unen tarjetas de oraciones con el relativo correcto.',
    evaluacion: {
      hacer1: { que: 'Identifica pronombres relativos', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Une oraciones con relativos', medicion: 'conteo', meta: 4 },
      ser: { que: 'Comparte sus ideas', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Relativos',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Une con que, quien o donde.'],
          rotulos: ['Visité el pueblo. Nací en el pueblo.', 'Tengo una amiga. Mi amiga canta.'],
        },
      ],
      bitacora: 'Una oración con «que»: ________',
    },
    clave: ['Visité el pueblo donde nací. · Tengo una amiga que canta.'],
  },
  {
    id: 'cl4-modos-verbo',
    tema: /modos del verbo/i,
    titulo: 'Los modos del verbo',
    reto: '¿Es igual «come», «comas» y «¡come!»?',
    calentamiento: 'Decir la misma acción como hecho, deseo y orden.',
    explicacion:
      'El verbo expresa acciones. Sus modos muestran la actitud de quien habla: indicativo, hechos reales (Juan come); subjuntivo, deseos o dudas (Ojalá Juan coma); imperativo, órdenes o pedidos (¡Come, Juan!).',
    ejercicios: [
      'Clasificar oraciones por modo (7 min).',
      'Transformar una oración a los tres modos (7 min).',
      'Escribir instrucciones en imperativo (6 min).',
    ],
    juego: '«El mandón»: un niño da órdenes en imperativo y el curso las cumple.',
    evaluacion: {
      hacer1: { que: 'Identifica el modo del verbo', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Transforma oraciones', medicion: 'conteo', meta: 3 },
      ser: { que: 'Pide las cosas con cortesía', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Modos del verbo',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe el modo.'],
          columnas: ['Oración', 'Modo'],
          filas: [
            ['Mañana llueve.', ''],
            ['Ojalá llueva.', ''],
            ['¡Cierra la ventana!', ''],
          ],
        },
      ],
      bitacora: 'Un deseo en subjuntivo: ________',
    },
    clave: ['indicativo · subjuntivo · imperativo'],
  },
  {
    id: 'cl4-homonimas',
    tema: /par[oó]nimas|hom[oó]nimas|hom[oó]grafas/i,
    titulo: 'Palabras homónimas, homófonas y parónimas',
    reto: '¿«Vaca» y «baca» significan lo mismo?',
    calentamiento: 'Escribir «vino» (bebida) y «vino» (de venir) y preguntar la diferencia.',
    explicacion:
      'Homónimas: se escriben y suenan igual pero significan distinto (vino de bebida y vino de venir); también se llaman homógrafas. Homófonas: suenan igual pero se escriben distinto (vaca y baca, hola y ola). Parónimas: se parecen pero no son iguales (actitud y aptitud).',
    ejercicios: [
      'Clasificar pares de palabras (7 min).',
      'Escribir oraciones con homófonas (7 min).',
      'Elegir la palabra correcta (6 min).',
    ],
    juego: '«Dibujo doble»: los grupos dibujan los dos significados de una palabra homónima.',
    evaluacion: {
      hacer1: { que: 'Clasifica homónimas, homófonas y parónimas', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Usa la palabra correcta en una oración', medicion: 'conteo', meta: 4 },
      ser: { que: 'Pregunta cuando tiene dudas', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Palabras parecidas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe qué significa cada una.'],
          columnas: ['Palabra', 'Significado'],
          filas: [
            ['ola', ''],
            ['hola', ''],
            ['vaca', ''],
            ['baca', ''],
          ],
        },
      ],
      bitacora: 'Un par de homófonas que encontré: ________',
    },
    clave: ['onda del mar · saludo · animal · portaequipaje del auto'],
  },
  {
    id: 'cl4-conectores-tiempo',
    tema: /conectores de tiempo/i,
    titulo: 'Los conectores de tiempo',
    reto: '¿Cómo cuentas lo que hiciste el domingo en orden?',
    calentamiento: 'Contar la mañana de hoy en tres pasos.',
    explicacion:
      'Los conectores de tiempo ordenan los hechos: primero, luego, después, más tarde, mientras, al final, finalmente. Ayudan a que una narración o una receta se entienda.',
    ejercicios: [
      'Ordenar oraciones con conectores (7 min).',
      'Completar un relato (6 min).',
      'Escribir lo que hicieron ayer (7 min).',
    ],
    juego: '«La historia encadenada»: cada niño agrega una oración empezando con un conector.',
    evaluacion: {
      hacer1: { que: 'Usa conectores de tiempo', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Ordena hechos en un relato', medicion: 'niveles' },
      ser: { que: 'Escucha a sus compañeros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Primero, luego, al final',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa con conectores.'],
          rotulos: ['___ me levanté.', '___ desayuné.', '___ fui a la escuela.'],
        },
      ],
      bitacora: 'Mi domingo con conectores: ________',
    },
    clave: ['Primero · Luego · Al final'],
  },
  {
    id: 'cl4-internet',
    tema: /investigaci[oó]n: buscamos informaci[oó]n/i,
    titulo: 'Buscamos información en internet',
    reto: '¿Todo lo que dice internet es cierto?',
    calentamiento: 'Mostrar dos páginas sobre un mismo tema y compararlas.',
    explicacion:
      'Para investigar en internet: escribir palabras clave en el buscador, elegir páginas confiables (instituciones, bibliotecas, enciclopedias), comparar con otra fuente, anotar de dónde sacamos los datos y escribir con nuestras palabras. Nunca damos datos personales.',
    ejercicios: [
      'Elegir palabras clave para un tema (6 min).',
      'Comparar dos fuentes (8 min).',
      'Hacer una ficha de investigación (6 min).',
    ],
    juego: '«¿Confiable o no?»: el maestro muestra fuentes y el curso vota si son confiables.',
    evaluacion: {
      hacer1: { que: 'Elige palabras clave', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Elabora una ficha con su fuente', medicion: 'niveles' },
      ser: { que: 'Usa internet con cuidado', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Investigo',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Ficha de investigación.'],
          rotulos: ['Tema:', 'Palabras clave:', 'Fuente:', 'Lo que aprendí:'],
        },
      ],
      bitacora: 'Una fuente confiable que usé: ________',
    },
    clave: ['Ficha completa con la fuente.'],
  },
  {
    id: 'cl4-dramatizacion',
    tema: /dramatizaci[oó]n y la expresi/i,
    titulo: 'La dramatización y la expresión corporal',
    reto: '¿Cómo muestras que estás triste sin hablar?',
    calentamiento: 'Mímica de emociones: alegría, miedo, enojo.',
    explicacion:
      'Dramatizar es representar una historia con el cuerpo, la voz y los gestos. Se usan personajes, diálogos y un escenario. La expresión corporal comunica sin palabras: postura, gestos, mirada, movimiento.',
    ejercicios: [
      'Practicar gestos de emociones (6 min).',
      'Leer un guion corto en grupo (7 min).',
      'Ensayar la dramatización (7 min).',
    ],
    juego: '«Teatro relámpago»: los grupos presentan una escena de un minuto.',
    evaluacion: {
      hacer1: { que: 'Usa gestos y voz al dramatizar', medicion: 'niveles' },
      hacer2: { que: 'Participa en la escena del grupo', medicion: 'cotejo' },
      ser: { que: 'Respeta a quien actúa', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Dramatizamos',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe un diálogo corto.'],
          rotulos: ['Personaje 1:', 'Personaje 2:', 'Personaje 1:'],
        },
      ],
      bitacora: 'El personaje que me tocó: ________',
    },
    clave: ['Diálogo con signos de raya o dos puntos.'],
  },
  {
    id: 'cl4-comas',
    tema: /comas enumerativas/i,
    titulo: 'Las comas enumerativas, vocativas y explicativas',
    reto: '¿Por qué «Vamos a comer, niños» no es «Vamos a comer niños»?',
    calentamiento: 'Leer la frase con y sin coma.',
    explicacion:
      'La coma marca una pausa corta. Enumerativa: separa elementos de una lista (compré papa, arroz y fideo). Vocativa: separa el nombre de a quien hablamos (Ana, ven aquí). Explicativa: encierra una aclaración (La Paz, sede de gobierno, está en el altiplano).',
    ejercicios: [
      'Clasificar comas en oraciones (7 min).',
      'Poner comas a un texto (7 min).',
      'Escribir una oración de cada tipo (6 min).',
    ],
    juego: '«La pausa»: al leer, el curso respira en cada coma.',
    evaluacion: {
      hacer1: { que: 'Identifica clases de comas', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Usa la coma correctamente', medicion: 'conteo', meta: 4 },
      ser: { que: 'Revisa su escritura', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La coma',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Pon las comas.'],
          rotulos: ['Traje lápiz borrador regla y cuaderno.', 'Luis cierra la puerta.'],
        },
      ],
      bitacora: 'Una lista de lo que hay en mi mochila: ________',
    },
    clave: ['lápiz, borrador, regla y cuaderno · Luis, cierra la puerta.'],
  },
  {
    id: 'cl4-oraciones-intencion',
    tema: /oraciones seg[uú]n la intenci/i,
    titulo: 'Clases de oraciones según la intención',
    reto: '¿Es igual «Llueve», «¿Llueve?» y «¡Llueve!»?',
    calentamiento: 'Decir «llueve» con tres entonaciones.',
    explicacion:
      'Según lo que quiere el hablante, las oraciones son: enunciativas, informan (Hoy llueve); interrogativas, preguntan (¿Hoy llueve?); exclamativas, expresan emoción (¡Qué lluvia!); imperativas, ordenan (Cierra la ventana); desiderativas, expresan deseo (Ojalá llueva); dubitativas, duda (Quizá llueva).',
    ejercicios: [
      'Clasificar oraciones (7 min).',
      'Transformar una oración en tres clases (7 min).',
      'Escribir un diálogo con varias clases (6 min).',
    ],
    juego:
      '«La entonación»: el maestro muestra una tarjeta y el curso dice la oración con esa intención.',
    evaluacion: {
      hacer1: { que: 'Clasifica oraciones por intención', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Usa signos de pregunta y exclamación', medicion: 'conteo', meta: 4 },
      ser: { que: 'Habla con buena entonación', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Intención',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe la clase.'],
          columnas: ['Oración', 'Clase'],
          filas: [
            ['¿Vienes mañana?', ''],
            ['¡Qué bonito!', ''],
            ['Ojalá gane.', ''],
            ['Trae tu cuaderno.', ''],
          ],
        },
      ],
      bitacora: 'Una pregunta para mi familia: ________',
    },
    clave: ['interrogativa · exclamativa · desiderativa · imperativa'],
  },
  {
    id: 'cl4-sujeto-predicado',
    tema: /sujeto y predicado: n[uú]cleos/i,
    titulo: 'Sujeto y predicado: núcleos y concordancia',
    reto: '¿Quién hace la acción en «Los niños juegan»?',
    calentamiento: 'Preguntar «¿quién?» y «¿qué hace?» a oraciones de la pizarra.',
    explicacion:
      'La oración tiene sujeto (de quién se habla) y predicado (lo que se dice del sujeto). El núcleo del sujeto es un sustantivo (niños) y el del predicado es el verbo (juegan). Sujeto y verbo concuerdan en número: el niño juega, los niños juegan.',
    ejercicios: [
      'Separar sujeto y predicado (7 min).',
      'Marcar los núcleos (6 min).',
      'Corregir errores de concordancia (7 min).',
    ],
    juego: '«Arma la oración»: un grupo tiene sujetos y otro predicados; se unen concordando.',
    evaluacion: {
      hacer1: { que: 'Separa sujeto y predicado', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Marca núcleos y concordancia', medicion: 'conteo', meta: 4 },
      ser: { que: 'Corrige con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Sujeto y predicado',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Separa.'],
          columnas: ['Oración', 'Sujeto', 'Predicado'],
          filas: [
            ['Mi abuela teje un aguayo.', '', ''],
            ['Los cóndores vuelan alto.', '', ''],
          ],
        },
      ],
      bitacora: 'Una oración sobre mi familia: ________',
    },
    clave: ['Mi abuela · teje un aguayo · Los cóndores · vuelan alto'],
  },
  {
    id: 'cl4-ger-gir',
    tema: /-ger y en -gir/i,
    titulo: 'Verbos terminados en -ger y -gir',
    reto: '¿Se escribe «recojer» o «recoger»?',
    calentamiento: 'Escribir en la pizarra: coger, elegir, proteger, dirigir.',
    explicacion:
      'Los verbos que terminan en -ger y -gir se escriben con g: recoger, proteger, elegir, dirigir, corregir. Excepciones: tejer y crujir. Al conjugar, la g cambia a j antes de a y o: recojo, elijo, protejo, pero recoges, eliges.',
    ejercicios: [
      'Completar verbos con g o j (7 min).',
      'Conjugar en yo y tú (7 min).',
      'Escribir oraciones (6 min).',
    ],
    juego: '«G o J»: el maestro dicta y el curso levanta la tarjeta G o J.',
    evaluacion: {
      hacer1: { que: 'Escribe verbos en -ger y -gir', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Conjuga cambiando g por j', medicion: 'conteo', meta: 4 },
      ser: { que: 'Revisa su ortografía', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'G y J en verbos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Conjuga.'],
          columnas: ['Verbo', 'Yo', 'Tú'],
          filas: [
            ['recoger', '', ''],
            ['elegir', '', ''],
            ['proteger', '', ''],
          ],
        },
      ],
      bitacora: 'Un verbo en -gir que usé hoy: ________',
    },
    clave: ['recojo, recoges · elijo, eliges · protejo, proteges'],
  },
]

const K5 = [
  {
    id: 'cl5-analogias',
    tema: /analog[ií]as: relaci[oó]n de sin[oó]nimos/i,
    titulo: 'Analogías de sinónimos y de función',
    reto: 'Lápiz es a escribir como tijera es a...',
    calentamiento: 'Resolver tres analogías orales rápidas.',
    explicacion:
      'Una analogía compara dos pares de palabras con la misma relación: «alegre es a contento como triste es a apenado» (sinónimos); «lápiz es a escribir como tijera es a cortar» (función). Primero se descubre la relación del primer par y se aplica al segundo.',
    ejercicios: [
      'Resolver analogías de sinónimos (7 min).',
      'Resolver analogías de función (7 min).',
      'Inventar dos analogías (6 min).',
    ],
    juego: '«Desafío de analogías»: los grupos se plantean analogías y ganan puntos.',
    evaluacion: {
      hacer1: { que: 'Resuelve analogías', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Explica la relación', medicion: 'niveles' },
      ser: { que: 'Respeta los turnos del desafío', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Analogías',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa.'],
          rotulos: [
            'Rápido es a veloz como bonito es a ___.',
            'Escoba es a barrer como cuchara es a ___.',
            'Ojo es a ver como oído es a ___.',
          ],
        },
      ],
      bitacora: 'Una analogía que inventé: ________',
    },
    clave: ['lindo · comer · oír'],
  },
  {
    id: 'cl5-analogias-ubicacion',
    tema: /analog[ií]as: relaci[oó]n de ubicaci/i,
    titulo: 'Analogías de ubicación',
    reto: 'Pez es a río como vicuña es a...',
    calentamiento: 'Preguntar dónde vive o está cada cosa: pez, libro, avión.',
    explicacion:
      'En las analogías de ubicación la relación es dónde está o vive algo: «pez es a río como vicuña es a altiplano», «libro es a biblioteca como medicina es a farmacia». Se descubre la relación y se aplica al segundo par.',
    ejercicios: [
      'Resolver analogías de ubicación (8 min).',
      'Distinguir de las de función (6 min).',
      'Crear analogías con lugares de Bolivia (6 min).',
    ],
    juego: '«¿Dónde está?»: el maestro dice un objeto y los grupos dan una analogía de ubicación.',
    evaluacion: {
      hacer1: { que: 'Resuelve analogías de ubicación', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Crea analogías', medicion: 'conteo', meta: 2 },
      ser: { que: 'Participa con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Ubicación',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa.'],
          rotulos: [
            'Avión es a aeropuerto como tren es a ___.',
            'Estudiante es a escuela como enfermo es a ___.',
            'Salar es a Uyuni como lago es a ___.',
          ],
        },
      ],
      bitacora: 'Mi analogía con un lugar de Bolivia: ________',
    },
    clave: ['estación · hospital · Titicaca'],
  },
  {
    id: 'cl5-diccionario',
    tema: /abreviaturas del diccionario/i,
    titulo: 'Las abreviaturas del diccionario',
    reto: '¿Qué significa «s. f.» en el diccionario?',
    calentamiento: 'Abrir el diccionario en una palabra y leer todo lo que dice.',
    explicacion:
      'El diccionario usa abreviaturas para ahorrar espacio: s. (sustantivo), m. (masculino), f. (femenino), adj. (adjetivo), v. (verbo), tr. (transitivo), adv. (adverbio), pl. (plural), fig. (sentido figurado), Bol. (uso en Bolivia). Se explican al inicio del diccionario.',
    ejercicios: [
      'Buscar palabras y leer sus abreviaturas (8 min).',
      'Unir abreviatura con su significado (6 min).',
      'Escribir la entrada de una palabra inventada (6 min).',
    ],
    juego: '«Carrera del diccionario»: gana quien encuentra primero la palabra y dice su clase.',
    evaluacion: {
      hacer1: { que: 'Interpreta abreviaturas', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Usa el diccionario con rapidez', medicion: 'conteo', meta: 3 },
      ser: { que: 'Cuida los diccionarios', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El diccionario',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe qué significa.'],
          columnas: ['Abreviatura', 'Significa'],
          filas: [
            ['s.', ''],
            ['adj.', ''],
            ['v.', ''],
            ['f.', ''],
          ],
        },
      ],
      bitacora: 'Una palabra nueva que aprendí: ________',
    },
    clave: ['sustantivo · adjetivo · verbo · femenino'],
  },
  {
    id: 'cl5-tilde-diacritica',
    tema: /tilde diacr[ií]tica en los monos/i,
    titulo: 'La tilde diacrítica en los monosílabos',
    reto: '¿«Tu» y «tú» son lo mismo?',
    calentamiento: 'Escribir «él trajo el pan» y preguntar por qué un «el» lleva tilde.',
    explicacion:
      'Los monosílabos no llevan tilde, salvo cuando dos palabras se escriben igual y significan distinto: él (pronombre) / el (artículo); tú / tu; mí / mi; sí (afirmación) / si (condición); té (bebida) / te; dé (dar) / de; más (cantidad) / mas (pero); sé (saber) / se.',
    ejercicios: [
      'Elegir la forma correcta en oraciones (8 min).',
      'Explicar la diferencia (6 min).',
      'Escribir pares de oraciones (6 min).',
    ],
    juego: '«¿Con o sin?»: el maestro dice una oración y el curso levanta la mano si lleva tilde.',
    evaluacion: {
      hacer1: { que: 'Usa la tilde diacrítica', medicion: 'conteo', meta: 8 },
      hacer2: { que: 'Explica el significado de cada forma', medicion: 'niveles' },
      ser: { que: 'Revisa su ortografía', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Tilde diacrítica',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Elige: tu/tú, el/él, si/sí, te/té.'],
          rotulos: [
            '___ cuaderno es nuevo.',
            'Le di ___ libro a ___.',
            '¿Quieres ___? Sí, gracias.',
          ],
        },
      ],
      bitacora: 'Un par que confundía: ________',
    },
    clave: ['Tu · el, él · té'],
  },
  {
    id: 'cl5-determinantes',
    tema: /los determinantes/i,
    titulo: 'Los determinantes',
    reto: '¿Qué cambia entre «un perro», «mi perro» y «ese perro»?',
    calentamiento: 'Decir frases con «perro» cambiando la palabra de adelante.',
    explicacion:
      'Los determinantes acompañan al sustantivo y lo precisan: artículos (el, la, un, una), posesivos (mi, tu, su, nuestro), demostrativos (este, ese, aquel), numerales (dos, tercer) e indefinidos (algún, varios, pocos, muchos). Concuerdan con el sustantivo.',
    ejercicios: [
      'Subrayar determinantes en un texto (7 min).',
      'Clasificarlos (7 min).',
      'Escribir un párrafo usando cinco clases (6 min).',
    ],
    juego: '«Cambia el determinante»: los grupos transforman una frase con cada tipo.',
    evaluacion: {
      hacer1: { que: 'Clasifica determinantes', medicion: 'conteo', meta: 8 },
      hacer2: { que: 'Usa determinantes con concordancia', medicion: 'conteo', meta: 4 },
      ser: { que: 'Corrige con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Determinantes',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe la clase.'],
          columnas: ['Determinante', 'Clase'],
          filas: [
            ['aquella', ''],
            ['nuestro', ''],
            ['tres', ''],
            ['algunos', ''],
          ],
        },
      ],
      bitacora: 'Una frase con un posesivo: ________',
    },
    clave: ['demostrativo · posesivo · numeral · indefinido'],
  },
  {
    id: 'cl5-polisemia',
    tema: /monos[eé]micas y polis[eé]micas/i,
    titulo: 'Palabras monosémicas y polisémicas',
    reto: '¿Cuántos significados tiene «banco»?',
    calentamiento: 'Dibujar en la pizarra un banco para sentarse y un banco de dinero.',
    explicacion:
      'Las palabras monosémicas tienen un solo significado (lápiz, oxígeno). Las polisémicas tienen varios significados relacionados por el contexto: banco (asiento, institución, grupo de peces), hoja (de árbol, de papel, de cuchillo). El contexto dice cuál es.',
    ejercicios: [
      'Buscar significados en el diccionario (7 min).',
      'Escribir oraciones con cada significado (7 min).',
      'Clasificar palabras (6 min).',
    ],
    juego: '«Dibujo doble»: los grupos dibujan dos significados de una palabra polisémica.',
    evaluacion: {
      hacer1: { que: 'Distingue monosémicas y polisémicas', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Usa el contexto para el significado', medicion: 'niveles' },
      ser: { que: 'Comparte su trabajo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Muchos significados',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe dos significados.'],
          rotulos: ['Hoja:', 'Banco:', 'Gato:'],
        },
      ],
      bitacora: 'Una palabra polisémica que encontré: ________',
    },
    clave: ['de árbol, de papel · asiento, institución · animal, herramienta del auto'],
  },
  {
    id: 'cl5-tilde-interrogativa',
    tema: /tilde en palabras interrogativas/i,
    titulo: 'La tilde en interrogativas y exclamativas',
    reto: '¿«Que» lleva tilde en «¿Qué haces?»?',
    calentamiento: 'Escribir preguntas en la pizarra y buscar las palabras que preguntan.',
    explicacion:
      'Qué, quién, cuál, cuánto, cómo, dónde y cuándo llevan tilde cuando preguntan o exclaman, aunque no haya signos: «¿Dónde vives?», «¡Qué lindo!», «No sé cuándo llega». Sin pregunta ni exclamación van sin tilde: «Vivo donde nací».',
    ejercicios: [
      'Poner tildes en preguntas (7 min).',
      'Distinguir con y sin tilde (7 min).',
      'Escribir una entrevista corta (6 min).',
    ],
    juego: '«Preguntón»: en parejas, se hacen preguntas y el otro escribe la palabra con tilde.',
    evaluacion: {
      hacer1: { que: 'Tilda interrogativos y exclamativos', medicion: 'conteo', meta: 8 },
      hacer2: { que: 'Distingue el uso con y sin tilde', medicion: 'conteo', meta: 4 },
      ser: { que: 'Pregunta con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Qué, cómo, dónde',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Pon tilde donde corresponde.'],
          rotulos: ['¿Donde esta mi libro?', 'Lo dejé donde siempre.', '¡Que frío hace!'],
        },
      ],
      bitacora: 'Una pregunta para mi abuela: ________',
    },
    clave: ['Dónde, está · sin tilde · Qué'],
  },
  {
    id: 'cl5-verbo',
    tema: /el verbo: modos y conjugaci/i,
    titulo: 'El verbo: modos y conjugación',
    reto: '¿Cuántas formas tiene el verbo «cantar»?',
    calentamiento: 'Conjugar «cantar» en presente entre todos.',
    explicacion:
      'El verbo cambia según la persona (yo, tú, él, nosotros, ustedes, ellos), el número, el tiempo (presente, pasado, futuro) y el modo (indicativo, subjuntivo, imperativo). Los verbos se agrupan en tres conjugaciones: -ar (cantar), -er (comer), -ir (vivir).',
    ejercicios: [
      'Conjugar verbos de las tres conjugaciones (8 min).',
      'Identificar persona, tiempo y modo (6 min).',
      'Escribir un texto en pasado (6 min).',
    ],
    juego: '«La ruleta del verbo»: una ruleta da verbo, persona y tiempo; el grupo conjuga.',
    evaluacion: {
      hacer1: { que: 'Conjuga verbos', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Identifica persona, tiempo y modo', medicion: 'conteo', meta: 4 },
      ser: { que: 'Trabaja con orden', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Conjugamos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Conjuga en presente.'],
          columnas: ['Persona', 'cantar', 'comer', 'vivir'],
          filas: [
            ['yo', '', '', ''],
            ['nosotros', '', '', ''],
            ['ellos', '', '', ''],
          ],
        },
      ],
      bitacora: 'Lo que hice ayer, en pasado: ________',
    },
    clave: ['canto, como, vivo · cantamos, comemos, vivimos · cantan, comen, viven'],
  },
  {
    id: 'cl5-g-j',
    tema: /uso de la g y la j/i,
    titulo: 'Uso de la G y la J',
    reto: '¿«Jirafa» o «girafa»?',
    calentamiento: 'Dictado de cinco palabras con g y j.',
    explicacion:
      'Se escriben con g: las palabras con gen (gente, origen), geo (geografía), las terminadas en -gía (biología) y los verbos en -ger y -gir. Con j: las terminadas en -aje y -eje (viaje, garaje), -jería (relojería), y los verbos en -jear. Ge y gi suenan como je y ji.',
    ejercicios: [
      'Completar con g o j (8 min).',
      'Agrupar por regla (6 min).',
      'Escribir oraciones (6 min).',
    ],
    juego: '«G o J»: el maestro dicta y los grupos levantan la tarjeta correcta.',
    evaluacion: {
      hacer1: { que: 'Aplica reglas de g y j', medicion: 'conteo', meta: 8 },
      hacer2: { que: 'Explica la regla', medicion: 'niveles' },
      ser: { que: 'Revisa su ortografía', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'G y J',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa con g o j.'],
          rotulos: ['via_e', '_ente', 'biolo_ía', 'rela_ar'],
        },
      ],
      bitacora: 'Una palabra con -aje: ________',
    },
    clave: ['viaje · gente · biología · relajar'],
  },
  {
    id: 'cl5-h',
    tema: /uso de la h/i,
    titulo: 'Uso de la H',
    reto: '¿Por qué «hielo» lleva h si no suena?',
    calentamiento: 'Escribir palabras con h y sin ella: hola/ola, hecho/echo.',
    explicacion:
      'La h no suena. Se escribe h: antes de ie, ue, ui (hielo, hueso, huida); en las formas de haber, hacer, hablar, habitar; en palabras con hidro-, hiper-, hipo- (hidratar); y en interjecciones como ¡ah!, ¡oh! Distingue palabras: hecho (de hacer) / echo (de echar).',
    ejercicios: [
      'Completar con h o sin h (7 min).',
      'Agrupar por regla (6 min).',
      'Distinguir parejas (7 min).',
    ],
    juego: '«La h muda»: los grupos dicen palabras con h; quien la olvida en la pizarra pierde.',
    evaluacion: {
      hacer1: { que: 'Aplica reglas de la h', medicion: 'conteo', meta: 8 },
      hacer2: { que: 'Distingue parejas con y sin h', medicion: 'conteo', meta: 3 },
      ser: { que: 'Revisa su ortografía', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La H',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa con h si hace falta.'],
          rotulos: ['_ueso', '_idratar', '_echo de menos (echar)', '_ielo'],
        },
      ],
      bitacora: 'Una palabra con hie- o hue-: ________',
    },
    clave: ['hueso · hidratar · echo · hielo'],
  },
  {
    id: 'cl5-sujeto',
    tema: /el sujeto: clases/i,
    titulo: 'El sujeto: clases y estructura',
    reto: '¿Quién es el sujeto en «Llegamos tarde»?',
    calentamiento: 'Buscar el sujeto preguntando «¿quién?» al verbo.',
    explicacion:
      'El sujeto puede ser expreso (aparece: Ana canta) o tácito (no aparece pero se sabe por el verbo: Cantamos = nosotros). Su núcleo es un sustantivo o pronombre, y puede tener modificadores: determinante y adjetivo (la niña alegre), o complemento (la niña de trenzas).',
    ejercicios: [
      'Clasificar sujetos en expreso y tácito (7 min).',
      'Marcar núcleo y modificadores (7 min).',
      'Ampliar sujetos (6 min).',
    ],
    juego: '«Sujeto escondido»: el maestro dice una oración y el curso adivina el sujeto tácito.',
    evaluacion: {
      hacer1: { que: 'Clasifica el sujeto', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Marca la estructura del sujeto', medicion: 'conteo', meta: 4 },
      ser: { que: 'Participa con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El sujeto',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe el sujeto y su clase.'],
          columnas: ['Oración', 'Sujeto', 'Clase'],
          filas: [
            ['Jugamos en el patio.', '', ''],
            ['La llama blanca come pasto.', '', ''],
          ],
        },
      ],
      bitacora: 'Una oración con sujeto tácito: ________',
    },
    clave: ['nosotros, tácito · La llama blanca, expreso'],
  },
  {
    id: 'cl5-predicado',
    tema: /el predicado y su estructura/i,
    titulo: 'El predicado y su estructura',
    reto: '¿Qué parte de la oración cuenta lo que pasa?',
    calentamiento: 'Ampliar «El niño corre» agregando dónde, cuándo y cómo.',
    explicacion:
      'El predicado dice lo que hace o cómo es el sujeto. Su núcleo es el verbo. Puede tener complementos: objeto directo (qué: compró pan), objeto indirecto (a quién: a su abuela) y circunstanciales (dónde, cuándo, cómo: en la feria, el domingo, con alegría).',
    ejercicios: [
      'Separar el predicado (6 min).',
      'Marcar núcleo y complementos (8 min).',
      'Ampliar predicados (6 min).',
    ],
    juego: '«Oración larga»: cada niño agrega un complemento a la oración del curso.',
    evaluacion: {
      hacer1: { que: 'Identifica el núcleo del predicado', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Reconoce complementos', medicion: 'conteo', meta: 4 },
      ser: { que: 'Escucha a sus compañeros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El predicado',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Marca el verbo y responde.'],
          rotulos: [
            'Mi mamá compró pan a la abuela en la feria.',
            '¿Qué compró?',
            '¿A quién?',
            '¿Dónde?',
          ],
        },
      ],
      bitacora: 'Una oración larga que escribí: ________',
    },
    clave: ['compró · pan · a la abuela · en la feria'],
  },
  {
    id: 'cl5-adverbio',
    tema: /el adverbio/i,
    titulo: 'El adverbio',
    reto: '¿Cómo, cuándo y dónde corres?',
    calentamiento: 'Decir «corro» y agregar: rápido, hoy, aquí.',
    explicacion:
      'El adverbio acompaña al verbo, al adjetivo o a otro adverbio y no cambia de género ni número. Clases: de lugar (aquí, lejos), tiempo (hoy, ayer), modo (bien, rápidamente), cantidad (mucho, poco), afirmación (sí), negación (no) y duda (quizá).',
    ejercicios: [
      'Subrayar adverbios en un texto (7 min).',
      'Clasificarlos (7 min).',
      'Escribir oraciones con adverbios (6 min).',
    ],
    juego:
      '«El adverbio manda»: el maestro dice un adverbio y el curso actúa (lentamente, rápido, aquí).',
    evaluacion: {
      hacer1: { que: 'Clasifica adverbios', medicion: 'conteo', meta: 8 },
      hacer2: { que: 'Usa adverbios en oraciones', medicion: 'conteo', meta: 3 },
      ser: { que: 'Participa con orden', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El adverbio',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe la clase.'],
          columnas: ['Adverbio', 'Clase'],
          filas: [
            ['mañana', ''],
            ['cerca', ''],
            ['despacio', ''],
            ['quizá', ''],
          ],
        },
      ],
      bitacora: 'Cómo hice hoy mi tarea (con un adverbio): ________',
    },
    clave: ['tiempo · lugar · modo · duda'],
  },
  {
    id: 'cl5-punto-coma',
    tema: /el punto y coma/i,
    titulo: 'El punto y coma',
    reto: '¿Para qué sirve este signo: ; ?',
    calentamiento: 'Leer una lista larga con comas y ver que confunde.',
    explicacion:
      'El punto y coma marca una pausa mayor que la coma y menor que el punto. Se usa para separar elementos de una lista que ya tienen comas (Ana trajo pan; Luis, fruta; Rosa, jugo) y antes de pero, aunque, sin embargo en oraciones largas.',
    ejercicios: [
      'Poner punto y coma en listas (7 min).',
      'Usarlo antes de conectores (7 min).',
      'Escribir un texto corto (6 min).',
    ],
    juego:
      '«Pausas»: el curso lee y marca con la mano una pausa corta (coma) y una media (punto y coma).',
    evaluacion: {
      hacer1: { que: 'Usa el punto y coma', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Distingue pausas', medicion: 'niveles' },
      ser: { que: 'Lee con buena entonación', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Punto y coma',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Pon punto y coma.'],
          rotulos: ['En el almuerzo Ana trajo pan Luis fruta y Rosa jugo.'],
        },
      ],
      bitacora: 'Una lista con punto y coma: ________',
    },
    clave: ['Ana trajo pan; Luis, fruta, y Rosa, jugo.'],
  },
  {
    id: 'cl5-mapa-conceptual',
    tema: /el mapa conceptual/i,
    titulo: 'Técnicas de estudio: el mapa conceptual',
    reto: '¿Cómo recordar una lección en una sola hoja?',
    calentamiento: 'Mostrar un mapa conceptual sobre los seres vivos.',
    explicacion:
      'El mapa conceptual organiza ideas: arriba va el concepto principal en un recuadro; debajo, conceptos más específicos unidos por líneas con palabras de enlace (tiene, son, se divide en). Se lee de arriba hacia abajo y ayuda a estudiar.',
    ejercicios: [
      'Identificar conceptos de un texto (7 min).',
      'Ordenarlos de general a específico (6 min).',
      'Armar el mapa con palabras de enlace (7 min).',
    ],
    juego: '«Mapa vivo»: los niños con tarjetas se ubican en el patio formando un mapa conceptual.',
    evaluacion: {
      hacer1: { que: 'Identifica conceptos principales', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Elabora un mapa conceptual', medicion: 'niveles' },
      ser: { que: 'Trabaja en equipo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mapa conceptual',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Haz un mapa conceptual de «La familia».'],
          cuadros: ['Mi mapa'],
        },
      ],
      bitacora: 'Un tema que estudiaré con un mapa: ________',
    },
    clave: ['Concepto arriba, enlaces y ejemplos abajo.'],
  },
  {
    id: 'cl5-locucion',
    tema: /locuci[oó]n, m[uú]sica/i,
    titulo: 'Locución, música y efectos de sonido',
    reto: '¿Cómo suena la lluvia en la radio?',
    calentamiento: 'Hacer sonidos de lluvia, pasos y puertas con objetos del aula.',
    explicacion:
      'En la radio se comunica solo con sonido: la locución (la voz del locutor, clara, con buena entonación y ritmo), la música (abre, cierra y crea ambiente) y los efectos de sonido (lluvia, pasos, timbre) que ayudan a imaginar. Se planifica en un guion.',
    ejercicios: [
      'Practicar locución con un texto (7 min).',
      'Crear efectos con objetos (7 min).',
      'Grabar o presentar una cápsula de radio (6 min).',
    ],
    juego: '«Radio del curso»: cada grupo presenta una noticia con música y efectos.',
    evaluacion: {
      hacer1: { que: 'Locuta con claridad', medicion: 'niveles' },
      hacer2: { que: 'Usa música y efectos', medicion: 'cotejo' },
      ser: { que: 'Respeta el trabajo de los grupos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'En la radio',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Planifica tu cápsula.'],
          columnas: ['Momento', 'Qué se escucha'],
          filas: [
            ['Inicio', ''],
            ['Locución', ''],
            ['Efecto', ''],
            ['Cierre', ''],
          ],
        },
      ],
      bitacora: 'Mi programa de radio favorito: ________',
    },
    clave: ['música de entrada · voz · efecto · música de salida'],
  },
  {
    id: 'cl5-discontinuos',
    tema: /textos discontinuos/i,
    titulo: 'Los textos discontinuos',
    reto: '¿Un mapa también se lee?',
    calentamiento: 'Mostrar un horario, una tabla nutricional y una infografía.',
    explicacion:
      'Los textos discontinuos no se leen de corrido: organizan la información en tablas, gráficos, mapas, horarios, formularios, infografías o etiquetas. Para leerlos miramos el título, las partes, los colores y los datos, y respondemos preguntas buscando el dato.',
    ejercicios: [
      'Leer un horario (6 min).',
      'Leer una etiqueta y una infografía (8 min).',
      'Hacer una tabla con datos del curso (6 min).',
    ],
    juego: '«Búsqueda del dato»: los grupos encuentran datos en textos discontinuos contra reloj.',
    evaluacion: {
      hacer1: { que: 'Extrae información de textos discontinuos', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Elabora una tabla', medicion: 'niveles' },
      ser: { que: 'Lee con atención', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Textos discontinuos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Horario de clases. Responde.'],
          columnas: ['Pregunta', 'Respuesta'],
          filas: [
            ['¿Qué día hay Música?', ''],
            ['¿A qué hora es el recreo?', ''],
          ],
        },
      ],
      bitacora: 'Un texto discontinuo de mi casa: ________',
    },
    clave: ['Datos del horario usado.'],
  },
  {
    id: 'cl5-orden-redaccion',
    tema: /el orden en la redacci/i,
    titulo: 'El orden en la redacción de textos',
    reto: '¿Qué va primero: escribir o pensar?',
    calentamiento: 'Desordenar las partes de un cuento y ordenarlas.',
    explicacion:
      'Para redactar con orden: planificar (tema, para quién, qué ideas), organizar las ideas (introducción, desarrollo y cierre), escribir el borrador, revisar (ortografía, conectores) y pasar en limpio. Cada párrafo tiene una idea principal.',
    ejercicios: [
      'Ordenar los pasos de la redacción (5 min).',
      'Planificar un texto (7 min).',
      'Escribir el borrador y revisarlo (8 min).',
    ],
    juego:
      '«Texto en cadena»: cada grupo escribe un párrafo (inicio, desarrollo, cierre) y se unen.',
    evaluacion: {
      hacer1: { que: 'Planifica su texto', medicion: 'cotejo' },
      hacer2: { que: 'Redacta con introducción, desarrollo y cierre', medicion: 'niveles' },
      ser: { que: 'Revisa su trabajo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Redacto con orden',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Planifica.'],
          rotulos: ['Tema:', 'Introducción:', 'Desarrollo:', 'Cierre:'],
        },
      ],
      bitacora: 'El título de mi texto: ________',
    },
    clave: ['Plan completo con tres partes.'],
  },
]

const K6 = [
  {
    id: 'cl6-tilde-especial',
    tema: /tilde diacr[ií]tica y los casos especiales/i,
    titulo: 'Tilde diacrítica y casos especiales',
    reto: '¿Por qué «día» lleva tilde si es grave y termina en vocal?',
    calentamiento: 'Separar en sílabas «día» y «dia-blo».',
    explicacion:
      'Además de la tilde diacrítica (él/el, más/mas, sé/se), hay casos especiales: el hiato, cuando una vocal cerrada tónica (i, u) va junto a una abierta, lleva tilde siempre (día, país, búho, maíz). Los adverbios en -mente conservan la tilde del adjetivo (fácil, fácilmente).',
    ejercicios: [
      'Distinguir diptongo y hiato (7 min).',
      'Tildar palabras con hiato (7 min).',
      'Escribir adverbios en -mente (6 min).',
    ],
    juego: '«Detectives de tildes»: los grupos corrigen un texto lleno de errores.',
    evaluacion: {
      hacer1: { que: 'Tilda palabras con hiato', medicion: 'conteo', meta: 8 },
      hacer2: { que: 'Aplica la tilde diacrítica', medicion: 'conteo', meta: 4 },
      ser: { que: 'Revisa con paciencia', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Casos especiales',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Pon tilde donde corresponde.'],
          rotulos: ['dia', 'pais', 'rapidamente', 'tio'],
        },
      ],
      bitacora: 'Una palabra con hiato de mi nombre o familia: ________',
    },
    clave: ['día · país · rápidamente · tío'],
  },
  {
    id: 'cl6-campo-semantico',
    tema: /sin[oó]nimos, ant[oó]nimos y campo/i,
    titulo: 'Sinónimos, antónimos y campo semántico',
    reto: '¿Qué tienen en común manzana, papaya y tumbo?',
    calentamiento: 'Lluvia de palabras sobre «la feria».',
    explicacion:
      'Sinónimos: palabras de significado parecido (bonito, lindo). Antónimos: significado opuesto (alto, bajo). Campo semántico: grupo de palabras de un mismo tema (frutas: manzana, papaya, tumbo). Usar sinónimos evita repetir palabras al escribir.',
    ejercicios: [
      'Buscar sinónimos y antónimos (7 min).',
      'Agrupar palabras en campos semánticos (7 min).',
      'Mejorar un texto con sinónimos (6 min).',
    ],
    juego: '«Intruso»: el maestro dice cinco palabras y el curso encuentra la que no es del campo.',
    evaluacion: {
      hacer1: { que: 'Usa sinónimos y antónimos', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Forma campos semánticos', medicion: 'conteo', meta: 3 },
      ser: { que: 'Comparte sus ideas', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Palabras relacionadas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Palabra', 'Sinónimo', 'Antónimo'],
          filas: [
            ['alegre', '', ''],
            ['rápido', '', ''],
            ['grande', '', ''],
          ],
        },
      ],
      bitacora: 'Un campo semántico de mi comunidad: ________',
    },
    clave: ['contento, triste · veloz, lento · enorme, pequeño'],
  },
  {
    id: 'cl6-resumen',
    tema: /el resumen y el subrayado/i,
    titulo: 'El resumen y el subrayado',
    reto: '¿Cómo encuentras lo más importante de un texto?',
    calentamiento: 'Leer un párrafo y decir en una frase de qué trata.',
    explicacion:
      'Subrayar es marcar las ideas principales al leer (no todo, solo lo importante). Resumir es escribir con nuestras palabras esas ideas, en menos espacio, sin opiniones ni ejemplos. Pasos: leer completo, subrayar, anotar ideas y redactar.',
    ejercicios: [
      'Subrayar ideas principales (7 min).',
      'Escribir el resumen (8 min).',
      'Comparar resúmenes en pareja (5 min).',
    ],
    juego: '«Titular»: cada grupo resume un texto en una sola oración y el curso elige la mejor.',
    evaluacion: {
      hacer1: { que: 'Subraya ideas principales', medicion: 'niveles' },
      hacer2: { que: 'Redacta un resumen', medicion: 'niveles' },
      ser: { que: 'Respeta el trabajo de los demás', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Resumo',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe las ideas principales y el resumen.'],
          rotulos: ['Idea 1:', 'Idea 2:', 'Resumen:'],
        },
      ],
      bitacora: 'Un tema que resumí hoy: ________',
    },
    clave: ['Resumen breve, con palabras propias.'],
  },
  {
    id: 'cl6-descripcion',
    tema: /descripci[oó]n literaria/i,
    titulo: 'La descripción literaria',
    reto: '¿Cómo harías que alguien vea el lago sin estar allí?',
    calentamiento: 'Cerrar los ojos y escuchar la descripción de un paisaje.',
    explicacion:
      'La descripción literaria pinta con palabras un paisaje o un personaje. Usa los sentidos, adjetivos precisos y comparaciones (el lago brillaba como un espejo). En personajes se describe lo físico (prosopografía) y el carácter (etopeya); juntos forman un retrato.',
    ejercicios: [
      'Leer una descripción y subrayar adjetivos (7 min).',
      'Describir un paisaje con los sentidos (7 min).',
      'Hacer el retrato de un personaje (6 min).',
    ],
    juego: '«Adivina quién»: un niño describe a un personaje conocido y el curso adivina.',
    evaluacion: {
      hacer1: { que: 'Usa adjetivos y comparaciones', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Describe un paisaje o personaje', medicion: 'niveles' },
      ser: { que: 'Describe a otros con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Describo',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Describe con los sentidos.'],
          columnas: ['Sentido', 'Lo que percibo'],
          filas: [
            ['Vista', ''],
            ['Oído', ''],
            ['Olfato', ''],
            ['Tacto', ''],
          ],
        },
      ],
      bitacora: 'Una comparación que inventé: ________',
    },
    clave: ['Descripción con adjetivos y una comparación.'],
  },
  {
    id: 'cl6-conectores',
    tema: /conectores textuales/i,
    titulo: 'Los conectores textuales y la cohesión',
    reto: '¿Cómo unir ideas para que un texto no parezca una lista?',
    calentamiento: 'Leer un texto sin conectores y luego con conectores.',
    explicacion:
      'Los conectores unen ideas y dan cohesión al texto: suma (además, también), contraste (pero, sin embargo), causa (porque, ya que), consecuencia (por eso, por lo tanto), orden (primero, finalmente) y ejemplo (por ejemplo). Elegir el conector correcto cambia el sentido.',
    ejercicios: [
      'Clasificar conectores (6 min).',
      'Completar un texto (7 min).',
      'Reescribir un texto con conectores (7 min).',
    ],
    juego: '«El puente»: un niño dice una idea, otro la une con un conector y otra idea.',
    evaluacion: {
      hacer1: { que: 'Clasifica conectores', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Usa conectores con sentido', medicion: 'conteo', meta: 4 },
      ser: { que: 'Escucha a sus compañeros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Conectores',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa con un conector.'],
          rotulos: [
            'Estudié mucho, ___ aprobé.',
            'Quería ir, ___ llovía.',
            'No fui ___ estaba enfermo.',
          ],
        },
      ],
      bitacora: 'Un conector que usaré en mi texto: ________',
    },
    clave: ['por eso · pero · porque'],
  },
  {
    id: 'cl6-b-v',
    tema: /uso de la b y la v/i,
    titulo: 'Uso de la B y la V',
    reto: '¿«Vibora» se escribe con b o con v?',
    calentamiento: 'Dictado de cinco palabras con b y v.',
    explicacion:
      'Con b: antes de l y r (blanco, brazo); después de m (cambio); las terminaciones -aba, -abas del pasado (cantaba); las palabras con bio-, bien-, bene-; los verbos en -bir (escribir), salvo hervir, servir y vivir. Con v: después de n (invierno), después de ol (olvido); los adjetivos en -ava, -ave, -ivo (nuevo, activo).',
    ejercicios: [
      'Completar con b o v (8 min).',
      'Agrupar por regla (6 min).',
      'Escribir un texto corto (6 min).',
    ],
    juego: '«B de burro, V de vaca»: el maestro dicta y los grupos levantan la letra.',
    evaluacion: {
      hacer1: { que: 'Aplica reglas de b y v', medicion: 'conteo', meta: 8 },
      hacer2: { que: 'Explica la regla', medicion: 'niveles' },
      ser: { que: 'Revisa su ortografía', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'B y V',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa con b o v.'],
          rotulos: ['in_ierno', 'cam_io', 'canta_a', 'acti_o'],
        },
      ],
      bitacora: 'Una palabra con -bir: ________',
    },
    clave: ['invierno · cambio · cantaba · activo'],
  },
  {
    id: 'cl6-complementos',
    tema: /complementos del predicado/i,
    titulo: 'Los complementos del predicado',
    reto: '¿Qué, a quién, dónde, cuándo, cómo?',
    calentamiento: 'Escribir «Ana entregó» y completar con preguntas.',
    explicacion:
      'El verbo del predicado puede llevar complementos: objeto directo (qué o a quién recibe la acción: entregó la carta, se reemplaza por lo/la), objeto indirecto (a quién beneficia: a su tío, se reemplaza por le), circunstanciales (lugar, tiempo, modo, cantidad, compañía) y atributo con ser o estar (Ana es alta).',
    ejercicios: [
      'Identificar complementos (8 min).',
      'Reemplazar por lo, la, le (6 min).',
      'Ampliar oraciones (6 min).',
    ],
    juego:
      '«Pregunta al verbo»: los grupos hacen preguntas al verbo y encuentran los complementos.',
    evaluacion: {
      hacer1: { que: 'Identifica complementos del predicado', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Reemplaza por pronombres', medicion: 'conteo', meta: 3 },
      ser: { que: 'Trabaja con orden', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Complementos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe el complemento.'],
          columnas: ['Pregunta', 'Respuesta'],
          filas: [
            ['¿Qué entregó?', ''],
            ['¿A quién?', ''],
            ['¿Cuándo?', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Oración: Ana entregó la carta a su tío el lunes.'],
          rotulos: ['Con pronombres:'],
        },
      ],
      bitacora: 'Una oración con tres complementos: ________',
    },
    clave: ['la carta · a su tío · el lunes', 'Ana se la entregó el lunes.'],
  },
  {
    id: 'cl6-signos',
    tema: /par[eé]ntesis, el gui[oó]n/i,
    titulo: 'El paréntesis, el guion y las comillas',
    reto: '¿Para qué sirven ( ), - y « »?',
    calentamiento: 'Mostrar un diálogo, una aclaración y una cita en la pizarra.',
    explicacion:
      'El paréntesis encierra aclaraciones (El salar de Uyuni (Potosí) es el más grande del mundo). El guion corto une palabras (franco-boliviano) y separa sílabas al final de línea; la raya larga marca diálogos. Las comillas « » encierran citas textuales, apodos o palabras con sentido especial.',
    ejercicios: [
      'Clasificar usos (6 min).',
      'Poner signos en un texto (7 min).',
      'Escribir un diálogo con raya y una cita (7 min).',
    ],
    juego: '«Signo misterioso»: el maestro lee una oración y el curso dice qué signo falta.',
    evaluacion: {
      hacer1: { que: 'Usa paréntesis, guion y comillas', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Escribe un diálogo con raya', medicion: 'cotejo' },
      ser: { que: 'Revisa su escritura', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Signos auxiliares',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Pon el signo que falta.'],
          rotulos: [
            'El salar de Uyuni el más grande del mundo está en Potosí.',
            'Mi abuelo dice: El que madruga, Dios lo ayuda.',
          ],
        },
      ],
      bitacora: 'Una cita de alguien de mi familia: ________',
    },
    clave: ['paréntesis o comas en la aclaración · comillas en la cita'],
  },
  {
    id: 'cl6-modos-verbales',
    tema: /el verbo: los modos verbales/i,
    titulo: 'El verbo: los modos verbales',
    reto: '¿Por qué decimos «si tuviera» y no «si tenía»?',
    calentamiento: 'Leer tres oraciones con el mismo verbo en distintos modos.',
    explicacion:
      'El modo indicativo expresa hechos (llegó, llegará); el subjuntivo, deseos, dudas o condiciones (ojalá llegue, si llegara); el imperativo, órdenes y ruegos (llega temprano). Cada modo tiene sus tiempos: presente, pretérito y futuro. Las formas no personales son infinitivo (cantar), gerundio (cantando) y participio (cantado).',
    ejercicios: [
      'Identificar modo y tiempo (8 min).',
      'Transformar oraciones (6 min).',
      'Escribir un texto con los tres modos (6 min).',
    ],
    juego: '«Si yo fuera...»: cada niño completa con subjuntivo y el curso lo continúa.',
    evaluacion: {
      hacer1: { que: 'Identifica modos y tiempos', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Usa el subjuntivo correctamente', medicion: 'conteo', meta: 3 },
      ser: { que: 'Expresa deseos con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Modos verbales',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe el modo.'],
          columnas: ['Oración', 'Modo'],
          filas: [
            ['Si tuviera tiempo, leería.', ''],
            ['Leí dos libros.', ''],
            ['Lee este cuento.', ''],
          ],
        },
      ],
      bitacora: 'Un deseo para el próximo año: ________',
    },
    clave: ['subjuntivo · indicativo · imperativo'],
  },
  {
    id: 'cl6-interjecciones',
    tema: /interjecciones y onomatopeyas/i,
    titulo: 'Interjecciones y onomatopeyas',
    reto: '¿Cómo escribirías el sonido de un perro?',
    calentamiento: 'Imitar sonidos de animales y objetos.',
    explicacion:
      'Las interjecciones expresan emociones o llaman la atención en una sola palabra: ¡ay!, ¡oh!, ¡bravo!, ¡uf!, ¡ojalá! Van entre signos de exclamación. Las onomatopeyas imitan sonidos: guau, miau, tic tac, toc toc, achís. Se usan mucho en historietas.',
    ejercicios: [
      'Clasificar interjecciones y onomatopeyas (6 min).',
      'Completar globos de una historieta (8 min).',
      'Crear una viñeta propia (6 min).',
    ],
    juego: '«¿Qué suena?»: un niño hace un sonido y el curso escribe la onomatopeya.',
    evaluacion: {
      hacer1: { que: 'Distingue interjecciones y onomatopeyas', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Usa ambas en una historieta', medicion: 'niveles' },
      ser: { que: 'Comparte su creación', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: '¡Ay! y ¡Pum!',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe la onomatopeya.'],
          columnas: ['Sonido', 'Onomatopeya'],
          filas: [
            ['Perro', ''],
            ['Reloj', ''],
            ['Estornudo', ''],
            ['Puerta', ''],
          ],
        },
      ],
      bitacora: 'Una interjección que digo mucho: ________',
    },
    clave: ['guau · tic tac · achís · toc toc'],
  },
  {
    id: 'cl6-sintesis',
    tema: /s[ií]ntesis argumental/i,
    titulo: 'La síntesis argumental',
    reto: '¿Cómo cuentas una película en un minuto?',
    calentamiento: 'Contar en tres frases un cuento conocido.',
    explicacion:
      'La síntesis argumental cuenta lo esencial de una historia: quiénes son los personajes, dónde ocurre, cuál es el problema, qué pasa y cómo termina. Se escribe con palabras propias, en orden y sin detalles innecesarios.',
    ejercicios: [
      'Identificar personajes, problema y final (7 min).',
      'Escribir la síntesis de un cuento (8 min).',
      'Leerla en voz alta (5 min).',
    ],
    juego: '«Película en un minuto»: los grupos cuentan una historia en un minuto exacto.',
    evaluacion: {
      hacer1: { que: 'Identifica los elementos de la historia', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Redacta una síntesis', medicion: 'niveles' },
      ser: { que: 'Escucha a sus compañeros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Síntesis',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa.'],
          rotulos: ['Personajes:', 'Lugar:', 'Problema:', 'Final:'],
        },
      ],
      bitacora: 'La historia que sinteticé: ________',
    },
    clave: ['Elementos del cuento leído.'],
  },
  {
    id: 'cl6-entrevista',
    tema: /entrevista period[ií]stica/i,
    titulo: 'La entrevista periodística',
    reto: '¿Qué le preguntarías a un deportista famoso?',
    calentamiento: 'Leer una entrevista corta de un periódico boliviano.',
    explicacion:
      'La entrevista periodística es un diálogo entre un periodista y una persona de interés, para informar al público. Tiene título, presentación del entrevistado, preguntas y respuestas, y cierre. Se preparan preguntas abiertas (¿cómo?, ¿por qué?) y se escucha con atención.',
    ejercicios: [
      'Identificar partes de una entrevista (6 min).',
      'Preparar preguntas abiertas (7 min).',
      'Entrevistar a un compañero o adulto (7 min).',
    ],
    juego: '«Conferencia de prensa»: un niño es el personaje y el curso le hace preguntas.',
    evaluacion: {
      hacer1: { que: 'Formula preguntas abiertas', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Redacta la entrevista', medicion: 'niveles' },
      ser: { que: 'Escucha con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Entrevista',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Prepara tu entrevista.'],
          rotulos: ['Entrevistado:', 'Pregunta 1:', 'Pregunta 2:', 'Pregunta 3:'],
        },
      ],
      bitacora: 'A quién me gustaría entrevistar: ________',
    },
    clave: ['Preguntas abiertas.'],
  },
]

export const GUIAS_COMUNICACION = {
  1: C1,
  2: C2,
  3: C3,
  4: [...C4, ...K4],
  5: [...C5, ...K5],
  6: [...C6, ...K6],
}

export const FAMILIA_COMUNICACION = {
  id: 'comunicacion',
  nombre: 'Comunicación y Lenguajes',
  area: /comunicaci[oó]n y lenguajes?/i,
  grados: [1, 2, 3, 4, 5, 6],
  // `grado` lo pasa familiaDeTema (index.js); sin él, vale cualquier grado.
  temas: {
    test: (tema, grado) =>
      !NO_ES_DEL_AREA.test(tema) &&
      (GUIAS_COMUNICACION[grado] ?? Object.values(GUIAS_COMUNICACION).flat()).some((g) =>
        g.tema.test(tema),
      ),
  },
  molde: MOLDES.lenguaje,
  // No es un deporte: «Armar mi trimestre» no la ofrece.
  deporte: false,
  lugar: 'aula',
  rotulos: { calentamiento: 'Juego de palabras', planB: 'Si falta tiempo' },
}
