/**
 * Paquete CHISPA (30-12-2026), parte 1: los juegos nuevos del 1.er trimestre
 * de 3.° y 4.° de Secundaria. Formato y revisión: nuevosSec12.js.
 */
import { crear } from './armarCartillaSec.js'

const { juegos, J } = crear()
export const NUEVOS_SEC_34 = juegos

const CON = '¿Con qué va {a}?'
const INGLES = '¿Qué significa «{a}»?'

// ═══════════════════════════════ 3.° DE SECUNDARIA ═══════════════════════════
const a3 = (area) => J(3, area)

const S3 = {
  lyc: {
    0: [
      a3('lyc')(
        'forma-verbal',
        '🔁',
        '¿Qué forma del verbo es?',
        'parejas',
        'El verbo cambia según el tiempo, el modo y la persona.',
        {
          pregunta: '¿Qué forma verbal es «{a}»?',
          pares:
            'canté=Pretérito perfecto simple|cantaba=Pretérito imperfecto|cantaré=Futuro simple|cantaría=Condicional simple|que yo cante=Presente de subjuntivo|¡canta!=Imperativo|cantar=Infinitivo|cantando=Gerundio|cantado=Participio|dímelo=Verbo con enclíticos',
        },
      ),
    ],
    1: [
      a3('lyc')(
        'mayus-o-no',
        '🔠',
        '¿Mayúscula o minúscula?',
        'canastas',
        'Los nombres propios van con mayúscula; días, meses e idiomas, no.',
        {
          pregunta: '¿Cómo empieza?',
          grupos: {
            'Con mayúscula': 'Illimani|Bolivia|Simón Bolívar|Ministerio de Educación|Pilcomayo',
            'Con minúscula': 'lunes|enero|boliviano|español|primavera',
          },
        },
      ),
    ],
  },
  mat: {
    0: [
      a3('mat')(
        'resolver-ec',
        '⚖️',
        'Resuelve la ecuación',
        'quehacer',
        'Lo que haces a un lado de la ecuación, hazlo al otro.',
        {
          pregunta: '¿Cuál es la solución?',
          casos: [
            ['x + 7 = 15', 'x = 8', 'x = 22', 'x = −8'],
            ['3x = 21', 'x = 7', 'x = 18', 'x = 63'],
            ['2x − 5 = 9', 'x = 7', 'x = 2', 'x = 14'],
            ['x/4 = 6', 'x = 24', 'x = 1,5', 'x = 10'],
            ['5x + 3 = 2x + 12', 'x = 3', 'x = 5', 'x = 15'],
            ['3(x − 2) = 12', 'x = 6', 'x = 4', 'x = 2'],
            ['El pasaje cuesta Bs 3: ¿cuántos pagas con Bs 24?', '8', '21', '72'],
            ['El doble de un número más 4 es 30', '13', '17', '26'],
            [
              'Pedro tiene 5 años más que Ana y juntos suman 31',
              'Ana 13 y Pedro 18',
              'Ana 18 y Pedro 13',
              'Ana 15 y Pedro 16',
            ],
          ],
        },
      ),
    ],
  },
  bio: {
    0: [
      a3('bio')(
        'vertebrado',
        '🦎',
        '¿Qué clase de vertebrado es?',
        'canastas',
        'Mamíferos, aves, reptiles, anfibios y peces.',
        {
          pregunta: '¿A qué clase pertenece?',
          grupos: {
            Mamíferos: 'Llama|Delfín rosado (bufeo)|Murciélago',
            Aves: 'Cóndor|Flamenco|Pingüino',
            Reptiles: 'Lagarto|Tortuga|Boa',
            Anfibios: 'Rana gigante del Titicaca|Sapo|Salamandra',
            Peces: 'Ispi|Surubí|Pacú',
          },
        },
      ),
      a3('bio')(
        'organo-animal',
        '🫁',
        'Cómo viven los animales',
        'parejas',
        'Cada órgano resuelve un problema: respirar, flotar, alimentar.',
        {
          pregunta: CON,
          pares:
            'las branquias=Toman el oxígeno del agua|los pulmones=Toman el oxígeno del aire|la piel húmeda del sapo=También le sirve para respirar|el exoesqueleto=Esqueleto por fuera, como en insectos y cangrejos|las plumas=Guardan el calor y ayudan a volar|la vejiga natatoria=Ayuda al pez a flotar|las glándulas mamarias=Dan leche a las crías|la metamorfosis=Cambio de forma, de renacuajo a rana|el rumen=Estómago de la vaca que digiere el pasto|la sangre fría=Su temperatura cambia con la del ambiente',
        },
      ),
    ],
  },
  fis: {
    0: [
      a3('fis')(
        'unidad-si',
        '📏',
        '¿En qué se mide?',
        'parejas',
        'El Sistema Internacional da una unidad a cada magnitud.',
        {
          pregunta: '¿En qué unidad del SI se mide {a}?',
          pares:
            'la longitud=Metro (m)|la masa=Kilogramo (kg)|el tiempo=Segundo (s)|la temperatura=Kelvin (K)|la corriente eléctrica=Amperio (A)|la cantidad de sustancia=Mol (mol)|la intensidad luminosa=Candela (cd)|la velocidad=Metro por segundo (m/s)|la fuerza=Newton (N)|la energía=Joule (J)',
        },
      ),
    ],
  },
  qui: {
    0: [
      a3('qui')(
        'que-compuesto',
        '🧪',
        '¿Qué compuesto es?',
        'canastas',
        'Metal con oxígeno: óxido básico. No metal con oxígeno: óxido ácido.',
        {
          pregunta: '¿Qué tipo de compuesto es?',
          grupos: {
            'Óxido básico (metal + oxígeno)': 'Na₂O|CaO|Fe₂O₃',
            'Óxido ácido (no metal + oxígeno)': 'CO₂|SO₃|N₂O₅',
            'Hidruro metálico': 'NaH|CaH₂|LiH',
            'Compuesto especial': 'NH₃ (amoníaco)|CH₄ (metano)|PH₃ (fosfina)',
          },
        },
      ),
      a3('qui')(
        'valencia',
        '⚗️',
        'Arma la fórmula',
        'quehacer',
        'Las valencias se cruzan: la del oxígeno va al metal y al revés.',
        {
          pregunta: 'Elige la respuesta.',
          casos: [
            ['¿Qué óxido forma el calcio (valencia 2)?', 'CaO', 'Ca₂O', 'CaO₂'],
            ['¿Qué óxido forma el sodio (valencia 1)?', 'Na₂O', 'NaO', 'NaO₂'],
            ['¿Qué óxido forma el aluminio (valencia 3)?', 'Al₂O₃', 'AlO', 'Al₃O₂'],
            ['¿Qué hidruro forma el litio (valencia 1)?', 'LiH', 'Li₂H', 'LiH₂'],
            ['¿Qué hidruro forma el magnesio (valencia 2)?', 'MgH₂', 'Mg₂H', 'MgH'],
            ['¿Cómo se llama el CO₂?', 'Dióxido de carbono', 'Monóxido de carbono', 'Carbonato'],
            ['¿Cómo se llama el Fe₂O₃?', 'Óxido férrico', 'Óxido ferroso', 'Hidruro de hierro'],
            ['¿Cómo se llama el NH₃?', 'Amoníaco', 'Metano', 'Ácido nítrico'],
            ['¿Cómo se llama el CH₄?', 'Metano', 'Amoníaco', 'Etano'],
          ],
        },
      ),
    ],
  },
  cs: {
    0: [
      a3('cs')(
        'islam-feudo',
        '🏰',
        'Islam, Edad Media y Renacimiento',
        'parejas',
        'De los feudos a la imprenta: mil años de historia.',
        {
          pregunta: CON,
          pares:
            'Mahoma=Profeta del islam|La Meca=Ciudad santa del islam|el Corán=Libro sagrado del islam|el feudo=Tierra del señor feudal|el siervo=Campesino que trabajaba la tierra del señor|el vasallo=Noble que juraba fidelidad a otro más poderoso|las Cruzadas=Guerras entre cristianos y musulmanes por Jerusalén|Leonardo da Vinci=Pintor e inventor del Renacimiento|la imprenta de Gutenberg=Permitió hacer muchos libros a la vez|el humanismo=Puso al ser humano en el centro del pensamiento',
        },
      ),
    ],
  },
  cos: {
    0: [
      a3('cos')(
        'metas',
        '🎯',
        'Metas que se cumplen',
        'quehacer',
        'Una meta clara dice qué, cuánto y para cuándo.',
        {
          pregunta: '¿Qué conviene?',
          casos: [
            [
              '¿Cuál es una meta clara?',
              'Leer un libro por mes este año',
              'Ser mejor',
              'Algún día leer',
            ],
            [
              'Quieres subir tu nota de Matemática',
              'Practicar 20 minutos cada día y preguntar tus dudas',
              'Esperar que suba sola',
              'Copiar en el examen',
            ],
            [
              'Tu sueño es ser veterinaria',
              'Averiguar qué estudiar y dónde',
              'Olvidarte porque es difícil',
              'Elegir lo que diga un amigo',
            ],
            [
              'No cumpliste una meta',
              'Ver qué faltó y ajustar el plan',
              'Abandonar todo',
              'Culpar a otros',
            ],
            [
              'Quieres conocerte mejor',
              'Anotar lo que te gusta y lo que te sale bien',
              'Copiar los gustos de un famoso',
              'No pensar en eso',
            ],
            [
              'Tienes muchas metas a la vez',
              'Elegir las más importantes y ordenarlas',
              'Hacer todas el mismo día',
              'No tener ninguna',
            ],
            [
              '¿Cuál es una meta a largo plazo?',
              'Terminar el bachillerato',
              'Ver una película hoy',
              'Almorzar ahora',
            ],
            [
              'Alguien se burla de tu sueño',
              'Seguir con tu plan y buscar apoyo',
              'Abandonarlo',
              'Burlarte de él',
            ],
          ],
        },
      ),
      a3('cos')(
        'foda',
        '🧭',
        'Mi FODA',
        'canastas',
        'Fortalezas y debilidades son tuyas; oportunidades y amenazas vienen de afuera.',
        {
          pregunta: '¿Dónde va en el FODA?',
          grupos: {
            Fortaleza: 'Soy responsable|Me gusta leer|Sé trabajar en equipo',
            Debilidad:
              'Me distraigo con el celular|Me cuesta hablar en público|Dejo todo para el final',
            Oportunidad: 'Hay talleres gratis en mi barrio|Mi tía me puede enseñar a programar',
            Amenaza: 'Amistades que me invitan a faltar al colegio|Poco internet en casa',
          },
        },
      ),
    ],
  },
  val: {
    0: [
      // Para revisar: fechas del calendario según cada región.
      a3('val')(
        'calendario-andino',
        '🌾',
        'El año andino',
        'parejas',
        'El calendario andino sigue las lluvias, la siembra y la cosecha.',
        {
          pregunta: CON,
          pares:
            'el 21 de junio=Willkakuti, año nuevo andino amazónico|la siembra=Con las primeras lluvias, de septiembre a noviembre|el Anata=Fiesta de la abundancia en febrero, en época de lluvias|la cosecha=Se hace en abril y mayo|agosto=Mes de la ofrenda a la Pachamama|la chakana=Cruz andina escalonada de doce puntas|los cuatro lados de la chakana=Las cuatro direcciones y las cuatro épocas del año|la Cruz del Sur=Constelación que inspira la chakana|el chuño=Papa que se hiela y se seca en junio y julio',
        },
      ),
    ],
  },
  ing: {
    0: [
      a3('ing')(
        'past-verbs',
        '📖',
        'Verbs in the past',
        'parejas',
        'Para contar una historia de vida se usa el pasado.',
        {
          pregunta: INGLES,
          pares:
            'was born=nació|lived=vivió|studied=estudió|worked=trabajó|went=fue|became=se convirtió en|won=ganó|wrote=escribió|played=tocó o jugó|traveled=viajó',
        },
      ),
      a3('ing')(
        'life-story',
        '🗓️',
        'Tell your story',
        'quehacer',
        'Con did se pregunta; la respuesta va en pasado.',
        {
          pregunta: 'Choose the right answer.',
          casos: [
            ['When were you born?', 'I was born in 2012.', 'I born in 2012.', 'I am born in 2012.'],
            [
              'Where did you live as a child?',
              'I lived in Oruro.',
              'I live in Oruro yesterday.',
              'I living in Oruro.',
            ],
            [
              'What did you study?',
              'I studied music.',
              'I study music last year.',
              'I studying music.',
            ],
            ['Did you go to the parade?', 'Yes, I did.', 'Yes, I go.', 'Yes, I was go.'],
            ['What did she win?', 'She won a medal.', 'She win a medal.', 'She winned a medal.'],
            [
              'Where did they travel?',
              'They traveled to Uyuni.',
              'They travel to Uyuni last year.',
              'They traveling to Uyuni.',
            ],
            [
              'Who wrote the poem?',
              'Adela Zamudio wrote it.',
              'Adela Zamudio write it.',
              'Adela Zamudio writed it.',
            ],
            [
              'What did he play?',
              'He played the charango.',
              'He play the charango yesterday.',
              'He playing the charango.',
            ],
          ],
        },
      ),
    ],
  },
  mus: {
    0: [
      a3('mus')(
        'conjunto',
        '🎺',
        '¿En qué conjunto suena?',
        'canastas',
        'Cada conjunto folclórico junta instrumentos distintos.',
        {
          pregunta: '¿Dónde va este instrumento?',
          grupos: {
            'Banda de bronce': 'Trompeta|Bombardino|Tuba (helicón)|Saxofón',
            'Conjunto de cuerdas': 'Mandolina|Ronroco|Hualaycho',
            'Tropa de vientos andinos': 'Mohoceño|Toyo (zampoña grande)|Lichiwayu',
            Percusión: 'Platillos|Redoblante|Matraca',
          },
        },
      ),
      a3('mus')(
        'tocar-juntos',
        '🥁',
        'Tocar en conjunto',
        'quehacer',
        'En un conjunto, todos escuchan a todos.',
        {
          pregunta: '¿Qué es lo correcto?',
          casos: [
            [
              'Tu conjunto va a tocar en la entrada',
              'Ensayar juntos y seguir al director',
              'Tocar cada uno a su ritmo',
              'Llegar sin ensayar',
            ],
            [
              'El bombo marca el pulso',
              'Los demás siguen su ritmo',
              'Cada uno va más rápido',
              'Nadie lo escucha',
            ],
            [
              'Tocas en una tropa de sikuris',
              'Una fila toca ira y la otra arca, en diálogo',
              'Todos tocan la misma nota a la vez',
              'Solo toca uno',
            ],
            [
              'Tu charango está desafinado',
              'Afinarlo antes de tocar',
              'Tocar más fuerte',
              'Cambiar de canción',
            ],
            [
              'Llega el solo de quena',
              'Los demás bajan el volumen',
              'Todos tocan más fuerte',
              'Se detiene la música',
            ],
            [
              'Termina la presentación',
              'Agradecer al público',
              'Irse sin saludar',
              'Discutir los errores en el escenario',
            ],
            [
              'Un compañero se equivoca',
              'Seguir tocando y apoyarlo',
              'Parar y reírse',
              'Retarlo en público',
            ],
            [
              'Quieres formar un conjunto en el colegio',
              'Juntar instrumentos de distintas familias',
              'Juntar solo bombos',
              'Tocar solo',
            ],
          ],
        },
      ),
    ],
  },
  art: {
    0: [
      a3('art')(
        'conica-que',
        '⭕',
        'Curvas y cónicas',
        'parejas',
        'Las cónicas salen de cortar un cono de distintas formas.',
        {
          pregunta: CON,
          pares:
            'la circunferencia=Puntos a igual distancia del centro|la elipse=La suma de distancias a dos focos es siempre igual|la parábola=Puntos a igual distancia de un foco y una recta|la hipérbola=La diferencia de distancias a dos focos es siempre igual|el óvalo=Curva cerrada hecha con arcos de circunferencia|la espiral=Curva que gira alejándose del centro|la tangente=Recta que toca la curva en un solo punto|el foco=Punto fijo que define la cónica|el eje mayor=El diámetro más largo de la elipse',
        },
      ),
      a3('art')(
        'curva-donde',
        '🛰️',
        '¿Qué curva ves?',
        'quehacer',
        'Las cónicas están en todas partes.',
        {
          pregunta: '¿Qué curva es?',
          casos: [
            ['La órbita de la Tierra alrededor del Sol', 'Elipse', 'Parábola', 'Hipérbola'],
            ['El chorro de agua de una pileta', 'Parábola', 'Circunferencia', 'Elipse'],
            ['El borde de una rueda de bicicleta', 'Circunferencia', 'Hipérbola', 'Parábola'],
            ['El plato de una antena satelital, de perfil', 'Parábola', 'Elipse', 'Óvalo'],
            ['La concha de un caracol', 'Espiral', 'Elipse', 'Hipérbola'],
            ['Un huevo visto de lado', 'Óvalo', 'Hipérbola', 'Parábola'],
            ['La luz de una lámpara sobre la pared', 'Hipérbola', 'Circunferencia', 'Espiral'],
            ['El camino de una pelota lanzada al aire', 'Parábola', 'Espiral', 'Circunferencia'],
            ['Una pista de atletismo vista desde arriba', 'Óvalo', 'Hipérbola', 'Parábola'],
          ],
        },
      ),
    ],
  },
  ef: {
    0: [
      a3('ef')(
        'entrena',
        '💪',
        '¿Cómo se entrena?',
        'quehacer',
        'Cada capacidad física se entrena de una forma.',
        {
          pregunta: '¿Qué conviene?',
          casos: [
            [
              'Quieres mejorar tu resistencia',
              'Trotar 20 minutos a ritmo parejo',
              'Hacer 5 piques y parar',
              'Dormir más',
            ],
            [
              'Quieres más fuerza en las piernas',
              'Sentadillas y saltos',
              'Estirar los brazos',
              'Caminar despacio',
            ],
            [
              'Quieres más flexibilidad',
              'Estirar cada día sin rebotar',
              'Levantar pesas muy pesadas',
              'Correr rápido',
            ],
            [
              'Quieres más velocidad',
              'Piques cortos de 30 m con descanso',
              'Trotar una hora',
              'Caminar',
            ],
            [
              'Vuelves a entrenar después de mucho tiempo',
              'Empezar suave y subir poco a poco',
              'Hacer todo al máximo',
              'Entrenar dos horas',
            ],
            [
              'Te mareas mientras corres',
              'Parar, sentarte y tomar agua',
              'Seguir corriendo',
              'Correr más rápido',
            ],
            [
              'Haces abdominales',
              'Subir sin jalarte el cuello',
              'Jalarte el cuello con las manos',
              'Aguantar la respiración',
            ],
            [
              '¿Cuánto conviene moverse?',
              'Casi todos los días, al menos una hora',
              'Solo el día de Educación Física',
              'Una vez al mes',
            ],
          ],
        },
      ),
    ],
  },
  tec: {
    0: [
      a3('tec')(
        'economia',
        '🏭',
        'La economía plural',
        'parejas',
        'En Bolivia conviven cuatro formas de economía.',
        {
          pregunta: CON,
          pares:
            'la economía comunitaria=Ayllus y pueblos que trabajan la tierra en común|la economía estatal=Empresas del Estado, como YPFB|la economía privada=Empresas de personas particulares|la economía social cooperativa=Cooperativas mineras, de ahorro o de agua|el sector primario=Saca recursos de la naturaleza: agricultura, minería|el sector secundario=Transforma la materia prima: fábricas|el sector terciario=Da servicios: comercio, transporte, salud|la matriz productiva=Lo que produce un país y cómo lo hace|un emprendimiento=Negocio que alguien empieza con una idea propia',
        },
      ),
      a3('tec')(
        'emprende',
        '🛒',
        'Mi primer emprendimiento',
        'quehacer',
        'Un negocio pequeño también necesita cuentas claras.',
        {
          pregunta: '¿Qué conviene hacer?',
          casos: [
            [
              'Quieres vender api en tu barrio',
              'Calcular cuánto cuesta hacer cada vaso',
              'Vender sin saber el costo',
              'Regalarlo todo',
            ],
            [
              'Tu producto no se vende',
              'Preguntar a los clientes qué mejorar',
              'Subir el precio',
              'Cerrar el primer día',
            ],
            [
              'Ganaste Bs 100 en la semana',
              'Separar para reponer los ingredientes',
              'Gastarlo todo',
              'Prestarlo sin anotar',
            ],
            [
              'Quieres que te conozcan',
              'Hacer un letrero claro y una página en redes',
              'Gritar a los que pasan',
              'Hablar mal de la competencia',
            ],
            [
              'Tu vecino vende lo mismo',
              'Ofrecer algo distinto o mejor atención',
              'Pelear con él',
              'Vender a pérdida',
            ],
            [
              'Necesitas comprar en cantidad',
              'Comparar precios en el mercado mayorista',
              'Comprar en la tienda más cara',
              'Comprar sin mirar',
            ],
            ['Un cliente se queja', 'Escucharlo con respeto y resolver', 'Gritarle', 'Ignorarlo'],
            [
              'Llevas las cuentas del negocio',
              'Anotar cada venta y cada gasto',
              'Recordarlas de memoria',
              'No llevar cuentas',
            ],
          ],
        },
      ),
    ],
  },
}

// ═══════════════════════════════ 4.° DE SECUNDARIA ═══════════════════════════
const a4 = (area) => J(4, area)

const S4 = {
  lyc: {
    1: [
      a4('lyc')(
        'nexo',
        '🔗',
        '¿Qué nexo va?',
        'quehacer',
        'El nexo une las dos partes de la oración compuesta y les da sentido.',
        {
          pregunta: '¿Qué nexo va?',
          casos: [
            ['Estudié mucho, ___ aprobé.', 'por eso', 'pero', 'o'],
            ['Quería ir, ___ llovió.', 'pero', 'y', 'porque'],
            ['¿Vienes ___ te quedas?', 'o', 'pero', 'aunque'],
            ['No fue al colegio ___ estaba enfermo.', 'porque', 'pero', 'o'],
            ['Iré ___ me invitan.', 'si', 'pero', 'o'],
            ['Compré pan ___ leche.', 'y', 'pero', 'porque'],
            ['Corrió mucho; ___, no ganó.', 'sin embargo', 'por eso', 'o'],
            ['Salió temprano ___ no llegar tarde.', 'para', 'pero', 'o'],
            ['Lee ___ escribe muy bien.', 'y', 'porque', 'si'],
          ],
        },
      ),
    ],
  },
  mat: {
    0: [
      a4('mat')(
        'sistema',
        '✖️',
        'Resuelve el sistema',
        'quehacer',
        'Dos ecuaciones, dos incógnitas: un solo punto que cumple las dos.',
        {
          pregunta: 'Elige la respuesta.',
          casos: [
            ['x + y = 10 ; x − y = 2', 'x = 6, y = 4', 'x = 4, y = 6', 'x = 8, y = 2'],
            ['x + y = 7 ; x = 3', 'x = 3, y = 4', 'x = 4, y = 3', 'x = 3, y = 10'],
            ['2x + y = 8 ; x − y = 1', 'x = 3, y = 2', 'x = 2, y = 4', 'x = 1, y = 6'],
            ['x + 2y = 9 ; x = y', 'x = 3, y = 3', 'x = 9, y = 0', 'x = 1, y = 4'],
            ['3x − y = 5 ; x + y = 7', 'x = 3, y = 4', 'x = 4, y = 3', 'x = 2, y = 1'],
            [
              '10 animales entre gallinas y ovejas, con 28 patas',
              '4 ovejas y 6 gallinas',
              '6 ovejas y 4 gallinas',
              '5 ovejas y 5 gallinas',
            ],
            [
              '2 cuadernos y 1 lápiz: Bs 13; 1 cuaderno y 1 lápiz: Bs 8',
              'Cuaderno Bs 5 y lápiz Bs 3',
              'Cuaderno Bs 3 y lápiz Bs 5',
              'Cuaderno Bs 4 y lápiz Bs 4',
            ],
            [
              'Despejas una incógnita y la reemplazas en la otra ecuación',
              'Método de sustitución',
              'Método de igualación',
              'Método de reducción',
            ],
            [
              'Sumas o restas las ecuaciones para eliminar una incógnita',
              'Método de reducción',
              'Método de sustitución',
              'Método gráfico',
            ],
          ],
        },
      ),
    ],
    1: [
      a4('mat')(
        'complejos-op',
        '🌀',
        'Opera con complejos',
        'quehacer',
        'i² = −1: con eso se resuelve todo.',
        {
          pregunta: '¿Cuál es el resultado?',
          casos: [
            ['(3 + 2i) + (1 + 4i)', '4 + 6i', '3 + 8i', '4 + 2i'],
            ['(5 + 3i) − (2 + i)', '3 + 2i', '7 + 4i', '3 + 4i'],
            ['i²', '−1', '1', 'i'],
            ['2i × 3i', '−6', '6', '6i'],
            ['(1 + i)(1 − i)', '2', '0', '1'],
            ['El conjugado de 4 − 5i', '4 + 5i', '−4 + 5i', '−4 − 5i'],
            ['La parte real de 7 − 2i', '7', '−2', '2'],
            ['√(−9)', '3i', '−3', '9i'],
            ['(2 + i)²', '3 + 4i', '5', '4 + i'],
            ['El módulo de 3 + 4i', '5', '7', '1'],
          ],
        },
      ),
      a4('mat')(
        'tipo-complejo',
        '🔣',
        '¿Real, imaginario o complejo?',
        'canastas',
        'Un complejo a + bi tiene parte real (a) y parte imaginaria (b).',
        {
          pregunta: '¿Qué número es?',
          grupos: {
            'Real puro': '5|−3|√2|0,5',
            'Imaginario puro': '4i|−i|√(−16)|i√3',
            'Complejo (real e imaginario)': '2 + 3i|−1 − i|7 − 4i',
          },
        },
      ),
    ],
  },
  bio: {
    0: [
      a4('bio')(
        'cuida-huesos',
        '🦴',
        'Cuida huesos y músculos',
        'quehacer',
        'Huesos fuertes con calcio, sol y movimiento.',
        {
          pregunta: '¿Qué conviene?',
          casos: [
            [
              'Quieres tener huesos fuertes',
              'Tomar leche, comer queso y tomar sol',
              'Tomar gaseosa todos los días',
              'No moverte',
            ],
            [
              'Llevas la mochila al colegio',
              'En los dos hombros y no muy pesada',
              'En un solo hombro y llena',
              'Arrastrándola',
            ],
            [
              'Pasas horas sentado con el celular',
              'Sentarte derecho y pararte a estirar',
              'Encorvarte',
              'Echarte boca abajo',
            ],
            [
              'Te tuerces el tobillo',
              'Hielo, reposo y levantar el pie',
              'Seguir jugando',
              'Masajear fuerte',
            ],
            [
              'Un compañero se cae y no puede mover el brazo',
              'No moverlo y llamar a un adulto',
              'Jalarle el brazo',
              'Hacer que lo mueva',
            ],
            [
              'Vas a hacer ejercicio',
              'Calentar las articulaciones primero',
              'Saltar en frío',
              'Estirar con rebotes fuertes',
            ],
            [
              'Levantas algo pesado del piso',
              'Doblar las rodillas con la espalda recta',
              'Doblar la espalda',
              'Levantarlo con un brazo',
            ],
            [
              '¿Qué hace un músculo al contraerse?',
              'Se acorta y mueve el hueso',
              'Se alarga',
              'Se rompe',
            ],
          ],
        },
      ),
    ],
  },
  fis: {
    0: [
      a4('fis')(
        'mru',
        '🚌',
        'Problemas de movimiento',
        'quehacer',
        'MRU: distancia = velocidad × tiempo. MRUV: la velocidad cambia parejo.',
        {
          pregunta: '¿Cuál es la respuesta?',
          casos: [
            ['Un micro va a 60 km/h durante 2 h: ¿cuánto recorre?', '120 km', '30 km', '62 km'],
            ['Recorres 100 m en 20 s: ¿tu rapidez?', '5 m/s', '2000 m/s', '0,2 m/s'],
            [
              'Un auto parte del reposo con a = 2 m/s² durante 5 s: ¿su velocidad?',
              '10 m/s',
              '2,5 m/s',
              '7 m/s',
            ],
            ['En el MRU, la velocidad', 'Es constante', 'Aumenta siempre', 'Es cero'],
            ['En el MRUV, la aceleración', 'Es constante', 'Cambia sin parar', 'Siempre es cero'],
            [
              'Un ciclista pasa de 4 m/s a 10 m/s en 3 s: ¿su aceleración?',
              '2 m/s²',
              '6 m/s²',
              '3 m/s²',
            ],
            [
              'El teleférico recorre 2,4 km en 8 min: ¿su rapidez?',
              '300 m/min',
              '19,2 km/min',
              '3 m/min',
            ],
            ['Un objeto frena hasta detenerse: su aceleración es', 'Negativa', 'Positiva', 'Cero'],
            [
              'La pendiente de la gráfica posición-tiempo es',
              'La velocidad',
              'La aceleración',
              'La distancia',
            ],
          ],
        },
      ),
    ],
  },
  qui: {
    0: [
      a4('qui')(
        'atomo',
        '⚛️',
        'Partes del átomo y la tabla',
        'parejas',
        'Protones y neutrones en el núcleo; electrones alrededor.',
        {
          pregunta: CON,
          pares:
            'el protón=Partícula con carga positiva en el núcleo|el neutrón=Partícula sin carga en el núcleo|el electrón=Partícula con carga negativa que gira alrededor|el número atómico (Z)=La cantidad de protones|el número másico (A)=Protones más neutrones|un isótopo=Mismo elemento con distinto número de neutrones|un período=Fila horizontal de la tabla periódica|un grupo=Columna vertical de la tabla periódica|los gases nobles=Grupo 18: casi no reaccionan|los metales alcalinos=Grupo 1: reaccionan fuerte con el agua',
        },
      ),
    ],
  },
  cs: {
    0: [
      // Para revisar: fechas.
      a4('cs')(
        'fundacion',
        '🇧🇴',
        'Nace Bolivia',
        'parejas',
        'Bolivia nació en Chuquisaca el 6 de agosto de 1825.',
        {
          pregunta: CON,
          pares:
            'el 6 de agosto de 1825=Se firmó el Acta de la Independencia|Simón Bolívar=Primer presidente de Bolivia|Antonio José de Sucre=Segundo presidente; organizó el nuevo Estado|Andrés de Santa Cruz=Creó la Confederación Perú-Boliviana|1836=Año en que nace la Confederación|la batalla de Yungay=Derrota de 1839 que terminó con la Confederación|Chuquisaca=Ciudad donde se declaró la independencia|la Asamblea Deliberante=Reunión que decidió crear la república|el nombre «Bolivia»=Homenaje a Simón Bolívar',
        },
      ),
      // Para revisar: obras de cada gobierno.
      a4('cs')(
        'gobiernos',
        '📜',
        '¿Qué gobierno lo hizo?',
        'canastas',
        'Los tres primeros gobiernos armaron el nuevo país.',
        {
          pregunta: '¿En qué gobierno pasó?',
          grupos: {
            'Bolívar (1825)':
              'Gobernó solo unos meses|Redactó la primera Constitución|Impulsó escuelas con Simón Rodríguez',
            'Sucre (1826-1828)':
              'Ordenó la hacienda del Estado|Cerró conventos y abrió colegios|Dejó el poder tras el motín de 1828',
            'Santa Cruz (1829-1839)':
              'Dictó los códigos civil y penal|Formó la Confederación Perú-Boliviana|Fundó la universidad de La Paz|Fundó la universidad de Cochabamba',
          },
        },
      ),
    ],
  },
  cos: {
    0: [
      a4('cos')(
        'escuela-filo',
        '🏛️',
        '¿De quién es esta idea?',
        'canastas',
        'Los presocráticos buscaban el origen de todo; después vinieron tres grandes.',
        {
          pregunta: '¿A quién corresponde?',
          grupos: {
            Presocráticos:
              'Tales: el origen es el agua|Anaxímenes: el origen es el aire|Pitágoras: los números|Demócrito: los átomos',
            Sócrates: 'El diálogo que hace preguntas (mayéutica)|«Conócete a ti mismo»',
            Platón: 'El mito de la caverna|Fundó la Academia',
            Aristóteles: 'Fundó el Liceo|Fue maestro de Alejandro Magno|La lógica y el silogismo',
          },
        },
      ),
      a4('cos')(
        'rama-filo',
        '❓',
        '¿Qué rama lo pregunta?',
        'quehacer',
        'La filosofía tiene una rama para cada gran pregunta.',
        {
          pregunta: '¿Qué rama de la filosofía lo estudia?',
          casos: [
            ['¿Qué es lo bueno y lo malo?', 'Ética', 'Lógica', 'Estética'],
            ['¿Qué es lo bello?', 'Estética', 'Ética', 'Política'],
            ['¿Cómo razonar sin errores?', 'Lógica', 'Estética', 'Ética'],
            ['¿Qué podemos conocer y cómo?', 'Teoría del conocimiento', 'Estética', 'Política'],
            ['¿Cuál es la mejor forma de gobierno?', 'Filosofía política', 'Lógica', 'Estética'],
            ['¿Qué es el ser, lo que existe?', 'Metafísica', 'Ética', 'Lógica'],
            ['¿Qué es el ser humano?', 'Antropología filosófica', 'Lógica', 'Estética'],
            [
              '¿Qué hace verdadera a una teoría científica?',
              'Filosofía de la ciencia',
              'Estética',
              'Ética',
            ],
          ],
        },
      ),
    ],
  },
  val: {
    0: [
      a4('val')(
        'derechos-caso',
        '⚖️',
        'Derechos y deberes en la vida real',
        'quehacer',
        'La Constitución y el Código Niña, Niño y Adolescente protegen a todos.',
        {
          pregunta: 'Elige la respuesta.',
          casos: [
            [
              'Un niño de 11 años trabaja todo el día y no va a la escuela',
              'Se vulnera su derecho a la educación',
              'Es normal',
              'Es su deber',
            ],
            [
              'Una adolescente quiere opinar en una reunión familiar',
              'Tiene derecho a ser escuchada',
              'Debe callarse por ser menor',
              'Solo si ya cumplió 18',
            ],
            [
              'Un estudiante rompe el pupitre a propósito',
              'Incumple su deber de cuidar lo de todos',
              'Ejerce un derecho',
              'No pasa nada',
            ],
            [
              'A un niño lo castigan con golpes en casa',
              'Es violencia: se avisa a la Defensoría de la Niñez',
              'Es educación',
              'Es un asunto privado',
            ],
            [
              '¿Qué quiere decir «ama suwa»?',
              'No seas ladrón',
              'No seas flojo',
              'No seas mentiroso',
            ],
            [
              '¿Qué quiere decir «ama llulla»?',
              'No seas mentiroso',
              'No seas ladrón',
              'No seas flojo',
            ],
            [
              '¿Qué quiere decir «ama qhilla»?',
              'No seas flojo',
              'No seas mentiroso',
              'No seas ladrón',
            ],
            [
              'No dejan entrar a una estudiante por usar pollera',
              'Es discriminación: todos son iguales ante la ley',
              'Está bien',
              'Es una regla del colegio',
            ],
          ],
        },
      ),
    ],
  },
  ing: {
    0: [
      a4('ing')(
        'town',
        '🏘️',
        'Places in town',
        'parejas',
        'Los lugares de la comunidad en inglés.',
        {
          pregunta: INGLES,
          pares:
            'bakery=panadería|library=biblioteca|drugstore=farmacia|bus stop=parada de micro|market=mercado|square=plaza|police station=estación de policía|bank=banco|church=iglesia|post office=correo',
        },
      ),
      a4('ing')(
        'directions',
        '🧭',
        'Give directions',
        'quehacer',
        'Izquierda, derecha, al lado, enfrente: así se guía a alguien.',
        {
          pregunta: 'Choose the right answer.',
          casos: [
            ['«Gira a la izquierda»', 'Turn left', 'Turn right', 'Go straight'],
            ['«Sigue derecho»', 'Go straight', 'Turn left', 'Go back'],
            [
              '«Está al lado del banco»',
              'It’s next to the bank',
              'It’s behind the bank',
              'It’s far from the bank',
            ],
            [
              '«Está entre la iglesia y el mercado»',
              'It’s between the church and the market',
              'It’s on the church',
              'It’s opposite the market',
            ],
            [
              '«Está frente a la plaza»',
              'It’s opposite the square',
              'It’s next to the square',
              'It’s under the square',
            ],
            [
              '«Gira a la derecha en la esquina»',
              'Turn right at the corner',
              'Turn left at the corner',
              'Go straight at the corner',
            ],
            [
              'Someone asks: Where is the library?',
              'It’s on Bolívar Street.',
              'I’m fine, thanks.',
              'It’s three o’clock.',
            ],
            ['«Cruza la calle»', 'Cross the street', 'Close the street', 'Turn the street'],
            [
              '«Está detrás del colegio»',
              'It’s behind the school',
              'It’s in front of the school',
              'It’s next to the school',
            ],
          ],
        },
      ),
    ],
  },
  mus: {
    0: [
      // Para revisar: origen de cada danza.
      a4('mus')(
        'danza-que',
        '💃',
        '¿Qué danza es?',
        'parejas',
        'Cada danza cuenta una historia de su pueblo.',
        {
          pregunta: '¿Qué es {a}?',
          pares:
            'la Diablada=Lucha del arcángel Miguel contra los diablos, de Oruro|la Morenada=Danza de pasos lentos con matracas|la Kullawada=Danza de los hilanderos con su rueca|el Tinku=Encuentro ritual del norte de Potosí|la Cueca=Danza de pañuelo en pareja|el Taquirari=Danza alegre del Oriente|la Chovena=Danza de los pueblos de Moxos|los Caporales=Danza creada en La Paz en 1969, inspirada en el capataz|la Llamerada=Representa a los pastores de llamas|los Tobas=Recuerda a los guerreros de tierras bajas',
        },
      ),
      // Para revisar: fiestas y fechas.
      a4('mus')(
        'fiestas',
        '🎉',
        'Fiestas y entradas',
        'quehacer',
        'Las grandes fiestas de Bolivia son patrimonio de todos.',
        {
          pregunta: 'Elige la respuesta.',
          casos: [
            [
              '¿Dónde es el Carnaval de la Diablada, patrimonio de la humanidad?',
              'Oruro',
              'Sucre',
              'Tarija',
            ],
            [
              '¿Qué entrada paceña es patrimonio de la humanidad desde 2019?',
              'El Gran Poder',
              'Urkupiña',
              'El Anata',
            ],
            ['¿Dónde es la fiesta de Urkupiña?', 'Quillacollo, Cochabamba', 'Potosí', 'Riberalta'],
            ['¿De dónde es el Tinku?', 'Del norte de Potosí', 'De Pando', 'De Santa Cruz'],
            ['¿Qué instrumentos acompañan la Cueca?', 'Guitarra y charango', 'Zampoñas', 'Tarkas'],
            ['¿Dónde es la fiesta de San Roque con los Chunchos?', 'Tarija', 'Oruro', 'Cobija'],
            [
              '¿Con qué marca el ritmo la Morenada?',
              'Con matracas',
              'Con charangos',
              'Con violines',
            ],
            ['¿Cuál es una danza del Oriente?', 'Taquirari', 'Kullawada', 'Tinku'],
          ],
        },
      ),
    ],
  },
  art: {
    0: [
      a4('art')(
        'perspectiva',
        '🛣️',
        'Perspectiva y marcas',
        'parejas',
        'La perspectiva da profundidad; una marca se reconoce de un vistazo.',
        {
          pregunta: CON,
          pares:
            'la línea del horizonte=Línea a la altura de los ojos del que mira|el punto de fuga=Donde parecen juntarse las líneas paralelas|la perspectiva de un punto=Un solo punto de fuga: vista de frente|la perspectiva de dos puntos=Dos puntos de fuga: vista desde una esquina|la perspectiva aérea=Lo lejano se ve más claro y azulado|un logotipo=Marca hecha solo con letras|un isotipo=Marca hecha solo con un dibujo|un isologotipo=Dibujo y letras juntos que no se separan|la paleta de colores=Los pocos colores que usa una marca',
        },
      ),
      a4('art')(
        'logo-bueno',
        '✨',
        'Diseñar con perspectiva',
        'quehacer',
        'Lo simple se recuerda; lo lejano se achica y se aclara.',
        {
          pregunta: '¿Qué conviene?',
          casos: [
            [
              'Un buen logotipo debe ser',
              'Simple y fácil de recordar',
              'Lleno de detalles',
              'De muchos colores',
            ],
            [
              'Tu logo se ve borroso en tamaño chico',
              'Simplificar las formas',
              'Agregar más sombras',
              'Usar letra más fina',
            ],
            [
              'Diseñas el logo de una panadería',
              'Usar una forma que recuerde al pan',
              'Dibujar un auto',
              'Usar letras que no se leen',
            ],
            [
              'El logo debe funcionar en blanco y negro',
              'Probarlo en un solo color',
              'Usarlo solo a color',
              'No importa',
            ],
            [
              'Quieres que una calle se vea lejos',
              'Llevar sus bordes al punto de fuga',
              'Dibujar los bordes paralelos',
              'Hacerla más ancha al fondo',
            ],
            [
              'Dibujas un edificio visto desde la esquina',
              'Usar dos puntos de fuga',
              'Usar un solo punto de fuga',
              'No usar punto de fuga',
            ],
            [
              'Pintas las montañas del fondo',
              'Más claras y azuladas',
              'Más oscuras que las de adelante',
              'Con más detalle',
            ],
            [
              'Copias el logo de una marca famosa',
              'Está mal: hay que crear uno propio',
              'Está bien si cambias un color',
              'Está bien siempre',
            ],
          ],
        },
      ),
    ],
  },
  ef: {
    0: [
      a4('ef')(
        'droga-dano',
        '🚫',
        '¿Qué daño hace?',
        'parejas',
        'Ninguna droga ayuda al deportista.',
        {
          pregunta: CON,
          pares:
            'el tabaco=Daña los pulmones y causa cáncer|el alcohol=Afecta el hígado y los reflejos|la marihuana=Afecta la memoria y la concentración|los esteroides=Dañan el corazón y el hígado|las bebidas energizantes en exceso=Aceleran el corazón y quitan el sueño|el doping=Hacer trampa con sustancias prohibidas|el control antidoping=Examen de orina o sangre al deportista|la presión de grupo=Cuando los amigos te empujan a consumir|la nicotina=Sustancia del cigarro que crea adicción',
        },
      ),
    ],
  },
}

export const AGREGAR_SEC_34 = { 3: S3, 4: S4 }
