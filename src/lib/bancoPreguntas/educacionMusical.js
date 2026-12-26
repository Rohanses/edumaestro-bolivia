/**
 * Bancos de preguntas de Educación Musical de Primaria: uno para 1.° a 3.° y
 * otro para 4.° a 6.°.
 *
 * Los contenidos oficiales (RM 1040/2022) se repiten por espiral: respiración y
 * voz, himnos, cualidades del sonido, escritura musical, instrumentos y danzas
 * vuelven cada año con más exigencia. Por eso el banco va por tramo y cada
 * tema se reconoce por las palabras del título. Se pregunta lo que tiene una
 * sola respuesta (figuras y su duración, pentagrama, clasificación de
 * instrumentos, de dónde es una danza); cantar, tocar y bailar se evalúan en
 * el HACER, no en la hoja. En 1.° a 3.° son tres alternativas, para leer en
 * voz alta.
 */

const PRIMEROS = [
  {
    id: 'voz-respiracion',
    nombre: 'La respiración y la voz para el canto',
    fuertes: [/respiracion/, /educacion de la voz/],
    preguntas: [
      { p: 'Para cantar, el aire lo tomamos por la:', o: ['Nariz', 'Oreja', 'Frente'], r: 'Nariz' },
      {
        p: 'Al cantar debemos estar:',
        o: ['Derechos y relajados', 'Encorvados', 'Acostados'],
        r: 'Derechos y relajados',
      },
      { p: 'Tomar el aire se llama:', o: ['Inspiración', 'Espiración', 'Grito'], r: 'Inspiración' },
      {
        p: 'Soltar el aire se llama:',
        o: ['Espiración', 'Inspiración', 'Silencio'],
        r: 'Espiración',
      },
      {
        p: 'Para cuidar la voz no debemos:',
        o: ['Gritar mucho', 'Tomar agua', 'Cantar suave'],
        r: 'Gritar mucho',
      },
      {
        p: 'Antes de cantar conviene:',
        o: ['Calentar la voz', 'Comer dulces', 'Correr mucho'],
        r: 'Calentar la voz',
      },
    ],
  },
  {
    id: 'himnos',
    nombre: 'El Himno Nacional y los himnos del calendario cívico',
    fuertes: [/himno/],
    preguntas: [
      {
        p: 'El Himno Nacional de Bolivia empieza: «Bolivianos, el hado...»',
        o: ['propicio', 'bonito', 'divino'],
        r: 'propicio',
      },
      {
        p: 'Cuando suena el Himno Nacional debemos estar:',
        o: ['De pie y en silencio', 'Sentados charlando', 'Jugando'],
        r: 'De pie y en silencio',
      },
      {
        p: 'El Himno Nacional es un símbolo:',
        o: ['Patrio', 'Deportivo', 'Escolar sólo'],
        r: 'Patrio',
      },
      {
        p: 'El 6 de agosto se canta el Himno Nacional por el día de la:',
        o: ['Independencia', 'Madre', 'Primavera'],
        r: 'Independencia',
      },
      {
        p: 'El 23 de marzo cantamos el himno o la marcha al:',
        o: ['Mar', 'Árbol', 'Maestro'],
        r: 'Mar',
      },
      {
        p: 'Al cantar el himno con el curso debemos cantar:',
        o: ['Todos juntos y al mismo tiempo', 'Cada uno a su ritmo', 'Gritando'],
        r: 'Todos juntos y al mismo tiempo',
      },
    ],
  },
  {
    id: 'sonido',
    nombre: 'Sonidos, ruidos y cualidades del sonido',
    fuertes: [/sonidos y ruidos/, /cualidades/, /duracion del sonido/],
    preguntas: [
      {
        p: 'El canto de un pájaro es un sonido de:',
        o: ['La naturaleza', 'Una máquina', 'Un instrumento'],
        r: 'La naturaleza',
      },
      {
        p: 'La bocina de un auto es un sonido:',
        o: ['De la ciudad', 'Del bosque', 'Del mar'],
        r: 'De la ciudad',
      },
      {
        p: 'Un sonido fuerte o suave tiene que ver con la:',
        o: ['Intensidad', 'Duración', 'Altura'],
        r: 'Intensidad',
      },
      {
        p: 'Un sonido largo o corto tiene que ver con la:',
        o: ['Duración', 'Intensidad', 'Altura'],
        r: 'Duración',
      },
      { p: 'El sonido del trueno es:', o: ['Fuerte', 'Suave', 'Mudo'], r: 'Fuerte' },
      {
        p: 'El ruido es un sonido:',
        o: ['Desordenado y molesto', 'Ordenado y lindo', 'Musical siempre'],
        r: 'Desordenado y molesto',
      },
    ],
  },
  {
    id: 'ritmo',
    nombre: 'Ritmo, rondas, coro y orquesta rítmica',
    fuertes: [/ritmic/, /rondas/, /coro/, /cantos corales/, /ensamble/],
    no: [/instrumentos ritmicos/],
    preguntas: [
      {
        p: 'Seguir el ritmo de una canción con las manos es dar:',
        o: ['Palmas', 'Gritos', 'Saltos'],
        r: 'Palmas',
      },
      {
        p: 'En una ronda nos tomamos de las manos formando un:',
        o: ['Círculo', 'Cuadrado', 'Tren'],
        r: 'Círculo',
      },
      {
        p: 'El pulso de la música es como:',
        o: ['El latido del corazón', 'Un grito', 'Un silencio largo'],
        r: 'El latido del corazón',
      },
      {
        p: 'En la orquesta rítmica todos tocan:',
        o: ['Al mismo tiempo, siguiendo al director', 'Cuando quieren', 'Sin escuchar'],
        r: 'Al mismo tiempo, siguiendo al director',
      },
      {
        p: 'La persona que dirige la orquesta es el:',
        o: ['Director', 'Árbitro', 'Portero'],
        r: 'Director',
      },
      {
        p: 'Marchar al ritmo de la música es caminar:',
        o: ['Al compás', 'Corriendo sin orden', 'Saltando a cualquier tiempo'],
        r: 'Al compás',
      },
    ],
  },
  {
    id: 'escritura',
    nombre: 'Lectura y escritura musical: figuras y pentagrama',
    fuertes: [/lectura musical/, /escritura musical/, /pentagrama/, /figuras/, /redonda/],
    preguntas: [
      {
        p: 'Las notas musicales son siete: do, re, mi, fa, sol, la y:',
        o: ['Si', 'Su', 'Ti'],
        r: 'Si',
      },
      { p: '¿Cuántas líneas tiene el pentagrama?', o: ['5', '4', '7'], r: '5' },
      { p: 'La figura que dura más es la:', o: ['Redonda', 'Negra', 'Corchea'], r: 'Redonda' },
      { p: 'La negra dura:', o: ['Un tiempo', 'Cuatro tiempos', 'Nada'], r: 'Un tiempo' },
      { p: 'La blanca dura:', o: ['Dos tiempos', 'Un tiempo', 'Medio tiempo'], r: 'Dos tiempos' },
      {
        p: 'La clave que se escribe al inicio del pentagrama para la voz es la clave de:',
        o: ['Sol', 'Mar', 'Luna'],
        r: 'Sol',
      },
    ],
  },
  {
    id: 'instrumentos',
    nombre: 'Instrumentos musicales',
    fuertes: [/instrumento/],
    preguntas: [
      { p: 'El charango es un instrumento de:', o: ['Cuerda', 'Viento', 'Percusión'], r: 'Cuerda' },
      { p: 'La quena es un instrumento de:', o: ['Viento', 'Cuerda', 'Percusión'], r: 'Viento' },
      { p: 'El bombo es un instrumento de:', o: ['Percusión', 'Viento', 'Cuerda'], r: 'Percusión' },
      {
        p: 'Con una botella con semillas podemos hacer una:',
        o: ['Maraca', 'Guitarra', 'Flauta'],
        r: 'Maraca',
      },
      {
        p: 'La zampoña se toca:',
        o: ['Soplando', 'Golpeando', 'Pellizcando cuerdas'],
        r: 'Soplando',
      },
      {
        p: 'Un instrumento hecho con material reciclado ayuda a:',
        o: ['Cuidar el medio ambiente', 'Ensuciar', 'Gastar más'],
        r: 'Cuidar el medio ambiente',
      },
    ],
  },
  {
    id: 'danzas',
    nombre: 'Danzas tradicionales de Bolivia',
    fuertes: [/danza/],
    preguntas: [
      {
        p: 'La diablada se baila en el Carnaval de:',
        o: ['Oruro', 'Cobija', 'Trinidad'],
        r: 'Oruro',
      },
      { p: 'La cueca se baila con un:', o: ['Pañuelo', 'Balón', 'Paraguas'], r: 'Pañuelo' },
      { p: 'El taquirari es una danza del:', o: ['Oriente', 'Altiplano', 'Mar'], r: 'Oriente' },
      {
        p: 'La saya es una danza del pueblo:',
        o: ['Afroboliviano', 'Guaraní', 'Uru'],
        r: 'Afroboliviano',
      },
      {
        p: 'Bailar libremente al escuchar música es expresión:',
        o: ['Corporal', 'Escrita', 'Matemática'],
        r: 'Corporal',
      },
      {
        p: 'La morenada se baila con trajes:',
        o: ['Pesados y bordados', 'De baño', 'Deportivos'],
        r: 'Pesados y bordados',
      },
    ],
  },
]

const ULTIMOS = [
  {
    id: 'tecnica-vocal',
    nombre: 'Técnica vocal',
    fuertes: [/tecnica vocal/],
    preguntas: [
      {
        p: 'Para cantar se usa la respiración:',
        o: ['Diafragmática (abdominal)', 'Sólo por la boca', 'Muy rápida y corta'],
        r: 'Diafragmática (abdominal)',
      },
      {
        p: 'Pronunciar con claridad las palabras al cantar es la:',
        o: ['Dicción', 'Afinación', 'Percusión'],
        r: 'Dicción',
      },
      {
        p: 'Antes de cantar, la relajación sirve para:',
        o: ['Soltar la tensión del cuello y hombros', 'Dormir', 'Gritar más'],
        r: 'Soltar la tensión del cuello y hombros',
      },
      {
        p: 'Mover bien la boca y la lengua al cantar es la:',
        o: ['Articulación', 'Respiración', 'Audición'],
        r: 'Articulación',
      },
      {
        p: 'La postura correcta para cantar de pie es:',
        o: [
          'Espalda recta, pies separados y hombros sueltos',
          'Encorvado y con las manos en los bolsillos',
          'Sentado en el piso',
        ],
        r: 'Espalda recta, pies separados y hombros sueltos',
      },
      {
        p: 'Para cuidar la voz conviene:',
        o: ['Tomar agua y no gritar', 'Tomar bebidas heladas antes de cantar', 'Cantar gritando'],
        r: 'Tomar agua y no gritar',
      },
    ],
  },
  {
    id: 'himnos',
    nombre: 'Himnos y marchas del calendario cívico',
    fuertes: [/himno/],
    preguntas: [
      {
        p: 'La letra del Himno Nacional de Bolivia la escribió:',
        o: ['José Ignacio de Sanjinés', 'Simón Bolívar', 'Adela Zamudio', 'Franz Tamayo'],
        r: 'José Ignacio de Sanjinés',
      },
      {
        p: 'La música del Himno Nacional la compuso:',
        o: ['Leopoldo Benedetto Vincenti', 'Mozart', 'Beethoven', 'Ernesto Cavour'],
        r: 'Leopoldo Benedetto Vincenti',
      },
      {
        p: 'El Himno Nacional se estrenó en el año:',
        o: ['1845', '1825', '1952', '2009'],
        r: '1845',
      },
      {
        p: 'El Himno a la Bandera se canta sobre todo el:',
        o: ['17 de agosto', '6 de junio', '12 de octubre', '1 de mayo'],
        r: '17 de agosto',
      },
      {
        p: 'La marcha «Talacocha» se canta el Día del:',
        o: ['Mar', 'Maestro', 'Niño', 'Trabajo'],
        r: 'Mar',
      },
      {
        p: 'Los himnos y marchas cívicas transmiten mensajes de:',
        o: ['Amor a la patria', 'Burla', 'Publicidad', 'Miedo'],
        r: 'Amor a la patria',
      },
    ],
  },
  {
    id: 'canto-coral',
    nombre: 'Canon, coro y ensamble',
    fuertes: [/canon/, /polifonia/, /coro/, /ensamble/],
    preguntas: [
      {
        p: 'Un canon es una canción en la que las voces:',
        o: [
          'Entran una después de otra con la misma melodía',
          'Cantan cosas distintas sin orden',
          'Callan',
          'Gritan',
        ],
        r: 'Entran una después de otra con la misma melodía',
      },
      {
        p: 'Cuando varias voces cantan melodías distintas a la vez hay:',
        o: ['Polifonía', 'Monofonía', 'Silencio', 'Ruido'],
        r: 'Polifonía',
      },
      {
        p: 'Un coro es un grupo de personas que:',
        o: ['Cantan juntas', 'Bailan solas', 'Tocan sólo percusión', 'Escuchan'],
        r: 'Cantan juntas',
      },
      {
        p: 'En un coro, la voz más aguda de los niños y mujeres es la:',
        o: ['Soprano', 'Bajo', 'Barítono', 'Tenor grave'],
        r: 'Soprano',
      },
      {
        p: 'En un ensamble lo más importante es:',
        o: [
          'Escucharse y tocar juntos',
          'Tocar más fuerte que el resto',
          'Ir más rápido',
          'Tocar solo',
        ],
        r: 'Escucharse y tocar juntos',
      },
      {
        p: 'Un canon a dos voces tiene:',
        o: [
          'Dos grupos que entran en distinto momento',
          'Una sola voz',
          'Dos canciones distintas',
          'Sólo instrumentos',
        ],
        r: 'Dos grupos que entran en distinto momento',
      },
    ],
  },
  {
    id: 'cualidades-elementos',
    nombre: 'Cualidades del sonido y elementos de la música',
    fuertes: [/cualidades/, /elementos de la musica/, /apreciacion melodica/, /medios sonoros/],
    preguntas: [
      {
        p: 'La cualidad que distingue un sonido agudo de uno grave es la:',
        o: ['Altura', 'Intensidad', 'Duración', 'Timbre'],
        r: 'Altura',
      },
      {
        p: 'La cualidad que nos deja reconocer si suena una quena o un charango es el:',
        o: ['Timbre', 'Volumen', 'Ritmo', 'Compás'],
        r: 'Timbre',
      },
      {
        p: 'Los tres elementos de la música son melodía, ritmo y:',
        o: ['Armonía', 'Ruido', 'Silencio', 'Volumen'],
        r: 'Armonía',
      },
      {
        p: 'La sucesión de sonidos que podemos tararear es la:',
        o: ['Melodía', 'Armonía', 'Clave', 'Pausa'],
        r: 'Melodía',
      },
      {
        p: 'Varios sonidos que suenan a la vez y combinan bien forman la:',
        o: ['Armonía', 'Melodía', 'Intensidad', 'Duración'],
        r: 'Armonía',
      },
      {
        p: 'Un género musical boliviano es la:',
        o: ['Cueca', 'Salsa', 'Ópera', 'Polka europea'],
        r: 'Cueca',
      },
    ],
  },
  {
    id: 'escritura',
    nombre: 'Escritura y lectura musical',
    fuertes: [/escritura/, /lectura musical/, /signos musicales/, /notas musicales/],
    preguntas: [
      {
        p: 'El pentagrama tiene:',
        o: ['5 líneas y 4 espacios', '4 líneas y 5 espacios', '7 líneas', '3 líneas'],
        r: '5 líneas y 4 espacios',
      },
      {
        p: 'En clave de sol, la nota de la segunda línea es:',
        o: ['Sol', 'Do', 'Mi', 'La'],
        r: 'Sol',
      },
      {
        p: 'Una redonda vale lo mismo que:',
        o: ['Dos blancas', 'Dos negras', 'Una corchea', 'Tres negras'],
        r: 'Dos blancas',
      },
      {
        p: 'Una negra vale lo mismo que:',
        o: ['Dos corcheas', 'Dos blancas', 'Una redonda', 'Cuatro corcheas'],
        r: 'Dos corcheas',
      },
      {
        p: 'El signo que indica un tiempo sin sonido es un:',
        o: ['Silencio', 'Puntillo', 'Sostenido', 'Pentagrama'],
        r: 'Silencio',
      },
      {
        p: 'Un puntillo al lado de la figura le suma:',
        o: ['La mitad de su valor', 'El doble', 'Nada', 'Un tiempo siempre'],
        r: 'La mitad de su valor',
      },
    ],
  },
  {
    id: 'compases',
    nombre: 'Compases simples y compuestos',
    fuertes: [/compas/],
    preguntas: [
      {
        p: 'Un compás de 3/4 tiene en cada compás:',
        o: ['Tres negras', 'Cuatro negras', 'Dos negras', 'Seis corcheas'],
        r: 'Tres negras',
      },
      {
        p: 'El compás de 2/4 es típico de la:',
        o: ['Marcha', 'Canción de cuna', 'Ópera', 'Balada'],
        r: 'Marcha',
      },
      {
        p: 'Las líneas verticales que separan los compases se llaman:',
        o: ['Líneas divisorias', 'Pentagramas', 'Claves', 'Silencios'],
        r: 'Líneas divisorias',
      },
      {
        p: 'El compás de 6/8 es un compás:',
        o: ['Compuesto', 'Simple', 'Sin tiempos', 'De 6 negras'],
        r: 'Compuesto',
      },
      {
        p: 'En 4/4, el número de abajo (4) indica que cada tiempo vale una:',
        o: ['Negra', 'Blanca', 'Redonda', 'Corchea'],
        r: 'Negra',
      },
      {
        p: 'Un ritmo boliviano en 6/8 es el de la:',
        o: ['Cueca', 'Marcha militar', 'Vals', 'Ninguno'],
        r: 'Cueca',
      },
    ],
  },
  {
    id: 'instrumentos',
    nombre: 'Instrumentos musicales autóctonos y su clasificación',
    fuertes: [/instrumentos/, /instrumento de viento/, /instrumento accesible/],
    preguntas: [
      {
        p: 'Los instrumentos que suenan por una cuerda que vibra son los:',
        o: ['Cordófonos', 'Aerófonos', 'Membranófonos', 'Idiófonos'],
        r: 'Cordófonos',
      },
      {
        p: 'La quena, la zampoña y la tarka son:',
        o: ['Aerófonos (de viento)', 'Cordófonos', 'Membranófonos', 'Electrófonos'],
        r: 'Aerófonos (de viento)',
      },
      {
        p: 'El bombo y la wankara, que tienen un parche, son:',
        o: ['Membranófonos', 'Aerófonos', 'Cordófonos', 'Electrófonos'],
        r: 'Membranófonos',
      },
      {
        p: 'Las sonajas y los cascabeles, que suenan con su propio cuerpo, son:',
        o: ['Idiófonos', 'Cordófonos', 'Aerófonos', 'Membranófonos'],
        r: 'Idiófonos',
      },
      {
        p: 'El charango tradicional se hacía con el caparazón de un:',
        o: ['Quirquincho', 'Cóndor', 'Llama', 'Jaguar'],
        r: 'Quirquincho',
      },
      {
        p: 'La tarka es un instrumento típico de:',
        o: ['El altiplano', 'La selva amazónica', 'El Chaco', 'Los llanos de Beni'],
        r: 'El altiplano',
      },
    ],
  },
  {
    id: 'danzas',
    nombre: 'Danzas y música de Bolivia',
    fuertes: [/danza/, /bailes/],
    preguntas: [
      {
        p: 'El tinku es una danza originaria del norte de:',
        o: ['Potosí', 'Pando', 'Beni', 'Tarija'],
        r: 'Potosí',
      },
      {
        p: 'El Carnaval de Oruro fue declarado por la UNESCO:',
        o: [
          'Obra maestra del Patrimonio Oral e Inmaterial',
          'Patrimonio natural',
          'Fiesta prohibida',
          'Deporte olímpico',
        ],
        r: 'Obra maestra del Patrimonio Oral e Inmaterial',
      },
      {
        p: 'La chacarera y la cueca chapaca son típicas de:',
        o: ['Tarija', 'Oruro', 'Pando', 'La Paz'],
        r: 'Tarija',
      },
      {
        p: 'La saya afroboliviana es de los:',
        o: ['Yungas de La Paz', 'Llanos de Beni', 'Valles de Tarija', 'Salares de Potosí'],
        r: 'Yungas de La Paz',
      },
      {
        p: 'Muchas danzas andinas se bailan para agradecer por la:',
        o: ['Cosecha', 'Lluvia de meteoritos', 'Navidad', 'Independencia de otros países'],
        r: 'Cosecha',
      },
      {
        p: 'Los caporales se inspiran en la figura del:',
        o: ['Capataz de la época colonial', 'Pescador', 'Minero de hoy', 'Futbolista'],
        r: 'Capataz de la época colonial',
      },
    ],
  },
]

// Un banco por tramo: 1.° a 3.° comparten uno y 4.° a 6.° el otro.
export const EDUCACION_MUSICAL_1 = PRIMEROS
export const EDUCACION_MUSICAL_2 = PRIMEROS
export const EDUCACION_MUSICAL_3 = PRIMEROS
export const EDUCACION_MUSICAL_4 = ULTIMOS
export const EDUCACION_MUSICAL_5 = ULTIMOS
export const EDUCACION_MUSICAL_6 = ULTIMOS
