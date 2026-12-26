/**
 * Bancos de preguntas de Ciencias Sociales 1.°, 2.° y 3.° de Primaria.
 *
 * Mismas reglas que cienciasSociales4a6.js. En estos años muchos contenidos
 * son de la propia comunidad («cómo era antes el lugar donde vivo», la
 * fundación del municipio, sus personajes): ésos no tienen respuesta única
 * para todo el país, así que no traen preguntas y el maestro escribe las
 * suyas. En 1.° y 2.° las preguntas son cortas y con tres alternativas,
 * para leerlas en voz alta.
 */

export const CIENCIAS_SOCIALES_1 = [
  {
    id: 'familia',
    nombre: 'La familia y sus roles compartidos',
    fuertes: [/integrantes de la familia/],
    preguntas: [
      { p: 'La mamá de mi mamá es mi:', o: ['Abuela', 'Tía', 'Hermana'], r: 'Abuela' },
      { p: 'El hermano de mi papá es mi:', o: ['Tío', 'Abuelo', 'Primo'], r: 'Tío' },
      {
        p: 'Las tareas de la casa las deben hacer:',
        o: ['Todos, hombres y mujeres', 'Sólo la mamá', 'Sólo los niños'],
        r: 'Todos, hombres y mujeres',
      },
      { p: 'El hijo de mi tío es mi:', o: ['Primo', 'Hermano', 'Abuelo'], r: 'Primo' },
      {
        p: 'En la familia nos ayudamos y nos:',
        o: ['Respetamos', 'Gritamos', 'Peleamos'],
        r: 'Respetamos',
      },
      {
        p: 'Un trabajo que puede hacer papá o mamá es:',
        o: ['Cocinar', 'Sólo mirar', 'Nada'],
        r: 'Cocinar',
      },
    ],
  },
  {
    id: 'comunidad',
    nombre: 'La comunidad y sus paisajes',
    fuertes: [/la comunidad como/, /espacio geografico/],
    preguntas: [
      {
        p: 'Las personas que viven cerca de mi casa son mis:',
        o: ['Vecinos', 'Abuelos', 'Profesores'],
        r: 'Vecinos',
      },
      {
        p: 'En la comunidad todos somos:',
        o: ['Importantes', 'Iguales en todo', 'Menos que otros'],
        r: 'Importantes',
      },
      {
        p: 'Un paisaje con casas, calles y autos es:',
        o: ['Urbano', 'Rural', 'Del mar'],
        r: 'Urbano',
      },
      {
        p: 'Un paisaje con chacras y animales es:',
        o: ['Rural', 'Urbano', 'De la luna'],
        r: 'Rural',
      },
      {
        p: 'Quererme como soy es:',
        o: ['Autoaceptación', 'Egoísmo', 'Tristeza'],
        r: 'Autoaceptación',
      },
      {
        p: 'Para cuidar mi barrio debo:',
        o: ['Botar la basura en su lugar', 'Rayar paredes', 'Romper plantas'],
        r: 'Botar la basura en su lugar',
      },
    ],
  },
  {
    id: 'servicios',
    nombre: 'Servicios básicos',
    fuertes: [/servicios basicos/],
    preguntas: [
      {
        p: 'Un servicio básico es:',
        o: ['El agua potable', 'Un juguete', 'Un dulce'],
        r: 'El agua potable',
      },
      {
        p: 'La luz eléctrica sirve para:',
        o: ['Iluminar la casa', 'Beber', 'Comer'],
        r: 'Iluminar la casa',
      },
      {
        p: 'El carro basurero sirve para:',
        o: ['Recoger la basura', 'Llevar pasajeros', 'Vender pan'],
        r: 'Recoger la basura',
      },
      {
        p: 'Para no gastar mucha luz debo:',
        o: ['Apagar los focos que no uso', 'Dejarlos prendidos', 'Romperlos'],
        r: 'Apagar los focos que no uso',
      },
      {
        p: 'Cuando estamos enfermos vamos al:',
        o: ['Centro de salud', 'Mercado', 'Parque'],
        r: 'Centro de salud',
      },
      {
        p: 'El alcantarillado se lleva:',
        o: ['El agua sucia', 'El agua limpia', 'La luz'],
        r: 'El agua sucia',
      },
    ],
  },
  {
    id: 'costumbres',
    nombre: 'Costumbres, tradiciones y expresiones culturales',
    fuertes: [/costumbres/, /expresiones simbolicas/],
    preguntas: [
      {
        p: 'En Todos Santos se recuerda a:',
        o: ['Los difuntos', 'Los cumpleaños', 'Los maestros'],
        r: 'Los difuntos',
      },
      {
        p: 'En la fiesta de Alasitas se compran:',
        o: ['Miniaturas', 'Autos de verdad', 'Casas grandes'],
        r: 'Miniaturas',
      },
      { p: 'El aguayo es un:', o: ['Tejido', 'Alimento', 'Instrumento'], r: 'Tejido' },
      { p: 'En el Carnaval jugamos con:', o: ['Agua', 'Nieve', 'Fuego'], r: 'Agua' },
      {
        p: 'Los dibujos de los tejidos andinos tienen:',
        o: ['Un significado', 'Ningún valor', 'Letras inglesas'],
        r: 'Un significado',
      },
      {
        p: 'Una costumbre es algo que:',
        o: ['Se hace siempre en la familia o la comunidad', 'Se hace una sola vez', 'Nadie hace'],
        r: 'Se hace siempre en la familia o la comunidad',
      },
    ],
  },
  {
    id: 'seguridad',
    nombre: 'Seguridad en la familia, la escuela y la comunidad',
    fuertes: [/seguridad/],
    preguntas: [
      {
        p: 'Si me pierdo, debo pedir ayuda a:',
        o: ['Un policía', 'Cualquier desconocido', 'Nadie'],
        r: 'Un policía',
      },
      {
        p: 'Para cruzar la calle debo:',
        o: ['Mirar a los dos lados', 'Correr sin mirar', 'Cerrar los ojos'],
        r: 'Mirar a los dos lados',
      },
      {
        p: 'Si un extraño me llama, debo:',
        o: ['No ir y avisar a un adulto', 'Ir con él', 'Darle mi nombre'],
        r: 'No ir y avisar a un adulto',
      },
      {
        p: 'Debo saber de memoria:',
        o: ['Mi nombre y el teléfono de mis papás', 'El precio del pan', 'Las placas de los autos'],
        r: 'Mi nombre y el teléfono de mis papás',
      },
      {
        p: 'Los fósforos y cuchillos:',
        o: ['No son juguetes', 'Son juguetes', 'Se llevan a la escuela'],
        r: 'No son juguetes',
      },
      { p: 'El número de la policía en Bolivia es el:', o: ['110', '119', '118'], r: '110' },
    ],
  },
  {
    id: 'derechos-deberes',
    nombre: 'Derechos y deberes de las niñas y los niños',
    fuertes: [/derechos/, /deberes/],
    preguntas: [
      {
        p: 'Tener un nombre y un carnet es mi derecho a la:',
        o: ['Identidad', 'Riqueza', 'Diversión sólo'],
        r: 'Identidad',
      },
      {
        p: 'Un deber en la escuela es:',
        o: ['Hacer mis tareas', 'Faltar a clases', 'Romper sillas'],
        r: 'Hacer mis tareas',
      },
      {
        p: 'Un deber en la casa es:',
        o: ['Ayudar a ordenar', 'Desordenar todo', 'Gritar'],
        r: 'Ayudar a ordenar',
      },
      {
        p: 'Decir lo que siento y pienso es mi derecho a la:',
        o: ['Expresión', 'Violencia', 'Pereza'],
        r: 'Expresión',
      },
      {
        p: 'Todos los niños tienen derecho a:',
        o: ['Estudiar', 'Trabajar de noche', 'No comer'],
        r: 'Estudiar',
      },
      { p: 'Respetar a los demás es un:', o: ['Deber', 'Castigo', 'Juego'], r: 'Deber' },
    ],
  },
  {
    id: 'fechas-simbolos',
    nombre: 'Fechas cívicas y símbolos',
    fuertes: [/fechas civicas/, /simbolos/],
    preguntas: [
      {
        p: 'Los colores de la bandera de Bolivia son:',
        o: ['Rojo, amarillo y verde', 'Azul y blanco', 'Negro y rojo'],
        r: 'Rojo, amarillo y verde',
      },
      {
        p: 'Bolivia celebra su independencia el:',
        o: ['6 de agosto', '25 de diciembre', '1 de enero'],
        r: '6 de agosto',
      },
      {
        p: 'La bandera de colores en cuadritos de los pueblos andinos es la:',
        o: ['Wiphala', 'Tricolor', 'Bandera del mar'],
        r: 'Wiphala',
      },
      {
        p: 'El Día de la Madre en Bolivia es el:',
        o: ['27 de mayo', '14 de febrero', '6 de agosto'],
        r: '27 de mayo',
      },
      {
        p: 'El Día del Niño en Bolivia es el:',
        o: ['12 de abril', '6 de agosto', '24 de diciembre'],
        r: '12 de abril',
      },
      {
        p: 'Al cantar el himno nacional debemos estar:',
        o: ['De pie y con respeto', 'Sentados comiendo', 'Jugando'],
        r: 'De pie y con respeto',
      },
    ],
  },
  {
    id: 'economia-transporte',
    nombre: 'Actividades económicas y medios de transporte',
    fuertes: [/actividades economicas/, /transporte/],
    preguntas: [
      {
        p: 'La persona que siembra la tierra es el:',
        o: ['Agricultor', 'Panadero', 'Chofer'],
        r: 'Agricultor',
      },
      {
        p: 'La persona que hace el pan es el:',
        o: ['Panadero', 'Médico', 'Carpintero'],
        r: 'Panadero',
      },
      { p: 'El avión es un transporte:', o: ['Aéreo', 'Terrestre', 'Fluvial'], r: 'Aéreo' },
      {
        p: 'La lancha que va por el río es un transporte:',
        o: ['Fluvial', 'Aéreo', 'Terrestre'],
        r: 'Fluvial',
      },
      { p: 'El tren va sobre:', o: ['Rieles', 'El agua', 'El aire'], r: 'Rieles' },
      {
        p: 'El teleférico de La Paz y El Alto va por:',
        o: ['El aire, colgado de cables', 'Debajo del agua', 'Sobre rieles en el suelo'],
        r: 'El aire, colgado de cables',
      },
    ],
  },
]

export const CIENCIAS_SOCIALES_2 = [
  {
    id: 'convivencia',
    nombre: 'Convivencia armoniosa y despatriarcalización',
    fuertes: [/despatriarcalizacion/, /vida armoniosa/, /normas sociales/],
    preguntas: [
      {
        p: 'Una norma de convivencia es:',
        o: ['Saludar y pedir por favor', 'Empujar en la fila', 'Gritar'],
        r: 'Saludar y pedir por favor',
      },
      {
        p: 'En la familia, lavar los platos lo pueden hacer:',
        o: ['Niños y niñas', 'Sólo las niñas', 'Nadie'],
        r: 'Niños y niñas',
      },
      {
        p: 'Si dos amigos pelean, lo mejor es:',
        o: ['Hablar y perdonarse', 'Pegarse', 'No hablarse nunca'],
        r: 'Hablar y perdonarse',
      },
      {
        p: 'Respetar el turno en la fila es una norma de:',
        o: ['Convivencia', 'Juego', 'Comida'],
        r: 'Convivencia',
      },
      {
        p: 'Decir que el fútbol es sólo para varones es:',
        o: ['Injusto', 'Correcto', 'Una ley'],
        r: 'Injusto',
      },
      {
        p: 'Vivir en armonía es vivir:',
        o: ['En paz y con respeto', 'Peleando', 'Solo y sin amigos'],
        r: 'En paz y con respeto',
      },
    ],
  },
  {
    id: 'transporte-vial',
    nombre: 'Medios de transporte y educación vial',
    fuertes: [/transporte/, /educacion vial/],
    preguntas: [
      { p: 'La luz roja del semáforo significa:', o: ['Pare', 'Siga', 'Corra'], r: 'Pare' },
      {
        p: 'La luz verde para el peatón significa:',
        o: ['Puede cruzar', 'Espere', 'Peligro'],
        r: 'Puede cruzar',
      },
      {
        p: 'El paso de cebra sirve para que:',
        o: ['Crucen los peatones', 'Estacionen los autos', 'Jueguen los niños'],
        r: 'Crucen los peatones',
      },
      {
        p: 'Una carretera une:',
        o: ['Pueblos y ciudades', 'Ríos y lagos', 'Casas por dentro'],
        r: 'Pueblos y ciudades',
      },
      {
        p: 'En el auto, el cinturón de seguridad sirve para:',
        o: ['Protegernos en un choque', 'Adornar', 'Sentarnos más cómodos sólo'],
        r: 'Protegernos en un choque',
      },
      {
        p: 'Un transporte público es el:',
        o: ['Micro', 'Triciclo de juguete', 'Patín'],
        r: 'Micro',
      },
    ],
  },
  {
    id: 'medios-comunicacion',
    nombre: 'Medios de comunicación',
    fuertes: [/medios de comunicacion/],
    preguntas: [
      { p: 'Un medio de comunicación es la:', o: ['Radio', 'Mesa', 'Silla'], r: 'Radio' },
      { p: 'En la televisión podemos ver:', o: ['Noticias', 'Sólo música', 'Nada'], r: 'Noticias' },
      { p: 'El periódico se:', o: ['Lee', 'Escucha sólo', 'Come'], r: 'Lee' },
      {
        p: 'Para hablar con alguien que está lejos usamos el:',
        o: ['Celular', 'Lápiz', 'Cuaderno'],
        r: 'Celular',
      },
      {
        p: 'La radio comunitaria sirve para:',
        o: ['Informar a la comunidad', 'Cocinar', 'Viajar'],
        r: 'Informar a la comunidad',
      },
      {
        p: 'Antes de creer una noticia de internet debemos:',
        o: ['Preguntar a un adulto si es verdad', 'Compartirla sin leer', 'Creerla siempre'],
        r: 'Preguntar a un adulto si es verdad',
      },
    ],
  },
  {
    id: 'municipio',
    nombre: 'Instituciones y organización del municipio',
    fuertes: [/instituciones/, /formas de organizacion/],
    preguntas: [
      {
        p: 'La autoridad del municipio es el:',
        o: ['Alcalde', 'Presidente', 'Director'],
        r: 'Alcalde',
      },
      {
        p: 'La institución que cuida nuestra seguridad es la:',
        o: ['Policía', 'Panadería', 'Feria'],
        r: 'Policía',
      },
      {
        p: 'La escuela es una institución de:',
        o: ['Educación', 'Salud', 'Comercio'],
        r: 'Educación',
      },
      { p: 'El hospital es una institución de:', o: ['Salud', 'Transporte', 'Música'], r: 'Salud' },
      {
        p: 'Los vecinos de un barrio se organizan en la:',
        o: ['Junta vecinal', 'Fiesta', 'Escuela de fútbol'],
        r: 'Junta vecinal',
      },
      {
        p: 'Los bomberos ayudan cuando hay:',
        o: ['Incendios', 'Fiestas', 'Clases'],
        r: 'Incendios',
      },
    ],
  },
  {
    id: 'fechas-simbolos',
    nombre: 'Fechas cívicas y símbolos patrios',
    fuertes: [/fechas civicas/, /simbolos patrios/],
    preguntas: [
      {
        p: 'Un símbolo patrio de Bolivia es:',
        o: ['La bandera tricolor', 'Un balón', 'Un celular'],
        r: 'La bandera tricolor',
      },
      { p: 'El escudo de Bolivia tiene al centro un:', o: ['Cerro', 'Barco', 'Avión'], r: 'Cerro' },
      {
        p: 'El ave que está en el escudo de Bolivia es el:',
        o: ['Cóndor', 'Loro', 'Pato'],
        r: 'Cóndor',
      },
      {
        p: 'La flor nacional de Bolivia es la kantuta y también el:',
        o: ['Patujú', 'Girasol', 'Clavel'],
        r: 'Patujú',
      },
      {
        p: 'El Día del Estado Plurinacional es el:',
        o: ['22 de enero', '6 de agosto', '12 de abril'],
        r: '22 de enero',
      },
      {
        p: 'Con el himno nacional cantamos a:',
        o: ['Bolivia', 'Un equipo de fútbol', 'Un cantante'],
        r: 'Bolivia',
      },
    ],
  },
  {
    id: 'culturas',
    nombre: 'Idiomas y música de nuestras culturas',
    fuertes: [/idiomas/],
    preguntas: [
      {
        p: 'Un idioma originario de Bolivia es el:',
        o: ['Quechua', 'Inglés', 'Francés'],
        r: 'Quechua',
      },
      {
        p: 'Otro idioma originario de Bolivia es el:',
        o: ['Aymara', 'Italiano', 'Alemán'],
        r: 'Aymara',
      },
      { p: 'El charango es un instrumento de:', o: ['Cuerda', 'Viento', 'Percusión'], r: 'Cuerda' },
      { p: 'La zampoña es un instrumento de:', o: ['Viento', 'Cuerda', 'Percusión'], r: 'Viento' },
      { p: 'El bombo es un instrumento de:', o: ['Percusión', 'Viento', 'Cuerda'], r: 'Percusión' },
      {
        p: 'Saber dos idiomas es:',
        o: ['Una riqueza', 'Una vergüenza', 'Un problema'],
        r: 'Una riqueza',
      },
    ],
  },
  {
    id: 'economia',
    nombre: 'Ferias, productos nacionales y trabajo comunitario',
    fuertes: [/intercambio comercial/, /productos nacionales/, /trabajo comunitario/],
    preguntas: [
      {
        p: 'En la feria las personas:',
        o: ['Compran y venden productos', 'Sólo duermen', 'Estudian'],
        r: 'Compran y venden productos',
      },
      {
        p: 'El trueque es cambiar un producto por:',
        o: ['Otro producto', 'Dinero', 'Nada'],
        r: 'Otro producto',
      },
      {
        p: 'Comprar productos hechos en Bolivia ayuda a:',
        o: ['Los productores bolivianos', 'Nadie', 'Otros países'],
        r: 'Los productores bolivianos',
      },
      {
        p: 'El ayni es:',
        o: ['Ayudar hoy y recibir ayuda después', 'Un juego', 'Una comida'],
        r: 'Ayudar hoy y recibir ayuda después',
      },
      {
        p: 'Cuando toda la comunidad trabaja junta en una obra se llama:',
        o: ['Faena', 'Feria', 'Fiesta'],
        r: 'Faena',
      },
      {
        p: 'Un producto nacional es la:',
        o: ['Quinua', 'Manzana importada', 'Gaseosa extranjera'],
        r: 'Quinua',
      },
    ],
  },
]

export const CIENCIAS_SOCIALES_3 = [
  {
    id: 'democracia-municipio',
    nombre: 'Democracia y Gobierno Autónomo Municipal',
    fuertes: [/democracia/, /gobierno autonomo municipal/],
    preguntas: [
      {
        p: 'La máxima autoridad ejecutiva del municipio es el:',
        o: ['Alcalde', 'Gobernador', 'Presidente'],
        r: 'Alcalde',
      },
      {
        p: 'El Concejo Municipal se encarga de:',
        o: ['Hacer leyes municipales y fiscalizar', 'Dar clases', 'Atender enfermos'],
        r: 'Hacer leyes municipales y fiscalizar',
      },
      {
        p: 'Al alcalde lo eligen:',
        o: ['Los vecinos con su voto', 'Los niños de la escuela', 'El presidente'],
        r: 'Los vecinos con su voto',
      },
      {
        p: 'Votar es una forma de ejercer la:',
        o: ['Democracia', 'Violencia', 'Pereza'],
        r: 'Democracia',
      },
      {
        p: 'Al departamento lo dirige el:',
        o: ['Gobernador', 'Alcalde', 'Director'],
        r: 'Gobernador',
      },
      {
        p: 'Elegir al presidente del curso votando es:',
        o: ['Democrático', 'Injusto', 'Prohibido'],
        r: 'Democrático',
      },
    ],
  },
  {
    id: 'produccion',
    nombre: 'Actividades productivas',
    fuertes: [/actividades productivas/],
    preguntas: [
      {
        p: 'Criar vacas, ovejas o llamas es:',
        o: ['Ganadería', 'Agricultura', 'Minería'],
        r: 'Ganadería',
      },
      {
        p: 'Sembrar y cosechar papa es:',
        o: ['Agricultura', 'Ganadería', 'Industria'],
        r: 'Agricultura',
      },
      {
        p: 'Una fábrica que hace galletas es una actividad:',
        o: ['Industrial', 'Ganadera', 'Agrícola'],
        r: 'Industrial',
      },
      { p: 'De la oveja y la llama se obtiene:', o: ['Lana', 'Madera', 'Estaño'], r: 'Lana' },
      {
        p: 'La quinua se cultiva sobre todo en:',
        o: ['El altiplano', 'La selva de Pando', 'El mar'],
        r: 'El altiplano',
      },
      {
        p: 'Transformar la leche en queso es una actividad de:',
        o: ['Transformación', 'Extracción', 'Transporte'],
        r: 'Transformación',
      },
    ],
  },
  {
    id: 'fechas-departamento',
    nombre: 'Fechas cívicas de los departamentos',
    fuertes: [/fechas civicas/],
    preguntas: [
      {
        p: 'Santa Cruz celebra su efeméride el:',
        o: ['24 de septiembre', '16 de julio', '10 de febrero', '15 de abril'],
        r: '24 de septiembre',
      },
      {
        p: 'La Paz celebra su efeméride el:',
        o: ['16 de julio', '14 de septiembre', '10 de noviembre', '25 de mayo'],
        r: '16 de julio',
      },
      {
        p: 'Cochabamba celebra su efeméride el:',
        o: ['14 de septiembre', '18 de noviembre', '16 de julio', '10 de febrero'],
        r: '14 de septiembre',
      },
      {
        p: 'Chuquisaca celebra su efeméride el:',
        o: ['25 de mayo', '15 de abril', '24 de septiembre', '10 de noviembre'],
        r: '25 de mayo',
      },
      {
        p: 'Oruro celebra su efeméride el:',
        o: ['10 de febrero', '16 de julio', '18 de noviembre', '14 de septiembre'],
        r: '10 de febrero',
      },
      {
        p: 'Tarija celebra su efeméride el:',
        o: ['15 de abril', '25 de mayo', '10 de noviembre', '24 de septiembre'],
        r: '15 de abril',
      },
    ],
  },
  {
    id: 'organizacion-dialogo',
    nombre: 'Organizaciones sociales, diálogo y consenso',
    fuertes: [/organizaciones sociales/, /dialogo, consenso/],
    preguntas: [
      {
        p: 'La junta vecinal es una organización de:',
        o: ['Vecinos de un barrio', 'Médicos', 'Futbolistas'],
        r: 'Vecinos de un barrio',
      },
      {
        p: 'Los padres de familia se organizan en la escuela en la:',
        o: ['Junta escolar', 'Alcaldía', 'Policía'],
        r: 'Junta escolar',
      },
      {
        p: 'Llegar a un acuerdo entre todos se llama:',
        o: ['Consenso', 'Pelea', 'Castigo'],
        r: 'Consenso',
      },
      {
        p: 'Para tomar una buena decisión en grupo hay que:',
        o: ['Escuchar todas las opiniones', 'Hacer lo que dice el más fuerte', 'No hablar'],
        r: 'Escuchar todas las opiniones',
      },
      {
        p: 'Un sindicato agrupa a:',
        o: ['Trabajadores', 'Animales', 'Árboles'],
        r: 'Trabajadores',
      },
      {
        p: 'Si no estamos de acuerdo, lo correcto es:',
        o: ['Dialogar con respeto', 'Insultar', 'Irse sin hablar'],
        r: 'Dialogar con respeto',
      },
    ],
  },
  {
    id: 'seguridad',
    nombre: 'Seguridad ciudadana y prevención de la trata',
    fuertes: [/seguridad ciudadana/, /trata/],
    preguntas: [
      {
        p: 'La trata de personas es:',
        o: ['Llevarse a alguien con engaños para explotarlo', 'Un juego', 'Un viaje de paseo'],
        r: 'Llevarse a alguien con engaños para explotarlo',
      },
      {
        p: 'Si un extraño me ofrece trabajo y dinero fácil, debo:',
        o: ['Avisar a mis papás o profesores', 'Aceptar', 'Ir sin contar'],
        r: 'Avisar a mis papás o profesores',
      },
      {
        p: 'No debo dar a desconocidos en internet:',
        o: ['Mi dirección ni mis fotos', 'Un saludo a mi abuela', 'Mis tareas'],
        r: 'Mi dirección ni mis fotos',
      },
      { p: 'El número de la policía es el:', o: ['110', '119', '118'], r: '110' },
      {
        p: 'Al volver de la escuela es más seguro ir:',
        o: ['Acompañado y por calles conocidas', 'Solo por lugares oscuros', 'Con un desconocido'],
        r: 'Acompañado y por calles conocidas',
      },
      {
        p: 'Si me siento en peligro, debo:',
        o: ['Pedir ayuda a un adulto de confianza', 'Quedarme callado', 'Esconderme solo'],
        r: 'Pedir ayuda a un adulto de confianza',
      },
    ],
  },
  {
    id: 'medios',
    nombre: 'Función social de los medios de comunicación',
    fuertes: [/medios de comunicacion/],
    preguntas: [
      {
        p: 'Una noticia veraz es la que:',
        o: ['Dice la verdad', 'Inventa cosas', 'Sólo hace reír'],
        r: 'Dice la verdad',
      },
      {
        p: 'Ser imparcial es:',
        o: ['No favorecer a ningún lado', 'Apoyar sólo a uno', 'Mentir'],
        r: 'No favorecer a ningún lado',
      },
      {
        p: 'Una noticia inventada que circula por internet es una:',
        o: ['Noticia falsa', 'Noticia veraz', 'Entrevista'],
        r: 'Noticia falsa',
      },
      {
        p: 'Los medios de comunicación sirven para:',
        o: ['Informar a la población', 'Cobrar impuestos', 'Hacer leyes'],
        r: 'Informar a la población',
      },
      {
        p: 'Antes de compartir una noticia, conviene:',
        o: ['Ver si viene de una fuente seria', 'Compartirla rápido', 'Cambiarla'],
        r: 'Ver si viene de una fuente seria',
      },
      {
        p: 'Un medio de comunicación escrito es el:',
        o: ['Periódico', 'Radio', 'Televisor'],
        r: 'Periódico',
      },
    ],
  },
  {
    id: 'geografia',
    nombre: 'Ubicación, geografía y división política',
    fuertes: [/ubicacion geografica/, /geografia, fauna/, /division politica/],
    preguntas: [
      {
        p: 'Bolivia está dividida en:',
        o: ['9 departamentos', '5 departamentos', '12 departamentos', '20 departamentos'],
        r: '9 departamentos',
      },
      {
        p: 'Los departamentos se dividen en:',
        o: ['Provincias', 'Países', 'Continentes', 'Mares'],
        r: 'Provincias',
      },
      {
        p: 'La capital del departamento de Beni es:',
        o: ['Trinidad', 'Cobija', 'Sucre', 'Oruro'],
        r: 'Trinidad',
      },
      {
        p: 'La capital del departamento de Chuquisaca es:',
        o: ['Sucre', 'Potosí', 'Tarija', 'La Paz'],
        r: 'Sucre',
      },
      {
        p: 'Un departamento de los llanos es:',
        o: ['Beni', 'Oruro', 'Potosí', 'La Paz'],
        r: 'Beni',
      },
      {
        p: 'Un departamento del altiplano es:',
        o: ['Oruro', 'Pando', 'Beni', 'Santa Cruz'],
        r: 'Oruro',
      },
    ],
  },
  {
    id: 'recursos',
    nombre: 'Recursos naturales',
    fuertes: [/recursos naturales/],
    preguntas: [
      {
        p: 'Según la Constitución, los recursos naturales son del:',
        o: ['Pueblo boliviano', 'Extranjero', 'Más rico'],
        r: 'Pueblo boliviano',
      },
      { p: 'Un recurso natural de Bolivia es el:', o: ['Gas', 'Plástico', 'Celular'], r: 'Gas' },
      {
        p: 'El litio de Bolivia está sobre todo en el salar de:',
        o: ['Uyuni', 'Coipasa', 'Chiguana'],
        r: 'Uyuni',
      },
      {
        p: 'Un recurso natural renovable es:',
        o: ['El agua bien cuidada', 'El petróleo', 'El estaño'],
        r: 'El agua bien cuidada',
      },
      { p: 'De los bosques se obtiene:', o: ['Madera', 'Estaño', 'Sal'], r: 'Madera' },
      {
        p: 'Usar los recursos sin agotarlos es usarlos de forma:',
        o: ['Responsable', 'Rápida', 'Egoísta'],
        r: 'Responsable',
      },
    ],
  },
  {
    id: 'naciones',
    nombre: 'Naciones y pueblos originarios y la Madre Tierra',
    fuertes: [/naciones y pueblos/],
    preguntas: [
      {
        p: 'Los pueblos originarios agradecen a la Madre Tierra con la:',
        o: ["Ch'alla", 'Comida rápida', 'Basura'],
        r: "Ch'alla",
      },
      {
        p: 'En aymara y quechua, a la Madre Tierra se la llama:',
        o: ['Pachamama', 'Inti', 'Mama Quilla'],
        r: 'Pachamama',
      },
      {
        p: 'Un pueblo originario de los llanos es el:',
        o: ['Guaraní', 'Aymara', 'Quechua'],
        r: 'Guaraní',
      },
      {
        p: 'Los pueblos originarios usan la tierra:',
        o: ['Cuidándola para las próximas generaciones', 'Hasta agotarla', 'Sin sembrar'],
        r: 'Cuidándola para las próximas generaciones',
      },
      {
        p: 'Las terrazas de cultivo de los Andes sirven para:',
        o: ['Sembrar en las laderas sin perder el suelo', 'Jugar', 'Construir casas'],
        r: 'Sembrar en las laderas sin perder el suelo',
      },
      {
        p: 'Un pueblo originario de las tierras altas es el:',
        o: ['Aymara', 'Mojeño', 'Chiquitano'],
        r: 'Aymara',
      },
    ],
  },
]
