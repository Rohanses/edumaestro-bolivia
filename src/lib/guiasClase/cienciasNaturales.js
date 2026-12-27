import { MOLDES } from './moldes.js'

/**
 * Ciencias Naturales · Primaria (27-12-2026): tercera familia de aula, después
 * de Matemática y Comunicación. Pedido del dueño: «iguala todo» con lo que ya
 * tenía Educación Física (guía de cada clase, página del cuadernillo y su
 * evaluación).
 *
 * DE DÓNDE SALEN. Los títulos del catálogo de 1.° a 6.° (1.° a 3.° desde el
 * 27-12-2026, con explicaciones más cortas y páginas con dibujo): Planes y Programas
 * 2023 (RM 1040/2022), la Ampliación 2026 y los que completan los 12 temas por
 * trimestre. El mismo contenido suele estar escrito de dos o tres maneras («El
 * sistema nervioso: estructura y funcionamiento», «Sistema nervioso:
 * estructura, función, efectos del alcohol»): una guía por contenido.
 *
 * LA CLASE. Pregunta y predicción, explicación del fenómeno, observación o
 * experimento sencillo con materiales del aula o de casa, juego y la página
 * del cuadernillo (molde «ciencias»). Hacer 1 es observar, clasificar o
 * explicar; Hacer 2, registrar o proponer. Los temas del cuerpo (pubertad,
 * reproducción, gestión menstrual) usan lenguaje científico y respetuoso, con
 * preguntas anónimas, y siempre dicen a quién pedir ayuda.
 */

const PLAN_B =
  'Si falta tiempo, el experimento se hace como demostración del maestro y la página del cuadernillo se termina de tarea. La explicación no se recorta.'

const N1 = [
  {
    id: 'cn1-seres-vivos',
    tema: /seres vivos y su h[aá]bitat/i,
    titulo: 'Los seres vivos y su hábitat',
    reto: '¿Dónde vive el pez? ¿Y la vicuña?',
    calentamiento: 'Mostrar fotos de un pez, una vicuña y un loro, y adivinar dónde vive cada uno.',
    explicacion:
      'Los seres vivos nacen, crecen, se alimentan, se reproducen y mueren: plantas, animales y personas. El hábitat es el lugar donde vive un ser vivo y encuentra agua, comida y refugio: el pez vive en el río, la vicuña en el altiplano y el loro en el bosque.',
    ejercicios: [
      'Separar láminas en seres vivos y cosas sin vida (6 min).',
      'Unir cada animal con su hábitat (7 min).',
      'Dibujar un ser vivo de su casa (7 min).',
    ],
    juego:
      '«A tu casa»: el maestro dice un animal y los niños corren al rincón del agua, del monte o del cerro.',
    evaluacion: {
      hacer1: { que: 'Distingue seres vivos de cosas sin vida', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Relaciona animales con su hábitat', medicion: 'conteo', meta: 3 },
      ser: { que: 'Trata con cuidado a los seres vivos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Seres vivos',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V si es un ser vivo y F si no lo es.'],
          frases: ['La gallina.', 'La piedra.', 'El árbol.', 'La pelota.'],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja un animal en su hábitat.'],
          cuadros: ['Mi dibujo'],
        },
      ],
      bitacora: 'Un ser vivo que hay en mi casa: ________',
    },
    clave: ['V · F · V · F', 'Por ejemplo: un pez en el agua.'],
  },
  {
    id: 'cn1-domesticos',
    tema: /dom[eé]sticos y silvestres/i,
    titulo: 'Animales domésticos y silvestres',
    reto: '¿Por qué el perro vive en casa y el jucumari no?',
    calentamiento:
      'Imitar el sonido de un animal y que el curso diga si vive en casa o en el monte.',
    explicacion:
      'Los animales domésticos viven con las personas y dependen de su cuidado: perro, gato, gallina, llama, vaca. Los animales silvestres viven libres en la naturaleza y buscan su comida solos: cóndor, jucumari, vicuña, jaguar. Los silvestres no se deben atrapar ni llevar a casa.',
    ejercicios: [
      'Clasificar láminas en domésticos y silvestres (7 min).',
      'Decir qué nos da cada animal doméstico (6 min).',
      'Dibujar un animal silvestre de Bolivia (7 min).',
    ],
    juego:
      '«Casa o monte»: con dos aros en el piso, los niños saltan al aro correcto según el animal que se nombra.',
    evaluacion: {
      hacer1: { que: 'Clasifica animales domésticos y silvestres', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Describe una característica de un animal', medicion: 'niveles' },
      ser: { que: 'Respeta a los animales silvestres en libertad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Casa o monte',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Marca con X.'],
          columnas: ['Animal', 'Doméstico', 'Silvestre'],
          filas: [
            ['Perro', '', ''],
            ['Cóndor', '', ''],
            ['Gallina', '', ''],
            ['Jaguar', '', ''],
          ],
        },
      ],
      bitacora: 'Un animal que vive en mi casa: ________',
    },
    clave: ['doméstico · silvestre · doméstico · silvestre'],
  },
  {
    id: 'cn1-cuidado-animales',
    tema: /cuidado de los animales/i,
    titulo: 'El cuidado de los animales de mi entorno',
    reto: '¿Qué necesita tu mascota para estar sana?',
    calentamiento: 'Contar cómo se llama su mascota o el animal de su casa.',
    explicacion:
      'Los animales que viven con nosotros necesitan agua limpia, comida, un lugar abrigado, cariño y la visita al veterinario o la vacuna. No se los maltrata ni se los abandona. Después de tocarlos nos lavamos las manos.',
    ejercicios: [
      'Listar lo que necesita un animal (6 min).',
      'Separar acciones de cuidado y de maltrato (7 min).',
      'Dibujar cómo cuidan a su animal (7 min).',
    ],
    juego:
      '«Pulgar arriba, pulgar abajo»: el maestro dice una acción y los niños dicen si cuida o daña al animal.',
    evaluacion: {
      hacer1: { que: 'Reconoce acciones de cuidado', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Explica qué necesita un animal', medicion: 'conteo', meta: 3 },
      ser: { que: 'Cuida con cariño a los animales', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Cuido a los animales',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V si cuida y F si daña.'],
          frases: [
            'Darle agua limpia.',
            'Patear al perro.',
            'Llevarlo a vacunar.',
            'Dejarlo sin comida.',
          ],
        },
      ],
      bitacora: 'Cómo ayudo a cuidar a un animal: ________',
    },
    clave: ['V · F · V · F'],
  },
  {
    id: 'cn1-desplazarse',
    tema: /formas de desplazarse/i,
    titulo: 'Los animales y sus formas de desplazarse',
    reto: '¿Cómo se mueve la serpiente sin patas?',
    calentamiento: 'Moverse por el aula como un animal: saltar como sapo, reptar como víbora.',
    explicacion:
      'Los animales se mueven de distintas formas según su cuerpo: caminan o corren con patas (llama, perro), vuelan con alas (cóndor, picaflor), nadan con aletas (pez), reptan arrastrándose (víbora, lagarto) o saltan (sapo, conejo).',
    ejercicios: [
      'Clasificar animales por cómo se mueven (7 min).',
      'Unir el animal con la parte de su cuerpo que usa (6 min).',
      'Imitar y adivinar el movimiento (7 min).',
    ],
    juego:
      '«Zoológico en movimiento»: el maestro muestra una lámina y todos imitan cómo se mueve el animal.',
    evaluacion: {
      hacer1: { que: 'Clasifica animales por su desplazamiento', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Relaciona el movimiento con partes del cuerpo', medicion: 'conteo', meta: 3 },
      ser: { que: 'Juega respetando el espacio de los demás', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: '¿Cómo se mueven?',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe cómo se mueve.'],
          columnas: ['Animal', 'Se mueve'],
          filas: [
            ['Cóndor', ''],
            ['Pez', ''],
            ['Víbora', ''],
            ['Sapo', ''],
          ],
        },
      ],
      bitacora: 'El animal que más me gustó imitar: ________',
    },
    clave: ['vuela · nada · repta · salta'],
  },
  {
    id: 'cn1-plantas-habitats',
    tema: /plantas en diferentes h[aá]bitats/i,
    titulo: 'Las plantas en diferentes hábitats',
    reto: '¿Por qué el cactus vive donde casi no llueve?',
    calentamiento: 'Mostrar un cactus o su foto y una hoja grande de plátano.',
    explicacion:
      'Las plantas viven en distintos lugares. En el altiplano frío crecen la paja brava, la thola y la queñua; en los valles el molle y los frutales; en el oriente cálido y húmedo, árboles grandes y palmeras. El cactus guarda agua en su tallo. Cada planta tiene raíz, tallo, hojas y a veces flores y frutos.',
    ejercicios: [
      'Ubicar plantas en el altiplano, valle u oriente (7 min).',
      'Señalar las partes de una planta (6 min).',
      'Decir para qué nos sirve una planta (7 min).',
    ],
    juego:
      '«Viaje por Bolivia»: tres rincones del aula son altiplano, valle y oriente; los niños llevan cada planta a su lugar.',
    evaluacion: {
      hacer1: { que: 'Relaciona plantas con su hábitat', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Nombra las partes de la planta', medicion: 'conteo', meta: 4 },
      ser: { que: 'Cuida las plantas de su entorno', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Plantas de Bolivia',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe las partes de la planta.'],
          rotulos: [
            'Abajo, en la tierra:',
            'Sostiene la planta:',
            'Son verdes:',
            'Tiene semillas:',
          ],
        },
      ],
      bitacora: 'Una planta que hay cerca de mi casa: ________',
    },
    clave: ['raíz · tallo · hojas · fruto'],
  },
  {
    id: 'cn1-ciclo-plantas',
    tema: /ciclo de vida de las plantas/i,
    titulo: 'El ciclo de vida de las plantas',
    reto: '¿Qué sale de una semilla?',
    calentamiento: 'Abrir un haba remojada y mirar su interior con lupa.',
    explicacion:
      'La planta nace de una semilla. La semilla germina con agua, aire y calor; sale una raíz y un tallito. La planta crece, da flores, de las flores salen frutos con semillas y así empieza de nuevo. Por eso se llama ciclo.',
    ejercicios: [
      'Ordenar láminas del ciclo (6 min).',
      'Sembrar una semilla en un vaso con algodón (8 min).',
      'Dibujar la primera observación (6 min).',
    ],
    juego:
      '«Soy una semilla»: los niños se agachan como semilla y crecen hasta ser árbol con flores cuando el maestro riega.',
    evaluacion: {
      hacer1: { que: 'Ordena las etapas del ciclo', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Registra la germinación', medicion: 'niveles' },
      ser: { que: 'Riega y cuida su semilla cada día', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'De semilla a planta',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Ordena del 1 al 4.'],
          rotulos: ['___ Flor', '___ Semilla', '___ Fruto', '___ Planta pequeña'],
        },
        { tipo: 'cuadros', instrucciones: ['Dibuja tu semilla hoy.'], cuadros: ['Día 1'] },
      ],
      bitacora: 'Mi semilla está así: ________',
    },
    clave: ['3 · 1 · 4 · 2'],
  },
  {
    id: 'cn1-utilidad-plantas',
    tema: /utilidad de las plantas/i,
    titulo: 'La utilidad de las plantas',
    reto: '¿Qué cosas de tu casa vienen de las plantas?',
    calentamiento: 'Buscar en la mochila cosas hechas de plantas: papel, lápiz de madera, algodón.',
    explicacion:
      'Las plantas nos dan alimentos (papa, maíz, frutas), madera para muebles, algodón para la ropa, remedios y el oxígeno que respiramos. También dan sombra y casa a los animales. Por eso hay que cuidarlas y no arrancarlas sin necesidad.',
    ejercicios: [
      'Clasificar objetos según de qué planta vienen (7 min).',
      'Unir la planta con su uso (6 min).',
      'Dibujar una comida hecha de plantas (7 min).',
    ],
    juego:
      '«Mercado de plantas»: los niños «compran» con fichas lo que dan las plantas y dicen para qué lo usan.',
    evaluacion: {
      hacer1: { que: 'Reconoce usos de las plantas', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Relaciona productos con plantas', medicion: 'conteo', meta: 3 },
      ser: { que: 'Cuida las plantas de la escuela', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Las plantas nos dan',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe qué nos da.'],
          columnas: ['Planta', 'Nos da'],
          filas: [
            ['Árbol', ''],
            ['Papa', ''],
            ['Algodón', ''],
            ['Manzanilla', ''],
          ],
        },
      ],
      bitacora: 'Una comida de mi casa que viene de plantas: ________',
    },
    clave: ['madera o sombra · alimento · tela para la ropa · remedio'],
  },
  {
    id: 'cn1-medicinales',
    tema: /plantas medicinales/i,
    titulo: 'Las plantas medicinales de mi comunidad',
    reto: '¿Qué te da tu abuela cuando te duele la barriga?',
    calentamiento: 'Oler (sin probar) hojas de manzanilla, muña o eucalipto.',
    explicacion:
      'Las plantas medicinales ayudan a prevenir o aliviar malestares: la manzanilla calma el dolor de barriga, el eucalipto ayuda con la tos y la muña con la digestión. Las abuelas y abuelos conocen estos saberes. Siempre las prepara un adulto, y si estamos muy enfermos vamos al centro de salud.',
    ejercicios: [
      'Reconocer plantas por su olor y forma (7 min).',
      'Unir cada planta con su uso (6 min).',
      'Preguntar en casa por una planta medicinal (7 min).',
    ],
    juego: '«¿Quién soy?»: un niño describe una planta y el curso adivina cuál es.',
    evaluacion: {
      hacer1: { que: 'Reconoce plantas medicinales', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Relaciona la planta con su uso', medicion: 'conteo', meta: 3 },
      ser: { que: 'Valora los saberes de su familia', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Plantas que curan',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe para qué sirve.'],
          columnas: ['Planta', 'Sirve para'],
          filas: [
            ['Manzanilla', ''],
            ['Eucalipto', ''],
            ['Muña', ''],
          ],
        },
      ],
      bitacora: 'Una planta medicinal que usan en mi casa: ________',
    },
    clave: ['dolor de barriga · la tos · la digestión'],
  },
  {
    id: 'cn1-alimentos-origen',
    tema: /alimentos que nos dan/i,
    titulo: 'Los alimentos que nos dan las plantas y los animales',
    reto: '¿De dónde viene la leche? ¿Y el pan?',
    calentamiento: 'Sacar de una bolsa alimentos o láminas: huevo, papa, leche, manzana, queso.',
    explicacion:
      'Algunos alimentos vienen de las plantas: frutas, verduras, papa, maíz, quinua, trigo. Otros vienen de los animales: leche, huevo, carne, queso. Comer de los dos grupos y tomar agua nos da energía para crecer.',
    ejercicios: [
      'Clasificar alimentos en vegetal o animal (7 min).',
      'Seguir el camino del pan: trigo, harina, pan (6 min).',
      'Armar un plato con los dos grupos (7 min).',
    ],
    juego:
      '«La canasta»: dos canastas, una de plantas y otra de animales; cada niño pone su lámina en la correcta.',
    evaluacion: {
      hacer1: { que: 'Clasifica alimentos según su origen', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Arma un plato variado', medicion: 'niveles' },
      ser: { que: 'Come de todo sin desperdiciar', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: '¿De dónde viene?',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Marca con X.'],
          columnas: ['Alimento', 'Planta', 'Animal'],
          filas: [
            ['Leche', '', ''],
            ['Papa', '', ''],
            ['Huevo', '', ''],
            ['Manzana', '', ''],
          ],
        },
      ],
      bitacora: 'Mi comida favorita viene de: ________',
    },
    clave: ['animal · planta · animal · planta'],
  },
  {
    id: 'cn1-alimentacion',
    tema: /alimentaci[oó]n saludable/i,
    titulo: 'La alimentación saludable en mi familia',
    reto: '¿Qué hay en tu lonchera hoy?',
    calentamiento: 'Revisar entre todos las loncheras y nombrar lo que trajeron.',
    explicacion:
      'Comer saludable es comer variado: frutas, verduras, cereales como la quinua, leche, huevo y carne, y tomar agua. Hay que comer poco dulce, poca gaseosa y pocas frituras. Lavamos las frutas antes de comer y desayunamos para tener energía.',
    ejercicios: [
      'Separar alimentos saludables y de poco consumo (7 min).',
      'Armar una lonchera saludable con láminas (7 min).',
      'Contar qué comen en su familia (6 min).',
    ],
    juego: '«Semáforo de la comida»: verde para comer siempre, amarillo a veces, rojo poco.',
    evaluacion: {
      hacer1: { que: 'Distingue alimentos saludables', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Arma una lonchera saludable', medicion: 'niveles' },
      ser: { que: 'Elige alimentos sanos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Como sano',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V si es saludable comer seguido y F si no.'],
          frases: ['Fruta.', 'Gaseosa.', 'Agua.', 'Dulces todos los días.'],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja tu lonchera saludable.'],
          cuadros: ['Mi lonchera'],
        },
      ],
      bitacora: 'Una fruta que como en casa: ________',
    },
    clave: ['V · F · V · F'],
  },
  {
    id: 'cn1-cambios-corporales',
    tema: /cambios corporales/i,
    titulo: 'Los cambios de mi cuerpo desde que nací',
    reto: '¿Cuánto has crecido desde que eras bebé?',
    calentamiento: 'Mostrar ropa o zapatos de bebé y compararlos con los suyos.',
    explicacion:
      'Desde que nacimos nuestro cuerpo cambia: crecemos en talla, aumentamos de peso, nos salen dientes de leche y luego los cambiamos por dientes nuevos. Todos crecemos a ritmos distintos y eso está bien. Para crecer sanos comemos bien, dormimos y jugamos.',
    ejercicios: [
      'Medir la talla con una cinta en la pared (8 min).',
      'Ordenar láminas de bebé a niño (6 min).',
      'Contar cuántos dientes ya cambió (6 min).',
    ],
    juego:
      '«La línea del crecimiento»: los niños se ordenan del más bajo al más alto y luego por mes de cumpleaños.',
    evaluacion: {
      hacer1: { que: 'Registra su talla', medicion: 'cotejo' },
      hacer2: { que: 'Ordena etapas del crecimiento', medicion: 'conteo', meta: 4 },
      ser: { que: 'Respeta que cada uno crece distinto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Cómo he crecido',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa.'],
          rotulos: [
            'Mi talla hoy:',
            'Dientes que ya cambié:',
            'Algo que hacía de bebé:',
            'Algo que hago ahora:',
          ],
        },
      ],
      bitacora: 'Le pregunté a mi familia cuánto medía al nacer: ________',
    },
    clave: ['Datos propios del niño.'],
  },
  {
    id: 'cn1-cuerpo',
    tema: /partes del cuerpo/i,
    titulo: 'Las partes del cuerpo humano',
    reto: '¿Con qué parte del cuerpo agarras el lápiz?',
    calentamiento: 'Cantar «cabeza, hombros, rodillas y pies» tocando cada parte.',
    explicacion:
      'El cuerpo tiene cabeza, tronco y extremidades (brazos y piernas). En la cabeza están ojos, nariz, boca y orejas. Cada parte tiene una función: con las piernas caminamos, con las manos agarramos. Todos los cuerpos son distintos en color, tamaño y forma, y todos merecen respeto.',
    ejercicios: [
      'Señalar y nombrar partes del cuerpo (6 min).',
      'Unir cada parte con su función (7 min).',
      'Dibujar su cuerpo y rotularlo (7 min).',
    ],
    juego:
      '«Simón dice»: el maestro pide tocar partes del cuerpo; quien se equivoca ayuda a dirigir.',
    evaluacion: {
      hacer1: { que: 'Nombra las partes del cuerpo', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Relaciona partes con su función', medicion: 'conteo', meta: 3 },
      ser: { que: 'Respeta el cuerpo de los demás', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi cuerpo',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe para qué sirve.'],
          columnas: ['Parte', 'Sirve para'],
          filas: [
            ['Piernas', ''],
            ['Manos', ''],
            ['Ojos', ''],
          ],
        },
        { tipo: 'cuadros', instrucciones: ['Dibuja tu cuerpo.'], cuadros: ['Yo'] },
      ],
      bitacora: 'Algo que me gusta de mi cuerpo: ________',
    },
    clave: ['caminar · agarrar · ver'],
  },
  {
    id: 'cn1-sentidos',
    tema: /sentidos/i,
    titulo: 'Los sentidos y cómo cuidarlos',
    reto: '¿Cómo sabes que el pan está caliente sin verlo?',
    calentamiento: 'Caja misteriosa: tocar, oler y oír objetos con los ojos vendados.',
    explicacion:
      'Tenemos cinco sentidos: la vista (ojos), el oído (orejas), el olfato (nariz), el gusto (lengua) y el tacto (piel). Nos ayudan a conocer el mundo y a cuidarnos del peligro. Los cuidamos: no mirar el sol, no gritar en el oído, no meter objetos en la nariz ni en las orejas.',
    ejercicios: [
      'Relacionar cada sentido con su órgano (6 min).',
      'Experimentar con la caja misteriosa (8 min).',
      'Decir cómo cuidar cada sentido (6 min).',
    ],
    juego:
      '«¿Qué sentido usé?»: el maestro hace una acción (oler una fruta, oír una campana) y los niños nombran el sentido.',
    evaluacion: {
      hacer1: { que: 'Relaciona sentidos y órganos', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Explica cómo cuidarlos', medicion: 'conteo', meta: 3 },
      ser: { que: 'Cuida su cuerpo y el de los demás', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mis cinco sentidos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Sentido', 'Órgano'],
          filas: [
            ['Vista', ''],
            ['Oído', ''],
            ['Olfato', ''],
            ['Gusto', ''],
            ['Tacto', ''],
          ],
        },
      ],
      bitacora: 'El olor que más me gusta: ________',
    },
    clave: ['ojos · orejas · nariz · lengua · piel'],
  },
  {
    id: 'cn1-habitos',
    tema: /h[aá]bitos de vida saludable/i,
    titulo: 'Hábitos de vida saludable',
    reto: '¿Qué haces cada día para estar sano?',
    calentamiento: 'Mostrar un reloj de cartón y contar qué hacen al levantarse.',
    explicacion:
      'Los hábitos saludables son acciones que repetimos cada día: lavarnos las manos y los dientes, comer variado, tomar agua, jugar, dormir temprano y decir cómo nos sentimos. Así el cuerpo y la mente están sanos.',
    ejercicios: [
      'Ordenar las acciones de un día sano (7 min).',
      'Separar hábitos sanos y no sanos (6 min).',
      'Llenar la tabla de hábitos de la semana (7 min).',
    ],
    juego: '«El día de Kusi»: los grupos dramatizan un día sano de un niño.',
    evaluacion: {
      hacer1: { que: 'Reconoce hábitos saludables', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Registra sus hábitos', medicion: 'niveles' },
      ser: { que: 'Practica hábitos sanos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi día sano',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Marca lo que hiciste hoy.'],
          columnas: ['Hábito', 'Sí / No'],
          filas: [
            ['Me lavé los dientes', ''],
            ['Comí fruta', ''],
            ['Tomé agua', ''],
            ['Jugué', ''],
          ],
        },
      ],
      bitacora: 'Un hábito que quiero mejorar: ________',
    },
    clave: ['Respuesta propia; vale si es honesta.'],
  },
  {
    id: 'cn1-lavado-manos',
    tema: /lavado de manos/i,
    titulo: 'El lavado de manos',
    reto: '¿Las manos limpias se ven limpias?',
    calentamiento: 'Poner un poco de harina o brillo en las manos y saludar: ver cómo se pasa.',
    explicacion:
      'En las manos hay microbios que no se ven y que pueden enfermarnos. Nos lavamos con agua y jabón antes de comer, después de ir al baño, de jugar y de tocar animales. Se frotan palmas, dorsos, entre dedos y uñas por 20 segundos, mientras cantamos una canción.',
    ejercicios: [
      'Practicar los pasos del lavado (8 min).',
      'Ordenar láminas de los pasos (6 min).',
      'Decir cuándo lavarse (6 min).',
    ],
    juego:
      '«El brillo viajero»: con brillo en una mano, ver hasta dónde llega en una ronda de saludos y luego lavarse.',
    evaluacion: {
      hacer1: { que: 'Sigue los pasos del lavado de manos', medicion: 'cotejo' },
      hacer2: { que: 'Dice cuándo lavarse las manos', medicion: 'conteo', meta: 4 },
      ser: { que: 'Se lava las manos sin que se lo pidan', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Manos limpias',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Ordena del 1 al 4.'],
          rotulos: [
            '___ Enjuago',
            '___ Mojo las manos',
            '___ Seco las manos',
            '___ Froto con jabón',
          ],
        },
      ],
      bitacora: 'Cuántas veces me lavé las manos hoy: ________',
    },
    clave: ['3 · 1 · 4 · 2'],
  },
  {
    id: 'cn1-descanso',
    tema: /descanso, el juego/i,
    titulo: 'El descanso, el juego y la actividad física',
    reto: '¿Qué pasa si no duermes bien?',
    calentamiento: 'Hacer 30 saltos y luego sentarse en silencio: sentir el corazón.',
    explicacion:
      'El cuerpo necesita moverse y también descansar. Jugar, correr y bailar fortalecen músculos y huesos. Dormir unas 10 horas ayuda a crecer y a aprender. Mucho tiempo en la pantalla quita tiempo de juego y de sueño.',
    ejercicios: [
      'Clasificar actividades de movimiento y de descanso (6 min).',
      'Contar las horas que duermen (7 min).',
      'Proponer un juego para el recreo (7 min).',
    ],
    juego: '«Estatuas»: con música se baila; cuando para, todos descansan quietos.',
    evaluacion: {
      hacer1: { que: 'Distingue movimiento y descanso', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Explica por qué dormir es importante', medicion: 'niveles' },
      ser: { que: 'Juega respetando las reglas', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Juego y descanso',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa.'],
          rotulos: ['Me acuesto a las:', 'Me levanto a las:', 'Mi juego favorito:'],
        },
      ],
      bitacora: 'Un juego que jugué hoy: ________',
    },
    clave: ['Datos propios del niño.'],
  },
  {
    id: 'cn1-emociones',
    tema: /regulaci[oó]n de las emociones/i,
    titulo: 'Mis emociones y la salud emocional',
    reto: '¿Qué haces cuando estás enojado?',
    calentamiento: 'Mostrar caras de alegría, tristeza, enojo y miedo, e imitarlas.',
    explicacion:
      'Todos sentimos emociones: alegría, tristeza, enojo, miedo. Están bien; lo importante es reconocerlas y expresarlas sin hacer daño. Cuando estamos enojados podemos respirar hondo, contar hasta diez, hablar con alguien de confianza o pedir ayuda.',
    ejercicios: [
      'Nombrar la emoción de cada cara (6 min).',
      'Practicar la respiración del globo (6 min).',
      'Decir qué hacer con cada emoción (8 min).',
    ],
    juego: '«El semáforo de las emociones»: rojo paro, amarillo respiro, verde hablo.',
    evaluacion: {
      hacer1: { que: 'Reconoce emociones', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Propone formas de calmarse', medicion: 'niveles' },
      ser: { que: 'Expresa sus emociones sin dañar a otros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Lo que siento',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe qué haces.'],
          columnas: ['Emoción', 'Qué puedo hacer'],
          filas: [
            ['Enojo', ''],
            ['Tristeza', ''],
            ['Miedo', ''],
          ],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja cómo te sientes hoy.'],
          cuadros: ['Hoy me siento'],
        },
      ],
      bitacora: 'Alguien con quien hablo cuando estoy triste: ________',
    },
    clave: ['respirar y contar · hablar con alguien · pedir ayuda'],
  },
  {
    id: 'cn1-suelo-agua-aire',
    tema: /suelo, el agua y el aire/i,
    titulo: 'El suelo, el agua y el aire de mi entorno',
    reto: '¿Se puede ver el aire?',
    calentamiento: 'Inflar un globo y soltarlo; mojar tierra y mirarla con lupa.',
    explicacion:
      'A nuestro alrededor hay suelo, agua y aire, y los seres vivos los necesitan. El suelo es la tierra donde crecen las plantas. El agua sirve para beber y regar. El aire no se ve, pero se siente con el viento y lo respiramos. Hay que mantenerlos limpios.',
    ejercicios: [
      'Observar una muestra de suelo con lupa (7 min).',
      'Demostrar que el aire existe con un globo (6 min).',
      'Decir quién necesita suelo, agua y aire (7 min).',
    ],
    juego:
      '«Tierra, agua, aire»: el maestro dice uno y los niños hacen el gesto (agacharse, nadar, soplar).',
    evaluacion: {
      hacer1: { que: 'Reconoce suelo, agua y aire', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Describe lo que observa en el suelo', medicion: 'niveles' },
      ser: { que: 'Mantiene limpio su entorno', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Suelo, agua y aire',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe qué hay en el suelo.'],
          rotulos: ['1.', '2.', '3.'],
        },
        {
          tipo: 'vf',
          instrucciones: ['Marca V o F.'],
          frases: [
            'El aire se puede ver.',
            'Las plantas crecen en el suelo.',
            'Necesitamos agua para vivir.',
          ],
        },
      ],
      bitacora: 'Algo que encontré en la tierra: ________',
    },
    clave: ['Por ejemplo: piedritas, hojas, gusanos', 'F · V · V'],
  },
  {
    id: 'cn1-cuidado-agua',
    tema: /cuidado del agua en/i,
    titulo: 'El cuidado del agua en mi casa y mi escuela',
    reto: '¿Cuánta agua se pierde si el grifo gotea?',
    calentamiento: 'Poner un vaso bajo un grifo que gotea durante la clase.',
    explicacion:
      'Sin agua no hay vida. Cuidamos el agua cerrando el grifo al cepillarnos los dientes, arreglando las goteras, reusando el agua de lavar verduras para regar y no tirando basura a ríos ni acequias.',
    ejercicios: [
      'Medir el agua del grifo que gotea (6 min).',
      'Separar acciones que cuidan o desperdician agua (7 min).',
      'Hacer un cartel para el baño (7 min).',
    ],
    juego: '«Gota a gota»: carrera de relevos llevando agua en una cuchara sin derramar.',
    evaluacion: {
      hacer1: { que: 'Reconoce acciones que cuidan el agua', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Elabora un mensaje de cuidado', medicion: 'niveles' },
      ser: { que: 'Cierra el grifo cuando no usa el agua', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Cuido el agua',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V si cuida el agua y F si la desperdicia.'],
          frases: [
            'Cerrar el grifo.',
            'Jugar con la manguera.',
            'Regar con agua reusada.',
            'Dejar el grifo goteando.',
          ],
        },
      ],
      bitacora: 'Cómo ahorramos agua en mi casa: ________',
    },
    clave: ['V · F · V · F'],
  },
  {
    id: 'cn1-fuentes-agua',
    tema: /fuentes de agua/i,
    titulo: 'Las fuentes de agua y su cuidado',
    reto: '¿De dónde llega el agua a tu casa?',
    calentamiento: 'Mostrar fotos de un río, un lago, un pozo y una vertiente.',
    explicacion:
      'El agua viene de fuentes: ríos, lagos, lagunas, vertientes, pozos, la lluvia y los nevados. En la ciudad llega por cañerías; en el campo muchas familias la sacan del pozo o la vertiente. Las cuidamos no tirando basura ni dejando que los animales las ensucien.',
    ejercicios: [
      'Reconocer fuentes de agua en láminas (6 min).',
      'Contar de dónde viene el agua de su casa (7 min).',
      'Dibujar una fuente de agua cuidada (7 min).',
    ],
    juego:
      '«El viaje de la gota»: los niños hacen el recorrido del agua del nevado al río y a la casa.',
    evaluacion: {
      hacer1: { que: 'Nombra fuentes de agua', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Propone cómo cuidarlas', medicion: 'conteo', meta: 2 },
      ser: { que: 'Cuida las fuentes de agua', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Fuentes de agua',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe fuentes de agua.'],
          rotulos: ['1.', '2.', '3.'],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja una fuente de agua limpia.'],
          cuadros: ['Mi dibujo'],
        },
      ],
      bitacora: 'El agua de mi casa viene de: ________',
    },
    clave: ['río · lago · pozo · vertiente · lluvia'],
  },
  {
    id: 'cn1-dia-noche',
    tema: /d[ií]a y la noche/i,
    titulo: 'El día y la noche',
    reto: '¿A dónde se va el sol en la noche?',
    calentamiento: 'Oscurecer el aula y alumbrar una pelota con una linterna.',
    explicacion:
      'La Tierra es como una pelota que gira sobre sí misma. La parte que mira al Sol tiene día y la parte que no lo mira tiene noche. Por eso el Sol parece salir por un lado y ocultarse por el otro. En el día estudiamos y jugamos; en la noche descansamos.',
    ejercicios: [
      'Hacer girar la pelota frente a la linterna (8 min).',
      'Separar actividades de día y de noche (6 min).',
      'Dibujar el cielo de día y de noche (6 min).',
    ],
    juego:
      '«Día y noche»: un niño es el Sol; otros giran: los que miran al Sol dicen «día», los otros «noche».',
    evaluacion: {
      hacer1: { que: 'Explica por qué hay día y noche', medicion: 'niveles' },
      hacer2: { que: 'Clasifica actividades del día y de la noche', medicion: 'conteo', meta: 4 },
      ser: { que: 'Respeta las horas de descanso', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Día y noche',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe qué haces.'],
          columnas: ['', 'Actividad'],
          filas: [
            ['En el día', ''],
            ['En la noche', ''],
          ],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja el cielo de día y de noche.'],
          cuadros: ['Día', 'Noche'],
        },
      ],
      bitacora: 'Lo que veo en el cielo de noche: ________',
    },
    clave: ['estudio, juego · duermo, descanso'],
  },
  {
    id: 'cn1-tiempo',
    tema: /lluvia, el viento/i,
    titulo: 'La lluvia, el viento y el granizo',
    reto: '¿Qué ropa te pones si va a llover?',
    calentamiento: 'Mirar por la ventana y decir cómo está el día hoy.',
    explicacion:
      'El tiempo atmosférico es cómo está el cielo y el aire en un momento: soleado, nublado, con lluvia, viento o granizo. El tiempo cambia de un día a otro. Según el tiempo elegimos la ropa y nos protegemos: en el sol, gorra; en la lluvia, chamarra; en el granizo, nos quedamos bajo techo.',
    ejercicios: [
      'Registrar el tiempo del día en un calendario (6 min).',
      'Unir el tiempo con la ropa adecuada (7 min).',
      'Hacer una veleta sencilla (7 min).',
    ],
    juego:
      '«El tiempo manda»: el maestro dice «llueve», «sol», «viento» y los niños hacen el gesto.',
    evaluacion: {
      hacer1: { que: 'Registra el tiempo del día', medicion: 'cotejo' },
      hacer2: { que: 'Relaciona tiempo y protección', medicion: 'conteo', meta: 4 },
      ser: { que: 'Se protege según el tiempo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Cómo está el tiempo',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Dibuja o escribe el tiempo de cada día.'],
          columnas: ['Día', 'Tiempo'],
          filas: [
            ['Lunes', ''],
            ['Martes', ''],
            ['Miércoles', ''],
            ['Jueves', ''],
            ['Viernes', ''],
          ],
        },
      ],
      bitacora: 'Cómo estuvo el tiempo hoy: ________',
    },
    clave: ['Registro propio de la semana.'],
  },
  {
    id: 'cn1-estaciones',
    tema: /estaciones/i,
    titulo: 'Las estaciones y los cambios en la naturaleza',
    reto: '¿Por qué en invierno hace más frío?',
    calentamiento: 'Mostrar fotos del mismo árbol en distintas épocas del año.',
    explicacion:
      'En el año hay épocas distintas. En Bolivia se distinguen sobre todo la época de lluvias (calor, todo verde) y la época seca (frío en la mañana y la noche, helada en el altiplano). También se nombran cuatro estaciones: verano, otoño, invierno y primavera. Las plantas, los animales y la siembra cambian con ellas.',
    ejercicios: [
      'Ordenar láminas de las estaciones (6 min).',
      'Unir la estación con la ropa y la fruta (7 min).',
      'Contar qué se siembra en su comunidad (7 min).',
    ],
    juego: '«La ronda del año»: cuatro grupos representan una estación y la ronda pasa por todas.',
    evaluacion: {
      hacer1: { que: 'Reconoce cambios en cada estación', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Relaciona estaciones con la vida diaria', medicion: 'niveles' },
      ser: { que: 'Observa con atención la naturaleza', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Las estaciones',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe cómo es.'],
          columnas: ['Estación', 'Cómo es'],
          filas: [
            ['Verano', ''],
            ['Otoño', ''],
            ['Invierno', ''],
            ['Primavera', ''],
          ],
        },
      ],
      bitacora: 'Mi estación favorita es: ________',
    },
    clave: ['calor y lluvias · caen hojas · frío y helada · florecen las plantas'],
  },
  {
    id: 'cn1-fenomenos',
    tema: /fen[oó]menos naturales y su incidencia/i,
    titulo: 'Los fenómenos naturales en la comunidad',
    reto: '¿Qué pasa cuando llueve muchísimo?',
    calentamiento: 'Escuchar el sonido de una tormenta y decir qué imaginan.',
    explicacion:
      'Los fenómenos naturales son cambios fuertes de la naturaleza: granizada, helada, inundación, sequía, deslizamiento, sismo. Pueden dañar casas y cultivos. En la comunidad podemos prepararnos: saber a dónde ir, no jugar cerca de ríos crecidos y escuchar a los adultos.',
    ejercicios: [
      'Reconocer fenómenos en láminas (6 min).',
      'Unir cada fenómeno con lo que daña (7 min).',
      'Decir qué hacer en cada caso (7 min).',
    ],
    juego: '«¡Alerta!»: el maestro nombra un fenómeno y los grupos muestran qué hacer.',
    evaluacion: {
      hacer1: { que: 'Reconoce fenómenos naturales', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Dice cómo protegerse', medicion: 'conteo', meta: 3 },
      ser: { que: 'Escucha y sigue indicaciones de seguridad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Fenómenos naturales',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe qué daña.'],
          columnas: ['Fenómeno', 'Daña'],
          filas: [
            ['Granizada', ''],
            ['Helada', ''],
            ['Inundación', ''],
          ],
        },
      ],
      bitacora: 'Un fenómeno que pasó en mi comunidad: ________',
    },
    clave: ['cultivos y techos · cultivos · casas y caminos'],
  },
  {
    id: 'cn1-desastres',
    tema: /prevenci[oó]n frente a los desastres/i,
    titulo: 'Prevención frente a los desastres',
    reto: '¿Sabes a dónde ir si tiembla?',
    calentamiento: 'Recorrer el aula y encontrar el lugar más seguro.',
    explicacion:
      'Prevenir es prepararse antes de que pase algo. En un sismo nos agachamos, nos cubrimos y nos sujetamos bajo una mesa firme; luego salimos en fila sin correr al punto de encuentro. Tener una mochila de emergencia y conocer las salidas nos protege.',
    ejercicios: [
      'Practicar «agáchate, cúbrete, sujétate» (6 min).',
      'Hacer un simulacro de evacuación (8 min).',
      'Dibujar el camino al punto de encuentro (6 min).',
    ],
    juego: '«Simulacro»: al sonar la campana el curso practica la evacuación en orden.',
    evaluacion: {
      hacer1: { que: 'Sigue los pasos del simulacro', medicion: 'cotejo' },
      hacer2: { que: 'Reconoce lugares seguros', medicion: 'conteo', meta: 3 },
      ser: { que: 'Mantiene la calma y ayuda a otros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Me preparo',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Ordena del 1 al 3.'],
          rotulos: [
            '___ Salgo en fila',
            '___ Me agacho y me cubro',
            '___ Espero en el punto de encuentro',
          ],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja el punto de encuentro de tu escuela.'],
          cuadros: ['Mi dibujo'],
        },
      ],
      bitacora: 'El lugar seguro de mi casa: ________',
    },
    clave: ['2 · 1 · 3'],
  },
  {
    id: 'cn1-materia',
    tema: /objeto y material/i,
    titulo: 'Objetos y materiales',
    reto: '¿De qué está hecha tu mesa?',
    calentamiento: 'Tocar objetos del aula: vaso de vidrio, cuchara de metal, lápiz de madera.',
    explicacion:
      'Un objeto es una cosa que usamos: mesa, vaso, pelota. El material es aquello de lo que está hecho: madera, metal, vidrio, plástico, tela, papel. Un mismo objeto puede estar hecho de distintos materiales: hay vasos de vidrio y de plástico.',
    ejercicios: [
      'Clasificar objetos por su material (7 min).',
      'Buscar en el aula objetos de cada material (7 min).',
      'Comparar objetos iguales de distinto material (6 min).',
    ],
    juego: '«La tienda de materiales»: los grupos «venden» objetos diciendo de qué están hechos.',
    evaluacion: {
      hacer1: { que: 'Distingue objeto y material', medicion: 'niveles' },
      hacer2: { que: 'Clasifica objetos por su material', medicion: 'conteo', meta: 6 },
      ser: { que: 'Ordena y cuida los objetos del aula', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Objetos y materiales',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe de qué está hecho.'],
          columnas: ['Objeto', 'Material'],
          filas: [
            ['Mesa', ''],
            ['Cuchara', ''],
            ['Ventana', ''],
            ['Pelota', ''],
          ],
        },
      ],
      bitacora: 'Un objeto de mi casa y su material: ________',
    },
    clave: ['madera · metal · vidrio · plástico o goma'],
  },
  {
    id: 'cn1-residuos',
    tema: /residuos/i,
    titulo: 'Los residuos y su clasificación',
    reto: '¿A dónde va la basura que botas?',
    calentamiento: 'Mostrar una bolsa con residuos limpios del aula y vaciarla.',
    explicacion:
      'Los residuos son lo que sobra y tiramos. Se separan: orgánicos (cáscaras, restos de comida) que se vuelven abono; plásticos y papeles que se pueden reciclar; y lo que no se recicla. Separar ayuda a tener menos basura y a cuidar la Madre Tierra.',
    ejercicios: [
      'Separar residuos limpios en cajas (8 min).',
      'Decir qué se puede reusar (6 min).',
      'Hacer un juguete con material reciclado (6 min).',
    ],
    juego: '«Encesta en el basurero»: cada niño lanza su residuo de papel al basurero correcto.',
    evaluacion: {
      hacer1: { que: 'Clasifica residuos', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Propone cómo reusar un residuo', medicion: 'niveles' },
      ser: { que: 'Bota la basura en su lugar', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Separo la basura',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Marca con X dónde va.'],
          columnas: ['Residuo', 'Orgánico', 'Reciclable'],
          filas: [
            ['Cáscara de plátano', '', ''],
            ['Botella', '', ''],
            ['Papel', '', ''],
            ['Resto de comida', '', ''],
          ],
        },
      ],
      bitacora: 'Cómo separamos la basura en mi casa: ________',
    },
    clave: ['orgánico · reciclable · reciclable · orgánico'],
  },
  {
    id: 'cn1-paisajes',
    tema: /paisajes naturales/i,
    titulo: 'Los paisajes naturales de mi entorno',
    reto: '¿Qué ves cuando miras lejos desde tu casa?',
    calentamiento: 'Mostrar fotos del altiplano, un valle, la selva y el salar.',
    explicacion:
      'Un paisaje natural es lo que vemos en un lugar sin construcciones: cerros, montañas, ríos, lagos, llanuras, bosques. Bolivia tiene paisajes muy distintos: el altiplano con nevados, los valles con ríos, la selva con árboles grandes, el salar blanco. Los cuidamos no dejando basura.',
    ejercicios: [
      'Describir un paisaje de una foto (7 min).',
      'Separar elementos naturales y hechos por personas (6 min).',
      'Dibujar el paisaje de su comunidad (7 min).',
    ],
    juego:
      '«Postal de Bolivia»: los grupos arman con su cuerpo un paisaje (cerro, río, árboles) y el curso adivina.',
    evaluacion: {
      hacer1: { que: 'Describe un paisaje natural', medicion: 'niveles' },
      hacer2: { que: 'Distingue lo natural de lo construido', medicion: 'conteo', meta: 4 },
      ser: { que: 'Cuida los paisajes de su comunidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi paisaje',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V si es natural y F si lo hicieron las personas.'],
          frases: ['El río.', 'La carretera.', 'El cerro.', 'La casa.'],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja el paisaje de tu comunidad.'],
          cuadros: ['Mi paisaje'],
        },
      ],
      bitacora: 'Lo que más me gusta de mi paisaje: ________',
    },
    clave: ['V · F · V · F'],
  },
]

const N2 = [
  {
    id: 'cn2-plantas-necesidades',
    tema: /caracter[ií]sticas y necesidades de las plantas/i,
    titulo: 'Lo que necesitan las plantas',
    reto: '¿Puede crecer una planta en un armario oscuro?',
    calentamiento: 'Mostrar dos plantas: una regada al sol y otra seca en la sombra.',
    explicacion:
      'Las plantas son seres vivos: nacen, crecen y se reproducen. Para vivir necesitan agua, luz del sol, aire y un suelo con nutrientes. Fabrican su alimento en las hojas con la luz del sol. Sin luz se ponen amarillas; sin agua se marchitan.',
    ejercicios: [
      'Comparar las dos plantas y anotar diferencias (7 min).',
      'Armar un experimento: frijol con luz y sin luz (8 min).',
      'Predecir qué pasará en una semana (5 min).',
    ],
    juego:
      '«Soy planta»: los niños «crecen» si el maestro les da sol y agua, y se marchitan si no.',
    evaluacion: {
      hacer1: { que: 'Nombra lo que necesitan las plantas', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Registra su experimento', medicion: 'niveles' },
      ser: { que: 'Riega y cuida las plantas del aula', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi planta necesita',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe lo que necesita una planta.'],
          rotulos: ['1.', '2.', '3.', '4.'],
        },
        {
          tipo: 'tabla',
          instrucciones: ['Anota tu experimento.'],
          columnas: ['', 'Con luz', 'Sin luz'],
          filas: [
            ['Día 1', '', ''],
            ['Día 5', '', ''],
          ],
        },
      ],
      bitacora: 'Mi predicción: la planta sin luz va a ________',
    },
    clave: ['agua · luz · aire · suelo', 'La planta sin luz se pone amarilla y débil.'],
  },
  {
    id: 'cn2-partes-planta',
    tema: /partes de la planta/i,
    titulo: 'Las partes de la planta y su función',
    reto: '¿Para qué sirve la raíz si no se ve?',
    calentamiento: 'Sacar con cuidado una planta pequeña y mirar sus raíces.',
    explicacion:
      'La raíz sujeta la planta y absorbe agua del suelo. El tallo la sostiene y lleva el agua a las hojas. Las hojas fabrican el alimento con la luz del sol. La flor da paso al fruto, y el fruto guarda las semillas que darán nuevas plantas.',
    ejercicios: [
      'Señalar las partes en una planta real (6 min).',
      'Unir cada parte con su función (7 min).',
      'Ver el agua subir: apio en agua con colorante (7 min).',
    ],
    juego:
      '«Arma la planta»: los grupos ordenan piezas de cartón (raíz, tallo, hojas, flor, fruto) contra reloj.',
    evaluacion: {
      hacer1: { que: 'Nombra las partes de la planta', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Explica la función de cada parte', medicion: 'conteo', meta: 5 },
      ser: { que: 'Trata las plantas con cuidado', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Partes de la planta',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe para qué sirve.'],
          columnas: ['Parte', 'Función'],
          filas: [
            ['Raíz', ''],
            ['Tallo', ''],
            ['Hojas', ''],
            ['Flor', ''],
            ['Fruto', ''],
          ],
        },
      ],
      bitacora: 'Una parte de planta que comí hoy: ________',
    },
    clave: [
      'absorbe agua · sostiene y lleva agua · fabrican alimento · se vuelve fruto · guarda semillas',
    ],
  },
  {
    id: 'cn2-animales-equilibrio',
    tema: /animales (como factor de|y el) equilibrio/i,
    titulo: 'Los animales y el equilibrio de la naturaleza',
    reto: '¿Qué pasaría si desaparecieran las abejas?',
    calentamiento: 'Mostrar una flor y una abeja (lámina) y preguntar qué hace la abeja.',
    explicacion:
      'Cada animal cumple un papel en la naturaleza: las abejas llevan el polen de flor en flor y así hay frutos; las aves esparcen semillas; los gusanos ablandan la tierra; los cóndores limpian el campo comiendo animales muertos. Si falta uno, se rompe el equilibrio.',
    ejercicios: [
      'Unir cada animal con su trabajo en la naturaleza (7 min).',
      'Imaginar qué pasa si falta un animal (7 min).',
      'Proponer cómo protegerlos (6 min).',
    ],
    juego:
      '«La telaraña de la vida»: con una lana, los niños se conectan diciendo a quién ayuda su animal; si uno suelta, todo se afloja.',
    evaluacion: {
      hacer1: { que: 'Relaciona animales con su papel', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Explica qué pasa si falta uno', medicion: 'niveles' },
      ser: { que: 'Protege a los animales de su entorno', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Todos importan',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe qué hace.'],
          columnas: ['Animal', 'Ayuda porque...'],
          filas: [
            ['Abeja', ''],
            ['Gusano', ''],
            ['Cóndor', ''],
            ['Pájaro', ''],
          ],
        },
      ],
      bitacora: 'Un animal que ayuda en mi comunidad: ________',
    },
    clave: ['lleva polen · ablanda la tierra · limpia el campo · esparce semillas'],
  },
  {
    id: 'cn2-cadenas',
    tema: /cadenas alimentarias/i,
    titulo: 'Las cadenas alimentarias',
    reto: '¿Quién se come a quién?',
    calentamiento: 'Preguntar qué come el gato, qué come el ratón y qué come el grano.',
    explicacion:
      'En la naturaleza unos seres vivos sirven de alimento a otros: eso es una cadena alimentaria. Empieza con una planta, sigue con un animal que come plantas (herbívoro) y luego uno que come animales (carnívoro). Por ejemplo: pasto, vizcacha, zorro. Las flechas van del que es comido al que come.',
    ejercicios: [
      'Ordenar tarjetas para armar cadenas (7 min).',
      'Distinguir herbívoros y carnívoros (6 min).',
      'Dibujar una cadena de su entorno (7 min).',
    ],
    juego:
      '«La cadena humana»: cada niño lleva una tarjeta y se toman de la mano en el orden correcto.',
    evaluacion: {
      hacer1: { que: 'Arma cadenas alimentarias', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Clasifica herbívoros y carnívoros', medicion: 'conteo', meta: 4 },
      ser: { que: 'Respeta la vida de los animales', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Quién come a quién',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa la cadena.'],
          rotulos: ['Pasto ->', '-> Zorro'],
        },
        {
          tipo: 'tabla',
          instrucciones: ['Marca con X.'],
          columnas: ['Animal', 'Herbívoro', 'Carnívoro'],
          filas: [
            ['Vaca', '', ''],
            ['Puma', '', ''],
            ['Conejo', '', ''],
          ],
        },
      ],
      bitacora: 'Una cadena de mi comunidad: ________',
    },
    clave: ['vizcacha (u otro herbívoro)', 'herbívoro · carnívoro · herbívoro'],
  },
  {
    id: 'cn2-bosques',
    tema: /bosques/i,
    titulo: 'Los bosques y sus beneficios',
    reto: '¿Por qué en el bosque se respira fresco?',
    calentamiento: 'Mostrar fotos de un bosque de queñua y uno amazónico.',
    explicacion:
      'Un bosque es un lugar con muchos árboles, plantas y animales. Los bosques dan oxígeno, sombra, frutos, madera y medicinas; guardan el agua y protegen el suelo de la lluvia. Son casa de muchos animales. En Bolivia hay bosques amazónicos, chiquitanos y de queñua en el altiplano.',
    ejercicios: [
      'Listar los beneficios del bosque (7 min).',
      'Separar animales que viven en el bosque (6 min).',
      'Dibujar un bosque con sus habitantes (7 min).',
    ],
    juego:
      '«Los guardianes del bosque»: un grupo protege «árboles» (niños) de otro que intenta llevarlos.',
    evaluacion: {
      hacer1: { que: 'Nombra beneficios del bosque', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Dibuja un bosque y sus habitantes', medicion: 'niveles' },
      ser: { que: 'Cuida los árboles', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Los bosques',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe lo que nos da el bosque.'],
          rotulos: ['1.', '2.', '3.', '4.'],
        },
      ],
      bitacora: 'Un árbol que conozco: ________',
    },
    clave: ['oxígeno · sombra · frutos · agua y madera'],
  },
  {
    id: 'cn2-deforestacion',
    tema: /deforestaci/i,
    titulo: 'La deforestación y el cambio climático',
    reto: '¿Qué pasa con la tierra cuando cortan todos los árboles?',
    calentamiento: 'Echar agua sobre una bandeja de tierra sola y otra con pasto.',
    explicacion:
      'La deforestación es cortar o quemar muchos árboles. Sin árboles el suelo se lava con la lluvia, los animales pierden su casa, hay menos agua y el aire se calienta más: eso empeora el cambio climático. Los chaqueos (quemas) pueden volverse incendios.',
    ejercicios: [
      'Comparar las dos bandejas (7 min).',
      'Decir qué pierden los animales (6 min).',
      'Proponer cómo evitarla (7 min).',
    ],
    juego:
      '«El bosque se achica»: los niños-árbol se sientan cuando el maestro «corta»; los animales buscan dónde esconderse.',
    evaluacion: {
      hacer1: { que: 'Explica efectos de la deforestación', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Propone acciones para evitarla', medicion: 'conteo', meta: 2 },
      ser: { que: 'Protege los árboles de su escuela', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Sin árboles',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V o F.'],
          frases: [
            'Sin árboles el suelo se lava.',
            'Los animales ganan casa.',
            'Las quemas pueden ser incendios.',
          ],
        },
      ],
      bitacora: 'Algo que haré para cuidar los árboles: ________',
    },
    clave: ['V · F · V'],
  },
  {
    id: 'cn2-reforestacion',
    tema: /reforestaci/i,
    titulo: 'La reforestación: sembramos vida',
    reto: '¿Cuánto tarda en crecer un árbol?',
    calentamiento: 'Mostrar un plantín y un árbol de la escuela.',
    explicacion:
      'Reforestar es plantar árboles donde se cortaron o quemaron. Se elige un árbol de la zona (queñua, molle, toborochi), se cava un hoyo, se pone el plantín, se tapa y se riega. Un árbol tarda años en crecer, por eso hay que cuidarlo.',
    ejercicios: [
      'Ordenar los pasos para plantar (6 min).',
      'Plantar o adoptar un plantín (10 min).',
      'Hacer un cartel de cuidado (4 min).',
    ],
    juego: '«El árbol crece»: los niños representan los pasos de plantar con mímica.',
    evaluacion: {
      hacer1: { que: 'Ordena los pasos para plantar', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Participa en el cuidado del plantín', medicion: 'cotejo' },
      ser: { que: 'Cuida el árbol que adoptó', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Planto un árbol',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Ordena del 1 al 4.'],
          rotulos: ['___ Riego', '___ Cavo un hoyo', '___ Tapo con tierra', '___ Pongo el plantín'],
        },
      ],
      bitacora: 'El nombre que le puse a mi árbol: ________',
    },
    clave: ['4 · 1 · 3 · 2'],
  },
  {
    id: 'cn2-componentes',
    tema: /^los componentes de la madre tierra/i,
    titulo: 'Los componentes de la Madre Tierra',
    reto: '¿Qué necesitamos todos para vivir?',
    calentamiento: 'Mostrar un frasco con tierra, agua, una planta y un dibujo del sol.',
    explicacion:
      'La Madre Tierra está formada por componentes que se relacionan: el suelo, el agua, el aire, el sol, las plantas, los animales y las personas. Todos dependemos de todos: la planta necesita sol y agua, el animal come la planta, las personas necesitamos de ambos.',
    ejercicios: [
      'Clasificar componentes vivos y no vivos (7 min).',
      'Unir con flechas quién necesita a quién (7 min).',
      'Dibujar la Madre Tierra con sus componentes (6 min).',
    ],
    juego: '«La ronda de la Madre Tierra»: cada niño es un componente y dice a quién ayuda.',
    evaluacion: {
      hacer1: { que: 'Clasifica componentes vivos y no vivos', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Explica cómo se relacionan', medicion: 'niveles' },
      ser: { que: 'Cuida la Madre Tierra', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La Madre Tierra',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Marca con X.'],
          columnas: ['Componente', 'Vivo', 'No vivo'],
          filas: [
            ['Agua', '', ''],
            ['Llama', '', ''],
            ['Sol', '', ''],
            ['Árbol', '', ''],
          ],
        },
      ],
      bitacora: 'Cómo cuido la Madre Tierra en casa: ________',
    },
    clave: ['no vivo · vivo · no vivo · vivo'],
  },
  {
    id: 'cn2-practicas-culturales',
    tema: /preservaci[oó]n (de la madre tierra|de los componentes)/i,
    titulo: 'Cuidamos la Madre Tierra con nuestras costumbres',
    reto: '¿Qué hacen tus abuelos para agradecer a la tierra?',
    calentamiento: 'Escuchar el relato de una ch’alla o de la siembra en la comunidad.',
    explicacion:
      'En las comunidades hay costumbres que cuidan la Madre Tierra: agradecerle antes de sembrar, dejar descansar la tierra, usar abono natural, compartir el agua por turnos y no desperdiciar la comida. Son saberes que pasan de abuelos a nietos.',
    ejercicios: [
      'Contar una costumbre de su familia (7 min).',
      'Relacionar costumbres con lo que cuidan (6 min).',
      'Hacer un compromiso del curso (7 min).',
    ],
    juego: '«Ayni del curso»: en parejas, uno ayuda al otro a ordenar su mesa y luego al revés.',
    evaluacion: {
      hacer1: { que: 'Describe una costumbre de cuidado', medicion: 'niveles' },
      hacer2: { que: 'Relaciona costumbres y cuidado', medicion: 'conteo', meta: 3 },
      ser: { que: 'Valora los saberes de su familia', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Costumbres que cuidan',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe qué cuida.'],
          columnas: ['Costumbre', 'Cuida...'],
          filas: [
            ['Abono natural', ''],
            ['Descansar la tierra', ''],
            ['No desperdiciar comida', ''],
          ],
        },
      ],
      bitacora: 'Una costumbre de mi familia: ________',
    },
    clave: ['el suelo · el suelo · los alimentos'],
  },
  {
    id: 'cn2-agua',
    tema: /preservaci[oó]n del agua/i,
    titulo: 'Preservamos el agua en la casa y la escuela',
    reto: '¿Cuántos baldes de agua usas para bañarte?',
    calentamiento: 'Contar cuántos vasos de agua tomó cada uno ayer.',
    explicacion:
      'El agua dulce es poca y la necesitamos todos. La preservamos cerrando el grifo, usando un vaso al cepillarnos, reparando fugas, reusando agua para regar y no ensuciando ríos ni vertientes. También la hervimos o la filtramos antes de tomar si no es potable.',
    ejercicios: [
      'Medir el agua que se usa al cepillarse con y sin vaso (8 min).',
      'Separar acciones que cuidan o desperdician (6 min).',
      'Hacer un cartel para la escuela (6 min).',
    ],
    juego: '«Guardianes del agua»: los grupos inventan una consigna corta y la dicen en coro.',
    evaluacion: {
      hacer1: { que: 'Compara consumo de agua', medicion: 'niveles' },
      hacer2: { que: 'Propone acciones para ahorrar', medicion: 'conteo', meta: 3 },
      ser: { que: 'Ahorra agua en la escuela', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Cuido el agua',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Al cepillarme', 'Vasos de agua'],
          filas: [
            ['Con el grifo abierto', ''],
            ['Con un vaso', ''],
          ],
        },
        { tipo: 'lineas', instrucciones: ['Una forma de ahorrar agua.'], rotulos: ['Yo...'] },
      ],
      bitacora: 'Cómo cuidamos el agua en mi casa: ________',
    },
    clave: ['muchos vasos · uno o dos vasos', 'Por ejemplo: cierro el grifo'],
  },
  {
    id: 'cn2-materia',
    tema: /materia: noci/i,
    titulo: 'La materia y sus propiedades',
    reto: '¿Qué pesa más, un kilo de algodón o un kilo de piedras?',
    calentamiento: 'Pasar una piedra, una esponja y un vaso de agua para tocar.',
    explicacion:
      'Materia es todo lo que ocupa un lugar y tiene peso: la mesa, el agua, el aire. La materia tiene propiedades que podemos observar: color, forma, tamaño, peso, textura (suave, áspero), dureza (duro, blando) y si flota o se hunde.',
    ejercicios: [
      'Describir objetos por sus propiedades (7 min).',
      'Probar qué flota y qué se hunde (8 min).',
      'Ordenar objetos por peso (5 min).',
    ],
    juego:
      '«Adivina el objeto»: con los ojos vendados, describir un objeto y que el curso adivine.',
    evaluacion: {
      hacer1: { que: 'Describe propiedades de la materia', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Registra qué flota y qué se hunde', medicion: 'conteo', meta: 4 },
      ser: { que: 'Comparte los materiales del experimento', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La materia',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Marca con X.'],
          columnas: ['Objeto', 'Flota', 'Se hunde'],
          filas: [
            ['Corcho', '', ''],
            ['Piedra', '', ''],
            ['Hoja', '', ''],
            ['Clavo', '', ''],
          ],
        },
      ],
      bitacora: 'Un objeto duro y uno blando de mi casa: ________',
    },
    clave: ['flota · se hunde · flota · se hunde'],
  },
  {
    id: 'cn2-estados-materia',
    tema: /estados de la materia/i,
    titulo: 'Los estados de la materia',
    reto: '¿A dónde se va el hielo cuando se derrite?',
    calentamiento: 'Poner un cubo de hielo en un plato y observarlo durante la clase.',
    explicacion:
      'La materia puede estar en tres estados: sólido (tiene forma propia, como el hielo o una piedra), líquido (toma la forma del recipiente, como el agua) y gaseoso (se esparce, como el vapor o el aire). Con calor o frío la materia cambia de estado: el hielo se derrite y el agua hierve.',
    ejercicios: [
      'Clasificar objetos por estado (6 min).',
      'Observar el hielo que se derrite (7 min).',
      'Explicar qué le pasa al agua que hierve (7 min).',
    ],
    juego:
      '«Sólido, líquido, gas»: sólido = quietos y juntos; líquido = caminan juntos; gas = se dispersan por el aula.',
    evaluacion: {
      hacer1: { que: 'Clasifica por estado de la materia', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Explica un cambio de estado', medicion: 'niveles' },
      ser: { que: 'Trabaja con cuidado y en orden', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Sólido, líquido y gas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Marca con X.'],
          columnas: ['Objeto', 'Sólido', 'Líquido', 'Gas'],
          filas: [
            ['Hielo', '', '', ''],
            ['Leche', '', '', ''],
            ['Vapor', '', '', ''],
            ['Lápiz', '', '', ''],
          ],
        },
      ],
      bitacora: 'Lo que pasó con el hielo: ________',
    },
    clave: ['sólido · líquido · gas · sólido'],
  },
  {
    id: 'cn2-sentidos',
    tema: /cinco sentidos/i,
    titulo: 'Los cinco sentidos: ubicación y función',
    reto: '¿Qué sentido usas para saber que la comida está salada?',
    calentamiento: 'Juego de olores en frascos tapados con tela.',
    explicacion:
      'Los sentidos nos relacionan con el mundo: la vista en los ojos (colores y formas), el oído en las orejas (sonidos), el olfato en la nariz (olores), el gusto en la lengua (dulce, salado, ácido, amargo) y el tacto en la piel (frío, calor, suave, áspero). Los ojos y la piel avisan del peligro.',
    ejercicios: [
      'Ubicar cada sentido en el cuerpo (6 min).',
      'Probar sabores con los ojos cerrados (8 min).',
      'Clasificar sensaciones por sentido (6 min).',
    ],
    juego:
      '«El laboratorio de los sentidos»: estaciones de oler, tocar, oír y mirar; los grupos rotan.',
    evaluacion: {
      hacer1: { que: 'Ubica los sentidos y su órgano', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Relaciona sensaciones con sentidos', medicion: 'conteo', meta: 5 },
      ser: { que: 'Respeta las sensaciones de los compañeros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mis sentidos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe el sentido.'],
          columnas: ['Sensación', 'Sentido'],
          filas: [
            ['Dulce', ''],
            ['Música', ''],
            ['Frío', ''],
            ['Rojo', ''],
            ['Perfume', ''],
          ],
        },
      ],
      bitacora: 'El sabor que más me gusta: ________',
    },
    clave: ['gusto · oído · tacto · vista · olfato'],
  },
  {
    id: 'cn2-nervioso',
    tema: /sistema nervioso/i,
    titulo: 'El sistema nervioso y las respuestas del cuerpo',
    reto: '¿Por qué quitas la mano rápido si tocas algo caliente?',
    calentamiento: 'Juego de reflejos: atrapar una regla que el maestro suelta.',
    explicacion:
      'El cerebro manda en el cuerpo. Los nervios son como cables que llevan mensajes de los sentidos al cerebro y del cerebro a los músculos. Si tocamos algo caliente, el mensaje viaja rápido y quitamos la mano. Dormir, comer bien y cuidar la cabeza con casco protegen el sistema nervioso.',
    ejercicios: [
      'Medir los reflejos con la regla (8 min).',
      'Seguir el camino del mensaje: sentido, nervio, cerebro, músculo (6 min).',
      'Decir cómo cuidar el cerebro (6 min).',
    ],
    juego:
      '«El teléfono del cuerpo»: un mensaje pasa de mano en mano del «sentido» al «cerebro» y vuelve al «músculo».',
    evaluacion: {
      hacer1: { que: 'Explica el camino de un mensaje', medicion: 'niveles' },
      hacer2: { que: 'Nombra formas de cuidar el sistema nervioso', medicion: 'conteo', meta: 3 },
      ser: { que: 'Cuida su cabeza al jugar', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi cerebro manda',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Ordena del 1 al 4.'],
          rotulos: [
            '___ El músculo se mueve',
            '___ El sentido siente',
            '___ El cerebro decide',
            '___ El nervio lleva el mensaje',
          ],
        },
      ],
      bitacora: 'Cuántos centímetros cayó la regla antes de atraparla: ________',
    },
    clave: ['4 · 1 · 3 · 2'],
  },
  {
    id: 'cn2-inmunologico',
    tema: /^el sistema inmunol/i,
    titulo: 'El sistema inmunológico: nuestras defensas',
    reto: '¿Por qué a veces nos enfermamos y otras no?',
    calentamiento: 'Mostrar una curita y una vacuna (foto): ¿para qué sirven?',
    explicacion:
      'El cuerpo tiene defensas que luchan contra los microbios que causan enfermedades: es el sistema inmunológico. La piel es la primera barrera. Las vacunas, comer frutas y verduras, dormir bien y lavarse las manos ayudan a nuestras defensas a estar fuertes.',
    ejercicios: [
      'Clasificar acciones que fortalecen las defensas (7 min).',
      'Revisar si conocen su carnet de vacunas (6 min).',
      'Dibujar a los defensores del cuerpo (7 min).',
    ],
    juego:
      '«Defensores contra microbios»: un grupo son microbios y otro defensores que los atrapan si tienen la tarjeta correcta.',
    evaluacion: {
      hacer1: { que: 'Reconoce acciones que fortalecen las defensas', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Explica para qué sirven las vacunas', medicion: 'niveles' },
      ser: { que: 'Se cuida para no enfermar', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mis defensas',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V si ayuda a las defensas y F si no.'],
          frases: ['Dormir bien.', 'Comer solo dulces.', 'Vacunarse.', 'Lavarse las manos.'],
        },
      ],
      bitacora: 'Una fruta que fortalece mis defensas: ________',
    },
    clave: ['V · F · V · V'],
  },
  {
    id: 'cn2-alimentacion',
    tema: /alimentaci[oó]n saludable/i,
    titulo: 'La alimentación saludable y mis defensas',
    reto: '¿Qué comida te da energía para jugar?',
    calentamiento: 'Mostrar el plato del buen comer y nombrar alimentos.',
    explicacion:
      'Los alimentos nos dan energía y defensas. Las frutas y verduras tienen vitaminas que fortalecen las defensas; los cereales como la quinua dan energía; la leche, el huevo y la carne ayudan a crecer. Tomamos agua y comemos pocos dulces y frituras.',
    ejercicios: [
      'Armar un plato saludable con láminas (8 min).',
      'Separar alimentos por grupo (6 min).',
      'Revisar su lonchera (6 min).',
    ],
    juego: '«Supermercado sano»: los grupos tienen fichas para «comprar» una lonchera saludable.',
    evaluacion: {
      hacer1: { que: 'Clasifica alimentos por grupo', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Arma un plato saludable', medicion: 'niveles' },
      ser: { que: 'Elige alimentos sanos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Como sano',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe un alimento.'],
          columnas: ['Grupo', 'Alimento'],
          filas: [
            ['Frutas y verduras', ''],
            ['Cereales', ''],
            ['Leche, huevo, carne', ''],
          ],
        },
        { tipo: 'cuadros', instrucciones: ['Dibuja tu plato saludable.'], cuadros: ['Mi plato'] },
      ],
      bitacora: 'Lo que traje en mi lonchera: ________',
    },
    clave: ['Por ejemplo: manzana · quinua · huevo'],
  },
  {
    id: 'cn2-actividad-fisica',
    tema: /actividad f[ií]sica y la salud/i,
    titulo: 'La actividad física y la salud del cuerpo',
    reto: '¿Qué le pasa a tu corazón cuando corres?',
    calentamiento: 'Tomarse el pulso en el cuello antes y después de saltar 1 minuto.',
    explicacion:
      'Movernos fortalece el corazón, los músculos y los huesos, y nos pone de buen humor. Los niños necesitan jugar y moverse al menos una hora al día. Después de hacer ejercicio tomamos agua y descansamos.',
    ejercicios: [
      'Contar el pulso antes y después del ejercicio (8 min).',
      'Separar actividades activas y quietas (6 min).',
      'Proponer un juego activo (6 min).',
    ],
    juego: '«Circuito del corazón»: estaciones de saltar, correr en el lugar y estirarse.',
    evaluacion: {
      hacer1: { que: 'Registra su pulso antes y después', medicion: 'cotejo' },
      hacer2: { que: 'Explica beneficios del ejercicio', medicion: 'conteo', meta: 3 },
      ser: { que: 'Juega con respeto y seguridad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Me muevo',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Anota tu pulso.'],
          columnas: ['Momento', 'Latidos'],
          filas: [
            ['Antes de saltar', ''],
            ['Después de saltar', ''],
          ],
        },
      ],
      bitacora: 'Mi juego activo favorito: ________',
    },
    clave: ['Después de saltar hay más latidos.'],
  },
  {
    id: 'cn2-emocional',
    tema: /bienestar emocional/i,
    titulo: 'El bienestar emocional y la salud integral',
    reto: '¿Estar sano es solo no estar enfermo?',
    calentamiento: 'Termómetro de emociones: cada niño pone su nombre en cómo se siente hoy.',
    explicacion:
      'Estar sano es sentirse bien en el cuerpo, en la mente y con los demás: eso es salud integral. Ayuda dormir, comer bien, moverse, jugar con amigos, hablar de lo que sentimos y pedir ayuda cuando algo nos preocupa.',
    ejercicios: [
      'Nombrar emociones y qué las provoca (7 min).',
      'Practicar una técnica de calma (6 min).',
      'Listar personas de confianza (7 min).',
    ],
    juego: '«Mensajes bonitos»: cada niño escribe o dibuja algo amable para un compañero sorteado.',
    evaluacion: {
      hacer1: { que: 'Reconoce sus emociones', medicion: 'niveles' },
      hacer2: { que: 'Nombra personas de confianza', medicion: 'conteo', meta: 2 },
      ser: { que: 'Trata con amabilidad a los compañeros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Me siento bien',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa.'],
          rotulos: ['Me siento feliz cuando:', 'Me calmo cuando:', 'Le cuento mis problemas a:'],
        },
      ],
      bitacora: 'Algo amable que hice hoy: ________',
    },
    clave: ['Respuestas propias; nombra una persona adulta de confianza.'],
  },
  {
    id: 'cn2-intimidad',
    tema: /intimidad/i,
    titulo: 'El cuidado del cuerpo y el respeto a la intimidad',
    reto: '¿Quién puede tocar tu cuerpo?',
    calentamiento: 'Leer un cuento sobre un niño que dice «no» y avisa a su mamá.',
    explicacion:
      'Mi cuerpo es mío y merece respeto. Hay partes íntimas que nadie debe tocar ni mirar, salvo para cuidarme la salud con un adulto de confianza presente. Si alguien me hace sentir incómodo, digo «no», me alejo y le cuento a un adulto de confianza. No es mi culpa y no se guarda en secreto.',
    ejercicios: [
      'Distinguir caricias que gustan y que incomodan (6 min).',
      'Practicar decir «no» con firmeza (7 min).',
      'Hacer la mano de las personas de confianza (7 min).',
    ],
    juego:
      '«Semáforo del cuerpo»: verde (abrazo de mamá), amarillo (me siento raro), rojo (no me gusta, aviso).',
    evaluacion: {
      hacer1: { que: 'Reconoce situaciones de riesgo', medicion: 'niveles' },
      hacer2: { que: 'Nombra personas de confianza', medicion: 'conteo', meta: 3 },
      ser: { que: 'Respeta el cuerpo de los demás', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi cuerpo es mío',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja tu mano y escribe en cada dedo una persona de confianza.'],
          cuadros: ['Mi mano de confianza'],
        },
        {
          tipo: 'vf',
          instrucciones: ['Marca V o F.'],
          frases: [
            'Puedo decir «no».',
            'Los secretos que incomodan se guardan.',
            'Cuento a un adulto de confianza.',
          ],
        },
      ],
      bitacora: 'Una persona a quien le cuento todo: ________',
    },
    clave: ['Cinco adultos de confianza.', 'V · F · V'],
  },
  {
    id: 'cn2-diferencias',
    tema: /diferencias y similitudes|similitudes y diferencias|mujeres y hombres/i,
    titulo: 'Somos diferentes y valiosos: mujeres y hombres',
    reto: '¿Hay juegos solo para niñas o solo para niños?',
    calentamiento: 'Hacer una lista de juegos que les gustan y ver quién juega cada uno.',
    explicacion:
      'Mujeres y hombres tenemos el cuerpo parecido en muchas cosas (corazón, huesos, sentidos) y algunas diferencias biológicas en los órganos sexuales. Esas diferencias no nos hacen mejores ni peores: niñas y niños podemos jugar, estudiar, ayudar en casa y elegir lo que queremos ser.',
    ejercicios: [
      'Listar semejanzas del cuerpo (6 min).',
      'Revisar si una tarea es «de niñas» o «de niños» (7 min).',
      'Dibujar lo que quieren ser de grandes (7 min).',
    ],
    juego:
      '«Todos podemos»: el maestro dice una actividad y todos la imitan, niñas y niños juntos.',
    evaluacion: {
      hacer1: { que: 'Reconoce semejanzas y diferencias', medicion: 'niveles' },
      hacer2: { que: 'Rechaza estereotipos', medicion: 'conteo', meta: 4 },
      ser: { que: 'Trata con igualdad a niñas y niños', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Iguales en derechos',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V o F.'],
          frases: [
            'Las niñas pueden jugar fútbol.',
            'Solo las mujeres cocinan.',
            'Los niños pueden llorar.',
            'Todos podemos estudiar lo que queramos.',
          ],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja lo que quieres ser de grande.'],
          cuadros: ['Yo seré'],
        },
      ],
      bitacora: 'Una tarea de casa que hago: ________',
    },
    clave: ['V · F · V · V'],
  },
  {
    id: 'cn2-fenomenos',
    tema: /fen[oó]menos atmosf[eé]ricos: granizo/i,
    titulo: 'Granizo, lluvia, nieve y viento',
    reto: '¿De dónde sale el granizo?',
    calentamiento: 'Escuchar sonidos de lluvia, viento y granizo y adivinar.',
    explicacion:
      'Los fenómenos atmosféricos pasan en el aire: la lluvia es agua que cae de las nubes; el granizo son bolitas de hielo; la nieve son copos de hielo suaves que caen en lugares muy fríos; el viento es aire en movimiento. Pueden ayudar (la lluvia riega) o dañar (el granizo rompe cultivos).',
    ejercicios: [
      'Reconocer fenómenos en láminas (6 min).',
      'Decir si ayudan o dañan (7 min).',
      'Hacer lluvia en un frasco con agua caliente y hielo (7 min).',
    ],
    juego:
      '«Somos el clima»: los grupos imitan lluvia con dedos, viento soplando y granizo con palmas.',
    evaluacion: {
      hacer1: { que: 'Reconoce fenómenos atmosféricos', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Explica si ayudan o dañan', medicion: 'niveles' },
      ser: { que: 'Se protege ante el mal tiempo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El clima',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe qué es.'],
          columnas: ['Fenómeno', 'Es...'],
          filas: [
            ['Lluvia', ''],
            ['Granizo', ''],
            ['Nieve', ''],
            ['Viento', ''],
          ],
        },
      ],
      bitacora: 'El fenómeno que más hay en mi comunidad: ________',
    },
    clave: ['agua que cae · bolitas de hielo · copos de hielo · aire que se mueve'],
  },
  {
    id: 'cn2-prediccion',
    tema: /predicci[oó]n del tiempo/i,
    titulo: 'La predicción del tiempo según los saberes',
    reto: '¿Cómo saben los abuelos que va a llover?',
    calentamiento: 'Preguntar qué señales usan en su familia para saber si lloverá.',
    explicacion:
      'Predecir el tiempo es anunciar cómo estará el cielo. Los abuelos miran señales de la naturaleza: nubes oscuras, hormigas que cargan comida, el canto de ciertas aves, la luna con halo. También hay pronósticos en la radio y la tele hechos con aparatos. Sirven para saber cuándo sembrar o abrigarnos.',
    ejercicios: [
      'Recoger señales que conocen en casa (7 min).',
      'Comparar el pronóstico de la radio con lo que pasó (6 min).',
      'Llevar un registro del tiempo una semana (7 min).',
    ],
    juego:
      '«El sabio del tiempo»: un niño hace de abuelo y da una señal; el curso predice el tiempo.',
    evaluacion: {
      hacer1: { que: 'Nombra señales para predecir el tiempo', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Registra el tiempo', medicion: 'cotejo' },
      ser: { que: 'Valora los saberes de los abuelos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Predigo el tiempo',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe señales que anuncian lluvia.'],
          rotulos: ['1.', '2.', '3.'],
        },
        {
          tipo: 'tabla',
          instrucciones: ['Registra.'],
          columnas: ['Día', 'Predije', 'Pasó'],
          filas: [
            ['Lunes', '', ''],
            ['Martes', '', ''],
          ],
        },
      ],
      bitacora: 'Una señal que usa mi familia: ________',
    },
    clave: ['nubes oscuras · hormigas · halo de la luna', 'Registro propio.'],
  },
  {
    id: 'cn2-estaciones',
    tema: /estaciones del a/i,
    titulo: 'Las estaciones del año',
    reto: '¿Por qué en junio hace tanto frío?',
    calentamiento: 'Mostrar un calendario y ubicar el cumpleaños de cada uno en su estación.',
    explicacion:
      'El año tiene cuatro estaciones: verano (diciembre a marzo, calor y lluvias), otoño (marzo a junio, caen hojas), invierno (junio a septiembre, frío y heladas) y primavera (septiembre a diciembre, flores). Pasan porque la Tierra da una vuelta al Sol en un año. En cada estación hay fenómenos distintos.',
    ejercicios: [
      'Ubicar los meses en cada estación (7 min).',
      'Unir estación con ropa y fenómeno (6 min).',
      'Dibujar su estación favorita (7 min).',
    ],
    juego:
      '«La vuelta al Sol»: un niño es el Sol y otro, la Tierra, da la vuelta pasando por las cuatro estaciones.',
    evaluacion: {
      hacer1: { que: 'Ubica los meses en cada estación', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Relaciona estaciones y fenómenos', medicion: 'conteo', meta: 4 },
      ser: { que: 'Se abriga según la estación', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Las estaciones',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Estación', 'Meses', 'Cómo es'],
          filas: [
            ['Verano', '', ''],
            ['Otoño', '', ''],
            ['Invierno', '', ''],
            ['Primavera', '', ''],
          ],
        },
      ],
      bitacora: 'Mi cumpleaños es en: ________',
    },
    clave: ['dic-mar, calor y lluvia · mar-jun, caen hojas · jun-sep, frío · sep-dic, flores'],
  },
  {
    id: 'cn2-riesgos',
    tema: /gesti[oó]n de riesgos/i,
    titulo: 'Lugares seguros y la mochila de emergencia',
    reto: '¿Qué llevarías si tuvieras que salir rápido de casa?',
    calentamiento: 'Mostrar una mochila y sacar objetos: ¿sirve o no en una emergencia?',
    explicacion:
      'Un riesgo es la posibilidad de que algo nos dañe. Prepararnos reduce el peligro: conocer los lugares seguros en la casa, la escuela y la comunidad (lejos de ventanas, ríos y cables), tener un punto de encuentro y una mochila de emergencia con agua, linterna, botiquín, abrigo y comida seca.',
    ejercicios: [
      'Armar la mochila de emergencia con láminas (7 min).',
      'Marcar lugares seguros en un plano de la escuela (7 min).',
      'Practicar la salida al punto de encuentro (6 min).',
    ],
    juego: '«La mochila veloz»: los grupos eligen en un minuto qué objetos van en la mochila.',
    evaluacion: {
      hacer1: { que: 'Arma la mochila de emergencia', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Reconoce lugares seguros', medicion: 'conteo', meta: 3 },
      ser: { que: 'Sigue las indicaciones en un simulacro', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Estoy preparado',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V si va en la mochila y F si no.'],
          frases: ['Agua.', 'Juguete grande.', 'Linterna.', 'Botiquín.'],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja el lugar seguro de tu casa.'],
          cuadros: ['Mi lugar seguro'],
        },
      ],
      bitacora: 'El punto de encuentro de mi familia: ________',
    },
    clave: ['V · F · V · V'],
  },
  {
    id: 'cn2-paisajes',
    tema: /paisajes naturales/i,
    titulo: 'Los paisajes naturales de mi comunidad',
    reto: '¿Qué hace especial el paisaje de tu comunidad?',
    calentamiento: 'Mirar por la ventana y nombrar lo que se ve a lo lejos.',
    explicacion:
      'El paisaje natural de una comunidad tiene relieve (cerros, llanuras, quebradas), agua (ríos, lagunas), vegetación y clima propios. En el altiplano hay pampa, nevados y frío; en los valles, ríos y cultivos; en el oriente, llanuras verdes y calor. Las personas lo transforman con casas y caminos.',
    ejercicios: [
      'Describir el paisaje de la comunidad (7 min).',
      'Comparar con un paisaje de otra región (6 min).',
      'Dibujar el paisaje con sus partes (7 min).',
    ],
    juego:
      '«El paisaje secreto»: un grupo describe un paisaje y los demás adivinan de qué región es.',
    evaluacion: {
      hacer1: { que: 'Describe su paisaje natural', medicion: 'niveles' },
      hacer2: { que: 'Compara paisajes de regiones', medicion: 'conteo', meta: 3 },
      ser: { que: 'Cuida el paisaje de su comunidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi paisaje',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['', 'Mi comunidad', 'Otra región'],
          filas: [
            ['Relieve', '', ''],
            ['Agua', '', ''],
            ['Clima', '', ''],
          ],
        },
      ],
      bitacora: 'Lo que más me gusta de mi paisaje: ________',
    },
    clave: ['Respuesta del contexto real.'],
  },
]

const N3 = [
  {
    id: 'cn3-vertebrados',
    tema: /\bvertebrados/i,
    titulo: 'Los animales vertebrados',
    reto: '¿Qué tienen en común el pez, la rana y la llama?',
    calentamiento: 'Tocarse la espalda y sentir la columna: ¿qué animales la tienen?',
    explicacion:
      'Los vertebrados tienen columna vertebral y esqueleto por dentro. Se agrupan en cinco: peces (escamas, viven en el agua), anfibios (piel húmeda, como la rana), reptiles (escamas secas, como el lagarto), aves (plumas y pico) y mamíferos (pelo, toman leche de su madre, como la llama).',
    ejercicios: [
      'Clasificar láminas en los cinco grupos (8 min).',
      'Unir cada grupo con su cubierta del cuerpo (6 min).',
      'Describir un vertebrado de Bolivia (6 min).',
    ],
    juego:
      '«Cinco casas»: cinco rincones del aula, uno por grupo; los niños corren al rincón del animal nombrado.',
    evaluacion: {
      hacer1: { que: 'Clasifica vertebrados en sus grupos', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Describe características de un grupo', medicion: 'niveles' },
      ser: { que: 'Respeta la vida de los animales', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Los vertebrados',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe el grupo.'],
          columnas: ['Animal', 'Grupo'],
          filas: [
            ['Surubí', ''],
            ['Sapo', ''],
            ['Lagarto', ''],
            ['Cóndor', ''],
            ['Vicuña', ''],
          ],
        },
      ],
      bitacora: 'Un vertebrado de mi comunidad: ________',
    },
    clave: ['pez · anfibio · reptil · ave · mamífero'],
  },
  {
    id: 'cn3-invertebrados',
    tema: /invertebrados/i,
    titulo: 'Los animales invertebrados',
    reto: '¿El gusano tiene huesos?',
    calentamiento: 'Buscar en el patio insectos o gusanos y mirarlos con lupa sin dañarlos.',
    explicacion:
      'Los invertebrados no tienen columna vertebral. Son la mayoría de los animales: insectos (seis patas, como la hormiga y la mariposa), arácnidos (ocho patas, como la araña), gusanos, caracoles y moluscos, cangrejos. Algunos tienen concha o caparazón para protegerse.',
    ejercicios: [
      'Observar un invertebrado con lupa (8 min).',
      'Contar las patas y clasificar (6 min).',
      'Comparar con un vertebrado (6 min).',
    ],
    juego: '«Cuenta patas»: el maestro muestra una lámina y el curso grita cuántas patas tiene.',
    evaluacion: {
      hacer1: { que: 'Clasifica invertebrados', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Compara vertebrados e invertebrados', medicion: 'niveles' },
      ser: { que: 'Observa animales sin dañarlos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Sin columna',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Animal', 'Patas', 'Grupo'],
          filas: [
            ['Hormiga', '', ''],
            ['Araña', '', ''],
            ['Gusano', '', ''],
            ['Mariposa', '', ''],
          ],
        },
      ],
      bitacora: 'Un invertebrado que encontré: ________',
    },
    clave: ['6, insecto · 8, arácnido · 0, gusano · 6, insecto'],
  },
  {
    id: 'cn3-equilibrio',
    tema: /animales como factor/i,
    titulo: 'Los animales como factor de equilibrio',
    reto: '¿Para qué sirve el murciélago?',
    calentamiento: 'Mostrar fotos de un murciélago, un cóndor y una lombriz.',
    explicacion:
      'Los animales mantienen el equilibrio de los ecosistemas: los murciélagos comen insectos y polinizan; las lombrices hacen el suelo fértil; los cóndores limpian; los depredadores controlan cuántos herbívoros hay. La caza y el tráfico de animales rompen ese equilibrio.',
    ejercicios: [
      'Relacionar animales con su papel (7 min).',
      'Simular qué pasa si sobran ratones sin zorros (7 min).',
      'Proponer cómo proteger la fauna (6 min).',
    ],
    juego:
      '«El equilibrio»: zorros y ratones; si los zorros salen del juego, los ratones llenan el aula.',
    evaluacion: {
      hacer1: { que: 'Explica el papel de un animal', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Predice qué pasa si falta un animal', medicion: 'niveles' },
      ser: { que: 'Rechaza el tráfico de animales', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Equilibrio natural',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe su papel.'],
          columnas: ['Animal', 'Ayuda porque...'],
          filas: [
            ['Murciélago', ''],
            ['Lombriz', ''],
            ['Zorro', ''],
          ],
        },
      ],
      bitacora: 'Un animal que hay que proteger: ________',
    },
    clave: ['come insectos y poliniza · fertiliza el suelo · controla a los ratones'],
  },
  {
    id: 'cn3-ciclo-vida',
    tema: /ciclo de vida/i,
    titulo: 'El ciclo de vida de los seres vivos',
    reto: '¿La mariposa siempre fue mariposa?',
    calentamiento: 'Mostrar láminas desordenadas del ciclo de la mariposa.',
    explicacion:
      'Todos los seres vivos tienen un ciclo de vida: nacen, crecen, se reproducen y mueren. Algunos cambian mucho (metamorfosis): la mariposa pasa por huevo, oruga, crisálida y adulta; la rana por huevo, renacuajo y adulta. Las personas pasan por bebé, niñez, juventud, adultez y vejez.',
    ejercicios: [
      'Ordenar el ciclo de la mariposa y la rana (7 min).',
      'Comparar con el ciclo humano (6 min).',
      'Dibujar el ciclo de una planta (7 min).',
    ],
    juego:
      '«Metamorfosis»: los niños pasan de huevo (bolita) a oruga (reptar), capullo (quietos) y mariposa (vuelan).',
    evaluacion: {
      hacer1: { que: 'Ordena ciclos de vida', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Compara ciclos de distintos seres vivos', medicion: 'niveles' },
      ser: { que: 'Cuida a los seres vivos en cada etapa', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El ciclo de la vida',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Ordena el ciclo de la mariposa del 1 al 4.'],
          rotulos: ['___ Oruga', '___ Mariposa', '___ Huevo', '___ Crisálida'],
        },
      ],
      bitacora: 'Una etapa de la vida de mi familia: ________',
    },
    clave: ['2 · 4 · 1 · 3'],
  },
  {
    id: 'cn3-sistemas',
    tema: /cuerpo humano: funciones|sistemas del cuerpo/i,
    titulo: 'Los sistemas del cuerpo humano',
    reto: '¿Qué hace tu cuerpo mientras duermes?',
    calentamiento:
      'Respirar hondo con la mano en el pecho y luego en el cuello para sentir el pulso.',
    explicacion:
      'El cuerpo trabaja con sistemas que funcionan juntos: el digestivo transforma los alimentos; el respiratorio toma el aire y saca el que no sirve (nariz, pulmones); el circulatorio lleva la sangre a todo el cuerpo con el corazón; el locomotor (huesos y músculos) nos permite movernos.',
    ejercicios: [
      'Ubicar órganos en una silueta (8 min).',
      'Unir cada sistema con su función (6 min).',
      'Contar respiraciones y latidos en un minuto (6 min).',
    ],
    juego: '«El cuerpo en equipo»: cada grupo es un sistema y explica en 30 segundos lo que hace.',
    evaluacion: {
      hacer1: { que: 'Relaciona sistemas con su función', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Ubica órganos principales', medicion: 'conteo', meta: 4 },
      ser: { que: 'Cuida su cuerpo con hábitos sanos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi cuerpo trabaja',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe un órgano y su función.'],
          columnas: ['Sistema', 'Órgano', 'Función'],
          filas: [
            ['Digestivo', '', ''],
            ['Respiratorio', '', ''],
            ['Circulatorio', '', ''],
            ['Locomotor', '', ''],
          ],
        },
      ],
      bitacora: 'Mis latidos en un minuto: ________',
    },
    clave: ['estómago, digiere · pulmones, respiran · corazón, bombea sangre · huesos, nos mueven'],
  },
  {
    id: 'cn3-digestivo',
    tema: /aparato digestivo/i,
    titulo: 'El aparato digestivo y el camino de los alimentos',
    reto: '¿A dónde va el pan que comes?',
    calentamiento: 'Masticar despacio una galleta y describir qué pasa en la boca.',
    explicacion:
      'La digestión transforma los alimentos para que el cuerpo los use. Empieza en la boca (dientes y saliva), sigue por el esófago, el estómago (jugos que deshacen la comida), el intestino delgado (absorbe los nutrientes) y el intestino grueso (forma los desechos que salen por el ano). Masticar bien y comer fibra ayuda.',
    ejercicios: [
      'Ordenar el camino de los alimentos (7 min).',
      'Hacer el modelo con una bolsa y galleta molida (8 min).',
      'Decir hábitos que ayudan a la digestión (5 min).',
    ],
    juego:
      '«El viaje del bocado»: una pelota pasa por niños-órganos en orden; quien se equivoca empieza de nuevo.',
    evaluacion: {
      hacer1: { que: 'Ordena los órganos del aparato digestivo', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Explica qué pasa en cada órgano', medicion: 'niveles' },
      ser: { que: 'Come despacio y mastica bien', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El camino de la comida',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Ordena del 1 al 5.'],
          rotulos: [
            '___ Estómago',
            '___ Boca',
            '___ Intestino grueso',
            '___ Esófago',
            '___ Intestino delgado',
          ],
        },
      ],
      bitacora: 'Cuántas veces mastiqué un bocado: ________',
    },
    clave: ['3 · 1 · 5 · 2 · 4'],
  },
  {
    id: 'cn3-sentidos',
    tema: /cinco sentidos/i,
    titulo: 'Los cinco sentidos y su cuidado',
    reto: '¿Qué pasa si escuchas música muy fuerte todo el día?',
    calentamiento: 'Prueba de oído: el maestro susurra palabras desde el fondo del aula.',
    explicacion:
      'Los órganos de los sentidos (ojos, oídos, nariz, lengua y piel) mandan información al cerebro. Hay que cuidarlos: leer con buena luz, no mirar pantallas mucho tiempo, no usar audífonos muy fuerte, no meter objetos en oídos ni nariz, usar protector solar y gorra.',
    ejercicios: [
      'Relacionar cada sentido con su cuidado (7 min).',
      'Hacer la prueba de oído y de vista (7 min).',
      'Hacer un cartel de cuidado (6 min).',
    ],
    juego:
      '«Mímica de cuidado»: los grupos muestran con mímica cómo cuidar un sentido y el curso adivina.',
    evaluacion: {
      hacer1: { que: 'Relaciona sentidos con su cuidado', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Explica un riesgo para un sentido', medicion: 'niveles' },
      ser: { que: 'Cuida sus sentidos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Cuido mis sentidos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe cómo cuidarlo.'],
          columnas: ['Sentido', 'Cuidado'],
          filas: [
            ['Vista', ''],
            ['Oído', ''],
            ['Olfato', ''],
            ['Gusto', ''],
            ['Tacto', ''],
          ],
        },
      ],
      bitacora: 'Cuánto tiempo uso pantallas al día: ________',
    },
    clave: [
      'buena luz · volumen bajo · no meter objetos · no probar cosas raras · protector solar',
    ],
  },
  {
    id: 'cn3-nutricion',
    tema: /nutrici[oó]n/i,
    titulo: 'La nutrición y los nutrientes',
    reto: '¿Por qué no basta con comer solo arroz?',
    calentamiento: 'Leer la etiqueta de un paquete de galletas.',
    explicacion:
      'Los alimentos tienen nutrientes: carbohidratos (energía: papa, arroz, quinua), proteínas (crecer: huevo, carne, frejol), grasas (energía de reserva: aceite, maní), vitaminas y minerales (defensas: frutas y verduras) y agua. Manejamos bien los alimentos: lavarlos, guardarlos tapados y cocinarlos bien.',
    ejercicios: [
      'Clasificar alimentos por nutriente (8 min).',
      'Leer una etiqueta (6 min).',
      'Ordenar pasos para manejar alimentos con higiene (6 min).',
    ],
    juego:
      '«El plato equilibrado»: los grupos arman un almuerzo con un alimento de cada nutriente.',
    evaluacion: {
      hacer1: { que: 'Clasifica alimentos por nutriente', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Explica prácticas de higiene con alimentos', medicion: 'conteo', meta: 3 },
      ser: { que: 'Lava los alimentos antes de comerlos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Nutrientes',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe dos alimentos.'],
          columnas: ['Nutriente', 'Alimentos'],
          filas: [
            ['Carbohidratos', ''],
            ['Proteínas', ''],
            ['Vitaminas', ''],
            ['Grasas', ''],
          ],
        },
      ],
      bitacora: 'Lo que comí hoy y su nutriente: ________',
    },
    clave: ['papa, quinua · huevo, frejol · fruta, verdura · aceite, maní'],
  },
  {
    id: 'cn3-inmunologico',
    tema: /sistema inmunol/i,
    titulo: 'La alimentación y el sistema inmunológico',
    reto: '¿Por qué en invierno nos dan más naranjas?',
    calentamiento: 'Mostrar una naranja, una zanahoria y un huevo: ¿cómo nos ayudan?',
    explicacion:
      'El sistema inmunológico nos defiende de virus y bacterias. Lo fortalecen las frutas y verduras (vitaminas C y A), las proteínas, el agua, dormir bien, el ejercicio y las vacunas. Comer mucha comida chatarra lo debilita.',
    ejercicios: [
      'Relacionar alimentos con las defensas (7 min).',
      'Separar hábitos que fortalecen o debilitan (6 min).',
      'Planear un menú para el invierno (7 min).',
    ],
    juego:
      '«Ejército de defensas»: niños-defensas atrapan a niños-microbios solo si tienen una tarjeta de buen hábito.',
    evaluacion: {
      hacer1: { que: 'Relaciona alimentos y defensas', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Planea un menú saludable', medicion: 'niveles' },
      ser: { que: 'Elige alimentos que lo protegen', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mis defensas',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V si fortalece las defensas y F si no.'],
          frases: [
            'Comer frutas.',
            'Dormir tarde siempre.',
            'Vacunarse.',
            'Tomar gaseosa a diario.',
          ],
        },
      ],
      bitacora: 'Una fruta de temporada en mi comunidad: ________',
    },
    clave: ['V · F · V · F'],
  },
  {
    id: 'cn3-higiene',
    tema: /higiene y la prevenci/i,
    titulo: 'La higiene y la prevención de enfermedades',
    reto: '¿Cómo se contagia un resfrío?',
    calentamiento: 'Rociar agua con un atomizador para ver hasta dónde llega un estornudo.',
    explicacion:
      'Muchas enfermedades comunes (diarrea, resfrío, parásitos, piojos) se contagian por falta de higiene. Las prevenimos: lavándonos las manos, cubriéndonos al toser con el codo, hirviendo el agua, lavando frutas, cortándonos las uñas, bañándonos y no compartiendo peines.',
    ejercicios: [
      'Relacionar enfermedades con cómo prevenirlas (7 min).',
      'Practicar toser en el codo (5 min).',
      'Hacer un calendario de higiene (8 min).',
    ],
    juego:
      '«Cadena de contagio»: un niño «contagiado» toca a otros; los que se lavaron las manos quedan protegidos.',
    evaluacion: {
      hacer1: { que: 'Relaciona enfermedades y prevención', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Practica hábitos de higiene', medicion: 'cotejo' },
      ser: { que: 'Cuida su higiene diaria', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Me cuido de enfermedades',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe cómo prevenirla.'],
          columnas: ['Enfermedad', 'Prevención'],
          filas: [
            ['Diarrea', ''],
            ['Resfrío', ''],
            ['Piojos', ''],
            ['Parásitos', ''],
          ],
        },
      ],
      bitacora: 'Un hábito de higiene que hago siempre: ________',
    },
    clave: ['agua hervida y manos limpias · toser en el codo · no compartir peines · lavar frutas'],
  },
  {
    id: 'cn3-prevencion-cuerpo',
    tema: /medidas de prevenci[oó]n/i,
    titulo: 'Medidas de prevención para el cuidado del cuerpo',
    reto: '¿Qué usas para protegerte del sol?',
    calentamiento: 'Mostrar gorra, protector solar, casco y cinturón: ¿para qué sirve cada uno?',
    explicacion:
      'Prevenir es evitar daños antes de que pasen. Para cuidar el cuerpo: usar gorra y protector solar, casco en bici, cruzar por la cebra, no tocar cables ni enchufes, no tomar medicinas sin un adulto, no comer cosas del suelo y avisar si algo nos duele.',
    ejercicios: [
      'Relacionar objetos con lo que previenen (6 min).',
      'Detectar peligros en una lámina de casa (8 min).',
      'Proponer reglas de seguridad (6 min).',
    ],
    juego: '«Detectives del peligro»: los grupos encuentran 5 peligros escondidos en una lámina.',
    evaluacion: {
      hacer1: { que: 'Identifica peligros', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Propone medidas de prevención', medicion: 'conteo', meta: 3 },
      ser: { que: 'Cuida su cuerpo y el de los demás', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Prevengo',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe para qué sirve.'],
          columnas: ['Objeto', 'Me protege de'],
          filas: [
            ['Gorra', ''],
            ['Casco', ''],
            ['Cinturón', ''],
          ],
        },
        { tipo: 'lineas', instrucciones: ['Un peligro de mi casa.'], rotulos: ['Peligro:'] },
      ],
      bitacora: 'Una regla de seguridad de mi casa: ________',
    },
    clave: ['el sol · golpes en la cabeza · golpes en el auto', 'Un peligro real.'],
  },
  {
    id: 'cn3-autocuidado',
    tema: /autocuidado/i,
    titulo: 'El autocuidado y el cuidado del otro',
    reto: '¿Qué harías si un desconocido te ofrece un dulce?',
    calentamiento: 'Leer una situación de riesgo y pensar qué hacer.',
    explicacion:
      'Cuidarse es protegerse de lo que pone en riesgo el cuerpo: no ir con desconocidos, no dar datos personales por internet, decir «no» a lo que incomoda, no probar sustancias, y contar a un adulto de confianza. Cuidar al otro es avisar si un compañero está en peligro y no burlarse.',
    ejercicios: [
      'Clasificar situaciones seguras y de riesgo (7 min).',
      'Practicar decir «no» y pedir ayuda (7 min).',
      'Hacer la lista de adultos de confianza (6 min).',
    ],
    juego:
      '«¿Sí o no?»: el maestro lee una situación y el curso responde «sí, es seguro» o «no, pido ayuda».',
    evaluacion: {
      hacer1: { que: 'Reconoce situaciones de riesgo', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Sabe a quién pedir ayuda', medicion: 'cotejo' },
      ser: { que: 'Cuida a sus compañeros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Me cuido y te cuido',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V si es seguro y F si es riesgo.'],
          frases: [
            'Ir con un desconocido.',
            'Contar a mamá algo que me incomoda.',
            'Dar mi dirección en un juego en línea.',
            'Avisar si un amigo está en peligro.',
          ],
        },
      ],
      bitacora: 'Un adulto de confianza en la escuela: ________',
    },
    clave: ['F · V · F · V'],
  },
  {
    id: 'cn3-estados',
    tema: /estados de la materia/i,
    titulo: 'Los estados de la materia y sus cambios',
    reto: '¿Puede el agua ser piedra, agua y aire?',
    calentamiento: 'Hervir agua (lo hace el maestro) y poner una tapa fría encima.',
    explicacion:
      'La materia está en estado sólido, líquido o gaseoso. Con calor o frío cambia: fusión (sólido a líquido, el hielo se derrite), solidificación (líquido a sólido, el agua se congela), evaporación (líquido a gas, el agua hierve) y condensación (gas a líquido, gotitas en la tapa fría).',
    ejercicios: [
      'Observar la condensación en la tapa (7 min).',
      'Nombrar cada cambio de estado (7 min).',
      'Dar ejemplos de la vida diaria (6 min).',
    ],
    juego:
      '«El ciclo de cambios»: los niños se agrupan (sólido), caminan (líquido) o se separan (gas) según el cambio que dice el maestro.',
    evaluacion: {
      hacer1: { que: 'Nombra los cambios de estado', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Da ejemplos de cambios', medicion: 'niveles' },
      ser: { que: 'Respeta las normas con fuentes de calor', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Cambios de estado',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe el cambio.'],
          columnas: ['Pasa de...', 'Se llama'],
          filas: [
            ['Sólido a líquido', ''],
            ['Líquido a sólido', ''],
            ['Líquido a gas', ''],
            ['Gas a líquido', ''],
          ],
        },
      ],
      bitacora: 'Un cambio de estado en mi cocina: ________',
    },
    clave: ['fusión · solidificación · evaporación · condensación'],
  },
  {
    id: 'cn3-energia-solar',
    tema: /energ[ií]a solar|e[oó]lica/i,
    titulo: 'La energía del sol y del viento',
    reto: '¿Se puede cocinar con el sol?',
    calentamiento: 'Dejar dos vasos de agua, uno al sol y otro a la sombra, y tocarlos al final.',
    explicacion:
      'El sol da luz y calor: es energía solar. Con paneles solares se produce electricidad y con cocinas solares se calienta comida. El viento también tiene energía: mueve molinos y aerogeneradores (energía eólica). Son energías limpias porque no contaminan y no se acaban.',
    ejercicios: [
      'Comparar los vasos al sol y a la sombra (6 min).',
      'Hacer un molinete de papel (8 min).',
      'Listar usos del sol y del viento (6 min).',
    ],
    juego: '«Carrera de molinetes»: los grupos soplan sus molinetes para ver cuál gira más tiempo.',
    evaluacion: {
      hacer1: { que: 'Explica usos de la energía solar y eólica', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Registra su experimento', medicion: 'niveles' },
      ser: { que: 'Ahorra energía en casa', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Sol y viento',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Anota.'],
          columnas: ['Vaso', 'Caliente o frío'],
          filas: [
            ['Al sol', ''],
            ['A la sombra', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe un uso.'],
          rotulos: ['Del sol:', 'Del viento:'],
        },
      ],
      bitacora: 'Un aparato solar que conozco: ________',
    },
    clave: ['caliente · frío', 'panel o cocina solar · molino o aerogenerador'],
  },
  {
    id: 'cn3-energia-termica',
    tema: /energ[ií]a t[eé]rmica: calor/i,
    titulo: 'La energía térmica: calor y temperatura',
    reto: '¿Por qué la cuchara de metal se calienta en el té?',
    calentamiento: 'Medir con un termómetro el agua fría y el agua tibia.',
    explicacion:
      'La energía térmica es el calor. El calor pasa de lo caliente a lo frío. La temperatura dice qué tan caliente o frío está algo y se mide con el termómetro en grados. Hay materiales que dejan pasar el calor (metal) y otros que lo frenan (lana, madera, plumavit): por eso la chompa abriga.',
    ejercicios: [
      'Leer temperaturas en el termómetro (7 min).',
      'Comparar cuchara de metal y de madera en agua tibia (7 min).',
      'Clasificar materiales que abrigan (6 min).',
    ],
    juego:
      '«Pasa el calor»: los niños se pasan una «bolsa de calor» de lo caliente a lo frío en una fila.',
    evaluacion: {
      hacer1: { que: 'Lee temperaturas', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Clasifica conductores y aislantes', medicion: 'conteo', meta: 4 },
      ser: { que: 'Usa con cuidado lo que está caliente', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Calor y temperatura',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Anota.'],
          columnas: ['Agua', 'Temperatura'],
          filas: [
            ['Fría', ''],
            ['Tibia', ''],
          ],
        },
        {
          tipo: 'tabla',
          instrucciones: ['Marca si deja pasar el calor.'],
          columnas: ['Material', 'Sí', 'No'],
          filas: [
            ['Metal', '', ''],
            ['Lana', '', ''],
            ['Madera', '', ''],
          ],
        },
      ],
      bitacora: 'La temperatura de hoy en mi comunidad: ________',
    },
    clave: ['Lecturas reales.', 'sí · no · no'],
  },
  {
    id: 'cn3-tierra',
    tema: /la tierra: (capas|caracter)/i,
    titulo: 'La Tierra: capas y movimientos',
    reto: '¿Cómo es la Tierra por dentro?',
    calentamiento: 'Cortar un durazno por la mitad: cáscara, pulpa y carozo como las capas.',
    explicacion:
      'La Tierra tiene tres capas: corteza (donde vivimos), manto (roca muy caliente) y núcleo (el centro, muy caliente). Tiene dos movimientos: rotación, gira sobre sí misma en un día y da el día y la noche; traslación, da la vuelta al Sol en un año y da las estaciones.',
    ejercicios: [
      'Dibujar las capas de la Tierra (6 min).',
      'Simular rotación y traslación con una pelota (8 min).',
      'Unir movimiento con su efecto (6 min).',
    ],
    juego:
      '«Sol y Tierra»: un niño es el Sol; otro gira sobre sí (rotación) mientras da la vuelta (traslación).',
    evaluacion: {
      hacer1: { que: 'Nombra las capas de la Tierra', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Explica rotación y traslación', medicion: 'niveles' },
      ser: { que: 'Trabaja en equipo en la simulación', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Nuestro planeta',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe las capas de afuera hacia adentro.'],
          rotulos: ['1.', '2.', '3.'],
        },
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Movimiento', 'Dura', 'Produce'],
          filas: [
            ['Rotación', '', ''],
            ['Traslación', '', ''],
          ],
        },
      ],
      bitacora: 'Lo que más me sorprendió de la Tierra: ________',
    },
    clave: ['corteza · manto · núcleo', 'un día, día y noche · un año, estaciones'],
  },
  {
    id: 'cn3-atmosfericos',
    tema: /fen[oó]menos atmosf/i,
    titulo: 'Los fenómenos atmosféricos y la predicción del tiempo',
    reto: '¿Por qué después de la lluvia sale el arcoíris?',
    calentamiento: 'Mirar un rayo de sol a través de un vaso de agua y buscar colores.',
    explicacion:
      'Los fenómenos atmosféricos son cambios en el aire: lluvia, granizo, helada, viento, tormenta eléctrica, arcoíris. Predecir el tiempo es anunciarlo: se hace con aparatos (termómetro, pluviómetro, veleta) y con saberes de la comunidad (nubes, aves, plantas).',
    ejercicios: [
      'Hacer un pluviómetro con una botella (8 min).',
      'Unir fenómenos con sus efectos (6 min).',
      'Registrar el tiempo y predecir el de mañana (6 min).',
    ],
    juego: '«Meteorólogos»: un grupo presenta el pronóstico del tiempo como en la tele.',
    evaluacion: {
      hacer1: { que: 'Construye un instrumento sencillo', medicion: 'cotejo' },
      hacer2: { que: 'Predice el tiempo con datos', medicion: 'niveles' },
      ser: { que: 'Valora los saberes de su comunidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El tiempo',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe para qué sirve.'],
          columnas: ['Instrumento', 'Mide'],
          filas: [
            ['Termómetro', ''],
            ['Pluviómetro', ''],
            ['Veleta', ''],
          ],
        },
      ],
      bitacora: 'Mi pronóstico para mañana: ________',
    },
    clave: ['temperatura · lluvia · dirección del viento'],
  },
  {
    id: 'cn3-pisos',
    tema: /pisos ecol/i,
    titulo: 'Los pisos ecológicos de Bolivia',
    reto: '¿Por qué en La Paz hace frío y en Trinidad calor?',
    calentamiento: 'Mostrar un mapa de relieve de Bolivia y ubicar ciudades.',
    explicacion:
      'Los pisos ecológicos son franjas según la altura: el altiplano (alto, frío, papa, quinua, llama), los valles (templado, maíz, frutas) y los llanos (bajos, cálidos y húmedos, arroz, yuca, selva). A más altura, más frío. Cada piso tiene su flora y fauna: es la biodiversidad.',
    ejercicios: [
      'Ubicar pisos ecológicos en el mapa (7 min).',
      'Unir plantas y animales con su piso (7 min).',
      'Ubicar su comunidad (6 min).',
    ],
    juego:
      '«Sube y baja»: el maestro nombra un producto y los niños se paran (altiplano), se agachan a medias (valle) o se sientan (llanos).',
    evaluacion: {
      hacer1: { que: 'Ubica los pisos ecológicos', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Relaciona flora y fauna con su piso', medicion: 'conteo', meta: 6 },
      ser: { que: 'Valora la riqueza de su región', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Pisos ecológicos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Piso', 'Clima', 'Planta', 'Animal'],
          filas: [
            ['Altiplano', '', '', ''],
            ['Valles', '', '', ''],
            ['Llanos', '', '', ''],
          ],
        },
      ],
      bitacora: 'Mi comunidad está en el piso: ________',
    },
    clave: ['frío, quinua, llama · templado, maíz, zorro · cálido, yuca, jaguar'],
  },
  {
    id: 'cn3-biodiversidad',
    tema: /biodiversidad/i,
    titulo: 'La biodiversidad en equilibrio con la Madre Tierra',
    reto: '¿Cuántos tipos de seres vivos hay en tu patio?',
    calentamiento: 'Salir al patio 5 minutos a contar plantas e insectos distintos.',
    explicacion:
      'Biodiversidad es la variedad de seres vivos de un lugar. Bolivia es uno de los países con más biodiversidad del mundo: miles de plantas, aves y mamíferos. Para mantenerla en equilibrio protegemos los bosques, los ríos y las áreas protegidas como el Madidi, y no cazamos ni compramos animales silvestres.',
    ejercicios: [
      'Contar especies del patio (8 min).',
      'Ubicar áreas protegidas en el mapa (6 min).',
      'Proponer acciones de cuidado (6 min).',
    ],
    juego:
      '«Inventario del patio»: los grupos compiten por encontrar más seres vivos distintos sin dañarlos.',
    evaluacion: {
      hacer1: { que: 'Registra la biodiversidad del patio', medicion: 'niveles' },
      hacer2: { que: 'Propone acciones de protección', medicion: 'conteo', meta: 3 },
      ser: { que: 'Protege la biodiversidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Biodiversidad',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Anota lo que encontraste.'],
          columnas: ['Ser vivo', 'Cuántos'],
          filas: [
            ['', ''],
            ['', ''],
            ['', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Una acción para proteger la biodiversidad.'],
          rotulos: ['Yo...'],
        },
      ],
      bitacora: 'El ser vivo más raro que vi: ________',
    },
    clave: ['Registro propio.', 'Por ejemplo: no cazar, no quemar'],
  },
  {
    id: 'cn3-deforestacion',
    tema: /deforestaci/i,
    titulo: 'La deforestación y el cuidado de la Madre Tierra',
    reto: '¿De dónde viene el humo en agosto?',
    calentamiento: 'Mostrar fotos de un chaqueo y de un bosque sano.',
    explicacion:
      'La deforestación es la pérdida de bosques por talar o quemar (chaqueo). Provoca que el suelo se erosione, haya menos lluvia, desaparezcan animales y el aire se llene de humo. Se cuida la Madre Tierra plantando árboles, evitando quemas y usando menos papel.',
    ejercicios: [
      'Listar causas y efectos (7 min).',
      'Hacer una cadena causa-efecto (7 min).',
      'Proponer acciones en la escuela (6 min).',
    ],
    juego: '«Causa y efecto»: un niño dice una causa y otro tiene que decir rápido el efecto.',
    evaluacion: {
      hacer1: { que: 'Relaciona causas y efectos', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Propone acciones de cuidado', medicion: 'conteo', meta: 2 },
      ser: { que: 'Cuida los árboles y el papel', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Sin bosque',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Causa', 'Efecto'],
          filas: [
            ['Chaqueo', ''],
            ['Tala', ''],
            ['Suelo sin árboles', ''],
          ],
        },
      ],
      bitacora: 'Cómo uso menos papel: ________',
    },
    clave: ['humo e incendios · animales sin casa · erosión'],
  },
  {
    id: 'cn3-forestacion',
    tema: /forestaci[oó]n/i,
    titulo: 'Forestación y reforestación',
    reto: '¿Qué diferencia hay entre forestar y reforestar?',
    calentamiento: 'Mostrar un plantín y una semilla de árbol nativo.',
    explicacion:
      'Forestar es plantar árboles donde antes no había; reforestar es volver a plantar donde se cortaron o quemaron. Ayudan a adaptarnos al cambio climático: los árboles dan sombra, guardan agua y limpian el aire. Se prefieren árboles nativos: queñua, kiswara, molle, tajibo, toborochi.',
    ejercicios: [
      'Distinguir forestar y reforestar (6 min).',
      'Ordenar pasos para plantar (6 min).',
      'Planear un vivero en el curso (8 min).',
    ],
    juego: '«Vivero del curso»: los grupos siembran semillas en vasos y les ponen nombre.',
    evaluacion: {
      hacer1: { que: 'Distingue forestación y reforestación', medicion: 'niveles' },
      hacer2: { que: 'Planea el cuidado de un plantín', medicion: 'cotejo' },
      ser: { que: 'Cuida el plantín del curso', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Plantamos árboles',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa.'],
          rotulos: ['Forestar es:', 'Reforestar es:', 'Un árbol nativo:'],
        },
        { tipo: 'cuadros', instrucciones: ['Dibuja tu plantín.'], cuadros: ['Mi plantín'] },
      ],
      bitacora: 'Dónde plantaría un árbol: ________',
    },
    clave: ['plantar donde no había · volver a plantar · queñua, molle u otro'],
  },
  {
    id: 'cn3-cambio-climatico',
    tema: /adaptaci[oó]n al cambio/i,
    titulo: 'La adaptación al cambio climático',
    reto: '¿Por qué ahora hay sequías y luego inundaciones?',
    calentamiento: 'Comparar el clima de hoy con lo que cuentan los abuelos.',
    explicacion:
      'El cambio climático es el calentamiento del planeta por los gases de quemas, fábricas y autos. Trae más sequías, granizadas, inundaciones y deshielo de nevados. Adaptarse es prepararse: cosechar agua de lluvia, sembrar plantas resistentes, cuidar las fuentes de agua y plantar árboles.',
    ejercicios: [
      'Entrevistar sobre el clima de antes (7 min).',
      'Relacionar efectos del cambio climático (6 min).',
      'Proponer acciones de adaptación (7 min).',
    ],
    juego:
      '«El planeta se calienta»: con cada mala acción el maestro sube el «termómetro» del pizarrón; con cada buena, lo baja.',
    evaluacion: {
      hacer1: { que: 'Nombra efectos del cambio climático', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Propone acciones de adaptación', medicion: 'conteo', meta: 3 },
      ser: { que: 'Ahorra energía y agua', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El clima cambia',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe.'],
          rotulos: [
            'Un efecto del cambio climático:',
            'Una acción para adaptarnos:',
            'Lo que contó mi abuelo:',
          ],
        },
      ],
      bitacora: 'Un cambio del clima que noté: ________',
    },
    clave: ['sequía, granizo o deshielo · cosechar agua, plantar árboles'],
  },
  {
    id: 'cn3-agua',
    tema: /agua potable/i,
    titulo: 'La preservación del agua potable',
    reto: '¿Toda el agua que sale del grifo se puede tomar?',
    calentamiento: 'Filtrar agua turbia con un filtro de arena, piedras y algodón.',
    explicacion:
      'El agua potable es la que se puede tomar sin enfermarse. Si no es segura se hierve, se clora o se filtra. Se preserva no contaminando ríos y vertientes, arreglando fugas y usando solo lo necesario. Ante la sequía conviene guardar agua de lluvia para regar.',
    ejercicios: [
      'Armar el filtro y observar (8 min).',
      'Ordenar pasos para potabilizar en casa (6 min).',
      'Proponer formas de ahorrar (6 min).',
    ],
    juego:
      '«La gota limpia»: los grupos llevan agua en relevos sin derramar y la depositan en el bidón.',
    evaluacion: {
      hacer1: { que: 'Explica cómo potabilizar el agua', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Registra lo observado en el filtro', medicion: 'niveles' },
      ser: { que: 'Usa el agua con responsabilidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Agua para tomar',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Anota.'],
          columnas: ['', 'Cómo se ve'],
          filas: [
            ['Antes del filtro', ''],
            ['Después del filtro', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Tres formas de tener agua segura.'],
          rotulos: ['1.', '2.', '3.'],
        },
      ],
      bitacora: 'El agua de mi casa se toma: ________',
    },
    clave: ['turbia · más clara (aún hay que hervirla)', 'hervir · clorar · filtrar'],
  },
  {
    id: 'cn3-saneamiento',
    tema: /saneamiento/i,
    titulo: 'El saneamiento básico en mi comunidad',
    reto: '¿A dónde va el agua del baño?',
    calentamiento: 'Mostrar un plano sencillo de alcantarillado de una casa.',
    explicacion:
      'El saneamiento básico es el manejo de las aguas residuales (las del baño y la cocina), los residuos sólidos (basura) y el agua de lluvia (drenaje pluvial). Se hace con alcantarillado, baños o letrinas, recojo de basura y canales. Protege la salud de toda la comunidad.',
    ejercicios: [
      'Relacionar cada servicio con lo que maneja (7 min).',
      'Revisar servicios de la escuela (7 min).',
      'Proponer mejoras en la comunidad (6 min).',
    ],
    juego:
      '«Ruta del agua sucia»: los niños trazan en el patio con tiza el camino del agua del baño a la planta de tratamiento.',
    evaluacion: {
      hacer1: { que: 'Explica qué es el saneamiento básico', medicion: 'niveles' },
      hacer2: { que: 'Identifica servicios de su comunidad', medicion: 'conteo', meta: 3 },
      ser: { que: 'Usa bien el baño y el basurero', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Saneamiento',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe qué maneja.'],
          columnas: ['Servicio', 'Maneja'],
          filas: [
            ['Alcantarillado', ''],
            ['Recojo de basura', ''],
            ['Canal pluvial', ''],
          ],
        },
      ],
      bitacora: 'Un servicio que hay en mi barrio: ________',
    },
    clave: ['aguas residuales · residuos sólidos · agua de lluvia'],
  },
  {
    id: 'cn3-desastres',
    tema: /acciones preventivas ante desastres/i,
    titulo: 'Acciones preventivas y la mochila de emergencias',
    reto: '¿Qué hacer si el río crece?',
    calentamiento: 'Mostrar el mapa del barrio y buscar zonas peligrosas.',
    explicacion:
      'Un desastre ocurre cuando un fenómeno (inundación, sismo, incendio, deslizamiento) daña a personas que no estaban preparadas. Prevenir es preparar un plan familiar, conocer zonas seguras, no construir cerca de ríos, y tener una mochila de emergencias con agua, comida seca, linterna, radio, botiquín, documentos y abrigo.',
    ejercicios: [
      'Armar la lista de la mochila (7 min).',
      'Hacer un plan familiar de emergencia (8 min).',
      'Practicar un simulacro (5 min).',
    ],
    juego: '«Simulacro de inundación»: al aviso, el curso sube al lugar alto marcado en orden.',
    evaluacion: {
      hacer1: { que: 'Arma la mochila de emergencias', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Elabora un plan familiar', medicion: 'niveles' },
      ser: { que: 'Ayuda a los más pequeños en un simulacro', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Estoy preparado',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe 6 cosas de la mochila.'],
          rotulos: ['1.', '2.', '3.', '4.', '5.', '6.'],
        },
        { tipo: 'lineas', instrucciones: ['Nuestro punto de encuentro.'], rotulos: ['Lugar:'] },
      ],
      bitacora: 'Mi familia ya tiene: ________',
    },
    clave: ['agua · comida seca · linterna · radio · botiquín · documentos'],
  },
  {
    id: 'cn3-riesgos',
    tema: /gesti[oó]n de riesgos/i,
    titulo: 'Lugares seguros en mi comunidad',
    reto: '¿Cuál es el lugar más seguro de tu barrio?',
    calentamiento: 'Hacer un croquis del barrio en la pizarra entre todos.',
    explicacion:
      'La gestión de riesgos es conocer los peligros y prepararse. En la comunidad hay lugares seguros (canchas abiertas, colinas lejos del río) y zonas de riesgo (orillas de ríos, laderas que se deslizan, cables caídos). Las señales verdes de evacuación muestran el camino.',
    ejercicios: [
      'Marcar zonas seguras y de riesgo en el croquis (8 min).',
      'Reconocer señales de evacuación (6 min).',
      'Trazar la ruta de la escuela al punto seguro (6 min).',
    ],
    juego:
      '«Sigue la flecha»: en el patio se pegan flechas verdes y los grupos siguen la ruta de evacuación.',
    evaluacion: {
      hacer1: { que: 'Identifica zonas seguras y de riesgo', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Traza una ruta de evacuación', medicion: 'cotejo' },
      ser: { que: 'Respeta las señales de seguridad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Lugares seguros',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Clasifica.'],
          columnas: ['Lugar', 'Seguro o de riesgo'],
          filas: [
            ['Orilla del río', ''],
            ['Cancha abierta', ''],
            ['Ladera suelta', ''],
            ['Punto de encuentro', ''],
          ],
        },
      ],
      bitacora: 'El lugar seguro más cerca de mi casa: ________',
    },
    clave: ['riesgo · seguro · riesgo · seguro'],
  },
  {
    id: 'cn3-medicinales',
    tema: /plantas medicinales/i,
    titulo: 'Las plantas medicinales de nuestra región',
    reto: '¿Qué planta te dan para la tos?',
    calentamiento: 'Traer o mostrar plantas medicinales y olerlas.',
    explicacion:
      'Las plantas medicinales ayudan a prevenir y aliviar malestares: manzanilla (digestión), eucalipto (tos), muña (gases), wira wira (resfrío), coca (mal de altura), matico (heridas). Los kallawayas son médicos tradicionales reconocidos por la UNESCO. Siempre las prepara un adulto y no reemplazan al médico si estamos graves.',
    ejercicios: [
      'Reconocer plantas por su forma y olor (7 min).',
      'Unir planta y uso (6 min).',
      'Hacer un herbario con hojas secas (7 min).',
    ],
    juego:
      '«Farmacia natural»: los grupos «recetan» una planta para cada malestar que dice el maestro.',
    evaluacion: {
      hacer1: { que: 'Reconoce plantas medicinales', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Relaciona planta y uso', medicion: 'conteo', meta: 4 },
      ser: { que: 'Valora los saberes de su familia', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Plantas que curan',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe para qué sirve.'],
          columnas: ['Planta', 'Uso'],
          filas: [
            ['Manzanilla', ''],
            ['Eucalipto', ''],
            ['Wira wira', ''],
            ['Matico', ''],
          ],
        },
      ],
      bitacora: 'Una planta medicinal de mi casa: ________',
    },
    clave: ['digestión · tos · resfrío · heridas'],
  },
]

const N4 = [
  {
    id: 'cn4-adaptacion',
    tema: /adaptaci[oó]n/i,
    titulo: 'Adaptación de animales y plantas',
    reto: '¿Por qué la vicuña tiene tanto pelo y el cactus tiene espinas?',
    calentamiento:
      'Mostrar fotos de la vicuña, el jochi y el cactus y predecir dónde vive cada uno.',
    explicacion:
      'Los seres vivos tienen características que les ayudan a vivir en su ecosistema: eso es adaptación. La vicuña tiene lana densa para el frío del altiplano; el cactus guarda agua en su tallo y tiene espinas en vez de hojas para no perderla; los animales del oriente tienen colores para esconderse en el monte.',
    ejercicios: [
      'Relacionar cada animal con su ecosistema (6 min).',
      'Explicar qué parte del cuerpo le ayuda a sobrevivir (7 min).',
      'Comparar una planta del altiplano y una del oriente (7 min).',
    ],
    juego:
      '«¿Dónde vivo?»: el maestro describe una adaptación y los grupos corren (caminando) al cartel altiplano, valle u oriente.',
    evaluacion: {
      hacer1: { que: 'Relaciona la adaptación con el ecosistema', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Explica cómo una adaptación ayuda a sobrevivir', medicion: 'niveles' },
      ser: { que: 'Respeta a los seres vivos de su entorno', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Adaptados para vivir',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe dónde vive y qué le ayuda a vivir allí.'],
          columnas: ['Ser vivo', 'Ecosistema', 'Adaptación'],
          filas: [
            ['Vicuña', '', ''],
            ['Cactus', '', ''],
            ['Bufeo', '', ''],
            ['Llama', '', ''],
          ],
        },
      ],
      bitacora: 'Un animal de mi región y su adaptación: ________',
    },
    clave: [
      'altiplano, lana densa · zonas secas, guarda agua y tiene espinas · ríos del oriente, nada y respira por un orificio · altiplano, lana y patas acolchadas',
    ],
  },
  {
    id: 'cn4-nutricion',
    tema: /alimentos naturales|nutrici[oó]n/i,
    titulo: 'La nutrición y los alimentos',
    reto: '¿Es lo mismo una manzana que un jugo de caja?',
    calentamiento: 'Clasificar rápido alimentos de la merienda en «de la tierra» o «de fábrica».',
    explicacion:
      'Los alimentos naturales vienen directo de la naturaleza (papa, quinua, fruta). Los procesados se transforman en una fábrica y suelen tener más azúcar, sal y conservantes. Los transgénicos tienen genes cambiados en laboratorio. Para estar sanos conviene comer más naturales, lavar bien los alimentos y guardarlos tapados.',
    ejercicios: [
      'Clasificar diez alimentos en naturales, procesados o transgénicos (7 min).',
      'Leer la etiqueta de un producto y encontrar el azúcar (7 min).',
      'Proponer tres reglas de higiene para preparar alimentos (6 min).',
    ],
    juego:
      '«La tiendita sana»: cada grupo arma una merienda con tarjetas y explica por qué es saludable.',
    evaluacion: {
      hacer1: { que: 'Clasifica alimentos por su origen', medicion: 'conteo', meta: 8 },
      hacer2: { que: 'Propone hábitos de higiene con los alimentos', medicion: 'niveles' },
      ser: { que: 'Comparte su merienda y cuida la limpieza', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Lo que como',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe natural o procesado.'],
          columnas: ['Alimento', 'Tipo'],
          filas: [
            ['Quinua', ''],
            ['Galletas', ''],
            ['Naranja', ''],
            ['Refresco', ''],
            ['Huevo', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe dos reglas para manipular alimentos.'],
          rotulos: ['1.', '2.'],
        },
      ],
      bitacora: 'Un alimento natural de mi comunidad: ________',
    },
    clave: [
      'natural · procesado · natural · procesado · natural',
      'Por ejemplo: lavarse las manos · tapar los alimentos',
    ],
  },
  {
    id: 'cn4-vertebrados',
    tema: /vertebrados/i,
    titulo: 'Animales vertebrados e invertebrados',
    reto: '¿Qué tiene un perro que no tiene un gusano?',
    calentamiento: 'Tocarse la espalda y sentir la columna: ¿todos los animales la tienen?',
    explicacion:
      'Los vertebrados tienen columna vertebral y esqueleto interno: peces, anfibios, reptiles, aves y mamíferos. Los invertebrados no tienen columna: insectos, arañas, gusanos, caracoles. Muchos invertebrados tienen caparazón o exoesqueleto para protegerse.',
    ejercicios: [
      'Clasificar doce animales en vertebrados e invertebrados (7 min).',
      'Ordenar los vertebrados en sus cinco grupos (7 min).',
      'Observar un insecto en el patio y contar sus patas (6 min).',
    ],
    juego:
      '«El zoológico»: cada niño imita un animal y el curso dice si es vertebrado o invertebrado.',
    evaluacion: {
      hacer1: {
        que: 'Clasifica animales vertebrados e invertebrados',
        medicion: 'conteo',
        meta: 10,
      },
      hacer2: { que: 'Ubica vertebrados en sus cinco grupos', medicion: 'conteo', meta: 5 },
      ser: { que: 'Observa a los animales sin dañarlos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Con o sin columna',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe vertebrado o invertebrado y su grupo.'],
          columnas: ['Animal', 'Tipo', 'Grupo'],
          filas: [
            ['Cóndor', '', ''],
            ['Hormiga', '', ''],
            ['Sapo', '', ''],
            ['Caracol', '', ''],
            ['Yacaré', '', ''],
          ],
        },
      ],
      bitacora: 'Un invertebrado que vi en mi casa: ________',
    },
    clave: [
      'vertebrado, ave · invertebrado, insecto · vertebrado, anfibio · invertebrado, molusco · vertebrado, reptil',
    ],
  },
  {
    id: 'cn4-bosques',
    tema: /bosques?(, origen| de bolivia)/i,
    titulo: 'Los bosques de Bolivia',
    reto: '¿Cuántos tipos de bosque hay en Bolivia?',
    calentamiento: 'Nombrar productos que vienen del bosque: castaña, madera, miel, frutas.',
    explicacion:
      'Bolivia tiene bosques amazónicos (húmedos, en Pando y Beni), chiquitanos (secos, en Santa Cruz), yungas (de montaña, húmedos) y chaqueños (secos). Los bosques producen oxígeno, guardan agua, son hogar de animales y dan alimentos y medicinas a las comunidades.',
    ejercicios: [
      'Ubicar en el mapa de Bolivia los tipos de bosque (7 min).',
      'Unir cada bosque con su característica (6 min).',
      'Escribir tres beneficios del bosque (7 min).',
    ],
    juego:
      '«El bosque vivo»: cada niño es un árbol, un animal o el agua; si se quita uno, explicar qué pasa con los demás.',
    evaluacion: {
      hacer1: { que: 'Reconoce los tipos de bosque de Bolivia', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Explica la importancia de los bosques', medicion: 'niveles' },
      ser: { que: 'Valora los bosques como hogar de la vida', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Nuestros bosques',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Bosque', 'Dónde está', 'Cómo es'],
          filas: [
            ['Amazónico', '', ''],
            ['Chiquitano', '', ''],
            ['Yungas', '', ''],
            ['Chaqueño', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe dos beneficios del bosque.'],
          rotulos: ['1.', '2.'],
        },
      ],
      bitacora: 'Un producto del bosque que usamos en casa: ________',
    },
    clave: [
      'Pando y Beni, húmedo · Santa Cruz, seco · La Paz y Cochabamba, montaña húmeda · Chaco, seco',
      'Por ejemplo: oxígeno · agua · alimento',
    ],
  },
  {
    id: 'cn4-reforestacion',
    tema: /reforestaci[oó]n/i,
    titulo: 'El cuidado de los bosques y la reforestación',
    reto: '¿Cuánto tarda en crecer un árbol?',
    calentamiento: 'Mostrar una semilla y un plantín y preguntar qué necesita para crecer.',
    explicacion:
      'Los incendios, el chaqueo y la tala sin control destruyen los bosques. Reforestar es plantar árboles donde se perdieron, mejor si son nativos (molle, tajibo, kewiña). Un plantín necesita tierra buena, agua, sol y cuidado los primeros años.',
    ejercicios: [
      'Leer una noticia sobre incendios y encontrar sus causas (7 min).',
      'Ordenar los pasos para plantar un árbol (6 min).',
      'Hacer un plan de cuidado de una planta del curso (7 min).',
    ],
    juego:
      '«Guardianes del bosque»: el maestro dice una acción y el curso decide si cuida o daña el bosque.',
    evaluacion: {
      hacer1: { que: 'Reconoce causas de la pérdida de bosques', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Planifica el cuidado de un plantín', medicion: 'niveles' },
      ser: { que: 'Se compromete a cuidar las plantas', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Plantamos vida',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Ordena los pasos para plantar un árbol (escribe 1 a 4).'],
          rotulos: [
            '___ Regar el plantín',
            '___ Cavar un hoyo',
            '___ Poner el plantín y tapar con tierra',
            '___ Elegir un lugar con sol',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe dos causas de la pérdida de bosques.'],
          rotulos: ['1.', '2.'],
        },
      ],
      bitacora: 'El árbol nativo que me gustaría plantar: ________',
    },
    clave: ['4 · 2 · 3 · 1', 'Por ejemplo: incendios · tala sin control'],
  },
  {
    id: 'cn4-cambio-climatico',
    tema: /calentamiento global|cambio clim/i,
    titulo: 'El calentamiento global',
    reto: '¿Por qué los nevados de Bolivia están perdiendo su nieve?',
    calentamiento: 'Comparar dos fotos del Chacaltaya: antes y ahora.',
    explicacion:
      'El calentamiento global es el aumento de la temperatura de la Tierra por gases que atrapan el calor, como el humo de autos, fábricas e incendios. Provoca sequías, granizadas fuertes y deshielo de glaciares. La resiliencia es prepararnos y adaptarnos: cuidar el agua, plantar árboles, usar menos plástico.',
    ejercicios: [
      'Explicar el efecto invernadero con un frasco tapado al sol (8 min).',
      'Encontrar efectos del cambio climático en Bolivia (6 min).',
      'Proponer tres acciones del curso (6 min).',
    ],
    juego:
      '«Termómetro humano»: el curso sube los brazos cuando la acción calienta el planeta y los baja cuando lo enfría.',
    evaluacion: {
      hacer1: { que: 'Explica qué es el calentamiento global', medicion: 'niveles' },
      hacer2: { que: 'Propone acciones de resiliencia', medicion: 'conteo', meta: 3 },
      ser: { que: 'Cuida la energía y el agua en la escuela', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi planeta se calienta',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V o F.'],
          frases: [
            'El humo de los autos calienta el planeta.',
            'Los glaciares crecen cada año.',
            'Plantar árboles ayuda.',
            'Quemar basura no hace daño.',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tres cosas que puedes hacer.'],
          rotulos: ['1.', '2.', '3.'],
        },
      ],
      bitacora: 'Una acción que haré en casa: ________',
    },
    clave: ['V · F · V · F', 'Por ejemplo: apagar luces · no quemar basura · plantar'],
  },
  {
    id: 'cn4-estados-materia',
    tema: /cambios de estado/i,
    titulo: 'Cambios de estado de la materia',
    reto: '¿A dónde se va el agua de la ropa mojada cuando se seca?',
    calentamiento: 'Observar un cubo de hielo en la mano y predecir qué pasará.',
    explicacion:
      'La materia está en estado sólido, líquido o gaseoso. Con calor: fusión (sólido a líquido, el hielo se derrite) y evaporación (líquido a gas, el agua hierve). Con frío: condensación (gas a líquido, el vapor en la tapa) y solidificación (líquido a sólido, el agua se congela).',
    ejercicios: [
      'Observar hielo derritiéndose y anotar el tiempo (7 min).',
      'Ver el vapor condensarse en una tapa fría (6 min).',
      'Completar el esquema de los cuatro cambios (7 min).',
    ],
    juego:
      '«Moléculas»: juntos y quietos son sólido, moviéndose cerca son líquido, separados por el aula son gas (caminando).',
    evaluacion: {
      hacer1: { que: 'Identifica los cuatro cambios de estado', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Explica qué los provoca: calor o frío', medicion: 'niveles' },
      ser: { que: 'Trabaja con cuidado con el calor', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Sólido, líquido y gas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe el nombre del cambio.'],
          columnas: ['Lo que pasa', 'Cambio'],
          filas: [
            ['El hielo se derrite', ''],
            ['El agua hierve', ''],
            ['El vapor moja la tapa', ''],
            ['El agua se congela', ''],
          ],
        },
      ],
      bitacora: 'Un cambio de estado que vi en la cocina: ________',
    },
    clave: ['fusión · evaporación · condensación · solidificación'],
  },
  {
    id: 'cn4-clasificacion',
    tema: /clasificaci[oó]n de plantas y animales/i,
    titulo: 'Clasificamos plantas y animales',
    reto: '¿Cómo ordenarías todos los seres vivos del patio?',
    calentamiento:
      'Agrupar las mochilas del curso por color, luego por tamaño: hay muchas formas de clasificar.',
    explicacion:
      'Clasificar es agrupar según un criterio: animales por lo que comen (herbívoros, carnívoros, omnívoros), por su cubierta (pelos, plumas, escamas); plantas por su tallo (árbol, arbusto, hierba) o si tienen flor. Primero se elige el criterio y después se agrupa.',
    ejercicios: [
      'Clasificar animales por su alimentación (7 min).',
      'Clasificar plantas por su tallo (6 min).',
      'Inventar un criterio y clasificar con él (7 min).',
    ],
    juego:
      '«El criterio secreto»: el maestro agrupa niños por algo que no dice y el curso adivina el criterio.',
    evaluacion: {
      hacer1: { que: 'Clasifica según un criterio dado', medicion: 'conteo', meta: 8 },
      hacer2: { que: 'Explica el criterio que usó', medicion: 'niveles' },
      ser: { que: 'Escucha y respeta las ideas del grupo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Agrupamos seres vivos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe qué come y qué tiene en el cuerpo.'],
          columnas: ['Animal', 'Alimentación', 'Cubierta'],
          filas: [
            ['Jaguar', '', ''],
            ['Llama', '', ''],
            ['Gallina', '', ''],
            ['Surubí', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe árbol, arbusto o hierba.'],
          rotulos: ['Molle:', 'Romero:', 'Pasto:'],
        },
      ],
      bitacora: 'Mi criterio para clasificar: ________',
    },
    clave: [
      'carnívoro, pelos · herbívoro, pelos · omnívoro, plumas · carnívoro, escamas',
      'árbol · arbusto · hierba',
    ],
  },
  {
    id: 'cn4-residuos',
    tema: /residuos/i,
    titulo: 'Clasificamos los residuos',
    reto: '¿A dónde va la basura cuando sale de tu casa?',
    calentamiento: 'Vaciar (con guantes) una bolsa de residuos limpios y separarlos en el piso.',
    explicacion:
      'Separar residuos ayuda a reciclar. Contenedores por color: verde para orgánicos (cáscaras), azul para papel y cartón, amarillo para plásticos y latas, gris o negro para lo que no se recicla. Los orgánicos sirven para hacer abono.',
    ejercicios: [
      'Clasificar residuos en los contenedores por color (7 min).',
      'Calcular cuántos residuos produce el curso en un día (6 min).',
      'Diseñar un cartel para los basureros de la escuela (7 min).',
    ],
    juego:
      '«Encesta en el color»: lanzar pelotas de papel con dibujos de residuos al contenedor correcto.',
    evaluacion: {
      hacer1: { que: 'Separa residuos según el color del contenedor', medicion: 'conteo', meta: 8 },
      hacer2: { que: 'Propone una acción de reciclaje', medicion: 'niveles' },
      ser: { que: 'Bota la basura en su lugar', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Cada cosa en su contenedor',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe el color del contenedor.'],
          columnas: ['Residuo', 'Color'],
          filas: [
            ['Cáscara de plátano', ''],
            ['Botella plástica', ''],
            ['Periódico', ''],
            ['Lata', ''],
            ['Pañal', ''],
          ],
        },
      ],
      bitacora: 'En mi casa separamos: ________',
    },
    clave: ['verde · amarillo · azul · amarillo · gris o negro'],
  },
  {
    id: 'cn4-cuidado-cuerpo',
    tema: /violencia|pedir y brindar ayuda|autocuidado/i,
    titulo: 'Cuidamos nuestro cuerpo y pedimos ayuda',
    reto: '¿A quién le contarías si algo te hace sentir mal?',
    calentamiento:
      '«Semáforo del cuerpo»: verde para un abrazo que me gusta, rojo para algo que me incomoda.',
    explicacion:
      'Nuestro cuerpo es nuestro y merece respeto. Hay partes privadas que nadie debe tocar ni mirar. Si algo nos incomoda decimos «¡No!», nos alejamos y lo contamos a un adulto de confianza. Autocuidado es comer bien, dormir, asearse y pedir ayuda; cuidar al otro es no golpear, no burlarse y avisar si alguien está en peligro.',
    ejercicios: [
      'Distinguir situaciones seguras e inseguras (7 min).',
      'Hacer la «mano de confianza»: cinco adultos a quienes acudir (6 min).',
      'Escribir cómo cuida su cuerpo cada día (7 min).',
    ],
    juego:
      '«Digo no»: en parejas, practicar decir no con voz firme ante una situación que propone el maestro.',
    evaluacion: {
      hacer1: { que: 'Reconoce situaciones de riesgo', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Nombra a quién pedir ayuda', medicion: 'conteo', meta: 3 },
      ser: { que: 'Trata a los demás con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi cuerpo, mi cuidado',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V o F.'],
          frases: [
            'Puedo decir no si algo me incomoda.',
            'Los secretos que me hacen sentir mal se guardan.',
            'Puedo contar a un adulto de confianza.',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tu mano de confianza.'],
          rotulos: ['1.', '2.', '3.', '4.', '5.'],
        },
      ],
      bitacora: 'Una forma en que cuido mi cuerpo: ________',
    },
    clave: ['V · F · V', 'Adultos de confianza: familia, maestro, Defensoría de la Niñez, etc.'],
  },
  {
    id: 'cn4-sistema-nervioso',
    tema: /sistema nervioso|alcohol/i,
    titulo: 'El sistema nervioso',
    reto: '¿Cómo sabe tu mano que algo quema antes de que lo pienses?',
    calentamiento: 'Prueba de reflejos: atrapar una regla que el compañero suelta sin aviso.',
    explicacion:
      'El sistema nervioso controla todo el cuerpo. Tiene el encéfalo (cerebro, cerebelo y bulbo), la médula espinal y los nervios, que llevan mensajes como cables. El alcohol, el tabaco y otras drogas dañan las neuronas: hacen lentos los reflejos y afectan la memoria. Dormir bien y comer sano lo cuidan.',
    ejercicios: [
      'Medir la reacción con la regla y anotar los centímetros (7 min).',
      'Ubicar las partes en un esquema (6 min).',
      'Explicar cómo daña el alcohol al sistema nervioso (7 min).',
    ],
    juego:
      '«El mensaje nervioso»: en fila, un apretón de mano pasa de niño a niño como el impulso por los nervios.',
    evaluacion: {
      hacer1: { que: 'Nombra las partes del sistema nervioso', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Explica los daños del alcohol y las drogas', medicion: 'niveles' },
      ser: { que: 'Elige hábitos sanos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi centro de mando',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe la función.'],
          columnas: ['Parte', 'Qué hace'],
          filas: [
            ['Cerebro', ''],
            ['Médula espinal', ''],
            ['Nervios', ''],
          ],
        },
        {
          tipo: 'tabla',
          instrucciones: ['Anota tu prueba de la regla.'],
          columnas: ['Intento', 'Centímetros'],
          filas: [
            ['1', ''],
            ['2', ''],
            ['3', ''],
          ],
        },
      ],
      bitacora: 'Un hábito que cuida mi sistema nervioso: ________',
    },
    clave: [
      'piensa y ordena · lleva mensajes al cerebro y reflejos · llevan los mensajes por el cuerpo',
      'Mediciones propias; menos centímetros = reacción más rápida.',
    ],
  },
  {
    id: 'cn4-sol',
    tema: /^el sol/i,
    titulo: 'El Sol: luz, calor y vida',
    reto: '¿Qué pasaría si el Sol se apagara un día?',
    calentamiento: 'Tocar una superficie al sol y otra a la sombra y comparar.',
    explicacion:
      'El Sol es una estrella. Nos da luz y calor, hace crecer las plantas (que nos alimentan), mueve el ciclo del agua y su energía se usa en paneles solares. Hay que protegerse de sus rayos: gorra, agua y no mirarlo directamente.',
    ejercicios: [
      'Medir la temperatura al sol y a la sombra (7 min).',
      'Explicar por qué las plantas necesitan sol (6 min).',
      'Hacer una lista de usos de la energía solar (7 min).',
    ],
    juego:
      '«El reloj de sol»: marcar con tiza la sombra de un palo al inicio y al final de la clase.',
    evaluacion: {
      hacer1: { que: 'Explica tres beneficios del Sol', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Registra observaciones de luz y sombra', medicion: 'niveles' },
      ser: { que: 'Se protege del sol y cuida a los demás', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Gracias al Sol',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Anota lo que sentiste.'],
          columnas: ['Lugar', 'Frío, tibio o caliente'],
          filas: [
            ['Al sol', ''],
            ['A la sombra', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tres cosas que nos da el Sol.'],
          rotulos: ['1.', '2.', '3.'],
        },
      ],
      bitacora: 'Cómo me protejo del sol: ________',
    },
    clave: ['caliente o tibio · frío o fresco', 'luz · calor · energía para las plantas'],
  },
  {
    id: 'cn4-agua-segura',
    tema: /agua segura/i,
    titulo: 'El agua segura',
    reto: '¿Toda el agua transparente se puede tomar?',
    calentamiento: 'Mirar con lupa una gota de agua de charco y una de agua hervida.',
    explicacion:
      'El agua segura no tiene microbios ni suciedad: no causa diarrea ni enfermedades. Se logra hirviéndola (que hierva unos minutos), filtrándola, clorándola o con el método SODIS (botella transparente 6 horas al sol). Se guarda en recipientes limpios y tapados.',
    ejercicios: [
      'Armar un filtro con arena, piedras y algodón (8 min).',
      'Ordenar los pasos para hervir agua (6 min).',
      'Comparar formas de purificar el agua (6 min).',
    ],
    juego:
      '«Agua segura o no»: el maestro describe un agua y el curso levanta la tarjeta verde o roja.',
    evaluacion: {
      hacer1: { que: 'Nombra formas de purificar el agua', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Arma y explica un filtro sencillo', medicion: 'niveles' },
      ser: { que: 'No desperdicia el agua', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Agua para tomar',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V o F.'],
          frases: [
            'El agua transparente siempre es segura.',
            'Hervir el agua mata microbios.',
            'El método SODIS usa el sol.',
            'El agua se guarda destapada.',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe dos formas de tener agua segura.'],
          rotulos: ['1.', '2.'],
        },
      ],
      bitacora: 'En mi casa tomamos el agua: ________',
    },
    clave: ['F · V · V · F', 'Por ejemplo: hervirla · clorarla · SODIS'],
  },
  {
    id: 'cn4-saneamiento',
    tema: /saneamiento/i,
    titulo: 'El saneamiento básico',
    reto: '¿Qué tiene que ver el baño con la salud?',
    calentamiento: 'Lavarse las manos con agua y jabón cantando hasta 20.',
    explicacion:
      'El saneamiento básico es tener agua segura, baños o letrinas, manejo de la basura y lavado de manos. Sin él se propagan enfermedades como la diarrea y los parásitos. Cuidar el agua es no botar basura a ríos y acequias y cerrar el grifo.',
    ejercicios: [
      'Ordenar los pasos del lavado de manos (6 min).',
      'Encontrar riesgos en un dibujo de una casa (7 min).',
      'Proponer reglas de saneamiento para la escuela (7 min).',
    ],
    juego: '«Detectives de la higiene»: los grupos recorren el aula y anotan qué se puede mejorar.',
    evaluacion: {
      hacer1: { que: 'Explica qué es el saneamiento básico', medicion: 'niveles' },
      hacer2: { que: 'Propone reglas de higiene', medicion: 'conteo', meta: 3 },
      ser: { que: 'Mantiene limpio el baño y el aula', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Salud y limpieza',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe los pasos para lavarse las manos.'],
          rotulos: ['1.', '2.', '3.', '4.'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe dos reglas para el baño de la escuela.'],
          rotulos: ['1.', '2.'],
        },
      ],
      bitacora: 'Un riesgo que encontré en mi barrio: ________',
    },
    clave: [
      'mojar · enjabonar · frotar 20 segundos · enjuagar y secar',
      'Por ejemplo: jalar la cadena · tirar el papel al basurero',
    ],
  },
  {
    id: 'cn4-amenazas',
    tema: /amenazas|fen[oó]menos naturales, antr/i,
    titulo: 'Fenómenos y el mapa de amenazas',
    reto: '¿Qué peligros hay en tu barrio cuando llueve mucho?',
    calentamiento: 'Nombrar fenómenos que conocen: granizo, helada, inundación, incendio.',
    explicacion:
      'Los fenómenos pueden ser naturales (sismos, sequías, granizadas), antrópicos (los causa el ser humano: incendios, contaminación) o sociales (conflictos, bloqueos). Un mapa de amenazas muestra dónde pueden pasar en nuestra comunidad, para prevenir y saber a dónde ir.',
    ejercicios: [
      'Clasificar fenómenos en naturales, antrópicos y sociales (7 min).',
      'Marcar en un croquis del barrio los lugares de riesgo (8 min).',
      'Proponer una acción de prevención (5 min).',
    ],
    juego: '«¿Natural o humano?»: el maestro lee fenómenos y el curso se mueve al cartel correcto.',
    evaluacion: {
      hacer1: { que: 'Clasifica los fenómenos', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Ubica amenazas en un croquis', medicion: 'niveles' },
      ser: { que: 'Participa en la prevención con responsabilidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mapa de mi barrio',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe natural, antrópico o social.'],
          columnas: ['Fenómeno', 'Tipo'],
          filas: [
            ['Granizada', ''],
            ['Incendio por chaqueo', ''],
            ['Sismo', ''],
            ['Bloqueo', ''],
          ],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja tu barrio y marca un lugar de riesgo.'],
          cuadros: ['Mi croquis'],
        },
      ],
      bitacora: 'El lugar seguro de mi barrio es: ________',
    },
    clave: ['natural · antrópico · natural · social', 'Croquis con al menos un riesgo marcado.'],
  },
  {
    id: 'cn4-energia-formas',
    tema: /sonora|lum[ií]nica/i,
    titulo: 'Energía del agua, del sonido y de la luz',
    reto: '¿Cómo se puede encender un foco con agua?',
    calentamiento: 'Hacer vibrar una regla en la mesa y escuchar el sonido.',
    explicacion:
      'La energía hace que las cosas cambien o se muevan. La hidráulica viene del agua en movimiento y mueve turbinas. La sonora viaja por vibraciones (la regla, la voz). La lumínica es la luz: viaja en línea recta y nos permite ver.',
    ejercicios: [
      'Hacer vibrar una regla y cambiar el sonido (6 min).',
      'Comprobar con una linterna que la luz va en línea recta (7 min).',
      'Clasificar ejemplos según la energía (7 min).',
    ],
    juego: '«El teléfono de vasos»: con dos vasos y un hilo tenso enviar un mensaje.',
    evaluacion: {
      hacer1: {
        que: 'Identifica energía hidráulica, sonora y lumínica',
        medicion: 'conteo',
        meta: 6,
      },
      hacer2: { que: 'Explica un experimento', medicion: 'niveles' },
      ser: { que: 'Usa los materiales con cuidado', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Energías a mi alrededor',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe hidráulica, sonora o lumínica.'],
          columnas: ['Ejemplo', 'Energía'],
          filas: [
            ['Una cascada mueve una rueda', ''],
            ['Una guitarra', ''],
            ['Una linterna', ''],
            ['Un tambor', ''],
          ],
        },
      ],
      bitacora: 'La energía que más uso en casa: ________',
    },
    clave: ['hidráulica · sonora · lumínica · sonora'],
  },
  {
    id: 'cn4-energia-hidraulica',
    tema: /la energ[ií]a hidr[aá]ulica|hidroel[eé]ctricas/i,
    titulo: 'La energía hidráulica en Bolivia',
    reto: '¿De dónde viene la luz de tu casa?',
    calentamiento: 'Soplar un molinete de papel y luego echarle agua: ¿qué lo hace girar más?',
    explicacion:
      'La energía hidráulica usa la fuerza del agua que cae o corre. En una hidroeléctrica el agua de una represa mueve turbinas que producen electricidad. En Bolivia hay hidroeléctricas como Corani y San José, en Cochabamba. Es una energía limpia, pero hay que cuidar los ríos y el agua.',
    ejercicios: [
      'Construir un molinete y hacerlo girar con agua (8 min).',
      'Ordenar cómo se produce electricidad en una hidroeléctrica (6 min).',
      'Escribir ventajas y cuidados de esta energía (6 min).',
    ],
    juego:
      '«La turbina»: en ronda, el curso gira como turbina cuando el maestro «abre la represa».',
    evaluacion: {
      hacer1: { que: 'Explica cómo funciona una hidroeléctrica', medicion: 'niveles' },
      hacer2: { que: 'Nombra ventajas y cuidados', medicion: 'conteo', meta: 2 },
      ser: { que: 'Cuida el agua de su comunidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Agua que da luz',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Ordena (1 a 4) cómo se produce la electricidad.'],
          rotulos: [
            '___ La electricidad llega a las casas',
            '___ El agua se junta en la represa',
            '___ El agua cae y mueve la turbina',
            '___ El generador produce electricidad',
          ],
        },
        { tipo: 'lineas', instrucciones: ['Escribe una ventaja.'], rotulos: ['Ventaja:'] },
      ],
      bitacora: 'Una hidroeléctrica de Bolivia: ________',
    },
    clave: ['4 · 1 · 2 · 3', 'Por ejemplo: es limpia, no produce humo'],
  },
  {
    id: 'cn4-energia-termica',
    tema: /t[eé]rmica|e[oó]lica/i,
    titulo: 'Energía térmica, solar y eólica',
    reto: '¿Puede el viento mover una máquina?',
    calentamiento: 'Soplar un molinete y sentir el calor de las manos frotadas.',
    explicacion:
      'La energía térmica es calor (la cocina, el fuego). La solar viene del Sol y se capta con paneles. La eólica viene del viento y se capta con molinos o aerogeneradores, como en Qollpana (Cochabamba). Solar y eólica son renovables: no se acaban.',
    ejercicios: [
      'Frotar las manos y explicar el calor (5 min).',
      'Hacer funcionar un molinete con el viento (8 min).',
      'Clasificar energías en renovables y no renovables (7 min).',
    ],
    juego:
      '«Viento, sol o fuego»: el maestro describe una máquina y el curso dice qué energía usa.',
    evaluacion: {
      hacer1: { que: 'Distingue energía térmica, solar y eólica', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Explica por qué son renovables', medicion: 'niveles' },
      ser: { que: 'Ahorra energía', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Energías limpias',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe la energía.'],
          columnas: ['Ejemplo', 'Energía'],
          filas: [
            ['Panel en el techo', ''],
            ['Molino de viento', ''],
            ['Estufa a leña', ''],
            ['Terma solar', ''],
          ],
        },
      ],
      bitacora: 'Una energía renovable que hay en mi región: ________',
    },
    clave: ['solar · eólica · térmica · solar'],
  },
  {
    id: 'cn4-uso-energia',
    tema: /uso responsable de la energ/i,
    titulo: 'Uso responsable de la energía',
    reto: '¿Cuántas luces quedan prendidas sin que nadie las use?',
    calentamiento: 'Contar los aparatos eléctricos del aula.',
    explicacion:
      'Ahorrar energía es usar sólo la que necesitamos: apagar luces y desenchufar cargadores, aprovechar la luz del día, cerrar la heladera rápido, usar focos ahorradores. Así se gasta menos dinero y se contamina menos.',
    ejercicios: [
      'Hacer una lista de aparatos de la casa (6 min).',
      'Encontrar los gastos de energía innecesarios en un dibujo (7 min).',
      'Escribir un compromiso de ahorro (7 min).',
    ],
    juego: '«Patrulla de la energía»: los grupos revisan la escuela y anotan dónde se desperdicia.',
    evaluacion: {
      hacer1: { que: 'Detecta desperdicios de energía', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Propone acciones de ahorro', medicion: 'conteo', meta: 3 },
      ser: { que: 'Apaga lo que no usa', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Ahorro energía',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V o F.'],
          frases: [
            'Dejar el cargador enchufado gasta energía.',
            'Es mejor estudiar con luz del día.',
            'La tele prendida sin mirarla no gasta.',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tres compromisos de ahorro.'],
          rotulos: ['1.', '2.', '3.'],
        },
      ],
      bitacora: 'Mi compromiso para esta semana: ________',
    },
    clave: ['V · V · F', 'Por ejemplo: apagar luces · desenchufar · abrir cortinas'],
  },
  {
    id: 'cn4-madre-tierra',
    tema: /componentes de la madre tierra/i,
    titulo: 'Los componentes de la Madre Tierra',
    reto: '¿Podríamos vivir sin el aire, el agua o el suelo?',
    calentamiento: 'Respirar hondo, tocar la tierra del macetero y mirar el sol por la ventana.',
    explicacion:
      'La Madre Tierra tiene componentes que se relacionan: el sol (luz y calor), el agua (vida), el aire (respiración) y el suelo (alimento de las plantas). Si uno se daña, todo se desequilibra. Para mantenerlos: no contaminar, ahorrar agua, cuidar el suelo y plantar.',
    ejercicios: [
      'Relacionar cada componente con lo que da (6 min).',
      'Explicar qué pasa si falta uno (7 min).',
      'Proponer acciones de cuidado para el departamento (7 min).',
    ],
    juego:
      '«La red de la vida»: con una lana, cada niño es un componente; al soltar uno, se ve cómo se afloja la red.',
    evaluacion: {
      hacer1: { que: 'Explica la relación entre los componentes', medicion: 'niveles' },
      hacer2: { que: 'Propone acciones de cuidado', medicion: 'conteo', meta: 3 },
      ser: { que: 'Cuida la Madre Tierra', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Todo está unido',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe qué nos da y cómo lo cuidamos.'],
          columnas: ['Componente', 'Nos da', 'Lo cuido'],
          filas: [
            ['Sol', '', ''],
            ['Agua', '', ''],
            ['Aire', '', ''],
            ['Suelo', '', ''],
          ],
        },
      ],
      bitacora: 'Cómo cuido la Madre Tierra en casa: ________',
    },
    clave: [
      'luz y calor, me protejo · vida, no desperdicio · respirar, no quemo · alimentos, no boto basura',
    ],
  },
  {
    id: 'cn4-geosfera',
    tema: /ge[oó]sfera|fen[oó]menos internos/i,
    titulo: 'La geósfera y sus capas',
    reto: '¿Qué hay debajo del suelo que pisamos?',
    calentamiento:
      'Cortar un durazno por la mitad: cáscara, pulpa y carozo, como las capas de la Tierra.',
    explicacion:
      'La geósfera es la parte sólida de la Tierra. Tiene tres capas: corteza (donde vivimos), manto (roca caliente) y núcleo (el centro, muy caliente). Los fenómenos internos vienen de adentro (sismos, volcanes); los externos los causan el agua, el viento y los seres vivos (erosión, deslizamientos).',
    ejercicios: [
      'Dibujar y nombrar las capas (7 min).',
      'Clasificar fenómenos internos y externos (6 min).',
      'Hacer un modelo de la Tierra con plastilina (7 min).',
    ],
    juego:
      '«Capas humanas»: tres rondas, una dentro de otra, que representan núcleo, manto y corteza.',
    evaluacion: {
      hacer1: { que: 'Nombra las capas de la geósfera', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Distingue fenómenos internos y externos', medicion: 'conteo', meta: 4 },
      ser: { que: 'Comparte los materiales del grupo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Debajo de mis pies',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe cómo es cada capa.'],
          columnas: ['Capa', 'Cómo es'],
          filas: [
            ['Corteza', ''],
            ['Manto', ''],
            ['Núcleo', ''],
          ],
        },
        {
          tipo: 'tabla',
          instrucciones: ['Escribe interno o externo.'],
          columnas: ['Fenómeno', 'Tipo'],
          filas: [
            ['Sismo', ''],
            ['Erosión por el río', ''],
            ['Volcán', ''],
            ['Deslizamiento por lluvia', ''],
          ],
        },
      ],
      bitacora: 'Un fenómeno que pasó en mi región: ________',
    },
    clave: [
      'delgada, donde vivimos · roca caliente · centro, muy caliente',
      'interno · externo · interno · externo',
    ],
  },
  {
    id: 'cn4-movimientos',
    tema: /rotaci[oó]n y traslaci/i,
    titulo: 'Los movimientos de la Tierra',
    reto: '¿Por qué hay día y noche?',
    calentamiento:
      'Con una linterna (el Sol) y una pelota (la Tierra), observar qué lado se ilumina.',
    explicacion:
      'La Tierra gira sobre sí misma (rotación) en un día: eso produce el día y la noche. Además da vueltas alrededor del Sol (traslación) en un año, unos 365 días; por la inclinación de su eje tenemos las estaciones.',
    ejercicios: [
      'Simular la rotación con la linterna y la pelota (8 min).',
      'Simular la traslación alrededor de una lámpara (6 min).',
      'Completar una tabla de los dos movimientos (6 min).',
    ],
    juego:
      '«Planeta en movimiento»: un niño es el Sol y otro la Tierra, que gira sobre sí y alrededor.',
    evaluacion: {
      hacer1: { que: 'Explica la rotación y sus efectos', medicion: 'niveles' },
      hacer2: { que: 'Explica la traslación y sus efectos', medicion: 'niveles' },
      ser: { que: 'Trabaja en equipo con orden', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La Tierra se mueve',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Movimiento', 'Cuánto tarda', 'Qué produce'],
          filas: [
            ['Rotación', '', ''],
            ['Traslación', '', ''],
          ],
        },
      ],
      bitacora: 'Mi cumpleaños es en la estación de: ________',
    },
    clave: ['un día, el día y la noche · un año, las estaciones'],
  },
  {
    id: 'cn4-enfermedades',
    tema: /enfermedades contagiosas/i,
    titulo: 'Prevención de enfermedades contagiosas',
    reto: '¿Cómo pasa un resfrío de una persona a otra?',
    calentamiento: 'Rociar agua con un atomizador para ver hasta dónde llega un estornudo.',
    explicacion:
      'Las enfermedades contagiosas pasan de una persona a otra por microbios: al toser, estornudar, por las manos sucias o el agua contaminada (gripe, diarrea, sarampión). Se previenen lavando las manos, tosiendo en el codo, vacunándose y no compartiendo vasos. Son normas para cuidarnos todos.',
    ejercicios: [
      'Observar con harina en las manos cómo se pasan los microbios (7 min).',
      'Ordenar las medidas de prevención (6 min).',
      'Hacer un cartel con normas para el aula (7 min).',
    ],
    juego:
      '«Microbio viajero»: un niño tiene «microbios» (tiza) en la mano; ver cuántos se contagian al saludar.',
    evaluacion: {
      hacer1: { que: 'Explica cómo se contagian las enfermedades', medicion: 'niveles' },
      hacer2: { que: 'Nombra medidas de prevención', medicion: 'conteo', meta: 4 },
      ser: { que: 'Cumple las normas de higiene', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Me cuido y te cuido',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V o F.'],
          frases: [
            'Toser en el codo protege a los demás.',
            'Las vacunas previenen enfermedades.',
            'Compartir el vaso no contagia.',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tres normas para el aula.'],
          rotulos: ['1.', '2.', '3.'],
        },
      ],
      bitacora: 'Una vacuna que me pusieron: ________',
    },
    clave: ['V · V · F', 'Por ejemplo: lavarse las manos · toser en el codo · no compartir vasos'],
  },
  {
    id: 'cn4-locomotor',
    tema: /locomotor/i,
    titulo: 'El sistema locomotor',
    reto: '¿Cuántos huesos crees que tienes?',
    calentamiento: 'Doblar y estirar el brazo tocándose el músculo.',
    explicacion:
      'El sistema locomotor nos permite movernos. Lo forman los huesos (esqueleto, 206 en un adulto), las articulaciones (donde se unen, como el codo) y los músculos (que tiran de los huesos). Se cuida con buena postura, ejercicio, calentamiento antes de jugar y alimentos con calcio.',
    ejercicios: [
      'Tocar y nombrar huesos del cuerpo (6 min).',
      'Encontrar articulaciones moviéndose (6 min).',
      'Proponer cuidados antes de la actividad física (8 min).',
    ],
    juego: '«Simón dice anatomía»: «Simón dice toquen el fémur», «muevan el hombro».',
    evaluacion: {
      hacer1: { que: 'Nombra huesos, articulaciones y músculos', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Explica cuidados en la actividad física', medicion: 'niveles' },
      ser: { que: 'Cuida su postura y la de los demás', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Me muevo',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe el nombre.'],
          columnas: ['Parte del cuerpo', 'Hueso'],
          filas: [
            ['Cabeza', ''],
            ['Muslo', ''],
            ['Pecho', ''],
            ['Espalda', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe dos cuidados antes de hacer deporte.'],
          rotulos: ['1.', '2.'],
        },
      ],
      bitacora: 'Un alimento con calcio: ________',
    },
    clave: [
      'cráneo · fémur · costillas o esternón · columna vertebral',
      'Por ejemplo: calentar · tomar agua',
    ],
  },
]

const N5 = [
  {
    id: 'cn5-extincion',
    tema: /extinci[oó]n|biodiversidad: recup/i,
    titulo: 'Especies en extinción',
    reto: '¿Por qué ya casi no se ven parabas barba azul?',
    calentamiento: 'Nombrar animales de Bolivia que conocen sólo por fotos.',
    explicacion:
      'Una especie está en peligro de extinción cuando quedan muy pocos y pueden desaparecer para siempre: la paraba barba azul, el oso jucumari, el gato andino, la rana gigante del Titicaca. Las causas son la caza, el tráfico, los incendios y la pérdida de su hogar. Se protegen con áreas protegidas, leyes y no comprándolos como mascotas.',
    ejercicios: [
      'Leer fichas de especies en peligro y anotar sus amenazas (7 min).',
      'Relacionar causas con soluciones (6 min).',
      'Elegir una especie y escribir cómo protegerla (7 min).',
    ],
    juego:
      '«Guardianes de especies»: cada grupo defiende a su animal ante el curso con tres razones.',
    evaluacion: {
      hacer1: { que: 'Explica causas de la extinción', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Propone acciones para proteger una especie', medicion: 'niveles' },
      ser: { que: 'Rechaza el tráfico de animales', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Que no desaparezcan',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe una amenaza y una forma de protegerlo.'],
          columnas: ['Especie', 'Amenaza', 'Protección'],
          filas: [
            ['Paraba barba azul', '', ''],
            ['Oso jucumari', '', ''],
            ['Rana gigante del Titicaca', '', ''],
          ],
        },
      ],
      bitacora: 'La especie que quiero proteger: ________',
    },
    clave: [
      'tráfico y pérdida de palmeras, áreas protegidas · pérdida del bosque, cuidar su hogar · contaminación del lago, no botar basura',
    ],
  },
  {
    id: 'cn5-dieta',
    tema: /dieta|clasificaci[oó]n de los alimentos/i,
    titulo: 'La dieta equilibrada',
    reto: '¿Qué tiene que llevar un plato para ser completo?',
    calentamiento: 'Clasificar los alimentos del desayuno de hoy.',
    explicacion:
      'Los alimentos se clasifican en energéticos (dan energía: papa, arroz, pan), formadores (forman el cuerpo: carne, huevo, leche, tarwi) y reguladores (protegen: frutas y verduras). Una dieta equilibrada tiene de los tres en cada comida, agua y poco azúcar, sal y grasa.',
    ejercicios: [
      'Clasificar veinte alimentos en los tres grupos (7 min).',
      'Revisar un menú y decir qué le falta (6 min).',
      'Armar un almuerzo equilibrado con productos locales (7 min).',
    ],
    juego: '«El plato del buen comer»: cada grupo arma un plato con tarjetas y el curso lo revisa.',
    evaluacion: {
      hacer1: { que: 'Clasifica alimentos en los tres grupos', medicion: 'conteo', meta: 10 },
      hacer2: { que: 'Arma un menú equilibrado', medicion: 'niveles' },
      ser: { que: 'Valora los alimentos de su región', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi plato completo',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe energético, formador o regulador.'],
          columnas: ['Alimento', 'Grupo'],
          filas: [
            ['Papa', ''],
            ['Huevo', ''],
            ['Naranja', ''],
            ['Quinua', ''],
            ['Leche', ''],
            ['Zanahoria', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Arma tu almuerzo.'],
          rotulos: ['Energético:', 'Formador:', 'Regulador:'],
        },
      ],
      bitacora: 'Mi comida favorita y su grupo: ________',
    },
    clave: [
      'energético · formador · regulador · energético · formador · regulador',
      'Un alimento de cada grupo.',
    ],
  },
  {
    id: 'cn5-sol-luna',
    tema: /el sol, la luna/i,
    titulo: 'El Sol, la Luna y la Tierra',
    reto: '¿Por qué en junio las noches son más largas?',
    calentamiento: 'Con linterna y pelota, ver cómo cambia la luz si la Tierra está inclinada.',
    explicacion:
      'La Tierra gira alrededor del Sol con su eje inclinado. Por eso hay solsticios (el día más largo o más corto del año: el 21 de junio en Bolivia, Willkakuti, el Año Nuevo Andino Amazónico) y equinoccios (día y noche iguales, en marzo y septiembre). La Luna gira alrededor de la Tierra y produce las mareas.',
    ejercicios: [
      'Simular los solsticios con linterna y pelota (8 min).',
      'Ubicar en el calendario solsticios y equinoccios (6 min).',
      'Relacionar el Willkakuti con el solsticio (6 min).',
    ],
    juego:
      '«El sistema vivo»: tres niños son el Sol, la Tierra y la Luna, y se mueven según lo que dice el maestro.',
    evaluacion: {
      hacer1: { que: 'Explica solsticios y equinoccios', medicion: 'niveles' },
      hacer2: { que: 'Relaciona el Sol y la Luna con la vida en la Tierra', medicion: 'niveles' },
      ser: { que: 'Valora los saberes de los pueblos sobre el cielo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Sol, Luna y Tierra',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Fenómeno', 'Fecha', 'Qué pasa'],
          filas: [
            ['Solsticio de invierno', '', ''],
            ['Solsticio de verano', '', ''],
            ['Equinoccio', '', ''],
          ],
        },
      ],
      bitacora: 'Cómo se celebra el 21 de junio en mi comunidad: ________',
    },
    clave: [
      '21 de junio, noche más larga · 21 de diciembre, día más largo · marzo y septiembre, día y noche iguales',
    ],
  },
  {
    id: 'cn5-fases-luna',
    tema: /fases de la luna|eclipses/i,
    titulo: 'Las fases de la Luna y los eclipses',
    reto: '¿Por qué la Luna parece cambiar de forma?',
    calentamiento: 'Dibujar cómo vieron la Luna anoche.',
    explicacion:
      'La Luna no tiene luz propia: refleja la del Sol. Según su posición vemos distintas partes iluminadas: luna nueva, cuarto creciente, luna llena y cuarto menguante, en unos 29 días. Un eclipse de Sol pasa cuando la Luna tapa al Sol; uno de Luna, cuando la sombra de la Tierra cubre la Luna. Nunca se mira un eclipse de Sol sin protección.',
    ejercicios: [
      'Simular las fases con una pelota y la linterna (8 min).',
      'Ordenar las cuatro fases (6 min).',
      'Dibujar los dos tipos de eclipse (6 min).',
    ],
    juego: '«Diario de la Luna»: cada niño se compromete a dibujar la Luna una semana y comparar.',
    evaluacion: {
      hacer1: { que: 'Ordena las fases de la Luna', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Explica los eclipses', medicion: 'niveles' },
      ser: { que: 'Observa el cielo con curiosidad y cuidado', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La Luna cambia',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja las cuatro fases.'],
          cuadros: ['Nueva', 'Creciente', 'Llena', 'Menguante'],
        },
        {
          tipo: 'vf',
          instrucciones: ['Marca V o F.'],
          frases: ['La Luna tiene luz propia.', 'En un eclipse de Sol la Luna tapa al Sol.'],
        },
      ],
      bitacora: 'Cómo estaba la Luna anoche: ________',
    },
    clave: [
      'Nueva oscura · creciente iluminada a la derecha · llena completa · menguante iluminada a la izquierda',
      'F · V',
    ],
  },
  {
    id: 'cn5-agua-planeta',
    tema: /agua dulce|agua en el planeta/i,
    titulo: 'El agua en el planeta',
    reto: 'Si la Tierra está cubierta de agua, ¿por qué falta agua para tomar?',
    calentamiento: 'Con 100 vasitos de agua, separar cuántos son agua dulce.',
    explicacion:
      'Casi toda el agua de la Tierra es salada (los océanos). Sólo una pequeña parte es dulce y la mayoría está congelada en glaciares o bajo tierra. La que podemos usar está en ríos, lagos y acuíferos. Por eso hay que consumirla con responsabilidad y no contaminarla.',
    ejercicios: [
      'Representar con vasos el agua salada y dulce (7 min).',
      'Ubicar reservas de agua de Bolivia (6 min).',
      'Calcular el agua que gasta una familia (7 min).',
    ],
    juego: '«La gota viajera»: con dados, cada niño recorre el camino del agua por el planeta.',
    evaluacion: {
      hacer1: { que: 'Explica la distribución del agua dulce y salada', medicion: 'niveles' },
      hacer2: { que: 'Propone formas de consumo responsable', medicion: 'conteo', meta: 3 },
      ser: { que: 'No desperdicia el agua', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Agua que cuidamos',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V o F.'],
          frases: [
            'La mayor parte del agua es salada.',
            'Los glaciares guardan agua dulce.',
            'El agua dulce sobra en el mundo.',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tres formas de ahorrar agua en casa.'],
          rotulos: ['1.', '2.', '3.'],
        },
      ],
      bitacora: 'Litros que gasto al ducharme (aprox.): ________',
    },
    clave: ['V · V · F', 'Por ejemplo: cerrar el grifo · reutilizar agua · reparar fugas'],
  },
  {
    id: 'cn5-bosque-equilibrio',
    tema: /bosque (est[aá] )?en equilibrio/i,
    titulo: 'El bosque en equilibrio',
    reto: '¿Qué pasa en el bosque si desaparecen los jaguares?',
    calentamiento: 'Nombrar seres vivos del bosque y lo que comen.',
    explicacion:
      'En el bosque cada ser vivo cumple una función: las plantas producen alimento, los herbívoros las comen, los carnívoros controlan a los herbívoros y los descomponedores devuelven nutrientes al suelo. Ese equilibrio se rompe con la tala, los incendios y la caza.',
    ejercicios: [
      'Armar una red de quién come a quién (8 min).',
      'Explicar qué pasa si falta un ser vivo (6 min).',
      'Proponer acciones para mantener el equilibrio (6 min).',
    ],
    juego:
      '«La red del bosque»: con lana, unir a los niños según quién come a quién y quitar uno para ver el efecto.',
    evaluacion: {
      hacer1: { que: 'Explica las funciones en el bosque', medicion: 'niveles' },
      hacer2: { que: 'Predice qué pasa si se rompe el equilibrio', medicion: 'niveles' },
      ser: { que: 'Respeta la vida del bosque', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Todo en equilibrio',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe su función.'],
          columnas: ['Ser vivo', 'Función'],
          filas: [
            ['Árbol', ''],
            ['Venado', ''],
            ['Jaguar', ''],
            ['Hongos', ''],
          ],
        },
      ],
      bitacora: 'Un ser vivo del bosque que me gusta: ________',
    },
    clave: ['produce alimento · herbívoro · carnívoro que controla · descomponedor'],
  },
  {
    id: 'cn5-ciclo-agua',
    tema: /ciclo integral/i,
    titulo: 'El ciclo integral del agua',
    reto: '¿La lluvia de hoy pudo ser el agua del Titicaca?',
    calentamiento: 'Tapar un vaso con agua caliente y ver gotas en la tapa.',
    explicacion:
      'El agua circula sin parar: evaporación (el sol calienta y sube como vapor), condensación (forma nubes), precipitación (lluvia, nieve, granizo), escorrentía e infiltración (corre por ríos o entra al suelo) y vuelve al mar o lagos. El ciclo integral incluye también el uso humano: captar, potabilizar, usar y tratar las aguas servidas.',
    ejercicios: [
      'Armar el ciclo en una bolsa con agua pegada a la ventana (7 min).',
      'Ordenar las etapas (6 min).',
      'Agregar al ciclo el uso humano del agua (7 min).',
    ],
    juego: '«Soy una gota»: cada niño representa una etapa y se ordenan en círculo.',
    evaluacion: {
      hacer1: { que: 'Nombra las etapas del ciclo', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Explica el uso humano en el ciclo', medicion: 'niveles' },
      ser: { que: 'Usa el agua con responsabilidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El viaje del agua',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe qué pasa en cada etapa.'],
          rotulos: [
            'Evaporación:',
            'Condensación:',
            'Precipitación:',
            'Infiltración:',
            'Uso humano:',
          ],
        },
      ],
      bitacora: 'Observé el ciclo del agua en: ________',
    },
    clave: [
      'sube como vapor · forma nubes · cae como lluvia · entra al suelo · captar, potabilizar, usar, tratar',
    ],
  },
  {
    id: 'cn5-circulatorio',
    tema: /circulatorio|coraz[oó]n/i,
    titulo: 'El sistema circulatorio',
    reto: '¿Cuántas veces late tu corazón en un minuto?',
    calentamiento: 'Tomarse el pulso en la muñeca y contar 15 segundos.',
    explicacion:
      'El sistema circulatorio lleva oxígeno y nutrientes a todo el cuerpo. El corazón es un músculo que bombea la sangre; las arterias la llevan desde el corazón, las venas la traen de vuelta y los capilares la reparten. El ejercicio, comer sin mucha grasa y no fumar cuidan el corazón.',
    ejercicios: [
      'Medir el pulso en reposo y después de saltar (8 min).',
      'Ubicar corazón, arterias y venas en un esquema (6 min).',
      'Escribir hábitos que cuidan el corazón (6 min).',
    ],
    juego:
      '«El recorrido de la sangre»: los niños llevan «oxígeno» (pelotas) del corazón a los órganos y vuelven.',
    evaluacion: {
      hacer1: { que: 'Explica la función del corazón y los vasos', medicion: 'niveles' },
      hacer2: { que: 'Compara el pulso en reposo y en actividad', medicion: 'niveles' },
      ser: { que: 'Cuida su salud con ejercicio', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi corazón',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Anota tu pulso.'],
          columnas: ['Momento', 'Latidos en 15 s', 'Por 4 (en 1 min)'],
          filas: [
            ['En reposo', '', ''],
            ['Después de saltar', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe la función.'],
          rotulos: ['Corazón:', 'Arterias:', 'Venas:'],
        },
      ],
      bitacora: 'Un hábito para cuidar mi corazón: ________',
    },
    clave: [
      'Mediciones propias; después de saltar el pulso es mayor.',
      'bombea la sangre · llevan la sangre desde el corazón · traen la sangre al corazón',
    ],
  },
  {
    id: 'cn5-saneamiento',
    tema: /saneamiento/i,
    titulo: 'El saneamiento básico y la reducción de riesgos',
    reto: '¿Por qué después de una inundación aumentan las enfermedades?',
    calentamiento: 'Ver un dibujo de un barrio y encontrar cinco riesgos para la salud.',
    explicacion:
      'El saneamiento básico (agua segura, alcantarillado, baños, recojo de basura) evita enfermedades y reduce riesgos: la basura tapa desagües y provoca inundaciones; el agua estancada cría mosquitos del dengue. Cada familia y la escuela pueden ayudar a reducir esos riesgos.',
    ejercicios: [
      'Identificar riesgos en el dibujo (7 min).',
      'Relacionar cada riesgo con una enfermedad (6 min).',
      'Proponer un plan de limpieza escolar (7 min).',
    ],
    juego:
      '«Cazadores de criaderos»: los grupos revisan el patio buscando agua estancada o basura.',
    evaluacion: {
      hacer1: { que: 'Relaciona saneamiento y riesgo', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Propone acciones de reducción de riesgos', medicion: 'conteo', meta: 3 },
      ser: { que: 'Mantiene limpio su entorno', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Menos riesgos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe el riesgo y la solución.'],
          columnas: ['Problema', 'Riesgo', 'Solución'],
          filas: [
            ['Basura en el desagüe', '', ''],
            ['Agua estancada', '', ''],
            ['Sin lavado de manos', '', ''],
          ],
        },
      ],
      bitacora: 'Un riesgo de mi barrio que podemos cambiar: ________',
    },
    clave: [
      'inundación, no botar basura · dengue, vaciar recipientes · diarrea, lavarse las manos',
    ],
  },
  {
    id: 'cn5-digestivo',
    tema: /digestiv/i,
    titulo: 'El sistema digestivo',
    reto: '¿Qué camino recorre el pan que comiste hoy?',
    calentamiento: 'Masticar una galleta despacio y sentir cómo cambia en la boca.',
    explicacion:
      'El sistema digestivo transforma los alimentos en nutrientes. Camino: boca (masticar y saliva), esófago, estómago (jugos gástricos), intestino delgado (absorbe nutrientes), intestino grueso (absorbe agua) y ano. El hígado y el páncreas ayudan. Se cuida comiendo a sus horas, masticando bien, con fibra y alimentos limpios.',
    ejercicios: [
      'Ordenar los órganos del recorrido (6 min).',
      'Medir con una lana el largo del intestino (7 min).',
      'Explicar hábitos y trastornos (gastritis, diarrea) (7 min).',
    ],
    juego:
      '«El viaje del bocado»: los niños pasan una pelota por estaciones con el nombre de cada órgano.',
    evaluacion: {
      hacer1: { que: 'Ordena el recorrido de los alimentos', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Explica hábitos de cuidado digestivo', medicion: 'niveles' },
      ser: { que: 'Come con higiene y sin desperdiciar', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El viaje de la comida',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe qué pasa en cada órgano.'],
          rotulos: ['Boca:', 'Estómago:', 'Intestino delgado:', 'Intestino grueso:'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe dos hábitos de cuidado.'],
          rotulos: ['1.', '2.'],
        },
      ],
      bitacora: 'Un alimento con fibra que como: ________',
    },
    clave: [
      'mastica y mezcla con saliva · jugos gástricos · absorbe nutrientes · absorbe agua',
      'Por ejemplo: masticar bien · lavar los alimentos',
    ],
  },
  {
    id: 'cn5-respiratorio',
    tema: /respiratorio/i,
    titulo: 'El sistema respiratorio',
    reto: '¿Cuánto aire entra en tus pulmones?',
    calentamiento: 'Inflar un globo con una sola respiración y comparar tamaños.',
    explicacion:
      'El sistema respiratorio toma oxígeno y saca dióxido de carbono. El aire entra por la nariz, pasa por la faringe, la laringe, la tráquea, los bronquios y llega a los pulmones (alvéolos). El cigarrillo y el aire contaminado dañan los pulmones y causan tos, asma y cáncer.',
    ejercicios: [
      'Armar un modelo de pulmón con botella y globos (8 min).',
      'Ordenar el recorrido del aire (6 min).',
      'Explicar los daños del cigarrillo (6 min).',
    ],
    juego:
      '«Respiración en ronda»: inspirar contando hasta 4 y espirar hasta 6, sintiendo el pecho.',
    evaluacion: {
      hacer1: { que: 'Ordena el recorrido del aire', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Explica los daños del cigarrillo y la contaminación', medicion: 'niveles' },
      ser: { que: 'Elige no fumar y cuida el aire', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Respiro',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Ordena el recorrido del aire.'],
          rotulos: ['1.', '2.', '3.', '4.', '5.'],
        },
        {
          tipo: 'vf',
          instrucciones: ['Marca V o F.'],
          frases: [
            'El humo del cigarrillo daña a quien lo respira cerca.',
            'Los pulmones sacan dióxido de carbono.',
          ],
        },
      ],
      bitacora: 'Mi globo se infló: ________',
    },
    clave: ['nariz · faringe y laringe · tráquea · bronquios · pulmones', 'V · V'],
  },
  {
    id: 'cn5-energias',
    tema: /radiante/i,
    titulo: 'Energía radiante, magnética y mecánica',
    reto: '¿Qué tienen en común un imán, una radiografía y una bicicleta?',
    calentamiento: 'Acercar un imán a clips y monedas.',
    explicacion:
      'La energía radiante viaja como rayos: la luz y los rayos X (radiografías). La magnética es la fuerza de los imanes, que atraen el hierro y tienen polos norte y sur. La mecánica es la del movimiento: al pedalear se hace un trabajo que mueve la bicicleta.',
    ejercicios: [
      'Probar qué materiales atrae un imán (7 min).',
      'Encontrar los polos de dos imanes (6 min).',
      'Clasificar ejemplos según la energía (7 min).',
    ],
    juego: '«¿Atrae o no?»: los grupos predicen y prueban con el imán diez objetos.',
    evaluacion: {
      hacer1: { que: 'Clasifica ejemplos de las tres energías', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Registra predicciones y resultados', medicion: 'niveles' },
      ser: { que: 'Comparte los materiales', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Rayos, imanes y movimiento',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Predice y prueba.'],
          columnas: ['Objeto', '¿Lo atrae? (predigo)', '¿Lo atrae? (probé)'],
          filas: [
            ['Clip', '', ''],
            ['Lápiz', '', ''],
            ['Clavo', '', ''],
            ['Moneda', '', ''],
          ],
        },
      ],
      bitacora: 'Un uso de los imanes en mi casa: ________',
    },
    clave: ['Clip sí · lápiz no · clavo sí · moneda depende del metal'],
  },
  {
    id: 'cn5-brujula',
    tema: /br[uú]jula/i,
    titulo: 'Construimos una brújula',
    reto: '¿Cómo encontraban el norte los viajeros sin celular?',
    calentamiento: 'Mostrar una brújula y ver hacia dónde apunta.',
    explicacion:
      'La Tierra es como un gran imán. Una aguja imantada se orienta hacia el norte. Para construir una brújula: frotar una aguja con un imán (siempre en la misma dirección), ponerla sobre un corcho o una hoja y dejarla flotar en un plato con agua.',
    ejercicios: [
      'Imantar la aguja con 30 frotes (6 min).',
      'Hacerla flotar y ver hacia dónde apunta (8 min).',
      'Comprobar con el sol dónde está el norte (6 min).',
    ],
    juego: '«Busca el tesoro»: con las brújulas, seguir pistas (tres pasos al norte, dos al este).',
    evaluacion: {
      hacer1: { que: 'Construye una brújula que funcione', medicion: 'cotejo' },
      hacer2: { que: 'Explica por qué apunta al norte', medicion: 'niveles' },
      ser: { que: 'Usa la aguja con cuidado', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi brújula',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe los pasos que seguiste.'],
          rotulos: ['1.', '2.', '3.'],
        },
        {
          tipo: 'vf',
          instrucciones: ['Marca V o F.'],
          frases: ['La Tierra funciona como un imán.', 'La aguja apunta siempre al sur.'],
        },
      ],
      bitacora: 'Mi brújula apuntó hacia: ________',
    },
    clave: ['frotar la aguja · ponerla en el corcho · dejarla flotar', 'V · F'],
  },
  {
    id: 'cn5-erosion',
    tema: /erosi[oó]n/i,
    titulo: 'La erosión del suelo',
    reto: '¿Por qué en algunos cerros ya no crece nada?',
    calentamiento: 'Echar agua sobre tierra suelta y sobre tierra con pasto y comparar.',
    explicacion:
      'La erosión es el desgaste del suelo. Natural: la causan la lluvia, el viento y los ríos. Artificial: la tala, el sobrepastoreo, el chaqueo y el mal uso del suelo. Sin suelo fértil no hay plantas ni animales. Se previene con terrazas, plantas, curvas de nivel y rotación de cultivos.',
    ejercicios: [
      'Experimento: agua sobre suelo con y sin plantas (8 min).',
      'Clasificar causas naturales y humanas (6 min).',
      'Proponer formas de prevenir (6 min).',
    ],
    juego:
      '«¿Protege o daña?»: el maestro dice acciones y el curso se agacha (daña) o se estira (protege).',
    evaluacion: {
      hacer1: { que: 'Explica causas de la erosión', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Propone formas de prevención', medicion: 'conteo', meta: 3 },
      ser: { que: 'Cuida el suelo de su comunidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Cuidamos el suelo',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Anota lo que pasó en el experimento.'],
          columnas: ['Suelo', 'Cuánta tierra se llevó el agua'],
          filas: [
            ['Sin plantas', ''],
            ['Con pasto', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe dos formas de prevenir la erosión.'],
          rotulos: ['1.', '2.'],
        },
      ],
      bitacora: 'Un lugar con erosión en mi región: ________',
    },
    clave: ['mucha · poca', 'Por ejemplo: plantar árboles · hacer terrazas'],
  },
  {
    id: 'cn5-contaminacion-agua',
    tema: /contaminaci[oó]n del agua/i,
    titulo: 'La contaminación del agua',
    reto: '¿Qué le pasó al río Choqueyapu?',
    calentamiento: 'Echar aceite y tierra a un vaso de agua y observar.',
    explicacion:
      'El agua se contamina con basura, aguas servidas, químicos de la minería y la agricultura, y aceite. El agua contaminada causa enfermedades y mata peces y plantas. Se trata en plantas de tratamiento y se cuida no botando basura ni aceite al desagüe.',
    ejercicios: [
      'Contaminar y tratar de limpiar un vaso de agua (8 min).',
      'Encontrar fuentes de contaminación en un dibujo (6 min).',
      'Proponer acciones para cuidar un río (6 min).',
    ],
    juego: '«El río limpio»: un grupo «contamina» con tarjetas y otro propone cómo limpiarlo.',
    evaluacion: {
      hacer1: { que: 'Identifica fuentes de contaminación del agua', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Propone acciones de cuidado', medicion: 'conteo', meta: 3 },
      ser: { que: 'No bota basura al agua', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Agua limpia',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe qué contamina y cómo evitarlo.'],
          columnas: ['Fuente', 'Cómo lo evito'],
          filas: [
            ['Basura', ''],
            ['Aceite de cocina', ''],
            ['Detergente', ''],
          ],
        },
      ],
      bitacora: 'El río más cercano a mi casa: ________',
    },
    clave: ['usar basureros · guardarlo en botella y entregarlo · usar poco y biodegradable'],
  },
  {
    id: 'cn5-fotosintesis',
    tema: /fotos[ií]ntesis/i,
    titulo: 'La fotosíntesis',
    reto: '¿Cómo come una planta si no tiene boca?',
    calentamiento: 'Tapar una hoja con papel aluminio unos días antes y compararla hoy con otra.',
    explicacion:
      'La fotosíntesis es cómo las plantas fabrican su alimento. Las hojas tienen clorofila (el color verde) que capta la luz del sol; con agua (que sube por la raíz) y dióxido de carbono (del aire) producen glucosa y liberan oxígeno. Gracias a ella respiramos y comemos.',
    ejercicios: [
      'Comparar la hoja tapada y la destapada (6 min).',
      'Completar el esquema de la fotosíntesis (7 min).',
      'Explicar por qué es importante para nosotros (7 min).',
    ],
    juego:
      '«Fábrica verde»: niños que traen sol, agua y aire entregan «ingredientes» a la hoja y reciben oxígeno.',
    evaluacion: {
      hacer1: { que: 'Nombra lo que entra y sale en la fotosíntesis', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Explica su importancia', medicion: 'niveles' },
      ser: { que: 'Cuida las plantas', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La planta fabrica',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa la fotosíntesis.'],
          columnas: ['Entra', 'Sale'],
          filas: [
            ['', ''],
            ['', ''],
            ['', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['¿Por qué la hoja tapada se puso pálida?'],
          rotulos: ['Porque...'],
        },
      ],
      bitacora: 'Una planta que cuido: ________',
    },
    clave: [
      'luz solar, agua, dióxido de carbono · glucosa (alimento), oxígeno',
      'no recibió luz y no pudo hacer fotosíntesis',
    ],
  },
  {
    id: 'cn5-cuencas',
    tema: /^las cuencas/i,
    titulo: 'Las cuencas hidrográficas de Bolivia',
    reto: '¿A dónde llega el agua del río de tu región?',
    calentamiento: 'Arrugar una hoja, abrirla y echar gotas de agua: ver por dónde corren.',
    explicacion:
      'Una cuenca es el territorio donde el agua de lluvia corre hacia un mismo río o lago. Bolivia tiene tres: la cuenca del Amazonas (la más grande, al norte), la del Plata (al sur, con el Pilcomayo y el Bermejo) y la cuenca cerrada del Altiplano (Titicaca, Desaguadero, Poopó).',
    ejercicios: [
      'Hacer la maqueta de cuenca con papel arrugado (7 min).',
      'Ubicar las tres cuencas en el mapa (7 min).',
      'Ubicar en qué cuenca vive el curso (6 min).',
    ],
    juego:
      '«¿A qué cuenca voy?»: el maestro dice un río y los grupos corren (caminando) al cartel de su cuenca.',
    evaluacion: {
      hacer1: { que: 'Ubica las tres cuencas de Bolivia', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Explica qué es una cuenca', medicion: 'niveles' },
      ser: { que: 'Cuida los ríos de su cuenca', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Ríos de Bolivia',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Cuenca', 'Ríos o lagos', 'Dónde'],
          filas: [
            ['Amazonas', '', ''],
            ['Del Plata', '', ''],
            ['Altiplano', '', ''],
          ],
        },
      ],
      bitacora: 'Vivo en la cuenca de: ________',
    },
    clave: [
      'Mamoré, Beni, Madre de Dios, norte · Pilcomayo, Bermejo, sur · Titicaca, Desaguadero, Poopó, oeste',
    ],
  },
  {
    id: 'cn5-pisos',
    tema: /pisos ecol[oó]gicos/i,
    titulo: 'Los pisos ecológicos de Bolivia',
    reto: '¿Por qué en el altiplano no crecen plátanos?',
    calentamiento: 'Ordenar fotos de paisajes de lo más alto a lo más bajo.',
    explicacion:
      'Los pisos ecológicos son zonas según la altura, con su propio clima, plantas y animales: altiplano y puna (frío, papa, quinua, llama), valles (templado, maíz, durazno), yungas (húmedo, café, coca, frutas) y llanos (cálido, arroz, yuca, ganado). Las cuencas llevan el agua de un piso a otro.',
    ejercicios: [
      'Ubicar los pisos en un corte de Bolivia (7 min).',
      'Relacionar cultivos y animales con cada piso (7 min).',
      'Explicar cómo cambia el clima con la altura (6 min).',
    ],
    juego:
      '«Subo y bajo la montaña»: el maestro nombra un producto y el curso se ubica en el piso correcto.',
    evaluacion: {
      hacer1: { que: 'Ubica cultivos y animales por piso', medicion: 'conteo', meta: 8 },
      hacer2: { que: 'Explica la relación altura y clima', medicion: 'niveles' },
      ser: { que: 'Valora la diversidad de Bolivia', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'De la puna al llano',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Piso', 'Clima', 'Cultivo', 'Animal'],
          filas: [
            ['Altiplano', '', '', ''],
            ['Valle', '', '', ''],
            ['Yungas', '', '', ''],
            ['Llanos', '', '', ''],
          ],
        },
      ],
      bitacora: 'El piso ecológico donde vivo: ________',
    },
    clave: [
      'frío, papa, llama · templado, maíz, vaca · húmedo, café, mono · cálido, arroz, ganado',
    ],
  },
  {
    id: 'cn5-plantas-medicinales',
    tema: /plantas medicinales/i,
    titulo: 'Las plantas medicinales de la comunidad',
    reto: '¿Qué te dan en tu casa cuando te duele la barriga?',
    calentamiento: 'Oler y tocar manzanilla, muña y eucalipto.',
    explicacion:
      'Las plantas medicinales se usan desde siempre en nuestras comunidades: manzanilla (dolor de barriga), muña (digestión), eucalipto (resfrío), wira wira (tos), matico (heridas). Se usan en mates, vapores o emplastos. No reemplazan al médico cuando la enfermedad es grave, y hay que saber la dosis.',
    ejercicios: [
      'Observar y describir tres plantas (7 min).',
      'Hacer un herbario con una hoja seca (7 min).',
      'Entrevistar a un familiar sobre una planta (tarea) (6 min).',
    ],
    juego: '«El kallawaya»: cada grupo prepara la ficha de una planta y la presenta como un sabio.',
    evaluacion: {
      hacer1: { que: 'Describe plantas medicinales y su uso', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Elabora una ficha de herbario', medicion: 'niveles' },
      ser: { que: 'Valora los saberes de su familia', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi herbario',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa tu ficha de herbario.'],
          columnas: ['Planta', 'Para qué sirve', 'Cómo se usa'],
          filas: [
            ['Manzanilla', '', ''],
            ['Eucalipto', '', ''],
            ['', '', ''],
          ],
        },
      ],
      bitacora: 'La planta que usa mi familia: ________',
    },
    clave: ['dolor de barriga, mate · resfrío, vapor · la que eligió con su uso'],
  },
  {
    id: 'cn5-medicina',
    tema: /medicina natural/i,
    titulo: 'Medicina natural y convencional',
    reto: '¿Es mejor el mate de manzanilla o una pastilla?',
    calentamiento: 'Mostrar una caja de remedio y una planta: ¿qué tienen en común?',
    explicacion:
      'La medicina natural usa plantas y saberes tradicionales. La convencional usa medicamentos probados en laboratorio, recetados por un médico. Las dos pueden complementarse. Toda medicina tiene efectos colaterales si se usa mal: nunca automedicarse, leer las indicaciones y respetar la dosis.',
    ejercicios: [
      'Comparar ventajas y cuidados de cada medicina (7 min).',
      'Leer el prospecto de un medicamento (6 min).',
      'Escribir reglas para tomar medicamentos (7 min).',
    ],
    juego:
      '«¿Qué haría?»: el maestro describe una situación de salud y los grupos deciden qué hacer.',
    evaluacion: {
      hacer1: { que: 'Compara la medicina natural y la convencional', medicion: 'niveles' },
      hacer2: { que: 'Explica los riesgos de automedicarse', medicion: 'niveles' },
      ser: { que: 'Respeta los saberes de salud de su comunidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Dos medicinas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['', 'Natural', 'Convencional'],
          filas: [
            ['De dónde viene', '', ''],
            ['Quién la da', '', ''],
            ['Un cuidado', '', ''],
          ],
        },
        {
          tipo: 'vf',
          instrucciones: ['Marca V o F.'],
          frases: [
            'Puedo tomar cualquier remedio sin preguntar.',
            'Las plantas también pueden hacer daño si se usan mal.',
          ],
        },
      ],
      bitacora: 'Un remedio de mi casa: ________',
    },
    clave: ['plantas, laboratorio · familia o sabio, médico · la dosis, la receta', 'F · V'],
  },
  {
    id: 'cn5-areas-protegidas',
    tema: /[aá]reas protegidas/i,
    titulo: 'Las áreas protegidas de Bolivia',
    reto: '¿Conoces algún parque nacional de Bolivia?',
    calentamiento: 'Mostrar fotos del Madidi, Noel Kempff Mercado y Sajama.',
    explicacion:
      'Las áreas protegidas son territorios donde se cuidan la naturaleza y las culturas: Madidi (La Paz), Noel Kempff Mercado (Santa Cruz), Sajama (Oruro), Tunari (Cochabamba), Eduardo Avaroa (Potosí), entre otras. Protegen especies, agua y bosques. Se cuidan no cazando, no quemando y visitando con respeto.',
    ejercicios: [
      'Ubicar áreas protegidas en el mapa (7 min).',
      'Relacionar cada área con una especie que protege (6 min).',
      'Escribir normas para visitarlas (7 min).',
    ],
    juego: '«Guardaparques»: cada grupo presenta su área protegida como si fuera guía.',
    evaluacion: {
      hacer1: { que: 'Ubica áreas protegidas', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Explica su importancia', medicion: 'niveles' },
      ser: { que: 'Respeta las normas de los lugares naturales', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Lugares protegidos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Área protegida', 'Departamento', 'Protege'],
          filas: [
            ['Madidi', '', ''],
            ['Sajama', '', ''],
            ['Noel Kempff', '', ''],
            ['Eduardo Avaroa', '', ''],
          ],
        },
      ],
      bitacora: 'El área protegida que quiero conocer: ________',
    },
    clave: [
      'La Paz, bosques y paraba · Oruro, queñua y vicuña · Santa Cruz, bosque y jaguar · Potosí, flamencos y lagunas',
    ],
  },
  {
    id: 'cn5-reproductor',
    tema: /reproductor/i,
    titulo: 'Los sistemas reproductores y la gestión menstrual',
    reto: '¿Por qué cambia el cuerpo al crecer?',
    calentamiento: 'Ordenar fotos de una persona de bebé a adulto.',
    explicacion:
      'El sistema reproductor permite tener hijos cuando la persona es adulta. En las mujeres tiene ovarios, útero y vagina; en los hombres testículos y pene. Desde la pubertad las mujeres tienen la menstruación cada mes: es natural, no es sucio ni vergonzoso. Gestión menstrual digna es tener información, toallas, agua y respeto, sin burlas.',
    ejercicios: [
      'Nombrar los órganos en un esquema con respeto (7 min).',
      'Leer y comentar mitos y verdades de la menstruación (7 min).',
      'Proponer cómo la escuela apoya la gestión menstrual (6 min).',
    ],
    juego: '«Mito o verdad»: el maestro lee frases y los grupos levantan la tarjeta correcta.',
    evaluacion: {
      hacer1: { que: 'Nombra los órganos con lenguaje científico', medicion: 'niveles' },
      hacer2: { que: 'Diferencia mitos y verdades', medicion: 'conteo', meta: 4 },
      ser: { que: 'Habla del cuerpo con respeto, sin burlas', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi cuerpo crece',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V o F.'],
          frases: [
            'La menstruación es natural.',
            'Hay que burlarse de quien menstrúa.',
            'Las niñas pueden hacer deporte con la menstruación.',
            'Es bueno tener toallas higiénicas en la escuela.',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: [
            'Escribe una pregunta que tengas (puedes dársela al maestro en privado).',
          ],
          rotulos: ['Mi pregunta:'],
        },
      ],
      bitacora: 'A quién puedo preguntar sobre mi cuerpo: ________',
    },
    clave: ['V · F · V · V', 'Pregunta propia; el maestro la responde en privado o en general.'],
  },
  {
    id: 'cn5-emergencias',
    tema: /emergencias/i,
    titulo: 'Normas de actuación en emergencias',
    reto: '¿Sabes a dónde ir si tiembla en la escuela?',
    calentamiento: 'Hacer el simulacro corto: «agáchate, cúbrete y sujétate».',
    explicacion:
      'En un sismo: agáchate, cúbrete bajo la mesa y sujétate; luego sal por la ruta de evacuación sin correr, sin gritar y sin empujar, al punto seguro. En un incendio: salir agachado, tocar puertas antes de abrir. En inundaciones y deslizamientos: subir a zonas altas. Números de emergencia: 110 (policía), 119 (bomberos), 118 (ambulancia).',
    ejercicios: [
      'Revisar la ruta de evacuación de la escuela (7 min).',
      'Ordenar los pasos de cada emergencia (7 min).',
      'Hacer un simulacro de evacuación (6 min).',
    ],
    juego:
      '«Simulacro»: al sonido acordado, el curso evacúa ordenadamente al punto seguro y se mide el tiempo.',
    evaluacion: {
      hacer1: { que: 'Ordena los pasos ante emergencias', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Evacúa con orden en el simulacro', medicion: 'cotejo' },
      ser: { que: 'Sigue las normas sin empujar ni correr', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Estoy preparado',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe qué hacer.'],
          columnas: ['Emergencia', 'Qué hago'],
          filas: [
            ['Sismo', ''],
            ['Incendio', ''],
            ['Inundación', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe los números de emergencia.'],
          rotulos: ['Policía:', 'Bomberos:', 'Ambulancia:'],
        },
      ],
      bitacora: 'El punto seguro de mi casa: ________',
    },
    clave: [
      'agacharse, cubrirse y sujetarse · salir agachado · subir a zona alta',
      '110 · 119 · 118',
    ],
  },
  {
    id: 'cn5-separacion',
    tema: /separaci[oó]n de mezclas/i,
    titulo: 'Métodos de separación de mezclas',
    reto: '¿Cómo separarías arena del agua? ¿Y sal del agua?',
    calentamiento: 'Mezclar arroz y frejol y separarlos a mano.',
    explicacion:
      'Las mezclas se separan con métodos físicos: tamizado (cernir harina), filtración (agua con arena por un filtro), decantación (dejar que lo pesado se asiente), evaporación (el agua se va y queda la sal) e imantación (un imán saca el hierro).',
    ejercicios: [
      'Separar arena y agua por filtración (7 min).',
      'Separar limaduras de hierro con un imán (6 min).',
      'Elegir el método para cada mezcla (7 min).',
    ],
    juego: '«El laboratorio»: cada grupo recibe una mezcla y debe elegir y explicar su método.',
    evaluacion: {
      hacer1: { que: 'Elige el método adecuado para cada mezcla', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Realiza y explica una separación', medicion: 'niveles' },
      ser: { que: 'Trabaja con orden y limpieza', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Separo mezclas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe el método.'],
          columnas: ['Mezcla', 'Método'],
          filas: [
            ['Agua y arena', ''],
            ['Agua y sal', ''],
            ['Harina con grumos', ''],
            ['Arena y clavos', ''],
            ['Agua y aceite', ''],
          ],
        },
      ],
      bitacora: 'Un método de separación que usan en mi cocina: ________',
    },
    clave: ['filtración o decantación · evaporación · tamizado · imantación · decantación'],
  },
  {
    id: 'cn5-mezclas',
    tema: /sustancias puras/i,
    titulo: 'Sustancias puras y mezclas',
    reto: '¿El api es una sustancia pura o una mezcla?',
    calentamiento: 'Mezclar agua con azúcar y agua con arena: ¿qué diferencia hay?',
    explicacion:
      'Una sustancia pura tiene un solo componente (agua destilada, oro, sal). Una mezcla tiene dos o más: homogénea si no se distinguen sus partes (agua con azúcar, aire) y heterogénea si se distinguen (ensalada, agua con arena).',
    ejercicios: [
      'Preparar mezclas homogéneas y heterogéneas (8 min).',
      'Clasificar diez ejemplos (6 min).',
      'Explicar la diferencia con sus palabras (6 min).',
    ],
    juego:
      '«¿Se ve o no se ve?»: el maestro muestra mezclas y el curso grita homogénea o heterogénea.',
    evaluacion: {
      hacer1: { que: 'Clasifica sustancias y mezclas', medicion: 'conteo', meta: 8 },
      hacer2: { que: 'Explica homogénea y heterogénea', medicion: 'niveles' },
      ser: { que: 'Trabaja con cuidado en los experimentos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Puras y mezclas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe pura, homogénea o heterogénea.'],
          columnas: ['Ejemplo', 'Tipo'],
          filas: [
            ['Agua con azúcar', ''],
            ['Ensalada', ''],
            ['Oro', ''],
            ['Agua con arena', ''],
            ['Aire', ''],
          ],
        },
      ],
      bitacora: 'Una mezcla de mi desayuno: ________',
    },
    clave: ['homogénea · heterogénea · pura · heterogénea · homogénea'],
  },
]

const N6 = [
  {
    id: 'cn6-biodiversidad',
    tema: /biodiversidad/i,
    titulo: 'La biodiversidad del Abya Yala',
    reto: '¿Por qué se dice que Bolivia es megadiversa?',
    calentamiento: 'Nombrar en un minuto todos los animales y plantas de Bolivia que recuerden.',
    explicacion:
      'La biodiversidad es la variedad de seres vivos, de ecosistemas y de genes. El Abya Yala (América) es una de las regiones más diversas del mundo, y Bolivia está entre los países megadiversos: más de 20.000 especies de plantas, 1.400 de aves, cientos de variedades de papa y maíz. Los pueblos indígenas la han cuidado por siglos.',
    ejercicios: [
      'Clasificar especies por ecosistema (7 min).',
      'Leer datos de la biodiversidad boliviana y compararlos (6 min).',
      'Explicar por qué hay que conservarla (7 min).',
    ],
    juego: '«Arca de la vida»: cada grupo elige cinco especies para salvar y defiende su elección.',
    evaluacion: {
      hacer1: { que: 'Explica qué es la biodiversidad', medicion: 'niveles' },
      hacer2: { que: 'Argumenta por qué conservarla', medicion: 'niveles' },
      ser: { que: 'Valora los saberes de los pueblos sobre la naturaleza', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Vida diversa',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe dos ejemplos de cada uno.'],
          columnas: ['Diversidad de...', 'Ejemplos'],
          filas: [
            ['Especies', ''],
            ['Ecosistemas', ''],
            ['Variedades de cultivo', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['¿Por qué Bolivia es megadiversa?'],
          rotulos: ['Porque...'],
        },
      ],
      bitacora: 'Una especie que sólo hay en Bolivia: ________',
    },
    clave: [
      'jaguar, cóndor · bosque amazónico, altiplano · papa imilla, papa waycha',
      'tiene muchos pisos ecológicos y ecosistemas distintos',
    ],
  },
  {
    id: 'cn6-cadena-trofica',
    tema: /cadena tr[oó]fica/i,
    titulo: 'La cadena trófica',
    reto: '¿De dónde saca su energía un cóndor?',
    calentamiento: 'Ordenar tarjetas: pasto, vizcacha, zorro, hongos.',
    explicacion:
      'La cadena trófica muestra cómo pasa la energía de un ser vivo a otro: productores (plantas, hacen fotosíntesis), consumidores primarios (herbívoros), secundarios y terciarios (carnívoros) y descomponedores (hongos y bacterias que devuelven nutrientes al suelo). Varias cadenas unidas forman una red trófica. Si se rompe un eslabón, se desequilibra todo.',
    ejercicios: [
      'Armar una cadena del altiplano y una del oriente (8 min).',
      'Ubicar cada ser vivo en su nivel (6 min).',
      'Predecir qué pasa si desaparece un eslabón (6 min).',
    ],
    juego: '«La red trófica»: con lana, unir a los niños según quién come a quién.',
    evaluacion: {
      hacer1: { que: 'Ordena una cadena trófica', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Predice efectos de romper un eslabón', medicion: 'niveles' },
      ser: { que: 'Respeta todas las formas de vida', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Quién come a quién',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa una cadena.'],
          columnas: ['Nivel', 'Ser vivo'],
          filas: [
            ['Productor', ''],
            ['Consumidor primario', ''],
            ['Consumidor secundario', ''],
            ['Descomponedor', ''],
          ],
        },
      ],
      bitacora: 'Una cadena que vi en mi comunidad: ________',
    },
    clave: ['Por ejemplo: pasto · vizcacha · zorro · hongos'],
  },
  {
    id: 'cn6-ciencia-tecnologia',
    tema: /ciencia y tecnolog/i,
    titulo: 'Ciencia y tecnología para la comunidad',
    reto: '¿Qué invento cambiaría la vida de tu comunidad?',
    calentamiento: 'Nombrar objetos de la casa que antes no existían.',
    explicacion:
      'La ciencia busca entender cómo funciona el mundo; la tecnología usa ese conocimiento para resolver problemas: la bomba de agua, el panel solar, la secadora de chuño, las terrazas. Una buena tecnología resuelve un problema real, cuida el ambiente y es accesible para la comunidad.',
    ejercicios: [
      'Identificar un problema de la comunidad (6 min).',
      'Proponer un invento sencillo con materiales reciclados (8 min).',
      'Explicar qué conocimiento científico usa (6 min).',
    ],
    juego: '«Feria de inventos»: cada grupo presenta su idea en un minuto y el curso pregunta.',
    evaluacion: {
      hacer1: { que: 'Relaciona un problema con una solución tecnológica', medicion: 'niveles' },
      hacer2: { que: 'Diseña y explica un invento', medicion: 'niveles' },
      ser: { que: 'Trabaja en equipo y valora ideas ajenas', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi invento',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Diseña tu invento.'],
          rotulos: ['Problema:', 'Mi invento:', 'Materiales:', 'Cómo funciona:'],
        },
        { tipo: 'cuadros', instrucciones: ['Dibuja tu invento.'], cuadros: ['Mi invento'] },
      ],
      bitacora: 'Un saber tecnológico de mis abuelos: ________',
    },
    clave: [
      'Un problema real con una solución viable y sus materiales.',
      'Dibujo con partes rotuladas.',
    ],
  },
  {
    id: 'cn6-agua-suelo',
    tema: /el agua y el suelo/i,
    titulo: 'El agua y el suelo: recursos que sostienen la vida',
    reto: '¿Qué pasa con una planta si el suelo no guarda agua?',
    calentamiento: 'Echar la misma agua en arena, tierra negra y arcilla y ver cuál la retiene.',
    explicacion:
      'El agua y el suelo son recursos para la vida. El suelo tiene capas (humus, subsuelo, roca) y retiene agua según su tipo: arenoso (deja pasar), arcilloso (retiene mucho), humífero (fértil, equilibrado). Sin agua no hay cultivos; sin suelo fértil no hay alimento.',
    ejercicios: [
      'Experimento de retención de agua (8 min).',
      'Dibujar las capas del suelo (6 min).',
      'Proponer cómo cuidar ambos recursos (6 min).',
    ],
    juego: '«¿Qué suelo soy?»: el maestro describe un suelo y los grupos lo identifican.',
    evaluacion: {
      hacer1: { que: 'Compara tipos de suelo y su retención de agua', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Propone cuidados del agua y el suelo', medicion: 'conteo', meta: 3 },
      ser: { que: 'Usa el agua y el suelo con responsabilidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Agua y suelo',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Anota el experimento.'],
          columnas: ['Suelo', 'Agua que pasó'],
          filas: [
            ['Arena', ''],
            ['Tierra negra', ''],
            ['Arcilla', ''],
          ],
        },
      ],
      bitacora: 'El suelo de mi casa es: ________',
    },
    clave: ['mucha · media · poca'],
  },
  {
    id: 'cn6-glandular',
    tema: /glandular|hormonas/i,
    titulo: 'El sistema glandular y las hormonas',
    reto: '¿Por qué te late rápido el corazón cuando te asustas?',
    calentamiento: 'Recordar un susto y describir cómo reaccionó el cuerpo.',
    explicacion:
      'Las glándulas producen hormonas, mensajeros químicos que viajan por la sangre: la hipófisis (crecimiento), la tiroides (energía), las suprarrenales (adrenalina, en el susto), el páncreas (insulina, azúcar en la sangre) y las gónadas (ovarios y testículos, cambios de la pubertad).',
    ejercicios: [
      'Ubicar las glándulas en un esquema (7 min).',
      'Relacionar cada glándula con su hormona (6 min).',
      'Explicar qué pasa en el cuerpo en un susto (7 min).',
    ],
    juego:
      '«Mensajero químico»: un niño lleva un mensaje (hormona) de la glándula al órgano correcto.',
    evaluacion: {
      hacer1: { que: 'Relaciona glándulas y hormonas', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Explica una función hormonal', medicion: 'niveles' },
      ser: { que: 'Cuida su salud con buenos hábitos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mensajeros del cuerpo',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Glándula', 'Hormona o función'],
          filas: [
            ['Hipófisis', ''],
            ['Tiroides', ''],
            ['Suprarrenales', ''],
            ['Páncreas', ''],
            ['Gónadas', ''],
          ],
        },
      ],
      bitacora: 'Una vez que sentí la adrenalina: ________',
    },
    clave: ['crecimiento · energía del cuerpo · adrenalina · insulina · cambios de la pubertad'],
  },
  {
    id: 'cn6-sistema-solar',
    tema: /sistema solar/i,
    titulo: 'El sistema solar',
    reto: '¿Qué tan lejos está Júpiter si la Tierra fuera una canica?',
    calentamiento: 'Ordenar los planetas con tarjetas de tamaño.',
    explicacion:
      'El sistema solar tiene una estrella, el Sol, y ocho planetas: Mercurio, Venus, Tierra y Marte (rocosos) y Júpiter, Saturno, Urano y Neptuno (gaseosos). También lunas, asteroides y cometas. La Tierra es el único planeta conocido con vida: tiene agua líquida, aire y la distancia justa al Sol.',
    ejercicios: [
      'Ordenar los planetas por distancia al Sol (6 min).',
      'Hacer un modelo a escala con papel higiénico (8 min).',
      'Explicar por qué la Tierra tiene vida (6 min).',
    ],
    juego:
      '«Planetas en órbita»: cada niño es un planeta y gira alrededor del Sol a distinta distancia.',
    evaluacion: {
      hacer1: { que: 'Ordena los planetas', medicion: 'conteo', meta: 8 },
      hacer2: { que: 'Explica las condiciones de la vida en la Tierra', medicion: 'niveles' },
      ser: { que: 'Trabaja en equipo con orden', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Nuestro vecindario',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Ordena los planetas desde el Sol.'],
          rotulos: ['1.', '2.', '3.', '4.', '5.', '6.', '7.', '8.'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['¿Por qué hay vida en la Tierra?'],
          rotulos: ['Porque...'],
        },
      ],
      bitacora: 'El planeta que me gustaría visitar: ________',
    },
    clave: [
      'Mercurio · Venus · Tierra · Marte · Júpiter · Saturno · Urano · Neptuno',
      'agua líquida, aire y distancia justa al Sol',
    ],
  },
  {
    id: 'cn6-tabla-periodica',
    tema: /tabla peri[oó]dica/i,
    titulo: 'Los elementos y la tabla periódica',
    reto: '¿De qué está hecho todo lo que nos rodea?',
    calentamiento: 'Nombrar metales que conocen: estaño, plata, cobre, litio.',
    explicacion:
      'Toda la materia está formada por elementos químicos, como el oxígeno, el carbono, el hierro o el litio. La tabla periódica los ordena con su símbolo (O, C, Fe, Li). Hay metales (brillan y conducen electricidad) y no metales. Bolivia tiene estaño, plata, zinc y una gran reserva de litio en el salar de Uyuni.',
    ejercicios: [
      'Buscar símbolos en la tabla periódica (7 min).',
      'Clasificar elementos en metales y no metales (6 min).',
      'Relacionar elementos con productos de Bolivia (7 min).',
    ],
    juego: '«Bingo químico»: el maestro dice un elemento y se marca su símbolo.',
    evaluacion: {
      hacer1: { que: 'Escribe el símbolo de elementos comunes', medicion: 'conteo', meta: 8 },
      hacer2: { que: 'Clasifica metales y no metales', medicion: 'conteo', meta: 6 },
      ser: { que: 'Usa la tabla con orden', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Los elementos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe el símbolo.'],
          columnas: ['Elemento', 'Símbolo'],
          filas: [
            ['Oxígeno', ''],
            ['Hierro', ''],
            ['Litio', ''],
            ['Estaño', ''],
            ['Plata', ''],
            ['Carbono', ''],
          ],
        },
      ],
      bitacora: 'Un elemento que hay en mi región: ________',
    },
    clave: ['O · Fe · Li · Sn · Ag · C'],
  },
  {
    id: 'cn6-energia-electrica',
    tema: /energ[ií]a el[eé]ctrica/i,
    titulo: 'Energía eléctrica, química y nuclear',
    reto: '¿Qué tiene una pila adentro que hace funcionar el control remoto?',
    calentamiento: 'Encender una linterna y abrirla para ver la pila.',
    explicacion:
      'La energía eléctrica es el movimiento de cargas por un cable. La química está guardada en sustancias y se libera en reacciones: en las pilas, en los alimentos, en la leña al quemarse. La nuclear viene del centro de los átomos: produce mucha energía, pero sus desechos son peligrosos.',
    ejercicios: [
      'Armar una pila con limones, clavos y monedas (8 min).',
      'Clasificar ejemplos según la energía (6 min).',
      'Comparar ventajas y riesgos (6 min).',
    ],
    juego: '«¿Qué energía hay aquí?»: el maestro muestra objetos y el curso dice la energía.',
    evaluacion: {
      hacer1: { que: 'Clasifica ejemplos de las tres energías', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Explica el experimento de la pila', medicion: 'niveles' },
      ser: { que: 'Usa la electricidad con cuidado', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Energías ocultas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe la energía.'],
          columnas: ['Ejemplo', 'Energía'],
          filas: [
            ['Una pila', ''],
            ['Un foco encendido', ''],
            ['La leña al quemarse', ''],
            ['Una central atómica', ''],
          ],
        },
      ],
      bitacora: 'Un cuidado con la electricidad en casa: ________',
    },
    clave: ['química · eléctrica · química · nuclear'],
  },
  {
    id: 'cn6-residuos',
    tema: /residuos/i,
    titulo: 'Gestión integral de residuos',
    reto: '¿Cuánta basura produce tu familia en una semana?',
    calentamiento: 'Pesar (o estimar) la basura del aula de hoy.',
    explicacion:
      'La gestión integral de residuos es reducir, reutilizar, reciclar y disponer bien lo que queda. Los orgánicos (restos de comida) se vuelven compost; los inorgánicos (plástico, vidrio, metal, papel) se separan para reciclar. Quemar basura contamina el aire y enterrar plástico daña el suelo.',
    ejercicios: [
      'Clasificar residuos en orgánicos e inorgánicos (6 min).',
      'Planificar una compostera escolar (8 min).',
      'Proponer cómo reducir la basura del aula (6 min).',
    ],
    juego:
      '«Las 3 R»: el maestro dice una acción y los grupos deciden si es reducir, reutilizar o reciclar.',
    evaluacion: {
      hacer1: { que: 'Clasifica residuos orgánicos e inorgánicos', medicion: 'conteo', meta: 8 },
      hacer2: { que: 'Propone un plan de gestión de residuos', medicion: 'niveles' },
      ser: { que: 'Separa y reduce su basura', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Menos basura',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe orgánico o inorgánico y qué hacer.'],
          columnas: ['Residuo', 'Tipo', 'Qué hago'],
          filas: [
            ['Cáscara de papa', '', ''],
            ['Botella', '', ''],
            ['Hojas secas', '', ''],
            ['Lata', '', ''],
          ],
        },
      ],
      bitacora: 'Una forma de reutilizar en casa: ________',
    },
    clave: ['orgánico, compost · inorgánico, reciclar · orgánico, compost · inorgánico, reciclar'],
  },
  {
    id: 'cn6-atmosfera',
    tema: /atm[oó]sfera/i,
    titulo: 'La atmósfera',
    reto: '¿Por qué en el altiplano cuesta más respirar?',
    calentamiento: 'Inflar un globo y soltarlo: el aire ocupa espacio y empuja.',
    explicacion:
      'La atmósfera es la capa de gases que rodea la Tierra: nitrógeno, oxígeno y un poco de dióxido de carbono y vapor de agua. Sus capas son tropósfera (donde vivimos y pasa el clima), estratósfera (con la capa de ozono que filtra los rayos del Sol), mesósfera, termósfera y exósfera. Cuanto más alto, menos aire.',
    ejercicios: [
      'Ordenar las capas de la atmósfera (6 min).',
      'Relacionar fenómenos del clima con la tropósfera (7 min).',
      'Explicar el aire en la altura (7 min).',
    ],
    juego:
      '«Capas en el aire»: cinco grupos, uno sobre otro (de pie, en sillas), representan las capas.',
    evaluacion: {
      hacer1: { que: 'Ordena las capas de la atmósfera', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Explica fenómenos del clima', medicion: 'niveles' },
      ser: { que: 'Cuida el aire que respiramos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El aire que nos cubre',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Ordena las capas desde la Tierra.'],
          rotulos: ['1.', '2.', '3.', '4.', '5.'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['¿Para qué sirve la capa de ozono?'],
          rotulos: ['Sirve para...'],
        },
      ],
      bitacora: 'Un fenómeno del clima de hoy: ________',
    },
    clave: [
      'tropósfera · estratósfera · mesósfera · termósfera · exósfera',
      'filtrar los rayos ultravioleta del Sol',
    ],
  },
  {
    id: 'cn6-renovables',
    tema: /conservaci[oó]n de la energ/i,
    titulo: 'Conservación de la energía y energías renovables',
    reto: '¿La energía se gasta o se transforma?',
    calentamiento: 'Frotar las manos: el movimiento se vuelve calor.',
    explicacion:
      'La energía no se crea ni se destruye: se transforma. En un foco, la eléctrica se vuelve luz y calor. Las energías renovables no se acaban: solar, eólica, hidráulica, biomasa. Las no renovables sí: petróleo, gas, carbón. Bolivia tiene parques solares (Uyuni, Oruro) y eólicos (Qollpana, Warnes).',
    ejercicios: [
      'Seguir la transformación de energía en tres aparatos (7 min).',
      'Clasificar fuentes renovables y no renovables (6 min).',
      'Proponer una energía renovable para la escuela (7 min).',
    ],
    juego:
      '«Cadena de transformaciones»: cada niño pasa la energía a la forma siguiente (sol, planta, comida, movimiento).',
    evaluacion: {
      hacer1: { que: 'Explica transformaciones de energía', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Clasifica fuentes renovables', medicion: 'conteo', meta: 6 },
      ser: { que: 'Ahorra energía en la escuela', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Energía que se transforma',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe en qué se transforma.'],
          columnas: ['Aparato', 'Entra', 'Sale'],
          filas: [
            ['Foco', '', ''],
            ['Licuadora', '', ''],
            ['Panel solar', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe dos renovables y dos no renovables.'],
          rotulos: ['Renovables:', 'No renovables:'],
        },
      ],
      bitacora: 'Una energía renovable de Bolivia: ________',
    },
    clave: [
      'eléctrica, luz y calor · eléctrica, movimiento · luz solar, electricidad',
      'solar, eólica · petróleo, gas',
    ],
  },
  {
    id: 'cn6-cuenca',
    tema: /cuenca/i,
    titulo: 'La cuenca, productora y reservorio de agua',
    reto: '¿De dónde viene el agua del grifo de tu casa?',
    calentamiento: 'Mostrar una foto de una laguna de altura y de un río.',
    explicacion:
      'La cuenca produce agua (lluvia, deshielo de glaciares, bofedales) y la guarda (lagos, represas, acuíferos). Los pisos ecológicos se conectan por el agua que baja de la montaña al llano. Si se destruyen bosques y bofedales de la parte alta, falta agua abajo.',
    ejercicios: [
      'Dibujar el recorrido del agua en la cuenca (8 min).',
      'Ubicar fuentes y reservorios de su región (6 min).',
      'Proponer cómo proteger la parte alta (6 min).',
    ],
    juego:
      '«De arriba abajo»: los niños pasan vasos de agua de la «montaña» al «llano» sin derramar.',
    evaluacion: {
      hacer1: { que: 'Explica cómo produce y guarda agua una cuenca', medicion: 'niveles' },
      hacer2: { que: 'Propone acciones de protección', medicion: 'conteo', meta: 3 },
      ser: { que: 'Cuida las fuentes de agua', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi cuenca',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Parte de la cuenca', 'Qué hay', 'Cómo la cuido'],
          filas: [
            ['Alta', '', ''],
            ['Media', '', ''],
            ['Baja', '', ''],
          ],
        },
      ],
      bitacora: 'La fuente de agua de mi casa: ________',
    },
    clave: [
      'glaciares y bofedales, no quemar · ríos y cultivos, no contaminar · llanos y lagunas, no botar basura',
    ],
  },
  {
    id: 'cn6-pubertad',
    tema: /^la pubertad:/i,
    titulo: 'La pubertad',
    reto: '¿Qué cambios notas en tu cuerpo y en tus emociones?',
    calentamiento: 'Escribir en un papel anónimo una pregunta sobre crecer y ponerla en una caja.',
    explicacion:
      'La pubertad es la etapa en que el cuerpo pasa de niño a adolescente, entre los 9 y 14 años, por las hormonas. Cambios físicos: crecimiento, vello, en las mujeres pechos y menstruación, en los hombres voz más grave. Cambios emocionales: más sensibilidad, necesidad de privacidad. Cada persona tiene su propio ritmo y todos merecen respeto.',
    ejercicios: [
      'Clasificar cambios físicos y emocionales (7 min).',
      'Responder preguntas anónimas de la caja (8 min).',
      'Escribir hábitos de higiene para esta etapa (5 min).',
    ],
    juego: '«Mito o verdad»: el maestro lee frases sobre la pubertad y el curso decide.',
    evaluacion: {
      hacer1: { que: 'Distingue cambios físicos y emocionales', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Explica hábitos de cuidado', medicion: 'niveles' },
      ser: { que: 'Respeta los cambios y el ritmo de los demás', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Estoy creciendo',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe físico o emocional.'],
          columnas: ['Cambio', 'Tipo'],
          filas: [
            ['Crecer de estatura', ''],
            ['Querer más privacidad', ''],
            ['Cambio de voz', ''],
            ['Sentirse más sensible', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe dos hábitos de higiene.'],
          rotulos: ['1.', '2.'],
        },
      ],
      bitacora: 'Una persona de confianza para hablar de esto: ________',
    },
    clave: [
      'físico · emocional · físico · emocional',
      'Por ejemplo: bañarse a diario · usar desodorante',
    ],
  },
  {
    id: 'cn6-reproduccion-humana',
    tema: /reproducci[oó]n humana/i,
    titulo: 'La reproducción humana y la salud sexual',
    reto: '¿Cómo empieza la vida de una persona?',
    calentamiento: 'Ver una línea de tiempo del embarazo mes a mes.',
    explicacion:
      'La reproducción humana empieza cuando un óvulo y un espermatozoide se unen (fecundación) y se forma un embrión que crece en el útero unos nueve meses. La salud sexual es cuidar el cuerpo, conocer los propios derechos, decir no a lo que incomoda y pedir ayuda ante cualquier abuso. Nadie puede tocar el cuerpo de otro sin permiso.',
    ejercicios: [
      'Ordenar las etapas del embarazo (7 min).',
      'Leer situaciones y decidir si respetan el cuerpo (7 min).',
      'Hacer la lista de a quién pedir ayuda (6 min).',
    ],
    juego:
      '«Semáforo del respeto»: el maestro lee situaciones y el curso muestra verde, amarillo o rojo.',
    evaluacion: {
      hacer1: { que: 'Explica la fecundación y el embarazo', medicion: 'niveles' },
      hacer2: { que: 'Reconoce situaciones de riesgo', medicion: 'conteo', meta: 4 },
      ser: { que: 'Habla del cuerpo con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La vida y el respeto',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Ordena: embrión, parto, fecundación, feto.'],
          rotulos: ['1.', '2.', '3.', '4.'],
        },
        {
          tipo: 'vf',
          instrucciones: ['Marca V o F.'],
          frases: [
            'Puedo decir no si algo me incomoda.',
            'Un secreto que me hace daño debo guardarlo.',
          ],
        },
      ],
      bitacora: 'Puedo pedir ayuda a: ________',
    },
    clave: ['fecundación · embrión · feto · parto', 'V · F'],
  },
  {
    id: 'cn6-drogas',
    tema: /drogas/i,
    titulo: 'Las drogas y sus efectos',
    reto: '¿Por qué alguien empieza a fumar o tomar?',
    calentamiento: 'Leer un anuncio de bebidas y ver qué promete.',
    explicacion:
      'Las drogas son sustancias que cambian el funcionamiento del cerebro: alcohol, tabaco, marihuana, inhalantes y otras. Causan dependencia (no poder dejarlas), dañan el hígado, los pulmones y la memoria, y afectan la familia y los estudios. Decir no, elegir buenos amigos y hablar con un adulto de confianza protege.',
    ejercicios: [
      'Relacionar cada droga con sus daños (7 min).',
      'Analizar por qué los anuncios hacen ver bien el alcohol (6 min).',
      'Practicar formas de decir no (7 min).',
    ],
    juego: '«Digo no»: en parejas, uno ofrece y el otro rechaza con una razón distinta cada vez.',
    evaluacion: {
      hacer1: { que: 'Explica efectos nocivos de las drogas', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Usa estrategias para decir no', medicion: 'niveles' },
      ser: { que: 'Elige hábitos sanos y apoya a sus compañeros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Elijo mi salud',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe un daño.'],
          columnas: ['Droga', 'Daño'],
          filas: [
            ['Alcohol', ''],
            ['Tabaco', ''],
            ['Inhalantes', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe dos formas de decir no.'],
          rotulos: ['1.', '2.'],
        },
      ],
      bitacora: 'Algo sano que me hace sentir bien: ________',
    },
    clave: [
      'hígado y cerebro · pulmones y corazón · neuronas y memoria',
      'Por ejemplo: «No, gracias, no me interesa» · cambiar de tema e irse',
    ],
  },
  {
    id: 'cn6-circuitos',
    tema: /circuitos/i,
    titulo: 'Circuitos eléctricos',
    reto: '¿Por qué se enciende un foco al apretar el interruptor?',
    calentamiento: 'Probar si una pila, un cable y un foquito encienden de distintas formas.',
    explicacion:
      'Un circuito eléctrico es un camino cerrado por donde pasa la electricidad: fuente (pila), conductor (cables), receptor (foco) e interruptor. Los materiales conductores dejan pasar la electricidad (metales); los aislantes no (plástico, madera, goma). Nunca se juega con los enchufes de la casa.',
    ejercicios: [
      'Armar un circuito simple con pila, cable y foco (8 min).',
      'Probar materiales conductores y aislantes (7 min).',
      'Dibujar el circuito con sus partes (5 min).',
    ],
    juego:
      '«Circuito humano»: tomados de la mano, el «foco» se enciende (levanta la mano) cuando el circuito está cerrado.',
    evaluacion: {
      hacer1: { que: 'Arma un circuito que funcione', medicion: 'cotejo' },
      hacer2: { que: 'Clasifica conductores y aislantes', medicion: 'conteo', meta: 6 },
      ser: { que: 'Usa la electricidad con seguridad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi circuito',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Predice y prueba.'],
          columnas: ['Material', 'Conductor o aislante'],
          filas: [
            ['Clip', ''],
            ['Goma', ''],
            ['Moneda', ''],
            ['Lápiz de madera', ''],
          ],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja tu circuito y nombra sus partes.'],
          cuadros: ['Mi circuito'],
        },
      ],
      bitacora: 'Un aislante que protege en mi casa: ________',
    },
    clave: [
      'conductor · aislante · conductor · aislante',
      'Pila, cable, foco e interruptor en un camino cerrado.',
    ],
  },
  {
    id: 'cn6-desastres',
    tema: /desastres/i,
    titulo: 'Amenaza, vulnerabilidad y riesgo',
    reto: '¿Por qué una misma lluvia destruye unas casas y otras no?',
    calentamiento: 'Comparar fotos de dos casas en la misma inundación.',
    explicacion:
      'Una amenaza es un fenómeno que puede causar daño (lluvia fuerte, sismo). La vulnerabilidad es qué tan expuestos o débiles estamos (casas en la orilla del río). El riesgo es la suma de ambos. El desastre pasa cuando no nos preparamos: por eso se dice que no son naturales. El mapa de amenazas y el plan de emergencia reducen el riesgo.',
    ejercicios: [
      'Identificar amenaza y vulnerabilidad en casos (7 min).',
      'Marcar en un croquis zonas de riesgo de la escuela (7 min).',
      'Elaborar un plan de emergencia familiar (6 min).',
    ],
    juego:
      '«Reducir el riesgo»: los grupos proponen acciones y el curso dice si bajan la amenaza o la vulnerabilidad.',
    evaluacion: {
      hacer1: { que: 'Distingue amenaza, vulnerabilidad y riesgo', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Elabora un plan de emergencia', medicion: 'niveles' },
      ser: { que: 'Participa con responsabilidad en la prevención', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Prevenimos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Analiza el caso: casas en la orilla de un río con lluvias fuertes.'],
          columnas: ['Concepto', 'En este caso'],
          filas: [
            ['Amenaza', ''],
            ['Vulnerabilidad', ''],
            ['Qué hacer', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Mi plan familiar.'],
          rotulos: ['Punto de encuentro:', 'Mochila con:', 'Teléfonos:'],
        },
      ],
      bitacora: 'El riesgo más grande de mi barrio: ________',
    },
    clave: [
      'lluvias fuertes · casas cerca del río · reubicar, muros, plan de evacuación',
      'Plan con lugar, mochila y teléfonos.',
    ],
  },
  {
    id: 'cn6-microorganismos',
    tema: /microorganismos/i,
    titulo: 'Los microorganismos y la salud',
    reto: '¿Todos los microbios son malos?',
    calentamiento:
      'Mostrar pan con moho (en bolsa cerrada) y yogur: los dos tienen microorganismos.',
    explicacion:
      'Los microorganismos son seres vivos tan pequeños que sólo se ven con microscopio: bacterias, hongos, protozoos. Algunos ayudan (el yogur, el pan, la digestión) y otros causan enfermedades. Los virus no son células: necesitan entrar a una para multiplicarse (gripe, COVID, sarampión). Se previenen con higiene, agua segura y vacunas.',
    ejercicios: [
      'Clasificar microorganismos útiles y dañinos (7 min).',
      'Observar moho con lupa en bolsa cerrada (6 min).',
      'Relacionar enfermedades con su prevención (7 min).',
    ],
    juego: '«Útil o dañino»: el maestro describe un microorganismo y el curso levanta la tarjeta.',
    evaluacion: {
      hacer1: { que: 'Distingue microorganismos útiles y dañinos', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Explica la prevención de enfermedades', medicion: 'niveles' },
      ser: { que: 'Cumple las normas de higiene', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Pequeños pero importantes',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe útil o dañino.'],
          columnas: ['Ejemplo', 'Tipo'],
          filas: [
            ['Bacterias del yogur', ''],
            ['Virus de la gripe', ''],
            ['Levadura del pan', ''],
            ['Parásitos del agua sucia', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe dos formas de prevenir.'],
          rotulos: ['1.', '2.'],
        },
      ],
      bitacora: 'Un alimento que se hace con microorganismos: ________',
    },
    clave: ['útil · dañino · útil · dañino', 'Por ejemplo: lavarse las manos · vacunarse'],
  },
  {
    id: 'cn6-cobertura',
    tema: /cobertura vegetal/i,
    titulo: 'La cobertura vegetal y el suelo',
    reto: '¿Qué protege al suelo cuando llueve fuerte?',
    calentamiento: 'Echar agua sobre una bandeja con tierra desnuda y otra con hojas.',
    explicacion:
      'La cobertura vegetal son las plantas que cubren el suelo: bosques, pastizales, matorrales, cultivos. Protegen de la erosión, guardan humedad y dan materia orgánica. Según el contexto: en el altiplano, pajonales y tolares; en valles, matorrales; en el oriente, bosques. Sin ella el suelo se desgasta y se vuelve desierto.',
    ejercicios: [
      'Experimento con y sin cobertura (8 min).',
      'Identificar la cobertura de su región (6 min).',
      'Proponer cómo recuperarla (6 min).',
    ],
    juego:
      '«El escudo verde»: un grupo es la lluvia y otro el suelo, que se protege con «hojas» de papel.',
    evaluacion: {
      hacer1: { que: 'Explica la función de la cobertura vegetal', medicion: 'niveles' },
      hacer2: { que: 'Propone acciones de recuperación', medicion: 'conteo', meta: 3 },
      ser: { que: 'Cuida las plantas de su entorno', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Suelo protegido',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Anota lo observado.'],
          columnas: ['Bandeja', 'Qué pasó con la tierra'],
          filas: [
            ['Sin plantas', ''],
            ['Con hojas', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe la cobertura vegetal de tu región.'],
          rotulos: ['Mi región tiene:'],
        },
      ],
      bitacora: 'Una planta que cubre el suelo cerca de mi casa: ________',
    },
    clave: [
      'se lavó y se fue con el agua · casi no se movió',
      'Por ejemplo: pajonal, matorral o bosque',
    ],
  },
  {
    id: 'cn6-niveles',
    tema: /niveles de organizaci/i,
    titulo: 'Niveles de organización biológica',
    reto: '¿Qué tienen en común un árbol y tú por dentro?',
    calentamiento: 'Mirar con lupa la piel de una cebolla.',
    explicacion:
      'Los seres vivos se organizan en niveles: célula (la unidad más pequeña con vida), tejido (células iguales juntas), órgano (tejidos que cumplen una función: corazón, hoja), sistema (órganos que trabajan juntos) y organismo. Así se forma desde una bacteria hasta una persona.',
    ejercicios: [
      'Observar células de cebolla con lupa o microscopio (8 min).',
      'Ordenar los niveles con ejemplos (6 min).',
      'Comparar niveles en una planta y en un animal (6 min).',
    ],
    juego:
      '«Construyo un organismo»: los niños se agrupan como células, tejidos, órganos y sistemas.',
    evaluacion: {
      hacer1: { que: 'Ordena los niveles de organización', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Da ejemplos de cada nivel', medicion: 'conteo', meta: 5 },
      ser: { que: 'Trabaja con cuidado con los materiales', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'De la célula al organismo',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe un ejemplo.'],
          columnas: ['Nivel', 'Ejemplo en una persona'],
          filas: [
            ['Célula', ''],
            ['Tejido', ''],
            ['Órgano', ''],
            ['Sistema', ''],
            ['Organismo', ''],
          ],
        },
      ],
      bitacora: 'Vi células de: ________',
    },
    clave: ['neurona · tejido muscular · corazón · sistema circulatorio · una persona'],
  },
  {
    id: 'cn6-nutricion',
    tema: /nutrici[oó]n/i,
    titulo: 'Nutrición para la salud integral',
    reto: '¿Qué nutrientes tiene un plato de sopa de quinua?',
    calentamiento: 'Leer la etiqueta nutricional de un producto.',
    explicacion:
      'Los nutrientes son: proteínas (forman el cuerpo: carne, huevo, tarwi), carbohidratos (energía: papa, arroz, maíz), grasas (energía de reserva, con moderación), vitaminas y minerales (protegen: frutas, verduras) y agua. Cada cultura tiene comidas nutritivas: quinua, chuño, charque, yuca, pescado. El exceso de azúcar y sal enferma.',
    ejercicios: [
      'Clasificar alimentos por su nutriente principal (7 min).',
      'Leer una etiqueta y encontrar azúcar y sal (6 min).',
      'Planificar un menú con comidas de su región (7 min).',
    ],
    juego:
      '«El nutriente escondido»: el maestro dice un alimento y los grupos dicen su nutriente principal.',
    evaluacion: {
      hacer1: { que: 'Clasifica alimentos por nutrientes', medicion: 'conteo', meta: 8 },
      hacer2: { que: 'Elabora un menú equilibrado de su contexto', medicion: 'niveles' },
      ser: { que: 'Valora las comidas de su cultura', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Me nutro',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe el nutriente principal.'],
          columnas: ['Alimento', 'Nutriente'],
          filas: [
            ['Tarwi', ''],
            ['Chuño', ''],
            ['Naranja', ''],
            ['Aceite', ''],
            ['Charque', ''],
          ],
        },
      ],
      bitacora: 'Una comida nutritiva de mi familia: ________',
    },
    clave: ['proteína · carbohidrato · vitaminas · grasa · proteína'],
  },
  {
    id: 'cn6-reproduccion-plantas',
    tema: /reproducci[oó]n de plantas/i,
    titulo: 'Reproducción de plantas y agricultura orgánica',
    reto: '¿Todas las plantas nacen de semillas?',
    calentamiento: 'Poner un diente de ajo, una papa y una semilla de frejol en algodón húmedo.',
    explicacion:
      'Las plantas se reproducen por semillas (sexual: frejol, maíz) o por partes de la planta (asexual: papa por tubérculo, ajo por bulbo, caña por esqueje). Las semillas certificadas garantizan buena calidad. La agricultura orgánica no usa químicos: abona con compost, rota cultivos y controla plagas con plantas repelentes.',
    ejercicios: [
      'Clasificar reproducción sexual y asexual (7 min).',
      'Dibujar las partes de una semilla (6 min).',
      'Proponer un huerto orgánico escolar (7 min).',
    ],
    juego: '«Semilla o esqueje»: el maestro muestra plantas y el curso dice cómo se reproducen.',
    evaluacion: {
      hacer1: { que: 'Clasifica formas de reproducción de plantas', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Explica la agricultura orgánica', medicion: 'niveles' },
      ser: { que: 'Cuida el huerto y las plantas', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Las plantas se reproducen',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe sexual o asexual y cómo.'],
          columnas: ['Planta', 'Tipo', 'Cómo'],
          filas: [
            ['Frejol', '', ''],
            ['Papa', '', ''],
            ['Ajo', '', ''],
            ['Maíz', '', ''],
          ],
        },
      ],
      bitacora: 'Lo que pondría en el huerto escolar: ________',
    },
    clave: ['sexual, semilla · asexual, tubérculo · asexual, bulbo · sexual, semilla'],
  },
  {
    id: 'cn6-sistemas-agua',
    tema: /sistemas de agua/i,
    titulo: 'Sistemas de agua convencionales y alternativos',
    reto: '¿Cómo llega el agua a las comunidades sin cañería?',
    calentamiento:
      'Mostrar fotos de un grifo, un pozo, un tanque de cosecha de lluvia y un atajado.',
    explicacion:
      'Los sistemas convencionales llevan agua por cañerías desde una planta de tratamiento. Los alternativos se usan donde no hay red: cosecha de agua de lluvia (canaletas y tanques), pozos, atajados, bombas solares, filtros caseros. Todos necesitan mantenimiento y que el agua sea segura.',
    ejercicios: [
      'Comparar sistemas convencionales y alternativos (7 min).',
      'Diseñar una cosecha de agua de lluvia para la escuela (8 min).',
      'Calcular cuánta agua junta un techo (5 min).',
    ],
    juego: '«Ingenieros del agua»: cada grupo elige un sistema para una comunidad y lo defiende.',
    evaluacion: {
      hacer1: { que: 'Compara sistemas de agua', medicion: 'niveles' },
      hacer2: { que: 'Diseña un sistema alternativo', medicion: 'niveles' },
      ser: { que: 'Usa y cuida el agua con responsabilidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Agua para todos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Sistema', 'Cómo funciona', 'Dónde sirve'],
          filas: [
            ['Red de cañerías', '', ''],
            ['Cosecha de lluvia', '', ''],
            ['Pozo', '', ''],
          ],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja tu sistema de cosecha de lluvia.'],
          cuadros: ['Mi diseño'],
        },
      ],
      bitacora: 'El sistema de agua de mi casa: ________',
    },
    clave: [
      'tubos desde una planta, ciudades · canaletas y tanque, lugares con lluvia · agua subterránea, campo',
      'Techo, canaleta, tubo y tanque tapado.',
    ],
  },
]

export const GUIAS_CIENCIAS_NATURALES = { 1: N1, 2: N2, 3: N3, 4: N4, 5: N5, 6: N6 }

export const FAMILIA_CIENCIAS_NATURALES = {
  id: 'ciencias-naturales',
  nombre: 'Ciencias Naturales',
  area: /ciencias naturales/i,
  grados: [1, 2, 3, 4, 5, 6],
  // `grado` lo pasa familiaDeTema (index.js); sin él, vale cualquier grado.
  temas: {
    test: (tema, grado) =>
      (GUIAS_CIENCIAS_NATURALES[grado] ?? Object.values(GUIAS_CIENCIAS_NATURALES).flat()).some(
        (g) => g.tema.test(tema),
      ),
  },
  molde: MOLDES.ciencias,
  deporte: false,
  lugar: 'aula',
  rotulos: { calentamiento: 'Pregunta y predicción', planB: 'Si falta tiempo' },
}
