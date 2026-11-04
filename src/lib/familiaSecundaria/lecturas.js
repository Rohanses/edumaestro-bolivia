/**
 * Lecturas del juego de Lectura para Secundaria, escritas a mano (sin IA).
 *
 * Cada texto trae tres preguntas que siguen los criterios del punto 5.1 de las
 * Orientaciones de la Estrategia Nacional para Secundaria: una que localiza
 * (información explícita), una que infiere (lo implícito o la intención del
 * autor) y una que evalúa (la validez de lo que dice, o integra dos fuentes).
 * Una ronda junta dos textos del mismo nivel: seis preguntas.
 *
 * Niveles: N (Inicial) textos cortos y cotidianos; P (En proceso) textos de
 * opinión e informativos con intención; L (Logrado) textos para evaluar
 * argumentos y comparar fuentes.
 *
 * `ok` es el índice de la opción correcta y `pista` señala dónde mirar en el
 * texto, sin dar la respuesta.
 */
export const LECTURAS = [
  // ── N · Inicial ────────────────────────────────────────────────────────────
  {
    id: 'n-teleferico',
    nivel: 'N',
    titulo: 'Por el aire entre La Paz y El Alto',
    texto:
      'Desde 2014, las cabinas del teleférico unen La Paz y El Alto. Cada línea lleva el nombre de un color: roja, amarilla, verde, azul y otras más. Un viaje que en minibús puede tardar una hora por las trancaderas, en teleférico dura unos quince minutos. Por eso muchos estudiantes y trabajadores lo usan cada día. Desde la cabina se ve la ciudad entera y, en días claros, el nevado Illimani.',
    preguntas: [
      {
        tipo: 'localiza',
        q: '¿Desde qué año el teleférico une La Paz y El Alto?',
        ops: ['2014', '2004', '2019', 'No lo dice'],
        ok: 0,
        pista: 'Está en la primera oración.',
      },
      {
        tipo: 'infiere',
        q: '¿Qué quiere decir «trancaderas» en el texto?',
        ops: [
          'Calles con muchos autos detenidos',
          'Cabinas del teleférico',
          'Paradas de minibús',
          'Días de lluvia',
        ],
        ok: 0,
        pista: 'Mira por qué el minibús tarda una hora y el teleférico no.',
      },
      {
        tipo: 'evalua',
        q: '¿Cuál es la razón principal que da el texto para usar el teleférico?',
        ops: ['Que es más rápido', 'Que se ve el Illimani', 'Que tiene colores', 'Que es nuevo'],
        ok: 0,
        pista: 'Busca la oración que empieza con «Por eso».',
      },
    ],
  },
  {
    id: 'n-quinua',
    nivel: 'N',
    titulo: 'El grano del altiplano',
    texto:
      'La quinua se cultiva en el altiplano desde hace miles de años. Aguanta el frío, las heladas y la poca lluvia, por eso crece donde otros granos no pueden. Tiene proteínas, hierro y fibra. Bolivia es uno de los países que más quinua produce en el mundo, sobre todo en Oruro y Potosí. Antes se comía casi solo en el campo; hoy se vende en muchas ciudades y también se exporta.',
    preguntas: [
      {
        tipo: 'localiza',
        q: '¿En qué departamentos se produce más quinua, según el texto?',
        ops: ['Oruro y Potosí', 'La Paz y Beni', 'Santa Cruz y Tarija', 'Cochabamba y Pando'],
        ok: 0,
        pista: 'Lee la oración que habla de Bolivia como productor.',
      },
      {
        tipo: 'infiere',
        q: '¿Por qué la quinua crece donde otros granos no pueden?',
        ops: [
          'Porque resiste el frío y la poca lluvia',
          'Porque tiene hierro',
          'Porque se exporta',
          'Porque se vende en las ciudades',
        ],
        ok: 0,
        pista: 'La respuesta está justo antes de «por eso».',
      },
      {
        tipo: 'evalua',
        q: '¿Qué cambió con la quinua, según el final del texto?',
        ops: [
          'Antes se comía casi solo en el campo y hoy llega a las ciudades y a otros países',
          'Ahora ya no se cultiva en el altiplano',
          'Ahora aguanta más el frío',
          'Antes tenía más proteínas',
        ],
        ok: 0,
        pista: 'Compara la palabra «Antes» con «hoy» en la última oración.',
      },
    ],
  },
  {
    id: 'n-puesto',
    nivel: 'N',
    titulo: 'El puesto de la abuela',
    texto:
      'Los sábados, Mateo ayuda a su abuela en su puesto de verduras de la feria. Ella le pide que haga las cuentas porque «tus ojos son más rápidos que los míos». Ese día una señora compró dos kilos de tomate y una lechuga, y pagó con un billete de cincuenta. Mateo contó el cambio dos veces antes de entregarlo. Al final del día, la abuela le regaló una mandarina y le dijo: «Contigo no se me escapa ni un peso».',
    preguntas: [
      {
        tipo: 'localiza',
        q: '¿Con qué billete pagó la señora?',
        ops: ['De cincuenta', 'De veinte', 'De cien', 'De diez'],
        ok: 0,
        pista: 'Busca lo que compró la señora y cómo pagó.',
      },
      {
        tipo: 'infiere',
        q: '¿Por qué Mateo contó el cambio dos veces?',
        ops: [
          'Para no equivocarse con el dinero',
          'Porque no sabía contar',
          'Porque la señora se lo pidió',
          'Porque se había caído',
        ],
        ok: 0,
        pista: 'Piensa en lo que la abuela le dice al final.',
      },
      {
        tipo: 'evalua',
        q: '¿Qué muestra la frase «Contigo no se me escapa ni un peso»?',
        ops: [
          'Que la abuela confía en Mateo para las cuentas',
          'Que la abuela está enojada',
          'Que la feria es peligrosa',
          'Que Mateo se quedó con dinero',
        ],
        ok: 0,
        pista: 'Fíjate en cómo trata la abuela a Mateo durante todo el texto.',
      },
    ],
  },
  {
    id: 'n-aviso',
    nivel: 'N',
    titulo: 'Aviso del colegio',
    texto:
      'CAMPAÑA «MI COLEGIO LIMPIO». El viernes 14, de 8:00 a 10:00, todos los cursos de Secundaria limpiarán el patio y la cancha. Cada estudiante debe traer una bolsa y guantes; los cursos de 5.° y 6.° traerán además escobas. Las botellas de plástico se juntarán aparte para venderlas a una recicladora: lo que se gane servirá para comprar basureros nuevos. Si llueve, la campaña pasa al lunes 17.',
    preguntas: [
      {
        tipo: 'localiza',
        q: '¿Qué deben traer además los cursos de 5.° y 6.°?',
        ops: ['Escobas', 'Botellas', 'Basureros', 'Uniforme de educación física'],
        ok: 0,
        pista: 'Lee la parte que habla de lo que cada uno debe traer.',
      },
      {
        tipo: 'infiere',
        q: '¿Para qué se juntan aparte las botellas de plástico?',
        ops: [
          'Para venderlas y comprar basureros nuevos',
          'Para tirarlas en la cancha',
          'Para llevarlas a casa',
          'Para jugar en el patio',
        ],
        ok: 0,
        pista: 'El aviso dice qué pasará con lo que se gane.',
      },
      {
        tipo: 'evalua',
        q: 'Si el viernes 14 llueve, ¿qué pasa?',
        ops: [
          'La campaña se hace el lunes 17',
          'La campaña se suspende para siempre',
          'Se limpia igual bajo la lluvia',
          'Solo van 5.° y 6.°',
        ],
        ok: 0,
        pista: 'Mira la última oración del aviso.',
      },
    ],
  },
  {
    id: 'n-chocolate',
    nivel: 'N',
    titulo: 'El cacao del Beni',
    texto:
      'En los bosques del Beni crece un cacao silvestre: nadie lo plantó, nace solo entre los árboles. Las familias recolectoras entran al monte en la época de lluvias, cuando los frutos maduran y se ponen amarillos. Abren las mazorcas, sacan las semillas y las dejan fermentar y secar al sol. Con esas semillas se hace un chocolate de sabor fuerte que hoy se vende en ferias de otros países.',
    preguntas: [
      {
        tipo: 'localiza',
        q: '¿Cuándo entran al monte las familias recolectoras?',
        ops: ['En la época de lluvias', 'En invierno', 'Cada domingo', 'En las vacaciones'],
        ok: 0,
        pista: 'Busca la oración que habla de las familias recolectoras.',
      },
      {
        tipo: 'infiere',
        q: '¿Qué quiere decir «silvestre» en este texto?',
        ops: [
          'Que crece solo, sin que nadie lo plante',
          'Que es muy caro',
          'Que es de color amarillo',
          'Que viene de otro país',
        ],
        ok: 0,
        pista: 'Lo que sigue a los dos puntos explica la palabra.',
      },
      {
        tipo: 'evalua',
        q: '¿En qué orden se trabaja el cacao?',
        ops: [
          'Abrir las mazorcas, sacar las semillas, fermentarlas y secarlas',
          'Secar las mazorcas, plantarlas y venderlas',
          'Fermentar los árboles y abrir las semillas',
          'Vender las semillas y después recolectarlas',
        ],
        ok: 0,
        pista: 'Sigue los verbos de la cuarta oración, uno tras otro.',
      },
    ],
  },

  // ── P · En proceso ─────────────────────────────────────────────────────────
  {
    id: 'p-litio',
    nivel: 'P',
    titulo: 'El litio y el agua del salar',
    texto:
      'Debajo del Salar de Uyuni hay una de las reservas de litio más grandes del mundo. El litio se usa en las baterías de celulares y de autos eléctricos, y su precio ha subido en los últimos años. Para sacarlo, la salmuera del salar se deja evaporar en grandes piscinas. Algunas comunidades de la zona apoyan el proyecto porque trae trabajo; otras preguntan cuánta agua se usará en una región donde casi no llueve. Las dos cosas pueden ser ciertas al mismo tiempo: el litio puede traer ingresos y también exige cuidar el agua.',
    preguntas: [
      {
        tipo: 'localiza',
        q: '¿Para qué se usa el litio, según el texto?',
        ops: [
          'Para baterías de celulares y autos eléctricos',
          'Para hacer sal de cocina',
          'Para regar los cultivos',
          'Para construir piscinas',
        ],
        ok: 0,
        pista: 'Está en la segunda oración.',
      },
      {
        tipo: 'infiere',
        q: '¿Por qué algunas comunidades se preocupan por el agua?',
        ops: [
          'Porque en esa zona casi no llueve y el agua es escasa',
          'Porque el litio contamina el aire',
          'Porque no quieren trabajo',
          'Porque el salar se va a mover',
        ],
        ok: 0,
        pista: 'Lee lo que preguntan «otras» comunidades y cómo es el clima de la región.',
      },
      {
        tipo: 'evalua',
        q: '¿Cuál es la postura del autor en la última oración?',
        ops: [
          'El litio trae beneficios, pero hay que cuidar el agua',
          'El litio solo trae problemas',
          'El agua no importa si hay trabajo',
          'No se debe hablar del litio',
        ],
        ok: 0,
        pista: 'El autor dice que «las dos cosas pueden ser ciertas».',
      },
    ],
  },
  {
    id: 'p-celular',
    nivel: 'P',
    titulo: 'Opinión: ¿celular en el aula?',
    texto:
      'Soy estudiante de 4.° de Secundaria y creo que el celular no debería prohibirse en clase, sino usarse con reglas. Primero, muchas veces lo usamos para buscar información que el libro no tiene. Segundo, aprender a usarlo bien también es parte de la educación: afuera del colegio nadie nos lo va a quitar. Es cierto que algunos se distraen con juegos o redes, pero eso pasa porque no hay acuerdos claros. Propongo que cada curso firme sus propias reglas con su maestro.',
    preguntas: [
      {
        tipo: 'localiza',
        q: '¿Qué propone el autor al final?',
        ops: [
          'Que cada curso firme sus reglas con su maestro',
          'Que se prohíba el celular',
          'Que se compren más libros',
          'Que se juegue en clase',
        ],
        ok: 0,
        pista: 'Mira la oración que empieza con «Propongo».',
      },
      {
        tipo: 'infiere',
        q: '¿Para qué el autor menciona que «algunos se distraen»?',
        ops: [
          'Para reconocer una objeción y responderla',
          'Para decir que está de acuerdo con prohibirlo',
          'Para acusar a sus compañeros',
          'Para cambiar de tema',
        ],
        ok: 0,
        pista: 'Fíjate en lo que dice justo después: «pero eso pasa porque…».',
      },
      {
        tipo: 'evalua',
        q: '¿Cuál es la tesis (la idea que defiende) del texto?',
        ops: [
          'El celular debe usarse en clase con reglas, no prohibirse',
          'El libro es mejor que el celular',
          'Los estudiantes de 4.° son responsables',
          'Las redes sociales son peligrosas',
        ],
        ok: 0,
        pista: 'La tesis suele estar al principio de un texto de opinión.',
      },
    ],
  },
  {
    id: 'p-granpoder',
    nivel: 'P',
    titulo: 'La fiesta que mueve una ciudad',
    texto:
      'Cada año, miles de bailarines recorren las calles de La Paz en la Entrada del Gran Poder, una fiesta de fe y de danza que en 2019 fue reconocida por la UNESCO como Patrimonio Cultural Inmaterial de la Humanidad. Detrás de cada fraterno hay meses de ensayo, y también bordadores, músicos, costureras y vendedores que trabajan para la fiesta. Para algunos vecinos es un orgullo; para otros, un problema por el ruido y las calles cerradas. Sea cual sea la opinión, pocos discuten que el Gran Poder es parte de la identidad paceña.',
    preguntas: [
      {
        tipo: 'localiza',
        q: '¿Qué reconocimiento recibió el Gran Poder en 2019?',
        ops: [
          'Patrimonio Cultural Inmaterial de la Humanidad',
          'Fiesta más grande del mundo',
          'Premio a la mejor música',
          'Día nacional de la danza',
        ],
        ok: 0,
        pista: 'Está en la primera oración, junto al año.',
      },
      {
        tipo: 'infiere',
        q: '¿Por qué el texto nombra a bordadores, músicos y costureras?',
        ops: [
          'Para mostrar que la fiesta también da trabajo a mucha gente',
          'Porque ellos no bailan',
          'Para criticar la fiesta',
          'Porque son los organizadores',
        ],
        ok: 0,
        pista: 'Piensa qué tienen en común: todos «trabajan para la fiesta».',
      },
      {
        tipo: 'evalua',
        q: '¿El texto presenta una sola opinión sobre la fiesta?',
        ops: [
          'No: muestra a quienes la ven como orgullo y a quienes la ven como problema',
          'Sí: dice que es solo un problema',
          'Sí: dice que todos los vecinos están felices',
          'No da ninguna opinión',
        ],
        ok: 0,
        pista: 'Busca «Para algunos…; para otros…».',
      },
    ],
  },
  {
    id: 'p-reclamo',
    nivel: 'P',
    titulo: 'Carta a la junta vecinal',
    texto:
      'Señores de la junta vecinal: les escribo como vecina de la calle 5. Desde hace dos meses el foco de la esquina está quemado y en las noches la calle queda oscura. Mis hijos vuelven del colegio nocturno a las nueve y tengo miedo de que les pase algo. Ya avisé por teléfono tres veces, pero nadie vino. Les pido que lleven este reclamo a la alcaldía en la próxima reunión. Agradezco su atención. Rosa Mamani.',
    preguntas: [
      {
        tipo: 'localiza',
        q: '¿Desde cuándo está quemado el foco?',
        ops: ['Desde hace dos meses', 'Desde ayer', 'Desde hace un año', 'Desde la última reunión'],
        ok: 0,
        pista: 'Busca la oración que empieza con «Desde hace».',
      },
      {
        tipo: 'infiere',
        q: '¿Por qué la señora menciona que ya llamó tres veces?',
        ops: [
          'Para mostrar que ya intentó otras formas y no le hicieron caso',
          'Para decir que tiene teléfono',
          'Para quejarse de sus hijos',
          'Para pedir un número nuevo',
        ],
        ok: 0,
        pista: 'Mira lo que viene después: «pero nadie vino».',
      },
      {
        tipo: 'evalua',
        q: '¿Qué hace que esta carta sea un buen reclamo?',
        ops: [
          'Dice el problema, por qué importa y qué pide concretamente',
          'Usa muchas palabras difíciles',
          'Insulta a la junta para que reaccione',
          'Es muy larga',
        ],
        ok: 0,
        pista: 'Repasa: ¿qué pasa?, ¿por qué le preocupa?, ¿qué pide?',
      },
    ],
  },
  {
    id: 'p-chaco',
    nivel: 'P',
    titulo: 'Agua bajo la tierra del Chaco',
    texto:
      'En el Chaco tarijeño la lluvia cae casi toda entre diciembre y marzo; el resto del año puede pasar meses sin una gota. Por eso muchas familias construyen atajados: grandes hoyos en la tierra, cubiertos con plástico grueso, donde se guarda el agua de lluvia para los animales y los cultivos. Un atajado bien hecho puede salvar una cosecha. Pero si no se cubre ni se limpia, el agua se evapora o se ensucia, y el trabajo se pierde.',
    preguntas: [
      {
        tipo: 'localiza',
        q: '¿Qué es un atajado, según el texto?',
        ops: [
          'Un hoyo grande en la tierra para guardar agua de lluvia',
          'Un río del Chaco',
          'Un tipo de cultivo',
          'Una casa para los animales',
        ],
        ok: 0,
        pista: 'Lo que sigue a los dos puntos lo explica.',
      },
      {
        tipo: 'infiere',
        q: '¿Por qué los atajados son tan importantes en el Chaco?',
        ops: [
          'Porque llueve solo unos meses y el resto del año falta agua',
          'Porque llueve todo el año',
          'Porque son bonitos',
          'Porque el plástico es barato',
        ],
        ok: 0,
        pista: 'Relaciona la primera oración con el «Por eso».',
      },
      {
        tipo: 'evalua',
        q: '¿Qué advierte el autor al final?',
        ops: [
          'Que un atajado sin cuidado pierde el agua',
          'Que los atajados no sirven',
          'Que hay que hacer atajados en la ciudad',
          'Que el agua de lluvia es peligrosa',
        ],
        ok: 0,
        pista: 'La última oración empieza con «Pero».',
      },
    ],
  },

  // ── L · Logrado ────────────────────────────────────────────────────────────
  {
    id: 'l-energizante',
    nivel: 'L',
    titulo: 'Dos textos sobre la misma bebida',
    texto:
      'TEXTO A (publicidad): «¡Con TURBO MAX rendirás el doble en tus exámenes! Miles de estudiantes ya lo toman. Energía al instante, sin cansancio.» TEXTO B (folleto de un centro de salud): «Las bebidas energizantes tienen mucha cafeína y azúcar. En adolescentes pueden causar insomnio, nerviosismo y palpitaciones. Para rendir en los exámenes ayudan más dormir ocho horas, comer bien y estudiar con pausas.»',
    preguntas: [
      {
        tipo: 'localiza',
        q: 'Según el texto B, ¿qué ayuda más a rendir en los exámenes?',
        ops: [
          'Dormir, comer bien y estudiar con pausas',
          'Tomar TURBO MAX',
          'Tomar más azúcar',
          'Estudiar toda la noche',
        ],
        ok: 0,
        pista: 'Mira la última oración del texto B.',
      },
      {
        tipo: 'infiere',
        q: '¿Cuál es la intención principal del texto A?',
        ops: [
          'Vender la bebida',
          'Cuidar la salud',
          'Informar sobre la cafeína',
          'Enseñar a estudiar',
        ],
        ok: 0,
        pista: 'Piensa quién escribe una publicidad y para qué.',
      },
      {
        tipo: 'evalua',
        q: '«Miles de estudiantes ya lo toman.» ¿Es una buena razón para tomarlo?',
        ops: [
          'No: que mucha gente lo haga no prueba que sea bueno',
          'Sí: si muchos lo toman, funciona',
          'Sí: porque lo dice la publicidad',
          'No: porque los estudiantes no saben leer',
        ],
        ok: 0,
        pista: 'Pregúntate: ¿esa frase da alguna prueba de que rindes el doble?',
      },
    ],
  },
  {
    id: 'l-encuesta',
    nivel: 'L',
    titulo: '«El 90% prefiere clases virtuales»',
    texto:
      'Una página de redes sociales publicó: «¡El 90% de los estudiantes de Bolivia prefiere las clases virtuales!». Al leer la nota completa, se ve que la encuesta se hizo entre los seguidores de la misma página, que vende cursos en línea. Respondieron 20 personas y 18 dijeron que sí. No se dice qué edad tenían ni si eran estudiantes. Un dato puede ser exacto en sus cuentas y, aun así, no representar a todos.',
    preguntas: [
      {
        tipo: 'localiza',
        q: '¿Cuántas personas respondieron la encuesta?',
        ops: ['20', '90', '18', 'Miles'],
        ok: 0,
        pista: 'Busca la oración que dice cuántos respondieron.',
      },
      {
        tipo: 'infiere',
        q: '¿Por qué es importante que la página venda cursos en línea?',
        ops: [
          'Porque le conviene que el resultado favorezca lo virtual',
          'Porque así la encuesta es más seria',
          'Porque los cursos son baratos',
          'No tiene importancia',
        ],
        ok: 0,
        pista: 'Piensa a quién le beneficia el titular.',
      },
      {
        tipo: 'evalua',
        q: '¿Se puede decir que el 90% de los estudiantes de Bolivia prefiere lo virtual?',
        ops: [
          'No: 20 seguidores de una sola página no representan a todos los estudiantes',
          'Sí: 18 de 20 es el 90%',
          'Sí: lo publicó una página',
          'No: porque 18 de 20 no es el 90%',
        ],
        ok: 0,
        pista: 'La cuenta está bien hecha; el problema es a quiénes se preguntó.',
      },
    ],
  },
  {
    id: 'l-incendios',
    nivel: 'L',
    titulo: 'El humo de cada año',
    texto:
      'Cada año, entre julio y octubre, el humo de los incendios llega a ciudades del oriente boliviano. Muchos empiezan como chaqueo: quemar el monte para limpiar el terreno y sembrar. En 2019 los incendios arrasaron millones de hectáreas en la Chiquitanía. Un productor dice: «Sin chaqueo no puedo sembrar; no tengo maquinaria». Una bióloga responde: «El fuego se escapa con el viento seco y destruye bosques que tardan décadas en volver». Ambos describen un problema real; la pregunta es cómo sembrar sin perder el bosque.',
    preguntas: [
      {
        tipo: 'localiza',
        q: '¿Qué es el chaqueo, según el texto?',
        ops: [
          'Quemar el monte para limpiar el terreno y sembrar',
          'Un tipo de árbol de la Chiquitanía',
          'Apagar incendios con agua',
          'Una máquina para sembrar',
        ],
        ok: 0,
        pista: 'Lo explican los dos puntos de la segunda oración.',
      },
      {
        tipo: 'infiere',
        q: '¿Qué razón da el productor para hacer chaqueo?',
        ops: [
          'No tiene maquinaria para limpiar el terreno',
          'Le gusta el humo',
          'Quiere destruir el bosque',
          'Se lo pide la bióloga',
        ],
        ok: 0,
        pista: 'Lee la cita del productor completa.',
      },
      {
        tipo: 'evalua',
        q: '¿Qué hace el autor con las dos opiniones?',
        ops: [
          'Reconoce que ambas tienen razón y plantea la pregunta de fondo',
          'Le da la razón solo al productor',
          'Le da la razón solo a la bióloga',
          'Dice que ninguna importa',
        ],
        ok: 0,
        pista: 'Mira la última oración: «Ambos describen…».',
      },
    ],
  },
  {
    id: 'l-pasaje',
    nivel: 'L',
    titulo: 'El pasaje: dos miradas',
    texto:
      'FUENTE 1 (dirigente de choferes): «El combustible, los repuestos y las llantas cuestan más que hace tres años. Con el pasaje actual no cubrimos el mantenimiento; pedimos subir 50 centavos.» FUENTE 2 (presidenta de una junta vecinal): «Una familia con tres hijos que van al colegio gasta en pasajes más de lo que gasta en pan. Si sube el pasaje, que se mejore el servicio: muchos minibuses no respetan las paradas ni el pasaje estudiantil.»',
    preguntas: [
      {
        tipo: 'localiza',
        q: '¿Cuánto piden subir los choferes?',
        ops: ['50 centavos', '1 boliviano', '3 bolivianos', 'Nada'],
        ok: 0,
        pista: 'Está al final de la fuente 1.',
      },
      {
        tipo: 'infiere',
        q: '¿En qué condición aceptaría la presidenta de la junta una subida?',
        ops: [
          'Si se mejora el servicio',
          'Si bajan las llantas',
          'Nunca, de ninguna forma',
          'Si suben también el pan',
        ],
        ok: 0,
        pista: 'Busca la oración que empieza con «Si sube el pasaje».',
      },
      {
        tipo: 'evalua',
        q: '¿Qué conclusión integra mejor las dos fuentes?',
        ops: [
          'Los choferes tienen más costos y las familias gastan mucho: un acuerdo debería atender ambas cosas',
          'Los choferes mienten sobre sus costos',
          'Las familias deben caminar más',
          'El pasaje estudiantil debe eliminarse',
        ],
        ok: 0,
        pista: 'Una buena síntesis toma algo de cada fuente sin inventar.',
      },
    ],
  },
  {
    id: 'l-ciencia',
    nivel: 'L',
    titulo: '¿Funciona el mate de coca para la altura?',
    texto:
      'Mucha gente que llega a La Paz toma mate de coca para el «sorojchi», el mal de altura. Un visitante escribe en internet: «Lo tomé y al día siguiente me sentí bien: ¡funciona!». Sin embargo, la mayoría de las personas también mejora sola en uno o dos días, mientras el cuerpo se acostumbra. Para saber si el mate ayuda de verdad, habría que comparar dos grupos parecidos de viajeros: unos que lo toman y otros que no, y ver si a los primeros les va mejor.',
    preguntas: [
      {
        tipo: 'localiza',
        q: '¿Qué es el «sorojchi», según el texto?',
        ops: ['El mal de altura', 'Un tipo de mate', 'Un barrio de La Paz', 'Un viajero'],
        ok: 0,
        pista: 'Está explicado en la primera oración.',
      },
      {
        tipo: 'infiere',
        q: '¿Por qué la experiencia del visitante no prueba que el mate funcione?',
        ops: [
          'Porque quizá se habría sentido bien igual, sin el mate',
          'Porque escribió en internet',
          'Porque el mate de coca es caro',
          'Porque no vive en La Paz',
        ],
        ok: 0,
        pista: 'Lee la oración que empieza con «Sin embargo».',
      },
      {
        tipo: 'evalua',
        q: '¿Qué forma de averiguarlo propone el texto?',
        ops: [
          'Comparar viajeros que lo toman con viajeros que no',
          'Preguntarle a un solo viajero',
          'Tomar más mate',
          'Leer más comentarios en internet',
        ],
        ok: 0,
        pista: 'La última oración describe un experimento con dos grupos.',
      },
    ],
  },
]
