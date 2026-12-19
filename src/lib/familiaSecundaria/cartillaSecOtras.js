/**
 * La cartilla de Secundaria: Cosmovisiones, filosofía y psicología (cos),
 * Valores, espiritualidades y religiones (val), Inglés (ing), Educación musical
 * (mus), Artes plásticas y visuales (art), Educación física (ef) y Técnica
 * tecnológica general (tec, sólo 1.° a 3.°), 1.° a 6.° (plan
 * https://claude.ai/artifact/D7oDUB8Vb11yLzRqseRXkH). Un tema por trimestre.
 *
 * Lengua originaria no va (dueño): necesita audios de hablantes. Violencia
 * sexual, noviazgo, diversidad y relaciones de pareja van como lectura en
 * familia; sus juegos sólo enseñan a pedir ayuda y a reconocer el riesgo.
 * Las religiones se describen y comparan, nunca se dice cuál es mejor.
 */
import { M, T, crear } from './armarCartillaSec.js'

const { juegos, J } = crear()
export const JUEGOS_OTRAS_SEC = juegos

const SIGUIENTE = '¿Cuál es el paso siguiente?'
const QUE_HARIAS = 'What would you do?'
const QUIERE_DECIR = 'What does «{a}» mean?'
const escucha = (pares, pregunta) => ({ lang: 'en-US', pares, pregunta })

/** Un tema por trimestre: [[titulo, sub, juegos, lectura?]] × 3. */
const tres = (...tris) => tris.map((ts) => ts.map((t) => T(...t)))

// ═══════════════════ COSMOVISIONES, FILOSOFÍA Y PSICOLOGÍA ══════════════════
const c = [null, 1, 2, 3, 4, 5, 6].map((g) => g && J(g, 'cos'))
const COS = {
  1: tres(
    [
      [
        'Qué es la psicología',
        'La psicología y sus escuelas',
        [
          c[1]('escuelas', '🧠', '¿Qué escuela es?', 'parejas', 'Las escuelas de la psicología.', {
            pregunta: '¿Qué idea central tiene {a}?',
            pares:
              'el psicoanálisis (Freud)=El inconsciente guía lo que hacemos|el conductismo (Skinner)=Aprendemos por premios y castigos|el humanismo (Maslow)=Las personas buscan crecer y realizarse|la psicología cognitiva=Estudia cómo pensamos, recordamos y aprendemos|la Gestalt=El todo es más que la suma de las partes',
          }),
        ],
      ],
    ],
    [
      [
        'Dimensiones del ser humano y la violencia',
        'Dimensiones del ser humano, tipos de violencia',
        [
          c[1](
            'pide-ayuda',
            '🤝',
            'Pide ayuda',
            'quehacer',
            'Ningún secreto que hace daño se guarda.',
            {
              pregunta: '¿Qué es lo correcto?',
              casos: [
                [
                  'Un adulto te pide guardar un secreto que te hace sentir mal',
                  'Contárselo a una persona de confianza',
                  'Guardar el secreto',
                  'Sentirte culpable y callar',
                ],
                [
                  'Un compañero recibe golpes en su casa',
                  'Avisar a un profe o a la Defensoría de la Niñez',
                  'No meterse',
                  'Burlarse',
                ],
                [
                  'Alguien te toca sin tu permiso',
                  'Decir «¡no!», alejarte y contarlo',
                  'Quedarte callado',
                  'Pensar que es tu culpa',
                ],
                [
                  'Te piden fotos íntimas por el celular',
                  'No enviar nada y avisar a un adulto',
                  'Enviar para no quedar mal',
                  'Reenviarlas',
                ],
                [
                  '¿Quién tiene la culpa de un abuso?',
                  'Siempre quien abusa, nunca la víctima',
                  'La víctima',
                  'Nadie',
                ],
              ],
            },
          ),
        ],
        'Lean juntos el texto del colegio sobre los tipos de violencia. Díganle que su cuerpo es suyo, que ningún secreto que le haga daño se guarda y que en casa siempre le van a creer. Si pasa algo: la Policía (110), la Defensoría de la Niñez y Adolescencia o el SLIM de su municipio.',
      ],
    ],
    [
      [
        'Personalidad e inteligencias',
        'Personalidad, temperamento, inteligencias múltiples',
        [
          c[1](
            'inteligencias',
            '💡',
            'Tipos de inteligencia',
            'canastas',
            'Todos somos buenos en algo.',
            {
              pregunta: '¿Qué inteligencia usa más?',
              grupos: {
                Lingüística: 'Escribir cuentos|Debatir|Aprender idiomas',
                'Lógico-matemática': 'Resolver acertijos|Programar|Calcular rápido',
                Musical: 'Tocar charango|Componer canciones',
                Corporal: 'Bailar caporales|Jugar fútbol',
                Interpersonal: 'Liderar un grupo|Ayudar a resolver peleas',
                Naturalista: 'Cuidar plantas y animales|Reconocer las aves',
              },
            },
          ),
        ],
      ],
    ],
  ),
  2: tres(
    [
      [
        'Desarrollo humano y redes sociales',
        'Etapas del desarrollo, adolescencia, redes sociales',
        [
          c[2]('etapas', '👶', 'Las etapas de la vida', 'linea', 'Ordena las etapas.', {
            lineas: [
              {
                titulo: 'Las etapas de la vida',
                pasos: 'Prenatal>Infancia>Niñez>Adolescencia>Juventud>Adultez>Vejez',
              },
            ],
          }),
          c[2]('redes', '📱', 'Las redes y yo', 'quehacer', 'Cuidarse también en internet.', {
            casos: [
              [
                'Un desconocido te escribe y quiere verte',
                'No responder, bloquear y contarle a un adulto',
                'Ir a verlo',
                'Darle tu dirección',
              ],
              [
                'Suben una foto tuya que no te gusta',
                'Pedir que la borre y reportarla',
                'Insultar a quien la subió',
                'Subir una foto suya',
              ],
              [
                'Pasas 6 horas al día en el celular',
                'Ponerte un límite y hacer otras cosas',
                'Está bien así',
                'Dormir menos para seguir',
              ],
              [
                'Te llega un reto viral peligroso',
                'No hacerlo y avisar',
                'Hacerlo para tener likes',
                'Pasarlo a otros',
              ],
              [
                'Te piden tu contraseña por mensaje',
                'No darla nunca',
                'Darla si parece oficial',
                'Darla a tu mejor amigo',
              ],
            ],
          }),
        ],
      ],
    ],
    [
      [
        'Salud afectiva y relaciones',
        'Afectividad, enamoramiento, diversidad, relaciones de riesgo',
        [
          c[2](
            'riesgo',
            '❤️',
            '¿Sano o de riesgo?',
            'canastas',
            'Cómo reconocer una relación que hace daño.',
            {
              pregunta: 'En una relación, esto es…',
              grupos: {
                Sano: 'Respeta mis amistades|Me apoya en mis metas|Si digo que no, lo acepta|Hablamos los problemas sin gritos',
                'De riesgo':
                  '«Los celos son prueba de amor»|Me revisa el celular|No me deja ver a mis amigos|Me hace sentir culpable de todo',
              },
            },
          ),
        ],
        'Lean juntos el texto del colegio sobre el enamoramiento, la diversidad y las relaciones. Conversen sin juzgar: una relación sana se basa en el respeto, la confianza y la libertad. Si ven control, celos o miedo, eso no es amor: busquen ayuda.',
      ],
    ],
    [
      [
        'Sistema nervioso y procesos psíquicos',
        'El cerebro, percepción, memoria, emociones',
        [
          c[2]('cerebro', '🧠', 'Arma el cerebro', 'dibujo', 'Cada parte con su trabajo.', {
            titulo: 'El cerebro',
            partes:
              '🤔 Pensar, planificar, decidir=Lóbulo frontal|👁️ Ver=Lóbulo occipital|👂 Oír y entender palabras=Lóbulo temporal|✋ Sentir el tacto=Lóbulo parietal|🤸 Equilibrio y coordinación=Cerebelo|❤️ Respirar y el latido del corazón=Bulbo raquídeo',
          }),
        ],
      ],
    ],
  ),
  3: tres(
    [
      [
        'Proyecto de vida',
        'Autoconocimiento, metas, proyecto de vida',
        [
          c[3]('proyecto-vida', '🎯', 'Arma tu proyecto de vida', 'linea', 'Ordena los pasos.', {
            lineas: [
              {
                titulo: 'Arma tu proyecto de vida',
                pasos:
                  'Me conozco: qué me gusta y en qué soy bueno>Sueño: qué quiero ser>Meta para este año>Pasos concretos>Plazos y revisión',
              },
              {
                titulo: 'Una meta bien escrita',
                pasos: 'Qué quiero lograr>Cómo lo voy a medir>Para cuándo>Quién me puede ayudar',
              },
            ],
          }),
        ],
      ],
    ],
    [
      [
        'Historia de la filosofía',
        'Filosofía de Oriente, de Occidente y del Abya Yala',
        [
          c[3]('filosofias', '📜', 'Filosofías en el tiempo', 'linea', 'Ordena en el tiempo.', {
            lineas: [
              {
                titulo: 'Filosofías en el tiempo',
                pasos:
                  'Los sabios de Oriente: Confucio y Buda>Los griegos: Sócrates, Platón, Aristóteles>Filosofía medieval: San Agustín>Filosofía moderna: Descartes>Pensamiento del Abya Yala hoy',
              },
            ],
          }),
        ],
      ],
    ],
    [
      [
        'Cosmovisiones de los pueblos originarios',
        'Cosmovisión andina y amazónica, símbolos',
        [
          c[3](
            'simbolos',
            '✳️',
            'Símbolos andinos y amazónicos',
            'parejas',
            'Palabras y símbolos de los pueblos.',
            {
              pregunta: '¿Qué es {a}?',
              pares:
                'la chakana=La cruz andina que une los mundos de arriba, de aquí y de abajo|la wiphala=La bandera de los pueblos andinos|la Pachamama=La Madre Tierra|el ayni=Ayuda mutua: hoy por ti, mañana por mí|el suma qamaña=El vivir bien en armonía|la apacheta=Un montón de piedras sagrado en los caminos',
            },
          ),
        ],
      ],
    ],
  ),
  4: tres(
    [
      [
        'Filosofía antigua',
        'Los presocráticos, Sócrates, Platón, Aristóteles',
        [
          c[4]('antigua', '🏛️', '¿Quién lo dijo?', 'parejas', 'Los filósofos griegos.', {
            pregunta: '¿Quién pensó {a}?',
            pares:
              '«Solo sé que no sé nada»=Sócrates|que existe un mundo de las ideas=Platón|«El ser humano es un animal político»=Aristóteles|«Todo fluye»=Heráclito|que el agua es el origen de todo=Tales de Mileto|que todo está hecho de átomos=Demócrito',
          }),
        ],
      ],
    ],
    [
      [
        'Filosofía medieval',
        'Fe y razón en la Edad Media',
        [
          c[4](
            'medieval',
            '⛪',
            'San Agustín y Santo Tomás',
            'parejas',
            'Filósofos de la Edad Media.',
            {
              pregunta: '¿Qué pensó {a}?',
              pares:
                'San Agustín=«Cree para comprender»: la fe ayuda a entender|Santo Tomás de Aquino=Fe y razón juntas: cinco vías para probar a Dios|Averroes=Filósofo árabe que explicó a Aristóteles|Guillermo de Ockham=No hay que complicar las explicaciones sin necesidad',
            },
          ),
        ],
      ],
    ],
    [
      [
        'Filosofía latinoamericana',
        'Pensadores de América y de Bolivia',
        [
          c[4]('america', '🌎', 'Pensadores de América', 'parejas', 'Filosofía desde América.', {
            pregunta: '¿Qué propuso {a}?',
            pares:
              'Rodolfo Kusch=El «estar» andino frente al «ser» europeo|Enrique Dussel=La filosofía de la liberación|Leopoldo Zea=La historia de las ideas en América|Franz Tamayo=La «Creación de la pedagogía nacional»|Paulo Freire=La pedagogía del oprimido',
          }),
        ],
      ],
    ],
  ),
  5: tres(
    [
      [
        'Pensadores bolivianos y la lógica',
        'Pensamiento boliviano, lógica, premisas y conclusiones',
        [
          c[5](
            'premisa',
            '🧩',
            '¿Premisa o conclusión?',
            'canastas',
            'Las partes de un razonamiento.',
            {
              pregunta: '¿Es premisa o conclusión?',
              grupos: {
                Premisa:
                  'Todos los paceños son bolivianos.|Juan es paceño.|Todo metal conduce la electricidad.|El cobre es un metal.',
                Conclusión:
                  'Por lo tanto, Juan es boliviano.|Entonces, el cobre conduce la electricidad.|Luego, Sócrates es mortal.',
              },
            },
          ),
        ],
      ],
    ],
    [
      [
        'Lógica moderna y lógica aymara',
        'Proposiciones, tablas de verdad, deducción e inducción, lógica trivalente aymara',
        [
          c[5](
            'razonamiento',
            '🔍',
            '¿Deducción o inducción?',
            'canastas',
            'Dos formas de razonar.',
            {
              pregunta: '¿Qué razonamiento es?',
              grupos: {
                'Deducción (de lo general a un caso)':
                  'Todos los mamíferos tienen pulmones; la llama es mamífero; la llama tiene pulmones.|Si llueve, la calle se moja; llueve; la calle se moja.',
                'Inducción (de casos a una regla)':
                  'Vi cien cisnes blancos; todos los cisnes son blancos.|Cada mañana sale el sol; mañana saldrá el sol.|Los tres perros que conozco ladran; todos los perros ladran.',
              },
            },
          ),
          c[5]('verdad', '✅', 'Tabla de verdad', 'quehacer', 'V es verdadero y F es falso.', {
            pregunta: '¿Qué valor va?',
            casos: [
              ['p = V, q = F. ¿p ∧ q (p y q)?', 'F', 'V'],
              ['p = V, q = F. ¿p ∨ q (p o q)?', 'V', 'F'],
              ['p = F. ¿¬p (no p)?', 'V', 'F'],
              ['p = V, q = F. ¿p → q?', 'F', 'V'],
              ['p = F, q = V. ¿p → q?', 'V', 'F'],
            ],
          }),
        ],
      ],
    ],
    [
      [
        'Dialéctica y conocimiento',
        'Dialéctica, teoría del conocimiento',
        [
          c[5](
            'dialectica',
            '🔄',
            'Tesis, antítesis, síntesis',
            'linea',
            'Ordena el razonamiento.',
            {
              lineas: [
                {
                  titulo: 'Tesis, antítesis y síntesis',
                  pasos:
                    'Tesis: «Hay que usar uniforme»>Antítesis: «El uniforme quita libertad»>Síntesis: «Uniforme sencillo y un día libre a la semana»',
                },
                {
                  titulo: 'Cómo conoce la ciencia',
                  pasos: 'Observar>Preguntar>Formular una hipótesis>Comprobar>Concluir',
                },
              ],
            },
          ),
        ],
      ],
    ],
  ),
  6: tres(
    [
      [
        'Proyectos sociales y antropología filosófica',
        'Proyectos sociales comunitarios, el ser humano',
        [
          c[6](
            'proyecto',
            '🏘️',
            'Arma el proyecto',
            'linea',
            'Ordena los pasos de un proyecto social.',
            {
              lineas: [
                {
                  titulo: 'Arma el proyecto social',
                  pasos:
                    'Diagnóstico: ¿qué problema hay en la comunidad?>Objetivo>Actividades>Responsables y cronograma>Presupuesto>Evaluación',
                },
              ],
            },
          ),
        ],
      ],
    ],
    [
      [
        'El ser humano, la libertad y el sentido',
        'Libertad, existencia, sentido de la vida',
        [
          c[6]('preguntas', '❔', 'Preguntas de filósofos', 'parejas', 'Frases famosas.', {
            pregunta: '¿Quién dijo {a}?',
            pares:
              '«¿Qué es el hombre?»=Immanuel Kant|«Pienso, luego existo»=René Descartes|«El hombre está condenado a ser libre»=Jean-Paul Sartre|«El hombre es la medida de todas las cosas»=Protágoras|«Conócete a ti mismo»=Sócrates (del oráculo de Delfos)',
          }),
        ],
      ],
    ],
    [
      [
        'Ética y debates actuales',
        'Ética, dilemas morales, la Controversia de Valladolid',
        [
          c[6](
            'dilema',
            '⚖️',
            'El dilema',
            'quehacer',
            'Decidir lo correcto no siempre es fácil.',
            {
              casos: [
                [
                  'Encuentras una billetera con Bs 500 y un carnet',
                  'Devolverla a su dueño',
                  'Quedarte con la plata',
                  'Botar el carnet',
                ],
                [
                  'Tu amigo te pide copiar en el examen',
                  'Ofrecerle estudiar juntos otro día',
                  'Dejarle copiar',
                  'Acusarlo en público',
                ],
                [
                  'Ves que un compañero roba en una tienda',
                  'Hablar con él y, si sigue, avisar',
                  'Ayudarlo',
                  'Grabarlo y subirlo',
                ],
                [
                  'Puedes conseguir trabajo con un certificado falso',
                  'No hacerlo: es fraude',
                  'Hacerlo, nadie se entera',
                  'Comprar dos',
                ],
                ['El cajero te da cambio de más', 'Devolverlo', 'Quedártelo', 'Gastarlo rápido'],
              ],
            },
          ),
          c[6](
            'valladolid',
            '📜',
            'La Controversia de Valladolid',
            'parejas',
            'El primer gran debate sobre los derechos de los indígenas.',
            {
              pregunta: '¿Qué defendió {a}?',
              pares:
                'Bartolomé de las Casas=Que los indígenas son libres y tienen derechos|Juan Ginés de Sepúlveda=Que la conquista era justa para «civilizar»|Francisco de Vitoria=Que todos los pueblos tienen derechos (derecho de gentes)|Antonio de Montesinos=El primer sermón contra los abusos a los indígenas (1511)',
            },
          ),
        ],
      ],
    ],
  ),
}

// ═══════════════════ VALORES, ESPIRITUALIDADES Y RELIGIONES ═════════════════
const v = [null, 1, 2, 3, 4, 5, 6].map((g) => g && J(g, 'val'))
const VAL = {
  1: tres(
    [
      [
        'Espiritualidad y lugares sagrados',
        'Espiritualidad, lugares sagrados de Bolivia',
        [
          v[1]('sagrados', '⛰️', 'Lugares sagrados de Bolivia', 'mapa', '¿Dónde está cada lugar?', {
            pregunta: '¿En qué departamento está {a}?',
            grupos: {
              'La Paz': 'Copacabana|Tiwanaku|la Isla del Sol',
              Cochabamba: 'el santuario de Urkupiña, en Quillacollo',
              Oruro: 'el Santuario del Socavón',
              'Santa Cruz': 'el santuario de Cotoca',
            },
          }),
        ],
      ],
    ],
    [
      [
        'Valores y antivalores',
        'Valores sociocomunitarios, antivalores',
        [
          v[1](
            'valores',
            '💎',
            '¿Valor o antivalor?',
            'canastas',
            'Lo que construye y lo que destruye.',
            {
              pregunta: '¿Es valor o antivalor?',
              grupos: {
                Valor: 'Honestidad|Solidaridad|Respeto|Responsabilidad|Gratitud',
                Antivalor: 'Mentira|Egoísmo|Discriminación|Pereza|Envidia',
              },
            },
          ),
        ],
      ],
    ],
    [
      [
        'Riesgos de la tecnología y violencia digital',
        'Ciberacoso, violencia digital, uso responsable',
        [
          v[1](
            'seguro',
            '🔒',
            'Seguro en internet',
            'quehacer',
            'La violencia digital también es violencia.',
            {
              casos: [
                [
                  'Te amenazan por mensaje si no envías una foto',
                  'No enviar, guardar capturas y avisar a un adulto',
                  'Enviar la foto',
                  'Borrar todo y callar',
                ],
                [
                  'Crean un grupo para burlarse de una compañera',
                  'Salir del grupo y avisar',
                  'Mandar stickers',
                  'Quedarte mirando',
                ],
                [
                  'Alguien se hace pasar por ti en redes',
                  'Reportar la cuenta y avisar a tus contactos',
                  'No hacer nada',
                  'Crear otra cuenta falsa',
                ],
                [
                  'Un amigo te pasa la contraseña de otra persona',
                  'No usarla',
                  'Entrar a mirar',
                  'Cambiarla',
                ],
                [
                  'Ves un video violento de un compañero',
                  'Reportarlo y no compartirlo',
                  'Compartirlo',
                  'Comentarlo',
                ],
              ],
            },
          ),
        ],
      ],
    ],
  ),
  2: tres(
    [
      [
        'Autoestima y consumismo',
        'Autoestima, consumismo, publicidad',
        [
          v[2](
            'necesito',
            '🛒',
            '¿Lo necesito o lo quiero?',
            'canastas',
            'No todo lo que se antoja hace falta.',
            {
              pregunta: '¿Lo necesitas o solo lo quieres?',
              grupos: {
                'Lo necesito':
                  'Útiles para el colegio|Zapatos para el invierno|Comida nutritiva|Medicinas',
                'Lo quiero (no hace falta)':
                  'El celular más nuevo|Zapatillas de marca|La tercera chompa|Un juego en línea',
              },
            },
          ),
        ],
      ],
    ],
    [
      [
        'Interculturalidad, laicidad y respeto',
        'Interculturalidad, Estado laico, respeto a los abuelos',
        [
          v[2]('distintos', '🫱🏽‍🫲🏻', 'Distintos e iguales', 'parejas', 'Palabras para convivir.', {
            pregunta: '¿Qué es {a}?',
            pares:
              'la interculturalidad=Convivir y aprender entre culturas distintas|la laicidad=El Estado no tiene religión oficial y respeta todas|la diversidad=Que haya muchas formas de ser y de vivir|la discriminación=Tratar mal a alguien por ser diferente|la reciprocidad=Dar y recibir, como en el ayni',
          }),
        ],
      ],
    ],
    [
      [
        'Sincretismo y vocación',
        'Sincretismo religioso, fiestas de Bolivia, vocación',
        [
          v[2](
            'fiestas',
            '🎊',
            'Fiestas de Bolivia y su origen',
            'parejas',
            'Fiestas donde se juntan creencias.',
            {
              pregunta: '¿Qué es {a}?',
              pares:
                'el Gran Poder=Fiesta de La Paz al Señor del Gran Poder|Urkupiña=Fiesta de Quillacollo a la Virgen de Urkupiña|el Carnaval de Oruro=Fiesta a la Virgen del Socavón|el Pujllay=Fiesta de Tarabuco que recuerda la batalla de Jumbate|la Alasita=Feria del Ekeko y los deseos en miniatura|San Roque=Fiesta de Tarija con los chunchos',
            },
          ),
        ],
      ],
    ],
  ),
  3: tres(
    [
      [
        'La chakana y el calendario agrícola',
        'La chakana, el calendario agrícola andino',
        [
          v[3]('chakana', '✳️', 'Arma la chakana', 'dibujo', 'Las partes de la cruz andina.', {
            titulo: 'La chakana',
            partes:
              '⬆️ El mundo de arriba=Alaxpacha|➖ Este mundo, donde vivimos=Akapacha|⬇️ El mundo de abajo=Manqhapacha|⭕ El centro, el equilibrio=Taypi|✳️ Los cuatro brazos=Las cuatro direcciones y estaciones',
          }),
          v[3](
            'calendario',
            '🌾',
            'El calendario agrícola',
            'linea',
            'Ordena el año agrícola andino.',
            {
              lineas: [
                {
                  titulo: 'El calendario agrícola andino',
                  pasos:
                    'Willkakuti, Año Nuevo Andino (21 de junio)>Siembra (septiembre a noviembre)>Lluvias y crecimiento (diciembre a febrero)>Anata: carnaval y primeros frutos>Cosecha (abril y mayo)',
                },
              ],
            },
          ),
        ],
      ],
    ],
    [
      [
        'Talentos y vocación',
        'Talentos, inteligencias, vocación',
        [
          v[3](
            'talentos',
            '🌟',
            'Tipos de inteligencia',
            'canastas',
            'Descubre en qué eres bueno.',
            {
              pregunta: '¿Qué inteligencia usa más?',
              grupos: {
                Lingüística: 'Escribir poemas|Hablar en público',
                'Lógico-matemática': 'Resolver problemas|Armar un robot',
                Musical: 'Tocar la quena|Reconocer ritmos',
                Corporal: 'Bailar morenada|Jugar básquet',
                Naturalista: 'Sembrar una huerta|Estudiar insectos',
              },
            },
          ),
        ],
      ],
    ],
    [
      [
        'Familia y comunicación asertiva',
        'La familia, comunicación asertiva',
        [
          v[3](
            'asertivo',
            '🗣️',
            '¿Asertivo, pasivo o agresivo?',
            'canastas',
            'Tres formas de decir las cosas.',
            {
              pregunta: '¿Cómo se está comunicando?',
              grupos: {
                Asertivo:
                  '«Me molesta que grites; hablemos con calma.»|«No puedo ir hoy, gracias por invitarme.»',
                Pasivo: '«Está bien, como tú digas…» (aunque no quiere)|Se calla y se aguanta todo',
                Agresivo: '«¡Siempre haces todo mal!»|Gritar y tirar la puerta',
              },
            },
          ),
        ],
      ],
    ],
  ),
  4: tres(
    [
      [
        'Derechos y principios de la Constitución',
        'Derechos y deberes, Código Niña, Niño y Adolescente, principios ético-morales',
        [
          v[4](
            'ama',
            '🇧🇴',
            'Ama suwa, ama llulla, ama qhilla',
            'parejas',
            'Los principios de la Constitución (Art. 8).',
            {
              pregunta: '¿Qué quiere decir {a}?',
              pares:
                'ama suwa=No seas ladrón|ama llulla=No seas mentiroso|ama qhilla=No seas flojo|suma qamaña=Vivir bien|ñandereko=Vida armoniosa|teko kavi=Vida buena|ivi maraei=Tierra sin mal|qhapaj ñan=Camino o vida noble',
            },
          ),
          v[4](
            'derecho',
            '📘',
            '¿Derecho o deber?',
            'canastas',
            'El Código Niña, Niño y Adolescente (Ley 548).',
            {
              pregunta: '¿Es un derecho o un deber?',
              grupos: {
                Derecho: 'Recibir educación|Ser escuchado|Tener salud|Vivir sin violencia',
                Deber:
                  'Respetar a los demás|Cumplir con las tareas|Cuidar el medio ambiente|Ayudar en casa',
              },
            },
          ),
        ],
      ],
    ],
    [
      [
        'Diálogo intercultural e interreligioso',
        'Mitos de la creación, diálogo entre religiones',
        [
          v[4](
            'mitos',
            '🌌',
            'Mitos de la creación',
            'parejas',
            'Cada pueblo cuenta el origen a su manera.',
            {
              pregunta: '¿De qué tradición es este relato: {a}?',
              pares:
                'Wiracocha sale del lago Titicaca y crea el sol y la luna=Andina|Tupã, el creador que habla con el trueno=Guaraní|Dios crea el mundo en seis días=Judía y cristiana|Brahma nace de una flor de loto=Hindú|Los dioses hacen al ser humano de maíz (Popol Vuh)=Maya',
            },
          ),
        ],
      ],
    ],
    [
      [
        'Religiones de Oriente',
        'Confucianismo, taoísmo, sintoísmo, budismo',
        [
          v[4](
            'oriente',
            '☯️',
            'Religiones de Oriente',
            'parejas',
            'Cada tradición con su idea principal.',
            {
              pregunta: '¿Qué enseña {a}?',
              pares:
                'el confucianismo=Respeto a los mayores y orden en la familia|el taoísmo=Vivir en armonía con el Tao, el camino natural|el sintoísmo=Los kami, espíritus de la naturaleza, en Japón|el budismo=Superar el sufrimiento con el camino del medio',
            },
          ),
        ],
      ],
    ],
  ),
  5: tres(
    [
      [
        'Hinduismo, budismo, judaísmo e islam',
        'Grandes religiones del mundo',
        [
          v[5](
            'libros',
            '📖',
            'Religiones del mundo',
            'parejas',
            'Cada religión con su libro sagrado.',
            {
              pregunta: '¿Cuál es el libro sagrado de {a}?',
              pares:
                'el islam=El Corán|el judaísmo=La Torá|el cristianismo=La Biblia|el hinduismo=Los Vedas|el budismo=El Tripitaka|el sijismo=El Gurú Granth Sahib',
            },
          ),
        ],
      ],
    ],
    [
      [
        'El cristianismo',
        'Origen y primeras comunidades cristianas',
        [
          v[5](
            'cristianismo',
            '✝️',
            'Las primeras comunidades en orden',
            'linea',
            'Ordena los hechos.',
            {
              lineas: [
                {
                  titulo: 'Las primeras comunidades en orden',
                  pasos:
                    'Vida de Jesús en Palestina>Los apóstoles predican>Persecución en Roma>Constantino permite el cristianismo (313)>Es religión oficial del Imperio romano (380)',
                },
              ],
            },
          ),
        ],
      ],
    ],
    [
      [
        'Religiosidad popular en Bolivia',
        'Advocaciones, fiestas patronales',
        [
          v[5](
            'advocaciones',
            '🕯️',
            'Advocaciones de Bolivia',
            'mapa',
            '¿Dónde se venera a cada una?',
            {
              pregunta: '¿Dónde se venera a {a}?',
              grupos: {
                'La Paz': 'la Virgen de Copacabana',
                Cochabamba: 'la Virgen de Urkupiña',
                Oruro: 'la Virgen del Socavón',
                'Santa Cruz': 'la Virgen de Cotoca',
                Tarija: 'San Roque',
                Chuquisaca: 'la Virgen de Guadalupe',
              },
            },
          ),
        ],
      ],
    ],
  ),
  6: tres(
    [
      [
        'Evangelización y ética profesional',
        'La evangelización en el Abya Yala, ética en el trabajo',
        [
          v[6](
            'trabajo',
            '💼',
            'El dilema en el trabajo',
            'quehacer',
            'La ética también se trabaja.',
            {
              casos: [
                [
                  'Eres contador y tu jefe te pide esconder una venta',
                  'Negarte: es evasión de impuestos',
                  'Hacerlo para no perder el trabajo',
                  'Hacerlo a medias',
                ],
                [
                  'Eres enfermera y llega un paciente famoso',
                  'Guardar su información en reserva',
                  'Contarlo en redes',
                  'Pedirle una foto',
                ],
                [
                  'Eres albañil y faltan fierros en la obra',
                  'Avisar al dueño: la casa puede caerse',
                  'Seguir igual',
                  'Usar menos cemento también',
                ],
                [
                  'Eres periodista y te pagan por no publicar una denuncia',
                  'Rechazar el pago y publicar con pruebas',
                  'Aceptar',
                  'Publicar otra cosa',
                ],
                [
                  'Eres profesora y un padre te ofrece plata por una nota',
                  'Rechazarlo',
                  'Aceptar',
                  'Pedir más',
                ],
              ],
            },
          ),
        ],
      ],
    ],
    [
      [
        'Orientación vocacional y proyecto de vida',
        'Vocación, carreras, proyecto de vida',
        [
          v[6]('proyecto-vida', '🎯', 'Arma tu proyecto de vida', 'linea', 'Ordena los pasos.', {
            lineas: [
              {
                titulo: 'Después del colegio',
                pasos:
                  'Me conozco: gustos y habilidades>Averiguo carreras y oficios>Visito una universidad o instituto>Elijo y me preparo para el ingreso>Reviso mi plan cada año',
              },
            ],
          }),
          v[6](
            'carreras',
            '🎓',
            '¿Qué carrera va con mis gustos?',
            'parejas',
            'Gustos y carreras.',
            {
              pregunta: 'Si te gusta {a}, ¿qué carrera va?',
              pares:
                'curar a las personas=Medicina o Enfermería|construir casas y puentes=Ingeniería Civil o Arquitectura|enseñar=Magisterio o Ciencias de la Educación|defender derechos=Derecho|cuidar la tierra y los cultivos=Agronomía|crear programas y aplicaciones=Ingeniería de Sistemas|cuidar animales=Veterinaria',
            },
          ),
        ],
      ],
    ],
    [
      [
        'Alcoholismo, drogas y otros temas sociales',
        'Prevención del alcoholismo y las drogas',
        [
          v[6]('di-que-no', '🚫', 'Di que no', 'quehacer', 'Decir que no también es valiente.', {
            casos: [
              [
                'En una fiesta te ofrecen alcohol',
                'Decir «no, gracias» y tomar otra cosa',
                'Tomar para encajar',
                'Tomar a escondidas',
              ],
              [
                'Un amigo quiere manejar después de tomar',
                'No subir y buscar otro transporte',
                'Subir igual',
                'Pedirle que vaya rápido',
              ],
              [
                'Te ofrecen una pastilla «para divertirte»',
                'Negarte y alejarte',
                'Probar una vez',
                'Guardarla',
              ],
              [
                'Un compañero bebe todos los fines de semana',
                'Hablar con él y con un adulto de confianza',
                'Burlarse',
                'Acompañarlo',
              ],
              [
                'Te dicen que fumar te hace ver mayor',
                'No hacerlo: daña los pulmones',
                'Fumar para verte grande',
                'Vender cigarros',
              ],
            ],
          }),
        ],
      ],
    ],
  ),
}

// ═══════════════════════════════════ INGLÉS ═════════════════════════════════
const i = [null, 1, 2, 3, 4, 5, 6].map((g) => g && J(g, 'ing'))
const ING = {
  1: tres(
    [
      [
        'Greetings, friends and school',
        'Saludos, amigos, el colegio',
        [
          i[1]('hello', '👋', 'Hello, Kusi', 'escucha', 'Escucha y toca lo que quiere decir.', {
            ...escucha(
              '👋 Hola=Hello|🌅 Buenos días=Good morning|🌙 Buenas noches=Good night|🙏 Gracias=Thank you|😊 ¿Cómo estás?=How are you?|🏫 Colegio=School|👫 Amigo=Friend|📚 Libro=Book',
              '¿Qué escuchaste?',
            ),
          }),
        ],
      ],
    ],
    [
      [
        'Numbers, family and clothes',
        'Números, la familia, la ropa típica',
        [
          i[1]('family', '👨‍👩‍👧', 'Family and clothes', 'parejas', 'La familia y la ropa en inglés.', {
            pregunta: QUIERE_DECIR,
            pares:
              'Mother=Madre|Father=Padre|Brother=Hermano|Sister=Hermana|Grandmother=Abuela|Shirt=Camisa|Skirt=Pollera|Hat=Sombrero|Shoes=Zapatos',
          }),
        ],
      ],
    ],
    [
      [
        'Community, routine and songs',
        'La comunidad, la rutina diaria, canciones',
        [
          i[1]('my-day', '⏰', 'My day', 'linea', 'Ordena el día.', {
            lineas: [
              {
                titulo: 'My day',
                pasos:
                  'I wake up>I have breakfast>I go to school>I have lunch>I do my homework>I go to bed',
              },
              { titulo: 'Days of the week', pasos: 'Monday>Tuesday>Wednesday>Thursday>Friday' },
            ],
          }),
        ],
      ],
    ],
  ),
  2: tres(
    [
      [
        'Carnival, school and community work',
        'El carnaval, el colegio, el trabajo comunitario',
        [
          i[2]('carnival', '🎭', 'Carnival words', 'parejas', 'Palabras del carnaval en inglés.', {
            pregunta: QUIERE_DECIR,
            pares:
              'mask=máscara|dance=danza|costume=disfraz|band=banda de música|parade=desfile|water balloon=globo de agua|teamwork=trabajo en equipo',
          }),
        ],
      ],
    ],
    [
      [
        'The weather in Bolivia and likes',
        'El clima, gustos y preferencias',
        [
          i[2]('weather', '🌦️', 'Weather today', 'escucha', 'Escucha el clima y tócalo.', {
            ...escucha(
              '☀️=sunny|🌧️=rainy|☁️=cloudy|❄️=snowy|🌬️=windy|⛈️=stormy|🥵=hot|🥶=cold',
              '¿Qué clima escuchaste?',
            ),
          }),
          i[2]('like', '👍', 'Like or don’t like?', 'canastas', '¿Le gusta o no le gusta?', {
            pregunta: '¿Le gusta o no le gusta?',
            grupos: {
              'Likes (le gusta)': 'I like soccer.|She loves music.|We enjoy dancing.',
              'Doesn’t like (no le gusta)':
                'I don’t like rain.|He hates spiders.|They don’t like homework.',
            },
          }),
        ],
      ],
    ],
    [
      [
        'Computers, emotions and sports',
        'La computadora, emociones, instrumentos y deportes',
        [
          i[2](
            'hardware',
            '💻',
            'Hardware or software?',
            'canastas',
            'Lo que se toca y lo que no.',
            {
              pregunta: 'Is it hardware or software?',
              grupos: {
                Hardware: 'keyboard|mouse|screen|printer',
                Software: 'web browser|video game|word processor|app',
              },
            },
          ),
        ],
      ],
    ],
  ),
  3: tres(
    [
      [
        'Life stories',
        'Historias de vida, el pasado del verbo to be',
        [
          i[3]('was-were', '🕰️', 'Was or were?', 'quehacer', 'El pasado de to be.', {
            pregunta: '¿Was o were?',
            casos: [
              ['I ___ born in Sucre.', 'was', 'were'],
              ['They ___ at the market.', 'were', 'was'],
              ['She ___ a teacher.', 'was', 'were'],
              ['We ___ happy.', 'were', 'was'],
              ['It ___ cold yesterday.', 'was', 'were'],
              ['You ___ late.', 'were', 'was'],
            ],
          }),
        ],
      ],
    ],
    [
      [
        'Vacations, adjectives and abilities',
        'Vacaciones, adjetivos, habilidades con can',
        [
          i[3]('trip', '🧳', 'Describe the trip', 'parejas', 'Adjetivos y habilidades.', {
            pregunta: QUIERE_DECIR,
            pares:
              'beautiful=hermoso|big=grande|small=pequeño|crowded=lleno de gente|quiet=tranquilo|I can swim=sé nadar|I can’t ride a horse=no sé montar a caballo',
          }),
        ],
      ],
    ],
    [
      [
        'My community podcast',
        'La comunidad, un podcast, have to',
        [
          i[3]('podcast', '🎙️', 'My podcast', 'reto', 'Para grabar en casa, en inglés.', {
            pasos:
              'Elige un tema: your town, your favorite food.|Escribe 5 oraciones en inglés.|Practícalas con tu familia: ellos escuchan.|Grábalas en el celular (1 minuto).|Escúchate y elige una cosa para mejorar.',
            papa: 'Fíjese si se anima a hablar en inglés aunque se equivoque.',
          }),
        ],
      ],
    ],
  ),
  4: tres(
    [
      [
        'Places in my community',
        'Lugares de la comunidad, direcciones',
        [
          i[4]('places', '🏙️', 'Where is it?', 'escucha', 'Escucha el lugar y tócalo.', {
            ...escucha(
              '🏥=hospital|🏫=school|⛪=church|🏪=store|🏦=bank|🏟️=stadium|🚌=bus stop|🌳=park',
              '¿Qué lugar escuchaste?',
            ),
          }),
        ],
      ],
    ],
    [
      [
        'My best trip in Bolivia',
        'Viajes y lugares de Bolivia',
        [
          i[4]('bolivia', '🗺️', 'Bolivia in English', 'parejas', 'Bolivia en inglés.', {
            pregunta: QUIERE_DECIR,
            pares:
              'Lake Titicaca=Lago Titicaca|the Salt Flats of Uyuni=el Salar de Uyuni|the rainforest=la selva|the mountains=las montañas|a cable car=un teleférico|a llama=una llama|a waterfall=una cascada',
          }),
        ],
      ],
    ],
    [
      [
        'At the doctor',
        'En el médico, el cuerpo y la salud',
        [
          i[4]('doctor', '🩺', 'At the doctor', 'parejas', 'En el médico, en inglés.', {
            pregunta: QUIERE_DECIR,
            pares:
              'headache=dolor de cabeza|stomachache=dolor de estómago|fever=fiebre|cough=tos|sore throat=dolor de garganta|medicine=medicina|nurse=enfermera',
          }),
        ],
      ],
    ],
  ),
  5: tres(
    [
      [
        'Jobs and heroes of Bolivia',
        'Trabajos, personajes de Bolivia',
        [
          i[5](
            'heroes',
            '🦸',
            'Who was she? Who was he?',
            'parejas',
            'Personajes de Bolivia en inglés.',
            {
              pregunta: 'Who was {a}?',
              pares:
                'Juana Azurduy=She fought for independence.|Simón Bolívar=He was the first president of Bolivia.|Adela Zamudio=She was a poet and a teacher.|Eduardo Abaroa=He defended Calama in 1879.|Bartolina Sisa=She led an Aymara rebellion.|Antonio José de Sucre=He won the battle of Ayacucho.',
            },
          ),
        ],
      ],
    ],
    [
      [
        'Tourism and typical food',
        'Lugares turísticos, comida típica',
        [
          i[5](
            'food',
            '🥟',
            'Bolivian food',
            'escucha',
            'Escucha la descripción y toca la comida.',
            {
              ...escucha(
                '🥟 Salteña=a baked pastry with meat and juice|🥜 Sopa de maní=peanut soup|🌶️ Ají=hot pepper|🍞 Marraqueta=crusty bread from La Paz|🥔 Chuño=freeze-dried potato|🍹 Api=a hot purple corn drink',
                '¿De qué comida habla?',
              ),
            },
          ),
        ],
      ],
    ],
    [
      [
        'Internet safety',
        'Seguridad en internet, ciberacoso',
        [
          i[5]('safe-online', '🛡️', 'Stay safe online', 'quehacer', 'Elige lo más seguro.', {
            pregunta: QUE_HARIAS,
            casos: [
              [
                'A stranger asks for your address online.',
                'Don’t answer and tell an adult.',
                'Send your address.',
                'Send a photo.',
              ],
              [
                'Someone posts mean comments about you.',
                'Block, report and tell someone.',
                'Post mean comments back.',
                'Keep it to yourself.',
              ],
              [
                'You get a link: «You won a phone!»',
                'Don’t click it.',
                'Click it fast.',
                'Send it to friends.',
              ],
              ['A friend wants your password.', 'Keep it secret.', 'Give it.', 'Post it.'],
              [
                'Someone shares a classmate’s private photo.',
                'Don’t share it and report it.',
                'Share it.',
                'Like it.',
              ],
            ],
          }),
        ],
      ],
    ],
  ),
  6: tres(
    [
      [
        'Plans after school and the environment',
        'Planes con will, el medio ambiente',
        [
          i[6]('will', '🔮', 'What will you do?', 'parejas', 'Planes para el futuro.', {
            pregunta: QUIERE_DECIR,
            pares:
              'I will study medicine.=Voy a estudiar medicina.|I will travel.=Voy a viajar.|I will plant trees.=Voy a plantar árboles.|I will recycle more.=Voy a reciclar más.|I won’t waste water.=No voy a desperdiciar agua.|I will start a business.=Voy a empezar un negocio.',
          }),
        ],
      ],
    ],
    [
      [
        'Conditionals',
        'Condicionales, cómo se hacen las cosas',
        [
          i[6]('would', '🤔', 'What would you do?', 'quehacer', 'Completa la oración.', {
            pregunta: '¿Cómo termina?',
            casos: [
              ['If I found a wallet, I would…', 'return it.', 'keep it.', 'throw it away.'],
              [
                'If it rained tomorrow, I would…',
                'take an umbrella.',
                'wear sunglasses.',
                'go to the beach.',
              ],
              [
                'If I were the president, I would…',
                'build more schools.',
                'close all schools.',
                'sleep all day.',
              ],
              ['If you heat ice, it…', 'melts.', 'freezes.', 'grows.'],
              [
                'If I had more time, I would…',
                'learn to play the guitar.',
                'have less time.',
                'lose it.',
              ],
            ],
          }),
        ],
      ],
    ],
    [
      [
        'Bolivian personalities and translation',
        'Personajes de Bolivia, traducción',
        [
          i[6]('translate', '🔁', 'Translate it', 'parejas', 'Frases útiles.', {
            pregunta: '¿Cómo se traduce «{a}»?',
            pares:
              'Good morning, teacher.=Buenos días, profesora.|Where is the bus stop?=¿Dónde está la parada?|I am from Bolivia.=Soy de Bolivia.|How much is it?=¿Cuánto cuesta?|Nice to meet you.=Mucho gusto.|See you tomorrow.=Nos vemos mañana.',
          }),
        ],
      ],
    ],
  ),
}

// ═══════════════════════════════ EDUCACIÓN MUSICAL ══════════════════════════
const m = [null, 1, 2, 3, 4, 5, 6].map((g) => g && J(g, 'mus'))
const canto = (titulo, pasos, papa) => ({
  pasos,
  papa: papa ?? 'Fíjese si canta afinado y sin apurarse.',
  titulo,
})
const MUS = {
  1: tres(
    [
      [
        'Música originaria e instrumentos',
        'Música originaria, familias de instrumentos',
        [
          m[1](
            'familias',
            '🪈',
            'Viento, cuerda o percusión',
            'canastas',
            'Las familias de instrumentos.',
            {
              pregunta: '¿De qué familia es?',
              grupos: {
                Viento: 'Zampoña (siku)|Quena|Tarka|Pinkillo',
                Cuerda: 'Charango|Guitarra|Violín',
                Percusión: 'Bombo|Wankara|Caja',
              },
            },
          ),
        ],
      ],
    ],
    [
      [
        'Pentagrama, notas y compás',
        'El pentagrama, las figuras musicales, el compás',
        [
          m[1]('figuras', '🎼', 'Las figuras musicales', 'parejas', 'Cuánto dura cada figura.', {
            pregunta: '¿Cuántos tiempos dura {a}?',
            pares:
              'la redonda=4 tiempos|la blanca=2 tiempos|la negra=1 tiempo|la corchea=Medio tiempo|la semicorchea=Un cuarto de tiempo',
          }),
          m[1]('ritmo', '👏', 'Repite el ritmo', 'ritmo', 'Escucha y repite con palmadas.', {
            patrones: [
              ['Negras', 'x.x.x.x.'],
              ['Con silencio', 'x.x...x.'],
              ['Corcheas', 'xxx.xxx.'],
              ['Al estilo caporal', 'x.xxx.xx'],
            ],
          }),
        ],
      ],
    ],
    [
      [
        'La voz y el coro',
        'La voz, la respiración, el coro',
        [
          m[1](
            'himno',
            '🎤',
            'Canta el himno',
            'reto',
            'Para cantar en familia.',
            canto(
              '',
              'Busquen la letra del Himno Nacional.|Lean juntos la primera estrofa en voz alta.|Respira hondo antes de cada frase.|Cántenla de pie, sin apurarse.|Grábenla y escúchenla: ¿se entienden todas las palabras?',
            ),
          ),
        ],
      ],
    ],
  ),
  2: tres(
    [
      [
        'Música de la colonia e historia del himno',
        'Música en la colonia, historia del Himno Nacional',
        [
          m[2]('historia-himno', '📜', 'La historia del himno', 'linea', 'Ordena los hechos.', {
            lineas: [
              {
                titulo: 'La historia del Himno Nacional',
                pasos:
                  'José Ignacio de Sanjinés escribe la letra>Leopoldo Benedetto Vincenti compone la música>Se estrena en La Paz (18 de noviembre de 1845)>Se canta en todo acto cívico',
              },
              {
                titulo: 'La música en la colonia',
                pasos:
                  'Llegan instrumentos europeos>Las misiones de Chiquitos forman orquestas y coros>Se fabrican violines en las misiones>Hoy hay un festival de música barroca en Chiquitos',
              },
            ],
          }),
        ],
      ],
    ],
    [
      [
        'Compás, figuras y silencios',
        'Compases simples, figuras y silencios',
        [
          m[2]('compas', '🥁', 'Cuenta el compás', 'ritmo', 'Palmada fuerte en el primer tiempo.', {
            patrones: [
              ['Dos por cuatro', 'x...x...'],
              ['Tres por cuatro', 'x.x.x.x.x.x.'],
              ['Con silencio de negra', 'x.x.x...'],
              ['Corcheas y negra', 'xxx.xxx.'],
            ],
          }),
        ],
      ],
    ],
    [
      [
        'Coro y ensambles',
        'Coro, conjuntos, lectura rítmica',
        [
          m[2]('lee-ritmo', '🎶', 'Lee el ritmo', 'ritmo', 'Ritmos de danzas de Bolivia.', {
            patrones: [
              ['Al estilo morenada', 'x..xx..x'],
              ['Al estilo huayño', 'xx.xxx.x'],
              ['Al estilo saya', 'x.xx.xx.'],
              ['Al estilo cueca', 'xx.x.xx.'],
            ],
          }),
        ],
      ],
    ],
  ),
  3: tres(
    [
      [
        'Instrumentos y conjuntos folclóricos',
        'Conjuntos folclóricos, intérpretes de Bolivia',
        [
          m[3]('interpretes', '🎸', '¿Quién es?', 'parejas', 'Músicos de Bolivia.', {
            pregunta: '¿Quién es {a}?',
            pares:
              'Ernesto Cavour=Charanguista paceño que inventó instrumentos|Los Kjarkas=Grupo de Capinota, autor de «Llorando se fue»|Savia Andina=Grupo paceño de música andina|Luzmila Carpio=Cantante potosina que canta en quechua|Gladys Moreno=La «Alondra del Oriente», cantante de taquiraris',
          }),
        ],
      ],
    ],
    [
      [
        'Cualidades del sonido y solfeo',
        'Altura, duración, intensidad y timbre',
        [
          m[3]('agudo', '🔊', '¿Agudo o grave?', 'canastas', 'La altura del sonido.', {
            pregunta: '¿Suena agudo o grave?',
            grupos: {
              Agudo: 'Un pito|El canto de un pajarito|La quena|El charango',
              Grave: 'El bombo|Un trueno|El bajo|La tuba',
            },
          }),
        ],
      ],
    ],
    [
      [
        'Instrumento y coro a dos voces',
        'Práctica instrumental, canto a dos voces',
        [
          m[3](
            'dos-voces',
            '🎵',
            'Canta a dos voces',
            'reto',
            'Para cantar en familia.',
            canto(
              '',
              'Elijan una canción que todos sepan.|Una persona canta la melodía.|La otra canta la misma canción más grave o sostiene una nota larga.|Escúchense: las dos voces deben sonar juntas sin taparse.|Cambien de voz y repitan.',
            ),
          ),
        ],
      ],
    ],
  ),
  4: tres(
    [
      [
        'Música, danza e intérpretes',
        'Danzas de Bolivia por región',
        [
          m[4]('danzas', '💃', '¿De dónde es la danza?', 'canastas', 'Las danzas de Bolivia.', {
            pregunta: '¿De qué región es?',
            grupos: {
              Altiplano: 'Morenada|Diablada|Llamerada|Kullawada',
              Valles: 'Cueca chapaca|Bailecito|Rueda chapaca',
              'Oriente (llanos)': 'Taquirari|Chovena|Carnavalito cruceño',
            },
          }),
        ],
      ],
    ],
    [
      [
        'Compás compuesto',
        'Compás de seis por ocho',
        [
          m[4]('seis-ocho', '🎼', 'Seis por ocho', 'ritmo', 'Cuenta 1-2-3, 4-5-6.', {
            patrones: [
              ['Seis por ocho: 1-2-3, 4-5-6', 'x..x..'],
              ['Acento en 1 y en 4', 'xx.xx.'],
              ['Al estilo cueca', 'x.xx.x'],
              ['Tres y tres', 'xxxxxx..'],
            ],
          }),
        ],
      ],
    ],
    [
      [
        'Contaminación acústica',
        'El ruido y la salud',
        [
          m[4](
            'ruido',
            '🔇',
            '¿Sano o dañino?',
            'canastas',
            'Cuánto ruido hacen los sonidos del día.',
            {
              pregunta: '¿Es sano o dañino para el oído?',
              grupos: {
                'Sano (menos de 70 dB)':
                  'Una conversación tranquila|Pájaros en el campo|Música bajita',
                'Dañino (más de 85 dB)':
                  'Bocinas en el tráfico|Audífonos al máximo|Petardos|Una discoteca',
              },
            },
          ),
        ],
      ],
    ],
  ),
  5: tres(
    [
      [
        'Géneros e instrumentos',
        'Géneros musicales de Bolivia y del mundo',
        [
          m[5]('generos', '🎧', '¿Qué género es?', 'canastas', 'Géneros de aquí y de allá.', {
            pregunta: '¿De qué tipo de música es?',
            grupos: {
              Andina: 'Morenada|Huayño',
              Oriental: 'Taquirari|Chovena',
              'Popular del mundo': 'Rock|Jazz|Salsa',
              Clásica: 'Sinfonía|Ópera',
            },
          }),
        ],
      ],
    ],
    [
      [
        'Armaduras y lectura rítmica',
        'Armaduras de clave, lectura rítmica',
        [
          m[5]('lectura', '📖', 'Lee el ritmo', 'ritmo', 'Lectura rítmica a primera vista.', {
            patrones: [
              ['Lectura 1', 'x.x.xx..'],
              ['Lectura 2', 'xx.xx.x.'],
              ['Lectura 3', 'x..xx.x.'],
              ['Lectura 4', 'xxxx.x.x'],
            ],
          }),
        ],
      ],
    ],
    [
      [
        'El himno y la música en la computadora',
        'Interpretación del himno, música digital',
        [
          m[5]('compon', '🎹', 'Compón un ritmo', 'reto', 'Inventa tu propio ritmo.', {
            pasos:
              'Elige un pulso: da palmadas suaves y parejas.|Inventa un ritmo de 8 golpes con palmas y silencios.|Escríbelo con x (palmada) y . (silencio), por ejemplo x.xx.x..|Enséñaselo a tu familia y tóquenlo juntos.|Grábenlo en el celular y pónganle un nombre.',
            papa: 'Fíjese si mantiene el pulso parejo de principio a fin.',
          }),
        ],
      ],
    ],
  ),
  6: tres(
    [
      [
        'Historia de la música universal',
        'Barroco, clasicismo, romanticismo, siglo XX',
        [
          m[6]('historia', '🎻', 'Del barroco al rock', 'linea', 'Ordena en el tiempo.', {
            lineas: [
              {
                titulo: 'Del barroco al rock',
                pasos:
                  'Barroco (Bach)>Clasicismo (Mozart)>Romanticismo (Chopin)>Jazz (inicios del siglo XX)>Rock (desde 1950)',
              },
            ],
          }),
        ],
      ],
    ],
    [
      [
        'Intervalos y acordes',
        'Intervalos, acordes mayores y menores',
        [
          m[6]('acordes', '🎹', '¿Mayor o menor?', 'canastas', 'Cómo suena cada acorde.', {
            pregunta: '¿Es un acorde mayor o menor?',
            grupos: {
              'Mayor (alegre, brillante)':
                'Do mayor: do-mi-sol|Sol mayor: sol-si-re|Fa mayor: fa-la-do',
              'Menor (triste, oscuro)': 'La menor: la-do-mi|Re menor: re-fa-la|Mi menor: mi-sol-si',
            },
          }),
        ],
      ],
    ],
    [
      [
        'Coro a cuatro voces',
        'Canto coral, el canon',
        [
          m[6](
            'canon',
            '👥',
            'Canon a cuatro voces',
            'reto',
            'Para cantar en familia.',
            canto(
              '',
              'Aprendan una canción corta que se pueda cantar en canon.|Divídanse en hasta cuatro grupos o personas.|El primero empieza; el segundo entra cuando el primero termina la primera frase.|Lo mismo el tercero y el cuarto.|Terminen juntos y escuchen cómo se mezclan las voces.',
            ),
          ),
        ],
      ],
    ],
  ),
}

// ═════════════════════════ ARTES PLÁSTICAS Y VISUALES ═══════════════════════
const a = [null, 1, 2, 3, 4, 5, 6].map((g) => g && J(g, 'art'))
const ART = {
  1: tres(
    [
      [
        'Monogramas, rotulado y geometría',
        'Monogramas, rotulado, trazos geométricos',
        [
          a[1](
            'monograma',
            '🔤',
            'Arma tu monograma',
            'pinta',
            'Pinta con el dedo sobre la guía.',
            {
              lienzos: [
                ['Decora la letra A, como un monograma', 'A'],
                ['Rotula: una línea recta y pareja', 'linea'],
                ['Repasa la espiral sin salirte', 'espiral'],
                ['Decora la letra B con tu propio estilo', 'B'],
              ],
            },
          ),
        ],
      ],
    ],
    [
      [
        'Diseño gráfico y teoría del color',
        'Diseño gráfico, el círculo cromático',
        [
          a[1]('circulo', '🎨', 'El círculo cromático', 'dibujo', 'Mezclas y colores.', {
            titulo: 'El círculo cromático',
            partes:
              '🔴🟡 Rojo con amarillo da=Naranja|🟡🔵 Amarillo con azul da=Verde|🔵🔴 Azul con rojo da=Violeta|🔥 Primario cálido=Rojo|🧊 Primario frío=Azul|⚪ Se suma para aclarar=Blanco',
          }),
        ],
      ],
    ],
    [
      [
        'Arte rupestre de Bolivia y modelado',
        'Arte rupestre, modelado en arcilla',
        [
          a[1](
            'rupestre',
            '🦙',
            'Copia el arte rupestre',
            'pinta',
            'Como en las rocas de Bolivia.',
            {
              lienzos: [
                ['Copia una llama como en el arte rupestre', '🦙'],
                ['Un sol de las pinturas antiguas', '☀️'],
                ['Una mano, como en las cuevas', '✋'],
                ['Un cóndor con líneas simples', 'zigzag'],
              ],
            },
          ),
          a[1]('arcilla', '🏺', 'Tu figura en arcilla', 'reto', 'Para hacer en casa.', {
            pasos:
              'Consigue arcilla o masa de sal (harina, sal y agua).|Amasa hasta que no se pegue en las manos.|Modela una figura: un animal o una vasija.|Decórala con líneas hechas con un palito.|Déjala secar dos días y píntala.',
            papa: 'Pídale que le cuente qué figura hizo y de dónde sacó la idea.',
          }),
        ],
      ],
    ],
  ),
  2: tres(
    [
      [
        'Figuras planas y tipografía',
        'Figuras planas, tipografía',
        [
          a[2]('tipografia', '🅰️', '¿Qué letra es?', 'parejas', 'Cada tipografía con su uso.', {
            pregunta: '¿Para qué sirve {a}?',
            pares:
              'una letra con serifa (como Times)=Textos largos impresos, como libros|una letra sin serifa (como Arial)=Pantallas y letreros claros|una letra manuscrita=Invitaciones y tarjetas|una letra gruesa (negrita)=Títulos que llaman la atención|una letra decorativa=Logotipos y carteles de fiesta',
          }),
        ],
      ],
    ],
    [
      [
        'Claroscuro y bodegón',
        'Luz y sombra, el bodegón',
        [
          a[2]('claroscuro', '🌗', 'Del claro al oscuro', 'pinta', 'Luz y sombra.', {
            lienzos: [
              ['Pinta una esfera: claro donde da la luz, oscuro al otro lado', '⚪'],
              ['Un bodegón: una manzana con su sombra', '🍎'],
              ['Una franja que se va oscureciendo', 'linea'],
              ['Una onda con luz arriba y sombra abajo', 'onda'],
            ],
          }),
        ],
      ],
    ],
    [
      [
        'Arte precolombino y estampados',
        'Arte precolombino, textiles, estampados',
        [
          a[2](
            'cultura',
            '🧶',
            '¿De qué cultura es?',
            'parejas',
            'Arte de los pueblos de Bolivia.',
            {
              pregunta: '¿De qué cultura es {a}?',
              pares:
                'la Puerta del Sol=Tiwanaku|las cabezas de llama en piedra=Wancarani|los textiles con animales fantásticos=Jalq’a|los textiles de Tarabuco=Yampara|las lomas y camellones del Beni=Mojeña',
            },
          ),
        ],
      ],
    ],
  ),
  3: tres(
    [
      [
        'Curvas y cónicas',
        'Trazado de curvas y cónicas',
        [
          a[3]('conica', '⭕', 'Traza la cónica', 'grafica', 'Las curvas del dibujo técnico.', {
            casos: [
              ['c 0,0,4', '¿Qué curva es?', 'Circunferencia', 'Elipse', 'Parábola', 'Hipérbola'],
              ['e 0,0,5,3', '¿Qué curva es?', 'Elipse', 'Circunferencia', 'Parábola', 'Hipérbola'],
              ['q 0.5,0,-3', '¿Qué curva es?', 'Parábola', 'Elipse', 'Hipérbola', 'Circunferencia'],
              ['h 0,0,2,2', '¿Qué curva es?', 'Hipérbola', 'Parábola', 'Elipse', 'Circunferencia'],
              [
                'e 0,0,5,2',
                '¿Dónde ves esta forma?',
                'Un plato redondo visto de costado',
                'Una pelota de frente',
                'El chorro de una pileta',
              ],
              [
                'q -0.5,0,4',
                '¿Dónde ves esta forma?',
                'El chorro de agua de una pileta',
                'Una rueda',
                'Un huevo',
              ],
            ],
          }),
        ],
      ],
    ],
    [
      [
        'Color luz y técnicas de dibujo',
        'Color luz y color pigmento, técnicas',
        [
          a[3]('luz', '💡', 'Mezcla luz', 'quehacer', 'La luz no se mezcla como la pintura.', {
            pregunta: '¿Qué color sale?',
            casos: [
              ['Luz roja + luz verde', 'Amarillo', 'Café', 'Negro'],
              ['Luz roja + luz azul', 'Magenta', 'Café', 'Negro'],
              ['Luz verde + luz azul', 'Cian', 'Verde oscuro', 'Gris'],
              ['Las tres luces juntas', 'Blanco', 'Negro', 'Café'],
              ['Ninguna luz', 'Negro', 'Blanco', 'Gris'],
              ['Pintura roja + pintura amarilla (no es luz)', 'Naranja', 'Blanco', 'Magenta'],
            ],
          }),
        ],
      ],
    ],
    [
      [
        'Acrílico, cerámica y estilos del arte',
        'Técnicas, estilos del arte',
        [
          a[3](
            'estilos',
            '🏛️',
            '¿Gótico, bizantino o griego?',
            'canastas',
            'Tres estilos del arte.',
            {
              pregunta: '¿Qué estilo es?',
              grupos: {
                Griego: 'Columnas dóricas y jónicas|Esculturas de mármol|El Partenón',
                Bizantino: 'Mosaicos dorados|Cúpulas grandes|Santa Sofía de Constantinopla',
                Gótico: 'Arcos en punta|Vitrales de colores|Catedrales muy altas',
              },
            },
          ),
        ],
      ],
    ],
  ),
  4: tres(
    [
      [
        'Perspectiva y logotipos',
        'Perspectiva, diseño de logotipos',
        [
          a[4]('logo', '⭐', 'Diseña tu logo', 'pinta', 'Pinta tu logo con el dedo.', {
            lienzos: [
              ['Un logo: una letra dentro de un círculo', 'O'],
              ['Un logo con una figura simple', '⭐'],
              ['Las líneas que se van al punto de fuga', 'linea'],
              ['Un logo para tu curso, con tu inicial', 'C'],
            ],
          }),
        ],
      ],
    ],
    [
      [
        'Retrato y caricatura',
        'Proporciones del rostro, retrato, caricatura',
        [
          a[4]('rostro', '🙂', 'Arma el rostro', 'dibujo', 'Las proporciones de la cara.', {
            titulo: 'Las proporciones de la cara',
            partes:
              '👁️ Van a la mitad de la cabeza=Ojos|👃 Termina a mitad de camino entre los ojos y el mentón=Nariz|👄 A un tercio entre la nariz y el mentón=Boca|👂 Entre la línea de los ojos y la de la nariz=Orejas|↔️ Entre los dos ojos cabe=Un ojo más',
          }),
        ],
      ],
    ],
    [
      [
        'Arte colonial y barroco en Bolivia',
        'Arte colonial, barroco mestizo',
        [
          a[4]('templos', '⛪', 'Templos de Bolivia', 'mapa', '¿Dónde está cada obra?', {
            pregunta: '¿En qué departamento está {a}?',
            grupos: {
              'La Paz': 'la Basílica de San Francisco|el templo de Copacabana',
              'Santa Cruz': 'las misiones de Chiquitos',
              Potosí: 'la Casa de la Moneda|el templo de San Lorenzo de Carangas',
              Chuquisaca: 'la Catedral de Sucre',
            },
          }),
        ],
      ],
    ],
  ),
  5: tres(
    [
      [
        'Geometría descriptiva y diseño editorial',
        'Geometría descriptiva, diseño editorial',
        [
          a[5]('triptico', '📰', 'Arma el tríptico', 'linea', 'Ordena los pasos.', {
            lineas: [
              {
                titulo: 'Arma el tríptico',
                pasos:
                  'Portada: título e imagen>Adentro: la información principal>Datos y fotos>Contraportada: contacto',
              },
              {
                titulo: 'Los pasos del diseño editorial',
                pasos:
                  'Idea y público>Boceto a mano>Texto e imágenes>Diagramación>Revisión e impresión',
              },
            ],
          }),
        ],
      ],
    ],
    [
      [
        'Figura humana y psicología del color',
        'Figura humana, lo que transmiten los colores',
        [
          a[5]('color', '🎨', '¿Qué transmite el color?', 'parejas', 'La psicología del color.', {
            pregunta: '¿Qué transmite {a}?',
            pares:
              'el rojo=Pasión, energía, alerta|el azul=Calma y confianza|el verde=Naturaleza y esperanza|el amarillo=Alegría y atención|el negro=Elegancia y misterio|el blanco=Paz y limpieza',
          }),
        ],
      ],
    ],
    [
      [
        'Artistas y museos de Bolivia',
        'Artistas bolivianos, museos',
        [
          a[5]('artistas', '🖼️', 'Artistas de Bolivia', 'parejas', 'Artistas y sus obras.', {
            pregunta: '¿Quién fue {a}?',
            pares:
              'Marina Núñez del Prado=Escultora de figuras andinas en piedra y madera|Melchor Pérez de Holguín=Pintor barroco de la Potosí colonial|Cecilio Guzmán de Rojas=Pintor indigenista de «El beso del ídolo»|María Luisa Pacheco=Pintora abstracta de las montañas andinas|Roberto Mamani Mamani=Pintor aymara de colores fuertes',
          }),
          a[5]('museos', '🏛️', 'Museos de Bolivia', 'mapa', '¿Dónde está cada museo?', {
            pregunta: '¿En qué departamento está {a}?',
            grupos: {
              'La Paz': 'el Museo Nacional de Arte|el Museo de Metales Preciosos',
              Potosí: 'la Casa Nacional de Moneda',
              Chuquisaca: 'la Casa de la Libertad',
              Cochabamba: 'el Museo Arqueológico de la UMSS',
            },
          }),
        ],
      ],
    ],
  ),
  6: tres(
    [
      [
        'Dibujo arquitectónico',
        'Planos, plantas, elevaciones',
        [
          a[6]('planta', '🏠', 'Arma la planta de una casa', 'dibujo', 'Las partes de un plano.', {
            titulo: 'La planta de una casa',
            partes:
              '🛏️ Donde se duerme=Dormitorio|🍳 Donde se cocina=Cocina|🚿 Con ducha e inodoro=Baño|🛋️ Donde se recibe a la visita=Sala|🚪 Abertura para pasar=Puerta|🪟 Abertura para la luz=Ventana|🧱 La línea gruesa del plano=Muro',
          }),
        ],
      ],
    ],
    [
      [
        'Diseño digital e historieta',
        'Diseño digital, la historieta',
        [
          a[6]('historieta', '💬', 'Arma tu historieta', 'linea', 'Ordena los pasos.', {
            lineas: [
              {
                titulo: 'Arma tu historieta',
                pasos:
                  'La idea en una frase>Los personajes>El guion: qué pasa en cada viñeta>Bocetos de las viñetas>Globos de diálogo>Color y entintado',
              },
            ],
          }),
        ],
      ],
    ],
    [
      [
        'Los ismos y la arquitectura',
        'Impresionismo, cubismo, surrealismo, arquitectura',
        [
          a[6]('ismos', '🖌️', '¿Qué ismo es?', 'canastas', 'Movimientos del arte moderno.', {
            pregunta: '¿Qué movimiento es?',
            grupos: {
              Impresionismo: 'Pinceladas sueltas que capturan la luz|Monet pinta nenúfares',
              Cubismo:
                'Figuras hechas con formas geométricas|Picasso muestra varios lados a la vez',
              Surrealismo: 'Los relojes derretidos de Dalí|Escenas de sueños imposibles',
            },
          }),
        ],
      ],
    ],
  ),
}

// ═════════════════════════ EDUCACIÓN FÍSICA Y DEPORTES ══════════════════════
// La tabla oficial repite casi lo mismo de 1.° a 3.° y de 4.° a 6.°, con más
// exigencia cada año: el mismo banco, con su id por grado.
function efBasico(g) {
  const e = J(g, 'ef')
  const veces = g === 1 ? 'dos' : g === 2 ? 'tres' : 'cuatro'
  return tres(
    [
      [
        'Alimentación, capacidades físicas y atletismo',
        'Alimentación del deportista, capacidades físicas, atletismo',
        [
          e(
            'capacidades',
            '💪',
            '¿Fuerza, velocidad o flexibilidad?',
            'canastas',
            'Las capacidades físicas.',
            {
              pregunta: '¿Qué capacidad trabaja?',
              grupos: {
                Fuerza: 'Hacer planchas|Levantar una mochila pesada',
                Velocidad: 'Una carrera de 50 metros|Reaccionar al silbato',
                Resistencia: 'Correr 12 minutos sin parar|Subir el cerro caminando',
                Flexibilidad: 'Tocar la punta de los pies|Hacer el puente',
              },
            },
          ),
          e(
            'carrera',
            '🏃',
            'Reto de la carrera',
            'reto',
            'Para hacer afuera, lejos de los autos.',
            {
              pasos: `Calienten 5 minutos: trotar y mover los brazos.|Marquen 50 pasos en el patio o en una cancha.|Corre lo más rápido que puedas; alguien cuenta el tiempo.|Descansa 2 minutos y repite ${veces} veces más.|Anoten el mejor tiempo y vuelvan a intentarlo la próxima semana.`,
              papa: 'Fíjese si calienta antes y si mejora su tiempo de una semana a otra.',
            },
          ),
        ],
      ],
    ],
    [
      [
        'Fútbol, básquet y reglamento',
        'Fundamentos y reglamento del fútbol y el básquet',
        [
          e('falta', '🟨', '¿Falta o no?', 'canastas', 'El reglamento.', {
            pregunta: '¿Es falta o no?',
            grupos: {
              Falta:
                'Empujar por detrás|Tocar el balón con la mano en fútbol|Caminar con el balón sin botar en básquet|Patear al rival',
              'No es falta':
                'Quitar el balón con el pie, limpio|Cabecear|Pasar el balón|Botar con una mano',
            },
          }),
          e('jugada', '⚽', 'Arma la jugada', 'linea', 'Ordena la jugada.', {
            lineas: [
              {
                titulo: 'Un contraataque',
                pasos:
                  'Recuperas el balón>Pase rápido hacia adelante>Tu compañero corre al espacio libre>Pase final>Remate',
              },
              {
                titulo: 'Un saque de banda',
                pasos:
                  'El balón sale por el costado>Se toma con las dos manos>Los pies en el suelo, detrás de la línea>Se lanza por encima de la cabeza',
              },
            ],
          }),
        ],
      ],
    ],
    [
      [
        'Vóley, postura y gimnasia',
        'Fundamentos del vóley, postura corporal, gimnasia',
        [
          e('voley', '🏐', 'Las posiciones del vóley', 'dibujo', 'Los golpes del vóley.', {
            titulo: 'Los golpes del vóley',
            partes:
              '🙌 Con los dedos, por encima de la frente=Voleo|🤲 Con los antebrazos juntos=Recepción|💥 Golpe fuerte desde arriba de la red=Remate|🧱 Saltar con los brazos arriba junto a la red=Bloqueo|🏐 Poner el balón en juego=Saque',
          }),
          e('postura', '🧍', 'Reto de la postura', 'reto', 'Para hacer en casa.', {
            pasos:
              'Párate contra la pared: talones, espalda y cabeza tocándola.|Quédate así 30 segundos respirando tranquilo.|Siéntate con la espalda recta y los pies en el suelo, como al estudiar.|Haz 10 rotaciones de hombros hacia atrás.|Revisa tu mochila: ¿la llevas en los dos hombros?',
            papa: 'Fíjese si se sienta derecho al hacer las tareas.',
          }),
        ],
      ],
    ],
  )
}

function efAlto(g) {
  const e = J(g, 'ef')
  const temas = tres(
    [
      [
        'Prevención de drogas y doping',
        'Prevención del consumo de drogas y tabaco, el doping',
        [
          e('sin-drogas', '🚭', 'Di que no', 'quehacer', 'El deporte y las drogas no van juntos.', {
            casos: [
              [
                'Un compañero del equipo te ofrece pastillas para rendir más',
                'Decir que no: es doping y daña el cuerpo',
                'Aceptar',
                'Probar media',
              ],
              [
                'Después del partido te invitan cerveza',
                'Tomar agua o refresco',
                'Tomar para festejar',
                'Tomar mucho',
              ],
              [
                'Te dicen que fumar no afecta al deportista',
                'No es cierto: daña los pulmones',
                'Es cierto',
                'Fumar poco',
              ],
              [
                'Quieres ganar músculo rápido',
                'Entrenar y comer bien, con paciencia',
                'Usar esteroides',
                'Dejar de comer',
              ],
              [
                'Un amigo consume drogas',
                'Hablar con él y con un adulto de confianza',
                'Acompañarlo',
                'Ignorarlo',
              ],
            ],
          }),
          e(
            'ayuda',
            '🥤',
            '¿Ayuda o daña al deportista?',
            'canastas',
            'Lo que suma y lo que resta.',
            {
              pregunta: '¿Ayuda o daña al deportista?',
              grupos: {
                Ayuda:
                  'Tomar agua|Dormir 8 horas|Calentar antes de entrenar|Comer frutas y verduras',
                Daña: 'El doping|El alcohol|El cigarro|Entrenar lesionado',
              },
            },
          ),
        ],
      ],
    ],
    [
      [
        'Táctica y reglamento',
        'Táctica y estrategia en los deportes de conjunto',
        [
          e('tactica', '📋', 'Arma la táctica', 'linea', 'Ordena la jugada.', {
            lineas: [
              {
                titulo: 'Defensa en zona (básquet)',
                pasos:
                  'Cada uno cuida un sector>Se mueven juntos hacia el balón>Cierran el paso al centro>Rebote y salida rápida',
              },
              {
                titulo: 'Un ataque en vóley',
                pasos: 'Recepción>Armado con voleo>Remate>Punto o bloqueo del rival',
              },
              {
                titulo: 'Una jugada de fútbol de salón',
                pasos:
                  'Saque de banda con el pie>Pared con un compañero>Pase al pivote>Remate al arco',
              },
            ],
          }),
        ],
      ],
    ],
    [
      [
        'Lesiones y primeros auxilios',
        'Lesiones deportivas, primeros auxilios',
        [
          e('lesiones', '⛑️', 'Primeros auxilios', 'quehacer', 'Lo primero que hay que hacer.', {
            casos: [
              [
                'Un esguince de tobillo',
                'Reposo, hielo, vendaje y elevar el pie',
                'Seguir jugando',
                'Masajear fuerte',
              ],
              [
                'Un calambre en la pierna',
                'Estirar suave el músculo y tomar agua',
                'Golpearlo',
                'Correr más',
              ],
              [
                'Sangra la nariz',
                'Inclinar la cabeza adelante y apretar la nariz',
                'Echar la cabeza atrás',
                'Sonarse fuerte',
              ],
              [
                'Un golpe fuerte en la cabeza y se marea',
                'Parar, no seguir jugando y avisar a un adulto',
                'Seguir jugando',
                'Irse a dormir solo',
              ],
              [
                'Un raspón en la rodilla',
                'Lavar con agua limpia y cubrir',
                'Echarle tierra',
                'Dejarlo sucio',
              ],
            ],
          }),
          e('estira', '🧘', 'Estira bien', 'reto', 'Para hacer en casa.', {
            pasos:
              'Calienta trotando 3 minutos.|Estira la parte de atrás de la pierna, 20 segundos cada una.|Estira el muslo de adelante, tomando el pie con la mano.|Estira hombros y brazos cruzándolos al pecho.|Nunca rebotes: estira suave y respira.',
            papa: 'Fíjese si estira sin rebotar y sin que le duela.',
          }),
        ],
      ],
    ],
  )
  if (g === 6)
    temas[2].push(
      T(
        'Las relaciones de pareja',
        'Relaciones de pareja, respeto y consentimiento',
        [],
        'Este tema va sin juego. Lean juntos el texto del colegio y conversen con confianza: una relación sana se basa en el respeto, la libertad y el consentimiento. Nadie debe presionar ni controlar a nadie.',
      ),
    )
  return temas
}
const EF = {
  1: efBasico(1),
  2: efBasico(2),
  3: efBasico(3),
  4: efAlto(4),
  5: efAlto(5),
  6: efAlto(6),
}

// ═════════════════════ TÉCNICA TECNOLÓGICA GENERAL (1.° a 3.°) ══════════════
// De 4.° a 6.° cada colegio sigue su especialidad técnica: no va en la cartilla.
const t = [null, 1, 2, 3].map((g) => g && J(g, 'tec'))
const TEC = {
  1: tres(
    [
      [
        'Ofimática',
        'Procesador de texto, hoja de cálculo',
        [
          t[1]('atajos', '⌨️', 'Atajos de teclado', 'parejas', 'Atajos que ahorran tiempo.', {
            pregunta: '¿Qué hace {a}?',
            pares:
              'Ctrl + C=Copiar|Ctrl + V=Pegar|Ctrl + X=Cortar|Ctrl + Z=Deshacer|Ctrl + P=Imprimir|Alt + Tab=Cambiar de ventana',
          }),
          t[1](
            'formulas',
            '📊',
            'Fórmulas de la hoja de cálculo',
            'pasos',
            'Las fórmulas empiezan con «=».',
            {
              pregunta: SIGUIENTE,
              ejercicios: [
                {
                  e: 'A1 = 10, A2 = 20, A3 = 30. Quieres la suma en A4.',
                  p: [
                    'Escribo =SUMA(A1:A3) ~ Escribo SUMA A1 A3 ~ Escribo =A1:A3',
                    'Da 60 ~ Da 30 ~ Da 10:30',
                  ],
                },
                {
                  e: 'Quieres el promedio de A1 a A3.',
                  p: ['=PROMEDIO(A1:A3) ~ =SUMA(A1:A3)/2 ~ =MEDIA A1 A3', 'Da 20 ~ Da 30 ~ Da 60'],
                },
                {
                  e: 'B1 = 5 cuadernos y C1 = Bs 8 cada uno. ¿Cuánto pagas en total?',
                  p: ['=B1*C1 ~ =B1+C1 ~ =B1/C1', 'Da 40 ~ Da 13 ~ Da 0,625'],
                },
              ],
            },
          ),
        ],
      ],
    ],
    [
      [
        'Mecanismos y máquinas',
        'Máquinas simples y mecanismos',
        [
          t[1](
            'mecanismos',
            '⚙️',
            '¿Qué mecanismo es?',
            'parejas',
            'Máquinas simples de la vida diaria.',
            {
              pregunta: '¿Qué mecanismo es {a}?',
              pares:
                'la carretilla=Palanca|el pozo con balde y cuerda=Polea|los dientes y la cadena de la bicicleta=Engranaje|el sacacorchos=Tornillo|la rampa para subir carga=Plano inclinado|el hacha=Cuña',
            },
          ),
        ],
      ],
    ],
    [
      [
        'Dibujo técnico',
        'Instrumentos, rotulado, escalas',
        [
          t[1]('rotulo', '📐', 'Arma el rótulo del plano', 'dibujo', 'Las partes del rótulo.', {
            titulo: 'El rótulo del plano',
            partes:
              '📝 El nombre del dibujo=Título|👤 Quien lo hizo=Autor|📅 Cuándo se hizo=Fecha|📏 Cuántas veces se achicó=Escala|🔢 El número de la hoja=N.° de lámina|🏫 El colegio y el curso=Unidad educativa',
          }),
        ],
      ],
    ],
  ),
  2: tres(
    [
      [
        'TIC, ciudadanía digital y ciberseguridad',
        'Tecnologías de la información, ciberseguridad',
        [
          t[2]('ciber', '🔐', '¿Seguro o riesgoso?', 'canastas', 'Cuidar tus datos.', {
            pregunta: '¿Es seguro o riesgoso?',
            grupos: {
              Seguro:
                'Una contraseña larga con letras, números y signos|La verificación en dos pasos|Actualizar el celular|Cerrar sesión en computadoras ajenas',
              Riesgoso:
                'Usar «123456» de contraseña|Abrir enlaces de desconocidos|Entrar al banco con wifi público|Aceptar a cualquiera en redes',
            },
          }),
        ],
      ],
    ],
    [
      [
        'Conciencia tributaria',
        'Impuestos, NIT, facturas',
        [
          t[2]('impuestos', '🧾', '¿Qué impuesto es?', 'parejas', 'Palabras de los impuestos.', {
            pregunta: '¿Qué es {a}?',
            pares:
              'el IVA=El Impuesto al Valor Agregado, va en cada compra|el IT=El Impuesto a las Transacciones|el NIT=El Número de Identificación Tributaria|la factura=El papel que prueba que se pagó el impuesto|el SIN=El Servicio de Impuestos Nacionales',
          }),
          t[2]('factura', '🧾', 'Pide tu factura', 'quehacer', 'Los impuestos vuelven en obras.', {
            casos: [
              [
                'Compras en una tienda y no te dan factura',
                'Pedirla: así el impuesto llega al Estado',
                'No importa',
                'Pedir descuento sin factura',
              ],
              [
                '¿Para qué sirven los impuestos?',
                'Para escuelas, hospitales y caminos',
                'Para nada',
                'Solo para el gobierno',
              ],
              [
                'El vendedor dice «con factura es más caro»',
                'Pedirla igual: es tu derecho',
                'Aceptar sin factura',
                'Irte sin pagar',
              ],
              [
                '¿Quién debe dar factura?',
                'Todo negocio inscrito en el SIN',
                'Solo los supermercados',
                'Nadie',
              ],
              [
                'Tu mamá abre una tiendita',
                'Sacar su NIT e inscribirse',
                'No hace falta',
                'Vender sin avisar a nadie',
              ],
            ],
          }),
        ],
      ],
    ],
    [
      [
        'Escalas y proyecciones',
        'Escalas, vistas y proyecciones',
        [
          M('escala'),
          t[2]('escala', '📏', 'Dibuja a escala', 'pasos', 'Del plano a la realidad y al revés.', {
            pregunta: SIGUIENTE,
            ejercicios: [
              {
                e: 'En un plano a escala 1:100, una pared mide 5 cm. ¿Cuánto mide de verdad?',
                p: [
                  'Multiplico por 100: 5 · 100 ~ Divido: 5 / 100 ~ Sumo: 5 + 100',
                  '500 cm = 5 m ~ 0,05 cm ~ 105 cm',
                ],
              },
              {
                e: 'Un cuarto real de 4 m lo dibujas a 1:50. ¿Cuánto mide en el papel?',
                p: [
                  'Paso a cm: 400 cm ~ Lo dejo en 4 m ~ Paso a mm: 40 mm',
                  '400 / 50 ~ 400 · 50 ~ 400 − 50',
                  '8 cm ~ 20 000 cm ~ 350 cm',
                ],
              },
            ],
          }),
        ],
      ],
    ],
  ),
  3: tres(
    [
      [
        'Economía plural y matriz productiva',
        'Economía plural, sectores productivos',
        [
          t[3]('sector', '🏭', '¿Qué sector es?', 'canastas', 'Los sectores de la economía.', {
            pregunta: '¿Qué sector es?',
            grupos: {
              'Primario (saca de la naturaleza)': 'Minería|Agricultura|Ganadería|Pesca',
              'Secundario (transforma)': 'Fábrica de textiles|Refinería|Panadería',
              'Terciario (servicios)': 'Turismo|Transporte|Educación|Banco',
            },
          }),
        ],
      ],
    ],
    [
      [
        'Potencialidades productivas',
        'Lo que produce cada región de Bolivia',
        [
          t[3]('produce', '🌽', '¿Qué produce cada departamento?', 'mapa', 'Bolivia productiva.', {
            pregunta: '¿Qué departamento es famoso por {a}?',
            grupos: {
              'Santa Cruz': 'la soya|la caña de azúcar',
              Tarija: 'la uva y el vino',
              Beni: 'el ganado vacuno',
              Pando: 'la castaña',
              Potosí: 'la plata y el zinc',
              Cochabamba: 'la leche y los lácteos',
            },
          }),
        ],
      ],
    ],
    [
      [
        'Proyecto productivo y costos',
        'Emprendimientos, costos fijos y variables',
        [
          t[3](
            'costo',
            '💰',
            'Calcula el costo',
            'pasos',
            'Costos fijos y variables de un emprendimiento.',
            {
              pregunta: SIGUIENTE,
              ejercicios: [
                {
                  e: 'Vendes api. Alquiler del puesto: Bs 100 al mes (fijo). Cada vaso te cuesta Bs 2 (variable). Vendes 200 vasos.',
                  p: [
                    'Costo variable: 200 · 2 ~ Costo variable: 200 + 2 ~ Costo variable: 2',
                    'Bs 400 ~ Bs 202 ~ Bs 2',
                    'Costo total: 100 + 400 ~ Costo total: 400 ~ Costo total: 100',
                    'Bs 500 ~ Bs 400 ~ Bs 100',
                  ],
                },
                {
                  e: 'Con ese costo total de Bs 500, vendes cada vaso a Bs 4. ¿Ganas o pierdes?',
                  p: [
                    'Ingreso: 200 · 4 = Bs 800 ~ Ingreso: 200 + 4 ~ Ingreso: Bs 4',
                    'Ganancia: 800 − 500 ~ Ganancia: 800 + 500 ~ Ganancia: 500 − 800',
                    'Ganas Bs 300 ~ Ganas Bs 1300 ~ Pierdes Bs 300',
                  ],
                },
              ],
            },
          ),
        ],
      ],
    ],
  ),
}

export const CARTILLA_OTRAS_SEC = Object.fromEntries(
  [1, 2, 3, 4, 5, 6].map((g) => [
    g,
    {
      cos: COS[g],
      val: VAL[g],
      ing: ING[g],
      mus: MUS[g],
      art: ART[g],
      ef: EF[g],
      ...(TEC[g] ? { tec: TEC[g] } : {}),
    },
  ]),
)
