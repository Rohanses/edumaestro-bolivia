/**
 * Más textos para las lecturas y relatos de 2.° a 6.° de Primaria (revisión de
 * calidad, 30-12-2026). Con dos textos por nivel el niño los memorizaba en dos
 * días; con cinco, la ronda cambia. Cada texto trabaja la misma habilidad que
 * su banco (idea principal, hecho u opinión, propósito…) y los lugares rotan
 * entre altiplano, valles, llanos, Amazonía y Chaco.
 * Formato: { t, q: [[pregunta, correcta, [malas]]] } (generadoresMas.js).
 */
const L = (t, ...q) => ({ t, q })

export const LECTURAS_NUEVAS = {
  // 2.° · comprensión oral: quién, dónde, qué pasó; orden; pasos.
  'cyl-2-co-f0': {
    N: [
      L(
        'Hoy Kevin fue al río con su tío. Pescaron un pez grande y lo cocinaron en la casa.',
        ['¿Con quién fue Kevin?', 'Con su tío', ['Con su mamá', 'Solo']],
        ['¿A dónde fueron?', 'Al río', ['Al cerro', 'A la feria']],
        ['¿Qué pescaron?', 'Un pez grande', ['Una rana', 'Un pato']],
      ),
      L(
        'En la mañana, Sara dio maíz a las gallinas. Después juntó tres huevos.',
        ['¿Qué dio Sara a las gallinas?', 'Maíz', ['Pan', 'Agua']],
        ['¿Cuántos huevos juntó?', 'Tres', ['Dos', 'Diez']],
        ['¿Cuándo pasó?', 'En la mañana', ['En la noche', 'Ayer']],
      ),
      L(
        'El perro Chato se metió al barro. Luis lo bañó con agua tibia y jabón.',
        ['¿Dónde se metió Chato?', 'Al barro', ['Al río', 'A la cama']],
        ['¿Quién lo bañó?', 'Luis', ['Chato', 'La abuela']],
        ['¿Con qué lo bañó?', 'Agua tibia y jabón', ['Leche', 'Arena']],
      ),
    ],
    P: [
      L(
        'Primero, Nina se lavó las manos. Después peló los plátanos. Al final, los puso en el plato.',
        ['¿Qué hizo primero Nina?', 'Se lavó las manos', ['Peló los plátanos', 'Comió']],
        ['¿Qué peló?', 'Plátanos', ['Papas', 'Naranjas']],
        ['¿Qué hizo al final?', 'Los puso en el plato', ['Se lavó', 'Los botó']],
      ),
      L(
        'Juan subió al micro con su mamá. Bajaron en la plaza. Luego compraron un helado.',
        ['¿En qué subió Juan?', 'En un micro', ['En un bote', 'En un caballo']],
        ['¿Dónde bajaron?', 'En la plaza', ['En el río', 'En la escuela']],
        ['¿Qué hicieron después?', 'Compraron un helado', ['Durmieron', 'Jugaron fútbol']],
      ),
      L(
        'La llama de Rosa se escapó al cerro. Rosa la llamó y le mostró pasto. La llama volvió despacio.',
        ['¿A dónde se escapó la llama?', 'Al cerro', ['Al río', 'A la casa']],
        ['¿Qué le mostró Rosa?', 'Pasto', ['Una pelota', 'Agua']],
        ['¿Cómo volvió la llama?', 'Despacio', ['Corriendo', 'No volvió']],
      ),
    ],
    L: [
      L(
        'Para lavarte los dientes: pon pasta en el cepillo, cepilla arriba y abajo, y enjuaga tu boca con agua.',
        ['¿Qué pones primero en el cepillo?', 'Pasta', ['Agua', 'Jabón']],
        ['¿Cómo cepillas?', 'Arriba y abajo', ['Solo arriba', 'No cepillas']],
        ['¿Qué haces al final?', 'Enjuagar la boca', ['Comer dulce', 'Dormir']],
      ),
      L(
        'Para cruzar la calle: para en la esquina, mira a los dos lados y cruza cuando no vengan autos.',
        ['¿Dónde te paras?', 'En la esquina', ['En el medio', 'En la plaza']],
        ['¿A dónde miras?', 'A los dos lados', ['Al cielo', 'Al suelo']],
        [
          '¿Cuándo cruzas?',
          'Cuando no vienen autos',
          ['Corriendo siempre', 'Con los ojos cerrados'],
        ],
      ),
      L(
        'Mía quería volar su cometa, pero no había viento. Esperó en la loma. Cuando sopló el viento, la cometa subió alto.',
        ['¿Qué quería Mía?', 'Volar su cometa', ['Nadar', 'Dormir']],
        ['¿Qué faltaba al inicio?', 'Viento', ['Hilo', 'Sol']],
        ['¿Qué pasó al final?', 'La cometa subió alto', ['Se rompió', 'Se fue a casa']],
      ),
    ],
  },
  // 2.° · comprensión lectora: datos escritos (N, P) e inferencia simple (L).
  'cyl-2-cl-f0': {
    N: [
      L(
        'Mamá hizo api. El api es morado. Lo tomamos con pastel.',
        ['¿Qué hizo mamá?', 'Api', ['Sopa', 'Jugo']],
        ['¿De qué color es el api?', 'Morado', ['Verde', 'Blanco']],
        ['¿Con qué lo tomamos?', 'Con pastel', ['Con arroz', 'Con queso']],
      ),
      L(
        'El mono Coco vive en la selva. Come plátanos. Duerme en un árbol alto.',
        ['¿Dónde vive Coco?', 'En la selva', ['En la ciudad', 'En el lago']],
        ['¿Qué come?', 'Plátanos', ['Pasto', 'Pan']],
        ['¿Dónde duerme?', 'En un árbol alto', ['En una cueva', 'En el río']],
      ),
      L(
        'Pablo tiene un trompo rojo. Lo hace bailar en el patio.',
        ['¿Qué tiene Pablo?', 'Un trompo', ['Una pelota', 'Un perro']],
        ['¿De qué color es?', 'Rojo', ['Azul', 'Negro']],
        ['¿Dónde lo hace bailar?', 'En el patio', ['En la cama', 'En el micro']],
      ),
    ],
    P: [
      L(
        'En Tarija, la familia de Elena cosecha uvas en marzo. Elena ayuda a llenar las canastas. Su abuelo lleva las uvas al mercado en su camioneta.',
        ['¿Qué cosecha la familia?', 'Uvas', ['Papas', 'Maíz']],
        ['¿En qué mes cosechan?', 'En marzo', ['En julio', 'En diciembre']],
        ['¿Quién lleva las uvas al mercado?', 'El abuelo', ['Elena', 'La vecina']],
      ),
      L(
        'En Riberalta, Samuel va a la escuela en bote. El viaje dura media hora. En el camino ve bufeos rosados en el río.',
        ['¿Cómo va Samuel a la escuela?', 'En bote', ['En bicicleta', 'A pie']],
        ['¿Cuánto dura el viaje?', 'Media hora', ['Un día', 'Un minuto']],
        ['¿Qué ve en el río?', 'Bufeos rosados', ['Vacas', 'Cóndores']],
      ),
      L(
        'El curso de Mariela hizo una fiesta de cumpleaños para la maestra. Llevaron una torta de chocolate. Cantaron y le regalaron una planta.',
        ['¿Para quién fue la fiesta?', 'Para la maestra', ['Para Mariela', 'Para el director']],
        ['¿De qué era la torta?', 'De chocolate', ['De fresa', 'De queso']],
        ['¿Qué le regalaron?', 'Una planta', ['Un libro', 'Un perro']],
      ),
    ],
    L: [
      L(
        'Nicolás llegó a la escuela con la ropa mojada y el paraguas cerrado en la mano. La maestra le dio una toalla.',
        ['¿Qué tiempo hacía?', 'Estaba lloviendo', ['Hacía sol', 'Nevaba arena']],
        ['¿Por qué se mojó Nicolás?', 'No abrió el paraguas', ['Se bañó', 'Jugó con agua']],
        ['¿Cómo es la maestra?', 'Atenta y buena', ['Enojona', 'Distraída']],
      ),
      L(
        'En el Chaco, Teresa vio que su planta de maíz estaba seca y caída. Llenó un balde en el pozo y la regó toda la semana.',
        ['¿Qué le pasaba a la planta?', 'Le faltaba agua', ['Tenía frío', 'Era muy grande']],
        ['¿De dónde sacó agua Teresa?', 'Del pozo', ['Del mar', 'De la nevera']],
        [
          '¿Qué crees que pasó después?',
          'La planta se levantó',
          ['Se volvió piedra', 'Se fue volando'],
        ],
      ),
      L(
        'Benjamín abrió su lonchera y no encontró su sándwich. Su hermanito tenía la boca llena de migas.',
        ['¿Qué buscaba Benjamín?', 'Su sándwich', ['Su lápiz', 'Su gorra']],
        ['¿Quién se lo comió?', 'Su hermanito', ['El perro', 'La maestra']],
        [
          '¿Qué pista lo dice?',
          'La boca llena de migas',
          ['La lonchera abierta', 'El color del pan'],
        ],
      ),
    ],
  },
  // 3.° · comprensión lectora: idea principal.
  'cyl-3-cl-f0': {
    N: [
      L(
        'El jochi es un animal de la Amazonía. Tiene las patas largas y corre muy rápido. Come frutas que caen de los árboles y ayuda a sembrar el bosque con sus semillas.',
        [
          '¿De qué trata principalmente el texto?',
          'Del jochi y cómo vive',
          ['De los árboles', 'De correr rápido'],
        ],
        ['¿Cómo son sus patas?', 'Largas', ['Cortas', 'Gordas']],
        ['¿Qué come?', 'Frutas que caen', ['Peces', 'Pasto seco']],
      ),
      L(
        'La bicicleta es un buen transporte. No contamina el aire, ayuda a estar sano y no gasta gasolina. En muchas ciudades hay sendas solo para bicicletas.',
        [
          '¿De qué trata principalmente el texto?',
          'De las ventajas de la bicicleta',
          ['De la gasolina', 'De las ciudades'],
        ],
        ['¿Qué no hace la bicicleta?', 'Contaminar el aire', ['Andar', 'Tener ruedas']],
        ['¿Qué hay en muchas ciudades?', 'Sendas para bicicletas', ['Ríos', 'Montañas']],
      ),
      L(
        'En las vacaciones, la familia de Iris visitó Samaipata. Vieron el Fuerte, caminaron por el bosque de helechos y comieron duraznos frescos.',
        [
          '¿De qué trata principalmente el texto?',
          'Del paseo de la familia a Samaipata',
          ['De los duraznos', 'De los helechos'],
        ],
        ['¿Qué vieron?', 'El Fuerte', ['El mar', 'Un volcán']],
        ['¿Qué comieron?', 'Duraznos frescos', ['Helado', 'Salteñas']],
      ),
    ],
    P: [
      L(
        'Los murciélagos tienen mala fama, pero ayudan mucho. Comen mosquitos y otros insectos que dañan los cultivos. Algunos llevan polen de flor en flor, como las abejas. Sin ellos, habría más plagas en el campo.',
        [
          '¿Cuál es la idea principal?',
          'Los murciélagos ayudan mucho al campo',
          ['Los murciélagos dan miedo', 'Las abejas llevan polen'],
        ],
        ['¿Qué comen?', 'Mosquitos e insectos', ['Frutas podridas', 'Pasto']],
        ['¿Qué pasaría sin ellos?', 'Habría más plagas', ['Habría más flores', 'Nada']],
      ),
      L(
        'Doña Carmen vende en la feria de Cochabamba desde hace treinta años. Se levanta a las cuatro, ordena sus verduras y saluda a cada cliente por su nombre. Dice que su puesto es como su segunda casa.',
        [
          '¿Cuál es la idea principal?',
          'Doña Carmen quiere mucho su puesto en la feria',
          ['Las verduras son baratas', 'Cochabamba es grande'],
        ],
        ['¿A qué hora se levanta?', 'A las cuatro', ['A las diez', 'A mediodía']],
        ['¿Cómo trata a sus clientes?', 'Los saluda por su nombre', ['No les habla', 'Les grita']],
      ),
      L(
        'En el Chaco llueve poco. Por eso muchas familias guardan el agua de lluvia en atajados, que son pozos grandes cavados en la tierra. Con esa agua dan de beber a sus animales en los meses secos.',
        [
          '¿Cuál es la idea principal?',
          'En el Chaco guardan agua para los meses secos',
          ['Los animales beben mucho', 'Los pozos son grandes'],
        ],
        ['¿Qué es un atajado?', 'Un pozo grande para el agua', ['Un río', 'Una casa']],
        ['¿Para qué usan esa agua?', 'Para sus animales', ['Para nadar', 'Para venderla']],
      ),
    ],
    L: [
      L(
        'Las abuelas de Charazani conocen muchas plantas que curan. La muña calma el dolor de estómago y la wira wira ayuda con la tos. Por eso, muchos médicos visitan la región para aprender de ellas y cuidar ese saber.',
        [
          '¿Cuál es la idea principal?',
          'Las abuelas de Charazani saben curar con plantas',
          ['La tos es mala', 'Los médicos viajan mucho'],
        ],
        ['¿Para qué sirve la muña?', 'Para el dolor de estómago', ['Para la tos', 'Para dormir']],
        [
          '¿Por qué los médicos visitan la región?',
          'Para aprender de las abuelas',
          ['Para vender plantas', 'Para pasear'],
        ],
      ),
      L(
        'Hace años, el río de la comunidad estaba lleno de basura. Los niños de la escuela hicieron carteles y juntaron a los vecinos para limpiarlo cada mes. Gracias a ese trabajo, hoy los peces volvieron y la gente se baña otra vez.',
        [
          '¿Cuál es la idea principal?',
          'Los niños lograron limpiar el río',
          ['Los peces nadan', 'Los carteles son bonitos'],
        ],
        ['¿Qué hicieron los niños?', 'Carteles y limpiezas cada mes', ['Nada', 'Un partido']],
        [
          '¿Por qué volvieron los peces?',
          'Gracias a la limpieza del río',
          ['Porque llovió', 'Porque los compraron'],
        ],
      ),
      L(
        'La totora crece en las orillas del lago Titicaca. Con ella, los uros hacen sus casas, sus botes y hasta islas flotantes. Como la totora se pudre con el agua, cada pocas semanas ponen capas nuevas. Así sus islas siguen flotando.',
        [
          '¿Cuál es la idea principal?',
          'Con la totora se construye la vida en el lago',
          ['El lago es grande', 'Los botes son rápidos'],
        ],
        ['¿Qué hacen con la totora?', 'Casas, botes e islas', ['Ropa y zapatos', 'Pan']],
        [
          '¿Por qué ponen capas nuevas?',
          'Porque la totora se pudre',
          ['Porque es bonita', 'Para venderla'],
        ],
      ),
    ],
  },
  // 3.° · comprensión oral: idea central de un relato.
  'cyl-3-co-f0': {
    N: [
      L(
        'Pedro no sabía nadar y le daba miedo el río. Su prima lo enseñó despacito en la orilla, tomándole las manos. Al final del verano, Pedro ya nadaba solo y feliz.',
        [
          '¿De qué se trató el relato?',
          'De cómo Pedro aprendió a nadar',
          ['De un pez', 'De una lluvia'],
        ],
        ['¿Quién lo enseñó?', 'Su prima', ['Su perro', 'El profesor']],
        ['¿Cómo terminó Pedro?', 'Nadaba solo y feliz', ['Seguía con miedo', 'Se fue']],
      ),
      L(
        'A Camila se le cayó su primer diente en la escuela. Lo envolvió en un papel y lo guardó en su mochila. En la noche, su mamá le contó que ya estaba creciendo.',
        [
          '¿De qué se trató el relato?',
          'Del primer diente que se le cayó a Camila',
          ['De una mochila nueva', 'De un dentista'],
        ],
        ['¿Dónde se le cayó?', 'En la escuela', ['En el parque', 'En la cama']],
        ['¿Dónde lo guardó?', 'En su mochila', ['En el bolsillo', 'En la basura']],
      ),
      L(
        'El gato Michi subió a un árbol alto y no podía bajar. Lloraba fuerte. Los bomberos llegaron con una escalera y lo bajaron. La dueña les dio las gracias con un abrazo.',
        [
          '¿De qué se trató el relato?',
          'Del rescate del gato Michi',
          ['De un incendio', 'De un árbol que cayó'],
        ],
        ['¿Quiénes lo bajaron?', 'Los bomberos', ['Los niños', 'Un perro']],
        ['¿Con qué lo bajaron?', 'Con una escalera', ['Con una soga', 'Con un globo']],
      ),
    ],
    P: [
      L(
        'En la comunidad de Andrés se secó el pozo. Los vecinos se reunieron y decidieron cavar uno nuevo entre todos. Unos cavaban, otros llevaban comida y los niños cargaban piedras pequeñas. En una semana tenían agua otra vez.',
        [
          '¿Cuál es la idea central?',
          'La comunidad trabajó junta y consiguió agua',
          ['Los niños cargan piedras', 'El pozo era viejo'],
        ],
        ['¿Qué hacían los niños?', 'Cargaban piedras pequeñas', ['Dormían', 'Jugaban fútbol']],
        ['¿Cuánto tardaron?', 'Una semana', ['Un año', 'Un día']],
      ),
      L(
        'Fabiola tenía vergüenza de bailar en la entrada folclórica. Su abuela le contó que ella bailaba morenada desde niña y le enseñó los pasos en el patio. El día de la entrada, Fabiola bailó sonriendo junto a su abuela.',
        [
          '¿Cuál es la idea central?',
          'Con ayuda de su abuela, Fabiola venció su vergüenza',
          ['La morenada es antigua', 'El patio era grande'],
        ],
        ['¿Qué sentía Fabiola al inicio?', 'Vergüenza', ['Alegría', 'Hambre']],
        ['¿Qué danza bailaba la abuela?', 'Morenada', ['Cueca', 'Tinku']],
      ),
      L(
        'En Trinidad, el curso de Óscar encontró un pichón de paraba caído. No lo tocaron con las manos. Llamaron a un guardaparque, que lo llevó a un refugio. Meses después, la paraba voló libre otra vez.',
        [
          '¿Cuál es la idea central?',
          'El curso ayudó a salvar a una paraba',
          ['Las parabas son grandes', 'Trinidad es calurosa'],
        ],
        ['¿A quién llamaron?', 'A un guardaparque', ['A un vendedor', 'A la policía']],
        ['¿Qué pasó al final?', 'La paraba voló libre', ['Se la quedaron', 'Se escapó al río']],
      ),
    ],
    L: [
      L(
        'Ariel siempre llegaba tarde a la escuela porque se quedaba dormido. Un día perdió la excursión al museo. Esa noche armó su mochila antes de dormir y pidió a su papá un despertador. Desde entonces, fue el primero en llegar.',
        [
          '¿Cuál es la idea central?',
          'Ariel aprendió a organizarse para llegar a tiempo',
          ['El museo es bonito', 'El papá compró algo'],
        ],
        [
          '¿Cuál era el problema?',
          'Se quedaba dormido',
          ['No tenía mochila', 'Vivía lejos del museo'],
        ],
        [
          '¿Cómo lo resolvió?',
          'Armó su mochila y usó despertador',
          ['Dejó de ir a la escuela', 'Durmió en la escuela'],
        ],
      ),
      L(
        'En Villa Montes, la tienda de doña Elsa no tenía clientes porque vendía lo mismo que todos. Su hija le propuso preparar jugo de mistol, una fruta del Chaco. La gente empezó a hacer fila para probarlo y la tienda se llenó.',
        [
          '¿Cuál es la idea central?',
          'Una idea nueva salvó la tienda de doña Elsa',
          ['El mistol es una fruta', 'Las filas son largas'],
        ],
        ['¿Cuál era el problema?', 'No tenía clientes', ['No tenía agua', 'Se le quemó la tienda']],
        ['¿Quién tuvo la idea?', 'Su hija', ['Un cliente', 'El alcalde']],
      ),
      L(
        'Los niños de Copacabana querían jugar fútbol, pero la cancha estaba llena de piedras. En lugar de quejarse, cada tarde sacaron unas cuantas en carretilla. Al mes la cancha estaba lista y organizaron un campeonato con los vecinos.',
        [
          '¿Cuál es la idea central?',
          'Con esfuerzo, los niños arreglaron su cancha',
          ['Copacabana está en el lago', 'Las carretillas son útiles'],
        ],
        ['¿Cuál era el problema?', 'La cancha tenía piedras', ['No tenían pelota', 'Llovía mucho']],
        [
          '¿Qué hicieron al final?',
          'Un campeonato con los vecinos',
          ['Vendieron la cancha', 'Se fueron a otra'],
        ],
      ),
    ],
  },
  // 4.° · comprensión oral: emociones, información importante.
  'cyl-4-co-f0': {
    N: [
      L(
        'Cuando Mateo vio que su perrito volvía a casa después de dos días perdido, corrió a abrazarlo y no paraba de reír.',
        ['¿Cómo se sintió Mateo?', 'Muy feliz', ['Triste', 'Enojado']],
        ['¿Cuánto tiempo estuvo perdido el perrito?', 'Dos días', ['Un año', 'Una hora']],
        [
          '¿Qué palabras muestran lo que sentía?',
          'No paraba de reír',
          ['Volvía a casa', 'Dos días'],
        ],
      ),
      L(
        'Alejandra escuchó un trueno fuerte en la noche. Se tapó con la frazada hasta la cabeza y llamó a su mamá con la voz temblando.',
        ['¿Cómo se sintió Alejandra?', 'Asustada', ['Alegre', 'Aburrida']],
        ['¿Qué escuchó?', 'Un trueno', ['Música', 'Un perro']],
        ['¿Qué muestra su miedo?', 'La voz temblando', ['La frazada', 'La noche']],
      ),
      L(
        'Su hermano rompió el dibujo que Noemí había hecho para el concurso. Noemí apretó los puños y salió del cuarto dando un portazo.',
        ['¿Cómo se sintió Noemí?', 'Enojada', ['Feliz', 'Tranquila']],
        ['¿Qué rompió el hermano?', 'Su dibujo', ['Su muñeca', 'La ventana']],
        ['¿Qué muestra su enojo?', 'Apretó los puños', ['El concurso', 'El cuarto']],
      ),
    ],
    P: [
      L(
        'El director avisó: el viernes habrá una feria de ciencias en el coliseo. Cada curso presentará un experimento. Los padres están invitados desde las nueve de la mañana.',
        ['¿Qué habrá el viernes?', 'Una feria de ciencias', ['Un partido', 'Un examen']],
        ['¿Dónde será?', 'En el coliseo', ['En el aula', 'En la plaza']],
        [
          '¿Desde qué hora pueden ir los padres?',
          'Desde las nueve',
          ['Desde las tres', 'Desde la noche'],
        ],
      ),
      L(
        'Mi tía vive en Cobija. Cuenta que allí llueve casi todos los días en verano y que las calles se llenan de charcos. Por eso todos tienen botas de goma en la puerta.',
        ['¿Dónde vive la tía?', 'En Cobija', ['En Oruro', 'En Potosí']],
        ['¿Qué pasa en verano?', 'Llueve casi todos los días', ['Nieva', 'No llueve nunca']],
        ['¿Qué tienen todos en la puerta?', 'Botas de goma', ['Bicicletas', 'Paraguas rotos']],
      ),
      L(
        'Mañana se cortará el agua de siete a doce en la zona sur, por un arreglo de cañerías. Se pide llenar baldes hoy en la noche.',
        [
          '¿Por qué se cortará el agua?',
          'Por un arreglo de cañerías',
          ['Porque llueve', 'Por una fiesta'],
        ],
        ['¿De qué hora a qué hora?', 'De siete a doce', ['Todo el día', 'De doce a siete']],
        ['¿Qué se pide?', 'Llenar baldes hoy', ['Comprar agua', 'No bañarse nunca']],
      ),
    ],
    L: [
      L(
        'La enfermera de la posta explicó: si un niño tiene diarrea, hay que darle mucho líquido, como suero o agua hervida, para que no se deshidrate. Si tiene fiebre alta o no quiere comer, hay que llevarlo al centro de salud.',
        [
          '¿Qué es lo más importante con la diarrea?',
          'Darle mucho líquido',
          ['Darle dulces', 'Que corra'],
        ],
        ['¿Qué líquido recomienda?', 'Suero o agua hervida', ['Gaseosa', 'Café']],
        [
          '¿Cuándo hay que ir al centro de salud?',
          'Si tiene fiebre alta',
          ['Si quiere jugar', 'Nunca'],
        ],
      ),
      L(
        'Gustavo perdió la final de ajedrez. Primero se quedó serio, pero luego dio la mano a su rival y le pidió que le enseñara la jugada con la que le ganó.',
        ['¿Cómo se sintió primero Gustavo?', 'Desanimado', ['Muy alegre', 'Asustado']],
        [
          '¿Qué hizo después?',
          'Dio la mano y pidió aprender',
          ['Rompió el tablero', 'Se fue llorando'],
        ],
        [
          '¿Qué muestra Gustavo?',
          'Que sabe perder y aprender',
          ['Que es tramposo', 'Que no le gusta el ajedrez'],
        ],
      ),
      L(
        'En el Parque Noel Kempff Mercado hay cataratas, sabanas y bosques. Para visitarlo hay que ir con un guía, llevar repelente y no dar comida a los animales, porque se enferman.',
        ['¿Con quién hay que ir?', 'Con un guía', ['Solo', 'Con un perro']],
        ['¿Qué hay que llevar?', 'Repelente', ['Una radio', 'Dulces para los monos']],
        [
          '¿Por qué no dar comida a los animales?',
          'Porque se enferman',
          ['Porque es caro', 'Porque se ponen gordos'],
        ],
      ),
    ],
  },
  // 4.° · comprensión lectora: literal, inferencia, opinión.
  'cyl-4-cl-f0': {
    N: [
      L(
        'El cóndor es el ave voladora más grande de los Andes. Sus alas abiertas miden hasta tres metros. Vive en las rocas altas y come animales muertos.',
        ['¿Cuánto miden sus alas?', 'Hasta tres metros', ['Un metro', 'Diez metros']],
        ['¿Dónde vive?', 'En las rocas altas', ['En el río', 'En la selva baja']],
        ['¿Qué come?', 'Animales muertos', ['Frutas', 'Semillas']],
      ),
      L(
        'El majadito es un plato de Santa Cruz. Se prepara con arroz, charque y plátano frito. Muchas familias le ponen un huevo frito encima.',
        ['¿De dónde es el majadito?', 'De Santa Cruz', ['De Oruro', 'De Potosí']],
        ['¿Con qué se prepara?', 'Arroz, charque y plátano', ['Papa y queso', 'Fideo y pollo']],
        ['¿Qué le ponen encima?', 'Un huevo frito', ['Mermelada', 'Helado']],
      ),
      L(
        'La Puerta del Sol está en Tiwanaku. Es de una sola piedra grande y tiene figuras talladas. La hicieron hace más de mil años.',
        ['¿Dónde está la Puerta del Sol?', 'En Tiwanaku', ['En Sucre', 'En Cobija']],
        ['¿De qué está hecha?', 'De una sola piedra', ['De madera', 'De adobe']],
        ['¿Cuándo la hicieron?', 'Hace más de mil años', ['El año pasado', 'Hace diez años']],
      ),
    ],
    P: [
      L(
        'Cuando Erwin volvió del patio, su cuaderno estaba en el suelo, mojado, y la ventana abierta golpeaba con el viento.',
        [
          '¿Qué pasó con el cuaderno?',
          'El viento lo tiró y se mojó',
          ['Alguien lo robó', 'Erwin lo pintó'],
        ],
        ['¿Qué tiempo hacía?', 'Había viento y lluvia', ['Sol sin viento', 'Hacía calor seco']],
        ['¿Qué debió hacer Erwin?', 'Cerrar la ventana', ['Abrir la puerta', 'Botar el cuaderno']],
      ),
      L(
        'Doña Rosa miró el reloj, se puso su sombrero y caminó rápido a la parada. El micro ya estaba arrancando.',
        ['¿Qué le preocupaba a doña Rosa?', 'Llegar tarde', ['El frío', 'Su sombrero']],
        [
          '¿Por qué caminó rápido?',
          'Para alcanzar el micro',
          ['Para hacer ejercicio', 'Porque la seguían'],
        ],
        [
          '¿Qué crees que pasó?',
          'Corrió para subir al micro',
          ['Se fue a dormir', 'Compró un auto'],
        ],
      ),
      L(
        'En la mañana, el jardín estaba blanco y los charcos tenían una capa dura. Las plantas pequeñas amanecieron quemadas.',
        ['¿Qué pasó en la noche?', 'Cayó una helada', ['Hizo mucho calor', 'Hubo un incendio']],
        ['¿Qué era la capa dura?', 'Hielo', ['Vidrio', 'Plástico']],
        [
          '¿Dónde pasa esto más seguido?',
          'En el altiplano',
          ['En la Amazonía', 'En el Chaco en verano'],
        ],
      ),
    ],
    L: [
      L(
        'En algunos colegios de Tarija se prohibió vender gaseosas en el recreo. Ahora venden jugos de fruta y refrescos de linaza. Algunos estudiantes reclamaron al principio, pero luego se acostumbraron.',
        [
          '¿Qué se prohibió?',
          'Vender gaseosas en el recreo',
          ['Jugar en el patio', 'Llevar fruta'],
        ],
        ['¿Qué venden ahora?', 'Jugos de fruta y linaza', ['Dulces', 'Papas fritas']],
        [
          '¿Qué opinas de la medida?',
          'Es buena para la salud',
          ['Es mala, hay que tomar gaseosa', 'No importa lo que comemos'],
        ],
      ),
      L(
        'En la ciudad, muchos perros viven en la calle. Algunas personas los alimentan, pero no los vacunan ni los esterilizan. Así nacen más perros sin hogar cada año.',
        [
          '¿Por qué hay más perros sin hogar?',
          'No los esterilizan',
          ['Porque comen poco', 'Porque llueve'],
        ],
        [
          '¿Qué no hacen algunas personas?',
          'Vacunarlos ni esterilizarlos',
          ['Darles comida', 'Mirarlos'],
        ],
        [
          '¿Qué opinas que conviene hacer?',
          'Adoptar, vacunar y esterilizar',
          ['Abandonar más perros', 'Nada'],
        ],
      ),
      L(
        'Algunos niños de Pando trabajan en la cosecha de castaña en vez de ir a la escuela. Las familias necesitan dinero, pero los niños pierden clases y se cansan mucho.',
        [
          '¿Qué hacen algunos niños?',
          'Trabajan en la cosecha de castaña',
          ['Juegan todo el día', 'Viajan al mar'],
        ],
        ['¿Qué pierden?', 'Clases', ['Dinero', 'La castaña']],
        [
          '¿Qué opinas?',
          'Los niños deben estudiar primero',
          ['Está bien que no estudien', 'Deben trabajar más'],
        ],
      ),
    ],
  },
  // 5.° · comprensión oral: hecho u opinión.
  'cyl-5-co-f0': {
    N: [
      L(
        'Sucre es la capital constitucional de Bolivia. Yo creo que es la ciudad más bonita del país.',
        ['«Sucre es la capital constitucional» es…', 'Un hecho', ['Una opinión']],
        ['«Es la ciudad más bonita» es…', 'Una opinión', ['Un hecho']],
        ['¿Qué palabra muestra la opinión?', 'Creo', ['Capital', 'País']],
      ),
      L(
        'El jaguar vive en los bosques de los llanos. Me parece el animal más elegante de todos.',
        ['«El jaguar vive en los bosques de los llanos» es…', 'Un hecho', ['Una opinión']],
        ['«Es el animal más elegante» es…', 'Una opinión', ['Un hecho']],
        ['¿Dónde vive el jaguar?', 'En los bosques de los llanos', ['En el salar', 'En el lago']],
      ),
      L(
        'El charango tiene diez cuerdas. Para mi abuelo, no hay instrumento más alegre.',
        ['«El charango tiene diez cuerdas» es…', 'Un hecho', ['Una opinión']],
        ['«No hay instrumento más alegre» es…', 'Una opinión', ['Un hecho']],
        ['¿Cuántas cuerdas tiene?', 'Diez', ['Seis', 'Cuatro']],
      ),
    ],
    P: [
      L(
        'La feria del 16 de julio, en El Alto, es una de las más grandes de Sudamérica. Abre los jueves y domingos. Dicen que ahí se encuentra de todo, pero a mí me parece demasiado cansador.',
        ['«Abre los jueves y domingos» es…', 'Un hecho', ['Una opinión']],
        ['«Me parece demasiado cansador» es…', 'Una opinión', ['Un hecho']],
        ['¿Qué días abre la feria?', 'Jueves y domingos', ['Lunes y martes', 'Todos los días']],
      ),
      L(
        'El Illimani mide más de seis mil metros. Desde La Paz se lo ve nevado todo el año. Es, sin duda, la montaña más hermosa del mundo.',
        ['«Mide más de seis mil metros» es…', 'Un hecho', ['Una opinión']],
        ['«La montaña más hermosa del mundo» es…', 'Una opinión', ['Un hecho']],
        ['¿Qué palabras exageran la opinión?', 'Sin duda', ['Seis mil', 'Nevado']],
      ),
      L(
        'En el campeonato del colegio jugaron ocho equipos. Ganó el equipo de sexto. Sus jugadores eran los más simpáticos.',
        ['«Jugaron ocho equipos» es…', 'Un hecho', ['Una opinión']],
        ['«Eran los más simpáticos» es…', 'Una opinión', ['Un hecho']],
        ['¿Qué equipo ganó?', 'El de sexto', ['El de quinto', 'Nadie']],
      ),
    ],
    L: [
      L(
        'Un vendedor dice: «Este jarabe es el mejor del mercado y cura la tos en un día». En la caja dice que se toma cada ocho horas, durante cinco días.',
        [
          '¿Qué dato se puede comprobar?',
          'Se toma cada ocho horas',
          ['Es el mejor', 'Cura en un día'],
        ],
        ['«Es el mejor del mercado» es…', 'Una opinión', ['Un hecho']],
        [
          '¿Qué dice la caja que contradice al vendedor?',
          'Se toma cinco días',
          ['Que es barato', 'Que es rico'],
        ],
      ),
      L(
        'Según el Servicio de Meteorología, en julio de 2025 la temperatura en Uyuni bajó a 15 grados bajo cero. Mi primo dice que es el lugar más frío del planeta.',
        [
          '¿Cuál es el hecho?',
          'Bajó a 15 bajo cero',
          ['Es el más frío del planeta', 'Mi primo dice'],
        ],
        ['¿De dónde sale el dato?', 'Del Servicio de Meteorología', ['De un amigo', 'De un sueño']],
        ['«El lugar más frío del planeta» es…', 'Una opinión', ['Un hecho']],
      ),
      L(
        'Un cartel dice: «Nuestro colegio tiene la mejor banda de La Paz. Ganamos el primer lugar en el concurso de 2024 con 40 músicos».',
        [
          '¿Qué dato se puede comprobar?',
          'Ganó el concurso de 2024',
          ['Es la mejor banda', 'Toca bonito'],
        ],
        ['«La mejor banda de La Paz» es…', 'Una opinión', ['Un hecho']],
        ['¿Cuántos músicos tenía la banda?', 'Cuarenta', ['Cuatro', 'Cuatrocientos']],
      ),
    ],
  },
  // 5.° · comprensión lectora: relacionar con la vida.
  'cyl-5-cl-f0': {
    N: [
      L(
        'Dormir entre nueve y once horas ayuda a los niños a crecer y a aprender. Usar el celular antes de dormir hace que cueste más conciliar el sueño.',
        ['¿Cuántas horas conviene dormir?', 'Entre nueve y once', ['Cuatro', 'Quince']],
        ['¿Qué dificulta el sueño?', 'El celular antes de dormir', ['Leer un libro', 'Cenar']],
        [
          '¿Qué harías tú?',
          'Dejar el celular antes de dormir',
          ['Jugar hasta tarde', 'Dormir tres horas'],
        ],
      ),
      L(
        'Las bolsas plásticas tardan cientos de años en desaparecer. Llevar una bolsa de tela o un aguayo a la feria evita usar muchas bolsas al mes.',
        ['¿Cuánto tarda una bolsa plástica?', 'Cientos de años', ['Un día', 'Un mes']],
        [
          '¿Qué se puede llevar a la feria?',
          'Una bolsa de tela o aguayo',
          ['Más bolsas plásticas', 'Nada'],
        ],
        [
          '¿Qué harías la próxima vez?',
          'Llevar mi bolsa de tela',
          ['Pedir tres bolsas', 'Botarlas al río'],
        ],
      ),
      L(
        'Desayunar antes de ir a la escuela da energía para atender en clase. Un buen desayuno puede ser api, pan con queso o una fruta.',
        [
          '¿Para qué sirve desayunar?',
          'Para tener energía en clase',
          ['Para dormir', 'Para jugar al celular'],
        ],
        ['¿Qué es un buen desayuno?', 'Api, pan con queso o fruta', ['Solo gaseosa', 'Dulces']],
        [
          '¿Qué harías mañana?',
          'Desayunar antes de salir',
          ['Saltarme el desayuno', 'Comer solo chicle'],
        ],
      ),
    ],
    P: [
      L(
        'Las wiphalas y los aguayos tienen colores que cuentan historias. En el aguayo, los dibujos muestran animales, cerros y estrellas de la comunidad. Cada tejedora pone en él lo que ve a su alrededor.',
        [
          '¿Qué muestran los dibujos del aguayo?',
          'Animales, cerros y estrellas',
          ['Autos', 'Edificios'],
        ],
        ['¿Qué pone cada tejedora?', 'Lo que ve a su alrededor', ['Lo que le dicen', 'Nada']],
        [
          '¿Qué dibujarías en tu aguayo?',
          'Lo que hay en mi comunidad',
          ['Algo que no conozco', 'Nada'],
        ],
      ),
      L(
        'En las ciudades, cada familia produce casi un kilo de basura al día. Si se separa lo orgánico, puede volverse abono para las plantas.',
        ['¿Cuánta basura produce una familia al día?', 'Casi un kilo', ['Cien kilos', 'Nada']],
        ['¿En qué se puede volver lo orgánico?', 'En abono', ['En plástico', 'En vidrio']],
        [
          '¿Cómo lo aplicarías en casa?',
          'Separando la basura orgánica',
          ['Mezclando todo', 'Quemándola'],
        ],
      ),
      L(
        'La Defensoría de la Niñez atiende gratis a niños que sufren maltrato. Se puede llamar al 156 o ir a la oficina del municipio.',
        ['¿A qué número se puede llamar?', 'Al 156', ['Al 110', 'Al 911']],
        ['¿Cuánto cuesta la atención?', 'Es gratis', ['100 bolivianos', 'Depende']],
        [
          'Si un amigo sufre maltrato, ¿qué harías?',
          'Avisar a la Defensoría',
          ['Callar', 'Burlarme'],
        ],
      ),
    ],
    L: [
      L(
        'En Bolivia, más de la mitad de los accidentes de tránsito pasan por exceso de velocidad o por manejar después de tomar alcohol. Usar el cinturón reduce mucho el riesgo de morir en un choque.',
        [
          '¿Por qué pasan muchos accidentes?',
          'Por velocidad o alcohol',
          ['Por la lluvia', 'Por los semáforos'],
        ],
        ['¿Qué reduce el riesgo?', 'Usar el cinturón', ['Ir más rápido', 'Sacar la cabeza']],
        [
          'Si un adulto maneja después de tomar, ¿qué harías?',
          'No subir y avisar a otro adulto',
          ['Subir igual', 'Pedir que vaya rápido'],
        ],
      ),
      L(
        'Un estudio en escuelas de Cochabamba mostró que los niños que leen 20 minutos al día entienden mejor los problemas de matemática. No importa si leen cuentos, revistas o historietas.',
        ['¿Cuánto leían los niños del estudio?', '20 minutos al día', ['Dos horas', 'Nada']],
        ['¿En qué mejoraron?', 'En problemas de matemática', ['En fútbol', 'En dormir']],
        ['¿Cómo lo usarías?', 'Leer algo cada día', ['Leer solo una vez al año', 'Dejar de leer']],
      ),
      L(
        'En el Chaco, muchas familias crían cabras porque aguantan la sequía. Pero si hay demasiadas cabras en un lugar, comen todo el pasto y la tierra se vuelve desierto.',
        [
          '¿Por qué crían cabras?',
          'Porque aguantan la sequía',
          ['Porque vuelan', 'Porque comen poco pasto siempre'],
        ],
        [
          '¿Qué pasa si hay demasiadas?',
          'La tierra se vuelve desierto',
          ['Llueve más', 'Crecen árboles'],
        ],
        ['¿Qué propondrías?', 'Criar cabras sin pasarse', ['Criar miles más', 'Quemar el pasto']],
      ),
    ],
  },
  // 6.° · comprensión oral: propósito y confianza del mensaje.
  'cyl-6-co-f0': {
    N: [
      L(
        '¡Últimos días! Zapatillas Rayo: corre más rápido que nunca. ¡Con ellas ganarás todas tus carreras!',
        [
          '¿Qué quiere el mensaje?',
          'Vender zapatillas',
          ['Informar del clima', 'Contar un cuento'],
        ],
        ['¿Qué promete?', 'Ganar todas las carreras', ['Que son baratas', 'Que duran años']],
        [
          '¿Es creíble la promesa?',
          'No, nadie gana siempre',
          ['Sí, siempre', 'Sí, porque lo dicen'],
        ],
      ),
      L(
        'Había una vez una tortuga que quería conocer el mar. Caminó durante años y, cuando llegó, descubrió que el viaje había sido lo mejor.',
        [
          '¿Qué quiere el mensaje?',
          'Entretener con un cuento',
          ['Vender tortugas', 'Informar del mar'],
        ],
        ['¿Qué quería la tortuga?', 'Conocer el mar', ['Comer', 'Volar']],
        ['¿Qué enseña?', 'El camino también importa', ['Hay que correr', 'El mar es feo']],
      ),
      L(
        'La biblioteca municipal atiende de lunes a viernes, de ocho a seis. Prestar libros es gratis con tu carnet escolar.',
        ['¿Qué quiere el mensaje?', 'Informar', ['Vender libros', 'Contar un chiste']],
        ['¿Qué necesitas para prestarte libros?', 'Tu carnet escolar', ['Dinero', 'Una carta']],
        ['¿Qué días atiende?', 'De lunes a viernes', ['Solo domingos', 'Nunca']],
      ),
    ],
    P: [
      L(
        'Vecinos: el sábado haremos una minga para limpiar el canal de riego. Cada familia traiga una pala. Si el canal se tapa, perderemos la cosecha.',
        [
          '¿Qué quiere el mensaje?',
          'Convocar a limpiar el canal',
          ['Vender palas', 'Contar una historia'],
        ],
        ['¿Qué deben llevar?', 'Una pala', ['Comida', 'Dinero']],
        ['¿Qué razón da?', 'Se puede perder la cosecha', ['Es divertido', 'Lo pidió un artista']],
      ),
      L(
        'Una influencer dice: «Uso esta crema y mi piel está perfecta. Cómprala con mi código». No dice si le pagan por decirlo.',
        ['¿Qué quiere el mensaje?', 'Vender una crema', ['Informar de salud', 'Entretener']],
        ['¿Qué no dice?', 'Si le pagan por decirlo', ['Su nombre', 'Que usa crema']],
        ['¿Es confiable?', 'Poco, puede ser publicidad pagada', ['Mucho, es famosa', 'Totalmente']],
      ),
      L(
        'La radio informa: por las lluvias, el camino a los Yungas tiene derrumbes. Tránsito pide no viajar de noche y esperar el reporte de mañana.',
        ['¿Qué quiere el mensaje?', 'Informar y prevenir', ['Vender pasajes', 'Contar un cuento']],
        ['¿Qué problema hay?', 'Derrumbes en el camino', ['Nieve', 'Una fiesta']],
        ['¿Qué pide Tránsito?', 'No viajar de noche', ['Viajar rápido', 'Ir en bicicleta']],
      ),
    ],
    L: [
      L(
        'Un mensaje en el grupo dice: «¡Mañana suspenden las clases en todo el país! Reenvía a todos». No tiene firma ni enlace al Ministerio.',
        ['¿Qué falta en el mensaje?', 'Firma y fuente oficial', ['Emojis', 'Colores']],
        [
          '¿Qué deberías hacer?',
          'Verificar en la página oficial',
          ['Reenviarlo a todos', 'Faltar a clases'],
        ],
        ['El mensaje es…', 'Poco confiable', ['Muy confiable', 'Oficial']],
      ),
      L(
        'El alcalde dijo: plantaremos mil árboles este año. Presentó el lugar, el presupuesto y los viveros que darán los plantines.',
        ['¿Qué propone el alcalde?', 'Plantar mil árboles', ['Cortar árboles', 'Hacer una cancha']],
        [
          '¿Qué da para que le crean?',
          'Lugar, presupuesto y viveros',
          ['Solo su palabra', 'Una canción'],
        ],
        [
          'Su propuesta es…',
          'Creíble, da detalles',
          ['Poco creíble, no explica nada', 'Un chiste'],
        ],
      ),
      L(
        'Un video afirma que la Luna está hecha de queso, y que lo saben «los científicos». No dice qué científicos ni muestra estudios.',
        ['¿Qué falta?', 'Qué científicos y qué estudios', ['Música', 'Más risas']],
        ['¿Qué deberías hacer?', 'Buscar fuentes confiables', ['Creerlo', 'Compartirlo']],
        ['El mensaje es…', 'Falso y sin pruebas', ['Científico', 'Muy confiable']],
      ),
    ],
  },
  // 6.° · comprensión lectora: tipo de texto, idea principal, argumentos.
  'cyl-6-cl-f0': {
    N: [
      L(
        'Se busca perro perdido. Es café, pequeño y responde al nombre de Toby. Se perdió en la zona de Sopocachi. Si lo ves, llama al 71234567.',
        ['¿Qué tipo de texto es?', 'Un aviso', ['Un cuento', 'Una receta']],
        [
          '¿Para qué fue escrito?',
          'Para encontrar al perro',
          ['Para vender perros', 'Para opinar'],
        ],
        ['¿Cómo se llama el perro?', 'Toby', ['Sopocachi', 'Café']],
      ),
      L(
        'Las nubes viajan / sobre el Illimani, / blancas como lana / de una llama del cielo.',
        ['¿Qué tipo de texto es?', 'Un poema', ['Una noticia', 'Una receta']],
        ['¿Con qué compara las nubes?', 'Con lana de llama', ['Con algodón', 'Con humo']],
        [
          '¿Para qué fue escrito?',
          'Para expresar belleza',
          ['Para informar del clima', 'Para vender lana'],
        ],
      ),
      L(
        'Ayer, en Rurrenabaque, el río Beni subió dos metros por las lluvias. Las autoridades trasladaron a 30 familias a la escuela del pueblo.',
        ['¿Qué tipo de texto es?', 'Una noticia', ['Un poema', 'Un instructivo']],
        ['¿Qué pasó con el río?', 'Subió dos metros', ['Se secó', 'Se congeló']],
        ['¿A dónde llevaron a las familias?', 'A la escuela del pueblo', ['A un hotel', 'Al río']],
      ),
    ],
    P: [
      L(
        'El tinku es un encuentro ritual del norte de Potosí. Las comunidades se reúnen para bailar, cantar y pelear con reglas. Se cree que la sangre derramada fertiliza la tierra. Hoy también se baila como danza en las entradas folclóricas.',
        [
          '¿Cuál es la idea principal?',
          'El tinku es un ritual que también es danza',
          ['La sangre es roja', 'Potosí es frío'],
        ],
        ['¿Dónde se hace?', 'En el norte de Potosí', ['En Pando', 'En Tarija']],
        [
          '¿Cómo está organizado el texto?',
          'Qué es, qué se cree y cómo es hoy',
          ['Ingredientes y pasos', 'Saludo y despedida'],
        ],
      ),
      L(
        'Las lagunas de colores de Sud Lípez, como la Colorada y la Verde, deben su color a algas y minerales. En ellas viven miles de flamencos. Son un atractivo turístico, pero el turismo sin control las contamina.',
        [
          '¿Cuál es la idea principal?',
          'Las lagunas de Sud Lípez son únicas y frágiles',
          ['Los flamencos son rosados', 'El turismo es caro'],
        ],
        ['¿Por qué tienen colores?', 'Por algas y minerales', ['Por la pintura', 'Por el cielo']],
        [
          '¿Qué problema menciona?',
          'El turismo sin control',
          ['Que no hay agua', 'Que hace calor'],
        ],
      ),
      L(
        'Instrucciones para sembrar papa: 1) prepara el surco; 2) pon la semilla cada 30 cm; 3) cubre con tierra y abono; 4) aporca cuando crezca la planta.',
        ['¿Qué tipo de texto es?', 'Un instructivo', ['Un cuento', 'Una carta']],
        ['¿Cada cuánto va la semilla?', 'Cada 30 cm', ['Cada metro', 'Juntas']],
        ['¿Cómo está organizado?', 'En pasos numerados', ['En versos', 'En diálogo']],
      ),
    ],
    L: [
      L(
        'Los colegios deberían enseñar a programar desde primaria. Programar ayuda a resolver problemas paso a paso. Además, cada vez hay más trabajos con computadoras. Algunos dicen que faltan equipos, pero se puede empezar con juegos en papel.',
        [
          '¿Qué busca el texto?',
          'Convencer de enseñar a programar',
          ['Contar un cuento', 'Vender computadoras'],
        ],
        [
          '¿Qué objeción responde?',
          'Que faltan equipos',
          ['Que es aburrido', 'Que es caro el papel'],
        ],
        [
          '¿Las razones apoyan la idea?',
          'Sí, da razones y responde objeciones',
          ['No da razones', 'Habla de otra cosa'],
        ],
      ),
      L(
        'Hay que prohibir los celulares en el colegio porque todos los jóvenes son adictos.',
        [
          '¿Qué busca el texto?',
          'Convencer de prohibir celulares',
          ['Informar el clima', 'Contar una historia'],
        ],
        [
          '¿Qué problema tiene su razón?',
          'Exagera: no todos son adictos',
          ['Da muchos datos', 'Es muy larga'],
        ],
        ['¿Qué le falta?', 'Datos o ejemplos', ['Un título bonito', 'Más palabras difíciles']],
      ),
      L(
        'Un folleto dice: «Visita Tupiza: cañones rojos, cabalgatas y la historia de Butch Cassidy. Hoteles desde Bs 80». No dice cómo llegar.',
        ['¿Qué tipo de texto es?', 'Un folleto turístico', ['Una noticia', 'Un poema']],
        ['¿Qué información falta?', 'Cómo llegar', ['El precio de hoteles', 'Qué visitar']],
        [
          '¿Para qué fue escrito?',
          'Para atraer turistas',
          ['Para enseñar matemática', 'Para opinar de política'],
        ],
      ),
    ],
  },
}
