/**
 * Actividades en casa para Secundaria: una por capacidad y nivel (5 × 3),
 * escritas a mano y pensadas para 10 a 15 minutos con lo que hay en la casa.
 *
 * Tienen la misma forma que las de Primaria (lib/familiaAprendizajes), así la
 * pantalla de la actividad del Espacio familia las dibuja igual: preparar,
 * explicar, practicar y comprobar, y al final «¿Cómo les fue hoy?».
 *
 * Con adolescentes, la mamá o el papá no enseña: acompaña, pregunta y escucha.
 * Por eso el «decir» invita y la «ayuda» pide no corregir todo de una vez.
 *
 * Son propuestas de pdcfaster basadas en las capacidades y criterios de las
 * Orientaciones de la Estrategia Nacional para Secundaria (DGES 2026, punto
 * 5.1); el documento no trae una sección para la familia.
 */
const FUENTE = (cap) =>
  `Propuesta de pdcfaster basada en la capacidad «${cap}» y sus criterios (Orientaciones de la Estrategia Nacional para Secundaria, DGES 2026, punto 5.1). No es una actividad del Ministerio.`

export const CASA = {
  lec: {
    N: {
      titulo: 'La noticia de la mesa',
      minutos: 10,
      materiales: [
        'Una noticia corta: del periódico, de la radio escrita en un papel o del celular',
        'Un lápiz',
      ],
      preparar:
        'Elijan juntos una noticia corta (de media página o menos) de algo que pase en Bolivia o en su ciudad. Que la elija su hija o hijo si quiere.',
      decir: '¿Me ayudas? Léela tú y después me cuentas qué pasó, como si yo no la hubiera visto.',
      explicar: [
        'Que lea la noticia en silencio, una vez completa.',
        'Pídale que le responda tres preguntas sin mirar: ¿quién?, ¿qué pasó?, ¿dónde?',
        'Después que vuelva al texto y le muestre con el dedo dónde dice cada respuesta.',
      ],
      practicar: [
        'Que le cuente la noticia en tres oraciones, nada más.',
        'Pregúntele: «¿Qué palabra no conocías?». Busquen juntos qué quiere decir por lo que dice antes y después.',
      ],
      ayuda: [
        'Si se traba, pregúntele solo una cosa: «¿De quién habla la noticia?».',
        'No le corrija la forma de contar: lo importante es que lo diga con sus palabras.',
        'Si prefiere, que lea en voz alta: también vale.',
      ],
      comprobar: {
        tipo: 'observar',
        items: [
          'Responde quién, qué y dónde sin volver a mirar.',
          'Muestra en el texto dónde está cada respuesta.',
          'Cuenta la noticia en sus palabras, sin leerla de nuevo.',
        ],
      },
      logro:
        'Cuenta la noticia en tres oraciones con sus palabras y encuentra en el texto de dónde sacó cada dato.',
      sinMateriales:
        'Sirve cualquier texto corto: la etiqueta de un producto, un aviso del colegio o las instrucciones de un remedio (lean solo la parte de cómo usarlo).',
      seFrustro:
        'Lean la noticia juntos, usted una oración y él o ella la siguiente. Termine preguntando solo «¿de qué trataba?».',
      fuente: FUENTE('Lectura'),
    },
    P: {
      titulo: '¿Qué me quieren vender?',
      minutos: 10,
      materiales: [
        'Dos o tres envases o etiquetas de productos de la cocina (galletas, refresco, cereal, aceite)',
      ],
      preparar: 'Pongan los envases sobre la mesa. Mejor si uno dice «sano», «natural» o «light».',
      decir: 'Vamos a hacer de detectives: estos envases quieren convencernos de algo. ¿De qué?',
      explicar: [
        'Que lea todo lo que dice el frente del envase, incluso lo más pequeño.',
        'Pregúntele: «¿Qué te prometen? ¿Con qué palabras o dibujos lo hacen?».',
        'Después que lea la tabla de ingredientes o la información nutricional de atrás.',
      ],
      practicar: [
        'Que le diga si lo que promete el frente coincide con lo que dice atrás. Por ejemplo: «dice natural, pero tiene colorantes».',
        'Que elija cuál de los productos le parece más honesto y le dé una razón.',
      ],
      ayuda: [
        'Si no encuentra nada, señálele una palabra del frente y pregúntele: «¿Por qué crees que pusieron esto en grande?».',
        'No hace falta saber de nutrición: basta comparar lo que dice adelante con lo que dice atrás.',
        'Acepte su opinión aunque no sea la suya, si tiene una razón.',
      ],
      comprobar: {
        tipo: 'observar',
        items: [
          'Dice qué quiere lograr el envase (que lo compren, que parezca sano…).',
          'Encuentra al menos una palabra o dibujo que busca convencer.',
          'Compara el frente con la información de atrás.',
        ],
      },
      logro:
        'Explica la intención del envase y da una razón, sacada del texto, para confiar o no en lo que promete.',
      sinMateriales:
        'Usen una publicidad del celular, un afiche de la calle o un anuncio de la radio que recuerden.',
      seFrustro:
        'Háganlo con un solo envase y una sola pregunta: «¿Qué te promete?». Con eso ya trabajó.',
      fuente: FUENTE('Lectura'),
    },
    L: {
      titulo: 'Dos fuentes, un mismo hecho',
      minutos: 15,
      materiales: [
        'Dos noticias del mismo hecho de medios distintos (celular, periódico o radio)',
        'Papel y lápiz',
      ],
      preparar:
        'Busquen un hecho reciente del que hablen al menos dos medios. Si no tienen datos, sirve una noticia de la radio y la misma en el periódico.',
      decir: 'Dicen lo mismo, ¿o no? Te reto a encontrar en qué se diferencian estas dos noticias.',
      explicar: [
        'Que lea las dos noticias completas.',
        'Que haga dos columnas en el papel: «Las dos dicen» y «Solo una dice».',
        'Pregúntele: «¿Alguna usa palabras que muestran una opinión, como “escándalo” o “histórico”?».',
      ],
      practicar: [
        'Que escriba en dos o tres líneas qué pasó, usando solo lo que dicen las dos fuentes.',
        'Que le diga cuál le parece más confiable y por qué: quién habla, si da datos, si muestra a las dos partes.',
      ],
      ayuda: [
        'Si se pierde, que empiece por los números y las fechas: ¿coinciden?',
        'No le diga cuál medio es «bueno»: deje que lo descubra con razones.',
        'Si el tema es delicado en la familia, elijan otro hecho: deportes o el clima también sirven.',
      ],
      comprobar: {
        tipo: 'observar',
        items: [
          'Encuentra datos que coinciden y datos que solo trae una fuente.',
          'Reconoce palabras que muestran opinión.',
          'Justifica cuál fuente le parece más confiable.',
        ],
      },
      logro:
        'Escribe un resumen con lo que las dos fuentes confirman y explica con razones cuál es más confiable.',
      sinMateriales:
        'Comparen lo que contaron dos personas distintas de la familia sobre un mismo hecho (un partido, una reunión): ¿qué coincide y qué no?',
      seFrustro:
        'Quédense con una sola pregunta: «¿Qué dice una que la otra no dice?». Encontrar una diferencia ya es un logro.',
      fuente: FUENTE('Lectura'),
    },
  },

  esc: {
    N: {
      titulo: 'El mensaje que sí se entiende',
      minutos: 10,
      materiales: ['Un papel o el celular para escribir un mensaje'],
      preparar:
        'Piense en un recado real que necesiten: que alguien compre algo, recoja a un hermano o avise de una reunión.',
      decir:
        'Escríbele un mensaje a tu tía (o a quien sea) para este recado. Yo voy a hacer EXACTAMENTE lo que diga, ni más ni menos.',
      explicar: [
        'Cuéntele el recado en voz alta, sin escribir nada usted.',
        'Que escriba el mensaje con qué hay que hacer, cuándo y dónde.',
        'Lea usted el mensaje en voz alta, haciéndose el que no sabe nada del recado.',
      ],
      practicar: [
        'Si falta algo (la hora, el lugar, la cantidad), dígale: «Con esto yo iría a cualquier tienda a cualquier hora». Que lo corrija.',
        'Que lo reescriba hasta que usted pueda cumplir el recado sin preguntar nada.',
      ],
      ayuda: [
        'Antes de que escriba, que le diga con la boca: ¿qué?, ¿cuándo?, ¿dónde?, ¿cuánto?',
        'No corrija todavía la ortografía: primero que se entienda.',
        'Celebre la versión que funciona aunque sea corta.',
      ],
      comprobar: {
        tipo: 'observar',
        items: [
          'El mensaje dice qué hay que hacer.',
          'Tiene el cuándo y el dónde.',
          'Usted pudo cumplirlo sin hacer preguntas.',
        ],
      },
      logro:
        'Escribe un mensaje que otra persona puede cumplir sin preguntar nada, con qué, cuándo y dónde.',
      sinMateriales: 'Que lo dicte y usted lo escriba tal cual: igual se revisa si se entiende.',
      seFrustro:
        'Hágalo como juego: usted escribe un mensaje incompleto a propósito y su hija o hijo le dice qué le falta.',
      fuente: FUENTE('Escritura'),
    },
    P: {
      titulo: 'La receta de la casa',
      minutos: 15,
      materiales: ['Papel y lápiz', 'Una receta que hagan en casa (api, sopa de maní, queque…)'],
      preparar: 'Elijan una receta que su hija o hijo haya visto hacer muchas veces.',
      decir:
        'Quiero que esta receta quede escrita para la familia. Escríbela tú: si yo la sigo al pie de la letra, ¿saldrá bien?',
      explicar: [
        'Que escriba primero la lista de ingredientes con cantidades.',
        'Después los pasos en orden, usando palabras como «primero», «luego», «mientras», «finalmente».',
        'Que le lea la receta en voz alta.',
      ],
      practicar: [
        'Usted «siga» la receta con mímica, paso por paso, y pare donde falte algo («¿cuánto rato hiervo?»).',
        'Que corrija esos pasos y agregue un consejo de la casa al final.',
      ],
      ayuda: [
        'Si se olvida pasos, pregúntele «¿y antes de eso qué se hace?».',
        'Revisen la ortografía solo al final, de dos o tres palabras.',
        'Si un hermano menor la puede seguir, la receta está bien escrita.',
      ],
      comprobar: {
        tipo: 'observar',
        items: [
          'Tiene ingredientes con cantidades.',
          'Los pasos van en orden y usan palabras de secuencia.',
          'Corrigió lo que faltaba cuando usted la siguió.',
        ],
      },
      logro: 'Escribe una receta ordenada que otra persona puede seguir y la mejora al revisarla.',
      sinMateriales:
        'En vez de receta, que escriba cómo llegar de la casa al colegio para alguien que no conoce el barrio.',
      seFrustro:
        'Que escriba solo los tres primeros pasos. Otro día sigue: una receta escrita en dos partes también vale.',
      fuente: FUENTE('Escritura'),
    },
    L: {
      titulo: 'Una carta que cambie algo',
      minutos: 15,
      materiales: ['Papel y lápiz o el celular'],
      preparar:
        'Conversen dos minutos: ¿qué problema del barrio o del colegio les gustaría que se arregle? (un foco quemado, basura, un bache, la falta de agua).',
      decir:
        'Si tuvieras que convencer a la junta vecinal o al director, ¿qué le escribirías? Que sea corto, pero que funcione.',
      explicar: [
        'Que planifique antes de escribir: ¿a quién le escribo?, ¿qué problema?, ¿por qué importa?, ¿qué pido?',
        'Que escriba la carta en un solo párrafo de 5 a 8 oraciones, con saludo y firma.',
        'Que la lea en voz alta y se pregunte: «Si yo fuera el director, ¿haría algo?».',
      ],
      practicar: [
        'Que agregue un dato o un ejemplo que la haga más fuerte (desde cuándo pasa, a cuántos afecta).',
        'Que revise: una idea por oración, sin repetir palabras, y la ortografía de los nombres propios.',
      ],
      ayuda: [
        'Si se queda en la queja, pregúntele: «¿Y qué pides exactamente?».',
        'Señale una sola cosa para mejorar, no todas.',
        'Si quieren, envíenla de verdad: ver que alguien responde enseña mucho.',
      ],
      comprobar: {
        tipo: 'observar',
        items: [
          'Dice a quién escribe, el problema y lo que pide.',
          'Da al menos una razón o dato que apoya el pedido.',
          'Revisó y mejoró algo después de leerla.',
        ],
      },
      logro:
        'Escribe una carta con propósito y destinatario claros, una razón con datos y un pedido concreto, y la mejora al revisarla.',
      sinMateriales:
        'Que la escriba como mensaje de WhatsApp para el grupo de padres o de vecinos.',
      seFrustro:
        'Escriban la carta entre los dos: su hija o hijo dicta y usted escribe. Después que cambie una sola oración para mejorarla.',
      fuente: FUENTE('Escritura'),
    },
  },

  ora: {
    N: {
      titulo: 'Mi día en un minuto',
      minutos: 10,
      materiales: ['Un reloj o el celular para medir un minuto'],
      preparar: 'Busquen un momento tranquilo, por ejemplo en la cena o en el camino.',
      decir:
        'Cuéntame algo que te pasó hoy en un minuto: con principio, lo que pasó y cómo terminó.',
      explicar: [
        'Usted cuente primero algo de su día en un minuto, para mostrar cómo se hace.',
        'Que su hija o hijo piense 30 segundos antes de hablar.',
        'Mida el minuto y escuche sin interrumpir.',
      ],
      practicar: [
        'Hágale una sola pregunta sobre lo que contó («¿y qué dijo tu amigo?») y que responda con una oración completa.',
        'Que lo cuente otra vez, ahora mirándole a los ojos y sin decir «este…» tan seguido.',
      ],
      ayuda: [
        'Si no sabe qué contar, ofrézcale opciones: algo que le dio risa, algo que le molestó, algo que aprendió.',
        'No corrija mientras habla: comente al final una sola cosa que le gustó.',
        'Si le da vergüenza, que lo cuente mientras hacen otra cosa juntos.',
      ],
      comprobar: {
        tipo: 'observar',
        items: [
          'Su relato tiene principio, lo que pasó y final.',
          'Responde la pregunta con una oración completa.',
          'Habla claro, de modo que usted entiende todo.',
        ],
      },
      logro:
        'Cuenta un hecho en un minuto con principio, desarrollo y final, y responde una pregunta con claridad.',
      sinMateriales: 'Sin reloj, cuenten despacio hasta 60 o usen una canción corta de fondo.',
      seFrustro: 'Que cuente solo «lo mejor del día» en tres oraciones. Hablar un poco ya cuenta.',
      fuente: FUENTE('Comunicación oral'),
    },
    P: {
      titulo: 'Sobremesa con razones',
      minutos: 10,
      materiales: ['Nada: solo la sobremesa'],
      preparar:
        'Elijan una pregunta de la casa con dos lados, por ejemplo: «¿Se debería usar el celular en la mesa?», «¿Es mejor estudiar en la mañana o en la noche?».',
      decir: 'No quiero un «sí» o un «no»: quiero tu opinión con dos razones. Te escucho.',
      explicar: [
        'Que diga su postura en una oración: «Yo creo que…».',
        'Que dé dos razones y, si puede, un ejemplo: «porque…», «además…», «por ejemplo…».',
        'Usted escuche sin interrumpir y después dé una razón contraria con respeto.',
      ],
      practicar: [
        'Que le responda a su razón: «Entiendo lo que dices, pero…».',
        'Que cierre con una conclusión en una oración, aunque haya cambiado un poco de idea.',
      ],
      ayuda: [
        'Si se enoja, recuérdele que es un juego de razones, no una pelea.',
        'Valore cuando use un ejemplo de verdad, de su colegio o del barrio.',
        'Usted también puede aceptar una buena razón suya: eso le enseña a escuchar.',
      ],
      comprobar: {
        tipo: 'observar',
        items: [
          'Dice su postura con claridad.',
          'Da dos razones o una razón y un ejemplo.',
          'Responde a la razón contraria sin enojarse.',
        ],
      },
      logro: 'Defiende una opinión con dos razones y responde con respeto a una idea distinta.',
      sinMateriales: 'No necesita nada: también sirve en el micro o mientras cocinan.',
      seFrustro:
        'Cambien a un tema más liviano (¿cuál es el mejor plato de la casa?) y practiquen solo dar una razón.',
      fuente: FUENTE('Comunicación oral'),
    },
    L: {
      titulo: 'El debate al revés',
      minutos: 15,
      materiales: ['Un reloj o el celular para medir tiempos'],
      preparar:
        'Elijan un tema de actualidad con dos posturas (por ejemplo, el horario de clases, el uso de bolsas plásticas o el pasaje estudiantil).',
      decir:
        'Hoy vas a defender la postura CONTRARIA a la tuya. Si convences así, convences de cualquier forma.',
      explicar: [
        'Que piense 2 minutos y anote tres razones de la postura contraria.',
        'Que la defienda durante 2 minutos, de pie si quiere, como en un foro.',
        'Usted hágale dos objeciones, una por una.',
      ],
      practicar: [
        'Que responda cada objeción: reconocer lo que tiene de cierto y dar un dato o razón que la conteste.',
        'Al final, que diga qué aprendió de la postura que no era la suya.',
      ],
      ayuda: [
        'Si se queda en blanco, pregúntele: «¿Qué diría alguien que piensa distinto a ti?».',
        'Fíjese también en el tono, la postura y la mirada: coméntele una sola cosa al final.',
        'Si el tema divide a la familia, elijan otro: lo que se practica es argumentar, no el tema.',
      ],
      comprobar: {
        tipo: 'observar',
        items: [
          'Sostiene una postura durante 2 minutos con razones.',
          'Responde las objeciones con argumentos, no con burlas.',
          'Usa la voz, la mirada y los gestos para que se le entienda.',
        ],
      },
      logro:
        'Argumenta una postura con razones y evidencias, responde objeciones con respeto y cuida su voz y su cuerpo al hablar.',
      sinMateriales: 'Sin reloj, que hable mientras usted cuenta despacio hasta 120.',
      seFrustro:
        'Que defienda su propia postura esta vez y solo responda una objeción. El debate al revés puede quedar para otro día.',
      fuente: FUENTE('Comunicación oral'),
    },
  },

  log: {
    N: {
      titulo: 'La canasta de mi casa',
      minutos: 10,
      materiales: [
        'La lista o la boleta de la última compra (o los precios que recuerden)',
        'Papel y lápiz',
      ],
      preparar: 'Junten 5 o 6 productos de la compra con su precio aproximado.',
      decir: 'Ayúdame con las cuentas: ¿cuánto gastamos y cuánto nos tendrían que dar de cambio?',
      explicar: [
        'Que escriba cada producto con su precio, uno debajo del otro.',
        'Que sume todo primero de cabeza, aproximando («más o menos 60»), y después exacto en el papel.',
        'Pregúntele: «Si pago con Bs 100, ¿cuánto me dan de cambio?».',
      ],
      practicar: [
        'Que calcule cuánto costaría si compraran el doble de lo más caro.',
        'Que compare su cálculo aproximado con el exacto: ¿estuvo cerca?',
      ],
      ayuda: [
        'Si se equivoca, que vuelva a sumar de abajo hacia arriba: así se comprueba.',
        'Puede usar el celular para verificar al final, no para calcular primero.',
        'No hace falta mostrar los precios reales si no quiere: sirven inventados.',
      ],
      comprobar: {
        tipo: 'observar',
        items: [
          'Suma bien el total de la compra.',
          'Calcula el cambio correcto.',
          'Su aproximación de cabeza estuvo cerca del resultado exacto.',
        ],
      },
      logro:
        'Calcula el gasto de una compra y el cambio, y comprueba su resultado con una aproximación.',
      sinMateriales: 'Inventen una compra de 5 productos con precios de la tienda del barrio.',
      seFrustro: 'Háganlo con solo 3 productos y números redondos. Después suban a 5.',
      fuente: FUENTE('Pensamiento lógico-matemático'),
    },
    P: {
      titulo: '¿Cuál conviene más?',
      minutos: 10,
      materiales: [
        'Dos presentaciones de un mismo producto o sus precios (por ejemplo, aceite de 1 litro y de 5 litros, o arroz por kilo y por arroba)',
        'Papel y lápiz',
      ],
      preparar:
        'Averigüen o recuerden los precios de dos tamaños del mismo producto en la tienda o el mercado.',
      decir: 'El grande es más caro, pero ¿sale más barato? Demuéstramelo con números.',
      explicar: [
        'Que calcule cuánto cuesta 1 litro o 1 kilo en cada presentación (precio ÷ cantidad).',
        'Que compare: ¿cuánto se ahorra por litro o por kilo con el grande?',
        'Que calcule cuánto se ahorraría en un mes si compran siempre el que conviene.',
      ],
      practicar: [
        'Que piense un caso en que el grande NO conviene (se vence, no hay dinero ese día).',
        'Que le explique su conclusión en dos oraciones, con los números.',
      ],
      ayuda: [
        'Una arroba son 25 libras, unos 11,5 kilos: si se complica, usen kilos.',
        'Si la división cuesta, que pruebe con números redondos primero.',
        'Valore que piense en la vida real, no solo en la cuenta.',
      ],
      comprobar: {
        tipo: 'observar',
        items: [
          'Calcula el precio por unidad de cada presentación.',
          'Dice cuál conviene y cuánto se ahorra.',
          'Explica su conclusión con los números.',
        ],
      },
      logro:
        'Compara precios por unidad, decide cuál conviene y lo explica con números y con razones de la vida real.',
      sinMateriales:
        'Comparen dos planes de datos del celular o dos formas de llegar al colegio (micro o teleférico): ¿cuál cuesta menos al mes?',
      seFrustro:
        'Comparen solo dos precios redondos (Bs 10 por 1 kilo y Bs 45 por 5 kilos) y dejen el resto para otro día.',
      fuente: FUENTE('Pensamiento lógico-matemático'),
    },
    L: {
      titulo: 'El presupuesto del mes',
      minutos: 15,
      materiales: ['Papel y lápiz o una hoja de cálculo en el celular'],
      preparar:
        'Inventen un ingreso mensual redondo para una familia (por ejemplo, Bs 3.000). No hace falta usar los datos reales de la casa.',
      decir:
        'Si este fuera el dinero del mes, ¿cómo lo repartirías para que alcance? Tú eres el ministro de economía.',
      explicar: [
        'Que haga una tabla con gastos: comida, pasajes, luz y agua, colegio, ahorro, otros.',
        'Que reparta el dinero y calcule qué porcentaje del total es cada gasto.',
        'Que compruebe que la suma da exactamente el ingreso.',
      ],
      practicar: [
        'Plantéele un cambio: «Subió el pasaje 20%». Que recalcule y decida de dónde saca la diferencia.',
        'Que le explique su decisión con los números y una razón.',
      ],
      ayuda: [
        'Para los porcentajes, que use: gasto ÷ ingreso × 100.',
        'Si se pierde, empiecen solo con tres gastos.',
        'Escuche sus prioridades: también dicen mucho de lo que piensa.',
      ],
      comprobar: {
        tipo: 'observar',
        items: [
          'La tabla suma exactamente el ingreso.',
          'Calcula bien al menos dos porcentajes.',
          'Ajusta el presupuesto ante el cambio y explica su decisión.',
        ],
      },
      logro:
        'Arma un presupuesto que cuadra, calcula porcentajes y lo ajusta con razones cuando algo cambia.',
      sinMateriales: 'Sin papel, háganlo de cabeza con cuatro gastos y números redondos.',
      seFrustro:
        'Quédense con la tabla y la suma. El cambio del pasaje puede ser el reto de otro día.',
      fuente: FUENTE('Pensamiento lógico-matemático'),
    },
  },

  ind: {
    N: {
      titulo: '¿Dónde se derrite primero?',
      minutos: 10,
      materiales: ['Tres cubitos de hielo del mismo tamaño', 'Tres platos', 'Sal y azúcar'],
      preparar:
        'Pongan un cubito en cada plato. A uno échele sal, a otro azúcar y al tercero nada.',
      decir: 'Antes de mirar: ¿cuál crees que se va a derretir primero? Apuesta y dime por qué.',
      explicar: [
        'Que escriba su predicción (su hipótesis) y la razón.',
        'Que mire los platos cada 2 minutos y anote cómo van.',
        'Que diga cuál se derritió primero.',
      ],
      practicar: [
        'Pregúntele: «¿Acertaste? ¿Qué pasó que no esperabas?».',
        'Que piense dónde se usa esto en la vida real (por ejemplo, echar sal al hielo en el camino).',
      ],
      ayuda: [
        'No le diga la respuesta: lo importante es que observe y compare.',
        'Si no acierta, celébrelo igual: los científicos también se equivocan y aprenden.',
        'Que los tres cubitos sean iguales: si no, la prueba no es justa.',
      ],
      comprobar: {
        tipo: 'observar',
        items: [
          'Hace una predicción con una razón antes de mirar.',
          'Anota lo que observa en distintos momentos.',
          'Compara su predicción con lo que pasó.',
        ],
      },
      logro: 'Predice, observa y compara lo que pensaba con lo que pasó, con sus propias palabras.',
      sinMateriales:
        'Sin hielo, pongan tres vasos de agua (fría, tibia y caliente) y echen una cucharita de azúcar a cada uno: ¿dónde se disuelve primero?',
      seFrustro:
        'Hagan solo dos platos (con sal y sin sal) y miren juntos. Con una buena pregunta basta.',
      fuente: FUENTE('Indagación científica'),
    },
    P: {
      titulo: 'La prueba justa',
      minutos: 15,
      materiales: ['Dos trapos o medias iguales', 'Agua', 'Un lugar al sol y uno a la sombra'],
      preparar: 'Mojen los dos trapos con la misma cantidad de agua y exprímanlos igual.',
      decir:
        '¿Se seca más rápido la ropa al sol o a la sombra? Vamos a averiguarlo de verdad, sin adivinar.',
      explicar: [
        'Que escriba la pregunta y su hipótesis.',
        'Pregúntele: «¿Qué tiene que ser igual en los dos trapos para que la prueba sea justa?» (el tamaño, la tela, el agua).',
        'Que cuelgue uno al sol y otro a la sombra, y los toque cada 10 minutos (o cada vez que pase).',
      ],
      practicar: [
        'Que anote en una tabla: hora, cómo está el de sol, cómo está el de sombra.',
        'Que diga su conclusión y qué cambiaría si lo hiciera otra vez (por ejemplo, con viento).',
      ],
      ayuda: [
        'La palabra clave es «solo cambia una cosa»: el lugar. Todo lo demás, igual.',
        'Si tarda mucho, que deje la tabla y la complete más tarde.',
        'Valore que piense en qué podría salir mal, no solo en el resultado.',
      ],
      comprobar: {
        tipo: 'observar',
        items: [
          'Escribe una pregunta y una hipótesis.',
          'Identifica qué debe ser igual para que la prueba sea justa.',
          'Anota datos y saca una conclusión a partir de ellos.',
        ],
      },
      logro:
        'Diseña una prueba justa cambiando una sola cosa, registra datos y concluye a partir de ellos.',
      sinMateriales:
        'Sin trapos, prueben con dos vasos de agua iguales: uno tapado y otro destapado. ¿Cuál pierde agua más rápido en un día?',
      seFrustro: 'Que haga solo la pregunta y la hipótesis hoy. Mañana cuelgan los trapos.',
      fuente: FUENTE('Indagación científica'),
    },
    L: {
      titulo: 'La basura de un día',
      minutos: 15,
      materiales: [
        'La basura de un día de la casa (o la lista de lo que se botó)',
        'Guantes o una bolsa en la mano',
        'Papel y lápiz',
      ],
      preparar:
        'Antes de sacar la basura, separen en el piso, sobre un plástico, lo que hay: orgánico, plástico, papel y cartón, vidrio y otros. Con guantes.',
      decir:
        '¿Cuánto de lo que botamos se podría reciclar o hacer abono? Vamos a investigarlo con datos, como en un estudio.',
      explicar: [
        'Que formule una pregunta medible: «¿Qué tipo de residuo botamos más en un día?».',
        'Que cuente o estime cuánto hay de cada tipo (por número de objetos o por puñados) y lo anote en una tabla.',
        'Que calcule qué parte del total es cada tipo (por ejemplo, 12 de 30 objetos son plástico: 40%).',
      ],
      practicar: [
        'Que escriba una conclusión con un dato: «El 40% de nuestra basura es plástico».',
        'Que proponga un cambio concreto para la casa y cómo sabrían si funcionó (repetir el conteo en una semana).',
      ],
      ayuda: [
        'Si no quieren tocar la basura, que anoten durante el día cada cosa que se bota.',
        'Pregúntele: «¿Un solo día alcanza para decir que siempre es así?». Pensar en eso es parte de investigar.',
        'Lávense bien las manos al terminar.',
      ],
      comprobar: {
        tipo: 'observar',
        items: [
          'Formula una pregunta que se puede responder con datos.',
          'Registra los datos en una tabla y calcula proporciones.',
          'Da una conclusión con evidencia y reconoce sus límites.',
        ],
      },
      logro:
        'Investiga una pregunta con datos propios, los organiza, concluye con evidencia y propone cómo comprobar un cambio.',
      sinMateriales:
        'Sin revisar la basura, que haga una encuesta corta a 6 familiares o vecinos sobre qué hacen con sus botellas y analice las respuestas.',
      seFrustro:
        'Cuenten solo un tipo de residuo (las botellas de plástico) y saquen una conclusión con ese dato.',
      fuente: FUENTE('Indagación científica'),
    },
  },
}
