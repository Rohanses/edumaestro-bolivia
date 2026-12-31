/**
 * Talleres listos para niños de Primaria (dueño, 11-12-2026: «quiero que tú
 * crees los talleres y yo sólo tenga que elegir»; luego: «que abarquen más
 * cursos y edades, y que se puedan enseñar por niveles, por ejemplo
 * hidroponía… danza también»). De una lista de 28, el dueño dijo «continúa
 * con tu sugerencia»: hidroponía, danza y ciencia.
 *
 * Cada taller sirve para TODA la Primaria y se enseña en tres niveles:
 *   Nivel 1 → 1.° y 2.° de Primaria · Nivel 2 → 3.° y 4.° · Nivel 3 → 5.° y 6.°
 * Un niño empieza en el nivel de su curso y puede seguir subiendo, y una
 * familia con hijos de cursos distintos hace el mismo taller junta.
 *
 * La tabla `taller_lecciones` no tiene columna de nivel: el nivel viaja al
 * inicio del título («Nivel 2 · …») y `nivelDeLeccion` lo vuelve a leer. El
 * curso viaja como edad (grado + 5) porque `talleres` tampoco tiene curso.
 *
 * Cada taller es MIXTO (dueño, 12-12-2026): una primera parte teórica en la
 * plataforma (las lecciones de cada nivel, con cosas fáciles de conseguir) y
 * una práctica en vivo, presencial o por clase virtual. La práctica de cada
 * nivel viaja como una lección más, «Nivel N · Práctica · …», para que el
 * dueño la pueda editar en /admin como cualquier otra; el día, el lugar y el
 * link de la clase virtual los pone el dueño al publicar.
 */

export const NIVELES = [
  { n: 1, desde: 1, hasta: 2, nombre: 'Nivel 1', cursos: '1.° y 2.° de Primaria' },
  { n: 2, desde: 3, hasta: 4, nombre: 'Nivel 2', cursos: '3.° y 4.° de Primaria' },
  { n: 3, desde: 5, hasta: 6, nombre: 'Nivel 3', cursos: '5.° y 6.° de Primaria' },
]

/** El nivel donde empieza un niño de Primaria según su curso (1.° → 1, 6.° → 3). */
export const nivelDelGrado = (grado) => Math.min(3, Math.max(1, Math.ceil(Number(grado) / 2)))

/** «Nivel 2 · Armamos la botella» → { nivel: 2, titulo: 'Armamos la botella' }. */
export function nivelDeLeccion(l) {
  const m = /^Nivel ([1-3])\s*·\s*(.*)$/.exec(String(l?.titulo ?? ''))
  const resto = m ? m[2] : String(l?.titulo ?? '')
  const p = /^Práctica\s*·\s*(.*)$/.exec(resto)
  const r = /^Ruta\s*·\s*(.*)$/.exec(resto)
  return {
    nivel: m ? Number(m[1]) : 0,
    titulo: p ? p[1] : r ? r[1] : resto,
    practica: Boolean(p),
    ruta: Boolean(r),
  }
}

export const TALLERES_CATALOGO = [
  {
    // Dueño, 17-12-2026: «mejor que sólo sea un taller de manejo de la
    // plataforma, este fin de semana por la tarde, de forma virtual». No va por
    // niveles ni por curso: es para la familia entera, con el celular en la mano.
    clave: 'manejo-plataforma',
    emoji: '📱',
    titulo: 'Aprende a usar la plataforma',
    paraTodos: true,
    descripcion:
      'Un taller corto y gratis para mamás, papás y sus hijos: cómo entrar, agregar a cada hijo, jugar y ganar chispas ✨, y ver cómo avanza cada uno. Primero 3 lecciones cortas en la app y después una clase en vivo por videollamada, para hacer todo juntos y resolver las dudas.',
    llevar:
      'El celular con batería y datos o wifi, la app abierta con tu cuenta, y el curso de cada hijo (por ejemplo «3.° de Primaria»). Si el profe te dio un código, tenlo a mano.',
    // El fin de semana del pedido; el dueño lo cambia en /admin si elige otra hora.
    dia_practica: 'Sábado 19 de diciembre, 15:00 (hora de Bolivia)',
    fecha_inicio: '2026-12-19',
    fecha_fin: '2026-12-20',
    lecciones: [
      {
        titulo: 'Entrar y agregar a tu hijo',
        texto:
          'Entras con tu cuenta de Google, que es lo más fácil, o con tu correo. Sólo tú tienes cuenta: tu hijo no necesita correo ni celular. La primera vez, toca «Agregar a mi hijo» y ponlo con su nombre o apodo y su curso; si su maestro te dio un código, también puedes escribirlo. Puedes agregar a todos tus hijos, cada uno con su propio avance.',
        actividad:
          'Entra a la app y agrega a cada uno de tus hijos con su curso. Revisa que el nombre y el curso estén bien.',
      },
      {
        titulo: 'Jugar y ganar chispas ✨',
        texto:
          'En «¿Quién juega hoy?» el niño toca su nombre y entra a su patio de juegos. Elige Matemática o Lenguaje y sigue su camino de aprendizajes, que son los de su curso. Gana chispas ✨ por lo que resuelve solito y por superar su propio récord; nunca se pierden. Con unos 10 minutos al día basta; si algo no le sale, el botón «¿No te sale?» le da una ayuda.',
        actividad:
          'Deja que tu hijo juegue una ronda completa y cuenten juntos cuántas chispas ganó.',
      },
      {
        titulo: 'Ver cómo avanza',
        texto:
          'En «Para papá y mamá» ves cómo va cada hijo: qué aprendizajes ya hace solo, cuáles le cuestan y qué actividad pueden hacer en casa sin materiales caros. Ahí también están los juegos para imprimir y los talleres.',
        actividad:
          'Abre «Para papá y mamá», mira el avance de tu hijo y anota una pregunta para traer a la clase en vivo.',
      },
    ],
    practica: {
      titulo: 'Clase en vivo: usamos la plataforma juntos',
      texto:
        'Por videollamada, con el celular en la mano, hacemos todo paso a paso: entrar, agregar a los hijos, jugar una ronda y ver el avance. Al final respondemos las preguntas de cada familia.',
      actividad:
        'Tengan a mano: el celular cargado, la app abierta con su cuenta y sus preguntas anotadas.',
    },
  },
  {
    clave: 'hidroponia',
    emoji: '🥬',
    titulo: 'Hidroponía en casa',
    descripcion:
      'Cultivamos lechuga, albahaca o cebollita sin tierra, sólo con agua y nutrientes, en botellas recicladas. Sirve para tener verduras frescas aunque no haya patio, y enseña ciencia, medición y responsabilidad.',
    llevar:
      'Botellas plásticas de 2 litros, esponja, vasitos plásticos, semillas de lechuga, solución nutritiva para hidroponía (se vende en viveros y agropecuarias), papel oscuro o cinta.',
    practicas: [
      {
        titulo: 'Sembramos juntos',
        texto:
          'En la práctica, presencial o por clase virtual, la profe muestra cómo cortar la esponja y poner las semillas. Cada niño siembra sus cuadraditos al mismo tiempo y los muestra al grupo.',
        actividad: 'Tengan a mano: una esponja, semillas de lechuga, un plato y un poco de agua.',
      },
      {
        titulo: 'Armamos la botella juntos',
        texto:
          'Armamos paso a paso la botella hidropónica con la guía de la profe. Revisamos juntos que la mecha toque el agua y que el agua no cubra el cuello de la planta.',
        actividad:
          'Tengan a mano: una botella de 2 litros cortada por un adulto, un cordón o tira de tela, la plantita de la esponja y la solución nutritiva.',
      },
      {
        titulo: 'Feria del huerto',
        texto:
          'Cada niño muestra su huerto de botellas y su tabla de medidas. Comparamos qué botella creció más y conversamos por qué: luz, aire o alimento.',
        actividad: 'Tengan a mano: su tabla de medidas, una regla y la botella o una foto de ella.',
      },
    ],
    siguiente: 'Huerto y abono casero',
    ruta: [
      {
        icono: '🥬',
        titulo: 'Cultivador de casa',
        texto: 'Ahora cultiva sin ayuda y por más tiempo.',
        retos:
          'Cultiva 3 verduras distintas: lechuga, albahaca y cebollita.\nLleva un diario de 4 semanas con dibujos o fotos.\nCosecha y preparen juntos una ensalada en familia.',
        insignia: 'Insignia 🥬 Cultivador de casa',
      },
      {
        icono: '💧',
        titulo: 'Ingeniero del agua',
        texto: 'Pasamos de una botella a un sistema completo.',
        retos:
          'Arma un huerto vertical de 6 botellas en una pared o reja.\nMide cuánta agua toma cada botella en una semana.\nPrueba una botella con luz y otra a la sombra: ¿qué cambia?',
        insignia: 'Insignia 💧 Ingeniero del agua',
      },
      {
        icono: '🔬',
        titulo: 'Científico de las plantas',
        texto: 'Un experimento de verdad, cambiando sólo una cosa.',
        retos:
          'Dos plantas iguales: una con la mitad de nutriente, otra con lo normal.\nMídelas cada 3 días y haz una tabla.\nDibuja un gráfico de barras y escribe qué descubriste.',
        insignia: 'Insignia 🔬 Científico de las plantas',
      },
      {
        icono: '🏪',
        titulo: 'Pequeño emprendedor',
        texto: 'Lo que cultivas también puede ser un negocio.',
        retos:
          'Calcula cuánto costó tu huerto: botellas, semillas y nutriente.\nCosecha para regalar o vender a los vecinos y anota cuánto juntaste.\nPresenta tu huerto en la feria de tu escuela.',
        insignia: 'Insignia 🏆 Maestro huertero',
      },
    ],
    niveles: [
      [
        {
          titulo: '¿Una planta puede crecer sin tierra?',
          texto:
            'Las plantas no comen tierra: toman de ella agua y alimento. Si les damos el agua y el alimento directamente, pueden crecer sin tierra. A eso se le llama hidroponía, que quiere decir «trabajo en el agua».',
          actividad:
            'Pon la base de una cebollita o de una lechuga en un vaso con un poco de agua, junto a la ventana. Míralo cada día y dibuja las raíces nuevas.',
        },
        {
          titulo: 'Semillas en esponja',
          texto:
            'Un adulto corta una esponja en cuadraditos. Los mojamos y ponemos 2 semillas de lechuga en cada uno. La esponja es la cama de la semilla: guarda el agua y deja pasar el aire.',
          actividad:
            'Siembra 6 cuadraditos de esponja en un plato con un poco de agua. Cuenta cuántas semillas despertaron al tercer día.',
        },
        {
          titulo: 'Las raíces quieren oscuridad',
          texto:
            'A las raíces no les gusta la luz: en el agua con luz crecen algas verdes que les quitan el alimento. Por eso tapamos la botella con papel oscuro y dejamos que las hojas sí reciban sol.',
          actividad:
            'Pon un vaso con agua a la luz y otro tapado con papel oscuro. En una semana compara cuál se puso verde.',
        },
      ],
      [
        {
          titulo: 'Armamos la botella hidropónica',
          texto:
            'Un adulto corta la botella en dos. La parte de arriba va al revés sobre la de abajo, como un embudo: ahí va el vasito con huecos y la esponja con la plantita. Abajo va el agua con nutrientes, y las raíces bajan solas a buscarla.',
          actividad:
            'Arma una botella hidropónica con una de tus plantitas. Fórrala con papel oscuro y ponle un letrero con su nombre y la fecha.',
        },
        {
          titulo: 'El alimento de la planta',
          texto:
            'El agua sola no basta: la planta necesita nutrientes. Se compran en polvo o líquido y se mezclan con agua en la cantidad que dice la etiqueta. Más no es mejor: demasiado alimento quema las raíces.',
          actividad:
            'Con un adulto, lee la etiqueta de la solución nutritiva y prepara 1 litro. Anota cuánto echaste de cada parte.',
        },
        {
          titulo: 'La regla del aire',
          texto:
            'Las raíces también respiran. Cuando la planta crece y baja el agua, queda un espacio de aire entre el vasito y el agua: ahí salen raíces que toman aire. Por eso, con la planta grande, no llenamos la botella hasta arriba.',
          actividad:
            'Cada 3 días marca con un plumón la altura del agua en la botella. ¿Cuántos centímetros bajó en una semana?',
        },
      ],
      [
        {
          titulo: 'Ácido o básico: el detector de repollo',
          texto:
            'Las plantas en hidroponía crecen mejor si el agua no es ni muy ácida ni muy básica (eso se mide con el pH). Con agua de repollo morado vemos si algo es ácido (se pone rosado) o básico (se pone verde o azul).',
          actividad:
            'Un adulto hierve hojas de repollo morado y guarda el agua ya fría. Ponla en 3 vasos: con limón, con bicarbonato y con el agua de tu botella. Anota los colores.',
        },
        {
          titulo: 'Un huerto de varias botellas',
          texto:
            'Con 4 o 6 botellas en fila, o colgadas en una pared, tenemos un pequeño huerto. Cada botella lleva el nombre de la planta, la fecha de siembra y la fecha en que cambiamos el agua (cada 2 o 3 semanas).',
          actividad:
            'Arma al menos 4 botellas con plantas distintas (lechuga, albahaca, perejil, cebollita) y haz una tabla para registrarlas.',
        },
        {
          titulo: 'Medir, comparar y cosechar',
          texto:
            'Un buen cultivador mide: cuánto crece la planta, cuántas hojas tiene y cuánto gastó. La lechuga se cosecha en 5 a 7 semanas, sacando las hojas de afuera para que siga creciendo.',
          actividad:
            'Durante 4 semanas mide tus plantas cada domingo y haz un gráfico de barras. Al final calcula cuánto costó tu lechuga y compáralo con el precio del mercado.',
        },
      ],
    ],
  },
  {
    clave: 'danza-boliviana',
    emoji: '💃',
    titulo: 'Danza folclórica: taquirari',
    // Nombres anteriores: un taller ya publicado con ellos sigue encontrando su arte.
    alias: ['Danzas de Bolivia', 'Danza folclórica'],
    // Un taller por danza, y la misma danza avanza en los 3 niveles (pedido del
    // dueño, que es especialista): del paso básico en ronda a la coreografía.
    descripcion:
      'Aprendemos el taquirari, la danza alegre del oriente boliviano, paso a paso: en 1.° y 2.° el ritmo y el paso básico en ronda; en 3.° y 4.° en pareja, con vueltas y pañuelo; en 5.° y 6.° de Primaria su historia, pasos con estilo y una coreografía propia. Mejora el ritmo, la coordinación, la memoria y el orgullo por nuestra cultura.',
    llevar: 'Ropa cómoda, un espacio libre y, desde el nivel 2, un pañuelo.',
    practicas: [
      {
        titulo: 'Bailamos el taquirari en ronda',
        texto:
          'Con la profe calentamos, repasamos el ritmo con aplausos y bailamos el taquirari en ronda. En la clase virtual, cada familia baila frente a la cámara.',
        actividad: 'Ropa cómoda y un espacio libre.',
      },
      {
        titulo: 'Taquirari en pareja',
        texto:
          'Bailamos en pareja con vueltas y pañuelo. La profe corrige el paso, las vueltas y los cambios cada 8 tiempos.',
        actividad:
          'Un pañuelo, ropa cómoda y una pareja de baile, que puede ser alguien de la familia.',
      },
      {
        titulo: 'Presentamos la coreografía',
        texto:
          'Cada grupo o familia presenta su coreografía de taquirari. Los demás aplauden y dicen una cosa que les gustó.',
        actividad:
          'La música de su coreografía en el celular y, si hay, un sombrero o una flor para el pelo.',
      },
    ],
    siguiente: 'Música con instrumentos reciclados',
    ruta: [
      {
        icono: '🎵',
        titulo: 'Bailarín del taquirari',
        texto: 'El taquirari del taller, ahora de memoria.',
        retos:
          'Baila el taquirari completo sin mirar el video.\nEnseña el paso básico a alguien de tu familia.\nGraben un video corto de 30 segundos bailando juntos.',
        insignia: 'Insignia 🎵 Bailarín del taquirari',
      },
      {
        icono: '🗺️',
        titulo: 'Viajero del oriente',
        texto: 'Otras danzas del oriente boliviano.',
        retos:
          'Aprende un paso de chovena.\nEscucha un carnaval cruceño y un taquirari: ¿en qué se parecen?\nUbica en el mapa Santa Cruz, Beni y Pando.',
        insignia: 'Insignia 🗺️ Viajero del oriente',
      },
      {
        icono: '🎭',
        titulo: 'Coreógrafo',
        texto: 'Ahora tú inventas el baile.',
        retos:
          'Crea una coreografía de 1 minuto con 4 pasos.\nUsa 3 formaciones: fila, ronda y parejas.\nPreséntala a la familia y pide que te digan qué les gustó.',
        insignia: 'Insignia 🎭 Coreógrafo',
      },
      {
        icono: '🎉',
        titulo: 'Gran presentación',
        texto: 'Bailar frente a todos, con orgullo.',
        retos:
          'Presenta el taquirari en un acto de tu escuela o en la práctica en vivo.\nArma tu traje con lo que haya en casa: vestido fresco, flor, camisa blanca, sombrero.\nCuenta en 3 frases de dónde viene el taquirari antes de bailar.',
        insignia: 'Insignia 🏆 Embajador de nuestras danzas',
      },
    ],
    niveles: [
      [
        {
          titulo: 'El ritmo del taquirari',
          texto:
            'El taquirari es una danza alegre del oriente boliviano. Su música es rápida y saltadita. Primero aplaudimos el ritmo y después lo marcamos con los pies.',
          actividad: 'Pon un taquirari, aplaude al ritmo y luego márcalo con los pies en tu lugar.',
        },
        {
          titulo: 'El paso básico',
          texto:
            'Damos pasos cortitos hacia adelante y hacia atrás, con un saltito suave, y movemos los hombros con alegría. Las manos pueden ir en la cintura.',
          actividad:
            'Practica el paso básico durante una canción completa con alguien de tu familia.',
        },
        {
          titulo: 'Bailamos en ronda',
          texto:
            'Tomados de la mano hacemos una ronda y avanzamos con el paso básico, mirándonos y sonriendo. Empezamos y terminamos con un saludo; si nos equivocamos, seguimos bailando.',
          actividad:
            'Baila el taquirari en ronda con tu familia y preséntalo con un saludo al empezar y al terminar.',
        },
      ],
      [
        {
          titulo: 'El taquirari en pareja',
          texto:
            'Ahora bailamos frente a frente con una pareja. Avanzamos, retrocedemos y nos cruzamos con el paso básico, sin perder el ritmo.',
          actividad:
            'Con un familiar, bailen frente a frente y crúcense de lugar al ritmo de la música.',
        },
        {
          titulo: 'Vueltas y pañuelo',
          texto:
            'Sumamos vueltas sueltas y en pareja. El pañuelo se agita alegre sobre la cabeza o al costado, siguiendo la música.',
          actividad: 'Practica una vuelta sola y una vuelta en pareja agitando un pañuelo.',
        },
        {
          titulo: 'Contar los tiempos',
          texto:
            'Contamos «1, 2, 3, 4…» y cambiamos de figura cada 8 tiempos. Así todos cambian a la vez: ronda, filas y parejas.',
          actividad: 'Arma una serie de 3 figuras de 8 tiempos y báilala contando en voz alta.',
        },
      ],
      [
        {
          titulo: 'De dónde viene el taquirari',
          texto:
            'El taquirari nació en el oriente: Santa Cruz, Beni y Pando. Las mujeres bailan con tipoy, un vestido suelto y fresco, y flores en el pelo; los varones, con camisa blanca y sombrero de saó.',
          actividad:
            'Averigua una canción de taquirari famosa, quién la canta y de qué departamento es. Dibuja los trajes.',
        },
        {
          titulo: 'Pasos con estilo',
          texto:
            'Agregamos saltos más altos, giros rápidos y movimientos de brazos y hombros más grandes. Bailamos con energía, pero siempre con el ritmo de la música.',
          actividad:
            'Graba con el celular de un familiar tu paso con estilo y mira qué puedes mejorar.',
        },
        {
          titulo: 'Creamos una coreografía',
          texto:
            'Una coreografía es un plan: qué pasos, en qué orden, hacia dónde nos movemos y cuándo. La dibujamos como un mapa, con flechas.',
          actividad:
            'Crea una coreografía de taquirari de 1 minuto, dibuja su mapa y enséñala a tus hermanos o primos.',
        },
      ],
    ],
  },
  {
    clave: 'danza-llamerada',
    emoji: '🦙',
    titulo: 'Danza folclórica: llamerada',
    descripcion:
      'Aprendemos la llamerada, la danza de los pastores de llamas del Altiplano, paso a paso: en 1.° y 2.° el paso y la honda; en 3.° y 4.° las figuras en fila y ronda; en 5.° y 6.° de Primaria su historia, pasos con estilo y una coreografía propia. La honda se gira siempre sin piedras.',
    llevar:
      'Ropa cómoda, un espacio libre y una honda, siempre sin piedras. Si no hay, una cuerda de lana trenzada.',
    practicas: [
      {
        titulo: 'Bailamos con la honda',
        texto:
          'Con la profe calentamos, repasamos el paso y giramos la honda al ritmo, en fila. En la clase virtual, cada uno baila frente a la cámara con su honda.',
        actividad: 'Su honda (sin piedras) o una cuerda de lana trenzada, y ropa cómoda.',
      },
      {
        titulo: 'Figuras de la tropa',
        texto:
          'Bailamos en fila, ronda y dos filas que se cruzan. La profe corrige el paso y el giro de la honda.',
        actividad: 'Su honda, ropa cómoda y espacio libre.',
      },
      {
        titulo: 'Presentamos la coreografía',
        texto:
          'Cada grupo o familia presenta su coreografía de llamerada. Los demás aplauden y dicen una cosa que les gustó.',
        actividad: 'Su honda, la música en el celular y, si hay, un chullo o un poncho.',
      },
    ],
    siguiente: 'Música con instrumentos reciclados',
    ruta: [
      {
        icono: '🎵',
        titulo: 'Bailarín de la llamerada',
        texto: 'La llamerada del taller, ahora de memoria.',
        retos:
          'Baila la llamerada completa sin mirar el video.\nEnseña el paso y el giro de la honda a alguien de tu familia.\nGraben un video corto de 30 segundos bailando juntos.',
        insignia: 'Insignia 🎵 Bailarín de la llamerada',
      },
      {
        icono: '🗺️',
        titulo: 'Viajero del Altiplano',
        texto: 'Otras danzas del Altiplano.',
        retos:
          'Aprende un paso de morenada o de diablada.\nEscucha una llamerada y una morenada: ¿cuál es más rápida?\nUbica en el mapa La Paz, Oruro y Potosí.',
        insignia: 'Insignia 🗺️ Viajero del Altiplano',
      },
      {
        icono: '🎭',
        titulo: 'Coreógrafo',
        texto: 'Ahora tú inventas el baile.',
        retos:
          'Crea una coreografía de 1 minuto con 4 pasos.\nUsa 3 formaciones: fila, ronda y dos filas.\nPreséntala a la familia y pide que te digan qué les gustó.',
        insignia: 'Insignia 🎭 Coreógrafo',
      },
      {
        icono: '🎉',
        titulo: 'Gran presentación',
        texto: 'Bailar frente a todos, con orgullo.',
        retos:
          'Presenta la llamerada en un acto de tu escuela o en la práctica en vivo.\nArma tu traje con lo que haya en casa: chullo, poncho, pollera, sombrero.\nCuenta en 3 frases la historia de los pastores antes de bailar.',
        insignia: 'Insignia 🏆 Embajador de nuestras danzas',
      },
    ],
    niveles: [
      [
        {
          titulo: 'Los pastores y la honda',
          texto:
            'La llamerada recuerda a los pastores del Altiplano que cuidan a sus llamas. Antes usaban la honda, una cuerda tejida para lanzar piedras, cazar y arrear el ganado. En la danza la honda se gira en el aire, siempre sin piedras.',
          actividad:
            'Pregunta en casa si alguien tiene una honda o sabe usarla. Si no hay, arma una con lana trenzada.',
        },
        {
          titulo: 'El paso de la llamerada',
          texto:
            'Caminamos marcando el ritmo con pasos firmes, como pastores que suben la montaña, y saltamos con los dos pies al cambiar de dirección.',
          actividad: 'Aprende el paso y báilalo con un familiar durante una canción.',
        },
        {
          titulo: 'Girar la honda',
          texto:
            'La honda se sostiene de una punta y se gira al costado, despacio y al ritmo. Dejamos espacio alrededor y nunca le ponemos piedras.',
          actividad: 'Practica el paso girando la honda al ritmo, en un lugar con espacio libre.',
        },
      ],
      [
        {
          titulo: 'La tropa en fila',
          texto:
            'Los pastores bailan en tropa: en fila, uno detrás de otro, con el mismo paso. El primero guía y los demás lo siguen.',
          actividad:
            'Bailen en fila con tu familia: cada canción cambia quién va adelante guiando.',
        },
        {
          titulo: 'Honda sobre la cabeza',
          texto:
            'Ahora la honda gira sobre la cabeza mientras avanzamos, y cambia de mano al cambiar de dirección. Siempre con espacio y sin piedras.',
          actividad:
            'Practica girar la honda sobre la cabeza y cambiarla de mano sin perder el paso.',
        },
        {
          titulo: 'Contar los tiempos',
          texto:
            'Contamos «1, 2, 3, 4…» y cambiamos de figura cada 8 tiempos: fila, ronda y dos filas que se cruzan.',
          actividad: 'Arma una serie de 3 figuras de 8 tiempos y báilala contando en voz alta.',
        },
      ],
      [
        {
          titulo: 'La historia de la llamerada',
          texto:
            'La llamerada es una danza del Altiplano de La Paz, Oruro y Potosí, y se baila en entradas como la del Carnaval de Oruro. Cuenta la vida de los pastores y su cariño por la llama, que les da lana, carga y compañía.',
          actividad:
            'Averigua en qué fiestas se baila la llamerada y dibuja el traje de los pastores.',
        },
        {
          titulo: 'Pasos con estilo',
          texto:
            'Agregamos saltos más altos, giros y la honda en figuras más grandes. Bailamos con fuerza, como pastores orgullosos, pero siempre al ritmo.',
          actividad:
            'Graba con el celular de un familiar tu paso con estilo y mira qué puedes mejorar.',
        },
        {
          titulo: 'Creamos una coreografía',
          texto:
            'Una coreografía es un plan: qué pasos, en qué orden, hacia dónde nos movemos y cuándo. La dibujamos como un mapa, con flechas.',
          actividad:
            'Crea una coreografía de llamerada de 1 minuto, dibuja su mapa y enséñala a tus hermanos o primos.',
        },
      ],
    ],
  },
  {
    clave: 'danza-cueca',
    emoji: '🤍',
    titulo: 'Danza folclórica: cueca',
    descripcion:
      'Aprendemos la cueca, la danza en pareja con pañuelo, paso a paso: en 1.° y 2.° el ritmo y el pañuelo; en 3.° y 4.° el paseo, las vueltas y el encuentro; en 5.° y 6.° de Primaria el zapateo, la cueca completa y sus estilos. El pañuelo es indispensable.',
    llevar:
      'Un pañuelo, que es indispensable, zapatos cómodos y una pareja de baile, que puede ser alguien de la familia.',
    practicas: [
      {
        titulo: 'Jugamos con el pañuelo',
        texto:
          'Con la profe calentamos, marcamos el ritmo y bailamos agitando y girando el pañuelo, frente a una pareja.',
        actividad: 'Su pañuelo (indispensable) y ropa cómoda.',
      },
      {
        titulo: 'Cueca en pareja',
        texto:
          'Bailamos el paseo, las vueltas y el encuentro en pareja. La profe corrige las figuras y el movimiento del pañuelo.',
        actividad: 'Su pañuelo, zapatos cómodos y una pareja de baile.',
      },
      {
        titulo: 'Presentamos la cueca',
        texto:
          'Cada pareja presenta su cueca completa. Los demás aplauden y dicen una cosa que les gustó.',
        actividad: 'Su pañuelo, zapatos cómodos y, si hay, un sombrero o una pollera.',
      },
    ],
    siguiente: 'Teatro y títeres',
    ruta: [
      {
        icono: '🎵',
        titulo: 'Bailarín de cueca',
        texto: 'La cueca del taller, ahora de memoria.',
        retos:
          'Baila la cueca completa sin mirar el video.\nEnseña el paseo y la vuelta a alguien de tu familia.\nGraben un video corto de 30 segundos bailando juntos.',
        insignia: 'Insignia 🎵 Bailarín de cueca',
      },
      {
        icono: '🗺️',
        titulo: 'Viajero de las cuecas',
        texto: 'Cada región tiene su cueca.',
        retos:
          'Escucha una cueca paceña, una chuquisaqueña y una tarijeña.\nDi una diferencia entre ellas (velocidad, instrumentos, alegría).\nUbica en el mapa La Paz, Chuquisaca y Tarija.',
        insignia: 'Insignia 🗺️ Viajero de las cuecas',
      },
      {
        icono: '🎭',
        titulo: 'Coreógrafo',
        texto: 'Ahora tú inventas el baile.',
        retos:
          'Crea una cueca de grupo con 3 parejas.\nUsa 3 formaciones: ronda, filas y parejas.\nPreséntala a la familia y pide que te digan qué les gustó.',
        insignia: 'Insignia 🎭 Coreógrafo',
      },
      {
        icono: '🎉',
        titulo: 'Gran presentación',
        texto: 'Bailar frente a todos, con orgullo.',
        retos:
          'Presenta la cueca en un acto de tu escuela o en la práctica en vivo.\nArma tu traje con lo que haya en casa: pollera, sombrero, chaleco.\nCuenta en 3 frases qué cuenta la cueca antes de bailar.',
        insignia: 'Insignia 🏆 Embajador de nuestras danzas',
      },
    ],
    niveles: [
      [
        {
          titulo: 'El ritmo de la cueca',
          texto:
            'La cueca es alegre y saltadita. Primero aplaudimos su ritmo y después lo marcamos con los pies, en nuestro lugar.',
          actividad: 'Pon una cueca, aplaude al ritmo y luego márcalo con los pies.',
        },
        {
          titulo: 'Mi pañuelo',
          texto:
            'Sin pañuelo no hay cueca. Lo tomamos de una punta y lo agitamos alegre, al costado y sobre la cabeza.',
          actividad: 'Consigue tu pañuelo y practica agitarlo y girarlo sobre la cabeza al ritmo.',
        },
        {
          titulo: 'El saludo y el paseo',
          texto:
            'La cueca empieza con un saludo a la pareja. Después paseamos uno al lado del otro, con el pañuelo en alto.',
          actividad: 'Con un familiar, practiquen el saludo y el paseo con el pañuelo.',
        },
      ],
      [
        {
          titulo: 'Las vueltas',
          texto:
            'La pareja da vueltas en su lugar y alrededor del otro, sin perder el ritmo y con el pañuelo siempre en movimiento.',
          actividad: 'Practica una vuelta sola y una alrededor de tu pareja.',
        },
        {
          titulo: 'Buscarse y encontrarse',
          texto:
            'Los bailarines se buscan, se esquivan y se encuentran, con alegría y respeto. El pañuelo «conversa» con el de la pareja.',
          actividad: 'Con un familiar, practiquen buscarse, esquivarse y encontrarse al ritmo.',
        },
        {
          titulo: 'Contar los tiempos',
          texto:
            'Contamos los tiempos para cambiar de figura los dos a la vez: saludo, paseo, vueltas y encuentro.',
          actividad: 'Bailen las 4 figuras en orden contando los tiempos en voz alta.',
        },
      ],
      [
        {
          titulo: 'La historia de la cueca',
          texto:
            'La cueca se baila en todo Bolivia y cada región tiene la suya: paceña, chuquisaqueña, tarijeña y más. Es una danza de pareja que cuenta un encuentro alegre.',
          actividad:
            'Averigua de qué región es una cueca famosa y quién la canta. Escribe 5 líneas.',
        },
        {
          titulo: 'El zapateo',
          texto:
            'En la cueca hay momentos de zapateo: pasos rápidos y marcados con los pies, mientras el pañuelo sigue en alto.',
          actividad: 'Practica un zapateo corto de 8 tiempos sin perder el ritmo.',
        },
        {
          titulo: 'La cueca completa',
          texto:
            'Unimos todas las figuras en orden, de principio a fin, y terminamos frente a la pareja con el pañuelo en alto.',
          actividad:
            'Baila una cueca completa en pareja y grábenla con el celular para ver cómo mejorar.',
        },
      ],
    ],
  },
  {
    clave: 'ciencia-divertida',
    emoji: '🔬',
    titulo: 'Ciencia divertida',
    descripcion:
      'Experimentos seguros con cosas de la cocina para preguntar, adivinar y comprobar. Desarrolla el pensamiento científico jugando en casa, desde mirar qué flota hasta escribir un informe como en una feria de ciencias.',
    llevar:
      'Vasos, agua, sal, azúcar, bicarbonato, vinagre, colorante o jugo en sobre, papel higiénico, una botella pequeña y globos.',
    practicas: [
      {
        titulo: 'Laboratorio de flota o se hunde',
        texto:
          'Con la profe probamos objetos en un balde y anotamos en una tabla grande qué flota y qué se hunde. Después vemos juntos el agua que viaja por el papel.',
        actividad: 'Un vaso o balde con agua, 5 objetos pequeños, papel higiénico y colorante.',
      },
      {
        titulo: 'Volcán y globo, todos a la vez',
        texto:
          'Hacemos el volcán y el globo que se infla solo al mismo tiempo, cambiando la cantidad de bicarbonato para comparar qué pasa.',
        actividad: 'Bicarbonato, vinagre, una botella pequeña, un globo y una cuchara.',
      },
      {
        titulo: 'Feria de ciencias',
        texto:
          'Cada niño presenta su informe científico en 2 minutos: su pregunta, su hipótesis, cómo lo probó y qué descubrió.',
        actividad: 'Su informe escrito y el experimento, o fotos de él, para mostrar.',
      },
    ],
    siguiente: 'Programación con Scratch',
    ruta: [
      {
        icono: '🧪',
        titulo: 'Joven científico',
        texto: 'Un experimento nuevo cada semana.',
        retos:
          'Haz 10 experimentos nuevos en casa, uno por semana (imán y clips, lupa de agua, cohete de globo…).\nAnota en tu cuaderno la pregunta, lo que creías y lo que pasó.\nExplica uno a tu familia como si fueras profe.',
        insignia: 'Insignia 🧪 Joven científico',
      },
      {
        icono: '📓',
        titulo: 'Mi propio proyecto',
        texto: 'Tu propia pregunta, investigada como científico.',
        retos:
          'Elige una pregunta de tu casa o tu barrio: ¿qué jabón limpia mejor?, ¿dónde crece más rápido una semilla?\nEscribe tu hipótesis y pruébala cambiando sólo una cosa.\nAnota los datos en una tabla.',
        insignia: 'Insignia 📓 Investigador',
      },
      {
        icono: '🏫',
        titulo: 'Feria de ciencias',
        texto: 'Contar lo que descubriste.',
        retos:
          'Haz un cartel con tu pregunta, hipótesis, prueba y conclusión.\nPresenta tu proyecto en 3 minutos en la práctica en vivo o en tu escuela.\nResponde las preguntas del público.',
        insignia: 'Insignia 🏫 Expositor de ciencias',
      },
      {
        icono: '🏆',
        titulo: 'Rumbo a la Olimpiada',
        texto: 'Seguir aprendiendo ciencia en serio.',
        retos:
          'Practica una vez por semana problemas de razonamiento y de ciencias.\nLee sobre un científico o científica de Bolivia o de América Latina.\nPregunta a tu maestro qué áreas de la Olimpiada Científica Estudiantil abren para tu curso: la mayoría son de Secundaria.',
        insignia: 'Insignia 🏆 Científico en camino',
      },
    ],
    niveles: [
      [
        {
          titulo: '¿Flota o se hunde?',
          texto:
            'Juntamos objetos: una papa, una llave, un corcho, una hoja, una moneda. Antes de soltarlos en una fuente con agua adivinamos qué hará cada uno, y después probamos.',
          actividad:
            'Prueba 6 objetos y pon en dos montones los que flotaron y los que se hundieron. ¿Adivinaste bien?',
        },
        {
          titulo: 'El agua que viaja',
          texto:
            'Si ponemos una tira de papel higiénico con una punta en un vaso con agua de color y la otra en un vaso vacío, el agua sube por el papel y viaja. Así suben el agua las plantas.',
          actividad:
            'Une dos vasos con una tira de papel. Revisa en 1 hora y en 1 día: ¿cuánta agua pasó?',
        },
        {
          titulo: 'Mezclas de colores',
          texto:
            'Con tres colores, rojo, amarillo y azul, podemos hacer muchos otros. Mezclando agua con colorante descubrimos el verde, el naranja y el morado.',
          actividad: 'Con 3 vasos de colores, crea 3 colores nuevos y ponles nombre.',
        },
      ],
      [
        {
          titulo: 'Pregunta, hipótesis y prueba',
          texto:
            'Un científico se hace una pregunta, adivina la respuesta (eso es la hipótesis), hace la prueba y anota lo que pasó, aunque no sea lo que esperaba.',
          actividad:
            'Prueba si un huevo flota en agua sola y en agua con mucha sal. Antes escribe tu hipótesis.',
        },
        {
          titulo: 'El volcán que burbujea',
          texto:
            'El bicarbonato y el vinagre, al juntarse, hacen un gas que forma burbujas. Armamos un volcán con un vaso dentro de un cerro de tierra o plastilina.',
          actividad:
            'Haz el volcán con 2 cucharas de bicarbonato y luego con 4. ¿Sale el doble de espuma?',
        },
        {
          titulo: 'Inflar un globo sin soplar',
          texto:
            'El mismo gas del volcán puede inflar un globo. Ponemos vinagre en una botella pequeña, bicarbonato dentro del globo, y estiramos el globo sobre la boca de la botella.',
          actividad: 'Infla un globo con la reacción. Mide con una lana cuánto creció su vuelta.',
        },
      ],
      [
        {
          titulo: 'Arcoíris en un vaso: la densidad',
          texto:
            'El agua con más azúcar es más densa y se queda abajo. Si preparamos agua con distinta cantidad de azúcar y color, y la echamos despacito con una cuchara, se forman capas.',
          actividad:
            'Prepara 3 vasos con 1, 3 y 5 cucharas de azúcar, cada uno de un color, y forma el arcoíris. Explica por qué no se mezclan.',
        },
        {
          titulo: 'Variables: cambiar sólo una cosa',
          texto:
            'Para saber qué causa algo, cambiamos UNA sola cosa y dejamos lo demás igual. Si cambiamos dos a la vez, no sabemos cuál fue la causa.',
          actividad:
            'Investiga si el azúcar se disuelve más rápido en agua tibia o fría. Escribe qué cambiaste y qué dejaste igual. El agua tibia la sirve un adulto.',
        },
        {
          titulo: 'Mi informe científico',
          texto:
            'Los científicos comparten lo que descubren en un informe: pregunta, hipótesis, materiales, pasos, resultados (con una tabla o un gráfico) y conclusión.',
          actividad:
            'Escribe el informe de tu mejor experimento y preséntalo a la familia como en una feria de ciencias.',
        },
      ],
    ],
  },
  {
    clave: 'oratoria',
    emoji: '🎤',
    titulo: 'Oratoria: hablo sin miedo',
    descripcion:
      'Aprendemos a hablar frente a otros con seguridad: respirar, usar la voz y el cuerpo, ordenar las ideas y contar historias. Sirve para exponer en clase, hablar en un acto y decir lo que pensamos con respeto.',
    llevar:
      'Un espejo, el celular para grabarse, una silla o banquito como escenario y la familia como público.',
    niveles: [
      [
        {
          titulo: 'Mi voz es mi herramienta',
          texto:
            'Nuestra voz puede ser fuerte o suave, rápida o lenta. Hablar bien no es gritar: es que todos nos escuchen y nos entiendan. Antes de hablar respiramos como si oliéramos una flor y soltamos el aire como si sopláramos una vela.',
          actividad:
            'Di tu nombre y tu comida favorita tres veces: susurrando, normal y con voz de presentador de la tele. ¿Cuál se entendió mejor?',
        },
        {
          titulo: 'Me presento',
          texto:
            'Para presentarnos usamos 3 partes: cómo me llamo, qué me gusta y algo divertido de mí. Miramos a los ojos y sonreímos.',
          actividad:
            'Párate en el escenario y preséntate a tu familia en 3 frases. Al final, que te aplaudan.',
        },
        {
          titulo: 'Cuento con las manos y la cara',
          texto:
            'Las manos y la cara también hablan. Si algo era grande, abrimos los brazos; si teníamos miedo, ponemos cara de susto. Así el público entiende mejor.',
          actividad:
            'Cuenta el cuento de los tres chanchitos usando las manos y las caras. Tu familia adivina qué emoción estás mostrando.',
        },
      ],
      [
        {
          titulo: 'Inicio, desarrollo y final',
          texto:
            'Una buena exposición tiene inicio (saludo y de qué voy a hablar), desarrollo (2 o 3 ideas con un ejemplo cada una) y final (una frase para que la recuerden).',
          actividad:
            'Prepara 1 minuto sobre tu animal favorito con las 3 partes. Escribe una palabra clave por parte en una tarjeta.',
        },
        {
          titulo: 'Voz, pausa y mirada',
          texto:
            'Para que nos entiendan hablamos un poco más lento, hacemos una pausa después de una idea importante y miramos a distintas personas del público, no al piso.',
          actividad:
            'Lee un trabalenguas despacio y luego rápido. Después lee un párrafo haciendo una pausa en cada punto.',
        },
        {
          titulo: 'Vencer los nervios',
          texto:
            'Sentir nervios es normal: hasta los presentadores de la tele los sienten. Ayuda respirar hondo 3 veces, practicar antes y pensar que el público es amigo.',
          actividad:
            'Grábate con el celular dando tu minuto del animal. Mira el video y elige una cosa que hiciste bien y una para mejorar.',
        },
      ],
      [
        {
          titulo: 'Convencer con razones',
          texto:
            'Para convencer damos una opinión clara y la apoyamos con 2 razones y un ejemplo. Respetamos a quien piensa distinto: discutimos ideas, no personas.',
          actividad:
            'Tema: ¿los niños deberían tener mascota? Escribe tu opinión con 2 razones y un ejemplo, y dila en 1 minuto.',
        },
        {
          titulo: 'El debate respetuoso',
          texto:
            'En un debate cada uno habla en su turno, escucha sin interrumpir y responde a la idea del otro. Se gana con buenas razones, no gritando.',
          actividad:
            'Hagan un mini debate en familia: ¿vacaciones en el campo o en la ciudad? Cada uno habla 1 minuto por turno.',
        },
        {
          titulo: 'Hablar en un acto',
          texto:
            'En un acto o una presentación saludamos a las autoridades y al público, hablamos con voz fuerte y clara, y cerramos agradeciendo.',
          actividad:
            'Prepara un discurso de 2 minutos para una fecha cívica o para el Día de la Madre, y practícalo frente al espejo.',
        },
      ],
    ],
    practicas: [
      {
        titulo: 'Mi primera presentación',
        texto:
          'Cada niño se presenta frente al grupo en 3 frases y cuenta su cuento favorito en 1 minuto. Todos aplauden y le dicen algo bonito.',
        actividad: 'Tengan a mano un objeto favorito para mostrar al presentarse.',
      },
      {
        titulo: 'Exposición de 1 minuto',
        texto:
          'Cada niño expone su minuto con sus tarjetas. El grupo le da una estrella (algo que hizo bien) y un deseo (algo para mejorar).',
        actividad: 'Sus tarjetas con palabras clave y un dibujo o foto para mostrar.',
      },
      {
        titulo: 'Gran debate',
        texto:
          'Hacemos un debate en vivo por equipos, con tiempo para cada uno. Al final cada niño da un discurso de 1 minuto.',
        actividad: 'Su discurso escrito y un vaso de agua.',
      },
    ],
    siguiente: 'Pequeño reportero',
    ruta: [
      {
        icono: '🎙️',
        titulo: 'Narrador',
        texto: 'Contar historias de nuestra tierra.',
        retos:
          'Cuenta 5 cuentos o leyendas de Bolivia a tu familia.\nGrábate y escucha cómo suena tu voz.\nCuenta uno de memoria, sin leer.',
        insignia: 'Insignia 🎙️ Narrador',
      },
      {
        icono: '📰',
        titulo: 'Presentador de noticias',
        texto: 'Un noticiero hecho en casa.',
        retos:
          'Arma un noticiero familiar de 3 minutos con 3 noticias de tu casa o tu barrio.\nUsa inicio, desarrollo y final en cada noticia.\nGrábenlo como en la tele y mírenlo juntos.',
        insignia: 'Insignia 📰 Presentador',
      },
      {
        icono: '🗳️',
        titulo: 'Debatiente',
        texto: 'Defender una idea con respeto.',
        retos:
          'Participa en 3 debates en familia o en la práctica en vivo.\nPrepara razones a favor y en contra de un mismo tema.\nEscucha y responde a la idea del otro sin interrumpir.',
        insignia: 'Insignia 🗳️ Debatiente',
      },
      {
        icono: '🏅',
        titulo: 'Orador del acto',
        texto: 'Hablar frente a toda la escuela.',
        retos:
          'Pide a tu maestro una oportunidad en un acto de la escuela.\nLee un poema, presenta el acto o da un discurso corto.\nCuenta a tu familia cómo te sentiste.',
        insignia: 'Insignia 🏆 Orador',
      },
    ],
  },
  {
    clave: 'ia-ninos',
    emoji: '🤖',
    titulo: 'Inteligencia artificial para niños',
    descripcion:
      'Descubrimos qué es la inteligencia artificial jugando y casi sin pantallas: cómo aprende una máquina con ejemplos, por qué se equivoca y cómo usarla con cuidado y con un adulto. Prepara a los niños para el mundo que viene, con pensamiento crítico.',
    llevar:
      'Papel, lápices de colores, tarjetas recortadas, dibujos o figuras de animales y frutas, y el celular de un adulto.',
    niveles: [
      [
        {
          titulo: '¿Las máquinas piensan?',
          texto:
            'Hay máquinas que sólo siguen órdenes, como la licuadora, y otras que aprenden con ejemplos, como el celular que reconoce una cara. A eso le llamamos inteligencia artificial. No piensan ni sienten como nosotros.',
          actividad:
            'Busca en casa 3 máquinas que siguen órdenes y pregunta a un adulto si conoce alguna que aprenda.',
        },
        {
          titulo: 'Enseño con ejemplos',
          texto:
            'Una máquina aprende como tú aprendiste a reconocer frutas: le muestran muchos ejemplos con su nombre hasta que encuentra el parecido.',
          actividad:
            'Dibuja 5 manzanas y 5 plátanos distintos. Pide a alguien que los separe. ¿Con más ejemplos es más fácil?',
        },
        {
          titulo: 'El robot que sigue órdenes',
          texto:
            'Los robots siguen instrucciones en orden, paso a paso. Si una instrucción está mal, el robot se equivoca aunque no tenga la culpa.',
          actividad:
            'Juega al robot: un familiar es el robot y tú le das órdenes (2 pasos adelante, gira a la derecha) hasta llegar a la cocina.',
        },
      ],
      [
        {
          titulo: 'Cómo aprende una máquina',
          texto:
            'La máquina mira muchos ejemplos, busca patrones (orejas, bigotes, alas) y después adivina con cosas nuevas. Si los ejemplos son pocos o están mal, adivina mal.',
          actividad:
            'Separa 10 dibujos de animales en «vuela» y «no vuela». Explica tu regla a alguien y prueben con un animal nuevo.',
        },
        {
          titulo: 'Las máquinas se equivocan',
          texto:
            'La inteligencia artificial puede equivocarse o inventar cosas que suenan ciertas. Por eso siempre comprobamos con un libro, un maestro o un adulto.',
          actividad:
            'Con un adulto, pregunta a un asistente de voz algo que sepas bien, como la capital de Bolivia. ¿Acertó? Anoten una pregunta donde se equivocó.',
        },
        {
          titulo: 'Mis datos se cuidan',
          texto:
            'Mi foto, mi nombre, mi dirección y mi colegio son datos personales. Nunca los damos a una app o a un desconocido sin preguntar a papá o mamá.',
          actividad:
            'Haz un cartel «Mis datos se cuidan» con 3 reglas y pégalo cerca del celular o la computadora de la casa.',
        },
      ],
      [
        {
          titulo: 'Una ayuda, no la tarea hecha',
          texto:
            'La inteligencia artificial puede dar ideas o explicar algo difícil, pero si copiamos la respuesta no aprendemos. La usamos para preguntar, entender y revisar lo que hicimos nosotros.',
          actividad:
            'Escribe tú un párrafo sobre tu ciudad. Luego, con un adulto, pide a una IA consejos para mejorarlo y elige sólo 2 cambios.',
        },
        {
          titulo: '¿Real o inventado?',
          texto:
            'Hoy hay fotos, audios y videos hechos por máquinas que parecen reales. Antes de creer o compartir, miramos quién lo publicó, buscamos en otra fuente y preguntamos.',
          actividad:
            'Con un adulto, revisen una noticia o imagen dudosa con 3 pistas: quién la publicó, la fecha y si aparece en otro lado.',
        },
        {
          titulo: 'Un ayudante para mi comunidad',
          texto:
            'La inteligencia artificial puede ayudar en el campo, la salud o la escuela. Pensamos un problema real de nuestro barrio y cómo una máquina que aprende con ejemplos podría ayudar.',
          actividad:
            'Diseña en papel un ayudante con IA: qué problema resuelve, qué ejemplos necesita para aprender y qué cuidado hay que tener.',
        },
      ],
    ],
    practicas: [
      {
        titulo: 'El juego del robot en vivo',
        texto:
          'Jugamos en grupo a dar órdenes a un robot humano y a entrenar a «la máquina» con dibujos para que adivine qué es cada cosa.',
        actividad: 'Papel, lápices y un espacio para moverse.',
      },
      {
        titulo: 'Entrenamos a la máquina',
        texto:
          'En grupo entrenamos una máquina de juguete con tarjetas: separamos ejemplos buenos y malos y vemos cómo cambia lo que adivina.',
        actividad: 'Tarjetas recortadas con dibujos de animales y frutas.',
      },
      {
        titulo: 'Feria de inventos con IA',
        texto:
          'Cada niño presenta su ayudante con IA en 2 minutos y el grupo pregunta: ¿qué ejemplos necesita?, ¿qué podría salir mal?',
        actividad: 'Su diseño en papel.',
      },
    ],
    siguiente: 'Programación con Scratch',
    ruta: [
      {
        icono: '🧩',
        titulo: 'Pensador lógico',
        texto: 'Instrucciones paso a paso, como un programador.',
        retos:
          'Resuelve 10 laberintos dando órdenes paso a paso.\nCrea tu propio laberinto con sus instrucciones.\nEncuentra el error en las órdenes que te dé tu familia.',
        insignia: 'Insignia 🧩 Pensador lógico',
      },
      {
        icono: '🎨',
        titulo: 'Creador responsable',
        texto: 'Crear con la máquina, sin dejar de pensar.',
        retos:
          'Con un adulto, usa una herramienta de IA para crear un cuento o un dibujo.\nEscribe qué parte hiciste tú y qué parte hizo la máquina.\nCuenta a tu familia qué cambiarías.',
        insignia: 'Insignia 🎨 Creador responsable',
      },
      {
        icono: '🔍',
        titulo: 'Detective de noticias',
        texto: 'Saber qué es real y qué no.',
        retos:
          'Revisa 5 imágenes o noticias con las 3 pistas.\nExplica a tu familia cómo saber si algo es real.\nHaz un cartel con tus consejos.',
        insignia: 'Insignia 🔍 Detective de noticias',
      },
      {
        icono: '💡',
        titulo: 'Inventor',
        texto: 'Un invento para tu comunidad.',
        retos:
          'Mejora tu ayudante con IA con lo que te dijeron en la feria.\nPresenta tu invento en la feria de tu escuela o en la práctica en vivo.\nPregunta a un adulto de tu barrio si le serviría.',
        insignia: 'Insignia 🏆 Inventor',
      },
    ],
  },
]

/** La edad que viaja en la tabla: 1.° de Primaria → 6 años. */
export const edadDelGrado = (grado) => Number(grado) + 5

/**
 * Lo que se guarda en `talleres` al publicar uno del catálogo: para toda la
 * Primaria (6 a 11 años), gratis y publicado. Día, lugar y link de la
 * práctica quedan vacíos: los pone el dueño (se ven «por anunciar»).
 */
export function filaDelCatalogo(c, orden = 0) {
  return {
    titulo: c.titulo,
    descripcion: c.descripcion,
    emoji: c.emoji,
    // Sin edades, el taller es para todos los hijos (tallerParaHijo).
    edad_min: c.paraTodos ? null : edadDelGrado(1),
    edad_max: c.paraTodos ? null : edadDelGrado(6),
    precio_bs: 0,
    dia_practica: c.dia_practica ?? '',
    lugar: '',
    mapa_url: '',
    clase_url: '',
    llevar: c.llevar,
    fecha_inicio: c.fecha_inicio ?? '',
    fecha_fin: c.fecha_fin ?? '',
    cupos: '',
    whatsapp: '',
    publicado: true,
    orden,
  }
}

/** Las lecciones a guardar, en orden, con su nivel al inicio del título. */
export const leccionesDelCatalogo = (c) => [
  // Un taller sin niveles (manejo de la plataforma): lecciones y una práctica.
  ...(c.lecciones ?? []).map((l) => ({ ...l, video_url: '' })),
  ...(c.practica
    ? [{ ...c.practica, titulo: `Práctica · ${c.practica.titulo}`, video_url: '' }]
    : []),
  ...(c.niveles ?? []).flatMap((ls, i) => [
    ...ls.map((l) => ({ ...l, titulo: `${NIVELES[i].nombre} · ${l.titulo}`, video_url: '' })),
    ...(c.practicas?.[i]
      ? [
          {
            ...c.practicas[i],
            titulo: `${NIVELES[i].nombre} · Práctica · ${c.practicas[i].titulo}`,
            video_url: '',
          },
        ]
      : []),
  ]),
  // La ruta para seguir mejorando (dueño, 12-12-2026: «más allá de lo que
  // aprenderán con el taller»): etapas después del nivel 3, cada una con su
  // insignia. Va como lecciones «Ruta · …» para marcarse con el mismo avance.
  ...(c.ruta ?? []).map((e) => ({
    titulo: `Ruta · ${e.icono} ${e.titulo}`,
    texto: `${e.texto}\n\n${e.retos
      .split('\n')
      .map((x) => `• ${x}`)
      .join('\n')}`,
    actividad: e.insignia,
    video_url: '',
  })),
]

/** ¿Este taller del catálogo ya está en la base? Se reconoce por el nombre. */
export const yaPublicado = (c, talleres) =>
  (talleres ?? []).some(
    (t) =>
      String(t.titulo ?? '')
        .trim()
        .toLowerCase() === c.titulo.trim().toLowerCase(),
  )

/**
 * Ilustraciones 3D y video de presentación de cada taller del catálogo
 * (public/familia/talleres/). El dueño pidió que se vea «atractivo, con
 * imágenes y hasta video» (11-12-2026). Van en el código y no en la base:
 * el taller publicado se reconoce por su nombre; uno que cargue el dueño a
 * mano sigue mostrándose con su emoji.
 */
const ARTE = {
  hidroponia: 'hidroponia',
  'danza-boliviana': 'taquirari',
  'danza-llamerada': 'llamerada',
  'danza-cueca': 'cueca',
  'ciencia-divertida': 'ciencia',
  oratoria: 'oratoria',
  'ia-ninos': 'ia',
  'manejo-plataforma': 'plataforma',
}

/** Los talleres que sólo tienen portada, sin video de presentación. */
const SIN_VIDEO = new Set(['plataforma'])

/** El taller del catálogo del que salió uno publicado (por el nombre), o undefined. */
export function delCatalogo(t) {
  const titulo = String(t?.titulo ?? '')
    .trim()
    .toLowerCase()
  return TALLERES_CATALOGO.find(
    (x) =>
      x.titulo.toLowerCase() === titulo || (x.alias ?? []).some((a) => a.toLowerCase() === titulo),
  )
}

export function arteDelTaller(t) {
  const c = delCatalogo(t)
  const base = c && ARTE[c.clave]
  if (!base) return null
  const dir = '/familia/talleres'
  return {
    portada: `${dir}/${base}.webp`,
    video: SIN_VIDEO.has(base) ? null : `${dir}/${base}.mp4`,
    subtitulos: SIN_VIDEO.has(base) ? null : `${dir}/${base}.vtt`,
    // La burbuja es redonda: el taller sin video trae su propio recorte cuadrado.
    icono: SIN_VIDEO.has(base) ? `${dir}/${base}-icono.webp` : `${dir}/${base}.webp`,
    niveles: SIN_VIDEO.has(base) ? [] : [1, 2, 3].map((n) => `${dir}/${base}-${n}.webp`),
  }
}
