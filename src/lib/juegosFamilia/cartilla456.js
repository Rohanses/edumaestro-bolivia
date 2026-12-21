// Cartilla de 4.° a 6.° de Primaria (dueño, 19-12-2026: «continúa hasta
// tenerlo todo»). Plan: https://claude.ai/artifact/ErTFsgAhUDumAGcpTUWrwM
// Los temas siguen los textos de aprendizaje oficiales 2025. El formato de
// cada juego es el mismo de cartilla.js. Sólo juegos del MISMO grado: los que
// el plan toma «de otro grado» tienen aquí su copia propia
// (variantesCartilla456.js), para no mover la escalera de otro curso.

// ── 4.° de Primaria ──────────────────────────────────────────────────────────
const CYL_4 = [
  [
    {
      titulo: 'El cuento fantástico',
      sub: 'Características y recursos del cuento fantástico',
      juegos: [
        ['cyl-4-cl-f0', 'cl-ordena'],
        ['cyl-4-cl-f0', 'cl-entre'],
        ['cyl-4-co-f0', 'co-datos'],
        ['cyl-4-cl-f0', 'real-magico4'],
        ['voz', 'inventa-cuento-4'],
      ],
    },
    {
      titulo: 'Los nombres',
      sub: 'Sustantivo, género y número, clases de sustantivos, mayúsculas, el punto',
      juegos: [
        ['cyl-4-go-f0', 'go-concord'],
        ['cyl-4-go-f0', 'mayuscula4'],
        ['cyl-4-go-f0', 'clases-nombres4'],
      ],
    },
    {
      titulo: 'Palabras que se agrupan',
      sub: 'Hiperónimos, hipónimos, definiciones, prefijos y sufijos',
      juegos: [
        ['cyl-4-cl-f0', 'paraguas4'],
        ['cyl-4-go-f0', 'palabra-nueva4'],
        ['cyl-4-cl-f0', 'cl-palabra'],
      ],
    },
    {
      titulo: 'La noticia',
      sub: 'Estructura de la noticia, oración, párrafo y texto',
      juegos: [
        ['cyl-4-cl-f0', 'cl-busca'],
        ['voz', 'arma-noticia-4'],
        ['cyl-4-cl-f0', 'que-quien4'],
        ['patio', 'lector'],
      ],
    },
    {
      titulo: 'La leyenda',
      sub: 'Leyenda, sílabas tónicas y átonas',
      juegos: [
        ['cyl-4-cl-f0', null],
        ['cyl-4-co-f0', 'co-porque'],
        ['cyl-4-go-f0', 'silaba-fuerte4'],
      ],
    },
    {
      titulo: 'Actuar y escribir un correo',
      sub: 'Dramatización, expresión corporal, correo electrónico',
      juegos: [
        ['voz', 'escena-grabada-4'],
        ['voz', 'arma-correo-4'],
        ['cyl-4-co-f0', null],
      ],
    },
  ],
  [
    {
      titulo: 'La receta',
      sub: 'Receta, conectores de tiempo, palabras clave',
      juegos: [
        ['voz', 'receta-mani-4'],
        ['cyl-4-go-f0', 'go-conector'],
        ['cyl-4-cl-f0', 'palabras-clave4'],
      ],
    },
    {
      titulo: 'Agudas, graves y esdrújulas',
      sub: 'Sílaba tónica y tilde',
      juegos: [
        ['cyl-4-go-f0', 'go-acento'],
        ['cyl-4-go-f0', null],
        ['cyl-4-go-f0', 'agudas4'],
      ],
    },
    {
      titulo: 'La fábula y el adjetivo',
      sub: 'Fábula, grados del adjetivo, pronombres relativos',
      juegos: [
        ['cyl-4-co-f0', 'co-siente'],
        ['cyl-4-cl-f0', 'moraleja4'],
        ['cyl-4-go-f0', 'grados4'],
      ],
    },
    {
      titulo: 'Palabras que se parecen',
      sub: 'Parónimas, homónimas, homófonas, anotaciones al margen',
      juegos: [
        ['cyl-4-go-f0', 'homofono4'],
        ['cyl-4-go-f0', 'go-letra'],
        ['cyl-4-go-f0', 'parejas4'],
      ],
    },
    {
      titulo: 'Exponer y buscar en internet',
      sub: 'Exposición oral, cómo buscar información',
      juegos: [
        ['voz', 'exposicion-4'],
        ['cyl-4-cl-f0', 'busca-bien4'],
        ['patio', 'radio'],
      ],
    },
    {
      titulo: 'La carta y los modos del verbo',
      sub: 'Carta, modos del verbo',
      juegos: [
        ['voz', 'arma-carta-4'],
        ['cyl-4-go-f0', 'modos4'],
      ],
    },
  ],
  [
    {
      titulo: 'Reglas del juego y las comas',
      sub: 'Texto de reglas, comas enumerativas, vocativas y explicativas',
      juegos: [
        ['voz', 'ordena-reglas-4'],
        ['cyl-4-go-f0', 'coma4'],
        ['cyl-4-co-f0', 'co-ordena'],
      ],
    },
    {
      titulo: 'La oración por dentro',
      sub: 'Clases de oraciones, sujeto y predicado, núcleos',
      juegos: [
        ['cyl-4-go-f0', 'go-arma'],
        ['cyl-4-go-f0', 'nucleos4'],
        ['cyl-4-go-f0', 'clases-oracion4'],
      ],
    },
    {
      titulo: 'La portada de una revista',
      sub: 'Portada, verbos con -ger y -gir, homógrafas',
      juegos: [
        ['voz', 'arma-portada-4'],
        ['cyl-4-go-f0', 'ger-gir4'],
        ['patio', 'historietas'],
      ],
    },
    {
      titulo: 'Lenguaje literal y figurado',
      sub: 'Lo que dicen las palabras y lo que quieren decir',
      juegos: [
        ['cyl-4-cl-f0', 'literal4'],
        ['cyl-4-cl-f0', 'cl-falta'],
        ['cyl-4-cl-f0', 'cl-vf'],
        ['cyl-4-co-f0', 'co-dijo'],
      ],
    },
    {
      titulo: 'Exponer con láminas y estudiar',
      sub: 'Exposición con apoyo gráfico, método de la cadena, ampliación de textos',
      juegos: [
        ['cyl-4-co-f0', 'co-idea'],
        ['voz', 'exposicion-lamina-4'],
        ['cyl-4-go-f0', 'amplia4'],
      ],
    },
  ],
]

const MAT_4 = [
  [
    {
      titulo: 'Números de hasta seis cifras',
      sub: 'Antecesor y sucesor, centena de mil y unidad de millón',
      juegos: [
        ['patio', 'abaco'],
        ['mat-4-n-f0', 'mayor4'],
        ['mat-4-n-f0', 'numero-grande4'],
        ['mat-4-e-f0', null],
      ],
    },
    {
      titulo: 'Sumo y resto con números grandes',
      sub: 'Suma y resta de 4 y 5 cifras, propiedades, operaciones combinadas',
      juegos: [
        ['patio', 'tiendita'],
        ['mat-4-n-f0', 'suma-columna4'],
        ['mat-4-n-f0', 'resta-columna4'],
        ['mat-4-n-f0', 'primero4'],
      ],
    },
    {
      titulo: 'Polígonos y su perímetro',
      sub: 'Polígonos, triángulos, cuadriláteros y paralelogramos',
      juegos: [
        ['mat-4-g-f0', null],
        ['mat-4-g-f0', 'triang4'],
        ['mat-4-g-f0', 'intruso4'],
        ['patio', 'geoplano'],
      ],
    },
    {
      titulo: 'Cuerpos geométricos',
      sub: 'Prismas, pirámides, paralelepípedo, cuerpos redondos',
      juegos: [
        ['mat-4-g-f0', 'que-cuerpo4'],
        ['mat-4-g-f0', 'caras4'],
        ['mat-4-g-f0', 'arma-cuerpo4'],
      ],
    },
  ],
  [
    {
      titulo: 'Multiplico',
      sub: 'Multiplicador de 3 y 4 cifras, por descomposición, propiedades',
      juegos: [
        ['mat-4-n-f0', null],
        ['mat-4-n-f0', 'por10'],
        ['mat-4-n-f0', 'estima4'],
        ['mat-4-n-f0', 'por-partes4'],
        ['mat-4-e-f0', 'regla4'],
      ],
    },
    {
      titulo: 'Divido',
      sub: 'Divisor de 2 y 3 cifras, cero en el cociente',
      juegos: [
        ['mat-4-n-f0', 'reparto4'],
        ['mat-4-n-f0', 'castana4'],
        ['mat-4-n-f0', 'cero-cociente4'],
      ],
    },
    {
      titulo: 'Números romanos hasta el mil',
      sub: 'I, V, X, L, C, D y M',
      juegos: [
        ['mat-4-n-f0', 'romanos4'],
        ['mat-4-n-f0', 'anio-romano4'],
      ],
    },
    {
      titulo: 'Medidas de largo, peso y capacidad',
      sub: 'Sistema Internacional, medidas de nuestros pueblos, equivalencias',
      juegos: [
        ['mat-4-g-f1', null],
        ['mat-4-g-f1', 'unidad4'],
        ['patio', 'medidas'],
        ['mat-4-g-f1', 'arroba4'],
      ],
    },
    {
      titulo: 'Tiempo y dinero',
      sub: 'Medidas de tiempo, conversiones con dinero',
      juegos: [
        ['mat-4-g-f1', 'reloj4'],
        ['mat-4-n-f0', 'vuelto4'],
      ],
    },
  ],
  [
    {
      titulo: 'Fracciones',
      sub: 'Equivalentes, amplificar y simplificar, operaciones con homogéneas',
      juegos: [
        ['patio', 'fracciones'],
        ['mat-4-n-f1', null],
        ['mat-4-n-f1', 'equi4'],
        ['mat-4-n-f1', 'mulfr4'],
        ['mat-4-n-f1', 'fracde4'],
      ],
    },
    {
      titulo: 'Números decimales',
      sub: 'Recta numérica, fracciones decimales, suma y resta',
      juegos: [
        ['mat-4-n-f1', 'ordenadec4'],
        ['mat-4-n-f1', 'decimales4'],
        ['mat-4-n-f1', 'recta-dec4'],
      ],
    },
    {
      titulo: 'Estadística, líneas y puntos',
      sub: 'Tablas, gráficos de barras, encuestas',
      juegos: [
        ['mat-4-e-f1', null],
        ['mat-4-e-f1', 'tabladoble4'],
        ['mat-4-e-f1', 'barras4'],
        ['patio', 'encuesta'],
        ['mat-4-e-f0', 'termino4'],
      ],
    },
  ],
]

// ── 5.° de Primaria ──────────────────────────────────────────────────────────
const CYL_5 = [
  [
    {
      titulo: 'El folleto',
      sub: 'Folleto, abreviaturas del diccionario',
      juegos: [
        ['voz', 'arma-folleto-5'],
        ['cyl-5-cl-f0', 'cl-busca'],
        ['cyl-5-cl-f0', 'abreviaturas5'],
      ],
    },
    {
      titulo: 'Diptongo, hiato y tilde',
      sub: 'Diptongo e hiato, tilde diacrítica, palabras compuestas',
      juegos: [
        ['cyl-5-go-f0', 'diptongo5'],
        ['cyl-5-go-f0', 'go-diacritica'],
        ['cyl-5-go-f0', null],
      ],
    },
    {
      titulo: 'La poesía y la declamación',
      sub: 'Rima, verso y estrofa, declamación',
      juegos: [
        ['cyl-5-go-f0', 'rima5'],
        ['voz', 'declamacion-5'],
        ['cyl-5-cl-f0', 'cl-palabra'],
        ['cyl-5-co-f0', 'co-siente'],
      ],
    },
    {
      titulo: 'Los determinantes',
      sub: 'Indefinidos, numerales, posesivos y demostrativos',
      juegos: [
        ['cyl-5-go-f0', 'go-clase'],
        ['cyl-5-go-f0', 'determinante5'],
        ['cyl-5-go-f0', 'arma-oracion5'],
      ],
    },
    {
      titulo: 'Analogías y palabras con varios sentidos',
      sub: 'Analogías de sinónimos y de función, monosémicas y polisémicas',
      juegos: [
        ['cyl-5-cl-f0', 'analogia5'],
        ['cyl-5-cl-f0', 'sentidos5'],
        ['cyl-5-cl-f0', 'cl-falta'],
      ],
    },
    {
      titulo: 'El artículo informativo y la síntesis',
      sub: 'Leer para aprender y resumir',
      juegos: [
        ['cyl-5-cl-f0', null],
        ['cyl-5-co-f0', 'co-idea'],
        ['cyl-5-cl-f0', 'resumen5'],
      ],
    },
    {
      titulo: 'El debate',
      sub: 'Debate, lenguaje formal, argumentación',
      juegos: [
        ['cyl-5-co-f0', null],
        ['cyl-5-co-f0', 'argumento5'],
        ['cyl-5-co-f0', 'formal5'],
      ],
    },
  ],
  [
    {
      titulo: 'La entrevista',
      sub: 'Entrevista escrita y oral, tilde en qué, cómo y dónde',
      juegos: [
        ['voz', 'arma-entrevista-5'],
        ['cyl-5-go-f0', 'que-tilde5'],
        ['cyl-5-co-f0', 'co-ordena'],
      ],
    },
    {
      titulo: 'El verbo, el sujeto y el predicado',
      sub: 'Modos del verbo, sujeto y predicado, clases de sujeto',
      juegos: [
        ['cyl-5-go-f0', 'sujeto5'],
        ['cyl-5-go-f0', 'modos5'],
        ['cyl-5-co-f0', 'co-dijo'],
      ],
    },
    {
      titulo: 'La cuña radial',
      sub: 'Cuña escrita y oral, locución, música y efectos',
      juegos: [
        ['voz', 'arma-cuna-5'],
        ['cyl-5-co-f0', 'mensaje5'],
      ],
    },
    {
      titulo: 'B y V, G y J',
      sub: 'Escribo sin faltas',
      juegos: [
        ['cyl-5-go-f0', 'letra5'],
        ['cyl-5-go-f0', 'go-homofono'],
        ['cyl-5-go-f0', 'b-v5'],
      ],
    },
    {
      titulo: 'El reportaje y el mapa conceptual',
      sub: 'Reportaje, conectores de equivalencia y finalidad',
      juegos: [
        ['cyl-5-go-f0', 'go-conector'],
        ['cyl-5-cl-f0', 'mapa5'],
        ['cyl-5-co-f0', 'co-datos'],
      ],
    },
  ],
  [
    {
      titulo: 'Refranes, símil y metáfora',
      sub: 'Lo que dicen los refranes y las comparaciones',
      juegos: [
        ['cyl-5-cl-f0', 'refran5'],
        ['cyl-5-cl-f0', 'simil5'],
        ['cyl-5-cl-f0', 'cl-entre'],
      ],
    },
    {
      titulo: 'Escribo sin faltas',
      sub: 'Uso de la H, punto y coma',
      juegos: [
        ['cyl-5-go-f0', 'hache5'],
        ['cyl-5-go-f0', 'coma5'],
        ['cyl-5-go-f0', 'go-acento'],
      ],
    },
    {
      titulo: 'El predicado y el adverbio',
      sub: 'Predicado completo, cómo, cuándo y dónde',
      juegos: [
        ['cyl-5-go-f0', 'adverbio5'],
        ['cyl-5-co-f0', 'co-porque'],
        ['cyl-5-cl-f0', 'cl-vf'],
      ],
    },
    {
      titulo: 'Textos con imágenes',
      sub: 'Textos discontinuos, el cómic, lenguaje no verbal',
      juegos: [
        ['patio', 'historietas'],
        ['cyl-5-cl-f0', 'infografia5'],
        ['cyl-5-co-f0', 'gesto5'],
      ],
    },
    {
      titulo: 'El diálogo, la narración y los esquemas',
      sub: 'Diálogo, narración, orden en la redacción, esquemas',
      juegos: [
        ['cyl-5-cl-f0', 'quien-dijo5'],
        ['voz', 'ordena-parrafos-5'],
        ['cyl-5-cl-f0', 'cl-ordena'],
        ['patio', 'lector'],
      ],
    },
  ],
]

const MAT_5 = [
  [
    {
      titulo: 'Múltiplos, divisores y primos',
      sub: 'Múltiplos y divisores, primos y compuestos, mcm y MCD',
      juegos: [
        ['mat-5-e-f0', 'doble5'],
        ['mat-5-n-f0', 'primo5'],
        ['mat-5-n-f0', 'mcm5'],
        ['mat-5-n-f0', 'mcd5'],
        ['patio', 'abaco'],
      ],
    },
    {
      titulo: 'Sumo y resto fracciones',
      sub: 'Homogéneas y heterogéneas',
      juegos: [
        ['mat-5-n-f1', null],
        ['mat-5-n-f1', 'sumafr5'],
        ['mat-5-n-f1', 'equi5'],
        ['mat-5-n-f1', 'compara5'],
      ],
    },
    {
      titulo: 'Multiplico y divido fracciones',
      sub: 'Homogéneas y heterogéneas, problemas',
      juegos: [
        ['patio', 'fracciones'],
        ['mat-5-n-f1', 'por-fraccion5'],
        ['mat-5-n-f1', 'vasos5'],
      ],
    },
    {
      titulo: 'Paralelas, perpendiculares y paralelogramos',
      sub: 'Rectas y ángulos',
      juegos: [
        ['mat-5-g-f0', null],
        ['mat-5-g-f0', 'ciudad5'],
        ['mat-5-g-f0', 'foto5'],
        ['mat-5-g-f0', 'angulo5'],
      ],
    },
    {
      titulo: 'El plano cartesiano',
      sub: 'Pares ordenados y coordenadas',
      juegos: [
        ['mat-5-g-f0', 'tesoro5'],
        ['mat-5-g-f0', 'batalla5'],
      ],
    },
  ],
  [
    {
      titulo: 'Razones, proporciones y regla de tres simple',
      sub: 'Razón, proporción, regla de tres directa',
      juegos: [
        ['mat-5-n-f0', 'receta5'],
        ['mat-5-n-f0', 'cuanto-cuesta5'],
        ['mat-5-n-f0', 'compras5'],
        ['patio', 'tiendita'],
      ],
    },
    {
      titulo: 'Superficie y volumen',
      sub: 'Metro cuadrado y cúbico, múltiplos y submúltiplos, volumen y capacidad',
      juegos: [
        ['mat-5-g-f1', null],
        ['mat-5-g-f1', 'convierte5'],
        ['mat-5-g-f1', 'ordenaunid5'],
        ['mat-5-g-f1', 'litros5'],
      ],
    },
    {
      titulo: 'Medidas de nuestros pueblos',
      sub: 'Capacidad no convencional y de las naciones y pueblos indígena originarios',
      juegos: [
        ['mat-5-g-f1', 'feria5'],
        ['patio', 'medidas'],
      ],
    },
  ],
  [
    {
      titulo: 'Potencias',
      sub: 'Potencia, base 10 y 100, orden de las operaciones',
      juegos: [
        ['mat-5-e-f0', null],
        ['mat-5-e-f0', 'potencias10-5'],
        ['mat-5-e-f0', 'cuadrados5'],
        ['mat-5-e-f0', 'regla5'],
        ['mat-5-n-f0', null],
        ['mat-5-n-f0', 'jerarquia5'],
        ['mat-5-n-f0', 'pasos5'],
      ],
    },
    {
      titulo: 'Pictogramas y gráficos de barras',
      sub: 'Leer y comparar datos',
      juegos: [
        ['mat-5-e-f1', null],
        ['mat-5-e-f1', 'barras5'],
        ['mat-5-e-f1', 'tabla5'],
        ['patio', 'encuesta'],
      ],
    },
  ],
]

// ── 6.° de Primaria ──────────────────────────────────────────────────────────
// El texto de 6.° agrupa lenguaje en unidades; las del 2.° trimestre van con
// el nombre de la unidad porque la copia oficial no muestra sus subtemas.
const CYL_6 = [
  [
    {
      titulo: 'La canción',
      sub: 'Estructura de la canción, palabras con doble acento, intención comunicativa',
      juegos: [
        ['cyl-6-co-f0', 'co-ordena'],
        ['cyl-6-co-f0', null],
        ['cyl-6-go-f0', 'doble-acento6'],
        ['cyl-6-go-f0', 'go-acento'],
      ],
    },
    {
      titulo: 'Cuentos que dan miedo',
      sub: 'Cuento de miedo, uso de C, S y Z, tipos de sujeto, lectura rápida',
      juegos: [
        ['cyl-6-co-f0', 'co-datos'],
        ['cyl-6-go-f0', 'csz6'],
        ['patio', 'lector'],
      ],
    },
    {
      titulo: 'La mesa redonda',
      sub: 'Fases, componentes, lenguaje según el público',
      juegos: [
        ['cyl-6-co-f0', 'formal6'],
        ['cyl-6-co-f0', 'argumento6'],
        ['voz', 'turno-mesa-6'],
      ],
    },
    {
      titulo: 'Mitos de nuestra comunidad',
      sub: 'El mito, LL y Y, preposiciones, conjunciones y conectores',
      juegos: [
        ['cyl-6-cl-f0', 'cl-entre'],
        ['cyl-6-go-f0', 'll-y6'],
        ['cyl-6-go-f0', 'go-conector'],
        ['cyl-6-go-f0', 'go-clase'],
        ['cyl-6-go-f0', 'go-homofono'],
      ],
    },
    {
      titulo: 'El sociodrama',
      sub: 'Etapas, expresión corporal, improvisación',
      juegos: [
        ['voz', 'escena-grabada-6'],
        ['cyl-6-co-f0', 'co-siente'],
      ],
    },
  ],
  [
    {
      titulo: 'Leer y escribir textos',
      sub: 'Comprender y analizar lo que leemos',
      juegos: [
        ['cyl-6-cl-f0', null],
        ['cyl-6-cl-f0', 'cl-vf'],
        ['cyl-6-cl-f0', 'cl-falta'],
      ],
    },
    {
      titulo: 'Afiches en nuestra comunidad',
      sub: 'El afiche y su mensaje',
      juegos: [
        ['voz', 'arma-afiche-6'],
        ['cyl-6-co-f0', 'co-idea'],
        ['patio', 'historietas'],
      ],
    },
    {
      titulo: 'El discurso',
      sub: 'Partes del discurso, argumentar',
      juegos: [
        ['voz', 'discurso-6'],
        ['cyl-6-co-f0', 'argumento6'],
      ],
    },
    {
      titulo: 'Novelas cortas para niñas y niños',
      sub: 'Personajes, capítulos, el diario del personaje',
      juegos: [
        ['cyl-6-cl-f0', 'cl-ordena'],
        ['cyl-6-cl-f0', 'diario6'],
        ['cyl-6-cl-f0', 'cl-busca'],
      ],
    },
    {
      titulo: 'La tertulia',
      sub: 'Conversar y opinar con respeto',
      juegos: [
        ['cyl-6-co-f0', 'hecho-opinion6'],
        ['voz', 'turno-mesa-6'],
      ],
    },
  ],
  [
    {
      titulo: 'La autobiografía y el testimonio',
      sub: 'Contar la propia vida',
      juegos: [
        ['voz', 'mi-historia-6'],
        ['cyl-6-cl-f0', 'cl-palabra'],
      ],
    },
    {
      titulo: 'Signos y palabras que suenan',
      sub: 'Paréntesis, interjecciones, onomatopeyas, modos del verbo',
      juegos: [
        ['cyl-6-go-f0', null],
        ['cyl-6-go-f0', 'onomatopeya6'],
        ['cyl-6-go-f0', 'modos6'],
        ['cyl-6-go-f0', 'go-diacritica'],
      ],
    },
    {
      titulo: 'El teatro',
      sub: 'Texto dramático, el teatro',
      juegos: [
        ['cyl-6-cl-f0', 'quien-dijo6'],
        ['voz', 'ordena-escenas-6'],
        ['cyl-6-co-f0', 'co-dijo'],
        ['cyl-6-co-f0', 'co-porque'],
      ],
    },
    {
      titulo: 'Redactar y usar redes',
      sub: 'Plan de redacción, redes sociales, síntesis argumental',
      juegos: [
        ['voz', 'ordena-parrafos-6'],
        ['cyl-6-cl-f0', 'publico6'],
        ['cyl-6-cl-f0', 'resumen6'],
      ],
    },
  ],
]

const MAT_6 = [
  [
    {
      titulo: 'Números enteros',
      sub: 'Enteros, suma y resta',
      juegos: [
        ['mat-6-n-f1', null],
        ['mat-6-n-f1', 'termo6'],
        ['mat-6-n-f1', 'ordenaent6'],
        ['mat-6-n-f1', 'recta6'],
        ['mat-6-n-f1', 'cuenta6'],
        ['patio', 'termometro'],
      ],
    },
    {
      titulo: 'Ángulos',
      sub: 'Ángulos y su construcción',
      juegos: [
        ['mat-6-g-f0', 'agudo6'],
        ['mat-6-g-f0', 'reloj-angulo6'],
        ['mat-6-g-f0', 'transportador6'],
      ],
    },
    {
      titulo: 'Polígonos y triángulos',
      sub: 'Clases de polígonos y triángulos, suma de ángulos',
      juegos: [
        ['mat-6-g-f0', 'figuras6'],
        ['mat-6-g-f0', 'triang6'],
        ['patio', 'geoplano'],
        ['mat-6-g-f0', 'suman180'],
      ],
    },
    {
      titulo: 'Área y volumen',
      sub: 'Área de figuras, volumen de cuerpos',
      juegos: [
        ['mat-6-g-f0', null],
        ['mat-6-g-f0', 'area6'],
        ['mat-6-g-f0', 'terreno6'],
        ['mat-6-g-f0', 'perimetro6'],
        ['mat-6-g-f0', 'cubos6'],
      ],
    },
  ],
  [
    {
      titulo: 'Multiplico y divido enteros',
      sub: 'Ley de los signos, operaciones combinadas',
      juegos: [
        ['mat-6-n-f1', 'signos6'],
        ['mat-6-n-f1', 'primero6'],
        ['patio', 'abaco'],
      ],
    },
    {
      titulo: 'Razones, proporciones y regla de tres',
      sub: 'Regla de tres directa e inversa',
      juegos: [
        ['mat-6-n-f0', 'receta6'],
        ['mat-6-n-f0', 'manos6'],
        ['mat-6-n-f0', null],
        ['patio', 'tiendita'],
      ],
    },
    {
      titulo: 'El porcentaje',
      sub: 'Fracción, decimal y porcentaje',
      juegos: [
        ['mat-6-n-f0', 'fracdec6'],
        ['mat-6-n-f0', 'porc6'],
        ['mat-6-n-f0', 'decimales6'],
        ['mat-6-n-f0', 'ordenadec6'],
      ],
    },
    {
      titulo: 'Medidas',
      sub: 'Sistema Internacional y medidas de nuestros pueblos',
      juegos: [
        ['mat-6-g-f1', null],
        ['mat-6-g-f1', 'convierte6'],
        ['mat-6-g-f1', 'compara6'],
        ['patio', 'medidas'],
      ],
    },
  ],
  [
    {
      titulo: 'Potencias y raíces',
      sub: 'Potenciación, raíz cuadrada y sus propiedades',
      juegos: [
        ['mat-6-e-f0', 'figurada6'],
        ['mat-6-e-f0', 'cuadrados6'],
        ['mat-6-e-f0', 'chacra6'],
        ['mat-6-e-f0', null],
        ['mat-6-e-f0', 'regla6'],
      ],
    },
    {
      titulo: 'Tablas de frecuencia y gráficos',
      sub: 'Frecuencia, gráfico de barras y de torta',
      juegos: [
        ['mat-6-e-f1', null],
        ['mat-6-e-f1', 'torta6'],
        ['mat-6-e-f1', 'grafico6'],
        ['patio', 'encuesta'],
      ],
    },
  ],
]

export const CARTILLA_456 = {
  4: { cyl: CYL_4, mat: MAT_4 },
  5: { cyl: CYL_5, mat: MAT_5 },
  6: { cyl: CYL_6, mat: MAT_6 },
}
