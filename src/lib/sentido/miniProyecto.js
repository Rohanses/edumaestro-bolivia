import { bancoSentido, temaConSentido } from './index.js'

/**
 * Función 3 del plan «¿Para qué me sirve?» (29-12-2026): un mini proyecto
 * comunitario por trimestre, que se arma en la Producción de los tres PDC del
 * trimestre, una fase por PDC.
 *
 * POR QUÉ ASÍ. El Art. 5 de la RM 0001/2026 hizo que el PDC «sustituya y unifique»
 * la intencionalidad del PSP, y a nivel de unidad educativa esas actividades
 * pasaron al POA. Por eso el proyecto NO es una sección nueva del PDC (sería
 * volver a meter el PSP, el error ya cometido una vez): es una línea más en la
 * Producción de la última semana, como el «Producto integrador» de
 * arreglosPDC.js, rotulada «articulado al POA de la unidad educativa».
 *
 * El proyecto sale de los temas del PDC: cada tema del banco de su área cae en
 * una familia de proyectos (el agua, la energía, la seguridad vial…) y gana la
 * familia con más semanas. La fase es el número del PDC en el trimestre.
 */

export const MARCA_MINI_PROYECTO = 'Mini proyecto comunitario del trimestre'

const FASES = [
  (p) => `investigamos ${p.problema} y juntamos ${p.datos}`,
  (p) => `analizamos los datos con lo aprendido y armamos ${p.producto}`,
  (p) => `presentamos ${p.producto} a ${p.publico} y recogemos sus opiniones`,
]

const P = (id, temas, titulo, problema, datos, producto, publico) => ({
  id,
  temas,
  titulo,
  problema,
  datos,
  producto,
  publico,
})

const MATEMATICA = [
  P(
    'prestamos',
    ['interes-compuesto', 'interes-simple', 'porcentaje', 'proporcionalidad', 'sucesiones'],
    'Antes de firmar un préstamo',
    'cuánto termina pagando una familia por un préstamo o una compra a plazos',
    'las condiciones de tres préstamos o créditos reales del barrio (monto, interés, plazo)',
    'una guía de una página con la cuenta hecha para tres montos',
    'las familias del curso',
  ),
  P(
    'tarifas',
    [
      'funcion-lineal',
      'recta-analitica',
      'sistemas-ecuaciones',
      'inecuaciones',
      'ecuaciones',
      'programacion-lineal',
      'matrices',
    ],
    '¿Qué tarifa nos conviene?',
    'qué plan de datos, de transporte o de servicio le conviene a cada familia',
    'las tarifas de dos o tres opciones y el consumo de diez familias',
    'gráficas que muestran desde cuánto consumo conviene cada opción',
    'las familias en la reunión de curso',
  ),
  P(
    'encuesta',
    ['estadistica', 'inferencial', 'probabilidad', 'combinatoria'],
    'La encuesta del barrio',
    'un problema que preocupa a los vecinos (basura, agua, transporte, seguridad)',
    'las respuestas de una encuesta corta a por lo menos 30 vecinos',
    'un informe con tablas, gráficos y lo que concluimos',
    'la junta vecinal o la dirección del colegio',
  ),
  P(
    'espacio',
    [
      'perimetro-area',
      'cuerpos-volumen',
      'pitagoras',
      'triangulos',
      'angulos',
      'trigonometria-rectangulos',
      'oblicuangulos',
      'segmentos-rectas',
      'medida-angulos',
      'plano-cartesiano',
      'distancia-coordenadas',
      'vectores',
    ],
    'Medimos y mejoramos un espacio del colegio',
    'un espacio del colegio que hace falta arreglar (patio, huerto, rampa, tanque)',
    'las medidas reales del lugar y los precios de los materiales',
    'un plano a escala con el presupuesto del arreglo',
    'la dirección y la junta escolar',
  ),
  P(
    'modelo',
    [
      'exponencial',
      'logaritmos',
      'funciones',
      'derivadas',
      'integrales',
      'limites',
      'cuadratica',
      'parabola',
      'funciones-trigonometricas',
    ],
    'Un cambio de mi comunidad en una gráfica',
    'algo de la comunidad que crece, baja o se repite (la población, el agua del tanque, la temperatura)',
    'datos de varios días, meses o años, medidos o pedidos a una institución',
    'una gráfica con la fórmula que mejor la describe y una predicción',
    'el curso y las familias en la feria del colegio',
  ),
]
const MATEMATICA_GENERAL = P(
  'tienda',
  [],
  'La tienda del curso',
  'cuánto hay que invertir y cobrar para que un emprendimiento del curso no pierda',
  'los costos de los insumos y lo que pagarían los compañeros',
  'un plan de negocio de una página con precios, costos y ganancia',
  'la dirección y las familias en la feria productiva',
)

const FISICA = [
  P(
    'energia',
    [
      'circuitos',
      'potencia-electrica',
      'kirchhoff',
      'capacitores',
      'electrostatica',
      'magnetismo',
      'induccion-motores',
      'energia-renovable',
    ],
    'Ahorro de energía en el colegio',
    'cuánta electricidad se gasta en el colegio y dónde se desperdicia',
    'la potencia de focos y aparatos y las horas que pasan prendidos',
    'un informe con el consumo calculado y tres medidas de ahorro',
    'la dirección y la junta escolar',
  ),
  P(
    'vial',
    [
      'mru',
      'mruv',
      'caida-libre',
      'tiro-parabolico',
      'movimiento',
      'vectores',
      'newton',
      'rozamiento',
      'cantidad-movimiento',
      'fuerzas',
      'dinamica-circular',
      'movimiento-circular',
      'gravitacion',
    ],
    'Seguridad vial frente al colegio',
    'qué tan rápido pasan los vehículos frente al colegio y cuánto tardan en frenar',
    'tiempos y distancias medidos con cronómetro y cinta métrica, sin bajar a la calzada',
    'afiches que explican con la física por qué hay que bajar la velocidad y usar casco',
    'los vecinos, los choferes y la policía de tránsito',
  ),
  P(
    'agua',
    ['presion', 'pascal', 'arquimedes', 'densidad', 'hidrodinamica'],
    'El agua del colegio: caudal y fugas',
    'cuánta agua llega al colegio y cuánta se pierde en grifos y tanques',
    'el caudal de los grifos medido con un balde y un cronómetro, y las fugas encontradas',
    'un mapa de fugas con los litros que se pierden por día',
    'la dirección y el personal de mantenimiento',
  ),
  P(
    'calor',
    ['temperatura', 'dilatacion', 'calorimetria', 'transmision-calor', 'termodinamica'],
    'Una casa más abrigada',
    'por qué algunas aulas o casas se enfrían tanto en invierno',
    'temperaturas medidas dentro y fuera, y materiales que aíslan (adobe, paja, plastoformo)',
    'una propuesta de aislamiento con materiales del lugar y su costo',
    'las familias y la dirección del colegio',
  ),
  P(
    'ruido',
    [
      'sonido',
      'ondas',
      'luz',
      'espejos',
      'lentes-refraccion',
      'ondas-electromagneticas',
      'telecomunicaciones',
    ],
    'El mapa del ruido y la luz del barrio',
    'dónde hay demasiado ruido o poca luz en el barrio y cómo afecta',
    'mediciones de sonido con una aplicación del celular y de luz en varios puntos y horas',
    'un mapa del barrio con los puntos medidos y recomendaciones',
    'la junta vecinal',
  ),
  P(
    'maquinas',
    ['maquinas-simples', 'equilibrio', 'hooke', 'trabajo-energia'],
    'Una herramienta mejor para la comunidad',
    'un trabajo pesado de la casa, el campo o el mercado que se podría aliviar',
    'cuánta fuerza y tiempo pide hoy ese trabajo',
    'un prototipo con palancas, poleas o planos inclinados y la ventaja calculada',
    'las familias en la feria productiva',
  ),
]
const FISICA_GENERAL = P(
  'oficios',
  [],
  'La física en los oficios de mi barrio',
  'dónde usan la física los trabajadores del barrio (mecánico, electricista, albañil)',
  'entrevistas cortas a tres trabajadores y fotos de sus herramientas',
  'una muestra con lo que cada oficio hace y la física que hay detrás',
  'el curso y las familias en la feria del colegio',
)

const QUIMICA = [
  P(
    'agua-suelo',
    ['agua', 'soluciones', 'ph-acidos-bases', 'coligativas', 'mezclas', 'analitica'],
    'Cómo están el agua y la tierra del barrio',
    'si el agua y la tierra de los huertos del barrio son aptas para beber o sembrar',
    'el pH medido con un indicador de repollo morado en muestras de agua y suelo',
    'una tabla de resultados con recomendaciones para cada dueño',
    'las familias dueñas de los huertos y la junta vecinal',
  ),
  P(
    'plastico',
    [
      'plasticos-polimeros',
      'carbono-organica',
      'hidrocarburos',
      'organica-oxigenada',
      'organica-nitrogenada',
      'petroleo',
      'ambiental',
    ],
    'Menos plástico en el colegio',
    'cuánto plástico se bota en el colegio y qué se podría reciclar',
    'el peso y el tipo de plástico juntado en una semana',
    'una campaña con puntos de acopio y una idea de reutilización',
    'todo el colegio en la formación',
  ),
  P(
    'alimentos',
    ['alimentos', 'biomoleculas', 'farmaceutica', 'cinetica', 'termoquimica', 'equilibrio'],
    'Conservamos los alimentos de la comunidad',
    'cómo se conservan los alimentos en las casas sin refrigerador',
    'qué métodos usan diez familias (sal, secado, chuño, encurtido) y cuánto duran',
    'un recetario explicado con la química de cada método',
    'las familias en la feria productiva',
  ),
  P(
    'limpieza',
    [
      'hidruros',
      'hidroxidos',
      'oxacidos',
      'sales',
      'nomenclatura',
      'oxidos',
      'redox',
      'electrolisis',
    ],
    'Productos de limpieza seguros en casa',
    'qué productos químicos hay en las casas y cuáles son peligrosos juntos',
    'las fórmulas y advertencias de las etiquetas de diez productos',
    'una cartilla de uso seguro con lo que nunca se mezcla',
    'las familias del curso',
  ),
  P(
    'compost',
    ['urea-fertilizantes', 'estequiometria', 'cambios-quimicos'],
    'Abono para el huerto',
    'cómo abonar el huerto del colegio o de casa sin gastar ni dañar la tierra',
    'la cantidad de restos de comida del colegio y cuánto abono necesita el huerto',
    'una compostera funcionando con su registro de temperatura y peso',
    'la dirección y las familias',
  ),
  P(
    'pilas',
    ['litio-pilas', 'combustibles', 'nuclear', 'gases'],
    'Pilas y combustibles: dónde van a parar',
    'qué pasa con las pilas usadas y el humo de los combustibles en el barrio',
    'cuántas pilas usan las familias al año y qué combustibles usan para cocinar',
    'un punto de acopio de pilas y una cartilla sobre ventilación al cocinar',
    'todo el colegio y los vecinos',
  ),
]
const QUIMICA_GENERAL = P(
  'region',
  [],
  'La química de mi región',
  'qué minerales y productos químicos se sacan o se fabrican en la región',
  'información de dos industrias, minas o productores cercanos',
  'una muestra con cada producto, su fórmula y su uso',
  'el curso y las familias en la feria del colegio',
)

const BIOLOGIA = [
  P(
    'bio-agua',
    ['agua', 'ambiente', 'microorganismos'],
    'El agua que tomamos en el barrio',
    'no sabemos de dónde viene el agua del barrio ni si está limpia en todas las casas',
    'el origen del agua, cómo se guarda en las casas (turriles, tanques) y señales de contaminación',
    'un mapa del recorrido del agua y una guía para guardarla limpia',
    'las familias y la junta vecinal',
  ),
  P(
    'bio-dengue',
    ['enfermedades-infecciosas', 'inmunologia-vacunas', 'salud-comunitaria', 'microorganismos'],
    'Un barrio sin criaderos de mosquitos',
    'en época de lluvia aparecen mosquitos y enfermedades como el dengue',
    'cuántos recipientes con agua estancada hay en las casas y patios de una cuadra',
    'una campaña casa por casa con volantes y un mapa de criaderos',
    'los vecinos y el centro de salud',
  ),
  P(
    'bio-alimentacion',
    ['nutricion-humana', 'digestivo', 'biomoleculas', 'metabolismo', 'endocrino'],
    'Lo que come el curso',
    'muchos estudiantes llegan sin desayuno o comen sólo golosinas en el recreo',
    'una encuesta de desayuno y recreo del curso y lo que vende el kiosco',
    'una propuesta de recreo saludable con precios',
    'la dirección, el kiosco y las familias',
  ),
  P(
    'bio-huerto',
    ['plantas', 'fotosintesis', 'suelo-compost', 'plagas-agricultura', 'ciclos-biogeoquimicos'],
    'El huerto y el compost del colegio',
    'el colegio bota restos orgánicos y tiene espacio sin aprovechar',
    'cuántos kilos de restos orgánicos salen por semana y qué plantas crecen en la zona',
    'una compostera y un pequeño huerto con su registro',
    'otros cursos y las familias',
  ),
  P(
    'bio-biodiversidad',
    [
      'biodiversidad',
      'ecosistemas',
      'animales',
      'cadenas-troficas',
      'clasificacion',
      'leyes-ambientales',
    ],
    'Los seres vivos de nuestra zona',
    'no conocemos las plantas y animales que viven cerca del colegio ni cuáles están en peligro',
    'un inventario con dibujos o fotos de plantas, aves e insectos de la zona',
    'una guía ilustrada de especies con su nombre común y científico',
    'la comunidad educativa en la feria',
  ),
  P(
    'bio-clima',
    ['cambio-climatico', 'geografia', 'astronomia', 'calor-temperatura', 'tierra-relieve', 'mapas'],
    'Nuestro mapa de riesgos',
    'la zona sufre heladas, inundaciones, sequías o deslizamientos y no siempre estamos preparados',
    'registros del clima del curso y relatos de las familias sobre desastres pasados',
    'un mapa de riesgos del barrio con recomendaciones',
    'la unidad educativa y la junta vecinal',
  ),
]

const BIOLOGIA_GENERAL = P(
  'bio-salud',
  [],
  'La salud de nuestra comunidad',
  'hay enfermedades y hábitos que afectan a las familias del barrio',
  'una encuesta breve a las familias sobre salud y hábitos',
  'una feria de salud con un stand por grupo',
  'las familias y el centro de salud',
)

const SOCIALES = [
  P(
    'cs-memoria',
    [
      'bolivia-hoy',
      'revolucion-1952',
      'dictaduras',
      'guerra-chaco',
      'guerra-pacifico',
      'historia-metodo',
      'bolivia-siglo-xix',
      'estano-mineria',
      'independencia',
      'rebeliones-indigenas',
    ],
    'La memoria del barrio',
    'la historia del barrio y de sus familias sólo la saben los mayores y se está perdiendo',
    'entrevistas a tres o más abuelos o vecinos antiguos, fotos y documentos que guarden las familias',
    'una línea del tiempo del barrio con los relatos y las fotos, unida a la historia de Bolivia',
    'las familias y la junta vecinal',
  ),
  P(
    'cs-patrimonio',
    [
      'pueblos-culturas',
      'tiwanaku-aymara',
      'tawantinsuyu',
      'misiones',
      'llanos-moxos',
      'astronomia-andina',
      'colonia',
      'potosi-mita',
      'esclavitud-afro',
      'mesoamerica',
      'antiguedad',
      'prehistoria',
    ],
    'El patrimonio que tenemos cerca',
    'hay lugares, fiestas, comidas o saberes de la zona que nadie explica a los visitantes ni a los más jóvenes',
    'un inventario de lugares, fiestas y saberes de la zona, con su origen contado por la comunidad',
    'una guía o un recorrido explicado por el curso',
    'otros cursos, las familias y los visitantes',
  ),
  P(
    'cs-derechos',
    [
      'derechos-humanos',
      'violencia-genero',
      'mujer-derechos',
      'trata',
      'juventud',
      'etica-valores',
    ],
    'Conocer nuestros derechos',
    'muchos jóvenes y familias no saben a dónde acudir ante la violencia, la discriminación o el abuso laboral',
    'una encuesta breve al colegio sobre qué derechos y qué lugares de denuncia conocen',
    'una cartilla con los derechos, las leyes y los números y lugares de denuncia de la zona',
    'los estudiantes del colegio y sus familias',
  ),
  P(
    'cs-ciudadania',
    [
      'democracia-estado',
      'tributos',
      'globalizacion',
      'america-latina',
      'ilustracion-revoluciones',
    ],
    'Una propuesta para el municipio',
    'el barrio tiene un problema (alumbrado, basura, transporte, seguridad) y nadie lo presenta a las autoridades',
    'una encuesta a los vecinos para elegir el problema y saber cuántos lo sufren',
    'una carta con datos y una propuesta, presentada a la junta vecinal o al municipio',
    'la junta vecinal y el gobierno municipal',
  ),
  P(
    'cs-mapa',
    ['geografia', 'cartografia', 'tiempo-geologico'],
    'El mapa de nuestra zona',
    'no hay un mapa sencillo de la zona que muestre servicios, riesgos y lugares importantes',
    'recorridos con coordenadas del celular o croquis de calles, servicios y zonas de riesgo',
    'un mapa a escala con leyenda, para la unidad educativa',
    'la unidad educativa y la junta vecinal',
  ),
  P(
    'cs-economia',
    [
      'economia',
      'revolucion-industrial',
      'guerras-agua-gas',
      'goma-acre',
      'guerras-mundiales',
      'edad-media-islam',
      'renacimiento-exploraciones',
    ],
    'La economía de nuestro mercado',
    'los precios suben y no sabemos de dónde viene lo que compramos ni cuánto queda a quien lo produce',
    'precios de cinco productos durante el trimestre y de dónde vienen, preguntando a los vendedores',
    'un informe con gráficos de precios y del recorrido de cada producto',
    'las familias y los comerciantes del mercado',
  ),
  P(
    'cs-madre-tierra',
    ['agua', 'madre-tierra'],
    'Defendemos la Madre Tierra',
    'hay basura, quema o agua contaminada cerca y casi nadie sabe que la ley protege a la Madre Tierra',
    'fotos y registro de los puntos dañados y lo que dicen las Leyes 071 y 300',
    'una campaña con afiches y una denuncia o pedido a la autoridad que corresponda',
    'los vecinos y la autoridad ambiental del municipio',
  ),
]

const SOCIALES_GENERAL = P(
  'cs-historia-barrio',
  [],
  'Nuestra comunidad en la historia',
  'lo que se estudia en Ciencias Sociales parece lejano de la vida del barrio',
  'relatos de las familias sobre cómo los hechos del tema llegaron a su vida',
  'una exposición con los relatos y una línea del tiempo',
  'las familias en la feria del colegio',
)

const LENGUAJE = [
  P(
    'cyl-radio',
    ['radio-audiovisual', 'periodismo', 'oratoria', 'medios-critica'],
    'La radio o el noticiero del colegio',
    'lo que pasa en el colegio y el barrio no se cuenta, o se cuenta con rumores',
    'entrevistas a estudiantes, maestros y vecinos sobre un tema que preocupe a la comunidad',
    'un programa de radio o un noticiero grabado de 10 minutos',
    'la unidad educativa y la radio comunitaria de la zona',
  ),
  P(
    'cyl-noticias-falsas',
    ['medios-critica', 'redes-digital', 'violencia-digital', 'argumentacion'],
    'Cazadores de noticias falsas',
    'en los grupos de las familias circulan noticias falsas y cadenas que asustan o engañan',
    'diez mensajes reenviados en grupos de familia y lo que dicen fuentes serias de cada uno',
    'una guía de bolsillo para verificar antes de reenviar, con los casos revisados',
    'las familias del curso',
  ),
  P(
    'cyl-memoria-oral',
    [
      'literatura-originaria',
      'narrativa',
      'literatura-boliviana',
      'lenguas-bolivia',
      'literatura-chaco',
    ],
    'Los cuentos de nuestros abuelos',
    'los cuentos, leyendas y dichos que saben los mayores no están escritos y se están perdiendo',
    'relatos grabados a abuelos y vecinos, si se puede en su idioma originario',
    'un libro del curso con los relatos escritos e ilustrados',
    'las familias y la biblioteca del colegio',
  ),
  P(
    'cyl-textos-utiles',
    ['textos-administrativos', 'texto-redaccion', 'puntuacion', 'ortografia', 'acentuacion'],
    'Textos que sirven a la comunidad',
    'vecinos y familias necesitan escribir solicitudes, cartas o actas y no saben cómo',
    'los trámites que más hacen las familias y modelos reales de esos textos',
    'un cuadernillo de modelos de solicitud, carta, acta y hoja de vida',
    'las familias y la junta vecinal',
  ),
  P(
    'cyl-teatro',
    ['teatro', 'poesia', 'corrientes-literarias', 'generos-literarios'],
    'Teatro para decir algo',
    'hay un problema en el colegio o el barrio (basura, acoso, alcohol) del que nadie quiere hablar',
    'una encuesta breve al colegio para elegir el problema y conocer cómo se vive',
    'una obra corta o un sociodrama presentado ante el colegio',
    'la comunidad educativa',
  ),
  P(
    'cyl-investigacion',
    ['investigacion', 'texto-cientifico', 'gramatica', 'razonamiento-verbal', 'comunicacion'],
    'Cómo hablamos en el barrio',
    'usamos palabras y expresiones propias de la zona que nadie ha registrado',
    'una lista de palabras y dichos de la zona recogida en encuestas y entrevistas',
    'un pequeño diccionario del barrio con el origen y el uso de cada palabra',
    'las familias en la feria del colegio',
  ),
]

const LENGUAJE_GENERAL = P(
  'cyl-lectura',
  [],
  'Leemos en comunidad',
  'pocos estudiantes y familias leen por gusto',
  'una encuesta del curso sobre qué y cuánto se lee en casa',
  'una feria del libro o una tarde de lectura en voz alta',
  'las familias y otros cursos',
)

const INGLES = [
  P(
    'le-turismo',
    ['turismo-bolivia', 'cultura-bolivia', 'comida', 'saludos', 'numeros'],
    'Guía bilingüe de nuestra zona',
    'los visitantes que llegan a la zona no encuentran información en inglés',
    'una lista de lugares, comidas y fiestas de la zona con lo que un turista necesita saber',
    'una guía o unos carteles bilingües castellano-inglés',
    'la unidad educativa, el municipio y los negocios de la zona',
  ),
  P(
    'le-tecnologia',
    ['internet-tecnologia', 'ciberacoso', 'traduccion', 'gramatica'],
    'El inglés de la pantalla',
    'muchos en la familia no entienden los menús y avisos en inglés del celular y caen en engaños',
    'los veinte mensajes y botones en inglés que más aparecen en celulares y páginas',
    'un glosario ilustrado y un taller corto para las familias',
    'las familias del curso',
  ),
  P(
    'le-salud',
    ['salud', 'emociones', 'ambiente', 'lenguaje-igualdad'],
    'Campaña bilingüe de salud y ambiente',
    'hay hábitos de salud o de cuidado del ambiente que la comunidad descuida',
    'una encuesta breve sobre el hábito elegido en el curso y el barrio',
    'afiches o un video corto en inglés y castellano con la campaña',
    'el colegio y el centro de salud',
  ),
  P(
    'le-oficios',
    ['trabajo-oficios', 'futuro-condicional', 'escritura-oratoria', 'pasado', 'presente'],
    'Entrevistas de trabajo en inglés',
    'los egresados no se sienten preparados para una entrevista o una beca en inglés',
    'preguntas reales de entrevistas y becas y las palabras de cada oficio',
    'una hoja de vida en inglés por estudiante y una entrevista simulada grabada',
    'los cursos que egresan y las familias',
  ),
]

const INGLES_GENERAL = P(
  'le-canciones',
  [],
  'Nuestra comunidad en inglés',
  'la comunidad casi nunca escucha ni usa el inglés que se aprende en el colegio',
  'frases de la vida diaria del barrio traducidas por el curso',
  'una presentación con canciones, diálogos y carteles en inglés',
  'las familias en la feria del colegio',
)

const EDUCACION_FISICA = [
  P(
    'ef-torneo',
    ['reglamento-arbitraje', 'tactica', 'futbol', 'voleibol', 'baloncesto', 'equidad-valores'],
    'Nuestro torneo justo',
    'en los campeonatos del barrio o del colegio hay peleas, árbitros que nadie respeta y equipos que nunca juegan',
    'cuántos estudiantes juegan, cuántos quedan afuera y qué problemas hubo en el último campeonato',
    'un torneo intercursos organizado por el curso, con reglamento, planillas y árbitros formados',
    'la unidad educativa',
  ),
  P(
    'ef-salud',
    ['condicion-fisica', 'nutricion', 'salud-comunitaria', 'drogas-doping'],
    'Movernos más, comer mejor',
    'muchos estudiantes no llegan a 60 minutos de actividad física al día y comen mal en el recreo',
    'medidas de IMC y tests sencillos del curso al inicio y al final del trimestre, y una encuesta de hábitos',
    'un informe con los cambios del curso y un plan de pausas activas para el colegio',
    'la dirección, las familias y el centro de salud',
  ),
  P(
    'ef-postura',
    ['postura-columna', 'flexibilidad', 'primeros-auxilios', 'gimnasia'],
    'Espaldas sanas y primeros auxilios en la cancha',
    'hay estudiantes con dolor de espalda por las mochilas y nadie sabe qué hacer ante una lesión deportiva',
    'el peso de las mochilas del curso comparado con el peso de cada estudiante y las lesiones del último año',
    'una campaña de mochila liviana y un botiquín con una guía de primeros auxilios',
    'los otros cursos y las familias',
  ),
  P(
    'ef-juegos',
    ['juegos-tradicionales', 'coordinacion', 'atletismo'],
    'Rescatamos los juegos de los abuelos',
    'los juegos tradicionales de la zona se están olvidando y los niños pasan horas en el celular',
    'juegos que recuerdan los abuelos, con sus reglas, recogidos en entrevistas',
    'una jornada de juegos tradicionales con fichas de cada juego',
    'los cursos de Primaria y las familias',
  ),
]

const EDUCACION_FISICA_GENERAL = P(
  'ef-comunidad',
  [],
  'Actividad física en el barrio',
  'el barrio tiene pocos espacios y horarios para hacer deporte',
  'un mapa de canchas y espacios del barrio con su estado y horarios',
  'una propuesta de uso de espacios y una actividad deportiva abierta',
  'la junta vecinal y las familias',
)

const MUSICA = [
  P(
    'mu-memoria',
    ['folclore-bolivia', 'compositores-bolivia', 'charango-instrumentos', 'historia-musica'],
    'La música de nuestra zona',
    'las canciones, ritmos e instrumentos propios de la zona se tocan cada vez menos',
    'grabaciones y entrevistas a músicos, abuelos y bandas de la zona sobre sus canciones e instrumentos',
    'un cancionero con letras, ritmos y un audio de cada canción',
    'las familias y la casa de la cultura del municipio',
  ),
  P(
    'mu-ruido',
    ['acustica-audicion', 'voz', 'tecnologia-musical'],
    'Menos ruido, mejores oídos',
    'en el colegio y el barrio hay ruido fuerte todo el día y muchos usan audífonos a todo volumen',
    'medidas de ruido con una app de decibeles en puntos del colegio y el barrio, y una encuesta de uso de audífonos',
    'un mapa del ruido y una campaña para cuidar el oído',
    'la comunidad educativa y la junta vecinal',
  ),
  P(
    'mu-cancion',
    ['composicion', 'tecnologia-musical', 'musica-valores', 'ritmo-lectura', 'teoria'],
    'Una canción para nuestra comunidad',
    'hay un mensaje que la comunidad necesita escuchar (cuidar el agua, no a la violencia) y no llega',
    'lo que piensa el curso sobre el problema elegido, en una encuesta breve',
    'una canción compuesta, grabada con el celular y presentada en vivo',
    'la unidad educativa y la radio de la zona',
  ),
  P(
    'mu-coro',
    ['coro', 'himnos', 'voz'],
    'El coro del colegio',
    'en los actos cívicos se canta sin preparación y muchos no saben qué dicen las letras',
    'las canciones e himnos de los actos del trimestre y qué significan sus estrofas',
    'un coro a dos o más voces que canta en los actos con una explicación de cada canción',
    'la unidad educativa y las familias',
  ),
]

const MUSICA_GENERAL = P(
  'mu-festival',
  [],
  'Nuestro festival de música',
  'los talentos musicales del colegio casi nunca se escuchan',
  'un registro de quién canta o toca qué en el curso',
  'un festival con números del curso y de invitados de la comunidad',
  'las familias y otros cursos',
)

const ARTES = [
  P(
    'ar-mural',
    ['arte-social', 'pintura', 'color', 'figura-humana', 'historia-arte'],
    'Un mural para nuestra comunidad',
    'hay muros feos o rayados en el colegio o el barrio y un mensaje que la comunidad necesita ver',
    'una encuesta para elegir el mensaje y medidas del muro con permiso de la dirección o de los vecinos',
    'un mural pintado por el curso, con su boceto a escala',
    'la unidad educativa y los vecinos',
  ),
  P(
    'ar-negocios',
    ['diseno-grafico', 'diseno-digital', 'color', 'carreras-artes'],
    'Imagen para los negocios del barrio',
    'muchos negocios del barrio no tienen logo, letrero claro ni presencia en redes',
    'entrevistas a tres o más negocios sobre lo que venden y cómo quieren que los vean',
    'un logotipo, una tarjeta y una imagen para redes por cada negocio',
    'los negocios del barrio',
  ),
  P(
    'ar-patrimonio',
    ['artesania-originaria', 'escultura-modelado', 'historia-arte'],
    'Feria de arte y artesanía de la zona',
    'las artesanías y técnicas de la zona se están perdiendo y casi nadie las valora',
    'entrevistas a artesanos de la zona sobre sus técnicas, materiales y precios',
    'una feria con piezas hechas por el curso y fichas de cada técnica',
    'las familias y los artesanos de la zona',
  ),
  P(
    'ar-planos',
    ['arquitectura', 'perspectiva-sistemas', 'dibujo-tecnico'],
    'El plano de nuestro colegio',
    'el colegio no tiene un plano claro para emergencias ni para ubicar sus ambientes',
    'medidas de aulas, patios y salidas tomadas por el curso con flexómetro',
    'un plano a escala con rutas de evacuación y una maqueta',
    'la dirección y la comisión de gestión de riesgos',
  ),
]

const ARTES_GENERAL = P(
  'ar-exposicion',
  [],
  'Nuestra galería de arte',
  'los trabajos de arte del curso se guardan y nadie los ve',
  'una selección de trabajos con una ficha de técnica y mensaje de cada uno',
  'una exposición abierta del curso',
  'las familias y otros cursos',
)

const TECNICA = [
  P(
    'tt-emprendimiento',
    ['emprendimiento', 'costos', 'marketing', 'diagnostico-comunitario', 'economia'],
    'El emprendimiento del curso',
    'la comunidad necesita un producto o servicio que nadie ofrece cerca, y el curso quiere aprender a emprender',
    'una encuesta a vecinos sobre qué comprarían, y precios y costos reales de materiales',
    'un producto con su costo, su precio, su marca y una venta de prueba en la feria',
    'la comunidad educativa y los vecinos',
  ),
  P(
    'tt-finanzas',
    ['finanzas', 'tributos', 'contabilidad', 'consumidores', 'ciberseguridad'],
    'Cuentas claras en la familia',
    'muchas familias no llevan cuentas, caen en préstamos caros o en estafas por celular',
    'una encuesta anónima sobre ahorro, deudas y estafas conocidas, y tasas de interés de bancos y apps',
    'una planilla de presupuesto familiar y una guía para reconocer préstamos y estafas peligrosas',
    'las familias del curso',
  ),
  P(
    'tt-electricidad',
    ['electricidad', 'electronica', 'materiales-produccion'],
    'Instalaciones seguras en el colegio',
    'hay enchufes rotos, cables sueltos o focos quemados en el colegio y nadie los reporta',
    'un recorrido del colegio con un registro de cada falla, con fotos y su riesgo',
    'un informe con prioridades para la dirección y un afiche de seguridad eléctrica',
    'la dirección y la junta escolar',
  ),
  P(
    'tt-objeto',
    ['objetos-tecnologicos', 'mecanismos', 'robotica', 'dibujo-tecnico', 'ofimatica'],
    'Un invento para un problema del barrio',
    'hay un problema práctico en el colegio o el barrio (agua que se pierde, puerta que no cierra, basura) que se podría resolver con un objeto simple',
    'cómo se presenta el problema, cuántas veces y a quiénes afecta, en una observación de dos semanas',
    'un prototipo con materiales del contexto, su plano con medidas y una presentación',
    'la unidad educativa en la feria',
  ),
]

const TECNICA_GENERAL = P(
  'tt-feria',
  [],
  'Feria tecnológica y productiva',
  'lo que el curso aprende en Técnica Tecnológica no se muestra a la comunidad',
  'un registro de los trabajos y talleres del trimestre',
  'una feria con demostraciones de cada grupo',
  'las familias y otros cursos',
)

const COSMOVISIONES = [
  P(
    'co-convivencia',
    ['emociones', 'habilidades-sociales', 'resiliencia'],
    'Un curso que se escucha',
    'en el curso hay peleas, burlas o grupos que no se hablan, y los conflictos se resuelven a gritos o no se resuelven',
    'una encuesta anónima sobre cómo se sienten en el curso y qué conflictos son más comunes',
    'un acuerdo de convivencia escrito por el curso y un rincón o una cartilla para calmarse y pedir ayuda',
    'el curso, su asesor y la dirección',
  ),
  P(
    'co-proyecto-vida',
    ['proyecto-vida', 'personalidad-inteligencia', 'adolescencia'],
    'Mi camino después del colegio',
    'muchos estudiantes no saben qué estudiar o en qué trabajar, y eligen por lo que dicen otros',
    'entrevistas a tres personas de distintos oficios o carreras y una lista de dónde se estudia cada uno en la región',
    'un proyecto de vida personal con metas y pasos, y un mural de oficios y carreras',
    'el curso y las familias',
  ),
  P(
    'co-saberes',
    ['cosmovisiones', 'filosofia-bolivia'],
    'Saberes de nuestros abuelos',
    'las prácticas de reciprocidad, los mitos y los saberes de la comunidad se están perdiendo porque los jóvenes no los conocen',
    'entrevistas grabadas o escritas a abuelos y sabios de la comunidad sobre ayni, minka, ritos y relatos',
    'un libro o un audio de relatos y saberes con lo que cada uno enseña hoy',
    'la comunidad y los otros cursos',
  ),
  P(
    'co-debate',
    ['logica', 'conocimiento', 'etica', 'antropologia', 'filosofia'],
    'Debatir sin pelear',
    'en las redes y en el curso se discute con insultos y noticias falsas, sin razones',
    'una colección de diez discusiones reales de redes o de la comunidad, marcando las falacias que aparecen',
    'un debate público del curso sobre un problema ético actual, con reglas, argumentos y jurado',
    'otros cursos y las familias',
  ),
  P(
    'co-proyecto-social',
    ['proyectos-sociales', 'genero'],
    'Un proyecto para la comunidad',
    'hay un problema social cerca del colegio que nadie atiende',
    'un diagnóstico con encuestas y observación, y lo que dice el Plan Nacional de Desarrollo sobre ese problema',
    'un proyecto escrito con objetivo, actividades, costos y responsables, presentado a quien pueda apoyarlo',
    'la junta escolar y la autoridad local',
  ),
]

const COSMOVISIONES_GENERAL = P(
  'co-preguntas',
  [],
  'Las grandes preguntas del curso',
  'los estudiantes tienen preguntas sobre la vida, la sociedad y sí mismos que nunca se conversan en el colegio',
  'un buzón de preguntas anónimas del curso durante el trimestre',
  'un conversatorio donde el curso responde sus preguntas con lo aprendido',
  'el curso y otros cursos',
)

const VALORES = [
  P(
    'va-fiestas',
    ['cosmovision-pueblos', 'dialogo-interreligioso', 'religiones-mundo', 'espiritualidad'],
    'Las fiestas y lugares sagrados de mi comunidad',
    'los jóvenes participan en fiestas, ritos y celebraciones de la comunidad sin saber de dónde vienen ni qué significan',
    'entrevistas a abuelos, autoridades y responsables de cada fiesta o lugar, con fotos y fechas',
    'un calendario ilustrado de fiestas y lugares sagrados con lo que significa cada uno, respetando todas las creencias',
    'la comunidad educativa y los vecinos',
  ),
  P(
    'va-vocacion',
    ['vocacion', 'liderazgo'],
    'Feria de oficios y vocaciones',
    'muchos estudiantes no conocen los oficios y carreras que hay en su región ni a quienes los ejercen',
    'entrevistas a personas de la comunidad sobre su trabajo, qué estudiaron y qué les costó',
    'una feria o un mural con testimonios, y el proyecto de vida de cada estudiante',
    'el curso, las familias y los cursos menores',
  ),
  P(
    'va-convivencia',
    ['convivencia', 'genero', 'derechos'],
    'Un colegio sin discriminación',
    'en el colegio hay burlas por el apellido, el color de piel, la forma de hablar o de vestir, y pocos se animan a frenarlas',
    'una encuesta anónima sobre burlas y discriminación vistas o vividas, y lo que dicen la Ley 045 y la Ley 548',
    'una campaña con afiches y un acuerdo del curso contra la discriminación',
    'toda la unidad educativa',
  ),
  P(
    'va-redes',
    ['redes', 'etica'],
    'Redes con valores',
    'circulan en los grupos del curso noticias falsas, fotos sin permiso y mensajes que dañan',
    'una revisión de diez publicaciones reales (sin nombres) y cuántas eran falsas o dañinas',
    'una guía de cinco reglas para usar redes con respeto y una charla para otros cursos',
    'los cursos menores y las familias',
  ),
  P(
    'va-madre-tierra',
    ['madre-tierra', 'investigacion'],
    'Consumir menos, cuidar más',
    'la basura y el consumo innecesario dañan el entorno del colegio y del barrio',
    'un registro de una semana de lo que se compra y se bota en el curso',
    'una campaña de consumo responsable con propuestas concretas para el colegio',
    'la comunidad educativa',
  ),
]

const VALORES_GENERAL = P(
  'va-gratitud',
  [],
  'Gracias a quienes nos sirven',
  'el trabajo de porteros, cocineras, maestros y vecinos que sostienen el colegio casi nunca se reconoce',
  'entrevistas a quienes sirven a la comunidad educativa sobre su trabajo',
  'un acto o un mural de reconocimiento con sus historias',
  'toda la unidad educativa',
)

const PROYECTOS = [
  { area: /^matematica/, lista: MATEMATICA, general: MATEMATICA_GENERAL },
  { area: /^fisica/, lista: FISICA, general: FISICA_GENERAL },
  { area: /^quimica/, lista: QUIMICA, general: QUIMICA_GENERAL },
  { area: /^biologia/, lista: BIOLOGIA, general: BIOLOGIA_GENERAL },
  { area: /^ciencias sociales/, lista: SOCIALES, general: SOCIALES_GENERAL },
  { area: /^comunicacion y lenguajes/, lista: LENGUAJE, general: LENGUAJE_GENERAL },
  { area: /^lengua extranjera/, lista: INGLES, general: INGLES_GENERAL },
  { area: /^educacion fisica/, lista: EDUCACION_FISICA, general: EDUCACION_FISICA_GENERAL },
  { area: /^educacion musical/, lista: MUSICA, general: MUSICA_GENERAL },
  { area: /^artes plasticas/, lista: ARTES, general: ARTES_GENERAL },
  { area: /^tecnica tecnologica/, lista: TECNICA, general: TECNICA_GENERAL },
  { area: /^cosmovisiones/, lista: COSMOVISIONES, general: COSMOVISIONES_GENERAL },
  { area: /^valores/, lista: VALORES, general: VALORES_GENERAL },
]

/** Todos los proyectos, para las pruebas. */
export const TODOS_LOS_PROYECTOS = PROYECTOS.flatMap((p) => [...p.lista, p.general])

const sinTildes = (t) =>
  String(t ?? '')
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .toLowerCase()
    .trim()

/**
 * Los proyectos del área para que el maestro elija (decisión del usuario,
 * 29-12-2026: «ambos y elegible»): primero el que proponen sus temas, después
 * los demás del área y el general. [] si el área no tiene proyectos.
 */
export function proyectosDelArea(areaObj, { nivel } = {}) {
  const sugerido = proyectoDelArea(areaObj, { nivel })
  if (!sugerido) return []
  const grupo = PROYECTOS.find((p) => p.area.test(sinTildes(areaObj?.area)))
  return [sugerido, ...[...grupo.lista, grupo.general].filter((p) => p !== sugerido)]
}

/** El proyecto que corresponde a los temas del área, o null si el área no tiene. */
export function proyectoDelArea(areaObj, { nivel } = {}) {
  const banco = bancoSentido({ nivel, area: areaObj?.area })
  const grupo = banco && PROYECTOS.find((p) => p.area.test(sinTildes(areaObj?.area)))
  if (!grupo) return null
  const votos = new Map()
  for (const s of areaObj?.semanas ?? []) {
    const id = temaConSentido(s?.contenido, banco)?.id
    const p = id && grupo.lista.find((x) => x.temas.includes(id))
    if (p) votos.set(p, (votos.get(p) ?? 0) + 1)
  }
  let mejor = null
  for (const [p, n] of votos) if (!mejor || n > votos.get(mejor)) mejor = p
  return mejor ?? grupo.general
}

const faseDe = (numPdc) => Math.min(3, Math.max(1, Number(numPdc) || 1))

/** La línea para la Producción. */
export function lineaMiniProyecto(proyecto, numPdc) {
  const f = faseDe(numPdc)
  return `${MARCA_MINI_PROYECTO} (articulado al POA de la unidad educativa), fase ${f} de 3: «${proyecto.titulo}». En este PDC ${FASES[f - 1](proyecto)}.`
}

const indiceUltima = (areaObj) =>
  (areaObj?.semanas ?? []).flatMap((s, i) => (s?.secuencia ? [i] : [])).at(-1)

/** ¿Se puede ofrecer? Área con proyectos, con semanas armadas y sin la línea puesta. */
export function puedeLlevarMiniProyecto(areaObj, { nivel } = {}) {
  if (indiceUltima(areaObj) === undefined) return false
  if (!proyectoDelArea(areaObj, { nivel })) return false
  return !(areaObj.semanas ?? []).some((s) =>
    String(s?.secuencia?.produccion?.texto ?? '').includes(MARCA_MINI_PROYECTO),
  )
}

/**
 * Suma la fase del proyecto a la Producción de la última semana con plan.
 * `proyectoId`: el que eligió el maestro; sin él (o si no es del área), el sugerido.
 */
export function agregarMiniProyecto(areaObj, { nivel, numPdc, proyectoId } = {}) {
  if (!puedeLlevarMiniProyecto(areaObj, { nivel })) return areaObj
  const idx = indiceUltima(areaObj)
  const opciones = proyectosDelArea(areaObj, { nivel })
  const elegido = opciones.find((p) => p.id === proyectoId) ?? opciones[0]
  const linea = lineaMiniProyecto(elegido, numPdc)
  return {
    ...areaObj,
    semanas: areaObj.semanas.map((s, i) => {
      if (i !== idx) return s
      const previo = String(s.secuencia.produccion?.texto ?? '').trim()
      return {
        ...s,
        secuencia: {
          ...s.secuencia,
          produccion: { ...s.secuencia.produccion, texto: previo ? `${previo}\n${linea}` : linea },
        },
      }
    }),
  }
}
