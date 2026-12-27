/**
 * Bancos de preguntas de Valores, Espiritualidades y Religiones de Primaria:
 * uno para 1.° a 3.° y otro para 4.° a 6.°.
 *
 * Sólo traen preguntas los contenidos de convivencia, emociones, equidad e
 * identidad, donde la escuela enseña una respuesta (respetar, no discriminar,
 * decir la verdad). Los de creencias, ritos, lugares sagrados y cosmovisiones
 * NO: el Estado es independiente de la religión y respeta la libertad de
 * creencias (CPE Art. 4), así que una prueba de alternativas no debe marcar
 * como «correcta» una creencia ni el sentido de un rito de una familia. Ésos
 * se trabajan con diálogo e investigación en la comunidad, y el maestro
 * escribe sus propias preguntas si las quiere. En 1.° a 3.° son tres
 * alternativas, para leer en voz alta.
 */

const PRIMEROS = [
  {
    id: 'respeto-normas',
    nombre: 'El respeto, las normas y la convivencia',
    fuertes: [/el respeto/, /normas y los acuerdos/, /principios etico/, /convivencia armonica/],
    preguntas: [
      {
        p: 'Respetar a los demás es:',
        o: ['Tratarlos bien aunque piensen distinto', 'Burlarse de ellos', 'No escucharlos'],
        r: 'Tratarlos bien aunque piensen distinto',
      },
      {
        p: 'Una norma del curso es:',
        o: ['Levantar la mano para hablar', 'Gritar todos a la vez', 'Salir sin permiso'],
        r: 'Levantar la mano para hablar',
      },
      {
        p: 'Un acuerdo del curso se hace:',
        o: ['Entre todos, conversando', 'Lo decide el más fuerte', 'Nadie lo decide'],
        r: 'Entre todos, conversando',
      },
      {
        p: 'Si rompo algo de un compañero, lo correcto es:',
        o: ['Pedir disculpas y repararlo', 'Esconderlo', 'Echarle la culpa a otro'],
        r: 'Pedir disculpas y repararlo',
      },
      {
        p: 'Saludar al llegar a la escuela es una muestra de:',
        o: ['Respeto', 'Miedo', 'Enojo'],
        r: 'Respeto',
      },
      {
        p: 'Esperar mi turno en la fila es:',
        o: ['Respetar a los demás', 'Perder el tiempo', 'Una pelea'],
        r: 'Respetar a los demás',
      },
    ],
  },
  {
    id: 'emociones',
    nombre: 'Las emociones y la autoestima',
    fuertes: [/emociones/, /autoestima/],
    preguntas: [
      { p: 'Cuando recibo un regalo siento:', o: ['Alegría', 'Miedo', 'Ira'], r: 'Alegría' },
      {
        p: 'Cuando pierdo algo que quiero puedo sentir:',
        o: ['Tristeza', 'Alegría', 'Sueño'],
        r: 'Tristeza',
      },
      {
        p: 'Cuando estoy enojado, lo mejor es:',
        o: ['Respirar y contar hasta diez', 'Pegar', 'Romper cosas'],
        r: 'Respirar y contar hasta diez',
      },
      {
        p: 'Si tengo miedo, puedo:',
        o: ['Contárselo a un adulto de confianza', 'Esconderlo siempre', 'Asustar a otros'],
        r: 'Contárselo a un adulto de confianza',
      },
      {
        p: 'Tener autoestima es:',
        o: ['Quererme y aceptarme como soy', 'Creerme mejor que todos', 'No quererme'],
        r: 'Quererme y aceptarme como soy',
      },
      {
        p: 'Todas las emociones son:',
        o: ['Normales, y aprendemos a manejarlas', 'Malas', 'Prohibidas'],
        r: 'Normales, y aprendemos a manejarlas',
      },
    ],
  },
  {
    id: 'inclusion-diversidad',
    nombre: 'Inclusión, amistad y diversidad cultural',
    fuertes: [
      /inclusion/,
      /amistad/,
      /diversidad cultural/,
      /identidad cultural/,
      /identidad, autoestima/,
    ],
    preguntas: [
      {
        p: 'Incluir es:',
        o: ['Invitar a todos a jugar', 'Dejar a alguien solo', 'Elegir sólo a mis amigos'],
        r: 'Invitar a todos a jugar',
      },
      {
        p: 'Un buen amigo:',
        o: ['Me ayuda y me respeta', 'Me pega', 'Se burla de mí'],
        r: 'Me ayuda y me respeta',
      },
      {
        p: 'Si un compañero habla otro idioma, debemos:',
        o: ['Respetarlo y aprender de él', 'Burlarnos', 'Ignorarlo'],
        r: 'Respetarlo y aprender de él',
      },
      {
        p: 'Que seamos distintos en el curso es:',
        o: ['Una riqueza', 'Un problema', 'Una vergüenza'],
        r: 'Una riqueza',
      },
      {
        p: 'Un compañero en silla de ruedas tiene derecho a:',
        o: ['Jugar y aprender con todos', 'Quedarse solo', 'No ir a la escuela'],
        r: 'Jugar y aprender con todos',
      },
      {
        p: 'Mi forma de vestir, hablar y celebrar es parte de mi:',
        o: ['Identidad cultural', 'Tarea', 'Castigo'],
        r: 'Identidad cultural',
      },
    ],
  },
  {
    id: 'equidad',
    nombre: 'Equidad e igualdad entre mujeres y hombres',
    fuertes: [/equidad/, /igualdad de oportunidades/],
    preguntas: [
      {
        p: 'Las niñas y los niños tienen:',
        o: ['Los mismos derechos', 'Derechos distintos', 'Ningún derecho'],
        r: 'Los mismos derechos',
      },
      {
        p: 'Jugar fútbol es para:',
        o: ['Niñas y niños', 'Sólo niños', 'Sólo niñas'],
        r: 'Niñas y niños',
      },
      {
        p: 'Ayudar en la cocina de la casa le toca a:',
        o: ['Todos en la familia', 'Sólo a la mamá', 'Sólo a las niñas'],
        r: 'Todos en la familia',
      },
      {
        p: 'Ser presidente del curso lo puede ser:',
        o: ['Una niña o un niño', 'Sólo un niño', 'Nadie'],
        r: 'Una niña o un niño',
      },
      {
        p: 'Decir «llorar es cosa de niñas» es:',
        o: ['Un prejuicio', 'Una verdad', 'Una norma'],
        r: 'Un prejuicio',
      },
      {
        p: 'Equidad es dar a cada uno:',
        o: ['Lo que necesita para tener las mismas oportunidades', 'Nada', 'Sólo a unos pocos'],
        r: 'Lo que necesita para tener las mismas oportunidades',
      },
    ],
  },
  {
    id: 'reciprocidad',
    nombre: 'La reciprocidad',
    fuertes: [/reciprocidad/],
    no: [/mujer y varon/],
    preguntas: [
      {
        p: 'Reciprocidad es:',
        o: ['Ayudar y ser ayudado', 'Pedir y nunca dar', 'Quitar las cosas'],
        r: 'Ayudar y ser ayudado',
      },
      {
        p: 'Si un compañero me presta su lápiz, otro día yo:',
        o: ['Le presto el mío', 'No le presto nada', 'Le escondo sus cosas'],
        r: 'Le presto el mío',
      },
      {
        p: 'El ayni de las comunidades es un ejemplo de:',
        o: ['Reciprocidad', 'Egoísmo', 'Competencia'],
        r: 'Reciprocidad',
      },
      {
        p: 'Compartir mi merienda con quien no trajo es:',
        o: ['Solidaridad', 'Egoísmo', 'Desorden'],
        r: 'Solidaridad',
      },
      { p: 'Cuando alguien me ayuda, le digo:', o: ['Gracias', 'Nada', 'Vete'], r: 'Gracias' },
      {
        p: 'En una minga o faena, la comunidad:',
        o: ['Trabaja junta para todos', 'Pelea', 'Descansa'],
        r: 'Trabaja junta para todos',
      },
    ],
  },
  {
    id: 'espacios-seguros',
    nombre: 'Espacios seguros e inseguros',
    fuertes: [/espacios seguros/],
    preguntas: [
      {
        p: 'Un espacio seguro es donde:',
        o: ['Me cuidan y me siento tranquilo', 'Hay peligro', 'Estoy solo de noche'],
        r: 'Me cuidan y me siento tranquilo',
      },
      {
        p: 'Una calle oscura y sola es un espacio:',
        o: ['Inseguro', 'Seguro', 'De juego'],
        r: 'Inseguro',
      },
      {
        p: 'Si me siento en peligro, voy donde:',
        o: ['Un adulto de confianza', 'Un desconocido', 'Nadie'],
        r: 'Un adulto de confianza',
      },
      {
        p: 'Un lugar seguro en la escuela es:',
        o: ['El aula con la profesora', 'El techo', 'La calle sin cruzar'],
        r: 'El aula con la profesora',
      },
      {
        p: 'Si un extraño me invita a su auto, debo:',
        o: ['Decir no y alejarme', 'Subir', 'Darle mi nombre'],
        r: 'Decir no y alejarme',
      },
      {
        p: 'Debo saber el número de teléfono de:',
        o: ['Mis papás o tutores', 'Un desconocido', 'Nadie'],
        r: 'Mis papás o tutores',
      },
    ],
  },
]

const ULTIMOS = [
  {
    id: 'equidad',
    nombre: 'Complementariedad e igualdad de oportunidades',
    fuertes: [/complementariedad/, /igualdad de oportunidades/],
    preguntas: [
      {
        p: 'Igualdad de oportunidades significa que:',
        o: [
          'Todos pueden estudiar, trabajar y participar sin discriminación',
          'Sólo algunos pueden estudiar',
          'Los varones deciden por todos',
          'Nadie trabaja',
        ],
        r: 'Todos pueden estudiar, trabajar y participar sin discriminación',
      },
      {
        p: 'Complementariedad entre mujer y varón es:',
        o: [
          'Apoyarse y compartir responsabilidades',
          'Que uno mande al otro',
          'Vivir separados',
          'Competir siempre',
        ],
        r: 'Apoyarse y compartir responsabilidades',
      },
      {
        p: 'Pagar menos a una mujer por el mismo trabajo es:',
        o: ['Discriminación', 'Justo', 'Una norma', 'Un premio'],
        r: 'Discriminación',
      },
      {
        p: 'La Ley 348 de Bolivia protege a las mujeres de:',
        o: ['La violencia', 'Los impuestos', 'El estudio', 'El deporte'],
        r: 'La violencia',
      },
      {
        p: 'En la directiva del curso conviene que haya:',
        o: ['Mujeres y varones', 'Sólo varones', 'Sólo mujeres', 'Nadie'],
        r: 'Mujeres y varones',
      },
      {
        p: 'Decir que una profesión es «sólo para hombres» es un:',
        o: ['Estereotipo', 'Derecho', 'Valor', 'Logro'],
        r: 'Estereotipo',
      },
    ],
  },
  {
    id: 'emociones-autocontrol',
    nombre: 'Conducta, autocontrol, emociones y autoconcepto',
    fuertes: [
      /autocontrol/,
      /regulacion de emociones/,
      /autoconcepto/,
      /identidad personal/,
      /mi identidad/,
      /equilibrio y armonia de la persona/,
    ],
    preguntas: [
      {
        p: 'El autocontrol es:',
        o: [
          'Manejar mis impulsos antes de actuar',
          'Hacer lo primero que siento',
          'Controlar a los demás',
          'No sentir nada',
        ],
        r: 'Manejar mis impulsos antes de actuar',
      },
      {
        p: 'Cuando siento ira, una buena estrategia es:',
        o: ['Alejarme un momento y respirar', 'Gritar', 'Golpear la mesa', 'Insultar'],
        r: 'Alejarme un momento y respirar',
      },
      {
        p: 'El autoconcepto es:',
        o: [
          'La idea que tengo de mí mismo',
          'Lo que piensa mi vecino',
          'Mi nota de Matemática',
          'Mi ropa',
        ],
        r: 'La idea que tengo de mí mismo',
      },
      {
        p: 'Expresar mis emociones con palabras ayuda a:',
        o: ['Que me entiendan y resolver problemas', 'Pelear más', 'Que se burlen', 'Nada'],
        r: 'Que me entiendan y resolver problemas',
      },
      {
        p: 'Reconocer un error y corregirlo es señal de:',
        o: ['Madurez', 'Debilidad', 'Tontería', 'Miedo'],
        r: 'Madurez',
      },
      {
        p: 'Cuidar el cuerpo, la mente y las emociones es buscar el:',
        o: ['Equilibrio personal', 'Castigo', 'Egoísmo', 'Desorden'],
        r: 'Equilibrio personal',
      },
    ],
  },
  {
    id: 'convivencia-paz',
    nombre: 'Vivir bien, normas, resolución de conflictos y cultura de paz',
    fuertes: [
      /vivir bien/,
      /normas/,
      /resolucion de conflictos/,
      /cultura de la paz/,
      /tolerancia/,
    ],
    no: [/igualdad de oportunidades/],
    preguntas: [
      {
        p: 'Para resolver un conflicto, primero hay que:',
        o: [
          'Escuchar a las dos partes',
          'Darle la razón al más fuerte',
          'Ignorarlo',
          'Castigar a todos',
        ],
        r: 'Escuchar a las dos partes',
      },
      {
        p: 'Una persona que ayuda a otras dos a ponerse de acuerdo es un:',
        o: ['Mediador', 'Rival', 'Juez que castiga', 'Espectador'],
        r: 'Mediador',
      },
      {
        p: 'Ser tolerante es:',
        o: [
          'Respetar ideas y costumbres distintas a las mías',
          'Aceptar que me peguen',
          'Pensar igual que todos',
          'No opinar',
        ],
        r: 'Respetar ideas y costumbres distintas a las mías',
      },
      {
        p: 'El Vivir Bien busca vivir en armonía con:',
        o: ['Las personas y la Madre Tierra', 'Sólo con el dinero', 'Sólo conmigo', 'Nadie'],
        r: 'Las personas y la Madre Tierra',
      },
      {
        p: 'La cultura de paz rechaza:',
        o: ['La violencia', 'El diálogo', 'La amistad', 'La ayuda'],
        r: 'La violencia',
      },
      {
        p: 'Ponerse en el lugar del otro se llama:',
        o: ['Empatía', 'Egoísmo', 'Envidia', 'Orgullo'],
        r: 'Empatía',
      },
    ],
  },
  {
    id: 'etica',
    nombre: 'Justicia social, bien común, honradez y la trilogía andina',
    fuertes: [
      /justicia social/,
      /bienestar comun/,
      /transparencia/,
      /honradez/,
      /trilogia andina/,
      /valores sociocomunitarios/,
    ],
    preguntas: [
      {
        p: 'Ser honrado es:',
        o: [
          'Decir la verdad y no tomar lo ajeno',
          'Copiar en el examen',
          'Mentir para ganar',
          'Quedarse con el cambio que no es mío',
        ],
        r: 'Decir la verdad y no tomar lo ajeno',
      },
      {
        p: '«Ama sua, ama llulla, ama qhilla» significa no seas ladrón, no seas mentiroso y no seas:',
        o: ['Flojo', 'Alegre', 'Alto', 'Callado'],
        r: 'Flojo',
      },
      {
        p: 'El bien común es lo que beneficia a:',
        o: ['Todos', 'Sólo a uno', 'A los ricos', 'A nadie'],
        r: 'Todos',
      },
      {
        p: 'Cuidar el parque del barrio es cuidar un bien:',
        o: ['Común', 'Privado', 'Ajeno sin valor', 'Personal'],
        r: 'Común',
      },
      {
        p: 'Ser transparente en la directiva del curso es:',
        o: [
          'Mostrar a todos en qué se gastó el dinero',
          'Esconder las cuentas',
          'Gastarlo sin decir',
          'No anotar nada',
        ],
        r: 'Mostrar a todos en qué se gastó el dinero',
      },
      {
        p: 'La justicia social busca que:',
        o: [
          'Todos tengan acceso a salud, educación y trabajo',
          'Sólo unos vivan bien',
          'Nadie trabaje',
          'Se castigue a todos',
        ],
        r: 'Todos tengan acceso a salud, educación y trabajo',
      },
    ],
  },
  {
    id: 'diversidad',
    nombre: 'Diversidad cultural y libertad de creencias',
    fuertes: [/diversidad religiosa/, /diversidad cultural/, /somos iguales y diversos/],
    preguntas: [
      {
        p: 'Según la Constitución, en Bolivia el Estado:',
        o: [
          'Respeta la libertad de religión y creencias',
          'Obliga a tener una religión',
          'Prohíbe las religiones',
          'Elige la religión de cada familia',
        ],
        r: 'Respeta la libertad de religión y creencias',
      },
      {
        p: 'Si un compañero tiene otra religión o creencia, debo:',
        o: ['Respetarlo', 'Burlarme', 'Obligarlo a cambiar', 'Excluirlo'],
        r: 'Respetarlo',
      },
      {
        p: 'La interculturalidad es:',
        o: [
          'La relación de respeto y aprendizaje entre culturas',
          'Que una cultura borre a otra',
          'Vivir aislados',
          'Un idioma',
        ],
        r: 'La relación de respeto y aprendizaje entre culturas',
      },
      {
        p: 'La intraculturalidad es:',
        o: [
          'Conocer y valorar mi propia cultura',
          'Copiar otras culturas',
          'Olvidar mis raíces',
          'Viajar',
        ],
        r: 'Conocer y valorar mi propia cultura',
      },
      {
        p: 'Bolivia es un Estado:',
        o: ['Plurinacional', 'De una sola cultura', 'Colonial', 'Sin pueblos indígenas'],
        r: 'Plurinacional',
      },
      {
        p: 'Discriminar a alguien por su cultura o color de piel está:',
        o: ['Prohibido por la ley', 'Permitido', 'Bien visto', 'Sin importancia'],
        r: 'Prohibido por la ley',
      },
    ],
  },
  {
    id: 'madre-tierra',
    nombre: 'La interdependencia entre la Madre Tierra y el ser humano',
    fuertes: [/madre tierra y el ser humano/, /interdependencias/],
    preguntas: [
      {
        p: 'Interdependencia significa que la Madre Tierra y el ser humano:',
        o: ['Se necesitan mutuamente', 'No tienen relación', 'Compiten', 'Viven separados'],
        r: 'Se necesitan mutuamente',
      },
      {
        p: 'Si contaminamos el río, también nos dañamos porque:',
        o: [
          'Tomamos y regamos con esa agua',
          'El río se limpia solo siempre',
          'No pasa nada',
          'El agua no se usa',
        ],
        r: 'Tomamos y regamos con esa agua',
      },
      {
        p: 'Una acción responsable con la Madre Tierra es:',
        o: [
          'Reducir, reutilizar y reciclar',
          'Quemar basura',
          'Talar sin replantar',
          'Desperdiciar agua',
        ],
        r: 'Reducir, reutilizar y reciclar',
      },
      {
        p: 'Bolivia tiene una ley de Derechos de la:',
        o: ['Madre Tierra', 'Ciudad', 'Industria', 'Moda'],
        r: 'Madre Tierra',
      },
      {
        p: 'Los alimentos que comemos vienen de:',
        o: ['La tierra y el agua', 'Las máquinas solamente', 'El plástico', 'Ningún lugar'],
        r: 'La tierra y el agua',
      },
      {
        p: 'Plantar un árbol ayuda a:',
        o: ['Todos los seres vivos', 'Nadie', 'Sólo al que lo planta', 'Contaminar'],
        r: 'Todos los seres vivos',
      },
    ],
  },
]

// Un banco por tramo: 1.° a 3.° comparten uno y 4.° a 6.° el otro.
export const VALORES_1 = PRIMEROS
export const VALORES_2 = PRIMEROS
export const VALORES_3 = PRIMEROS
export const VALORES_4 = ULTIMOS
export const VALORES_5 = ULTIMOS
export const VALORES_6 = ULTIMOS
