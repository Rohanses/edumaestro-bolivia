/**
 * Juegos de HABLAR y ESCRIBIR de 4.° a 6.° de Primaria (cartilla, 19-12-2026).
 * Mismos moldes y misma regla que vozYLetras.js: el niño se graba o arma el
 * texto, y la mamá o el papá dice cómo le fue (Art. 52, cerrarCasa).
 * Cada grado tiene sus propios ids: un juego que el plan repite en dos grados
 * («el mismo de 4.°») va dos veces, cada uno con el aprendizaje de su grado.
 */

const escenaGrabada = (grado) => ({
  id: `escena-grabada-${grado}`,
  grado,
  aprendizaje: `cyl-${grado}-eo-f0`,
  nombre: 'Mi escena grabada',
  emoji: '🎭',
  molde: 'grabar',
  consigna: 'Elige un personaje y di su parte con voz y gestos. Graba tu escena.',
  historias: [
    {
      titulo: 'El zorro y el cóndor',
      guia: [
        ['🦊', 'Zorro: «Cóndor, llévame a la fiesta del cielo, por favor».'],
        ['🦅', 'Cóndor: «Te llevo, pero no te portes mal allá arriba».'],
        ['🎉', 'Zorro (contento): «¡Prometo comportarme!».'],
        ['😠', 'Cóndor (enojado): «¡Mentiste! Ahora bajas solo».'],
      ],
    },
    {
      titulo: 'La vendedora y el cliente',
      guia: [
        ['🧑‍🌾', 'Vendedora: «¡Caserito, lleve su papa fresca!».'],
        ['🧑', 'Cliente: «¿A cuánto la arroba, caserita?».'],
        ['🧑‍🌾', 'Vendedora: «A cincuenta, y le doy su yapita».'],
        ['😊', 'Cliente: «Entonces deme una arroba, gracias».'],
      ],
    },
    {
      titulo: 'El reclamo en el curso',
      guia: [
        ['🙋', 'Sara: «Alguien rompió mi cartulina del afiche».'],
        ['😟', 'Inti: «Fui yo, sin querer. Lo siento».'],
        ['🤝', 'Sara: «Gracias por decirlo. ¿Me ayudas a hacer otra?».'],
        ['😊', 'Inti: «Claro, después del recreo la hacemos».'],
      ],
    },
  ],
  escuchar: [
    'Cambió la voz según el personaje (contento, enojado, triste).',
    'Usó gestos o movimientos mientras hablaba.',
    'Se le entendió cada palabra.',
  ],
})

const ordenaParrafos = (grado) => ({
  id: `ordena-parrafos-${grado}`,
  grado,
  aprendizaje: `cyl-${grado}-pt-f0`,
  nombre: 'Ordena los párrafos',
  emoji: '📑',
  molde: 'ordenar',
  consigna: 'Arma el relato: toca el inicio, después el desarrollo y al final el cierre.',
  textos: [
    {
      titulo: 'La paraba de Rurrenabaque',
      partes: [
        ['Inicio', 'En Rurrenabaque, una paraba roja vivía en lo alto de un árbol junto al río.'],
        [
          'Desarrollo',
          'Un día llegó un incendio y la paraba tuvo que volar lejos con sus pichones.',
        ],
        [
          'Desarrollo',
          'Los bomberos voluntarios y la comunidad apagaron el fuego durante tres días.',
        ],
        [
          'Cierre',
          'Cuando volvió la lluvia, la paraba regresó a un árbol nuevo que plantaron los niños.',
        ],
      ],
    },
    {
      titulo: 'El campeonato del barrio',
      partes: [
        ['Inicio', 'Los niños del barrio Villa Fátima querían jugar el campeonato de fútbol.'],
        [
          'Desarrollo',
          'No tenían pelota, así que juntaron monedas vendiendo gelatinas en la feria.',
        ],
        ['Desarrollo', 'Con lo que ganaron compraron una pelota y entrenaron todas las tardes.'],
        ['Cierre', 'No ganaron la copa, pero aprendieron a trabajar juntos y siguen jugando.'],
      ],
    },
    {
      titulo: 'La abuela tejedora',
      partes: [
        ['Inicio', 'La abuela de Wara tejía aguayos en Tarabuco desde que era niña.'],
        ['Desarrollo', 'Un verano, Wara le pidió que le enseñara a tejer su primer chumpi.'],
        [
          'Desarrollo',
          'Se equivocó muchas veces, pero la abuela le explicó cada figura con paciencia.',
        ],
        ['Cierre', 'Al final del verano, Wara regaló su chumpi a su mamá en su cumpleaños.'],
      ],
    },
  ],
  escribir: 'Ahora escribe en tu cuaderno un relato de tres párrafos: inicio, desarrollo y cierre.',
  escuchar: [
    'Su relato tiene inicio, desarrollo y cierre, cada uno en su párrafo.',
    'Usó palabras de orden como «un día», «después» o «al final».',
    'Empezó cada párrafo con sangría y mayúscula.',
  ],
})

const turnoMesa = {
  id: 'turno-mesa-6',
  grado: 6,
  aprendizaje: 'cyl-6-eo-f0',
  nombre: 'Mi turno en la mesa',
  emoji: '🗣️',
  molde: 'grabar',
  consigna: 'Es tu turno en la mesa redonda. Da tu opinión en un minuto y grábala.',
  historias: [
    {
      titulo: '¿Celulares en la escuela?',
      guia: [
        ['🙋', 'Saludo: «Buenos días. Yo opino que…»'],
        ['💡', 'Mi primera razón es…'],
        ['📌', 'Un ejemplo: en mi curso…'],
        ['✅', 'Por eso, yo propongo que…'],
      ],
    },
    {
      titulo: '¿Cómo cuidamos el agua del barrio?',
      guia: [
        ['🙋', 'Saludo: «Buenas tardes. Para mí, el problema es…»'],
        ['💧', 'Mi razón: el agua se pierde cuando…'],
        ['📌', 'Un ejemplo que vi:…'],
        ['✅', 'Propongo que en cada casa…'],
      ],
    },
    {
      titulo: '¿Más horas de educación física?',
      guia: [
        ['🙋', 'Saludo: «Compañeros, yo creo que…»'],
        ['⚽', 'Mi primera razón es…'],
        ['🤔', 'Algunos dicen que…, pero…'],
        ['✅', 'En conclusión,…'],
      ],
    },
  ],
  escuchar: [
    'Dio su opinión con una razón y un ejemplo.',
    'Habló con respeto, como se habla en público («compañeros», «yo opino»).',
    'Terminó en un minuto más o menos, sin salirse del tema.',
  ],
}

// ── 4.° de Primaria ──────────────────────────────────────────────────────────
const G4 = [
  {
    id: 'inventa-cuento-4',
    grado: 4,
    aprendizaje: 'cyl-4-pt-f0',
    nombre: 'Inventa tu cuento',
    emoji: '✨',
    molde: 'completar',
    consigna: 'Elige el personaje, el lugar mágico y el problema para armar tu cuento fantástico.',
    textos: [
      {
        titulo: 'Un cuento en el salar',
        lineas: [
          ['Había una vez ', ['una llama que hablaba', 'una mesa', 'un lunes'], '.'],
          [
            'Vivía en ',
            ['el Salar de Uyuni, que de noche brillaba', 'la cocina', 'mi cuaderno'],
            '.',
          ],
          [
            'Un día, ',
            ['las estrellas cayeron al salar', 'comió su almuerzo', 'se lavó las manos'],
            '.',
          ],
          [
            'Al final, ',
            ['la llama las devolvió al cielo con su canto', 'fue a dormir', 'era martes'],
            '.',
          ],
        ],
      },
      {
        titulo: 'Un cuento en el lago',
        lineas: [
          ['Había una vez ', ['un pez dorado que concedía deseos', 'un lápiz', 'un martes'], '.'],
          ['Vivía en ', ['el fondo del lago Titicaca', 'una caja de fósforos', 'el horario'], '.'],
          ['Un día, ', ['el lago empezó a secarse', 'fue a la escuela', 'compró pan'], '.'],
          [
            'Al final, ',
            ['los niños y el pez llamaron a la lluvia', 'cenó sopa', 'ordenó su cuarto'],
            '.',
          ],
        ],
      },
    ],
    escribir: 'Ahora escribe tu cuento fantástico en el cuaderno y agrégale un título.',
    escuchar: [
      'Su cuento tiene algo mágico que no pasa en la vida real.',
      'Tiene inicio, problema y final.',
      'Usó punto al final de cada oración.',
    ],
  },
  {
    id: 'arma-noticia-4',
    grado: 4,
    aprendizaje: 'cyl-4-pt-f0',
    nombre: 'Arma la noticia',
    emoji: '📰',
    molde: 'ordenar',
    consigna: 'Ordena la noticia: titular, entrada, cuerpo y cierre.',
    textos: [
      {
        titulo: 'Noticia del municipio',
        partes: [
          ['Titular', 'Niños de Sorata plantan 500 árboles'],
          [
            'Entrada',
            'El sábado, estudiantes de la escuela Bolívar plantaron 500 pinos y kewiñas en el cerro.',
          ],
          [
            'Cuerpo',
            'La actividad empezó a las 8:00 con ayuda de sus familias y de la alcaldía. La directora dijo que cada curso cuidará sus árboles todo el año.',
          ],
          ['Cierre', 'La próxima plantación será en el mes de noviembre.'],
        ],
      },
      {
        titulo: 'Noticia del barrio',
        partes: [
          ['Titular', 'Nueva biblioteca abre en el barrio San Pedro'],
          [
            'Entrada',
            'Desde este lunes, los vecinos de San Pedro tienen una biblioteca con 2.000 libros.',
          ],
          [
            'Cuerpo',
            'La biblioteca está junto a la cancha y atiende de 9:00 a 18:00. Los niños pueden llevar libros a casa con su carnet de estudiante.',
          ],
          ['Cierre', 'La inauguración terminó con un cuentacuentos para los más pequeños.'],
        ],
      },
    ],
    escribir:
      'Ahora escribe en tu cuaderno una noticia de tu escuela con titular, entrada y cuerpo.',
    escuchar: [
      'Su noticia dice qué pasó, quién, cuándo y dónde.',
      'El titular es corto y llama la atención.',
    ],
  },
  escenaGrabada(4),
  {
    id: 'arma-correo-4',
    grado: 4,
    aprendizaje: 'cyl-4-pt-f0',
    nombre: 'Arma el correo',
    emoji: '📧',
    molde: 'ordenar',
    consigna: 'Ordena el correo electrónico, de arriba abajo.',
    textos: [
      {
        titulo: 'Correo a la profesora',
        partes: [
          ['Para', 'Para: profesora.marta@escuela.bo'],
          ['Asunto', 'Asunto: Tarea de Ciencias'],
          ['Saludo', 'Buenas tardes, profesora Marta:'],
          [
            'Mensaje',
            'Le envío mi tarea sobre el ciclo del agua. Ayer no pude asistir porque estaba enfermo.',
          ],
          ['Despedida', 'Gracias. Saludos, Inti Mamani, 4.° A.'],
        ],
      },
      {
        titulo: 'Correo al primo',
        partes: [
          ['Para', 'Para: primo.luis@correo.bo'],
          ['Asunto', 'Asunto: ¡Te espero en vacaciones!'],
          ['Saludo', 'Hola, Luis:'],
          ['Mensaje', 'En diciembre ven a Cochabamba. Vamos a ir a la laguna Alalay en bici.'],
          ['Despedida', 'Un abrazo, tu prima Sara.'],
        ],
      },
    ],
    escribir: 'Ahora escribe en tu cuaderno un correo a un familiar con sus cinco partes.',
    escuchar: [
      'Su correo tiene para, asunto, saludo, mensaje y despedida.',
      'Usó un saludo y una despedida según a quién le escribe.',
    ],
  },
  {
    id: 'receta-mani-4',
    grado: 4,
    aprendizaje: 'cyl-4-pt-f0',
    nombre: 'Sigue la receta',
    emoji: '🥜',
    molde: 'ordenar',
    consigna: 'Ordena la receta con sus conectores: primero, luego, después y al final.',
    textos: [
      {
        titulo: 'Sopa de maní',
        partes: [
          ['Ingredientes', 'Ingredientes: maní molido, carne, papa, arvejas y fideo.'],
          ['Primero', 'Primero, hervimos la carne en agua con sal.'],
          ['Luego', 'Luego, echamos el maní molido y movemos para que no se pegue.'],
          ['Después', 'Después, agregamos la papa, las arvejas y el fideo.'],
          ['Al final', 'Al final, servimos con papas fritas y perejil picado.'],
        ],
      },
      {
        titulo: 'Pito de cañahua',
        partes: [
          ['Ingredientes', 'Ingredientes: cañahua, azúcar y canela.'],
          ['Primero', 'Primero, tostamos la cañahua en una olla sin aceite.'],
          ['Luego', 'Luego, la molemos hasta que quede como harina.'],
          ['Después', 'Después, le mezclamos azúcar y canela molida.'],
          ['Al final', 'Al final, lo servimos en un vaso o con leche.'],
        ],
      },
    ],
    escribir: 'Ahora copia la receta en tu cuaderno y subraya las palabras clave.',
    escuchar: [
      'Escribió los ingredientes antes que los pasos.',
      'Usó conectores de tiempo: primero, luego, después, al final.',
    ],
  },
  {
    id: 'exposicion-4',
    grado: 4,
    aprendizaje: 'cyl-4-eo-f0',
    nombre: 'Mi exposición de un minuto',
    emoji: '🎤',
    molde: 'grabar',
    consigna: 'Explica un tema en un minuto, como en una exposición. Graba tu voz.',
    historias: [
      {
        titulo: 'El cóndor de los Andes',
        guia: [
          ['👋', 'Saludo y tema: «Hoy les hablaré del cóndor».'],
          ['🦅', 'Cómo es: un ave muy grande, de alas negras y collar blanco.'],
          ['⛰️', 'Dónde vive: en las montañas de los Andes.'],
          ['💡', 'Para terminar: por qué hay que cuidarlo.'],
        ],
      },
      {
        titulo: 'La quinua',
        guia: [
          ['👋', 'Saludo y tema: «Mi tema es la quinua».'],
          ['🌾', 'Qué es: un grano del altiplano.'],
          ['🍲', 'Para qué sirve: sopas, pito, galletas.'],
          ['💡', 'Para terminar: por qué es buena para la salud.'],
        ],
      },
    ],
    escuchar: [
      'Dijo de qué iba a hablar al empezar.',
      'Dio al menos dos datos del tema.',
      'Habló con voz clara y mirando a quien lo escuchaba.',
    ],
  },
  {
    id: 'arma-carta-4',
    grado: 4,
    aprendizaje: 'cyl-4-pt-f0',
    nombre: 'Arma la carta',
    emoji: '✉️',
    molde: 'ordenar',
    consigna: 'Ordena las partes de la carta.',
    textos: [
      {
        titulo: 'Carta al alcalde',
        partes: [
          ['Lugar y fecha', 'Potosí, 10 de octubre de 2026'],
          ['Saludo', 'Señor alcalde:'],
          [
            'Cuerpo',
            'Los niños de 4.° B le pedimos arreglar las luces de la plaza, porque de noche está oscura.',
          ],
          ['Despedida', 'Esperamos su respuesta. Atentamente,'],
          ['Firma', 'Los estudiantes de 4.° B'],
        ],
      },
      {
        titulo: 'Carta a mi abuelo',
        partes: [
          ['Lugar y fecha', 'Tarija, 5 de mayo de 2026'],
          ['Saludo', 'Querido abuelo:'],
          [
            'Cuerpo',
            'Te extraño mucho. En la escuela aprendí a hacer cartas y quise escribirte a ti primero.',
          ],
          ['Despedida', 'Te mando un abrazo grande,'],
          ['Firma', 'Tu nieta Rosa'],
        ],
      },
    ],
    escribir: 'Ahora escribe tu propia carta en el cuaderno, con sus cinco partes.',
    escuchar: [
      'Su carta tiene lugar y fecha, saludo, cuerpo, despedida y firma.',
      'Usó un saludo formal o familiar según a quién escribe.',
    ],
  },
  {
    id: 'ordena-reglas-4',
    grado: 4,
    aprendizaje: 'cyl-4-pt-f0',
    nombre: 'Ordena las reglas',
    emoji: '🪀',
    molde: 'ordenar',
    consigna: 'Ordena las reglas del juego para que se puedan seguir.',
    textos: [
      {
        titulo: 'La rayuela (tunkuña)',
        partes: [
          ['Materiales', 'Materiales: tiza y una piedrita plana.'],
          ['1', '1. Dibujen en el piso los cuadros numerados del 1 al 10.'],
          ['2', '2. Tira la piedrita al cuadro 1.'],
          ['3', '3. Salta en un pie por los cuadros, sin pisar el de la piedra.'],
          ['4', '4. A la vuelta, recoge la piedra y tírala al cuadro siguiente.'],
          ['Gana', 'Gana quien llega primero al cuadro 10 sin pisar las rayas.'],
        ],
      },
      {
        titulo: 'El trompo',
        partes: [
          ['Materiales', 'Materiales: un trompo y una pita.'],
          ['1', '1. Enrolla la pita alrededor del trompo, de la punta hacia arriba.'],
          ['2', '2. Toma la punta de la pita con el dedo.'],
          ['3', '3. Lanza el trompo al piso jalando la pita.'],
          ['Gana', 'Gana el trompo que baila más tiempo.'],
        ],
      },
    ],
    escribir: 'Ahora escribe en tu cuaderno las reglas de tu juego favorito, numeradas.',
    escuchar: ['Escribió los materiales y los pasos numerados.', 'Dijo cómo se gana el juego.'],
  },
  {
    id: 'arma-portada-4',
    grado: 4,
    aprendizaje: 'cyl-4-pt-f0',
    nombre: 'Arma la portada',
    emoji: '📔',
    molde: 'ordenar',
    consigna: 'Arma la portada de la revista del curso, de arriba abajo.',
    textos: [
      {
        titulo: 'Revista «Chaski 4.° A»',
        partes: [
          ['Nombre', 'CHASKI 4.° A'],
          ['Número y fecha', 'N.° 1 · Mayo 2026'],
          ['Foto', '[Foto: el curso en la feria de ciencias]'],
          ['Titular principal', '¡Ganamos la feria de ciencias con el filtro de agua!'],
          ['Otros titulares', 'Además: entrevista a la portera · Receta de api · Chistes'],
        ],
      },
      {
        titulo: 'Revista «Kusi Kusi»',
        partes: [
          ['Nombre', 'KUSI KUSI'],
          ['Número y fecha', 'N.° 3 · Septiembre 2026'],
          ['Foto', '[Foto: niños elevando cometas]'],
          ['Titular principal', 'Llegó el tiempo de los vientos y las cometas'],
          ['Otros titulares', 'Además: cómo hacer tu cometa · Adivinanzas · El cuento del mes'],
        ],
      },
    ],
    escribir:
      'Ahora dibuja en una hoja la portada de tu propia revista, con nombre, foto y titulares.',
    escuchar: [
      'Su portada tiene nombre de la revista, fecha, imagen y titulares.',
      'El titular principal es el más grande.',
    ],
  },
  {
    id: 'exposicion-lamina-4',
    grado: 4,
    aprendizaje: 'cyl-4-eo-f0',
    nombre: 'Mi exposición con lámina',
    emoji: '🖼️',
    molde: 'grabar',
    consigna: 'Dibuja tres imágenes en una hoja y explica cada una. Graba tu exposición.',
    historias: [
      {
        titulo: 'El ciclo del agua',
        guia: [
          ['☀️', 'Lámina 1: el sol calienta el agua del lago.'],
          ['☁️', 'Lámina 2: el vapor sube y forma nubes.'],
          ['🌧️', 'Lámina 3: llueve y el agua vuelve a la tierra.'],
        ],
      },
      {
        titulo: 'De la oveja al aguayo',
        guia: [
          ['🐑', 'Lámina 1: esquilan la lana de la oveja.'],
          ['🧶', 'Lámina 2: la hilan y la tiñen de colores.'],
          ['🪡', 'Lámina 3: la tejen en el telar.'],
        ],
      },
    ],
    escuchar: [
      'Señaló cada lámina mientras la explicaba.',
      'Explicó en orden, de la primera a la última.',
      'Habló fuerte y claro, para que lo escuche todo el curso.',
    ],
  },
]

// ── 5.° de Primaria ──────────────────────────────────────────────────────────
const G5 = [
  {
    id: 'arma-folleto-5',
    grado: 5,
    aprendizaje: 'cyl-5-pt-f0',
    nombre: 'Arma el folleto',
    emoji: '🗺️',
    molde: 'ordenar',
    consigna: 'Arma el folleto de turismo: toca sus partes en orden.',
    textos: [
      {
        titulo: 'Folleto de Rurrenabaque',
        partes: [
          ['Título', '¡Visita Rurrenabaque, la puerta del Madidi!'],
          ['Imagen', '[Foto: el río Beni y la selva]'],
          ['Qué hacer', 'Navega en canoa, mira parabas, monos y caimanes.'],
          ['Datos', 'Cómo llegar: en avión o en bus desde La Paz.'],
          ['Contacto', 'Informes: oficina de turismo, plaza principal.'],
        ],
      },
      {
        titulo: 'Folleto de Samaipata',
        partes: [
          ['Título', 'Samaipata: historia entre montañas'],
          ['Imagen', '[Foto: el Fuerte de Samaipata]'],
          ['Qué hacer', 'Visita el Fuerte, camina por el bosque de helechos gigantes.'],
          ['Datos', 'Cómo llegar: a tres horas de Santa Cruz por carretera.'],
          ['Contacto', 'Informes: casa de la cultura de Samaipata.'],
        ],
      },
    ],
    escribir: 'Ahora haz en una hoja doblada en tres un folleto de un lugar de tu municipio.',
    escuchar: [
      'Su folleto tiene título, imagen, qué hacer y cómo llegar.',
      'Escribió frases cortas que invitan a visitar el lugar.',
    ],
  },
  {
    id: 'declamacion-5',
    grado: 5,
    aprendizaje: 'cyl-5-eo-f0',
    nombre: 'Mi declamación',
    emoji: '📜',
    molde: 'grabar',
    consigna: 'Lee el poema dos veces y después decláralo respetando las pausas. Graba tu voz.',
    historias: [
      {
        titulo: 'Mi Illimani',
        guia: [
          ['🏔️', 'Blanco gigante de mi ciudad, (pausa)'],
          ['❄️', 'guardas la nieve y la eternidad. (pausa larga)'],
          ['🌅', 'Cuando amanece te pintas de oro, (pausa)'],
          ['💛', 'y yo te miro como un tesoro.'],
        ],
      },
      {
        titulo: 'La lluvia en el campo',
        guia: [
          ['🌧️', 'Cae la lluvia sobre el maíz, (pausa)'],
          ['🌱', 'canta la tierra, canta feliz. (pausa larga)'],
          ['🐸', 'Saltan las ranas en el charco azul, (pausa)'],
          ['🌈', 'y sale el arco con su luz.'],
        ],
      },
    ],
    escuchar: [
      'Respetó las pausas en las comas y al final de cada verso.',
      'Le puso sentimiento a su voz.',
      'Pronunció bien cada palabra.',
    ],
  },
  {
    id: 'arma-entrevista-5',
    grado: 5,
    aprendizaje: 'cyl-5-pt-f0',
    nombre: 'Arma la entrevista',
    emoji: '🎙️',
    molde: 'ordenar',
    consigna: 'Ordena la entrevista a una tejedora de Tarabuco.',
    textos: [
      {
        titulo: 'Entrevista a doña Felipa',
        partes: [
          ['Presentación', 'Hoy conversamos con doña Felipa, tejedora de Tarabuco.'],
          ['Pregunta', '—¿Desde cuándo teje, doña Felipa?'],
          ['Respuesta', '—Desde los siete años. Me enseñó mi abuela.'],
          ['Pregunta', '—¿Y qué fue lo primero que le enseñó su abuela?'],
          ['Respuesta', '—A hilar la lana. Después, las figuras que cuentan nuestra vida.'],
          ['Cierre', 'Gracias, doña Felipa, por compartir su arte.'],
        ],
      },
    ],
    escribir:
      'Ahora escribe en tu cuaderno cinco preguntas para entrevistar a alguien de tu familia.',
    escuchar: [
      'Sus preguntas empiezan y terminan con signo de pregunta.',
      'Puso tilde a qué, cómo, cuándo y dónde cuando preguntan.',
    ],
  },
  {
    id: 'arma-cuna-5',
    grado: 5,
    aprendizaje: 'cyl-5-eo-f0',
    nombre: 'Arma tu cuña',
    emoji: '📻',
    molde: 'grabar',
    consigna: 'Haz una cuña de radio de 20 segundos. Puedes poner música o un sonido. Grábala.',
    historias: [
      {
        titulo: 'Cuidemos el agua',
        guia: [
          ['🎵', 'Efecto: el sonido de una gota (tic, tic, tic).'],
          ['📣', 'Locutor: «¿Sabías que una pila goteando pierde un balde por día?».'],
          ['💧', 'Mensaje: «Cierra bien la pila. Cada gota cuenta».'],
          ['🎶', 'Cierre: «Un mensaje de los niños de 5.° de Primaria».'],
        ],
      },
      {
        titulo: 'La basura en su lugar',
        guia: [
          ['🎵', 'Efecto: una bolsa que cae al tacho.'],
          ['📣', 'Locutor: «La basura en la calle tapa las alcantarillas».'],
          ['♻️', 'Mensaje: «Separa: lo que se pudre, lo que se recicla».'],
          ['🎶', 'Cierre: «Barrio limpio, barrio feliz».'],
        ],
      },
    ],
    escuchar: [
      'Su cuña dura más o menos 20 segundos.',
      'El mensaje es claro y fácil de recordar.',
      'Habló con voz de locutor: fuerte, clara y con ánimo.',
    ],
  },
  ordenaParrafos(5),
]

// ── 6.° de Primaria ──────────────────────────────────────────────────────────
const G6 = [
  turnoMesa,
  escenaGrabada(6),
  {
    id: 'arma-afiche-6',
    grado: 6,
    aprendizaje: 'cyl-6-pt-f0',
    nombre: 'Arma el afiche',
    emoji: '🪧',
    molde: 'ordenar',
    consigna: 'Arma el afiche de arriba abajo: llamada, imagen, texto y quién lo hace.',
    textos: [
      {
        titulo: 'Separa la basura',
        partes: [
          ['Llamada', '¡SEPARA LA BASURA!'],
          ['Imagen', '[Dibujo: tres basureros de colores]'],
          ['Texto', 'Verde: lo que se pudre. Amarillo: plástico y latas. Azul: papel y cartón.'],
          ['Firma', 'Gobierno estudiantil, Unidad Educativa Juana Azurduy'],
        ],
      },
      {
        titulo: 'Vacúnate',
        partes: [
          ['Llamada', '¡PROTEGE A TU FAMILIA!'],
          ['Imagen', '[Dibujo: una niña con su carnet de vacunas]'],
          [
            'Texto',
            'Campaña de vacunación: lunes a viernes, de 8:00 a 16:00, en el centro de salud.',
          ],
          ['Firma', 'Centro de Salud del barrio, con los estudiantes de 6.°'],
        ],
      },
    ],
    escribir: 'Ahora dibuja en una hoja tu propio afiche para cuidar tu escuela.',
    escuchar: [
      'Su afiche tiene una frase corta y grande que llama la atención.',
      'La imagen ayuda a entender el mensaje.',
      'Se lee bien desde lejos.',
    ],
  },
  {
    id: 'discurso-6',
    grado: 6,
    aprendizaje: 'cyl-6-eo-f0',
    nombre: 'Mi discurso de un minuto',
    emoji: '🎙️',
    molde: 'grabar',
    consigna: 'Arma tu discurso en tres partes y grábalo, como en un acto de la escuela.',
    historias: [
      {
        titulo: 'Discurso por el Día del Maestro',
        guia: [
          ['👋', 'Inicio: «Querida directora, profesores y compañeros:».'],
          ['🍎', 'Desarrollo: lo que aprendimos con nuestros profesores.'],
          ['🙏', 'Desarrollo: un recuerdo bonito del año.'],
          ['👏', 'Cierre: «¡Gracias, profesores! ¡Feliz día!».'],
        ],
      },
      {
        titulo: 'Discurso de despedida de 6.°',
        guia: [
          ['👋', 'Inicio: «Buenos días a todos».'],
          ['🎒', 'Desarrollo: lo que vivimos en la primaria.'],
          ['🚀', 'Desarrollo: lo que esperamos de la secundaria.'],
          ['💛', 'Cierre: un agradecimiento a las familias.'],
        ],
      },
    ],
    escuchar: [
      'Su discurso tiene inicio, desarrollo y cierre.',
      'Saludó a su público al empezar.',
      'Habló pausado y con buen volumen.',
    ],
  },
  {
    id: 'mi-historia-6',
    grado: 6,
    aprendizaje: 'cyl-6-eo-f0',
    nombre: 'Mi historia',
    emoji: '📖',
    molde: 'grabar',
    consigna: 'Cuenta tu autobiografía en dos minutos. Graba tu voz.',
    guia: [
      ['👶', 'Dónde y cuándo nací.'],
      ['🏠', 'Mi familia y el lugar donde crecí.'],
      ['🏫', 'Un recuerdo importante de la escuela.'],
      ['🌟', 'Algo que aprendí de una dificultad.'],
      ['🚀', 'Lo que sueño para mi futuro.'],
    ],
    escuchar: [
      'Contó su vida en orden, de cuando era bebé hasta hoy.',
      'Habló en primera persona: «yo nací», «yo aprendí».',
      'Contó algo que sintió, no solo datos.',
    ],
  },
  {
    id: 'ordena-escenas-6',
    grado: 6,
    aprendizaje: 'cyl-6-pt-f0',
    nombre: 'Ordena las escenas',
    emoji: '🎬',
    molde: 'ordenar',
    consigna: 'Pon en orden las escenas de la obra de teatro.',
    textos: [
      {
        titulo: 'La sequía en el ayllu',
        partes: [
          [
            'Escena 1',
            'Escena 1 (la plaza): los comunarios se quejan porque no llueve hace meses.',
          ],
          [
            'Escena 2',
            'Escena 2 (la casa de la abuela): la abuela cuenta cómo cosechaban el agua de lluvia.',
          ],
          ['Escena 3', 'Escena 3 (el cerro): los jóvenes cavan qochas para guardar el agua.'],
          ['Escena 4', 'Escena 4 (la plaza): llega la lluvia y todos celebran con música.'],
        ],
      },
      {
        titulo: 'El celular perdido',
        partes: [
          ['Escena 1', 'Escena 1 (el aula): Mateo no encuentra su celular y se pone triste.'],
          ['Escena 2', 'Escena 2 (el patio): sus amigos lo buscan por todas partes.'],
          ['Escena 3', 'Escena 3 (la dirección): la portera dice que alguien lo entregó.'],
          [
            'Escena 4',
            'Escena 4 (el aula): Mateo agradece y escribe una nota para quien lo devolvió.',
          ],
        ],
      },
    ],
    escribir: 'Ahora escribe en tu cuaderno una escena corta con dos personajes y sus acotaciones.',
    escuchar: [
      'Escribió el nombre de cada personaje antes de lo que dice.',
      'Puso acotaciones entre paréntesis: cómo habla o qué hace.',
    ],
  },
  ordenaParrafos(6),
]

export const VOZ_Y_LETRAS_456 = [...G4, ...G5, ...G6]
