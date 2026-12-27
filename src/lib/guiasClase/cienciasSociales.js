import { MOLDES } from './moldes.js'

/**
 * Ciencias Sociales · Primaria (27-12-2026): cuarta familia de aula, después
 * de Matemática, Comunicación y Ciencias Naturales. Pedido del dueño: «iguala
 * todo» con lo que ya tenía Educación Física.
 *
 * DE DÓNDE SALEN. Los títulos del catálogo de 1.° a 6.° (1.° a 3.° desde el
 * 27-12-2026; los temas de la propia comunidad se investigan con los mayores): Planes y Programas
 * 2023 (RM 1040/2022), la Ampliación 2026 y los que completan los 12 temas por
 * trimestre. Una guía por contenido, aunque el catálogo lo escriba de varias
 * maneras.
 *
 * LA CLASE. Pregunta disparadora, explicación con fechas, lugares y personas
 * concretas, trabajo con mapa, línea de tiempo o fuente, juego y la página del
 * cuadernillo (molde «sociales»). Los temas de historia y de política se
 * cuentan con hechos verificables y con lo que dice la Constitución, nunca con
 * la opinión de un partido: el debate del juego se hace con argumentos de los
 * dos lados. Los temas de violencia y trata siempre dicen a quién pedir ayuda.
 */

const PLAN_B =
  'Si falta tiempo, el juego se hace en 5 minutos con todo el curso y la página del cuadernillo se termina de tarea. La explicación no se recorta.'

const S1 = [
  {
    id: 'cs1-historia-personal',
    tema: /historia personal/i,
    titulo: 'Mi historia personal: crezco y cambio',
    reto: '¿Cómo eras cuando eras bebé?',
    calentamiento: 'Traer o describir una foto de cuando eran bebés.',
    explicacion:
      'Cada persona tiene su historia: nacimos en un lugar y una fecha, tenemos un nombre, una familia, y vamos creciendo. Antes no caminábamos ni hablábamos; ahora vamos a la escuela. Nuestra historia se puede ordenar en una línea del tiempo.',
    ejercicios: [
      'Ordenar dibujos de bebé, niño pequeño y ahora (6 min).',
      'Contar un recuerdo de cuando eran pequeños (7 min).',
      'Hacer su línea del tiempo (7 min).',
    ],
    juego:
      '«¿Quién es este bebé?»: con fotos o descripciones, el curso adivina de qué compañero se trata.',
    evaluacion: {
      hacer1: { que: 'Ordena etapas de su vida', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Cuenta un recuerdo propio', medicion: 'niveles' },
      ser: { que: 'Escucha con respeto la historia de otros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi historia',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa.'],
          rotulos: ['Me llamo:', 'Nací en:', 'Cumplo años el:', 'De bebé me gustaba:'],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibújate de bebé y ahora.'],
          cuadros: ['De bebé', 'Ahora'],
        },
      ],
      bitacora: 'Algo que mi familia me contó de cuando era bebé: ________',
    },
    clave: ['Datos propios del niño.'],
  },
  {
    id: 'cs1-identidad',
    tema: /identidad/i,
    titulo: 'Mi nombre y mis documentos',
    reto: '¿Por qué tenemos un nombre y un carnet?',
    calentamiento: 'Cada niño dice su nombre completo y quién se lo eligió.',
    explicacion:
      'Toda niña y niño tiene derecho a un nombre, a una nacionalidad y a ser inscrito: eso es el derecho a la identidad. El certificado de nacimiento y la cédula de identidad dicen quiénes somos, cuándo y dónde nacimos y quiénes son nuestros padres.',
    ejercicios: [
      'Escribir su nombre completo (6 min).',
      'Mirar un certificado de nacimiento de ejemplo (7 min).',
      'Hacer su propio carnet de papel (7 min).',
    ],
    juego: '«El registro»: un niño es el oficial de registro y los demás le dictan sus datos.',
    evaluacion: {
      hacer1: { que: 'Escribe sus datos personales', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Explica para qué sirven los documentos', medicion: 'niveles' },
      ser: { que: 'Respeta el nombre de sus compañeros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi identidad',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa tu carnet.'],
          rotulos: ['Nombre:', 'Apellidos:', 'Fecha de nacimiento:', 'Lugar de nacimiento:'],
        },
      ],
      bitacora: 'Quién eligió mi nombre: ________',
    },
    clave: ['Datos propios del niño.'],
  },
  {
    id: 'cs1-expresion',
    tema: /expresar mis ideas/i,
    titulo: 'Derecho a expresar mis ideas y sentimientos',
    reto: '¿Todos pueden decir lo que piensan?',
    calentamiento: 'Ronda: cada niño dice algo que le gusta y algo que no.',
    explicacion:
      'Todas las niñas y niños tienen derecho a decir lo que piensan y sienten, y a ser escuchados. También debemos escuchar a los demás y no burlarnos. Se puede expresar hablando, dibujando, escribiendo o jugando.',
    ejercicios: [
      'Decir una idea con turno de palabra (7 min).',
      'Dibujar lo que sienten hoy (6 min).',
      'Practicar escuchar sin interrumpir (7 min).',
    ],
    juego: '«El bastón de la palabra»: solo habla quien tiene el bastón; los demás escuchan.',
    evaluacion: {
      hacer1: { que: 'Expresa ideas y sentimientos', medicion: 'niveles' },
      hacer2: { que: 'Escucha sin interrumpir', medicion: 'cotejo' },
      ser: { que: 'Respeta el turno de palabra', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Digo lo que pienso',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa.'],
          rotulos: ['Me gusta:', 'No me gusta:', 'Me siento feliz cuando:'],
        },
        { tipo: 'cuadros', instrucciones: ['Dibuja cómo te sientes hoy.'], cuadros: ['Hoy'] },
      ],
      bitacora: 'Una idea que dije y me escucharon: ________',
    },
    clave: ['Respuestas propias.'],
  },
  {
    id: 'cs1-familia',
    tema: /integrantes de la familia/i,
    titulo: 'Mi familia: quiénes somos y qué hacemos',
    reto: '¿Quiénes viven en tu casa?',
    calentamiento: 'Contar con los dedos cuántas personas viven en su casa.',
    explicacion:
      'Las familias son distintas: grandes, pequeñas, con abuelos, tíos o solo con mamá o papá. Cada integrante tiene una ocupación (trabajar, estudiar, cuidar) y todos, mujeres y varones, comparten las tareas de la casa.',
    ejercicios: [
      'Dibujar a su familia (7 min).',
      'Decir la ocupación de cada integrante (6 min).',
      'Listar tareas que hace cada uno (7 min).',
    ],
    juego: '«La familia ayuda»: los grupos dramatizan una familia que reparte las tareas.',
    evaluacion: {
      hacer1: { que: 'Describe a los integrantes de su familia', medicion: 'niveles' },
      hacer2: { que: 'Reconoce tareas compartidas', medicion: 'conteo', meta: 3 },
      ser: { que: 'Valora a todas las familias', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi familia',
      bloques: [
        { tipo: 'cuadros', instrucciones: ['Dibuja a tu familia.'], cuadros: ['Mi familia'] },
        {
          tipo: 'tabla',
          instrucciones: ['Escribe qué hace.'],
          columnas: ['Integrante', 'Ocupación'],
          filas: [
            ['', ''],
            ['', ''],
          ],
        },
      ],
      bitacora: 'Una tarea que hago en mi casa: ________',
    },
    clave: ['Datos propios del niño.'],
  },
  {
    id: 'cs1-tareas-hogar',
    tema: /tareas del hogar/i,
    titulo: 'Las tareas del hogar y la corresponsabilidad',
    reto: '¿Quién lava los platos en tu casa?',
    calentamiento: 'Hacer la mímica de una tarea de la casa para que adivinen.',
    explicacion:
      'En casa hay muchas tareas: cocinar, lavar, barrer, cuidar a los hermanos, regar. Corresponsabilidad es que todos ayuden según su edad, niñas y niños, mamá y papá. Cuando todos ayudan, la casa funciona mejor y nadie se cansa demasiado.',
    ejercicios: [
      'Listar tareas de la casa (6 min).',
      'Elegir tareas que puede hacer un niño (7 min).',
      'Hacer su tabla de tareas de la semana (7 min).',
    ],
    juego: '«Adivina la tarea»: mímica por grupos; gana el grupo que más adivina.',
    evaluacion: {
      hacer1: { que: 'Reconoce tareas que puede hacer', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Organiza sus tareas de la semana', medicion: 'niveles' },
      ser: { que: 'Ayuda en casa sin que se lo pidan', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Todos ayudamos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Marca qué día lo hiciste.'],
          columnas: ['Tarea', 'Lun', 'Mié', 'Vie'],
          filas: [
            ['Tender la cama', '', '', ''],
            ['Poner la mesa', '', '', ''],
            ['Ordenar juguetes', '', '', ''],
          ],
        },
      ],
      bitacora: 'La tarea que más me gusta hacer: ________',
    },
    clave: ['Registro propio.'],
  },
  {
    id: 'cs1-cuidan',
    tema: /me cuidan/i,
    titulo: 'Las personas que me cuidan y protegen',
    reto: '¿Quién te ayuda cuando te lastimas?',
    calentamiento: 'Nombrar a una persona que les cuida en casa y otra en la escuela.',
    explicacion:
      'Hay personas que nos cuidan: la familia, los maestros, el médico, la policía, los bomberos, la Defensoría de la Niñez. Si tenemos un problema o alguien nos hace daño, podemos pedirles ayuda. Debemos saber el nombre y teléfono de un adulto de confianza.',
    ejercicios: [
      'Relacionar personas con cómo nos cuidan (7 min).',
      'Hacer la mano de personas de confianza (7 min).',
      'Aprender un número de emergencia (6 min).',
    ],
    juego: '«¿A quién llamo?»: el maestro dice un problema y el curso dice a quién pedir ayuda.',
    evaluacion: {
      hacer1: { que: 'Nombra personas que lo cuidan', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Sabe a quién pedir ayuda', medicion: 'cotejo' },
      ser: { que: 'Agradece a quienes lo cuidan', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Me cuidan',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja tu mano y escribe en cada dedo un adulto de confianza.'],
          cuadros: ['Mi mano'],
        },
        { tipo: 'lineas', instrucciones: ['Un número de emergencia.'], rotulos: ['Número:'] },
      ],
      bitacora: 'El teléfono de un adulto de confianza: ________',
    },
    clave: ['Cinco adultos de confianza.', '110 policía, 119 bomberos o 156 Defensoría.'],
  },
  {
    id: 'cs1-autoaceptacion',
    tema: /autoaceptaci/i,
    titulo: 'Me quiero y me aceptan en mi comunidad',
    reto: '¿Qué cosa buena tienes tú?',
    calentamiento: 'Cada niño se mira en un espejo y dice algo bueno de sí mismo.',
    explicacion:
      'Todos somos diferentes: en el color de piel, el idioma, la forma de vestir o de hablar. Quererse a uno mismo es aceptar cómo somos. En la comunidad nos aceptamos y respetamos, sin burlas, porque cada uno aporta algo.',
    ejercicios: [
      'Decir tres cualidades propias (6 min).',
      'Escribir una cualidad de un compañero (7 min).',
      'Hacer el árbol de cualidades del curso (7 min).',
    ],
    juego: '«La silla caliente»: un niño se sienta y los demás dicen algo bonito de él.',
    evaluacion: {
      hacer1: { que: 'Reconoce sus cualidades', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Valora las cualidades de otros', medicion: 'niveles' },
      ser: { que: 'Trata a todos con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Me quiero',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tres cosas buenas de ti.'],
          rotulos: ['1.', '2.', '3.'],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibújate haciendo lo que mejor sabes hacer.'],
          cuadros: ['Yo'],
        },
      ],
      bitacora: 'Algo bonito que me dijeron hoy: ________',
    },
    clave: ['Respuestas propias.'],
  },
  {
    id: 'cs1-costumbres',
    tema: /costumbres y tradiciones/i,
    titulo: 'Costumbres y tradiciones de mi familia',
    reto: '¿Qué hace tu familia en un cumpleaños?',
    calentamiento: 'Contar cómo celebran en su familia un cumpleaños o Todos Santos.',
    explicacion:
      'Las costumbres son formas de hacer las cosas que una familia o comunidad repite: comidas especiales, fiestas, juegos, saludos. Las tradiciones pasan de abuelos a padres y a hijos. Conocerlas nos ayuda a saber quiénes somos y a respetar las de otros.',
    ejercicios: [
      'Contar una costumbre familiar (7 min).',
      'Comparar costumbres del curso (6 min).',
      'Dibujar una tradición (7 min).',
    ],
    juego: '«Feria de costumbres»: cada grupo muestra con mímica una costumbre y el curso adivina.',
    evaluacion: {
      hacer1: { que: 'Describe una costumbre familiar', medicion: 'niveles' },
      hacer2: { que: 'Compara costumbres', medicion: 'conteo', meta: 2 },
      ser: { que: 'Respeta las costumbres de los demás', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Nuestras costumbres',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa.'],
          rotulos: [
            'Una comida especial de mi familia:',
            'Una fiesta que celebramos:',
            'Un juego de mis abuelos:',
          ],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja una tradición de tu familia.'],
          cuadros: ['Mi tradición'],
        },
      ],
      bitacora: 'Una costumbre de otro compañero que me gustó: ________',
    },
    clave: ['Respuestas del contexto.'],
  },
  {
    id: 'cs1-fiestas',
    tema: /fiestas y celebraciones/i,
    titulo: 'Fiestas y celebraciones de mi comunidad',
    reto: '¿Cuál es la fiesta más alegre de tu comunidad?',
    calentamiento: 'Escuchar una música de fiesta y bailar un poco.',
    explicacion:
      'Cada comunidad tiene fiestas: la del santo patrono, el carnaval, la Alasita, el Año Nuevo Andino Amazónico (21 de junio), Todos Santos, la Navidad. Hay música, danzas, comidas y trajes especiales. Las fiestas unen a las familias y mantienen vivas las tradiciones.',
    ejercicios: [
      'Nombrar fiestas de la comunidad (6 min).',
      'Ubicarlas en el calendario (7 min).',
      'Dibujar lo que más les gusta de una fiesta (7 min).',
    ],
    juego: '«La entrada del curso»: los grupos hacen una pequeña entrada folklórica por el aula.',
    evaluacion: {
      hacer1: { que: 'Nombra fiestas de su comunidad', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Ubica fiestas en el calendario', medicion: 'conteo', meta: 3 },
      ser: { que: 'Participa con alegría y respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mis fiestas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Fiesta', 'Mes'],
          filas: [
            ['Carnaval', ''],
            ['Año Nuevo Andino', ''],
            ['Todos Santos', ''],
          ],
        },
        { tipo: 'cuadros', instrucciones: ['Dibuja tu fiesta favorita.'], cuadros: ['Mi fiesta'] },
      ],
      bitacora: 'La fiesta de mi comunidad es en: ________',
    },
    clave: ['febrero o marzo · junio · noviembre'],
  },
  {
    id: 'cs1-vestimenta',
    tema: /vestimenta tradicional/i,
    titulo: 'La vestimenta tradicional de mi región',
    reto: '¿Qué ropa usaban tus abuelos?',
    calentamiento: 'Mostrar fotos de trajes del altiplano, valles y oriente.',
    explicacion:
      'Cada región tiene su vestimenta tradicional: en el altiplano, pollera, manta, sombrero y poncho de lana para el frío; en los valles, polleras de colores; en el oriente, el tipoy fresco de algodón. La ropa muestra el clima del lugar y la identidad de su gente.',
    ejercicios: [
      'Relacionar trajes con regiones (7 min).',
      'Explicar por qué la ropa cambia con el clima (6 min).',
      'Vestir un muñeco de papel (7 min).',
    ],
    juego:
      '«Desfile de trajes»: los niños desfilan con una prenda o dibujo y dicen de qué región es.',
    evaluacion: {
      hacer1: { que: 'Relaciona trajes con regiones', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Explica la relación ropa-clima', medicion: 'niveles' },
      ser: { que: 'Valora la vestimenta de su región', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Trajes de mi tierra',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe la prenda.'],
          columnas: ['Región', 'Prenda'],
          filas: [
            ['Altiplano', ''],
            ['Valles', ''],
            ['Oriente', ''],
          ],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja un traje de tu región.'],
          cuadros: ['Mi traje'],
        },
      ],
      bitacora: 'Una prenda tradicional que hay en mi casa: ________',
    },
    clave: ['poncho o pollera · pollera de colores · tipoy'],
  },
  {
    id: 'cs1-simbolicas',
    tema: /expresiones simb/i,
    titulo: 'Los símbolos en tejidos y cerámica',
    reto: '¿Qué dicen los dibujos de un aguayo?',
    calentamiento: 'Pasar un aguayo o una foto y buscar figuras.',
    explicacion:
      'Nuestros pueblos dibujan en tejidos, cerámica y ropa figuras con significado: animales (llama, cóndor, serpiente), plantas, el sol, montañas, rombos y colores. Cuentan historias y muestran de qué comunidad es quien lo hizo, como los tejidos de Jalq’a y Tarabuco.',
    ejercicios: [
      'Encontrar figuras en un tejido (7 min).',
      'Inventar un símbolo propio (7 min).',
      'Decorar una franja de aguayo de papel (6 min).',
    ],
    juego:
      '«El tejido gigante»: cada niño pinta un cuadro con su símbolo y se unen en un tejido del curso.',
    evaluacion: {
      hacer1: { que: 'Identifica símbolos en tejidos', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Crea un símbolo con significado', medicion: 'niveles' },
      ser: { que: 'Valora el trabajo de los artesanos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Símbolos que hablan',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe las figuras que encontraste.'],
          rotulos: ['1.', '2.', '3.'],
        },
        { tipo: 'cuadros', instrucciones: ['Dibuja tu franja de aguayo.'], cuadros: ['Mi aguayo'] },
      ],
      bitacora: 'Un objeto tejido de mi casa: ________',
    },
    clave: ['Por ejemplo: llama, rombo, sol'],
  },
  {
    id: 'cs1-lenguas',
    tema: /lenguas/i,
    titulo: 'Las lenguas que se hablan en mi comunidad',
    reto: '¿Cómo se saluda en aymara, quechua o guaraní?',
    calentamiento: 'Saludar en castellano, aymara, quechua y guaraní.',
    explicacion:
      'En Bolivia se hablan muchas lenguas: el castellano y 36 lenguas de las naciones y pueblos indígenas, como el aymara, el quechua y el guaraní. En muchas familias los abuelos hablan una lengua originaria. Todas las lenguas tienen igual valor.',
    ejercicios: [
      'Aprender saludos en dos lenguas (7 min).',
      'Preguntar qué lenguas hablan en su familia (6 min).',
      'Hacer un cartel de bienvenida en varias lenguas (7 min).',
    ],
    juego: '«Saludo en ronda»: cada niño saluda al siguiente en una lengua distinta.',
    evaluacion: {
      hacer1: { que: 'Saluda en una lengua originaria', medicion: 'cotejo' },
      hacer2: { que: 'Nombra lenguas de Bolivia', medicion: 'conteo', meta: 3 },
      ser: { que: 'Respeta a quienes hablan otra lengua', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Muchas lenguas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe el saludo.'],
          columnas: ['Lengua', '¿Cómo estás?'],
          filas: [
            ['Castellano', ''],
            ['Aymara', ''],
            ['Quechua', ''],
            ['Guaraní', ''],
          ],
        },
      ],
      bitacora: 'Una palabra que sé en otra lengua: ________',
    },
    clave: ['¿cómo estás? · kamisaraki · imaynalla · mba’éichapa'],
  },
  {
    id: 'cs1-espacio',
    tema: /espacio geogr/i,
    titulo: 'El espacio donde vive mi familia',
    reto: '¿Cómo es el lugar donde está tu casa?',
    calentamiento: 'Cerrar los ojos e imaginar el camino de casa a la escuela.',
    explicacion:
      'El espacio geográfico es el lugar donde vivimos y lo que hay en él: lo natural (cerros, ríos, árboles) y lo que hicieron las personas (casas, calles, plazas, chacras). Puede ser campo o ciudad. Las familias lo cuidan y lo transforman.',
    ejercicios: [
      'Describir el lugar de su casa (6 min).',
      'Separar lo natural de lo construido (7 min).',
      'Dibujar su casa y lo que la rodea (7 min).',
    ],
    juego: '«Mi barrio en el piso»: con tiza se dibuja un barrio y cada niño ubica su casa.',
    evaluacion: {
      hacer1: { que: 'Describe su espacio geográfico', medicion: 'niveles' },
      hacer2: { que: 'Distingue lo natural y lo construido', medicion: 'conteo', meta: 4 },
      ser: { que: 'Cuida el lugar donde vive', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Donde vivo',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V si es natural y F si es construido.'],
          frases: ['El río.', 'La plaza.', 'El cerro.', 'La calle.'],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja tu casa y lo que la rodea.'],
          cuadros: ['Mi casa'],
        },
      ],
      bitacora: 'Algo natural cerca de mi casa: ________',
    },
    clave: ['V · F · V · F'],
  },
  {
    id: 'cs1-paisajes',
    tema: /caracter[ií]sticas de los paisajes/i,
    titulo: 'Los paisajes de mi región',
    reto: '¿En tu región hay más cerros o más llanuras?',
    calentamiento: 'Mostrar fotos de paisajes de Bolivia y elegir el más parecido al suyo.',
    explicacion:
      'Los paisajes de una región tienen relieve (cerros, pampas, valles), agua (ríos, lagos), plantas, animales y un clima. Bolivia tiene paisajes de altiplano, valles y llanos. Las personas también cambian el paisaje con casas, caminos y cultivos.',
    ejercicios: [
      'Describir un paisaje de su región (7 min).',
      'Comparar con otra región (6 min).',
      'Dibujar el paisaje (7 min).',
    ],
    juego: '«Postal viva»: los grupos forman con su cuerpo un paisaje y el curso lo describe.',
    evaluacion: {
      hacer1: { que: 'Describe características de un paisaje', medicion: 'niveles' },
      hacer2: { que: 'Compara paisajes', medicion: 'conteo', meta: 2 },
      ser: { que: 'Cuida los paisajes de su región', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Paisajes de mi región',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe qué hay en tu paisaje.'],
          rotulos: ['Relieve:', 'Agua:', 'Plantas:', 'Clima:'],
        },
      ],
      bitacora: 'El paisaje que más me gusta: ________',
    },
    clave: ['Respuesta del contexto.'],
  },
  {
    id: 'cs1-ubicacion',
    tema: /ubicaci[oó]n y puntos/i,
    titulo: 'Mi comunidad: ubicación y puntos de referencia',
    reto: '¿Cómo le explicas a alguien dónde vives?',
    calentamiento: 'Dar indicaciones para llegar del aula al baño.',
    explicacion:
      'Para ubicarnos usamos puntos de referencia: lugares conocidos como la plaza, la iglesia, la cancha, el mercado o la escuela. Decimos «a la derecha de», «cerca de», «al frente de». Así explicamos cómo llegar a un lugar.',
    ejercicios: [
      'Nombrar puntos de referencia de la comunidad (6 min).',
      'Usar derecha, izquierda, cerca y lejos (7 min).',
      'Dibujar un croquis de casa a la escuela (7 min).',
    ],
    juego:
      '«El tesoro escondido»: con pistas de referencia («al lado de la puerta») los grupos encuentran un objeto.',
    evaluacion: {
      hacer1: { que: 'Usa puntos de referencia', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Elabora un croquis sencillo', medicion: 'niveles' },
      ser: { que: 'Ayuda a otros a ubicarse', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Me ubico',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe puntos de referencia cerca de tu casa.'],
          rotulos: ['1.', '2.', '3.'],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja el camino de tu casa a la escuela.'],
          cuadros: ['Mi croquis'],
        },
      ],
      bitacora: 'Mi casa está cerca de: ________',
    },
    clave: ['Respuesta del contexto.'],
  },
  {
    id: 'cs1-fundacion',
    tema: /fundaci[oó]n/i,
    titulo: 'La fundación de mi comunidad',
    reto: '¿Desde cuándo existe tu comunidad o barrio?',
    calentamiento: 'Preguntar si saben el nombre de su comunidad y qué significa.',
    explicacion:
      'Toda comunidad, zona o barrio tiene una historia: quiénes llegaron primero, cuándo se fundó, por qué tiene ese nombre y qué tradiciones tiene. Esa historia la conocen los mayores y a veces está en documentos. Se investiga preguntando a los abuelos y autoridades.',
    ejercicios: [
      'Preparar preguntas para entrevistar a un abuelo (7 min).',
      'Ordenar datos de la historia (6 min).',
      'Dibujar cómo imaginan la fundación (7 min).',
    ],
    juego: '«Periodistas»: en parejas, uno entrevista al otro como si fuera un abuelo fundador.',
    evaluacion: {
      hacer1: { que: 'Formula preguntas sobre su comunidad', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Registra datos de la fundación', medicion: 'niveles' },
      ser: { que: 'Valora la historia de su comunidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi comunidad nació',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Pregunta en casa y completa.'],
          rotulos: [
            'Mi comunidad se llama:',
            'Se fundó en el año:',
            'Su nombre significa:',
            'Su tradición más importante:',
          ],
        },
      ],
      bitacora: 'Quién me contó la historia: ________',
    },
    clave: ['Datos que trae del contexto (entrevista).'],
  },
  {
    id: 'cs1-antes',
    tema: /c[oó]mo era antes/i,
    titulo: '¿Cómo era antes el lugar donde vivo?',
    reto: '¿Había autos cuando tus abuelos eran niños?',
    calentamiento: 'Mostrar una foto antigua de una ciudad o pueblo boliviano.',
    explicacion:
      'Los lugares cambian con el tiempo: antes había menos casas, caminos de tierra, se iba a pie o en burro, se cocinaba con leña. Hoy hay más casas, luz eléctrica y celulares. Los abuelos pueden contarnos cómo era antes.',
    ejercicios: [
      'Comparar una foto antigua y una actual (7 min).',
      'Preguntar en casa cómo era antes (tarea guiada) (6 min).',
      'Dibujar antes y ahora (7 min).',
    ],
    juego:
      '«Antes y ahora»: el maestro nombra un objeto y el curso dice si es de antes, de ahora o de los dos.',
    evaluacion: {
      hacer1: { que: 'Compara el antes y el ahora', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Recoge información de los mayores', medicion: 'niveles' },
      ser: { que: 'Escucha con respeto a los mayores', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Antes y ahora',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja tu comunidad antes y ahora.'],
          cuadros: ['Antes', 'Ahora'],
        },
        { tipo: 'lineas', instrucciones: ['Algo que cambió.'], rotulos: ['Antes...', 'Ahora...'] },
      ],
      bitacora: 'Lo que me contó mi abuela o abuelo: ________',
    },
    clave: ['Respuesta del contexto.'],
  },
  {
    id: 'cs1-economia',
    tema: /actividades econ/i,
    titulo: 'Las actividades económicas de mi comunidad',
    reto: '¿En qué trabajan las personas de tu barrio?',
    calentamiento: 'Hacer la mímica de un oficio y adivinar.',
    explicacion:
      'Las personas trabajan para ganar dinero o producir lo que necesitan: agricultores, ganaderos, comerciantes, artesanos, choferes, albañiles, maestros, médicos. En el campo se siembra y se cría animales; en la ciudad hay más comercio y servicios. Todos los trabajos son importantes.',
    ejercicios: [
      'Nombrar trabajos de la comunidad (6 min).',
      'Unir el trabajo con lo que produce (7 min).',
      'Dibujar el trabajo que les gustaría hacer (7 min).',
    ],
    juego: '«La feria de oficios»: cada grupo representa un oficio con sus herramientas.',
    evaluacion: {
      hacer1: { que: 'Nombra actividades económicas', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Relaciona trabajos con productos', medicion: 'conteo', meta: 3 },
      ser: { que: 'Valora todos los trabajos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Los trabajos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe qué hace.'],
          columnas: ['Trabajo', 'Hace o produce'],
          filas: [
            ['Agricultor', ''],
            ['Panadero', ''],
            ['Chofer', ''],
          ],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja el trabajo que te gustaría.'],
          cuadros: ['Seré'],
        },
      ],
      bitacora: 'El trabajo de alguien de mi familia: ________',
    },
    clave: ['alimentos · pan · transporte'],
  },
  {
    id: 'cs1-mercado',
    tema: /mercado/i,
    titulo: 'El mercado y el intercambio de productos',
    reto: '¿Qué se compra en el mercado?',
    calentamiento: 'Jugar a comprar con monedas de papel.',
    explicacion:
      'En el mercado o la feria se venden y compran productos: verduras, carne, ropa. Antes, y todavía en algunas comunidades, se hace trueque: cambiar un producto por otro sin dinero, por ejemplo papa por fruta. El intercambio une al campo con la ciudad.',
    ejercicios: [
      'Clasificar productos del mercado (6 min).',
      'Hacer un trueque en el aula (8 min).',
      'Comparar compra con dinero y trueque (6 min).',
    ],
    juego:
      '«La feria del curso»: puestos con láminas; los niños compran con monedas de papel o hacen trueque.',
    evaluacion: {
      hacer1: { que: 'Distingue compra y trueque', medicion: 'niveles' },
      hacer2: { que: 'Realiza un intercambio', medicion: 'cotejo' },
      ser: { que: 'Es honesto al intercambiar', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Vamos al mercado',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe dónde se compra.'],
          columnas: ['Producto', 'Puesto'],
          filas: [
            ['Papa', ''],
            ['Pollo', ''],
            ['Pan', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Un trueque que harías.'],
          rotulos: ['Cambio ___ por ___'],
        },
      ],
      bitacora: 'Lo que compra mi familia en el mercado: ________',
    },
    clave: ['verduras · carnes · panadería'],
  },
  {
    id: 'cs1-servicios',
    tema: /servicios b[aá]sicos/i,
    titulo: 'Los servicios básicos de mi comunidad',
    reto: '¿Qué pasaría si se corta la luz una semana?',
    calentamiento: 'Encender y apagar la luz del aula, abrir el grifo.',
    explicacion:
      'Los servicios básicos son los que necesitamos para vivir bien: agua potable, luz eléctrica, alcantarillado, recojo de basura, gas, salud y educación. No todas las comunidades los tienen todos. Debemos usarlos con cuidado y no desperdiciarlos.',
    ejercicios: [
      'Listar servicios de su casa (6 min).',
      'Unir servicio con su uso (7 min).',
      'Proponer cómo ahorrar luz y agua (7 min).',
    ],
    juego: '«Apagón»: el maestro «corta» un servicio y los grupos dicen qué no podrían hacer.',
    evaluacion: {
      hacer1: { que: 'Nombra servicios básicos', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Propone cómo cuidarlos', medicion: 'conteo', meta: 2 },
      ser: { que: 'Ahorra agua y luz', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Servicios básicos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Marca lo que hay en tu casa.'],
          columnas: ['Servicio', 'Sí', 'No'],
          filas: [
            ['Agua', '', ''],
            ['Luz', '', ''],
            ['Gas', '', ''],
            ['Recojo de basura', '', ''],
          ],
        },
      ],
      bitacora: 'Cómo ahorro luz en mi casa: ________',
    },
    clave: ['Registro propio.'],
  },
  {
    id: 'cs1-transporte',
    tema: /medios de transporte/i,
    titulo: 'Los medios de transporte',
    reto: '¿Cómo llegaste hoy a la escuela?',
    calentamiento: 'Contar en la pizarra cuántos vinieron a pie, en minibús, bici o auto.',
    explicacion:
      'Los medios de transporte llevan personas y cosas: terrestres (bus, minibús, auto, bicicleta, tren), aéreos (avión, teleférico), fluviales (bote, lancha en los ríos del oriente). Al viajar respetamos las señales, usamos el cinturón y cruzamos por la cebra.',
    ejercicios: [
      'Clasificar transportes por tierra, aire y agua (7 min).',
      'Hacer el gráfico de cómo llegaron (6 min).',
      'Practicar cruzar la calle (7 min).',
    ],
    juego: '«El semáforo»: rojo, quietos; amarillo, atentos; verde, caminan con cuidado.',
    evaluacion: {
      hacer1: { que: 'Clasifica medios de transporte', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Sigue normas al cruzar', medicion: 'cotejo' },
      ser: { que: 'Respeta las señales de tránsito', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Transportes',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Marca con X.'],
          columnas: ['Transporte', 'Tierra', 'Aire', 'Agua'],
          filas: [
            ['Avión', '', '', ''],
            ['Bote', '', '', ''],
            ['Tren', '', '', ''],
            ['Teleférico', '', '', ''],
          ],
        },
      ],
      bitacora: 'Cómo llego a la escuela: ________',
    },
    clave: ['aire · agua · tierra · aire'],
  },
  {
    id: 'cs1-seguridad',
    tema: /seguridad en la familia/i,
    titulo: 'La seguridad en la familia, la escuela y la comunidad',
    reto: '¿Qué lugares de tu barrio son peligrosos?',
    calentamiento: 'Mirar una lámina con peligros (cables, perros sueltos, calles) y señalarlos.',
    explicacion:
      'Estamos seguros cuando conocemos los peligros y nos cuidamos: no abrir la puerta a desconocidos, no aceptar regalos ni subir a autos de extraños, no jugar en la calle, saber nuestra dirección y un teléfono de la familia, y avisar a un adulto si algo nos asusta.',
    ejercicios: [
      'Identificar peligros en la lámina (7 min).',
      'Practicar qué decir a un extraño (7 min).',
      'Aprender su dirección (6 min).',
    ],
    juego:
      '«Seguro o peligro»: el maestro dice una situación y los niños van a la zona verde o roja.',
    evaluacion: {
      hacer1: { que: 'Identifica situaciones de peligro', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Dice su dirección y un teléfono', medicion: 'cotejo' },
      ser: { que: 'Cuida a sus compañeros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Estoy seguro',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V si es seguro y F si es peligro.'],
          frases: [
            'Ir con un extraño.',
            'Avisar a la maestra.',
            'Jugar en la calle.',
            'Saber mi dirección.',
          ],
        },
        { tipo: 'lineas', instrucciones: ['Mi dirección.'], rotulos: ['Vivo en:'] },
      ],
      bitacora: 'Un adulto que me cuida al salir: ________',
    },
    clave: ['F · V · F · V'],
  },
  {
    id: 'cs1-riesgos',
    tema: /prevenci[oó]n de riesgos/i,
    titulo: 'Prevención de riesgos en la escuela y el hogar',
    reto: '¿Qué no se debe tocar en la cocina?',
    calentamiento: 'Recorrer el aula buscando cosas que pueden causar accidentes.',
    explicacion:
      'Un riesgo es algo que puede lastimarnos: enchufes, fuego, ollas calientes, medicinas, escaleras sin baranda, piso mojado. Prevenimos no jugando con fuego ni enchufes, no tomando medicinas solos, caminando sin correr en las gradas y avisando a un adulto.',
    ejercicios: [
      'Encontrar riesgos en el aula (6 min).',
      'Separar riesgos de la casa y la escuela (7 min).',
      'Hacer carteles de prevención (7 min).',
    ],
    juego: '«Detectives del riesgo»: los grupos buscan 5 riesgos en una lámina en un minuto.',
    evaluacion: {
      hacer1: { que: 'Identifica riesgos', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Propone cómo prevenirlos', medicion: 'conteo', meta: 3 },
      ser: { que: 'Sigue las normas de seguridad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Me prevengo',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe cómo prevenir.'],
          columnas: ['Riesgo', 'Prevención'],
          filas: [
            ['Enchufe', ''],
            ['Olla caliente', ''],
            ['Piso mojado', ''],
          ],
        },
      ],
      bitacora: 'Un riesgo que encontré en mi casa: ________',
    },
    clave: ['no tocar · no acercarse · caminar despacio'],
  },
  {
    id: 'cs1-normas',
    tema: /normas de convivencia/i,
    titulo: 'Normas de convivencia en la familia y la escuela',
    reto: '¿Para qué sirven las reglas?',
    calentamiento: 'Jugar un juego sin reglas por un minuto y ver qué pasa.',
    explicacion:
      'Las normas de convivencia son acuerdos para vivir bien juntos: saludar, pedir por favor y dar gracias, esperar el turno, cuidar las cosas, no pegar ni insultar. En casa y en la escuela las cumplimos todos.',
    ejercicios: [
      'Proponer normas para el aula (7 min).',
      'Separar buenas y malas acciones (6 min).',
      'Hacer el cartel de normas (7 min).',
    ],
    juego: '«Juego con reglas»: se repite el juego, ahora con reglas, y se compara.',
    evaluacion: {
      hacer1: { que: 'Propone normas de convivencia', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Cumple las normas del aula', medicion: 'cotejo' },
      ser: { que: 'Pide por favor y da gracias', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Nuestras normas',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tres normas del curso.'],
          rotulos: ['1.', '2.', '3.'],
        },
        {
          tipo: 'vf',
          instrucciones: ['Marca V o F.'],
          frases: ['Espero mi turno.', 'Me burlo de otros.', 'Cuido los materiales.'],
        },
      ],
      bitacora: 'Una norma de mi casa: ________',
    },
    clave: ['Normas propuestas por el curso.', 'V · F · V'],
  },
  {
    id: 'cs1-deberes',
    tema: /deberes/i,
    titulo: 'Mis deberes en la familia, la escuela y la comunidad',
    reto: '¿Qué cosas te toca hacer a ti?',
    calentamiento: 'Hacer una lista de cosas que hacen en casa sin que se lo pidan.',
    explicacion:
      'Además de derechos, las niñas y niños tenemos deberes: respetar a los demás, cuidar nuestras cosas, ayudar en casa, hacer las tareas, cuidar la naturaleza y cumplir las normas. Cumplir los deberes ayuda a que todos vivamos mejor.',
    ejercicios: [
      'Separar deberes en casa, escuela y comunidad (7 min).',
      'Relacionar un derecho con un deber (6 min).',
      'Comprometerse con un deber (7 min).',
    ],
    juego: '«El tren de los deberes»: cada niño se suma al tren diciendo un deber.',
    evaluacion: {
      hacer1: { que: 'Reconoce sus deberes', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Relaciona derechos y deberes', medicion: 'niveles' },
      ser: { que: 'Cumple sus deberes', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mis deberes',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe un deber.'],
          columnas: ['Lugar', 'Mi deber'],
          filas: [
            ['Familia', ''],
            ['Escuela', ''],
            ['Comunidad', ''],
          ],
        },
      ],
      bitacora: 'Mi compromiso de la semana: ________',
    },
    clave: ['ayudar en casa · hacer las tareas · no botar basura'],
  },
  {
    id: 'cs1-autoridades',
    tema: /autoridades/i,
    titulo: 'Las autoridades de mi comunidad y de mi escuela',
    reto: '¿Quién manda en la escuela?',
    calentamiento: 'Nombrar al director, la junta escolar y el presidente del curso.',
    explicacion:
      'Las autoridades son personas elegidas o nombradas para organizar y servir: en la escuela, el director, los maestros, la junta escolar y el gobierno estudiantil; en la comunidad, el presidente de la junta vecinal, el secretario general, el mallku o el alcalde. Deben escuchar y servir a todos.',
    ejercicios: [
      'Nombrar autoridades de la escuela (6 min).',
      'Unir cada autoridad con lo que hace (7 min).',
      'Elegir al encargado del curso de la semana (7 min).',
    ],
    juego: '«Elegimos»: el curso vota a un encargado de la semana y explica por qué.',
    evaluacion: {
      hacer1: {
        que: 'Nombra autoridades de la escuela y la comunidad',
        medicion: 'conteo',
        meta: 4,
      },
      hacer2: { que: 'Participa en una elección', medicion: 'cotejo' },
      ser: { que: 'Respeta a las autoridades y sus deberes', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Autoridades',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe su nombre.'],
          columnas: ['Autoridad', 'Nombre'],
          filas: [
            ['Director(a)', ''],
            ['Maestro(a)', ''],
            ['Presidente(a) del curso', ''],
          ],
        },
      ],
      bitacora: 'La autoridad de mi barrio o comunidad: ________',
    },
    clave: ['Nombres reales.'],
  },
  {
    id: 'cs1-fechas',
    tema: /fechas c[ií]vicas/i,
    titulo: 'Fechas cívicas de mi comunidad y de mi país',
    reto: '¿Por qué hay desfile el 6 de agosto?',
    calentamiento: 'Mostrar un calendario y marcar las fechas en que hay acto cívico.',
    explicacion:
      'Las fechas cívicas recuerdan hechos importantes: el 22 de enero (Estado Plurinacional), el 23 de marzo (Día del Mar), el 6 de agosto (Independencia de Bolivia) y el aniversario de nuestro departamento y comunidad. Se celebran con actos, desfiles y el himno.',
    ejercicios: [
      'Ubicar fechas cívicas en el calendario (7 min).',
      'Relacionar fecha y hecho (6 min).',
      'Practicar el saludo a la bandera (7 min).',
    ],
    juego: '«Desfile del curso»: los niños desfilan con la bandera de papel en orden.',
    evaluacion: {
      hacer1: { que: 'Relaciona fechas cívicas con su hecho', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Participa con respeto en el acto', medicion: 'cotejo' },
      ser: { que: 'Respeta los símbolos patrios', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Fechas cívicas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Fecha', 'Qué recordamos'],
          filas: [
            ['22 de enero', ''],
            ['23 de marzo', ''],
            ['6 de agosto', ''],
          ],
        },
      ],
      bitacora: 'El aniversario de mi departamento es el: ________',
    },
    clave: ['Estado Plurinacional · Día del Mar · Independencia'],
  },
  {
    id: 'cs1-simbolos',
    tema: /s[ií]mbolos (de mi|del) municipio/i,
    titulo: 'Los símbolos de mi municipio y departamento',
    reto: '¿De qué colores es la bandera de tu departamento?',
    calentamiento: 'Mostrar la bandera del departamento y del municipio.',
    explicacion:
      'Además de los símbolos de Bolivia, cada departamento y municipio tiene sus símbolos: bandera, escudo y a veces himno. Por ejemplo, la bandera de La Paz es roja y verde, la de Santa Cruz verde y blanca. Los respetamos en los actos cívicos.',
    ejercicios: [
      'Colorear la bandera del departamento (7 min).',
      'Reconocer el escudo (6 min).',
      'Comparar con la bandera de Bolivia (7 min).',
    ],
    juego: '«¿De quién es?»: el maestro muestra banderas y el curso dice de qué departamento son.',
    evaluacion: {
      hacer1: { que: 'Reconoce los símbolos de su departamento', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Colorea correctamente la bandera', medicion: 'cotejo' },
      ser: { que: 'Respeta los símbolos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mis símbolos',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja y colorea la bandera de tu departamento.'],
          cuadros: ['Bandera'],
        },
        { tipo: 'lineas', instrucciones: ['Escribe sus colores.'], rotulos: ['Colores:'] },
      ],
      bitacora: 'Dónde vi la bandera de mi departamento: ________',
    },
    clave: ['Colores de la bandera del departamento.'],
  },
]

const S2 = [
  {
    id: 'cs2-personajes',
    tema: /autobiograf|personaje/i,
    titulo: 'Personajes destacados de mi comunidad',
    reto: '¿Quién es la persona más admirada de tu barrio?',
    calentamiento:
      'Leer la autobiografía corta de un personaje boliviano (por ejemplo, una artesana o un deportista).',
    explicacion:
      'Un personaje destacado es alguien que ayudó a su comunidad: un fundador, una maestra, un dirigente, una artista o un deportista. Una autobiografía es la historia de la vida de alguien contada por él mismo, en primera persona («yo nací...»). Se ordena por fechas: nacimiento, infancia, lo que hizo.',
    ejercicios: [
      'Leer una autobiografía corta (7 min).',
      'Ordenar los hechos de su vida (6 min).',
      'Preparar preguntas para entrevistar a un personaje local (7 min).',
    ],
    juego:
      '«¿Quién soy?»: un niño lee pistas de una autobiografía y el curso adivina el personaje.',
    evaluacion: {
      hacer1: { que: 'Ordena los hechos de una vida', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Prepara una entrevista', medicion: 'niveles' },
      ser: { que: 'Valora a las personas que ayudan a su comunidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Personajes',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa la ficha del personaje.'],
          rotulos: ['Nombre:', 'Nació en:', 'Lo que hizo:', 'Por qué lo admiro:'],
        },
      ],
      bitacora: 'Un personaje de mi comunidad: ________',
    },
    clave: ['Datos del personaje investigado.'],
  },
  {
    id: 'cs2-evolucion',
    tema: /evoluci[oó]n/i,
    titulo: 'La evolución de mi comunidad',
    reto: '¿Siempre hubo luz eléctrica en tu barrio?',
    calentamiento: 'Mostrar fotos antiguas y actuales de una ciudad boliviana.',
    explicacion:
      'Las comunidades cambian con el tiempo: crecen, llegan caminos, luz, agua, escuelas, mercados y más familias. Algunas cosas se mantienen, como las fiestas y costumbres. Conocer esos cambios nos ayuda a valorar el esfuerzo de quienes vivieron antes.',
    ejercicios: [
      'Comparar fotos de antes y ahora (7 min).',
      'Ordenar cambios en una línea del tiempo (7 min).',
      'Preguntar a un mayor qué cambió (6 min).',
    ],
    juego: '«Máquina del tiempo»: el maestro nombra una época y los grupos actúan cómo se vivía.',
    evaluacion: {
      hacer1: { que: 'Compara la comunidad antes y ahora', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Ordena cambios en el tiempo', medicion: 'niveles' },
      ser: { que: 'Valora el trabajo de las generaciones anteriores', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi comunidad cambia',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Compara.'],
          columnas: ['', 'Antes', 'Ahora'],
          filas: [
            ['Caminos', '', ''],
            ['Casas', '', ''],
            ['Agua y luz', '', ''],
          ],
        },
      ],
      bitacora: 'Un cambio que me contó un mayor: ________',
    },
    clave: ['Respuesta del contexto.'],
  },
  {
    id: 'cs2-organizacion',
    tema: /formas de organizaci/i,
    titulo: 'Formas de organización local y municipal',
    reto: '¿Quién decide qué obra se hace en tu barrio?',
    calentamiento: 'Preguntar si conocen la junta vecinal o el sindicato de su comunidad.',
    explicacion:
      'Las comunidades se organizan para resolver sus necesidades: en la ciudad, la junta vecinal; en el campo, el sindicato agrario, el ayllu o la capitanía guaraní. Eligen autoridades y se reúnen en asamblea. El municipio, con el alcalde y el concejo, organiza el territorio y las obras.',
    ejercicios: [
      'Nombrar organizaciones de su comunidad (6 min).',
      'Unir cada organización con su autoridad (7 min).',
      'Hacer una asamblea del curso (7 min).',
    ],
    juego: '«Asamblea del curso»: el curso trata un problema real y decide votando.',
    evaluacion: {
      hacer1: { que: 'Nombra organizaciones locales', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Participa en una asamblea', medicion: 'cotejo' },
      ser: { que: 'Participa y respeta las decisiones', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Nos organizamos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Organización', 'Su autoridad'],
          filas: [
            ['Junta vecinal', ''],
            ['Sindicato agrario', ''],
            ['Municipio', ''],
          ],
        },
      ],
      bitacora: 'La organización de mi barrio o comunidad: ________',
    },
    clave: ['presidente · secretario general · alcalde'],
  },
  {
    id: 'cs2-instituciones',
    tema: /instituciones/i,
    titulo: 'Instituciones importantes de mi municipio',
    reto: '¿A dónde vas si te enfermas?',
    calentamiento: 'Nombrar lugares del municipio: hospital, alcaldía, policía, escuela.',
    explicacion:
      'Las instituciones son organizaciones que prestan un servicio a la población: la alcaldía (obras y trámites), el centro de salud, la escuela, la policía, los bomberos, la Defensoría de la Niñez y Adolescencia, el registro civil. Cada una tiene una función.',
    ejercicios: [
      'Unir cada institución con su función (7 min).',
      'Ubicarlas en un croquis del municipio (7 min).',
      'Decir a cuál acudir en cada caso (6 min).',
    ],
    juego:
      '«¿A dónde voy?»: el maestro plantea una situación y los grupos corren al cartel de la institución.',
    evaluacion: {
      hacer1: { que: 'Relaciona instituciones y funciones', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Decide a qué institución acudir', medicion: 'conteo', meta: 3 },
      ser: { que: 'Cuida los bienes de las instituciones', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Instituciones',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe su función.'],
          columnas: ['Institución', 'Función'],
          filas: [
            ['Alcaldía', ''],
            ['Centro de salud', ''],
            ['Policía', ''],
            ['Defensoría de la Niñez', ''],
          ],
        },
      ],
      bitacora: 'Una institución que visitó mi familia: ________',
    },
    clave: ['obras y trámites · atiende enfermos · seguridad · protege a los niños'],
  },
  {
    id: 'cs2-trabajo-comunitario',
    tema: /ayni|waqi|trabajo comunitario/i,
    titulo: 'El trabajo comunitario: ayni, minka y faena',
    reto: '¿Has ayudado a un vecino sin que te paguen?',
    calentamiento: 'Contar si en su comunidad hacen trabajos todos juntos.',
    explicacion:
      'En nuestros pueblos se trabaja en comunidad: el ayni es ayuda mutua (hoy te ayudo, mañana me ayudas); la minka (mink’a) es un trabajo para alguien a cambio de comida o productos; la faena es trabajo de todos para la comunidad, como limpiar un canal; el waqi es trabajar la tierra en sociedad y repartir la cosecha.',
    ejercicios: [
      'Relacionar cada forma con un ejemplo (7 min).',
      'Planear una faena del curso (7 min).',
      'Hacer ayni en parejas (6 min).',
    ],
    juego:
      '«Faena del aula»: todo el curso ordena y limpia el aula en 5 minutos, cada uno con su tarea.',
    evaluacion: {
      hacer1: { que: 'Distingue formas de trabajo comunitario', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Participa en una faena', medicion: 'cotejo' },
      ser: { que: 'Ayuda a sus compañeros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Trabajamos juntos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe un ejemplo.'],
          columnas: ['Forma', 'Ejemplo'],
          filas: [
            ['Ayni', ''],
            ['Minka', ''],
            ['Faena', ''],
          ],
        },
      ],
      bitacora: 'Un trabajo comunitario de mi barrio: ________',
    },
    clave: [
      'hoy te ayudo, mañana me ayudas · trabajo a cambio de comida · limpiar el canal entre todos',
    ],
  },
  {
    id: 'cs2-trueque',
    tema: /trueque/i,
    titulo: 'El trueque y la reciprocidad',
    reto: '¿Se puede conseguir algo sin dinero?',
    calentamiento: 'Cada niño trae un objeto pequeño (o un dibujo) para cambiar.',
    explicacion:
      'El trueque es cambiar un producto por otro sin usar dinero: papa del altiplano por fruta del valle. Se practica en ferias como la de Achocalla o Tiwanaku. La reciprocidad es dar y recibir de forma justa: si alguien me ayuda, yo también le ayudo.',
    ejercicios: [
      'Hacer un trueque en el aula (8 min).',
      'Decidir si un cambio es justo (6 min).',
      'Explicar qué es reciprocidad con un ejemplo (6 min).',
    ],
    juego: '«Feria del trueque»: los niños cambian láminas de productos de distintas regiones.',
    evaluacion: {
      hacer1: { que: 'Realiza un trueque justo', medicion: 'cotejo' },
      hacer2: { que: 'Explica la reciprocidad', medicion: 'niveles' },
      ser: { que: 'Es justo al intercambiar', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Trueque',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tu trueque.'],
          rotulos: ['Yo di:', 'Recibí:', '¿Fue justo? ¿Por qué?'],
        },
      ],
      bitacora: 'Un trueque que hizo mi familia: ________',
    },
    clave: ['Respuestas propias; justo si ambos quedan contentos.'],
  },
  {
    id: 'cs2-ferias',
    tema: /intercambio comercial/i,
    titulo: 'Ferias y mercados del municipio',
    reto: '¿Qué día hay feria en tu comunidad?',
    calentamiento: 'Nombrar productos que se compran en la feria.',
    explicacion:
      'En las ferias y mercados se compran y venden productos. Los productores del campo llevan papa, leche, queso o frutas, y compran ropa o herramientas. Hay ferias semanales, ferias grandes como la Alasita y mercados en las ciudades. El comercio une a las comunidades.',
    ejercicios: [
      'Clasificar productos por puesto (6 min).',
      'Hacer cuentas sencillas de compra (8 min).',
      'Comparar feria y supermercado (6 min).',
    ],
    juego: '«Mercado del curso»: puestos con láminas y monedas de papel; se compra y se da vuelto.',
    evaluacion: {
      hacer1: { que: 'Realiza compras sencillas', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Describe una feria de su municipio', medicion: 'niveles' },
      ser: { que: 'Trata con respeto a vendedores y compradores', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La feria',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Calcula.'],
          columnas: ['Compra', 'Precio'],
          filas: [
            ['1 kilo de papa', 'Bs 5'],
            ['1 queso', 'Bs 10'],
            ['Total', ''],
          ],
        },
      ],
      bitacora: 'El día de feria en mi comunidad: ________',
    },
    clave: ['Bs 15'],
  },
  {
    id: 'cs2-productos-nacionales',
    tema: /productos nacionales/i,
    titulo: 'Consumimos productos hechos en Bolivia',
    reto: '¿Tu lonchera tiene productos bolivianos?',
    calentamiento: 'Revisar etiquetas de productos y buscar «Hecho en Bolivia».',
    explicacion:
      'Consumir productos nacionales es comprar lo que se produce en Bolivia: quinua, café, chocolate, leche, frutas, textiles. Así ayudamos a nuestros productores, hay más trabajo y los productos llegan frescos. Las etiquetas dicen dónde se fabricó.',
    ejercicios: [
      'Leer etiquetas y clasificar (7 min).',
      'Hacer una lista de productos bolivianos (6 min).',
      'Crear un cartel «Consume lo nuestro» (7 min).',
    ],
    juego: '«Supermercado boliviano»: los grupos llenan una canasta solo con productos nacionales.',
    evaluacion: {
      hacer1: { que: 'Identifica productos nacionales', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Explica por qué consumirlos', medicion: 'niveles' },
      ser: { que: 'Valora lo que produce su país', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Hecho en Bolivia',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe dónde se produce.'],
          columnas: ['Producto', 'Departamento'],
          filas: [
            ['Quinua', ''],
            ['Café', ''],
            ['Castaña', ''],
          ],
        },
      ],
      bitacora: 'Un producto boliviano de mi casa: ________',
    },
    clave: ['Oruro o Potosí · La Paz (Yungas) · Pando o Beni'],
  },
  {
    id: 'cs2-despatriarcalizacion',
    tema: /despatriarcalizaci/i,
    titulo: 'Juegos y tareas compartidas sin estereotipos',
    reto: '¿Hay juegos solo para niñas?',
    calentamiento: 'Lista de juegos del recreo: ¿quién juega cada uno?',
    explicacion:
      'Un estereotipo es una idea equivocada como «el fútbol es de varones» o «cocinar es de mujeres». Despatriarcalizar es que mujeres y varones tengan las mismas oportunidades: todos podemos jugar a lo que queramos, ayudar en casa, estudiar y opinar. Nadie manda sobre otro por ser varón.',
    ejercicios: [
      'Revisar frases con estereotipos (7 min).',
      'Repartir tareas de casa por igual (6 min).',
      'Inventar un juego para todos (7 min).',
    ],
    juego: '«Todos jugamos»: niñas y niños mezclados juegan un juego nuevo inventado por el curso.',
    evaluacion: {
      hacer1: { que: 'Reconoce estereotipos', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Propone tareas compartidas', medicion: 'niveles' },
      ser: { que: 'Trata con igualdad a niñas y niños', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Iguales',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V o F.'],
          frases: [
            'Las niñas pueden jugar fútbol.',
            'Solo mamá lava los platos.',
            'Los niños pueden cuidar a sus hermanos.',
            'Todos opinamos en la familia.',
          ],
        },
      ],
      bitacora: 'Una tarea que hago con mi papá o mamá: ________',
    },
    clave: ['V · F · V · V'],
  },
  {
    id: 'cs2-vida-armoniosa',
    tema: /vida armoniosa/i,
    titulo: 'La vida armoniosa y el Vivir Bien',
    reto: '¿Qué hace feliz a tu familia?',
    calentamiento: 'Ronda de palabras: algo que hace feliz a su familia.',
    explicacion:
      'Vivir Bien es vivir en armonía con la familia, la comunidad y la naturaleza: compartir, respetarse, ayudarse, conversar para resolver los problemas y cuidar la Madre Tierra. No se trata de tener más cosas, sino de convivir mejor.',
    ejercicios: [
      'Listar acciones que dan armonía (7 min).',
      'Resolver un conflicto conversando (7 min).',
      'Hacer un compromiso familiar (6 min).',
    ],
    juego:
      '«El tejido de la armonía»: con una lana, cada niño dice algo que le da a la comunidad y pasa el ovillo.',
    evaluacion: {
      hacer1: { que: 'Reconoce acciones de armonía', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Resuelve un conflicto dialogando', medicion: 'niveles' },
      ser: { que: 'Convive en armonía', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Vivir Bien',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tres acciones para vivir en armonía.'],
          rotulos: ['1.', '2.', '3.'],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja a tu familia compartiendo.'],
          cuadros: ['Mi familia'],
        },
      ],
      bitacora: 'Lo que hice hoy por la armonía en casa: ________',
    },
    clave: ['Por ejemplo: ayudar, compartir, conversar'],
  },
  {
    id: 'cs2-normas',
    tema: /normas (de convivencia|sociales de convivencia)/i,
    titulo: 'Normas de convivencia en la familia y la comunidad',
    reto: '¿Qué pasa si nadie respeta el turno?',
    calentamiento: 'Hacer una fila desordenada y luego ordenada para salir.',
    explicacion:
      'Las normas sociales son reglas que la comunidad acuerda para vivir bien: saludar, respetar a los mayores, esperar el turno, no botar basura, cumplir horarios, participar en las reuniones. Si no se cumplen hay conflictos.',
    ejercicios: [
      'Clasificar normas de casa y comunidad (7 min).',
      'Analizar qué pasa si no se cumplen (6 min).',
      'Proponer una norma para el barrio (7 min).',
    ],
    juego: '«Ciudad sin reglas»: los grupos dramatizan un barrio sin normas y luego con normas.',
    evaluacion: {
      hacer1: { que: 'Reconoce normas de convivencia', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Explica por qué son necesarias', medicion: 'niveles' },
      ser: { que: 'Cumple las normas de convivencia', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Normas para vivir bien',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe una norma.'],
          columnas: ['Lugar', 'Norma'],
          filas: [
            ['Familia', ''],
            ['Escuela', ''],
            ['Barrio', ''],
          ],
        },
      ],
      bitacora: 'Una norma de mi comunidad: ________',
    },
    clave: ['Normas del contexto.'],
  },
  {
    id: 'cs2-bienes',
    tema: /bienes comunes/i,
    titulo: 'El cuidado de los bienes comunes',
    reto: '¿De quién es la plaza?',
    calentamiento: 'Mostrar una foto de una plaza limpia y otra sucia.',
    explicacion:
      'Los bienes comunes son de todos: la plaza, el parque, la cancha, la escuela, las calles, el agua, los ríos. Como son de todos, todos debemos cuidarlos: no rayarlos, no romperlos, no botar basura y avisar si algo está dañado.',
    ejercicios: [
      'Nombrar bienes comunes del barrio (6 min).',
      'Separar acciones que cuidan y que dañan (7 min).',
      'Planear una limpieza del patio (7 min).',
    ],
    juego: '«Guardianes del patio»: los grupos recogen basura del patio en 5 minutos.',
    evaluacion: {
      hacer1: { que: 'Identifica bienes comunes', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Participa en su cuidado', medicion: 'cotejo' },
      ser: { que: 'Cuida lo que es de todos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Lo que es de todos',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V si cuida y F si daña.'],
          frases: [
            'Rayar los bancos.',
            'Botar basura en el basurero.',
            'Romper las plantas.',
            'Avisar si algo está roto.',
          ],
        },
      ],
      bitacora: 'Un bien común de mi barrio: ________',
    },
    clave: ['F · V · F · V'],
  },
  {
    id: 'cs2-simbolos-patrios',
    tema: /s[ií]mbolos patrios/i,
    titulo: 'Los símbolos patrios del Estado Plurinacional',
    reto: '¿Cuántos símbolos patrios tiene Bolivia?',
    calentamiento: 'Mostrar la tricolor, la wiphala, el escudo y escuchar el himno.',
    explicacion:
      'Los símbolos patrios representan a Bolivia: la bandera tricolor (rojo, amarillo y verde), el escudo, el himno nacional, la wiphala, la flor de la kantuta y la flor del patujú. La Constitución los reconoce (Art. 6). Los respetamos en los actos: de pie y en silencio al cantar el himno.',
    ejercicios: [
      'Nombrar y reconocer los símbolos (6 min).',
      'Colorear la tricolor y la wiphala (8 min).',
      'Practicar la actitud en el himno (6 min).',
    ],
    juego: '«Encuentra el símbolo»: el maestro muestra partes y los grupos adivinan el símbolo.',
    evaluacion: {
      hacer1: { que: 'Reconoce los símbolos patrios', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Muestra respeto en el himno', medicion: 'cotejo' },
      ser: { que: 'Respeta los símbolos patrios', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Símbolos patrios',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe los seis símbolos.'],
          rotulos: ['1.', '2.', '3.', '4.', '5.', '6.'],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja y colorea la bandera tricolor.'],
          cuadros: ['Bandera'],
        },
      ],
      bitacora: 'El símbolo que más me gusta: ________',
    },
    clave: ['tricolor · escudo · himno · wiphala · kantuta · patujú'],
  },
  {
    id: 'cs2-fechas',
    tema: /fechas c[ií]vicas/i,
    titulo: 'Fechas cívicas del municipio y la provincia',
    reto: '¿Cuándo es el aniversario de tu municipio?',
    calentamiento: 'Buscar en el calendario el aniversario del municipio.',
    explicacion:
      'Además de las fechas de Bolivia, cada municipio y provincia celebra su aniversario de creación o fundación, con desfiles, ferias y actos. Recuerdan a sus fundadores y personajes. Conocer esas fechas fortalece la identidad.',
    ejercicios: [
      'Ubicar fechas cívicas locales (7 min).',
      'Investigar qué se recuerda (7 min).',
      'Preparar un número para el acto (6 min).',
    ],
    juego: '«El acto del curso»: los grupos preparan un saludo, una poesía o una canción.',
    evaluacion: {
      hacer1: { que: 'Ubica fechas cívicas locales', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Participa en un acto cívico', medicion: 'cotejo' },
      ser: { que: 'Participa con respeto en los actos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Fechas de mi municipio',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Fecha', 'Qué celebramos'],
          filas: [
            ['', 'Aniversario del municipio'],
            ['', 'Aniversario del departamento'],
            ['6 de agosto', ''],
          ],
        },
      ],
      bitacora: 'Cómo se celebra en mi municipio: ________',
    },
    clave: ['Fechas del contexto; 6 de agosto = Independencia.'],
  },
  {
    id: 'cs2-idiomas-musica',
    tema: /idiomas y (la )?m[uú]sica/i,
    titulo: 'Los idiomas y la música de nuestras culturas',
    reto: '¿Conoces una canción en aymara, quechua o guaraní?',
    calentamiento: 'Escuchar un huayño, una cueca y un taquirari.',
    explicacion:
      'Las culturas de Bolivia tienen sus idiomas y su música. Hay ritmos como el huayño, la cueca, el taquirari, la morenada, el carnavalito y el chovena. Muchas canciones se cantan en aymara, quechua o guaraní. La música une a las familias en las fiestas.',
    ejercicios: [
      'Reconocer ritmos al escucharlos (7 min).',
      'Aprender un saludo y una estrofa en una lengua originaria (7 min).',
      'Relacionar ritmos con regiones (6 min).',
    ],
    juego: '«Baila el ritmo»: suena un ritmo y los grupos bailan como corresponde.',
    evaluacion: {
      hacer1: { que: 'Reconoce ritmos de Bolivia', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Canta o saluda en una lengua originaria', medicion: 'cotejo' },
      ser: { que: 'Valora la música de su cultura', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Música e idiomas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe la región.'],
          columnas: ['Ritmo', 'Región'],
          filas: [
            ['Huayño', ''],
            ['Taquirari', ''],
            ['Cueca', ''],
          ],
        },
      ],
      bitacora: 'La canción que más le gusta a mi familia: ________',
    },
    clave: ['altiplano y valles · oriente · valles (Chuquisaca, Tarija)'],
  },
  {
    id: 'cs2-instrumentos',
    tema: /instrumentos musicales/i,
    titulo: 'Los instrumentos musicales de nuestras culturas',
    reto: '¿Con qué se hace la música de la fiesta?',
    calentamiento: 'Escuchar sonidos de zampoña, charango y bombo.',
    explicacion:
      'Nuestras culturas tienen instrumentos de viento (zampoña, quena, tarka, pinkillo), de cuerda (charango, guitarra, violín) y de percusión (bombo, wankara, caja). Muchos se hacen con caña, madera o cuero. Algunos se tocan en épocas especiales, como la tarka en carnaval.',
    ejercicios: [
      'Clasificar instrumentos por tipo (7 min).',
      'Fabricar una zampoña con pajillas (8 min).',
      'Tocar un ritmo en grupo (5 min).',
    ],
    juego:
      '«La banda del curso»: con instrumentos hechos a mano, los grupos tocan un ritmo sencillo.',
    evaluacion: {
      hacer1: { que: 'Clasifica instrumentos', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Construye un instrumento sencillo', medicion: 'cotejo' },
      ser: { que: 'Cuida los instrumentos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Instrumentos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Marca con X.'],
          columnas: ['Instrumento', 'Viento', 'Cuerda', 'Percusión'],
          filas: [
            ['Zampoña', '', '', ''],
            ['Charango', '', '', ''],
            ['Bombo', '', '', ''],
          ],
        },
      ],
      bitacora: 'Un instrumento que hay en mi casa: ________',
    },
    clave: ['viento · cuerda · percusión'],
  },
  {
    id: 'cs2-medios-comunicacion',
    tema: /medios de comunicaci/i,
    titulo: 'Los medios de comunicación y su uso responsable',
    reto: '¿Cómo se entera tu familia de las noticias?',
    calentamiento: 'Nombrar medios: radio, tele, periódico, celular.',
    explicacion:
      'Los medios de comunicación nos informan y entretienen: radio, televisión, periódicos, internet y redes sociales. En el municipio hay radios comunitarias que avisan de reuniones y emergencias. Se usan con responsabilidad: no creer todo, preguntar a un adulto, no pasar mucho tiempo en pantallas.',
    ejercicios: [
      'Clasificar medios (6 min).',
      'Escuchar una noticia de radio y contarla (7 min).',
      'Hacer reglas para usar el celular (7 min).',
    ],
    juego: '«Radio del curso»: un grupo hace un noticiero corto de la escuela.',
    evaluacion: {
      hacer1: { que: 'Nombra medios de comunicación', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Propone reglas de uso responsable', medicion: 'conteo', meta: 3 },
      ser: { que: 'Usa las pantallas con moderación', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Medios',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tres reglas para usar el celular.'],
          rotulos: ['1.', '2.', '3.'],
        },
      ],
      bitacora: 'El medio que más usa mi familia: ________',
    },
    clave: ['Por ejemplo: poco tiempo, preguntar a un adulto, no hablar con extraños'],
  },
  {
    id: 'cs2-vias',
    tema: /v[ií]as de transporte|medios (y v[ií]as )?de transporte/i,
    titulo: 'Medios y vías de transporte de mi municipio',
    reto: '¿Por dónde viajan los camiones y el tren?',
    calentamiento: 'Dibujar en la pizarra un camino, una vía de tren y un río.',
    explicacion:
      'Las vías de transporte son los caminos por donde se mueven los medios: carreteras y calles (autos, buses), rieles (tren), ríos y lagos (botes), aire (aviones) y cables (teleférico). En el municipio hay caminos de tierra y asfaltados. Las vías unen comunidades y permiten llevar productos.',
    ejercicios: [
      'Relacionar medios con su vía (7 min).',
      'Dibujar las vías de su municipio (7 min).',
      'Explicar por qué son importantes (6 min).',
    ],
    juego:
      '«Viaje por Bolivia»: los grupos eligen medio y vía para llevar papa de Potosí a Santa Cruz.',
    evaluacion: {
      hacer1: { que: 'Relaciona medios y vías', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Explica la importancia de las vías', medicion: 'niveles' },
      ser: { que: 'Respeta las normas al viajar', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Vías de transporte',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe la vía.'],
          columnas: ['Medio', 'Vía'],
          filas: [
            ['Tren', ''],
            ['Bote', ''],
            ['Bus', ''],
            ['Teleférico', ''],
          ],
        },
      ],
      bitacora: 'El transporte de mi municipio: ________',
    },
    clave: ['rieles · río o lago · carretera · cable'],
  },
  {
    id: 'cs2-educacion-vial',
    tema: /educaci[oó]n vial|se[nñ]ales de tr/i,
    titulo: 'Educación vial: el peatón responsable',
    reto: '¿Por dónde se cruza la calle?',
    calentamiento: 'Mostrar señales de tránsito y adivinar qué significan.',
    explicacion:
      'Un peatón responsable camina por la acera, cruza por la cebra o la esquina, mira a ambos lados, respeta el semáforo y no juega en la calle. Las señales de tránsito avisan: «pare», «paso de peatones», «zona escolar». En el auto usamos cinturón y en moto, casco.',
    ejercicios: [
      'Reconocer señales (6 min).',
      'Practicar cruzar en el patio (8 min).',
      'Hacer una señal de cartón (6 min).',
    ],
    juego:
      '«Calle segura»: en el patio hay cebra y semáforo; los niños cruzan siguiendo las reglas.',
    evaluacion: {
      hacer1: { que: 'Reconoce señales de tránsito', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Cruza correctamente la calle', medicion: 'cotejo' },
      ser: { que: 'Respeta las normas de tránsito', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Peatón responsable',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V o F.'],
          frases: [
            'Cruzo por la cebra.',
            'Juego en la calle.',
            'Miro a ambos lados.',
            'Cruzo con luz roja.',
          ],
        },
      ],
      bitacora: 'La señal de tránsito cerca de mi escuela: ________',
    },
    clave: ['V · F · V · F'],
  },
  {
    id: 'cs2-seguridad-ciudadana',
    tema: /seguridad ciudadana/i,
    titulo: 'La seguridad ciudadana en mi barrio',
    reto: '¿Qué haces si te pierdes en el mercado?',
    calentamiento: 'Plantear: «Te perdiste en la feria, ¿qué haces?»',
    explicacion:
      'La seguridad ciudadana es vivir tranquilos en el barrio. Ayuda que haya luz en las calles, que los vecinos se organicen, conocer el teléfono de la policía (110) y saber nuestra dirección. Si nos perdemos, buscamos a un policía o una vendedora y decimos el nombre de nuestros padres.',
    ejercicios: [
      'Listar lugares seguros del barrio (6 min).',
      'Practicar qué hacer si se pierden (7 min).',
      'Aprender dirección y teléfono (7 min).',
    ],
    juego: '«Me perdí»: un niño «se pierde» y practica pedir ayuda a la persona correcta.',
    evaluacion: {
      hacer1: { que: 'Sabe qué hacer si se pierde', medicion: 'cotejo' },
      hacer2: { que: 'Identifica lugares seguros', medicion: 'conteo', meta: 3 },
      ser: { que: 'Cuida a los más pequeños', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Barrio seguro',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa.'],
          rotulos: ['Mi dirección:', 'Teléfono de mi familia:', 'Teléfono de la policía:'],
        },
      ],
      bitacora: 'Un lugar seguro de mi barrio: ________',
    },
    clave: ['110'],
  },
]

const S3 = [
  {
    id: 'cs3-ubicacion',
    tema: /ubicaci[oó]n geogr/i,
    titulo: 'Ubicación geográfica de mi departamento',
    reto: '¿Con qué departamentos limita el tuyo?',
    calentamiento: 'Mostrar el mapa de Bolivia y pintar el departamento propio.',
    explicacion:
      'Bolivia tiene nueve departamentos. Para ubicar el nuestro usamos los puntos cardinales (norte, sur, este, oeste) y los límites: con qué departamentos o países colinda. Cada departamento tiene una capital, por ejemplo La Paz, Cochabamba, Santa Cruz de la Sierra o Sucre.',
    ejercicios: [
      'Ubicar el departamento en el mapa (6 min).',
      'Escribir sus límites con puntos cardinales (8 min).',
      'Ubicar la capital (6 min).',
    ],
    juego:
      '«La rosa de los vientos»: el maestro dice un punto cardinal y los niños señalan hacia él en el patio.',
    evaluacion: {
      hacer1: { que: 'Ubica su departamento en el mapa', medicion: 'cotejo' },
      hacer2: { que: 'Nombra sus límites', medicion: 'conteo', meta: 4 },
      ser: { que: 'Valora su departamento', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi departamento',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa los límites.'],
          columnas: ['Punto cardinal', 'Limita con'],
          filas: [
            ['Norte', ''],
            ['Sur', ''],
            ['Este', ''],
            ['Oeste', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Mi departamento y su capital.'],
          rotulos: ['Departamento:', 'Capital:'],
        },
      ],
      bitacora: 'Un lugar de mi departamento que quiero conocer: ________',
    },
    clave: ['Límites reales del departamento.'],
  },
  {
    id: 'cs3-division',
    tema: /divisi[oó]n pol/i,
    titulo: 'La división política de Bolivia',
    reto: '¿Cuántos departamentos tiene Bolivia?',
    calentamiento: 'Armar un rompecabezas del mapa de Bolivia.',
    explicacion:
      'Bolivia se divide en 9 departamentos: La Paz, Oruro, Potosí, Cochabamba, Chuquisaca, Tarija, Santa Cruz, Beni y Pando. Cada departamento se divide en provincias, y las provincias en municipios. Sucre es la capital constitucional y La Paz la sede de gobierno.',
    ejercicios: [
      'Armar el rompecabezas (7 min).',
      'Unir departamentos con su capital (7 min).',
      'Ordenar departamento, provincia y municipio (6 min).',
    ],
    juego: '«Viaje por los 9»: los grupos pasan por 9 estaciones-departamento y dicen su capital.',
    evaluacion: {
      hacer1: { que: 'Nombra los 9 departamentos', medicion: 'conteo', meta: 9 },
      hacer2: { que: 'Relaciona departamentos y capitales', medicion: 'conteo', meta: 9 },
      ser: { que: 'Respeta a las personas de todas las regiones', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Bolivia: 9 departamentos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe la capital.'],
          columnas: ['Departamento', 'Capital'],
          filas: [
            ['Beni', ''],
            ['Pando', ''],
            ['Chuquisaca', ''],
            ['Tarija', ''],
            ['Oruro', ''],
          ],
        },
      ],
      bitacora: 'Mi departamento, provincia y municipio: ________',
    },
    clave: ['Trinidad · Cobija · Sucre · Tarija · Oruro'],
  },
  {
    id: 'cs3-geografia',
    tema: /geograf[ií]a, fauna y clima/i,
    titulo: 'Geografía, fauna y clima de mi departamento',
    reto: '¿Tu departamento tiene montañas, valles o llanos?',
    calentamiento: 'Mostrar fotos del paisaje del departamento.',
    explicacion:
      'Cada departamento tiene su geografía (montañas, valles, llanuras, ríos, lagos), su clima (frío, templado, cálido) y su fauna: en el altiplano llamas, vicuñas y cóndores; en los valles zorros y loros; en los llanos jaguares, monos y bufeos. El clima depende sobre todo de la altura.',
    ejercicios: [
      'Describir la geografía del departamento (7 min).',
      'Relacionar animales con su región (6 min).',
      'Hacer un mapa con símbolos (7 min).',
    ],
    juego: '«Safari boliviano»: el maestro nombra un animal y los grupos dicen en qué región vive.',
    evaluacion: {
      hacer1: { que: 'Describe la geografía de su departamento', medicion: 'niveles' },
      hacer2: { que: 'Relaciona fauna y región', medicion: 'conteo', meta: 4 },
      ser: { que: 'Protege la fauna de su departamento', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi tierra',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa sobre tu departamento.'],
          rotulos: ['Relieve:', 'Clima:', 'Un río o lago:', 'Animales:'],
        },
      ],
      bitacora: 'El animal más representativo de mi departamento: ________',
    },
    clave: ['Respuesta del contexto.'],
  },
  {
    id: 'cs3-clima',
    tema: /clima de mi regi/i,
    titulo: 'El clima de mi región y su influencia',
    reto: '¿Por qué en tu región se siembra lo que se siembra?',
    calentamiento: 'Registrar la temperatura de hoy y compararla con otra ciudad.',
    explicacion:
      'El clima es cómo es el tiempo de un lugar durante muchos años: frío, templado o cálido; seco o lluvioso. Influye en la ropa, las casas (de adobe en el altiplano, con techos altos en el oriente), los cultivos y las fiestas. A más altura, más frío.',
    ejercicios: [
      'Comparar climas de tres ciudades (7 min).',
      'Relacionar clima con ropa, casa y cultivos (7 min).',
      'Describir el clima propio (6 min).',
    ],
    juego:
      '«¿Qué me pongo?»: el maestro nombra una ciudad y los niños hacen la mímica de vestirse para su clima.',
    evaluacion: {
      hacer1: { que: 'Describe el clima de su región', medicion: 'niveles' },
      hacer2: { que: 'Relaciona el clima con la vida diaria', medicion: 'conteo', meta: 3 },
      ser: { que: 'Se adapta al clima de su región', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El clima',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['', 'Mi región', 'Otra región'],
          filas: [
            ['Clima', '', ''],
            ['Ropa', '', ''],
            ['Cultivo', '', ''],
          ],
        },
      ],
      bitacora: 'La época del año que más me gusta: ________',
    },
    clave: ['Respuesta del contexto.'],
  },
  {
    id: 'cs3-fauna',
    tema: /fauna de mi provincia/i,
    titulo: 'La fauna de mi provincia y su cuidado',
    reto: '¿Qué animales silvestres viven cerca?',
    calentamiento: 'Escuchar sonidos de animales de la región.',
    explicacion:
      'La fauna es el conjunto de animales de un lugar. Cada provincia tiene animales silvestres propios. Algunos están en peligro por la caza, el tráfico y la quema de bosques, como el jucumari, la paraba y la vicuña. Los cuidamos no cazándolos ni comprándolos y protegiendo su hábitat.',
    ejercicios: [
      'Listar animales de la provincia (6 min).',
      'Clasificar amenazas (7 min).',
      'Hacer un cartel de cuidado (7 min).',
    ],
    juego:
      '«Guardaparques»: los grupos protegen a «animales» de los «cazadores» con acciones de cuidado.',
    evaluacion: {
      hacer1: { que: 'Nombra la fauna de su provincia', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Explica cómo protegerla', medicion: 'conteo', meta: 3 },
      ser: { que: 'Rechaza la caza y el tráfico de animales', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Fauna de mi provincia',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Animal', 'Amenaza', 'Cuidado'],
          filas: [
            ['', '', ''],
            ['', '', ''],
          ],
        },
      ],
      bitacora: 'Un animal que quiero proteger: ________',
    },
    clave: ['Animales y cuidados del contexto.'],
  },
  {
    id: 'cs3-recursos',
    tema: /recursos naturales( de bolivia|:)/i,
    titulo: 'Los recursos naturales de Bolivia',
    reto: '¿De dónde salen el gas y la plata?',
    calentamiento: 'Mostrar objetos: un trozo de metal, sal, madera, una garrafa (foto).',
    explicacion:
      'Los recursos naturales son lo que la naturaleza nos da: minerales (estaño, plata, zinc, litio), gas, agua, bosques, tierra fértil, animales. La Constitución dice que los recursos naturales son del pueblo boliviano y los administra el Estado (Art. 349). Unos se renuevan (bosques, agua si se cuida) y otros se acaban (minerales, gas).',
    ejercicios: [
      'Clasificar recursos renovables y no renovables (7 min).',
      'Ubicarlos en el mapa (7 min).',
      'Explicar de quién son (6 min).',
    ],
    juego:
      '«¿Se acaba o no?»: el maestro nombra un recurso y los niños se agachan si se acaba o saltan si se renueva.',
    evaluacion: {
      hacer1: { que: 'Clasifica recursos naturales', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Explica a quién pertenecen', medicion: 'niveles' },
      ser: { que: 'Usa los recursos con cuidado', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Recursos naturales',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Marca con X.'],
          columnas: ['Recurso', 'Renovable', 'No renovable'],
          filas: [
            ['Agua', '', ''],
            ['Gas', '', ''],
            ['Bosque', '', ''],
            ['Plata', '', ''],
          ],
        },
      ],
      bitacora: 'Un recurso natural de mi departamento: ________',
    },
    clave: ['renovable · no renovable · renovable · no renovable'],
  },
  {
    id: 'cs3-uso-recursos',
    tema: /uso responsable de los recursos/i,
    titulo: 'El uso responsable de los recursos naturales',
    reto: '¿Qué pasa si cortamos todos los árboles?',
    calentamiento: 'Mostrar una botella de agua: ¿cuánta gente podría tomar de ella?',
    explicacion:
      'Usar con responsabilidad es tomar solo lo necesario y cuidar que alcance para los que vienen: ahorrar agua y luz, no quemar bosques, reciclar, no tirar basura a los ríos y plantar árboles. Así respetamos a la Madre Tierra.',
    ejercicios: [
      'Listar formas de desperdicio (6 min).',
      'Proponer acciones de ahorro (7 min).',
      'Hacer un plan del curso (7 min).',
    ],
    juego:
      '«La reserva»: los grupos reparten fichas-recurso; si gastan todo en la primera ronda no queda para la siguiente.',
    evaluacion: {
      hacer1: { que: 'Propone acciones de uso responsable', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Explica por qué cuidar los recursos', medicion: 'niveles' },
      ser: { que: 'Ahorra agua, luz y papel', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Uso responsable',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe una acción para cuidar.'],
          rotulos: ['El agua:', 'Los bosques:', 'La energía:'],
        },
      ],
      bitacora: 'Lo que hago para ahorrar en casa: ________',
    },
    clave: ['cerrar el grifo · no quemar · apagar la luz'],
  },
  {
    id: 'cs3-actividades-productivas',
    tema: /actividades productivas/i,
    titulo: 'Las actividades productivas de mi municipio',
    reto: '¿Qué produce tu municipio?',
    calentamiento: 'Nombrar productos que se venden en la feria del municipio.',
    explicacion:
      'Las actividades productivas son las que producen bienes: la agricultura (cultivar), la ganadería (criar animales), la minería (sacar minerales) y la industria (transformar materia prima en productos). Cada municipio se dedica a algunas según su clima y sus recursos.',
    ejercicios: [
      'Clasificar actividades (7 min).',
      'Relacionar productos con actividades (6 min).',
      'Hacer el mapa productivo del municipio (7 min).',
    ],
    juego:
      '«La cadena productiva»: los grupos ordenan tarjetas de la leche: vaca, ordeño, planta, bolsa, tienda.',
    evaluacion: {
      hacer1: { que: 'Clasifica actividades productivas', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Relaciona productos con actividades', medicion: 'conteo', meta: 4 },
      ser: { que: 'Valora el trabajo de los productores', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Lo que producimos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe la actividad.'],
          columnas: ['Producto', 'Actividad'],
          filas: [
            ['Papa', ''],
            ['Leche', ''],
            ['Estaño', ''],
            ['Fideo', ''],
          ],
        },
      ],
      bitacora: 'Lo que produce mi municipio: ________',
    },
    clave: ['agricultura · ganadería · minería · industria'],
  },
  {
    id: 'cs3-ganaderia',
    tema: /ganader[ií]a y la agricultura/i,
    titulo: 'La ganadería y la agricultura en mi provincia',
    reto: '¿Qué se cultiva y qué animales se crían en tu provincia?',
    calentamiento: 'Mostrar semillas de maíz, quinua, papa y una foto de ganado.',
    explicacion:
      'La agricultura es cultivar la tierra: papa, quinua, maíz, trigo, frutas, caña, arroz. La ganadería es criar animales: llamas y ovejas en el altiplano, vacas en los valles y llanos, cerdos y gallinas en todas partes. Dan alimento, lana, cuero y trabajo a muchas familias.',
    ejercicios: [
      'Relacionar cultivos con regiones (7 min).',
      'Relacionar animales con lo que dan (6 min).',
      'Ordenar el ciclo de la siembra (7 min).',
    ],
    juego:
      '«Siembra y cosecha»: los niños hacen la mímica de preparar la tierra, sembrar, regar y cosechar.',
    evaluacion: {
      hacer1: { que: 'Relaciona cultivos y regiones', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Explica lo que dan los animales', medicion: 'conteo', meta: 4 },
      ser: { que: 'Valora el trabajo del campo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Campo productivo',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe lo que nos da.'],
          columnas: ['Animal', 'Nos da'],
          filas: [
            ['Llama', ''],
            ['Vaca', ''],
            ['Oveja', ''],
            ['Gallina', ''],
          ],
        },
      ],
      bitacora: 'Un cultivo de mi provincia: ________',
    },
    clave: ['lana, carne, carga · leche, carne · lana · huevos'],
  },
  {
    id: 'cs3-industria',
    tema: /industria/i,
    titulo: 'La industria y la transformación de productos',
    reto: '¿Cómo se convierte el trigo en pan?',
    calentamiento: 'Mostrar trigo, harina y pan, y ordenarlos.',
    explicacion:
      'La industria transforma la materia prima en productos: el trigo en harina y pan, la leche en queso y yogur, el algodón en tela, la caña en azúcar. Puede ser artesanal (en casa o taller) o en fábricas. Bolivia tiene industrias de alimentos, textiles y cemento.',
    ejercicios: [
      'Ordenar cadenas de transformación (7 min).',
      'Distinguir materia prima y producto (6 min).',
      'Hacer un producto sencillo en el aula (7 min).',
    ],
    juego:
      '«La fábrica del curso»: en cadena, cada grupo hace un paso (doblar, pegar, decorar) para fabricar tarjetas.',
    evaluacion: {
      hacer1: { que: 'Distingue materia prima y producto', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Ordena una cadena de transformación', medicion: 'conteo', meta: 3 },
      ser: { que: 'Trabaja en equipo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Transformamos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe el producto.'],
          columnas: ['Materia prima', 'Producto'],
          filas: [
            ['Trigo', ''],
            ['Leche', ''],
            ['Caña', ''],
            ['Algodón', ''],
          ],
        },
      ],
      bitacora: 'Un producto industrial de mi municipio: ________',
    },
    clave: ['pan · queso · azúcar · tela'],
  },
  {
    id: 'cs3-fundacion',
    tema: /fundaci[oó]n/i,
    titulo: 'La creación o fundación de mi municipio',
    reto: '¿Cuándo nació tu municipio?',
    calentamiento: 'Mostrar el escudo o la bandera del municipio.',
    explicacion:
      'Cada municipio tiene una historia de creación: una ley, una fecha y personas que lucharon por ella. Muchos pueblos existían desde antes como comunidades originarias. Investigamos su fecha, su nombre y sus personajes en la alcaldía, en libros o preguntando a los mayores.',
    ejercicios: [
      'Preparar preguntas de investigación (6 min).',
      'Hacer una línea del tiempo del municipio (8 min).',
      'Explicar el significado del nombre (6 min).',
    ],
    juego:
      '«Periodistas del municipio»: los grupos entrevistan al maestro como si fuera un fundador.',
    evaluacion: {
      hacer1: { que: 'Investiga la historia del municipio', medicion: 'niveles' },
      hacer2: { que: 'Ordena hechos en una línea del tiempo', medicion: 'conteo', meta: 3 },
      ser: { que: 'Valora la historia de su municipio', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi municipio nació',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Investiga y completa.'],
          rotulos: [
            'Nombre del municipio:',
            'Fecha de creación:',
            'Significado del nombre:',
            'Un fundador o personaje:',
          ],
        },
      ],
      bitacora: 'Dónde investigué: ________',
    },
    clave: ['Datos del contexto.'],
  },
  {
    id: 'cs3-personalidades',
    tema: /personalidades destacadas/i,
    titulo: 'Personalidades destacadas de mi municipio',
    reto: '¿Quién es famoso en tu municipio y por qué?',
    calentamiento: 'Mostrar el nombre de una calle o escuela y preguntar quién fue.',
    explicacion:
      'Las personalidades destacadas son personas que aportaron a su municipio: fundadores, maestros, artistas, deportistas, dirigentes, médicos. Muchas calles, plazas y escuelas llevan su nombre. Conocer su vida nos inspira a servir a la comunidad.',
    ejercicios: [
      'Elegir una personalidad e investigar (8 min).',
      'Hacer su ficha biográfica (7 min).',
      'Presentarla al curso (5 min).',
    ],
    juego:
      '«Galería de personajes»: los grupos presentan a su personaje con un dibujo y una frase.',
    evaluacion: {
      hacer1: { que: 'Elabora una ficha biográfica', medicion: 'niveles' },
      hacer2: { que: 'Explica el aporte de un personaje', medicion: 'niveles' },
      ser: { que: 'Valora a quienes sirven a la comunidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Personajes de mi municipio',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Ficha biográfica.'],
          rotulos: ['Nombre:', 'Fechas:', 'Qué hizo:', 'Lugar que lleva su nombre:'],
        },
      ],
      bitacora: 'Un personaje que me inspira: ________',
    },
    clave: ['Datos del personaje investigado.'],
  },
  {
    id: 'cs3-gobierno-municipal',
    tema: /gobierno (aut[oó]nomo )?municipal/i,
    titulo: 'El gobierno municipal: alcalde y concejo',
    reto: '¿Quién arregla las calles de tu barrio?',
    calentamiento: 'Mostrar una foto de la alcaldía del municipio.',
    explicacion:
      'El Gobierno Autónomo Municipal tiene dos partes: el Órgano Ejecutivo, dirigido por el alcalde o alcaldesa, que hace obras y presta servicios; y el Concejo Municipal, que hace las leyes del municipio y fiscaliza al alcalde. Ambos se eligen por voto cada cinco años. Se encargan de calles, mercados, parques, recojo de basura y escuelas.',
    ejercicios: [
      'Distinguir funciones del alcalde y del concejo (7 min).',
      'Listar obras del municipio (6 min).',
      'Escribir una carta al alcalde con una petición (7 min).',
    ],
    juego: '«Concejo del curso»: un grupo propone una «ley» del aula y el curso vota.',
    evaluacion: {
      hacer1: { que: 'Distingue alcalde y concejo', medicion: 'niveles' },
      hacer2: { que: 'Identifica competencias del municipio', medicion: 'conteo', meta: 4 },
      ser: { que: 'Participa con propuestas', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi gobierno municipal',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['', 'Alcalde', 'Concejo'],
          filas: [
            ['Qué hace', '', ''],
            ['Cómo se elige', '', ''],
          ],
        },
        { tipo: 'lineas', instrucciones: ['Mi petición al alcalde.'], rotulos: ['Le pido...'] },
      ],
      bitacora: 'El nombre del alcalde o alcaldesa de mi municipio: ________',
    },
    clave: ['obras y servicios, leyes y fiscalización · por voto, por voto'],
  },
  {
    id: 'cs3-democracia',
    tema: /democracia|elecci[oó]n de dirigentes/i,
    titulo: 'La democracia: elegimos a nuestras autoridades',
    reto: '¿Cómo se elige al presidente del curso?',
    calentamiento: 'Recordar la última elección del gobierno estudiantil.',
    explicacion:
      'En democracia el pueblo elige a sus autoridades: con el voto se eligen alcaldes, gobernadores, asambleístas y el presidente. En las organizaciones (juntas vecinales, sindicatos) se eligen dirigentes en asamblea. El voto es secreto, libre e igual: cada persona vale un voto.',
    ejercicios: [
      'Ordenar los pasos de una elección (6 min).',
      'Hacer una elección del curso con ánforas (10 min).',
      'Contar los votos (4 min).',
    ],
    juego: '«Elecciones del curso»: candidatos, propuestas, papeletas, ánfora y conteo.',
    evaluacion: {
      hacer1: { que: 'Ordena los pasos de una elección', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Participa en la votación', medicion: 'cotejo' },
      ser: { que: 'Respeta el resultado de la elección', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Elegimos',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Ordena del 1 al 4.'],
          rotulos: [
            '___ Contar los votos',
            '___ Presentar candidatos',
            '___ Votar en secreto',
            '___ Escuchar propuestas',
          ],
        },
        {
          tipo: 'tabla',
          instrucciones: ['Resultados.'],
          columnas: ['Candidato', 'Votos'],
          filas: [
            ['', ''],
            ['', ''],
          ],
        },
      ],
      bitacora: 'Una autoridad elegida de mi departamento: ________',
    },
    clave: ['4 · 1 · 3 · 2'],
  },
  {
    id: 'cs3-dialogo',
    tema: /di[aá]logo/i,
    titulo: 'El diálogo y el consenso en las decisiones',
    reto: '¿Cómo se ponen de acuerdo si todos quieren algo distinto?',
    calentamiento: 'Plantear: el curso tiene que elegir un paseo y hay tres opciones.',
    explicacion:
      'Dialogar es conversar escuchando y respetando. El consenso es llegar a un acuerdo que todos aceptan, aunque no sea la primera idea de cada uno. Se usa en asambleas de las comunidades. Para lograrlo: escuchar, dar razones, ceder un poco y buscar lo mejor para todos.',
    ejercicios: [
      'Debatir las opciones con turnos (8 min).',
      'Buscar un acuerdo de consenso (7 min).',
      'Comparar consenso y votación (5 min).',
    ],
    juego: '«La asamblea»: el curso decide algo real buscando consenso, con un moderador.',
    evaluacion: {
      hacer1: { que: 'Escucha y da razones', medicion: 'cotejo' },
      hacer2: { que: 'Llega a un acuerdo con el grupo', medicion: 'niveles' },
      ser: { que: 'Respeta las opiniones distintas', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Nos ponemos de acuerdo',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa.'],
          rotulos: ['Nuestra decisión:', 'Mi idea era:', 'Cedí en:', 'Lo que aprendí:'],
        },
      ],
      bitacora: 'Una decisión que tomamos en familia: ________',
    },
    clave: ['Respuestas propias.'],
  },
  {
    id: 'cs3-ninez',
    tema: /participaci[oó]n de la ni/i,
    titulo: 'La participación de la niñez en las decisiones',
    reto: '¿Tu opinión cuenta en la escuela?',
    calentamiento: 'Preguntar qué cambiarían de la escuela si pudieran.',
    explicacion:
      'Las niñas y niños tienen derecho a opinar y a ser escuchados en lo que les afecta (Código Niña, Niño y Adolescente). Participan en el gobierno estudiantil, en el consejo de su curso, en la familia y en los consejos municipales de la niñez. Opinar con respeto también es un deber.',
    ejercicios: [
      'Listar espacios donde participan (6 min).',
      'Hacer propuestas para la escuela (8 min).',
      'Votar la mejor propuesta (6 min).',
    ],
    juego:
      '«Buzón de ideas»: cada niño deja una propuesta y el curso elige las mejores para el director.',
    evaluacion: {
      hacer1: { que: 'Propone mejoras para la escuela', medicion: 'niveles' },
      hacer2: { que: 'Participa en la decisión del curso', medicion: 'cotejo' },
      ser: { que: 'Opina con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi voz cuenta',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Mi propuesta para la escuela.'],
          rotulos: ['Propongo:', 'Porque:'],
        },
      ],
      bitacora: 'Una vez que mi opinión fue escuchada: ________',
    },
    clave: ['Propuesta propia y respetuosa.'],
  },
  {
    id: 'cs3-organizaciones',
    tema: /organizaciones/i,
    titulo: 'Las organizaciones sociales del municipio',
    reto: '¿A qué organización pertenece tu familia?',
    calentamiento:
      'Nombrar organizaciones conocidas: junta vecinal, sindicato, club, asociación de productores.',
    explicacion:
      'Las organizaciones sociales reúnen a personas con un interés común: juntas vecinales, sindicatos agrarios, ayllus, capitanías, asociaciones de productores, gremios, clubes. Se articulan en federaciones a nivel de provincia y departamento para defender sus derechos y proponer.',
    ejercicios: [
      'Clasificar organizaciones (7 min).',
      'Ordenar de comunidad a federación (6 min).',
      'Inventar una organización del curso (7 min).',
    ],
    juego:
      '«Nuestra organización»: los grupos crean una organización con nombre, objetivo y directiva.',
    evaluacion: {
      hacer1: { que: 'Nombra organizaciones de su municipio', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Explica para qué se organizan', medicion: 'niveles' },
      ser: { que: 'Participa en su organización', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Organizaciones',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe su objetivo.'],
          columnas: ['Organización', 'Para qué sirve'],
          filas: [
            ['Junta vecinal', ''],
            ['Sindicato agrario', ''],
            ['Asociación de productores', ''],
          ],
        },
      ],
      bitacora: 'La organización de mi familia: ________',
    },
    clave: ['mejorar el barrio · defender la tierra y la producción · vender mejor'],
  },
  {
    id: 'cs3-fechas',
    tema: /fechas c[ií]vicas/i,
    titulo: 'Fechas cívicas de mi departamento',
    reto: '¿Qué se celebra el aniversario de tu departamento?',
    calentamiento: 'Buscar en el calendario la fecha del departamento.',
    explicacion:
      'Cada departamento celebra su aniversario: La Paz el 16 de julio, Chuquisaca el 25 de mayo, Cochabamba el 14 de septiembre, Santa Cruz el 24 de septiembre, Potosí el 10 de noviembre, Oruro el 10 de febrero, Tarija el 15 de abril, Beni el 18 de noviembre y Pando el 24 de septiembre. Recuerdan gritos libertarios o su creación.',
    ejercicios: [
      'Ubicar fechas en el calendario (6 min).',
      'Investigar qué se recuerda (8 min).',
      'Preparar un número para el acto (6 min).',
    ],
    juego: '«Calendario vivo»: cada niño tiene un departamento y se ordenan por fecha.',
    evaluacion: {
      hacer1: { que: 'Relaciona departamentos y fechas', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Explica qué se recuerda', medicion: 'niveles' },
      ser: { que: 'Participa con respeto en los actos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Fechas cívicas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Departamento', 'Fecha'],
          filas: [
            ['Mi departamento', ''],
            ['La Paz', ''],
            ['Chuquisaca', ''],
            ['Cochabamba', ''],
          ],
        },
      ],
      bitacora: 'Qué se recuerda en mi departamento: ________',
    },
    clave: ['propia · 16 de julio · 25 de mayo · 14 de septiembre'],
  },
  {
    id: 'cs3-lugares',
    tema: /lugares culturales/i,
    titulo: 'Lugares culturales de mi municipio y provincia',
    reto: '¿Qué lugar llevarías a conocer a un visitante?',
    calentamiento: 'Mostrar fotos de iglesias, ruinas, museos o plazas.',
    explicacion:
      'Los lugares culturales guardan la historia y la identidad: sitios arqueológicos, iglesias coloniales, museos, plazas, mercados tradicionales, casas antiguas. Son patrimonio y los cuidamos todos. Atraen visitantes y nos enseñan sobre el pasado.',
    ejercicios: [
      'Listar lugares culturales del municipio (6 min).',
      'Describir uno con detalle (7 min).',
      'Hacer un afiche turístico (7 min).',
    ],
    juego:
      '«Guías de turismo»: los grupos «llevan» al curso a conocer un lugar con su explicación.',
    evaluacion: {
      hacer1: { que: 'Identifica lugares culturales', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Describe un lugar cultural', medicion: 'niveles' },
      ser: { que: 'Cuida el patrimonio', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Lugares culturales',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Ficha del lugar.'],
          rotulos: ['Nombre:', 'Dónde está:', 'Por qué es importante:'],
        },
        { tipo: 'cuadros', instrucciones: ['Dibuja el lugar.'], cuadros: ['Mi lugar'] },
      ],
      bitacora: 'Un lugar cultural que visité: ________',
    },
    clave: ['Datos del contexto.'],
  },
  {
    id: 'cs3-naciones',
    tema: /naciones y pueblos (ind[ií]gena|originarios)/i,
    titulo: 'Naciones y pueblos indígena originarios de Bolivia',
    reto: '¿Cuántos pueblos indígenas hay en Bolivia?',
    calentamiento: 'Mostrar un mapa de los pueblos de Bolivia.',
    explicacion:
      'La Constitución reconoce 36 naciones y pueblos indígena originario campesinos y al pueblo afroboliviano. En tierras altas: aymaras, quechuas, urus. En tierras bajas: guaraníes, chiquitanos, mojeños, guarayos, tacanas y otros. Cada uno tiene su idioma, costumbres y una relación de respeto con la Madre Tierra, aprovechando sus bienes sin acabarlos.',
    ejercicios: [
      'Ubicar pueblos en el mapa (7 min).',
      'Relacionar pueblos con su región (6 min).',
      'Describir cómo cuidan la Madre Tierra (7 min).',
    ],
    juego:
      '«Encuentro de pueblos»: cada grupo representa un pueblo y saluda en su idioma o con su costumbre.',
    evaluacion: {
      hacer1: { que: 'Ubica pueblos en el mapa', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Describe la relación de un pueblo con la naturaleza', medicion: 'niveles' },
      ser: { que: 'Respeta a todos los pueblos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Pueblos de Bolivia',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe la región.'],
          columnas: ['Pueblo', 'Región'],
          filas: [
            ['Aymara', ''],
            ['Guaraní', ''],
            ['Chiquitano', ''],
            ['Uru', ''],
          ],
        },
      ],
      bitacora: 'Un pueblo de mi departamento: ________',
    },
    clave: ['altiplano · Chaco · oriente · lago Poopó y Titicaca'],
  },
  {
    id: 'cs3-lenguas',
    tema: /lenguas de las naciones/i,
    titulo: 'Las lenguas de las naciones originarias',
    reto: '¿Cuántos idiomas oficiales tiene Bolivia?',
    calentamiento: 'Escuchar un saludo en aymara, quechua y guaraní.',
    explicacion:
      'La Constitución (Art. 5) reconoce como oficiales el castellano y 36 idiomas de las naciones y pueblos: aymara, quechua, guaraní, mojeño, chiquitano, uru y otros. Algunos tienen pocos hablantes y pueden perderse; por eso se enseñan en las escuelas. Hablar dos lenguas es una riqueza.',
    ejercicios: [
      'Aprender palabras en dos lenguas (7 min).',
      'Encuestar al curso sobre lenguas de la familia (7 min).',
      'Hacer un pequeño diccionario (6 min).',
    ],
    juego:
      '«Diccionario vivo»: un niño dice una palabra en castellano y otro la dice en otra lengua.',
    evaluacion: {
      hacer1: { que: 'Usa palabras de una lengua originaria', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Explica por qué cuidar las lenguas', medicion: 'niveles' },
      ser: { que: 'Respeta a quien habla otra lengua', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Nuestras lenguas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa tu diccionario.'],
          columnas: ['Castellano', 'Otra lengua'],
          filas: [
            ['Agua', ''],
            ['Sol', ''],
            ['Casa', ''],
            ['Gracias', ''],
          ],
        },
      ],
      bitacora: 'Una lengua que se habla en mi familia: ________',
    },
    clave: ['Por ejemplo, en aymara: uma · inti · uta · yuspajara'],
  },
  {
    id: 'cs3-medios',
    tema: /medios de comunicaci|funci[oó]n social de los medios/i,
    titulo: 'La función social de los medios de comunicación',
    reto: '¿Todo lo que sale en internet es verdad?',
    calentamiento: 'Leer dos titulares, uno verdadero y uno falso, y adivinar cuál es cuál.',
    explicacion:
      'Los medios de comunicación (radio, televisión, periódicos, internet) tienen una función social: informar con verdad, educar y entretener. Una buena noticia es veraz (dice lo que pasó) e imparcial (muestra las distintas versiones). Hay noticias falsas: hay que comparar fuentes y preguntar a un adulto.',
    ejercicios: [
      'Distinguir noticia verdadera y falsa (7 min).',
      'Comparar una noticia en dos medios (7 min).',
      'Escribir una noticia del curso (6 min).',
    ],
    juego: '«Noticiero del curso»: los grupos presentan una noticia real de la escuela.',
    evaluacion: {
      hacer1: { que: 'Distingue información veraz y falsa', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Escribe una noticia con datos', medicion: 'niveles' },
      ser: { que: 'Comparte solo lo que es verdad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Medios y verdad',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tu noticia.'],
          rotulos: ['Qué pasó:', 'Dónde:', 'Cuándo:', 'Quiénes:'],
        },
      ],
      bitacora: 'El medio que más escucho o veo: ________',
    },
    clave: ['Noticia real del curso con sus datos.'],
  },
  {
    id: 'cs3-seguridad',
    tema: /seguridad ciudadana/i,
    titulo: 'Seguridad ciudadana y prevención de riesgos',
    reto: '¿Qué harías si un extraño te ofrece llevarte a casa?',
    calentamiento: 'Leer una situación con un extraño y decidir qué hacer.',
    explicacion:
      'Para estar seguros: no ir con extraños, no aceptar regalos ni ofertas de trabajo de desconocidos (por internet tampoco), no dar datos personales, caminar en grupo y avisar a un adulto de confianza. La trata y tráfico de personas engaña a niños con promesas; si algo parece raro, se avisa a la familia, a la maestra o a la policía (110).',
    ejercicios: [
      'Clasificar situaciones seguras y de riesgo (7 min).',
      'Practicar respuestas ante un extraño (7 min).',
      'Hacer la lista de contactos de emergencia (6 min).',
    ],
    juego: '«¿Sí o no?»: el maestro plantea ofertas y el curso responde «no, aviso a un adulto».',
    evaluacion: {
      hacer1: { que: 'Reconoce situaciones de riesgo', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Sabe a quién pedir ayuda', medicion: 'cotejo' },
      ser: { que: 'Cuida a sus compañeros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Me protejo',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V si es seguro y F si es riesgo.'],
          frases: [
            'Ir con un extraño que me ofrece dulces.',
            'Avisar a mi mamá de un mensaje raro.',
            'Dar mi dirección por internet.',
            'Caminar con mis compañeros.',
          ],
        },
      ],
      bitacora: 'Mis contactos de emergencia: ________',
    },
    clave: ['F · V · F · V'],
  },
  {
    id: 'cs3-violencia',
    tema: /violencia en la escuela/i,
    titulo: 'Prevenimos la violencia en la escuela',
    reto: '¿Las burlas también lastiman?',
    calentamiento:
      'Arrugar una hoja de papel y tratar de alisarla: queda marcada como queda una persona herida.',
    explicacion:
      'La violencia en la escuela puede ser física (golpes, empujones), verbal (insultos, burlas, apodos) o de exclusión (dejar a alguien de lado). Se previene con buen trato, normas del curso, diálogo y pidiendo ayuda a un maestro. Si veo violencia, no me río: defiendo y aviso.',
    ejercicios: [
      'Clasificar tipos de violencia (7 min).',
      'Proponer qué hacer si la ven (7 min).',
      'Hacer un acuerdo de buen trato (6 min).',
    ],
    juego: '«Cambia el final»: los grupos dramatizan una burla y la cambian por buen trato.',
    evaluacion: {
      hacer1: { que: 'Reconoce tipos de violencia', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Propone acciones de buen trato', medicion: 'conteo', meta: 3 },
      ser: { que: 'Trata a todos con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Buen trato',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe el tipo.'],
          columnas: ['Situación', 'Tipo de violencia'],
          filas: [
            ['Empujar', ''],
            ['Poner apodos', ''],
            ['No dejar jugar', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Nuestro acuerdo de buen trato.'],
          rotulos: ['Acuerdo:'],
        },
      ],
      bitacora: 'A quién aviso si veo violencia: ________',
    },
    clave: ['física · verbal · exclusión'],
  },
]

const S4 = [
  {
    id: 'cs4-ubicacion',
    tema: /ubicaci[oó]n geogr/i,
    titulo: 'Ubicación geográfica de Bolivia',
    reto: '¿Con qué países limita Bolivia?',
    calentamiento: 'Mirar el mapa de Sudamérica y buscar Bolivia sin ayuda.',
    explicacion:
      'Bolivia está en el centro de Sudamérica y no tiene salida al mar. Limita al norte y este con Brasil, al sudeste con Paraguay, al sur con Argentina, al sudoeste con Chile y al oeste con Perú. Tiene 9 departamentos y una superficie de 1.098.581 km². Se ubica con los puntos cardinales y las coordenadas.',
    ejercicios: [
      'Ubicar Bolivia y sus vecinos en el mapa (7 min).',
      'Escribir los límites con los puntos cardinales (6 min).',
      'Ubicar los 9 departamentos (7 min).',
    ],
    juego:
      '«La brújula humana»: el maestro dice un país y el curso señala hacia dónde queda desde Bolivia.',
    evaluacion: {
      hacer1: { que: 'Nombra los países limítrofes', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Ubica Bolivia con los puntos cardinales', medicion: 'niveles' },
      ser: { que: 'Valora su país y a los países vecinos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Bolivia en el mapa',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe el país.'],
          columnas: ['Punto cardinal', 'País'],
          filas: [
            ['Norte y este', ''],
            ['Sudeste', ''],
            ['Sur', ''],
            ['Sudoeste', ''],
            ['Oeste', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tres departamentos de Bolivia.'],
          rotulos: ['1.', '2.', '3.'],
        },
      ],
      bitacora: 'Mi departamento limita con: ________',
    },
    clave: ['Brasil · Paraguay · Argentina · Chile · Perú', 'Por ejemplo: La Paz, Oruro, Potosí'],
  },
  {
    id: 'cs4-actividades-economicas',
    tema: /^actividades econ/i,
    titulo: 'Actividades económicas',
    reto: '¿Qué trabajos hay en tu familia?',
    calentamiento: 'Seguir el camino del pan: trigo, molino, panadería, tienda.',
    explicacion:
      'Las actividades económicas producen bienes y servicios. Primarias: sacan recursos de la naturaleza (agricultura, ganadería, minería, pesca). Secundarias: transforman la materia prima (fábricas, artesanía, panadería). Terciarias: dan servicios (comercio, transporte, salud, educación, turismo).',
    ejercicios: [
      'Clasificar trabajos en primarios, secundarios y terciarios (7 min).',
      'Seguir la cadena de un producto de la región (7 min).',
      'Entrevistar en la clase sobre trabajos de la familia (6 min).',
    ],
    juego: '«¿En qué sector trabajo?»: un niño hace mímica de un oficio y el curso dice el sector.',
    evaluacion: {
      hacer1: { que: 'Clasifica actividades por sector', medicion: 'conteo', meta: 8 },
      hacer2: { que: 'Explica la cadena de un producto', medicion: 'niveles' },
      ser: { que: 'Valora todos los trabajos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Trabajos de mi región',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe primaria, secundaria o terciaria.'],
          columnas: ['Actividad', 'Sector'],
          filas: [
            ['Cultivar papa', ''],
            ['Hacer chuño en fábrica', ''],
            ['Vender en el mercado', ''],
            ['Sacar estaño', ''],
            ['Ser maestro', ''],
          ],
        },
      ],
      bitacora: 'Un trabajo de mi familia y su sector: ________',
    },
    clave: ['primaria · secundaria · terciaria · primaria · terciaria'],
  },
  {
    id: 'cs4-recursos',
    tema: /aprovechamiento sustentable/i,
    titulo: 'Aprovechamiento sustentable de los recursos',
    reto: '¿Qué pasará si se corta un árbol y no se planta otro?',
    calentamiento: 'Nombrar recursos naturales de su departamento.',
    explicacion:
      'Los recursos naturales son lo que nos da la Madre Tierra: agua, suelo, bosques, minerales, gas. Pueden ser renovables (se recuperan: agua, bosques si se cuidan) y no renovables (se acaban: minerales, gas). Aprovecharlos de forma sustentable es usarlos sin agotarlos para que las próximas generaciones también los tengan.',
    ejercicios: [
      'Clasificar recursos en renovables y no renovables (6 min).',
      'Ubicar recursos de su departamento en el mapa (7 min).',
      'Proponer usos sustentables (7 min).',
    ],
    juego:
      '«El bosque compartido»: hay 20 fichas (árboles); cada ronda los grupos sacan y el maestro repone sólo la mitad: ¿qué pasa?',
    evaluacion: {
      hacer1: { que: 'Clasifica recursos renovables y no renovables', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Propone formas de uso sustentable', medicion: 'conteo', meta: 3 },
      ser: { que: 'Usa los recursos con responsabilidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Usar sin agotar',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe renovable o no renovable.'],
          columnas: ['Recurso', 'Tipo'],
          filas: [
            ['Agua', ''],
            ['Estaño', ''],
            ['Bosque', ''],
            ['Gas natural', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe dos formas de usar un recurso sin agotarlo.'],
          rotulos: ['1.', '2.'],
        },
      ],
      bitacora: 'Un recurso natural de mi departamento: ________',
    },
    clave: [
      'renovable · no renovable · renovable · no renovable',
      'Por ejemplo: reforestar · no desperdiciar agua',
    ],
  },
  {
    id: 'cs4-migracion',
    tema: /migraci[oó]n/i,
    titulo: 'La migración en Bolivia',
    reto: '¿Tu familia vino de otro lugar?',
    calentamiento: 'Marcar en el mapa de dónde vienen las familias del curso.',
    explicacion:
      'Migrar es irse a vivir a otro lugar. Puede ser del campo a la ciudad o a otro país. Causas: buscar trabajo, estudio, salud, o por sequías y desastres. Consecuencias: las ciudades crecen, el campo pierde población, las familias se separan y se mezclan culturas. Quienes migran merecen respeto.',
    ejercicios: [
      'Hacer un mapa de la migración del curso (7 min).',
      'Clasificar causas y consecuencias (7 min).',
      'Leer el testimonio de una familia migrante (6 min).',
    ],
    juego:
      '«El viaje»: los niños se mueven de un rincón (campo) a otro (ciudad) según las causas que lee el maestro.',
    evaluacion: {
      hacer1: { que: 'Explica causas de la migración', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Explica consecuencias de la migración', medicion: 'conteo', meta: 3 },
      ser: { que: 'Respeta a las personas migrantes', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'De un lugar a otro',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Causas de la migración', 'Consecuencias'],
          filas: [
            ['', ''],
            ['', ''],
            ['', ''],
          ],
        },
      ],
      bitacora: 'Mi familia vino de: ________',
    },
    clave: [
      'trabajo, estudio, sequía · crecen las ciudades, el campo se vacía, se mezclan culturas',
    ],
  },
  {
    id: 'cs4-turismo',
    tema: /tur[ií]stic|turismo/i,
    titulo: 'El turismo en nuestro departamento',
    reto: '¿Qué lugar de tu departamento mostrarías a un visitante?',
    calentamiento: 'Mostrar fotos del Salar de Uyuni, el Titicaca, Samaipata y Sucre.',
    explicacion:
      'El turismo es visitar lugares por descanso o para conocer. Atrae visitantes por la naturaleza (salares, lagos, parques), la historia (ciudades coloniales, ruinas como Tiwanaku) y la cultura (fiestas, comidas). Es una actividad económica que da trabajo (guías, hoteles, artesanos), pero hay que cuidar los lugares.',
    ejercicios: [
      'Hacer una lista de lugares turísticos del departamento (7 min).',
      'Clasificar en naturales, históricos y culturales (6 min).',
      'Diseñar un folleto turístico (7 min).',
    ],
    juego:
      '«Guía turístico»: cada grupo presenta un lugar en un minuto como si guiara a visitantes.',
    evaluacion: {
      hacer1: { que: 'Identifica lugares turísticos de su región', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Elabora un folleto turístico', medicion: 'niveles' },
      ser: { que: 'Cuida los lugares que visita', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Visita mi departamento',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe tres lugares de tu departamento.'],
          columnas: ['Lugar', 'Natural, histórico o cultural'],
          filas: [
            ['', ''],
            ['', ''],
            ['', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe una frase para invitar a los turistas.'],
          rotulos: ['Ven a...'],
        },
      ],
      bitacora: 'El lugar que más me gusta: ________',
    },
    clave: [
      'Lugares reales del departamento bien clasificados.',
      'Una invitación corta y atractiva.',
    ],
  },
  {
    id: 'cs4-complementariedad',
    tema: /complementariedad/i,
    titulo: 'Complementariedad y reciprocidad',
    reto: '¿Qué es el ayni?',
    calentamiento: 'Hacer una torre de vasos: nadie puede tocar dos vasos seguidos.',
    explicacion:
      'La complementariedad es que todos aportan algo distinto y juntos se completan. La reciprocidad es devolver la ayuda recibida. En nuestras comunidades existen el ayni (hoy te ayudo, mañana me ayudas), la minka (trabajo comunal para todos) y la faena. Así se construyen caminos, escuelas y se cosecha.',
    ejercicios: [
      'Leer un caso de ayni y explicarlo (6 min).',
      'Comparar ayni, minka y faena (7 min).',
      'Proponer una minka para el curso (7 min).',
    ],
    juego: '«La cosecha en ayni»: los grupos se ayudan por turnos a «cosechar» tarjetas.',
    evaluacion: {
      hacer1: { que: 'Explica el ayni y la minka', medicion: 'niveles' },
      hacer2: { que: 'Propone una acción comunitaria', medicion: 'niveles' },
      ser: { que: 'Ayuda a sus compañeros sin esperar nada a cambio', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Juntos nos completamos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Práctica', 'Qué es'],
          filas: [
            ['Ayni', ''],
            ['Minka', ''],
            ['Faena', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['¿Qué minka haríamos en el curso?'],
          rotulos: ['Nuestra minka:'],
        },
      ],
      bitacora: 'Una vez que ayudé y me ayudaron: ________',
    },
    clave: [
      'ayuda que se devuelve · trabajo para el bien común · trabajo comunal',
      'Por ejemplo: limpiar el aula, sembrar el huerto',
    ],
  },
  {
    id: 'cs4-derechos-ninez',
    tema: /vida libre de violencia|derechos de la niñez/i,
    titulo: 'Los derechos de la niña y el niño',
    reto: '¿Qué necesita un niño para crecer feliz?',
    calentamiento: 'Hacer una lluvia de ideas: «Todo niño tiene derecho a...».',
    explicacion:
      'Las niñas y los niños tienen derechos: a la vida, la salud, la educación, el juego, un nombre, una familia, opinar y vivir sin violencia. El Código Niña, Niño y Adolescente (Ley 548) los protege. Si un derecho no se cumple se puede pedir ayuda a la Defensoría de la Niñez y Adolescencia de cada municipio.',
    ejercicios: [
      'Relacionar situaciones con el derecho que se cumple o no (7 min).',
      'Hacer un cartel de derechos (7 min).',
      'Escribir a quién acudir si un derecho se vulnera (6 min).',
    ],
    juego:
      '«Derechos en juego»: los grupos sacan una tarjeta de situación y deciden qué derecho está en juego.',
    evaluacion: {
      hacer1: { que: 'Reconoce sus derechos', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Identifica a quién acudir', medicion: 'niveles' },
      ser: { que: 'Respeta los derechos de los demás', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mis derechos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe el derecho.'],
          columnas: ['Situación', 'Derecho'],
          filas: [
            ['Ir a la escuela', ''],
            ['Ir al médico', ''],
            ['Jugar en el recreo', ''],
            ['Que no me peguen', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['¿A quién acudo si me tratan mal?'],
          rotulos: ['Acudo a:'],
        },
      ],
      bitacora: 'El derecho más importante para mí: ________',
    },
    clave: [
      'educación · salud · juego · vida sin violencia',
      'familia, maestro, Defensoría de la Niñez',
    ],
  },
  {
    id: 'cs4-derechos-madre-tierra',
    tema: /derechos reconocidos|deforestaci/i,
    titulo: 'Los derechos de la Madre Tierra',
    reto: '¿La naturaleza también tiene derechos?',
    calentamiento: 'Mostrar fotos de un bosque y de un bosque quemado.',
    explicacion:
      'En Bolivia la Ley 071 reconoce derechos a la Madre Tierra: a la vida, a la diversidad, al agua, al aire limpio, al equilibrio, a ser restaurada y a vivir libre de contaminación. La deforestación (tala y quema de bosques) va contra esos derechos: se pierden animales, agua y suelo.',
    ejercicios: [
      'Leer los derechos de la Madre Tierra (6 min).',
      'Relacionar problemas con el derecho afectado (7 min).',
      'Proponer acciones contra la deforestación (7 min).',
    ],
    juego:
      '«Defensores de la Madre Tierra»: cada grupo defiende un derecho con un ejemplo de su región.',
    evaluacion: {
      hacer1: { que: 'Nombra derechos de la Madre Tierra', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Propone acciones de cuidado', medicion: 'conteo', meta: 3 },
      ser: { que: 'Cuida la naturaleza de su entorno', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La Madre Tierra tiene derechos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe el derecho que se afecta.'],
          columnas: ['Problema', 'Derecho'],
          filas: [
            ['Quema de bosques', ''],
            ['Basura en el río', ''],
            ['Humo de fábricas', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe dos acciones contra la deforestación.'],
          rotulos: ['1.', '2.'],
        },
      ],
      bitacora: 'Cómo cuido la Madre Tierra: ________',
    },
    clave: [
      'a la vida y la diversidad · al agua · al aire limpio',
      'Por ejemplo: no chaquear · plantar árboles',
    ],
  },
  {
    id: 'cs4-despatriarcalizacion',
    tema: /despatriarcalizaci|roles y funciones compartidas/i,
    titulo: 'Igualdad entre mujeres y hombres',
    reto: '¿Hay tareas de la casa sólo para mujeres o sólo para hombres?',
    calentamiento: 'Hacer una lista de las tareas de la casa y quién las hace.',
    explicacion:
      'Mujeres y hombres tienen los mismos derechos y capacidades. Despatriarcalizar es dejar atrás la idea de que unos mandan y otros obedecen por ser hombre o mujer. En la casa, la escuela y la comunidad las tareas se comparten: cocinar, limpiar, cuidar, decidir y dirigir.',
    ejercicios: [
      'Revisar la lista de tareas de casa y repartirlas mejor (7 min).',
      'Leer situaciones y decidir si son justas (7 min).',
      'Proponer un acuerdo del curso (6 min).',
    ],
    juego: '«Cambio de roles»: el maestro nombra una tarea y todos la imitan, niñas y niños.',
    evaluacion: {
      hacer1: { que: 'Reconoce situaciones de desigualdad', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Propone repartir tareas', medicion: 'niveles' },
      ser: { que: 'Trata con igualdad a niñas y niños', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Compartimos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe quién puede hacerla.'],
          columnas: ['Tarea', 'Quién'],
          filas: [
            ['Cocinar', ''],
            ['Arreglar un enchufe', ''],
            ['Cuidar a un bebé', ''],
            ['Ser dirigente', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Una tarea que haré esta semana en casa.'],
          rotulos: ['Yo haré:'],
        },
      ],
      bitacora: 'Un acuerdo de igualdad del curso: ________',
    },
    clave: ['todos · todos · todos · todos', 'Una tarea doméstica concreta.'],
  },
  {
    id: 'cs4-aniversario',
    tema: /aniversario|efem[eé]rides/i,
    titulo: 'El aniversario del departamento',
    reto: '¿Cuándo es el aniversario de tu departamento y por qué se celebra?',
    calentamiento: 'Escuchar el himno o una canción del departamento.',
    explicacion:
      'Cada departamento celebra su aniversario: La Paz 16 de julio, Chuquisaca 25 de mayo, Cochabamba 14 de septiembre, Santa Cruz 24 de septiembre, Potosí 10 de noviembre, Oruro 10 de febrero, Tarija 15 de abril, Beni 18 de noviembre y Pando 24 de septiembre. Las efemérides locales recuerdan hechos y personajes del municipio.',
    ejercicios: [
      'Leer la historia del aniversario del departamento (7 min).',
      'Hacer una línea de tiempo de efemérides locales (7 min).',
      'Preparar un número para el acto (6 min).',
    ],
    juego:
      '«¿Qué se celebra?»: el maestro dice una fecha y los grupos dicen qué departamento cumple años.',
    evaluacion: {
      hacer1: { que: 'Explica por qué se celebra el aniversario', medicion: 'niveles' },
      hacer2: { que: 'Ordena efemérides en una línea de tiempo', medicion: 'conteo', meta: 4 },
      ser: { que: 'Participa con respeto en los actos cívicos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi departamento cumple años',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa.'],
          rotulos: ['Mi departamento:', 'Su aniversario es el:', 'Se recuerda:', 'Un personaje:'],
        },
      ],
      bitacora: 'Cómo celebramos el aniversario en mi familia: ________',
    },
    clave: ['Datos reales del departamento, con fecha y hecho que se recuerda.'],
  },
  {
    id: 'cs4-poder',
    tema: /ejercicio del poder y la toma/i,
    titulo: 'Las decisiones en la comunidad',
    reto: '¿Cómo se decide algo que nos afecta a todos?',
    calentamiento: 'Votar a mano alzada el juego del recreo y luego preguntar: ¿todos opinaron?',
    explicacion:
      'En la comunidad las decisiones se toman en asambleas, cabildos, reuniones vecinales o con autoridades elegidas. Un buen ejercicio del poder escucha a todos, rinde cuentas y busca el bien común. En el curso también hay autoridades (presidente del curso) y decisiones por consenso o votación.',
    ejercicios: [
      'Comparar decidir por votación y por consenso (7 min).',
      'Simular una asamblea del curso (8 min).',
      'Escribir las cualidades de una buena autoridad (5 min).',
    ],
    juego: '«La asamblea»: el curso decide un tema real con turnos de palabra y una votación.',
    evaluacion: {
      hacer1: { que: 'Participa en la toma de decisiones', medicion: 'cotejo' },
      hacer2: { que: 'Explica cualidades de una buena autoridad', medicion: 'conteo', meta: 3 },
      ser: { que: 'Respeta la opinión de la mayoría y de la minoría', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Decidimos juntos',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tres cualidades de una buena autoridad.'],
          rotulos: ['1.', '2.', '3.'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['¿Qué decidió hoy el curso y cómo?'],
          rotulos: ['Decidimos:', 'Cómo:'],
        },
      ],
      bitacora: 'Una autoridad de mi comunidad: ________',
    },
    clave: [
      'Por ejemplo: escucha · es honesta · rinde cuentas',
      'La decisión real y si fue por votación o consenso.',
    ],
  },
  {
    id: 'cs4-gobernacion',
    tema: /gobierno (aut[oó]nomo )?departamental|[oó]rganos del gobierno/i,
    titulo: 'El Gobierno Autónomo Departamental',
    reto: '¿Quién se encarga de los caminos y hospitales de tu departamento?',
    calentamiento: 'Nombrar autoridades que conocen: alcalde, gobernador, presidente.',
    explicacion:
      'Cada departamento tiene un Gobierno Autónomo Departamental con dos órganos: el Ejecutivo, dirigido por el Gobernador o la Gobernadora (ejecuta obras y servicios), y la Asamblea Legislativa Departamental, con asambleístas (hace leyes departamentales y fiscaliza). Se eligen por voto. Apoyan las actividades económicas: caminos, riego, electrificación.',
    ejercicios: [
      'Completar el esquema de los dos órganos (7 min).',
      'Relacionar obras con quién las hace (6 min).',
      'Investigar el nombre de la autoridad actual (7 min).',
    ],
    juego:
      '«¿Quién lo hace?»: el maestro nombra una tarea y los grupos dicen si es del Gobernador o de la Asamblea.',
    evaluacion: {
      hacer1: { que: 'Nombra los órganos de la Gobernación', medicion: 'conteo', meta: 2 },
      hacer2: { que: 'Explica la función de cada órgano', medicion: 'niveles' },
      ser: { que: 'Valora la participación ciudadana', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi Gobernación',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Órgano', 'Quién lo dirige', 'Qué hace'],
          filas: [
            ['Ejecutivo', '', ''],
            ['Legislativo', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe una obra de la Gobernación en tu región.'],
          rotulos: ['Obra:'],
        },
      ],
      bitacora: 'Mi departamento se llama: ________',
    },
    clave: [
      'Gobernador o Gobernadora, obras y servicios · Asamblea Legislativa Departamental, leyes y fiscalización',
      'Una obra real del departamento.',
    ],
  },
  {
    id: 'cs4-discriminacion',
    tema: /discriminaci/i,
    titulo: 'El respeto a la diversidad',
    reto: '¿Alguna vez te dejaron de lado por ser diferente?',
    calentamiento:
      '«Todos los que...»: cambian de lugar los que usan lentes, los que hablan aymara, los que tienen hermanos.',
    explicacion:
      'Todas las personas somos diferentes (idioma, color de piel, origen, religión, discapacidad) y valemos lo mismo. Discriminar es tratar mal o excluir a alguien por ser diferente. En Bolivia la Ley 045 sanciona el racismo y toda forma de discriminación. Rechazarla es incluir, defender y no burlarse.',
    ejercicios: [
      'Leer situaciones y decidir si hay discriminación (7 min).',
      'Proponer qué hacer en cada caso (7 min).',
      'Escribir un compromiso de respeto (6 min).',
    ],
    juego:
      '«La red de las diferencias»: cada niño dice algo que lo hace único y pasa la lana a otro.',
    evaluacion: {
      hacer1: { que: 'Reconoce situaciones de discriminación', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Propone cómo actuar ante la discriminación', medicion: 'niveles' },
      ser: { que: 'Incluye a todos en sus juegos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Diferentes y valiosos',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V si es discriminación.'],
          frases: [
            'No dejar jugar a alguien por su ropa.',
            'Pedir turno para hablar.',
            'Burlarse de cómo habla alguien.',
            'Invitar a quien está solo.',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Mi compromiso de respeto.'],
          rotulos: ['Me comprometo a:'],
        },
      ],
      bitacora: 'Algo que me hace único: ________',
    },
    clave: ['V · F · V · F', 'Un compromiso concreto de inclusión.'],
  },
  {
    id: 'cs4-diversidad',
    tema: /diversidad cultural/i,
    titulo: 'La diversidad cultural',
    reto: '¿Cuántas culturas hay en tu curso?',
    calentamiento: 'Decir cómo se saluda en distintos idiomas de Bolivia.',
    explicacion:
      'Bolivia es un Estado Plurinacional: conviven 36 naciones y pueblos indígena originario campesinos, además de afrobolivianos e interculturales, con sus idiomas, vestimentas, comidas y fiestas. El sentido de pertenencia es sentirse parte de una familia, una comunidad y un país, valorando lo propio y lo de los demás.',
    ejercicios: [
      'Hacer un mapa de las culturas del curso (7 min).',
      'Comparar costumbres de dos culturas (7 min).',
      'Escribir qué los hace sentirse parte de su comunidad (6 min).',
    ],
    juego:
      '«La feria de culturas»: cada grupo presenta una comida, una prenda y un saludo de una cultura.',
    evaluacion: {
      hacer1: { que: 'Reconoce culturas de Bolivia', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Explica su sentido de pertenencia', medicion: 'niveles' },
      ser: { que: 'Valora las culturas de sus compañeros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Somos diversos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa sobre dos culturas.'],
          columnas: ['Cultura', 'Idioma', 'Una costumbre'],
          filas: [
            ['', '', ''],
            ['', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Me siento parte de mi comunidad porque...'],
          rotulos: ['Porque...'],
        },
      ],
      bitacora: 'Una costumbre de mi familia: ________',
    },
    clave: [
      'Por ejemplo: aymara, aymara, Año Nuevo Andino · guaraní, guaraní, Arete Guasu',
      'Una razón personal.',
    ],
  },
  {
    id: 'cs4-fechas-civicas',
    tema: /fechas c[ií]vicas/i,
    titulo: 'Fechas cívicas del Estado Plurinacional',
    reto: '¿Por qué no hay clases el 6 de agosto?',
    calentamiento: 'Ordenar tarjetas con fechas del calendario escolar.',
    explicacion:
      'Las fechas cívicas recuerdan hechos importantes: 22 de enero (Estado Plurinacional), 23 de marzo (Día del Mar), 1 de mayo (Día del Trabajo), 6 de agosto (Independencia, 1825), 12 de octubre (Día de la Descolonización). En los actos se canta el himno con respeto y se honran los símbolos patrios.',
    ejercicios: [
      'Ordenar fechas cívicas en una línea de tiempo del año (7 min).',
      'Relacionar cada fecha con su hecho (7 min).',
      'Preparar un mensaje para el próximo acto (6 min).',
    ],
    juego:
      '«El calendario vivo»: cada niño tiene una fecha y el curso se ordena de enero a diciembre.',
    evaluacion: {
      hacer1: { que: 'Relaciona fechas cívicas con su hecho', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Explica por qué se recuerdan', medicion: 'niveles' },
      ser: { que: 'Respeta los símbolos patrios', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Fechas que recordamos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe qué se recuerda.'],
          columnas: ['Fecha', 'Se recuerda'],
          filas: [
            ['22 de enero', ''],
            ['23 de marzo', ''],
            ['6 de agosto', ''],
            ['12 de octubre', ''],
          ],
        },
      ],
      bitacora: 'La fecha cívica que más me gusta: ________',
    },
    clave: ['Estado Plurinacional · Día del Mar · Independencia · Día de la Descolonización'],
  },
  {
    id: 'cs4-identidad',
    tema: /identidad cultural/i,
    titulo: 'Identidad cultural: danzas de la región',
    reto: '¿Qué danza bailan en las fiestas de tu región?',
    calentamiento: 'Escuchar ritmos de morenada, caporales, chovena y cueca, y adivinar cuál es.',
    explicacion:
      'La identidad cultural es lo que nos hace parte de un pueblo: idioma, música, danzas, vestimenta, comidas y fiestas. Bolivia tiene danzas de cada región: morenada y diablada (altiplano), cueca y tinku (valles y Potosí), taquirari y chovena (oriente), chacarera (Chaco). El Carnaval de Oruro es Patrimonio de la Humanidad.',
    ejercicios: [
      'Relacionar danzas con su región (7 min).',
      'Describir la vestimenta de una danza (6 min).',
      'Aprender un paso básico de una danza local (7 min).',
    ],
    juego: '«¿De dónde es esta danza?»: suena la música y los grupos van al cartel de la región.',
    evaluacion: {
      hacer1: { que: 'Relaciona danzas con su región', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Describe una manifestación cultural', medicion: 'niveles' },
      ser: { que: 'Valora las danzas de todas las regiones', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Bailamos nuestra identidad',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe la región.'],
          columnas: ['Danza', 'Región'],
          filas: [
            ['Morenada', ''],
            ['Taquirari', ''],
            ['Cueca', ''],
            ['Tinku', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Describe una fiesta de tu región.'],
          rotulos: ['Fiesta:', 'Cuándo:', 'Qué se hace:'],
        },
      ],
      bitacora: 'La danza que me gustaría aprender: ________',
    },
    clave: ['altiplano · oriente · valles · norte de Potosí', 'Una fiesta real de su región.'],
  },
  {
    id: 'cs4-trata',
    tema: /\btrata\b/i,
    titulo: 'Prevención de la trata y uso seguro de internet',
    reto: '¿Le darías tu dirección a alguien que conociste por internet?',
    calentamiento: 'Preguntar al curso qué aplicaciones usan y con quién hablan.',
    explicacion:
      'La trata de personas es captar a alguien con engaños (trabajo, regalos, amistad) para explotarlo. Muchas veces empieza por internet o el celular. Para protegerse: no compartir datos personales ni fotos, no aceptar encuentros con desconocidos, no creer ofertas fáciles y contar a un adulto si algo incomoda. Ante un caso, llamar a la Policía (110) o acudir a la Defensoría.',
    ejercicios: [
      'Leer situaciones de redes y decidir si son seguras (7 min).',
      'Hacer reglas de uso seguro del celular (7 min).',
      'Escribir a quién avisar (6 min).',
    ],
    juego:
      '«¿Seguro o peligroso?»: el maestro lee mensajes de chat y el curso muestra verde o rojo.',
    evaluacion: {
      hacer1: { que: 'Reconoce situaciones de riesgo en internet', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Propone reglas de uso seguro', medicion: 'conteo', meta: 3 },
      ser: { que: 'Cuida su información y la de sus compañeros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Me cuido en internet',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V si es seguro.'],
          frases: [
            'Mandar mi dirección a un desconocido.',
            'Contar a mi mamá un mensaje raro.',
            'Aceptar un trabajo con mucho dinero por internet.',
            'Tener mi perfil privado.',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tres reglas de uso seguro.'],
          rotulos: ['1.', '2.', '3.'],
        },
      ],
      bitacora: 'El adulto al que contaría algo raro: ________',
    },
    clave: ['F · V · F · V', 'Por ejemplo: no dar datos · no aceptar citas · avisar a un adulto'],
  },
  {
    id: 'cs4-corrupcion',
    tema: /corrupci[oó]n|transparencia/i,
    titulo: 'Honestidad y transparencia',
    reto: '¿Qué harías si encuentras una billetera en el patio?',
    calentamiento: 'Discutir: ¿es correcto copiar en un examen si nadie te ve?',
    explicacion:
      'La honestidad es actuar con la verdad aunque nadie nos vea. La corrupción es usar un cargo o una situación para beneficio propio de forma injusta: coimas, robar dinero público, favorecer a amigos. La transparencia es mostrar cómo se usan los recursos de todos y rendir cuentas. Empieza en el curso: con el dinero de la cuota, con los turnos, con la verdad.',
    ejercicios: [
      'Leer situaciones y decidir si son honestas (7 min).',
      'Proponer cómo rendir cuentas de la cuota del curso (7 min).',
      'Escribir un compromiso de honestidad (6 min).',
    ],
    juego: '«El juicio del curso»: los grupos analizan un caso y proponen qué hacer.',
    evaluacion: {
      hacer1: { que: 'Distingue actos honestos y corruptos', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Propone formas de rendir cuentas', medicion: 'niveles' },
      ser: { que: 'Dice la verdad y cumple sus compromisos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Con la verdad',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V si es honesto.'],
          frases: [
            'Devolver el cambio de más.',
            'Pagar para saltarse la fila.',
            'Mostrar en qué se gastó la cuota del curso.',
            'Copiar la tarea del compañero.',
          ],
        },
        { tipo: 'lineas', instrucciones: ['Mi compromiso.'], rotulos: ['Me comprometo a:'] },
      ],
      bitacora: 'Una vez que dije la verdad aunque me costó: ________',
    },
    clave: ['V · F · V · F', 'Un compromiso concreto.'],
  },
  {
    id: 'cs4-contaminacion',
    tema: /contaminaci[oó]n ambiental/i,
    titulo: 'Contaminación ambiental y cambio climático',
    reto: '¿Por qué el aire de la ciudad huele distinto al del campo?',
    calentamiento: 'Pasar un algodón húmedo por la ventana o un mueble y ver la suciedad.',
    explicacion:
      'La contaminación ensucia el aire (humo de autos, quema de basura, chaqueo), el agua (basura, aguas servidas, minería) y el suelo (plásticos, químicos). Contribuye al cambio climático: más sequías, granizadas y deshielo de glaciares. La comunidad puede reducirla: reciclar, caminar, no quemar, plantar.',
    ejercicios: [
      'Clasificar fuentes de contaminación (7 min).',
      'Hacer un mapa de contaminación del barrio (7 min).',
      'Proponer una campaña del curso (6 min).',
    ],
    juego:
      '«Detectives del ambiente»: los grupos revisan la escuela y anotan fuentes de contaminación.',
    evaluacion: {
      hacer1: { que: 'Identifica tipos de contaminación', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Propone acciones comunitarias', medicion: 'conteo', meta: 3 },
      ser: { que: 'Cuida su entorno', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Ambiente limpio',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe la fuente y una solución.'],
          columnas: ['Contaminación', 'Fuente', 'Solución'],
          filas: [
            ['Del aire', '', ''],
            ['Del agua', '', ''],
            ['Del suelo', '', ''],
          ],
        },
      ],
      bitacora: 'La contaminación que más veo en mi barrio: ________',
    },
    clave: ['humo, no quemar · basura en el río, usar basureros · plásticos, reciclar'],
  },
  {
    id: 'cs4-luchas',
    tema: /luchas sociales/i,
    titulo: 'Las luchas sociales en Bolivia',
    reto: '¿Qué hace un pueblo cuando siente que no lo escuchan?',
    calentamiento: 'Mostrar la foto de una marcha y preguntar qué se pide en ella.',
    explicacion:
      'Las luchas sociales son movilizaciones del pueblo para defender derechos. La I Marcha Indígena por el Territorio y la Dignidad (1990) caminó de Trinidad a La Paz para pedir sus territorios. La Guerra del Agua (Cochabamba, 2000) se opuso a que el servicio de agua se privatice y suba su precio. La Guerra del Gas (El Alto y La Paz, octubre de 2003) fue por el destino del gas natural.',
    ejercicios: [
      'Ordenar los hechos en una línea de tiempo (7 min).',
      'Explicar qué se pedía en cada lucha (7 min).',
      'Escribir qué derecho se defendía (6 min).',
    ],
    juego:
      '«Línea de tiempo viva»: cada grupo representa un hecho con una frase y se ordenan por año.',
    evaluacion: {
      hacer1: { que: 'Ordena las luchas en el tiempo', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Explica qué derecho se defendía', medicion: 'niveles' },
      ser: { que: 'Respeta la memoria y las opiniones distintas', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Nuestra historia reciente',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Lucha', 'Año', 'Qué se pedía'],
          filas: [
            ['Marcha Indígena por el Territorio', '', ''],
            ['Guerra del Agua', '', ''],
            ['Guerra del Gas', '', ''],
          ],
        },
      ],
      bitacora: 'Lo que me contaron en casa sobre estos hechos: ________',
    },
    clave: [
      '1990, territorio y dignidad · 2000, agua como derecho, no privatizarla · 2003, el destino del gas',
    ],
  },
  {
    id: 'cs4-pueblos',
    tema: /naciones y pueblos/i,
    titulo: 'Naciones y pueblos indígena originarios',
    reto: '¿Qué pueblos viven en tu departamento?',
    calentamiento: 'Escuchar saludos en aymara, quechua y guaraní.',
    explicacion:
      'La Constitución reconoce 36 naciones y pueblos indígena originario campesinos. En tierras altas: aymara, quechua, uru, chipaya. En tierras bajas: guaraní, mojeño, chiquitano, tacana, ayoreo, esse ejja y muchos más. Cada uno tiene su idioma, territorio, organización y saberes. Todos los idiomas son oficiales.',
    ejercicios: [
      'Ubicar pueblos en el mapa de Bolivia (7 min).',
      'Clasificar en tierras altas y bajas (6 min).',
      'Investigar un saber de un pueblo (7 min).',
    ],
    juego:
      '«¿Tierras altas o bajas?»: el maestro dice un pueblo y los grupos van al cartel correcto.',
    evaluacion: {
      hacer1: { que: 'Ubica pueblos de tierras altas y bajas', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Describe un saber de un pueblo', medicion: 'niveles' },
      ser: { que: 'Valora a todos los pueblos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Pueblos de Bolivia',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe tierras altas o bajas.'],
          columnas: ['Pueblo', 'Dónde vive'],
          filas: [
            ['Aymara', ''],
            ['Guaraní', ''],
            ['Quechua', ''],
            ['Chiquitano', ''],
            ['Uru', ''],
          ],
        },
      ],
      bitacora: 'Un pueblo que vive en mi departamento: ________',
    },
    clave: ['altas · bajas · altas · bajas · altas'],
  },
  {
    id: 'cs4-organizaciones',
    tema: /organizaciones/i,
    titulo: 'Organizaciones sociales e indígena originario campesinas',
    reto: '¿Tu familia participa en alguna organización?',
    calentamiento: 'Nombrar organizaciones que conocen: junta vecinal, sindicato, ayllu, club.',
    explicacion:
      'Las organizaciones agrupan a personas con intereses comunes para defender derechos y trabajar por la comunidad: juntas vecinales, sindicatos, ayllus, capitanías guaraníes, asociaciones de productores, organizaciones de mujeres. Eligen a sus dirigentes, deciden en asambleas y participan en la vida democrática.',
    ejercicios: [
      'Clasificar organizaciones de su comunidad (7 min).',
      'Entrevistar en la clase sobre una organización familiar (7 min).',
      'Hacer el organigrama del curso (6 min).',
    ],
    juego: '«Nuestra organización»: el curso se organiza para un objetivo y elige dirigentes.',
    evaluacion: {
      hacer1: { que: 'Identifica organizaciones de su comunidad', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Explica cómo participan en la democracia', medicion: 'niveles' },
      ser: { que: 'Participa con responsabilidad en el curso', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Nos organizamos',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe dos organizaciones de tu comunidad y qué hacen.'],
          rotulos: ['1.', '2.'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['¿Cómo elige a sus dirigentes una organización?'],
          rotulos: ['Los elige...'],
        },
      ],
      bitacora: 'La organización de mi barrio o comunidad: ________',
    },
    clave: ['Organizaciones reales con su función.', 'en asamblea o por votación'],
  },
]

const S5 = [
  {
    id: 'cs5-culturas',
    tema: /culturas (antes de la colonia|del territorio nacional antes)/i,
    titulo: 'Las culturas antes de la Colonia',
    reto: '¿Quiénes vivían en Bolivia antes de que llegaran los españoles?',
    calentamiento:
      'Mostrar fotos de cerámica de Chiripa, un monolito de Tiwanaku y las lomas de Moxos.',
    explicacion:
      'Mucho antes de la Colonia, el territorio tuvo culturas desarrolladas: Wankarani y Chiripa en el altiplano, Tiwanaku junto al Titicaca, los señoríos aymaras (Charcas, Qaraqaras, Pacajes, Lupacas), la cultura hidráulica de Moxos en el oriente, y luego el Qullasuyu del Tawantinsuyu inca. Sabían de agricultura, tejido, cerámica, astronomía y manejo del agua.',
    ejercicios: [
      'Ubicar culturas en el mapa de Bolivia (7 min).',
      'Ordenarlas en una línea de tiempo (6 min).',
      'Relacionar cada cultura con un logro (7 min).',
    ],
    juego:
      '«Museo vivo»: cada grupo presenta un objeto de una cultura como si fuera guía de museo.',
    evaluacion: {
      hacer1: { que: 'Ubica culturas en tiempo y espacio', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Explica logros de las culturas', medicion: 'niveles' },
      ser: { que: 'Valora el legado de los pueblos antiguos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Antes de la Colonia',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Cultura', 'Dónde', 'Un logro'],
          filas: [
            ['Tiwanaku', '', ''],
            ['Moxos', '', ''],
            ['Señoríos aymaras', '', ''],
            ['Incas (Qullasuyu)', '', ''],
          ],
        },
      ],
      bitacora: 'Una cultura antigua de mi región: ________',
    },
    clave: [
      'orillas del Titicaca, suka kollus y templos · Beni, lomas y canales · altiplano, ayllus y markas · Andes, caminos y tambos',
    ],
  },
  {
    id: 'cs5-tiwanaku',
    tema: /tiwanaku/i,
    titulo: 'Tiwanaku: organización, arte y legado',
    reto: '¿Cómo se levantó la Puerta del Sol sin máquinas?',
    calentamiento: 'Observar la imagen de la Puerta del Sol y describir sus figuras.',
    explicacion:
      'Tiwanaku se desarrolló junto al lago Titicaca durante siglos y llegó a influir en gran parte de los Andes. Construyó templos de piedra tallada (Kalasasaya, Akapana, Puerta del Sol), monolitos como el Bennett y el Ponce, y los suka kollus: camellones que protegían los cultivos de las heladas. Su organización tenía autoridades religiosas y políticas, y su legado es Patrimonio de la Humanidad.',
    ejercicios: [
      'Describir la Puerta del Sol y un monolito (7 min).',
      'Explicar cómo funcionan los suka kollus (7 min).',
      'Escribir tres legados de Tiwanaku (6 min).',
    ],
    juego: '«Arqueólogos»: los grupos «excavan» tarjetas y explican qué objeto encontraron.',
    evaluacion: {
      hacer1: { que: 'Describe construcciones de Tiwanaku', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Explica el legado de Tiwanaku', medicion: 'niveles' },
      ser: { que: 'Cuida el patrimonio cultural', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Tiwanaku',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe qué es o para qué servía.'],
          rotulos: ['Puerta del Sol:', 'Kalasasaya:', 'Suka kollus:', 'Monolito Bennett:'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Un legado de Tiwanaku para hoy.'],
          rotulos: ['Legado:'],
        },
      ],
      bitacora: 'Lo que más me impresiona de Tiwanaku: ________',
    },
    clave: [
      'portada de piedra tallada · templo · camellones contra la helada · gran escultura de piedra',
      'Por ejemplo: los suka kollus aún se usan',
    ],
  },
  {
    id: 'cs5-tierras-bajas',
    tema: /pueblos de las tierras bajas antes/i,
    titulo: 'Los pueblos de tierras bajas antes de la Colonia',
    reto: '¿Cómo vivían en el Beni cuando se inunda todo?',
    calentamiento: 'Mostrar una foto aérea de las lomas y canales de Moxos.',
    explicacion:
      'En las tierras bajas vivían muchos pueblos. En Moxos construyeron lomas, terraplenes, canales y camellones para vivir y cultivar en una llanura que se inunda: una gran obra hidráulica. Guaraníes, chiquitanos y otros pueblos sabían de agricultura, caza, pesca, navegación, plantas medicinales y cerámica.',
    ejercicios: [
      'Explicar por qué construyeron lomas (7 min).',
      'Ubicar pueblos de tierras bajas en el mapa (6 min).',
      'Comparar su vida con la de tierras altas (7 min).',
    ],
    juego: '«Construye la loma»: con arena en una bandeja, hacer lomas y canales y echar agua.',
    evaluacion: {
      hacer1: { que: 'Explica la cultura hidráulica de Moxos', medicion: 'niveles' },
      hacer2: { que: 'Compara tierras altas y bajas', medicion: 'conteo', meta: 3 },
      ser: { que: 'Valora los saberes de los pueblos amazónicos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Pueblos del llano',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Compara.'],
          columnas: ['', 'Tierras altas', 'Tierras bajas'],
          filas: [
            ['Clima', '', ''],
            ['Cómo cultivaban', '', ''],
            ['Un pueblo', '', ''],
          ],
        },
      ],
      bitacora: 'Un pueblo de tierras bajas que conozco: ________',
    },
    clave: ['frío, cálido y húmedo · terrazas y suka kollus, lomas y camellones · aymara, mojeño'],
  },
  {
    id: 'cs5-invasion',
    tema: /invasi[oó]n espa/i,
    titulo: 'La invasión española y sus consecuencias',
    reto: '¿Qué cambió en la vida de los pueblos cuando llegaron los españoles?',
    calentamiento: 'Leer un fragmento de un cronista indígena (Guamán Poma) y comentar su dibujo.',
    explicacion:
      'En 1532 los españoles capturaron al inca Atahuallpa en Cajamarca y conquistaron el Tawantinsuyu. Las consecuencias fueron muy duras: miles de muertes por guerras y enfermedades nuevas, trabajo forzado, pérdida de tierras, imposición de otra religión e idioma, y la riqueza de los Andes llevada a Europa. Los pueblos resistieron y conservaron muchas de sus culturas.',
    ejercicios: [
      'Clasificar consecuencias en vida, cultura y economía (7 min).',
      'Comparar la vida antes y después (7 min).',
      'Escribir cómo resistieron los pueblos (6 min).',
    ],
    juego:
      '«Antes y después»: cada grupo representa una escena de antes y otra de después de la invasión.',
    evaluacion: {
      hacer1: { que: 'Explica consecuencias de la invasión', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Compara la vida antes y después', medicion: 'niveles' },
      ser: { que: 'Analiza la historia con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La invasión',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe una consecuencia.'],
          columnas: ['Aspecto', 'Consecuencia'],
          filas: [
            ['Vida', ''],
            ['Cultura', ''],
            ['Economía', ''],
          ],
        },
      ],
      bitacora: 'Algo de los pueblos que se conservó hasta hoy: ________',
    },
    clave: [
      'muertes por guerras y enfermedades · religión e idioma impuestos · tierras y minerales para España',
    ],
  },
  {
    id: 'cs5-potosi',
    tema: /plata de potos/i,
    titulo: 'La economía colonial: la plata de Potosí',
    reto: '¿Por qué se decía «vale un Potosí»?',
    calentamiento: 'Mostrar una moneda colonial y una foto del Cerro Rico.',
    explicacion:
      'En 1545 se descubrió la plata del Cerro Rico de Potosí. Potosí llegó a ser una de las ciudades más pobladas del mundo y su plata se llevó a España. La Casa de la Moneda acuñaba monedas. Esa riqueza se sacó con el trabajo forzado de miles de indígenas en la mita, en condiciones muy duras.',
    ejercicios: [
      'Leer datos de Potosí en la Colonia (7 min).',
      'Seguir el camino de la plata del cerro a España (6 min).',
      'Explicar quiénes se beneficiaron y quiénes sufrieron (7 min).',
    ],
    juego:
      '«El camino de la plata»: los grupos llevan una ficha de plata por estaciones (mina, ceca, Arica, España).',
    evaluacion: {
      hacer1: { que: 'Explica la importancia de la plata de Potosí', medicion: 'niveles' },
      hacer2: { que: 'Identifica quién se benefició y quién sufrió', medicion: 'niveles' },
      ser: { que: 'Reflexiona sobre la justicia en el trabajo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La plata de Potosí',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Responde.'],
          rotulos: [
            '¿Cuándo se descubrió la plata?',
            '¿A dónde se llevaba?',
            '¿Quiénes trabajaban en la mina?',
            '¿Qué hacía la Casa de la Moneda?',
          ],
        },
      ],
      bitacora: 'Algo que vi o sé del Cerro Rico: ________',
    },
    clave: ['1545 · a España · indígenas en la mita · acuñaba monedas'],
  },
  {
    id: 'cs5-mita',
    tema: /encomienda|\bmita\b/i,
    titulo: 'La encomienda, la mita y el trabajo forzado',
    reto: '¿Es justo trabajar sin paga y lejos de tu familia?',
    calentamiento: 'Leer el testimonio de un mitayo y comentarlo.',
    explicacion:
      'En la Colonia, la encomienda entregaba grupos de indígenas a un español que cobraba su tributo a cambio de «cuidarlos». La mita obligaba a los hombres de las comunidades a trabajar por turnos en las minas de Potosí, lejos de su casa y con muy poca paga; muchos morían. Fueron formas de trabajo forzado.',
    ejercicios: [
      'Comparar encomienda y mita (7 min).',
      'Leer y comentar un testimonio (7 min).',
      'Comparar con los derechos laborales de hoy (6 min).',
    ],
    juego: '«¿Justo o injusto?»: el maestro describe condiciones de trabajo y el curso decide.',
    evaluacion: {
      hacer1: { que: 'Explica la encomienda y la mita', medicion: 'conteo', meta: 2 },
      hacer2: { que: 'Compara con los derechos de hoy', medicion: 'niveles' },
      ser: { que: 'Valora el trabajo digno', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Trabajo forzado',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['', 'Encomienda', 'Mita'],
          filas: [
            ['Qué era', '', ''],
            ['Quién se beneficiaba', '', ''],
          ],
        },
        { tipo: 'lineas', instrucciones: ['Un derecho laboral de hoy.'], rotulos: ['Derecho:'] },
      ],
      bitacora: 'Lo que pienso del trabajo forzado: ________',
    },
    clave: [
      'tributo para un encomendero, trabajo por turnos en minas · el encomendero, la Corona y los mineros',
      'Por ejemplo: salario justo, descanso',
    ],
  },
  {
    id: 'cs5-organizacion-colonial',
    tema: /organizaci[oó]n pol[ií]tica (de la colonia|y social en la [eé]poca colonial)/i,
    titulo: 'La organización política de la Colonia',
    reto: '¿Quién mandaba en Charcas durante la Colonia?',
    calentamiento: 'Armar una pirámide de autoridades con tarjetas.',
    explicacion:
      'El rey de España gobernaba desde lejos con el Consejo de Indias. En América había virreyes (Virreinato del Perú y, desde 1776, del Río de la Plata). La Real Audiencia de Charcas (1559, en La Plata, hoy Sucre) administraba justicia en nuestro territorio. Había corregidores, cabildos y caciques indígenas. Los pueblos resistieron con rebeliones y defendiendo sus comunidades.',
    ejercicios: [
      'Armar la pirámide de autoridades coloniales (7 min).',
      'Ubicar la Audiencia de Charcas en el mapa (6 min).',
      'Explicar una forma de resistencia (7 min).',
    ],
    juego: '«La pirámide»: cada niño es una autoridad y se ordenan de mayor a menor poder.',
    evaluacion: {
      hacer1: { que: 'Ordena las autoridades coloniales', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Explica la resistencia indígena', medicion: 'niveles' },
      ser: { que: 'Analiza el poder con sentido crítico', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El gobierno colonial',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Ordena de mayor a menor poder.'],
          rotulos: ['1.', '2.', '3.', '4.', '5.'],
        },
      ],
      bitacora: 'La Audiencia de Charcas estaba en la ciudad de: ________',
    },
    clave: ['Rey · Consejo de Indias · Virrey · Real Audiencia · Corregidor y cabildo'],
  },
  {
    id: 'cs5-castas',
    tema: /castas/i,
    titulo: 'La sociedad colonial y las castas',
    reto: '¿Era justo que el lugar de nacimiento decidiera tus derechos?',
    calentamiento: 'Repartir tarjetas con roles y ver quién puede hacer qué.',
    explicacion:
      'La sociedad colonial se dividía en grupos según su origen: españoles peninsulares (mandaban), criollos (hijos de españoles nacidos en América), mestizos, indígenas (pagaban tributo y hacían la mita) y africanos esclavizados. Era una sociedad desigual. Hoy la Constitución dice que todas las personas tienen los mismos derechos.',
    ejercicios: [
      'Ordenar los grupos sociales (6 min).',
      'Comparar derechos de cada grupo (7 min).',
      'Contrastar con la igualdad de hoy (7 min).',
    ],
    juego:
      '«Derechos repartidos»: el maestro reparte privilegios según el grupo y el curso reflexiona sobre la injusticia.',
    evaluacion: {
      hacer1: { que: 'Describe los grupos de la sociedad colonial', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Contrasta con la igualdad de hoy', medicion: 'niveles' },
      ser: { que: 'Trata a todos con igualdad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Una sociedad desigual',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe qué podía o debía hacer.'],
          columnas: ['Grupo', 'Situación'],
          filas: [
            ['Peninsulares', ''],
            ['Criollos', ''],
            ['Indígenas', ''],
            ['Esclavizados', ''],
          ],
        },
      ],
      bitacora: 'Un derecho que hoy todos tenemos: ________',
    },
    clave: ['altos cargos · tierras, sin altos cargos · tributo y mita · sin libertad'],
  },
  {
    id: 'cs5-rebeliones',
    tema: /^las rebeliones/i,
    titulo: 'Las rebeliones indígenas',
    reto: '¿Qué es el cerco de La Paz?',
    calentamiento: 'Escuchar la frase atribuida a Túpac Katari: «Volveré y seré millones».',
    explicacion:
      'Contra el tributo, la mita y los abusos, los pueblos se rebelaron. En 1780 Tomás Katari se levantó en Chayanta (Potosí) y Túpac Amaru II en Cusco. En 1781 Túpac Katari (Julián Apaza) y Bartolina Sisa cercaron La Paz durante meses. Fueron derrotados y ejecutados, pero su lucha inspiró a las generaciones siguientes.',
    ejercicios: [
      'Ordenar las rebeliones en una línea de tiempo (6 min).',
      'Explicar sus causas (7 min).',
      'Escribir el legado de Túpac Katari y Bartolina Sisa (7 min).',
    ],
    juego:
      '«Mensajeros del ayllu»: los grupos llevan un mensaje de rebelión por el aula sin ser descubiertos.',
    evaluacion: {
      hacer1: { que: 'Explica causas de las rebeliones', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Reconoce a sus líderes', medicion: 'conteo', meta: 3 },
      ser: { que: 'Valora la lucha por la justicia', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Rebeliones indígenas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Líder', 'Lugar', 'Año'],
          filas: [
            ['Tomás Katari', '', ''],
            ['Túpac Katari y Bartolina Sisa', '', ''],
            ['Túpac Amaru II', '', ''],
          ],
        },
      ],
      bitacora: 'El líder que más me inspira: ________',
    },
    clave: ['Chayanta, 1780 · cerco de La Paz, 1781 · Cusco, 1780'],
  },
  {
    id: 'cs5-tributo',
    tema: /tributo/i,
    titulo: 'El tributo indígena en la República',
    reto: '¿Por qué los indígenas seguían pagando tributo después de la Independencia?',
    calentamiento: 'Leer un recibo de «contribución indigenal» del siglo XIX.',
    explicacion:
      'Después de 1825, la nueva República mantuvo el tributo indígena (contribución indigenal), que fue durante décadas el principal ingreso del Estado. Además se dictaron leyes para quitar tierras comunales. Los pueblos resistieron con juicios y rebeliones, como la de Pablo Zárate Willka (1899) y la de Apiaguaiki Tumpa en Kuruyuki (1892).',
    ejercicios: [
      'Explicar qué era la contribución indigenal (6 min).',
      'Leer un caso de resistencia (7 min).',
      'Comparar Colonia y República para los pueblos (7 min).',
    ],
    juego:
      '«La balanza»: los grupos ponen en una balanza lo que cambió y lo que siguió igual después de 1825.',
    evaluacion: {
      hacer1: { que: 'Explica el tributo en la República', medicion: 'niveles' },
      hacer2: { que: 'Nombra formas de resistencia', medicion: 'conteo', meta: 2 },
      ser: { que: 'Analiza la historia con espíritu crítico', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El tributo continuó',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Compara.'],
          columnas: ['', 'Colonia', 'República'],
          filas: [
            ['¿Pagaban tributo?', '', ''],
            ['¿Tenían sus tierras?', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Un líder de la resistencia en la República.'],
          rotulos: ['Líder:'],
        },
      ],
      bitacora: 'Lo que más me sorprendió: ________',
    },
    clave: ['sí, sí · se las fueron quitando en ambos', 'Zárate Willka o Apiaguaiki Tumpa'],
  },
  {
    id: 'cs5-independencia',
    tema: /republiquetas|independentistas/i,
    titulo: 'La independencia y las republiquetas',
    reto: '¿Cuánto duró la lucha por la Independencia?',
    calentamiento:
      'Ordenar las fechas 25 de mayo de 1809, 16 de julio de 1809 y 6 de agosto de 1825.',
    explicacion:
      'El 25 de mayo de 1809 en Chuquisaca y el 16 de julio de 1809 en La Paz (con Pedro Domingo Murillo) empezaron los gritos libertarios. Durante 16 años hubo guerrillas llamadas republiquetas: Juana Azurduy y Manuel Ascencio Padilla, Ignacio Warnes, José Miguel Lanza y otros. Con Bolívar y Sucre, el 6 de agosto de 1825 se creó la República de Bolivia.',
    ejercicios: [
      'Hacer la línea de tiempo 1809 a 1825 (7 min).',
      'Ubicar republiquetas en el mapa (6 min).',
      'Escribir el aporte de Juana Azurduy (7 min).',
    ],
    juego:
      '«La republiqueta»: los grupos defienden su territorio en un juego de estrategia con tarjetas.',
    evaluacion: {
      hacer1: { que: 'Ordena hechos de la Independencia', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Explica qué eran las republiquetas', medicion: 'niveles' },
      ser: { que: 'Valora a los héroes y heroínas de la Independencia', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Camino a la Independencia',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Fecha', 'Hecho'],
          filas: [
            ['25 de mayo de 1809', ''],
            ['16 de julio de 1809', ''],
            ['6 de agosto de 1825', ''],
          ],
        },
        { tipo: 'lineas', instrucciones: ['¿Quién fue Juana Azurduy?'], rotulos: ['Fue...'] },
      ],
      bitacora: 'La heroína o el héroe que más admiro: ________',
    },
    clave: [
      'grito libertario de Chuquisaca · revolución de La Paz con Murillo · creación de la República',
      'guerrillera que luchó en las republiquetas, teniente coronela',
    ],
  },
  {
    id: 'cs5-litoral',
    tema: /genoveva|usurpaci[oó]n del litoral/i,
    titulo: 'La defensa del Litoral',
    reto: '¿Cómo perdió Bolivia su salida al mar?',
    calentamiento: 'Ubicar en un mapa antiguo el departamento del Litoral.',
    explicacion:
      'Bolivia tenía costa en el océano Pacífico, el departamento del Litoral. En 1879 Chile ocupó Antofagasta y empezó la Guerra del Pacífico. Eduardo Abaroa defendió el puente del Topáter en Calama (23 de marzo de 1879). Genoveva Ríos, una niña, escondió la bandera boliviana para que no la tomaran, y Juancito Pinto, un niño tamborilero, murió en la batalla del Alto de la Alianza. Con el Tratado de 1904 Bolivia perdió el Litoral.',
    ejercicios: [
      'Ubicar el Litoral en el mapa (6 min).',
      'Ordenar los hechos de la guerra (7 min).',
      'Escribir el aporte de Genoveva Ríos y Juancito Pinto (7 min).',
    ],
    juego:
      '«La bandera escondida»: un grupo esconde la bandera del curso y otro la busca con pistas.',
    evaluacion: {
      hacer1: { que: 'Explica cómo se perdió el Litoral', medicion: 'niveles' },
      hacer2: { que: 'Reconoce a sus héroes', medicion: 'conteo', meta: 3 },
      ser: { que: 'Respeta los símbolos patrios', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El Litoral',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Personaje', 'Qué hizo'],
          filas: [
            ['Eduardo Abaroa', ''],
            ['Genoveva Ríos', ''],
            ['Juancito Pinto', ''],
          ],
        },
      ],
      bitacora: 'Lo que siento al cantar el himno al mar: ________',
    },
    clave: [
      'defendió el puente del Topáter en Calama · escondió la bandera boliviana · niño tamborilero que murió en batalla',
    ],
  },
  {
    id: 'cs5-demanda-maritima',
    tema: /demanda mar[ií]tima/i,
    titulo: 'La demanda marítima y el Día del Mar',
    reto: '¿Por qué cada 23 de marzo se hace un acto?',
    calentamiento: 'Escuchar el himno al mar.',
    explicacion:
      'El 23 de marzo es el Día del Mar: recuerda la defensa de Calama por Eduardo Abaroa en 1879. Bolivia perdió su costa en la Guerra del Pacífico y el Tratado de 1904. Desde entonces busca una salida soberana al mar por la vía pacífica: la Constitución dice que es un derecho irrenunciable. En 2018 la Corte Internacional de Justicia decidió que Chile no está obligado a negociar, y Bolivia mantiene su aspiración.',
    ejercicios: [
      'Explicar por qué se celebra el 23 de marzo (6 min).',
      'Hacer una línea de tiempo de la demanda (7 min).',
      'Escribir un mensaje para el acto del Día del Mar (7 min).',
    ],
    juego:
      '«El acto del mar»: los grupos preparan un número corto: poesía, canción o dramatización.',
    evaluacion: {
      hacer1: { que: 'Explica el origen del Día del Mar', medicion: 'niveles' },
      hacer2: { que: 'Ordena hechos de la demanda marítima', medicion: 'conteo', meta: 4 },
      ser: { que: 'Participa con respeto en los actos cívicos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El Día del Mar',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Año', 'Hecho'],
          filas: [
            ['1879', ''],
            ['1904', ''],
            ['2018', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Mi mensaje para el 23 de marzo.'],
          rotulos: ['Mensaje:'],
        },
      ],
      bitacora: 'Cómo se recuerda el Día del Mar en mi escuela: ________',
    },
    clave: [
      'Guerra del Pacífico y defensa de Calama · Tratado con Chile · fallo de la Corte de La Haya',
      'Un mensaje respetuoso.',
    ],
  },
  {
    id: 'cs5-acre',
    tema: /\bacre\b/i,
    titulo: 'La pérdida del Acre y el auge de la goma',
    reto: '¿Qué tiene que ver una llanta con la historia de Bolivia?',
    calentamiento: 'Tocar una goma de borrar y un globo: ¿de dónde viene el caucho?',
    explicacion:
      'A fines del siglo XIX el mundo necesitaba goma (caucho) para llantas y otros productos. En el norte amazónico (Acre, Pando, Beni) se extraía la goma de los árboles siringa. Muchos trabajadores, incluidos indígenas, vivían en condiciones muy duras. Colonos brasileños se rebelaron en el Acre; tras la Guerra del Acre, por el Tratado de Petrópolis (1903), Bolivia cedió el Acre a Brasil.',
    ejercicios: [
      'Explicar para qué se usaba la goma (5 min).',
      'Ubicar el Acre en el mapa (7 min).',
      'Ordenar los hechos de la pérdida (8 min).',
    ],
    juego:
      '«El siringuero»: los grupos «recolectan» gotas de goma y se reparten la ganancia de forma justa o injusta, y comparan.',
    evaluacion: {
      hacer1: { que: 'Explica el auge de la goma', medicion: 'niveles' },
      hacer2: { que: 'Ubica el Acre y la fecha de su pérdida', medicion: 'conteo', meta: 2 },
      ser: { que: 'Reflexiona sobre las condiciones de trabajo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El Acre',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Responde.'],
          rotulos: [
            '¿Qué se extraía?',
            '¿De qué árbol?',
            '¿Con qué país fue la guerra?',
            '¿Qué tratado se firmó y cuándo?',
          ],
        },
      ],
      bitacora: 'Un objeto de goma que uso: ________',
    },
    clave: ['goma o caucho · siringa · Brasil · Tratado de Petrópolis, 1903'],
  },
  {
    id: 'cs5-perdidas',
    tema: /p[eé]rdidas territoriales/i,
    titulo: 'Las pérdidas territoriales de Bolivia',
    reto: '¿Bolivia siempre fue del tamaño que tiene hoy?',
    calentamiento: 'Comparar el mapa de 1825 con el actual.',
    explicacion:
      'Bolivia nació en 1825 con un territorio mucho mayor. Perdió el Litoral con Chile (Guerra del Pacífico, Tratado de 1904), el Acre con Brasil (Tratado de Petrópolis, 1903), parte del Chaco con Paraguay (Guerra del Chaco, 1932 a 1935), la Puna de Atacama con Argentina y otras zonas en tratados con Brasil y Perú. Casi la mitad de su territorio original.',
    ejercicios: [
      'Colorear en un mapa las pérdidas (8 min).',
      'Completar la tabla de pérdidas (7 min).',
      'Explicar una causa común (5 min).',
    ],
    juego:
      '«El rompecabezas de Bolivia»: los grupos arman el mapa de 1825 y quitan las piezas perdidas.',
    evaluacion: {
      hacer1: { que: 'Ubica las pérdidas territoriales', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Relaciona cada pérdida con su país y hecho', medicion: 'conteo', meta: 4 },
      ser: { que: 'Valora la integridad del territorio', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mapa de pérdidas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Territorio', 'País', 'Hecho'],
          filas: [
            ['Litoral', '', ''],
            ['Acre', '', ''],
            ['Chaco', '', ''],
            ['Puna de Atacama', '', ''],
          ],
        },
      ],
      bitacora: 'Lo que aprendí al ver el mapa: ________',
    },
    clave: [
      'Chile, Guerra del Pacífico · Brasil, Guerra del Acre · Paraguay, Guerra del Chaco · Argentina, tratado',
    ],
  },
  {
    id: 'cs5-chaco',
    tema: /guerra del chaco/i,
    titulo: 'La Guerra del Chaco',
    reto: '¿Por qué pelearon Bolivia y Paraguay?',
    calentamiento: 'Leer la carta de un soldado del Chaco.',
    explicacion:
      'La Guerra del Chaco (1932 a 1935) enfrentó a Bolivia y Paraguay por el Chaco Boreal, donde se creía que había petróleo. Soldados del altiplano y los valles lucharon en un clima de calor extremo y sin agua; murieron decenas de miles. En Boquerón resistieron con heroísmo. Con el Tratado de 1938 Bolivia perdió gran parte del Chaco. La guerra unió a bolivianos de todas las regiones y cambió el país.',
    ejercicios: [
      'Ubicar el Chaco en el mapa (6 min).',
      'Leer y comentar la carta del soldado (8 min).',
      'Explicar dos consecuencias de la guerra (6 min).',
    ],
    juego:
      '«La sed del Chaco»: reflexión: cada grupo recibe un vaso de agua para repartir entre todos.',
    evaluacion: {
      hacer1: { que: 'Explica causas de la guerra', medicion: 'conteo', meta: 2 },
      hacer2: { que: 'Explica consecuencias de la guerra', medicion: 'conteo', meta: 2 },
      ser: { que: 'Valora la paz entre los pueblos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La Guerra del Chaco',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Responde.'],
          rotulos: ['¿Entre qué países fue?', '¿Cuándo?', '¿Por qué?', 'Una consecuencia:'],
        },
      ],
      bitacora: 'Un familiar o vecino que me habló del Chaco: ________',
    },
    clave: [
      'Bolivia y Paraguay · 1932 a 1935 · por el Chaco Boreal y el petróleo · pérdida de territorio y muchas vidas',
    ],
  },
  {
    id: 'cs5-federal',
    tema: /guerra federal/i,
    titulo: 'La Guerra Federal',
    reto: '¿Por qué el gobierno está en La Paz si la capital es Sucre?',
    calentamiento: 'Ubicar Sucre y La Paz en el mapa.',
    explicacion:
      'La Guerra Federal (1898 a 1899) enfrentó a los conservadores, con base en Sucre, y a los liberales, con base en La Paz, por la sede del gobierno. Los liberales se aliaron con los indígenas dirigidos por Pablo Zárate Willka, que luchaban por sus tierras. Ganaron los liberales: el gobierno se trasladó a La Paz y Sucre siguió siendo la capital. Después, Zárate Willka fue traicionado y apresado.',
    ejercicios: [
      'Comparar los dos bandos (7 min).',
      'Explicar el papel de Zárate Willka (7 min).',
      'Responder qué cambió después de la guerra (6 min).',
    ],
    juego: '«Dos bandos»: debate ordenado sobre la sede de gobierno con argumentos de cada lado.',
    evaluacion: {
      hacer1: { que: 'Explica la causa de la Guerra Federal', medicion: 'niveles' },
      hacer2: { que: 'Explica el papel de los indígenas', medicion: 'niveles' },
      ser: { que: 'Debate respetando las ideas distintas', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La Guerra Federal',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Compara.'],
          columnas: ['', 'Conservadores', 'Liberales'],
          filas: [
            ['Ciudad', '', ''],
            ['Qué querían', '', ''],
          ],
        },
        { tipo: 'lineas', instrucciones: ['¿Qué buscaba Zárate Willka?'], rotulos: ['Buscaba...'] },
      ],
      bitacora: 'La capital de Bolivia es: ________',
    },
    clave: [
      'Sucre, La Paz · mantener la sede en Sucre, llevarla a La Paz',
      'recuperar las tierras de los pueblos indígenas',
    ],
  },
  {
    id: 'cs5-marcha',
    tema: /marcha por el territorio/i,
    titulo: 'La Marcha por el Territorio y la Dignidad',
    reto: '¿Cuántos kilómetros caminarías para defender tu tierra?',
    calentamiento: 'Calcular cuántos días se tarda en caminar de Trinidad a La Paz.',
    explicacion:
      'En 1990 los pueblos indígenas de tierras bajas (mojeños, yuracarés, sirionós, chimanes y otros) caminaron más de 600 km de Trinidad a La Paz, durante 34 días, para pedir el reconocimiento de sus territorios y su dignidad. Lograron que el Estado reconozca territorios indígenas y abrieron el camino a los derechos colectivos.',
    ejercicios: [
      'Trazar el recorrido de la marcha en el mapa (7 min).',
      'Explicar qué pedían (6 min).',
      'Relacionar la marcha con derechos de hoy (7 min).',
    ],
    juego: '«La marcha»: el curso camina por el patio en silencio con carteles de lo que se pedía.',
    evaluacion: {
      hacer1: { que: 'Explica qué pedía la marcha', medicion: 'niveles' },
      hacer2: { que: 'Relaciona la marcha con derechos actuales', medicion: 'niveles' },
      ser: { que: 'Valora la lucha pacífica por los derechos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Marcha por la dignidad',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Responde.'],
          rotulos: ['¿Cuándo fue?', '¿De dónde a dónde?', '¿Qué pedían?', '¿Qué lograron?'],
        },
      ],
      bitacora: 'Una causa por la que yo marcharía: ________',
    },
    clave: [
      '1990 · de Trinidad a La Paz · territorio y dignidad · reconocimiento de territorios indígenas',
    ],
  },
  {
    id: 'cs5-constituyente',
    tema: /asamblea constituyente/i,
    titulo: 'La Asamblea Constituyente',
    reto: '¿Quién escribe las reglas de un país?',
    calentamiento:
      'Escribir entre todos tres reglas para el curso: así se hace una «constitución».',
    explicacion:
      'Una Asamblea Constituyente es un grupo de personas elegidas para escribir una nueva Constitución. En Bolivia se instaló en Sucre en 2006, con representantes de todas las regiones y de los pueblos indígenas. El texto se aprobó por referéndum el 25 de enero de 2009 y creó el Estado Plurinacional, que reconoce a las naciones y pueblos y sus derechos.',
    ejercicios: [
      'Ordenar los pasos: elección, debate, referéndum, promulgación (7 min).',
      'Explicar qué cambió con la nueva Constitución (7 min).',
      'Redactar una «constitución» del curso (6 min).',
    ],
    juego: '«Nuestra constituyente»: el curso elige representantes que proponen y votan reglas.',
    evaluacion: {
      hacer1: { que: 'Explica qué es una Asamblea Constituyente', medicion: 'niveles' },
      hacer2: { que: 'Ordena los pasos hasta la nueva Constitución', medicion: 'conteo', meta: 4 },
      ser: { que: 'Participa en acuerdos democráticos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Escribimos las reglas',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Ordena los pasos (1 a 4).'],
          rotulos: [
            '___ Referéndum',
            '___ Elección de asambleístas',
            '___ Promulgación',
            '___ Debate y redacción',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Una regla para nuestra constitución del curso.'],
          rotulos: ['Regla:'],
        },
      ],
      bitacora: 'El Estado Plurinacional se celebra el: ________',
    },
    clave: ['3 · 1 · 4 · 2', 'Una regla justa para todos.'],
  },
  {
    id: 'cs5-constitucion',
    tema: /constituci[oó]n pol[ií]tica|derechos fundamentales/i,
    titulo: 'La Constitución Política del Estado',
    reto: '¿Por qué se dice que la Constitución es la «Ley de leyes»?',
    calentamiento: 'Mostrar un ejemplar de la Constitución y buscar el artículo 1.',
    explicacion:
      'La Constitución Política del Estado (2009) es la ley más importante: ninguna otra puede contradecirla. Define a Bolivia como Estado Unitario Social de Derecho Plurinacional Comunitario, con autonomías. Organiza el poder en cuatro órganos (Legislativo, Ejecutivo, Judicial y Electoral) y reconoce derechos fundamentales: a la vida, al agua, a la alimentación, a la educación, a la salud y a la vivienda.',
    ejercicios: [
      'Leer el artículo 1 y explicarlo con palabras propias (7 min).',
      'Completar los cuatro órganos del Estado (6 min).',
      'Relacionar situaciones con derechos fundamentales (7 min).',
    ],
    juego:
      '«La pirámide de las leyes»: los grupos ordenan Constitución, leyes, decretos y reglamentos.',
    evaluacion: {
      hacer1: { que: 'Nombra los órganos del Estado', medicion: 'conteo', meta: 4 },
      hacer2: {
        que: 'Relaciona situaciones con derechos fundamentales',
        medicion: 'conteo',
        meta: 4,
      },
      ser: { que: 'Respeta las normas de convivencia', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La Ley de leyes',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe qué hace cada órgano.'],
          columnas: ['Órgano', 'Qué hace'],
          filas: [
            ['Legislativo', ''],
            ['Ejecutivo', ''],
            ['Judicial', ''],
            ['Electoral', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe dos derechos fundamentales.'],
          rotulos: ['1.', '2.'],
        },
      ],
      bitacora: 'Un derecho de la Constitución que se cumple en mi casa: ________',
    },
    clave: [
      'hace leyes · gobierna y ejecuta · imparte justicia · organiza las elecciones',
      'Por ejemplo: educación, salud',
    ],
  },
  {
    id: 'cs5-autonomias',
    tema: /autonom[ií]as/i,
    titulo: 'Las autonomías y los derechos colectivos',
    reto: '¿Quién decide sobre los asuntos de tu municipio?',
    calentamiento: 'Nombrar autoridades del municipio y del departamento.',
    explicacion:
      'La Constitución reconoce cuatro tipos de autonomía: departamental, municipal, regional e indígena originario campesina. Cada una elige sus autoridades y decide sobre sus competencias. Los derechos colectivos (Art. 30) son de los pueblos: a su territorio, su identidad, su idioma, sus formas de organización y a ser consultados.',
    ejercicios: [
      'Clasificar autoridades por tipo de autonomía (7 min).',
      'Leer derechos colectivos y explicarlos (7 min).',
      'Ubicar una autonomía indígena (Charagua, Uru Chipaya) en el mapa (6 min).',
    ],
    juego:
      '«¿Quién decide?»: el maestro nombra un asunto y los grupos dicen qué autonomía lo resuelve.',
    evaluacion: {
      hacer1: { que: 'Distingue los tipos de autonomía', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Explica derechos colectivos', medicion: 'conteo', meta: 2 },
      ser: { que: 'Valora la participación en su comunidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Autonomías',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe los cuatro tipos de autonomía.'],
          rotulos: ['1.', '2.', '3.', '4.'],
        },
        { tipo: 'lineas', instrucciones: ['Escribe un derecho colectivo.'], rotulos: ['Derecho:'] },
      ],
      bitacora: 'Mi municipio se llama: ________',
    },
    clave: [
      'departamental · municipal · regional · indígena originario campesina',
      'Por ejemplo: al territorio, a la consulta',
    ],
  },
  {
    id: 'cs5-lucha-estado',
    tema: /aporte hist[oó]rico|lucha de (los pueblos|las naciones)/i,
    titulo: 'La lucha de los pueblos por el Estado Plurinacional',
    reto: '¿Cómo se pasó de excluir a los pueblos a reconocerlos en la Constitución?',
    calentamiento: 'Ordenar imágenes: rebeliones, Reforma Agraria, Marcha de 1990, Constituyente.',
    explicacion:
      'Durante siglos los pueblos indígena originario campesinos y afrobolivianos lucharon por sus tierras y derechos: rebeliones coloniales, la resistencia en la República, la Reforma Agraria (1953), el voto universal (1952), la Marcha por el Territorio (1990) y la participación en la Asamblea Constituyente. Su aporte hizo posible el Estado Plurinacional que reconoce su existencia y sus derechos.',
    ejercicios: [
      'Hacer una línea de tiempo de las luchas (8 min).',
      'Explicar el aporte de un pueblo (6 min).',
      'Escribir qué derechos se conquistaron (6 min).',
    ],
    juego:
      '«La cadena de la historia»: cada grupo une su eslabón (un hecho) a la cadena del curso.',
    evaluacion: {
      hacer1: { que: 'Ordena hechos de la lucha de los pueblos', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Explica su aporte al Estado actual', medicion: 'niveles' },
      ser: { que: 'Valora a todos los pueblos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Construimos el Estado',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Año', 'Hecho'],
          filas: [
            ['1781', ''],
            ['1952', ''],
            ['1953', ''],
            ['1990', ''],
            ['2009', ''],
          ],
        },
      ],
      bitacora: 'Un derecho conquistado que más valoro: ________',
    },
    clave: [
      'cerco de La Paz · voto universal · Reforma Agraria · Marcha por el Territorio · nueva Constitución',
    ],
  },
  {
    id: 'cs5-lideresas',
    tema: /lideresas/i,
    titulo: 'Mujeres lideresas en la historia de Bolivia',
    reto: '¿Cuántas heroínas de Bolivia conoces?',
    calentamiento: 'Mostrar retratos y adivinar quiénes son.',
    explicacion:
      'Muchas mujeres cambiaron la historia: Bartolina Sisa y Gregoria Apaza (rebelión de 1781), Juana Azurduy (republiquetas), Vicenta Juaristi Eguino (Independencia en La Paz), Adela Zamudio (escritora y educadora), Domitila Chungara (dirigente minera que luchó por la democracia) y muchas dirigentes de hoy. Su aporte muestra que mujeres y hombres construyen el país juntos.',
    ejercicios: [
      'Relacionar a cada lideresa con su aporte (7 min).',
      'Ordenarlas en una línea de tiempo (6 min).',
      'Escribir sobre una mujer líder de su comunidad (7 min).',
    ],
    juego: '«¿Quién soy?»: un niño da pistas de una lideresa y el curso adivina.',
    evaluacion: {
      hacer1: { que: 'Relaciona lideresas con sus aportes', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Describe el aporte de una mujer de su comunidad', medicion: 'niveles' },
      ser: { que: 'Valora el aporte de las mujeres', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mujeres que lideran',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe su aporte.'],
          columnas: ['Lideresa', 'Aporte'],
          filas: [
            ['Bartolina Sisa', ''],
            ['Juana Azurduy', ''],
            ['Adela Zamudio', ''],
            ['Domitila Chungara', ''],
          ],
        },
      ],
      bitacora: 'Una mujer líder de mi comunidad: ________',
    },
    clave: [
      'lideró la rebelión de 1781 · luchó en las republiquetas · escritora y educadora · dirigente minera por la democracia',
    ],
  },
  {
    id: 'cs5-heroes-indigenas',
    tema: /l[ií]deres y h[eé]roes/i,
    titulo: 'Líderes y héroes de los pueblos indígenas',
    reto: '¿Por qué hay calles con el nombre de Túpac Katari?',
    calentamiento: 'Nombrar calles, plazas o escuelas con nombres de líderes indígenas.',
    explicacion:
      'Los pueblos tuvieron líderes que defendieron su tierra y su dignidad: Tomás Katari, Túpac Katari y Bartolina Sisa (siglo XVIII), Pablo Zárate Willka (1899), Apiaguaiki Tumpa (pueblo guaraní, Kuruyuki 1892), Santos Marka T’ula (defensa de las tierras comunales con documentos, siglo XX). Su memoria se honra en la historia y en los nombres de lugares.',
    ejercicios: [
      'Relacionar líderes con su lucha y época (7 min).',
      'Hacer una ficha biográfica de un líder (8 min).',
      'Explicar por qué se lo recuerda (5 min).',
    ],
    juego: '«Galería de héroes»: cada grupo presenta a su líder con una frase y un dibujo.',
    evaluacion: {
      hacer1: { que: 'Relaciona líderes con su lucha', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Elabora una ficha biográfica', medicion: 'niveles' },
      ser: { que: 'Valora la memoria de los pueblos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Héroes de los pueblos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Líder', 'Pueblo o región', 'Qué defendió'],
          filas: [
            ['Túpac Katari', '', ''],
            ['Apiaguaiki Tumpa', '', ''],
            ['Zárate Willka', '', ''],
          ],
        },
      ],
      bitacora: 'Un lugar con el nombre de un líder indígena: ________',
    },
    clave: [
      'aymara, La Paz, justicia y fin de abusos · guaraní, Chaco, su territorio · aymara, altiplano, tierras comunales',
    ],
  },
  {
    id: 'cs5-saberes',
    tema: /saberes ancestrales/i,
    titulo: 'Los saberes ancestrales y la Madre Tierra',
    reto: '¿Cómo sabían los abuelos si iba a llover sin ver el pronóstico?',
    calentamiento: 'Preguntar qué señales de la naturaleza usan en su familia.',
    explicacion:
      'Los saberes ancestrales son conocimientos de los pueblos transmitidos por generaciones: leer señales de la naturaleza (el canto de aves, la floración), el calendario agrícola, la medicina kallawaya (Patrimonio de la Humanidad), los suka kollus y qochas para el agua, el ayni y la minka. Se basan en la reciprocidad: cuidar a la Madre Tierra que nos da la vida.',
    ejercicios: [
      'Recoger señales de la naturaleza que conocen (7 min).',
      'Relacionar saberes con su uso (6 min).',
      'Comparar un saber ancestral con uno científico (7 min).',
    ],
    juego: '«El sabio de la comunidad»: cada grupo explica un saber como lo contaría un abuelo.',
    evaluacion: {
      hacer1: { que: 'Describe saberes ancestrales', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Explica la reciprocidad con la Madre Tierra', medicion: 'niveles' },
      ser: { que: 'Valora los saberes de su familia', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Saberes de los abuelos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Saber', 'Para qué sirve'],
          filas: [
            ['Señales de la naturaleza', ''],
            ['Calendario agrícola', ''],
            ['Medicina kallawaya', ''],
          ],
        },
        { tipo: 'lineas', instrucciones: ['Un saber de mi familia.'], rotulos: ['Saber:'] },
      ],
      bitacora: 'Quién me enseñó un saber ancestral: ________',
    },
    clave: [
      'predecir lluvias o heladas · saber cuándo sembrar y cosechar · curar con plantas',
      'Un saber real de su familia.',
    ],
  },
  {
    id: 'cs5-sociedad-plural',
    tema: /sociedad plural|^construcci[oó]n$/i,
    titulo: 'La construcción de una sociedad plural',
    reto: '¿Cómo convivimos siendo tan distintos?',
    calentamiento: 'Hacer una lista de idiomas, comidas y fiestas que hay en el curso.',
    explicacion:
      'Una sociedad plural reconoce que conviven distintas culturas, idiomas, creencias y formas de pensar, todas con igual valor. Se construye con interculturalidad: conocer, respetar y aprender del otro; con diálogo para resolver conflictos; y con igualdad de derechos y oportunidades para todos.',
    ejercicios: [
      'Mapear la diversidad del curso (7 min).',
      'Resolver un conflicto con diálogo intercultural (7 min).',
      'Escribir acuerdos de convivencia (6 min).',
    ],
    juego:
      '«El tejido del curso»: cada niño aporta un hilo de color (algo de su cultura) a un tejido común.',
    evaluacion: {
      hacer1: { que: 'Explica qué es una sociedad plural', medicion: 'niveles' },
      hacer2: { que: 'Propone acuerdos de convivencia', medicion: 'conteo', meta: 3 },
      ser: { que: 'Convive con respeto con quien es diferente', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Convivimos en la diversidad',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tres acuerdos de convivencia intercultural.'],
          rotulos: ['1.', '2.', '3.'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Algo que aprendí de otra cultura.'],
          rotulos: ['Aprendí:'],
        },
      ],
      bitacora: 'Algo de mi cultura que compartí hoy: ________',
    },
    clave: [
      'Por ejemplo: respetar los idiomas · escuchar sin burlarse · celebrar juntos',
      'Un aprendizaje concreto.',
    ],
  },
]

const S6 = [
  {
    id: 'cs6-abya-yala',
    tema: /organizaci[oó]n pol[ií]tica y social de (las naciones|los pueblos del abya)/i,
    titulo: 'La organización de los pueblos del Abya Yala',
    reto: '¿Cómo se organizaban los grandes pueblos de América antes de 1492?',
    calentamiento: 'Ubicar en un mapa de América a mayas, aztecas e incas.',
    explicacion:
      'Abya Yala es el nombre que el pueblo kuna da a América. En el norte y centro, los aztecas (mexicas) tenían su capital en Tenochtitlan y los mayas ciudades-estado con escritura y calendario. En el sur, los incas organizaron el Tawantinsuyu en cuatro suyus, con el ayllu como base, el ayni y la mita como formas de trabajo y caminos con tambos. Otros pueblos vivían en comunidades más pequeñas.',
    ejercicios: [
      'Ubicar pueblos en el mapa de América (6 min).',
      'Comparar su organización política (7 min).',
      'Explicar el ayllu y el ayni (7 min).',
    ],
    juego:
      '«Los chasquis»: carrera de relevos llevando un mensaje con nudos (quipu) de un grupo a otro.',
    evaluacion: {
      hacer1: { que: 'Ubica pueblos del Abya Yala', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Compara su organización', medicion: 'niveles' },
      ser: { que: 'Valora la organización de los pueblos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Pueblos del Abya Yala',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Pueblo', 'Región', 'Algo que los distingue'],
          filas: [
            ['Mayas', '', ''],
            ['Aztecas', '', ''],
            ['Incas', '', ''],
          ],
        },
      ],
      bitacora: 'El ayllu se parece a mi comunidad en: ________',
    },
    clave: [
      'Centroamérica, escritura y calendario · México, Tenochtitlan · Andes, Tawantinsuyu, caminos y quipus',
    ],
  },
  {
    id: 'cs6-invasion-europea',
    tema: /principios de convivencia|abya yala y la invasi/i,
    titulo: 'Convivencia de los pueblos y la invasión europea',
    reto: '¿Qué principios guiaban la vida en comunidad antes de la invasión?',
    calentamiento: 'Leer en voz alta: ama suwa, ama llulla, ama qhilla.',
    explicacion:
      'Los pueblos del Abya Yala vivían con principios como la reciprocidad (ayni), la complementariedad, el trabajo comunitario y el respeto a la Madre Tierra: ama suwa (no seas ladrón), ama llulla (no seas mentiroso), ama qhilla (no seas flojo). Desde 1492 la invasión europea trajo guerras, enfermedades, esclavitud y pérdida de tierras; murió gran parte de la población y se impusieron otra religión e idioma.',
    ejercicios: [
      'Explicar tres principios con ejemplos de hoy (7 min).',
      'Clasificar consecuencias de la invasión (7 min).',
      'Proponer cómo vivir esos principios en el curso (6 min).',
    ],
    juego:
      '«Ayni en el aula»: los grupos se ayudan a terminar una tarea y luego devuelven la ayuda.',
    evaluacion: {
      hacer1: { que: 'Explica principios de convivencia', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Explica consecuencias de la invasión', medicion: 'conteo', meta: 3 },
      ser: { que: 'Practica la reciprocidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Principios y consecuencias',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe qué significa y un ejemplo.'],
          columnas: ['Principio', 'Ejemplo de hoy'],
          filas: [
            ['Ama suwa', ''],
            ['Ama llulla', ''],
            ['Ama qhilla', ''],
            ['Ayni', ''],
          ],
        },
      ],
      bitacora: 'Un principio que practico en casa: ________',
    },
    clave: ['no robar · decir la verdad · cumplir mis tareas · ayudar y devolver la ayuda'],
  },
  {
    id: 'cs6-resistencia',
    tema: /movimientos de resistencia/i,
    titulo: 'La resistencia de los pueblos contra el sometimiento',
    reto: '¿Los pueblos aceptaron sin más la Colonia?',
    calentamiento: 'Nombrar rebeldes que conocen de América.',
    explicacion:
      'Desde la invasión, los pueblos resistieron: Manco Inca y la resistencia de Vilcabamba, el Taki Onqoy (movimiento que rechazó la religión impuesta), las rebeliones de Túpac Amaru II, Tomás Katari, Túpac Katari y Bartolina Sisa (1780-1781), y la resistencia de pueblos de tierras bajas como los chiriguanos (guaraníes). También resistieron conservando su idioma, sus fiestas y sus formas de organización.',
    ejercicios: [
      'Hacer una línea de tiempo de la resistencia (7 min).',
      'Distinguir resistencia armada y cultural (7 min).',
      'Escribir el legado de un líder (6 min).',
    ],
    juego:
      '«Resistencia cultural»: cada grupo enseña al curso una palabra, canción o juego de un pueblo originario.',
    evaluacion: {
      hacer1: { que: 'Ordena movimientos de resistencia', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Distingue tipos de resistencia', medicion: 'niveles' },
      ser: { que: 'Valora la lucha por la dignidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Resistencia',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Clasifica.'],
          columnas: ['Resistencia', '¿Armada o cultural?'],
          filas: [
            ['Cerco de La Paz', ''],
            ['Conservar el idioma', ''],
            ['Taki Onqoy', ''],
            ['Fiestas propias', ''],
          ],
        },
      ],
      bitacora: 'Una forma de resistencia cultural que sigue viva: ________',
    },
    clave: ['armada · cultural · cultural y religiosa · cultural'],
  },
  {
    id: 'cs6-iglesia',
    tema: /iglesia|evangelizaci/i,
    titulo: 'La Iglesia y la evangelización en la Colonia',
    reto: '¿Por qué en casi todos los pueblos hay una iglesia en la plaza?',
    calentamiento: 'Mostrar fotos de las misiones de Chiquitos y de una iglesia colonial andina.',
    explicacion:
      'La Corona española justificó la conquista con la evangelización: imponer la religión católica a los pueblos. Hubo extirpación de idolatrías, es decir, destrucción de lugares sagrados y castigos. Algunos religiosos, como Bartolomé de las Casas, denunciaron los abusos. Los jesuitas fundaron las misiones de Moxos y Chiquitos, hoy patrimonio. Los pueblos mezclaron sus creencias con las impuestas (sincretismo).',
    ejercicios: [
      'Explicar qué fue la evangelización (6 min).',
      'Distinguir hechos de abuso y de defensa de los indígenas (7 min).',
      'Describir las misiones de Chiquitos (7 min).',
    ],
    juego:
      '«Detectives del patrimonio»: los grupos describen una iglesia colonial con lupa: materiales, figuras, mezcla de culturas.',
    evaluacion: {
      hacer1: { que: 'Explica la evangelización', medicion: 'niveles' },
      hacer2: { que: 'Describe las misiones jesuíticas', medicion: 'conteo', meta: 2 },
      ser: { que: 'Respeta las creencias de todos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Iglesia y Colonia',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Responde.'],
          rotulos: [
            '¿Qué fue la evangelización?',
            '¿Qué denunció Bartolomé de las Casas?',
            '¿Dónde están las misiones jesuíticas?',
            '¿Qué es el sincretismo?',
          ],
        },
      ],
      bitacora: 'Una iglesia o fiesta de mi región con mezcla de culturas: ________',
    },
    clave: [
      'imponer la religión católica · los abusos contra los indígenas · Chiquitos y Moxos · mezcla de creencias',
    ],
  },
  {
    id: 'cs6-naturaleza',
    tema: /v[ií]nculo de los pueblos/i,
    titulo: 'El vínculo de los pueblos originarios con la naturaleza',
    reto: '¿Por qué se ch’alla a la Pachamama?',
    calentamiento: 'Preguntar qué costumbres de cuidado de la tierra hay en su familia.',
    explicacion:
      'Para los pueblos originarios la naturaleza no es solo un recurso: es la Madre Tierra que da la vida, y el ser humano es parte de ella. De ahí vienen prácticas como agradecer antes de sembrar, descansar la tierra (aynuqa), usar solo lo necesario y compartir. La Ley 071 de Derechos de la Madre Tierra recoge esa idea.',
    ejercicios: [
      'Relacionar prácticas con el cuidado de la tierra (7 min).',
      'Comparar «recurso» y «Madre Tierra» (6 min).',
      'Proponer un compromiso de cuidado (7 min).',
    ],
    juego:
      '«La rueda de la vida»: los niños forman una cadena de seres vivos y ven qué pasa si falta uno.',
    evaluacion: {
      hacer1: { que: 'Explica la relación con la Madre Tierra', medicion: 'niveles' },
      hacer2: { que: 'Propone acciones de cuidado', medicion: 'conteo', meta: 3 },
      ser: { que: 'Cuida la Madre Tierra', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Somos parte de la tierra',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe para qué sirve.'],
          columnas: ['Práctica', 'Cuida...'],
          filas: [
            ['Descansar la tierra', ''],
            ['Sembrar según el calendario', ''],
            ['Usar solo lo necesario', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Mi compromiso con la Madre Tierra.'],
          rotulos: ['Me comprometo a...'],
        },
      ],
      bitacora: 'Una costumbre de mi familia con la tierra: ________',
    },
    clave: ['el suelo · las cosechas · los recursos para todos', 'Un compromiso concreto.'],
  },
  {
    id: 'cs6-territorio',
    tema: /historia territorial|por v[ií]a diplom/i,
    titulo: 'La historia territorial de Bolivia',
    reto: '¿Se perdió territorio solo por guerras?',
    calentamiento: 'Comparar el mapa de 1825 con el actual y colorear lo perdido.',
    explicacion:
      'Bolivia perdió territorio por guerras y por vía diplomática (tratados). Por guerras: el Litoral con Chile (Guerra del Pacífico, Tratado de 1904), el Acre con Brasil (Guerra del Acre, Tratado de Petrópolis, 1903) y el Chaco con Paraguay (Guerra del Chaco, Tratado de 1938). Por tratados sin guerra: zonas con Brasil (1867), con Argentina (Chaco Central, Puna de Atacama) y con Perú (1909).',
    ejercicios: [
      'Clasificar pérdidas por guerra o por tratado (7 min).',
      'Ubicarlas en el mapa (7 min).',
      'Ordenarlas por año (6 min).',
    ],
    juego:
      '«El mapa que se achica»: los grupos recortan las zonas perdidas de un mapa de 1825 en orden de fecha.',
    evaluacion: {
      hacer1: { que: 'Clasifica pérdidas por guerra y diplomacia', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Ubica las pérdidas en el mapa', medicion: 'conteo', meta: 4 },
      ser: { que: 'Valora la soberanía del país', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Territorio de Bolivia',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Territorio', 'País', 'Guerra o tratado'],
          filas: [
            ['Litoral', '', ''],
            ['Acre', '', ''],
            ['Chaco Boreal', '', ''],
            ['Puna de Atacama', '', ''],
          ],
        },
      ],
      bitacora: 'Lo que me hizo pensar el mapa: ________',
    },
    clave: ['Chile, guerra · Brasil, guerra · Paraguay, guerra · Argentina, tratado'],
  },
  {
    id: 'cs6-barones',
    tema: /barones del esta/i,
    titulo: 'Los barones del estaño',
    reto: '¿Quién se quedaba con la riqueza del estaño?',
    calentamiento: 'Mostrar una lata y explicar que se hace con estaño.',
    explicacion:
      'A inicios del siglo XX el estaño fue el principal producto de exportación. Tres empresarios, Simón I. Patiño, Mauricio Hochschild y Carlos Víctor Aramayo, controlaban la mayor parte de la minería y tenían gran influencia política; se los llamó «barones del estaño». Gran parte de la riqueza salía del país, mientras los mineros trabajaban en condiciones muy duras. En 1952 las minas grandes fueron nacionalizadas.',
    ejercicios: [
      'Leer datos de exportación del estaño (7 min).',
      'Comparar la vida del minero y la del empresario (7 min).',
      'Explicar qué cambió en 1952 (6 min).',
    ],
    juego:
      '«¿A dónde va la riqueza?»: con fichas, los grupos reparten la ganancia de una mina como era antes y como sería justo.',
    evaluacion: {
      hacer1: { que: 'Explica quiénes eran los barones del estaño', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Explica las condiciones de los mineros', medicion: 'niveles' },
      ser: { que: 'Reflexiona sobre el uso justo de la riqueza', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El estaño',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Responde.'],
          rotulos: [
            '¿Quiénes eran los tres barones?',
            '¿Qué producto exportaban?',
            '¿Cómo vivían los mineros?',
            '¿Qué pasó en 1952?',
          ],
        },
      ],
      bitacora: 'Un objeto que tiene estaño: ________',
    },
    clave: [
      'Patiño, Hochschild y Aramayo · estaño · con salarios bajos y mucho riesgo · nacionalización de las minas',
    ],
  },
  {
    id: 'cs6-revolucion',
    tema: /revoluci[oó]n (nacional )?de 1952/i,
    titulo: 'La Revolución Nacional de 1952',
    reto: '¿Desde cuándo votan todas las personas en Bolivia?',
    calentamiento: 'Preguntar a qué edad votan sus papás y si sus abuelos votaban.',
    explicacion:
      'El 9 de abril de 1952 una revolución con participación de mineros, campesinos y sectores urbanos cambió el país. Sus conquistas: el voto universal (antes solo votaban hombres que sabían leer y tenían renta), la nacionalización de las minas (1952), la Reforma Agraria (1953: «la tierra es de quien la trabaja») y la reforma educativa (1955) que llevó escuelas al campo.',
    ejercicios: [
      'Relacionar cada conquista con su año (7 min).',
      'Comparar quién votaba antes y después (6 min).',
      'Explicar qué cambió para los campesinos (7 min).',
    ],
    juego:
      '«Antes y después de 1952»: los grupos dramatizan una elección de antes y una de después.',
    evaluacion: {
      hacer1: { que: 'Nombra las conquistas de 1952', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Explica cambios en la vida de la gente', medicion: 'niveles' },
      ser: { que: 'Valora el derecho al voto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La Revolución de 1952',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Conquista', 'Año', 'Qué cambió'],
          filas: [
            ['Voto universal', '', ''],
            ['Nacionalización de minas', '', ''],
            ['Reforma Agraria', '', ''],
            ['Reforma educativa', '', ''],
          ],
        },
      ],
      bitacora: 'Alguien de mi familia que vivió esos cambios: ________',
    },
    clave: [
      '1952, votan todos · 1952, minas del Estado · 1953, tierra para quien la trabaja · 1955, escuelas en el campo',
    ],
  },
  {
    id: 'cs6-dictaduras',
    tema: /per[ií]odos dictatoriales y el retorno/i,
    titulo: 'Las dictaduras y el retorno a la democracia',
    reto: '¿Qué pasa cuando nadie puede elegir a sus autoridades?',
    calentamiento: 'Leer una noticia de 1982 sobre el retorno a la democracia.',
    explicacion:
      'Entre 1964 y 1982 Bolivia tuvo varios gobiernos militares que llegaron por golpes de Estado. Hubo persecución, exilio, desapariciones y restricción de libertades. La sociedad resistió: la huelga de hambre de 1977-1978, iniciada por cuatro mujeres mineras con Domitila Chungara, logró la amnistía. El 10 de octubre de 1982 se recuperó la democracia. Se recuerda como el Día de la Democracia.',
    ejercicios: [
      'Distinguir dictadura y democracia (6 min).',
      'Ordenar hechos 1964-1982 (7 min).',
      'Explicar el aporte de las mujeres mineras (7 min).',
    ],
    juego:
      '«Votamos o nos imponen»: una regla del curso se impone y otra se vota; luego se comparan.',
    evaluacion: {
      hacer1: { que: 'Distingue dictadura y democracia', medicion: 'niveles' },
      hacer2: { que: 'Ordena hechos del retorno a la democracia', medicion: 'conteo', meta: 3 },
      ser: { que: 'Valora la libertad y la democracia', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Democracia recuperada',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Compara.'],
          columnas: ['', 'Dictadura', 'Democracia'],
          filas: [
            ['Cómo llega al poder', '', ''],
            ['Libertades', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['¿Qué pasó el 10 de octubre de 1982?'],
          rotulos: ['Pasó...'],
        },
      ],
      bitacora: 'Por qué es importante votar: ________',
    },
    clave: [
      'golpe de Estado, elecciones · restringidas, garantizadas',
      'se recuperó la democracia',
    ],
  },
  {
    id: 'cs6-memoria',
    tema: /memoria hist[oó]rica/i,
    titulo: 'La memoria histórica y los derechos conquistados',
    reto: '¿Los derechos que tenemos siempre existieron?',
    calentamiento: 'Preguntar a un abuelo qué derechos no tenía de niño.',
    explicacion:
      'Muchos derechos que hoy tenemos se conquistaron con luchas: el voto universal y la tierra (1952-1953), la democracia (1982), el reconocimiento de territorios indígenas (1990), la igualdad de mujeres y hombres, los derechos de niñas y niños (Código Niña, Niño y Adolescente) y la Constitución de 2009. La memoria histórica es recordar esas luchas para no perder lo conquistado.',
    ejercicios: [
      'Relacionar derechos con la lucha que los consiguió (7 min).',
      'Entrevistar a un compañero sobre la historia de su familia (7 min).',
      'Hacer una línea de tiempo de derechos (6 min).',
    ],
    juego: '«Museo de la memoria»: cada grupo arma una vitrina con un derecho y su historia.',
    evaluacion: {
      hacer1: { que: 'Relaciona derechos con luchas históricas', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Elabora una línea de tiempo', medicion: 'niveles' },
      ser: { que: 'Defiende los derechos de todos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Derechos conquistados',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Derecho', 'Año', 'Quiénes lucharon'],
          filas: [
            ['Voto universal', '', ''],
            ['Democracia', '', ''],
            ['Territorio indígena', '', ''],
          ],
        },
      ],
      bitacora: 'Un derecho que mis abuelos no tenían: ________',
    },
    clave: [
      '1952, mineros y campesinos · 1982, la sociedad y las mujeres mineras · 1990, pueblos de tierras bajas',
    ],
  },
  {
    id: 'cs6-democracia',
    tema: /democracia representativa|formas de democracia/i,
    titulo: 'Las formas de democracia en Bolivia',
    reto: '¿Votar es la única forma de participar?',
    calentamiento: 'Recordar cómo se eligió al presidente del curso.',
    explicacion:
      'La Constitución (Art. 11) reconoce tres formas de democracia. Representativa: elegimos autoridades con el voto. Participativa o directa: referéndum, iniciativa ciudadana, revocatoria de mandato, cabildo, asamblea y consulta previa. Comunitaria: los pueblos eligen autoridades según sus normas y procedimientos propios, por ejemplo por turno o por consenso.',
    ejercicios: [
      'Clasificar ejemplos en las tres formas (7 min).',
      'Explicar el referéndum y el cabildo (6 min).',
      'Describir cómo se eligen autoridades en una comunidad (7 min).',
    ],
    juego:
      '«Tres elecciones»: el curso decide algo por voto, por consenso en asamblea y por referéndum.',
    evaluacion: {
      hacer1: { que: 'Distingue las tres formas de democracia', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Da ejemplos de participación', medicion: 'conteo', meta: 3 },
      ser: { que: 'Participa en las decisiones del curso', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Tres democracias',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Clasifica.'],
          columnas: ['Ejemplo', 'Forma de democracia'],
          filas: [
            ['Elección de presidente', ''],
            ['Referéndum', ''],
            ['Autoridad del ayllu por turno', ''],
            ['Cabildo', ''],
          ],
        },
      ],
      bitacora: 'Cómo se eligen las autoridades de mi barrio o comunidad: ________',
    },
    clave: ['representativa · participativa · comunitaria · participativa'],
  },
  {
    id: 'cs6-convivencia-instituciones',
    tema: /convivencia democr[aá]tica|en las instituciones/i,
    titulo: 'La convivencia democrática en las instituciones',
    reto: '¿Cómo sería la escuela sin acuerdos?',
    calentamiento: 'Leer el reglamento del curso o de la unidad educativa.',
    explicacion:
      'En una institución (escuela, junta vecinal, sindicato) la convivencia democrática se basa en valores: libertad, diálogo, inclusión, participación, igualdad y respeto. Se toman decisiones escuchando a todos, se respetan los acuerdos y los conflictos se resuelven conversando. El gobierno estudiantil y la junta escolar son ejemplos de participación.',
    ejercicios: [
      'Relacionar cada valor con una situación de la escuela (7 min).',
      'Resolver un conflicto con diálogo (7 min).',
      'Redactar acuerdos de convivencia (6 min).',
    ],
    juego:
      '«El consejo del curso»: el curso trata un problema real en asamblea con turnos de palabra.',
    evaluacion: {
      hacer1: { que: 'Relaciona valores con situaciones', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Propone acuerdos de convivencia', medicion: 'conteo', meta: 3 },
      ser: { que: 'Dialoga y respeta los acuerdos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Convivimos en democracia',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe un ejemplo en la escuela.'],
          columnas: ['Valor', 'Ejemplo'],
          filas: [
            ['Diálogo', ''],
            ['Inclusión', ''],
            ['Participación', ''],
            ['Igualdad', ''],
          ],
        },
        { tipo: 'lineas', instrucciones: ['Un acuerdo para el curso.'], rotulos: ['Acuerdo:'] },
      ],
      bitacora: 'Una institución de mi comunidad: ________',
    },
    clave: [
      'conversar para resolver conflictos · que todos jueguen · votar en el gobierno estudiantil · mismas reglas para todos',
      'Un acuerdo claro.',
    ],
  },
  {
    id: 'cs6-politica-servicio',
    tema: /pol[ií]tica como servicio/i,
    titulo: 'La política como servicio al pueblo',
    reto: '¿Para qué elegimos autoridades?',
    calentamiento: 'Hacer una lista de cualidades de una buena autoridad.',
    explicacion:
      'La política es la actividad de organizar la vida en común y decidir sobre lo que es de todos. Una autoridad recibe el poder del pueblo para servir, no para servirse: debe ser honesta, rendir cuentas, escuchar y cumplir la ley. En las comunidades andinas el cargo es un servicio por turno a la comunidad. La ciudadanía controla a sus autoridades (control social).',
    ejercicios: [
      'Listar cualidades de una autoridad (6 min).',
      'Distinguir «servir» y «servirse» con casos (7 min).',
      'Explicar qué es rendir cuentas (7 min).',
    ],
    juego:
      '«Candidatos del curso»: los grupos presentan una propuesta de servicio y el curso pregunta cómo la cumplirán.',
    evaluacion: {
      hacer1: { que: 'Explica la política como servicio', medicion: 'niveles' },
      hacer2: { que: 'Distingue servir y servirse', medicion: 'conteo', meta: 4 },
      ser: { que: 'Actúa con honestidad en sus cargos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Servir al pueblo',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['¿Sirve o se sirve?'],
          columnas: ['Caso', 'Sirve / Se sirve'],
          filas: [
            ['Rinde cuentas de los gastos', ''],
            ['Contrata a sus parientes', ''],
            ['Escucha a los vecinos', ''],
            ['Usa el auto público para paseos', ''],
          ],
        },
      ],
      bitacora: 'Una autoridad que sirve a mi comunidad: ________',
    },
    clave: ['sirve · se sirve · sirve · se sirve'],
  },
  {
    id: 'cs6-agua',
    tema: /agua/i,
    titulo: 'El derecho universal al agua',
    reto: '¿Cuántos litros de agua usas en un día?',
    calentamiento: 'Calcular el agua de un día: beber, cocinar, lavarse.',
    explicacion:
      'La Constitución reconoce el agua como derecho fundamental para la vida (Art. 16 y 20) y dice que no puede ser privatizada ni concesionada (Art. 373). En el año 2000, en la «Guerra del Agua» de Cochabamba, la población rechazó la privatización del servicio. En 2010 la ONU reconoció el agua potable como derecho humano a propuesta de Bolivia. Cuidarla es responsabilidad de todos.',
    ejercicios: [
      'Calcular el consumo diario de agua (7 min).',
      'Leer los artículos de la Constitución sobre el agua (6 min).',
      'Proponer acciones para ahorrar agua (7 min).',
    ],
    juego:
      '«La gota viajera»: los grupos pasan un vaso de agua sin derramarla y discuten su valor.',
    evaluacion: {
      hacer1: { que: 'Explica el agua como derecho', medicion: 'niveles' },
      hacer2: { que: 'Propone acciones para ahorrar agua', medicion: 'conteo', meta: 3 },
      ser: { que: 'Usa el agua con responsabilidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El agua es un derecho',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Calcula.'],
          columnas: ['Uso', 'Litros por día'],
          filas: [
            ['Beber', ''],
            ['Cocinar', ''],
            ['Lavarme', ''],
            ['Total', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Tres formas de ahorrar agua.'],
          rotulos: ['1.', '2.', '3.'],
        },
      ],
      bitacora: 'De dónde llega el agua a mi casa: ________',
    },
    clave: [
      'Valores reales del estudiante; el total es la suma.',
      'Por ejemplo: cerrar el grifo, reusar agua, arreglar fugas',
    ],
  },
  {
    id: 'cs6-modelo-economico',
    tema: /modelo econ[oó]mico/i,
    titulo: 'La economía plural y la redistribución',
    reto: '¿Qué es un bono y quién lo paga?',
    calentamiento: 'Preguntar qué bonos conocen en su familia.',
    explicacion:
      'La Constitución (Art. 306) reconoce una economía plural con cuatro formas: comunitaria, estatal, privada y social cooperativa. El Estado recibe ingresos (impuestos, empresas públicas, hidrocarburos) y parte de ellos se redistribuye en servicios y transferencias como el Bono Juancito Pinto, la Renta Dignidad y el Bono Juana Azurduy. Redistribuir significa repartir parte de los ingresos para reducir la desigualdad.',
    ejercicios: [
      'Clasificar ejemplos en las cuatro formas de economía (7 min).',
      'Relacionar bonos con quién los recibe (6 min).',
      'Explicar de dónde salen los recursos (7 min).',
    ],
    juego:
      '«La caja común»: los grupos aportan fichas a una caja y deciden cómo repartirlas de forma justa.',
    evaluacion: {
      hacer1: { que: 'Distingue las formas de economía', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Explica qué es redistribuir', medicion: 'niveles' },
      ser: { que: 'Comparte de forma justa', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Economía plural',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Clasifica.'],
          columnas: ['Ejemplo', 'Forma de economía'],
          filas: [
            ['Empresa estatal', ''],
            ['Tienda de barrio', ''],
            ['Cooperativa minera', ''],
            ['Trabajo comunal del ayllu', ''],
          ],
        },
        {
          tipo: 'tabla',
          instrucciones: ['¿Quién lo recibe?'],
          columnas: ['Bono', 'Lo recibe'],
          filas: [
            ['Juancito Pinto', ''],
            ['Renta Dignidad', ''],
            ['Juana Azurduy', ''],
          ],
        },
      ],
      bitacora: 'Un servicio público que usa mi familia: ________',
    },
    clave: [
      'estatal · privada · social cooperativa · comunitaria',
      'estudiantes · personas mayores · madres y bebés',
    ],
  },
  {
    id: 'cs6-pilares',
    tema: /pilares del desarrollo/i,
    titulo: 'Los pilares de la Agenda Patriótica',
    reto: '¿Qué metas tiene el país para su desarrollo?',
    calentamiento: 'Escribir tres cosas que su comunidad necesita para vivir mejor.',
    explicacion:
      'La Agenda Patriótica 2025 (Ley 650 de 2015) es un plan de largo plazo con 13 pilares, entre ellos: erradicar la pobreza extrema, universalizar los servicios básicos, salud, educación y deporte, soberanía científica y tecnológica, soberanía alimentaria, cuidado de la Madre Tierra y soberanía sobre los recursos naturales. Cada pilar tiene metas que se pueden medir y revisar.',
    ejercicios: [
      'Leer los pilares y explicarlos con palabras propias (7 min).',
      'Relacionar necesidades de la comunidad con pilares (7 min).',
      'Proponer una meta para la escuela (6 min).',
    ],
    juego:
      '«El puente de pilares»: cada grupo construye un pilar de cartón con una meta y forman un puente.',
    evaluacion: {
      hacer1: { que: 'Explica pilares del desarrollo', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Relaciona pilares con su comunidad', medicion: 'niveles' },
      ser: { que: 'Se compromete con su comunidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Pilares del desarrollo',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Relaciona.'],
          columnas: ['Necesidad de mi comunidad', 'Pilar'],
          filas: [
            ['Agua potable', ''],
            ['Escuela con internet', ''],
            ['Producir alimentos', ''],
          ],
        },
        { tipo: 'lineas', instrucciones: ['Una meta para mi escuela.'], rotulos: ['Meta:'] },
      ],
      bitacora: 'El pilar más importante para mi comunidad: ________',
    },
    clave: [
      'servicios básicos · educación y soberanía tecnológica · soberanía alimentaria',
      'Una meta medible.',
    ],
  },
  {
    id: 'cs6-tributaria',
    tema: /cultura tributaria/i,
    titulo: 'La cultura tributaria y el bien común',
    reto: '¿Quién paga la escuela, el hospital y la carretera?',
    calentamiento: 'Mostrar una factura y buscar el monto del impuesto.',
    explicacion:
      'Los impuestos son aportes que las personas y empresas pagan al Estado para financiar lo que es de todos: escuelas, hospitales, caminos, seguridad. Pedir factura ayuda a que el impuesto llegue al Estado. La cultura tributaria es cumplir con esos aportes y controlar que se usen bien. Es parte de ser buen ciudadano.',
    ejercicios: [
      'Leer una factura e identificar sus datos (7 min).',
      'Relacionar impuestos con servicios públicos (6 min).',
      'Explicar por qué pedir factura (7 min).',
    ],
    juego:
      '«La ciudad de los impuestos»: los grupos aportan fichas y construyen con ellas una escuela y un hospital de papel.',
    evaluacion: {
      hacer1: { que: 'Explica para qué sirven los impuestos', medicion: 'niveles' },
      hacer2: { que: 'Identifica datos de una factura', medicion: 'conteo', meta: 4 },
      ser: { que: 'Cumple sus deberes ciudadanos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Impuestos para todos',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Busca en la factura.'],
          rotulos: ['NIT del vendedor:', 'Fecha:', 'Monto total:', '¿Por qué se pide factura?'],
        },
      ],
      bitacora: 'Un servicio público pagado con impuestos que uso: ________',
    },
    clave: [
      'El dato de la factura real.',
      'para que el impuesto llegue al Estado y financie servicios',
    ],
  },
  {
    id: 'cs6-presupuesto',
    tema: /presupuesto/i,
    titulo: 'El presupuesto y la economía de la comunidad',
    reto: '¿Cómo decide tu familia en qué gastar?',
    calentamiento: 'Hacer la lista de gastos de una semana de una familia imaginaria.',
    explicacion:
      'Un presupuesto compara ingresos (lo que entra) y gastos (lo que sale) para planificar. Las familias, las juntas vecinales y los municipios tienen presupuesto. En el municipio, el Plan Operativo Anual (POA) se elabora con participación de los vecinos, que proponen obras. Si los gastos superan los ingresos hay déficit; si sobra, se puede ahorrar.',
    ejercicios: [
      'Armar un presupuesto familiar (8 min).',
      'Calcular superávit o déficit (6 min).',
      'Proponer una obra para el POA del barrio (6 min).',
    ],
    juego:
      '«La feria del presupuesto»: cada grupo tiene Bs 100 de papel para organizar una fiesta del curso.',
    evaluacion: {
      hacer1: { que: 'Elabora un presupuesto sencillo', medicion: 'niveles' },
      hacer2: { que: 'Calcula superávit o déficit', medicion: 'conteo', meta: 3 },
      ser: { que: 'Usa el dinero con responsabilidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi presupuesto',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa el presupuesto.'],
          columnas: ['Concepto', 'Bs'],
          filas: [
            ['Ingresos', '500'],
            ['Comida', '250'],
            ['Pasajes', '80'],
            ['Útiles', '70'],
            ['Sobra o falta', ''],
          ],
        },
      ],
      bitacora: 'Una obra que propondría para mi barrio: ________',
    },
    clave: ['sobran Bs 100 (superávit)'],
  },
  {
    id: 'cs6-violencia',
    tema: /tipos de violencia/i,
    titulo: 'Los tipos de violencia, sus causas y consecuencias',
    reto: '¿La violencia es solo pegar?',
    calentamiento: 'Clasificar situaciones en «me hace daño» o «no me hace daño».',
    explicacion:
      'La violencia es cualquier acción que daña a otra persona. Puede ser física (golpes), psicológica (insultos, amenazas, humillaciones), sexual, económica (quitar o controlar el dinero) o digital (acoso en redes). Sus causas pueden ser el machismo, la falta de diálogo o patrones aprendidos. Sus consecuencias: miedo, baja autoestima, heridas. Hay que pedir ayuda: Defensoría de la Niñez, línea 156.',
    ejercicios: [
      'Clasificar situaciones por tipo de violencia (7 min).',
      'Relacionar causas y consecuencias (7 min).',
      'Identificar a quién pedir ayuda (6 min).',
    ],
    juego:
      '«Semáforo»: el maestro lee situaciones y el curso levanta rojo (violencia), amarillo (cuidado) o verde (buen trato).',
    evaluacion: {
      hacer1: { que: 'Distingue tipos de violencia', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Sabe a quién pedir ayuda', medicion: 'cotejo' },
      ser: { que: 'Trata a los demás con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Alto a la violencia',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Clasifica.'],
          columnas: ['Situación', 'Tipo de violencia'],
          filas: [
            ['Un empujón', ''],
            ['Insultos', ''],
            ['Burlas por WhatsApp', ''],
            ['Quitar el dinero del recreo', ''],
          ],
        },
        { tipo: 'lineas', instrucciones: ['¿A quién pido ayuda?'], rotulos: ['Persona o lugar:'] },
      ],
      bitacora: 'Algo que haré para el buen trato: ________',
    },
    clave: [
      'física · psicológica · digital · económica',
      'Defensoría de la Niñez, maestro o familiar de confianza',
    ],
  },
  {
    id: 'cs6-bullying',
    tema: /bullying|bullyng/i,
    titulo: 'Prevenir el bullying',
    reto: '¿Qué harías si ves que siempre molestan al mismo compañero?',
    calentamiento: 'Leer un caso corto de acoso escolar.',
    explicacion:
      'El bullying o acoso escolar es cuando un estudiante es molestado, humillado o excluido de forma repetida por otros, con abuso de poder. Hay tres actores: quien agrede, quien es agredido y quienes miran. Para prevenirlo: no reír ni compartir burlas, apoyar a la víctima, avisar a un adulto y acordar normas de buen trato en la escuela, la familia y la comunidad.',
    ejercicios: [
      'Identificar los tres actores en un caso (6 min).',
      'Proponer qué hacer si eres testigo (7 min).',
      'Hacer un acuerdo antibullying del curso (7 min).',
    ],
    juego:
      '«Cambia el final»: los grupos dramatizan un caso de bullying y lo terminan con una buena acción.',
    evaluacion: {
      hacer1: { que: 'Reconoce situaciones de bullying', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Propone acciones de prevención', medicion: 'conteo', meta: 3 },
      ser: { que: 'Defiende a quien es molestado', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Sin bullying',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Responde.'],
          rotulos: ['¿Qué es el bullying?', '¿Qué hago si lo veo?', '¿A quién aviso?'],
        },
        { tipo: 'lineas', instrucciones: ['Nuestro acuerdo antibullying.'], rotulos: ['Acuerdo:'] },
      ],
      bitacora: 'Una persona a la que puedo apoyar: ________',
    },
    clave: [
      'molestar a alguien repetidamente · apoyarlo y no reírme · a un maestro o familiar',
      'Un acuerdo claro.',
    ],
  },
  {
    id: 'cs6-seguridad-vial',
    tema: /seguridad vial/i,
    titulo: 'La seguridad vial y la prevención de accidentes',
    reto: '¿Por qué hay tantos accidentes de tránsito?',
    calentamiento: 'Mostrar señales de tránsito y adivinar su significado.',
    explicacion:
      'La seguridad vial son las normas y conductas para evitar accidentes en calles y carreteras. Las causas más comunes son exceso de velocidad, conducir tras beber alcohol, distraerse con el celular y no respetar señales. Como peatones: cruzar por la cebra, mirar a ambos lados y respetar el semáforo; en vehículo: usar cinturón y casco en moto.',
    ejercicios: [
      'Reconocer señales de tránsito (6 min).',
      'Leer estadísticas de accidentes y sacar conclusiones (7 min).',
      'Hacer un mapa de riesgos del camino a la escuela (7 min).',
    ],
    juego:
      '«Calle segura»: en el patio se arma un cruce con cebra y semáforo y los niños practican.',
    evaluacion: {
      hacer1: { que: 'Reconoce señales de tránsito', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Explica causas y prevención de accidentes', medicion: 'conteo', meta: 3 },
      ser: { que: 'Cumple las normas de tránsito', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Camino seguro',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe cómo prevenir.'],
          columnas: ['Causa', 'Cómo prevenir'],
          filas: [
            ['Exceso de velocidad', ''],
            ['Celular al conducir', ''],
            ['Cruzar sin mirar', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Un peligro en mi camino a la escuela.'],
          rotulos: ['Peligro:'],
        },
      ],
      bitacora: 'Una regla de tránsito que cumplo: ________',
    },
    clave: [
      'respetar límites · no usar el celular · cruzar por la cebra mirando a ambos lados',
      'Un peligro real.',
    ],
  },
]

export const GUIAS_CIENCIAS_SOCIALES = { 1: S1, 2: S2, 3: S3, 4: S4, 5: S5, 6: S6 }

export const FAMILIA_CIENCIAS_SOCIALES = {
  id: 'ciencias-sociales',
  nombre: 'Ciencias Sociales',
  area: /ciencias sociales/i,
  grados: [1, 2, 3, 4, 5, 6],
  // `grado` lo pasa familiaDeTema (index.js); sin él, vale cualquier grado.
  temas: {
    test: (tema, grado) =>
      (GUIAS_CIENCIAS_SOCIALES[grado] ?? Object.values(GUIAS_CIENCIAS_SOCIALES).flat()).some((g) =>
        g.tema.test(tema),
      ),
  },
  molde: MOLDES.sociales,
  deporte: false,
  lugar: 'aula',
  rotulos: { calentamiento: 'Pregunta disparadora', planB: 'Si falta tiempo' },
}
