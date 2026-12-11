/**
 * Talleres listos para niños de Primaria (dueño, 11-12-2026: «quiero que tú
 * crees los talleres y yo sólo tenga que elegir»).
 *
 * Dos por curso, de 1.° a 6.° de Primaria. Cada uno se hace en casa con
 * cosas que hay en cualquier casa boliviana: la práctica presencial es
 * opcional, el dueño la agrega después en /admin si consigue lugar y día.
 * Publicar uno desde /admin → «Talleres listos» lo copia a las tablas
 * `talleres` y `taller_lecciones`; desde ahí se edita como cualquier otro.
 *
 * Nada de fuego, cuchillos ni enchufes: lo que necesita un adulto lo dice la
 * lección. El curso viaja como edad (grado + 5) porque la tabla no tiene
 * columna de curso; `cursoTexto` lo vuelve a escribir «1.° de Primaria».
 */

export const TALLERES_CATALOGO = [
  // ── 1.° de Primaria ────────────────────────────────────────────────────────
  {
    clave: 'titeres-calcetin',
    grado: 1,
    emoji: '🧦',
    titulo: 'Títeres de calcetín',
    descripcion:
      'Convertimos un calcetín viejo en un personaje y le damos voz. Ayuda a hablar con soltura, a inventar historias y a perder el miedo a hablar frente a otros.',
    llevar: 'Un calcetín viejo, botones o papel de colores, goma, lana o hilo.',
    lecciones: [
      {
        titulo: '¿Quién va a ser mi títere?',
        texto:
          'Un títere es un muñeco que cobra vida con nuestra mano y nuestra voz. Puede ser una llama, un cóndor, una abuelita o un monstruo simpático. Primero lo imaginamos: ¿cómo se llama?, ¿dónde vive?, ¿qué le gusta comer?',
        actividad:
          'Dibuja a tu personaje en una hoja y ponle nombre. Cuéntale a papá o mamá tres cosas de él.',
      },
      {
        titulo: 'Armamos la cara',
        texto:
          'Metemos la mano en el calcetín: los dedos son la parte de arriba de la boca y el pulgar la de abajo. Marcamos con un lápiz dónde van los ojos. Un adulto ayuda a pegar o coser botones, lana para el pelo y papel para la lengua.',
        actividad: 'Arma tu títere con ayuda de un adulto. Déjalo secar una noche si usaste goma.',
      },
      {
        titulo: 'Le damos voz',
        texto:
          'Cada personaje habla distinto: grueso, finito, rápido o lento. Abre y cierra la boca del títere cada vez que dice una palabra. Practica frente al espejo para ver cómo se mueve.',
        actividad: 'Haz que tu títere salude a toda la familia y cuente qué desayunó hoy.',
      },
      {
        titulo: 'Función en casa',
        texto:
          'Ponemos una mesa de lado o una sábana entre dos sillas: ese es el teatrino. Inventamos un cuento corto con principio, problema y final feliz.',
        actividad:
          'Presenta tu función de títeres a la familia (2 o 3 minutos). Al final, todos aplauden.',
      },
    ],
  },
  {
    clave: 'semillas-frasco',
    grado: 1,
    emoji: '🌱',
    titulo: 'Mi semilla en un frasco',
    descripcion:
      'Hacemos germinar un frijol o un haba en un frasco y miramos cada día cómo crece. Aprenden a observar, a cuidar y a contar los días.',
    llevar: 'Un frasco o vaso transparente, algodón o papel higiénico, 3 frijoles o habas, agua.',
    lecciones: [
      {
        titulo: '¿Qué hay dentro de una semilla?',
        texto:
          'Dentro de cada semilla hay una plantita bebé dormida y su comida guardada. Si la remojamos una noche en agua, se pone blandita y la podemos abrir con los dedos para mirarla.',
        actividad:
          'Remoja dos habas una noche. Al día siguiente abre una y busca la plantita bebé.',
      },
      {
        titulo: 'Preparamos el frasco',
        texto:
          'La semilla necesita agua, aire y calor para despertar. Ponemos algodón mojado en el frasco y las semillas pegadas al vidrio, para verlas desde afuera. El algodón debe estar húmedo, no nadando en agua.',
        actividad: 'Arma tu frasco con 3 semillas y ponlo cerca de la ventana.',
      },
      {
        titulo: 'Diario de mi plantita',
        texto:
          'Cada día miramos el frasco: primero sale la raíz hacia abajo, después el tallito hacia arriba y luego las hojas. Contamos los días y dibujamos lo que vemos.',
        actividad:
          'Dibuja tu frasco el día 1, el día 3 y el día 6. Escribe el número del día en cada dibujo.',
      },
      {
        titulo: 'A la tierra',
        texto:
          'Cuando tenga dos hojas, la plantita ya necesita tierra para seguir creciendo. La pasamos con cuidado a una maceta o a un rincón del patio y la regamos.',
        actividad:
          'Trasplanta tu plantita y cuenta a la familia todo lo que pasó desde la semilla.',
      },
    ],
  },

  // ── 2.° de Primaria ────────────────────────────────────────────────────────
  {
    clave: 'cocina-sin-fuego',
    grado: 2,
    emoji: '🥗',
    titulo: 'Cocinitas sin fuego',
    descripcion:
      'Preparamos recetas sencillas sin cocina ni cuchillo filoso: ensalada de frutas, sándwich y refresco. Practican medir, contar, leer una receta e higiene.',
    llevar: 'Frutas de temporada, pan, queso, tomate, una cuchara, un vaso medidor y un plato.',
    lecciones: [
      {
        titulo: 'Manos limpias, cocina segura',
        texto:
          'Antes de cocinar nos lavamos las manos con jabón mientras contamos hasta 20. Nos recogemos el pelo y limpiamos la mesa. En esta cocinita no usamos fuego ni cuchillos filosos: lo que hay que cortar lo corta un adulto.',
        actividad: 'Lávate las manos contando hasta 20 y enseña a un hermano o hermana a hacerlo.',
      },
      {
        titulo: 'Ensalada de frutas',
        texto:
          'Una receta tiene ingredientes (qué usamos) y pasos (qué hacemos, en orden). Con una cuchara pelamos el plátano y separamos la mandarina en gajos; el adulto pica la manzana.',
        actividad:
          'Prepara una ensalada con 3 frutas. Cuenta cuántos pedazos de cada fruta pusiste.',
      },
      {
        titulo: 'Medimos el refresco',
        texto:
          'Para que un refresco salga rico hay que medir: tantos vasos de agua y tantas cucharas de azúcar o de jugo. Medir bien es usar la matemática en la cocina.',
        actividad:
          'Prepara una jarra de refresco de limón o de linaza con un adulto: 4 vasos de agua y 4 cucharas de azúcar. Pruébalo y di si le falta algo.',
      },
      {
        titulo: 'Mi propia receta',
        texto:
          'Ya sabemos cómo es una receta. Ahora inventamos una: un sándwich especial con nombre propio. Escribimos los ingredientes y los pasos con números.',
        actividad:
          'Escribe (o dicta) la receta de tu sándwich y prepáralo para alguien de la familia.',
      },
    ],
  },
  {
    clave: 'origami-animales',
    grado: 2,
    emoji: '🐸',
    titulo: 'Origami de animales',
    descripcion:
      'Doblamos papel para hacer animales: perrito, rana saltarina, pez y llama. Mejora la motricidad fina, la atención y el seguir instrucciones paso a paso.',
    llevar: 'Hojas cuadradas (se corta una hoja carta), marcadores.',
    lecciones: [
      {
        titulo: 'El cuadrado mágico',
        texto:
          'Todo origami empieza con un cuadrado. Doblamos una esquina de la hoja carta hasta el otro borde, formamos un triángulo y cortamos la tira que sobra. Al abrirlo, tenemos un cuadrado perfecto.',
        actividad: 'Haz 4 cuadrados de papel y guárdalos para las próximas lecciones.',
      },
      {
        titulo: 'Cara de perrito',
        texto:
          'Doblamos el cuadrado en triángulo. Bajamos las dos puntas de los lados: son las orejas. Doblamos un poco la punta de abajo: es el hocico. Dibujamos ojos y nariz.',
        actividad:
          'Haz un perrito y ponle nombre. Si te sale, haz uno para cada persona de la casa.',
      },
      {
        titulo: 'La rana saltarina',
        texto:
          'La rana se dobla en más pasos: triángulo, patas de adelante, patas de atrás y un doblez en zigzag. Al apretar su espalda con el dedo y soltar, ¡salta!',
        actividad:
          'Haz tu rana y juega una carrera de saltos con la familia. Mide con pasos quién llegó más lejos.',
      },
      {
        titulo: 'Mi zoológico de papel',
        texto:
          'Con lo aprendido podemos inventar: un pez con un triángulo y una cola, una llama con un cuello largo doblado. No importa si no sale igual: cada animal es único.',
        actividad: 'Arma un zoológico con al menos 4 animales de papel y preséntalo a la familia.',
      },
    ],
  },

  // ── 3.° de Primaria ────────────────────────────────────────────────────────
  {
    clave: 'cientificos-cocina',
    grado: 3,
    emoji: '🔬',
    titulo: 'Pequeños científicos en la cocina',
    descripcion:
      'Experimentos seguros con cosas de la cocina: qué flota y qué se hunde, el volcán de bicarbonato, el arcoíris en un vaso. Aprenden a preguntar, adivinar y comprobar.',
    llevar: 'Vasos, agua, sal, azúcar, bicarbonato, vinagre, colorante o jugo en sobre.',
    lecciones: [
      {
        titulo: '¿Qué hace un científico?',
        texto:
          'Un científico se hace una pregunta, adivina la respuesta (eso se llama hipótesis), hace la prueba y mira qué pasó. Lo que pasó lo anota, aunque no sea lo que adivinó.',
        actividad:
          'Prepara un cuaderno de científico. En la primera hoja escribe una pregunta que tengas sobre las cosas de tu casa.',
      },
      {
        titulo: '¿Flota o se hunde?',
        texto:
          'Juntamos objetos: una papa, una llave, un corcho, una hoja, una moneda. Antes de soltarlos en una fuente con agua, adivinamos qué hará cada uno. Luego agregamos mucha sal al agua y probamos con un huevo: ¡en agua salada flota!',
        actividad:
          'Haz una tabla con dos columnas: «Creí que…» y «Pasó que…». Prueba 6 objetos y el huevo.',
      },
      {
        titulo: 'El volcán que burbujea',
        texto:
          'El bicarbonato y el vinagre, al juntarse, hacen un gas que forma burbujas. Armamos un volcán con un vaso dentro de un cerro de tierra o plastilina. Un adulto acompaña.',
        actividad:
          'Pon 2 cucharas de bicarbonato en el vaso y echa vinagre con colorante. Prueba otra vez con el doble de bicarbonato: ¿sale más espuma?',
      },
      {
        titulo: 'Arcoíris en un vaso',
        texto:
          'El agua con más azúcar es más pesada y se queda abajo. Si preparamos vasos con distinta cantidad de azúcar y color, y los echamos despacito con una cuchara, se forman capas de colores.',
        actividad:
          'Prepara 3 vasos: con 1, 3 y 5 cucharas de azúcar, cada uno de un color. Échalos en un vaso, del más dulce al menos dulce, y muéstralo a la familia.',
      },
    ],
  },
  {
    clave: 'cuentacuentos-bolivia',
    grado: 3,
    emoji: '📖',
    titulo: 'Cuentacuentos de Bolivia',
    descripcion:
      'Escuchamos y contamos leyendas y cuentos de nuestra tierra: el zorro y el cóndor, la kantuta, el Ekeko. Mejora la lectura en voz alta, la expresión y la memoria.',
    llevar: 'Un cuaderno, lápices de color y, si hay, ropa o telas para disfrazarse.',
    lecciones: [
      {
        titulo: 'Los abuelos cuentan',
        texto:
          'Antes de los libros, los cuentos pasaban de abuelos a nietos. Cada familia guarda historias: de cómo era el pueblo, de animales del campo, de fiestas. Esas historias también son nuestras.',
        actividad:
          'Pídele a un abuelo, abuela o adulto de la familia que te cuente una historia de cuando era niño. Dibuja la parte que más te gustó.',
      },
      {
        titulo: 'El zorro y el cóndor',
        texto:
          'En muchas leyendas andinas el zorro es astuto y presumido, y el cóndor es fuerte y sabio. Un cuento tiene inicio (quiénes son y dónde están), nudo (el problema) y desenlace (cómo termina).',
        actividad:
          'Lee o escucha una leyenda del zorro y cuéntala con tus palabras en tres partes: inicio, nudo y desenlace.',
      },
      {
        titulo: 'Contar con la voz y el cuerpo',
        texto:
          'Un buen cuentacuentos cambia la voz para cada personaje, hace pausas antes de lo emocionante y mira a quien lo escucha. Las manos ayudan: un cóndor vuela con los brazos abiertos.',
        actividad: 'Practica tu cuento frente al espejo: usa una voz distinta para cada personaje.',
      },
      {
        titulo: 'Mi noche de cuentos',
        texto:
          'Apagamos la tele, nos sentamos en ronda y cada uno cuenta. Ahora tú eres el cuentacuentos de la familia.',
        actividad:
          'Organiza una noche de cuentos en casa: tú cuentas tu leyenda y cada familiar cuenta una historia corta.',
      },
    ],
  },

  // ── 4.° de Primaria ────────────────────────────────────────────────────────
  {
    clave: 'historieta-propia',
    grado: 4,
    emoji: '💬',
    titulo: 'Dibuja tu propia historieta',
    descripcion:
      'Aprendemos a contar una historia en viñetas: personajes, globos de diálogo y onomatopeyas. Une la escritura con el dibujo y la creatividad.',
    llevar: 'Hojas, lápiz, borrador, regla y lápices de color.',
    lecciones: [
      {
        titulo: '¿Cómo es una historieta?',
        texto:
          'Una historieta cuenta una historia en cuadros llamados viñetas, que se leen de izquierda a derecha y de arriba abajo. Lo que dicen los personajes va en globos; lo que piensan, en nubes; los ruidos se escriben grandes: ¡PUM!, ¡ZAS!',
        actividad:
          'Busca una historieta (periódico, libro o en la app) y señala una viñeta, un globo y una onomatopeya.',
      },
      {
        titulo: 'Mi personaje',
        texto:
          'Un personaje se dibuja fácil con figuras: círculo para la cabeza, óvalo para el cuerpo, palitos para brazos y piernas. Lo que lo hace especial son sus detalles: un chulo, unas abarcas, una mochila. También cambiamos su cara: feliz, enojado, sorprendido.',
        actividad: 'Dibuja a tu personaje 4 veces, cada una con una cara distinta.',
      },
      {
        titulo: 'El guion en 4 cuadros',
        texto:
          'Antes de dibujar, escribimos el guion: qué pasa en cada viñeta. Cuadro 1: presentamos al personaje. Cuadro 2: aparece un problema. Cuadro 3: intenta resolverlo. Cuadro 4: final, mejor si es sorpresa o chiste.',
        actividad: 'Escribe el guion de tu historieta en 4 renglones, uno por viñeta.',
      },
      {
        titulo: 'Manos a la obra',
        texto:
          'Con la regla trazamos 4 cuadros. Dibujamos primero con lápiz suave, después escribimos los globos con letra clara y al final pintamos. Revisamos la ortografía de los diálogos.',
        actividad: 'Termina tu historieta y léela en voz alta a la familia, haciendo las voces.',
      },
    ],
  },
  {
    clave: 'alcancia-ahorro',
    grado: 4,
    emoji: '🐷',
    titulo: 'Mi alcancía y mis ahorros',
    descripcion:
      'Hacemos una alcancía con material reciclado y aprendemos a ahorrar con una meta. Practican sumas, restas y la diferencia entre lo que necesito y lo que quiero.',
    llevar: 'Una botella o lata limpia, papel, goma, marcadores; monedas de juego o reales.',
    lecciones: [
      {
        titulo: 'Necesito o quiero',
        texto:
          'Lo que necesitamos es lo que no puede faltar: comida, ropa, cuadernos. Lo que queremos es lo que nos gusta tener pero podemos esperar: un juguete, golosinas. Ahorrar es guardar hoy para algo que queremos mañana.',
        actividad:
          'Haz dos listas: 5 cosas que necesitas y 5 cosas que quieres. Coméntalas con tu familia.',
      },
      {
        titulo: 'Construyo mi alcancía',
        texto:
          'Con una botella o lata limpia hacemos la alcancía. Un adulto abre la ranura para las monedas. La forramos y decoramos: puede ser un chanchito, una llama o un cofre.',
        actividad: 'Arma y decora tu alcancía. Ponle una etiqueta con tu nombre.',
      },
      {
        titulo: 'Mi meta de ahorro',
        texto:
          'Una meta es algo que queremos comprar y cuánto cuesta. Si cuesta Bs 20 y ahorro Bs 2 por semana, ¿cuántas semanas me faltan? Dividir la meta en partes la hace posible.',
        actividad:
          'Escribe tu meta y su precio. Calcula cuántas semanas necesitas si ahorras Bs 1, Bs 2 o Bs 5 por semana.',
      },
      {
        titulo: 'La tablita de ahorro',
        texto:
          'Para no perder la cuenta anotamos cada semana cuánto pusimos y cuánto llevamos juntado. Sumar lo de cada semana es como subir una escalera hasta la meta.',
        actividad:
          'Haz una tabla con las columnas «Semana», «Puse» y «Llevo». Llénala durante un mes.',
      },
    ],
  },

  // ── 5.° de Primaria ────────────────────────────────────────────────────────
  {
    clave: 'programar-sin-compu',
    grado: 5,
    emoji: '🤖',
    titulo: 'Programar sin computadora',
    descripcion:
      'Aprendemos cómo piensa una computadora con juegos de papel y de movimiento: dar órdenes exactas, repetir, decidir. Es la base de la programación y desarrolla el pensamiento lógico.',
    llevar: 'Papel cuadriculado, lápiz, tapitas o fichas, un espacio libre en el piso.',
    lecciones: [
      {
        titulo: 'La computadora obedece al pie de la letra',
        texto:
          'Una computadora no adivina: hace exactamente lo que le decimos, en orden. A esa lista de órdenes se le llama algoritmo. Si falta un paso o está mal, el resultado sale mal.',
        actividad:
          'Escribe el algoritmo para preparar un vaso de agua. Un familiar hará SOLO lo que dice tu papel: ¿funcionó?',
      },
      {
        titulo: 'El robot humano',
        texto:
          'Usamos sólo 3 órdenes: ⬆ avanzar un paso, ↰ girar a la izquierda, ↱ girar a la derecha. Un familiar es el robot y tiene que llegar a un objeto escondido en la casa.',
        actividad:
          'Escribe con flechas el camino para que el robot llegue de la puerta a la cocina. Pruébalo y corrige los errores.',
      },
      {
        titulo: 'Repetir sin cansarse',
        texto:
          'Si hay que avanzar 10 pasos, en vez de escribir 10 flechas escribimos «repetir 10 veces ⬆». Eso es un bucle. Los programadores lo usan para no escribir lo mismo muchas veces.',
        actividad:
          'En papel cuadriculado dibuja un cuadrado usando un bucle: «repetir 4 veces: avanzar 5, girar a la derecha».',
      },
      {
        titulo: 'Si pasa esto, hago aquello',
        texto:
          'Las computadoras toman decisiones con «si… entonces…». Por ejemplo: SI llueve ENTONCES llevo paraguas, SI NO llevo gorra. Con eso se hacen los juegos.',
        actividad:
          'Inventa un juego de mesa con tapitas y 3 reglas «si… entonces…». Juégalo con la familia.',
      },
    ],
  },
  {
    clave: 'huerto-reciclado',
    grado: 5,
    emoji: '🥬',
    titulo: 'Huerto en botellas recicladas',
    descripcion:
      'Armamos un pequeño huerto vertical con botellas plásticas y sembramos lechuga, perejil o cebollita. Aprenden sobre plantas, reciclaje y responsabilidad.',
    llevar:
      'Botellas plásticas de 2 litros, tierra, semillas o almácigos, una regadera o botella con huecos.',
    lecciones: [
      {
        titulo: 'Lo que botamos puede servir',
        texto:
          'Una botella plástica tarda cientos de años en desaparecer. Si la reutilizamos como maceta, le damos otra vida y ayudamos al planeta. Reducir, reutilizar y reciclar empieza en casa.',
        actividad:
          'Durante un día cuenta cuántas botellas y bolsas plásticas se usan en tu casa. Anota el número.',
      },
      {
        titulo: 'Preparamos las macetas',
        texto:
          'Un adulto corta las botellas por la mitad o les abre una ventana a lo largo y les hace huequitos abajo para que salga el agua. Las llenamos con tierra floja, sin piedras.',
        actividad: 'Prepara al menos 3 botellas-maceta con ayuda de un adulto.',
      },
      {
        titulo: 'A sembrar',
        texto:
          'La semilla va a una profundidad de dos veces su tamaño. Las semillas chiquitas como la lechuga casi no se tapan. Regamos suave, sin encharcar, y ponemos el huerto donde le dé el sol de la mañana.',
        actividad:
          'Siembra una planta distinta en cada botella y ponle un letrero con el nombre y la fecha.',
      },
      {
        titulo: 'Cuidado y cosecha',
        texto:
          'Cada día tocamos la tierra: si está seca, regamos. Medimos con una regla cuánto crece cada semana. En 4 a 6 semanas ya podemos cosechar las primeras hojas para la ensalada.',
        actividad:
          'Mide tus plantas cada semana y anota los centímetros en una tabla. ¿Cuál crece más rápido?',
      },
    ],
  },

  // ── 6.° de Primaria ────────────────────────────────────────────────────────
  {
    clave: 'reportero-celular',
    grado: 6,
    emoji: '🎙️',
    titulo: 'Reportero con el celular',
    descripcion:
      'Hacemos una noticia de nuestro barrio: buscamos el tema, entrevistamos, escribimos y grabamos con el celular de la familia. Desarrolla la expresión oral y escrita y el pensamiento crítico.',
    llevar: 'El celular de un familiar (con su permiso), un cuaderno y lápiz.',
    lecciones: [
      {
        titulo: '¿Qué es una noticia?',
        texto:
          'Una noticia cuenta algo real que pasó y que le importa a la gente. Responde seis preguntas: ¿qué pasó?, ¿quién?, ¿cuándo?, ¿dónde?, ¿cómo? y ¿por qué? Un buen reportero dice la verdad y comprueba lo que cuenta.',
        actividad:
          'Mira o escucha una noticia con tu familia y responde las seis preguntas en tu cuaderno.',
      },
      {
        titulo: 'La entrevista',
        texto:
          'Para saber más, preguntamos a quien sabe. Preparamos 5 preguntas abiertas, que no se respondan con sí o no: «¿Cómo empezó…?», «¿Qué siente cuando…?». Escuchamos con atención y agradecemos al final.',
        actividad:
          'Entrevista a un vecino, a la casera de la tienda o a un familiar sobre su trabajo. Anota las respuestas.',
      },
      {
        titulo: 'Escribo mi nota',
        texto:
          'La noticia empieza con lo más importante en el primer párrafo. Después vienen los detalles y lo que dijo el entrevistado entre comillas. Le ponemos un título corto que dé ganas de leer.',
        actividad: 'Escribe tu noticia en tres párrafos con un título. Revisa la ortografía.',
      },
      {
        titulo: '¡Al aire!',
        texto:
          'Grabamos con el celular en horizontal, en un lugar con luz y sin ruido. Hablamos despacio, mirando a la cámara. Si nos equivocamos, volvemos a empezar: así se trabaja en la tele.',
        actividad:
          'Graba tu noticia (máximo 1 minuto) y muéstrala a la familia. Pide que te digan una cosa que hiciste bien y una para mejorar.',
      },
    ],
  },
  {
    clave: 'feria-emprendedores',
    grado: 6,
    emoji: '🧺',
    titulo: 'Pequeños emprendedores',
    descripcion:
      'Pensamos un producto sencillo, calculamos costos y precio, y hacemos una feria en casa o en el barrio. Practican porcentajes, cálculo y trabajo en equipo.',
    llevar:
      'Cuaderno, calculadora o celular, materiales para el producto (pulseras, galletas sin horno, tarjetas…).',
    lecciones: [
      {
        titulo: 'Una idea que resuelve algo',
        texto:
          'Emprender es crear algo que otros necesitan o les gusta. Pensamos en la gente de alrededor: ¿qué les falta?, ¿qué sabemos hacer bien? Puede ser pulseras de lana, tarjetas pintadas o separadores de libros.',
        actividad:
          'Escribe 3 ideas de producto y pregunta a 3 personas cuál comprarían. Elige la ganadora.',
      },
      {
        titulo: '¿Cuánto me cuesta?',
        texto:
          'El costo es lo que gastamos en materiales. Si con Bs 10 de lana salen 5 pulseras, cada una cuesta Bs 2. Para ganar, el precio tiene que ser mayor que el costo; la diferencia es la ganancia.',
        actividad:
          'Calcula el costo de una unidad de tu producto y pon un precio que te deje al menos 50 % de ganancia.',
      },
      {
        titulo: 'Nombre, logo y cartel',
        texto:
          'Un buen nombre se recuerda fácil. El logo es un dibujo sencillo que lo identifica. El cartel dice qué vendo, a cuánto y por qué es especial.',
        actividad:
          'Inventa el nombre y el logo de tu emprendimiento y haz un cartel para la feria.',
      },
      {
        titulo: 'Día de feria',
        texto:
          'Atendemos con amabilidad, damos bien el cambio y anotamos cada venta. Al final contamos: ¿cuánto vendimos?, ¿cuánto gastamos?, ¿cuánto ganamos? Y pensamos qué mejorar la próxima vez.',
        actividad:
          'Haz tu feria con la familia o los vecinos. Anota las ventas y calcula tu ganancia al final.',
      },
    ],
  },
]

/** La edad que viaja en la tabla: 1.° de Primaria → 6 años. */
export const edadDelGrado = (grado) => Number(grado) + 5

/**
 * Lo que se guarda en `talleres` al publicar uno del catálogo: gratis,
 * publicado y sin práctica presencial (el dueño la agrega si la consigue).
 */
export function filaDelCatalogo(c, orden = 0) {
  return {
    titulo: c.titulo,
    descripcion: c.descripcion,
    emoji: c.emoji,
    edad_min: edadDelGrado(c.grado),
    edad_max: edadDelGrado(c.grado),
    precio_bs: 0,
    dia_practica: '',
    lugar: '',
    mapa_url: '',
    llevar: c.llevar,
    fecha_inicio: '',
    fecha_fin: '',
    cupos: '',
    whatsapp: '',
    publicado: true,
    orden,
  }
}

/** ¿Este taller del catálogo ya está en la base? Se reconoce por el nombre. */
export const yaPublicado = (c, talleres) =>
  (talleres ?? []).some(
    (t) =>
      String(t.titulo ?? '')
        .trim()
        .toLowerCase() === c.titulo.trim().toLowerCase(),
  )
