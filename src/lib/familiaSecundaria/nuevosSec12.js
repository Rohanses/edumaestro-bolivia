/**
 * Paquete CHISPA (dueño, 30-12-2026), parte 1: tres juegos o más por tema del
 * 1.er trimestre de Secundaria. Aquí los nuevos de 1.° y 2.°; cada uno se suma
 * a su tema (AGREGAR_SEC_12: grado → materia → n.° de tema → juegos).
 * Lo marcado «para revisar» (fechas, autores, culturas, danzas) debe verlo un
 * maestro en la semana de prueba antes de publicar.
 */
import { crear } from './armarCartillaSec.js'

const { juegos, J } = crear()
export const NUEVOS_SEC_12 = juegos

const CON = '¿Con qué va {a}?'
const INGLES = '¿Qué significa «{a}»?'

// ═══════════════════════════════ 1.° DE SECUNDARIA ═══════════════════════════
const a1 = (area) => J(1, area)

const S1 = {
  lyc: {
    0: [
      a1('lyc')(
        'elementos-com',
        '📡',
        'Los elementos de la comunicación',
        'parejas',
        'Toda comunicación tiene quien habla, quien escucha y un mensaje.',
        {
          pregunta: CON,
          pares:
            'el emisor=Quien envía el mensaje|el receptor=Quien recibe el mensaje|el mensaje=Lo que se comunica|el código=El idioma o las señales que los dos conocen|el canal=El medio por donde viaja: el aire, el papel, el celular|el contexto=La situación en la que se comunican|el fonema=El sonido mínimo de la lengua|el morfema=La unidad mínima con significado|el lexema=La raíz que lleva el significado de la palabra',
        },
      ),
    ],
    1: [
      a1('lyc')(
        'silabas',
        '✂️',
        '¿Cuántas sílabas?',
        'canastas',
        'Cuenta los golpes de voz de cada palabra.',
        {
          pregunta: '¿Cuántas sílabas tiene?',
          grupos: {
            'Monosílaba (1)': 'sol|pan|mar|luz|pie',
            'Bisílaba (2)': 'casa|lápiz|cóndor|llama',
            'Trisílaba (3)': 'ventana|pelota|cuaderno|charango',
            'Polisílaba (4 o más)': 'bicicleta|mariposa|computadora|teleférico',
          },
        },
      ),
    ],
  },
  mat: {
    0: [
      a1('mat')(
        'enteros-vida',
        '🌡️',
        'Enteros de todos los días',
        'quehacer',
        'Sumar un negativo es bajar; restar un negativo es subir.',
        {
          pregunta: '¿Cuál es el resultado?',
          casos: [
            ['En El Alto hacen −2 °C y la temperatura sube 7 °C', '5 °C', '9 °C', '−9 °C'],
            ['Debes Bs 15 y pagas Bs 9: ¿cómo queda tu cuenta?', '−6 (aún debes Bs 6)', '−24', '0'],
            ['Un buzo está a −12 m y sube 5 m', '−7 m', '−17 m', '7 m'],
            ['(−4) + (−6)', '−10', '10', '2'],
            ['(−8) − (−3)', '−5', '−11', '5'],
            ['(−3) × 4', '−12', '12', '−7'],
            ['(−20) ÷ (−5)', '4', '−4', '−15'],
            ['¿Cuál es mayor: −3 o −8?', '−3', '−8', 'Son iguales'],
            [
              'El ascensor está en el piso 2 y baja 5 pisos',
              'Piso −3 (sótano)',
              'Piso 7',
              'Piso −7',
            ],
          ],
        },
      ),
    ],
    1: [
      a1('mat')(
        'nombre-angulo',
        '📐',
        'Ángulos y rectas por su nombre',
        'parejas',
        'El ángulo recto mide 90°; menos es agudo, más es obtuso.',
        {
          pregunta: '¿Cómo se llama {a}?',
          pares:
            'un ángulo de 30°=Agudo|un ángulo de 90°=Recto|un ángulo de 135°=Obtuso|un ángulo de 180°=Llano|un ángulo de 360°=Completo|dos rectas que nunca se cortan=Paralelas|dos rectas que se cortan formando 90°=Perpendiculares|el punto (0, 0)=Origen|el eje horizontal=Eje x o de las abscisas|el eje vertical=Eje y o de las ordenadas',
        },
      ),
    ],
  },
  bio: {
    0: [
      a1('bio')(
        'origen-vida',
        '🌌',
        'Del Big Bang a la vida',
        'parejas',
        'El universo nació hace unos 13 800 millones de años.',
        {
          pregunta: CON,
          pares:
            'el Big Bang=La gran expansión que dio origen al universo|una galaxia=Un enorme grupo de estrellas, gas y polvo|la Vía Láctea=La galaxia donde está el sistema solar|un año luz=La distancia que recorre la luz en un año|una estrella=Esfera de gas que da luz y calor propios|un planeta=Cuerpo que gira alrededor de una estrella|la teoría de Oparin=La vida surgió de moléculas en el mar primitivo|el experimento de Miller=Formó aminoácidos con chispas eléctricas|la generación espontánea=Idea antigua: la vida sale de la basura o el barro|Louis Pasteur=Demostró que la vida solo viene de otra vida',
        },
      ),
    ],
  },
  cos: {
    0: [
      a1('cos')(
        'ramas-psico',
        '🧩',
        '¿Qué psicólogo ayuda?',
        'canastas',
        'La psicología trabaja en la escuela, la salud, el deporte y el trabajo.',
        {
          pregunta: '¿Qué rama de la psicología se ocupa?',
          grupos: {
            Educativa:
              'Un estudiante no entiende lo que lee|Buscar formas de aprender mejor en el aula',
            Clínica:
              'Una persona con mucha tristeza o ansiedad|Acompañar a alguien después de una pérdida',
            Social: 'Por qué un grupo sigue a un líder|Cómo influye la moda en los jóvenes',
            Laboral: 'Elegir al mejor trabajador para un puesto|Mejorar el ambiente en una empresa',
            Deportiva:
              'Un futbolista que se pone nervioso en los penales|Preparar la mente del equipo antes de la final',
          },
        },
      ),
      a1('cos')(
        'emociones',
        '💬',
        '¿Qué haces con lo que sientes?',
        'quehacer',
        'Las emociones no se esconden: se reconocen y se manejan.',
        {
          pregunta: '¿Qué es lo más sano?',
          casos: [
            [
              'Sacaste mala nota y estás enojado',
              'Respirar hondo y pensar qué estudiar distinto',
              'Romper el examen',
              'Culpar al profe',
            ],
            [
              'Te sientes triste varios días seguidos',
              'Contárselo a alguien de confianza',
              'Encerrarte sin hablar con nadie',
              'Hacer como si nada',
            ],
            [
              'Tienes miedo de exponer frente al curso',
              'Practicar en casa y respirar despacio',
              'Faltar ese día',
              'Leer todo sin mirar a nadie',
            ],
            [
              'Un amigo está nervioso antes de un examen',
              'Escucharlo y repasar juntos',
              'Burlarte de sus nervios',
              'Decirle que va a reprobar',
            ],
            [
              'Te dejaron fuera del grupo de WhatsApp',
              'Hablarlo con calma con alguien del grupo',
              'Insultar en otro grupo',
              'Publicar algo para vengarte',
            ],
            [
              'Estás muy cansado por dormir tarde con el celular',
              'Dejar el celular una hora antes de dormir',
              'Tomar más gaseosa',
              'Dormir en clase',
            ],
            [
              'Te equivocaste y lastimaste a un compañero',
              'Pedir disculpas y reparar el daño',
              'Negarlo',
              'Esperar que se le pase solo',
            ],
            [
              'Lograste una meta difícil',
              'Celebrar y agradecer a quien te ayudó',
              'Burlarte de los que no pudieron',
              'Dejar de esforzarte',
            ],
          ],
        },
      ),
    ],
  },
  val: {
    0: [
      // Para revisar: tradiciones de cada lugar.
      a1('val')(
        'sagrados-que',
        '⛰️',
        'Lugares y ritos sagrados',
        'parejas',
        'Cada pueblo tiene lugares y ritos para agradecer y pedir.',
        {
          pregunta: CON,
          pares:
            'el lago Titicaca=Lugar de origen de los incas según la tradición|Tiwanaku=Centro ceremonial con la Puerta del Sol|la Isla del Sol=Tiene la roca sagrada Titikala|Samaipata=Gran roca tallada, patrimonio de la humanidad|Copacabana=Santuario de la Virgen de la Candelaria|el Illimani=Achachila, montaña protectora de La Paz|la Pachamama=La Madre Tierra a la que se agradece|una apacheta=Montón de piedras que se deja en el camino como ofrenda|la ch’alla=Rito de agradecer y pedir con bebida, flores y mixtura',
        },
      ),
      a1('val')(
        'respeto-sagrado',
        '🙏',
        'Respeto a todas las creencias',
        'quehacer',
        'Respetar no es pensar igual: es no burlarse ni imponer.',
        {
          pregunta: '¿Qué es lo respetuoso?',
          casos: [
            [
              'Visitas un lugar sagrado de una comunidad',
              'Pedir permiso y seguir sus reglas',
              'Rayar las piedras con tu nombre',
              'Llevarte una piedra de recuerdo',
            ],
            [
              'Un compañero tiene otra religión que la tuya',
              'Respetarla y preguntarle con interés',
              'Burlarte de sus creencias',
              'Decirle que la tuya es la única buena',
            ],
            [
              'En la ch’alla de la casa te invitan a participar',
              'Participar con respeto o decir «gracias, solo miro»',
              'Reírte del rito',
              'Decir que es una tontería',
            ],
            [
              'Encuentras basura en una apacheta',
              'Recogerla',
              'Dejar más basura',
              'Patear las piedras',
            ],
            [
              'Entras a una iglesia durante la misa',
              'Hablar en voz baja',
              'Correr y gritar',
              'Usar el celular con sonido',
            ],
            [
              'Un turista toma fotos sin permiso en una ceremonia',
              'Explicarle que debe pedir permiso',
              'Imitarlo',
              'Cobrarle',
            ],
            [
              'Tu familia no celebra una fiesta que otros sí',
              'Respetar las dos formas',
              'Obligar a los demás a no celebrar',
              'Burlarte de quienes celebran',
            ],
            [
              'Tu abuela hace una ofrenda a la Pachamama en agosto',
              'Acompañarla y preguntarle qué significa',
              'Decirle que es cosa del pasado',
              'Ignorarla',
            ],
          ],
        },
      ),
    ],
  },
  ing: {
    0: [
      a1('ing')(
        'school-things',
        '🎒',
        'Things at school',
        'parejas',
        'Las cosas del colegio en inglés.',
        {
          pregunta: INGLES,
          pares:
            'pencil=lápiz|notebook=cuaderno|eraser=goma de borrar|ruler=regla|classroom=aula|teacher=profesor o profesora|backpack=mochila|desk=pupitre|board=pizarra|playground=patio',
        },
      ),
      a1('ing')(
        'greetings',
        '👋',
        'What do you say?',
        'quehacer',
        'Saludar, presentarse y despedirse en inglés.',
        {
          pregunta: 'What do you say?',
          casos: [
            ['It is 8 a.m. and you meet your teacher', 'Good morning!', 'Good night!', 'Goodbye!'],
            ['You meet a new classmate', 'Nice to meet you!', 'See you later!', 'Thank you!'],
            [
              'Someone asks: How are you?',
              'I’m fine, thank you.',
              'My name is Ana.',
              'I’m from Potosí.',
            ],
            ['Someone asks: What’s your name?', 'My name is Luis.', 'I’m fine.', 'Yes, please.'],
            [
              'You leave school at 6 p.m.',
              'Goodbye! See you tomorrow.',
              'Good morning!',
              'Nice to meet you!',
            ],
            [
              'Someone asks: How old are you?',
              'I’m thirteen years old.',
              'I’m from Bolivia.',
              'I’m fine.',
            ],
            [
              'Someone asks: Where are you from?',
              'I’m from Cochabamba.',
              'I’m twelve.',
              'My name is Eva.',
            ],
            ['A friend gives you a present', 'Thank you very much!', 'You’re welcome.', 'Sorry!'],
            ['You arrive late to class', 'Sorry I’m late.', 'Good night.', 'Nice to meet you.'],
          ],
        },
      ),
    ],
  },
  mus: {
    0: [
      a1('mus')(
        'como-suena',
        '🪈',
        '¿Cómo es este instrumento?',
        'parejas',
        'Los instrumentos originarios son de cuerda, viento o percusión.',
        {
          pregunta: '¿Cómo es {a}?',
          pares:
            'el charango=Cuerda; de madera o con caparazón de quirquincho|la zampoña o siku=Viento; tubos de caña de distinto largo|la quena=Viento; flauta de caña con una muesca|la tarka=Viento; flauta de madera de sonido fuerte|el pinkillo=Viento; flauta de pico de caña|la wankara=Percusión; tambor grande de cuero|el bombo=Percusión; tambor que marca el pulso|el violín chiquitano=Cuerda; lo hacen artesanos de las misiones|la tropa de sikuris=Conjunto que toca zampoñas en diálogo',
        },
      ),
      // Para revisar: región de cada ritmo.
      a1('mus')(
        'ritmo-region',
        '🗺️',
        '¿De qué región es este ritmo?',
        'canastas',
        'Cada región de Bolivia tiene su música.',
        {
          pregunta: '¿De qué región es?',
          grupos: {
            Altiplano: 'Sikuris|Tarqueada|Kantus|Pinkillada',
            Valles: 'Cueca|Bailecito|Rueda chapaca',
            'Oriente y Amazonía': 'Taquirari|Chovena|Machetero',
            Chaco: 'Chacarera chaqueña|Arete guasu',
          },
        },
      ),
    ],
  },
  art: {
    0: [
      a1('art')(
        'trazos',
        '✏️',
        'Herramientas y trazos',
        'parejas',
        'Con regla, escuadra y compás se dibuja con precisión.',
        {
          pregunta: CON,
          pares:
            'la escuadra=Traza rectas paralelas y perpendiculares|el compás=Traza circunferencias y arcos|el transportador=Mide ángulos en grados|la regla T=Guía las rectas horizontales en el tablero|la mediatriz=Recta que corta un segmento por la mitad en 90°|la bisectriz=Recta que divide un ángulo en dos iguales|un monograma=Letras iniciales entrelazadas en un solo dibujo|el rotulado=Escribir letras con forma y tamaño parejos|las líneas guía=Rectas suaves que marcan el alto de las letras',
        },
      ),
      a1('art')(
        'rotular',
        '🖋️',
        'Rotular bien',
        'quehacer',
        'Primero líneas guía suaves, después las letras.',
        {
          pregunta: '¿Qué conviene hacer?',
          casos: [
            [
              'Vas a rotular el título de tu carpeta',
              'Trazar primero líneas guía suaves',
              'Escribir directo con marcador',
              'Usar letras de distinto tamaño',
            ],
            [
              'Quieres que las letras queden del mismo alto',
              'Usar dos líneas guía paralelas',
              'Mirarlas de lejos',
              'Agrandar las últimas',
            ],
            [
              'Tu monograma lleva las letras A y M',
              'Entrelazarlas para que formen una sola figura',
              'Escribirlas separadas',
              'Escribir tu nombre completo',
            ],
            [
              'Necesitas una circunferencia perfecta',
              'Usar el compás',
              'Seguir el borde de una tapa chueca',
              'Hacerla a mano alzada',
            ],
            [
              'Debes dividir un ángulo en dos partes iguales',
              'Trazar la bisectriz con el compás',
              'Medir a ojo',
              'Trazar la mediatriz',
            ],
            [
              'Las líneas guía se ven en el trabajo final',
              'Borrarlas suavemente al terminar',
              'Remarcarlas',
              'Pintarlas de rojo',
            ],
            [
              'Necesitas una recta perpendicular a otra',
              'Usar la escuadra',
              'Usar solo el compás',
              'Doblar la hoja al azar',
            ],
            [
              'El espacio entre letras queda desparejo',
              'Dejar el mismo espacio entre cada letra',
              'Juntar todas las letras',
              'Separar solo la última',
            ],
          ],
        },
      ),
    ],
  },
  ef: {
    0: [
      a1('ef')(
        'comer-deporte',
        '🍌',
        'Comer para rendir',
        'quehacer',
        'Agua, comida casera y buen descanso: eso rinde.',
        {
          pregunta: '¿Qué es lo mejor?',
          casos: [
            [
              'Mañana tienes una carrera de 1000 m',
              'Cenar arroz o fideo con verduras y dormir bien',
              'Comer frituras',
              'No cenar',
            ],
            [
              'Terminas de entrenar y tienes mucha sed',
              'Tomar agua de a poco',
              'Tomar gaseosa helada de un trago',
              'No tomar nada',
            ],
            [
              'Entrenas a las 7 de la mañana',
              'Desayunar liviano una hora antes',
              'Comer un plato de fritanga',
              'Entrenar sin comer desde ayer',
            ],
            [
              'Quieres fortalecer tus músculos',
              'Comer proteínas: huevo, queso, carne o lentejas',
              'Comer solo dulces',
              'Saltarte el almuerzo',
            ],
            [
              'Hace calor y el partido dura una hora',
              'Llevar tu botella de agua',
              'Esperar a terminar para tomar',
              'Tomar bebida energizante',
            ],
            [
              'Te dan a elegir un refrigerio',
              'Una fruta y un pan',
              'Papas fritas de bolsa',
              'Un chupetín',
            ],
            [
              'Te duelen los músculos al día siguiente',
              'Estirar suave y descansar',
              'Entrenar el doble',
              'Correr fuerte sin calentar',
            ],
            [
              'Necesitas energía rápida antes de correr',
              'Un plátano',
              'Una gaseosa',
              'Un vaso de agua solo',
            ],
          ],
        },
      ),
    ],
  },
  tec: {
    0: [
      a1('tec')(
        'que-programa',
        '💻',
        '¿Con qué programa lo haces?',
        'canastas',
        'Cada programa sirve para algo distinto.',
        {
          pregunta: '¿Qué programa usas?',
          grupos: {
            'Procesador de texto':
              'Escribir una carta|Poner un título en negrita|Hacer un informe con imágenes',
            'Hoja de cálculo':
              'Sumar las notas del trimestre|Hacer una tabla de gastos|Sacar un promedio con una fórmula',
            Presentaciones: 'Exponer con diapositivas|Animar la entrada de una diapositiva',
            Navegador: 'Buscar información en internet|Entrar a tu correo web',
          },
        },
      ),
    ],
  },
}

// ═══════════════════════════════ 2.° DE SECUNDARIA ═══════════════════════════
const a2 = (area) => J(2, area)

const S2 = {
  lyc: {
    0: [
      a2('lyc')(
        'signo',
        '🔤',
        'El signo y la oración',
        'parejas',
        'Toda palabra tiene una forma (significante) y una idea (significado).',
        {
          pregunta: CON,
          pares:
            'el significante=La forma: los sonidos o letras de la palabra|el significado=La idea o concepto que evoca|la fonética=Estudia los sonidos al hablar|la morfología=Estudia la forma de las palabras|la sintaxis=Estudia cómo se ordenan en la oración|la semántica=Estudia el significado|el género=Categoría variable: masculino o femenino|el número=Categoría variable: singular o plural|el sujeto=De quien se dice algo en la oración|el predicado=Lo que se dice del sujeto',
        },
      ),
    ],
    1: [
      a2('lyc')(
        'lleva-tilde',
        '✍️',
        '¿Lleva tilde?',
        'quehacer',
        'Agudas con tilde si terminan en n, s o vocal; llanas, si no; esdrújulas, siempre.',
        {
          pregunta: '¿Cómo se escribe?',
          casos: [
            ['Aguda terminada en n: «cancion»', 'canción', 'cancion', 'cáncion'],
            ['Llana terminada en z: «lapiz»', 'lápiz', 'lapiz', 'lapíz'],
            ['Esdrújula: «murcielago»', 'murciélago', 'murcielágo', 'murcielago'],
            ['Aguda terminada en l: «papel»', 'papel', 'papél', 'pápel'],
            ['Llana terminada en vocal: «mesa»', 'mesa', 'mésa', 'mesá'],
            ['Esdrújula: «matematica»', 'matemática', 'matematíca', 'matematica'],
            ['Aguda terminada en vocal: «sofa»', 'sofá', 'sófa', 'sofa'],
            ['Llana terminada en l: «arbol»', 'árbol', 'arból', 'arbol'],
            ['Monosílabo: «pie»', 'pie', 'pié', 'píe'],
          ],
        },
      ),
    ],
  },
  mat: {
    0: [
      a2('mat')(
        'reales-op',
        '√',
        'Operar con números reales',
        'quehacer',
        'Una raíz, una potencia, un valor absoluto: paso a paso.',
        {
          pregunta: '¿Cuál es el resultado?',
          casos: [
            ['√16', '4', '8', '16'],
            ['√2 × √8', '4', '√10', '16'],
            ['0,25 como fracción', '1/4', '25/10', '2/5'],
            ['Racionaliza 1/√2', '√2/2', '2/√2', '1/2'],
            ['(−3)²', '9', '−9', '6'],
            ['2⁻¹', '1/2', '−2', '−1/2'],
            ['¿Qué número es irracional?', 'π', '0,5', '3/4'],
            ['|−7|', '7', '−7', '0'],
            ['El opuesto de 2/3', '−2/3', '3/2', '2/3'],
            ['√3 × √3', '3', '9', '√6'],
          ],
        },
      ),
    ],
    1: [
      a2('mat')(
        'grado-expr',
        '🔢',
        '¿De qué grado es?',
        'canastas',
        'El grado de un término es la suma de los exponentes de sus letras.',
        {
          pregunta: '¿De qué grado es?',
          grupos: {
            'Grado 0 (constante)': '8|−5',
            'Grado 1': '3x|5a + 2|x − 7',
            'Grado 2': 'x²|4ab|x² + 3x',
            'Grado 3': 'x³|2a²b|y³ − 1',
          },
        },
      ),
    ],
  },
  bio: {
    0: [
      a2('bio')(
        'aporta',
        '🥗',
        '¿Qué aporta este alimento?',
        'parejas',
        'Cada alimento aporta algo distinto: por eso se come variado.',
        {
          pregunta: '¿Qué aporta sobre todo {a}?',
          pares:
            'el huevo=Proteína animal|el arroz=Carbohidratos|la palta=Grasas saludables|la naranja=Vitamina C|la leche=Calcio|la zanahoria=Vitamina A|la lenteja=Hierro y proteína vegetal|el pan integral=Fibra|el agua=Hidratación|la sal yodada=Yodo',
        },
      ),
    ],
  },
  cs: {
    0: [
      a2('cs')(
        'incas',
        '🏔️',
        'Incas, moxos y guaraníes',
        'parejas',
        'Los pueblos de los Andes y de tierras bajas se organizaron de formas distintas.',
        {
          pregunta: CON,
          pares:
            'el Tawantinsuyo=El imperio de los cuatro suyos|el Collasuyo=El suyo del sur, donde hoy está el altiplano boliviano|el quipu=Cuerdas con nudos para llevar cuentas|la mit’a=Trabajo por turnos para el Estado|el ayni=Ayuda mutua entre familias|el Cusco=Capital del imperio inca|los moxos=Hicieron lomas y camellones en los llanos que se inundan|los guaraníes=Buscaban la «tierra sin mal»|los chasquis=Mensajeros que corrían por los caminos del inca|el Qhapaq Ñan=La red de caminos del inca',
        },
      ),
    ],
  },
  cos: {
    0: [
      a2('cos')(
        'etapa-vida',
        '🌱',
        '¿En qué etapa pasa?',
        'canastas',
        'Cada etapa de la vida trae sus cambios.',
        {
          pregunta: '¿En qué etapa de la vida pasa?',
          grupos: {
            Infancia: 'Aprende a caminar y a hablar|Juega a imitar a los adultos',
            Adolescencia:
              'Le cambian la voz y el cuerpo|Busca su propia identidad|Le importa mucho lo que piensan sus amigos',
            Adultez: 'Trabaja y forma su familia|Toma decisiones por su cuenta',
            Vejez: 'Se jubila|Comparte su experiencia con los nietos|Cuida más su salud',
          },
        },
      ),
    ],
  },
  val: {
    0: [
      a2('val')(
        'autoestima',
        '💜',
        'Cuidar tu autoestima',
        'quehacer',
        'Tu valor no depende de un comentario ni de lo que tienes.',
        {
          pregunta: '¿Qué ayuda a tu autoestima?',
          casos: [
            [
              'Te dicen que eres feo en las redes',
              'Recordar que un comentario no te define y bloquear',
              'Creerlo y aislarte',
              'Insultar de vuelta',
            ],
            [
              'Sacaste baja nota en un examen',
              'Pensar «me falta practicar» y pedir ayuda',
              'Pensar «soy tonto»',
              'Rendirte',
            ],
            [
              'Un amigo se compara con un influencer',
              'Decirle lo que tú valoras de él',
              'Darle la razón',
              'Reírte',
            ],
            [
              'Te felicitan por un dibujo',
              'Decir «gracias» y disfrutarlo',
              'Decir que está horrible',
              'Romperlo',
            ],
            [
              'Quieres probar algo nuevo y temes equivocarte',
              'Intentarlo: equivocarse también enseña',
              'No intentarlo nunca',
              'Esperar a que otro lo haga',
            ],
            [
              'Tu cuerpo cambia y no te gusta',
              'Cuidarlo y hablar con alguien de confianza',
              'Dejar de comer',
              'Esconderte de todos',
            ],
            [
              'Alguien te presiona para hacer algo que no quieres',
              'Decir «no» con firmeza',
              'Hacerlo para encajar',
              'Callarte',
            ],
            [
              'Te piden escribir tres cosas buenas tuyas',
              'Lo que sabes hacer, cómo ayudas y lo que te gusta',
              'Solo las cosas que tienes',
              'Lo que otros dicen de ti',
            ],
          ],
        },
      ),
      a2('val')(
        'trucos-publi',
        '📺',
        'Los trucos de la publicidad',
        'parejas',
        'La publicidad quiere que compres, aunque no lo necesites.',
        {
          pregunta: '¿Qué truco usa {a}?',
          pares:
            '«Edición limitada»=Te apura para que compres sin pensar|«9 de cada 10 lo recomiendan»=Usa números sin decir de dónde salen|un famoso que usa el producto=Quiere que lo compres para parecerte a él|«Lleva 2 y paga 1»=Te hace llevar más de lo que necesitas|una foto retocada=Muestra algo más lindo que el real|«¡Gratis!» con letra chica=Esconde condiciones o un pago después|música alegre y gente feliz=Junta el producto con la felicidad|una caja grande con poco adentro=Parece que llevas más|un precio de Bs 9,99=Parece mucho más barato que Bs 10',
        },
      ),
    ],
  },
  ing: {
    0: [
      a2('ing')(
        'community',
        '🧹',
        'Community and Carnival words',
        'parejas',
        'Palabras del trabajo comunitario y del carnaval.',
        {
          pregunta: INGLES,
          pares:
            'clean=limpiar|plant=plantar|help=ayudar|paint=pintar|share=compartir|dance=bailar|costume=disfraz|mask=máscara|parade=desfile|neighbor=vecino',
        },
      ),
      a2('ing')(
        'present',
        '🗣️',
        'Choose the right word',
        'quehacer',
        'Con he, she o it, el verbo suma una s.',
        {
          pregunta: 'Choose the right word.',
          casos: [
            ['I ___ in La Paz.', 'live', 'lives', 'living'],
            ['She ___ to school by bus.', 'goes', 'go', 'going'],
            ['We ___ the park every Saturday.', 'clean', 'cleans', 'cleaning'],
            ['He ___ the drum in the parade.', 'plays', 'play', 'playing'],
            ['They ___ masks for Carnival.', 'make', 'makes', 'making'],
            ['My mother ___ in a market.', 'works', 'work', 'working'],
            ['I ___ water to the plants.', 'give', 'gives', 'giving'],
            ['The children ___ in the comparsa.', 'dance', 'dances', 'dancing'],
            ['Luis ___ English on Mondays.', 'studies', 'study', 'studying'],
          ],
        },
      ),
    ],
  },
  mus: {
    0: [
      // Para revisar: fechas y nombres.
      a2('mus')(
        'himno-quien',
        '🎼',
        'Quién y cuándo',
        'parejas',
        'El Himno Nacional se estrenó en La Paz en 1845.',
        {
          pregunta: CON,
          pares:
            'José Ignacio de Sanjinés=Escribió la letra del Himno Nacional|Leopoldo Benedetto Vincenti=Compuso la música del Himno Nacional|1845=Año en que se estrenó el himno|la Plaza Murillo=Donde se estrenó el himno, en La Paz|el Barroco misional=Música de las misiones de Chiquitos y Moxos|Juan de Araujo=Maestro de capilla en La Plata (Sucre) en la colonia|Domenico Zipoli=Compositor jesuita que se tocaba en las misiones|el violín=Instrumento que los chiquitanos aprendieron a fabricar|el Festival de Música Barroca=Se hace en las misiones de Chiquitos cada dos años',
        },
      ),
      // Para revisar: época de cada cosa.
      a2('mus')(
        'epoca-musica',
        '⏳',
        '¿De qué época es?',
        'canastas',
        'La música de Bolivia cambió con cada época.',
        {
          pregunta: '¿De qué época es?',
          grupos: {
            'Antes de la colonia': 'Sikus y quenas de caña|Tambores de cuero',
            Colonia:
              'Coros en latín en las catedrales|Villancicos en las catedrales|Violines y arpas en las misiones|Órganos en las iglesias',
            República: 'El Himno Nacional de 1845|Las bandas militares',
            Hoy: 'El Festival de Música Barroca de Chiquitos|Bandas de bronce en las entradas folclóricas',
          },
        },
      ),
    ],
  },
  art: {
    0: [
      a2('art')(
        'figuras-planas',
        '🔷',
        '¿Cómo es esta figura?',
        'parejas',
        'Las figuras planas se reconocen por sus lados y ángulos.',
        {
          pregunta: '¿Cómo es un {a}?',
          pares:
            'triángulo equilátero=Tiene sus tres lados iguales|triángulo isósceles=Tiene solo dos lados iguales|triángulo escaleno=Tiene sus tres lados distintos|cuadrado=Cuatro lados iguales y cuatro ángulos rectos|rectángulo=Lados opuestos iguales y cuatro ángulos rectos|rombo=Cuatro lados iguales y ángulos que no son rectos|trapecio=Solo dos de sus lados son paralelos|pentágono=Tiene cinco lados|hexágono=Tiene seis lados|círculo=Todos sus bordes a igual distancia del centro',
        },
      ),
      a2('art')(
        'tipo-letra',
        '🅰️',
        '¿Qué familia de letra es?',
        'canastas',
        'Las letras con serifa tienen remates; las de palo seco, no.',
        {
          pregunta: '¿Qué tipo de letra es?',
          grupos: {
            'Con serifa (remates)': 'Times New Roman|Georgia|Garamond',
            'Palo seco (sin serifa)': 'Arial|Helvetica|Verdana',
            Manuscrita: 'Brush Script|Letra de caligrafía',
            Decorativa: 'Letras de un afiche de fiesta|Letras de grafiti',
          },
        },
      ),
    ],
  },
  ef: {
    0: [
      a2('ef')(
        'atletismo',
        '🏃',
        'Reglas del atletismo',
        'quehacer',
        'Cada prueba del atletismo tiene su técnica y su regla.',
        {
          pregunta: '¿Qué es lo correcto?',
          casos: [
            [
              'Vas a correr 100 m planos',
              'Salida baja, con los pies en los tacos',
              'Salir caminando',
              'Salir de espaldas',
            ],
            [
              'Corres la posta de relevos',
              'Pasar el testimonio dentro de la zona',
              'Lanzar el testimonio',
              'Pasarlo fuera de la zona',
            ],
            [
              'Haces salto largo',
              'Batir antes del borde de la tabla',
              'Pisar más allá de la tabla',
              'Saltar de costado',
            ],
            [
              'Corres 1500 m',
              'Dosificar el ritmo y acelerar al final',
              'Salir a toda velocidad',
              'Pararte a la mitad',
            ],
            [
              'Lanzas la bala',
              'Empujarla desde el cuello',
              'Tirarla como pelota de béisbol',
              'Patearla',
            ],
            [
              'Antes de cualquier prueba',
              'Calentar unos 10 minutos',
              'Estirar en frío y con fuerza',
              'Comer mucho',
            ],
            [
              'Terminas una carrera',
              'Seguir trotando suave y estirar',
              'Sentarte de golpe',
              'Acostarte en el piso frío',
            ],
            [
              'Haces salto alto estilo Fosbury',
              'Pasar la varilla de espaldas',
              'Pasar de cabeza hacia adelante',
              'Pasar caminando',
            ],
          ],
        },
      ),
    ],
  },
  tec: {
    0: [
      a2('tec')(
        'tic',
        '🖥️',
        'Palabras de las TIC',
        'parejas',
        'Conocer las palabras ayuda a usar la tecnología con cuidado.',
        {
          pregunta: CON,
          pares:
            'el hardware=Las partes físicas: teclado, pantalla, CPU|el software=Los programas que usa la computadora|un sistema operativo=El programa base: Windows, Android, Linux|la nube=Guardar archivos en servidores por internet|un antivirus=Detecta y elimina programas maliciosos|el phishing=Engaño para robar tus contraseñas|una contraseña segura=Larga, con letras, números y símbolos|la huella digital=El rastro que dejas en internet|el ciberacoso=Molestar o humillar a alguien por internet|la verificación en dos pasos=Pide un código además de la contraseña',
        },
      ),
      a2('tec')(
        'seguro-red',
        '🔐',
        '¿Qué es lo seguro?',
        'quehacer',
        'En internet, piensa antes de tocar.',
        {
          pregunta: '¿Qué es lo seguro?',
          casos: [
            [
              'Te llega «Ganaste un celular, pon tus datos»',
              'No abrir y borrarlo',
              'Poner tus datos',
              'Reenviarlo a todos',
            ],
            [
              'Un desconocido te pide fotos',
              'Bloquearlo y avisar a un adulto',
              'Mandarle una',
              'Seguir hablando',
            ],
            [
              'Usas una computadora del café internet',
              'Cerrar tu sesión al terminar',
              'Dejarla abierta',
              'Guardar la contraseña',
            ],
            [
              'Tu amigo te pide tu contraseña',
              'No compartirla',
              'Dársela',
              'Escribirla en la pizarra',
            ],
            [
              'Humillan a un compañero en un grupo',
              'No reenviar y avisar a un adulto',
              'Poner «jaja»',
              'Compartirlo',
            ],
            [
              'Vas a publicar una foto',
              'Revisar que no muestre tu casa ni tu colegio',
              'Publicarla con tu dirección',
              'Etiquetar a todos sin permiso',
            ],
            [
              'Una app pide ver todos tus contactos',
              'Negarlo si no lo necesita',
              'Aceptar todo',
              'Instalar más apps',
            ],
            ['Eliges una contraseña', 'Ch4rang0!Lluvia27', '123456', 'Tu fecha de nacimiento'],
          ],
        },
      ),
    ],
  },
}

export const AGREGAR_SEC_12 = { 1: S1, 2: S2 }
