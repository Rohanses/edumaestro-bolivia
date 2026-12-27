import { MOLDES } from './moldes.js'

/**
 * Ciencias Naturales · Primaria (27-12-2026): tercera familia de aula, después
 * de Matemática y Comunicación. Pedido del dueño: «iguala todo» con lo que ya
 * tenía Educación Física (guía de cada clase, página del cuadernillo y su
 * evaluación).
 *
 * DE DÓNDE SALEN. Los títulos del catálogo de 4.° a 6.°: Planes y Programas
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

export const GUIAS_CIENCIAS_NATURALES = { 4: N4, 5: N5, 6: N6 }

export const FAMILIA_CIENCIAS_NATURALES = {
  id: 'ciencias-naturales',
  nombre: 'Ciencias Naturales',
  area: /ciencias naturales/i,
  grados: [4, 5, 6],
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
