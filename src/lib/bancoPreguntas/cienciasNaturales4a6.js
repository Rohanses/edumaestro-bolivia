/**
 * Bancos de preguntas de Ciencias Naturales 4.°, 5.° y 6.° de Primaria, por tema.
 *
 * Mismas reglas que matematica4.js: cada tema se reconoce por las palabras del
 * contenido y las preguntas no llevan dibujos. Los temas siguen los contenidos
 * de los Planes y Programas de Primaria (RM 1040/2022) de cada año. Se pregunta
 * lo que el estudiante puede saber y explicar, no datos sueltos de memoria:
 * para qué sirve, qué pasa si, cómo se cuida.
 */

export const CIENCIAS_NATURALES_4 = [
  {
    id: 'locomotor',
    nombre: 'Sistema locomotor y cuidado en la actividad física',
    fuertes: [/locomotor/, /huesos/, /musculos/, /esqueleto/],
    preguntas: [
      {
        p: '¿Qué forman los huesos y los músculos juntos?',
        o: ['El sistema locomotor', 'El sistema digestivo', 'El sistema nervioso', 'La piel'],
        r: 'El sistema locomotor',
      },
      {
        p: 'La unión entre dos huesos se llama:',
        o: ['Músculo', 'Articulación', 'Tendón', 'Vena'],
        r: 'Articulación',
      },
      {
        p: 'El cráneo protege:',
        o: ['El corazón', 'El cerebro', 'Los pulmones', 'El estómago'],
        r: 'El cerebro',
      },
      {
        p: 'Antes de hacer ejercicio conviene:',
        o: ['Calentar', 'Comer mucho', 'Dormir', 'Tomar gaseosa'],
        r: 'Calentar',
      },
      {
        p: '¿Qué alimento ayuda a tener huesos fuertes?',
        o: ['Leche', 'Caramelos', 'Gaseosa', 'Papas fritas'],
        r: 'Leche',
      },
      {
        p: 'Los músculos sirven para:',
        o: ['Mover el cuerpo', 'Pensar', 'Respirar el aire', 'Ver'],
        r: 'Mover el cuerpo',
      },
    ],
  },
  {
    id: 'nervioso',
    nombre: 'Sistema nervioso y efectos del alcohol',
    fuertes: [/sistema nervioso/, /cerebro/, /neurona/],
    preguntas: [
      {
        p: '¿Qué órgano dirige todo el cuerpo?',
        o: ['El corazón', 'El cerebro', 'El hígado', 'El estómago'],
        r: 'El cerebro',
      },
      {
        p: 'La médula espinal está protegida por:',
        o: ['La columna vertebral', 'Las costillas', 'El cráneo', 'La pelvis'],
        r: 'La columna vertebral',
      },
      {
        p: 'Las células del sistema nervioso se llaman:',
        o: ['Neuronas', 'Glóbulos rojos', 'Hojas', 'Fibras'],
        r: 'Neuronas',
      },
      {
        p: 'El alcohol en el sistema nervioso:',
        o: [
          'Hace más lentos los reflejos',
          'Mejora la memoria',
          'Ayuda a estudiar',
          'No hace nada',
        ],
        r: 'Hace más lentos los reflejos',
      },
      {
        p: 'Retirar la mano rápido de algo caliente es un:',
        o: ['Reflejo', 'Sueño', 'Recuerdo', 'Juego'],
        r: 'Reflejo',
      },
      {
        p: 'Para cuidar el sistema nervioso hay que:',
        o: ['Dormir bien', 'Tomar alcohol', 'No descansar', 'Golpearse la cabeza'],
        r: 'Dormir bien',
      },
    ],
  },
  {
    id: 'nutricion',
    nombre: 'La nutrición: alimentos naturales y transgénicos',
    fuertes: [/nutricion/, /alimentos? (naturales|transgenicos)/, /transgenic/],
    preguntas: [
      {
        p: '¿Cuál es un alimento natural?',
        o: ['Una manzana', 'Una gaseosa', 'Un caramelo', 'Una salchicha'],
        r: 'Una manzana',
      },
      {
        p: 'Un alimento transgénico es aquel:',
        o: [
          'Al que le cambiaron sus genes',
          'Que se cosecha en casa',
          'Que no tiene agua',
          'Que es de otro país',
        ],
        r: 'Al que le cambiaron sus genes',
      },
      {
        p: 'Comer muchos alimentos con azúcar puede causar:',
        o: ['Caries y sobrepeso', 'Huesos fuertes', 'Mejor vista', 'Más altura'],
        r: 'Caries y sobrepeso',
      },
      {
        p: '¿Qué conviene tomar con la comida?',
        o: ['Agua', 'Gaseosa', 'Energizante', 'Café'],
        r: 'Agua',
      },
      {
        p: 'La quinua es un alimento:',
        o: ['Nutritivo de Bolivia', 'Sin vitaminas', 'Transgénico siempre', 'Dañino'],
        r: 'Nutritivo de Bolivia',
      },
      {
        p: 'Antes de comer debemos:',
        o: ['Lavarnos las manos', 'Correr', 'Dormir', 'Jugar en la tierra'],
        r: 'Lavarnos las manos',
      },
    ],
  },
  {
    id: 'salud-prevencion',
    nombre: 'Cuidado de la salud y prevención de enfermedades contagiosas',
    fuertes: [
      /enfermedades contagiosas/,
      /prevencion de enfermedades/,
      /cuidado de la salud/,
      /normas vinculadas/,
    ],
    no: [/saneamiento/],
    preguntas: [
      {
        p: '¿Cómo se evita contagiar un resfrío al toser?',
        o: ['Tosiendo en el codo', 'Tosiendo a los demás', 'Gritando', 'Sin taparse'],
        r: 'Tosiendo en el codo',
      },
      {
        p: 'Las vacunas sirven para:',
        o: ['Prevenir enfermedades', 'Crecer más', 'Tener sueño', 'Quitar el hambre'],
        r: 'Prevenir enfermedades',
      },
      {
        p: 'La mejor forma de lavarse las manos es:',
        o: ['Con agua y jabón', 'Sólo con agua', 'En la ropa', 'Con tierra'],
        r: 'Con agua y jabón',
      },
      {
        p: 'Una enfermedad contagiosa es la que:',
        o: ['Pasa de una persona a otra', 'Sólo da a los adultos', 'No se cura nunca', 'Se hereda'],
        r: 'Pasa de una persona a otra',
      },
      {
        p: 'El mosquito que transmite el dengue se cría en:',
        o: ['Agua estancada', 'La arena', 'El aire frío', 'Los libros'],
        r: 'Agua estancada',
      },
      {
        p: 'Si tengo fiebre y tos lo mejor es:',
        o: ['Avisar y ir al centro de salud', 'Ir a jugar', 'No decir nada', 'Compartir mi vaso'],
        r: 'Avisar y ir al centro de salud',
      },
    ],
  },
  {
    id: 'proteccion-violencia',
    nombre: 'Cuidado del cuerpo frente a la violencia: pedir y brindar ayuda',
    fuertes: [/violencia/, /pedir y brindar ayuda/, /proteccion del cuerpo/],
    preguntas: [
      {
        p: 'Si alguien toca tu cuerpo y te hace sentir mal, debes:',
        o: [
          'Contárselo a un adulto de confianza',
          'Guardar el secreto',
          'Sentir culpa',
          'Callarte',
        ],
        r: 'Contárselo a un adulto de confianza',
      },
      {
        p: 'Mi cuerpo es:',
        o: [
          'Mío y nadie lo debe tocar sin permiso',
          'De todos',
          'De quien me regala algo',
          'De los mayores',
        ],
        r: 'Mío y nadie lo debe tocar sin permiso',
      },
      {
        p: 'Un secreto que te hace sentir miedo:',
        o: ['Se debe contar', 'Se guarda para siempre', 'Es un juego', 'No importa'],
        r: 'Se debe contar',
      },
      {
        p: '¿Cuál es un adulto de confianza?',
        o: [
          'Tu maestra o tu mamá',
          'Un desconocido en internet',
          'Alguien que te amenaza',
          'Nadie',
        ],
        r: 'Tu maestra o tu mamá',
      },
      {
        p: 'Si ves que molestan a un compañero, puedes:',
        o: ['Avisar a un adulto', 'Reírte', 'Ayudar a molestar', 'Grabar y compartir'],
        r: 'Avisar a un adulto',
      },
      {
        p: 'En Bolivia, para denunciar violencia contra niños se puede acudir a:',
        o: ['La Defensoría de la Niñez', 'Una tienda', 'Una cancha', 'Un banco'],
        r: 'La Defensoría de la Niñez',
      },
    ],
  },
  {
    id: 'geosfera',
    nombre: 'La Tierra: geósfera, fenómenos internos y externos',
    fuertes: [/geosfera/, /la tierra:/, /capas de la tierra/, /volcan/, /sismo/],
    preguntas: [
      {
        p: 'La capa de la Tierra donde vivimos es la:',
        o: ['Corteza', 'Núcleo', 'Manto', 'Atmósfera'],
        r: 'Corteza',
      },
      {
        p: 'La parte más interna y caliente de la Tierra es el:',
        o: ['Núcleo', 'Manto', 'Corteza', 'Suelo'],
        r: 'Núcleo',
      },
      {
        p: 'Un sismo o terremoto es:',
        o: ['Un movimiento de la corteza', 'Una lluvia fuerte', 'Un viento frío', 'Una nube'],
        r: 'Un movimiento de la corteza',
      },
      { p: 'Por un volcán sale:', o: ['Lava', 'Nieve', 'Agua dulce', 'Arena de playa'], r: 'Lava' },
      {
        p: 'El viento y la lluvia que desgastan las rocas son fenómenos:',
        o: ['Externos', 'Internos', 'Del núcleo', 'Del manto'],
        r: 'Externos',
      },
      {
        p: 'La geósfera es la parte de la Tierra formada por:',
        o: ['Rocas y minerales', 'Aire', 'Agua de mar', 'Seres vivos'],
        r: 'Rocas y minerales',
      },
    ],
  },
  {
    id: 'cambio-climatico',
    nombre: 'Calentamiento global y cambio climático',
    fuertes: [/calentamiento global/, /cambio climatico/, /madre tierra/, /efecto invernadero/],
    no: [/bosque|biodiversidad/],
    preguntas: [
      {
        p: 'El calentamiento global es:',
        o: [
          'El aumento de la temperatura de la Tierra',
          'El invierno largo',
          'Una lluvia',
          'Un terremoto',
        ],
        r: 'El aumento de la temperatura de la Tierra',
      },
      {
        p: '¿Qué aumenta el calentamiento global?',
        o: ['Quemar bosques', 'Plantar árboles', 'Usar bicicleta', 'Reciclar'],
        r: 'Quemar bosques',
      },
      {
        p: '¿Qué ayuda a cuidar el clima?',
        o: ['Plantar árboles', 'Chaquear', 'Quemar basura', 'Dejar luces prendidas'],
        r: 'Plantar árboles',
      },
      {
        p: 'Por el calentamiento, los nevados como el Illimani:',
        o: ['Pierden hielo', 'Crecen', 'No cambian', 'Se vuelven volcanes'],
        r: 'Pierden hielo',
      },
      {
        p: 'El humo de los autos y fábricas:',
        o: ['Contamina el aire', 'Limpia el aire', 'Da oxígeno', 'Hace llover limpio'],
        r: 'Contamina el aire',
      },
      {
        p: 'Resiliencia al cambio climático es:',
        o: [
          'Prepararse y adaptarse a sus efectos',
          'No hacer nada',
          'Quemar más',
          'Gastar más agua',
        ],
        r: 'Prepararse y adaptarse a sus efectos',
      },
    ],
  },
  {
    id: 'agua-saneamiento',
    nombre: 'Agua segura y saneamiento básico',
    fuertes: [/agua segura/, /saneamiento/, /contenedores/, /residuos/],
    preguntas: [
      {
        p: 'El agua segura para tomar es la que:',
        o: ['Está hervida o tratada', 'Viene del charco', 'Tiene color', 'Huele raro'],
        r: 'Está hervida o tratada',
      },
      {
        p: '¿Qué pasa si tomamos agua sucia?',
        o: ['Nos enfermamos del estómago', 'Crecemos más', 'Nada', 'Tenemos más fuerza'],
        r: 'Nos enfermamos del estómago',
      },
      {
        p: 'La basura se debe:',
        o: ['Separar y poner en su contenedor', 'Tirar al río', 'Quemar', 'Dejar en la calle'],
        r: 'Separar y poner en su contenedor',
      },
      {
        p: 'Las cáscaras de fruta son residuos:',
        o: ['Orgánicos', 'De plástico', 'De vidrio', 'Peligrosos'],
        r: 'Orgánicos',
      },
      {
        p: 'El saneamiento básico incluye:',
        o: [
          'Agua potable, alcantarillado y recojo de basura',
          'Sólo jardines',
          'Sólo calles',
          'La luz eléctrica',
        ],
        r: 'Agua potable, alcantarillado y recojo de basura',
      },
      {
        p: 'Para ahorrar agua:',
        o: [
          'Cierro el grifo al cepillarme',
          'Dejo el grifo abierto',
          'Lavo el auto con manguera',
          'Juego con el agua',
        ],
        r: 'Cierro el grifo al cepillarme',
      },
    ],
  },
  {
    id: 'riesgos',
    nombre: 'Fenómenos naturales y antrópicos, mapa de amenazas',
    fuertes: [/fenomenos naturales/, /antropicos/, /mapa de amenazas/, /riesgos?/],
    preguntas: [
      {
        p: '¿Cuál es un fenómeno natural?',
        o: ['Una granizada', 'Un incendio por basura quemada', 'Una pelea', 'Un bloqueo'],
        r: 'Una granizada',
      },
      {
        p: 'Un fenómeno antrópico es el causado por:',
        o: ['Las personas', 'Los animales', 'El sol', 'La luna'],
        r: 'Las personas',
      },
      {
        p: 'Un mapa de amenazas muestra:',
        o: [
          'Los lugares de peligro de la comunidad',
          'Los cumpleaños',
          'Las tiendas',
          'Los ríos limpios',
        ],
        r: 'Los lugares de peligro de la comunidad',
      },
      {
        p: 'En época de lluvias, un peligro frecuente es:',
        o: ['La inundación', 'La sequía', 'La nevada en el Chaco', 'El eclipse'],
        r: 'La inundación',
      },
      {
        p: 'Un chaqueo descontrolado puede causar:',
        o: ['Un incendio forestal', 'Una inundación', 'Un sismo', 'Una helada'],
        r: 'Un incendio forestal',
      },
      {
        p: 'Ante una amenaza, la familia debe tener:',
        o: ['Un plan de emergencia', 'Más juguetes', 'Una fiesta', 'Nada'],
        r: 'Un plan de emergencia',
      },
    ],
  },
  {
    id: 'clasificacion-seres',
    nombre: 'Clasificación de plantas y animales',
    fuertes: [/clasificacion de (plantas|animales)/, /vertebrados/, /invertebrados/],
    preguntas: [
      {
        p: '¿Cuál animal es vertebrado?',
        o: ['La llama', 'La lombriz', 'El caracol', 'La araña'],
        r: 'La llama',
      },
      {
        p: 'Los animales que se alimentan sólo de plantas son:',
        o: ['Herbívoros', 'Carnívoros', 'Omnívoros', 'Insectos'],
        r: 'Herbívoros',
      },
      {
        p: '¿Cuál animal es un mamífero?',
        o: ['El jucumari', 'El cóndor', 'El sapo', 'La víbora'],
        r: 'El jucumari',
      },
      {
        p: 'Las aves tienen el cuerpo cubierto de:',
        o: ['Plumas', 'Pelos', 'Escamas', 'Caparazón'],
        r: 'Plumas',
      },
      {
        p: 'Una planta que da flores y frutos es:',
        o: ['El durazno', 'El helecho', 'El musgo', 'El hongo'],
        r: 'El durazno',
      },
      {
        p: 'Los animales invertebrados no tienen:',
        o: ['Columna vertebral', 'Boca', 'Patas', 'Ojos'],
        r: 'Columna vertebral',
      },
    ],
  },
  {
    id: 'bosques-ecosistemas',
    nombre: 'Bosques y adaptación de animales y plantas a los ecosistemas',
    fuertes: [/bosques?/, /ecosistema/, /adaptacion de (animales|plantas)/],
    preguntas: [
      {
        p: 'Los bosques son importantes porque:',
        o: ['Producen oxígeno', 'Calientan el planeta', 'Hacen ruido', 'No sirven'],
        r: 'Producen oxígeno',
      },
      {
        p: 'La llama vive bien en el altiplano porque:',
        o: ['Su lana la protege del frío', 'Le gusta el calor', 'Vive en el agua', 'Come carne'],
        r: 'Su lana la protege del frío',
      },
      {
        p: 'Un cactus vive en lugares secos porque:',
        o: [
          'Guarda agua en su tallo',
          'Necesita mucha lluvia',
          'Vive en el agua',
          'No necesita sol',
        ],
        r: 'Guarda agua en su tallo',
      },
      {
        p: 'Un ecosistema está formado por:',
        o: ['Seres vivos y su ambiente', 'Sólo rocas', 'Sólo animales', 'Sólo agua'],
        r: 'Seres vivos y su ambiente',
      },
      {
        p: 'El pez puede respirar en el agua gracias a sus:',
        o: ['Branquias', 'Pulmones', 'Alas', 'Patas'],
        r: 'Branquias',
      },
      {
        p: 'En Bolivia hay bosques amazónicos en:',
        o: ['Pando y Beni', 'Oruro', 'Potosí', 'El salar de Uyuni'],
        r: 'Pando y Beni',
      },
    ],
  },
  {
    id: 'estados-materia',
    nombre: 'Cambios de estado de la materia',
    fuertes: [
      /cambios? de estado/,
      /estados de la materia/,
      /fusion/,
      /evaporacion/,
      /condensacion/,
      /solidificacion/,
    ],
    preguntas: [
      {
        p: 'Cuando el hielo se derrite ocurre la:',
        o: ['Fusión', 'Solidificación', 'Condensación', 'Evaporación'],
        r: 'Fusión',
      },
      {
        p: 'Cuando el agua hierve y se vuelve vapor ocurre la:',
        o: ['Evaporación', 'Fusión', 'Solidificación', 'Congelación'],
        r: 'Evaporación',
      },
      {
        p: 'Cuando el agua se congela ocurre la:',
        o: ['Solidificación', 'Fusión', 'Evaporación', 'Condensación'],
        r: 'Solidificación',
      },
      {
        p: 'Las gotas en la tapa de una olla caliente se forman por:',
        o: ['Condensación', 'Fusión', 'Solidificación', 'Erosión'],
        r: 'Condensación',
      },
      {
        p: '¿En qué estado está el aire?',
        o: ['Gaseoso', 'Sólido', 'Líquido', 'Ninguno'],
        r: 'Gaseoso',
      },
      {
        p: 'Para que el hielo se derrita hay que:',
        o: ['Darle calor', 'Enfriarlo más', 'Taparlo', 'Moverlo'],
        r: 'Darle calor',
      },
    ],
  },
  {
    id: 'energia',
    nombre: 'Energía hidráulica, sonora y lumínica',
    fuertes: [/energia/],
    preguntas: [
      {
        p: 'La energía que viene del agua en movimiento es la:',
        o: ['Hidráulica', 'Sonora', 'Lumínica', 'Química'],
        r: 'Hidráulica',
      },
      {
        p: 'La energía del sonido se llama:',
        o: ['Sonora', 'Lumínica', 'Eólica', 'Térmica'],
        r: 'Sonora',
      },
      {
        p: 'La principal fuente de luz natural es:',
        o: ['El sol', 'La luna', 'Una vela', 'Un foco'],
        r: 'El sol',
      },
      {
        p: 'El sonido viaja más rápido por:',
        o: ['Los sólidos', 'El vacío', 'Nada', 'Sólo el aire'],
        r: 'Los sólidos',
      },
      {
        p: 'Una represa usa el agua para producir:',
        o: ['Electricidad', 'Comida', 'Ruido', 'Hielo'],
        r: 'Electricidad',
      },
      {
        p: 'La luz que choca en un espejo y vuelve se llama:',
        o: ['Reflexión', 'Sombra', 'Eco', 'Absorción'],
        r: 'Reflexión',
      },
    ],
  },
]

export const CIENCIAS_NATURALES_5 = [
  {
    id: 'pisos-ecologicos',
    nombre: 'Pisos ecológicos y cuencas de Bolivia',
    fuertes: [/pisos? ecologicos?/, /cuencas?/],
    preguntas: [
      {
        p: '¿Cuáles son los grandes pisos ecológicos de Bolivia?',
        o: ['Altiplano, valles y llanos', 'Mar, costa y sierra', 'Desierto y polo', 'Sólo selva'],
        r: 'Altiplano, valles y llanos',
      },
      {
        p: 'El clima del altiplano es:',
        o: ['Frío y seco', 'Caluroso y húmedo', 'Templado siempre', 'Lluvioso todo el año'],
        r: 'Frío y seco',
      },
      {
        p: 'Una cuenca es:',
        o: [
          'El territorio cuyas aguas van a un mismo río o lago',
          'Una montaña',
          'Un volcán',
          'Una ciudad',
        ],
        r: 'El territorio cuyas aguas van a un mismo río o lago',
      },
      {
        p: 'Un animal propio de los llanos es:',
        o: ['El jaguar', 'La vicuña', 'El flamenco andino', 'La chinchilla'],
        r: 'El jaguar',
      },
      {
        p: 'El lago Titicaca está en la cuenca:',
        o: ['Endorreica o del altiplano', 'Del Amazonas', 'Del Plata', 'Del Pacífico'],
        r: 'Endorreica o del altiplano',
      },
      {
        p: 'En los valles se cultiva mucho:',
        o: ['Maíz y frutas', 'Sólo quinua', 'Castaña', 'Nada'],
        r: 'Maíz y frutas',
      },
    ],
  },
  {
    id: 'erosion',
    nombre: 'Erosión del suelo',
    fuertes: [/erosion/, /suelo/],
    preguntas: [
      {
        p: 'La erosión es:',
        o: ['El desgaste del suelo', 'El crecimiento de plantas', 'Una lluvia', 'Una semilla'],
        r: 'El desgaste del suelo',
      },
      {
        p: '¿Qué protege el suelo de la erosión?',
        o: ['Las plantas y árboles', 'Quemar pastos', 'Talar', 'Dejarlo pelado'],
        r: 'Las plantas y árboles',
      },
      {
        p: 'Una causa de erosión por las personas es:',
        o: ['La tala de árboles', 'Plantar árboles', 'Hacer terrazas', 'Rotar cultivos'],
        r: 'La tala de árboles',
      },
      {
        p: 'Las terrazas de cultivo en las laderas sirven para:',
        o: [
          'Evitar que el agua arrastre el suelo',
          'Hacer canchas',
          'Guardar basura',
          'Secar el río',
        ],
        r: 'Evitar que el agua arrastre el suelo',
      },
      {
        p: 'Un agente natural de erosión es:',
        o: ['El viento', 'La sombra', 'La luna', 'El silencio'],
        r: 'El viento',
      },
      {
        p: 'Un suelo erosionado:',
        o: ['Produce menos alimentos', 'Produce más', 'Tiene más agua', 'Es más fértil'],
        r: 'Produce menos alimentos',
      },
    ],
  },
  {
    id: 'ciclo-agua',
    nombre: 'El ciclo del agua y su distribución en el planeta',
    fuertes: [/ciclo (integral )?del agua/, /agua dulce/, /agua en el planeta/],
    preguntas: [
      {
        p: 'El agua de ríos y mares sube al cielo por:',
        o: ['Evaporación', 'Congelación', 'Filtración', 'Fusión'],
        r: 'Evaporación',
      },
      {
        p: 'El vapor de agua forma las nubes por:',
        o: ['Condensación', 'Evaporación', 'Fusión', 'Erosión'],
        r: 'Condensación',
      },
      {
        p: 'Cuando el agua cae de las nubes se llama:',
        o: ['Precipitación', 'Evaporación', 'Infiltración', 'Condensación'],
        r: 'Precipitación',
      },
      {
        p: 'La mayor parte del agua del planeta es:',
        o: ['Salada', 'Dulce', 'De lluvia', 'De ríos'],
        r: 'Salada',
      },
      {
        p: 'El agua que entra en el suelo se llama:',
        o: ['Infiltración', 'Evaporación', 'Nube', 'Granizo'],
        r: 'Infiltración',
      },
      {
        p: '¿Qué hace funcionar el ciclo del agua?',
        o: ['El calor del sol', 'La luna', 'El viento solo', 'Los peces'],
        r: 'El calor del sol',
      },
    ],
  },
  {
    id: 'emergencias',
    nombre: 'Saneamiento, reducción de riesgos y normas en emergencias',
    fuertes: [/emergencias?/, /evacuacion/, /senaletica/, /saneamiento/, /reduccion de riesgos/],
    preguntas: [
      {
        p: 'Durante un sismo dentro del aula debes:',
        o: ['Protegerte bajo la mesa', 'Correr por las gradas', 'Usar el ascensor', 'Gritar'],
        r: 'Protegerte bajo la mesa',
      },
      {
        p: 'En un incendio con humo conviene:',
        o: [
          'Salir agachado',
          'Esconderse en el baño',
          'Abrir todas las ventanas',
          'Quedarse quieto',
        ],
        r: 'Salir agachado',
      },
      {
        p: 'La señal verde con una flecha y una persona corriendo indica:',
        o: ['Salida de emergencia', 'Peligro', 'Prohibido pasar', 'Baño'],
        r: 'Salida de emergencia',
      },
      {
        p: 'Antes de una inundación hay que:',
        o: ['Ir a un lugar alto', 'Bajar al río', 'Cruzar el agua', 'Dormir'],
        r: 'Ir a un lugar alto',
      },
      {
        p: 'En un simulacro de evacuación se debe:',
        o: ['No correr, no gritar, no empujar', 'Correr rápido', 'Volver por las cosas', 'Empujar'],
        r: 'No correr, no gritar, no empujar',
      },
      {
        p: 'El punto de encuentro es:',
        o: ['El lugar seguro donde nos reunimos', 'El aula', 'El baño', 'La calle'],
        r: 'El lugar seguro donde nos reunimos',
      },
    ],
  },
  {
    id: 'mezclas',
    nombre: 'Sustancias puras y mezclas',
    fuertes: [/mezclas?/, /sustancias puras/],
    preguntas: [
      {
        p: 'Agua con arena es una mezcla:',
        o: ['Heterogénea', 'Homogénea', 'Pura', 'Gaseosa'],
        r: 'Heterogénea',
      },
      {
        p: 'Agua con azúcar disuelta es una mezcla:',
        o: ['Homogénea', 'Heterogénea', 'Sólida', 'Imposible'],
        r: 'Homogénea',
      },
      {
        p: '¿Cuál es una sustancia pura?',
        o: ['El agua destilada', 'La ensalada', 'La tierra', 'El api'],
        r: 'El agua destilada',
      },
      {
        p: 'Para separar arena del agua se puede:',
        o: ['Filtrar', 'Evaporar el filtro', 'Imantar', 'Congelar'],
        r: 'Filtrar',
      },
      {
        p: 'Para separar clavos de la arena se usa:',
        o: ['Un imán', 'Un colador fino', 'Agua', 'Fuego'],
        r: 'Un imán',
      },
      {
        p: 'En una mezcla heterogénea:',
        o: [
          'Se ven sus partes',
          'No se ven sus partes',
          'Hay un solo componente',
          'Todo es líquido',
        ],
        r: 'Se ven sus partes',
      },
    ],
  },
  {
    id: 'energia',
    nombre: 'Energía radiante, magnética y mecánica',
    fuertes: [/energia/, /iman/, /magnet/],
    preguntas: [
      { p: 'Un imán atrae objetos de:', o: ['Hierro', 'Madera', 'Plástico', 'Papel'], r: 'Hierro' },
      {
        p: 'Los polos iguales de dos imanes:',
        o: ['Se rechazan', 'Se atraen', 'Se rompen', 'Se calientan'],
        r: 'Se rechazan',
      },
      {
        p: 'La brújula funciona gracias al:',
        o: ['Magnetismo de la Tierra', 'Calor', 'Sonido', 'Agua'],
        r: 'Magnetismo de la Tierra',
      },
      {
        p: 'Los rayos X se usan en los hospitales para:',
        o: ['Ver los huesos', 'Curar el resfrío', 'Calentar comida', 'Dar luz'],
        r: 'Ver los huesos',
      },
      {
        p: 'Una pelota que rueda tiene energía:',
        o: ['Mecánica', 'Química', 'Magnética', 'Nuclear'],
        r: 'Mecánica',
      },
      {
        p: 'La energía que llega del sol en forma de luz y calor es:',
        o: ['Radiante', 'Magnética', 'Sonora', 'Hidráulica'],
        r: 'Radiante',
      },
    ],
  },
  {
    id: 'respiratorio',
    nombre: 'Sistema respiratorio y contaminación del aire',
    fuertes: [/respiratorio/, /pulmones/, /cigarrillo/],
    preguntas: [
      {
        p: '¿Qué órganos llevan el oxígeno a la sangre?',
        o: ['Los pulmones', 'Los riñones', 'El estómago', 'El hígado'],
        r: 'Los pulmones',
      },
      {
        p: 'Al respirar tomamos oxígeno y botamos:',
        o: ['Dióxido de carbono', 'Agua salada', 'Comida', 'Sangre'],
        r: 'Dióxido de carbono',
      },
      {
        p: 'El aire entra al cuerpo por:',
        o: ['La nariz', 'Los oídos', 'Los ojos', 'La piel'],
        r: 'La nariz',
      },
      {
        p: 'El humo del cigarrillo:',
        o: ['Daña los pulmones', 'Limpia los pulmones', 'Da energía', 'No hace nada'],
        r: 'Daña los pulmones',
      },
      {
        p: 'El músculo que ayuda a respirar es el:',
        o: ['Diafragma', 'Bíceps', 'Corazón', 'Cuádriceps'],
        r: 'Diafragma',
      },
      {
        p: 'Para cuidar el sistema respiratorio conviene:',
        o: ['Hacer ejercicio al aire libre', 'Respirar humo', 'Quemar basura', 'Fumar'],
        r: 'Hacer ejercicio al aire libre',
      },
    ],
  },
  {
    id: 'circulatorio',
    nombre: 'Sistema circulatorio',
    fuertes: [/circulatorio/, /corazon/, /sangre/],
    preguntas: [
      {
        p: '¿Qué órgano bombea la sangre?',
        o: ['El corazón', 'El pulmón', 'El estómago', 'El cerebro'],
        r: 'El corazón',
      },
      {
        p: 'Los vasos que sacan la sangre del corazón son las:',
        o: ['Arterias', 'Venas', 'Neuronas', 'Costillas'],
        r: 'Arterias',
      },
      {
        p: 'La sangre lleva a todo el cuerpo:',
        o: ['Oxígeno y nutrientes', 'Sólo agua', 'Aire puro', 'Huesos'],
        r: 'Oxígeno y nutrientes',
      },
      {
        p: 'Los glóbulos blancos sirven para:',
        o: ['Defendernos de enfermedades', 'Dar color', 'Mover los huesos', 'Pensar'],
        r: 'Defendernos de enfermedades',
      },
      {
        p: 'Cuando corremos, el corazón:',
        o: ['Late más rápido', 'Se detiene', 'Late más lento', 'No cambia'],
        r: 'Late más rápido',
      },
      {
        p: 'Un hábito que cuida el corazón es:',
        o: ['Hacer ejercicio', 'Comer mucha grasa', 'No moverse', 'Fumar'],
        r: 'Hacer ejercicio',
      },
    ],
  },
  {
    id: 'digestivo',
    nombre: 'Sistema digestivo y trastornos alimenticios',
    fuertes: [/digestivo/, /digestion/, /trastornos alimenticios/],
    preguntas: [
      {
        p: 'La digestión empieza en:',
        o: ['La boca', 'El estómago', 'El intestino', 'El hígado'],
        r: 'La boca',
      },
      {
        p: 'Los nutrientes pasan a la sangre en el:',
        o: ['Intestino delgado', 'Esófago', 'Estómago', 'Diente'],
        r: 'Intestino delgado',
      },
      {
        p: 'El tubo que lleva la comida de la boca al estómago es el:',
        o: ['Esófago', 'Intestino grueso', 'Tráquea', 'Riñón'],
        r: 'Esófago',
      },
      {
        p: 'Masticar bien la comida ayuda a:',
        o: ['Digerir mejor', 'Tener sueño', 'Crecer más rápido', 'Nada'],
        r: 'Digerir mejor',
      },
      {
        p: 'Dejar de comer por miedo a engordar puede ser un:',
        o: ['Trastorno alimenticio', 'Buen hábito', 'Deporte', 'Juego'],
        r: 'Trastorno alimenticio',
      },
      {
        p: 'El agua de los restos de la comida se absorbe sobre todo en el:',
        o: ['Intestino grueso', 'Esófago', 'Diente', 'Pulmón'],
        r: 'Intestino grueso',
      },
    ],
  },
  {
    id: 'alimentos',
    nombre: 'Clasificación de los alimentos y dieta equilibrada',
    fuertes: [
      /clasificacion de los alimentos/,
      /energeticos/,
      /reguladores/,
      /formadores/,
      /dieta equilibrada/,
    ],
    preguntas: [
      {
        p: 'Los alimentos que nos dan energía, como el pan y la papa, son:',
        o: ['Energéticos', 'Reguladores', 'Formadores', 'Bebidas'],
        r: 'Energéticos',
      },
      {
        p: 'Las frutas y verduras son alimentos:',
        o: ['Reguladores', 'Energéticos', 'Formadores', 'Grasas'],
        r: 'Reguladores',
      },
      {
        p: 'La carne, el huevo y la leche son alimentos:',
        o: ['Formadores', 'Reguladores', 'Dulces', 'Energéticos'],
        r: 'Formadores',
      },
      {
        p: 'Una dieta equilibrada tiene:',
        o: ['De todos los grupos en su medida', 'Sólo carne', 'Sólo dulces', 'Sólo fruta'],
        r: 'De todos los grupos en su medida',
      },
      {
        p: 'Los alimentos formadores ayudan a:',
        o: ['Crecer y reparar el cuerpo', 'Dormir', 'Ver mejor siempre', 'Tener frío'],
        r: 'Crecer y reparar el cuerpo',
      },
      {
        p: 'Un buen desayuno escolar es:',
        o: ['Api con pan y fruta', 'Gaseosa y galleta', 'Nada', 'Sólo café'],
        r: 'Api con pan y fruta',
      },
    ],
  },
  {
    id: 'fotosintesis',
    nombre: 'La fotosíntesis',
    fuertes: [/fotosintesis/],
    preguntas: [
      {
        p: 'En la fotosíntesis las plantas fabrican su:',
        o: ['Alimento', 'Raíz', 'Semilla', 'Tierra'],
        r: 'Alimento',
      },
      {
        p: 'Para la fotosíntesis la planta necesita luz, agua y:',
        o: ['Dióxido de carbono', 'Sal', 'Azúcar', 'Leche'],
        r: 'Dióxido de carbono',
      },
      {
        p: 'En la fotosíntesis las plantas liberan:',
        o: ['Oxígeno', 'Humo', 'Dióxido de carbono', 'Agua salada'],
        r: 'Oxígeno',
      },
      {
        p: 'La fotosíntesis ocurre sobre todo en las:',
        o: ['Hojas', 'Raíces', 'Flores', 'Semillas'],
        r: 'Hojas',
      },
      {
        p: 'El pigmento verde de las hojas es la:',
        o: ['Clorofila', 'Savia', 'Hemoglobina', 'Corteza'],
        r: 'Clorofila',
      },
      {
        p: 'Una planta dentro de un armario oscuro:',
        o: ['No puede hacer fotosíntesis', 'Crece más', 'Da más fruto', 'Se vuelve más verde'],
        r: 'No puede hacer fotosíntesis',
      },
    ],
  },
  {
    id: 'biodiversidad',
    nombre: 'Biodiversidad y especies en extinción',
    fuertes: [/biodiversidad/, /extincion/, /el bosque esta en equilibrio/],
    no: [/erosion/],
    preguntas: [
      {
        p: 'La biodiversidad es:',
        o: ['La variedad de seres vivos', 'Un solo animal', 'Las rocas', 'El clima'],
        r: 'La variedad de seres vivos',
      },
      {
        p: 'Un animal boliviano en peligro de extinción es:',
        o: ['El jucumari (oso andino)', 'La gallina', 'El perro', 'La vaca'],
        r: 'El jucumari (oso andino)',
      },
      {
        p: 'Una causa de extinción es:',
        o: [
          'La destrucción de su hábitat',
          'Plantar árboles',
          'Los parques nacionales',
          'Cuidar los ríos',
        ],
        r: 'La destrucción de su hábitat',
      },
      {
        p: 'Los parques nacionales sirven para:',
        o: ['Proteger plantas y animales', 'Construir fábricas', 'Cazar', 'Talar'],
        r: 'Proteger plantas y animales',
      },
      {
        p: 'Comprar animales silvestres como mascota:',
        o: ['Daña la biodiversidad', 'Los ayuda', 'Es legal siempre', 'No importa'],
        r: 'Daña la biodiversidad',
      },
      {
        p: 'El parque Madidi está en:',
        o: ['La Paz', 'Oruro', 'Tarija', 'Chuquisaca'],
        r: 'La Paz',
      },
    ],
  },
  {
    id: 'sol-luna-tierra',
    nombre: 'El sol, la luna y la Tierra',
    fuertes: [
      /el sol, la luna/,
      /movimientos? de (rotacion|traslacion)/,
      /fases de la luna/,
      /eclipse/,
    ],
    preguntas: [
      {
        p: 'El día y la noche se deben a la:',
        o: ['Rotación de la Tierra', 'Traslación', 'Luna', 'Lluvia'],
        r: 'Rotación de la Tierra',
      },
      {
        p: 'La Tierra da una vuelta al sol en:',
        o: ['Un año', 'Un día', 'Un mes', 'Una semana'],
        r: 'Un año',
      },
      { p: 'La luna es un:', o: ['Satélite', 'Planeta', 'Estrella', 'Cometa'], r: 'Satélite' },
      {
        p: 'La luna brilla porque:',
        o: ['Refleja la luz del sol', 'Tiene fuego', 'Tiene focos', 'Es una estrella'],
        r: 'Refleja la luz del sol',
      },
      { p: 'El sol es una:', o: ['Estrella', 'Luna', 'Planeta', 'Nube'], r: 'Estrella' },
      {
        p: 'Las mareas del mar se deben sobre todo a:',
        o: ['La luna', 'Los peces', 'El viento', 'Los barcos'],
        r: 'La luna',
      },
    ],
  },
]

export const CIENCIAS_NATURALES_6 = [
  {
    id: 'pubertad',
    nombre: 'La pubertad y el sistema glandular',
    fuertes: [/pubertad/, /glandular/, /hormonas/, /sexualidad/],
    preguntas: [
      {
        p: 'La pubertad es la etapa en que:',
        o: [
          'El cuerpo cambia de niño a adolescente',
          'Se deja de crecer',
          'Se nace',
          'Se envejece',
        ],
        r: 'El cuerpo cambia de niño a adolescente',
      },
      {
        p: 'Los cambios de la pubertad los producen las:',
        o: ['Hormonas', 'Vacunas', 'Vitaminas', 'Neuronas'],
        r: 'Hormonas',
      },
      {
        p: 'Las hormonas se producen en las:',
        o: ['Glándulas', 'Uñas', 'Venas', 'Huesos'],
        r: 'Glándulas',
      },
      {
        p: 'Ante las dudas sobre los cambios del cuerpo conviene:',
        o: [
          'Preguntar a un adulto de confianza o al centro de salud',
          'Callar',
          'Creer todo lo de internet',
          'Burlarse',
        ],
        r: 'Preguntar a un adulto de confianza o al centro de salud',
      },
      {
        p: 'Los cambios de la pubertad:',
        o: [
          'Son normales y llegan en tiempos distintos',
          'Son iguales para todos el mismo día',
          'Son una enfermedad',
          'Se pueden evitar',
        ],
        r: 'Son normales y llegan en tiempos distintos',
      },
      {
        p: 'La glándula que regula el crecimiento está en:',
        o: ['La cabeza (hipófisis)', 'El pie', 'La mano', 'El estómago'],
        r: 'La cabeza (hipófisis)',
      },
    ],
  },
  {
    id: 'niveles-organizacion',
    nombre: 'Niveles de organización: célula, tejido, órgano y sistema',
    fuertes: [/niveles de organizacion/, /celula/, /tejido/],
    preguntas: [
      {
        p: 'La unidad más pequeña de los seres vivos es la:',
        o: ['Célula', 'Molécula de agua', 'Piedra', 'Hoja'],
        r: 'Célula',
      },
      {
        p: 'Un grupo de células iguales que trabajan juntas forma un:',
        o: ['Tejido', 'Sistema', 'Órgano', 'Cuerpo'],
        r: 'Tejido',
      },
      { p: 'El corazón es un:', o: ['Órgano', 'Tejido', 'Sistema', 'Célula'], r: 'Órgano' },
      {
        p: 'El orden correcto es:',
        o: [
          'Célula, tejido, órgano, sistema',
          'Sistema, célula, tejido, órgano',
          'Órgano, célula, sistema, tejido',
          'Tejido, sistema, célula, órgano',
        ],
        r: 'Célula, tejido, órgano, sistema',
      },
      {
        p: 'Para ver una célula se usa el:',
        o: ['Microscopio', 'Telescopio', 'Termómetro', 'Espejo'],
        r: 'Microscopio',
      },
      {
        p: 'La parte de la célula que guarda la información es el:',
        o: ['Núcleo', 'Borde', 'Agua', 'Color'],
        r: 'Núcleo',
      },
    ],
  },
  {
    id: 'microorganismos',
    nombre: 'Microorganismos, virus y drogas: efectos en la salud',
    fuertes: [/microorganismos/, /virus/, /bacterias/, /drogas/],
    preguntas: [
      {
        p: 'Los microorganismos se pueden ver con:',
        o: ['Un microscopio', 'Los ojos solos', 'Lentes de sol', 'Una lupa de juguete'],
        r: 'Un microscopio',
      },
      {
        p: 'Un microorganismo útil es la levadura, que sirve para:',
        o: ['Hacer pan', 'Enfermar', 'Hacer plástico', 'Ver de noche'],
        r: 'Hacer pan',
      },
      {
        p: 'Los antibióticos sirven contra:',
        o: ['Bacterias', 'Virus', 'Golpes', 'El frío'],
        r: 'Bacterias',
      },
      { p: 'La gripe es causada por un:', o: ['Virus', 'Hongo', 'Golpe', 'Alimento'], r: 'Virus' },
      {
        p: 'Las drogas:',
        o: ['Dañan el cerebro y la salud', 'Ayudan a estudiar', 'Dan fuerza sana', 'Son medicinas'],
        r: 'Dañan el cerebro y la salud',
      },
      {
        p: 'Si alguien te ofrece drogas, lo mejor es:',
        o: ['Decir no y avisar a un adulto', 'Probar un poco', 'Guardar el secreto', 'Venderlas'],
        r: 'Decir no y avisar a un adulto',
      },
    ],
  },
  {
    id: 'nutrientes',
    nombre: 'Nutrición: proteínas, carbohidratos, grasas, vitaminas y minerales',
    fuertes: [/proteinas/, /carbohidratos/, /vitaminas/, /nutricion/],
    preguntas: [
      {
        p: 'Las proteínas ayudan a:',
        o: ['Formar músculos', 'Dar sólo sabor', 'Ver de noche', 'Nada'],
        r: 'Formar músculos',
      },
      {
        p: 'Un alimento rico en carbohidratos es:',
        o: ['El arroz', 'El huevo', 'La lechuga', 'El agua'],
        r: 'El arroz',
      },
      {
        p: 'Un alimento rico en proteínas es:',
        o: ['El charque', 'El azúcar', 'El aceite', 'El té'],
        r: 'El charque',
      },
      {
        p: 'La vitamina C está en:',
        o: ['La naranja', 'El pan', 'El aceite', 'La sal'],
        r: 'La naranja',
      },
      {
        p: 'El hierro, que evita la anemia, está en:',
        o: ['La carne y las lentejas', 'Las golosinas', 'La gaseosa', 'El agua'],
        r: 'La carne y las lentejas',
      },
      {
        p: 'Comer muchas grasas puede causar:',
        o: ['Obesidad', 'Huesos más fuertes', 'Mejor vista', 'Más memoria'],
        r: 'Obesidad',
      },
    ],
  },
  {
    id: 'agua-residuos',
    nombre: 'Cuencas, sistemas de agua y gestión de residuos',
    fuertes: [/cuenca/, /sistemas de agua/, /residuos/, /reciclaje/],
    preguntas: [
      {
        p: 'Un sistema alternativo para tener agua es:',
        o: ['La cosecha de agua de lluvia', 'Botar agua', 'Quemar basura', 'Talar árboles'],
        r: 'La cosecha de agua de lluvia',
      },
      {
        p: 'Los residuos orgánicos se pueden convertir en:',
        o: ['Abono (compost)', 'Plástico', 'Vidrio', 'Metal'],
        r: 'Abono (compost)',
      },
      {
        p: 'Una botella de plástico es un residuo:',
        o: ['Inorgánico', 'Orgánico', 'Comestible', 'Natural'],
        r: 'Inorgánico',
      },
      {
        p: 'Las «3R» son:',
        o: [
          'Reducir, reutilizar y reciclar',
          'Romper, regalar y reír',
          'Recoger, rodar y ruido',
          'Ninguna',
        ],
        r: 'Reducir, reutilizar y reciclar',
      },
      {
        p: 'Los bosques de la cuenca alta ayudan a:',
        o: [
          'Que el agua se infiltre y haya vertientes',
          'Que haya más sequía',
          'Contaminar ríos',
          'Nada',
        ],
        r: 'Que el agua se infiltre y haya vertientes',
      },
      {
        p: 'Las pilas usadas deben:',
        o: [
          'Ir a un punto de recolección especial',
          'Tirarse al río',
          'Quemarse',
          'Enterrarse en el huerto',
        ],
        r: 'Ir a un punto de recolección especial',
      },
    ],
  },
  {
    id: 'desastres',
    nombre: 'Amenaza, vulnerabilidad, riesgo y desastre',
    fuertes: [/desastres?/, /vulnerabilidad/, /amenaza/, /plan de emergencia/],
    preguntas: [
      {
        p: 'Una amenaza es:',
        o: ['Un fenómeno que puede causar daño', 'Un daño ya ocurrido', 'Una medicina', 'Un plan'],
        r: 'Un fenómeno que puede causar daño',
      },
      {
        p: 'Una casa de adobe junto al río es más:',
        o: ['Vulnerable', 'Segura', 'Fuerte', 'Lejana'],
        r: 'Vulnerable',
      },
      {
        p: 'Riesgo es la posibilidad de daño cuando se juntan:',
        o: ['Amenaza y vulnerabilidad', 'Sol y luna', 'Agua y jabón', 'Lluvia y frío'],
        r: 'Amenaza y vulnerabilidad',
      },
      {
        p: '«Los desastres no son naturales» quiere decir que:',
        o: [
          'Dependen también de cómo nos preparamos',
          'No hay lluvias',
          'Nunca pasan',
          'Los causa la luna',
        ],
        r: 'Dependen también de cómo nos preparamos',
      },
      {
        p: 'Un plan de emergencia familiar incluye:',
        o: ['Ruta de salida y punto de encuentro', 'Menú de la semana', 'Lista de juegos', 'Nada'],
        r: 'Ruta de salida y punto de encuentro',
      },
      {
        p: 'Para reducir el riesgo de mazamorra conviene:',
        o: [
          'No construir en laderas inestables',
          'Botar basura en las quebradas',
          'Talar el cerro',
          'Construir junto al río',
        ],
        r: 'No construir en laderas inestables',
      },
    ],
  },
  {
    id: 'tabla-periodica',
    nombre: 'Elementos de la materia: tabla periódica',
    fuertes: [/tabla periodica/, /elementos (de la materia|quimicos)/],
    preguntas: [
      { p: 'El símbolo químico del oxígeno es:', o: ['O', 'Ox', 'Og', 'H'], r: 'O' },
      { p: 'El símbolo químico del hierro es:', o: ['Fe', 'H', 'Hi', 'F'], r: 'Fe' },
      {
        p: 'El agua está formada por:',
        o: ['Hidrógeno y oxígeno', 'Hierro y oro', 'Carbono y sal', 'Plata y estaño'],
        r: 'Hidrógeno y oxígeno',
      },
      {
        p: 'El estaño, que se extrae mucho en Bolivia, tiene el símbolo:',
        o: ['Sn', 'Es', 'St', 'Ta'],
        r: 'Sn',
      },
      {
        p: 'En la tabla periódica están ordenados los:',
        o: ['Elementos químicos', 'Animales', 'Planetas', 'Alimentos'],
        r: 'Elementos químicos',
      },
      {
        p: 'El litio del salar de Uyuni se usa para fabricar:',
        o: ['Baterías', 'Pan', 'Ropa de lana', 'Papel'],
        r: 'Baterías',
      },
    ],
  },
  {
    id: 'energia',
    nombre: 'Energía eléctrica, química y nuclear',
    fuertes: [/energia/, /electricidad/, /circuito/],
    preguntas: [
      {
        p: 'Un circuito eléctrico simple necesita pila, cables y:',
        o: ['Un foco o aparato', 'Agua', 'Un imán solo', 'Papel'],
        r: 'Un foco o aparato',
      },
      {
        p: 'Un material que deja pasar la electricidad es:',
        o: ['El cobre', 'La madera', 'El plástico', 'El vidrio'],
        r: 'El cobre',
      },
      {
        p: 'La energía guardada en los alimentos y las pilas es:',
        o: ['Química', 'Nuclear', 'Sonora', 'Eólica'],
        r: 'Química',
      },
      {
        p: 'No se deben tocar enchufes con las manos mojadas porque:',
        o: ['El agua conduce la electricidad', 'Se oxidan', 'Se ensucian', 'No pasa nada'],
        r: 'El agua conduce la electricidad',
      },
      {
        p: 'La energía nuclear se obtiene del:',
        o: ['Núcleo de los átomos', 'Viento', 'Sol directamente', 'Agua de río'],
        r: 'Núcleo de los átomos',
      },
      {
        p: 'Para ahorrar electricidad:',
        o: [
          'Apago las luces que no uso',
          'Dejo la tele prendida',
          'Abro el refrigerador seguido',
          'Cargo el celular toda la noche',
        ],
        r: 'Apago las luces que no uso',
      },
    ],
  },
  {
    id: 'plantas-suelo',
    nombre: 'Reproducción de plantas y cobertura vegetal del suelo',
    fuertes: [/reproduccion de plantas/, /semillas/, /cobertura vegetal/, /agricultura organica/],
    preguntas: [
      {
        p: 'La parte de la planta que se convierte en fruto es la:',
        o: ['Flor', 'Raíz', 'Hoja', 'Tallo'],
        r: 'Flor',
      },
      {
        p: 'Las abejas ayudan a las plantas con la:',
        o: ['Polinización', 'Fotosíntesis', 'Erosión', 'Respiración'],
        r: 'Polinización',
      },
      {
        p: 'La papa se reproduce sobre todo por:',
        o: ['El tubérculo', 'La flor', 'La hoja', 'El polen'],
        r: 'El tubérculo',
      },
      {
        p: 'La agricultura orgánica no usa:',
        o: ['Químicos tóxicos', 'Abono', 'Agua', 'Semillas'],
        r: 'Químicos tóxicos',
      },
      {
        p: 'La cobertura vegetal protege el suelo de:',
        o: ['La erosión', 'La lluvia buena', 'Las semillas', 'Los nutrientes'],
        r: 'La erosión',
      },
      {
        p: 'Una semilla necesita para germinar:',
        o: ['Agua, aire y temperatura adecuada', 'Sólo oscuridad', 'Sal', 'Plástico'],
        r: 'Agua, aire y temperatura adecuada',
      },
    ],
  },
  {
    id: 'cadena-trofica',
    nombre: 'Cadena trófica y biodiversidad',
    fuertes: [/cadena trofica/, /cadena alimenticia/, /biodiversidad/, /abya yala/],
    preguntas: [
      {
        p: 'En una cadena trófica, las plantas son:',
        o: ['Productores', 'Consumidores', 'Descomponedores', 'Carnívoros'],
        r: 'Productores',
      },
      {
        p: 'Los hongos y bacterias que deshacen restos son:',
        o: ['Descomponedores', 'Productores', 'Herbívoros', 'Carnívoros'],
        r: 'Descomponedores',
      },
      {
        p: 'En «pasto, vizcacha, zorro», el zorro es:',
        o: ['Consumidor secundario', 'Productor', 'Descomponedor', 'Consumidor primario'],
        r: 'Consumidor secundario',
      },
      {
        p: 'Si desaparecen los productores, la cadena:',
        o: ['Se rompe', 'Crece', 'No cambia', 'Mejora'],
        r: 'Se rompe',
      },
      {
        p: 'Un consumidor primario come:',
        o: ['Plantas', 'Carne', 'Piedras', 'Hongos sólo'],
        r: 'Plantas',
      },
      {
        p: 'La energía en la cadena trófica empieza en:',
        o: ['El sol', 'El zorro', 'La tierra', 'La lluvia'],
        r: 'El sol',
      },
    ],
  },
  {
    id: 'atmosfera',
    nombre: 'La atmósfera: composición, capas y fenómenos',
    fuertes: [/atmosfera/, /capa de ozono/],
    preguntas: [
      {
        p: 'El gas que más abunda en el aire es el:',
        o: ['Nitrógeno', 'Oxígeno', 'Dióxido de carbono', 'Hidrógeno'],
        r: 'Nitrógeno',
      },
      {
        p: 'La capa de ozono nos protege de:',
        o: ['Los rayos ultravioleta del sol', 'La lluvia', 'El viento', 'El frío'],
        r: 'Los rayos ultravioleta del sol',
      },
      {
        p: 'La capa de la atmósfera donde ocurren las lluvias es la:',
        o: ['Tropósfera', 'Estratósfera', 'Exósfera', 'Termósfera'],
        r: 'Tropósfera',
      },
      {
        p: 'El rayo y el trueno son fenómenos:',
        o: ['Atmosféricos', 'Del suelo', 'Del mar', 'De la luna'],
        r: 'Atmosféricos',
      },
      {
        p: 'En el altiplano conviene usar bloqueador porque:',
        o: [
          'Los rayos del sol son muy fuertes',
          'Hace calor siempre',
          'No hay aire',
          'Llueve mucho',
        ],
        r: 'Los rayos del sol son muy fuertes',
      },
      {
        p: 'La atmósfera es:',
        o: ['La capa de aire que rodea la Tierra', 'El agua del mar', 'Las rocas', 'El núcleo'],
        r: 'La capa de aire que rodea la Tierra',
      },
    ],
  },
  {
    id: 'sistema-solar',
    nombre: 'El sistema solar',
    fuertes: [/sistema solar/, /planetas/],
    preguntas: [
      { p: '¿Cuántos planetas tiene el sistema solar?', o: ['7', '8', '9', '10'], r: '8' },
      {
        p: 'El planeta más cercano al sol es:',
        o: ['Mercurio', 'Venus', 'Tierra', 'Marte'],
        r: 'Mercurio',
      },
      {
        p: 'El planeta más grande es:',
        o: ['Júpiter', 'Saturno', 'Tierra', 'Neptuno'],
        r: 'Júpiter',
      },
      {
        p: 'El planeta conocido como «el planeta rojo» es:',
        o: ['Marte', 'Venus', 'Júpiter', 'Urano'],
        r: 'Marte',
      },
      {
        p: 'El centro del sistema solar es:',
        o: ['El sol', 'La Tierra', 'La luna', 'Júpiter'],
        r: 'El sol',
      },
      {
        p: 'El planeta famoso por sus anillos es:',
        o: ['Saturno', 'Marte', 'Mercurio', 'Tierra'],
        r: 'Saturno',
      },
    ],
  },
]
