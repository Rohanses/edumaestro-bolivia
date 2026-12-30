/**
 * Paquete CHISPA (30-12-2026), parte 1: los juegos nuevos del 1.er trimestre
 * de 5.° y 6.° de Secundaria. Formato y revisión: nuevosSec12.js.
 */
import { crear } from './armarCartillaSec.js'

const { juegos, J } = crear()
export const NUEVOS_SEC_56 = juegos

const CON = '¿Con qué va {a}?'
const INGLES = '¿Qué significa «{a}»?'
const ELIGE = 'Elige la respuesta.'

// ═══════════════════════════════ 5.° DE SECUNDARIA ═══════════════════════════
const a5 = (area) => J(5, area)

const S5 = {
  lyc: {
    0: [
      // Para revisar: obras y autores.
      a5('lyc')(
        'boom-autor',
        '📚',
        'Autores del boom',
        'quehacer',
        'El boom llevó la novela latinoamericana al mundo.',
        {
          pregunta: ELIGE,
          casos: [
            [
              '¿Quién escribió «Cien años de soledad»?',
              'Gabriel García Márquez',
              'Mario Vargas Llosa',
              'Julio Cortázar',
            ],
            ['¿Quién escribió «Rayuela»?', 'Julio Cortázar', 'Carlos Fuentes', 'Jaime Saenz'],
            [
              '¿Quién escribió «La ciudad y los perros»?',
              'Mario Vargas Llosa',
              'Gabriel García Márquez',
              'Óscar Cerruto',
            ],
            ['¿Quién escribió «Pedro Páramo»?', 'Juan Rulfo', 'Carlos Fuentes', 'Julio Cortázar'],
            ['¿Quién escribió «Felipe Delgado»?', 'Jaime Saenz', 'Juan Rulfo', 'Carlos Fuentes'],
            [
              '¿Quién escribió «Los deshabitados»?',
              'Marcelo Quiroga Santa Cruz',
              'Jaime Saenz',
              'Mario Vargas Llosa',
            ],
            [
              'El realismo mágico mezcla',
              'Lo cotidiano con lo maravilloso',
              'Solo hechos históricos',
              'Solo ciencia ficción',
            ],
            [
              'Un poema que dibuja con sus palabras la forma de lo que dice',
              'El caligrama',
              'La fábula',
              'La crónica',
            ],
            [
              'El género didáctico busca',
              'Enseñar o convencer',
              'Solo entretener con rimas',
              'Contar chistes',
            ],
          ],
        },
      ),
    ],
    1: [
      a5('lyc')(
        'cifra-letra',
        '🔢',
        '¿Letras, cifras o romanos?',
        'canastas',
        'En un texto, los números cortos van con letras; fechas, precios y horas, con cifras.',
        {
          pregunta: '¿Cómo se escribe el número?',
          grupos: {
            'Con letras':
              'Veinte estudiantes llegaron temprano.|Tengo quince años.|Somos cuatro hermanos.|Treinta días tiene noviembre.',
            'Con cifras':
              'Nació el 6 de agosto de 1825.|Cuesta Bs 12,50.|El 45 % aprobó.|Llegó a las 10:35.',
            'Con números romanos': 'El siglo XXI|Juan Pablo II|El capítulo IV',
          },
        },
      ),
    ],
  },
  mat: {
    0: [
      a5('mat')(
        'contar',
        '🎲',
        '¿De cuántas formas?',
        'quehacer',
        'Si importa el orden, permutas o variás; si no, combinas.',
        {
          pregunta: ELIGE,
          casos: [
            ['5!', '120', '25', '15'],
            ['¿De cuántas formas se sientan 3 amigos en 3 sillas?', '6', '3', '9'],
            ['¿Cuántas parejas distintas salen de 4 personas?', '6', '12', '8'],
            ['Un candado de 3 dígitos del 0 al 9: ¿cuántas claves?', '1000', '30', '720'],
            ['Elegir presidente y secretario entre 5 personas', '20', '10', '25'],
            ['Elegir 2 sabores de helado entre 6', '15', '30', '12'],
            ['0!', '1', '0', 'No existe'],
            ['¿Cuántas palabras, con o sin sentido, salen con las letras de SOL?', '6', '3', '9'],
            ['El coeficiente del término del medio de (a + b)²', '2', '1', '4'],
          ],
        },
      ),
    ],
  },
  bio: {
    0: [
      a5('bio')(
        'metab',
        '🔋',
        'La energía de la célula',
        'parejas',
        'El anabolismo construye; el catabolismo rompe y libera energía.',
        {
          pregunta: CON,
          pares:
            'la mitocondria=Hace la respiración celular y da energía|el cloroplasto=Hace la fotosíntesis|el ribosoma=Arma las proteínas|el núcleo=Guarda el ADN|el ATP=La moneda de energía de la célula|la fotosíntesis=Proceso anabólico: arma glucosa con la luz|la respiración celular=Proceso catabólico: rompe glucosa para sacar energía|una enzima=Proteína que acelera las reacciones|la fermentación=Saca energía sin oxígeno; así sube la masa del pan',
        },
      ),
    ],
  },
  fis: {
    0: [
      a5('fis')(
        'newton-caso',
        '🍎',
        '¿Qué ley de Newton es?',
        'quehacer',
        'Inercia, F = m × a, y acción y reacción.',
        {
          pregunta: ELIGE,
          casos: [
            [
              'Al frenar el micro, te vas hacia adelante',
              'Primera ley: inercia',
              'Segunda ley',
              'Tercera ley',
            ],
            [
              'Empujas la pared y sientes que te empuja',
              'Tercera ley: acción y reacción',
              'Primera ley',
              'Ley de gravitación',
            ],
            [
              'Con la misma fuerza, un carrito vacío acelera más que uno lleno',
              'Segunda ley: F = m × a',
              'Tercera ley',
              'Primera ley',
            ],
            ['F = 10 kg × 2 m/s²', '20 N', '5 N', '12 N'],
            ['30 N sobre 6 kg dan una aceleración de', '5 m/s²', '180 m/s²', '24 m/s²'],
            ['El peso de 50 kg en la Tierra (g ≈ 9,8 m/s²)', '490 N', '50 N', '5 N'],
            [
              'Un cohete sube porque los gases salen hacia abajo',
              'Tercera ley',
              'Primera ley',
              'No es una ley',
            ],
            [
              'Un libro quieto sobre la mesa',
              'Las fuerzas se equilibran',
              'No actúa ninguna fuerza',
              'Solo actúa su peso',
            ],
            ['La fuerza que se opone a que algo se deslice', 'Rozamiento', 'Normal', 'Tensión'],
          ],
        },
      ),
    ],
  },
  qui: {
    0: [
      a5('qui')('mol', '⚖️', 'Moles y gases', 'quehacer', 'Un mol son 6,02 × 10²³ partículas.', {
        pregunta: ELIGE,
        casos: [
          ['La masa molar del agua (H = 1, O = 16)', '18 g/mol', '17 g/mol', '10 g/mol'],
          ['¿Cuántos moles hay en 36 g de agua?', '2 mol', '36 mol', '0,5 mol'],
          ['El número de Avogadro', '6,02 × 10²³', '3,14 × 10⁸', '9,8'],
          ['La masa molar del CO₂ (C = 12, O = 16)', '44 g/mol', '28 g/mol', '32 g/mol'],
          [
            'Ley de Boyle: a igual temperatura el volumen baja a la mitad; la presión',
            'Se duplica',
            'Baja a la mitad',
            'No cambia',
          ],
          [
            'Ley de Charles: un globo se calienta a presión constante',
            'Su volumen aumenta',
            'Se achica',
            'No cambia',
          ],
          ['Un mol de gas en condiciones normales ocupa', '22,4 L', '1 L', '100 L'],
          [
            'El reactivo que se acaba primero',
            'Reactivo limitante',
            'Reactivo en exceso',
            'Catalizador',
          ],
          ['¿Cuántos moles hay en 4 g de H₂ (2 g/mol)?', '2 mol', '4 mol', '8 mol'],
        ],
      }),
    ],
  },
  cs: {
    0: [
      a5('cs')(
        'industrial',
        '🚂',
        'Fábricas, trenes y guerras',
        'parejas',
        'El siglo XIX cambió el trabajo y las ciudades.',
        {
          pregunta: CON,
          pares:
            'la Revolución Industrial=Máquinas y fábricas cambian el trabajo|la máquina de vapor=James Watt la mejoró y movió fábricas y trenes|Abraham Lincoln=Presidente de Estados Unidos que abolió la esclavitud|la Guerra de Secesión=Guerra civil de Estados Unidos entre norte y sur (1861-1865)|el proletariado=Obreros que venden su trabajo en las fábricas|el sindicato=Organización de trabajadores por sus derechos|el ferrocarril=Transporte que unió ciudades y puertos|el imperialismo=Potencias que dominan otros pueblos y sus recursos|Karl Marx=Criticó la explotación de los obreros',
        },
      ),
      a5('cs')(
        'norte-sur',
        '⚔️',
        '¿Norte o sur?',
        'canastas',
        'En la guerra civil de Estados Unidos se enfrentaron dos modelos de país.',
        {
          pregunta: '¿De qué bando es?',
          grupos: {
            'Norte (la Unión)':
              'Abraham Lincoln|Fábricas e industrias|Contra la esclavitud|Ganó la guerra|Ulysses S. Grant',
            'Sur (la Confederación)':
              'Grandes plantaciones de algodón|Defendía la esclavitud|Quería separarse|Robert E. Lee|Jefferson Davis',
          },
        },
      ),
    ],
  },
  cos: {
    0: [
      // Para revisar: obras de cada pensador.
      a5('cos')(
        'pensadores-bo',
        '🇧🇴',
        'Pensadores de Bolivia',
        'parejas',
        'Bolivia tiene su propia tradición de pensamiento.',
        {
          pregunta: CON,
          pares:
            'Franz Tamayo=«Creación de la pedagogía nacional»|Alcides Arguedas=«Pueblo enfermo»|Fausto Reinaga=Pensamiento indianista; «La revolución india»|Guillermo Francovich=Escribió la historia de la filosofía en Bolivia|René Zavaleta Mercado=«Lo nacional-popular en Bolivia»|Silvia Rivera Cusicanqui=Socióloga que estudia el colonialismo interno|Carlos Medinaceli=«La Chaskañawi»|Jaime Mendoza=«El macizo boliviano»|Gabriel René Moreno=Historiador y bibliógrafo cruceño',
        },
      ),
      a5('cos')(
        'logica',
        '🧠',
        '¿Qué se concluye?',
        'quehacer',
        'Una conclusión válida sale de sus premisas, no de quién la dice.',
        {
          pregunta: ELIGE,
          casos: [
            [
              'Todos los mamíferos respiran. La llama es mamífero. Entonces…',
              'La llama respira',
              'La llama vuela',
              'Todos los animales respiran',
            ],
            [
              'Si llueve, la calle se moja. Llueve. Entonces…',
              'La calle se moja',
              'No llueve',
              'La calle está seca',
            ],
            [
              'Ningún pez vuela. El surubí es un pez. Entonces…',
              'El surubí no vuela',
              'El surubí vuela',
              'Algunos peces vuelan',
            ],
            ['«Todos los bolivianos son orureños» es', 'Falsa', 'Verdadera', 'Una pregunta'],
            [
              'La negación de «Hoy es lunes»',
              'Hoy no es lunes',
              'Hoy es martes',
              'Mañana es lunes',
            ],
            [
              'En «Si estudias, apruebas», «estudias» es',
              'El antecedente',
              'El consecuente',
              'La conclusión',
            ],
            [
              'Rechazar una idea solo por quién la dice',
              'Falacia contra la persona',
              'Buen argumento',
              'Silogismo válido',
            ],
            [
              '«Todos lo hacen, así que está bien»',
              'Falacia de la mayoría',
              'Deducción válida',
              'Premisa verdadera',
            ],
          ],
        },
      ),
    ],
  },
  val: {
    0: [
      a5('val')(
        'religion',
        '🕉️',
        '¿De qué religión es?',
        'canastas',
        'Las religiones se describen y se comparan con respeto.',
        {
          pregunta: '¿A qué religión pertenece?',
          grupos: {
            Hinduismo: 'Brahma, Vishnu y Shiva|El río Ganges|La reencarnación y el karma',
            Budismo: 'Siddhartha Gautama|Las cuatro nobles verdades|La meditación',
            Judaísmo: 'La Torá|La sinagoga|Moisés',
            Islam: 'La mezquita|El ayuno de Ramadán|La peregrinación a La Meca',
          },
        },
      ),
      a5('val')(
        'convivir',
        '🤝',
        'Convivir entre creencias',
        'quehacer',
        'Se puede comparar sin despreciar.',
        {
          pregunta: ELIGE,
          casos: [
            [
              'Un compañero musulmán ayuna en Ramadán',
              'Respetarlo y no comer frente a él a propósito',
              'Obligarlo a comer',
              'Burlarte',
            ],
            [
              'Visitas un templo budista',
              'Descalzarte si lo piden y hablar bajo',
              'Tocar todo',
              'Tomar fotos con flash',
            ],
            [
              'Te preguntan si una religión es mejor que otra',
              'Todas merecen respeto; se comparan sin despreciar',
              'La mía es la única verdadera',
              'Todas son tontas',
            ],
            [
              'Un amigo judío no trabaja el sábado',
              'Respetar su día de descanso',
              'Insistirle',
              'Reírte',
            ],
            [
              'En clase comparan religiones',
              'Escuchar y preguntar con curiosidad',
              'Interrumpir para criticar',
              'Salir del aula',
            ],
            [
              'Ves un chiste que se burla de una religión',
              'No compartirlo',
              'Reenviarlo',
              'Inventar otro peor',
            ],
            [
              'Una compañera usa velo',
              'Respetarlo: es su decisión y su fe',
              'Quitárselo',
              'Pedir que la saquen',
            ],
            [
              '¿Qué enseñan muchas religiones?',
              'A respetar y ayudar a los demás',
              'A odiar a las otras',
              'Que todas son iguales en todo',
            ],
          ],
        },
      ),
    ],
  },
  ing: {
    0: [
      a5('ing')('jobs', '👷', 'Jobs', 'parejas', 'Los trabajos en inglés.', {
        pregunta: INGLES,
        pares:
          'farmer=agricultor|miner=minero|nurse=enfermera|lawyer=abogado|engineer=ingeniero|driver=chofer|cook=cocinero|firefighter=bombero|seller=vendedor|scientist=científico',
      }),
      a5('ing')(
        'what-job',
        '🔍',
        'What is the job?',
        'quehacer',
        'Lee qué hace y adivina el trabajo.',
        {
          pregunta: 'What is the job?',
          casos: [
            [
              'She works in a hospital and helps doctors.',
              'She is a nurse.',
              'She is a miner.',
              'She is a driver.',
            ],
            [
              'He grows potatoes and quinoa.',
              'He is a farmer.',
              'He is a lawyer.',
              'He is a cook.',
            ],
            [
              'He drives the minibus every day.',
              'He is a driver.',
              'He is a nurse.',
              'He is a scientist.',
            ],
            [
              'She designs bridges and roads.',
              'She is an engineer.',
              'She is a farmer.',
              'She is a seller.',
            ],
            ['He puts out fires.', 'He is a firefighter.', 'He is a cook.', 'He is a teacher.'],
            [
              'She defends people in court.',
              'She is a lawyer.',
              'She is a miner.',
              'She is a nurse.',
            ],
            [
              'He makes salteñas in a restaurant.',
              'He is a cook.',
              'He is an engineer.',
              'He is a firefighter.',
            ],
            [
              'She studies plants in a laboratory.',
              'She is a scientist.',
              'She is a driver.',
              'She is a seller.',
            ],
            [
              'He works under the ground in Potosí.',
              'He is a miner.',
              'He is a lawyer.',
              'He is a farmer.',
            ],
          ],
        },
      ),
    ],
  },
  mus: {
    0: [
      a5('mus')(
        'genero-que',
        '🎧',
        '¿Qué género es?',
        'parejas',
        'Cada género musical nació en un lugar y tiene su sonido.',
        {
          pregunta: CON,
          pares:
            'el huayño=Género andino alegre que se baila en ronda|el rock=Guitarra eléctrica, bajo y batería|el jazz=Nació en Nueva Orleans y se improvisa mucho|la cumbia=Nació en Colombia y es muy bailable|el tango=De Buenos Aires, con bandoneón|el reggae=Nació en Jamaica, con Bob Marley|la ópera=Teatro cantado con orquesta|el hip hop=Rimas habladas sobre una base rítmica|la música clásica=Orquestas y obras de Mozart o Beethoven|el bolero=Canción romántica y lenta',
        },
      ),
      a5('mus')(
        'orquesta',
        '🎻',
        'Las familias de la orquesta',
        'canastas',
        'Una orquesta sinfónica tiene cuatro familias.',
        {
          pregunta: '¿A qué familia pertenece?',
          grupos: {
            Cuerdas: 'Violín|Viola|Violonchelo|Contrabajo',
            'Viento madera': 'Flauta traversa|Clarinete|Oboe|Fagot',
            'Viento metal': 'Trompeta|Trombón|Corno francés',
            Percusión: 'Timbales|Xilófono|Triángulo',
          },
        },
      ),
    ],
  },
  art: {
    0: [
      a5('art')(
        'editorial',
        '📰',
        'Diseño editorial y vistas',
        'parejas',
        'Una página ordenada se lee mejor.',
        {
          pregunta: CON,
          pares:
            'la retícula=Cuadrícula invisible que ordena la página|el margen=Espacio en blanco alrededor del texto|la diagramación=Repartir textos e imágenes en la página|la portada=Primera página con el título y una imagen|el tríptico=Folleto doblado en tres partes|la tipografía=El tipo de letra que se usa|la proyección ortogonal=Dibujar un objeto de frente, de lado y desde arriba|la vista frontal=Cómo se ve el objeto de frente|la vista de planta=Cómo se ve el objeto desde arriba',
        },
      ),
      a5('art')(
        'diagramar',
        '🗞️',
        'Diagramar bien',
        'quehacer',
        'Márgenes, pocos tipos de letra y una retícula.',
        {
          pregunta: '¿Qué conviene?',
          casos: [
            [
              'El texto de tu revista se ve amontonado',
              'Dejar márgenes y espacio entre bloques',
              'Achicar la letra',
              'Quitar los títulos',
            ],
            [
              'Quieres que el título resalte',
              'Más grande y en negrita',
              'Del mismo tamaño que el texto',
              'Claro sobre fondo claro',
            ],
            [
              'Usas cinco tipos de letra distintos',
              'Quedarte con uno o dos',
              'Agregar más',
              'Usar solo decorativas',
            ],
            [
              'Haces un tríptico para la feria',
              'Portada atractiva y la información repartida en las caras',
              'Todo el texto en una cara',
              'Sin imágenes ni título',
            ],
            [
              'La foto se ve pixelada',
              'Usar una foto de mejor resolución',
              'Agrandarla más',
              'Dejarla así',
            ],
            [
              'Quieres que la página se vea ordenada',
              'Alinear todo a una retícula',
              'Poner las cosas al azar',
              'Girar cada texto',
            ],
            [
              'Necesitas las vistas de una caja',
              'Dibujar vista frontal, lateral y de planta',
              'Dibujar solo una perspectiva',
              'Sacarle una foto',
            ],
            [
              'Pusiste texto oscuro sobre una foto oscura',
              'Cambiar a texto claro o poner un fondo',
              'Dejarlo',
              'Usar letra más fina',
            ],
          ],
        },
      ),
    ],
  },
  ef: {
    0: [
      a5('ef')(
        'mito-verdad',
        '🧐',
        '¿Qué es verdad?',
        'parejas',
        'Muchos mitos sobre las drogas son falsos.',
        {
          pregunta: '¿Qué es verdad sobre {a}?',
          pares:
            'la cerveza=Es alcohol y también daña al deportista|el vapeador=También tiene nicotina y daña los pulmones|un doping positivo=Puede costar la suspensión del deportista|las pastillas para adelgazar sin receta=Pueden dañar el corazón|fumar «solo un poco»=Igual crea adicción|el alcohol antes de manejar=Causa accidentes graves|la marihuana «natural»=Igual afecta la memoria|un suplemento sin receta=Puede tener sustancias prohibidas|lo que más ayuda a rendir=Dormir bien, comer bien y entrenar',
        },
      ),
    ],
  },
}

// ═══════════════════════════════ 6.° DE SECUNDARIA ═══════════════════════════
const a6 = (area) => J(6, area)

const S6 = {
  lyc: {
    0: [
      a6('lyc')(
        'variacion',
        '🗣️',
        '¿Qué variación de la lengua es?',
        'canastas',
        'La lengua cambia según la región, el grupo, la situación y la época.',
        {
          pregunta: '¿Qué variación es?',
          grupos: {
            'Geográfica (de región)':
              'El voseo de Santa Cruz y Tarija|La entonación cantada del oriente|«Wawa» para decir bebé en el altiplano',
            'Social (de grupo)':
              'Un médico que habla con otro médico|La jerga de los jóvenes|El habla de quien no pudo ir a la escuela',
            'Situacional (de registro)':
              'Hablar formal en una entrevista de trabajo|Hablar relajado con los amigos|Escribir una solicitud al director',
            'Histórica (de época)':
              '«Vuestra merced» que se volvió «usted»|«Fierro» que se volvió «hierro»',
          },
        },
      ),
      a6('lyc')(
        'identidad-ling',
        '🌎',
        'Mi lengua, mi identidad',
        'quehacer',
        'Bolivia es un Estado plurinacional con muchas lenguas.',
        {
          pregunta: ELIGE,
          casos: [
            [
              'Un compañero habla castellano con acento quechua',
              'Respetarlo: es parte de su identidad',
              'Corregirlo burlándote',
              'Imitarlo para reírte',
            ],
            [
              'Tu abuela habla aymara',
              'Aprenderle palabras y valorarlo',
              'Pedirle que no lo hable',
              'Avergonzarte',
            ],
            [
              '¿Cuántos idiomas oficiales reconoce la Constitución?',
              'El castellano y 36 de las naciones indígenas',
              'Solo el castellano',
              'Tres',
            ],
            [
              'Escribes un informe para la dirección',
              'Usar el registro formal',
              'Usar jerga',
              'Usar emojis',
            ],
            [
              'En el oriente te preguntan «¿vos querés?»',
              'Es el voseo, propio de esa región',
              'Es un error',
              'Es otro idioma',
            ],
            [
              'Un turista no entiende «chango»',
              'Explicarle que es un bolivianismo para «muchacho»',
              'Burlarte',
              'Ignorarlo',
            ],
            [
              '¿Qué es un préstamo lingüístico?',
              'Una palabra tomada de otra lengua, como «wawa»',
              'Una palabra mal escrita',
              'Una sigla',
            ],
            [
              'Una abuela que habla guaraní llega a una oficina pública',
              'Atenderla en su idioma o buscar quien lo hable',
              'Negarle la atención',
              'Pedirle que vuelva otro día',
            ],
          ],
        },
      ),
    ],
    1: [
      a6('lyc')(
        'concordancia',
        '✅',
        '¿Bien o mal dicho?',
        'canastas',
        '«Haber» y «hacer» de tiempo no van en plural.',
        {
          pregunta: '¿Está bien dicho?',
          grupos: {
            'Bien dicho':
              'Hubo muchas personas.|La mayoría de los estudiantes llegó temprano.|Se venden casas.|El equipo ganó.|Hace dos años que no viene.',
            'Mal dicho':
              'Hubieron muchas personas.|Habían problemas.|Se vende casas.|Los alumnos llegó tarde.|Hacen dos años que no viene.',
          },
        },
      ),
    ],
  },
  mat: {
    0: [
      a6('mat')(
        'conicas-ec',
        '📈',
        'Lee la ecuación',
        'quehacer',
        'y = mx + b es una recta; (x − h)² + (y − k)² = r² es una circunferencia.',
        {
          pregunta: ELIGE,
          casos: [
            ['La pendiente de y = 3x + 2', '3', '2', '5'],
            [
              'La recta que pasa por (0, 1) con pendiente 2',
              'y = 2x + 1',
              'y = x + 2',
              'y = 2x − 1',
            ],
            ['El centro de x² + y² = 25', '(0, 0)', '(5, 5)', '(25, 0)'],
            ['El radio de x² + y² = 25', '5', '25', '12,5'],
            ['El centro de (x − 2)² + (y + 3)² = 16', '(2, −3)', '(−2, 3)', '(2, 3)'],
            ['La parábola y = x² abre hacia', 'Arriba', 'Abajo', 'La derecha'],
            ['El vértice de y = (x − 1)² + 4', '(1, 4)', '(−1, 4)', '(4, 1)'],
            [
              'Dos rectas son paralelas si',
              'Tienen la misma pendiente',
              'Se cortan en 90°',
              'Pasan por el origen',
            ],
            ['La pendiente entre (1, 2) y (3, 6)', '2', '4', '1/2'],
            ['La parábola y = −2x² abre hacia', 'Abajo', 'Arriba', 'La izquierda'],
          ],
        },
      ),
      a6('mat')(
        'que-conica',
        '🔍',
        '¿Qué figura dibuja?',
        'canastas',
        'Por la forma de la ecuación se sabe qué figura es.',
        {
          pregunta: '¿Qué figura es?',
          grupos: {
            Recta: 'y = 2x + 1|3x − y = 4|y = −x',
            Circunferencia: 'x² + y² = 9|(x − 1)² + y² = 4|x² + y² = 1',
            Parábola: 'y = x²|y = x² − 4x|x = y²',
            Elipse: 'x²/9 + y²/4 = 1|x²/16 + y²/25 = 1',
          },
        },
      ),
    ],
  },
  bio: {
    0: [
      a6('bio')(
        'herencia',
        '🧬',
        'Genes y herencia',
        'quehacer',
        'Cada hijo recibe un alelo del papá y otro de la mamá.',
        {
          pregunta: ELIGE,
          casos: [
            [
              'Aa × Aa: ¿qué parte muestra el rasgo recesivo?',
              '1 de cada 4',
              'La mitad',
              'Ninguno',
            ],
            ['AA × aa: los hijos son', 'Todos Aa', 'Todos aa', 'La mitad AA'],
            ['Un alelo dominante se escribe con', 'Mayúscula (A)', 'Minúscula (a)', 'Un número'],
            ['Un individuo Aa es', 'Heterocigoto', 'Homocigoto dominante', 'Homocigoto recesivo'],
            ['El conjunto de genes de una persona', 'Genotipo', 'Fenotipo', 'Cariotipo'],
            ['Lo que se ve, como el color de ojos o la estatura', 'Fenotipo', 'Genotipo', 'Alelo'],
            [
              '¿Quién descubrió las leyes de la herencia con arvejas?',
              'Gregor Mendel',
              'Charles Darwin',
              'Louis Pasteur',
            ],
            ['¿Cuántos cromosomas tiene una célula humana del cuerpo?', '46', '23', '48'],
            ['La molécula que guarda la información genética', 'ADN', 'ATP', 'Glucosa'],
          ],
        },
      ),
    ],
  },
  fis: {
    0: [
      a6('fis')(
        'electro',
        '⚡',
        'Cargas y campo',
        'parejas',
        'Cargas iguales se repelen; opuestas se atraen.',
        {
          pregunta: CON,
          pares:
            'la carga positiva=La tiene el protón|la carga negativa=La tiene el electrón|dos cargas iguales=Se repelen|dos cargas opuestas=Se atraen|el culombio (C)=Unidad de carga eléctrica|la ley de Coulomb=La fuerza crece con las cargas y baja con el cuadrado de la distancia|un conductor=Deja pasar la carga, como el cobre|un aislante=No deja pasar la carga, como el plástico|el campo eléctrico=Zona donde una carga siente una fuerza|electrizar por frotamiento=Pasar electrones al frotar un globo en el pelo',
        },
      ),
      a6('fis')(
        'coulomb',
        '🎈',
        'La fuerza entre cargas',
        'quehacer',
        'Más carga, más fuerza; más distancia, mucho menos fuerza.',
        {
          pregunta: ELIGE,
          casos: [
            ['Duplicas una de las cargas: la fuerza', 'Se duplica', 'Baja a la mitad', 'No cambia'],
            [
              'Duplicas la distancia: la fuerza',
              'Baja a la cuarta parte',
              'Se duplica',
              'Baja a la mitad',
            ],
            [
              'Frotas un globo en tu pelo y lo acercas a papelitos',
              'Los atrae',
              'Los repele',
              'No pasa nada',
            ],
            [
              'Un rayo es',
              'Una descarga eléctrica entre la nube y la tierra',
              'Luz del sol',
              'Viento fuerte',
            ],
            [
              'Para no recibir una descarga, el cable debe tener',
              'Un forro aislante',
              'El cobre a la vista',
              'Agua',
            ],
            ['Dos electrones cerca', 'Se repelen', 'Se atraen', 'Se pegan'],
            [
              'Las líneas de campo salen de',
              'Las cargas positivas',
              'Las cargas negativas',
              'Ninguna carga',
            ],
            [
              'El pararrayos sirve para',
              'Llevar el rayo a tierra sin daño',
              'Atraer la lluvia',
              'Dar luz',
            ],
            [
              'Triplicas la distancia: la fuerza',
              'Se divide entre 9',
              'Se triplica',
              'Se divide entre 3',
            ],
          ],
        },
      ),
    ],
  },
  qui: {
    0: [
      a6('qui')(
        'hidrocarburo',
        '🛢️',
        'Los hidrocarburos',
        'parejas',
        'El carbono forma cuatro enlaces: por eso hay tantos compuestos.',
        {
          pregunta: CON,
          pares:
            'el metano (CH₄)=El hidrocarburo más simple; es el gas natural|el etano (C₂H₆)=Alcano de dos carbonos|el eteno (C₂H₄)=Alqueno: tiene un doble enlace|el etino (C₂H₂)=Alquino: tiene un triple enlace|el propano (C₃H₈)=Va en las garrafas junto con el butano|el benceno=Anillo aromático de seis carbonos|el etanol=Alcohol de dos carbonos|un alcano=Hidrocarburo con solo enlaces simples|la tetravalencia=El carbono forma cuatro enlaces',
        },
      ),
      a6('qui')(
        'carbono-vida',
        '💎',
        'Orgánico o inorgánico',
        'quehacer',
        'Casi todo lo vivo está hecho de compuestos de carbono.',
        {
          pregunta: ELIGE,
          casos: [
            [
              '¿Qué compuesto es orgánico?',
              'La glucosa (C₆H₁₂O₆)',
              'La sal (NaCl)',
              'El agua (H₂O)',
            ],
            ['¿Qué es inorgánico?', 'La sal común', 'El azúcar', 'El aceite'],
            ['El petróleo y el gas natural son', 'Mezclas de hidrocarburos', 'Metales', 'Sales'],
            [
              'Un hidrocarburo tiene solo',
              'Carbono e hidrógeno',
              'Carbono y oxígeno',
              'Hidrógeno y nitrógeno',
            ],
            ['¿Cómo se llama C₄H₁₀?', 'Butano', 'Propano', 'Pentano'],
            ['Cadena de 5 carbonos con enlaces simples', 'Pentano', 'Penteno', 'Pentino'],
            ['Al quemar gas natural se produce', 'CO₂ y agua', 'Solo oxígeno', 'Sal'],
            [
              '¿Qué empresa del Estado boliviano explota los hidrocarburos?',
              'YPFB',
              'COMIBOL',
              'ENTEL',
            ],
            ['El diamante y el grafito están hechos de', 'Carbono puro', 'Silicio', 'Hierro'],
          ],
        },
      ),
    ],
  },
  cs: {
    0: [
      a6('cs')(
        'guerra',
        '🕊️',
        'La guerra y la paz',
        'parejas',
        'De la Segunda Guerra Mundial a la caída del Muro.',
        {
          pregunta: CON,
          pares:
            'Adolf Hitler=Líder nazi de Alemania|Winston Churchill=Primer ministro británico durante la guerra|1939=Alemania invade Polonia y empieza la guerra|1945=Termina la Segunda Guerra Mundial|Hiroshima=Ciudad japonesa donde cayó la primera bomba atómica|el Holocausto=El asesinato de millones de judíos por los nazis|la ONU=Organización creada en 1945 para cuidar la paz|el Muro de Berlín=Dividió Berlín de 1961 a 1989|la Guerra Fría=Tensión entre Estados Unidos y la Unión Soviética|la OTAN=Alianza militar de Estados Unidos y Europa occidental',
        },
      ),
    ],
  },
  cos: {
    0: [
      a6('cos')(
        'proyecto-com',
        '🏘️',
        'Un proyecto para mi barrio',
        'quehacer',
        'Un proyecto social empieza escuchando a la comunidad.',
        {
          pregunta: '¿Qué conviene?',
          casos: [
            [
              'En tu barrio hay mucha basura',
              'Hacer un diagnóstico y planear una campaña con los vecinos',
              'Quejarte en redes',
              'Esperar a la alcaldía',
            ],
            [
              '¿Cuál es el primer paso de un proyecto social?',
              'Diagnosticar el problema con la comunidad',
              'Pedir dinero',
              'Comprar materiales',
            ],
            [
              'Quieres saber si el proyecto funcionó',
              'Evaluar con indicadores de antes y después',
              'Preguntar solo a tus amigos',
              'No evaluar',
            ],
            [
              'La comunidad no participa',
              'Escuchar sus necesidades e invitarla a decidir',
              'Hacerlo sin ella',
              'Abandonar',
            ],
            [
              'Necesitas fondos',
              'Hacer un presupuesto y buscar apoyo',
              'Gastar sin anotar',
              'Prestarte sin plan',
            ],
            [
              'El proyecto tiene muchas tareas',
              'Repartirlas con responsables y fechas',
              'Hacerlo todo tú',
              'No repartir nada',
            ],
            [
              'El objetivo de un proyecto debe ser',
              'Claro, medible y con fecha',
              'Muy general',
              'Secreto',
            ],
            [
              'Termina el proyecto',
              'Informar los resultados a la comunidad',
              'Guardar el informe',
              'Olvidarlo',
            ],
          ],
        },
      ),
      a6('cos')(
        'ser-humano',
        '🧍',
        '¿Qué es el ser humano?',
        'parejas',
        'La antropología filosófica pregunta quiénes somos.',
        {
          pregunta: CON,
          pares:
            'el ser humano como ser social=Vive y crece con otros|el ser humano como ser racional=Piensa y razona|la libertad=Elegir y hacerse responsable de lo elegido|la dignidad=El valor que toda persona tiene por ser persona|el «vivir bien» (suma qamaña)=Vivir en armonía con la comunidad y la naturaleza|la alteridad=Reconocer al otro como distinto y valioso|Jean-Paul Sartre=«El hombre está condenado a ser libre»|René Descartes=«Pienso, luego existo»|la antropología filosófica=Pregunta qué es el ser humano',
        },
      ),
    ],
  },
  val: {
    0: [
      a6('val')(
        'etica-trabajo',
        '💼',
        '¿Es ético en el trabajo?',
        'canastas',
        'La ética profesional se ve en lo pequeño de cada día.',
        {
          pregunta: '¿Es ético?',
          grupos: {
            Ético:
              'Llegar puntual|Cumplir lo que prometes al cliente|Reconocer un error y corregirlo|Cuidar los bienes de la empresa|Guardar la información privada de los clientes',
            'No es ético':
              'Cobrar una coima para acelerar un trámite|Llevarte el material del trabajo a tu casa|Mentir en tu hoja de vida|Atender mal a alguien por su cultura|Firmar como tuyo el trabajo de un colega',
          },
        },
      ),
      // Para revisar: fechas y nombres.
      a6('val')(
        'evangelizacion',
        '⛪',
        'La evangelización en el Abya Yala',
        'parejas',
        'La colonia trajo el cristianismo; las creencias andinas se mezclaron con él.',
        {
          pregunta: CON,
          pares:
            'la evangelización=La llegada del cristianismo a América con la colonia|las misiones jesuíticas=Pueblos de Chiquitos y Moxos organizados por jesuitas|la extirpación de idolatrías=Campañas para borrar las creencias andinas|el sincretismo=La mezcla de creencias, como la Virgen y la Pachamama|la Virgen de Copacabana=Imagen tallada por Francisco Tito Yupanqui|Bartolomé de las Casas=Fraile que defendió a los indígenas|el barroco mestizo=Iglesias con sirenas, frutas y loros tallados por artistas indígenas|la expulsión de los jesuitas=Ocurrió en 1767|el Abya Yala=Nombre originario del continente americano',
        },
      ),
    ],
  },
  ing: {
    0: [
      a6('ing')(
        'environment',
        '🌳',
        'The environment',
        'parejas',
        'Palabras para cuidar el planeta en inglés.',
        {
          pregunta: INGLES,
          pares:
            'recycle=reciclar|pollution=contaminación|trash=basura|save water=ahorrar agua|plant trees=plantar árboles|climate change=cambio climático|forest fire=incendio forestal|glacier=glaciar|reuse=reutilizar|endangered animals=animales en peligro',
        },
      ),
      a6('ing')(
        'will-plans',
        '🚀',
        'Plans with will',
        'quehacer',
        'Con will se habla del futuro: I will, she will, they will.',
        {
          pregunta: 'Choose the right answer.',
          casos: [
            ['After school, I ___ study medicine.', 'will', 'am will', 'wills'],
            ['She ___ travel to Sucre next year.', 'will', 'is', 'does'],
            ['Will you go to university?', 'Yes, I will.', 'Yes, I do.', 'Yes, I am will.'],
            ['They ___ not cut the trees.', 'will', 'do', 'are'],
            [
              '«Voy a reciclar el plástico»',
              'I will recycle the plastic.',
              'I recycle yesterday the plastic.',
              'I recycling the plastic.',
            ],
            [
              '«No contaminaremos el río»',
              'We won’t pollute the river.',
              'We don’t polluted the river.',
              'We are pollute the river.',
            ],
            [
              'What will you be in ten years?',
              'I will be an engineer.',
              'I was an engineer.',
              'I am be an engineer.',
            ],
            ['«won’t» quiere decir', 'will not', 'want', 'was not'],
            ['It ___ rain tomorrow.', 'will', 'wills', 'is will'],
          ],
        },
      ),
    ],
  },
  mus: {
    0: [
      a6('mus')(
        'periodo',
        '🎹',
        '¿De qué período es?',
        'canastas',
        'Barroco, Clasicismo, Romanticismo y siglo XX.',
        {
          pregunta: '¿De qué período es?',
          grupos: {
            Barroco: 'Johann Sebastian Bach|Antonio Vivaldi|Georg Friedrich Händel',
            Clasicismo: 'Wolfgang Amadeus Mozart|Joseph Haydn',
            Romanticismo: 'Frédéric Chopin|Piotr Chaikovski|Richard Wagner',
            'Siglo XX': 'Igor Stravinski|Los Beatles|Louis Armstrong',
          },
        },
      ),
      a6('mus')(
        'obra',
        '🎼',
        'Compositores y formas',
        'parejas',
        'Cada época tiene sus formas: la sinfonía, la ópera, el concierto.',
        {
          pregunta: CON,
          pares:
            'Bach=Compositor alemán del Barroco, maestro del órgano|Vivaldi=Compuso «Las cuatro estaciones»|Mozart=Niño prodigio de Salzburgo; «La flauta mágica»|Beethoven=Compuso la Novena Sinfonía ya sordo|Chopin=Pianista polaco del Romanticismo|la sinfonía=Obra larga para orquesta en varios movimientos|la ópera=Teatro cantado con orquesta|el concierto=Obra para un solista y orquesta|el minimalismo=Música del siglo XX que repite patrones simples',
        },
      ),
    ],
  },
  art: {
    0: [
      a6('art')(
        'plano',
        '🏠',
        'Leer un plano',
        'parejas',
        'Planta, elevación y corte: tres formas de ver una casa.',
        {
          pregunta: CON,
          pares:
            'la planta=Vista desde arriba con la casa cortada a 1 m del piso|la elevación=Vista de una fachada, de frente|el corte=La casa partida para ver por dentro|la escala 1:50=1 cm del plano son 50 cm reales|la cota=Número que indica una medida en el plano|el norte=Flecha que orienta el plano|la línea gruesa=Representa los muros cortados|el arco de la puerta=Muestra hacia dónde abre|el plano de ubicación=Muestra el terreno dentro de su manzana',
        },
      ),
      a6('art')(
        'escala',
        '📐',
        'Escalas y vistas',
        'quehacer',
        'La escala dice cuántas veces se achicó lo real.',
        {
          pregunta: ELIGE,
          casos: [
            ['A escala 1:100, 3 cm del plano son', '3 m reales', '30 cm', '300 m'],
            ['A escala 1:50, una pared de 5 m mide en el plano', '10 cm', '5 cm', '50 cm'],
            [
              'Quieres mostrar la altura de las ventanas',
              'Dibujar una elevación',
              'Dibujar solo la planta',
              'Dibujar el norte',
            ],
            [
              '¿Qué va con línea más gruesa en la planta?',
              'Los muros cortados',
              'Los muebles',
              'Las cotas',
            ],
            [
              'Necesitas mostrar la escalera por dentro',
              'Hacer un corte',
              'Hacer la elevación',
              'Hacer la ubicación',
            ],
            [
              'El plano no dice hacia dónde mira la casa',
              'Agregar la flecha del norte',
              'Agregar más muebles',
              'Cambiar la escala',
            ],
            ['La medida de una habitación se indica con', 'Cotas', 'Colores', 'Sombras'],
            ['A escala 1:200, 2 cm del plano son', '4 m reales', '2 m', '40 cm'],
          ],
        },
      ),
    ],
  },
  ef: {
    0: [
      a6('ef')(
        'antidoping',
        '🏅',
        'Juego limpio',
        'parejas',
        'Ganar con tu esfuerzo es la única victoria que vale.',
        {
          pregunta: CON,
          pares:
            'la Agencia Mundial Antidopaje=Controla el doping en todo el mundo|la EPO=Hormona prohibida que sube los glóbulos rojos|los diuréticos=Prohibidos porque esconden otras sustancias|el juego limpio=Ganar con tu esfuerzo y respetando las reglas|el cigarro electrónico=También daña los pulmones del deportista|la sanción por doping=Suspensión y pérdida de medallas|la adicción=Cuando el cuerpo pide la droga y cuesta dejarla|la prevención=Informarse y elegir actividades sanas|la cafeína en exceso=Acelera el corazón y quita el sueño',
        },
      ),
    ],
  },
}

export const AGREGAR_SEC_56 = { 5: S5, 6: S6 }
