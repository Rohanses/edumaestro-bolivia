/**
 * «¿Para qué me sirve?» de Física de Secundaria (1.° a 6.°), por tema.
 *
 * Mismas reglas que el de Matemática (ver matematicaSecundaria.js): se
 * reconoce por las palabras del título, gana el primer tema que casa y la
 * lista va de lo específico a lo general («máquinas térmicas» es
 * termodinámica antes que máquina simple; «centro de gravedad» es equilibrio
 * antes que caída libre). Sólo letras que el PDF sabe dibujar (WinAnsi): nada
 * de «Ω», «λ» ni «µ»; se escriben «ohmios», «longitud de onda», «micro».
 *
 * Los montos y medidas son de ejemplo, redondeados para la clase.
 */

export const SENTIDO_FISICA_SECUNDARIA = [
  // ── Física moderna ─────────────────────────────────────────────────────
  {
    id: 'relatividad',
    fuertes: [/relatividad/],
    situacion:
      'El GPS del celular corrige la hora de sus satélites con la teoría de la relatividad: sin esa corrección, el mapa se equivocaría varios kilómetros cada día.',
    oficios: [
      'ingeniero de telecomunicaciones',
      'astrónomo',
      'físico',
      'técnico en sistemas de navegación',
    ],
    reto: 'Si viajas en un minibús a 50 km/h y lanzas una pelota hacia adelante a 10 km/h, ¿a qué velocidad la ve una persona parada en la acera? (Respuesta: a 60 km/h; la velocidad depende de quién la mide.)',
    yAMi: '¿Alguna vez sentiste que te movías cuando en realidad se movía el otro (un bus al lado)? Explícalo con tus palabras.',
  },
  {
    id: 'cuantica',
    fuertes: [/cuantic/, /fotoelectric/, /foton/, /incertidumbre/],
    situacion:
      'Los paneles solares, las cámaras de los celulares y los sensores de las puertas automáticas funcionan con el efecto fotoeléctrico: la luz arranca electrones de un material y produce corriente.',
    oficios: [
      'técnico en energía solar',
      'ingeniero electrónico',
      'físico',
      'técnico en imágenes médicas',
    ],
    reto: '¿Por qué una calculadora solar funciona con la luz del sol o de un foco, pero no en la oscuridad aunque haga calor? (Respuesta: lo que produce la corriente es la luz que llega a la celda, no el calor.)',
    yAMi: 'Nombra tres aparatos de tu casa o tu calle que funcionan con luz y explica qué harían sin ella.',
  },
  {
    id: 'nuclear',
    fuertes: [
      /nuclear/,
      /atomic/,
      /subatomic/,
      /constitucion de la materia/,
      /carga electrica en el atomo/,
    ],
    situacion:
      'Los hospitales usan radiación para tomar radiografías y tratar el cáncer, y Bolivia tiene un Centro de Investigación y Desarrollo en Tecnología Nuclear en El Alto. Entender el átomo es entender cómo se usa con cuidado.',
    oficios: [
      'técnico en radiología',
      'médico oncólogo',
      'físico nuclear',
      'ingeniero en seguridad radiológica',
    ],
    reto: 'Si casi todo el átomo está vacío, ¿por qué no atravesamos la mesa cuando apoyamos la mano? (Respuesta: las cargas eléctricas de los electrones de la mano y de la mesa se repelen.)',
    yAMi: '¿Qué te gustaría saber sobre la radiación antes de hacerte una radiografía? Escribe tu pregunta y lo que ya sabes.',
  },
  {
    id: 'telecomunicaciones',
    fuertes: [/satelite/, /tksat/, /telecomunicaciones/],
    situacion:
      'El satélite Túpac Katari (TKSAT-1), lanzado en 2013, lleva señal de televisión, internet y telefonía a comunidades alejadas de Bolivia. Funciona con ondas electromagnéticas que viajan a la velocidad de la luz.',
    oficios: [
      'ingeniero de telecomunicaciones',
      'técnico de antenas',
      'técnico de radio y televisión',
      'ingeniero electrónico',
    ],
    reto: 'Un satélite geoestacionario está a unos 36.000 km de altura. Si la señal viaja a 300.000 km/s, ¿cuánto tarda en subir y bajar? (Respuesta: 72.000 / 300.000 = 0,24 s, casi un cuarto de segundo.)',
    yAMi: '¿Qué servicio de tu comunidad depende de una señal que viaja por el aire? ¿Qué pasaría si se corta?',
  },
  {
    id: 'ondas-electromagneticas',
    fuertes: [
      /ondas? electromagnetic/,
      /espectro electromagnetic/,
      /mecanicas y electromagneticas/,
    ],
    situacion:
      'La radio, el wifi, el microondas, los rayos X y la luz son la misma clase de onda con distinta frecuencia. El espectro electromagnético explica por qué unas calientan, otras atraviesan paredes y otras dañan la piel.',
    oficios: [
      'técnico de telecomunicaciones',
      'técnico en radiología',
      'electricista',
      'ingeniero electrónico',
    ],
    reto: '¿Por qué en el altiplano el sol quema la piel aunque haga frío? (Respuesta: la radiación ultravioleta es más fuerte en la altura y no depende de la temperatura del aire.)',
    yAMi: 'Elige un aparato que use ondas (radio, celular, microondas, control remoto) y explica qué haría sin ellas.',
  },

  // ── Electricidad y magnetismo ──────────────────────────────────────────
  {
    id: 'kirchhoff',
    fuertes: [/kirchhoff/, /\bnodos?\b/, /\bmallas?\b/],
    situacion:
      'Los electricistas que arman el tablero de una casa o de un taller reparten la corriente entre varios circuitos. Las leyes de Kirchhoff dicen cuánta corriente va por cada camino.',
    oficios: [
      'electricista',
      'técnico en electrónica',
      'ingeniero eléctrico',
      'técnico de mantenimiento industrial',
    ],
    reto: 'A un nodo llegan 10 A por un cable. Salen 4 A por un lado y 3 A por otro. ¿Cuánto sale por el tercer cable? (Respuesta: 10 - 4 - 3 = 3 A; lo que entra es igual a lo que sale.)',
    yAMi: 'Dibuja cómo crees que llega la electricidad a los focos y enchufes de tu casa.',
  },
  {
    id: 'capacitores',
    fuertes: [/capacit/, /condensador/, /botella de leyden/, /van de graaff/],
    situacion:
      'El flash de una cámara, el arranque de un motor de licuadora y la memoria de muchos aparatos usan capacitores: guardan carga eléctrica y la sueltan de golpe cuando hace falta.',
    oficios: [
      'técnico en electrónica',
      'reparador de celulares y electrodomésticos',
      'ingeniero electrónico',
      'electricista',
    ],
    reto: '¿Por qué un técnico descarga un aparato antes de abrirlo, aunque ya esté desenchufado? (Respuesta: los capacitores pueden guardar carga y dar una descarga peligrosa.)',
    yAMi: '¿Qué aparato de tu casa sigue con una luz prendida un rato después de desenchufarlo? ¿Por qué crees que pasa?',
  },
  {
    id: 'induccion-motores',
    fuertes: [
      /induccion/,
      /faraday/,
      /flujo magnetico/,
      /\bgeneradores? de (energia|corriente)/,
      /generadores y/,
      /\bun generador\b/,
      /transformador/,
      /\bmotor/,
      /fuerza electromotriz/,
      /aplicaciones del electromagnetismo/,
    ],
    situacion:
      'Las centrales hidroeléctricas de Bolivia y los parques eólicos producen electricidad girando imanes dentro de bobinas: es la inducción de Faraday. Los motores de una moladora o de un taladro hacen lo contrario.',
    oficios: [
      'electricista',
      'bobinador de motores',
      'ingeniero eléctrico',
      'técnico de una central hidroeléctrica',
    ],
    reto: 'Si haces girar más rápido el imán de un generador, ¿la corriente sube, baja o queda igual? (Respuesta: sube; cambia más rápido el campo magnético dentro de la bobina.)',
    yAMi: 'Nombra dos aparatos de tu casa que tienen motor. ¿Qué energía reciben y en qué la convierten?',
  },
  {
    id: 'magnetismo',
    fuertes: [/magnet/, /\biman/, /brujula/, /electroiman/, /electromagnetismo/],
    situacion:
      'La brújula, el parlante, el timbre y la grúa que levanta chatarra con un electroimán usan el magnetismo. La Tierra misma es un gran imán que orienta a la brújula.',
    oficios: ['electricista', 'técnico de sonido', 'chatarrero que usa electroimán', 'geólogo'],
    reto: '¿Por qué un imán atrae un clavo pero no una moneda de Bs 1? (Respuesta: el clavo es de hierro, un material magnético; la moneda es de una aleación que casi no responde al imán.)',
    yAMi: '¿Dónde hay imanes escondidos en tu casa (puerta del refrigerador, parlantes, cargadores)? ¿Para qué están ahí?',
  },
  {
    id: 'electrostatica',
    fuertes: [
      /coulomb/,
      /electrostatic/,
      /electrizacion/,
      /carga electrica/,
      /campo electrico/,
      /potencial electrico/,
      /diferencia de potencial/,
      /lineas de fuerza/,
      /superposicion/,
      /fuerza sobre una carga/,
      /fenomenos electricos/,
    ],
    situacion:
      'La chispa al tocar una manija en el frío seco del altiplano, el pelo que se pega al peine y los rayos de una tormenta son electricidad estática. Los pararrayos protegen casas y torres con esa misma física.',
    oficios: [
      'electricista',
      'ingeniero eléctrico',
      'técnico en pararrayos',
      'técnico de mantenimiento de equipos electrónicos',
    ],
    reto: '¿Por qué en El Alto saltan más chispas al tocar a alguien que en Santa Cruz? (Respuesta: el aire seco no deja escapar la carga; el aire húmedo la descarga poco a poco.)',
    yAMi: 'Cuenta una vez que sentiste una chispa o viste un rayo. Explica qué estaba pasando con las cargas.',
  },
  {
    id: 'potencia-electrica',
    fuertes: [
      /potencia electrica/,
      /consumo (electrico|domiciliario)/,
      /ley de joule/,
      /efectos producidos por la corriente/,
      /rendimiento de la corriente/,
      /energia y potencia electrica/,
    ],
    situacion:
      'La factura de luz cobra por kilovatio hora. Un foco LED de 9 W gasta mucho menos que uno común de 60 W y alumbra igual: saber calcular potencia y energía es ahorrar en casa.',
    oficios: [
      'electricista',
      'técnico de la empresa de electricidad',
      'ingeniero eléctrico',
      'instalador de paneles solares',
    ],
    reto: 'Una ducha eléctrica de 5.000 W se usa 20 minutos al día. ¿Cuántos kWh gasta en un mes de 30 días? (Respuesta: 5 kW × 1/3 h × 30 = 50 kWh.)',
    yAMi: 'Busca la potencia (en W) de tres aparatos de tu casa y di cuál gasta más en un día.',
  },
  {
    id: 'circuitos',
    fuertes: [
      /\bohm\b/,
      /resistenc/,
      /resistividad/,
      /pouillet/,
      /circuito/,
      /corriente (electrica|continua)/,
      /voltimetro/,
      /amperimetro/,
      /conductividad/,
      /conductores/,
      /electrodinamica/,
      /electricidad/,
      /cargas electricas/,
    ],
    situacion:
      'En Bolivia la red de las casas es de 220 voltios. Con la ley de Ohm el electricista elige el grosor del cable y el breaker para que nada se caliente ni se queme.',
    oficios: [
      'electricista',
      'técnico en electrónica',
      'ingeniero eléctrico',
      'reparador de electrodomésticos',
    ],
    reto: 'Una plancha toma 5 A conectada a 220 V. ¿Qué resistencia tiene? (Respuesta: R = V / I = 220 / 5 = 44 ohmios.)',
    yAMi: '¿Qué pasa en tu casa cuando se conectan muchos aparatos a un mismo enchufe? Explícalo con lo que aprendiste.',
  },

  // ── Calor ──────────────────────────────────────────────────────────────
  {
    id: 'termodinamica',
    fuertes: [/termodinamic/, /maquinas termicas/, /entropia/, /\bgases\b/, /teoria cinetica/],
    situacion:
      'El motor de un minibús, la olla a presión y el refrigerador son máquinas térmicas: mueven calor de un lugar a otro y lo convierten en trabajo. Ninguna aprovecha todo el calor; siempre se pierde una parte.',
    oficios: [
      'mecánico automotriz',
      'técnico en refrigeración',
      'ingeniero mecánico',
      'técnico en gas natural vehicular',
    ],
    reto: '¿Por qué en La Paz se cocina con olla a presión? (Respuesta: a esa altura el agua hierve cerca de 88 °C; la olla sube la presión y el agua hierve más caliente.)',
    yAMi: '¿Qué máquina de tu casa o tu calle funciona con calor? Explica de dónde sale el calor y en qué se convierte.',
  },
  {
    id: 'transmision-calor',
    fuertes: [/transferencia del calor/, /transmision del calor/, /conduccion, conveccion/],
    situacion:
      'Las casas de adobe del altiplano guardan el calor del día para la noche, la chamarra de plumas no deja escapar el calor del cuerpo y el agua de la olla sube y baja al calentarse: son conducción, aislamiento y convección.',
    oficios: ['albañil y maestro de obra', 'arquitecto', 'técnico en refrigeración', 'cocinero'],
    reto: '¿Por qué una cuchara de metal en el api caliente quema la mano y una de madera no? (Respuesta: el metal conduce el calor mucho mejor que la madera.)',
    yAMi: '¿Qué hace tu familia para no pasar frío en invierno? Explica qué forma de transmisión del calor frena cada cosa.',
  },
  {
    id: 'calorimetria',
    fuertes: [
      /calor especifico/,
      /calorimetr/,
      /calor latente/,
      /cambios? de estado/,
      /estados de la materia/,
    ],
    situacion:
      'Para saber cuánto gas hace falta para hervir agua o cuánto hielo enfría una conservadora, se usa el calor específico y el calor latente. Por eso el agua tarda tanto en calentarse y el hielo enfría tanto al derretirse.',
    oficios: ['cocinero', 'técnico en refrigeración', 'ingeniero químico', 'heladero'],
    reto: 'Para subir 1 °C un litro de agua hacen falta unas 4.200 J. ¿Cuánta energía hace falta para calentar 2 litros de 20 °C a 70 °C? (Respuesta: 2 × 4.200 × 50 = 420.000 J.)',
    yAMi: 'Piensa en algo de tu cocina que tarda en calentarse y algo que se calienta rápido. ¿Por qué crees que pasa?',
  },
  {
    id: 'dilatacion',
    fuertes: [/dilatacion/],
    situacion:
      'Los rieles del tren, los puentes y las losas de cemento llevan juntas porque con el calor del día se alargan y con el frío de la noche se encogen. En el altiplano la diferencia entre el día y la noche es grande.',
    oficios: ['ingeniero civil', 'albañil y maestro de obra', 'técnico ferroviario', 'soldador'],
    reto: 'Para abrir un frasco con la tapa de metal muy ajustada, ¿conviene echarle agua caliente a la tapa o al vidrio? ¿Por qué? (Respuesta: a la tapa; el metal se dilata más y se afloja.)',
    yAMi: '¿Dónde viste una grieta o una junta en una vereda o un muro? ¿Crees que tiene que ver con el calor y el frío?',
  },
  {
    id: 'temperatura',
    fuertes: [/escalas? termometric/, /temperatura/, /\bcalor\b/],
    situacion:
      'El SENAMHI informa la temperatura en grados Celsius, las recetas de horno de otros países la dan en Fahrenheit y los científicos usan Kelvin. Medir bien la temperatura importa en la salud, la cocina y la helada.',
    oficios: ['meteorólogo del SENAMHI', 'enfermera', 'cocinero', 'técnico de laboratorio'],
    reto: 'Una receta dice hornear a 350 °F. ¿A cuántos grados Celsius pones el horno? (Respuesta: (350 - 32) × 5/9, unos 177 °C.)',
    yAMi: '¿Qué temperatura hizo hoy en tu ciudad en la mañana y al mediodía? ¿Cómo se nota esa diferencia en tu cuerpo?',
  },

  // ── Fluidos ────────────────────────────────────────────────────────────
  {
    id: 'hidrodinamica',
    fuertes: [
      /bernoulli/,
      /torricelli/,
      /continuidad/,
      /caudal/,
      /hidrodinamica/,
      /fluidos? en movimiento/,
      /flujo de fluido/,
    ],
    situacion:
      'Cuando se tapa con el dedo una parte de la manguera, el agua sale más rápido: el caudal se mantiene y la velocidad sube. Así se diseñan los sistemas de riego por goteo y las tuberías de agua potable.',
    oficios: [
      'plomero',
      'ingeniero hidráulico',
      'agrónomo que diseña riego',
      'técnico de agua potable',
    ],
    reto: 'Una llave llena un balde de 12 litros en 1 minuto. ¿Qué caudal tiene en litros por segundo? (Respuesta: 12 / 60 = 0,2 L/s.)',
    yAMi: '¿Cómo llega el agua a tu casa o a tu chacra? Explica por dónde pasa y qué la empuja.',
  },
  {
    id: 'arquimedes',
    fuertes: [/arquimedes/, /flotacion/],
    situacion:
      'Las balsas de totora del lago Titicaca y los barcos de la Armada en el lago flotan por el empuje de Arquímedes. También así se mide el volumen de una piedra o de una joya sin romperla.',
    oficios: ['constructor de balsas y embarcaciones', 'joyero', 'ingeniero naval', 'buzo'],
    reto: 'Echas una piedra en una jarra con agua y el nivel sube 150 mL. ¿Qué volumen tiene la piedra? (Respuesta: 150 cm³, el agua que desplazó.)',
    yAMi: '¿Qué cosas flotan y cuáles se hunden en tu casa? Escribe una razón para cada una.',
  },
  {
    id: 'pascal',
    fuertes: [/pascal/, /prensa hidraulica/],
    situacion:
      'La gata hidráulica con la que el mecánico levanta un minibús y los frenos de un auto multiplican la fuerza con un líquido: es el principio de Pascal.',
    oficios: [
      'mecánico automotriz',
      'operador de maquinaria pesada',
      'técnico en hidráulica',
      'ingeniero mecánico',
    ],
    reto: 'En una gata, el pistón chico mide 2 cm² y el grande 100 cm². Si empujas con 50 N, ¿cuánta fuerza sale en el grande? (Respuesta: 50 × 100 / 2 = 2.500 N.)',
    yAMi: '¿Viste alguna vez levantar un auto o una carga muy pesada con poco esfuerzo? Explica cómo crees que funciona.',
  },
  {
    id: 'presion',
    fuertes: [/presion/, /hidrostatic/, /fluidos en reposo/],
    situacion:
      'En La Paz la presión del aire es más o menos dos tercios de la del nivel del mar: por eso se cansa más quien llega de tierras bajas y los paquetes de galletas se inflan al subir.',
    oficios: ['médico', 'piloto', 'buzo', 'meteorólogo'],
    reto: '¿Por qué una bolsa de papas fritas comprada en Santa Cruz llega inflada a El Alto? (Respuesta: afuera hay menos presión de aire y el aire de adentro la empuja.)',
    yAMi: 'Cuenta algo que notaste al subir o bajar de altura (oídos, cansancio, botellas). Explícalo con la presión.',
  },
  {
    id: 'densidad',
    fuertes: [/densidad/, /peso especifico/, /mecanica de fluidos/, /materia y sus propiedades/],
    situacion:
      'El aceite flota sobre el agua de la sopa, el hielo flota en el refresco y un comerciante descubre leche aguada midiendo su densidad. Cada material tiene su propia densidad.',
    oficios: ['técnico de laboratorio', 'productor de leche', 'ingeniero químico', 'joyero'],
    reto: 'Un litro de leche pura pesa unos 1.030 g. Si un litro pesa 1.010 g, ¿qué sospecharías? (Respuesta: que le echaron agua, que es menos densa.)',
    yAMi: 'Mezcla en un vaso agua y aceite (o piensa en la sopa). ¿Qué queda arriba y por qué?',
  },

  // ── Luz y ondas ────────────────────────────────────────────────────────
  {
    id: 'espejos',
    fuertes: [/espejo/, /reflexion/],
    situacion:
      'Los espejos retrovisores del minibús, los espejos de las curvas peligrosas y los reflectores de las luces del auto usan la reflexión de la luz. Un espejo curvo muestra más camino que uno plano.',
    oficios: ['chofer', 'óptico', 'técnico en iluminación', 'fotógrafo'],
    reto: '¿Por qué el retrovisor del lado del pasajero dice que los objetos están más cerca de lo que parecen? (Respuesta: es un espejo convexo: muestra más espacio, pero las cosas se ven más chicas y parecen lejanas.)',
    yAMi: '¿Dónde hay espejos curvos en tu ciudad (curvas, tiendas, autos)? ¿Para qué crees que están?',
  },
  {
    id: 'lentes-refraccion',
    fuertes: [/lente/, /refraccion/, /optic/, /ojo humano/],
    situacion:
      'Los lentes para leer, la lupa, la cámara del celular y el ojo humano desvían la luz para formar una imagen. Un examen de la vista mide cuánto tiene que desviar el lente.',
    oficios: ['optometrista', 'oftalmólogo', 'fotógrafo', 'técnico en reparación de celulares'],
    reto: '¿Por qué una cuchara dentro de un vaso con agua se ve quebrada? (Respuesta: la luz cambia de dirección al pasar del agua al aire.)',
    yAMi: '¿Alguien de tu familia usa lentes? Pregunta para qué los usa y explica qué hace el lente con la luz.',
  },
  {
    id: 'luz',
    fuertes: [/\bluz\b/, /colores/],
    situacion:
      'La luz del sol trae todos los colores juntos; el arcoíris y los colores de los aguayos se ven por cómo los materiales absorben y reflejan cada color. La luz llega del Sol en unos 8 minutos.',
    oficios: ['fotógrafo', 'diseñador gráfico', 'tejedora y tintorera', 'técnico en iluminación'],
    reto: '¿Por qué una polera negra se calienta más al sol que una blanca? (Respuesta: la negra absorbe casi todos los colores de la luz; la blanca los refleja.)',
    yAMi: 'Elige un tejido o una ropa de tu casa con muchos colores. ¿Qué pasaría con sus colores en un cuarto oscuro?',
  },
  {
    id: 'sonido',
    fuertes: [/sonido/, /acustic/, /auditiva/],
    situacion:
      'La zampoña, el charango y el bombo suenan distinto por la frecuencia y la forma de sus ondas. El ruido del tráfico y de los parlantes de una fiesta, si es muy fuerte, daña el oído para siempre.',
    oficios: ['músico', 'técnico de sonido', 'fonoaudiólogo', 'luthier que fabrica charangos'],
    reto: 'Ves un rayo y escuchas el trueno 3 segundos después. Si el sonido viaja a unos 340 m/s, ¿a qué distancia cayó? (Respuesta: 340 × 3 = 1.020 m, a un kilómetro más o menos.)',
    yAMi: '¿Cuál es el sonido más fuerte que escuchas en una semana? ¿Crees que puede dañar tu oído? ¿Qué harías?',
  },
  {
    id: 'ondas',
    fuertes: [/onda/, /ondulatorio/, /armonico simple/, /pendulo/],
    situacion:
      'Las olas del lago, la cuerda de un charango, los sismos y el columpio del parque se mueven en ondas u oscilaciones que se repiten. Con su frecuencia se afinan instrumentos y se diseñan edificios que resisten temblores.',
    oficios: ['músico', 'sismólogo', 'ingeniero civil', 'técnico de telecomunicaciones'],
    reto: 'Un columpio va y vuelve 20 veces en 40 segundos. ¿Cuál es su período y su frecuencia? (Respuesta: período 2 s; frecuencia 0,5 vueltas por segundo.)',
    yAMi: 'Busca algo en tu casa que se mueva de ida y vuelta (un péndulo, una cuerda, una hamaca). Mide cuánto tarda una vuelta.',
  },

  // ── Mecánica ───────────────────────────────────────────────────────────
  {
    id: 'gravitacion',
    fuertes: [/gravitacion/, /kepler/],
    situacion:
      'La misma fuerza que hace caer una manzana mantiene a la Luna girando alrededor de la Tierra y a los satélites de comunicación en su órbita. Con la gravitación se calculan las órbitas de satélites como el Túpac Katari.',
    oficios: ['astrónomo', 'ingeniero aeroespacial', 'técnico de telecomunicaciones', 'físico'],
    reto: 'En la Luna la gravedad es más o menos 1/6 de la de la Tierra. Si en la Tierra pesas 600 N, ¿cuánto pesarías allá? ¿Cambia tu masa? (Respuesta: unos 100 N; la masa no cambia.)',
    yAMi: 'Si pudieras saltar en la Luna, ¿qué deporte te gustaría jugar allá y qué cambiaría?',
  },
  {
    id: 'cantidad-movimiento',
    fuertes: [
      /cantidad de movimiento/,
      /impulso/,
      /colision/,
      /choque/,
      /restitucion/,
      /momento lineal/,
    ],
    situacion:
      'Un camión cargado cuesta mucho más de frenar que un auto a la misma velocidad: tiene más cantidad de movimiento. Las bolsas de aire y los cascos alargan el tiempo del choque para que el golpe duela menos.',
    oficios: [
      'ingeniero automotriz',
      'perito de accidentes de tránsito',
      'policía de tránsito',
      'entrenador deportivo',
    ],
    reto: '¿Por qué al atrapar un huevo lanzado conviene mover las manos hacia atrás? (Respuesta: se alarga el tiempo del frenado y la fuerza sobre el huevo es menor.)',
    yAMi: 'Cuenta un choque o un golpe que viste (en el deporte, en la calle). ¿Qué lo habría hecho menos fuerte?',
  },
  {
    id: 'dinamica-circular',
    fuertes: [/peralt/, /centripeta/, /centrifuga/, /dinamica circular/],
    situacion:
      'Las curvas de las carreteras de los Yungas y de las autopistas tienen peralte, una inclinación hacia adentro, para que los vehículos no se salgan. En una curva rápida, el cuerpo parece irse hacia afuera.',
    oficios: [
      'ingeniero de caminos',
      'chofer de transporte interdepartamental',
      'policía de tránsito',
      'piloto de carreras',
    ],
    reto: '¿Por qué un auto se sale de una curva si va muy rápido o si la ruta está mojada? (Respuesta: necesita una fuerza hacia el centro, el rozamiento con la ruta, y no alcanza.)',
    yAMi: '¿Sentiste que te ibas hacia un costado en una curva? Explica qué te empujaba y qué te sostenía.',
  },
  {
    id: 'movimiento-circular',
    fuertes: [
      /circular/,
      /angular/,
      /engranaje/,
      /poleas y correas/,
      /transmision del movimiento/,
      /periodo, la frecuencia/,
      /\bmcuv?\b/,
    ],
    situacion:
      'Las ruedas de una bicicleta, los engranajes de un molino y la correa de una máquina de coser giran. Con las vueltas por minuto se calcula a qué velocidad avanza la bici o cuántas vueltas da el motor.',
    oficios: [
      'mecánico de bicicletas y motos',
      'tornero',
      'ingeniero mecánico',
      'técnico de maquinaria agrícola',
    ],
    reto: 'El plato de una bici tiene 48 dientes y el piñón 16. Por cada pedaleada, ¿cuántas vueltas da la rueda de atrás? (Respuesta: 48 / 16 = 3 vueltas.)',
    yAMi: 'Busca en tu casa algo que gira (ventilador, licuadora, bici). ¿Qué gira más rápido, el centro o el borde?',
  },
  {
    id: 'tiro-parabolico',
    fuertes: [
      /parabolic/,
      /proyectil/,
      /\btiro\b/,
      /movimiento compuesto/,
      /independencia de los movimientos/,
      /dos dimensiones/,
    ],
    situacion:
      'El tiro libre en el fútbol, el lanzamiento de una pelota de básquet y el chorro de agua de una manguera siguen una parábola. El ángulo de salida decide si llega lejos o alto.',
    oficios: ['entrenador deportivo', 'bombero', 'ingeniero', 'agrónomo que regula aspersores'],
    reto: 'Si lanzas una pelota con la misma fuerza, ¿con qué ángulo llega más lejos: 30°, 45° o 60°? (Respuesta: con 45°, si no hay mucho viento.)',
    yAMi: '¿En qué deporte o juego lanzas algo en curva? Explica qué cambias para que llegue más lejos.',
  },
  {
    id: 'caida-libre',
    fuertes: [/caida libre/, /vertical/, /gravedad/],
    situacion:
      'Todo lo que cae, si el aire no frena mucho, aumenta su velocidad unos 9,8 m/s cada segundo. Con eso se calculan alturas, se diseñan paracaídas y se explica por qué es peligroso lanzar cosas desde un edificio.',
    oficios: ['ingeniero civil', 'bombero de rescate', 'paracaidista', 'físico'],
    reto: 'Una piedra cae a un pozo y tarda 2 segundos en llegar al agua. ¿Qué profundidad tiene, más o menos? (Respuesta: h = 4,9 × 2² = 19,6 m, sin contar el tiempo del sonido.)',
    yAMi: 'Deja caer al mismo tiempo una hoja de papel abierta y otra hecha bolita. ¿Qué pasa y por qué?',
  },
  {
    id: 'mruv',
    fuertes: [
      /\bmruv\b/,
      /uniformemente variado/,
      /aceleracion/,
      /desaceleracion/,
      /seguridad vial/,
    ],
    situacion:
      'Un minibús que frena no se detiene en seco: recorre varios metros mientras desacelera. Por eso la distancia de frenado y la velocidad en las calles cerca de los colegios salvan vidas.',
    oficios: ['chofer', 'policía de tránsito', 'perito de accidentes', 'ingeniero de tránsito'],
    reto: 'Un auto va a 20 m/s (72 km/h) y frena con 5 m/s² de desaceleración. ¿Cuántos metros recorre hasta parar? (Respuesta: d = 20² / (2 × 5) = 40 m.)',
    yAMi: '¿Cuál es la calle más peligrosa cerca de tu colegio? Escribe a qué velocidad deberían ir los autos y por qué.',
  },
  {
    id: 'mru',
    fuertes: [/\bmru\b/, /rectilineo uniforme/, /tiempo de encuentro/, /rapidez/, /velocidad/],
    situacion:
      'Para saber a qué hora llega la flota a destino o cuándo se cruzan dos buses que salen de dos ciudades, se usa la velocidad constante: distancia igual a velocidad por tiempo.',
    oficios: [
      'chofer de transporte interdepartamental',
      'despachador de buses',
      'piloto',
      'repartidor',
    ],
    reto: 'Una flota sale de La Paz a Oruro, unos 230 km, a 80 km/h promedio. ¿Cuánto tarda? (Respuesta: 230 / 80, unas 2 horas y 50 minutos.)',
    yAMi: 'Calcula a qué velocidad promedio caminas de tu casa al colegio: mide la distancia aproximada y el tiempo.',
  },
  {
    id: 'vectores',
    fuertes: [
      /vector/,
      /escalares y vectoriales/,
      /metodo del poligono/,
      /producto escalar/,
      /paralelogramo/,
    ],
    situacion:
      'Para llegar a algún lado no basta saber cuánto caminar: también hacia dónde. El viento sobre un avión, la corriente de un río sobre un bote y las fuerzas en un techo son vectores.',
    oficios: ['piloto', 'ingeniero civil', 'topógrafo', 'diseñador de videojuegos'],
    reto: 'Un bote cruza un río a 4 m/s y la corriente lo arrastra a 3 m/s hacia un costado. ¿A qué velocidad se mueve en realidad? (Respuesta: raíz de (4² + 3²) = 5 m/s.)',
    yAMi: 'Describe con flechas el camino de tu casa al colegio: cuántas cuadras y hacia dónde.',
  },
  {
    id: 'movimiento',
    fuertes: [/movimiento/, /trayectoria/, /desplazamiento/, /sistemas? de referencia/],
    situacion:
      'Un taxi que da vueltas y vuelve al mismo lugar recorrió muchos kilómetros, pero su desplazamiento es cero. Distinguir distancia y desplazamiento es la base de los mapas y del GPS.',
    oficios: ['chofer', 'repartidor', 'técnico en GPS y mapas', 'entrenador deportivo'],
    reto: 'Das una vuelta completa a una cancha de 400 m y vuelves al punto de partida. ¿Qué distancia recorriste y cuál fue tu desplazamiento? (Respuesta: 400 m de distancia; desplazamiento cero.)',
    yAMi: '¿Qué camino haces cada día? Escribe la distancia que recorres y tu desplazamiento al final del día.',
  },
  {
    id: 'maquinas-simples',
    fuertes: [
      /maquina/,
      /palanca/,
      /polea/,
      /plano inclinado/,
      /polipasto/,
      /ventaja mecanica/,
      /rendimiento/,
    ],
    situacion:
      'La carretilla de la construcción, la barreta para mover piedras, la rampa para subir carga al camión y la polea del pozo son máquinas simples: dejan hacer con menos fuerza lo que costaría mucho más.',
    oficios: ['albañil y maestro de obra', 'cargador del mercado', 'mecánico', 'agricultor'],
    reto: 'Con una barreta de 1,5 m apoyada a 0,3 m de una piedra de 600 N, ¿cuánta fuerza hay que hacer en la punta? (Respuesta: 600 × 0,3 / 1,2 = 150 N.)',
    yAMi: '¿Qué herramienta de tu casa o tu chacra es una máquina simple? Explica cómo te ahorra fuerza.',
  },
  {
    id: 'equilibrio',
    fuertes: [/equilibrio/, /momento de una fuerza/, /torque/, /estatica/, /centro de gravedad/],
    situacion:
      'Una pila de ladrillos, un andamio y una persona cargando un bulto en la espalda se mantienen en pie si su centro de gravedad queda sobre la base. Los ingenieros calculan el equilibrio de puentes y torres.',
    oficios: [
      'albañil y maestro de obra',
      'ingeniero civil',
      'cargador del mercado',
      'equilibrista de circo',
    ],
    reto: '¿Por qué una persona que carga un bulto pesado en la espalda se inclina hacia adelante? (Respuesta: para que su centro de gravedad quede sobre los pies y no caerse.)',
    yAMi: 'Intenta pararte en un pie con los ojos cerrados. ¿Qué haces con el cuerpo para no caer? Explícalo con el centro de gravedad.',
  },
  {
    id: 'newton',
    fuertes: [
      /newton/,
      /inercia/,
      /accion y reaccion/,
      /causas generadoras/,
      /fuerza generadora/,
      /dinamica/,
    ],
    situacion:
      'Cuando la moto frena de golpe, el pasajero sigue hacia adelante (primera ley). Un carretón lleno cuesta más de empujar que uno vacío (segunda ley). Al remar, el agua empuja el bote (tercera ley).',
    oficios: [
      'mecánico',
      'chofer',
      'policía de tránsito',
      'ingeniero civil',
      'entrenador deportivo',
    ],
    reto: '¿Por qué el pasajero se va hacia adelante si nadie lo empuja? (Respuesta: por inercia: su cuerpo sigue moviéndose aunque la moto frene.)',
    yAMi: 'Cuenta una vez que sentiste la inercia en un viaje.',
  },
  {
    id: 'rozamiento',
    fuertes: [/rozamiento/, /friccion/],
    situacion:
      'Las llantas gastadas, la ruta con granizo o con aceite y las suelas lisas tienen menos rozamiento: por eso se patina. El rozamiento también desgasta los motores, y por eso se usa aceite.',
    oficios: [
      'mecánico automotriz',
      'gomero o vulcanizador',
      'diseñador de calzado',
      'policía de tránsito',
    ],
    reto: '¿Por qué los choferes del altiplano ponen cadenas o bajan la velocidad cuando hay nevada o granizo? (Respuesta: el hielo reduce el rozamiento y la llanta no agarra.)',
    yAMi: 'Nombra una situación donde el rozamiento te ayuda y otra donde te estorba.',
  },
  {
    id: 'energia-renovable',
    fuertes: [
      /renovable/,
      /alternativa/,
      /eolica/,
      /fotovoltaica/,
      /ahorro energetico/,
      /fuentes de energia/,
    ],
    situacion:
      'Bolivia produce electricidad con el viento en el parque eólico de Qollpana (Cochabamba) y con el sol en plantas solares de Oruro y Uyuni, además de las hidroeléctricas. Cada fuente tiene ventajas y límites.',
    oficios: [
      'técnico en energía solar',
      'ingeniero en energías renovables',
      'electricista',
      'técnico en mantenimiento eólico',
    ],
    reto: 'Un panel de 300 W recibe sol fuerte unas 5 horas al día. ¿Cuántos kWh produce en un día? (Respuesta: 0,3 × 5 = 1,5 kWh.)',
    yAMi: '¿Qué energía renovable podría usar tu comunidad (sol, viento, agua)? Explica por qué esa y no otra.',
  },
  {
    id: 'hooke',
    fuertes: [/hooke/, /elastic/],
    situacion:
      'Los resortes de un colchón, de la suspensión de un minibús y de una balanza de mercado se estiran en proporción a la fuerza: con eso funcionan las balanzas de gancho.',
    oficios: [
      'mecánico de suspensión',
      'fabricante de colchones',
      'técnico en metrología',
      'ingeniero mecánico',
    ],
    reto: 'Un resorte se estira 2 cm con un kilo colgado. ¿Cuánto se estira con 3 kilos, si no se pasa de su límite? (Respuesta: 6 cm.)',
    yAMi: '¿Qué cosa elástica usas cada día? ¿Qué le pasa si la estiras demasiado?',
  },
  {
    id: 'trabajo-energia',
    fuertes: [/trabajo/, /energia/, /potencia/],
    situacion:
      'Subir una arroba de papa al segundo piso cuesta energía; hacerlo rápido pide más potencia. La energía no se pierde: se transforma de la comida al músculo, del agua de una represa a la electricidad.',
    oficios: [
      'ingeniero mecánico',
      'técnico de una central hidroeléctrica',
      'entrenador deportivo',
      'nutricionista',
    ],
    reto: 'Subes un costal de 50 kg a 3 m de altura. ¿Cuánto trabajo haces contra la gravedad? (Respuesta: 50 × 9,8 × 3 = 1.470 J.)',
    yAMi: 'Escribe tres transformaciones de energía que pasan en tu casa en un día (por ejemplo, gas en calor).',
  },
  {
    id: 'fuerzas',
    fuertes: [/fuerza/, /cuerpo libre/, /masa y peso/, /\bpeso\b/],
    situacion:
      'Para que un techo, una repisa o un puente no se caigan, el ingeniero dibuja todas las fuerzas que actúan sobre ellos. En el mercado, la balanza mide masa; el peso es la fuerza con que la Tierra la jala.',
    oficios: [
      'ingeniero civil',
      'albañil y maestro de obra',
      'cargador del mercado',
      'fisioterapeuta',
    ],
    reto: 'Un costal de 50 kg, ¿pesa 50 kilos? ¿Qué mide la balanza y qué es el peso? (Respuesta: su masa es 50 kg; su peso es unos 490 N.)',
    yAMi: 'Dibuja las fuerzas que actúan sobre tu mochila cuando la llevas puesta.',
  },

  // ── Medición y matemática para la física ───────────────────────────────
  {
    id: 'matematica-fisica',
    fuertes: [/trigonometri/, /pitagoras/, /senos y cosenos/, /perimetros, areas/],
    situacion:
      'La física se escribe con matemática: con Pitágoras y la trigonometría se calculan fuerzas inclinadas, distancias que no se pueden medir y alturas de torres.',
    oficios: ['ingeniero', 'topógrafo', 'físico', 'técnico en construcción'],
    reto: 'Una escalera de 5 m se apoya en la pared con su pie a 3 m de ella. ¿A qué altura llega? (Respuesta: raíz de (25 - 9) = 4 m.)',
    yAMi: '¿Qué medida de tu casa calcularías con un triángulo rectángulo? Explica cómo.',
  },
  {
    id: 'medicion',
    fuertes: [
      /medicion/,
      /medida/,
      /unidades/,
      /magnitudes/,
      /notacion cientifica/,
      /cifras significativas/,
      /errores/,
      /precision/,
      /dimensional/,
      /prefijos/,
    ],
    situacion:
      'En el mercado se mide en libras, arrobas y kilos; en la farmacia, en miligramos; en la ferretería, en pulgadas. Medir bien y convertir unidades evita errores caros y peligrosos.',
    oficios: ['farmacéutico', 'técnico de laboratorio', 'carpintero', 'comerciante'],
    reto: 'Una arroba son 25 libras y una libra unos 0,46 kg. ¿Cuántos kilos tiene una arroba? (Respuesta: 25 × 0,46, unos 11,5 kg.)',
    yAMi: 'Anota tres medidas que se usan en tu casa o en el mercado con unidades que no son del Sistema Internacional. Conviértelas.',
  },
  {
    id: 'fisica-vida',
    fuertes: [
      /cambio climatico/,
      /la fisica en/,
      /la fisica y la/,
      /la fisica, el/,
      /fisica moderna/,
      /simuladores/,
    ],
    situacion:
      'La física está en el celular, en el minibús, en la cocina y en el clima. El retroceso de los glaciares como el Chacaltaya, que desapareció hacia 2009, muestra cómo el calentamiento cambia el agua de las ciudades.',
    oficios: ['ingeniero', 'meteorólogo', 'médico', 'técnico en energías renovables'],
    reto: 'Nombra cinco cosas que usaste hoy que no existirían sin la física. (Respuesta: cada estudiante arma su lista: luz, celular, transporte, cocina a gas, radio.)',
    yAMi: '¿Qué problema de tu comunidad (agua, calor, transporte, luz) podría ayudar a resolver alguien que sabe física?',
  },
]
