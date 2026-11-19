/**
 * Tres preguntas para cada texto del cronómetro lector (dueño, 19-11-2026:
 * «que se oculte de nuevo la lectura y que se coloquen 3 preguntas»).
 *
 * Mismo orden que `TEXTOS` en lector.js: PREGUNTAS[grado][nivel][i] son las del
 * texto TEXTOS[grado][nivel][i]. Cada texto trae, en este orden:
 *   1. qué dice (literal: quién, qué, dónde),
 *   2. por qué / para qué (inferencia: no está dicho con esas palabras),
 *   3. de qué trata (idea principal).
 * Cada pregunta: [pregunta, buena, mala, mala]. Las malas son de la misma clase
 * que la buena y CONTRADICEN el texto o no son su tema: nunca «discutibles».
 *
 * Escritas por pdcfaster para este juego, sin IA.
 */
export const PREGUNTAS = {
  1: {
    N: [
      [
        ['¿Cómo se llama el gato?', 'Copo', 'Toby', 'Pelusa'],
        ['¿Dónde duerme Copo?', 'En mi cama', 'En el techo', 'En el patio'],
        ['¿De qué trata?', 'De un gato', 'De un perro', 'De una llama'],
      ],
      [
        ['¿De qué color es la llama?', 'Blanca', 'Negra', 'Café'],
        ['¿Dónde come pasto la llama?', 'En el cerro', 'En la cocina', 'En la escuela'],
        ['¿De qué trata?', 'De la llama de Ana', 'Del gato de Ana', 'De la escuela de Ana'],
      ],
      [
        ['¿Quién hace el pan?', 'Papá', 'La abuela', 'Mi hermano'],
        [
          '¿Por qué huele rico?',
          'Porque el pan sale del horno',
          'Porque llueve',
          'Porque hay flores',
        ],
        ['¿De qué trata?', 'De papá haciendo pan', 'De un sapo', 'De un gato'],
      ],
      [
        ['¿Dónde salta el sapo?', 'En el charco', 'En la cama', 'En el árbol'],
        [
          '¿Por qué se ríe mi hermano?',
          'Porque el sapo salta',
          'Porque llora',
          'Porque tiene sueño',
        ],
        ['¿De qué trata?', 'De un sapo que salta', 'De un pato que nada', 'De un gato que duerme'],
      ],
    ],
    P: [
      [
        ['¿Con quién van a la feria?', 'Con la abuela', 'Con el tío', 'Con la profesora'],
        ['¿Para qué llevo la bolsa?', 'Para llevar el pan', 'Para jugar', 'Para dormir'],
        [
          '¿De qué trata?',
          'De ir a la feria con la abuela',
          'De ir a la escuela',
          'De un perro en el patio',
        ],
      ],
      [
        ['¿Cómo se llama el perro?', 'Toby', 'Copo', 'Luis'],
        [
          '¿Por qué Toby mueve la cola?',
          'Porque está feliz de ver a Luis',
          'Porque tiene frío',
          'Porque está enojado',
        ],
        ['¿De qué trata?', 'Del perro de Luis', 'Del gato de Luis', 'De la feria'],
      ],
      [
        ['¿Qué le tira la niña al pato?', 'Migas de pan', 'Piedras', 'Agua'],
        [
          '¿Por qué el pato come las migas?',
          'Porque tiene hambre',
          'Porque tiene frío',
          'Porque está dormido',
        ],
        [
          '¿De qué trata?',
          'De un pato en el lago',
          'De un sapo en el charco',
          'De una llama en el cerro',
        ],
      ],
    ],
    L: [
      [
        ['¿A quién ayuda Wara?', 'A su mamá', 'A su abuelo', 'A su profesora'],
        [
          '¿Por qué Wara lleva su mochila?',
          'Porque va a la escuela',
          'Porque va a dormir',
          'Porque va a la piscina',
        ],
        ['¿De qué trata?', 'De la mañana de Wara', 'De una fiesta', 'De un perro'],
      ],
      [
        ['¿Qué teje la abuela?', 'Una chompa', 'Un gorro', 'Una manta'],
        [
          '¿Para qué es la chompa?',
          'Para el frío de junio',
          'Para la piscina',
          'Para regalar al perro',
        ],
        [
          '¿De qué trata?',
          'De la chompa que teje la abuela',
          'De un viaje en micro',
          'De la feria',
        ],
      ],
      [
        ['¿Quién me da su asiento?', 'Un señor', 'Una niña', 'El chofer'],
        [
          '¿Por qué digo gracias?',
          'Porque el señor fue amable',
          'Porque estoy enojada',
          'Porque llegué tarde',
        ],
        ['¿De qué trata?', 'De un viaje en el micro', 'De un día en el campo', 'De hacer pan'],
      ],
    ],
  },
  2: {
    N: [
      [
        ['¿Detrás de qué corría Pelusa?', 'De las palomas', 'De los gatos', 'De una pelota'],
        [
          '¿Por qué volvieron a casa corriendo?',
          'Porque empezó a llover',
          'Porque era de noche',
          'Porque tenían hambre',
        ],
        [
          '¿De qué trata?',
          'De Sara y Pelusa en la plaza',
          'De una semilla de haba',
          'De un camión',
        ],
      ],
      [
        ['¿Qué sembraron?', 'Una semilla de haba', 'Una papa', 'Un árbol'],
        [
          '¿Por qué salió la plantita?',
          'Porque la regaron todos los días',
          'Porque la pintaron',
          'Porque la guardaron',
        ],
        [
          '¿De qué trata?',
          'De cómo creció una plantita',
          'De un perro en la plaza',
          'De un viaje a La Paz',
        ],
      ],
      [
        ['¿Qué lleva el tío en su camión?', 'Naranjas', 'Papas', 'Leña'],
        [
          '¿Por qué maneja con cuidado?',
          'Porque el camino tiene muchas curvas',
          'Porque tiene sueño',
          'Porque es de noche',
        ],
        ['¿De qué trata?', 'Del trabajo de mi tío', 'De una feria', 'De un zoológico'],
      ],
    ],
    P: [
      [
        ['¿Qué animal comía frutas?', 'El jucumari', 'El cóndor', 'La vicuña'],
        [
          '¿Por qué le gustaron más los monos?',
          'Porque saltaban de rama en rama',
          'Porque eran flaquitos',
          'Porque tenían alas',
        ],
        [
          '¿De qué trata?',
          'De una visita al zoológico',
          'De una visita al lago',
          'De un día de lluvia',
        ],
      ],
      [
        ['¿Dónde estaba el lápiz?', 'Detrás de su oreja', 'Debajo de la mesa', 'En el patio'],
        [
          '¿Por qué se rió la clase?',
          'Porque el lápiz estaba en su oreja',
          'Porque Tomás se cayó',
          'Porque Tomás cantó',
        ],
        [
          '¿De qué trata?',
          'Del lápiz perdido de Tomás',
          'Del lápiz nuevo de la maestra',
          'De un recreo',
        ],
      ],
      [
        ['¿Qué maíz se usa para el api?', 'Maíz morado', 'Maíz blanco', 'Maíz amarillo'],
        [
          '¿Por qué el api es bueno en las mañanas frías?',
          'Porque es caliente',
          'Porque es dulce',
          'Porque es morado',
        ],
        [
          '¿De qué trata?',
          'De cómo se hace el api',
          'De cómo se hace el pan',
          'De cómo se siembra maíz',
        ],
      ],
    ],
    L: [
      [
        ['¿Quién le enseñó a remar a Inti?', 'Un pescador', 'Su papá', 'Su maestra'],
        [
          '¿Por qué Inti iba a la orilla?',
          'Para ver los botes de totora',
          'Para lavar ropa',
          'Para vender pescado',
        ],
        [
          '¿De qué trata?',
          'De Inti y su sueño de cruzar el lago',
          'De un viaje en avión',
          'De un pescador enojado',
        ],
      ],
      [
        ['¿Qué vende la señora Rosa?', 'Salteñas', 'Api', 'Pan'],
        [
          '¿Por qué ya no le quedan a las diez?',
          'Porque se venden rápido',
          'Porque las regala',
          'Porque se queman',
        ],
        [
          '¿De qué trata?',
          'De las salteñas de la señora Rosa',
          'De la feria del domingo',
          'Del jugo de naranja',
        ],
      ],
    ],
  },
  3: {
    N: [
      [
        [
          '¿De qué se alimentan los colibríes?',
          'Del néctar de las flores',
          'De semillas',
          'De insectos grandes',
        ],
        [
          '¿Por qué casi no se ven sus alas?',
          'Porque las mueven muy rápido',
          'Porque son transparentes',
          'Porque las esconden',
        ],
        [
          '¿De qué trata?',
          'De cómo son los colibríes',
          'De cómo se hace un nido',
          'De las flores del jardín',
        ],
      ],
      [
        ['¿Qué cayó en la tormenta?', 'Granizo', 'Nieve', 'Arena'],
        [
          '¿Por qué las calles parecían cubiertas de nieve?',
          'Por el granizo blanco',
          'Porque nevó',
          'Porque las pintaron',
        ],
        [
          '¿De qué trata?',
          'De una tormenta en la ciudad',
          'De un día de sol',
          'De un viaje a la nieve',
        ],
      ],
    ],
    P: [
      [
        ['¿De dónde son los quesos del mercado?', 'De Paria', 'De Uyuni', 'De Cobija'],
        [
          '¿Por qué las caseras dan yapa?',
          'Para que los clientes vuelvan',
          'Porque les sobra todo',
          'Porque es obligatorio',
        ],
        ['¿De qué trata?', 'Del mercado Rodríguez', 'De una feria de ciencias', 'De una fiesta'],
      ],
      [
        ['¿Cuántas veces se cayó el primer día?', 'Tres', 'Una', 'Diez'],
        [
          '¿Por qué ya no se caía al tercer día?',
          'Porque siguió el consejo y practicó',
          'Porque le compraron otra bici',
          'Porque dejó de intentar',
        ],
        [
          '¿De qué trata?',
          'De Daniel aprendiendo a andar en bicicleta',
          'De una carrera de bicicletas',
          'De una cancha nueva',
        ],
      ],
    ],
    L: [
      [
        ['¿Qué metal hay debajo de la sal?', 'Litio', 'Oro', 'Plata'],
        [
          '¿Por qué el salar parece un espejo cuando llueve?',
          'Porque el agua refleja el cielo',
          'Porque la sal brilla de noche',
          'Porque lo limpian',
        ],
        [
          '¿De qué trata?',
          'Del salar de Uyuni',
          'Del lago Titicaca',
          'De cómo se fabrican baterías',
        ],
      ],
      [
        ['¿Qué mezclaron para el volcán?', 'Bicarbonato y vinagre', 'Agua y sal', 'Harina y leche'],
        [
          '¿Por qué salía la espuma?',
          'Porque se formaba un gas que la empujaba',
          'Porque la calentaron',
          'Porque la soplaron',
        ],
        [
          '¿De qué trata?',
          'Del volcán de la feria de ciencias',
          'De un volcán de verdad',
          'De una clase de cocina',
        ],
      ],
    ],
  },
  4: {
    N: [
      [
        ['¿Dónde vive el jucumari?', 'En los bosques de los Yungas', 'En el salar', 'En el lago'],
        [
          '¿Por qué lo llaman oso de anteojos?',
          'Por las manchas alrededor de sus ojos',
          'Porque ve mal',
          'Porque usa lentes',
        ],
        [
          '¿De qué trata?',
          'Del único oso de Bolivia',
          'De los osos polares',
          'De la miel de abejas',
        ],
      ],
      [
        ['¿Cuándo conviene regar las plantas?', 'En la tarde', 'Al mediodía', 'Nunca'],
        [
          '¿Por qué hay que reparar una cañería que gotea?',
          'Porque se pierde mucha agua',
          'Porque hace ruido',
          'Porque se ve fea',
        ],
        [
          '¿De qué trata?',
          'De cómo cuidar el agua en casa',
          'De cómo lavarse los dientes',
          'De cómo regar un jardín grande',
        ],
      ],
    ],
    P: [
      [
        ['¿Dónde se celebra el Gran Poder?', 'En La Paz', 'En Oruro', 'En Santa Cruz'],
        [
          '¿Por qué el público aplaude todo el día?',
          'Porque la fiesta dura todo el día',
          'Porque le pagan',
          'Porque hace frío',
        ],
        [
          '¿De qué trata?',
          'De la Fiesta del Gran Poder',
          'Del Carnaval de Oruro',
          'De una banda de colegio',
        ],
      ],
      [
        ['¿Cuánto tiempo ahorró?', 'Seis meses', 'Una semana', 'Dos años'],
        [
          '¿Por qué cuidaba tanto el celular?',
          'Porque le costó mucho esfuerzo',
          'Porque era prestado',
          'Porque estaba roto',
        ],
        [
          '¿De qué trata?',
          'De ahorrar para conseguir algo',
          'De pedir un regalo',
          'De arreglar celulares',
        ],
      ],
    ],
    L: [
      [
        ['¿Qué llevan las abejas pegado al cuerpo?', 'Polen', 'Miel', 'Agua'],
        [
          '¿Por qué no hay que usar venenos que las dañen?',
          'Porque sin abejas habría menos frutos',
          'Porque las abejas pican',
          'Porque los venenos son caros',
        ],
        [
          '¿De qué trata?',
          'De por qué las abejas son importantes',
          'De cómo se hace la miel',
          'De las manzanas',
        ],
      ],
      [
        ['¿Qué le ofreció Camila?', 'La mitad de su sándwich', 'Un lápiz', 'Su mochila'],
        [
          '¿Por qué Valeria estaba nerviosa?',
          'Porque no conocía a nadie',
          'Porque olvidó la tarea',
          'Porque llegó tarde',
        ],
        [
          '¿De qué trata?',
          'De cómo nació una amistad',
          'De una pelea en el recreo',
          'De un examen difícil',
        ],
      ],
    ],
  },
  5: {
    N: [
      [
        ['¿Qué se sacaba del cerro Rico?', 'Plata', 'Oro', 'Litio'],
        [
          '¿Por qué las monedas llegaron a Europa y Asia?',
          'Porque la plata de Potosí se llevaba lejos',
          'Porque allí había más minas',
          'Porque se hacían en Europa',
        ],
        [
          '¿De qué trata?',
          'Del cerro Rico de Potosí',
          'Del salar de Uyuni',
          'De los bancos de Europa',
        ],
      ],
      [
        [
          '¿Cuánto sueldo reciben los bomberos voluntarios?',
          'Ninguno',
          'Mucho',
          'Lo mismo que un médico',
        ],
        [
          '¿Por qué hacen ese trabajo?',
          'Porque quieren servir a su comunidad',
          'Porque es fácil',
          'Porque les pagan bien',
        ],
        [
          '¿De qué trata?',
          'Del trabajo de los bomberos voluntarios',
          'De cómo empiezan los incendios',
          'De las inundaciones',
        ],
      ],
    ],
    P: [
      [
        [
          '¿Qué es un chaqueo?',
          'Quemar el monte para sembrar',
          'Cortar árboles para leña',
          'Regar los cultivos',
        ],
        ['¿Por qué el fuego se sale de control?', 'Por el viento', 'Por la lluvia', 'Por el frío'],
        [
          '¿De qué trata?',
          'De los incendios en los bosques del oriente',
          'De cómo sembrar en el oriente',
          'De los animales del zoológico',
        ],
      ],
      [
        [
          '¿Dónde guarda la abuela las cartas?',
          'En una caja',
          'En un cajón del colegio',
          'En el correo',
        ],
        [
          '¿Por qué esperaba al cartero con el corazón apurado?',
          'Porque quería saber del abuelo',
          'Porque le tenía miedo',
          'Porque le debía dinero',
        ],
        [
          '¿De qué trata?',
          'De cómo se comunicaban antes con cartas',
          'De cómo funciona un celular',
          'Del trabajo en la mina',
        ],
      ],
    ],
    L: [
      [
        ['¿Dónde se cultiva la quinua?', 'En el altiplano', 'En la selva', 'En el salar'],
        [
          '¿Por qué algunas familias dejaron de comerla?',
          'Porque su precio subió mucho',
          'Porque ya no crecía',
          'Porque no les gustaba',
        ],
        [
          '¿De qué trata?',
          'De la quinua y lo que pasó con su precio',
          'De cómo cocinar quinua',
          'Del frío del altiplano',
        ],
      ],
      [
        ['¿Qué lugar ganó la votación?', 'Coroico', 'Sorata', 'Ninguno'],
        [
          '¿Por qué la maestra propuso votar?',
          'Porque el curso no se ponía de acuerdo',
          'Porque quería ir a Sorata',
          'Porque era tarde',
        ],
        [
          '¿De qué trata?',
          'De cómo el curso decidió su paseo',
          'De un paseo a una cueva',
          'De una piscina',
        ],
      ],
    ],
  },
  6: {
    N: [
      [
        ['¿Dónde ocurrió la Guerra del Agua?', 'En Cochabamba', 'En La Paz', 'En Tarija'],
        [
          '¿Por qué la gente salió a las calles?',
          'Porque el precio del agua subió demasiado',
          'Porque faltaba luz',
          'Porque celebraban una fiesta',
        ],
        [
          '¿De qué trata?',
          'De la Guerra del Agua del año 2000',
          'De una sequía',
          'De cómo se limpia el agua',
        ],
      ],
      [
        [
          '¿Cómo deben ser las letras de un afiche?',
          'Grandes',
          'Pequeñas',
          'De muchos colores mezclados',
        ],
        [
          '¿Por qué un afiche no debe tener mucho texto?',
          'Porque nadie lo lee',
          'Porque se gasta tinta',
          'Porque está prohibido',
        ],
        [
          '¿De qué trata?',
          'De cómo hacer un buen afiche',
          'De cómo escribir un cuento',
          'De cómo dibujar',
        ],
      ],
    ],
    P: [
      [
        ['¿Qué tenía antes el Chacaltaya?', 'Una pista de esquí', 'Un lago', 'Una mina'],
        [
          '¿Por qué preocupa a los científicos?',
          'Porque las ciudades reciben agua de los glaciares',
          'Porque ya no se puede esquiar',
          'Porque hace más frío',
        ],
        [
          '¿De qué trata?',
          'De los glaciares que se derriten',
          'De los deportes de invierno',
          'De la ciudad de El Alto',
        ],
      ],
      [
        [
          '¿Qué conviene revisar de una noticia?',
          'Quién la escribió y en qué fecha',
          'Cuántos me gusta tiene',
          'De qué color es',
        ],
        [
          '¿Por qué una noticia falsa es peligrosa?',
          'Porque puede asustar o dañar a alguien',
          'Porque es aburrida',
          'Porque es muy larga',
        ],
        [
          '¿De qué trata?',
          'De cómo reconocer noticias falsas',
          'De cómo usar internet más rápido',
          'De cómo escribir noticias',
        ],
      ],
    ],
    L: [
      [
        ['¿En qué departamento está el Madidi?', 'La Paz', 'Santa Cruz', 'Pando'],
        [
          '¿Por qué protegerlo importa a todo el mundo?',
          'Porque sus bosques ayudan a limpiar el aire',
          'Porque tiene minas de plata',
          'Porque es pequeño',
        ],
        [
          '¿De qué trata?',
          'Del Parque Madidi y su riqueza natural',
          'De las montañas nevadas',
          'De los jaguares del zoológico',
        ],
      ],
      [
        [
          '¿Qué le aconsejó su profesora?',
          'Preparar sus ideas y buscar datos',
          'No hablar en el debate',
          'Hablar más rápido',
        ],
        [
          '¿Por qué lo felicitó el jurado?',
          'Porque explicó con argumentos claros',
          'Porque su equipo ganó',
          'Porque habló muy fuerte',
        ],
        [
          '¿De qué trata?',
          'De Mateo venciendo el miedo a hablar',
          'De un equipo que ganó un debate',
          'De una profesora estricta',
        ],
      ],
    ],
  },
}
