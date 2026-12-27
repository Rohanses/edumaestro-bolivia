import { MOLDES } from './moldes.js'

/**
 * Ciencias Sociales · Primaria (27-12-2026): cuarta familia de aula, después
 * de Matemática, Comunicación y Ciencias Naturales. Pedido del dueño: «iguala
 * todo» con lo que ya tenía Educación Física.
 *
 * DE DÓNDE SALEN. Los títulos del catálogo de 4.° a 6.°: Planes y Programas
 * 2023 (RM 1040/2022), la Ampliación 2026 y los que completan los 12 temas por
 * trimestre. Una guía por contenido, aunque el catálogo lo escriba de varias
 * maneras.
 *
 * LA CLASE. Pregunta disparadora, explicación con fechas, lugares y personas
 * concretas, trabajo con mapa, línea de tiempo o fuente, juego y la página del
 * cuadernillo (molde «sociales»). Los temas de historia y de política se
 * cuentan con hechos verificables y con lo que dice la Constitución, nunca con
 * la opinión de un partido: el debate del juego se hace con argumentos de los
 * dos lados. Los temas de violencia y trata siempre dicen a quién pedir ayuda.
 */

const PLAN_B =
  'Si falta tiempo, el juego se hace en 5 minutos con todo el curso y la página del cuadernillo se termina de tarea. La explicación no se recorta.'

const S4 = [
  {
    id: 'cs4-ubicacion',
    tema: /ubicaci[oó]n geogr/i,
    titulo: 'Ubicación geográfica de Bolivia',
    reto: '¿Con qué países limita Bolivia?',
    calentamiento: 'Mirar el mapa de Sudamérica y buscar Bolivia sin ayuda.',
    explicacion:
      'Bolivia está en el centro de Sudamérica y no tiene salida al mar. Limita al norte y este con Brasil, al sudeste con Paraguay, al sur con Argentina, al sudoeste con Chile y al oeste con Perú. Tiene 9 departamentos y una superficie de 1.098.581 km². Se ubica con los puntos cardinales y las coordenadas.',
    ejercicios: [
      'Ubicar Bolivia y sus vecinos en el mapa (7 min).',
      'Escribir los límites con los puntos cardinales (6 min).',
      'Ubicar los 9 departamentos (7 min).',
    ],
    juego:
      '«La brújula humana»: el maestro dice un país y el curso señala hacia dónde queda desde Bolivia.',
    evaluacion: {
      hacer1: { que: 'Nombra los países limítrofes', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Ubica Bolivia con los puntos cardinales', medicion: 'niveles' },
      ser: { que: 'Valora su país y a los países vecinos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Bolivia en el mapa',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe el país.'],
          columnas: ['Punto cardinal', 'País'],
          filas: [
            ['Norte y este', ''],
            ['Sudeste', ''],
            ['Sur', ''],
            ['Sudoeste', ''],
            ['Oeste', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tres departamentos de Bolivia.'],
          rotulos: ['1.', '2.', '3.'],
        },
      ],
      bitacora: 'Mi departamento limita con: ________',
    },
    clave: ['Brasil · Paraguay · Argentina · Chile · Perú', 'Por ejemplo: La Paz, Oruro, Potosí'],
  },
  {
    id: 'cs4-actividades-economicas',
    tema: /^actividades econ/i,
    titulo: 'Actividades económicas',
    reto: '¿Qué trabajos hay en tu familia?',
    calentamiento: 'Seguir el camino del pan: trigo, molino, panadería, tienda.',
    explicacion:
      'Las actividades económicas producen bienes y servicios. Primarias: sacan recursos de la naturaleza (agricultura, ganadería, minería, pesca). Secundarias: transforman la materia prima (fábricas, artesanía, panadería). Terciarias: dan servicios (comercio, transporte, salud, educación, turismo).',
    ejercicios: [
      'Clasificar trabajos en primarios, secundarios y terciarios (7 min).',
      'Seguir la cadena de un producto de la región (7 min).',
      'Entrevistar en la clase sobre trabajos de la familia (6 min).',
    ],
    juego: '«¿En qué sector trabajo?»: un niño hace mímica de un oficio y el curso dice el sector.',
    evaluacion: {
      hacer1: { que: 'Clasifica actividades por sector', medicion: 'conteo', meta: 8 },
      hacer2: { que: 'Explica la cadena de un producto', medicion: 'niveles' },
      ser: { que: 'Valora todos los trabajos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Trabajos de mi región',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe primaria, secundaria o terciaria.'],
          columnas: ['Actividad', 'Sector'],
          filas: [
            ['Cultivar papa', ''],
            ['Hacer chuño en fábrica', ''],
            ['Vender en el mercado', ''],
            ['Sacar estaño', ''],
            ['Ser maestro', ''],
          ],
        },
      ],
      bitacora: 'Un trabajo de mi familia y su sector: ________',
    },
    clave: ['primaria · secundaria · terciaria · primaria · terciaria'],
  },
  {
    id: 'cs4-recursos',
    tema: /aprovechamiento sustentable/i,
    titulo: 'Aprovechamiento sustentable de los recursos',
    reto: '¿Qué pasará si se corta un árbol y no se planta otro?',
    calentamiento: 'Nombrar recursos naturales de su departamento.',
    explicacion:
      'Los recursos naturales son lo que nos da la Madre Tierra: agua, suelo, bosques, minerales, gas. Pueden ser renovables (se recuperan: agua, bosques si se cuidan) y no renovables (se acaban: minerales, gas). Aprovecharlos de forma sustentable es usarlos sin agotarlos para que las próximas generaciones también los tengan.',
    ejercicios: [
      'Clasificar recursos en renovables y no renovables (6 min).',
      'Ubicar recursos de su departamento en el mapa (7 min).',
      'Proponer usos sustentables (7 min).',
    ],
    juego:
      '«El bosque compartido»: hay 20 fichas (árboles); cada ronda los grupos sacan y el maestro repone sólo la mitad: ¿qué pasa?',
    evaluacion: {
      hacer1: { que: 'Clasifica recursos renovables y no renovables', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Propone formas de uso sustentable', medicion: 'conteo', meta: 3 },
      ser: { que: 'Usa los recursos con responsabilidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Usar sin agotar',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe renovable o no renovable.'],
          columnas: ['Recurso', 'Tipo'],
          filas: [
            ['Agua', ''],
            ['Estaño', ''],
            ['Bosque', ''],
            ['Gas natural', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe dos formas de usar un recurso sin agotarlo.'],
          rotulos: ['1.', '2.'],
        },
      ],
      bitacora: 'Un recurso natural de mi departamento: ________',
    },
    clave: [
      'renovable · no renovable · renovable · no renovable',
      'Por ejemplo: reforestar · no desperdiciar agua',
    ],
  },
  {
    id: 'cs4-migracion',
    tema: /migraci[oó]n/i,
    titulo: 'La migración en Bolivia',
    reto: '¿Tu familia vino de otro lugar?',
    calentamiento: 'Marcar en el mapa de dónde vienen las familias del curso.',
    explicacion:
      'Migrar es irse a vivir a otro lugar. Puede ser del campo a la ciudad o a otro país. Causas: buscar trabajo, estudio, salud, o por sequías y desastres. Consecuencias: las ciudades crecen, el campo pierde población, las familias se separan y se mezclan culturas. Quienes migran merecen respeto.',
    ejercicios: [
      'Hacer un mapa de la migración del curso (7 min).',
      'Clasificar causas y consecuencias (7 min).',
      'Leer el testimonio de una familia migrante (6 min).',
    ],
    juego:
      '«El viaje»: los niños se mueven de un rincón (campo) a otro (ciudad) según las causas que lee el maestro.',
    evaluacion: {
      hacer1: { que: 'Explica causas de la migración', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Explica consecuencias de la migración', medicion: 'conteo', meta: 3 },
      ser: { que: 'Respeta a las personas migrantes', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'De un lugar a otro',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Causas de la migración', 'Consecuencias'],
          filas: [
            ['', ''],
            ['', ''],
            ['', ''],
          ],
        },
      ],
      bitacora: 'Mi familia vino de: ________',
    },
    clave: [
      'trabajo, estudio, sequía · crecen las ciudades, el campo se vacía, se mezclan culturas',
    ],
  },
  {
    id: 'cs4-turismo',
    tema: /tur[ií]stic|turismo/i,
    titulo: 'El turismo en nuestro departamento',
    reto: '¿Qué lugar de tu departamento mostrarías a un visitante?',
    calentamiento: 'Mostrar fotos del Salar de Uyuni, el Titicaca, Samaipata y Sucre.',
    explicacion:
      'El turismo es visitar lugares por descanso o para conocer. Atrae visitantes por la naturaleza (salares, lagos, parques), la historia (ciudades coloniales, ruinas como Tiwanaku) y la cultura (fiestas, comidas). Es una actividad económica que da trabajo (guías, hoteles, artesanos), pero hay que cuidar los lugares.',
    ejercicios: [
      'Hacer una lista de lugares turísticos del departamento (7 min).',
      'Clasificar en naturales, históricos y culturales (6 min).',
      'Diseñar un folleto turístico (7 min).',
    ],
    juego:
      '«Guía turístico»: cada grupo presenta un lugar en un minuto como si guiara a visitantes.',
    evaluacion: {
      hacer1: { que: 'Identifica lugares turísticos de su región', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Elabora un folleto turístico', medicion: 'niveles' },
      ser: { que: 'Cuida los lugares que visita', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Visita mi departamento',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe tres lugares de tu departamento.'],
          columnas: ['Lugar', 'Natural, histórico o cultural'],
          filas: [
            ['', ''],
            ['', ''],
            ['', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe una frase para invitar a los turistas.'],
          rotulos: ['Ven a...'],
        },
      ],
      bitacora: 'El lugar que más me gusta: ________',
    },
    clave: [
      'Lugares reales del departamento bien clasificados.',
      'Una invitación corta y atractiva.',
    ],
  },
  {
    id: 'cs4-complementariedad',
    tema: /complementariedad/i,
    titulo: 'Complementariedad y reciprocidad',
    reto: '¿Qué es el ayni?',
    calentamiento: 'Hacer una torre de vasos: nadie puede tocar dos vasos seguidos.',
    explicacion:
      'La complementariedad es que todos aportan algo distinto y juntos se completan. La reciprocidad es devolver la ayuda recibida. En nuestras comunidades existen el ayni (hoy te ayudo, mañana me ayudas), la minka (trabajo comunal para todos) y la faena. Así se construyen caminos, escuelas y se cosecha.',
    ejercicios: [
      'Leer un caso de ayni y explicarlo (6 min).',
      'Comparar ayni, minka y faena (7 min).',
      'Proponer una minka para el curso (7 min).',
    ],
    juego: '«La cosecha en ayni»: los grupos se ayudan por turnos a «cosechar» tarjetas.',
    evaluacion: {
      hacer1: { que: 'Explica el ayni y la minka', medicion: 'niveles' },
      hacer2: { que: 'Propone una acción comunitaria', medicion: 'niveles' },
      ser: { que: 'Ayuda a sus compañeros sin esperar nada a cambio', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Juntos nos completamos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Práctica', 'Qué es'],
          filas: [
            ['Ayni', ''],
            ['Minka', ''],
            ['Faena', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['¿Qué minka haríamos en el curso?'],
          rotulos: ['Nuestra minka:'],
        },
      ],
      bitacora: 'Una vez que ayudé y me ayudaron: ________',
    },
    clave: [
      'ayuda que se devuelve · trabajo para el bien común · trabajo comunal',
      'Por ejemplo: limpiar el aula, sembrar el huerto',
    ],
  },
  {
    id: 'cs4-derechos-ninez',
    tema: /vida libre de violencia|derechos de la niñez/i,
    titulo: 'Los derechos de la niña y el niño',
    reto: '¿Qué necesita un niño para crecer feliz?',
    calentamiento: 'Hacer una lluvia de ideas: «Todo niño tiene derecho a...».',
    explicacion:
      'Las niñas y los niños tienen derechos: a la vida, la salud, la educación, el juego, un nombre, una familia, opinar y vivir sin violencia. El Código Niña, Niño y Adolescente (Ley 548) los protege. Si un derecho no se cumple se puede pedir ayuda a la Defensoría de la Niñez y Adolescencia de cada municipio.',
    ejercicios: [
      'Relacionar situaciones con el derecho que se cumple o no (7 min).',
      'Hacer un cartel de derechos (7 min).',
      'Escribir a quién acudir si un derecho se vulnera (6 min).',
    ],
    juego:
      '«Derechos en juego»: los grupos sacan una tarjeta de situación y deciden qué derecho está en juego.',
    evaluacion: {
      hacer1: { que: 'Reconoce sus derechos', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Identifica a quién acudir', medicion: 'niveles' },
      ser: { que: 'Respeta los derechos de los demás', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mis derechos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe el derecho.'],
          columnas: ['Situación', 'Derecho'],
          filas: [
            ['Ir a la escuela', ''],
            ['Ir al médico', ''],
            ['Jugar en el recreo', ''],
            ['Que no me peguen', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['¿A quién acudo si me tratan mal?'],
          rotulos: ['Acudo a:'],
        },
      ],
      bitacora: 'El derecho más importante para mí: ________',
    },
    clave: [
      'educación · salud · juego · vida sin violencia',
      'familia, maestro, Defensoría de la Niñez',
    ],
  },
  {
    id: 'cs4-derechos-madre-tierra',
    tema: /derechos reconocidos|deforestaci/i,
    titulo: 'Los derechos de la Madre Tierra',
    reto: '¿La naturaleza también tiene derechos?',
    calentamiento: 'Mostrar fotos de un bosque y de un bosque quemado.',
    explicacion:
      'En Bolivia la Ley 071 reconoce derechos a la Madre Tierra: a la vida, a la diversidad, al agua, al aire limpio, al equilibrio, a ser restaurada y a vivir libre de contaminación. La deforestación (tala y quema de bosques) va contra esos derechos: se pierden animales, agua y suelo.',
    ejercicios: [
      'Leer los derechos de la Madre Tierra (6 min).',
      'Relacionar problemas con el derecho afectado (7 min).',
      'Proponer acciones contra la deforestación (7 min).',
    ],
    juego:
      '«Defensores de la Madre Tierra»: cada grupo defiende un derecho con un ejemplo de su región.',
    evaluacion: {
      hacer1: { que: 'Nombra derechos de la Madre Tierra', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Propone acciones de cuidado', medicion: 'conteo', meta: 3 },
      ser: { que: 'Cuida la naturaleza de su entorno', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La Madre Tierra tiene derechos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe el derecho que se afecta.'],
          columnas: ['Problema', 'Derecho'],
          filas: [
            ['Quema de bosques', ''],
            ['Basura en el río', ''],
            ['Humo de fábricas', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe dos acciones contra la deforestación.'],
          rotulos: ['1.', '2.'],
        },
      ],
      bitacora: 'Cómo cuido la Madre Tierra: ________',
    },
    clave: [
      'a la vida y la diversidad · al agua · al aire limpio',
      'Por ejemplo: no chaquear · plantar árboles',
    ],
  },
  {
    id: 'cs4-despatriarcalizacion',
    tema: /despatriarcalizaci|roles y funciones compartidas/i,
    titulo: 'Igualdad entre mujeres y hombres',
    reto: '¿Hay tareas de la casa sólo para mujeres o sólo para hombres?',
    calentamiento: 'Hacer una lista de las tareas de la casa y quién las hace.',
    explicacion:
      'Mujeres y hombres tienen los mismos derechos y capacidades. Despatriarcalizar es dejar atrás la idea de que unos mandan y otros obedecen por ser hombre o mujer. En la casa, la escuela y la comunidad las tareas se comparten: cocinar, limpiar, cuidar, decidir y dirigir.',
    ejercicios: [
      'Revisar la lista de tareas de casa y repartirlas mejor (7 min).',
      'Leer situaciones y decidir si son justas (7 min).',
      'Proponer un acuerdo del curso (6 min).',
    ],
    juego: '«Cambio de roles»: el maestro nombra una tarea y todos la imitan, niñas y niños.',
    evaluacion: {
      hacer1: { que: 'Reconoce situaciones de desigualdad', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Propone repartir tareas', medicion: 'niveles' },
      ser: { que: 'Trata con igualdad a niñas y niños', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Compartimos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe quién puede hacerla.'],
          columnas: ['Tarea', 'Quién'],
          filas: [
            ['Cocinar', ''],
            ['Arreglar un enchufe', ''],
            ['Cuidar a un bebé', ''],
            ['Ser dirigente', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Una tarea que haré esta semana en casa.'],
          rotulos: ['Yo haré:'],
        },
      ],
      bitacora: 'Un acuerdo de igualdad del curso: ________',
    },
    clave: ['todos · todos · todos · todos', 'Una tarea doméstica concreta.'],
  },
  {
    id: 'cs4-aniversario',
    tema: /aniversario|efem[eé]rides/i,
    titulo: 'El aniversario del departamento',
    reto: '¿Cuándo es el aniversario de tu departamento y por qué se celebra?',
    calentamiento: 'Escuchar el himno o una canción del departamento.',
    explicacion:
      'Cada departamento celebra su aniversario: La Paz 16 de julio, Chuquisaca 25 de mayo, Cochabamba 14 de septiembre, Santa Cruz 24 de septiembre, Potosí 10 de noviembre, Oruro 10 de febrero, Tarija 15 de abril, Beni 18 de noviembre y Pando 24 de septiembre. Las efemérides locales recuerdan hechos y personajes del municipio.',
    ejercicios: [
      'Leer la historia del aniversario del departamento (7 min).',
      'Hacer una línea de tiempo de efemérides locales (7 min).',
      'Preparar un número para el acto (6 min).',
    ],
    juego:
      '«¿Qué se celebra?»: el maestro dice una fecha y los grupos dicen qué departamento cumple años.',
    evaluacion: {
      hacer1: { que: 'Explica por qué se celebra el aniversario', medicion: 'niveles' },
      hacer2: { que: 'Ordena efemérides en una línea de tiempo', medicion: 'conteo', meta: 4 },
      ser: { que: 'Participa con respeto en los actos cívicos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi departamento cumple años',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa.'],
          rotulos: ['Mi departamento:', 'Su aniversario es el:', 'Se recuerda:', 'Un personaje:'],
        },
      ],
      bitacora: 'Cómo celebramos el aniversario en mi familia: ________',
    },
    clave: ['Datos reales del departamento, con fecha y hecho que se recuerda.'],
  },
  {
    id: 'cs4-poder',
    tema: /ejercicio del poder y la toma/i,
    titulo: 'Las decisiones en la comunidad',
    reto: '¿Cómo se decide algo que nos afecta a todos?',
    calentamiento: 'Votar a mano alzada el juego del recreo y luego preguntar: ¿todos opinaron?',
    explicacion:
      'En la comunidad las decisiones se toman en asambleas, cabildos, reuniones vecinales o con autoridades elegidas. Un buen ejercicio del poder escucha a todos, rinde cuentas y busca el bien común. En el curso también hay autoridades (presidente del curso) y decisiones por consenso o votación.',
    ejercicios: [
      'Comparar decidir por votación y por consenso (7 min).',
      'Simular una asamblea del curso (8 min).',
      'Escribir las cualidades de una buena autoridad (5 min).',
    ],
    juego: '«La asamblea»: el curso decide un tema real con turnos de palabra y una votación.',
    evaluacion: {
      hacer1: { que: 'Participa en la toma de decisiones', medicion: 'cotejo' },
      hacer2: { que: 'Explica cualidades de una buena autoridad', medicion: 'conteo', meta: 3 },
      ser: { que: 'Respeta la opinión de la mayoría y de la minoría', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Decidimos juntos',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tres cualidades de una buena autoridad.'],
          rotulos: ['1.', '2.', '3.'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['¿Qué decidió hoy el curso y cómo?'],
          rotulos: ['Decidimos:', 'Cómo:'],
        },
      ],
      bitacora: 'Una autoridad de mi comunidad: ________',
    },
    clave: [
      'Por ejemplo: escucha · es honesta · rinde cuentas',
      'La decisión real y si fue por votación o consenso.',
    ],
  },
  {
    id: 'cs4-gobernacion',
    tema: /gobierno (aut[oó]nomo )?departamental|[oó]rganos del gobierno/i,
    titulo: 'El Gobierno Autónomo Departamental',
    reto: '¿Quién se encarga de los caminos y hospitales de tu departamento?',
    calentamiento: 'Nombrar autoridades que conocen: alcalde, gobernador, presidente.',
    explicacion:
      'Cada departamento tiene un Gobierno Autónomo Departamental con dos órganos: el Ejecutivo, dirigido por el Gobernador o la Gobernadora (ejecuta obras y servicios), y la Asamblea Legislativa Departamental, con asambleístas (hace leyes departamentales y fiscaliza). Se eligen por voto. Apoyan las actividades económicas: caminos, riego, electrificación.',
    ejercicios: [
      'Completar el esquema de los dos órganos (7 min).',
      'Relacionar obras con quién las hace (6 min).',
      'Investigar el nombre de la autoridad actual (7 min).',
    ],
    juego:
      '«¿Quién lo hace?»: el maestro nombra una tarea y los grupos dicen si es del Gobernador o de la Asamblea.',
    evaluacion: {
      hacer1: { que: 'Nombra los órganos de la Gobernación', medicion: 'conteo', meta: 2 },
      hacer2: { que: 'Explica la función de cada órgano', medicion: 'niveles' },
      ser: { que: 'Valora la participación ciudadana', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi Gobernación',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Órgano', 'Quién lo dirige', 'Qué hace'],
          filas: [
            ['Ejecutivo', '', ''],
            ['Legislativo', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe una obra de la Gobernación en tu región.'],
          rotulos: ['Obra:'],
        },
      ],
      bitacora: 'Mi departamento se llama: ________',
    },
    clave: [
      'Gobernador o Gobernadora, obras y servicios · Asamblea Legislativa Departamental, leyes y fiscalización',
      'Una obra real del departamento.',
    ],
  },
  {
    id: 'cs4-discriminacion',
    tema: /discriminaci/i,
    titulo: 'El respeto a la diversidad',
    reto: '¿Alguna vez te dejaron de lado por ser diferente?',
    calentamiento:
      '«Todos los que...»: cambian de lugar los que usan lentes, los que hablan aymara, los que tienen hermanos.',
    explicacion:
      'Todas las personas somos diferentes (idioma, color de piel, origen, religión, discapacidad) y valemos lo mismo. Discriminar es tratar mal o excluir a alguien por ser diferente. En Bolivia la Ley 045 sanciona el racismo y toda forma de discriminación. Rechazarla es incluir, defender y no burlarse.',
    ejercicios: [
      'Leer situaciones y decidir si hay discriminación (7 min).',
      'Proponer qué hacer en cada caso (7 min).',
      'Escribir un compromiso de respeto (6 min).',
    ],
    juego:
      '«La red de las diferencias»: cada niño dice algo que lo hace único y pasa la lana a otro.',
    evaluacion: {
      hacer1: { que: 'Reconoce situaciones de discriminación', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Propone cómo actuar ante la discriminación', medicion: 'niveles' },
      ser: { que: 'Incluye a todos en sus juegos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Diferentes y valiosos',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V si es discriminación.'],
          frases: [
            'No dejar jugar a alguien por su ropa.',
            'Pedir turno para hablar.',
            'Burlarse de cómo habla alguien.',
            'Invitar a quien está solo.',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Mi compromiso de respeto.'],
          rotulos: ['Me comprometo a:'],
        },
      ],
      bitacora: 'Algo que me hace único: ________',
    },
    clave: ['V · F · V · F', 'Un compromiso concreto de inclusión.'],
  },
  {
    id: 'cs4-diversidad',
    tema: /diversidad cultural/i,
    titulo: 'La diversidad cultural',
    reto: '¿Cuántas culturas hay en tu curso?',
    calentamiento: 'Decir cómo se saluda en distintos idiomas de Bolivia.',
    explicacion:
      'Bolivia es un Estado Plurinacional: conviven 36 naciones y pueblos indígena originario campesinos, además de afrobolivianos e interculturales, con sus idiomas, vestimentas, comidas y fiestas. El sentido de pertenencia es sentirse parte de una familia, una comunidad y un país, valorando lo propio y lo de los demás.',
    ejercicios: [
      'Hacer un mapa de las culturas del curso (7 min).',
      'Comparar costumbres de dos culturas (7 min).',
      'Escribir qué los hace sentirse parte de su comunidad (6 min).',
    ],
    juego:
      '«La feria de culturas»: cada grupo presenta una comida, una prenda y un saludo de una cultura.',
    evaluacion: {
      hacer1: { que: 'Reconoce culturas de Bolivia', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Explica su sentido de pertenencia', medicion: 'niveles' },
      ser: { que: 'Valora las culturas de sus compañeros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Somos diversos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa sobre dos culturas.'],
          columnas: ['Cultura', 'Idioma', 'Una costumbre'],
          filas: [
            ['', '', ''],
            ['', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Me siento parte de mi comunidad porque...'],
          rotulos: ['Porque...'],
        },
      ],
      bitacora: 'Una costumbre de mi familia: ________',
    },
    clave: [
      'Por ejemplo: aymara, aymara, Año Nuevo Andino · guaraní, guaraní, Arete Guasu',
      'Una razón personal.',
    ],
  },
  {
    id: 'cs4-fechas-civicas',
    tema: /fechas c[ií]vicas/i,
    titulo: 'Fechas cívicas del Estado Plurinacional',
    reto: '¿Por qué no hay clases el 6 de agosto?',
    calentamiento: 'Ordenar tarjetas con fechas del calendario escolar.',
    explicacion:
      'Las fechas cívicas recuerdan hechos importantes: 22 de enero (Estado Plurinacional), 23 de marzo (Día del Mar), 1 de mayo (Día del Trabajo), 6 de agosto (Independencia, 1825), 12 de octubre (Día de la Descolonización). En los actos se canta el himno con respeto y se honran los símbolos patrios.',
    ejercicios: [
      'Ordenar fechas cívicas en una línea de tiempo del año (7 min).',
      'Relacionar cada fecha con su hecho (7 min).',
      'Preparar un mensaje para el próximo acto (6 min).',
    ],
    juego:
      '«El calendario vivo»: cada niño tiene una fecha y el curso se ordena de enero a diciembre.',
    evaluacion: {
      hacer1: { que: 'Relaciona fechas cívicas con su hecho', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Explica por qué se recuerdan', medicion: 'niveles' },
      ser: { que: 'Respeta los símbolos patrios', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Fechas que recordamos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe qué se recuerda.'],
          columnas: ['Fecha', 'Se recuerda'],
          filas: [
            ['22 de enero', ''],
            ['23 de marzo', ''],
            ['6 de agosto', ''],
            ['12 de octubre', ''],
          ],
        },
      ],
      bitacora: 'La fecha cívica que más me gusta: ________',
    },
    clave: ['Estado Plurinacional · Día del Mar · Independencia · Día de la Descolonización'],
  },
  {
    id: 'cs4-identidad',
    tema: /identidad cultural/i,
    titulo: 'Identidad cultural: danzas de la región',
    reto: '¿Qué danza bailan en las fiestas de tu región?',
    calentamiento: 'Escuchar ritmos de morenada, caporales, chovena y cueca, y adivinar cuál es.',
    explicacion:
      'La identidad cultural es lo que nos hace parte de un pueblo: idioma, música, danzas, vestimenta, comidas y fiestas. Bolivia tiene danzas de cada región: morenada y diablada (altiplano), cueca y tinku (valles y Potosí), taquirari y chovena (oriente), chacarera (Chaco). El Carnaval de Oruro es Patrimonio de la Humanidad.',
    ejercicios: [
      'Relacionar danzas con su región (7 min).',
      'Describir la vestimenta de una danza (6 min).',
      'Aprender un paso básico de una danza local (7 min).',
    ],
    juego: '«¿De dónde es esta danza?»: suena la música y los grupos van al cartel de la región.',
    evaluacion: {
      hacer1: { que: 'Relaciona danzas con su región', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Describe una manifestación cultural', medicion: 'niveles' },
      ser: { que: 'Valora las danzas de todas las regiones', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Bailamos nuestra identidad',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe la región.'],
          columnas: ['Danza', 'Región'],
          filas: [
            ['Morenada', ''],
            ['Taquirari', ''],
            ['Cueca', ''],
            ['Tinku', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Describe una fiesta de tu región.'],
          rotulos: ['Fiesta:', 'Cuándo:', 'Qué se hace:'],
        },
      ],
      bitacora: 'La danza que me gustaría aprender: ________',
    },
    clave: ['altiplano · oriente · valles · norte de Potosí', 'Una fiesta real de su región.'],
  },
  {
    id: 'cs4-trata',
    tema: /\btrata\b/i,
    titulo: 'Prevención de la trata y uso seguro de internet',
    reto: '¿Le darías tu dirección a alguien que conociste por internet?',
    calentamiento: 'Preguntar al curso qué aplicaciones usan y con quién hablan.',
    explicacion:
      'La trata de personas es captar a alguien con engaños (trabajo, regalos, amistad) para explotarlo. Muchas veces empieza por internet o el celular. Para protegerse: no compartir datos personales ni fotos, no aceptar encuentros con desconocidos, no creer ofertas fáciles y contar a un adulto si algo incomoda. Ante un caso, llamar a la Policía (110) o acudir a la Defensoría.',
    ejercicios: [
      'Leer situaciones de redes y decidir si son seguras (7 min).',
      'Hacer reglas de uso seguro del celular (7 min).',
      'Escribir a quién avisar (6 min).',
    ],
    juego:
      '«¿Seguro o peligroso?»: el maestro lee mensajes de chat y el curso muestra verde o rojo.',
    evaluacion: {
      hacer1: { que: 'Reconoce situaciones de riesgo en internet', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Propone reglas de uso seguro', medicion: 'conteo', meta: 3 },
      ser: { que: 'Cuida su información y la de sus compañeros', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Me cuido en internet',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V si es seguro.'],
          frases: [
            'Mandar mi dirección a un desconocido.',
            'Contar a mi mamá un mensaje raro.',
            'Aceptar un trabajo con mucho dinero por internet.',
            'Tener mi perfil privado.',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tres reglas de uso seguro.'],
          rotulos: ['1.', '2.', '3.'],
        },
      ],
      bitacora: 'El adulto al que contaría algo raro: ________',
    },
    clave: ['F · V · F · V', 'Por ejemplo: no dar datos · no aceptar citas · avisar a un adulto'],
  },
  {
    id: 'cs4-corrupcion',
    tema: /corrupci[oó]n|transparencia/i,
    titulo: 'Honestidad y transparencia',
    reto: '¿Qué harías si encuentras una billetera en el patio?',
    calentamiento: 'Discutir: ¿es correcto copiar en un examen si nadie te ve?',
    explicacion:
      'La honestidad es actuar con la verdad aunque nadie nos vea. La corrupción es usar un cargo o una situación para beneficio propio de forma injusta: coimas, robar dinero público, favorecer a amigos. La transparencia es mostrar cómo se usan los recursos de todos y rendir cuentas. Empieza en el curso: con el dinero de la cuota, con los turnos, con la verdad.',
    ejercicios: [
      'Leer situaciones y decidir si son honestas (7 min).',
      'Proponer cómo rendir cuentas de la cuota del curso (7 min).',
      'Escribir un compromiso de honestidad (6 min).',
    ],
    juego: '«El juicio del curso»: los grupos analizan un caso y proponen qué hacer.',
    evaluacion: {
      hacer1: { que: 'Distingue actos honestos y corruptos', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Propone formas de rendir cuentas', medicion: 'niveles' },
      ser: { que: 'Dice la verdad y cumple sus compromisos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Con la verdad',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Marca V si es honesto.'],
          frases: [
            'Devolver el cambio de más.',
            'Pagar para saltarse la fila.',
            'Mostrar en qué se gastó la cuota del curso.',
            'Copiar la tarea del compañero.',
          ],
        },
        { tipo: 'lineas', instrucciones: ['Mi compromiso.'], rotulos: ['Me comprometo a:'] },
      ],
      bitacora: 'Una vez que dije la verdad aunque me costó: ________',
    },
    clave: ['V · F · V · F', 'Un compromiso concreto.'],
  },
  {
    id: 'cs4-contaminacion',
    tema: /contaminaci[oó]n ambiental/i,
    titulo: 'Contaminación ambiental y cambio climático',
    reto: '¿Por qué el aire de la ciudad huele distinto al del campo?',
    calentamiento: 'Pasar un algodón húmedo por la ventana o un mueble y ver la suciedad.',
    explicacion:
      'La contaminación ensucia el aire (humo de autos, quema de basura, chaqueo), el agua (basura, aguas servidas, minería) y el suelo (plásticos, químicos). Contribuye al cambio climático: más sequías, granizadas y deshielo de glaciares. La comunidad puede reducirla: reciclar, caminar, no quemar, plantar.',
    ejercicios: [
      'Clasificar fuentes de contaminación (7 min).',
      'Hacer un mapa de contaminación del barrio (7 min).',
      'Proponer una campaña del curso (6 min).',
    ],
    juego:
      '«Detectives del ambiente»: los grupos revisan la escuela y anotan fuentes de contaminación.',
    evaluacion: {
      hacer1: { que: 'Identifica tipos de contaminación', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Propone acciones comunitarias', medicion: 'conteo', meta: 3 },
      ser: { que: 'Cuida su entorno', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Ambiente limpio',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe la fuente y una solución.'],
          columnas: ['Contaminación', 'Fuente', 'Solución'],
          filas: [
            ['Del aire', '', ''],
            ['Del agua', '', ''],
            ['Del suelo', '', ''],
          ],
        },
      ],
      bitacora: 'La contaminación que más veo en mi barrio: ________',
    },
    clave: ['humo, no quemar · basura en el río, usar basureros · plásticos, reciclar'],
  },
  {
    id: 'cs4-luchas',
    tema: /luchas sociales/i,
    titulo: 'Las luchas sociales en Bolivia',
    reto: '¿Qué hace un pueblo cuando siente que no lo escuchan?',
    calentamiento: 'Mostrar la foto de una marcha y preguntar qué se pide en ella.',
    explicacion:
      'Las luchas sociales son movilizaciones del pueblo para defender derechos. La I Marcha Indígena por el Territorio y la Dignidad (1990) caminó de Trinidad a La Paz para pedir sus territorios. La Guerra del Agua (Cochabamba, 2000) se opuso a que el servicio de agua se privatice y suba su precio. La Guerra del Gas (El Alto y La Paz, octubre de 2003) fue por el destino del gas natural.',
    ejercicios: [
      'Ordenar los hechos en una línea de tiempo (7 min).',
      'Explicar qué se pedía en cada lucha (7 min).',
      'Escribir qué derecho se defendía (6 min).',
    ],
    juego:
      '«Línea de tiempo viva»: cada grupo representa un hecho con una frase y se ordenan por año.',
    evaluacion: {
      hacer1: { que: 'Ordena las luchas en el tiempo', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Explica qué derecho se defendía', medicion: 'niveles' },
      ser: { que: 'Respeta la memoria y las opiniones distintas', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Nuestra historia reciente',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Lucha', 'Año', 'Qué se pedía'],
          filas: [
            ['Marcha Indígena por el Territorio', '', ''],
            ['Guerra del Agua', '', ''],
            ['Guerra del Gas', '', ''],
          ],
        },
      ],
      bitacora: 'Lo que me contaron en casa sobre estos hechos: ________',
    },
    clave: [
      '1990, territorio y dignidad · 2000, agua como derecho, no privatizarla · 2003, el destino del gas',
    ],
  },
  {
    id: 'cs4-pueblos',
    tema: /naciones y pueblos/i,
    titulo: 'Naciones y pueblos indígena originarios',
    reto: '¿Qué pueblos viven en tu departamento?',
    calentamiento: 'Escuchar saludos en aymara, quechua y guaraní.',
    explicacion:
      'La Constitución reconoce 36 naciones y pueblos indígena originario campesinos. En tierras altas: aymara, quechua, uru, chipaya. En tierras bajas: guaraní, mojeño, chiquitano, tacana, ayoreo, esse ejja y muchos más. Cada uno tiene su idioma, territorio, organización y saberes. Todos los idiomas son oficiales.',
    ejercicios: [
      'Ubicar pueblos en el mapa de Bolivia (7 min).',
      'Clasificar en tierras altas y bajas (6 min).',
      'Investigar un saber de un pueblo (7 min).',
    ],
    juego:
      '«¿Tierras altas o bajas?»: el maestro dice un pueblo y los grupos van al cartel correcto.',
    evaluacion: {
      hacer1: { que: 'Ubica pueblos de tierras altas y bajas', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Describe un saber de un pueblo', medicion: 'niveles' },
      ser: { que: 'Valora a todos los pueblos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Pueblos de Bolivia',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe tierras altas o bajas.'],
          columnas: ['Pueblo', 'Dónde vive'],
          filas: [
            ['Aymara', ''],
            ['Guaraní', ''],
            ['Quechua', ''],
            ['Chiquitano', ''],
            ['Uru', ''],
          ],
        },
      ],
      bitacora: 'Un pueblo que vive en mi departamento: ________',
    },
    clave: ['altas · bajas · altas · bajas · altas'],
  },
  {
    id: 'cs4-organizaciones',
    tema: /organizaciones/i,
    titulo: 'Organizaciones sociales e indígena originario campesinas',
    reto: '¿Tu familia participa en alguna organización?',
    calentamiento: 'Nombrar organizaciones que conocen: junta vecinal, sindicato, ayllu, club.',
    explicacion:
      'Las organizaciones agrupan a personas con intereses comunes para defender derechos y trabajar por la comunidad: juntas vecinales, sindicatos, ayllus, capitanías guaraníes, asociaciones de productores, organizaciones de mujeres. Eligen a sus dirigentes, deciden en asambleas y participan en la vida democrática.',
    ejercicios: [
      'Clasificar organizaciones de su comunidad (7 min).',
      'Entrevistar en la clase sobre una organización familiar (7 min).',
      'Hacer el organigrama del curso (6 min).',
    ],
    juego: '«Nuestra organización»: el curso se organiza para un objetivo y elige dirigentes.',
    evaluacion: {
      hacer1: { que: 'Identifica organizaciones de su comunidad', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Explica cómo participan en la democracia', medicion: 'niveles' },
      ser: { que: 'Participa con responsabilidad en el curso', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Nos organizamos',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe dos organizaciones de tu comunidad y qué hacen.'],
          rotulos: ['1.', '2.'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['¿Cómo elige a sus dirigentes una organización?'],
          rotulos: ['Los elige...'],
        },
      ],
      bitacora: 'La organización de mi barrio o comunidad: ________',
    },
    clave: ['Organizaciones reales con su función.', 'en asamblea o por votación'],
  },
]

const S5 = [
  {
    id: 'cs5-culturas',
    tema: /culturas (antes de la colonia|del territorio nacional antes)/i,
    titulo: 'Las culturas antes de la Colonia',
    reto: '¿Quiénes vivían en Bolivia antes de que llegaran los españoles?',
    calentamiento:
      'Mostrar fotos de cerámica de Chiripa, un monolito de Tiwanaku y las lomas de Moxos.',
    explicacion:
      'Mucho antes de la Colonia, el territorio tuvo culturas desarrolladas: Wankarani y Chiripa en el altiplano, Tiwanaku junto al Titicaca, los señoríos aymaras (Charcas, Qaraqaras, Pacajes, Lupacas), la cultura hidráulica de Moxos en el oriente, y luego el Qullasuyu del Tawantinsuyu inca. Sabían de agricultura, tejido, cerámica, astronomía y manejo del agua.',
    ejercicios: [
      'Ubicar culturas en el mapa de Bolivia (7 min).',
      'Ordenarlas en una línea de tiempo (6 min).',
      'Relacionar cada cultura con un logro (7 min).',
    ],
    juego:
      '«Museo vivo»: cada grupo presenta un objeto de una cultura como si fuera guía de museo.',
    evaluacion: {
      hacer1: { que: 'Ubica culturas en tiempo y espacio', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Explica logros de las culturas', medicion: 'niveles' },
      ser: { que: 'Valora el legado de los pueblos antiguos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Antes de la Colonia',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Cultura', 'Dónde', 'Un logro'],
          filas: [
            ['Tiwanaku', '', ''],
            ['Moxos', '', ''],
            ['Señoríos aymaras', '', ''],
            ['Incas (Qullasuyu)', '', ''],
          ],
        },
      ],
      bitacora: 'Una cultura antigua de mi región: ________',
    },
    clave: [
      'orillas del Titicaca, suka kollus y templos · Beni, lomas y canales · altiplano, ayllus y markas · Andes, caminos y tambos',
    ],
  },
  {
    id: 'cs5-tiwanaku',
    tema: /tiwanaku/i,
    titulo: 'Tiwanaku: organización, arte y legado',
    reto: '¿Cómo se levantó la Puerta del Sol sin máquinas?',
    calentamiento: 'Observar la imagen de la Puerta del Sol y describir sus figuras.',
    explicacion:
      'Tiwanaku se desarrolló junto al lago Titicaca durante siglos y llegó a influir en gran parte de los Andes. Construyó templos de piedra tallada (Kalasasaya, Akapana, Puerta del Sol), monolitos como el Bennett y el Ponce, y los suka kollus: camellones que protegían los cultivos de las heladas. Su organización tenía autoridades religiosas y políticas, y su legado es Patrimonio de la Humanidad.',
    ejercicios: [
      'Describir la Puerta del Sol y un monolito (7 min).',
      'Explicar cómo funcionan los suka kollus (7 min).',
      'Escribir tres legados de Tiwanaku (6 min).',
    ],
    juego: '«Arqueólogos»: los grupos «excavan» tarjetas y explican qué objeto encontraron.',
    evaluacion: {
      hacer1: { que: 'Describe construcciones de Tiwanaku', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Explica el legado de Tiwanaku', medicion: 'niveles' },
      ser: { que: 'Cuida el patrimonio cultural', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Tiwanaku',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe qué es o para qué servía.'],
          rotulos: ['Puerta del Sol:', 'Kalasasaya:', 'Suka kollus:', 'Monolito Bennett:'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Un legado de Tiwanaku para hoy.'],
          rotulos: ['Legado:'],
        },
      ],
      bitacora: 'Lo que más me impresiona de Tiwanaku: ________',
    },
    clave: [
      'portada de piedra tallada · templo · camellones contra la helada · gran escultura de piedra',
      'Por ejemplo: los suka kollus aún se usan',
    ],
  },
  {
    id: 'cs5-tierras-bajas',
    tema: /pueblos de las tierras bajas antes/i,
    titulo: 'Los pueblos de tierras bajas antes de la Colonia',
    reto: '¿Cómo vivían en el Beni cuando se inunda todo?',
    calentamiento: 'Mostrar una foto aérea de las lomas y canales de Moxos.',
    explicacion:
      'En las tierras bajas vivían muchos pueblos. En Moxos construyeron lomas, terraplenes, canales y camellones para vivir y cultivar en una llanura que se inunda: una gran obra hidráulica. Guaraníes, chiquitanos y otros pueblos sabían de agricultura, caza, pesca, navegación, plantas medicinales y cerámica.',
    ejercicios: [
      'Explicar por qué construyeron lomas (7 min).',
      'Ubicar pueblos de tierras bajas en el mapa (6 min).',
      'Comparar su vida con la de tierras altas (7 min).',
    ],
    juego: '«Construye la loma»: con arena en una bandeja, hacer lomas y canales y echar agua.',
    evaluacion: {
      hacer1: { que: 'Explica la cultura hidráulica de Moxos', medicion: 'niveles' },
      hacer2: { que: 'Compara tierras altas y bajas', medicion: 'conteo', meta: 3 },
      ser: { que: 'Valora los saberes de los pueblos amazónicos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Pueblos del llano',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Compara.'],
          columnas: ['', 'Tierras altas', 'Tierras bajas'],
          filas: [
            ['Clima', '', ''],
            ['Cómo cultivaban', '', ''],
            ['Un pueblo', '', ''],
          ],
        },
      ],
      bitacora: 'Un pueblo de tierras bajas que conozco: ________',
    },
    clave: ['frío, cálido y húmedo · terrazas y suka kollus, lomas y camellones · aymara, mojeño'],
  },
  {
    id: 'cs5-invasion',
    tema: /invasi[oó]n espa/i,
    titulo: 'La invasión española y sus consecuencias',
    reto: '¿Qué cambió en la vida de los pueblos cuando llegaron los españoles?',
    calentamiento: 'Leer un fragmento de un cronista indígena (Guamán Poma) y comentar su dibujo.',
    explicacion:
      'En 1532 los españoles capturaron al inca Atahuallpa en Cajamarca y conquistaron el Tawantinsuyu. Las consecuencias fueron muy duras: miles de muertes por guerras y enfermedades nuevas, trabajo forzado, pérdida de tierras, imposición de otra religión e idioma, y la riqueza de los Andes llevada a Europa. Los pueblos resistieron y conservaron muchas de sus culturas.',
    ejercicios: [
      'Clasificar consecuencias en vida, cultura y economía (7 min).',
      'Comparar la vida antes y después (7 min).',
      'Escribir cómo resistieron los pueblos (6 min).',
    ],
    juego:
      '«Antes y después»: cada grupo representa una escena de antes y otra de después de la invasión.',
    evaluacion: {
      hacer1: { que: 'Explica consecuencias de la invasión', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Compara la vida antes y después', medicion: 'niveles' },
      ser: { que: 'Analiza la historia con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La invasión',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe una consecuencia.'],
          columnas: ['Aspecto', 'Consecuencia'],
          filas: [
            ['Vida', ''],
            ['Cultura', ''],
            ['Economía', ''],
          ],
        },
      ],
      bitacora: 'Algo de los pueblos que se conservó hasta hoy: ________',
    },
    clave: [
      'muertes por guerras y enfermedades · religión e idioma impuestos · tierras y minerales para España',
    ],
  },
  {
    id: 'cs5-potosi',
    tema: /plata de potos/i,
    titulo: 'La economía colonial: la plata de Potosí',
    reto: '¿Por qué se decía «vale un Potosí»?',
    calentamiento: 'Mostrar una moneda colonial y una foto del Cerro Rico.',
    explicacion:
      'En 1545 se descubrió la plata del Cerro Rico de Potosí. Potosí llegó a ser una de las ciudades más pobladas del mundo y su plata se llevó a España. La Casa de la Moneda acuñaba monedas. Esa riqueza se sacó con el trabajo forzado de miles de indígenas en la mita, en condiciones muy duras.',
    ejercicios: [
      'Leer datos de Potosí en la Colonia (7 min).',
      'Seguir el camino de la plata del cerro a España (6 min).',
      'Explicar quiénes se beneficiaron y quiénes sufrieron (7 min).',
    ],
    juego:
      '«El camino de la plata»: los grupos llevan una ficha de plata por estaciones (mina, ceca, Arica, España).',
    evaluacion: {
      hacer1: { que: 'Explica la importancia de la plata de Potosí', medicion: 'niveles' },
      hacer2: { que: 'Identifica quién se benefició y quién sufrió', medicion: 'niveles' },
      ser: { que: 'Reflexiona sobre la justicia en el trabajo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La plata de Potosí',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Responde.'],
          rotulos: [
            '¿Cuándo se descubrió la plata?',
            '¿A dónde se llevaba?',
            '¿Quiénes trabajaban en la mina?',
            '¿Qué hacía la Casa de la Moneda?',
          ],
        },
      ],
      bitacora: 'Algo que vi o sé del Cerro Rico: ________',
    },
    clave: ['1545 · a España · indígenas en la mita · acuñaba monedas'],
  },
  {
    id: 'cs5-mita',
    tema: /encomienda|\bmita\b/i,
    titulo: 'La encomienda, la mita y el trabajo forzado',
    reto: '¿Es justo trabajar sin paga y lejos de tu familia?',
    calentamiento: 'Leer el testimonio de un mitayo y comentarlo.',
    explicacion:
      'En la Colonia, la encomienda entregaba grupos de indígenas a un español que cobraba su tributo a cambio de «cuidarlos». La mita obligaba a los hombres de las comunidades a trabajar por turnos en las minas de Potosí, lejos de su casa y con muy poca paga; muchos morían. Fueron formas de trabajo forzado.',
    ejercicios: [
      'Comparar encomienda y mita (7 min).',
      'Leer y comentar un testimonio (7 min).',
      'Comparar con los derechos laborales de hoy (6 min).',
    ],
    juego: '«¿Justo o injusto?»: el maestro describe condiciones de trabajo y el curso decide.',
    evaluacion: {
      hacer1: { que: 'Explica la encomienda y la mita', medicion: 'conteo', meta: 2 },
      hacer2: { que: 'Compara con los derechos de hoy', medicion: 'niveles' },
      ser: { que: 'Valora el trabajo digno', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Trabajo forzado',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['', 'Encomienda', 'Mita'],
          filas: [
            ['Qué era', '', ''],
            ['Quién se beneficiaba', '', ''],
          ],
        },
        { tipo: 'lineas', instrucciones: ['Un derecho laboral de hoy.'], rotulos: ['Derecho:'] },
      ],
      bitacora: 'Lo que pienso del trabajo forzado: ________',
    },
    clave: [
      'tributo para un encomendero, trabajo por turnos en minas · el encomendero, la Corona y los mineros',
      'Por ejemplo: salario justo, descanso',
    ],
  },
  {
    id: 'cs5-organizacion-colonial',
    tema: /organizaci[oó]n pol[ií]tica (de la colonia|y social en la [eé]poca colonial)/i,
    titulo: 'La organización política de la Colonia',
    reto: '¿Quién mandaba en Charcas durante la Colonia?',
    calentamiento: 'Armar una pirámide de autoridades con tarjetas.',
    explicacion:
      'El rey de España gobernaba desde lejos con el Consejo de Indias. En América había virreyes (Virreinato del Perú y, desde 1776, del Río de la Plata). La Real Audiencia de Charcas (1559, en La Plata, hoy Sucre) administraba justicia en nuestro territorio. Había corregidores, cabildos y caciques indígenas. Los pueblos resistieron con rebeliones y defendiendo sus comunidades.',
    ejercicios: [
      'Armar la pirámide de autoridades coloniales (7 min).',
      'Ubicar la Audiencia de Charcas en el mapa (6 min).',
      'Explicar una forma de resistencia (7 min).',
    ],
    juego: '«La pirámide»: cada niño es una autoridad y se ordenan de mayor a menor poder.',
    evaluacion: {
      hacer1: { que: 'Ordena las autoridades coloniales', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Explica la resistencia indígena', medicion: 'niveles' },
      ser: { que: 'Analiza el poder con sentido crítico', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El gobierno colonial',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Ordena de mayor a menor poder.'],
          rotulos: ['1.', '2.', '3.', '4.', '5.'],
        },
      ],
      bitacora: 'La Audiencia de Charcas estaba en la ciudad de: ________',
    },
    clave: ['Rey · Consejo de Indias · Virrey · Real Audiencia · Corregidor y cabildo'],
  },
  {
    id: 'cs5-castas',
    tema: /castas/i,
    titulo: 'La sociedad colonial y las castas',
    reto: '¿Era justo que el lugar de nacimiento decidiera tus derechos?',
    calentamiento: 'Repartir tarjetas con roles y ver quién puede hacer qué.',
    explicacion:
      'La sociedad colonial se dividía en grupos según su origen: españoles peninsulares (mandaban), criollos (hijos de españoles nacidos en América), mestizos, indígenas (pagaban tributo y hacían la mita) y africanos esclavizados. Era una sociedad desigual. Hoy la Constitución dice que todas las personas tienen los mismos derechos.',
    ejercicios: [
      'Ordenar los grupos sociales (6 min).',
      'Comparar derechos de cada grupo (7 min).',
      'Contrastar con la igualdad de hoy (7 min).',
    ],
    juego:
      '«Derechos repartidos»: el maestro reparte privilegios según el grupo y el curso reflexiona sobre la injusticia.',
    evaluacion: {
      hacer1: { que: 'Describe los grupos de la sociedad colonial', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Contrasta con la igualdad de hoy', medicion: 'niveles' },
      ser: { que: 'Trata a todos con igualdad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Una sociedad desigual',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe qué podía o debía hacer.'],
          columnas: ['Grupo', 'Situación'],
          filas: [
            ['Peninsulares', ''],
            ['Criollos', ''],
            ['Indígenas', ''],
            ['Esclavizados', ''],
          ],
        },
      ],
      bitacora: 'Un derecho que hoy todos tenemos: ________',
    },
    clave: ['altos cargos · tierras, sin altos cargos · tributo y mita · sin libertad'],
  },
  {
    id: 'cs5-rebeliones',
    tema: /^las rebeliones/i,
    titulo: 'Las rebeliones indígenas',
    reto: '¿Qué es el cerco de La Paz?',
    calentamiento: 'Escuchar la frase atribuida a Túpac Katari: «Volveré y seré millones».',
    explicacion:
      'Contra el tributo, la mita y los abusos, los pueblos se rebelaron. En 1780 Tomás Katari se levantó en Chayanta (Potosí) y Túpac Amaru II en Cusco. En 1781 Túpac Katari (Julián Apaza) y Bartolina Sisa cercaron La Paz durante meses. Fueron derrotados y ejecutados, pero su lucha inspiró a las generaciones siguientes.',
    ejercicios: [
      'Ordenar las rebeliones en una línea de tiempo (6 min).',
      'Explicar sus causas (7 min).',
      'Escribir el legado de Túpac Katari y Bartolina Sisa (7 min).',
    ],
    juego:
      '«Mensajeros del ayllu»: los grupos llevan un mensaje de rebelión por el aula sin ser descubiertos.',
    evaluacion: {
      hacer1: { que: 'Explica causas de las rebeliones', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Reconoce a sus líderes', medicion: 'conteo', meta: 3 },
      ser: { que: 'Valora la lucha por la justicia', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Rebeliones indígenas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Líder', 'Lugar', 'Año'],
          filas: [
            ['Tomás Katari', '', ''],
            ['Túpac Katari y Bartolina Sisa', '', ''],
            ['Túpac Amaru II', '', ''],
          ],
        },
      ],
      bitacora: 'El líder que más me inspira: ________',
    },
    clave: ['Chayanta, 1780 · cerco de La Paz, 1781 · Cusco, 1780'],
  },
  {
    id: 'cs5-tributo',
    tema: /tributo/i,
    titulo: 'El tributo indígena en la República',
    reto: '¿Por qué los indígenas seguían pagando tributo después de la Independencia?',
    calentamiento: 'Leer un recibo de «contribución indigenal» del siglo XIX.',
    explicacion:
      'Después de 1825, la nueva República mantuvo el tributo indígena (contribución indigenal), que fue durante décadas el principal ingreso del Estado. Además se dictaron leyes para quitar tierras comunales. Los pueblos resistieron con juicios y rebeliones, como la de Pablo Zárate Willka (1899) y la de Apiaguaiki Tumpa en Kuruyuki (1892).',
    ejercicios: [
      'Explicar qué era la contribución indigenal (6 min).',
      'Leer un caso de resistencia (7 min).',
      'Comparar Colonia y República para los pueblos (7 min).',
    ],
    juego:
      '«La balanza»: los grupos ponen en una balanza lo que cambió y lo que siguió igual después de 1825.',
    evaluacion: {
      hacer1: { que: 'Explica el tributo en la República', medicion: 'niveles' },
      hacer2: { que: 'Nombra formas de resistencia', medicion: 'conteo', meta: 2 },
      ser: { que: 'Analiza la historia con espíritu crítico', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El tributo continuó',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Compara.'],
          columnas: ['', 'Colonia', 'República'],
          filas: [
            ['¿Pagaban tributo?', '', ''],
            ['¿Tenían sus tierras?', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Un líder de la resistencia en la República.'],
          rotulos: ['Líder:'],
        },
      ],
      bitacora: 'Lo que más me sorprendió: ________',
    },
    clave: ['sí, sí · se las fueron quitando en ambos', 'Zárate Willka o Apiaguaiki Tumpa'],
  },
  {
    id: 'cs5-independencia',
    tema: /republiquetas|independentistas/i,
    titulo: 'La independencia y las republiquetas',
    reto: '¿Cuánto duró la lucha por la Independencia?',
    calentamiento:
      'Ordenar las fechas 25 de mayo de 1809, 16 de julio de 1809 y 6 de agosto de 1825.',
    explicacion:
      'El 25 de mayo de 1809 en Chuquisaca y el 16 de julio de 1809 en La Paz (con Pedro Domingo Murillo) empezaron los gritos libertarios. Durante 16 años hubo guerrillas llamadas republiquetas: Juana Azurduy y Manuel Ascencio Padilla, Ignacio Warnes, José Miguel Lanza y otros. Con Bolívar y Sucre, el 6 de agosto de 1825 se creó la República de Bolivia.',
    ejercicios: [
      'Hacer la línea de tiempo 1809 a 1825 (7 min).',
      'Ubicar republiquetas en el mapa (6 min).',
      'Escribir el aporte de Juana Azurduy (7 min).',
    ],
    juego:
      '«La republiqueta»: los grupos defienden su territorio en un juego de estrategia con tarjetas.',
    evaluacion: {
      hacer1: { que: 'Ordena hechos de la Independencia', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Explica qué eran las republiquetas', medicion: 'niveles' },
      ser: { que: 'Valora a los héroes y heroínas de la Independencia', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Camino a la Independencia',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Fecha', 'Hecho'],
          filas: [
            ['25 de mayo de 1809', ''],
            ['16 de julio de 1809', ''],
            ['6 de agosto de 1825', ''],
          ],
        },
        { tipo: 'lineas', instrucciones: ['¿Quién fue Juana Azurduy?'], rotulos: ['Fue...'] },
      ],
      bitacora: 'La heroína o el héroe que más admiro: ________',
    },
    clave: [
      'grito libertario de Chuquisaca · revolución de La Paz con Murillo · creación de la República',
      'guerrillera que luchó en las republiquetas, teniente coronela',
    ],
  },
  {
    id: 'cs5-litoral',
    tema: /genoveva|usurpaci[oó]n del litoral/i,
    titulo: 'La defensa del Litoral',
    reto: '¿Cómo perdió Bolivia su salida al mar?',
    calentamiento: 'Ubicar en un mapa antiguo el departamento del Litoral.',
    explicacion:
      'Bolivia tenía costa en el océano Pacífico, el departamento del Litoral. En 1879 Chile ocupó Antofagasta y empezó la Guerra del Pacífico. Eduardo Abaroa defendió el puente del Topáter en Calama (23 de marzo de 1879). Genoveva Ríos, una niña, escondió la bandera boliviana para que no la tomaran, y Juancito Pinto, un niño tamborilero, murió en la batalla del Alto de la Alianza. Con el Tratado de 1904 Bolivia perdió el Litoral.',
    ejercicios: [
      'Ubicar el Litoral en el mapa (6 min).',
      'Ordenar los hechos de la guerra (7 min).',
      'Escribir el aporte de Genoveva Ríos y Juancito Pinto (7 min).',
    ],
    juego:
      '«La bandera escondida»: un grupo esconde la bandera del curso y otro la busca con pistas.',
    evaluacion: {
      hacer1: { que: 'Explica cómo se perdió el Litoral', medicion: 'niveles' },
      hacer2: { que: 'Reconoce a sus héroes', medicion: 'conteo', meta: 3 },
      ser: { que: 'Respeta los símbolos patrios', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El Litoral',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Personaje', 'Qué hizo'],
          filas: [
            ['Eduardo Abaroa', ''],
            ['Genoveva Ríos', ''],
            ['Juancito Pinto', ''],
          ],
        },
      ],
      bitacora: 'Lo que siento al cantar el himno al mar: ________',
    },
    clave: [
      'defendió el puente del Topáter en Calama · escondió la bandera boliviana · niño tamborilero que murió en batalla',
    ],
  },
  {
    id: 'cs5-demanda-maritima',
    tema: /demanda mar[ií]tima/i,
    titulo: 'La demanda marítima y el Día del Mar',
    reto: '¿Por qué cada 23 de marzo se hace un acto?',
    calentamiento: 'Escuchar el himno al mar.',
    explicacion:
      'El 23 de marzo es el Día del Mar: recuerda la defensa de Calama por Eduardo Abaroa en 1879. Bolivia perdió su costa en la Guerra del Pacífico y el Tratado de 1904. Desde entonces busca una salida soberana al mar por la vía pacífica: la Constitución dice que es un derecho irrenunciable. En 2018 la Corte Internacional de Justicia decidió que Chile no está obligado a negociar, y Bolivia mantiene su aspiración.',
    ejercicios: [
      'Explicar por qué se celebra el 23 de marzo (6 min).',
      'Hacer una línea de tiempo de la demanda (7 min).',
      'Escribir un mensaje para el acto del Día del Mar (7 min).',
    ],
    juego:
      '«El acto del mar»: los grupos preparan un número corto: poesía, canción o dramatización.',
    evaluacion: {
      hacer1: { que: 'Explica el origen del Día del Mar', medicion: 'niveles' },
      hacer2: { que: 'Ordena hechos de la demanda marítima', medicion: 'conteo', meta: 4 },
      ser: { que: 'Participa con respeto en los actos cívicos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El Día del Mar',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Año', 'Hecho'],
          filas: [
            ['1879', ''],
            ['1904', ''],
            ['2018', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Mi mensaje para el 23 de marzo.'],
          rotulos: ['Mensaje:'],
        },
      ],
      bitacora: 'Cómo se recuerda el Día del Mar en mi escuela: ________',
    },
    clave: [
      'Guerra del Pacífico y defensa de Calama · Tratado con Chile · fallo de la Corte de La Haya',
      'Un mensaje respetuoso.',
    ],
  },
  {
    id: 'cs5-acre',
    tema: /\bacre\b/i,
    titulo: 'La pérdida del Acre y el auge de la goma',
    reto: '¿Qué tiene que ver una llanta con la historia de Bolivia?',
    calentamiento: 'Tocar una goma de borrar y un globo: ¿de dónde viene el caucho?',
    explicacion:
      'A fines del siglo XIX el mundo necesitaba goma (caucho) para llantas y otros productos. En el norte amazónico (Acre, Pando, Beni) se extraía la goma de los árboles siringa. Muchos trabajadores, incluidos indígenas, vivían en condiciones muy duras. Colonos brasileños se rebelaron en el Acre; tras la Guerra del Acre, por el Tratado de Petrópolis (1903), Bolivia cedió el Acre a Brasil.',
    ejercicios: [
      'Explicar para qué se usaba la goma (5 min).',
      'Ubicar el Acre en el mapa (7 min).',
      'Ordenar los hechos de la pérdida (8 min).',
    ],
    juego:
      '«El siringuero»: los grupos «recolectan» gotas de goma y se reparten la ganancia de forma justa o injusta, y comparan.',
    evaluacion: {
      hacer1: { que: 'Explica el auge de la goma', medicion: 'niveles' },
      hacer2: { que: 'Ubica el Acre y la fecha de su pérdida', medicion: 'conteo', meta: 2 },
      ser: { que: 'Reflexiona sobre las condiciones de trabajo', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El Acre',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Responde.'],
          rotulos: [
            '¿Qué se extraía?',
            '¿De qué árbol?',
            '¿Con qué país fue la guerra?',
            '¿Qué tratado se firmó y cuándo?',
          ],
        },
      ],
      bitacora: 'Un objeto de goma que uso: ________',
    },
    clave: ['goma o caucho · siringa · Brasil · Tratado de Petrópolis, 1903'],
  },
  {
    id: 'cs5-perdidas',
    tema: /p[eé]rdidas territoriales/i,
    titulo: 'Las pérdidas territoriales de Bolivia',
    reto: '¿Bolivia siempre fue del tamaño que tiene hoy?',
    calentamiento: 'Comparar el mapa de 1825 con el actual.',
    explicacion:
      'Bolivia nació en 1825 con un territorio mucho mayor. Perdió el Litoral con Chile (Guerra del Pacífico, Tratado de 1904), el Acre con Brasil (Tratado de Petrópolis, 1903), parte del Chaco con Paraguay (Guerra del Chaco, 1932 a 1935), la Puna de Atacama con Argentina y otras zonas en tratados con Brasil y Perú. Casi la mitad de su territorio original.',
    ejercicios: [
      'Colorear en un mapa las pérdidas (8 min).',
      'Completar la tabla de pérdidas (7 min).',
      'Explicar una causa común (5 min).',
    ],
    juego:
      '«El rompecabezas de Bolivia»: los grupos arman el mapa de 1825 y quitan las piezas perdidas.',
    evaluacion: {
      hacer1: { que: 'Ubica las pérdidas territoriales', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Relaciona cada pérdida con su país y hecho', medicion: 'conteo', meta: 4 },
      ser: { que: 'Valora la integridad del territorio', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mapa de pérdidas',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Territorio', 'País', 'Hecho'],
          filas: [
            ['Litoral', '', ''],
            ['Acre', '', ''],
            ['Chaco', '', ''],
            ['Puna de Atacama', '', ''],
          ],
        },
      ],
      bitacora: 'Lo que aprendí al ver el mapa: ________',
    },
    clave: [
      'Chile, Guerra del Pacífico · Brasil, Guerra del Acre · Paraguay, Guerra del Chaco · Argentina, tratado',
    ],
  },
  {
    id: 'cs5-chaco',
    tema: /guerra del chaco/i,
    titulo: 'La Guerra del Chaco',
    reto: '¿Por qué pelearon Bolivia y Paraguay?',
    calentamiento: 'Leer la carta de un soldado del Chaco.',
    explicacion:
      'La Guerra del Chaco (1932 a 1935) enfrentó a Bolivia y Paraguay por el Chaco Boreal, donde se creía que había petróleo. Soldados del altiplano y los valles lucharon en un clima de calor extremo y sin agua; murieron decenas de miles. En Boquerón resistieron con heroísmo. Con el Tratado de 1938 Bolivia perdió gran parte del Chaco. La guerra unió a bolivianos de todas las regiones y cambió el país.',
    ejercicios: [
      'Ubicar el Chaco en el mapa (6 min).',
      'Leer y comentar la carta del soldado (8 min).',
      'Explicar dos consecuencias de la guerra (6 min).',
    ],
    juego:
      '«La sed del Chaco»: reflexión: cada grupo recibe un vaso de agua para repartir entre todos.',
    evaluacion: {
      hacer1: { que: 'Explica causas de la guerra', medicion: 'conteo', meta: 2 },
      hacer2: { que: 'Explica consecuencias de la guerra', medicion: 'conteo', meta: 2 },
      ser: { que: 'Valora la paz entre los pueblos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La Guerra del Chaco',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Responde.'],
          rotulos: ['¿Entre qué países fue?', '¿Cuándo?', '¿Por qué?', 'Una consecuencia:'],
        },
      ],
      bitacora: 'Un familiar o vecino que me habló del Chaco: ________',
    },
    clave: [
      'Bolivia y Paraguay · 1932 a 1935 · por el Chaco Boreal y el petróleo · pérdida de territorio y muchas vidas',
    ],
  },
  {
    id: 'cs5-federal',
    tema: /guerra federal/i,
    titulo: 'La Guerra Federal',
    reto: '¿Por qué el gobierno está en La Paz si la capital es Sucre?',
    calentamiento: 'Ubicar Sucre y La Paz en el mapa.',
    explicacion:
      'La Guerra Federal (1898 a 1899) enfrentó a los conservadores, con base en Sucre, y a los liberales, con base en La Paz, por la sede del gobierno. Los liberales se aliaron con los indígenas dirigidos por Pablo Zárate Willka, que luchaban por sus tierras. Ganaron los liberales: el gobierno se trasladó a La Paz y Sucre siguió siendo la capital. Después, Zárate Willka fue traicionado y apresado.',
    ejercicios: [
      'Comparar los dos bandos (7 min).',
      'Explicar el papel de Zárate Willka (7 min).',
      'Responder qué cambió después de la guerra (6 min).',
    ],
    juego: '«Dos bandos»: debate ordenado sobre la sede de gobierno con argumentos de cada lado.',
    evaluacion: {
      hacer1: { que: 'Explica la causa de la Guerra Federal', medicion: 'niveles' },
      hacer2: { que: 'Explica el papel de los indígenas', medicion: 'niveles' },
      ser: { que: 'Debate respetando las ideas distintas', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La Guerra Federal',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Compara.'],
          columnas: ['', 'Conservadores', 'Liberales'],
          filas: [
            ['Ciudad', '', ''],
            ['Qué querían', '', ''],
          ],
        },
        { tipo: 'lineas', instrucciones: ['¿Qué buscaba Zárate Willka?'], rotulos: ['Buscaba...'] },
      ],
      bitacora: 'La capital de Bolivia es: ________',
    },
    clave: [
      'Sucre, La Paz · mantener la sede en Sucre, llevarla a La Paz',
      'recuperar las tierras de los pueblos indígenas',
    ],
  },
  {
    id: 'cs5-marcha',
    tema: /marcha por el territorio/i,
    titulo: 'La Marcha por el Territorio y la Dignidad',
    reto: '¿Cuántos kilómetros caminarías para defender tu tierra?',
    calentamiento: 'Calcular cuántos días se tarda en caminar de Trinidad a La Paz.',
    explicacion:
      'En 1990 los pueblos indígenas de tierras bajas (mojeños, yuracarés, sirionós, chimanes y otros) caminaron más de 600 km de Trinidad a La Paz, durante 34 días, para pedir el reconocimiento de sus territorios y su dignidad. Lograron que el Estado reconozca territorios indígenas y abrieron el camino a los derechos colectivos.',
    ejercicios: [
      'Trazar el recorrido de la marcha en el mapa (7 min).',
      'Explicar qué pedían (6 min).',
      'Relacionar la marcha con derechos de hoy (7 min).',
    ],
    juego: '«La marcha»: el curso camina por el patio en silencio con carteles de lo que se pedía.',
    evaluacion: {
      hacer1: { que: 'Explica qué pedía la marcha', medicion: 'niveles' },
      hacer2: { que: 'Relaciona la marcha con derechos actuales', medicion: 'niveles' },
      ser: { que: 'Valora la lucha pacífica por los derechos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Marcha por la dignidad',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Responde.'],
          rotulos: ['¿Cuándo fue?', '¿De dónde a dónde?', '¿Qué pedían?', '¿Qué lograron?'],
        },
      ],
      bitacora: 'Una causa por la que yo marcharía: ________',
    },
    clave: [
      '1990 · de Trinidad a La Paz · territorio y dignidad · reconocimiento de territorios indígenas',
    ],
  },
  {
    id: 'cs5-constituyente',
    tema: /asamblea constituyente/i,
    titulo: 'La Asamblea Constituyente',
    reto: '¿Quién escribe las reglas de un país?',
    calentamiento:
      'Escribir entre todos tres reglas para el curso: así se hace una «constitución».',
    explicacion:
      'Una Asamblea Constituyente es un grupo de personas elegidas para escribir una nueva Constitución. En Bolivia se instaló en Sucre en 2006, con representantes de todas las regiones y de los pueblos indígenas. El texto se aprobó por referéndum el 25 de enero de 2009 y creó el Estado Plurinacional, que reconoce a las naciones y pueblos y sus derechos.',
    ejercicios: [
      'Ordenar los pasos: elección, debate, referéndum, promulgación (7 min).',
      'Explicar qué cambió con la nueva Constitución (7 min).',
      'Redactar una «constitución» del curso (6 min).',
    ],
    juego: '«Nuestra constituyente»: el curso elige representantes que proponen y votan reglas.',
    evaluacion: {
      hacer1: { que: 'Explica qué es una Asamblea Constituyente', medicion: 'niveles' },
      hacer2: { que: 'Ordena los pasos hasta la nueva Constitución', medicion: 'conteo', meta: 4 },
      ser: { que: 'Participa en acuerdos democráticos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Escribimos las reglas',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Ordena los pasos (1 a 4).'],
          rotulos: [
            '___ Referéndum',
            '___ Elección de asambleístas',
            '___ Promulgación',
            '___ Debate y redacción',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Una regla para nuestra constitución del curso.'],
          rotulos: ['Regla:'],
        },
      ],
      bitacora: 'El Estado Plurinacional se celebra el: ________',
    },
    clave: ['3 · 1 · 4 · 2', 'Una regla justa para todos.'],
  },
  {
    id: 'cs5-constitucion',
    tema: /constituci[oó]n pol[ií]tica|derechos fundamentales/i,
    titulo: 'La Constitución Política del Estado',
    reto: '¿Por qué se dice que la Constitución es la «Ley de leyes»?',
    calentamiento: 'Mostrar un ejemplar de la Constitución y buscar el artículo 1.',
    explicacion:
      'La Constitución Política del Estado (2009) es la ley más importante: ninguna otra puede contradecirla. Define a Bolivia como Estado Unitario Social de Derecho Plurinacional Comunitario, con autonomías. Organiza el poder en cuatro órganos (Legislativo, Ejecutivo, Judicial y Electoral) y reconoce derechos fundamentales: a la vida, al agua, a la alimentación, a la educación, a la salud y a la vivienda.',
    ejercicios: [
      'Leer el artículo 1 y explicarlo con palabras propias (7 min).',
      'Completar los cuatro órganos del Estado (6 min).',
      'Relacionar situaciones con derechos fundamentales (7 min).',
    ],
    juego:
      '«La pirámide de las leyes»: los grupos ordenan Constitución, leyes, decretos y reglamentos.',
    evaluacion: {
      hacer1: { que: 'Nombra los órganos del Estado', medicion: 'conteo', meta: 4 },
      hacer2: {
        que: 'Relaciona situaciones con derechos fundamentales',
        medicion: 'conteo',
        meta: 4,
      },
      ser: { que: 'Respeta las normas de convivencia', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La Ley de leyes',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe qué hace cada órgano.'],
          columnas: ['Órgano', 'Qué hace'],
          filas: [
            ['Legislativo', ''],
            ['Ejecutivo', ''],
            ['Judicial', ''],
            ['Electoral', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe dos derechos fundamentales.'],
          rotulos: ['1.', '2.'],
        },
      ],
      bitacora: 'Un derecho de la Constitución que se cumple en mi casa: ________',
    },
    clave: [
      'hace leyes · gobierna y ejecuta · imparte justicia · organiza las elecciones',
      'Por ejemplo: educación, salud',
    ],
  },
  {
    id: 'cs5-autonomias',
    tema: /autonom[ií]as/i,
    titulo: 'Las autonomías y los derechos colectivos',
    reto: '¿Quién decide sobre los asuntos de tu municipio?',
    calentamiento: 'Nombrar autoridades del municipio y del departamento.',
    explicacion:
      'La Constitución reconoce cuatro tipos de autonomía: departamental, municipal, regional e indígena originario campesina. Cada una elige sus autoridades y decide sobre sus competencias. Los derechos colectivos (Art. 30) son de los pueblos: a su territorio, su identidad, su idioma, sus formas de organización y a ser consultados.',
    ejercicios: [
      'Clasificar autoridades por tipo de autonomía (7 min).',
      'Leer derechos colectivos y explicarlos (7 min).',
      'Ubicar una autonomía indígena (Charagua, Uru Chipaya) en el mapa (6 min).',
    ],
    juego:
      '«¿Quién decide?»: el maestro nombra un asunto y los grupos dicen qué autonomía lo resuelve.',
    evaluacion: {
      hacer1: { que: 'Distingue los tipos de autonomía', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Explica derechos colectivos', medicion: 'conteo', meta: 2 },
      ser: { que: 'Valora la participación en su comunidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Autonomías',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe los cuatro tipos de autonomía.'],
          rotulos: ['1.', '2.', '3.', '4.'],
        },
        { tipo: 'lineas', instrucciones: ['Escribe un derecho colectivo.'], rotulos: ['Derecho:'] },
      ],
      bitacora: 'Mi municipio se llama: ________',
    },
    clave: [
      'departamental · municipal · regional · indígena originario campesina',
      'Por ejemplo: al territorio, a la consulta',
    ],
  },
  {
    id: 'cs5-lucha-estado',
    tema: /aporte hist[oó]rico|lucha de (los pueblos|las naciones)/i,
    titulo: 'La lucha de los pueblos por el Estado Plurinacional',
    reto: '¿Cómo se pasó de excluir a los pueblos a reconocerlos en la Constitución?',
    calentamiento: 'Ordenar imágenes: rebeliones, Reforma Agraria, Marcha de 1990, Constituyente.',
    explicacion:
      'Durante siglos los pueblos indígena originario campesinos y afrobolivianos lucharon por sus tierras y derechos: rebeliones coloniales, la resistencia en la República, la Reforma Agraria (1953), el voto universal (1952), la Marcha por el Territorio (1990) y la participación en la Asamblea Constituyente. Su aporte hizo posible el Estado Plurinacional que reconoce su existencia y sus derechos.',
    ejercicios: [
      'Hacer una línea de tiempo de las luchas (8 min).',
      'Explicar el aporte de un pueblo (6 min).',
      'Escribir qué derechos se conquistaron (6 min).',
    ],
    juego:
      '«La cadena de la historia»: cada grupo une su eslabón (un hecho) a la cadena del curso.',
    evaluacion: {
      hacer1: { que: 'Ordena hechos de la lucha de los pueblos', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Explica su aporte al Estado actual', medicion: 'niveles' },
      ser: { que: 'Valora a todos los pueblos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Construimos el Estado',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Año', 'Hecho'],
          filas: [
            ['1781', ''],
            ['1952', ''],
            ['1953', ''],
            ['1990', ''],
            ['2009', ''],
          ],
        },
      ],
      bitacora: 'Un derecho conquistado que más valoro: ________',
    },
    clave: [
      'cerco de La Paz · voto universal · Reforma Agraria · Marcha por el Territorio · nueva Constitución',
    ],
  },
  {
    id: 'cs5-lideresas',
    tema: /lideresas/i,
    titulo: 'Mujeres lideresas en la historia de Bolivia',
    reto: '¿Cuántas heroínas de Bolivia conoces?',
    calentamiento: 'Mostrar retratos y adivinar quiénes son.',
    explicacion:
      'Muchas mujeres cambiaron la historia: Bartolina Sisa y Gregoria Apaza (rebelión de 1781), Juana Azurduy (republiquetas), Vicenta Juaristi Eguino (Independencia en La Paz), Adela Zamudio (escritora y educadora), Domitila Chungara (dirigente minera que luchó por la democracia) y muchas dirigentes de hoy. Su aporte muestra que mujeres y hombres construyen el país juntos.',
    ejercicios: [
      'Relacionar a cada lideresa con su aporte (7 min).',
      'Ordenarlas en una línea de tiempo (6 min).',
      'Escribir sobre una mujer líder de su comunidad (7 min).',
    ],
    juego: '«¿Quién soy?»: un niño da pistas de una lideresa y el curso adivina.',
    evaluacion: {
      hacer1: { que: 'Relaciona lideresas con sus aportes', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Describe el aporte de una mujer de su comunidad', medicion: 'niveles' },
      ser: { que: 'Valora el aporte de las mujeres', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mujeres que lideran',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe su aporte.'],
          columnas: ['Lideresa', 'Aporte'],
          filas: [
            ['Bartolina Sisa', ''],
            ['Juana Azurduy', ''],
            ['Adela Zamudio', ''],
            ['Domitila Chungara', ''],
          ],
        },
      ],
      bitacora: 'Una mujer líder de mi comunidad: ________',
    },
    clave: [
      'lideró la rebelión de 1781 · luchó en las republiquetas · escritora y educadora · dirigente minera por la democracia',
    ],
  },
  {
    id: 'cs5-heroes-indigenas',
    tema: /l[ií]deres y h[eé]roes/i,
    titulo: 'Líderes y héroes de los pueblos indígenas',
    reto: '¿Por qué hay calles con el nombre de Túpac Katari?',
    calentamiento: 'Nombrar calles, plazas o escuelas con nombres de líderes indígenas.',
    explicacion:
      'Los pueblos tuvieron líderes que defendieron su tierra y su dignidad: Tomás Katari, Túpac Katari y Bartolina Sisa (siglo XVIII), Pablo Zárate Willka (1899), Apiaguaiki Tumpa (pueblo guaraní, Kuruyuki 1892), Santos Marka T’ula (defensa de las tierras comunales con documentos, siglo XX). Su memoria se honra en la historia y en los nombres de lugares.',
    ejercicios: [
      'Relacionar líderes con su lucha y época (7 min).',
      'Hacer una ficha biográfica de un líder (8 min).',
      'Explicar por qué se lo recuerda (5 min).',
    ],
    juego: '«Galería de héroes»: cada grupo presenta a su líder con una frase y un dibujo.',
    evaluacion: {
      hacer1: { que: 'Relaciona líderes con su lucha', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Elabora una ficha biográfica', medicion: 'niveles' },
      ser: { que: 'Valora la memoria de los pueblos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Héroes de los pueblos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Líder', 'Pueblo o región', 'Qué defendió'],
          filas: [
            ['Túpac Katari', '', ''],
            ['Apiaguaiki Tumpa', '', ''],
            ['Zárate Willka', '', ''],
          ],
        },
      ],
      bitacora: 'Un lugar con el nombre de un líder indígena: ________',
    },
    clave: [
      'aymara, La Paz, justicia y fin de abusos · guaraní, Chaco, su territorio · aymara, altiplano, tierras comunales',
    ],
  },
  {
    id: 'cs5-saberes',
    tema: /saberes ancestrales/i,
    titulo: 'Los saberes ancestrales y la Madre Tierra',
    reto: '¿Cómo sabían los abuelos si iba a llover sin ver el pronóstico?',
    calentamiento: 'Preguntar qué señales de la naturaleza usan en su familia.',
    explicacion:
      'Los saberes ancestrales son conocimientos de los pueblos transmitidos por generaciones: leer señales de la naturaleza (el canto de aves, la floración), el calendario agrícola, la medicina kallawaya (Patrimonio de la Humanidad), los suka kollus y qochas para el agua, el ayni y la minka. Se basan en la reciprocidad: cuidar a la Madre Tierra que nos da la vida.',
    ejercicios: [
      'Recoger señales de la naturaleza que conocen (7 min).',
      'Relacionar saberes con su uso (6 min).',
      'Comparar un saber ancestral con uno científico (7 min).',
    ],
    juego: '«El sabio de la comunidad»: cada grupo explica un saber como lo contaría un abuelo.',
    evaluacion: {
      hacer1: { que: 'Describe saberes ancestrales', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Explica la reciprocidad con la Madre Tierra', medicion: 'niveles' },
      ser: { que: 'Valora los saberes de su familia', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Saberes de los abuelos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Saber', 'Para qué sirve'],
          filas: [
            ['Señales de la naturaleza', ''],
            ['Calendario agrícola', ''],
            ['Medicina kallawaya', ''],
          ],
        },
        { tipo: 'lineas', instrucciones: ['Un saber de mi familia.'], rotulos: ['Saber:'] },
      ],
      bitacora: 'Quién me enseñó un saber ancestral: ________',
    },
    clave: [
      'predecir lluvias o heladas · saber cuándo sembrar y cosechar · curar con plantas',
      'Un saber real de su familia.',
    ],
  },
  {
    id: 'cs5-sociedad-plural',
    tema: /sociedad plural|^construcci[oó]n$/i,
    titulo: 'La construcción de una sociedad plural',
    reto: '¿Cómo convivimos siendo tan distintos?',
    calentamiento: 'Hacer una lista de idiomas, comidas y fiestas que hay en el curso.',
    explicacion:
      'Una sociedad plural reconoce que conviven distintas culturas, idiomas, creencias y formas de pensar, todas con igual valor. Se construye con interculturalidad: conocer, respetar y aprender del otro; con diálogo para resolver conflictos; y con igualdad de derechos y oportunidades para todos.',
    ejercicios: [
      'Mapear la diversidad del curso (7 min).',
      'Resolver un conflicto con diálogo intercultural (7 min).',
      'Escribir acuerdos de convivencia (6 min).',
    ],
    juego:
      '«El tejido del curso»: cada niño aporta un hilo de color (algo de su cultura) a un tejido común.',
    evaluacion: {
      hacer1: { que: 'Explica qué es una sociedad plural', medicion: 'niveles' },
      hacer2: { que: 'Propone acuerdos de convivencia', medicion: 'conteo', meta: 3 },
      ser: { que: 'Convive con respeto con quien es diferente', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Convivimos en la diversidad',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Escribe tres acuerdos de convivencia intercultural.'],
          rotulos: ['1.', '2.', '3.'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Algo que aprendí de otra cultura.'],
          rotulos: ['Aprendí:'],
        },
      ],
      bitacora: 'Algo de mi cultura que compartí hoy: ________',
    },
    clave: [
      'Por ejemplo: respetar los idiomas · escuchar sin burlarse · celebrar juntos',
      'Un aprendizaje concreto.',
    ],
  },
]

const S6 = [
  {
    id: 'cs6-abya-yala',
    tema: /organizaci[oó]n pol[ií]tica y social de (las naciones|los pueblos del abya)/i,
    titulo: 'La organización de los pueblos del Abya Yala',
    reto: '¿Cómo se organizaban los grandes pueblos de América antes de 1492?',
    calentamiento: 'Ubicar en un mapa de América a mayas, aztecas e incas.',
    explicacion:
      'Abya Yala es el nombre que el pueblo kuna da a América. En el norte y centro, los aztecas (mexicas) tenían su capital en Tenochtitlan y los mayas ciudades-estado con escritura y calendario. En el sur, los incas organizaron el Tawantinsuyu en cuatro suyus, con el ayllu como base, el ayni y la mita como formas de trabajo y caminos con tambos. Otros pueblos vivían en comunidades más pequeñas.',
    ejercicios: [
      'Ubicar pueblos en el mapa de América (6 min).',
      'Comparar su organización política (7 min).',
      'Explicar el ayllu y el ayni (7 min).',
    ],
    juego:
      '«Los chasquis»: carrera de relevos llevando un mensaje con nudos (quipu) de un grupo a otro.',
    evaluacion: {
      hacer1: { que: 'Ubica pueblos del Abya Yala', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Compara su organización', medicion: 'niveles' },
      ser: { que: 'Valora la organización de los pueblos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Pueblos del Abya Yala',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Pueblo', 'Región', 'Algo que los distingue'],
          filas: [
            ['Mayas', '', ''],
            ['Aztecas', '', ''],
            ['Incas', '', ''],
          ],
        },
      ],
      bitacora: 'El ayllu se parece a mi comunidad en: ________',
    },
    clave: [
      'Centroamérica, escritura y calendario · México, Tenochtitlan · Andes, Tawantinsuyu, caminos y quipus',
    ],
  },
  {
    id: 'cs6-invasion-europea',
    tema: /principios de convivencia|abya yala y la invasi/i,
    titulo: 'Convivencia de los pueblos y la invasión europea',
    reto: '¿Qué principios guiaban la vida en comunidad antes de la invasión?',
    calentamiento: 'Leer en voz alta: ama suwa, ama llulla, ama qhilla.',
    explicacion:
      'Los pueblos del Abya Yala vivían con principios como la reciprocidad (ayni), la complementariedad, el trabajo comunitario y el respeto a la Madre Tierra: ama suwa (no seas ladrón), ama llulla (no seas mentiroso), ama qhilla (no seas flojo). Desde 1492 la invasión europea trajo guerras, enfermedades, esclavitud y pérdida de tierras; murió gran parte de la población y se impusieron otra religión e idioma.',
    ejercicios: [
      'Explicar tres principios con ejemplos de hoy (7 min).',
      'Clasificar consecuencias de la invasión (7 min).',
      'Proponer cómo vivir esos principios en el curso (6 min).',
    ],
    juego:
      '«Ayni en el aula»: los grupos se ayudan a terminar una tarea y luego devuelven la ayuda.',
    evaluacion: {
      hacer1: { que: 'Explica principios de convivencia', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Explica consecuencias de la invasión', medicion: 'conteo', meta: 3 },
      ser: { que: 'Practica la reciprocidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Principios y consecuencias',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe qué significa y un ejemplo.'],
          columnas: ['Principio', 'Ejemplo de hoy'],
          filas: [
            ['Ama suwa', ''],
            ['Ama llulla', ''],
            ['Ama qhilla', ''],
            ['Ayni', ''],
          ],
        },
      ],
      bitacora: 'Un principio que practico en casa: ________',
    },
    clave: ['no robar · decir la verdad · cumplir mis tareas · ayudar y devolver la ayuda'],
  },
  {
    id: 'cs6-resistencia',
    tema: /movimientos de resistencia/i,
    titulo: 'La resistencia de los pueblos contra el sometimiento',
    reto: '¿Los pueblos aceptaron sin más la Colonia?',
    calentamiento: 'Nombrar rebeldes que conocen de América.',
    explicacion:
      'Desde la invasión, los pueblos resistieron: Manco Inca y la resistencia de Vilcabamba, el Taki Onqoy (movimiento que rechazó la religión impuesta), las rebeliones de Túpac Amaru II, Tomás Katari, Túpac Katari y Bartolina Sisa (1780-1781), y la resistencia de pueblos de tierras bajas como los chiriguanos (guaraníes). También resistieron conservando su idioma, sus fiestas y sus formas de organización.',
    ejercicios: [
      'Hacer una línea de tiempo de la resistencia (7 min).',
      'Distinguir resistencia armada y cultural (7 min).',
      'Escribir el legado de un líder (6 min).',
    ],
    juego:
      '«Resistencia cultural»: cada grupo enseña al curso una palabra, canción o juego de un pueblo originario.',
    evaluacion: {
      hacer1: { que: 'Ordena movimientos de resistencia', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Distingue tipos de resistencia', medicion: 'niveles' },
      ser: { que: 'Valora la lucha por la dignidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Resistencia',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Clasifica.'],
          columnas: ['Resistencia', '¿Armada o cultural?'],
          filas: [
            ['Cerco de La Paz', ''],
            ['Conservar el idioma', ''],
            ['Taki Onqoy', ''],
            ['Fiestas propias', ''],
          ],
        },
      ],
      bitacora: 'Una forma de resistencia cultural que sigue viva: ________',
    },
    clave: ['armada · cultural · cultural y religiosa · cultural'],
  },
  {
    id: 'cs6-iglesia',
    tema: /iglesia|evangelizaci/i,
    titulo: 'La Iglesia y la evangelización en la Colonia',
    reto: '¿Por qué en casi todos los pueblos hay una iglesia en la plaza?',
    calentamiento: 'Mostrar fotos de las misiones de Chiquitos y de una iglesia colonial andina.',
    explicacion:
      'La Corona española justificó la conquista con la evangelización: imponer la religión católica a los pueblos. Hubo extirpación de idolatrías, es decir, destrucción de lugares sagrados y castigos. Algunos religiosos, como Bartolomé de las Casas, denunciaron los abusos. Los jesuitas fundaron las misiones de Moxos y Chiquitos, hoy patrimonio. Los pueblos mezclaron sus creencias con las impuestas (sincretismo).',
    ejercicios: [
      'Explicar qué fue la evangelización (6 min).',
      'Distinguir hechos de abuso y de defensa de los indígenas (7 min).',
      'Describir las misiones de Chiquitos (7 min).',
    ],
    juego:
      '«Detectives del patrimonio»: los grupos describen una iglesia colonial con lupa: materiales, figuras, mezcla de culturas.',
    evaluacion: {
      hacer1: { que: 'Explica la evangelización', medicion: 'niveles' },
      hacer2: { que: 'Describe las misiones jesuíticas', medicion: 'conteo', meta: 2 },
      ser: { que: 'Respeta las creencias de todos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Iglesia y Colonia',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Responde.'],
          rotulos: [
            '¿Qué fue la evangelización?',
            '¿Qué denunció Bartolomé de las Casas?',
            '¿Dónde están las misiones jesuíticas?',
            '¿Qué es el sincretismo?',
          ],
        },
      ],
      bitacora: 'Una iglesia o fiesta de mi región con mezcla de culturas: ________',
    },
    clave: [
      'imponer la religión católica · los abusos contra los indígenas · Chiquitos y Moxos · mezcla de creencias',
    ],
  },
  {
    id: 'cs6-naturaleza',
    tema: /v[ií]nculo de los pueblos/i,
    titulo: 'El vínculo de los pueblos originarios con la naturaleza',
    reto: '¿Por qué se ch’alla a la Pachamama?',
    calentamiento: 'Preguntar qué costumbres de cuidado de la tierra hay en su familia.',
    explicacion:
      'Para los pueblos originarios la naturaleza no es solo un recurso: es la Madre Tierra que da la vida, y el ser humano es parte de ella. De ahí vienen prácticas como agradecer antes de sembrar, descansar la tierra (aynuqa), usar solo lo necesario y compartir. La Ley 071 de Derechos de la Madre Tierra recoge esa idea.',
    ejercicios: [
      'Relacionar prácticas con el cuidado de la tierra (7 min).',
      'Comparar «recurso» y «Madre Tierra» (6 min).',
      'Proponer un compromiso de cuidado (7 min).',
    ],
    juego:
      '«La rueda de la vida»: los niños forman una cadena de seres vivos y ven qué pasa si falta uno.',
    evaluacion: {
      hacer1: { que: 'Explica la relación con la Madre Tierra', medicion: 'niveles' },
      hacer2: { que: 'Propone acciones de cuidado', medicion: 'conteo', meta: 3 },
      ser: { que: 'Cuida la Madre Tierra', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Somos parte de la tierra',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe para qué sirve.'],
          columnas: ['Práctica', 'Cuida...'],
          filas: [
            ['Descansar la tierra', ''],
            ['Sembrar según el calendario', ''],
            ['Usar solo lo necesario', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Mi compromiso con la Madre Tierra.'],
          rotulos: ['Me comprometo a...'],
        },
      ],
      bitacora: 'Una costumbre de mi familia con la tierra: ________',
    },
    clave: ['el suelo · las cosechas · los recursos para todos', 'Un compromiso concreto.'],
  },
  {
    id: 'cs6-territorio',
    tema: /historia territorial|por v[ií]a diplom/i,
    titulo: 'La historia territorial de Bolivia',
    reto: '¿Se perdió territorio solo por guerras?',
    calentamiento: 'Comparar el mapa de 1825 con el actual y colorear lo perdido.',
    explicacion:
      'Bolivia perdió territorio por guerras y por vía diplomática (tratados). Por guerras: el Litoral con Chile (Guerra del Pacífico, Tratado de 1904), el Acre con Brasil (Guerra del Acre, Tratado de Petrópolis, 1903) y el Chaco con Paraguay (Guerra del Chaco, Tratado de 1938). Por tratados sin guerra: zonas con Brasil (1867), con Argentina (Chaco Central, Puna de Atacama) y con Perú (1909).',
    ejercicios: [
      'Clasificar pérdidas por guerra o por tratado (7 min).',
      'Ubicarlas en el mapa (7 min).',
      'Ordenarlas por año (6 min).',
    ],
    juego:
      '«El mapa que se achica»: los grupos recortan las zonas perdidas de un mapa de 1825 en orden de fecha.',
    evaluacion: {
      hacer1: { que: 'Clasifica pérdidas por guerra y diplomacia', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Ubica las pérdidas en el mapa', medicion: 'conteo', meta: 4 },
      ser: { que: 'Valora la soberanía del país', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Territorio de Bolivia',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Territorio', 'País', 'Guerra o tratado'],
          filas: [
            ['Litoral', '', ''],
            ['Acre', '', ''],
            ['Chaco Boreal', '', ''],
            ['Puna de Atacama', '', ''],
          ],
        },
      ],
      bitacora: 'Lo que me hizo pensar el mapa: ________',
    },
    clave: ['Chile, guerra · Brasil, guerra · Paraguay, guerra · Argentina, tratado'],
  },
  {
    id: 'cs6-barones',
    tema: /barones del esta/i,
    titulo: 'Los barones del estaño',
    reto: '¿Quién se quedaba con la riqueza del estaño?',
    calentamiento: 'Mostrar una lata y explicar que se hace con estaño.',
    explicacion:
      'A inicios del siglo XX el estaño fue el principal producto de exportación. Tres empresarios, Simón I. Patiño, Mauricio Hochschild y Carlos Víctor Aramayo, controlaban la mayor parte de la minería y tenían gran influencia política; se los llamó «barones del estaño». Gran parte de la riqueza salía del país, mientras los mineros trabajaban en condiciones muy duras. En 1952 las minas grandes fueron nacionalizadas.',
    ejercicios: [
      'Leer datos de exportación del estaño (7 min).',
      'Comparar la vida del minero y la del empresario (7 min).',
      'Explicar qué cambió en 1952 (6 min).',
    ],
    juego:
      '«¿A dónde va la riqueza?»: con fichas, los grupos reparten la ganancia de una mina como era antes y como sería justo.',
    evaluacion: {
      hacer1: { que: 'Explica quiénes eran los barones del estaño', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Explica las condiciones de los mineros', medicion: 'niveles' },
      ser: { que: 'Reflexiona sobre el uso justo de la riqueza', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El estaño',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Responde.'],
          rotulos: [
            '¿Quiénes eran los tres barones?',
            '¿Qué producto exportaban?',
            '¿Cómo vivían los mineros?',
            '¿Qué pasó en 1952?',
          ],
        },
      ],
      bitacora: 'Un objeto que tiene estaño: ________',
    },
    clave: [
      'Patiño, Hochschild y Aramayo · estaño · con salarios bajos y mucho riesgo · nacionalización de las minas',
    ],
  },
  {
    id: 'cs6-revolucion',
    tema: /revoluci[oó]n (nacional )?de 1952/i,
    titulo: 'La Revolución Nacional de 1952',
    reto: '¿Desde cuándo votan todas las personas en Bolivia?',
    calentamiento: 'Preguntar a qué edad votan sus papás y si sus abuelos votaban.',
    explicacion:
      'El 9 de abril de 1952 una revolución con participación de mineros, campesinos y sectores urbanos cambió el país. Sus conquistas: el voto universal (antes solo votaban hombres que sabían leer y tenían renta), la nacionalización de las minas (1952), la Reforma Agraria (1953: «la tierra es de quien la trabaja») y la reforma educativa (1955) que llevó escuelas al campo.',
    ejercicios: [
      'Relacionar cada conquista con su año (7 min).',
      'Comparar quién votaba antes y después (6 min).',
      'Explicar qué cambió para los campesinos (7 min).',
    ],
    juego:
      '«Antes y después de 1952»: los grupos dramatizan una elección de antes y una de después.',
    evaluacion: {
      hacer1: { que: 'Nombra las conquistas de 1952', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Explica cambios en la vida de la gente', medicion: 'niveles' },
      ser: { que: 'Valora el derecho al voto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'La Revolución de 1952',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Conquista', 'Año', 'Qué cambió'],
          filas: [
            ['Voto universal', '', ''],
            ['Nacionalización de minas', '', ''],
            ['Reforma Agraria', '', ''],
            ['Reforma educativa', '', ''],
          ],
        },
      ],
      bitacora: 'Alguien de mi familia que vivió esos cambios: ________',
    },
    clave: [
      '1952, votan todos · 1952, minas del Estado · 1953, tierra para quien la trabaja · 1955, escuelas en el campo',
    ],
  },
  {
    id: 'cs6-dictaduras',
    tema: /per[ií]odos dictatoriales y el retorno/i,
    titulo: 'Las dictaduras y el retorno a la democracia',
    reto: '¿Qué pasa cuando nadie puede elegir a sus autoridades?',
    calentamiento: 'Leer una noticia de 1982 sobre el retorno a la democracia.',
    explicacion:
      'Entre 1964 y 1982 Bolivia tuvo varios gobiernos militares que llegaron por golpes de Estado. Hubo persecución, exilio, desapariciones y restricción de libertades. La sociedad resistió: la huelga de hambre de 1977-1978, iniciada por cuatro mujeres mineras con Domitila Chungara, logró la amnistía. El 10 de octubre de 1982 se recuperó la democracia. Se recuerda como el Día de la Democracia.',
    ejercicios: [
      'Distinguir dictadura y democracia (6 min).',
      'Ordenar hechos 1964-1982 (7 min).',
      'Explicar el aporte de las mujeres mineras (7 min).',
    ],
    juego:
      '«Votamos o nos imponen»: una regla del curso se impone y otra se vota; luego se comparan.',
    evaluacion: {
      hacer1: { que: 'Distingue dictadura y democracia', medicion: 'niveles' },
      hacer2: { que: 'Ordena hechos del retorno a la democracia', medicion: 'conteo', meta: 3 },
      ser: { que: 'Valora la libertad y la democracia', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Democracia recuperada',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Compara.'],
          columnas: ['', 'Dictadura', 'Democracia'],
          filas: [
            ['Cómo llega al poder', '', ''],
            ['Libertades', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['¿Qué pasó el 10 de octubre de 1982?'],
          rotulos: ['Pasó...'],
        },
      ],
      bitacora: 'Por qué es importante votar: ________',
    },
    clave: [
      'golpe de Estado, elecciones · restringidas, garantizadas',
      'se recuperó la democracia',
    ],
  },
  {
    id: 'cs6-memoria',
    tema: /memoria hist[oó]rica/i,
    titulo: 'La memoria histórica y los derechos conquistados',
    reto: '¿Los derechos que tenemos siempre existieron?',
    calentamiento: 'Preguntar a un abuelo qué derechos no tenía de niño.',
    explicacion:
      'Muchos derechos que hoy tenemos se conquistaron con luchas: el voto universal y la tierra (1952-1953), la democracia (1982), el reconocimiento de territorios indígenas (1990), la igualdad de mujeres y hombres, los derechos de niñas y niños (Código Niña, Niño y Adolescente) y la Constitución de 2009. La memoria histórica es recordar esas luchas para no perder lo conquistado.',
    ejercicios: [
      'Relacionar derechos con la lucha que los consiguió (7 min).',
      'Entrevistar a un compañero sobre la historia de su familia (7 min).',
      'Hacer una línea de tiempo de derechos (6 min).',
    ],
    juego: '«Museo de la memoria»: cada grupo arma una vitrina con un derecho y su historia.',
    evaluacion: {
      hacer1: { que: 'Relaciona derechos con luchas históricas', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Elabora una línea de tiempo', medicion: 'niveles' },
      ser: { que: 'Defiende los derechos de todos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Derechos conquistados',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa.'],
          columnas: ['Derecho', 'Año', 'Quiénes lucharon'],
          filas: [
            ['Voto universal', '', ''],
            ['Democracia', '', ''],
            ['Territorio indígena', '', ''],
          ],
        },
      ],
      bitacora: 'Un derecho que mis abuelos no tenían: ________',
    },
    clave: [
      '1952, mineros y campesinos · 1982, la sociedad y las mujeres mineras · 1990, pueblos de tierras bajas',
    ],
  },
  {
    id: 'cs6-democracia',
    tema: /democracia representativa|formas de democracia/i,
    titulo: 'Las formas de democracia en Bolivia',
    reto: '¿Votar es la única forma de participar?',
    calentamiento: 'Recordar cómo se eligió al presidente del curso.',
    explicacion:
      'La Constitución (Art. 11) reconoce tres formas de democracia. Representativa: elegimos autoridades con el voto. Participativa o directa: referéndum, iniciativa ciudadana, revocatoria de mandato, cabildo, asamblea y consulta previa. Comunitaria: los pueblos eligen autoridades según sus normas y procedimientos propios, por ejemplo por turno o por consenso.',
    ejercicios: [
      'Clasificar ejemplos en las tres formas (7 min).',
      'Explicar el referéndum y el cabildo (6 min).',
      'Describir cómo se eligen autoridades en una comunidad (7 min).',
    ],
    juego:
      '«Tres elecciones»: el curso decide algo por voto, por consenso en asamblea y por referéndum.',
    evaluacion: {
      hacer1: { que: 'Distingue las tres formas de democracia', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Da ejemplos de participación', medicion: 'conteo', meta: 3 },
      ser: { que: 'Participa en las decisiones del curso', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Tres democracias',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Clasifica.'],
          columnas: ['Ejemplo', 'Forma de democracia'],
          filas: [
            ['Elección de presidente', ''],
            ['Referéndum', ''],
            ['Autoridad del ayllu por turno', ''],
            ['Cabildo', ''],
          ],
        },
      ],
      bitacora: 'Cómo se eligen las autoridades de mi barrio o comunidad: ________',
    },
    clave: ['representativa · participativa · comunitaria · participativa'],
  },
  {
    id: 'cs6-convivencia-instituciones',
    tema: /convivencia democr[aá]tica|en las instituciones/i,
    titulo: 'La convivencia democrática en las instituciones',
    reto: '¿Cómo sería la escuela sin acuerdos?',
    calentamiento: 'Leer el reglamento del curso o de la unidad educativa.',
    explicacion:
      'En una institución (escuela, junta vecinal, sindicato) la convivencia democrática se basa en valores: libertad, diálogo, inclusión, participación, igualdad y respeto. Se toman decisiones escuchando a todos, se respetan los acuerdos y los conflictos se resuelven conversando. El gobierno estudiantil y la junta escolar son ejemplos de participación.',
    ejercicios: [
      'Relacionar cada valor con una situación de la escuela (7 min).',
      'Resolver un conflicto con diálogo (7 min).',
      'Redactar acuerdos de convivencia (6 min).',
    ],
    juego:
      '«El consejo del curso»: el curso trata un problema real en asamblea con turnos de palabra.',
    evaluacion: {
      hacer1: { que: 'Relaciona valores con situaciones', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Propone acuerdos de convivencia', medicion: 'conteo', meta: 3 },
      ser: { que: 'Dialoga y respeta los acuerdos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Convivimos en democracia',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe un ejemplo en la escuela.'],
          columnas: ['Valor', 'Ejemplo'],
          filas: [
            ['Diálogo', ''],
            ['Inclusión', ''],
            ['Participación', ''],
            ['Igualdad', ''],
          ],
        },
        { tipo: 'lineas', instrucciones: ['Un acuerdo para el curso.'], rotulos: ['Acuerdo:'] },
      ],
      bitacora: 'Una institución de mi comunidad: ________',
    },
    clave: [
      'conversar para resolver conflictos · que todos jueguen · votar en el gobierno estudiantil · mismas reglas para todos',
      'Un acuerdo claro.',
    ],
  },
  {
    id: 'cs6-politica-servicio',
    tema: /pol[ií]tica como servicio/i,
    titulo: 'La política como servicio al pueblo',
    reto: '¿Para qué elegimos autoridades?',
    calentamiento: 'Hacer una lista de cualidades de una buena autoridad.',
    explicacion:
      'La política es la actividad de organizar la vida en común y decidir sobre lo que es de todos. Una autoridad recibe el poder del pueblo para servir, no para servirse: debe ser honesta, rendir cuentas, escuchar y cumplir la ley. En las comunidades andinas el cargo es un servicio por turno a la comunidad. La ciudadanía controla a sus autoridades (control social).',
    ejercicios: [
      'Listar cualidades de una autoridad (6 min).',
      'Distinguir «servir» y «servirse» con casos (7 min).',
      'Explicar qué es rendir cuentas (7 min).',
    ],
    juego:
      '«Candidatos del curso»: los grupos presentan una propuesta de servicio y el curso pregunta cómo la cumplirán.',
    evaluacion: {
      hacer1: { que: 'Explica la política como servicio', medicion: 'niveles' },
      hacer2: { que: 'Distingue servir y servirse', medicion: 'conteo', meta: 4 },
      ser: { que: 'Actúa con honestidad en sus cargos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Servir al pueblo',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['¿Sirve o se sirve?'],
          columnas: ['Caso', 'Sirve / Se sirve'],
          filas: [
            ['Rinde cuentas de los gastos', ''],
            ['Contrata a sus parientes', ''],
            ['Escucha a los vecinos', ''],
            ['Usa el auto público para paseos', ''],
          ],
        },
      ],
      bitacora: 'Una autoridad que sirve a mi comunidad: ________',
    },
    clave: ['sirve · se sirve · sirve · se sirve'],
  },
  {
    id: 'cs6-agua',
    tema: /agua/i,
    titulo: 'El derecho universal al agua',
    reto: '¿Cuántos litros de agua usas en un día?',
    calentamiento: 'Calcular el agua de un día: beber, cocinar, lavarse.',
    explicacion:
      'La Constitución reconoce el agua como derecho fundamental para la vida (Art. 16 y 20) y dice que no puede ser privatizada ni concesionada (Art. 373). En el año 2000, en la «Guerra del Agua» de Cochabamba, la población rechazó la privatización del servicio. En 2010 la ONU reconoció el agua potable como derecho humano a propuesta de Bolivia. Cuidarla es responsabilidad de todos.',
    ejercicios: [
      'Calcular el consumo diario de agua (7 min).',
      'Leer los artículos de la Constitución sobre el agua (6 min).',
      'Proponer acciones para ahorrar agua (7 min).',
    ],
    juego:
      '«La gota viajera»: los grupos pasan un vaso de agua sin derramarla y discuten su valor.',
    evaluacion: {
      hacer1: { que: 'Explica el agua como derecho', medicion: 'niveles' },
      hacer2: { que: 'Propone acciones para ahorrar agua', medicion: 'conteo', meta: 3 },
      ser: { que: 'Usa el agua con responsabilidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'El agua es un derecho',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Calcula.'],
          columnas: ['Uso', 'Litros por día'],
          filas: [
            ['Beber', ''],
            ['Cocinar', ''],
            ['Lavarme', ''],
            ['Total', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Tres formas de ahorrar agua.'],
          rotulos: ['1.', '2.', '3.'],
        },
      ],
      bitacora: 'De dónde llega el agua a mi casa: ________',
    },
    clave: [
      'Valores reales del estudiante; el total es la suma.',
      'Por ejemplo: cerrar el grifo, reusar agua, arreglar fugas',
    ],
  },
  {
    id: 'cs6-modelo-economico',
    tema: /modelo econ[oó]mico/i,
    titulo: 'La economía plural y la redistribución',
    reto: '¿Qué es un bono y quién lo paga?',
    calentamiento: 'Preguntar qué bonos conocen en su familia.',
    explicacion:
      'La Constitución (Art. 306) reconoce una economía plural con cuatro formas: comunitaria, estatal, privada y social cooperativa. El Estado recibe ingresos (impuestos, empresas públicas, hidrocarburos) y parte de ellos se redistribuye en servicios y transferencias como el Bono Juancito Pinto, la Renta Dignidad y el Bono Juana Azurduy. Redistribuir significa repartir parte de los ingresos para reducir la desigualdad.',
    ejercicios: [
      'Clasificar ejemplos en las cuatro formas de economía (7 min).',
      'Relacionar bonos con quién los recibe (6 min).',
      'Explicar de dónde salen los recursos (7 min).',
    ],
    juego:
      '«La caja común»: los grupos aportan fichas a una caja y deciden cómo repartirlas de forma justa.',
    evaluacion: {
      hacer1: { que: 'Distingue las formas de economía', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Explica qué es redistribuir', medicion: 'niveles' },
      ser: { que: 'Comparte de forma justa', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Economía plural',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Clasifica.'],
          columnas: ['Ejemplo', 'Forma de economía'],
          filas: [
            ['Empresa estatal', ''],
            ['Tienda de barrio', ''],
            ['Cooperativa minera', ''],
            ['Trabajo comunal del ayllu', ''],
          ],
        },
        {
          tipo: 'tabla',
          instrucciones: ['¿Quién lo recibe?'],
          columnas: ['Bono', 'Lo recibe'],
          filas: [
            ['Juancito Pinto', ''],
            ['Renta Dignidad', ''],
            ['Juana Azurduy', ''],
          ],
        },
      ],
      bitacora: 'Un servicio público que usa mi familia: ________',
    },
    clave: [
      'estatal · privada · social cooperativa · comunitaria',
      'estudiantes · personas mayores · madres y bebés',
    ],
  },
  {
    id: 'cs6-pilares',
    tema: /pilares del desarrollo/i,
    titulo: 'Los pilares de la Agenda Patriótica',
    reto: '¿Qué metas tiene el país para su desarrollo?',
    calentamiento: 'Escribir tres cosas que su comunidad necesita para vivir mejor.',
    explicacion:
      'La Agenda Patriótica 2025 (Ley 650 de 2015) es un plan de largo plazo con 13 pilares, entre ellos: erradicar la pobreza extrema, universalizar los servicios básicos, salud, educación y deporte, soberanía científica y tecnológica, soberanía alimentaria, cuidado de la Madre Tierra y soberanía sobre los recursos naturales. Cada pilar tiene metas que se pueden medir y revisar.',
    ejercicios: [
      'Leer los pilares y explicarlos con palabras propias (7 min).',
      'Relacionar necesidades de la comunidad con pilares (7 min).',
      'Proponer una meta para la escuela (6 min).',
    ],
    juego:
      '«El puente de pilares»: cada grupo construye un pilar de cartón con una meta y forman un puente.',
    evaluacion: {
      hacer1: { que: 'Explica pilares del desarrollo', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Relaciona pilares con su comunidad', medicion: 'niveles' },
      ser: { que: 'Se compromete con su comunidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Pilares del desarrollo',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Relaciona.'],
          columnas: ['Necesidad de mi comunidad', 'Pilar'],
          filas: [
            ['Agua potable', ''],
            ['Escuela con internet', ''],
            ['Producir alimentos', ''],
          ],
        },
        { tipo: 'lineas', instrucciones: ['Una meta para mi escuela.'], rotulos: ['Meta:'] },
      ],
      bitacora: 'El pilar más importante para mi comunidad: ________',
    },
    clave: [
      'servicios básicos · educación y soberanía tecnológica · soberanía alimentaria',
      'Una meta medible.',
    ],
  },
  {
    id: 'cs6-tributaria',
    tema: /cultura tributaria/i,
    titulo: 'La cultura tributaria y el bien común',
    reto: '¿Quién paga la escuela, el hospital y la carretera?',
    calentamiento: 'Mostrar una factura y buscar el monto del impuesto.',
    explicacion:
      'Los impuestos son aportes que las personas y empresas pagan al Estado para financiar lo que es de todos: escuelas, hospitales, caminos, seguridad. Pedir factura ayuda a que el impuesto llegue al Estado. La cultura tributaria es cumplir con esos aportes y controlar que se usen bien. Es parte de ser buen ciudadano.',
    ejercicios: [
      'Leer una factura e identificar sus datos (7 min).',
      'Relacionar impuestos con servicios públicos (6 min).',
      'Explicar por qué pedir factura (7 min).',
    ],
    juego:
      '«La ciudad de los impuestos»: los grupos aportan fichas y construyen con ellas una escuela y un hospital de papel.',
    evaluacion: {
      hacer1: { que: 'Explica para qué sirven los impuestos', medicion: 'niveles' },
      hacer2: { que: 'Identifica datos de una factura', medicion: 'conteo', meta: 4 },
      ser: { que: 'Cumple sus deberes ciudadanos', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Impuestos para todos',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Busca en la factura.'],
          rotulos: ['NIT del vendedor:', 'Fecha:', 'Monto total:', '¿Por qué se pide factura?'],
        },
      ],
      bitacora: 'Un servicio público pagado con impuestos que uso: ________',
    },
    clave: [
      'El dato de la factura real.',
      'para que el impuesto llegue al Estado y financie servicios',
    ],
  },
  {
    id: 'cs6-presupuesto',
    tema: /presupuesto/i,
    titulo: 'El presupuesto y la economía de la comunidad',
    reto: '¿Cómo decide tu familia en qué gastar?',
    calentamiento: 'Hacer la lista de gastos de una semana de una familia imaginaria.',
    explicacion:
      'Un presupuesto compara ingresos (lo que entra) y gastos (lo que sale) para planificar. Las familias, las juntas vecinales y los municipios tienen presupuesto. En el municipio, el Plan Operativo Anual (POA) se elabora con participación de los vecinos, que proponen obras. Si los gastos superan los ingresos hay déficit; si sobra, se puede ahorrar.',
    ejercicios: [
      'Armar un presupuesto familiar (8 min).',
      'Calcular superávit o déficit (6 min).',
      'Proponer una obra para el POA del barrio (6 min).',
    ],
    juego:
      '«La feria del presupuesto»: cada grupo tiene Bs 100 de papel para organizar una fiesta del curso.',
    evaluacion: {
      hacer1: { que: 'Elabora un presupuesto sencillo', medicion: 'niveles' },
      hacer2: { que: 'Calcula superávit o déficit', medicion: 'conteo', meta: 3 },
      ser: { que: 'Usa el dinero con responsabilidad', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Mi presupuesto',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa el presupuesto.'],
          columnas: ['Concepto', 'Bs'],
          filas: [
            ['Ingresos', '500'],
            ['Comida', '250'],
            ['Pasajes', '80'],
            ['Útiles', '70'],
            ['Sobra o falta', ''],
          ],
        },
      ],
      bitacora: 'Una obra que propondría para mi barrio: ________',
    },
    clave: ['sobran Bs 100 (superávit)'],
  },
  {
    id: 'cs6-violencia',
    tema: /tipos de violencia/i,
    titulo: 'Los tipos de violencia, sus causas y consecuencias',
    reto: '¿La violencia es solo pegar?',
    calentamiento: 'Clasificar situaciones en «me hace daño» o «no me hace daño».',
    explicacion:
      'La violencia es cualquier acción que daña a otra persona. Puede ser física (golpes), psicológica (insultos, amenazas, humillaciones), sexual, económica (quitar o controlar el dinero) o digital (acoso en redes). Sus causas pueden ser el machismo, la falta de diálogo o patrones aprendidos. Sus consecuencias: miedo, baja autoestima, heridas. Hay que pedir ayuda: Defensoría de la Niñez, línea 156.',
    ejercicios: [
      'Clasificar situaciones por tipo de violencia (7 min).',
      'Relacionar causas y consecuencias (7 min).',
      'Identificar a quién pedir ayuda (6 min).',
    ],
    juego:
      '«Semáforo»: el maestro lee situaciones y el curso levanta rojo (violencia), amarillo (cuidado) o verde (buen trato).',
    evaluacion: {
      hacer1: { que: 'Distingue tipos de violencia', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Sabe a quién pedir ayuda', medicion: 'cotejo' },
      ser: { que: 'Trata a los demás con respeto', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Alto a la violencia',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Clasifica.'],
          columnas: ['Situación', 'Tipo de violencia'],
          filas: [
            ['Un empujón', ''],
            ['Insultos', ''],
            ['Burlas por WhatsApp', ''],
            ['Quitar el dinero del recreo', ''],
          ],
        },
        { tipo: 'lineas', instrucciones: ['¿A quién pido ayuda?'], rotulos: ['Persona o lugar:'] },
      ],
      bitacora: 'Algo que haré para el buen trato: ________',
    },
    clave: [
      'física · psicológica · digital · económica',
      'Defensoría de la Niñez, maestro o familiar de confianza',
    ],
  },
  {
    id: 'cs6-bullying',
    tema: /bullying|bullyng/i,
    titulo: 'Prevenir el bullying',
    reto: '¿Qué harías si ves que siempre molestan al mismo compañero?',
    calentamiento: 'Leer un caso corto de acoso escolar.',
    explicacion:
      'El bullying o acoso escolar es cuando un estudiante es molestado, humillado o excluido de forma repetida por otros, con abuso de poder. Hay tres actores: quien agrede, quien es agredido y quienes miran. Para prevenirlo: no reír ni compartir burlas, apoyar a la víctima, avisar a un adulto y acordar normas de buen trato en la escuela, la familia y la comunidad.',
    ejercicios: [
      'Identificar los tres actores en un caso (6 min).',
      'Proponer qué hacer si eres testigo (7 min).',
      'Hacer un acuerdo antibullying del curso (7 min).',
    ],
    juego:
      '«Cambia el final»: los grupos dramatizan un caso de bullying y lo terminan con una buena acción.',
    evaluacion: {
      hacer1: { que: 'Reconoce situaciones de bullying', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Propone acciones de prevención', medicion: 'conteo', meta: 3 },
      ser: { que: 'Defiende a quien es molestado', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Sin bullying',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Responde.'],
          rotulos: ['¿Qué es el bullying?', '¿Qué hago si lo veo?', '¿A quién aviso?'],
        },
        { tipo: 'lineas', instrucciones: ['Nuestro acuerdo antibullying.'], rotulos: ['Acuerdo:'] },
      ],
      bitacora: 'Una persona a la que puedo apoyar: ________',
    },
    clave: [
      'molestar a alguien repetidamente · apoyarlo y no reírme · a un maestro o familiar',
      'Un acuerdo claro.',
    ],
  },
  {
    id: 'cs6-seguridad-vial',
    tema: /seguridad vial/i,
    titulo: 'La seguridad vial y la prevención de accidentes',
    reto: '¿Por qué hay tantos accidentes de tránsito?',
    calentamiento: 'Mostrar señales de tránsito y adivinar su significado.',
    explicacion:
      'La seguridad vial son las normas y conductas para evitar accidentes en calles y carreteras. Las causas más comunes son exceso de velocidad, conducir tras beber alcohol, distraerse con el celular y no respetar señales. Como peatones: cruzar por la cebra, mirar a ambos lados y respetar el semáforo; en vehículo: usar cinturón y casco en moto.',
    ejercicios: [
      'Reconocer señales de tránsito (6 min).',
      'Leer estadísticas de accidentes y sacar conclusiones (7 min).',
      'Hacer un mapa de riesgos del camino a la escuela (7 min).',
    ],
    juego:
      '«Calle segura»: en el patio se arma un cruce con cebra y semáforo y los niños practican.',
    evaluacion: {
      hacer1: { que: 'Reconoce señales de tránsito', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Explica causas y prevención de accidentes', medicion: 'conteo', meta: 3 },
      ser: { que: 'Cumple las normas de tránsito', medicion: 'cotejo' },
    },
    lluvia: PLAN_B,
    pagina: {
      titulo: 'Camino seguro',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe cómo prevenir.'],
          columnas: ['Causa', 'Cómo prevenir'],
          filas: [
            ['Exceso de velocidad', ''],
            ['Celular al conducir', ''],
            ['Cruzar sin mirar', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Un peligro en mi camino a la escuela.'],
          rotulos: ['Peligro:'],
        },
      ],
      bitacora: 'Una regla de tránsito que cumplo: ________',
    },
    clave: [
      'respetar límites · no usar el celular · cruzar por la cebra mirando a ambos lados',
      'Un peligro real.',
    ],
  },
]

export const GUIAS_CIENCIAS_SOCIALES = { 4: S4, 5: S5, 6: S6 }

export const FAMILIA_CIENCIAS_SOCIALES = {
  id: 'ciencias-sociales',
  nombre: 'Ciencias Sociales',
  area: /ciencias sociales/i,
  grados: [4, 5, 6],
  // `grado` lo pasa familiaDeTema (index.js); sin él, vale cualquier grado.
  temas: {
    test: (tema, grado) =>
      (GUIAS_CIENCIAS_SOCIALES[grado] ?? Object.values(GUIAS_CIENCIAS_SOCIALES).flat()).some((g) =>
        g.tema.test(tema),
      ),
  },
  molde: MOLDES.sociales,
  deporte: false,
  lugar: 'aula',
  rotulos: { calentamiento: 'Pregunta disparadora', planB: 'Si falta tiempo' },
}
