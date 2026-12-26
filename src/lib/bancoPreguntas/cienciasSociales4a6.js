/**
 * Bancos de preguntas de Ciencias Sociales 4.°, 5.° y 6.° de Primaria, por tema.
 *
 * Mismas reglas que matematica4.js. Los temas siguen los contenidos de los
 * Planes y Programas de Primaria (RM 1040/2022). Se pregunta por hechos,
 * fechas, lugares y derechos que los textos escolares tratan igual; lo que
 * pide opinión o valoración (la política, el modelo económico) se deja al
 * debate y al Hacer, porque una prueba de alternativas no debe poner una
 * opinión como «la respuesta correcta».
 */

export const CIENCIAS_SOCIALES_4 = [
  {
    id: 'gobierno-departamental',
    nombre: 'Gobierno Autónomo Departamental',
    fuertes: [/gobierno autonomo departamental/, /gobernacion/, /asamblea departamental/],
    preguntas: [
      { p: '¿Cuántos departamentos tiene Bolivia?', o: ['7', '8', '9', '10'], r: '9' },
      {
        p: 'La máxima autoridad ejecutiva del departamento es el:',
        o: ['Gobernador', 'Alcalde', 'Presidente', 'Director'],
        r: 'Gobernador',
      },
      {
        p: 'La Asamblea Departamental se encarga de:',
        o: [
          'Hacer las leyes del departamento',
          'Dar clases',
          'Atender hospitales',
          'Cobrar pasajes',
        ],
        r: 'Hacer las leyes del departamento',
      },
      {
        p: 'Al gobernador lo elige:',
        o: ['El voto del pueblo del departamento', 'El alcalde', 'Los maestros', 'Un sorteo'],
        r: 'El voto del pueblo del departamento',
      },
      {
        p: 'La capital del departamento de Santa Cruz es:',
        o: ['Santa Cruz de la Sierra', 'Montero', 'Trinidad', 'Cobija'],
        r: 'Santa Cruz de la Sierra',
      },
      {
        p: 'La capital del departamento de Pando es:',
        o: ['Cobija', 'Riberalta', 'Trinidad', 'Tarija'],
        r: 'Cobija',
      },
    ],
  },
  {
    id: 'turismo',
    nombre: 'Centros turísticos del departamento',
    fuertes: [/turistic/, /turismo/],
    preguntas: [
      {
        p: 'El salar más grande del mundo está en:',
        o: ['Uyuni, Potosí', 'Tarija', 'Pando', 'Beni'],
        r: 'Uyuni, Potosí',
      },
      {
        p: 'Las ruinas de Tiwanaku están en el departamento de:',
        o: ['La Paz', 'Oruro', 'Santa Cruz', 'Chuquisaca'],
        r: 'La Paz',
      },
      {
        p: 'El Cerro Rico es famoso en:',
        o: ['Potosí', 'Cochabamba', 'Beni', 'Tarija'],
        r: 'Potosí',
      },
      {
        p: "Las huellas de dinosaurios de Cal Orck'o están en:",
        o: ['Sucre', 'Cobija', 'Oruro', 'El Alto'],
        r: 'Sucre',
      },
      {
        p: 'El Cristo de la Concordia está en:',
        o: ['Cochabamba', 'Potosí', 'Trinidad', 'Cobija'],
        r: 'Cochabamba',
      },
      {
        p: 'Cuidar un lugar turístico significa:',
        o: ['No dejar basura ni dañarlo', 'Rayar las paredes', 'Llevarse piedras', 'Hacer fogatas'],
        r: 'No dejar basura ni dañarlo',
      },
    ],
  },
  {
    id: 'derechos-ninez',
    nombre: 'Derecho a una vida libre de violencia y prevención de la trata',
    fuertes: [
      /vida libre de violencia/,
      /derechos? de la nina y el nino/,
      /trata de personas/,
      /seguridad de las ninas/,
    ],
    preguntas: [
      {
        p: 'Todo niño y niña tiene derecho a:',
        o: ['Vivir sin violencia', 'Trabajar en minas', 'No estudiar', 'Ser castigado con golpes'],
        r: 'Vivir sin violencia',
      },
      {
        p: 'Si sufres violencia, puedes pedir ayuda en:',
        o: ['La Defensoría de la Niñez y Adolescencia', 'Una discoteca', 'Un banco', 'Nadie'],
        r: 'La Defensoría de la Niñez y Adolescencia',
      },
      {
        p: 'Si un desconocido en internet te ofrece trabajo o regalos y pide verte, debes:',
        o: [
          'Contarlo a un adulto de confianza',
          'Ir solo',
          'Darle tu dirección',
          'Guardar el secreto',
        ],
        r: 'Contarlo a un adulto de confianza',
      },
      {
        p: 'La trata de personas es:',
        o: [
          'Captar a alguien con engaños para explotarlo',
          'Un juego',
          'Un trabajo legal',
          'Una fiesta',
        ],
        r: 'Captar a alguien con engaños para explotarlo',
      },
      {
        p: 'En las redes sociales no debes compartir:',
        o: [
          'Tu dirección y tus fotos con desconocidos',
          'Un saludo a tu abuela',
          'Una tarea',
          'Nada nunca',
        ],
        r: 'Tu dirección y tus fotos con desconocidos',
      },
      {
        p: 'El buen trato en la familia es:',
        o: ['Respetarse y hablar sin gritos ni golpes', 'Gritar', 'Pegar', 'Ignorarse'],
        r: 'Respetarse y hablar sin gritos ni golpes',
      },
    ],
  },
  {
    id: 'madre-tierra-economia',
    nombre: 'Derechos de la Madre Tierra, actividades económicas y recursos naturales',
    fuertes: [/madre tierra/, /actividades economicas/, /recursos naturales/],
    preguntas: [
      {
        p: 'La agricultura y la minería son actividades económicas:',
        o: ['Primarias', 'Secundarias', 'Terciarias', 'Digitales'],
        r: 'Primarias',
      },
      {
        p: 'Una fábrica de fideos es una actividad:',
        o: ['Secundaria', 'Primaria', 'Terciaria', 'Ninguna'],
        r: 'Secundaria',
      },
      {
        p: 'El transporte, el comercio y la educación son actividades:',
        o: ['Terciarias', 'Primarias', 'Secundarias', 'Mineras'],
        r: 'Terciarias',
      },
      {
        p: 'Usar un recurso de forma sustentable es:',
        o: ['Usarlo sin agotarlo', 'Gastarlo todo', 'Venderlo afuera', 'Quemarlo'],
        r: 'Usarlo sin agotarlo',
      },
      {
        p: 'Un recurso natural renovable es:',
        o: ['El bosque bien cuidado', 'El petróleo', 'El estaño', 'El gas'],
        r: 'El bosque bien cuidado',
      },
      {
        p: 'La Madre Tierra tiene derecho a:',
        o: ['Que se respeten sus ciclos y su vida', 'Ser contaminada', 'Ser quemada', 'Nada'],
        r: 'Que se respeten sus ciclos y su vida',
      },
    ],
  },
  {
    id: 'identidad-cultural',
    nombre: 'Identidad cultural, danzas y fechas cívicas',
    fuertes: [/identidad cultural/, /danzas/, /fechas civicas/],
    preguntas: [
      {
        p: 'Bolivia celebra su independencia el:',
        o: ['6 de agosto', '22 de enero', '23 de marzo', '1 de mayo'],
        r: '6 de agosto',
      },
      {
        p: 'El Día del Estado Plurinacional es el:',
        o: ['22 de enero', '6 de agosto', '12 de octubre', '25 de diciembre'],
        r: '22 de enero',
      },
      {
        p: 'El Día del Mar se recuerda el:',
        o: ['23 de marzo', '6 de junio', '2 de agosto', '14 de septiembre'],
        r: '23 de marzo',
      },
      {
        p: 'La diablada es una danza típica de:',
        o: ['El Carnaval de Oruro', 'Cobija', 'Trinidad', 'Tarija'],
        r: 'El Carnaval de Oruro',
      },
      {
        p: 'El taquirari es una danza de:',
        o: ['Los llanos orientales', 'El altiplano', 'Los valles de Potosí', 'Oruro'],
        r: 'Los llanos orientales',
      },
      {
        p: 'La identidad cultural es:',
        o: [
          'Lo que nos hace parte de un pueblo: lengua, costumbres, fiestas',
          'Sólo el carnet',
          'La ropa de moda',
          'Un número',
        ],
        r: 'Lo que nos hace parte de un pueblo: lengua, costumbres, fiestas',
      },
    ],
  },
  {
    id: 'luchas-sociales',
    nombre: 'Organizaciones y luchas sociales e indígena originarias',
    fuertes: [
      /luchas sociales/,
      /guerra del (gas|agua)/,
      /marcha indigena/,
      /organizaciones indigena/,
    ],
    preguntas: [
      {
        p: 'La «Guerra del Agua» ocurrió en el año 2000 en:',
        o: ['Cochabamba', 'Pando', 'Tarija', 'Oruro'],
        r: 'Cochabamba',
      },
      {
        p: 'La «Guerra del Gas» de 2003 tuvo como centro a:',
        o: ['El Alto', 'Cobija', 'Trinidad', 'Sucre'],
        r: 'El Alto',
      },
      {
        p: 'La Primera Marcha Indígena de 1990 fue «por el Territorio y la...»:',
        o: ['Dignidad', 'Riqueza', 'Moda', 'Música'],
        r: 'Dignidad',
      },
      {
        p: 'La Primera Marcha Indígena partió de Trinidad y llegó a:',
        o: ['La Paz', 'Lima', 'Santa Cruz', 'Cobija'],
        r: 'La Paz',
      },
      {
        p: 'En la Guerra del Agua la población reclamaba:',
        o: ['Contra el alza y la privatización del agua', 'Más fiestas', 'Más impuestos', 'Nada'],
        r: 'Contra el alza y la privatización del agua',
      },
      {
        p: 'Una organización social sirve para:',
        o: [
          'Unirse y defender derechos comunes',
          'Pelear entre vecinos',
          'Cobrar multas',
          'Vender',
        ],
        r: 'Unirse y defender derechos comunes',
      },
    ],
  },
  {
    id: 'ubicacion-bolivia',
    nombre: 'Ubicación geográfica de Bolivia',
    fuertes: [/ubicacion geografica/, /sud america/, /limites de bolivia/],
    preguntas: [
      {
        p: 'Bolivia está en el centro de:',
        o: ['Sudamérica', 'Europa', 'Asia', 'África'],
        r: 'Sudamérica',
      },
      { p: '¿Con cuántos países limita Bolivia?', o: ['3', '4', '5', '6'], r: '5' },
      {
        p: '¿Cuál de estos países NO limita con Bolivia?',
        o: ['Ecuador', 'Perú', 'Brasil', 'Paraguay'],
        r: 'Ecuador',
      },
      {
        p: 'El país que limita con Bolivia por el este y el norte es:',
        o: ['Brasil', 'Chile', 'Perú', 'Argentina'],
        r: 'Brasil',
      },
      {
        p: 'La capital constitucional de Bolivia es:',
        o: ['Sucre', 'La Paz', 'Cochabamba', 'Potosí'],
        r: 'Sucre',
      },
      {
        p: 'El lago que Bolivia comparte con el Perú es el:',
        o: ['Titicaca', 'Poopó', 'Uru Uru', 'Rogaguado'],
        r: 'Titicaca',
      },
    ],
  },
  {
    id: 'naciones-pueblos',
    nombre: 'Naciones y pueblos indígena originarios y migración',
    fuertes: [/naciones y pueblos/, /tierras bajas/, /tierras altas/, /migracion/],
    preguntas: [
      {
        p: 'Un pueblo de tierras altas es el:',
        o: ['Aymara', 'Guaraní', 'Mojeño', 'Chiquitano'],
        r: 'Aymara',
      },
      {
        p: 'Un pueblo de tierras bajas es el:',
        o: ['Guaraní', 'Aymara', 'Quechua', 'Uru'],
        r: 'Guaraní',
      },
      {
        p: 'La Constitución reconoce cuántos idiomas de naciones y pueblos indígenas:',
        o: ['36', '9', '3', '100'],
        r: '36',
      },
      {
        p: 'Migrar es:',
        o: [
          'Ir a vivir de un lugar a otro',
          'Quedarse siempre',
          'Viajar de paseo un día',
          'Estudiar',
        ],
        r: 'Ir a vivir de un lugar a otro',
      },
      {
        p: 'Una causa frecuente de la migración del campo a la ciudad es:',
        o: ['Buscar trabajo y estudio', 'El aburrimiento', 'Las vacaciones', 'Las fiestas'],
        r: 'Buscar trabajo y estudio',
      },
      {
        p: 'Los urus viven cerca de:',
        o: [
          'Los lagos y ríos del altiplano',
          'La selva de Pando',
          'El Chaco',
          'Las montañas de Tarija',
        ],
        r: 'Los lagos y ríos del altiplano',
      },
    ],
  },
  {
    id: 'convivencia-valores',
    nombre: 'Despatriarcalización e intolerancia a la corrupción',
    fuertes: [/despatriarcalizacion/, /corrupcion/],
    preguntas: [
      {
        p: 'Que en la casa todos ayuden en las tareas, hombres y mujeres, es:',
        o: ['Igualdad', 'Injusticia', 'Machismo', 'Desorden'],
        r: 'Igualdad',
      },
      {
        p: 'Pedir dinero a cambio de hacer un trámite que es gratis es:',
        o: ['Corrupción', 'Ayuda', 'Ahorro', 'Trabajo'],
        r: 'Corrupción',
      },
      {
        p: 'Las niñas y los niños tienen:',
        o: ['Los mismos derechos', 'Derechos distintos', 'Ningún derecho', 'Sólo deberes'],
        r: 'Los mismos derechos',
      },
      {
        p: 'Copiar en un examen es un acto de:',
        o: ['Deshonestidad', 'Solidaridad', 'Respeto', 'Esfuerzo'],
        r: 'Deshonestidad',
      },
      {
        p: 'Si encuentras una billetera en el patio, lo correcto es:',
        o: ['Entregarla a la dirección', 'Quedártela', 'Gastarla', 'Esconderla'],
        r: 'Entregarla a la dirección',
      },
      {
        p: 'Decir «eso es cosa de mujeres» para no ayudar es:',
        o: ['Un prejuicio', 'Una regla', 'Una ley', 'Un derecho'],
        r: 'Un prejuicio',
      },
    ],
  },
]

export const CIENCIAS_SOCIALES_5 = [
  {
    id: 'culturas-precoloniales',
    nombre: 'Culturas antes de la colonia',
    fuertes: [/culturas antes de la colonia/, /tiwanaku/, /culturas? (precolonial|prehispanic)/],
    preguntas: [
      {
        p: 'Una gran cultura que se desarrolló cerca del lago Titicaca fue:',
        o: ['Tiwanaku', 'Azteca', 'Maya', 'Romana'],
        r: 'Tiwanaku',
      },
      {
        p: 'La Puerta del Sol es un monumento de:',
        o: ['Tiwanaku', 'Potosí', 'Moxos', 'Sucre'],
        r: 'Tiwanaku',
      },
      {
        p: 'Los antiguos mojeños construyeron en los llanos:',
        o: [
          'Lomas y camellones para cultivar',
          'Pirámides de piedra',
          'Puertos de mar',
          'Rascacielos',
        ],
        r: 'Lomas y camellones para cultivar',
      },
      {
        p: 'El imperio que llegó a ocupar parte del territorio boliviano fue el:',
        o: ['Incaico', 'Romano', 'Chino', 'Egipcio'],
        r: 'Incaico',
      },
      {
        p: 'El ayllu era:',
        o: [
          'Una comunidad unida por parentesco y territorio',
          'Un tipo de comida',
          'Un arma',
          'Un dios',
        ],
        r: 'Una comunidad unida por parentesco y territorio',
      },
      {
        p: 'El Fuerte de Samaipata está en:',
        o: ['Santa Cruz', 'Oruro', 'Pando', 'La Paz'],
        r: 'Santa Cruz',
      },
    ],
  },
  {
    id: 'colonia',
    nombre: 'Invasión española, colonia y tributo indígena',
    fuertes: [/invasion espanola/, /epoca colonial/, /colonia\b/, /tributo indigena/, /\bmita\b/],
    no: [/antes de la colonia/],
    preguntas: [
      {
        p: 'La mita era:',
        o: [
          'Trabajo forzado de los indígenas en las minas',
          'Una fiesta',
          'Una danza',
          'Un tipo de escuela',
        ],
        r: 'Trabajo forzado de los indígenas en las minas',
      },
      {
        p: 'De la colonia, la mina más famosa de plata fue la del:',
        o: ['Cerro Rico de Potosí', 'Illimani', 'Sajama', 'Tunari'],
        r: 'Cerro Rico de Potosí',
      },
      {
        p: 'Una consecuencia de la invasión española fue:',
        o: [
          'La muerte de muchos indígenas por trabajos y enfermedades',
          'Más tierras para los indígenas',
          'El fin de las minas',
          'La independencia',
        ],
        r: 'La muerte de muchos indígenas por trabajos y enfermedades',
      },
      {
        p: 'En la colonia, el territorio de lo que hoy es Bolivia se llamaba:',
        o: ['Alto Perú (Charcas)', 'Gran Colombia', 'Nueva España', 'Brasil'],
        r: 'Alto Perú (Charcas)',
      },
      {
        p: 'El tributo indígena era:',
        o: [
          'Un pago obligatorio que hacían los indígenas',
          'Un regalo voluntario',
          'Un premio',
          'Una beca',
        ],
        r: 'Un pago obligatorio que hacían los indígenas',
      },
      {
        p: 'Los españoles llegaron a América en el año:',
        o: ['1492', '1825', '1952', '1781'],
        r: '1492',
      },
    ],
  },
  {
    id: 'rebeliones-lideres',
    nombre: 'Rebeliones indígenas, líderes y lideresas',
    fuertes: [/rebeliones/, /lideres y heroes/, /lideresas/],
    // «El tributo indígena… y rebeliones» es del tema de la colonia.
    no: [/tributo/],
    preguntas: [
      {
        p: 'Túpac Katari cercó la ciudad de La Paz en el año:',
        o: ['1781', '1825', '1879', '1952'],
        r: '1781',
      },
      {
        p: 'La compañera de lucha de Túpac Katari fue:',
        o: ['Bartolina Sisa', 'Juana Azurduy', 'Genoveva Ríos', 'Adela Zamudio'],
        r: 'Bartolina Sisa',
      },
      {
        p: 'Juana Azurduy de Padilla luchó por:',
        o: ['La independencia', 'La colonia', 'Los españoles', 'El Chaco'],
        r: 'La independencia',
      },
      {
        p: 'Adela Zamudio es recordada como:',
        o: ['Poeta y defensora de la educación de la mujer', 'Minera', 'Presidenta', 'Futbolista'],
        r: 'Poeta y defensora de la educación de la mujer',
      },
      {
        p: 'El 5 de septiembre se recuerda el Día Internacional de la Mujer Indígena en honor a:',
        o: ['Bartolina Sisa', 'Juana Azurduy', 'Domitila Chungara', 'Adela Zamudio'],
        r: 'Bartolina Sisa',
      },
      {
        p: 'Domitila Chungara fue una dirigente de:',
        o: [
          'Las amas de casa mineras',
          'Los españoles',
          'Los barones del estaño',
          'El ejército chileno',
        ],
        r: 'Las amas de casa mineras',
      },
    ],
  },
  {
    id: 'independencia',
    nombre: 'Movimientos independentistas y creación de Bolivia',
    fuertes: [/independentistas/, /independencia/, /creacion de la republica/, /alto peru/],
    preguntas: [
      {
        p: 'Bolivia nació como república el:',
        o: [
          '6 de agosto de 1825',
          '25 de mayo de 1809',
          '16 de julio de 1809',
          '22 de enero de 2010',
        ],
        r: '6 de agosto de 1825',
      },
      {
        p: 'El primer grito libertario fue en Chuquisaca el:',
        o: [
          '25 de mayo de 1809',
          '6 de agosto de 1825',
          '23 de marzo de 1879',
          '9 de abril de 1952',
        ],
        r: '25 de mayo de 1809',
      },
      {
        p: 'El 16 de julio de 1809 se levantó La Paz con:',
        o: ['Pedro Domingo Murillo', 'Simón Bolívar', 'Antonio José de Sucre', 'Túpac Katari'],
        r: 'Pedro Domingo Murillo',
      },
      {
        p: 'El nombre de Bolivia viene de:',
        o: ['Simón Bolívar', 'Un río', 'Un cerro', 'Una danza'],
        r: 'Simón Bolívar',
      },
      {
        p: 'El Acta de la Independencia se firmó en:',
        o: ['Chuquisaca (Sucre)', 'Potosí', 'Oruro', 'Santa Cruz'],
        r: 'Chuquisaca (Sucre)',
      },
      {
        p: 'El primer presidente constitucional de Bolivia fue:',
        o: ['Antonio José de Sucre', 'Simón Bolívar', 'Andrés de Santa Cruz', 'Murillo'],
        r: 'Antonio José de Sucre',
      },
    ],
  },
  {
    id: 'guerra-federal',
    nombre: 'La Guerra Federal',
    fuertes: [/guerra federal/, /liberales y conservadores/],
    preguntas: [
      {
        p: 'La Guerra Federal (1898-1899) enfrentó a:',
        o: [
          'Liberales de La Paz y conservadores de Sucre',
          'Bolivia y Chile',
          'Bolivia y Paraguay',
          'Indígenas y españoles',
        ],
        r: 'Liberales de La Paz y conservadores de Sucre',
      },
      {
        p: 'Después de la Guerra Federal, la sede de gobierno pasó a:',
        o: ['La Paz', 'Sucre', 'Potosí', 'Cochabamba'],
        r: 'La Paz',
      },
      {
        p: 'Un líder indígena que participó en la Guerra Federal fue:',
        o: ['Pablo Zárate Willka', 'Túpac Amaru', 'Simón Bolívar', 'Busch'],
        r: 'Pablo Zárate Willka',
      },
      {
        p: 'Tras la Guerra Federal, Sucre siguió siendo:',
        o: ['La capital constitucional', 'Sólo un pueblo', 'Parte de Chile', 'La sede de gobierno'],
        r: 'La capital constitucional',
      },
      {
        p: 'La Guerra Federal ocurrió a fines del siglo:',
        o: ['XIX', 'XVI', 'XX', 'XXI'],
        r: 'XIX',
      },
      {
        p: 'Los conservadores defendían que el gobierno siga en:',
        o: ['Sucre', 'La Paz', 'Lima', 'Oruro'],
        r: 'Sucre',
      },
    ],
  },
  {
    id: 'litoral',
    nombre: 'La pérdida del Litoral y sus héroes',
    fuertes: [/litoral/, /genoveva rios/, /juancito pinto/, /guerra del pacifico/],
    preguntas: [
      {
        p: 'La Guerra del Pacífico empezó en el año:',
        o: ['1879', '1932', '1825', '1952'],
        r: '1879',
      },
      {
        p: 'Por la Guerra del Pacífico, Bolivia perdió su salida al mar ante:',
        o: ['Chile', 'Perú', 'Argentina', 'Brasil'],
        r: 'Chile',
      },
      {
        p: 'Eduardo Abaroa defendió el puente del río:',
        o: ['Topáter', 'Pilcomayo', 'Mamoré', 'Desaguadero'],
        r: 'Topáter',
      },
      {
        p: 'Juancito Pinto fue un niño que en la guerra fue:',
        o: ['Tamborcillo', 'General', 'Médico', 'Presidente'],
        r: 'Tamborcillo',
      },
      {
        p: 'Genoveva Ríos es recordada porque:',
        o: [
          'Guardó la bandera boliviana en Antofagasta',
          'Fundó una ciudad',
          'Escribió el himno',
          'Fue presidenta',
        ],
        r: 'Guardó la bandera boliviana en Antofagasta',
      },
      {
        p: 'El puerto boliviano perdido más importante fue:',
        o: ['Antofagasta', 'Arica', 'Lima', 'Buenos Aires'],
        r: 'Antofagasta',
      },
    ],
  },
  {
    id: 'perdidas-chaco',
    nombre: 'Pérdidas territoriales y la Guerra del Chaco',
    fuertes: [/perdidas territoriales/, /guerra del chaco/],
    preguntas: [
      {
        p: 'La Guerra del Chaco (1932-1935) fue contra:',
        o: ['Paraguay', 'Chile', 'Brasil', 'Perú'],
        r: 'Paraguay',
      },
      {
        p: 'El Acre se perdió ante:',
        o: ['Brasil', 'Paraguay', 'Chile', 'Argentina'],
        r: 'Brasil',
      },
      {
        p: 'En la Guerra del Chaco muchos soldados sufrieron sobre todo por:',
        o: ['La falta de agua', 'La nieve', 'El mar', 'Las inundaciones'],
        r: 'La falta de agua',
      },
      {
        p: 'Una consecuencia de la Guerra del Chaco fue:',
        o: ['La pérdida de gran parte del Chaco', 'Ganar el mar', 'Ganar el Acre', 'Nada'],
        r: 'La pérdida de gran parte del Chaco',
      },
      {
        p: 'La guerra del Acre fue por zonas ricas en:',
        o: ['Goma (caucho)', 'Estaño', 'Sal', 'Plata'],
        r: 'Goma (caucho)',
      },
      {
        p: 'El territorio de Bolivia hoy es:',
        o: ['Menor que al nacer en 1825', 'Mayor que en 1825', 'Igual que en 1825', 'El doble'],
        r: 'Menor que al nacer en 1825',
      },
    ],
  },
  {
    id: 'estado-plurinacional',
    nombre: 'Asamblea Constituyente, Constitución y Estado Plurinacional',
    fuertes: [
      /asamblea constituyente/,
      /constitucion politica/,
      /estado plurinacional/,
      /construccion del estado/,
    ],
    no: [/fechas civicas/],
    preguntas: [
      {
        p: 'La Constitución Política del Estado vigente se aprobó en referéndum en el año:',
        o: ['2009', '1825', '1952', '1990'],
        r: '2009',
      },
      {
        p: 'La Asamblea Constituyente se reunió en la ciudad de:',
        o: ['Sucre', 'Cobija', 'Trinidad', 'Tarija'],
        r: 'Sucre',
      },
      {
        p: 'La Constitución es:',
        o: ['La ley más importante del país', 'Un cuento', 'Un periódico', 'Un reglamento escolar'],
        r: 'La ley más importante del país',
      },
      {
        p: 'Según la Constitución, Bolivia es un Estado:',
        o: [
          'Unitario Social de Derecho Plurinacional Comunitario',
          'Monárquico',
          'Colonial',
          'Federal',
        ],
        r: 'Unitario Social de Derecho Plurinacional Comunitario',
      },
      {
        p: 'Un derecho fundamental reconocido en la Constitución es:',
        o: [
          'El derecho a la educación',
          'El derecho a discriminar',
          'El derecho a no pagar deudas',
          'El derecho a tener esclavos',
        ],
        r: 'El derecho a la educación',
      },
      {
        p: 'Los símbolos del Estado incluyen la tricolor y la:',
        o: ['Wiphala', 'Bandera de Chile', 'Rosa', 'Estrella roja'],
        r: 'Wiphala',
      },
    ],
  },
]

export const CIENCIAS_SOCIALES_6 = [
  {
    id: 'abya-yala',
    nombre: 'Pueblos del Abya Yala, invasión europea y resistencia',
    fuertes: [/abya yala/, /invasion europea/, /pueblos originarios/],
    preguntas: [
      {
        p: '«Abya Yala» es el nombre que algunos pueblos dan a:',
        o: ['El continente americano', 'Europa', 'Bolivia sola', 'El océano'],
        r: 'El continente americano',
      },
      {
        p: 'Los aztecas vivieron en lo que hoy es:',
        o: ['México', 'Bolivia', 'Chile', 'Argentina'],
        r: 'México',
      },
      {
        p: 'Los mayas se destacaron por:',
        o: ['Su calendario y su escritura', 'Las minas de estaño', 'El ferrocarril', 'El fútbol'],
        r: 'Su calendario y su escritura',
      },
      {
        p: 'La capital del imperio incaico era:',
        o: ['Cusco', 'Tiwanaku', 'Lima', 'Quito'],
        r: 'Cusco',
      },
      {
        p: 'Los principios «ama sua, ama llulla, ama qhilla» significan:',
        o: [
          'No seas ladrón, no seas mentiroso, no seas flojo',
          'Sé rico, sé fuerte, sé rápido',
          'Come, duerme, juega',
          'Ninguno',
        ],
        r: 'No seas ladrón, no seas mentiroso, no seas flojo',
      },
      {
        p: 'Túpac Amaru II se rebeló contra los españoles en:',
        o: ['Perú', 'México', 'Brasil', 'Paraguay'],
        r: 'Perú',
      },
    ],
  },
  {
    id: 'iglesia-colonia',
    nombre: 'La Iglesia en el proceso colonial',
    fuertes: [/iglesia catolica/, /proceso colonial/, /misiones/],
    preguntas: [
      {
        p: 'En la colonia, las misiones jesuíticas se fundaron en:',
        o: ['Chiquitos y Moxos', 'El altiplano de Oruro', 'Cobija', 'El Alto'],
        r: 'Chiquitos y Moxos',
      },
      {
        p: 'Las iglesias misionales de Chiquitos son:',
        o: ['Patrimonio de la Humanidad', 'Minas', 'Puertos', 'Fábricas'],
        r: 'Patrimonio de la Humanidad',
      },
      {
        p: 'En la colonia la Iglesia buscó:',
        o: [
          'Imponer la religión católica a los pueblos indígenas',
          'Devolver las tierras',
          'Acabar la mita',
          'Enseñar en aymara a los españoles',
        ],
        r: 'Imponer la religión católica a los pueblos indígenas',
      },
      {
        p: 'La música barroca de las misiones se toca hoy en:',
        o: [
          'El Festival de Música Renacentista y Barroca de Chiquitos',
          'El Carnaval de Oruro',
          'La Feria de Alasitas',
          'El Gran Poder',
        ],
        r: 'El Festival de Música Renacentista y Barroca de Chiquitos',
      },
      {
        p: 'Los jesuitas fueron expulsados de América en el año:',
        o: ['1767', '1492', '1825', '1952'],
        r: '1767',
      },
      {
        p: 'Una forma de resistencia indígena a la imposición religiosa fue:',
        o: [
          'Seguir sus ritos y creencias propias',
          'Olvidar su lengua',
          'Irse a Europa',
          'Ninguna',
        ],
        r: 'Seguir sus ritos y creencias propias',
      },
    ],
  },
  {
    id: 'historia-territorial',
    nombre: 'Historia territorial: pérdidas por guerras y por vía diplomática',
    fuertes: [/historia territorial/, /perdidas por guerras/, /via diplomatica/],
    preguntas: [
      {
        p: 'Bolivia perdió el Litoral ante Chile por la guerra de:',
        o: ['1879', '1932', '1899', '1903'],
        r: '1879',
      },
      {
        p: 'El Tratado de Petrópolis (1903) entregó el Acre a:',
        o: ['Brasil', 'Perú', 'Argentina', 'Paraguay'],
        r: 'Brasil',
      },
      {
        p: 'Tras la Guerra del Chaco, gran parte del Chaco quedó para:',
        o: ['Paraguay', 'Brasil', 'Chile', 'Argentina'],
        r: 'Paraguay',
      },
      {
        p: 'La Puna de Atacama pasó por vía diplomática a:',
        o: ['Argentina', 'Brasil', 'Perú', 'Paraguay'],
        r: 'Argentina',
      },
      {
        p: 'Una pérdida «por vía diplomática» es la que se hace por:',
        o: ['Tratados, sin guerra', 'Batallas', 'Inundaciones', 'Terremotos'],
        r: 'Tratados, sin guerra',
      },
      {
        p: 'El país al que Bolivia perdió más territorio en total fue:',
        o: ['Brasil', 'Chile', 'Perú', 'Argentina'],
        r: 'Brasil',
      },
    ],
  },
  {
    id: 'estano-1952',
    nombre: 'Los Barones del Estaño, la Revolución de 1952 y las dictaduras',
    fuertes: [/barones del estano/, /revolucion nacional/, /1952/, /dictatoriales|dictaduras/],
    preguntas: [
      {
        p: 'Los «Barones del Estaño» fueron Patiño, Hochschild y:',
        o: ['Aramayo', 'Murillo', 'Sucre', 'Abaroa'],
        r: 'Aramayo',
      },
      {
        p: 'Simón I. Patiño se enriqueció con la explotación de:',
        o: ['Estaño', 'Petróleo', 'Soya', 'Goma'],
        r: 'Estaño',
      },
      {
        p: 'La Revolución de 1952 estableció:',
        o: ['El voto universal', 'La colonia', 'La mita', 'La monarquía'],
        r: 'El voto universal',
      },
      {
        p: 'Después de 1952 las grandes minas fueron:',
        o: [
          'Nacionalizadas',
          'Regaladas a Chile',
          'Cerradas para siempre',
          'Vendidas a los barones',
        ],
        r: 'Nacionalizadas',
      },
      {
        p: 'La Reforma Agraria de 1953 buscó:',
        o: [
          'Entregar la tierra a quienes la trabajan',
          'Quitar tierras a los campesinos',
          'Crear haciendas',
          'Vender tierras afuera',
        ],
        r: 'Entregar la tierra a quienes la trabajan',
      },
      {
        p: 'Bolivia recuperó la democracia en el año:',
        o: ['1982', '1952', '1825', '2009'],
        r: '1982',
      },
    ],
  },
  {
    id: 'seguridad-vial',
    nombre: 'Seguridad vial',
    fuertes: [/seguridad vial/, /accidentes de transito/],
    preguntas: [
      {
        p: 'Para cruzar la calle debo usar:',
        o: ['El paso de cebra', 'El medio de la cuadra', 'La esquina sin mirar', 'Corriendo'],
        r: 'El paso de cebra',
      },
      {
        p: 'La luz roja del semáforo para el peatón significa:',
        o: ['Esperar', 'Cruzar', 'Correr', 'Cruzar con cuidado'],
        r: 'Esperar',
      },
      {
        p: 'En el auto, los niños deben ir:',
        o: ['Atrás y con cinturón', 'Adelante sin cinturón', 'Parados', 'En la ventana'],
        r: 'Atrás y con cinturón',
      },
      {
        p: 'Para andar en bicicleta conviene usar:',
        o: ['Casco', 'Sandalias', 'Audífonos', 'Nada'],
        r: 'Casco',
      },
      {
        p: 'Una causa frecuente de accidentes es:',
        o: [
          'Manejar después de tomar alcohol',
          'Respetar el semáforo',
          'Usar el cinturón',
          'Ir despacio',
        ],
        r: 'Manejar después de tomar alcohol',
      },
      {
        p: 'Al bajar del minibús debemos:',
        o: [
          'Bajar por la acera cuando esté detenido',
          'Bajar en movimiento',
          'Bajar al medio de la calle',
          'Saltar',
        ],
        r: 'Bajar por la acera cuando esté detenido',
      },
    ],
  },
  {
    id: 'convivencia-violencia',
    nombre: 'Convivencia, prevención del bullying y tipos de violencia',
    fuertes: [/bullyn?g/, /acoso escolar/, /tipos de violencia/, /la libertad, el dialogo/],
    preguntas: [
      {
        p: 'El bullying o acoso escolar es:',
        o: [
          'Molestar o agredir a alguien de forma repetida',
          'Un juego entre amigos',
          'Una competencia',
          'Un deporte',
        ],
        r: 'Molestar o agredir a alguien de forma repetida',
      },
      {
        p: 'Si ves bullying, lo mejor es:',
        o: [
          'Avisar a un adulto y apoyar a la víctima',
          'Reírte',
          'Grabarlo y compartirlo',
          'Unirte',
        ],
        r: 'Avisar a un adulto y apoyar a la víctima',
      },
      {
        p: 'Los insultos y las burlas son violencia:',
        o: ['Psicológica', 'Física', 'Económica', 'Ninguna'],
        r: 'Psicológica',
      },
      {
        p: 'Pegar o empujar es violencia:',
        o: ['Física', 'Psicológica', 'Digital', 'Económica'],
        r: 'Física',
      },
      {
        p: 'Publicar fotos para burlarse de alguien es violencia:',
        o: ['Digital', 'Física', 'Económica', 'Positiva'],
        r: 'Digital',
      },
      {
        p: 'Para resolver un conflicto en el curso conviene:',
        o: ['Dialogar y escuchar a todos', 'Pelear', 'Ignorarlo', 'Gritar más fuerte'],
        r: 'Dialogar y escuchar a todos',
      },
    ],
  },
  {
    id: 'democracia',
    nombre: 'La democracia representativa, participativa y comunitaria',
    fuertes: [/democracia/],
    preguntas: [
      {
        p: 'Elegir autoridades por voto es democracia:',
        o: ['Representativa', 'Comunitaria', 'Monárquica', 'Colonial'],
        r: 'Representativa',
      },
      {
        p: 'Un referéndum, en el que el pueblo decide un tema, es democracia:',
        o: ['Participativa (directa)', 'Representativa', 'Comunitaria', 'Militar'],
        r: 'Participativa (directa)',
      },
      {
        p: 'Elegir autoridades por usos y costumbres de un pueblo indígena es democracia:',
        o: ['Comunitaria', 'Representativa', 'Monárquica', 'Ninguna'],
        r: 'Comunitaria',
      },
      {
        p: 'En Bolivia se puede votar desde los:',
        o: ['18 años', '12 años', '25 años', '30 años'],
        r: '18 años',
      },
      {
        p: 'El órgano que organiza las elecciones es el:',
        o: ['Órgano Electoral Plurinacional', 'Ministerio de Salud', 'Banco Central', 'Ejército'],
        r: 'Órgano Electoral Plurinacional',
      },
      {
        p: 'Elegir a la directiva del curso por votación es practicar:',
        o: ['La democracia', 'La dictadura', 'La colonia', 'El desorden'],
        r: 'La democracia',
      },
    ],
  },
  {
    id: 'derecho-agua',
    nombre: 'Derecho al agua potable',
    fuertes: [/agua potable/, /derecho universal al agua/],
    preguntas: [
      {
        p: 'Según la Constitución, el acceso al agua es:',
        o: ['Un derecho humano', 'Un lujo', 'Sólo para ricos', 'Un negocio privado'],
        r: 'Un derecho humano',
      },
      {
        p: 'Agua potable es la que:',
        o: ['Se puede tomar sin enfermarse', 'Está salada', 'Viene del charco', 'Tiene color'],
        r: 'Se puede tomar sin enfermarse',
      },
      {
        p: 'Una forma de cuidar el agua es:',
        o: [
          'Arreglar los grifos que gotean',
          'Lavar la vereda con manguera',
          'Dejar el grifo abierto',
          'Botar aceite al desagüe',
        ],
        r: 'Arreglar los grifos que gotean',
      },
      {
        p: 'Una zona sin agua potable corre riesgo de:',
        o: ['Enfermedades', 'Más turismo', 'Más lluvias', 'Nada'],
        r: 'Enfermedades',
      },
      {
        p: 'El agua de los nevados y glaciares abastece a ciudades como:',
        o: ['La Paz y El Alto', 'Cobija', 'Trinidad', 'Riberalta'],
        r: 'La Paz y El Alto',
      },
      {
        p: 'Las cooperativas y comités de agua sirven para:',
        o: [
          'Organizar a los vecinos para tener agua',
          'Vender gaseosas',
          'Contaminar',
          'Cobrar multas',
        ],
        r: 'Organizar a los vecinos para tener agua',
      },
    ],
  },
]
