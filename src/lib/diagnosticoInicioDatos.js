/**
 * Las pruebas del DIAGNÓSTICO DE INICIO 2027 (dueño, 29-12-2026), una por año de
 * Primaria y de Secundaria. Ver lib/diagnosticoInicio.js para el porqué.
 *
 * QUÉ MIDE CADA UNA. Lo que el estudiante debería traer del año ANTERIOR: el
 * diagnóstico se da el primer día, antes de enseñar nada del año nuevo. La de
 * 1.° de Primaria mira lo que se espera al salir de Inicial y se da de uno en
 * uno, porque a esa edad todavía no leen una prueba.
 *
 * Todo el texto es WinAnsi (sale en jsPDF con Helvetica): «-» para el menos,
 * sin raíces, pi ni subíndices; los exponentes sólo ² y ³.
 *
 * Forma:
 *   lectura:    { titulo, texto, preguntas: [q] }   ·  1.°: { tareas: [texto] }
 *   escritura:  { consigna }                        ·  1.°: { tareas: [texto] }
 *   matematica: [q] con su dominio                  ·  1.°: [{ texto, dominio }]
 *   q = { texto, opciones: [4], correcta: índice, dominio? }
 *
 * Dominios de Matemática (los del Anexo 2 de la Estrategia 2026):
 *   n = Números y operaciones · g = Geometría y medida · e = Estadística y patrones
 */

const q = (texto, opciones, correcta, dominio) => ({
  texto,
  opciones,
  correcta,
  ...(dominio ? { dominio } : {}),
})

/** La rúbrica de escritura: la misma para todos, cambia lo que se pide. 0, 1 o 2 cada criterio. */
export const CRITERIOS_ESCRITURA = {
  primaria: [
    'Responde a lo que pide la consigna y se entiende lo que quiere decir.',
    'Las ideas siguen un orden (inicio, desarrollo y cierre, o razones en orden).',
    'Usa mayúscula al inicio, punto al final y separa bien las palabras.',
    'Escribe las palabras de uso frecuente con las letras correctas.',
  ],
  secundaria: [
    'Adecuación: responde a la consigna con una postura o propósito claro.',
    'Argumentación: desarrolla al menos dos razones con datos o ejemplos.',
    'Estructura y cohesión: párrafos con introducción, desarrollo y cierre, unidos con conectores.',
    'Corrección: ortografía, acentuación y puntuación.',
  ],
}

export const PRUEBAS = {
  primaria: {
    1: {
      mide: 'lo esperado al terminar Educación Inicial',
      individual: true,
      lectura: {
        tareas: [
          'Reconoce su nombre escrito entre otros tres nombres.',
          'Nombra las cinco vocales al verlas en la lámina.',
          'Reconoce al menos tres consonantes de la lámina (m, p, s, l).',
          'Lee o reconoce una palabra con ayuda del dibujo (sol, mamá, casa).',
          'Señala en la lámina dónde hay dibujo y dónde hay escritura.',
          'Cuenta con sus palabras lo que pasa en un cuento corto que usted le lee.',
        ],
      },
      escritura: {
        tareas: [
          'Escribe su nombre, aunque le falten letras.',
          'Copia una palabra corta de la pizarra (sol).',
          'Traza siguiendo el modelo: una línea, un círculo y un zigzag.',
          'Intenta escribir a su manera una palabra que usted le dicta (pato).',
        ],
      },
      matematica: [
        { texto: 'Cuenta de memoria hasta 20.', dominio: 'n' },
        { texto: 'Cuenta hasta 10 objetos y dice cuántos hay.', dominio: 'n' },
        { texto: 'Reconoce los números del 1 al 9 en la lámina.', dominio: 'n' },
        { texto: 'Compara dos grupos de objetos y dice dónde hay más.', dominio: 'n' },
        { texto: 'Junta 3 y 2 objetos y dice cuántos son en total.', dominio: 'n' },
        { texto: 'Nombra el círculo, el cuadrado y el triángulo de la lámina.', dominio: 'g' },
        { texto: 'Ordena tres objetos del más pequeño al más grande.', dominio: 'g' },
        { texto: 'Continúa una serie de figuras (círculo, cuadrado, círculo, cuadrado…).', dominio: 'e' },
      ],
    },

    2: {
      mide: 'lo de 1.° de Primaria',
      lectura: {
        titulo: 'El perro de Lucía',
        texto:
          'Lucía tiene un perro café. Se llama Toby. Toby come mucho y juega en el patio. Un día, Toby se escondió debajo de la cama. Lucía lo buscó por toda la casa. Al fin lo encontró dormido. Lucía se rio mucho.',
        preguntas: [
          q('¿De qué color es el perro?', ['Negro', 'Café', 'Blanco', 'Gris'], 1),
          q('¿Dónde juega Toby?', ['En la calle', 'En la escuela', 'En el patio', 'En el río'], 2),
          q('¿Dónde estaba Toby?', ['En el patio', 'Debajo de la cama', 'En la cocina', 'En la calle'], 1),
          q('¿Cómo se sintió Lucía al final?', ['Triste', 'Enojada', 'Contenta', 'Asustada'], 2),
          q('¿Por qué Lucía buscó a Toby?', ['Porque no lo veía', 'Porque tenía hambre', 'Porque llovía', 'Porque quería bañarlo'], 0),
        ],
      },
      escritura: {
        consigna: 'Dibuja tu comida favorita y escribe dos oraciones sobre ella.',
      },
      matematica: [
        q('¿Qué número viene después del 39?', ['30', '40', '38', '49'], 1, 'n'),
        q('5 + 4 =', ['8', '9', '10', '1'], 1, 'n'),
        q('12 - 5 =', ['7', '8', '6', '17'], 0, 'n'),
        q('¿Cuál es el número mayor?', ['58', '85', '49', '80'], 1, 'n'),
        q('3 decenas y 6 unidades es:', ['63', '36', '9', '306'], 1, 'n'),
        q('Ana tiene 8 marraquetas y compra 6 más. ¿Cuántas tiene?', ['2', '13', '14', '15'], 2, 'n'),
        q('¿Qué figura tiene 3 lados?', ['Círculo', 'Cuadrado', 'Triángulo', 'Rectángulo'], 2, 'g'),
        q('Sigue la serie: 2, 4, 6, 8, …', ['9', '10', '12', '7'], 1, 'e'),
        q('Pedro tenía 15 canicas y perdió 4. ¿Cuántas le quedan?', ['19', '11', '10', '9'], 1, 'n'),
        q('¿Qué día viene después del jueves?', ['Miércoles', 'Sábado', 'Viernes', 'Domingo'], 2, 'g'),
      ],
    },

    3: {
      mide: 'lo de 2.° de Primaria',
      lectura: {
        titulo: 'La feria de los domingos',
        texto:
          'Todos los domingos, Marcos acompaña a su abuela a la feria de Sacaba. Ella vende papas, habas y choclos. Marcos ayuda a acomodar las verduras en canastas. A las doce, la abuela le compra un api con pastel. Por la tarde, cuando ya no queda nada, los dos vuelven a casa en micro. Marcos llega cansado, pero feliz, porque aprendió a dar el cambio.',
        preguntas: [
          q('¿Qué día van a la feria?', ['El sábado', 'El domingo', 'El lunes', 'Todos los días'], 1),
          q('¿Qué vende la abuela?', ['Frutas y pan', 'Papas, habas y choclos', 'Ropa', 'Juguetes'], 1),
          q('¿Qué hace Marcos en la feria?', ['Juega', 'Ayuda a acomodar las verduras', 'Vende pasteles', 'Duerme'], 1),
          q('¿Por qué vuelven a casa por la tarde?', ['Porque llueve', 'Porque ya vendieron todo', 'Porque la abuela está enferma', 'Porque cierran la feria'], 1),
          q('¿Qué aprendió Marcos?', ['A cocinar', 'A dar el cambio', 'A manejar', 'A sembrar'], 1),
        ],
      },
      escritura: {
        consigna:
          'Escribe una pequeña historia, de 4 a 6 oraciones, sobre un día en que ayudaste a alguien.',
      },
      matematica: [
        q('245 se lee:', ['Doscientos cuarenta y cinco', 'Dos cuatro cinco', 'Doscientos cincuenta y cuatro', 'Veinticuatro cinco'], 0, 'n'),
        q('37 + 25 =', ['52', '62', '512', '61'], 1, 'n'),
        q('80 - 36 =', ['44', '56', '54', '46'], 0, 'n'),
        q('¿Cuánto vale el 7 en el número 472?', ['7', '70', '700', '47'], 1, 'n'),
        q('Hay 3 bolsas con 5 naranjas cada una. ¿Cuántas naranjas hay?', ['8', '15', '35', '2'], 1, 'n'),
        q('Ordena de menor a mayor: 310, 103, 130', ['103, 130, 310', '310, 130, 103', '130, 103, 310', '103, 310, 130'], 0, 'n'),
        q('Un billete de Bs 20 y dos monedas de Bs 2 suman:', ['Bs 22', 'Bs 24', 'Bs 40', 'Bs 26'], 1, 'n'),
        q('¿Con qué mides el largo de tu cuaderno?', ['Balanza', 'Reloj', 'Regla', 'Termómetro'], 2, 'g'),
        q('¿Cuántos lados tiene un cuadrado?', ['3', '4', '5', '6'], 1, 'g'),
        q('En un curso hay 14 niñas y 12 niños. ¿Cuántos estudiantes hay?', ['2', '24', '26', '36'], 2, 'e'),
      ],
    },

    4: {
      mide: 'lo de 3.° de Primaria',
      lectura: {
        titulo: 'La llama',
        texto:
          'La llama es un animal de los Andes. Vive en el altiplano de Bolivia, Perú, Chile y Argentina, donde hace mucho frío. Su lana es gruesa y la protege de las heladas. Las familias del campo usan la lana para tejer chompas, ponchos y frazadas. La llama también sirve para cargar productos de un lugar a otro, aunque no lleva más de 30 kilos: si la carga pesa demasiado, se echa al suelo y no camina. Come pasto y bebe poca agua. Por todo esto, la llama es muy importante para las comunidades andinas.',
        preguntas: [
          q('¿Dónde vive la llama?', ['En la selva', 'En el altiplano', 'En el mar', 'En la ciudad'], 1),
          q('¿Para qué le sirve su lana gruesa?', ['Para nadar', 'Para protegerse del frío', 'Para correr rápido', 'Para comer'], 1),
          q('¿Qué hace la llama si la carga es muy pesada?', ['Corre', 'Se echa y no camina', 'Come más', 'Salta'], 1),
          q('¿Qué tipo de texto es?', ['Un cuento', 'Una receta', 'Un texto informativo', 'Una poesía'], 2),
          q('La idea principal del texto es:', ['La llama come pasto', 'La llama es importante para las comunidades andinas', 'En el altiplano hace frío', 'Las chompas son abrigadas'], 1),
        ],
      },
      escritura: {
        consigna:
          'Escribe una carta a un amigo o amiga contándole cómo pasaste tus vacaciones. Pon la fecha, el saludo y la despedida.',
      },
      matematica: [
        q('4 × 7 =', ['11', '24', '28', '32'], 2, 'n'),
        q('36 ÷ 4 =', ['9', '8', '6', '32'], 0, 'n'),
        q('1.250 + 375 =', ['1.525', '1.625', '1.615', '4.000'], 1, 'n'),
        q('900 - 457 =', ['443', '543', '453', '557'], 0, 'n'),
        q('Una torta se corta en 4 partes iguales y se comen 3. ¿Qué fracción se comieron?', ['1/4', '3/4', '4/3', '3/1'], 1, 'n'),
        q('Una cancha mide 8 m de largo y 5 m de ancho. ¿Cuál es su perímetro?', ['13 m', '40 m', '26 m', '18 m'], 2, 'g'),
        q('Doña Rosa vende 6 cajas de 12 huevos. ¿Cuántos huevos vende?', ['18', '62', '72', '66'], 2, 'n'),
        q('¿Cuántos minutos tiene una hora?', ['100', '60', '30', '24'], 1, 'g'),
        q('3.408 es igual a:', ['3.000 + 400 + 8', '3.000 + 40 + 8', '300 + 40 + 8', '3.000 + 400 + 80'], 0, 'n'),
        q('En una encuesta, 8 estudiantes eligieron plátano, 5 manzana y 11 mandarina. ¿Qué fruta eligieron más?', ['Plátano', 'Manzana', 'Mandarina', 'Ninguna'], 2, 'e'),
      ],
    },

    5: {
      mide: 'lo de 4.° de Primaria',
      lectura: {
        titulo: 'El huerto de la escuela',
        texto:
          'En la escuela de Tiquipaya, el curso de cuarto decidió hacer un huerto. Al principio nadie sabía cómo empezar. La profesora Elena les propuso dividirse el trabajo: unos limpiarían el terreno, otros traerían abono y otros conseguirían semillas. Durante dos semanas regaron las plantas cada mañana. Sin embargo, un fin de semana nadie fue a regar y varias lechugas se secaron. Los estudiantes se pusieron tristes, pero en lugar de abandonar el huerto, organizaron turnos también para los sábados. Tres meses después cosecharon zanahorias, lechugas y rábanos, y prepararon una ensalada para toda la escuela. Ese día entendieron que el trabajo en equipo necesita la responsabilidad de todos.',
        preguntas: [
          q('¿Quién propuso dividir el trabajo?', ['El director', 'La profesora Elena', 'Los padres', 'Un estudiante'], 1),
          q('¿Por qué se secaron las lechugas?', ['Por mucha lluvia', 'Porque nadie regó un fin de semana', 'Por los insectos', 'Porque se las comieron'], 1),
          q('¿Qué hicieron los estudiantes después del problema?', ['Abandonaron el huerto', 'Organizaron turnos para los sábados', 'Compraron lechugas', 'Culparon a la profesora'], 1),
          q('En el texto, «cosecharon» quiere decir:', ['Sembraron', 'Recogieron lo que creció', 'Regaron', 'Vendieron'], 1),
          q('¿Cuál es la enseñanza del texto?', ['Las lechugas son difíciles de cultivar', 'El trabajo en equipo necesita la responsabilidad de todos', 'Hay que comer ensalada', 'El fin de semana es para descansar'], 1),
        ],
      },
      escritura: {
        consigna:
          'Escribe uno o dos párrafos con tu opinión: ¿los estudiantes deberían ayudar a cuidar la escuela? Da al menos dos razones.',
      },
      matematica: [
        q('125 × 4 =', ['400', '500', '520', '129'], 1, 'n'),
        q('648 ÷ 6 =', ['18', '108', '180', '118'], 1, 'n'),
        q('2/7 + 3/7 =', ['5/14', '5/7', '6/7', '1'], 1, 'n'),
        q('¿Qué fracción es igual a 1/2?', ['2/3', '3/6', '1/4', '2/5'], 1, 'n'),
        q('4.506.000 se lee:', ['Cuatro millones quinientos seis mil', 'Cuatro mil quinientos seis', 'Cuatrocientos cincuenta mil seis', 'Cuarenta y cinco millones seis mil'], 0, 'n'),
        q('¿Cuál es el área de un rectángulo de 9 cm por 6 cm?', ['15 cm²', '30 cm²', '54 cm²', '45 cm²'], 2, 'g'),
        q('Un ángulo de 90° se llama:', ['Agudo', 'Recto', 'Obtuso', 'Llano'], 1, 'g'),
        q('Juan compró 3 cuadernos a Bs 7,50 cada uno. ¿Cuánto pagó?', ['Bs 21,50', 'Bs 22,50', 'Bs 10,50', 'Bs 25,00'], 1, 'n'),
        q('Redondea 3.786 a la centena más cercana:', ['3.700', '3.800', '3.790', '4.000'], 1, 'n'),
        q('Lía sacó 60, 70 y 80 en tres pruebas. ¿Cuál es su promedio?', ['60', '70', '75', '210'], 1, 'e'),
      ],
    },

    6: {
      mide: 'lo de 5.° de Primaria',
      lectura: {
        titulo: 'El agua del lago Poopó',
        texto:
          'El lago Poopó, en Oruro, fue durante mucho tiempo el segundo lago más grande de Bolivia. En 2015 casi desapareció. Los científicos explican que hubo varias causas: años con pocas lluvias, temperaturas más altas que evaporaron el agua y el uso del agua de los ríos para la agricultura y la minería. Cuando el lago se secó, miles de peces y aves murieron, y muchas familias de pescadores urus tuvieron que dejar sus comunidades para buscar trabajo en otros lugares. Desde entonces, el lago se recupera en parte en los años de lluvia, pero vuelve a bajar en las épocas secas. Los expertos recomiendan cuidar el agua de los ríos que lo alimentan, controlar la contaminación minera y planificar el riego. El caso del Poopó muestra que un lago no es solo agua: es la vida de las personas y los animales que dependen de él.',
        preguntas: [
          q('¿En qué departamento está el lago Poopó?', ['La Paz', 'Oruro', 'Potosí', 'Cochabamba'], 1),
          q('Según el texto, ¿cuál NO fue una causa de que el lago se secara?', ['Pocas lluvias', 'Temperaturas más altas', 'El uso del agua para minería y agricultura', 'La pesca excesiva'], 3),
          q('¿Qué les pasó a muchas familias urus?', ['Se hicieron mineras', 'Dejaron sus comunidades para buscar trabajo', 'Construyeron otro lago', 'Se fueron de vacaciones'], 1),
          q('¿Qué quiere decir el autor con «un lago no es solo agua»?', ['Que el lago tiene sal', 'Que de él depende la vida de personas y animales', 'Que el agua está sucia', 'Que el lago es pequeño'], 1),
          q('¿Cuál es el propósito principal del texto?', ['Contar un cuento', 'Informar y hacer reflexionar sobre el cuidado del agua', 'Vender pescado', 'Describir la ropa de los urus'], 1),
        ],
      },
      escritura: {
        consigna:
          'Escribe dos o tres párrafos proponiendo dos acciones concretas para cuidar el agua en tu casa o en tu escuela. Explica por qué funcionarían.',
      },
      matematica: [
        q('3,5 + 2,75 =', ['5,80', '6,25', '6,15', '5,25'], 1, 'n'),
        q('4,2 × 3 =', ['12,6', '12,2', '7,2', '126'], 0, 'n'),
        q('¿Cuánto es 3/4 de 20?', ['12', '15', '5', '16'], 1, 'n'),
        q('1/2 + 1/4 =', ['2/6', '3/4', '1/6', '2/4'], 1, 'n'),
        q('El 50 % de 80 es:', ['30', '40', '50', '160'], 1, 'n'),
        q('¿Cuál es el volumen de una caja de 5 cm × 4 cm × 2 cm?', ['11 cm³', '40 cm³', '20 cm³', '28 cm³'], 1, 'g'),
        q('Si 3 cuadernos cuestan Bs 18, ¿cuánto cuestan 5?', ['Bs 25', 'Bs 30', 'Bs 23', 'Bs 36'], 1, 'n'),
        q('¿Cuál es el mínimo común múltiplo de 4 y 6?', ['2', '10', '12', '24'], 2, 'n'),
        q('Un terreno triangular tiene 10 m de base y 6 m de altura. ¿Cuál es su área?', ['60 m²', '30 m²', '16 m²', '32 m²'], 1, 'g'),
        q('En un gráfico de barras, el curso A juntó 45 botellas, el B 30 y el C 60. ¿Cuántas más juntó el C que el B?', ['15', '30', '90', '60'], 1, 'e'),
      ],
    },
  },

  secundaria: {
    1: {
      mide: 'lo de 6.° de Primaria',
      lectura: {
        titulo: 'Las abejas que nadie ve',
        texto:
          'Cuando pensamos en abejas, casi siempre imaginamos la abeja de miel, que vive en colmenas y fue traída de Europa. Sin embargo, en Bolivia viven cientos de especies de abejas nativas, muchas de ellas sin aguijón. En los valles y en la Amazonía, algunas familias crían abejas nativas en troncos o cajas de madera: su miel es más líquida y se usa desde hace siglos como remedio para la tos y las heridas.\n' +
          'Las abejas nativas son importantes por algo más que la miel. Al visitar las flores, llevan el polen de una planta a otra y así permiten que se formen frutos y semillas. Sin ellas, cultivos como el tomate, el café o el cacao producirían mucho menos.\n' +
          'Hoy estas abejas están en peligro. El uso de venenos en los cultivos, los chaqueos y la pérdida de bosques destruyen sus nidos. Algunos investigadores proponen sembrar plantas con flores en las orillas de los cultivos y usar menos pesticidas. Proteger a las abejas nativas, dicen, es proteger también nuestra comida.',
        preguntas: [
          q('¿Qué diferencia a muchas abejas nativas de la abeja de miel?', ['No hacen miel', 'No tienen aguijón', 'Viven en Europa', 'Son más grandes'], 1),
          q('Según el texto, ¿por qué las abejas nativas son importantes para los cultivos?', ['Porque comen plagas', 'Porque llevan el polen y permiten que se formen frutos', 'Porque dan sombra', 'Porque abonan el suelo'], 1),
          q('¿Qué palabra podría reemplazar a «chaqueos» en el texto?', ['Cosechas', 'Quemas de monte', 'Lluvias', 'Ferias'], 1),
          q('¿Cuál es la idea principal del tercer párrafo?', ['La miel cura la tos', 'Las abejas nativas están en peligro y se proponen soluciones', 'El café necesita sombra', 'Los investigadores crían abejas'], 1),
          q('¿Qué opinión defiende el autor?', ['Hay que traer más abejas europeas', 'Proteger a las abejas nativas es proteger nuestra comida', 'Los pesticidas son necesarios', 'La miel nativa es mejor que la europea'], 1),
          q('¿Para qué sirve el primer párrafo?', ['Para presentar el tema contrastándolo con lo que la gente cree', 'Para dar una receta', 'Para criticar a los apicultores', 'Para concluir'], 0),
        ],
      },
      escritura: {
        consigna:
          'Escribe un texto de opinión de tres párrafos (introducción, desarrollo y conclusión): ¿se debería prohibir el celular en el aula?',
      },
      matematica: [
        q('2,4 × 1,5 =', ['3,6', '3,9', '36', '2,9'], 0, 'n'),
        q('3/5 ÷ 1/2 =', ['3/10', '6/5', '5/6', '1/2'], 1, 'n'),
        q('El 25 % de 240 es:', ['24', '48', '60', '96'], 2, 'n'),
        q('Una receta para 4 personas usa 300 g de arroz. ¿Cuánto se necesita para 10 personas?', ['600 g', '750 g', '900 g', '1.200 g'], 1, 'n'),
        q('¿Cuál es el máximo común divisor de 18 y 24?', ['3', '6', '12', '72'], 1, 'n'),
        q('El área de un círculo de radio 10 cm (usa 3,14) es:', ['31,4 cm²', '62,8 cm²', '314 cm²', '100 cm²'], 2, 'g'),
        q('Dos ángulos de un triángulo miden 50° y 70°. ¿Cuánto mide el tercero?', ['60°', '80°', '120°', '180°'], 0, 'g'),
        q('2³ + 4 × 3 =', ['18', '20', '36', '30'], 1, 'n'),
        q('En un mapa a escala 1:100.000, 3 cm equivalen a:', ['3 km', '30 km', '300 m', '3 m'], 0, 'g'),
        q('¿Cuál es la media de 12, 15, 9 y 14?', ['12', '12,5', '13', '50'], 1, 'e'),
      ],
    },

    2: {
      mide: 'lo de 1.° de Secundaria',
      lectura: {
        titulo: 'El teleférico que cambió una ciudad',
        texto:
          'Antes de 2014, viajar de El Alto al centro de La Paz podía tomar más de una hora en minibús, atrapado en el tráfico de la autopista. Ese año se inauguró la primera línea de Mi Teleférico, y el mismo viaje empezó a hacerse en unos diez minutos, colgado sobre la ciudad. Hoy la red tiene diez líneas y es una de las más largas del mundo en su tipo.\n' +
          'El teleférico trajo ventajas claras: menos tiempo de viaje, menos humo de motores y una forma de transporte segura. Además, se convirtió en un atractivo turístico. Pero también recibió críticas. Algunos vecinos reclaman que las estaciones se construyeron sin consultarles; otros señalan que el pasaje, aunque bajo, sigue siendo caro para quien hace varios viajes al día, y que el sistema costó mucho dinero que podría haberse usado en otras necesidades.\n' +
          'Para los urbanistas, el caso de La Paz demuestra que una ciudad de montaña puede buscar soluciones distintas a las de una ciudad plana. La pregunta que queda es cómo hacer que esas soluciones lleguen a todos por igual.',
        preguntas: [
          q('¿Cuánto tiempo podía tomar antes el viaje de El Alto al centro?', ['Diez minutos', 'Más de una hora', 'Media hora', 'Dos días'], 1),
          q('¿Cuál de estas es una crítica que menciona el texto?', ['Contamina mucho', 'Algunas estaciones se construyeron sin consultar a los vecinos', 'Es muy lento', 'Es inseguro'], 1),
          q('En el texto, los «urbanistas» son:', ['Turistas', 'Especialistas que planifican ciudades', 'Choferes de minibús', 'Vecinos de El Alto'], 1),
          q('¿Cómo está organizado el texto?', ['Solo presenta ventajas', 'Antecedente, ventajas, críticas y reflexión final', 'Una lista de estaciones', 'Una entrevista'], 1),
          q('¿Qué se puede inferir de la última oración?', ['Que el teleférico ya beneficia a todos por igual', 'Que aún falta que los beneficios lleguen a todos', 'Que hay que cerrar el teleférico', 'Que el autor es turista'], 1),
          q('¿Cuál es la postura del autor?', ['Totalmente en contra', 'Reconoce ventajas y críticas de forma equilibrada', 'Solo le interesa el precio', 'Prefiere los minibuses'], 1),
        ],
      },
      escritura: {
        consigna:
          'Escribe un artículo de opinión de tres párrafos sobre un problema de tu barrio o comunidad, y propone una solución.',
      },
      matematica: [
        q('(-8) + 5 =', ['-13', '-3', '3', '13'], 1, 'n'),
        q('(-4) × (-6) =', ['-24', '24', '-10', '10'], 1, 'n'),
        q('Si 5x - 3 = 17, ¿cuánto vale x?', ['2', '3', '4', '14/5'], 2, 'n'),
        q('5² - 3² =', ['4', '16', '2', '34'], 1, 'n'),
        q('4 obreros hacen una pared en 6 días. ¿En cuántos días la hacen 8 obreros?', ['12', '3', '4', '2'], 1, 'n'),
        q('Reduce: 3a + 2b - a + 4b', ['2a + 6b', '4a + 6b', '2a + 2b', '8ab'], 0, 'n'),
        q('Con un descuento del 20 %, un artículo de Bs 150 cuesta:', ['Bs 130', 'Bs 120', 'Bs 30', 'Bs 100'], 1, 'n'),
        q('Un cuadrado tiene 49 m² de área. ¿Cuánto mide su lado?', ['7 m', '12,25 m', '24,5 m', '14 m'], 0, 'g'),
        q('Ordena de menor a mayor: -2, 3, -5, 0', ['-5, -2, 0, 3', '-2, -5, 0, 3', '0, -2, -5, 3', '3, 0, -2, -5'], 0, 'n'),
        q('Al lanzar un dado, ¿cuál es la probabilidad de sacar un número par?', ['1/6', '1/3', '1/2', '2/3'], 2, 'e'),
      ],
    },

    3: {
      mide: 'lo de 2.° de Secundaria',
      lectura: {
        titulo: 'El precio de la fama',
        texto:
          'A comienzos de este siglo, la quinua era un alimento de los pueblos del altiplano que pocos conocían fuera de los Andes. Cuando nutricionistas de otros países destacaron su alto valor en proteínas, la demanda creció de golpe y, en pocos años, su precio internacional se multiplicó. Las Naciones Unidas incluso declararon 2013 como Año Internacional de la Quinua.\n' +
          'Para muchos productores de Oruro y Potosí, el auge significó ingresos que nunca habían tenido: pudieron comprar tractores, mandar a sus hijos a la universidad y mejorar sus casas. Pero la fama también trajo problemas. Para sembrar más, se araron tierras que antes descansaban o servían de pastoreo para las llamas, cuyo estiércol abonaba el suelo. Sin descanso y sin abono, algunos suelos se empobrecieron y el viento empezó a llevarse la tierra.\n' +
          'Además, cuando otros países comenzaron a cultivar quinua, el precio volvió a bajar y muchas familias que se habían endeudado quedaron en dificultades.\n' +
          'La historia de la quinua plantea una pregunta difícil: ¿cómo aprovechar una oportunidad económica sin destruir la base que la hace posible?',
        preguntas: [
          q('¿Por qué creció la demanda de quinua?', ['Por una sequía', 'Porque se destacó su valor nutritivo', 'Porque bajó su precio', 'Por una ley boliviana'], 1),
          q('¿Qué relación hay entre las llamas y el suelo, según el texto?', ['Las llamas destruían el suelo', 'El estiércol de las llamas abonaba el suelo', 'Las llamas comían la quinua', 'No hay relación'], 1),
          q('¿Qué consecuencia tuvo arar las tierras que descansaban?', ['Más lluvia', 'Suelos empobrecidos y llevados por el viento', 'Más llamas', 'Precios más altos'], 1),
          q('En el texto, «auge» significa:', ['Caída', 'Período de crecimiento y éxito', 'Enfermedad', 'Mala cosecha'], 1),
          q('El último párrafo:', ['Resume con una pregunta el dilema del texto', 'Cuenta un hecho nuevo', 'Da una receta', 'Contradice todo lo anterior'], 0),
          q('¿Qué título expresa mejor la idea central?', ['Recetas con quinua', 'La quinua: oportunidad económica con costos para la tierra', 'Los tractores del altiplano', 'Historia de las Naciones Unidas'], 1),
        ],
      },
      escritura: {
        consigna:
          'Escribe un texto argumentativo de tres o cuatro párrafos: ¿le conviene a una comunidad producir solo lo que más se vende? Usa al menos un dato o ejemplo.',
      },
      matematica: [
        q('Resuelve 3(x - 2) = 2x + 4. x =', ['2', '6', '10', '-2'], 2, 'n'),
        q('(x + 3)² =', ['x² + 9', 'x² + 6x + 9', 'x² + 3x + 9', '2x + 6'], 1, 'n'),
        q('Factoriza x² - 16:', ['(x - 4)²', '(x + 4)(x - 4)', '(x - 8)(x + 2)', 'x(x - 16)'], 1, 'n'),
        q('Los catetos de un triángulo rectángulo miden 6 y 8. ¿Cuánto mide la hipotenusa?', ['10', '14', '12', '48'], 0, 'g'),
        q('Si f(x) = 2x + 1, ¿cuánto es f(3)?', ['5', '6', '7', '9'], 2, 'n'),
        q('Resuelve: x + y = 10 ; x - y = 4', ['x = 6, y = 4', 'x = 7, y = 3', 'x = 8, y = 2', 'x = 5, y = 5'], 1, 'n'),
        q('¿Cuál es la pendiente de la recta que pasa por (0, 1) y (2, 5)?', ['2', '3', '4', '1/2'], 0, 'g'),
        q('Un taxi cobra Bs 5 fijos más Bs 2 por kilómetro. ¿Qué expresión da el costo de x km?', ['5x + 2', '2x + 5', '7x', '5 + x'], 1, 'n'),
        q('¿Cuánto suman los ángulos interiores de un hexágono?', ['360°', '540°', '720°', '1.080°'], 2, 'g'),
        q('En 40 lanzamientos de una moneda salieron 22 caras. ¿Cuál es la frecuencia relativa de cara?', ['0,22', '0,55', '0,45', '22'], 1, 'e'),
      ],
    },

    4: {
      mide: 'lo de 3.° de Secundaria',
      lectura: {
        titulo: '¿Leer en papel o en pantalla?',
        texto:
          'En los últimos años, muchos colegios han reemplazado libros por tabletas o celulares. Parece lógico: un dispositivo puede guardar cientos de libros y no pesa en la mochila. Sin embargo, varias investigaciones sugieren que la decisión no es tan simple.\n' +
          'Un análisis de decenas de estudios, publicado en 2018 por investigadores europeos, encontró que los estudiantes comprenden algo mejor los textos informativos largos cuando los leen en papel. La diferencia fue mayor cuando tenían poco tiempo para leer. Los autores proponen una explicación: frente a la pantalla solemos leer más rápido y saltando, como cuando revisamos mensajes, y confiamos demasiado en que entendimos.\n' +
          'Esto no significa que la pantalla sea mala. Para buscar un dato, ver un video que explique un experimento o leer un texto corto, puede ser muy útil. Y para estudiantes con dificultades visuales, poder agrandar la letra es una gran ventaja.\n' +
          'La conclusión de los especialistas no es elegir uno y prohibir el otro, sino enseñar a leer con atención en ambos: detenerse, subrayar, volver atrás y preguntarse qué se entendió. En Bolivia, el reglamento de 2026 pide practicar en todas las áreas la lectura en papel y la escritura a mano, sin dejar de lado lo digital.',
        preguntas: [
          q('Según el estudio de 2018, ¿cuándo fue mayor la ventaja del papel?', ['Con textos cortos', 'Cuando había poco tiempo para leer', 'Con videos', 'Con poesía'], 1),
          q('¿Qué explicación dan los autores?', ['La pantalla daña la vista', 'En pantalla leemos rápido, saltando, y creemos haber entendido', 'El papel es más barato', 'Las tabletas se descargan'], 1),
          q('¿Para qué sirve el tercer párrafo?', ['Para matizar, mostrando ventajas de la pantalla', 'Para repetir el estudio', 'Para criticar a Bolivia', 'Para pedir que se prohíban las pantallas'], 0),
          q('¿Cuál es la conclusión de los especialistas?', ['Prohibir las pantallas', 'Usar solo pantallas', 'Enseñar a leer con atención en ambos formatos', 'Leer solo textos cortos'], 2),
          q('¿Qué recurso usa el autor para dar credibilidad?', ['Una anécdota personal', 'Un estudio de investigadores y el reglamento', 'Una canción', 'Un chiste'], 1),
          q('La frase «la decisión no es tan simple» anticipa que el texto:', ['Presentará matices y evidencias', 'Contará un cuento', 'Dará una receta', 'Cambiará de tema'], 0),
        ],
      },
      escritura: {
        consigna:
          'Escribe un texto argumentativo de cuatro párrafos: ¿en tu colegio se debería leer más en papel o en pantalla? Incluye un argumento contrario y respóndelo.',
      },
      matematica: [
        q('Las soluciones de x² - 5x + 6 = 0 son:', ['x = 2 y x = 3', 'x = -2 y x = -3', 'x = 1 y x = 6', 'x = 5 y x = 1'], 0, 'n'),
        q('¿Cuánto vale sen 30°?', ['0,5', '1', '0', '0,3'], 0, 'g'),
        q('Un poste da una sombra de 4 m; a la misma hora, una persona de 1,5 m da una sombra de 1 m. ¿Cuánto mide el poste?', ['4 m', '5,5 m', '6 m', '2,7 m'], 2, 'g'),
        q('¿Cuál es el vértice de la parábola y = x² - 4x + 1?', ['(2, -3)', '(-2, 13)', '(4, 1)', '(0, 1)'], 0, 'n'),
        q('Si 2 elevado a x es igual a 32, ¿cuánto vale x?', ['4', '5', '6', '16'], 1, 'n'),
        q('¿Cuál es la distancia entre los puntos (1, 2) y (4, 6)?', ['5', '7', '25', '3'], 0, 'g'),
        q('Una recta corta el eje y en 3 y tiene pendiente -2. Su ecuación es:', ['y = 3x - 2', 'y = -2x + 3', 'y = 2x + 3', 'y = -3x + 2'], 1, 'n'),
        q('Simplifica (x² - 9) / (x - 3):', ['x - 3', 'x + 3', 'x² - 3', '3'], 1, 'n'),
        q('Bs 2.000 al 5 % de interés simple anual, ¿cuánto interés dan en 3 años?', ['Bs 100', 'Bs 300', 'Bs 3.000', 'Bs 2.300'], 1, 'n'),
        q('¿Cuál es la probabilidad de sacar dos caras al lanzar dos monedas?', ['1/2', '1/3', '1/4', '3/4'], 2, 'e'),
      ],
    },

    5: {
      mide: 'lo de 4.° de Secundaria',
      lectura: {
        titulo: 'Una mentira que viaja más rápido',
        texto:
          'En 2018, un equipo del Instituto Tecnológico de Massachusetts (MIT) analizó millones de publicaciones en Twitter y llegó a una conclusión inquietante: las noticias falsas se difundían más lejos y más rápido que las verdaderas. Lo sorprendente fue la causa: no eran principalmente los programas automáticos, los llamados bots, sino las personas, que compartían más las noticias falsas porque resultaban novedosas y provocaban emociones fuertes, como la sorpresa o la indignación.\n' +
          'El problema no se queda en internet. Durante la pandemia de COVID-19, en varios países, incluida Bolivia, circularon por WhatsApp supuestos remedios sin respaldo científico, y algunas personas se intoxicaron al tomarlos.\n' +
          '¿Qué podemos hacer? Los especialistas en verificación recomiendan pasos sencillos antes de compartir: revisar quién publica, buscar si otros medios confiables dicen lo mismo, mirar la fecha, desconfiar de los titulares que buscan enojarnos y, sobre todo, detenerse unos segundos. Esa pausa, dicen, es el mejor antídoto.\n' +
          'Algunos proponen que los gobiernos castiguen a quienes difundan noticias falsas. Otros advierten que esas leyes pueden usarse para silenciar a periodistas incómodos. Por eso muchos expertos creen que la educación es la defensa más duradera: un ciudadano que sabe verificar es más difícil de engañar.',
        preguntas: [
          q('Según el estudio del MIT, ¿quiénes difundían más las noticias falsas?', ['Los bots', 'Las personas', 'Los periodistas', 'Los gobiernos'], 1),
          q('¿Por qué se compartían más las noticias falsas?', ['Eran más cortas', 'Eran novedosas y provocaban emociones fuertes', 'Tenían fotos', 'Eran oficiales'], 1),
          q('¿Qué función cumple el ejemplo de la pandemia?', ['Mostrar que la desinformación tiene consecuencias reales', 'Hablar de medicina', 'Criticar a WhatsApp', 'Cambiar de tema'], 0),
          q('«Esa pausa es el mejor antídoto» es:', ['Un dato estadístico', 'Una metáfora: la pausa como remedio contra la desinformación', 'Una ley', 'Una contradicción'], 1),
          q('¿Qué riesgo señalan algunos sobre las leyes contra las noticias falsas?', ['Que son caras', 'Que pueden usarse para silenciar a periodistas', 'Que no existen', 'Que protegen a los bots'], 1),
          q('¿Qué postura sostiene el texto al final?', ['Castigar con cárcel', 'Prohibir internet', 'Educar para verificar es la defensa más duradera', 'No hay nada que hacer'], 2),
        ],
      },
      escritura: {
        consigna:
          'Escribe un texto argumentativo de cuatro párrafos: ¿debería el Estado castigar a quienes difunden noticias falsas? Toma una postura, da dos argumentos y responde a uno contrario.',
      },
      matematica: [
        q('¿Cuánto es el logaritmo en base 10 de 1.000?', ['2', '3', '10', '100'], 1, 'n'),
        q('¿Cuál es el término 10 de la progresión 3, 7, 11, 15, …?', ['39', '43', '40', '36'], 0, 'e'),
        q('sen² x + cos² x =', ['0', '1', '2', 'tan x'], 1, 'g'),
        q('Unas bacterias se duplican cada hora. Si hay 100, ¿cuántas habrá en 4 horas?', ['400', '800', '1.600', '500'], 2, 'n'),
        q('¿Cuál es la mediana de 3, 9, 4, 12, 7?', ['7', '9', '4', '7,5'], 0, 'e'),
        q('Resuelve: 2x + y = 7 ; x - y = 2', ['(3, 1)', '(2, 3)', '(1, 5)', '(4, -1)'], 0, 'n'),
        q('En un triángulo rectángulo la hipotenusa mide 10 y el ángulo opuesto a un cateto es de 30°. Ese cateto mide:', ['5', '10', '8,66', '20'], 0, 'g'),
        q('Resuelve 2x - 5 > 7:', ['x > 1', 'x > 6', 'x < 6', 'x > 12'], 1, 'n'),
        q('¿De cuántas formas se pueden ordenar 4 libros distintos en un estante?', ['4', '16', '24', '12'], 2, 'e'),
        q('Si f(x) = x² - 1 y g(x) = 2x, ¿cuánto es f(g(2))?', ['15', '7', '9', '3'], 0, 'n'),
      ],
    },

    6: {
      mide: 'lo de 5.° de Secundaria',
      lectura: {
        titulo: 'El salar y el futuro',
        texto:
          'Bajo la costra blanca del salar de Uyuni, en Potosí, se encuentra una de las mayores reservas de litio del mundo. El litio es el metal con que se fabrican las baterías de los celulares y de los autos eléctricos, por eso muchos lo llaman «el oro blanco» del siglo XXI. Para Bolivia, que ya vivió los ciclos de la plata y del estaño, la pregunta es inevitable: ¿será esta vez distinto?\n' +
          'Quienes ven una gran oportunidad sostienen que el país no debe limitarse a vender la materia prima, sino producir baterías o al menos sus componentes, y así generar empleos calificados y más ingresos. Recuerdan que en los ciclos anteriores la riqueza salió del país y en las regiones mineras quedó sobre todo pobreza.\n' +
          'Otros advierten sobre los riesgos. Para extraer litio de la salmuera se necesita mucha agua en una zona muy seca, donde las comunidades viven de la quinua, la sal y el turismo. También señalan que la tecnología cambia rápido: si se inventan baterías que usen menos litio, el precio podría caer antes de que el país termine sus plantas.\n' +
          'Entre ambas posturas aparece una tercera: avanzar, pero con estudios ambientales serios, consulta a las comunidades y reglas claras sobre cómo se reparten los beneficios. Según esta mirada, el litio no será una bendición ni una maldición por sí mismo: dependerá de las decisiones que se tomen.',
        preguntas: [
          q('¿Por qué al litio lo llaman «el oro blanco»?', ['Por su color y su gran valor actual para las baterías', 'Porque es oro', 'Porque se usa en joyas', 'Porque es barato'], 0),
          q('¿Qué lección del pasado recuerdan quienes ven una oportunidad?', ['La plata y el estaño dejaron riqueza en las regiones', 'En los ciclos anteriores la riqueza salió y quedó pobreza', 'El estaño era mejor', 'Nunca hubo ciclos mineros'], 1),
          q('¿Cuál es un riesgo ambiental que señala el texto?', ['El ruido', 'El uso de mucha agua en una zona muy seca', 'El frío', 'Los turistas'], 1),
          q('¿Qué función cumple el cuarto párrafo?', ['Presenta una postura intermedia que integra las anteriores', 'Repite el primer párrafo', 'Da precios', 'Narra una historia'], 0),
          q('La pregunta «¿será esta vez distinto?» supone que:', ['Los ciclos anteriores no beneficiaron al país como se esperaba', 'Bolivia nunca tuvo minería', 'El litio ya se acabó', 'El autor no sabe qué es el litio'], 0),
          q('¿Qué tesis plantea el texto al final?', ['El litio es una maldición', 'El litio es una bendición', 'El resultado depende de las decisiones que se tomen', 'Hay que cerrar el salar'], 2),
        ],
      },
      escritura: {
        consigna:
          'Escribe un ensayo breve de cuatro o cinco párrafos: ¿cómo debería Bolivia aprovechar el litio? Presenta tu tesis, dos argumentos con datos o ejemplos, un argumento contrario con su respuesta y una conclusión.',
      },
      matematica: [
        q('Si 3 elevado a x es igual a 81, ¿cuánto vale x?', ['3', '4', '27', '9'], 1, 'n'),
        q('La circunferencia con centro en (0, 0) y radio 5 es:', ['x² + y² = 5', 'x² + y² = 25', 'x + y = 5', 'x² - y² = 25'], 1, 'g'),
        q('¿Cuál es la razón de la progresión 2, 6, 18, 54, …?', ['2', '3', '4', '12'], 1, 'e'),
        q('Logaritmo en base 2 de 8 más logaritmo en base 2 de 4 es:', ['5', '6', '12', '32'], 0, 'n'),
        q('¿Cuántos grupos de 2 personas se pueden formar con 5 personas?', ['10', '20', '25', '5'], 0, 'e'),
        q('En una bolsa hay 3 bolas rojas y 5 azules. ¿Cuál es la probabilidad de sacar una roja?', ['3/5', '3/8', '5/8', '1/3'], 1, 'e'),
        q('¿Cuál es el punto medio entre (2, 4) y (6, 8)?', ['(4, 6)', '(8, 12)', '(2, 2)', '(3, 5)'], 0, 'g'),
        q('Un precio sube 10 % y después baja 10 %. El precio final, comparado con el inicial, es:', ['Igual', '1 % menor', '1 % mayor', '10 % menor'], 1, 'n'),
        q('¿Cuánto vale cos 60°?', ['0,5', '1', '0', '0,87'], 0, 'g'),
        q('Una recta perpendicular a y = 2x + 1 tiene pendiente:', ['2', '-2', '1/2', '-1/2'], 3, 'g'),
      ],
    },
  },
}
