/**
 * La cartilla de 1.° a 3.° de Primaria (dueño, 19-12-2026: «convertir CHISPA
 * en una cartilla con juegos por grado y materia»). Los mismos juegos de
 * siempre, ordenados como los ve el niño en la escuela: grado → materia →
 * trimestre → tema. Antes estaban sólo por aprendizaje fundamental y un papá no
 * podía buscar «lo que mi hijo ve esta semana en el colegio».
 *
 * Plan: https://claude.ai/artifact/GtR3dzpif5ps1Vo4Zus3ar. Los temas de 2.° y
 * 3.° salen de los Textos de aprendizaje oficiales 2025 del Ministerio; los de
 * 1.°, del Programa de Estudio 2014 y de los aprendizajes que ya usa la app (el
 * texto 2025 de 1.° no se pudo abrir: conviene compararlo antes de 2027).
 *
 * La cartilla NO cambia el avance: cada juego sigue sumando a su aprendizaje
 * fundamental (escalera, chispas, informe del profe). Sólo cambia el orden.
 *
 * Un juego es:
 *   ['mat-1-n-f0', 'vecinos']  un juego del camino (null = el de siempre)
 *   ['patio', 'geoplano']       un juego del patio, del grado del niño
 *   { pronto: 'Nombre', que: '…' }  juego nuevo del plan, todavía sin hacer
 * Sólo se ponen juegos del MISMO grado: uno de otro grado movería la escalera
 * de un aprendizaje que no es el suyo.
 */
import { juegosDe } from './generadores.js'
import { juegosDelPatio } from './patio.js'

const p = (nombre, que) => ({ pronto: nombre, que })

// ── 1.° de Primaria ──────────────────────────────────────────────────────────
const CYL_1 = [
  [
    {
      titulo: 'Las vocales y mi nombre',
      sub: 'Nombres propios, letreros de la comunidad',
      juegos: [
        ['patio', 'ordenes'],
        p('Cazavocales', 'Toca la vocal con la que empieza el dibujo: oca, inti, ají, uva.'),
        p('La vocal que falta', 'Completa la palabra que va con el dibujo.'),
        p('Mi nombre en el letrero', 'Encuentra un nombre entre letreros de la tienda y la micro.'),
      ],
    },
    {
      titulo: 'Las primeras consonantes y sus sílabas',
      sub: 'm, p, s, l',
      juegos: [
        ['patio', 'silabas'],
        ['cyl-1-go-f0', 'go-letras'],
        p('El mercado de sílabas', 'Arma palabras de comida con sílabas de la canasta.'),
      ],
    },
    {
      titulo: 'Escucho y hablo en familia',
      sub: 'Escucha atenta, diálogo',
      juegos: [
        ['cyl-1-co-f0', null],
        ['cyl-1-co-f0', 'co-ordena'],
        ['cyl-1-co-f0', 'co-siente'],
        ['cyl-1-co-f0', 'co-dijo'],
        p('Mi saludo grabado', 'Graba «Me llamo…, vivo en…» y la mamá o el papá lo escucha.'),
      ],
    },
  ],
  [
    {
      titulo: 'Más letras, más palabras',
      sub: 't, d, n, r, ñ, ch y otras',
      juegos: [
        ['cyl-1-cl-f0', 'cl-palabra'],
        p('Lotería de palabras', 'Lee la palabra y toca el dibujo.'),
        p('Palabras de mi tierra', 'Lee wawa, inti, uta o yaku con su dibujo y su significado.'),
      ],
    },
    {
      titulo: 'Cuentos y poesías del entorno',
      sub: 'Narrar, dramatizar',
      juegos: [
        ['cyl-1-co-f0', 'co-datos'],
        ['cyl-1-cl-f0', 'cl-ordena'],
        ['patio', 'radio'],
        ['cyl-1-co-f0', 'co-porque'],
        ['cyl-1-co-f0', 'co-idea'],
        p('Cuéntalo tú', 'Mira tres dibujos en orden y graba el cuento con su voz.'),
      ],
    },
    {
      titulo: 'Mis primeras oraciones',
      sub: 'La oración, mayúscula y punto',
      juegos: [
        ['patio', 'tren'],
        ['cyl-1-go-f0', 'go-arma'],
        ['cyl-1-go-f0', null],
        ['cyl-1-cl-f0', 'cl-falta'],
        ['cyl-1-go-f0', 'go-signo'],
      ],
    },
  ],
  [
    {
      titulo: 'Leo textos muy cortos',
      sub: 'Lectura y comprensión',
      juegos: [
        ['cyl-1-cl-f0', null],
        ['cyl-1-cl-f0', 'cl-vf'],
        ['patio', 'lector'],
        ['cyl-1-cl-f0', 'cl-busca'],
        ['cyl-1-cl-f0', 'cl-entre'],
        ['patio', 'historietas'],
        p('Lee y elige el dibujo', 'Lee una oración y toca el dibujo que la muestra.'),
      ],
    },
    {
      titulo: 'Escribo con sentido',
      sub: 'Listas, recados, tarjetas',
      juegos: [
        ['cyl-1-go-f0', 'go-bien'],
        ['cyl-1-go-f0', 'go-uno'],
        p('La lista del mercado', 'Escribe con teclado de sílabas lo que falta comprar.'),
        p('Tarjeta para la abuela', 'Completa una tarjeta con palabras que elige.'),
      ],
    },
  ],
]

const MAT_1 = [
  [
    {
      titulo: 'Dónde está y qué va primero',
      sub: 'Espacio, tiempo, seriación, clasificación',
      juegos: [
        ['mat-1-e-f0', 'que-pasa'],
        ['mat-1-e-f0', null],
        ['mat-1-e-f0', 'crea'],
        ['mat-1-e-f0', 'regla'],
        p('Arriba, abajo, adentro', 'Dice dónde está el cóndor, la llama o la pelota.'),
        p('Agrupa en la canasta', 'Separa frutas, animales y juguetes en conjuntos.'),
      ],
    },
    {
      titulo: 'Figuras de mi comunidad',
      sub: 'Círculo, triángulo, cuadrado, rectángulo',
      juegos: [
        ['mat-1-g-f0', null],
        ['mat-1-g-f0', 'adivina'],
        ['mat-1-g-f0', 'intruso'],
        ['mat-1-g-f0', 'casa'],
        ['patio', 'geoplano'],
      ],
    },
    {
      titulo: 'Los números del 1 al 20',
      sub: 'Contar, leer y escribir números',
      juegos: [
        ['mat-1-n-f0', 'donde-mas'],
        ['mat-1-n-f0', 'dictado'],
        ['mat-1-n-f0', null],
        p('Cuenta y toca', 'Cuenta llamas, choclos o parabas y toca el número.'),
      ],
    },
  ],
  [
    {
      titulo: 'Números hasta el 100',
      sub: 'Decenas y unidades',
      juegos: [
        ['mat-1-n-f0', 'ordena-num'],
        ['mat-1-n-f0', 'vecinos'],
        ['mat-1-n-f0', 'recta1'],
        ['patio', 'abaco'],
        p('Atados de diez', 'Arma atados de 10 palitos en la pantalla.'),
      ],
    },
    {
      titulo: 'Sumo y resto',
      sub: 'Un dígito, problemas simples',
      juegos: [
        ['mat-1-n-f1', null],
        ['mat-1-n-f1', 'micro'],
        ['mat-1-n-f1', 'rana'],
        ['mat-1-n-f1', 'faltan'],
      ],
    },
    {
      titulo: 'Primero, segundo, tercero',
      sub: 'Números ordinales',
      juegos: [
        p('La fila del recreo', 'Quién está primero, segundo o quinto.'),
        p('La carrera de llamas', 'Ordena quién llegó en cada puesto.'),
      ],
    },
  ],
  [
    {
      titulo: 'Mido y comparo',
      sub: 'Largo y peso',
      juegos: [
        ['mat-1-g-f1', null],
        ['mat-1-g-f1', 'ordena-largo'],
        ['mat-1-g-f1', 'pesa'],
        ['patio', 'balanza'],
        ['mat-1-g-f1', 'clips'],
      ],
    },
    {
      titulo: 'Compro en la tiendita',
      sub: 'Problemas con suma, resta y dinero',
      juegos: [
        ['patio', 'tiendita'],
        ['mat-1-n-f1', 'tienda'],
        p('Monedas de Bolivia', 'Reconoce monedas de 10, 20 y 50 centavos y de 1, 2 y 5 Bs.'),
      ],
    },
    {
      titulo: 'Cuento con dibujos',
      sub: 'Pictogramas',
      juegos: [
        ['patio', 'encuesta'],
        ['mat-1-e-f1', 'encuesta'],
        ['mat-1-e-f1', 'palitos'],
        ['mat-1-e-f1', 'tabla'],
        ['mat-1-e-f1', null],
      ],
    },
  ],
]

// ── 2.° de Primaria (Texto de aprendizaje oficial 2025) ─────────────────────
const CYL_2 = [
  [
    {
      titulo: 'Los nombres de las cosas',
      sub: 'Sustantivo común y propio, género y número, la mayúscula',
      juegos: [
        ['cyl-2-go-f0', 'go-uno'],
        p('El, la, los, las', 'Elige el artículo que va con cada nombre.'),
        p('¿Va con mayúscula?', 'Toca los nombres propios: Sucre, Wara, Titicaca.'),
        p('La canasta de nombres', 'Separa nombres comunes de nombres propios.'),
      ],
    },
    {
      titulo: 'Abecedario y sílabas',
      sub: 'El abecedario, la sílaba',
      juegos: [
        ['patio', 'silabas'],
        ['cyl-2-go-f0', 'go-letras'],
        p('Ordena el abecedario', 'Ordena ají, bufeo, cóndor, durazno.'),
        p('Cuenta las sílabas', 'Cuenta con palmadas sal-te-ña, ma-ní, pa-ra-ba.'),
      ],
    },
    {
      titulo: 'La oración',
      sub: 'Artículos, sujeto y predicado',
      juegos: [
        ['patio', 'tren'],
        ['cyl-2-go-f0', 'go-arma'],
        p('¿Quién hace qué?', 'Separa «La llama | come pasto» en sujeto y predicado.'),
      ],
    },
    {
      titulo: 'Leo y escribo',
      sub: 'Invitación, historieta, texto descriptivo, coma, punto y aparte',
      juegos: [
        ['patio', 'historietas'],
        ['cyl-2-go-f0', null],
        ['cyl-2-go-f0', 'go-bien'],
        p('Arma la invitación', 'Ordena para quién es, qué se celebra, el día y el lugar.'),
        p('Describe al animal', 'Elige las palabras que describen al jucumari.'),
      ],
    },
    {
      titulo: 'Palabras amigas',
      sub: 'Familia de palabras, sinónimos, analogías',
      juegos: [
        ['cyl-2-cl-f0', 'cl-palabra'],
        p('Familia de palabras', 'Pan, panadero, panadería.'),
        p('Parejas de sinónimos', 'Memoria con palabras que significan lo mismo.'),
        p('Completa la analogía', '«La llama es al altiplano como el bufeo es al…».'),
      ],
    },
  ],
  [
    {
      titulo: 'Textos informativos y signos',
      sub: 'Conectores de secuencia, ¿? y ¡!',
      juegos: [
        ['cyl-2-go-f0', 'go-signo'],
        ['cyl-2-cl-f0', 'cl-busca'],
        ['cyl-2-co-f0', null],
        p('Primero, después, al final', 'Ordena los pasos para preparar api.'),
      ],
    },
    {
      titulo: 'Poesía, rima y cuento',
      sub: 'La rima, el cuento',
      juegos: [
        ['cyl-2-co-f0', 'co-ordena'],
        ['cyl-2-cl-f0', 'cl-ordena'],
        ['cyl-2-cl-f0', 'cl-entre'],
        ['patio', 'radio'],
        ['cyl-2-co-f0', 'co-siente'],
        p('Rima con Kusi', 'Elige la palabra que rima.'),
      ],
    },
    {
      titulo: 'Cómo son las cosas',
      sub: 'Adjetivo, antónimos, acento, ce y ci',
      juegos: [
        ['cyl-2-cl-f0', 'cl-falta'],
        p('¿Cómo es?', 'Elige el adjetivo que va con el dibujo.'),
        p('Lo contrario', 'Antónimos con dibujos.'),
        p('La sílaba fuerte', 'Toca la sílaba que suena más fuerte.'),
      ],
    },
  ],
  [
    {
      titulo: 'Leyendas, diálogos y mi historia',
      sub: 'Autobiografía, leyenda, diálogo',
      juegos: [
        ['cyl-2-cl-f0', null],
        ['cyl-2-cl-f0', 'cl-vf'],
        ['cyl-2-co-f0', 'co-datos'],
        ['cyl-2-co-f0', 'co-dijo'],
        ['cyl-2-co-f0', 'co-porque'],
        ['cyl-2-co-f0', 'co-idea'],
        ['patio', 'lector'],
        p('Mi historia', 'Ordena dibujos desde que nació hasta hoy.'),
        p('¿Quién lo dijo?', 'Une cada frase de un diálogo con quien la dice.'),
      ],
    },
    {
      titulo: 'Las acciones',
      sub: 'Verbo, conjugación, concordancia, textos instructivos',
      juegos: [
        ['patio', 'ordenes'],
        p('¿Qué está haciendo?', 'Elige el verbo que va con el dibujo.'),
        p('Yo bailo, ella baila', 'Conjuga verbos con danzas y juegos del recreo.'),
        p('Sigue la receta', 'Ordena los pasos de un majadito.'),
      ],
    },
  ],
]

const MAT_2 = [
  [
    {
      titulo: 'Números hasta el 1.000',
      sub: 'Recta numérica, mayor y menor, valor posicional, pares e impares',
      juegos: [
        ['patio', 'abaco'],
        p('Mayor, menor o igual', 'El caimán abre la boca hacia el número mayor.'),
        p(
          'Billetes de 100, monedas de 10 y de 1',
          'Arma un número con centenas, decenas y unidades.',
        ),
        p('Pares e impares', 'Forma parejas de medias y ve si sobra una.'),
      ],
    },
    {
      titulo: 'Sumo con tres cifras',
      sub: 'Propiedades y problemas',
      juegos: [
        ['mat-2-n-f0', null],
        ['mat-2-n-f0', 'tienda2'],
        ['mat-2-n-f0', 'cuenta2'],
        p('Suma en columna', 'Suma llevando, cifra por cifra.'),
      ],
    },
    {
      titulo: 'Patrones hasta el 100',
      sub: 'Secuencias numéricas y gráficas',
      juegos: [
        ['mat-2-e-f0', null],
        ['mat-2-e-f0', 'regla2'],
        ['mat-2-e-f0', 'sigue2'],
      ],
    },
    {
      titulo: 'Figuras, cuerpos y simetría',
      sub: 'Paralelas y perpendiculares, eje de simetría',
      juegos: [
        ['mat-2-g-f0', null],
        ['mat-2-g-f0', 'cuerpos2'],
        ['mat-2-g-f0', 'lados2'],
        ['patio', 'geoplano'],
        p('Completa el espejo', 'Pinta la mitad que falta de un aguayo o una mariposa.'),
        p('¿Se cruzan o no?', 'Rieles del tren, calles y cruces.'),
      ],
    },
  ],
  [
    {
      titulo: 'Resto con tres cifras',
      sub: 'Propiedades y problemas',
      juegos: [
        ['mat-2-n-f0', 'falta2'],
        ['patio', 'balanza'],
        p('Resta en columna', 'Resta prestando, cifra por cifra.'),
        p('Problemas de la feria', 'Cuántas papas quedan, cuántos panes faltan.'),
      ],
    },
    {
      titulo: 'Fracciones',
      sub: 'Términos de la fracción',
      juegos: [
        p('Fracciones con tiras', 'Mitades, tercios y cuartos con tiras de papel.'),
        p('La torta en familia', 'Parte la torta en mitades, tercios y cuartos.'),
      ],
    },
    {
      titulo: 'Medidas',
      sub: 'Longitud, masa, capacidad, tiempo y medidas de nuestros pueblos',
      juegos: [
        ['mat-2-g-f1', null],
        ['mat-2-g-f1', 'unidad2'],
        ['mat-2-g-f1', 'ordenamide2'],
        ['patio', 'medidas'],
        p('Cuartas y pasos', 'Medidas de nuestros pueblos, como la cuarta y el paso.'),
        p('El reloj de la abuela', 'Minutos y segundos en la cocina y el recreo.'),
      ],
    },
    {
      titulo: 'El dinero',
      sub: 'Sistema monetario, suma y resta con bolivianos',
      juegos: [
        ['patio', 'tiendita'],
        p('Paga justo', 'Elige billetes y monedas para pagar sin vuelto.'),
        p('El vuelto exacto', 'Calcula cuánto le devuelven.'),
      ],
    },
  ],
  [
    {
      titulo: 'Ordinales y números romanos',
      sub: 'Romanos del I al L',
      juegos: [
        p('La fila del recreo', 'Ordinales hasta el vigésimo.'),
        p('Capítulos romanos', 'Lee el número romano de cada capítulo de un libro.'),
      ],
    },
    {
      titulo: 'Multiplico y divido',
      sub: 'Grupos iguales y repartos',
      juegos: [
        ['mat-2-n-f1', 'grupos2'],
        ['mat-2-n-f1', null],
        ['mat-2-n-f1', 'reparte2'],
        ['mat-2-n-f1', 'dobles2'],
      ],
    },
    {
      titulo: 'Estadística',
      sub: 'Tablas y pictogramas',
      juegos: [
        ['mat-2-e-f1', null],
        ['mat-2-e-f1', 'picto2'],
        ['mat-2-e-f1', 'tabla2'],
        ['patio', 'encuesta'],
      ],
    },
  ],
]

// ── 3.° de Primaria (Texto de aprendizaje oficial 2025) ─────────────────────
const CYL_3 = [
  [
    {
      titulo: 'Comunicarse y exponer',
      sub: 'La comunicación, el lenguaje, la exposición',
      juegos: [
        ['cyl-3-co-f0', null],
        ['cyl-3-co-f0', 'co-idea'],
        ['cyl-3-co-f0', 'co-dijo'],
        p('Señales que hablan', 'Qué quiere decir cada señal, gesto o ícono.'),
        p('Mi exposición de un minuto', 'Arma su guion en tres partes y se graba hablando.'),
      ],
    },
    {
      titulo: 'El cuento y la anécdota',
      sub: 'El cuento, la anécdota',
      juegos: [
        ['cyl-3-cl-f0', 'cl-ordena'],
        ['cyl-3-co-f0', 'co-datos'],
        ['cyl-3-cl-f0', 'cl-entre'],
        ['cyl-3-co-f0', 'co-ordena'],
        ['patio', 'radio'],
        p('Mi anécdota', 'Ordena lo que le pasó y lo cuenta en una grabación.'),
      ],
    },
    {
      titulo: 'Orden alfabético y serie de palabras',
      sub: 'El diccionario',
      juegos: [
        ['cyl-3-cl-f0', 'cl-palabra'],
        p('El diccionario de Kusi', 'Ordena palabras que empiezan con la misma letra.'),
        p('La palabra intrusa', 'Encuentra la palabra que no es de la serie.'),
        p('Busca en el diccionario', 'Encuentra rápido una palabra en una página.'),
      ],
    },
    {
      titulo: 'Palabras que cambian',
      sub: 'Diminutivos y aumentativos, trisílabas, coma y punto y aparte',
      juegos: [
        ['cyl-3-go-f0', 'go-concord'],
        ['cyl-3-go-f0', null],
        p('Chiquito y grandote', 'Perrito, perrazo, wawita.'),
        p('Cuenta las sílabas', 'Ma-ri-po-sa, cu-ña-pé.'),
      ],
    },
    {
      titulo: 'Textos instructivos',
      sub: 'Recetas e instrucciones',
      juegos: [
        ['cyl-3-go-f0', 'go-conector'],
        p('Sigue la receta', 'Ordena los pasos para hacer cuñapés.'),
      ],
    },
  ],
  [
    {
      titulo: 'La historieta y los textos descriptivos',
      sub: 'Historieta, descripción',
      juegos: [
        ['patio', 'historietas'],
        ['cyl-3-cl-f0', null],
        ['cyl-3-cl-f0', 'cl-busca'],
        p('Adivina qué es', 'Lee una descripción y adivina el animal o el lugar.'),
      ],
    },
    {
      titulo: 'Escribo sin faltas',
      sub: 'mp y mb, nv y nf, ce y ci',
      juegos: [
        ['cyl-3-go-f0', 'go-letra'],
        p('Antes de p y b va m', 'Completa ca_po, ta_bor, i_vierno.'),
      ],
    },
    {
      titulo: 'Pronombres, adjetivos y tiempos',
      sub: 'Pronombres personales, tiempos verbales',
      juegos: [
        ['cyl-3-go-f0', 'go-arma'],
        p('Yo, tú, nosotros', 'Cambia el nombre por el pronombre.'),
        p('Ayer, hoy, mañana', 'Elige el verbo en el tiempo que corresponde.'),
      ],
    },
    {
      titulo: 'Leyendas y textos científicos',
      sub: 'Leyenda, conectores de causa, texto científico',
      juegos: [
        ['cyl-3-co-f0', 'co-porque'],
        ['cyl-3-cl-f0', 'cl-vf'],
        ['patio', 'lector'],
        p('Datos del bufeo', 'Lee un texto corto sobre el delfín rosado y responde.'),
      ],
    },
  ],
  [
    {
      titulo: 'Mitos y la abuela Grillo',
      sub: 'El mito, la lectura «La abuela Grillo»',
      juegos: [
        ['cyl-3-co-f0', 'co-siente'],
        ['cyl-3-cl-f0', 'cl-falta'],
        p('¿Mito o dato real?', 'Separa lo que cuenta el mito de lo que pasa en la naturaleza.'),
      ],
    },
    {
      titulo: 'Estudiar un texto',
      sub: 'Subrayado, resumen, mapa semántico',
      juegos: [
        p('Subraya lo importante', 'Toca la frase más importante del párrafo.'),
        p('El mejor resumen', 'Elige entre tres resúmenes.'),
        p('Arma el mapa', 'Pone las palabras en su lugar del mapa semántico.'),
      ],
    },
    {
      titulo: 'Oraciones, tilde y carta',
      sub: 'Clases de oraciones, la tilde, la carta',
      juegos: [
        ['cyl-3-go-f0', 'go-acento'],
        p('¿Pregunta o exclamación?', 'Clases de oraciones.'),
        p('Arma la carta', 'Ordena lugar y fecha, saludo, mensaje y despedida.'),
      ],
    },
  ],
]

const MAT_3 = [
  [
    {
      titulo: 'Números de cinco cifras',
      sub: 'Lectura y comparación',
      juegos: [
        ['patio', 'abaco'],
        p('Mayor, menor o igual', 'El caimán abre la boca hacia el número mayor.'),
      ],
    },
    {
      titulo: 'Sumo y resto',
      sub: 'Problemas con números grandes',
      juegos: [
        ['patio', 'balanza'],
        ['patio', 'tiendita'],
        p('Suma en columna', 'Suma llevando, cifra por cifra.'),
        p('Resta en columna', 'Resta prestando, cifra por cifra.'),
        p('Problemas del mercado', 'Compras y ventas de la feria.'),
      ],
    },
    {
      titulo: 'Secuencias y patrones',
      sub: 'Series numéricas y gráficas',
      juegos: [
        ['mat-3-e-f0', null],
        ['mat-3-e-f0', 'regla3'],
        ['mat-3-e-f0', 'sigue3'],
      ],
    },
    {
      titulo: 'Ángulos, círculo, perímetro y área',
      sub: 'Figuras y cuerpos',
      juegos: [
        ['mat-3-g-f0', null],
        ['mat-3-g-f0', 'cuadri3'],
        ['mat-3-g-f0', 'cuerpos3'],
        ['patio', 'medidas'],
        ['patio', 'geoplano'],
        p('Ángulos del reloj', 'Recto, agudo u obtuso con las agujas.'),
        p('¿Círculo o circunferencia?', 'La rueda llena o sólo el aro.'),
      ],
    },
  ],
  [
    {
      titulo: 'Multiplicación',
      sub: 'Las tablas y problemas',
      juegos: [
        ['mat-3-n-f0', null],
        ['mat-3-n-f0', 'multiplos3'],
        ['mat-3-n-f0', 'falta3'],
        ['mat-3-n-f0', 'cosecha3'],
      ],
    },
    {
      titulo: 'División y operaciones combinadas',
      sub: 'División de 2 y 3 cifras',
      juegos: [
        p('Reparte la castaña', 'Reparte bolsas de castaña en partes iguales.'),
        p('¿Qué va primero?', 'Resuelve operaciones combinadas en orden.'),
      ],
    },
    {
      titulo: 'Medidas',
      sub: 'Sistema internacional y medidas de nuestros pueblos',
      juegos: [
        ['mat-3-g-f1', null],
        ['mat-3-g-f1', 'estima3'],
        ['mat-3-g-f1', 'ordenalong3'],
        p('La arroba y el kilo', 'Medidas de la feria, como la arroba y el kilo.'),
      ],
    },
  ],
  [
    {
      titulo: 'Fracciones',
      sub: 'Fracciones homogéneas',
      juegos: [
        ['mat-3-n-f1', null],
        ['mat-3-n-f1', 'pintada3'],
        ['mat-3-n-f1', 'ordenafr3'],
        ['mat-3-n-f1', 'pizza3'],
        ['mat-3-n-f1', 'recta3'],
        ['patio', 'fracciones'],
      ],
    },
    {
      titulo: 'Gráficos de barras y de líneas',
      sub: 'Leer e interpretar gráficos',
      juegos: [
        ['mat-3-e-f1', null],
        ['mat-3-e-f1', 'barras3'],
        ['mat-3-e-f1', 'total3'],
        ['patio', 'encuesta'],
      ],
    },
  ],
]

export const CARTILLA = {
  1: { cyl: CYL_1, mat: MAT_1 },
  2: { cyl: CYL_2, mat: MAT_2 },
  3: { cyl: CYL_3, mat: MAT_3 },
}

/** ¿Este grado tiene cartilla? */
export const tieneCartilla = (grado) => Boolean(CARTILLA[Number(grado)])

/**
 * Trimestre del calendario escolar boliviano por fecha (AAAA-MM-DD). Febrero a
 * mayo: 1.°; junio a agosto (con el descanso de invierno): 2.°; septiembre a
 * diciembre: 3.°. Enero son vacaciones: se muestra el 1.° para empezar.
 */
export function trimestreDe(fecha) {
  const m = Number(String(fecha).slice(5, 7))
  if (m >= 9) return 3
  if (m >= 6) return 2
  return 1
}

/** Clave estable de un juego de la cartilla (para marcarlo como jugado). */
export const claveJuego = (j) => (Array.isArray(j) ? `${j[0]}:${j[1] ?? ''}` : null)

/**
 * Un juego de la cartilla, listo para mostrar: nombre, a qué aprendizaje suma
 * y cómo se abre. Null si ya no existe (la prueba lo vigila).
 */
export function resolverJuego(j, grado) {
  if (!Array.isArray(j)) return { clave: null, nombre: j.pronto, que: j.que, pronto: true }
  const [id, clave] = j
  if (id === 'patio') {
    const pj = juegosDelPatio(grado).find((x) => x.id === clave && x.listo && x.aprendizaje)
    if (!pj) return null
    return {
      clave: claveJuego(j),
      nombre: pj.nombre,
      patio: pj.id,
      imagen: pj.imagen,
      emoji: pj.emoji,
      aprendizaje: pj.aprendizaje,
    }
  }
  if (Number(id.split('-')[1]) !== Number(grado)) return null
  const jj = juegosDe(id, 'N').find((x) => x.clave === clave)
  if (!jj?.nombre) return null
  return { clave: claveJuego(j), nombre: jj.nombre, aprendizaje: id, variante: clave }
}

/** Los temas de una materia y grado, numerados de corrido como en el texto. */
export function temasDe(grado, area) {
  const tris = CARTILLA[Number(grado)]?.[area] ?? []
  let n = 0
  return tris.map((temas, t) =>
    temas.map((tema) => {
      n += 1
      const juegos = tema.juegos.map((j) => resolverJuego(j, grado)).filter(Boolean)
      return { ...tema, n, trimestre: t + 1, juegos }
    }),
  )
}

// ── lo jugado desde la cartilla (en el celular, como la ronda en curso) ─────
const claveLS = (hijoId) => `familia-cartilla:${hijoId}`

export function leerJugados(hijoId) {
  try {
    return new Set(JSON.parse(localStorage.getItem(claveLS(hijoId)) || '[]'))
  } catch {
    return new Set()
  }
}

export function marcarJugado(hijoId, clave) {
  if (!clave) return
  try {
    const s = leerJugados(hijoId)
    s.add(clave)
    localStorage.setItem(claveLS(hijoId), JSON.stringify([...s]))
  } catch {
    /* sin almacenamiento: la cartilla igual se juega */
  }
}

/** Medalla del tema: jugó al menos una vez cada juego que ya existe. */
export function avanceTema(tema, jugados) {
  const listos = tema.juegos.filter((j) => !j.pronto)
  const hechos = listos.filter((j) => jugados.has(j.clave)).length
  return { hechos, total: listos.length, medalla: listos.length > 0 && hechos === listos.length }
}
