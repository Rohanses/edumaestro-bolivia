/**
 * La cartilla de Secundaria: Comunicación y lenguajes (lyc) y Matemática (mat),
 * 1.° a 6.° (plan https://claude.ai/artifact/HdexXshyL31jwVHPWL1gX4). Los temas
 * salen de los Planes y Programas de Secundaria 2023 (RM 1040/2022): no hay
 * textos de aprendizaje 2025 de Secundaria.
 *
 * Los 40 juegos de Lectura y Lógica que ya existían quedan ubicados por tema
 * (L(), M()); los nuevos se escriben aquí mismo, con su molde.
 */
import { L, M, T, crear } from './armarCartillaSec.js'

const { juegos, J } = crear()
export const JUEGOS_LYM = juegos

const ESCRITA = '¿Qué palabra está bien escrita?'
const BIEN_DICHA = '¿Cuál está bien dicha?'
const SIGUIENTE = '¿Cuál es el paso siguiente?'

// ═══════════════════════════════ 1.° ════════════════════════════════════════
const l1 = J(1, 'lyc')
const m1 = J(1, 'mat')
const S1 = {
  lyc: [
    [
      T(
        'Comunicación y lenguaje',
        'La comunicación, tipos de lenguaje, unidades mínimas de la lengua',
        [
          L(),
          l1(
            'verbal',
            '🗣️',
            '¿Verbal o no verbal?',
            'canastas',
            'Mira cómo se comunica cada uno.',
            {
              pregunta: '¿Es comunicación verbal o no verbal?',
              grupos: {
                Verbal:
                  '✉️ Una carta|📰 Una noticia del periódico|📞 Una llamada|🎤 Un discurso|💬 Un mensaje de texto|📖 Un cuento leído en voz alta',
                'No verbal':
                  '🚦 Un semáforo|👋 Un saludo con la mano|📯 El silbato del árbitro|🚻 El letrero del baño|😠 Una cara de enojo|👍 El pulgar arriba',
              },
            },
          ),
        ],
      ),
      T(
        'Palabras y oraciones',
        'La palabra y la sílaba, formación de palabras, oración según la actitud del hablante, signos de pausa',
        [
          l1('hablante', '💭', '¿Qué quiere el hablante?', 'canastas', 'Lee la oración.', {
            pregunta: '¿Qué quiere el que habla?',
            grupos: {
              'Afirmar o negar': 'Mañana llueve en El Alto.|El Illimani no tiene volcán activo.',
              Preguntar: '¿A qué hora sale la flota?|¿Quién trajo las salteñas?',
              Ordenar: 'Cierra la puerta, por favor.|Apaga la luz al salir.',
              Desear: 'Ojalá ganemos el campeonato.|Que te vaya bien en el examen.',
            },
          }),
          L('incompleta'),
        ],
      ),
    ],
    [
      T(
        'Literatura boliviana y tradición oral',
        'Plurilingüismo, épocas de la literatura boliviana, escritores, tradición oral',
        [
          l1(
            'quien-escribio',
            '✍️',
            '¿Quién lo escribió?',
            'parejas',
            'Obras de la literatura boliviana.',
            {
              pregunta: '¿Quién escribió «{a}»?',
              pares:
                'Juan de la Rosa=Nataniel Aguirre|Raza de bronce=Alcides Arguedas|Felipe Delgado=Jaime Saenz|Aluvión de fuego=Óscar Cerruto|La Chaskañawi=Carlos Medinaceli|Los deshabitados=Marcelo Quiroga Santa Cruz|Tirinea=Jesús Urzagasti',
            },
          ),
          l1(
            'epocas',
            '📜',
            'Las épocas en orden',
            'linea',
            'Ordena de lo más antiguo a lo más nuevo.',
            {
              lineas: [
                {
                  titulo: 'Las épocas de la literatura boliviana',
                  pasos:
                    'Literatura precolombina (tradición oral)>Literatura colonial>Literatura de la independencia>Literatura republicana>Literatura contemporánea',
                },
                { titulo: 'Las partes de un cuento', pasos: 'Inicio>Nudo>Desenlace' },
                {
                  titulo: 'Cómo nace una leyenda',
                  pasos:
                    'Pasa algo que la gente no sabe explicar>Alguien lo cuenta de boca en boca>Cada generación lo vuelve a contar>Alguien lo escribe y se publica',
                },
              ],
            },
          ),
        ],
      ),
      T('Ortografía y diccionario', 'Uso de letras, uso del diccionario', [
        l1('letra', '🔤', '¿Con qué letra?', 'quehacer', 'Elige la palabra bien escrita.', {
          pregunta: ESCRITA,
          casos: [
            ['El niño ___ a su abuela los domingos.', 'visita', 'bisita', 'vicita'],
            ['Mañana ___ una feria en la plaza.', 'habrá', 'abrá', 'havrá'],
            ['El ___ de la Llamerada es en Oruro.', 'baile', 'vaile', 'bayle'],
            ['Necesito mi ___ para entrar.', 'credencial', 'credensial', 'kredencial'],
            ['La ___ final del cuento me hizo llorar.', 'escena', 'esena', 'eccena'],
            ['Mi papá ___ en la mina.', 'trabaja', 'travaja', 'trabaga'],
            ['Ayer ___ las papas para el almuerzo.', 'herví', 'erví', 'herbí'],
            ['Se ___ el vaso de la mesa.', 'cayó', 'callo', 'cayo'],
          ],
        }),
        L('sinonimo'),
      ]),
    ],
    [
      T(
        'Imágenes y medios',
        'Denotación y connotación, minimedios, cómic y fotonovela, redes sociales',
        [L('palabra'), L('falsa'), L('tabla')],
      ),
      T('Entonación, sinónimos y antónimos', 'Entonación, sinónimos, antónimos', [
        L('antonimo'),
        l1(
          'signos',
          '❓',
          'Pon el signo',
          'quehacer',
          'Elige el signo que le falta a la oración.',
          {
            pregunta: '¿Qué signo va en los ▢?',
            casos: [
              ['▢Qué hora es▢', '¿ ?', '¡ !', '« »'],
              ['▢Qué golazo▢', '¡ !', '¿ ?', '« »'],
              ['El profe dijo: ▢Mañana hay examen▢.', '« »', '¿ ?', '¡ !'],
              ['▢Cuidado con el perro▢', '¡ !', '¿ ?', '« »'],
              ['▢Dónde queda Sucre▢', '¿ ?', '¡ !', '« »'],
              ['La palabra ▢wawa▢ viene del quechua.', '« »', '¿ ?', '¡ !'],
            ],
          },
        ),
      ]),
    ],
  ],
  mat: [
    [
      T('Números enteros', 'Origen, recta numérica, operaciones, problemas', [
        M('enteros'),
        m1('recta', '📏', '¿Dónde va el entero?', 'grafica', 'Mira la recta numérica.', {
          casos: [
            ['p -3,0,A', '¿Qué número marca el punto A?', '−3', '3', '−2', '−4'],
            ['p 5,0,B', '¿Qué número marca el punto B?', '5', '−5', '4', '6'],
            ['p -1,0,A; p 2,0,B', '¿Cuánto hay de A a B?', '3', '1', '−3', '2'],
            ['p -4,0,A; p -1,0,B', '¿Cuál es el número mayor?', 'B: −1', 'A: −4', 'Son iguales'],
            ['p 0,0,A', '¿Qué número marca A?', '0', '1', '−1'],
            ['p -5,0,A; p 3,0,B', '¿Cuánto hay de A a B?', '8', '2', '−8', '−2'],
          ],
        }),
      ]),
      T(
        'Ángulos y plano cartesiano',
        'Recta, segmento, ángulos, par ordenado, paralelas y perpendiculares',
        [
          m1('angulo', '📐', '¿Qué ángulo es?', 'canastas', 'Clasifica cada ángulo.', {
            pregunta: '¿Qué ángulo es?',
            grupos: {
              'Agudo (menos de 90°)': '30°|45°|60°|89°',
              'Recto (90°)': '90°|La esquina de un cuaderno|La esquina de una puerta',
              'Obtuso (más de 90°)': '120°|135°|150°',
              'Llano (180°)': '180°|Las agujas del reloj a las 6 en punto',
            },
          }),
          m1('tesoro', '🗺️', 'El tesoro del mapa', 'grafica', 'Encuentra las coordenadas.', {
            casos: [
              ['p -3,2,T', '¿Dónde está el tesoro T?', '(−3, 2)', '(3, −2)', '(2, −3)', '(−2, 3)'],
              ['p 4,-1,T', '¿Dónde está el tesoro T?', '(4, −1)', '(−1, 4)', '(−4, 1)', '(4, 1)'],
              [
                'p -2,-5,T',
                '¿Dónde está el tesoro T?',
                '(−2, −5)',
                '(−5, −2)',
                '(2, 5)',
                '(−2, 5)',
              ],
              ['p 0,3,T', '¿Dónde está el tesoro T?', '(0, 3)', '(3, 0)', '(0, −3)', '(3, 3)'],
              ['p 5,4,T', '¿Dónde está el tesoro T?', '(5, 4)', '(4, 5)', '(−5, 4)', '(5, −4)'],
              [
                'p 2,3,A; p -2,3,B',
                '¿Qué tienen igual A y B?',
                'La segunda coordenada (y = 3)',
                'La primera coordenada',
                'Las dos coordenadas',
                'Nada',
              ],
            ],
          }),
        ],
      ),
    ],
    [
      T(
        'Racionales y decimales',
        'Racionales en la recta, fracciones propias e impropias, decimales, notación científica',
        [
          M('fraccion'),
          m1(
            'notacion',
            '🔬',
            'Notación científica',
            'parejas',
            'Números muy grandes y muy chicos.',
            {
              pregunta: '¿Cómo se escribe {a} en notación científica?',
              pares:
                '300 000=3 × 10⁵|4 500=4,5 × 10³|0,002=2 × 10⁻³|7 000 000=7 × 10⁶|0,00065=6,5 × 10⁻⁴|12 000=1,2 × 10⁴|0,08=8 × 10⁻²',
            },
          ),
        ],
      ),
      T('Proporciones y porcentaje', 'Razones, porcentaje, regla de tres simple y compuesta', [
        M('rebaja'),
        M('regla3'),
        M('inversa'),
        M('viaje'),
        M('cambio'),
      ]),
    ],
    [
      T('Triángulos', 'Clasificación, congruencia, semejanza, puntos notables', [
        M('triangulo'),
        m1(
          'congruente',
          '🔺',
          '¿Congruentes o semejantes?',
          'canastas',
          'Compara las dos figuras.',
          {
            pregunta: '¿Son congruentes o semejantes?',
            grupos: {
              'Congruentes (igual forma y tamaño)':
                'Dos triángulos de lados 3, 4 y 5 cm cada uno|Las dos mitades de un cuadrado cortado por la diagonal|Dos baldosas iguales del patio',
              'Semejantes (igual forma, otro tamaño)':
                'Un triángulo de lados 3, 4, 5 y otro de 6, 8, 10|Una foto y su ampliación|Un mapa y el terreno real|Una maqueta y el edificio',
            },
          },
        ),
      ]),
      T('Perímetro, área y círculo', 'Perímetro, área de figuras planas, círculo', [
        M('area'),
        M('escala'),
      ]),
    ],
  ],
}

// ═══════════════════════════════ 2.° ════════════════════════════════════════
const l2 = J(2, 'lyc')
const m2 = J(2, 'mat')
const S2 = {
  lyc: [
    [
      T(
        'El signo lingüístico y la oración simple',
        'Signo, ramas de la lingüística, categorías variables, oración simple',
        [
          l2('clases', '🧩', 'Clases de palabras', 'canastas', 'Clasifica cada palabra.', {
            pregunta: '¿Qué clase de palabra es?',
            grupos: {
              Sustantivo: 'mesa|Tarija|alegría|cóndor',
              Adjetivo: 'rápido|azul|valiente|dulce',
              Verbo: 'correr|escribió|cantamos|vivir',
              Pronombre: 'nosotros|ella|ustedes|yo',
            },
          }),
          l2(
            'sujeto',
            '🔎',
            '¿Sujeto o predicado?',
            'canastas',
            'Mira lo que está entre comillas.',
            {
              pregunta: 'Lo que está entre «», ¿es el sujeto o el predicado?',
              grupos: {
                Sujeto:
                  '«Mi abuela» teje chompas de lana.|«Los estudiantes de 2.°» ganaron la feria.|«El tren» llega a Uyuni de noche.|Ayer bailó la morenada «toda la comparsa».',
                Predicado:
                  'Mi abuela «teje chompas de lana».|El perro «ladra toda la noche».|«Llegaron temprano» los invitados.|Mi hermana «estudia Medicina en Sucre».',
              },
            },
          ),
        ],
      ),
      T('Acentos, siglas y acrónimos', 'Acentuación general, siglas y acrónimos', [
        l2(
          'acento',
          '🗯️',
          'Agudas, graves y esdrújulas',
          'canastas',
          'Busca la sílaba más fuerte.',
          {
            pregunta: '¿Qué palabra es?',
            grupos: {
              Aguda: 'canción|papel|Potosí|reloj',
              Grave: 'árbol|lápiz|casa|Oruro',
              Esdrújula: 'música|plátano|teléfono|pájaro',
              Sobresdrújula: 'dígamelo|rápidamente|cuéntaselo|entrégaselo',
            },
          },
        ),
        l2('siglas', '🏢', 'Siglas de Bolivia', 'parejas', 'Cada sigla con lo que significa.', {
          pregunta: '¿Qué significa {a}?',
          pares:
            'YPFB=Yacimientos Petrolíferos Fiscales Bolivianos|ENTEL=Empresa Nacional de Telecomunicaciones|SEGIP=Servicio General de Identificación Personal|BoA=Boliviana de Aviación|TSE=Tribunal Supremo Electoral|UMSA=Universidad Mayor de San Andrés|SIN=Servicio de Impuestos Nacionales',
        }),
      ]),
    ],
    [
      T('Géneros y tipos de texto', 'Géneros literarios, tipos de texto', [
        L('tipo'),
        L('proposito'),
        l2('genero', '🎭', '¿Lírico, narrativo o dramático?', 'canastas', 'Clasifica cada texto.', {
          pregunta: '¿A qué género literario pertenece?',
          grupos: {
            Lírico: 'Una copla de carnaval|Un poema de amor|Un himno',
            Narrativo: 'Un cuento|Una novela|Una leyenda',
            Dramático: 'Una obra de teatro|Un sainete|Una tragedia',
          },
        }),
      ]),
      T(
        'Tilde diacrítica, homógrafas y homófonas',
        'Categorías invariables, ortología, tilde diacrítica',
        [
          l2('tilde', '✒️', 'La tilde que cambia', 'quehacer', 'Elige la palabra que va.', {
            pregunta: '¿Cuál va en la oración?',
            casos: [
              ['Este regalo es para ___.', 'mí', 'mi'],
              ['Yo no ___ la respuesta.', 'sé', 'se'],
              ['¿Quieres un ___ de coca?', 'té', 'te'],
              ['___ llueve, no salimos.', 'Si', 'Sí'],
              ['Me dijo que ___, que vendría.', 'sí', 'si'],
              ['Quiero ___ pan, por favor.', 'más', 'mas'],
              ['¿___ vienes a la fiesta?', 'Tú', 'Tu'],
              ['___ hermano juega fútbol.', 'Tu', 'Tú'],
            ],
          }),
          l2(
            'suena',
            '👂',
            'Suena igual, se escribe distinto',
            'parejas',
            'Palabras que suenan igual.',
            {
              pregunta: '¿Qué significa «{a}»?',
              pares:
                'tubo=caño por donde pasa el agua|tuvo=del verbo tener|vello=pelo fino del cuerpo|bello=hermoso|ola=onda del mar|hola=saludo|hierba=pasto|hierva=del verbo hervir|caza=acción de cazar|casa=vivienda|votar=elegir en una elección|botar=echar afuera',
            },
          ),
        ],
      ),
    ],
    [
      T('Narrar y contar vidas', 'Género narrativo, descripción, biografía, crónica', [
        L('plan'),
        l2('biografia', '📘', 'Arma la biografía', 'linea', 'Ordena la historia.', {
          lineas: [
            {
              titulo: 'Juana Azurduy de Padilla, en orden',
              pasos:
                'Nace en Chuquisaca (1780)>Se casa con Manuel Ascencio Padilla>Lucha en la guerra de la independencia>Recibe el grado de teniente coronel (1816)>Muere en Jujuy, Argentina (1862)',
            },
            {
              titulo: 'Las partes de una biografía',
              pasos:
                'Nacimiento y familia>Infancia y estudios>Lo que hizo en su vida>Su muerte y lo que dejó',
            },
            {
              titulo: 'Las partes de una crónica',
              pasos:
                'Un título que atrapa>Dónde y cuándo pasó>Los hechos en orden>Cierre con la mirada del cronista',
            },
          ],
        }),
      ]),
      T('Coherencia del texto', 'Diptongos especiales, texto y párrafo', [
        L('excluido'),
        L('titulo'),
      ]),
    ],
  ],
  mat: [
    [
      T('Números reales', 'Racionales, irracionales, racionalización, propiedades', [
        m2('racional', '♾️', '¿Racional o irracional?', 'canastas', 'Clasifica cada número.', {
          pregunta: '¿Es racional o irracional?',
          grupos: {
            Racional: '0,75|1/3|−4|2,5|√9|0,333… (se repite)',
            Irracional: 'π|√2|√5|√3|El número e|1,4142135… (sin fin ni periodo)',
          },
        }),
        M('potencia'),
      ]),
      T(
        'Primeros pasos en álgebra',
        'Expresiones algebraicas, términos semejantes, grado, valor numérico',
        [
          m2(
            'semejantes',
            '🧲',
            'Junta los semejantes',
            'quehacer',
            'Términos semejantes: la misma letra con el mismo exponente.',
            {
              pregunta: '¿Cuál es semejante al de arriba?',
              casos: [
                ['3x²', '−5x²', '3x', 'x³'],
                ['4ab', '−ab', '4a', '4a²b'],
                ['7y', '2y', '7y²', '7'],
                ['−2m³', '9m³', '−2m', 'm²'],
                ['5xy²', 'xy²', '5x²y', '5xy'],
                ['8', '−3', '8x', 'x⁸'],
              ],
            },
          ),
          m2(
            'valor',
            '🔢',
            '¿Cuánto vale?',
            'pasos',
            'Reemplaza la letra y calcula, paso a paso.',
            {
              pregunta: SIGUIENTE,
              ejercicios: [
                {
                  e: 'Si x = 3, ¿cuánto vale 2x + 5?',
                  p: ['2 · 3 + 5 ~ 23 + 5 ~ 2 + 3 + 5', '6 + 5 ~ 5 + 5 ~ 8 + 5', '11 ~ 13 ~ 10'],
                },
                {
                  e: 'Si a = −2, ¿cuánto vale a² − 3a?',
                  p: [
                    '(−2)² − 3 · (−2) ~ −2² − 3 · 2 ~ (−2)² − 3 − 2',
                    '4 + 6 ~ −4 − 6 ~ 4 − 6',
                    '10 ~ −2 ~ −10',
                  ],
                },
                {
                  e: 'Si x = 4 e y = 1, ¿cuánto vale 3x − 2y?',
                  p: [
                    '3 · 4 − 2 · 1 ~ 34 − 21 ~ 3 + 4 − 2 + 1',
                    '12 − 2 ~ 12 + 2 ~ 7 − 2',
                    '10 ~ 14 ~ 5',
                  ],
                },
              ],
            },
          ),
        ],
      ),
    ],
    [
      T(
        'Operaciones con expresiones algebraicas',
        'Suma, resta, multiplicación y división de polinomios',
        [
          m2(
            'multiplica',
            '✖️',
            'Multiplica polinomios',
            'pasos',
            'Cada término por cada término.',
            {
              pregunta: SIGUIENTE,
              ejercicios: [
                {
                  e: '(x + 3)(x + 2)',
                  p: [
                    'x · x + x · 2 + 3 · x + 3 · 2 ~ x + 3 + x + 2 ~ x · x + 3 · 2',
                    'x² + 2x + 3x + 6 ~ x² + 6 ~ 2x + 2x + 6',
                    'x² + 5x + 6 ~ x² + 6x + 5 ~ x² + 5x + 5',
                  ],
                },
                {
                  e: '2x(3x − 4)',
                  p: [
                    '2x · 3x − 2x · 4 ~ 2x · 3x − 4 ~ 2 + 3x − 4',
                    '6x² − 8x ~ 6x − 8 ~ 5x² − 8x',
                  ],
                },
                {
                  e: '(a − 1)(a + 1)',
                  p: [
                    'a · a + a · 1 − 1 · a − 1 · 1 ~ a + 1 − a − 1 ~ a · a − 1',
                    'a² + a − a − 1 ~ a² − 2a − 1 ~ a² + 2a + 1',
                    'a² − 1 ~ a² + 1 ~ a² − 2a',
                  ],
                },
                {
                  e: '(y + 5)²',
                  p: [
                    '(y + 5)(y + 5) ~ y² + 5² ~ 2(y + 5)',
                    'y² + 5y + 5y + 25 ~ y² + 25 ~ y² + 10y + 10',
                    'y² + 10y + 25 ~ y² + 25 ~ y² + 5y + 25',
                  ],
                },
              ],
            },
          ),
        ],
      ),
      T('Ecuaciones de primer grado', 'Ecuaciones de primer grado con una incógnita, problemas', [
        M('ecuacion'),
        M('plantea'),
      ]),
    ],
    [
      T(
        'Triángulo rectángulo y cuerpos',
        'Ángulos internos, cuerpos geométricos, áreas y volúmenes',
        [M('volumen'), M('triangulo')],
      ),
      T('Pensamiento lógico, ajedrez y sudoku', 'Ajedrez, sudoku, razonamiento lógico', [
        m2('ajedrez', '♟️', 'El ajedrez', 'quehacer', 'Lo básico del ajedrez.', {
          pregunta: '¿Qué es lo correcto?',
          casos: [
            [
              '¿Cómo se mueve el caballo?',
              'En forma de L: dos casillas y una de costado',
              'En diagonal, las que quiera',
              'Una casilla para cualquier lado',
            ],
            [
              '¿Cómo se mueve el alfil?',
              'En diagonal, las casillas que quiera',
              'En forma de L',
              'Solo hacia adelante',
            ],
            [
              '¿Qué es el jaque mate?',
              'El rey está atacado y no tiene cómo escapar',
              'Comerse la reina',
              'Llegar con un peón al final',
            ],
            ['¿Qué pieza puede saltar sobre las otras?', 'El caballo', 'La torre', 'La reina'],
            [
              '¿Cómo se mueve la torre?',
              'En línea recta: adelante, atrás o a los lados',
              'En diagonal',
              'En forma de L',
            ],
            [
              '¿Qué pasa si un peón llega a la última fila?',
              'Se convierte en otra pieza, casi siempre en reina',
              'Vuelve al inicio',
              'Sale del tablero',
            ],
            [
              '¿Qué es el enroque?',
              'Mover el rey y una torre en una sola jugada para proteger al rey',
              'Comer dos piezas juntas',
              'Cambiar la reina por una torre',
            ],
          ],
        }),
        m2('sudoku', '🔢', 'Sudoku', 'sudoku', 'Llena el tablero de 4 × 4.', {
          tableros: [
            ['1234|3412|2143|4321', '1.3.|.41.|2..3|.32.'],
            ['2143|4321|1234|3412', '.1.3|4..1|1.3.|.4.2'],
            ['3412|1234|4321|2143', '3..2|.2.4|4.2.|.1.3'],
          ],
        }),
      ]),
    ],
  ],
}

// ═══════════════════════════════ 3.° ════════════════════════════════════════
const l3 = J(3, 'lyc')
const m3 = J(3, 'mat')
const S3 = {
  lyc: [
    [
      T(
        'El verbo y el adverbio',
        'Variaciones y clases del verbo, enclíticos, verbos pronominales, adverbio',
        [
          l3('verbo', '🏃', '¿Qué verbo es?', 'canastas', 'Clasifica cada verbo.', {
            pregunta: '¿Qué clase de verbo es «{a}»?',
            grupos: {
              Regular: 'cantar|vivir|bailar|comer',
              Irregular: 'ir|tener|poder|hacer',
              Pronominal: 'peinarse|arrepentirse|quejarse|atreverse',
            },
          }),
          l3(
            'adverbio',
            '⏰',
            '¿Cómo, cuándo, dónde?',
            'canastas',
            'Los adverbios dicen cómo, cuándo, dónde o cuánto.',
            {
              pregunta: '«{a}», ¿qué dice?',
              grupos: {
                '¿Cómo? (modo)': 'rápidamente|bien|despacio',
                '¿Cuándo? (tiempo)': 'mañana|ayer|siempre|temprano',
                '¿Dónde? (lugar)': 'aquí|lejos|arriba|cerca',
                '¿Cuánto? (cantidad)': 'mucho|poco|bastante',
              },
            },
          ),
        ],
      ),
      T('Mayúsculas e ideas principales', 'Uso de mayúsculas, idea principal', [
        L('idea'),
        l3('mayuscula', '🔠', '¿Mayúscula o no?', 'quehacer', 'Elige la que está bien escrita.', {
          pregunta: '¿Cuál está bien escrita?',
          casos: [
            [
              'Un cargo',
              'Habló el ministro de Educación.',
              'Habló el Ministro de Educación.',
              'Habló el ministro de educación.',
            ],
            ['Un día de la semana', 'Nos vemos el lunes.', 'Nos vemos el Lunes.'],
            ['Un mes', 'Mi cumpleaños es en agosto.', 'Mi cumpleaños es en Agosto.'],
            [
              'Un lugar',
              'Viajamos al lago Titicaca.',
              'Viajamos al lago titicaca.',
              'Viajamos al Lago titicaca.',
            ],
            [
              'Un título de libro',
              'Leí «Raza de bronce».',
              'Leí «Raza De Bronce».',
              'Leí «raza de bronce».',
            ],
            [
              'Después de punto',
              'Llegó tarde. Nadie lo esperaba.',
              'Llegó tarde. nadie lo esperaba.',
            ],
            [
              'Un idioma',
              'En casa hablamos aymara y castellano.',
              'En casa hablamos Aymara y Castellano.',
            ],
          ],
        }),
      ]),
    ],
    [
      T('La lírica y las figuras', 'Género lírico, subgéneros, figuras literarias', [
        L('figura'),
        L('refran'),
        l3('copla', '🎶', 'Arma la copla', 'linea', 'Ordena los versos.', {
          lineas: [
            {
              titulo: 'Ordena la copla',
              pasos:
                'Del cerro bajan las cholas>con su pollera de color;>al compás de la tarqueada>baila el pueblo con amor.',
            },
            {
              titulo: 'Ordena la copla',
              pasos:
                'En el cerro canta el viento,>en el valle canta el río;>yo te canto con la quena>lo que siente el pecho mío.',
            },
            {
              titulo: 'Así se escribe una copla',
              pasos:
                'Elige un tema: el carnaval, tu pueblo>Escribe cuatro versos cortos>Haz que rimen el 2.° y el 4.°>Léela en voz alta y corrígela',
            },
          ],
        }),
      ]),
      T('Tema y subtemas', 'Tema, subtemas, conclusión', [L('titulo'), L('conclusion')]),
    ],
    [
      T('Informar y opinar', 'Textos orales, género informativo y de opinión', [
        L('hecho'),
        L('falsa'),
      ]),
      T('Los conectores', 'Conectores y cohesión', [L('conector'), L('plan')]),
    ],
  ],
  mat: [
    [
      T('Ecuaciones con problemas del contexto', 'Ecuaciones de primer grado, problemas', [
        M('ecuacion'),
        M('plantea'),
      ]),
      T(
        'Productos notables y factorización',
        'Productos y cocientes notables, triángulo de Pascal, binomio, casos de factorización',
        [
          m3('notables', '🟦', 'Productos notables', 'parejas', 'Cada producto con su resultado.', {
            pregunta: '¿A qué es igual {a}?',
            pares:
              '(a + b)²=a² + 2ab + b²|(a − b)²=a² − 2ab + b²|(a + b)(a − b)=a² − b²|(x + 3)²=x² + 6x + 9|(x − 5)²=x² − 10x + 25|(2x + 1)²=4x² + 4x + 1|(x + 4)(x − 4)=x² − 16',
          }),
          m3('caso', '🧮', '¿Qué caso es?', 'canastas', '¿Cómo se factoriza?', {
            pregunta: '¿Qué caso de factorización es {a}?',
            grupos: {
              'Factor común': '6x + 9|4a² − 8a|5xy + 10x',
              'Diferencia de cuadrados': 'x² − 25|9a² − 4|y² − 1',
              'Trinomio cuadrado perfecto': 'x² + 6x + 9|a² − 10a + 25|4y² + 4y + 1',
              'Trinomio x² + bx + c': 'x² + 5x + 6|x² − x − 12|x² + 7x + 10',
            },
          }),
          m3(
            'pascal',
            '🔺',
            'El triángulo de Pascal',
            'quehacer',
            'Cada número es la suma de los dos de arriba.',
            {
              pregunta: '¿Qué va en el ?',
              casos: [
                ['1\n1 1\n1 2 1\n1 ? 3 1', '3', '2', '4'],
                ['1 4 ? 4 1', '6', '8', '5'],
                ['1 5 10 ? 5 1', '10', '15', '5'],
                ['1 3 3 1\n1 ? 6 4 1', '4', '3', '6'],
                ['1 6 15 ? 15 6 1', '20', '21', '30'],
                ['La fila 1 3 3 1 da los coeficientes de ?', '(a + b)³', '(a + b)²', 'a³ + b³'],
              ],
            },
          ),
        ],
      ),
    ],
    [
      T(
        'Factorización y fracciones algebraicas',
        'Ruffini, mcm y MCD, simplificación, operaciones',
        [
          m3('ruffini', '➗', 'Ruffini paso a paso', 'pasos', 'Divide con la regla de Ruffini.', {
            pregunta: SIGUIENTE,
            ejercicios: [
              {
                e: 'Divide x² + 5x + 6 entre (x + 2).\nCoeficientes: 1   5   6 · Se usa −2.',
                p: [
                  'Bajo el 1 ~ Bajo el 6 ~ Bajo el 5',
                  '1 · (−2) = −2; 5 + (−2) = 3 ~ 1 · 2 = 2; 5 + 2 = 7 ~ 5 · (−2) = −10',
                  '3 · (−2) = −6; 6 + (−6) = 0 ~ 3 · 2 = 6; 6 + 6 = 12 ~ 3 + 6 = 9',
                  'Cociente x + 3, resto 0 ~ Cociente x + 2, resto 3 ~ Cociente x² + 3, resto 0',
                ],
              },
              {
                e: 'Divide x³ − 1 entre (x − 1).\nCoeficientes: 1   0   0   −1 · Se usa 1.',
                p: [
                  'Bajo el 1 ~ Bajo el −1 ~ Bajo el 0',
                  '1 · 1 = 1; 0 + 1 = 1 ~ 1 · 1 = 1; 0 − 1 = −1 ~ 0 · 1 = 0',
                  '1 · 1 = 1; 0 + 1 = 1 ~ 1 · 0 = 0; 0 + 0 = 0 ~ 1 + 1 = 2',
                  '1 · 1 = 1; −1 + 1 = 0 ~ 1 · 1 = 1; −1 − 1 = −2 ~ −1 · 1 = −1',
                  'Cociente x² + x + 1, resto 0 ~ Cociente x² + 1, resto 0 ~ Cociente x² − x + 1, resto 0',
                ],
              },
            ],
          }),
          m3(
            'simplifica',
            '✂️',
            'Simplifica la fracción',
            'pasos',
            'Factoriza y tacha lo que se repite.',
            {
              pregunta: SIGUIENTE,
              ejercicios: [
                {
                  e: 'Simplifica (x² − 9) / (x + 3)',
                  p: [
                    'Factorizo arriba: (x + 3)(x − 3) ~ Tacho el x² con el x ~ Resto 9 − 3',
                    '(x + 3)(x − 3) / (x + 3) ~ (x − 3) / (x + 3) ~ x² − 9 − x − 3',
                    'x − 3 ~ x + 3 ~ x − 9',
                  ],
                },
                {
                  e: 'Simplifica (2x + 4) / (x + 2)',
                  p: [
                    'Saco factor común arriba: 2(x + 2) ~ Tacho las x de arriba y de abajo ~ Divido 4 entre 2',
                    '2(x + 2) / (x + 2) ~ 2x / x ~ (2x + 2) / x',
                    '2 ~ x + 2 ~ 2x',
                  ],
                },
                {
                  e: 'Simplifica (x² + 5x + 6) / (x + 2)',
                  p: [
                    'Factorizo arriba: (x + 2)(x + 3) ~ (x + 1)(x + 6) ~ Tacho el x² con el x',
                    '(x + 2)(x + 3) / (x + 2) ~ (x + 3) / (x + 2) ~ x² + 3',
                    'x + 3 ~ x + 2 ~ x + 6',
                  ],
                },
              ],
            },
          ),
        ],
      ),
    ],
    [
      T('Exponentes y radicales', 'Leyes de exponentes, radicales', [
        M('potencia'),
        m3('propiedad', '⚡', '¿Qué propiedad es?', 'parejas', 'Las leyes de los exponentes.', {
          pregunta: '¿Qué propiedad se usó en {a}?',
          pares:
            'x³ · x⁴ = x⁷=Producto de igual base: se suman los exponentes|x⁸ / x³ = x⁵=Cociente de igual base: se restan los exponentes|(x²)³ = x⁶=Potencia de una potencia: se multiplican|x⁰ = 1=Exponente cero|x⁻² = 1/x²=Exponente negativo|√(a · b) = √a · √b=Raíz de un producto|(ab)² = a²b²=Potencia de un producto',
        }),
      ]),
      T(
        'Ecuaciones fraccionarias, literales y de segundo grado',
        'Ecuaciones fraccionarias y literales, ecuación de segundo grado',
        [
          m3('cuadratica', '🎯', 'Resuelve la cuadrática', 'pasos', 'Resuelve paso a paso.', {
            pregunta: SIGUIENTE,
            ejercicios: [
              {
                e: 'x² − 5x + 6 = 0',
                p: [
                  'Factorizo: (x − 2)(x − 3) = 0 ~ (x + 2)(x + 3) = 0 ~ (x − 1)(x − 6) = 0',
                  'x − 2 = 0 o x − 3 = 0 ~ x − 2 = x − 3 ~ x = 2 · 3',
                  'x = 2 o x = 3 ~ x = −2 o x = −3 ~ x = 6',
                ],
              },
              {
                e: 'x² − 16 = 0',
                p: ['x² = 16 ~ x = 16 ~ x² = −16', 'x = 4 o x = −4 ~ x = 4 ~ x = 8 o x = −8'],
              },
              {
                e: 'x² + 2x − 8 = 0',
                p: [
                  'Factorizo: (x + 4)(x − 2) = 0 ~ (x − 4)(x + 2) = 0 ~ (x + 8)(x − 1) = 0',
                  'x = −4 o x = 2 ~ x = 4 o x = −2 ~ x = −8 o x = 1',
                ],
              },
              {
                e: '2x² = 18',
                p: ['x² = 9 ~ x² = 16 ~ x = 9', 'x = 3 o x = −3 ~ x = 3 ~ x = 9 o x = −9'],
              },
            ],
          }),
          m3('sudoku', '🔢', 'Sudoku', 'sudoku', 'Más difícil: más casillas vacías.', {
            tableros: [
              ['4312|2143|1234|3421', '4..2|.1..|..3.|3..1'],
              ['2413|3142|1324|4231', '.4.3|3..2|1..4|.2.1'],
            ],
          }),
        ],
      ),
    ],
  ],
}

// ═══════════════════════════════ 4.° ════════════════════════════════════════
const l4 = J(4, 'lyc')
const m4 = J(4, 'mat')
const S4 = {
  lyc: [
    [
      T('Argumentar', 'Ensayo, argumentación y contraargumentación, debate, mesa redonda', [
        L('argumento'),
        l4(
          'contra',
          '⚖️',
          '¿Argumento o contraargumento?',
          'canastas',
          'Postura: «Hay que permitir el celular en clase».',
          {
            pregunta: 'Esta razón, ¿apoya la postura o la contradice?',
            grupos: {
              'Argumento (a favor)':
                'Sirve para buscar información al momento.|Permite usar aplicaciones para aprender.|Ayuda a avisar a la familia en una emergencia.|Prepara para usar la tecnología en el trabajo.',
              'Contraargumento (en contra)':
                'Distrae con redes sociales y juegos.|Facilita copiar en los exámenes.|No todos los estudiantes tienen uno.|Puede usarse para el ciberacoso.',
            },
          },
        ),
        l4(
          'postura',
          '🎙️',
          'Mi postura en un minuto',
          'reto',
          'Para hacer con la familia, en voz alta.',
          {
            pasos:
              'Elijan un tema: ¿uniforme sí o no?, ¿tareas los fines de semana?|Di tu postura en una frase: «Yo creo que…».|Da dos razones, con un ejemplo cada una.|Responde a una razón en contra: «Algunos dicen que…, pero…».|Cierra repitiendo tu postura. ¡Todo en un minuto!',
            papa: 'Fíjese si da razones (no solo «porque sí») y si responde a la otra postura.',
          },
        ),
      ]),
      T('Textos de la vida social', 'Hoja de vida, informe, acta, solicitud, oración compuesta', [
        l4('solicitud', '📝', 'Arma la solicitud', 'linea', 'Ordena las partes del texto.', {
          lineas: [
            {
              titulo: 'Ordena la carta de solicitud',
              pasos:
                'Lugar y fecha>Destinatario (Señor Director…)>Referencia: lo que se pide>Saludo>El pedido con sus razones>Despedida>Firma y nombre',
            },
            {
              titulo: 'Ordena la hoja de vida',
              pasos:
                'Datos personales>Formación (estudios)>Experiencia>Habilidades y cursos>Referencias',
            },
            {
              titulo: 'Ordena el acta de una reunión',
              pasos:
                'Lugar, fecha y hora>Asistentes>Orden del día>Lo que se trató y se decidió>Firmas',
            },
          ],
        }),
        l4('coordinada', '🔗', '¿Coordinada o subordinada?', 'canastas', 'Oraciones compuestas.', {
          pregunta: '¿Es una oración coordinada o subordinada?',
          grupos: {
            Coordinada:
              'Estudio y trabajo.|Llueve, pero salimos.|¿Vienes o te quedas?|Cocina mi papá y lava mi hermano.',
            Subordinada:
              'Te llamo cuando llegue.|Dijo que vendría.|Si estudias, aprobarás.|El libro que me prestaste es bueno.',
          },
        }),
      ]),
    ],
    [
      T(
        'Corrientes literarias y teatro',
        'Corrientes literarias, género dramático y sus subgéneros',
        [
          l4(
            'drama',
            '🎭',
            '¿Tragedia, comedia o sainete?',
            'canastas',
            'Los subgéneros del teatro.',
            {
              pregunta: '¿Qué subgénero es?',
              grupos: {
                Tragedia:
                  'El héroe lucha contra el destino y muere.|Termina en desgracia para el protagonista.|Despierta compasión y temor.',
                Comedia:
                  'Los personajes enredan todo y termina bien.|Se ríe de los defectos de la gente.|Final feliz después de muchos malentendidos.',
                Sainete:
                  'Pieza corta y cómica, en un solo acto.|Personajes del barrio con su forma de hablar.|Escena breve de costumbres populares.',
              },
            },
          ),
          l4(
            'corrientes',
            '📜',
            'Las épocas en orden',
            'linea',
            'Ordena de la más antigua a la más nueva.',
            {
              lineas: [
                {
                  titulo: 'Corrientes literarias en orden',
                  pasos:
                    'Renacimiento>Barroco>Neoclasicismo>Romanticismo>Realismo>Modernismo>Vanguardias',
                },
                {
                  titulo: 'Las partes de una obra de teatro',
                  pasos: 'Planteamiento>Conflicto>Clímax>Desenlace',
                },
              ],
            },
          ),
        ],
      ),
      T('Ortografía y campo léxico', 'Uso de letras, campo léxico y semántico', [
        l4('letra', '🔤', '¿Con qué letra?', 'quehacer', 'Elige la palabra bien escrita.', {
          pregunta: ESCRITA,
          casos: [
            ['Hay que ___ antes de opinar.', 'reflexionar', 'reflecsionar', 'reflexsionar'],
            ['La ___ del puente tomó dos años.', 'construcción', 'construción', 'construsción'],
            ['Fue una ___ inolvidable.', 'experiencia', 'experiensia', 'esperiencia'],
            ['Me dio mucha ___ verte.', 'alegría', 'halegría', 'alegrría'],
            ['La ___ de pinturas fue en el museo.', 'exhibición', 'exibición', 'exhivición'],
            ['Llegó una ___ de su hermano.', 'invitación', 'imbitación', 'invitasión'],
            ['La ___ es una virtud.', 'honestidad', 'onestidad', 'honestidá'],
          ],
        }),
        L('excluido'),
      ]),
    ],
    [
      T(
        'Radio, cine y guion',
        'Medio radiofónico, medios audiovisuales, guion de cine y de teatro, analogías',
        [
          l4('guion', '🎬', 'Arma el guion', 'linea', 'Ordena cómo se hace.', {
            lineas: [
              {
                titulo: 'Así se escribe un guion',
                pasos:
                  'La idea en una frase>Los personajes>La escena: lugar y hora>Los diálogos>Las acotaciones (lo que hacen)',
              },
              {
                titulo: 'Ordena un programa de radio',
                pasos:
                  'Cortina musical de entrada>Saludo del locutor>La noticia o el tema>La entrevista>Despedida y cortina de salida',
              },
              {
                titulo: 'Así se hace un cortometraje',
                pasos: 'Guion>Plan de rodaje>Grabación>Edición>Estreno',
              },
            ],
          }),
          L('analogia'),
        ],
      ),
    ],
  ],
  mat: [
    [
      T('Sistemas de ecuaciones', 'Sistemas de dos y tres incógnitas, métodos de resolución', [
        m4(
          'cruzan',
          '✳️',
          '¿Dónde se cruzan?',
          'grafica',
          'La solución es el punto donde se cortan.',
          {
            casos: [
              [
                'r 1,0; r -1,4',
                '¿En qué punto se cruzan las rectas?',
                '(2, 2)',
                '(0, 4)',
                '(4, 0)',
                '(2, 0)',
              ],
              [
                'r 2,-1; r -1,5',
                '¿En qué punto se cruzan las rectas?',
                '(2, 3)',
                '(3, 2)',
                '(0, 5)',
                '(0, −1)',
              ],
              [
                'r 0.5,1; r -0.5,3',
                '¿En qué punto se cruzan las rectas?',
                '(2, 2)',
                '(1, 2)',
                '(2, 1)',
                '(0, 3)',
              ],
              [
                'r 1,1; r 1,-2',
                '¿Cuántas soluciones tiene el sistema?',
                'Ninguna: son paralelas',
                'Una',
                'Infinitas',
                'Dos',
              ],
              [
                'r 3,0; r 0,3',
                '¿En qué punto se cruzan las rectas?',
                '(1, 3)',
                '(3, 1)',
                '(0, 3)',
                '(3, 3)',
              ],
              [
                'r -2,2; r 1,-4',
                '¿En qué punto se cruzan las rectas?',
                '(2, −2)',
                '(−2, 2)',
                '(0, 2)',
                '(2, 2)',
              ],
            ],
          },
        ),
        M('plantea'),
      ]),
      T('Números complejos', 'Unidad imaginaria, operaciones con complejos', [
        m4('potencias-i', 'ℹ️', 'Las potencias de i', 'parejas', 'Recuerda: i² = −1.', {
          pregunta: '¿Cuánto es {a}?',
          pares:
            'i²=−1|i³=−i|i⁴=1|i⁵=i|(2i)²=−4|√−9=3i|(3 + 2i) + (1 − i)=4 + i|(2 + i) − (2 − i)=2i',
        }),
      ]),
    ],
    [
      T(
        'Función cuadrática e inecuaciones',
        'Función y ecuación cuadrática, discriminante, intervalos, inecuaciones',
        [
          m4(
            'parabola',
            '🌈',
            'Mueve la parábola',
            'grafica',
            'Mira la parábola: descubre su ecuación o léela.',
            {
              casos: [
                [
                  'q 1,0,0',
                  '¿Qué ecuación tiene esta parábola?',
                  'y = x²',
                  'y = −x²',
                  'y = x² + 2',
                  'y = (x − 2)²',
                ],
                [
                  'q -1,0,3',
                  '¿Qué ecuación tiene esta parábola?',
                  'y = −x² + 3',
                  'y = x² + 3',
                  'y = −x² − 3',
                  'y = −(x − 3)²',
                ],
                [
                  'q 1,2,-1',
                  '¿Qué ecuación tiene esta parábola?',
                  'y = (x − 2)² − 1',
                  'y = (x + 2)² − 1',
                  'y = (x − 2)² + 1',
                  'y = x² − 1',
                ],
                [
                  'q 1,-1,-4',
                  '¿Dónde está el vértice?',
                  '(−1, −4)',
                  '(1, −4)',
                  '(−4, −1)',
                  '(−1, 4)',
                ],
                [
                  'q -2,0,4',
                  '¿Hacia dónde se abre y por qué?',
                  'Hacia abajo, porque a es negativo',
                  'Hacia arriba, porque a es negativo',
                  'Hacia la derecha',
                  'No se abre',
                ],
                [
                  'q 1,0,-4',
                  '¿Dónde corta al eje x?',
                  'En x = −2 y en x = 2',
                  'En x = −4 y en x = 4',
                  'Solo en x = 0',
                  'No lo corta',
                ],
              ],
            },
          ),
          m4(
            'discriminante',
            '🔍',
            '¿Cuántas soluciones tiene?',
            'canastas',
            'Mira el discriminante: Δ = b² − 4ac.',
            {
              pregunta: '¿Cuántas soluciones reales tiene {a}?',
              grupos: {
                'Dos (Δ > 0)': 'x² − 5x + 6 = 0|x² − 9 = 0|2x² + 3x − 2 = 0',
                'Una (Δ = 0)': 'x² − 6x + 9 = 0|x² + 4x + 4 = 0|4x² − 4x + 1 = 0',
                'Ninguna (Δ < 0)': 'x² + 1 = 0|x² + x + 5 = 0|x² − 2x + 3 = 0',
              },
            },
          ),
          m4(
            'intervalo',
            '🎨',
            'Pinta el intervalo',
            'grafica',
            'Punto lleno: entra. Punto vacío: no entra.',
            {
              casos: [
                [
                  'i -2,3,c,a',
                  '¿Qué intervalo está pintado?',
                  '[−2, 3)',
                  '(−2, 3]',
                  '[−2, 3]',
                  '(−2, 3)',
                ],
                [
                  'i 1,5,a,a',
                  '¿Qué intervalo está pintado?',
                  '(1, 5)',
                  '[1, 5]',
                  '[1, 5)',
                  '(1, 5]',
                ],
                [
                  'i -4,0,c,c',
                  '¿Qué intervalo está pintado?',
                  '[−4, 0]',
                  '(−4, 0)',
                  '[−4, 0)',
                  '(−4, 0]',
                ],
                [
                  'i 0,4,a,c',
                  '¿Qué intervalo está pintado?',
                  '(0, 4]',
                  '[0, 4)',
                  '(0, 4)',
                  '[0, 4]',
                ],
                [
                  'i 2,6,c,a',
                  '¿Qué desigualdad muestra?',
                  '2 ≤ x < 6',
                  '2 < x ≤ 6',
                  '2 ≤ x ≤ 6',
                  '2 < x < 6',
                ],
                [
                  'i -3,1,a,c',
                  '¿Qué desigualdad muestra?',
                  '−3 < x ≤ 1',
                  '−3 ≤ x < 1',
                  '−3 < x < 1',
                  '−3 ≤ x ≤ 1',
                ],
              ],
            },
          ),
        ],
      ),
      T('Logaritmos y exponenciales', 'Función exponencial, logaritmos y sus propiedades', [
        m4(
          'logaritmo',
          '📈',
          '¿Logaritmo o potencia?',
          'parejas',
          'Un logaritmo es un exponente.',
          {
            pregunta: '¿Qué potencia dice lo mismo que {a}?',
            pares:
              'log₂ 8 = 3=2³ = 8|log₃ 9 = 2=3² = 9|log₁₀ 1000 = 3=10³ = 1000|log₅ 25 = 2=5² = 25|log₂ 16 = 4=2⁴ = 16|log₁₀ 0,01 = −2=10⁻² = 0,01|log₇ 1 = 0=7⁰ = 1',
          },
        ),
      ]),
    ],
    [
      T(
        'Sucesiones y progresiones',
        'Fibonacci, sumatorias, progresiones aritméticas y geométricas',
        [M('sucesion')],
      ),
      T(
        'Matemática financiera y lógica',
        'Interés simple y compuesto, créditos, emprendimientos, proposiciones y tablas de verdad',
        [
          M('ahorro'),
          m4(
            'interes',
            '🏦',
            '¿Simple o compuesto?',
            'canastas',
            'Dos formas de ganar intereses.',
            {
              pregunta: '¿Es interés simple o compuesto?',
              grupos: {
                'Interés simple':
                  'Cada año ganas lo mismo: Bs 50 sobre Bs 1000.|El interés se calcula siempre sobre el capital inicial.|I = C · r · t',
                'Interés compuesto':
                  'Los intereses se suman al capital y también ganan interés.|Bs 1000 al 5 % anual: Bs 1050, luego Bs 1102,50…|M = C · (1 + r)ᵗ',
              },
            },
          ),
          m4('verdad', '✅', 'Tabla de verdad', 'quehacer', 'V es verdadero y F es falso.', {
            pregunta: '¿Qué valor va?',
            casos: [
              ['p = V, q = F. ¿p ∧ q (p y q)?', 'F', 'V'],
              ['p = V, q = F. ¿p ∨ q (p o q)?', 'V', 'F'],
              ['p = F. ¿¬p (no p)?', 'V', 'F'],
              ['p = V, q = F. ¿p → q (si p, entonces q)?', 'F', 'V'],
              ['p = F, q = F. ¿p → q?', 'V', 'F'],
              ['p = V, q = V. ¿p ↔ q (p si y solo si q)?', 'V', 'F'],
              ['p = F, q = V. ¿p ∧ q?', 'F', 'V'],
              ['p = F, q = F. ¿p ∨ q?', 'F', 'V'],
            ],
          }),
        ],
      ),
    ],
  ],
}

// ═══════════════════════════════ 5.° ════════════════════════════════════════
const l5 = J(5, 'lyc')
const m5 = J(5, 'mat')
const S5 = {
  lyc: [
    [
      T(
        'El boom y las vanguardias',
        'Boom latinoamericano y boliviano, vanguardias, género didáctico',
        [
          l5(
            'boom',
            '💥',
            '¿Quién lo escribió?',
            'parejas',
            'Novelas del boom latinoamericano y boliviano.',
            {
              pregunta: '¿Quién escribió «{a}»?',
              pares:
                'Cien años de soledad=Gabriel García Márquez|Rayuela=Julio Cortázar|La ciudad y los perros=Mario Vargas Llosa|Pedro Páramo=Juan Rulfo|La muerte de Artemio Cruz=Carlos Fuentes|Los deshabitados=Marcelo Quiroga Santa Cruz|Matías, el apóstol suplente=Julio de la Vega',
            },
          ),
          l5(
            'vanguardia',
            '🌀',
            '¿Qué vanguardia es?',
            'canastas',
            'Las vanguardias del siglo XX.',
            {
              pregunta: '¿Qué vanguardia es?',
              grupos: {
                Surrealismo:
                  'Pinta y escribe los sueños.|Mezcla lo real con lo absurdo.|Salvador Dalí y André Breton.',
                Dadaísmo:
                  'Arte contra el arte, nacido en Zúrich.|Poemas armados con palabras sacadas al azar.|Tristan Tzara.',
                Expresionismo:
                  'Muestra la angustia con colores fuertes.|Deforma la realidad para mostrar emociones.',
                Futurismo: 'Admira la velocidad y las máquinas.|Filippo Marinetti y su manifiesto.',
              },
            },
          ),
        ],
      ),
      T('Escribir números y series de palabras', 'Escritura de números, fechas, siglos y series', [
        l5('numeros', '🔢', '¿Cómo se escribe?', 'quehacer', 'Números, fechas y series.', {
          pregunta: '¿Cuál está bien escrita?',
          casos: [
            ['Un siglo', 'siglo XXI', 'siglo 21avo', 'Siglo xxi'],
            ['Una fecha', '6 de agosto de 1825', '6 de Agosto de 1825', '6 de agosto del 1.825'],
            ['Un año', '2026', '2.026', '2,026'],
            ['Un número en letras', 'veintiséis', 'veinte y seis', 'veintiseis'],
            ['Una hora', 'las 15:30', 'las 15:30 hrs.', 'las 15 y 30 hs'],
            [
              'Un ordinal',
              'el vigésimo aniversario',
              'el veinteavo aniversario',
              'el veintavo aniversario',
            ],
            [
              'Una serie de palabras',
              'Trajimos papa, oca, chuño y quinua.',
              'Trajimos papa, oca, chuño, y quinua.',
              'Trajimos, papa, oca, chuño y quinua.',
            ],
          ],
        }),
        L('excluido'),
      ]),
    ],
    [
      T('Teatro y cine de Bolivia', 'Teatro boliviano, cine boliviano, siglas', [
        l5('cine', '🎞️', '¿Quién la hizo?', 'parejas', 'Películas bolivianas y sus directores.', {
          pregunta: '¿Quién dirigió «{a}»?',
          pares:
            'Yawar Mallku=Jorge Sanjinés|La nación clandestina=Jorge Sanjinés|Chuquiago=Antonio Eguino|Zona Sur=Juan Carlos Valdivia|Wara Wara=José María Velasco Maidana|Lo más bonito y mis mejores años=Martín Boulocq|Utama=Alejandro Loayza Grisi',
        }),
        l5('siglas', '🌐', 'Siglas del mundo', 'parejas', 'Siglas internacionales.', {
          pregunta: '¿Qué significa {a}?',
          pares:
            'ONU=Organización de las Naciones Unidas|OEA=Organización de los Estados Americanos|UNESCO=Organización de las Naciones Unidas para la Educación, la Ciencia y la Cultura|OMS=Organización Mundial de la Salud|UNICEF=Fondo de las Naciones Unidas para la Infancia|FIFA=Federación Internacional de Fútbol Asociación|CAN=Comunidad Andina',
        }),
      ]),
    ],
    [
      T('Investigar', 'Texto científico, referencias bibliográficas, perfil de investigación', [
        l5('perfil', '🧪', 'Arma el perfil', 'linea', 'Ordena las partes.', {
          lineas: [
            {
              titulo: 'Ordena el perfil de investigación',
              pasos:
                'Título>Planteamiento del problema>Objetivos>Justificación>Marco teórico>Metodología>Cronograma>Bibliografía',
            },
            {
              titulo: 'Así se investiga',
              pasos: 'Pregunta>Hipótesis>Recojo de datos>Análisis>Conclusión',
            },
          ],
        }),
        l5(
          'referencia',
          '📚',
          '¿Qué referencia está bien?',
          'quehacer',
          'Referencias con normas APA.',
          {
            pregunta: '¿Cuál está bien escrita?',
            casos: [
              [
                'Un libro',
                'Arguedas, A. (1919). Raza de bronce. González y Medina.',
                'Raza de bronce, Alcides Arguedas, 1919.',
                'Alcides Arguedas – Raza de bronce (libro)',
              ],
              [
                'Una página web',
                'Ministerio de Educación. (2023). Planes y programas. https://www.minedu.gob.bo',
                'www.minedu.gob.bo',
                'Página del Ministerio, internet, 2023',
              ],
              [
                'Un artículo de revista',
                'Pérez, J. (2020). El agua en El Alto. Revista Andina, 12(3), 45-60.',
                'Revista Andina: El agua en El Alto, de Pérez',
                'Pérez escribió sobre el agua (2020)',
              ],
              [
                'Un libro de dos autores',
                'Mamani, R. y Quispe, L. (2018). Historia de Oruro. Kipus.',
                'Historia de Oruro, por Mamani y Quispe',
                'Mamani R., Quispe L., Oruro, 2018',
              ],
            ],
          },
        ),
      ]),
      T('Queísmo y dequeísmo', 'Uso correcto de «que» y «de que»', [
        l5('dequeismo', '🗨️', '¿Que o de que?', 'quehacer', 'Elige la oración bien dicha.', {
          pregunta: BIEN_DICHA,
          casos: [
            ['', 'Pienso que vas a ganar.', 'Pienso de que vas a ganar.'],
            ['', 'Me acuerdo de que llovía.', 'Me acuerdo que llovía.'],
            ['', 'Estoy seguro de que vendrá.', 'Estoy seguro que vendrá.'],
            ['', 'Creo que es tarde.', 'Creo de que es tarde.'],
            ['', 'Me alegro de que estés bien.', 'Me alegro que estés bien.'],
            ['', 'Dijo que llegaría.', 'Dijo de que llegaría.'],
            ['', 'Me di cuenta de que faltaba.', 'Me di cuenta que faltaba.'],
            ['', 'Es posible que llueva.', 'Es posible de que llueva.'],
          ],
        }),
        L('incompleta'),
      ]),
    ],
  ],
  mat: [
    [
      T(
        'Contar de cuántas formas',
        'Conteo, factorial, permutaciones, variaciones, combinaciones, binomio de Newton',
        [
          m5(
            'formas',
            '🎩',
            '¿Cuántas formas hay?',
            'pasos',
            'Primero piensa: ¿importa el orden?',
            {
              pregunta: SIGUIENTE,
              ejercicios: [
                {
                  e: 'Tienes 3 polleras y 4 sombreros. ¿De cuántas formas te vistes?',
                  p: [
                    'Multiplico las opciones: 3 · 4 ~ Sumo: 3 + 4 ~ Elevo: 3⁴',
                    '12 formas ~ 7 formas ~ 81 formas',
                  ],
                },
                {
                  e: '¿De cuántas formas se ordenan 4 estudiantes en una fila?',
                  p: [
                    'Es una permutación: 4! ~ Es 4 · 4 ~ Es 4 + 3 + 2 + 1',
                    '4 · 3 · 2 · 1 ~ 4 · 4 · 4 · 4 ~ 4 · 3',
                    '24 ~ 10 ~ 256',
                  ],
                },
                {
                  e: 'De 5 jugadores, ¿cuántas parejas distintas se arman? (el orden no importa)',
                  p: [
                    'Es una combinación: C(5, 2) ~ Es una permutación: 5! ~ Es 5 · 2',
                    '(5 · 4) / (2 · 1) ~ 5 · 4 ~ 5! / 2',
                    '10 ~ 20 ~ 60',
                  ],
                },
                {
                  e: 'Hay 6 candidatos para presidente y vice. ¿De cuántas formas se eligen? (el orden importa)',
                  p: [
                    'Es una variación: V(6, 2) ~ Es una combinación: C(6, 2) ~ Es 6 + 2',
                    '6 · 5 ~ (6 · 5) / 2 ~ 6 · 6',
                    '30 ~ 15 ~ 36',
                  ],
                },
              ],
            },
          ),
          M('probabilidad'),
        ],
      ),
      T(
        'Estadística',
        'Tablas de frecuencia, medidas de tendencia central y de dispersión, regresión',
        [M('promedio'), M('moda'), L('tabla')],
      ),
    ],
    [
      T(
        'Trigonometría',
        'Ángulos y sus medidas, razones trigonométricas, Pitágoras, teoremas del seno y del coseno',
        [
          m5('radianes', '🌀', '¿Grados o radianes?', 'parejas', 'π radianes son 180°.', {
            pregunta: '¿Cuánto es {a} en radianes?',
            pares: '180°=π|90°=π/2|360°=2π|60°=π/3|45°=π/4|30°=π/6|270°=3π/2|120°=2π/3',
          }),
          m5(
            'cerro',
            '⛰️',
            'La altura del cerro',
            'pasos',
            'Calcula con un ángulo y una distancia.',
            {
              pregunta: SIGUIENTE,
              ejercicios: [
                {
                  e: 'Desde 100 m del pie de un cerro, la cima se ve con un ángulo de 45°. ¿Qué altura tiene?',
                  p: [
                    'Uso la tangente: tan 45° = altura / 100 ~ Uso el seno: sen 45° = 100 / altura ~ Sumo 100 + 45',
                    'altura = 100 · tan 45° ~ altura = 100 / tan 45° ~ altura = tan 45° / 100',
                    'tan 45° = 1, así que mide 100 m ~ Mide 45 m ~ Mide 145 m',
                  ],
                },
                {
                  e: 'Un poste da una sombra de 6 m y el sol está a 30°. ¿Cuánto mide el poste? (tan 30° ≈ 0,58)',
                  p: [
                    'tan 30° = poste / 6 ~ tan 30° = 6 / poste ~ cos 30° = poste / 6',
                    'poste = 6 · 0,58 ~ poste = 6 / 0,58 ~ poste = 6 + 0,58',
                    '≈ 3,5 m ~ ≈ 10,3 m ~ ≈ 6,6 m',
                  ],
                },
                {
                  e: 'Una escalera de 5 m llega a 4 m de altura en una pared. ¿A qué distancia de la pared está su pie?',
                  p: [
                    'Pitágoras: 5² = 4² + d² ~ 5 = 4 + d ~ d² = 5² + 4²',
                    '25 = 16 + d² ~ 25 = 16 · d² ~ 10 = 8 + d²',
                    'd² = 9, d = 3 m ~ d = 9 m ~ d = 41 m',
                  ],
                },
              ],
            },
          ),
          M('triangulo'),
        ],
      ),
    ],
    [
      T(
        'Identidades y ecuaciones trigonométricas',
        'Identidades fundamentales, ecuaciones trigonométricas',
        [
          m5(
            'identidad',
            '🧠',
            'Demuestra la identidad',
            'pasos',
            'Transforma un lado hasta llegar al otro.',
            {
              pregunta: SIGUIENTE,
              ejercicios: [
                {
                  e: 'Demuestra: tan x · cos x = sen x',
                  p: [
                    'Cambio tan x por sen x / cos x ~ Cambio tan x por cos x / sen x ~ Cambio cos x por sen x',
                    '(sen x / cos x) · cos x ~ sen x · cos²x ~ cos x / cos x',
                    'Se tachan los cos x: queda sen x ✓ ~ Queda cos x ~ Queda 1',
                  ],
                },
                {
                  e: 'Demuestra: (1 − cos²x) / sen x = sen x',
                  p: [
                    '1 − cos²x = sen²x ~ 1 − cos²x = cos x ~ 1 − cos²x = 1',
                    'sen²x / sen x ~ sen x / sen²x ~ sen²x · sen x',
                    'Queda sen x ✓ ~ Queda 1 ~ Queda sen³x',
                  ],
                },
                {
                  e: 'Demuestra: sen x · (1/sen x) = 1',
                  p: ['sen x / sen x ~ sen²x ~ 1 / sen²x', 'Queda 1 ✓ ~ Queda sen x ~ Queda 0'],
                },
              ],
            },
          ),
        ],
      ),
      T('Geometría analítica', 'Distancia, pendiente, rectas paralelas y perpendiculares', [
        m5(
          'pendiente',
          '📉',
          'La pendiente del camino',
          'grafica',
          'La pendiente dice cuánto sube por cada paso a la derecha.',
          {
            casos: [
              ['r 2,0', '¿Cuál es la pendiente de la recta?', '2', '−2', '1/2', '0'],
              ['r -1,3', '¿Cuál es la pendiente de la recta?', '−1', '1', '3', '−3'],
              [
                'r 0,2',
                '¿Cuál es la pendiente de la recta?',
                '0 (es horizontal)',
                '2',
                '1',
                'No tiene',
              ],
              ['r 0.5,-1', '¿Cuál es la pendiente de la recta?', '1/2', '2', '−1', '−1/2'],
              [
                'r 1,1; r 1,-3',
                '¿Cómo son estas rectas?',
                'Paralelas: tienen la misma pendiente',
                'Perpendiculares',
                'Son la misma',
                'Se cortan en (1, 1)',
              ],
              [
                'r 1,0; r -1,2',
                '¿Cómo son estas rectas?',
                'Perpendiculares: 1 · (−1) = −1',
                'Paralelas',
                'Son la misma',
                'No se cortan',
              ],
            ],
          },
        ),
        M('escala'),
      ]),
    ],
  ],
}

// ═══════════════════════════════ 6.° ════════════════════════════════════════
const l6 = J(6, 'lyc')
const m6 = J(6, 'mat')
const S6 = {
  lyc: [
    [
      T('La lengua y su identidad', 'Variaciones de la lengua, identidad lingüística', [
        l6('bolivianismos', '🇧🇴', 'Bolivianismos', 'parejas', 'Palabras que usamos en Bolivia.', {
          pregunta: '¿Qué quiere decir «{a}»?',
          pares:
            'wawa=bebé|imilla=muchacha|chango=muchacho|yapa=lo que se da de más al comprar|chompa=suéter de lana|api=bebida caliente de maíz morado|chuño=papa deshidratada al frío|trufi=transporte de ruta fija|ch’ulu=gorro tejido con orejeras',
        }),
      ]),
      T(
        'Redactar sin vicios',
        'Categorías, oración, sintaxis, nombres de instituciones, vicios de concordancia',
        [
          l6(
            'bien-dicho',
            '🗣️',
            '¿Bien dicho?',
            'quehacer',
            'Vicios del lenguaje que hay que evitar.',
            {
              pregunta: BIEN_DICHA,
              casos: [
                ['', 'Hubo muchas personas.', 'Hubieron muchas personas.'],
                ['', 'Había muchos problemas.', 'Habían muchos problemas.'],
                ['', 'Se venden casas.', 'Se vende casas.'],
                ['', 'Ayer fuiste al mercado.', 'Ayer fuistes al mercado.'],
                ['', 'Subí al tercer piso.', 'Subí arriba al tercer piso.'],
                ['', 'La gente está contenta.', 'La gente están contentos.'],
                ['', 'Hace dos años que vivo aquí.', 'Hacen dos años que vivo aquí.'],
                ['', 'Entra al aula.', 'Entra adentro del aula.'],
              ],
            },
          ),
          l6(
            'mayuscula',
            '🔠',
            '¿Mayúscula o no?',
            'quehacer',
            'Nombres de instituciones, fiestas y leyes.',
            {
              pregunta: '¿Cuál está bien escrita?',
              casos: [
                [
                  'Una institución',
                  'Ministerio de Educación',
                  'ministerio de educación',
                  'Ministerio De Educación',
                ],
                [
                  'Una universidad',
                  'Universidad Mayor de San Andrés',
                  'universidad mayor de san andrés',
                  'Universidad mayor de san Andrés',
                ],
                [
                  'Un cargo con nombre',
                  'el presidente Andrés de Santa Cruz',
                  'el Presidente Andrés de Santa Cruz',
                  'el presidente andrés de santa cruz',
                ],
                [
                  'Una fiesta',
                  'el Carnaval de Oruro',
                  'el carnaval de oruro',
                  'el Carnaval De Oruro',
                ],
                ['Un punto cardinal', 'Vivimos al norte del lago.', 'Vivimos al Norte del lago.'],
                ['Un periodo histórico', 'la Edad Media', 'la edad media', 'la Edad media'],
                [
                  'Una ley',
                  'la Ley de la Madre Tierra',
                  'la ley de la madre tierra',
                  'la Ley De La Madre Tierra',
                ],
              ],
            },
          ),
        ],
      ),
    ],
    [
      T(
        'Investigar con normas APA',
        'Tipos de investigación, texto científico, normas APA, métodos e instrumentos',
        [
          l6('apa', '📑', 'Arma la cita APA', 'linea', 'Ordena las partes.', {
            lineas: [
              {
                titulo: 'Ordena la referencia APA de un libro',
                pasos:
                  'Apellido, inicial del nombre.>(Año).>Título del libro en cursiva.>Editorial.',
              },
              {
                titulo: 'Ordena una cita textual corta',
                pasos:
                  'Abre comillas>Copia las palabras exactas del autor>Cierra comillas>(Apellido, año, página)',
              },
              {
                titulo: 'Ordena la referencia de una página web',
                pasos:
                  'Autor o institución.>(Año).>Título de la página.>Nombre del sitio.>Dirección URL',
              },
            ],
          }),
          l6(
            'instrumento',
            '📋',
            '¿Encuesta, entrevista u observación?',
            'canastas',
            'Elige el instrumento que conviene.',
            {
              pregunta: '¿Qué instrumento conviene usar?',
              grupos: {
                Encuesta:
                  'Preguntar lo mismo a 100 estudiantes con un cuestionario.|Saber cuántas familias del barrio reciclan.|Contar cuántos prefieren fútbol o vóley.',
                Entrevista:
                  'Conversar a fondo con una partera del pueblo.|Preguntarle a un exminero cómo era su trabajo.|Grabar la historia de vida de una abuela.',
                Observación:
                  'Mirar y anotar cómo cruzan la calle los peatones.|Registrar cuánto tarda en germinar el maíz.|Anotar cómo se comportan las aves de la laguna.',
              },
            },
          ),
        ],
      ),
      T('Extranjerismos y préstamos', 'Extranjerismos, préstamos lingüísticos', [
        l6(
          'castellano',
          '🌎',
          '¿Cómo se dice en castellano?',
          'parejas',
          'Palabras de otros idiomas.',
          {
            pregunta: '¿Cómo se dice «{a}» en castellano?',
            pares:
              'email=correo electrónico|delivery=entrega a domicilio|online=en línea|link=enlace|feedback=retroalimentación|selfie=autofoto|password=contraseña|look=aspecto, estilo|marketing=mercadotecnia',
          },
        ),
      ]),
    ],
    [
      T('Hablar en público', 'Textos escritos, orales y digitales, sociolingüística, oratoria', [
        l6(
          'exposicion',
          '🎤',
          'Mi exposición de un minuto',
          'reto',
          'Para hacer con la familia, en voz alta.',
          {
            pasos:
              'Elige un tema que conozcas bien.|Prepara tres ideas y escríbelas en una tarjeta.|Empieza con algo que atrape: una pregunta o un dato.|Habla un minuto mirando a tu familia, sin leer todo.|Cierra con una frase que lo resuma.',
            papa: 'Fíjese si mira a los ojos, habla claro y termina a tiempo.',
          },
        ),
        L('proposito'),
      ]),
      T('Revisar lo escrito', 'Corrección de textos, ortografía', [
        L(),
        l6('letra', '🔤', '¿Con qué letra?', 'quehacer', 'Elige la palabra bien escrita.', {
          pregunta: ESCRITA,
          casos: [
            ['La ___ del proyecto fue un éxito.', 'ejecución', 'ejecusión', 'egecución'],
            ['Hay que ___ las fuentes.', 'citar', 'sitar', 'zitar'],
            ['El ___ de la investigación es claro.', 'objetivo', 'obgetivo', 'ovjetivo'],
            ['Presentó su ___ ante el tribunal.', 'tesis', 'tésis', 'tezis'],
            ['Necesitamos una ___ clara.', 'hipótesis', 'hipotesis', 'hipótecis'],
            ['Fue una decisión ___.', 'coherente', 'cohérente', 'coerente'],
            ['El texto sigue una ___ lógica.', 'secuencia', 'secuensia', 'sequencia'],
          ],
        }),
      ]),
    ],
  ],
  mat: [
    [
      T(
        'Recta, circunferencia y parábola',
        'Ecuación de la recta, la circunferencia y la parábola',
        [
          m6(
            'ecuacion',
            '⭕',
            'Arma la ecuación',
            'grafica',
            'Mira la figura y busca su ecuación.',
            {
              casos: [
                [
                  'c 0,0,3',
                  '¿Qué ecuación tiene?',
                  'x² + y² = 9',
                  'x² + y² = 3',
                  '(x − 3)² + y² = 9',
                  'x + y = 3',
                ],
                [
                  'c 2,1,2',
                  '¿Qué ecuación tiene?',
                  '(x − 2)² + (y − 1)² = 4',
                  '(x + 2)² + (y + 1)² = 4',
                  '(x − 2)² + (y − 1)² = 2',
                  'x² + y² = 4',
                ],
                [
                  'r 2,-1',
                  '¿Qué ecuación tiene?',
                  'y = 2x − 1',
                  'y = −2x − 1',
                  'y = 2x + 1',
                  'y = x − 2',
                ],
                [
                  'q 1,0,-2',
                  '¿Qué ecuación tiene?',
                  'y = x² − 2',
                  'y = x² + 2',
                  'y = (x − 2)²',
                  'y = −x² − 2',
                ],
                [
                  'c -1,2,3',
                  '¿Qué ecuación tiene?',
                  '(x + 1)² + (y − 2)² = 9',
                  '(x − 1)² + (y + 2)² = 9',
                  '(x + 1)² + (y − 2)² = 3',
                  '(x − 1)² + (y − 2)² = 9',
                ],
                ['v 3', '¿Qué ecuación tiene?', 'x = 3', 'y = 3', 'y = 3x', 'x = −3'],
              ],
            },
          ),
        ],
      ),
    ],
    [
      T('Elipse, hipérbola y conjuntos', 'Cónicas, conjuntos y diagramas de Venn', [
        m6(
          'conica',
          '🪐',
          '¿Qué cónica es?',
          'grafica',
          'Circunferencia, elipse, parábola o hipérbola.',
          {
            casos: [
              ['e 0,0,4,2', '¿Qué cónica es?', 'Elipse', 'Circunferencia', 'Parábola', 'Hipérbola'],
              ['h 0,0,2,1', '¿Qué cónica es?', 'Hipérbola', 'Elipse', 'Parábola', 'Circunferencia'],
              ['c 0,0,3', '¿Qué cónica es?', 'Circunferencia', 'Elipse', 'Hipérbola', 'Parábola'],
              ['q 1,0,-3', '¿Qué cónica es?', 'Parábola', 'Hipérbola', 'Elipse', 'Circunferencia'],
              ['e 0,0,2,4', '¿Qué cónica es?', 'Elipse', 'Circunferencia', 'Parábola', 'Hipérbola'],
              [
                'e 0,0,4,2',
                '¿Qué ecuación tiene?',
                'x²/16 + y²/4 = 1',
                'x²/4 + y²/16 = 1',
                'x² + y² = 16',
                'x²/16 − y²/4 = 1',
              ],
            ],
          },
        ),
        m6('venn', '⭕', 'Diagrama de Venn', 'quehacer', 'Unión, intersección y diferencia.', {
          pregunta: '¿Cuál es la respuesta?',
          casos: [
            [
              'A = {1, 2, 3, 4}, B = {3, 4, 5}. ¿A ∩ B?',
              '{3, 4}',
              '{1, 2, 3, 4, 5}',
              '{1, 2}',
              '{5}',
            ],
            [
              'A = {1, 2, 3, 4}, B = {3, 4, 5}. ¿A ∪ B?',
              '{1, 2, 3, 4, 5}',
              '{3, 4}',
              '{1, 2, 5}',
              '{1, 2}',
            ],
            ['A = {1, 2, 3, 4}, B = {3, 4, 5}. ¿A − B?', '{1, 2}', '{5}', '{3, 4}', '{1, 2, 5}'],
            [
              'En un curso de 30, 18 juegan fútbol, 15 vóley y 5 los dos. ¿Cuántos juegan solo fútbol?',
              '13',
              '18',
              '23',
              '10',
            ],
            ['En ese mismo curso, ¿cuántos no juegan ninguno?', '2', '0', '5', '7'],
            [
              'A = {a, e, i, o, u}, B = {a, b, c}. ¿A ∩ B?',
              '{a}',
              '∅',
              '{b, c}',
              '{a, b, c, e, i, o, u}',
            ],
          ],
        }),
      ]),
      T('Funciones, límites, derivadas e integrales', 'Funciones, límites, derivadas, integrales', [
        m6(
          'derivada',
          '📐',
          'La pendiente en un punto',
          'grafica',
          'La derivada es la pendiente de la recta que toca la curva.',
          {
            casos: [
              [
                'q 1,0,0; r 2,-1',
                'La recta toca y = x² en x = 1. ¿Cuál es la derivada ahí?',
                '2',
                '1',
                '0',
                '−1',
              ],
              [
                'q 1,0,0; r 0,0',
                'La recta toca y = x² en x = 0. ¿Cuál es la derivada ahí?',
                '0',
                '1',
                '2',
                'No tiene',
              ],
              [
                'q 1,0,0; r -2,-1',
                'La recta toca y = x² en x = −1. ¿Cuál es la derivada ahí?',
                '−2',
                '2',
                '−1',
                '1',
              ],
              [
                'q 1,0,0; r 4,-4',
                'La recta toca y = x² en x = 2. ¿Cuál es la derivada ahí?',
                '4',
                '2',
                '8',
                '1',
              ],
              ['r 3,1', '¿Cuál es la derivada de y = 3x + 1?', '3', '1', '3x', '0'],
              [
                'q -1,0,4; r 0,4',
                'La recta toca y = −x² + 4 en su punto más alto. ¿La derivada?',
                '0',
                '4',
                '−1',
                '−2',
              ],
            ],
          },
        ),
      ]),
    ],
    [
      T(
        'Repaso para el examen de ingreso',
        'Repaso general, exámenes de institutos y universidades',
        [
          m6(
            'simulacro',
            '⏱️',
            'Simulacro de ingreso',
            'simulacro',
            'Diez preguntas de todo el colegio, con reloj, como en un examen de ingreso.',
            {
              minutos: 15,
              preguntas: [
                ['Si 3x − 7 = 11, ¿cuánto vale x?', '6', '4', '5', '3'],
                ['¿Cuánto es el 15 % de 200?', '30', '15', '20', '35'],
                ['¿Cuál es la pendiente de y = −4x + 2?', '−4', '2', '4', '−2'],
                ['(x + 2)² es igual a…', 'x² + 4x + 4', 'x² + 4', 'x² + 2x + 4', 'x² + 4x + 2'],
                ['Los catetos miden 6 y 8. ¿Cuánto mide la hipotenusa?', '10', '14', '12', '48'],
                ['log₁₀ 1000 =', '3', '100', '10', '30'],
                ['sen 30° =', '1/2', '√3/2', '1', '√2/2'],
                [
                  'Las soluciones de x² − 9 = 0 son…',
                  'x = 3 y x = −3',
                  'x = 9',
                  'Solo x = 3',
                  'x = 81',
                ],
                ['El promedio de 4, 6 y 8 es…', '6', '18', '8', '5'],
                ['¿De cuántas formas se ordenan 3 libros en un estante?', '6', '3', '9', '27'],
                ['Probabilidad de sacar un número par con un dado', '1/2', '1/3', '1/6', '2/3'],
                ['¿Qué palabra es esdrújula?', 'teléfono', 'canción', 'árbol', 'reloj'],
                [
                  '¿Cuál está bien dicha?',
                  'Hubo muchos problemas.',
                  'Hubieron muchos problemas.',
                  'Habían muchos problemas.',
                ],
                ['Sinónimo de «efímero»', 'pasajero', 'eterno', 'enorme', 'oscuro'],
                [
                  '¿Quién escribió «Raza de bronce»?',
                  'Alcides Arguedas',
                  'Nataniel Aguirre',
                  'Jaime Saenz',
                  'Óscar Cerruto',
                ],
                [
                  '«Sus ojos son dos luceros» es una…',
                  'metáfora',
                  'hipérbole',
                  'onomatopeya',
                  'personificación',
                ],
                [
                  '¿Qué conector expresa contraste?',
                  'sin embargo',
                  'además',
                  'por lo tanto',
                  'primero',
                ],
                [
                  'Un auto va a 60 km/h. ¿Cuánto recorre en 2,5 h?',
                  '150 km',
                  '120 km',
                  '24 km',
                  '62,5 km',
                ],
                ['La derivada de x² es…', '2x', 'x', '2', 'x³/3'],
                ['La fórmula del agua es…', 'H₂O', 'CO₂', 'O₂', 'NaCl'],
              ],
            },
          ),
          M(),
        ],
      ),
    ],
  ],
}

export const CARTILLA_LYM = { 1: S1, 2: S2, 3: S3, 4: S4, 5: S5, 6: S6 }
