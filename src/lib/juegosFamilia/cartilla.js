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
 *   ['voz', 'arma-carta']       hablar, leer en voz alta o escribir (vozYLetras.js)
 *   { pronto: 'Nombre', que: '…' }  juego nuevo del plan, todavía sin hacer
 *                                   (en 1.° a 3.° ya no queda ninguno)
 * Sólo se ponen juegos del MISMO grado: uno de otro grado movería la escalera
 * de un aprendizaje que no es el suyo.
 */
import { juegosDe } from './generadores.js'
import { juegosDelPatio } from './patio.js'
import { juegoVoz } from './vozYLetras.js'
import { CARTILLA_456 } from './cartilla456.js'
import { CARTILLA_CIENCIAS, EXPLORADOR } from './cartillaCiencias.js'
import { CARTILLA_OTRAS } from './cartillaOtras.js'
import { juegoCiencia } from './ciencias.js'
import { CARTILLA_SEC, MATERIAS_SEC } from '../familiaSecundaria/juegosCartillaSec.js'
import { juegosCap } from '../familiaSecundaria/capacidades.js'

// ── 1.° de Primaria ──────────────────────────────────────────────────────────
const CYL_1 = [
  [
    {
      titulo: 'Las vocales y mi nombre',
      sub: 'Nombres propios, letreros de la comunidad',
      juegos: [
        ['patio', 'ordenes'],
        ['cyl-1-go-f0', 'cazavocales'],
        ['cyl-1-go-f0', 'vocal-falta'],
        ['cyl-1-go-f0', 'nombre-letrero'],
      ],
    },
    {
      titulo: 'Las primeras consonantes y sus sílabas',
      sub: 'm, p, s, l',
      juegos: [
        ['patio', 'silabas'],
        ['cyl-1-go-f0', 'go-letras'],
        ['cyl-1-go-f0', 'mercado-silabas'],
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
        ['voz', 'saludo-grabado'],
      ],
    },
  ],
  [
    {
      titulo: 'Más letras, más palabras',
      sub: 't, d, n, r, ñ, ch y otras',
      juegos: [
        ['cyl-1-cl-f0', 'cl-palabra'],
        ['voz', 'loteria-de-palabras'],
        ['voz', 'palabras-de-mi-tierra'],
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
        ['voz', 'cuentalo-tu'],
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
        ['voz', 'lee-y-elige'],
      ],
    },
    {
      titulo: 'Escribo con sentido',
      sub: 'Listas, recados, tarjetas',
      juegos: [
        ['cyl-1-go-f0', 'go-bien'],
        ['cyl-1-go-f0', 'go-uno'],
        ['voz', 'lista-del-mercado'],
        ['voz', 'tarjeta-abuela'],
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
        ['mat-1-g-f0', 'arriba-abajo'],
        ['mat-1-e-f0', 'canasta'],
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
        ['mat-1-n-f0', 'cuenta-toca'],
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
        ['mat-1-n-f0', 'atados'],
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
        ['mat-1-n-f0', 'fila-recreo'],
        ['mat-1-n-f0', 'carrera-llamas'],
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
        ['mat-1-n-f1', 'monedas-bo'],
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
        ['cyl-2-go-f0', 'articulos'],
        ['cyl-2-go-f0', 'mayuscula'],
        ['cyl-2-go-f0', 'canasta-nombres'],
      ],
    },
    {
      titulo: 'Abecedario y sílabas',
      sub: 'El abecedario, la sílaba',
      juegos: [
        ['patio', 'silabas'],
        ['cyl-2-go-f0', 'go-letras'],
        ['cyl-2-go-f0', 'abecedario'],
        ['cyl-2-go-f0', 'silabas'],
      ],
    },
    {
      titulo: 'La oración',
      sub: 'Artículos, sujeto y predicado',
      juegos: [
        ['patio', 'tren'],
        ['cyl-2-go-f0', 'go-arma'],
        ['cyl-2-go-f0', 'sujeto-predicado'],
      ],
    },
    {
      titulo: 'Leo y escribo',
      sub: 'Invitación, historieta, texto descriptivo, coma, punto y aparte',
      juegos: [
        ['patio', 'historietas'],
        ['cyl-2-go-f0', null],
        ['cyl-2-go-f0', 'go-bien'],
        ['voz', 'arma-invitacion'],
        ['voz', 'describe-animal'],
      ],
    },
    {
      titulo: 'Palabras amigas',
      sub: 'Familia de palabras, sinónimos, analogías',
      juegos: [
        ['cyl-2-cl-f0', 'cl-palabra'],
        ['cyl-2-cl-f0', 'familia-palabras'],
        ['cyl-2-cl-f0', 'sinonimos'],
        ['cyl-2-cl-f0', 'analogia'],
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
        ['voz', 'primero-despues-api'],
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
        ['cyl-2-go-f0', 'rima'],
      ],
    },
    {
      titulo: 'Cómo son las cosas',
      sub: 'Adjetivo, antónimos, acento, ce y ci',
      juegos: [
        ['cyl-2-cl-f0', 'cl-falta'],
        ['cyl-2-go-f0', 'adjetivo'],
        ['cyl-2-go-f0', 'contrario'],
        ['cyl-2-go-f0', 'silaba-fuerte'],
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
        ['voz', 'mi-historia'],
        ['cyl-2-cl-f0', 'quien-dijo'],
      ],
    },
    {
      titulo: 'Las acciones',
      sub: 'Verbo, conjugación, concordancia, textos instructivos',
      juegos: [
        ['patio', 'ordenes'],
        ['cyl-2-go-f0', 'que-hace'],
        ['cyl-2-go-f0', 'conjuga'],
        ['voz', 'receta-majadito'],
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
        ['mat-2-n-f0', 'caiman'],
        ['mat-2-n-f0', 'billetes-100'],
        ['mat-2-n-f0', 'pares'],
      ],
    },
    {
      titulo: 'Sumo con tres cifras',
      sub: 'Propiedades y problemas',
      juegos: [
        ['mat-2-n-f0', null],
        ['mat-2-n-f0', 'tienda2'],
        ['mat-2-n-f0', 'cuenta2'],
        ['mat-2-n-f0', 'suma-columna'],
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
        ['mat-2-g-f0', 'espejo'],
        ['mat-2-g-f0', 'se-cruzan'],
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
        ['mat-2-n-f0', 'resta-columna'],
        ['mat-2-n-f0', 'feria'],
      ],
    },
    {
      titulo: 'Fracciones',
      sub: 'Términos de la fracción',
      juegos: [
        ['mat-2-n-f1', 'tiras2'],
        ['mat-2-n-f1', 'torta2'],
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
        ['mat-2-g-f1', 'cuartas'],
        ['mat-2-g-f1', 'reloj-abuela'],
      ],
    },
    {
      titulo: 'El dinero',
      sub: 'Sistema monetario, suma y resta con bolivianos',
      juegos: [
        ['patio', 'tiendita'],
        ['mat-2-n-f0', 'paga-justo'],
        ['mat-2-n-f0', 'vuelto'],
      ],
    },
  ],
  [
    {
      titulo: 'Ordinales y números romanos',
      sub: 'Romanos del I al L',
      juegos: [
        ['mat-2-e-f0', 'fila-20'],
        ['mat-2-e-f0', 'romanos'],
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
        ['cyl-3-cl-f0', 'senales'],
        ['voz', 'exposicion-minuto'],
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
        ['voz', 'mi-anecdota'],
      ],
    },
    {
      titulo: 'Orden alfabético y serie de palabras',
      sub: 'El diccionario',
      juegos: [
        ['cyl-3-cl-f0', 'cl-palabra'],
        ['cyl-3-cl-f0', 'diccionario'],
        ['cyl-3-cl-f0', 'intrusa'],
        ['cyl-3-cl-f0', 'busca-dicc'],
      ],
    },
    {
      titulo: 'Palabras que cambian',
      sub: 'Diminutivos y aumentativos, trisílabas, coma y punto y aparte',
      juegos: [
        ['cyl-3-go-f0', 'go-concord'],
        ['cyl-3-go-f0', null],
        ['cyl-3-go-f0', 'chiquito-grandote'],
        ['cyl-3-go-f0', 'silabas3'],
      ],
    },
    {
      titulo: 'Textos instructivos',
      sub: 'Recetas e instrucciones',
      juegos: [
        ['cyl-3-go-f0', 'go-conector'],
        ['voz', 'receta-cunape'],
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
        ['cyl-3-cl-f0', 'adivina'],
      ],
    },
    {
      titulo: 'Escribo sin faltas',
      sub: 'mp y mb, nv y nf, ce y ci',
      juegos: [
        ['cyl-3-go-f0', 'go-letra'],
        ['cyl-3-go-f0', 'mp-mb'],
      ],
    },
    {
      titulo: 'Pronombres, adjetivos y tiempos',
      sub: 'Pronombres personales, tiempos verbales',
      juegos: [
        ['cyl-3-go-f0', 'go-arma'],
        ['cyl-3-go-f0', 'pronombres'],
        ['cyl-3-go-f0', 'tiempos'],
      ],
    },
    {
      titulo: 'Leyendas y textos científicos',
      sub: 'Leyenda, conectores de causa, texto científico',
      juegos: [
        ['cyl-3-co-f0', 'co-porque'],
        ['cyl-3-cl-f0', 'cl-vf'],
        ['patio', 'lector'],
        ['cyl-3-cl-f0', 'bufeo'],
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
        ['cyl-3-cl-f0', 'mito-dato'],
      ],
    },
    {
      titulo: 'Estudiar un texto',
      sub: 'Subrayado, resumen, mapa semántico',
      juegos: [
        ['cyl-3-cl-f0', 'subraya'],
        ['cyl-3-cl-f0', 'resumen'],
        ['cyl-3-cl-f0', 'mapa'],
      ],
    },
    {
      titulo: 'Oraciones, tilde y carta',
      sub: 'Clases de oraciones, la tilde, la carta',
      juegos: [
        ['cyl-3-go-f0', 'go-acento'],
        ['cyl-3-go-f0', 'clases-oracion'],
        ['voz', 'arma-carta'],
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
        ['mat-3-n-f0', 'caiman3'],
      ],
    },
    {
      titulo: 'Sumo y resto',
      sub: 'Problemas con números grandes',
      juegos: [
        ['patio', 'balanza'],
        ['patio', 'tiendita'],
        ['mat-3-n-f0', 'suma-columna3'],
        ['mat-3-n-f0', 'resta-columna3'],
        ['mat-3-n-f0', 'mercado3'],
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
        ['mat-3-g-f0', 'angulos'],
        ['mat-3-g-f0', 'circulo'],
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
        ['mat-3-n-f0', 'castana'],
        ['mat-3-n-f0', 'combinadas'],
      ],
    },
    {
      titulo: 'Medidas',
      sub: 'Sistema internacional y medidas de nuestros pueblos',
      juegos: [
        ['mat-3-g-f1', null],
        ['mat-3-g-f1', 'estima3'],
        ['mat-3-g-f1', 'ordenalong3'],
        ['mat-3-g-f1', 'arroba'],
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

const LYM = {
  1: { cyl: CYL_1, mat: MAT_1 },
  2: { cyl: CYL_2, mat: MAT_2 },
  3: { cyl: CYL_3, mat: MAT_3 },
  ...CARTILLA_456,
}
export const CARTILLA = Object.fromEntries(
  Object.entries(LYM).map(([g, m]) => [g, { ...m, ...CARTILLA_CIENCIAS[g], ...CARTILLA_OTRAS[g] }]),
)

/**
 * Las materias de la cartilla, en el orden de las pestañas. Naturales y
 * Sociales no tienen aprendizaje del Anexo 1: sus juegos dan sólo la medalla
 * del tema (sin chispas ni escalera).
 */
export const MATERIAS_CARTILLA = {
  mat: { nombre: 'Matemática', icono: 'ic-numeros' },
  cyl: { nombre: 'Lenguaje', icono: 'ic-letras' },
  cn: { nombre: 'Naturales', emoji: '🌱', largo: 'Ciencias Naturales' },
  cs: { nombre: 'Sociales', emoji: '🗺️', largo: 'Ciencias Sociales' },
  ing: { nombre: 'Inglés', emoji: '🔤', largo: 'Inglés' },
  val: { nombre: 'Valores', emoji: '🕊️', largo: 'Valores, espiritualidades y religiones' },
  mus: { nombre: 'Música', emoji: '🎵', largo: 'Educación Musical' },
  tec: { nombre: 'Técnica', emoji: '🛠️', largo: 'Técnica Tecnológica' },
  art: { nombre: 'Artes', emoji: '🎨', largo: 'Artes Plásticas y Visuales' },
  ef: { nombre: 'Ed. Física', emoji: '⚽', largo: 'Educación Física y Deportes' },
}
/**
 * En estas materias el plan deja gratis todo el 1.er trimestre (no sólo el 1.er
 * tema). En Secundaria, todas menos Lenguaje y Matemática.
 */
const GRATIS_TRIMESTRE = new Set(['ing', 'val', 'mus', 'art', 'tec', 'ef'])
const GRATIS_TRIMESTRE_SEC = (area) => area !== 'lyc' && area !== 'mat'

const esSec = (nivel) => nivel === 'Secundaria'
const cartillaDe = (nivel) => (esSec(nivel) ? CARTILLA_SEC : CARTILLA)

/** ¿Este grado tiene cartilla? */
export const tieneCartilla = (grado, nivel = 'Primaria') =>
  Boolean(cartillaDe(nivel)[Number(grado)])

/** Las pestañas del grado: sólo las materias que tienen temas en ese grado. */
export function materiasDe(grado, nivel = 'Primaria') {
  const delGrado = cartillaDe(nivel)[Number(grado)] ?? {}
  const todas = esSec(nivel) ? MATERIAS_SEC : MATERIAS_CARTILLA
  return Object.fromEntries(Object.entries(todas).filter(([k]) => delGrado[k]?.length))
}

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
export function resolverJuego(j, grado, nivel = 'Primaria') {
  if (!Array.isArray(j)) return { clave: null, nombre: j.pronto, que: j.que, pronto: true }
  const [id, clave] = j
  const sec = esSec(nivel)
  if (id === 'sec-lec' || id === 'sec-log') {
    if (!sec) return null
    const v = juegosCap(id).find((x) => x.clave === clave)
    if (!v) return null
    return { clave: claveJuego(j), nombre: v.nombre, capacidad: id, variante: clave }
  }
  if (sec && id !== 'ciencia') return null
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
  if (id === 'voz') {
    const v = juegoVoz(clave)
    if (!v || v.grado !== Number(grado)) return null
    return {
      clave: claveJuego(j),
      nombre: v.nombre,
      voz: v.id,
      emoji: v.emoji,
      aprendizaje: v.aprendizaje,
    }
  }
  if (id === 'ciencia') {
    const c = juegoCiencia(clave)
    if (!c || c.grado !== Number(grado) || Boolean(c.sec) !== sec) return null
    return { clave: claveJuego(j), nombre: c.nombre, ciencia: c.id, emoji: c.emoji }
  }
  if (id === 'explorador') {
    const e = EXPLORADOR[clave]
    if (!e) return null
    return { clave: claveJuego(j), nombre: e.nombre, explorador: clave, emoji: e.emoji }
  }
  if (Number(id.split('-')[1]) !== Number(grado)) return null
  const jj = juegosDe(id, 'N').find((x) => x.clave === clave)
  if (!jj?.nombre) return null
  return { clave: claveJuego(j), nombre: jj.nombre, aprendizaje: id, variante: clave }
}

/** Los temas de una materia y grado, numerados de corrido como en el texto. */
export function temasDe(grado, area, nivel = 'Primaria') {
  const tris = cartillaDe(nivel)[Number(grado)]?.[area] ?? []
  const todoElTrimestre = esSec(nivel) ? GRATIS_TRIMESTRE_SEC(area) : GRATIS_TRIMESTRE.has(area)
  let n = 0
  return tris.map((temas, t) =>
    temas.map((tema) => {
      n += 1
      // Naturales y Sociales: el primer tema de cada grado es gratis, como en
      // lectura y matemática (allá lo decide el aprendizaje de cada juego).
      const libre = todoElTrimestre ? t === 0 : n === 1
      const juegos = tema.juegos
        .map((j) => resolverJuego(j, grado, nivel))
        .filter(Boolean)
        .map((j) => (j.ciencia || j.capacidad ? { ...j, libre } : j))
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
