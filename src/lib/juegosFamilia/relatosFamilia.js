// Relatos para los juegos de Lenguaje (comprensión oral y lectora), 1.° a 6.°.
//
// Cada relato trae TODO lo que necesitan los distintos juegos, para que un mismo
// texto sirva para ordenar, buscar datos, inferir, sentir, titular, decir si algo
// es verdad, entender una palabra y completar una oración. Así cada juego trabaja
// una habilidad distinta del mismo aprendizaje del Anexo 1 (comprensión oral,
// comprensión lectora), sin inventar una lista por cada uno.
//
// Bandas: 1.°-2.°, 3.°-4.° y 5.°-6.°; dentro de cada banda, tres escalones
// (N, P, L) que `poolDe()` reparte entre los dos cursos.
//
// Las falsas de `vf` CONTRADICEN el texto: «no lo dice» sería discutible.

/**
 * @param t texto
 * @param orden pasos en orden (null: las oraciones del texto, en orden)
 * @param lit dos preguntas literales [pregunta, buena, mala, mala]
 * @param inf pregunta de inferencia (por qué, para qué)
 * @param siente emoción o valor del personaje
 * @param idea [título o idea principal, mala, mala]
 * @param vf [frase verdadera, frase falsa]
 * @param pal [palabra, significado, malo, malo]
 * @param hueco [oración con ___, buena, mala, mala]
 */
const R = (t, orden, lit, inf, siente, idea, vf, pal, hueco) => ({
  t,
  orden: orden ?? t.split(/(?<=[.!?])\s+/),
  lit,
  inf,
  siente,
  idea,
  vf,
  pal,
  hueco,
})

const B12 = {
  N: [
    R(
      'Ana se levanta feliz. Se lava la cara. Después toma su api.',
      null,
      [
        ['¿Quién se levanta?', 'Ana', 'Toto', 'Beto'],
        ['¿Qué se lava Ana?', 'La cara', 'Los pies', 'El perro'],
      ],
      ['¿Qué hace Ana después de lavarse?', 'Toma su api', 'Se duerme', 'Va a la piscina'],
      ['¿Cómo se levanta Ana?', 'Feliz', 'Triste', 'Enojada'],
      ['La mañana de Ana', 'El perro de Beto', 'La fiesta del curso'],
      ['Ana toma api.', 'Ana toma leche.'],
      ['api', 'Una bebida de maíz caliente', 'Un juguete', 'Una fruta'],
      ['Ana se lava la ___.', 'cara', 'mesa', 'nube'],
    ),
    R(
      'Beto planta una semilla. Le echa agua. Sale una plantita y Beto sonríe.',
      null,
      [
        ['¿Qué planta Beto?', 'Una semilla', 'Una piedra', 'Un lápiz'],
        ['¿Qué le echa?', 'Agua', 'Leche', 'Arena'],
      ],
      [
        '¿Por qué sonríe Beto?',
        'Porque salió una plantita',
        'Porque llueve',
        'Porque tiene hambre',
      ],
      ['¿Cómo se siente Beto al final?', 'Contento', 'Triste', 'Asustado'],
      ['La semilla de Beto', 'El gato dormilón', 'Un día de lluvia'],
      ['Beto le echa agua.', 'Beto planta un árbol grande.'],
      ['plantita', 'Una planta pequeña', 'Una casa', 'Un zapato'],
      ['Beto planta una ___.', 'semilla', 'mesa', 'silla'],
    ),
    R(
      'Sara pierde su gorro. Lo busca y llora. Su hermano lo encuentra en el patio.',
      null,
      [
        ['¿Qué pierde Sara?', 'Su gorro', 'Su lápiz', 'Su perro'],
        ['¿Dónde estaba el gorro?', 'En el patio', 'En la cama', 'En la escuela'],
      ],
      ['¿Por qué llora Sara?', 'Porque perdió su gorro', 'Porque se cayó', 'Porque tiene sueño'],
      ['¿Cómo está Sara cuando no encuentra su gorro?', 'Triste', 'Feliz', 'Dormida'],
      ['El gorro perdido', 'La fiesta de Sara', 'El perro y el gato'],
      ['El hermano encuentra el gorro.', 'Sara encuentra el gorro en la cama.'],
      ['encuentra', 'Lo halla después de buscar', 'Lo rompe', 'Lo come'],
      ['Sara pierde su ___.', 'gorro', 'sol', 'río'],
    ),
    R(
      'Llueve mucho. Pedro abre su paraguas. Llega seco a la escuela.',
      null,
      [
        ['¿Qué abre Pedro?', 'Su paraguas', 'Su mochila', 'La ventana'],
        ['¿A dónde llega?', 'A la escuela', 'Al río', 'A la tienda'],
      ],
      ['¿Por qué abre el paraguas?', 'Porque llueve', 'Porque hace calor', 'Porque es de noche'],
      ['¿Cómo se siente Pedro al llegar seco?', 'Contento', 'Triste', 'Enojado'],
      ['Pedro y la lluvia', 'La torta de Ana', 'Un día en el lago'],
      ['Pedro llega seco.', 'Pedro llega mojado.'],
      ['seco', 'Sin agua', 'Muy sucio', 'Con hambre'],
      ['Pedro abre su ___.', 'paraguas', 'piña', 'pez'],
    ),
    R(
      'El gato ve un ratón. Corre detrás de él. El ratón se esconde en un hueco.',
      null,
      [
        ['¿Qué ve el gato?', 'Un ratón', 'Un pájaro', 'Un perro'],
        ['¿Dónde se esconde el ratón?', 'En un hueco', 'En una caja', 'En el árbol'],
      ],
      [
        '¿Para qué corre el gato?',
        'Para atrapar al ratón',
        'Para jugar con un niño',
        'Porque llueve',
      ],
      ['¿Cómo se siente el ratón?', 'Asustado', 'Aburrido', 'Dormido'],
      ['El gato y el ratón', 'La semilla de Beto', 'Mi escuela'],
      ['El ratón se esconde.', 'El gato atrapa al ratón.'],
      ['se esconde', 'Se mete donde no lo ven', 'Se baña', 'Canta'],
      ['El gato ve un ___.', 'ratón', 'zapato', 'sol'],
    ),
    R(
      'Es el cumpleaños de Rosa. Su mamá hace una torta. Todos cantan y Rosa sopla las velas.',
      null,
      [
        ['¿De quién es el cumpleaños?', 'De Rosa', 'De Pedro', 'De la mamá'],
        ['¿Qué hace la mamá?', 'Una torta', 'Una sopa', 'Un vestido'],
      ],
      [
        '¿Por qué cantan todos?',
        'Porque es el cumpleaños de Rosa',
        'Porque llueve',
        'Porque es Navidad',
      ],
      ['¿Cómo está Rosa?', 'Alegre', 'Triste', 'Enojada'],
      ['El cumpleaños de Rosa', 'El gorro perdido', 'Pedro y la lluvia'],
      ['Rosa sopla las velas.', 'El papá hace la torta.'],
      ['sopla', 'Echa aire con la boca', 'Corta', 'Pinta'],
      ['Rosa sopla las ___.', 'velas', 'piedras', 'camas'],
    ),
  ],
  P: [
    R(
      'Juan va al mercado con su abuela. Compran papas y tomates. La abuela paga con un billete. Juan carga la bolsa hasta la casa.',
      null,
      [
        ['¿Con quién va Juan?', 'Con su abuela', 'Con su perro', 'Con su maestra'],
        ['¿Qué compran?', 'Papas y tomates', 'Pan y leche', 'Juguetes'],
      ],
      [
        '¿Por qué Juan carga la bolsa?',
        'Para ayudar a su abuela',
        'Porque está vacía',
        'Para jugar fútbol',
      ],
      ['¿Cómo se siente la abuela con la ayuda de Juan?', 'Agradecida', 'Enojada', 'Asustada'],
      ['Juan ayuda a su abuela', 'Un día en la playa', 'El perro perdido'],
      ['Compran papas.', 'Juan paga con un billete.'],
      ['carga', 'Lleva algo pesado', 'Pinta', 'Duerme'],
      ['La abuela paga con un ___.', 'billete', 'plátano', 'zapato'],
    ),
    R(
      'Mia encuentra un pajarito en el suelo. Tiene un ala lastimada. Mia lo lleva con cuidado a su papá. Juntos lo cuidan hasta que vuela.',
      null,
      [
        ['¿Qué encuentra Mia?', 'Un pajarito', 'Un gatito', 'Una pelota'],
        ['¿Qué tiene lastimado?', 'Un ala', 'Una pata', 'El pico'],
      ],
      [
        '¿Por qué lo lleva con cuidado?',
        'Porque estaba lastimado',
        'Porque pesaba mucho',
        'Porque mordía',
      ],
      ['¿Cómo se siente Mia cuando el pajarito vuela?', 'Feliz', 'Enojada', 'Aburrida'],
      ['Mia cuida un pajarito', 'La torta de chocolate', 'El partido de fútbol'],
      ['El pajarito vuela al final.', 'Mia lleva el pajarito a su maestra.'],
      ['lastimada', 'Herida, que le duele', 'Pintada', 'Mojada'],
      ['Mia lo lleva con ___ a su papá.', 'cuidado', 'queso', 'agua'],
    ),
    R(
      'Hoy hay feria en la escuela. Luis lleva sus dibujos de animales. Muchas personas los miran. La maestra le da un aplauso.',
      null,
      [
        ['¿Qué lleva Luis?', 'Sus dibujos', 'Su pelota', 'Su perro'],
        ['¿De qué son los dibujos?', 'De animales', 'De autos', 'De casas'],
      ],
      [
        '¿Por qué la maestra aplaude?',
        'Porque le gustaron los dibujos',
        'Porque Luis llegó tarde',
        'Porque llovía',
      ],
      ['¿Cómo se siente Luis?', 'Orgulloso', 'Triste', 'Asustado'],
      ['Los dibujos de Luis', 'El ratón y el queso', 'Un viaje en tren'],
      ['Muchas personas miran los dibujos.', 'Luis lleva dibujos de autos.'],
      ['feria', 'Una muestra donde se enseñan trabajos', 'Una comida', 'Un juguete'],
      ['La maestra le da un ___.', 'aplauso', 'pan', 'río'],
    ),
    R(
      'En la noche hay mucho viento. Una rama golpea la ventana. Tomás se tapa con la frazada. Su mamá le dice que solo es el viento.',
      null,
      [
        ['¿Qué golpea la ventana?', 'Una rama', 'Una pelota', 'Un pájaro'],
        ['¿Con qué se tapa Tomás?', 'Con la frazada', 'Con su chompa', 'Con una toalla'],
      ],
      [
        '¿Por qué se tapa Tomás?',
        'Porque tiene miedo del ruido',
        'Porque hace calor',
        'Porque quiere jugar',
      ],
      ['¿Cómo se siente Tomás al principio?', 'Asustado', 'Alegre', 'Orgulloso'],
      ['Una noche de viento', 'La feria de la escuela', 'El cumpleaños de Rosa'],
      ['Hay mucho viento.', 'Tomás se va a jugar al patio.'],
      ['frazada', 'Una manta para abrigarse', 'Un plato', 'Una puerta'],
      ['Una ___ golpea la ventana.', 'rama', 'sopa', 'nube'],
    ),
    R(
      'Carla y Diego juegan a la pelota. La pelota cae en el patio del vecino. Diego toca la puerta y pide permiso. El vecino les devuelve la pelota.',
      null,
      [
        ['¿A qué juegan?', 'A la pelota', 'A las escondidas', 'Con muñecas'],
        ['¿Dónde cae la pelota?', 'En el patio del vecino', 'En el río', 'En el techo'],
      ],
      [
        '¿Para qué Diego pide permiso?',
        'Para recuperar la pelota',
        'Para comer',
        'Para dormir allí',
      ],
      ['¿Cómo se sienten al recibir la pelota?', 'Contentos', 'Enojados', 'Tristes'],
      ['La pelota en el patio del vecino', 'Mia cuida un pajarito', 'La lluvia'],
      ['Diego pide permiso.', 'El vecino se queda con la pelota.'],
      ['permiso', 'Preguntar si se puede hacer algo', 'Un regalo', 'Un grito'],
      ['Diego toca la ___.', 'puerta', 'nube', 'leche'],
    ),
    R(
      'Papá y Nina hacen pan. Mezclan harina, agua y sal. Ponen la masa en el horno. La casa huele rico.',
      null,
      [
        ['¿Qué hacen?', 'Pan', 'Una sopa', 'Un dibujo'],
        ['¿Dónde ponen la masa?', 'En el horno', 'En el ropero', 'En la mochila'],
      ],
      ['¿Por qué la casa huele rico?', 'Por el pan en el horno', 'Por las flores', 'Porque llovió'],
      ['¿Cómo se siente Nina al cocinar con papá?', 'Contenta', 'Asustada', 'Enojada'],
      ['Hacemos pan en casa', 'El gato y el ratón', 'La noche de viento'],
      ['Mezclan harina, agua y sal.', 'Ponen la masa en el refrigerador.'],
      ['masa', 'La mezcla blanda para hacer pan', 'Una mesa', 'Un juego'],
      ['Mezclan harina, agua y ___.', 'sal', 'tierra', 'piedras'],
    ),
  ],
  L: [
    R(
      'El domingo, la familia de Eva va al lago Titicaca. Suben a un bote de totora. Eva ve patos y peces. De pronto, el cielo se nubla. Todos vuelven a la orilla antes de la lluvia.',
      null,
      [
        ['¿A dónde va la familia?', 'Al lago Titicaca', 'Al mercado', 'A la selva'],
        ['¿En qué suben?', 'En un bote de totora', 'En un tren', 'En un avión'],
      ],
      [
        '¿Por qué vuelven a la orilla?',
        'Para no mojarse con la lluvia',
        'Porque Eva tenía sueño',
        'Porque se acabó el agua',
      ],
      ['¿Cómo se siente Eva al ver patos y peces?', 'Maravillada', 'Aburrida', 'Enojada'],
      ['Un paseo en el lago', 'La pelota del vecino', 'Hacemos pan'],
      ['Eva ve patos y peces.', 'La familia va el lunes.'],
      ['orilla', 'El borde del lago, junto al agua', 'El fondo del lago', 'Una montaña'],
      ['De pronto, el cielo se ___.', 'nubla', 'come', 'canta'],
    ),
    R(
      'Martín quería ganar la carrera del curso. Practicó todas las tardes. El día de la carrera se cayó y se raspó la rodilla. Se levantó y siguió corriendo. Llegó tercero y todos lo aplaudieron.',
      null,
      [
        ['¿Qué quería ganar Martín?', 'La carrera', 'Un dibujo', 'Un pastel'],
        ['¿En qué puesto llegó?', 'Tercero', 'Primero', 'Último'],
      ],
      ['¿Por qué lo aplaudieron?', 'Porque no se rindió', 'Porque ganó', 'Porque se fue a casa'],
      ['¿Cómo se siente Martín al final?', 'Orgulloso', 'Avergonzado', 'Aburrido'],
      ['Martín no se rinde', 'Un paseo en el lago', 'La noche de viento'],
      ['Martín practicó todas las tardes.', 'Martín ganó la carrera.'],
      ['se raspó', 'Se lastimó la piel al caer', 'Se peinó', 'Se rió'],
      ['Se levantó y siguió ___.', 'corriendo', 'durmiendo', 'comiendo'],
    ),
    R(
      'La perrita Nube desapareció el lunes. Lía hizo carteles con su foto. Los pegó en las tiendas del barrio. El miércoles, una señora llamó por teléfono. ¡Había encontrado a Nube en la plaza!',
      null,
      [
        ['¿Cómo se llama la perrita?', 'Nube', 'Toto', 'Copo'],
        ['¿Dónde la encontraron?', 'En la plaza', 'En la escuela', 'En el río'],
      ],
      [
        '¿Para qué hizo Lía los carteles?',
        'Para que la ayuden a encontrar a Nube',
        'Para vender a Nube',
        'Para una fiesta',
      ],
      ['¿Cómo se sintió Lía con la llamada?', 'Muy feliz', 'Enojada', 'Asustada'],
      ['Buscando a Nube', 'Martín no se rinde', 'Hacemos pan'],
      ['Lía pegó carteles en las tiendas.', 'Nube apareció el domingo.'],
      ['desapareció', 'Ya no estaba, no la encontraban', 'Ladró fuerte', 'Se bañó'],
      ['Lía hizo carteles con su ___.', 'foto', 'sopa', 'zapato'],
    ),
    R(
      'En el recreo, Ramiro vio que Iván comía solo. Iván era nuevo en la escuela. Ramiro se acercó y lo invitó a jugar. Después jugaron fútbol con otros amigos. Desde ese día, Iván ya no está solo.',
      [
        'Ramiro vio que Iván comía solo.',
        'Ramiro se acercó y lo invitó a jugar.',
        'Jugaron fútbol con otros amigos.',
        'Iván ya no está solo.',
      ],
      [
        ['¿Quién comía solo?', 'Iván', 'Ramiro', 'La maestra'],
        ['¿A qué jugaron?', 'Fútbol', 'Ajedrez', 'Escondidas'],
      ],
      [
        '¿Por qué Iván estaba solo?',
        'Porque era nuevo',
        'Porque estaba enojado',
        'Porque no le gusta jugar',
      ],
      ['¿Cómo se sintió Iván cuando lo invitaron?', 'Contento', 'Triste', 'Asustado'],
      ['Un nuevo amigo', 'Buscando a Nube', 'Un paseo en el lago'],
      ['Iván era nuevo.', 'Ramiro comía solo.'],
      ['recreo', 'El descanso para jugar en la escuela', 'La clase de matemática', 'La salida'],
      ['Ramiro se acercó y lo invitó a ___.', 'jugar', 'llorar', 'dormir'],
    ),
    R(
      'La abuela de Kevin vive en el campo. Tiene ovejas, gallinas y una llama. Cada mañana, Kevin junta los huevos. En la tarde ayuda a llevar las ovejas al corral. En la noche, la abuela le cuenta cuentos y Kevin se duerme feliz.',
      [
        'Cada mañana, Kevin junta los huevos.',
        'En la tarde ayuda a llevar las ovejas al corral.',
        'En la noche, la abuela le cuenta cuentos.',
      ],
      [
        ['¿Dónde vive la abuela?', 'En el campo', 'En la ciudad', 'En la playa'],
        ['¿Qué junta Kevin en la mañana?', 'Los huevos', 'Las flores', 'Las piedras'],
      ],
      [
        '¿Para qué llevan las ovejas al corral?',
        'Para cuidarlas en la noche',
        'Para venderlas',
        'Para bañarlas en el río',
      ],
      ['¿Cómo se siente Kevin en el campo?', 'Feliz', 'Aburrido', 'Asustado'],
      ['Kevin en el campo de la abuela', 'Un nuevo amigo', 'La carrera'],
      ['La abuela tiene una llama.', 'Kevin junta los huevos en la noche.'],
      ['corral', 'El lugar cerrado donde duermen los animales', 'Una cocina', 'Un auto'],
      ['Cada mañana, Kevin junta los ___.', 'huevos', 'autos', 'ríos'],
    ),
    R(
      'Valentina quería regar las plantas. Tomó la regadera, pero estaba vacía. Fue al grifo y la llenó de agua. Regó las flores una por una. Al final, guardó la regadera en su lugar.',
      null,
      [
        ['¿Qué quería hacer?', 'Regar las plantas', 'Barrer la casa', 'Lavar el auto'],
        ['¿Cómo estaba la regadera?', 'Vacía', 'Rota', 'Llena'],
      ],
      [
        '¿Para qué fue al grifo?',
        'Para llenar la regadera',
        'Para lavarse las manos',
        'Para jugar con el agua',
      ],
      ['¿Cómo es Valentina?', 'Ordenada y responsable', 'Desordenada', 'Perezosa'],
      ['Valentina riega las flores', 'Kevin en el campo', 'Buscando a Nube'],
      ['Valentina guardó la regadera.', 'La regadera estaba llena al principio.'],
      ['regadera', 'Un recipiente para echar agua a las plantas', 'Una escoba', 'Un sombrero'],
      ['Regó las ___ una por una.', 'flores', 'sillas', 'nubes'],
    ),
  ],
}

const B34 = {
  N: [
    R(
      'Los estudiantes de tercero decidieron cuidar el huerto de la escuela. Primero limpiaron la tierra y sacaron las piedras. Luego sembraron lechugas, rábanos y zanahorias. Cada día, un grupo diferente regaba las plantas. Al mes, cosecharon las primeras lechugas para el desayuno escolar.',
      [
        'Limpiaron la tierra y sacaron las piedras.',
        'Sembraron lechugas, rábanos y zanahorias.',
        'Cada día un grupo regaba las plantas.',
        'Cosecharon las primeras lechugas.',
      ],
      [
        ['¿Qué sacaron de la tierra?', 'Las piedras', 'Las semillas', 'Los gusanos'],
        ['¿Qué sembraron?', 'Lechugas, rábanos y zanahorias', 'Papas y maíz', 'Flores y árboles'],
      ],
      [
        '¿Por qué cada día regaba un grupo distinto?',
        'Para que todos ayuden por turnos',
        'Porque nadie quería',
        'Porque llovía',
      ],
      ['¿Cómo se sintieron al cosechar?', 'Satisfechos', 'Decepcionados', 'Asustados'],
      [
        'El curso cuidó un huerto y cosechó lo sembrado',
        'Los estudiantes comieron en un restaurante',
        'Las piedras son importantes',
      ],
      ['Las lechugas fueron para el desayuno escolar.', 'Cosecharon a la semana.'],
      ['cosecharon', 'Recogieron lo que creció', 'Compraron', 'Pintaron'],
      ['Cada día, un grupo diferente ___ las plantas.', 'regaba', 'vendía', 'pintaba'],
    ),
    R(
      'Sofía quería regalarle un barquito de papel a su hermano. Primero dobló una hoja por la mitad. Después dobló las esquinas hacia el centro. Luego abrió la figura con cuidado y apareció el barquito. Su hermano lo puso a flotar en un balde de agua.',
      [
        'Dobló una hoja por la mitad.',
        'Dobló las esquinas hacia el centro.',
        'Abrió la figura y apareció el barquito.',
        'Su hermano lo puso a flotar.',
      ],
      [
        ['¿Para quién era el barquito?', 'Para su hermano', 'Para su maestra', 'Para su abuela'],
        ['¿Dónde lo puso a flotar?', 'En un balde de agua', 'En el río', 'En la piscina'],
      ],
      [
        '¿Por qué abrió la figura con cuidado?',
        'Para no romper el papel',
        'Porque estaba mojada',
        'Porque tenía miedo',
      ],
      ['¿Cómo se sintió su hermano?', 'Contento con el regalo', 'Enojado', 'Triste'],
      [
        'Sofía hizo un barquito de papel para su hermano',
        'Sofía compró un barco',
        'El hermano aprendió a nadar',
      ],
      ['Sofía dobló una hoja.', 'El barquito era para su abuela.'],
      ['flotar', 'Quedarse encima del agua sin hundirse', 'Volar por el aire', 'Romperse'],
      ['Primero dobló una hoja por la ___.', 'mitad', 'ventana', 'tarde'],
    ),
    R(
      'Durante el Carnaval de Oruro, Daniel bailó por primera vez como caporal. Ensayó dos meses con su grupo. El día de la entrada se puso su traje con cascabeles. Bailó varias cuadras sin parar. Al terminar, estaba cansado pero muy feliz.',
      [
        'Ensayó dos meses con su grupo.',
        'Se puso su traje con cascabeles.',
        'Bailó varias cuadras sin parar.',
        'Terminó cansado pero feliz.',
      ],
      [
        ['¿Qué danza bailó?', 'Caporal', 'Morenada', 'Tinku'],
        ['¿Cuánto tiempo ensayó?', 'Dos meses', 'Dos días', 'Un año'],
      ],
      [
        '¿Por qué estaba cansado?',
        'Porque bailó varias cuadras sin parar',
        'Porque no durmió',
        'Porque estaba enfermo',
      ],
      ['¿Cómo se sintió al final?', 'Cansado pero feliz', 'Triste y aburrido', 'Enojado'],
      [
        'Daniel bailó caporal por primera vez en el Carnaval',
        'Daniel compró un traje',
        'Oruro es una ciudad grande',
      ],
      ['Su traje tenía cascabeles.', 'Daniel bailó en el Carnaval de Tarija.'],
      ['ensayó', 'Practicó antes de presentarse', 'Durmió', 'Compró'],
      ['El día de la entrada se puso su ___ con cascabeles.', 'traje', 'almuerzo', 'cuaderno'],
    ),
    R(
      'Paola encontró una billetera en la plaza. Adentro había dinero y un carnet. Pensó un momento qué hacer. Luego la llevó al módulo policial más cercano. Al día siguiente, el dueño fue a su casa a darle las gracias.',
      [
        'Paola encontró una billetera.',
        'Pensó un momento qué hacer.',
        'La llevó al módulo policial.',
        'El dueño fue a darle las gracias.',
      ],
      [
        ['¿Dónde encontró la billetera?', 'En la plaza', 'En el bus', 'En la escuela'],
        ['¿A dónde la llevó?', 'Al módulo policial', 'A su casa', 'A la tienda'],
      ],
      [
        '¿Cómo supieron quién era el dueño?',
        'Por el carnet que había adentro',
        'Porque Paola lo conocía',
        'Por el color de la billetera',
      ],
      ['¿Cómo se sintió el dueño?', 'Agradecido', 'Enojado', 'Indiferente'],
      [
        'Paola devolvió una billetera perdida',
        'Paola se compró una billetera',
        'La plaza estaba vacía',
      ],
      ['Adentro había un carnet.', 'Paola se quedó con el dinero.'],
      ['dueño', 'La persona a quien le pertenece algo', 'El policía', 'Un vecino curioso'],
      ['Adentro había dinero y un ___.', 'carnet', 'zapato', 'gato'],
    ),
    R(
      'Una tarde se cortó la luz en todo el barrio. Bruno buscó una vela y fósforos con su papá. Encendieron la vela sobre un plato. Como no había televisión, jugaron a contar adivinanzas. Bruno dijo que fue la mejor noche de la semana.',
      null,
      [
        ['¿Qué se cortó?', 'La luz', 'El agua', 'El internet'],
        ['¿Dónde pusieron la vela?', 'Sobre un plato', 'En la cama', 'En la ventana'],
      ],
      [
        '¿Por qué jugaron adivinanzas?',
        'Porque no había televisión',
        'Porque era Navidad',
        'Porque tenían tarea',
      ],
      ['¿Cómo se sintió Bruno esa noche?', 'Contento', 'Asustado', 'Aburrido'],
      ['Una noche sin luz se volvió divertida', 'Bruno vio televisión', 'El papá compró velas'],
      ['Jugaron a contar adivinanzas.', 'Vieron una película.'],
      ['se cortó', 'Dejó de haber', 'Se encendió', 'Se vendió'],
      ['Encendieron la ___ sobre un plato.', 'vela', 'sopa', 'pelota'],
    ),
    R(
      'Lucas tenía que exponer sobre el agua en clase. Estaba nervioso porque nunca había hablado frente a todos. Su hermana le ayudó a practicar en la casa. En la exposición, Lucas habló claro y mostró un dibujo del ciclo del agua. La maestra lo felicitó.',
      [
        'Lucas tenía que exponer sobre el agua.',
        'Su hermana le ayudó a practicar.',
        'Lucas habló claro y mostró un dibujo.',
        'La maestra lo felicitó.',
      ],
      [
        ['¿Sobre qué expuso Lucas?', 'Sobre el agua', 'Sobre los animales', 'Sobre el sol'],
        ['¿Quién le ayudó a practicar?', 'Su hermana', 'Su maestra', 'Su abuelo'],
      ],
      [
        '¿Por qué estaba nervioso?',
        'Porque nunca había hablado frente a todos',
        'Porque no le gustaba el agua',
        'Porque llegó tarde',
      ],
      ['¿Cómo se sintió Lucas cuando lo felicitaron?', 'Orgulloso', 'Nervioso', 'Triste'],
      [
        'Lucas practicó y expuso bien',
        'Lucas no hizo su tarea',
        'La hermana dibujó el ciclo del agua',
      ],
      ['Lucas mostró un dibujo.', 'La exposición fue sobre el fuego.'],
      ['exponer', 'Explicar un tema frente a otros', 'Pintar un cuadro', 'Esconderse'],
      ['Su hermana le ayudó a ___ en la casa.', 'practicar', 'dormir', 'cocinar'],
    ),
  ],
  P: [
    R(
      'Cuando Joaquín llegó a vivir a Cochabamba, no conocía a nadie. Hablaba quechua y un poco de castellano. Al principio, algunos niños se reían de su forma de hablar. Pero la maestra pidió a Joaquín que enseñara palabras en quechua a todo el curso. Desde entonces, todos quieren aprender con él.',
      [
        'Joaquín llegó a Cochabamba.',
        'Algunos niños se reían de su forma de hablar.',
        'La maestra le pidió enseñar quechua.',
        'Todos quieren aprender con él.',
      ],
      [
        ['¿A qué ciudad llegó Joaquín?', 'Cochabamba', 'Sucre', 'Potosí'],
        ['¿Qué idioma hablaba?', 'Quechua', 'Inglés', 'Guaraní'],
      ],
      [
        '¿Para qué la maestra le pidió enseñar quechua?',
        'Para que sus compañeros lo valoren',
        'Porque ella no sabía hablar',
        'Para castigarlo',
      ],
      ['¿Cómo se sentía Joaquín al principio?', 'Solo y triste', 'Muy alegre', 'Aburrido'],
      [
        'Joaquín pasó de ser rechazado a ser valorado por su idioma',
        'Cochabamba es una ciudad',
        'Joaquín aprendió inglés',
      ],
      ['Al principio algunos niños se reían.', 'Joaquín ya conocía a todos.'],
      ['al principio', 'Al comienzo', 'Al final', 'Nunca'],
      ['Algunos niños se reían de su forma de ___.', 'hablar', 'dormir', 'nadar'],
    ),
    R(
      'Inés y su abuelo prepararon salteñas para la familia. La noche anterior cocinaron el jigote y lo dejaron enfriar. En la mañana amasaron la masa y la cortaron en círculos. Rellenaron cada círculo y cerraron las salteñas con un repulgue. Después de hornearlas, la familia entera se sentó a comer.',
      [
        'Cocinaron el jigote.',
        'Amasaron y cortaron la masa.',
        'Rellenaron y cerraron las salteñas.',
        'Las hornearon y comieron.',
      ],
      [
        ['¿Quién cocinó con Inés?', 'Su abuelo', 'Su tía', 'Su vecina'],
        ['¿Cuándo cocinaron el jigote?', 'La noche anterior', 'Al mediodía', 'Una semana antes'],
      ],
      [
        '¿Por qué cocinaron el jigote la noche anterior?',
        'Para que esté frío al rellenar las salteñas',
        'Porque estaba feo',
        'Para venderlo',
      ],
      ['¿Cómo se sintió la familia?', 'Contenta de comer juntos', 'Enojada', 'Preocupada'],
      [
        'Inés y su abuelo hicieron salteñas para la familia',
        'El abuelo compró salteñas',
        'La masa se quemó',
      ],
      ['Cortaron la masa en círculos.', 'Las salteñas se frieron en aceite.'],
      [
        'repulgue',
        'El borde trenzado que cierra la salteña',
        'Una salsa picante',
        'Un horno de barro',
      ],
      ['Rellenaron cada ___ y cerraron las salteñas.', 'círculo', 'zapato', 'río'],
    ),
    R(
      'Rodrigo pidió prestado un libro en la biblioteca. Le prometió a la bibliotecaria devolverlo en una semana. Pero su hermanito pintó una página con crayones. Rodrigo no quiso esconderlo. Fue a la biblioteca, contó la verdad y ofreció ayudar a ordenar los estantes.',
      [
        'Pidió prestado un libro.',
        'Su hermanito pintó una página.',
        'Contó la verdad en la biblioteca.',
        'Ofreció ayudar a ordenar los estantes.',
      ],
      [
        ['¿Dónde pidió el libro?', 'En la biblioteca', 'En la tienda', 'A un amigo'],
        ['¿Quién pintó la página?', 'Su hermanito', 'Rodrigo', 'El perro'],
      ],
      [
        '¿Por qué ofreció ayudar?',
        'Para reparar el daño',
        'Para llevarse otro libro',
        'Porque estaba aburrido',
      ],
      ['¿Qué valor muestra Rodrigo?', 'Honestidad', 'Egoísmo', 'Pereza'],
      [
        'Rodrigo dijo la verdad y reparó el daño',
        'Rodrigo escondió el libro',
        'El hermanito aprendió a leer',
      ],
      ['Prometió devolverlo en una semana.', 'Rodrigo escondió el libro.'],
      [
        'bibliotecaria',
        'La persona que atiende la biblioteca',
        'Una maestra de música',
        'Una vendedora',
      ],
      ['Su hermanito pintó una página con ___.', 'crayones', 'sopa', 'arena'],
    ),
    R(
      'La comunidad de Ayllu Pampa no tenía agua en la escuela. Las familias se organizaron en una reunión. Los papás cavaron una zanja y las mamás llevaron comida para todos. En tres semanas instalaron una pila en el patio. Ahora los niños pueden lavarse las manos antes de comer.',
      [
        'Se organizaron en una reunión.',
        'Cavaron una zanja.',
        'Instalaron una pila en el patio.',
        'Los niños se lavan las manos.',
      ],
      [
        ['¿Qué faltaba en la escuela?', 'Agua', 'Luz', 'Pupitres'],
        ['¿Cuánto tardaron?', 'Tres semanas', 'Tres días', 'Un año'],
      ],
      [
        '¿Qué nos enseña el texto?',
        'Que juntos se logran cosas',
        'Que el agua es cara',
        'Que hay que vivir en la ciudad',
      ],
      ['¿Cómo se sintieron los niños?', 'Contentos', 'Molestos', 'Asustados'],
      [
        'La comunidad trabajó unida para tener agua en la escuela',
        'Los niños cavaron solos',
        'La escuela cerró',
      ],
      ['Las mamás llevaron comida.', 'Los niños instalaron la pila solos.'],
      ['zanja', 'Un hoyo largo y angosto en la tierra', 'Una cama', 'Un río grande'],
      ['Las familias se organizaron en una ___.', 'reunión', 'piscina', 'tormenta'],
    ),
    R(
      'Clara quería un perro, pero su mamá le dijo que primero debía mostrar que era responsable. Durante un mes, Clara cuidó al gato de su vecina. Le dio comida, cambió su arena y jugó con él cada tarde. Al final del mes, su mamá la llevó a un refugio de animales. Allí adoptaron un perrito café.',
      [
        'Su mamá le pidió mostrar responsabilidad.',
        'Cuidó al gato de la vecina.',
        'Fueron a un refugio de animales.',
        'Adoptaron un perrito café.',
      ],
      [
        ['¿Qué animal cuidó Clara?', 'Un gato', 'Un loro', 'Un conejo'],
        ['¿De qué color era el perrito?', 'Café', 'Negro', 'Blanco'],
      ],
      [
        '¿Por qué la mamá la llevó al refugio?',
        'Porque Clara demostró ser responsable',
        'Porque el gato se fue',
        'Porque llovía',
      ],
      ['¿Cómo se sintió Clara al adoptar?', 'Muy feliz', 'Triste', 'Asustada'],
      [
        'Clara demostró responsabilidad y adoptó un perro',
        'Clara compró un gato',
        'La vecina se mudó',
      ],
      ['Clara jugó con el gato cada tarde.', 'Compraron el perro en una tienda.'],
      ['adoptaron', 'Lo llevaron a vivir con ellos para cuidarlo', 'Lo vendieron', 'Lo bañaron'],
      ['Le dio comida, cambió su ___ y jugó con él.', 'arena', 'ventana', 'bicicleta'],
    ),
    R(
      'El equipo de la escuela perdía 2 a 0 en el primer tiempo. En el descanso, la capitana Wara habló con sus compañeras. Les dijo que jugaran juntas y se pasaran más la pelota. En el segundo tiempo metieron dos goles. El partido terminó empatado y celebraron como si hubieran ganado.',
      [
        'Perdían 2 a 0.',
        'Wara habló con sus compañeras.',
        'Metieron dos goles.',
        'Celebraron el empate.',
      ],
      [
        ['¿Quién era la capitana?', 'Wara', 'Clara', 'Inés'],
        ['¿Cómo terminó el partido?', 'Empatado', 'Ganaron 3 a 2', 'Perdieron'],
      ],
      [
        '¿Por qué celebraron aunque no ganaron?',
        'Porque remontaron jugando juntas',
        'Porque les dieron un premio',
        'Porque el otro equipo se fue',
      ],
      ['¿Cómo se sintieron al final?', 'Felices', 'Tristes', 'Enojadas'],
      ['El equipo remontó jugando en equipo', 'Wara jugó sola', 'El partido se suspendió'],
      ['En el segundo tiempo metieron dos goles.', 'Ganaron el partido.'],
      [
        'empatado',
        'Con el mismo número de goles',
        'Con muchos goles de un solo equipo',
        'Sin terminar',
      ],
      ['Les dijo que se pasaran más la ___.', 'pelota', 'sopa', 'mochila'],
    ),
  ],
  L: [
    R(
      'Hace mucho tiempo, el zorro y el cóndor apostaron quién aguantaba más el frío en la cumbre de la montaña. El cóndor, con sus plumas, se sentó tranquilo sobre la nieve. El zorro empezó a temblar, pero no quería perder. Cuando salió el sol, el zorro tenía la punta de la cola blanca por la escarcha. Dicen que desde entonces el zorro andino tiene la cola con la punta clara.',
      [
        'Apostaron quién aguantaba más el frío.',
        'El cóndor se sentó tranquilo sobre la nieve.',
        'El zorro empezó a temblar.',
        'Al salir el sol, la cola del zorro estaba blanca.',
      ],
      [
        ['¿Dónde fue la apuesta?', 'En la cumbre de la montaña', 'En el lago', 'En el bosque'],
        ['¿Qué tenía el cóndor para abrigarse?', 'Sus plumas', 'Una chompa', 'Una cueva'],
      ],
      [
        '¿Por qué el zorro no se fue aunque temblaba?',
        'Porque no quería perder',
        'Porque estaba dormido',
        'Porque le gustaba el frío',
      ],
      ['¿Cómo era el zorro en el cuento?', 'Orgulloso', 'Humilde', 'Tranquilo'],
      [
        'Un cuento que explica por qué el zorro tiene la punta de la cola clara',
        'Una noticia sobre el clima',
        'Una receta andina',
      ],
      ['El cóndor tenía plumas.', 'El zorro se sentó tranquilo sobre la nieve.'],
      ['escarcha', 'Hielo muy fino que se forma con el frío', 'Barro', 'Arena caliente'],
      ['El zorro empezó a ___, pero no quería perder.', 'temblar', 'reír', 'nadar'],
    ),
    R(
      'Leonardo vendía periódicos en las mañanas antes de ir a la escuela. Un día, un señor le pagó con un billete de más sin darse cuenta. Leonardo corrió media cuadra para alcanzarlo. El señor, sorprendido, le dio las gracias y desde entonces le compra el periódico todos los días. Leonardo dice que ahora tiene un cliente fijo y un amigo.',
      [
        'Leonardo vendía periódicos.',
        'Un señor le pagó de más.',
        'Leonardo corrió para alcanzarlo.',
        'El señor le compra todos los días.',
      ],
      [
        ['¿Qué vendía Leonardo?', 'Periódicos', 'Pan', 'Helados'],
        ['¿Cuándo vendía?', 'En las mañanas', 'En las noches', 'Los domingos'],
      ],
      [
        '¿Por qué el señor le compra todos los días?',
        'Porque confía en su honradez',
        'Porque es su tío',
        'Porque es barato',
      ],
      ['¿Cómo se sintió el señor?', 'Sorprendido y agradecido', 'Enojado', 'Asustado'],
      [
        'La honradez de Leonardo le dio un cliente y un amigo',
        'Leonardo dejó la escuela',
        'El periódico subió de precio',
      ],
      ['Leonardo corrió media cuadra.', 'Leonardo se quedó con el billete.'],
      ['cliente fijo', 'Alguien que siempre le compra', 'Un vendedor', 'Un policía'],
      ['Un señor le pagó con un billete de ___.', 'más', 'pan', 'agua'],
    ),
    R(
      'Para la feria de ciencias, el grupo de Abril quería mostrar cómo se limpia el agua. Llenaron una botella cortada con piedras, arena y carbón. Echaron agua sucia por arriba. Después de unos minutos, el agua salió más clara por abajo. Los jurados les explicaron que el agua aún no se podía tomar, porque faltaba hervirla.',
      [
        'Llenaron una botella con piedras, arena y carbón.',
        'Echaron agua sucia por arriba.',
        'El agua salió más clara por abajo.',
        'Los jurados dijeron que faltaba hervirla.',
      ],
      [
        [
          '¿Qué querían mostrar?',
          'Cómo se limpia el agua',
          'Cómo crece una planta',
          'Cómo vuela un avión',
        ],
        [
          '¿Con qué llenaron la botella?',
          'Piedras, arena y carbón',
          'Hojas y flores',
          'Leche y azúcar',
        ],
      ],
      [
        '¿Por qué no se podía tomar el agua?',
        'Porque todavía podía tener microbios',
        'Porque era salada',
        'Porque estaba fría',
      ],
      ['¿Cómo se sintió el grupo al ver el agua clara?', 'Entusiasmado', 'Triste', 'Enojado'],
      [
        'Un filtro casero aclara el agua, pero hay que hervirla para tomarla',
        'El carbón es negro',
        'La feria se suspendió',
      ],
      ['El agua salió más clara por abajo.', 'El jurado dijo que el agua ya se podía tomar.'],
      ['jurados', 'Las personas que evalúan los trabajos', 'Los vendedores', 'Los bomberos'],
      ['Echaron agua ___ por arriba.', 'sucia', 'seca', 'cansada'],
    ),
    R(
      'Camila escribió una carta a la alcaldía. Contó que la calle de su escuela tenía un hueco grande donde los niños se caían. Pidió que lo arreglaran antes de la época de lluvias. Sus compañeros firmaron la carta con ella. Dos semanas después, llegaron trabajadores a tapar el hueco.',
      [
        'Camila escribió una carta a la alcaldía.',
        'Sus compañeros firmaron la carta.',
        'Llegaron trabajadores a tapar el hueco.',
      ],
      [
        ['¿A quién escribió Camila?', 'A la alcaldía', 'A su abuela', 'A la policía'],
        ['¿Qué problema tenía la calle?', 'Un hueco grande', 'Mucha basura', 'No tenía luz'],
      ],
      [
        '¿Por qué pidió arreglarlo antes de las lluvias?',
        'Porque con lluvia sería más peligroso',
        'Porque quería jugar',
        'Porque el hueco era bonito',
      ],
      [
        '¿Qué muestra Camila?',
        'Que le preocupa su comunidad',
        'Que no le importa nada',
        'Que tiene miedo de escribir',
      ],
      [
        'Una carta de los niños logró que arreglen la calle',
        'La alcaldía cerró la escuela',
        'Camila se cayó en el hueco',
      ],
      ['Sus compañeros firmaron la carta.', 'Los trabajadores llegaron al día siguiente.'],
      ['alcaldía', 'La oficina que gobierna el municipio', 'Una tienda', 'Un hospital'],
      ['Contó que la calle tenía un ___ grande.', 'hueco', 'sueño', 'helado'],
    ),
    R(
      'En el Chaco, la familia de Ñandu cosechó mucho maíz ese año. El abuelo dijo que había que guardar una parte para la época seca. Secaron las mazorcas al sol durante varios días. Luego las guardaron en un troje alto, lejos de los ratones. Cuando llegaron los meses sin lluvia, la familia tuvo maíz para comer.',
      [
        'Cosecharon mucho maíz.',
        'Secaron las mazorcas al sol.',
        'Las guardaron en un troje alto.',
        'Tuvieron maíz en la época seca.',
      ],
      [
        ['¿Dónde vive la familia?', 'En el Chaco', 'En el altiplano', 'En la ciudad de La Paz'],
        ['¿Dónde guardaron el maíz?', 'En un troje alto', 'En el río', 'En una mochila'],
      ],
      [
        '¿Por qué el troje era alto?',
        'Para que los ratones no se coman el maíz',
        'Para verlo de lejos',
        'Porque no había piso',
      ],
      ['¿Cómo fue el abuelo?', 'Previsor, pensó en el futuro', 'Descuidado', 'Egoísta'],
      [
        'Guardar parte de la cosecha ayudó a la familia en la época seca',
        'El maíz se perdió',
        'La familia vendió todo',
      ],
      ['Secaron las mazorcas al sol.', 'Se comieron todo el maíz de una vez.'],
      ['época seca', 'Los meses en que no llueve', 'La fiesta del pueblo', 'El invierno con nieve'],
      ['Secaron las ___ al sol durante varios días.', 'mazorcas', 'camas', 'piedras'],
    ),
    R(
      'Tadeo encontró en internet una noticia que decía que al día siguiente no habría clases en todo el país. Quiso enviarla al grupo del curso de inmediato. Pero su hermana mayor le preguntó de qué página era. Buscaron en la página oficial del Ministerio y no decía nada. Tadeo comprendió que la noticia era falsa y no la compartió.',
      [
        'Tadeo encontró una noticia.',
        'Quiso enviarla al grupo.',
        'Revisaron la página oficial.',
        'Decidió no compartirla.',
      ],
      [
        ['¿Dónde encontró la noticia?', 'En internet', 'En la radio', 'En la tele'],
        ['¿Quién le hizo dudar?', 'Su hermana mayor', 'Su maestra', 'Su papá'],
      ],
      [
        '¿Por qué no la compartió?',
        'Porque descubrió que era falsa',
        'Porque se le acabó el saldo',
        'Porque era aburrida',
      ],
      [
        '¿Qué aprendió Tadeo?',
        'A revisar si una noticia es verdadera',
        'A enviar todo rápido',
        'A no usar internet',
      ],
      [
        'Antes de compartir una noticia hay que revisar si es verdad',
        'Al día siguiente no hubo clases',
        'Tadeo no tiene celular',
      ],
      ['Revisaron la página del Ministerio.', 'Tadeo compartió la noticia.'],
      ['oficial', 'Que viene de la institución responsable', 'Que es divertida', 'Que es antigua'],
      ['Buscaron en la página ___ del Ministerio.', 'oficial', 'cocinada', 'dormida'],
    ),
  ],
}

const B56 = {
  N: [
    R(
      'Un grupo de estudiantes de Sucre notó que muchas botellas plásticas terminaban en el río. Organizaron una campaña de reciclaje en su unidad educativa. Instalaron contenedores separados para plástico, papel y residuos orgánicos. En tres meses juntaron más de dos mil botellas, que vendieron a una recicladora. Con el dinero compraron plantines para reforestar la orilla del río.',
      [
        'Notaron botellas en el río.',
        'Organizaron una campaña de reciclaje.',
        'Juntaron y vendieron las botellas.',
        'Compraron plantines para la orilla.',
      ],
      [
        ['¿Qué terminaba en el río?', 'Botellas plásticas', 'Hojas secas', 'Peces muertos'],
        ['¿Qué compraron con el dinero?', 'Plantines', 'Pelotas', 'Uniformes'],
      ],
      [
        '¿Para qué separaron los residuos?',
        'Para poder reciclarlos mejor',
        'Para que la basura pese menos',
        'Para adornar el patio',
      ],
      [
        '¿Qué actitud muestran los estudiantes?',
        'Compromiso con el ambiente',
        'Indiferencia',
        'Miedo',
      ],
      [
        'Una campaña escolar convirtió basura en árboles para el río',
        'Las botellas son caras',
        'Sucre tiene muchos ríos',
      ],
      ['Vendieron las botellas a una recicladora.', 'Juntaron cien botellas.'],
      ['reforestar', 'Volver a plantar árboles', 'Cortar árboles', 'Limpiar ventanas'],
      [
        'Instalaron contenedores ___ para plástico, papel y orgánicos.',
        'separados',
        'alegres',
        'hambrientos',
      ],
    ),
    R(
      'Mariela soñaba con tocar charango como su tío. Él le regaló uno viejo con dos cuerdas rotas. Mariela juntó sus ahorros para comprar cuerdas nuevas. Cada tarde practicaba los acordes que su tío le enseñaba por videollamada desde Tarija. Seis meses después tocó en el acto del colegio, y su tío la miró emocionado por la pantalla.',
      [
        'Su tío le regaló un charango viejo.',
        'Compró cuerdas nuevas.',
        'Practicó cada tarde por videollamada.',
        'Tocó en el acto del colegio.',
      ],
      [
        ['¿Qué instrumento tocaba?', 'Charango', 'Guitarra', 'Zampoña'],
        ['¿Desde dónde le enseñaba su tío?', 'Desde Tarija', 'Desde Oruro', 'Desde Beni'],
      ],
      [
        '¿Por qué el tío la miró por la pantalla?',
        'Porque vivía lejos, en Tarija',
        'Porque estaba enfermo',
        'Porque no le gustaba la música',
      ],
      ['¿Cómo se sintió el tío?', 'Emocionado', 'Aburrido', 'Molesto'],
      [
        'Con esfuerzo, Mariela aprendió charango con ayuda de su tío',
        'El charango se rompió para siempre',
        'Mariela viajó a Tarija',
      ],
      ['Mariela compró cuerdas nuevas.', 'El charango que le regalaron era nuevo.'],
      ['ahorros', 'Dinero que se guarda poco a poco', 'Deudas', 'Regalos de cumpleaños'],
      ['Él le regaló uno viejo con dos cuerdas ___.', 'rotas', 'felices', 'calientes'],
    ),
    R(
      'La señora Felipa tenía una tienda de barrio desde hacía treinta años. Cuando abrió un supermercado cerca, vendía cada vez menos. Su nieta le propuso recibir pedidos por mensaje y llevarlos a domicilio. Al principio Felipa desconfió, pero aceptó probar un mes. Hoy la tienda tiene más clientes que antes.',
      [
        'Abrieron un supermercado cerca.',
        'La nieta propuso pedidos por mensaje.',
        'Felipa aceptó probar un mes.',
        'La tienda tiene más clientes.',
      ],
      [
        ['¿Cuántos años tenía la tienda?', 'Treinta', 'Tres', 'Cien'],
        [
          '¿Qué propuso la nieta?',
          'Recibir pedidos por mensaje',
          'Cerrar la tienda',
          'Bajar todos los precios',
        ],
      ],
      [
        '¿Por qué Felipa vendía menos?',
        'Por la competencia del supermercado',
        'Porque se enfermó',
        'Porque cerraron la calle',
      ],
      [
        '¿Cómo se sentía Felipa al principio con la idea?',
        'Desconfiada',
        'Entusiasmada',
        'Indiferente',
      ],
      [
        'Una idea nueva salvó la tienda de Felipa',
        'Felipa trabajó en el supermercado',
        'La nieta abrió otra tienda',
      ],
      ['Felipa aceptó probar un mes.', 'Hoy la tienda tiene menos clientes.'],
      ['a domicilio', 'Hasta la casa del cliente', 'En la calle', 'Gratis'],
      ['Al principio Felipa ___, pero aceptó probar.', 'desconfió', 'voló', 'nadó'],
    ),
    R(
      'En la Amazonía boliviana, los castañeros entran al bosque entre diciembre y marzo. Recogen los cocos de castaña que caen de árboles de hasta cincuenta metros. Abren cada coco con machete y sacan las semillas. Luego cargan los sacos hasta el río, donde los recoge un bote. La castaña es uno de los productos que Bolivia más vende al mundo.',
      [
        'Entran al bosque.',
        'Recogen los cocos que caen.',
        'Abren los cocos con machete.',
        'Llevan los sacos al río.',
      ],
      [
        [
          '¿Cuándo entran al bosque?',
          'Entre diciembre y marzo',
          'Entre junio y agosto',
          'Todo el año',
        ],
        ['¿Con qué abren los cocos?', 'Con machete', 'Con martillo', 'Con las manos'],
      ],
      [
        '¿Por qué recogen los cocos del suelo?',
        'Porque los árboles son altísimos',
        'Porque los del árbol son verdes',
        'Porque está prohibido subir',
      ],
      [
        '¿Cómo es el trabajo de los castañeros?',
        'Duro y cansador',
        'Fácil y corto',
        'Sin importancia',
      ],
      [
        'Cómo se recolecta la castaña en la Amazonía',
        'Cómo se siembra el arroz',
        'Por qué llueve en el oriente',
      ],
      ['Los árboles pueden medir hasta cincuenta metros.', 'Los cocos se abren con las manos.'],
      ['castañeros', 'Personas que recolectan castaña', 'Vendedores de ropa', 'Pescadores'],
      ['Luego cargan los ___ hasta el río.', 'sacos', 'sueños', 'zapatos'],
    ),
    R(
      'Ernesto siempre dejaba la tarea para la noche. Un jueves se quedó dormido sin terminar su maqueta. El viernes llegó al colegio con la maqueta a medias y sacó una nota baja. Esa tarde hizo un horario en una hoja y lo pegó en la pared. Desde entonces hace la tarea apenas llega del colegio.',
      [
        'Se quedó dormido sin terminar su maqueta.',
        'Sacó una nota baja.',
        'Hizo un horario.',
        'Hace la tarea apenas llega.',
      ],
      [
        ['¿Qué no terminó?', 'Su maqueta', 'Su dibujo', 'Su lectura'],
        ['¿Dónde pegó el horario?', 'En la pared', 'En su cuaderno', 'En la puerta'],
      ],
      [
        '¿Para qué hizo un horario?',
        'Para organizar mejor su tiempo',
        'Para decorar su cuarto',
        'Porque se lo pidió la directora',
      ],
      [
        '¿Qué aprendió Ernesto?',
        'A no dejar todo para último momento',
        'A dormir más',
        'Que las maquetas no sirven',
      ],
      [
        'Ernesto aprendió a organizar su tiempo',
        'Ernesto ganó un premio',
        'La maqueta era de un volcán',
      ],
      ['Sacó una nota baja.', 'Terminó la maqueta el jueves.'],
      ['a medias', 'Sin terminar', 'Muy bien hecha', 'Rota en pedazos'],
      ['Esa tarde hizo un ___ en una hoja.', 'horario', 'sándwich', 'viaje'],
    ),
    R(
      'El salar de Uyuni es el desierto de sal más grande del mundo. En época de lluvias se cubre de una capa delgada de agua. Entonces el suelo refleja el cielo como un espejo gigante. Miles de turistas llegan cada año para tomar fotografías. Bajo su superficie hay grandes reservas de litio, un mineral que se usa en baterías.',
      [
        'Llegan las lluvias.',
        'El salar se cubre de agua.',
        'El suelo refleja el cielo.',
        'Los turistas toman fotografías.',
      ],
      [
        ['¿De qué es el desierto?', 'De sal', 'De arena', 'De hielo'],
        ['¿Para qué se usa el litio?', 'Para baterías', 'Para cocinar', 'Para hacer ropa'],
      ],
      [
        '¿Por qué el suelo parece un espejo?',
        'Por la capa de agua de las lluvias',
        'Porque está pintado',
        'Porque es de vidrio',
      ],
      ['¿Qué sentiría un visitante al ver el espejo?', 'Asombro', 'Aburrimiento', 'Enojo'],
      [
        'El salar de Uyuni es un lugar único y rico en recursos',
        'Uyuni es una ciudad del oriente',
        'El litio se come',
      ],
      ['En época de lluvias el salar refleja el cielo.', 'El salar es un desierto de arena.'],
      ['reservas', 'Cantidades guardadas en la naturaleza', 'Turistas', 'Fotografías'],
      ['El suelo refleja el cielo como un ___ gigante.', 'espejo', 'plato', 'grito'],
    ),
  ],
  P: [
    R(
      'Noemí fue elegida presidenta del gobierno estudiantil. En la primera reunión, todos querían cosas diferentes: unos pedían más deportes, otros una biblioteca y otros arreglar los baños. Noemí propuso hacer una encuesta a todo el colegio. Los resultados mostraron que arreglar los baños era lo más urgente. Aunque ella prefería la biblioteca, respetó la decisión de la mayoría.',
      [
        'Noemí fue elegida presidenta.',
        'Cada uno pedía algo distinto.',
        'Hicieron una encuesta.',
        'Respetó la decisión de la mayoría.',
      ],
      [
        [
          '¿Qué cargo tenía Noemí?',
          'Presidenta del gobierno estudiantil',
          'Directora',
          'Profesora',
        ],
        ['¿Qué resultó más urgente?', 'Arreglar los baños', 'La biblioteca', 'Más deportes'],
      ],
      [
        '¿Para qué propuso una encuesta?',
        'Para decidir de forma justa',
        'Para perder tiempo',
        'Para ganar ella',
      ],
      ['¿Qué valor demuestra Noemí?', 'Respeto por la democracia', 'Egoísmo', 'Impaciencia'],
      [
        'Noemí decidió escuchando a la mayoría',
        'Noemí construyó una biblioteca',
        'El colegio no tiene baños',
      ],
      ['Noemí prefería la biblioteca.', 'La encuesta eligió más deportes.'],
      ['urgente', 'Que hay que hacer pronto', 'Que es divertido', 'Que es barato'],
      ['Noemí propuso hacer una ___ a todo el colegio.', 'encuesta', 'nube', 'tormenta'],
    ),
    R(
      'Desde la Laguna Verde, en Potosí, se ve el volcán Licancabur. El agua de la laguna cambia de color según el viento y la luz. Cuando el viento mueve el agua, los minerales del fondo suben y la laguna se vuelve verde esmeralda. En días tranquilos, el agua se ve casi transparente. Por eso los guías recomiendan visitarla al mediodía, cuando sopla más el viento.',
      [
        'Sopla el viento.',
        'El agua se mueve.',
        'Los minerales del fondo suben.',
        'La laguna se vuelve verde.',
      ],
      [
        ['¿Qué volcán se ve desde la laguna?', 'Licancabur', 'Sajama', 'Illimani'],
        ['¿Cómo se ve el agua en días tranquilos?', 'Casi transparente', 'Roja', 'Negra'],
      ],
      [
        '¿Por qué recomiendan ir al mediodía?',
        'Porque hay más viento y la laguna se ve verde',
        'Porque hace frío',
        'Porque no hay turistas',
      ],
      [
        '¿Qué sentimiento busca provocar el texto?',
        'Curiosidad por visitar el lugar',
        'Miedo al volcán',
        'Tristeza',
      ],
      [
        'El viento y los minerales dan su color a la Laguna Verde',
        'El Licancabur va a explotar',
        'Potosí no tiene lagunas',
      ],
      ['Los minerales del fondo dan el color verde.', 'La laguna siempre es del mismo color.'],
      ['transparente', 'Que deja ver a través', 'Muy oscuro', 'Muy caliente'],
      ['Los guías recomiendan visitarla al ___.', 'mediodía', 'fondo', 'volcán'],
    ),
    R(
      'Gabriel le contó a su amigo Iver un secreto: le daba vergüenza no saber nadar. Al día siguiente, en la clase de educación física, algunos compañeros se burlaban de quienes no nadaban. Iver pudo contar el secreto de Gabriel para unirse a las risas, pero no lo hizo. En cambio, se ofreció a practicar con él los sábados en la piscina municipal. Al final del trimestre, Gabriel ya nadaba de un lado al otro.',
      [
        'Gabriel contó su secreto.',
        'Algunos se burlaban en la clase.',
        'Iver ofreció practicar con él.',
        'Gabriel ya nadaba.',
      ],
      [
        ['¿Cuál era el secreto?', 'No sabía nadar', 'No sabía leer', 'Tenía miedo a los perros'],
        ['¿Dónde practicaban?', 'En la piscina municipal', 'En el río', 'En el colegio'],
      ],
      [
        '¿Por qué Iver no contó el secreto?',
        'Porque era leal a su amigo',
        'Porque se olvidó',
        'Porque no lo escuchó',
      ],
      ['¿Qué cualidad tiene Iver?', 'Lealtad', 'Envidia', 'Timidez'],
      [
        'Iver guardó el secreto y ayudó a su amigo',
        'Gabriel ganó una competencia',
        'La piscina estaba cerrada',
      ],
      ['Practicaban los sábados.', 'Iver se burló de Gabriel.'],
      ['vergüenza', 'Incomodidad por algo que no queremos que otros sepan', 'Hambre', 'Alegría'],
      ['Al final del ___, Gabriel ya nadaba.', 'trimestre', 'almuerzo', 'pañuelo'],
    ),
    R(
      'Rosario descubrió que en su barrio muchos adultos mayores vivían solos. Habló con su profesora y juntas armaron un proyecto: cada estudiante visitaría a un abuelo o abuela una vez por semana. Los estudiantes les leían el periódico, les ayudaban con el celular y escuchaban sus historias. Varios abuelos contaron cómo era la ciudad hace sesenta años. Con esas historias, el curso hizo un libro que donó a la biblioteca municipal.',
      [
        'Rosario descubrió que muchos abuelos vivían solos.',
        'Armaron un proyecto con la profesora.',
        'Visitaron a los abuelos cada semana.',
        'Hicieron un libro con sus historias.',
      ],
      [
        ['¿Con quién armó el proyecto?', 'Con su profesora', 'Con el alcalde', 'Con su hermano'],
        ['¿Dónde donaron el libro?', 'A la biblioteca municipal', 'A una librería', 'Al hospital'],
      ],
      [
        '¿Qué ganaron los estudiantes con las visitas?',
        'Conocer la historia de su ciudad',
        'Dinero',
        'Una nota más alta en matemática',
      ],
      ['¿Cómo se habrán sentido los abuelos?', 'Acompañados', 'Molestos', 'Asustados'],
      [
        'Las visitas a los abuelos unieron a dos generaciones',
        'Rosario se mudó de barrio',
        'Los abuelos escribieron un periódico',
      ],
      ['Ayudaban a los abuelos con el celular.', 'Los abuelos visitaban el colegio.'],
      ['adultos mayores', 'Personas de edad avanzada', 'Niños pequeños', 'Jóvenes deportistas'],
      ['Con esas historias, el curso hizo un ___.', 'libro', 'pastel', 'puente'],
    ),
    R(
      'La radio comunitaria de Tupiza anunció una helada fuerte para la noche. Don Cirilo cubrió sus plantas de haba con plásticos y paja. Su vecino no escuchó la noticia y dejó su sembrado descubierto. A la mañana siguiente, las plantas del vecino estaban quemadas por el frío. Don Cirilo compartió semillas con él para que volviera a sembrar.',
      [
        'La radio anunció una helada.',
        'Don Cirilo cubrió sus plantas.',
        'Las plantas del vecino se quemaron.',
        'Don Cirilo compartió semillas.',
      ],
      [
        ['¿Qué anunció la radio?', 'Una helada fuerte', 'Una fiesta', 'Una lluvia de granizo'],
        ['¿Con qué cubrió las plantas?', 'Con plásticos y paja', 'Con tierra', 'Con sus chompas'],
      ],
      [
        '¿Por qué se quemaron las plantas del vecino?',
        'Porque no las cubrió',
        'Porque les echó mucha agua',
        'Porque eran viejas',
      ],
      ['¿Qué valor muestra don Cirilo al final?', 'Solidaridad', 'Envidia', 'Venganza'],
      [
        'Estar informado protege los cultivos, y compartir ayuda a otros',
        'La radio dio una noticia falsa',
        'El vecino vendió su terreno',
      ],
      ['Don Cirilo compartió semillas.', 'El vecino cubrió su sembrado.'],
      [
        'helada',
        'Frío muy fuerte que congela las plantas',
        'Un helado de fruta',
        'Una lluvia suave',
      ],
      ['Su vecino no escuchó la ___.', 'noticia', 'semilla', 'paja'],
    ),
    R(
      'Fernando quería comprar unas zapatillas que vio en una publicidad. El anuncio decía que con ellas correría más rápido que nadie. Su mamá le propuso comparar precios y leer opiniones de otros compradores. Descubrieron que eran el doble de caras que otras zapatillas parecidas y que muchos decían que se rompían pronto. Fernando eligió unas más sencillas y guardó el dinero que sobró.',
      [
        'Vio una publicidad de zapatillas.',
        'Su mamá propuso comparar.',
        'Descubrieron que eran caras y frágiles.',
        'Eligió unas más sencillas.',
      ],
      [
        [
          '¿Qué prometía el anuncio?',
          'Correr más rápido que nadie',
          'Saltar más alto',
          'Que nunca se ensucian',
        ],
        ['¿Qué hizo con el dinero que sobró?', 'Lo guardó', 'Compró dulces', 'Lo prestó'],
      ],
      [
        '¿Por qué no compró las de la publicidad?',
        'Porque eran caras y de mala calidad',
        'Porque no había su talla',
        'Porque no le gustó el color',
      ],
      [
        '¿Qué aprendió Fernando?',
        'A no creer todo lo que dice la publicidad',
        'Que las zapatillas no sirven',
        'A correr más rápido',
      ],
      [
        'Comparar antes de comprar evita gastar de más',
        'Fernando ganó una carrera',
        'Las zapatillas eran regaladas',
      ],
      ['Leyeron opiniones de otros compradores.', 'Las zapatillas del anuncio eran baratas.'],
      [
        'publicidad',
        'Mensaje que busca que compres algo',
        'Una noticia del clima',
        'Un cuento infantil',
      ],
      ['Su mamá le propuso comparar ___.', 'precios', 'nubes', 'canciones'],
    ),
  ],
  L: [
    R(
      'Durante siglos, los pueblos andinos construyeron terrazas de cultivo en las laderas de las montañas, llamadas andenes. Cada andén tenía una pared de piedra y capas de grava, arena y tierra fértil. Esta técnica evitaba que la lluvia arrastrara el suelo y guardaba el calor del día para proteger las plantas de las heladas. Hoy, algunos agrónomos estudian los andenes antiguos para enfrentar los efectos del cambio climático. Así, un saber de nuestros antepasados vuelve a ser una solución moderna.',
      [
        'Los pueblos andinos construyeron andenes.',
        'Los andenes protegían el suelo y las plantas.',
        'Hoy los agrónomos los estudian.',
        'El saber antiguo vuelve a ser útil.',
      ],
      [
        [
          '¿Dónde se construían los andenes?',
          'En las laderas de las montañas',
          'En los ríos',
          'En las ciudades',
        ],
        ['¿De qué era la pared de cada andén?', 'De piedra', 'De madera', 'De adobe'],
      ],
      [
        '¿Por qué se estudian hoy los andenes?',
        'Porque pueden ayudar frente al cambio climático',
        'Porque son bonitos',
        'Porque se van a destruir',
      ],
      [
        '¿Qué actitud tiene el autor hacia los antepasados?',
        'Admiración',
        'Desprecio',
        'Indiferencia',
      ],
      [
        'Los andenes son un saber antiguo que sigue siendo útil hoy',
        'Los andenes son paredes decorativas',
        'El cambio climático no existe',
      ],
      ['Los andenes tenían paredes de piedra.', 'Los andenes se inventaron el año pasado.'],
      [
        'laderas',
        'Los costados inclinados de una montaña',
        'Las cumbres nevadas',
        'Los valles planos',
      ],
      ['Esta técnica evitaba que la lluvia ___ el suelo.', 'arrastrara', 'cantara', 'pintara'],
    ),
    R(
      'Cuando el colegio anunció que prohibiría los celulares en el aula, el curso se dividió. Algunos dijeron que era injusto, porque usaban el celular para investigar. Otros opinaron que el celular los distraía y que preferían conversar en el recreo. Para resolverlo, el curso organizó un debate con argumentos de ambos lados. Al final, propusieron a la dirección usar el celular solo cuando el profesor lo indique, y la dirección aceptó.',
      [
        'El colegio anunció la prohibición.',
        'El curso se dividió.',
        'Organizaron un debate.',
        'La dirección aceptó la propuesta.',
      ],
      [
        [
          '¿Qué quería prohibir el colegio?',
          'Los celulares en el aula',
          'Las mochilas',
          'El recreo',
        ],
        ['¿Cómo resolvieron el desacuerdo?', 'Con un debate', 'Con una pelea', 'Con un sorteo'],
      ],
      [
        '¿Por qué la dirección aceptó?',
        'Porque la propuesta era equilibrada y razonada',
        'Porque tenía miedo',
        'Porque no le importaba',
      ],
      [
        '¿Qué demuestra el curso?',
        'Que sabe dialogar',
        'Que no respeta reglas',
        'Que no tiene opinión',
      ],
      [
        'Con diálogo y argumentos, el curso llegó a un acuerdo',
        'El colegio regaló celulares',
        'Los estudiantes dejaron de investigar',
      ],
      ['Organizaron un debate.', 'La dirección rechazó la propuesta.'],
      ['argumentos', 'Razones que apoyan una idea', 'Gritos', 'Premios'],
      ['Propusieron usar el celular solo cuando el profesor lo ___.', 'indique', 'coma', 'pinte'],
    ),
    R(
      'Juana Azurduy nació en Chuquisaca en 1780. Desde joven aprendió a montar a caballo y hablaba quechua y castellano. Junto a su esposo, Manuel Ascencio Padilla, luchó por la independencia contra el ejército español. Dirigió tropas en muchas batallas y fue nombrada teniente coronel. Hoy es recordada como una heroína de Bolivia y de Argentina.',
      [
        'Nació en Chuquisaca.',
        'Aprendió a montar a caballo.',
        'Luchó por la independencia.',
        'Fue nombrada teniente coronel.',
      ],
      [
        ['¿Dónde nació Juana Azurduy?', 'En Chuquisaca', 'En La Paz', 'En Santa Cruz'],
        [
          '¿Quién era su esposo?',
          'Manuel Ascencio Padilla',
          'Simón Bolívar',
          'Pedro Domingo Murillo',
        ],
      ],
      [
        '¿Por qué es heroína de dos países?',
        'Porque luchó por la independencia de la región',
        'Porque nació en Argentina',
        'Porque fue presidenta',
      ],
      ['¿Qué cualidad destaca el texto?', 'Valentía', 'Timidez', 'Pereza'],
      [
        'La vida de Juana Azurduy, heroína de la independencia',
        'Una receta de Chuquisaca',
        'Un cuento de caballos',
      ],
      ['Hablaba quechua y castellano.', 'Luchó a favor del ejército español.'],
      ['tropas', 'Grupos de soldados', 'Caballos de carrera', 'Banderas'],
      ['Dirigió ___ en muchas batallas.', 'tropas', 'recetas', 'canciones'],
    ),
    R(
      'Mateo encontró en el patio un celular con la pantalla rota. No tenía clave, así que podía ver las fotos y los mensajes. Su amiga le dijo que revisarlo no tenía nada de malo, porque nadie se enteraría. Mateo pensó en cómo se sentiría él si alguien leyera sus mensajes. Entregó el celular en la dirección sin revisarlo, y al día siguiente su dueña, una profesora, se lo agradeció.',
      [
        'Mateo encontró un celular.',
        'Su amiga le dijo que lo revisara.',
        'Mateo pensó en cómo se sentiría él.',
        'Lo entregó en la dirección.',
      ],
      [
        ['¿Cómo estaba la pantalla?', 'Rota', 'Nueva', 'Apagada para siempre'],
        ['¿De quién era el celular?', 'De una profesora', 'De su amiga', 'Del portero'],
      ],
      [
        '¿Por qué Mateo no revisó el celular?',
        'Porque respetó la privacidad de otra persona',
        'Porque no sabía usarlo',
        'Porque estaba apagado',
      ],
      [
        '¿Qué valor muestra Mateo?',
        'Respeto a la privacidad',
        'Curiosidad sin límites',
        'Desconfianza',
      ],
      [
        'Mateo respetó la privacidad ajena aunque nadie lo vería',
        'El celular era de Mateo',
        'La amiga rompió la pantalla',
      ],
      ['El celular no tenía clave.', 'Mateo leyó los mensajes.'],
      [
        'privacidad',
        'Lo personal que otros no deben ver sin permiso',
        'Un tipo de celular',
        'Una tienda',
      ],
      ['Entregó el celular en la ___ sin revisarlo.', 'dirección', 'sopa', 'cancha'],
    ),
    R(
      'En los últimos años, el lago Poopó, en Oruro, perdió casi toda su agua. Las causas fueron varias: menos lluvias, más calor y el uso del agua de sus ríos para la minería y la agricultura. Muchas familias de pescadores uru tuvieron que dejar su forma de vida tradicional. Algunos científicos dicen que el lago puede recuperarse si se cuida el agua de toda la cuenca. Lo ocurrido muestra que los problemas ambientales afectan a las personas.',
      [
        'Hubo menos lluvias y más calor.',
        'El lago perdió casi toda su agua.',
        'Los pescadores dejaron su forma de vida.',
        'Los científicos proponen cuidar la cuenca.',
      ],
      [
        ['¿En qué departamento está el lago Poopó?', 'Oruro', 'Beni', 'Pando'],
        ['¿Qué pueblo vivía de la pesca?', 'Los uru', 'Los guaraníes', 'Los mojeños'],
      ],
      [
        '¿Qué relación hay entre el ambiente y las personas según el texto?',
        'Si el ambiente sufre, las personas también',
        'No tienen relación',
        'Solo los peces sufren',
      ],
      ['¿Qué tono tiene el texto?', 'De preocupación', 'De burla', 'De fiesta'],
      [
        'La pérdida del lago Poopó muestra cómo los problemas ambientales afectan a la gente',
        'El lago Poopó está en Santa Cruz',
        'La minería no usa agua',
      ],
      ['Hubo menos lluvias.', 'El lago Poopó creció en los últimos años.'],
      [
        'cuenca',
        'El territorio cuyas aguas llegan a un mismo lago o río',
        'Un plato hondo',
        'Una montaña nevada',
      ],
      [
        'Muchas familias de ___ tuvieron que dejar su forma de vida.',
        'pescadores',
        'astronautas',
        'pingüinos',
      ],
    ),
    R(
      'Desde hace dos años, Lidia vende api y pasteles en la feria de El Alto cada madrugada. Con lo que gana paga sus estudios de enfermería en la noche. Muchas veces duerme solo cinco horas. Un día, una clienta se desmayó cerca de su puesto, y Lidia la atendió con lo aprendido en clases hasta que llegó la ambulancia. Ese día confirmó que había elegido bien su profesión.',
      [
        'Lidia vende api cada madrugada.',
        'Estudia enfermería en la noche.',
        'Una clienta se desmayó cerca.',
        'Confirmó que eligió bien su profesión.',
      ],
      [
        ['¿Qué vende Lidia?', 'Api y pasteles', 'Pan y queso', 'Jugos'],
        ['¿Qué estudia?', 'Enfermería', 'Derecho', 'Música'],
      ],
      [
        '¿Cómo pudo ayudar a la clienta?',
        'Con lo que aprendió en sus clases',
        'Porque era doctora',
        'Porque llamó a su mamá',
      ],
      ['¿Qué cualidad tiene Lidia?', 'Esfuerzo y vocación de servicio', 'Pereza', 'Egoísmo'],
      [
        'Lidia trabaja y estudia, y su esfuerzo le permitió ayudar a alguien',
        'Lidia dejó de estudiar',
        'La feria cerró',
      ],
      ['Lidia estudia en la noche.', 'Lidia se fue sin ayudar a la clienta.'],
      ['se desmayó', 'Perdió el conocimiento por un momento', 'Se rió mucho', 'Se fue corriendo'],
      ['Con lo que gana paga sus ___.', 'estudios', 'nubes', 'montañas'],
    ),
  ],
}

const BANDAS = [B12, B34, B56]

/** Banda de 1.°-2.° (0), 3.°-4.° (1) o 5.°-6.° (2). */
export const bandaDe = (grado) => (grado <= 2 ? 0 : grado <= 4 ? 1 : 2)

/**
 * Qué escalones de la banda usa cada curso y nivel: el curso impar empieza
 * abajo, el par arriba, y el nivel P mezcla dos para tener de dónde elegir.
 */
export function escalonesDe(grado, nivel) {
  const impar = grado % 2 === 1
  if (nivel === 'N') return impar ? ['N'] : ['P']
  if (nivel === 'P') return impar ? ['N', 'P'] : ['P', 'L']
  return impar ? ['P'] : ['L']
}

/** Relatos de ese curso y nivel. */
export const relatosDe = (grado, nivel) =>
  escalonesDe(grado, nivel).flatMap((k) => BANDAS[bandaDe(grado)][k])

export const TODOS_LOS_RELATOS = BANDAS.flatMap((b) => [...b.N, ...b.P, ...b.L])
