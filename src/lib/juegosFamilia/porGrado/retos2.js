// Mini retos de 2 minutos para la familia: cinco por aprendizaje fundamental
// de Primaria (Anexo 1, Matemática y Comunicación y Lenguajes). Escritos a mano,
// sin IA en la app: el papá los lee en voz alta y el niño los resuelve con el
// cuerpo o con cosas de la casa, para que no todo sea pantalla. `respuesta` y
// `ayuda` son opcionales: los retos abiertos no tienen una sola respuesta.
// Los de 2.° de Primaria: se bajan con el grado (porGrado.js).
export const RETOS = {
  'mat-2-n-f0': [
    {
      titulo: 'El minibús de la mañana',
      texto: 'En el minibús iban 15 personas y subieron 8 más. ¿Cuántas personas van ahora?',
      respuesta: '23',
    },
    {
      titulo: 'Marraquetas para la vecina',
      texto:
        'Papá compró 24 marraquetas y le regaló 9 a la vecina. ¿Cuántas marraquetas le quedan?',
      respuesta: '15',
    },
    {
      titulo: '¡Salta la respuesta!',
      texto: '¿Cuánto es 13 menos 7? Salta tantas veces como la respuesta.',
      respuesta: '6 saltos',
    },
    {
      titulo: 'Problema del mercado',
      texto:
        'Inventa un problema de sumar o restar sobre el mercado o la cancha y pregúntaselo a mamá. ¿Su respuesta está bien?',
      ayuda: 'Que diga los datos y la pregunta; si se equivoca usted, que lo explique.',
    },
    {
      titulo: 'Las gradas',
      texto: 'Subes 12 gradas y luego bajas 5. ¿En qué grada te quedaste?',
      respuesta: 'En la grada 7',
    },
  ],
  'mat-2-n-f1': [
    {
      titulo: '¡Saltos de dos en dos!',
      texto: 'Da 5 saltos y en cada uno cuenta de 2 en 2. ¿A qué número llegaste?',
      respuesta: '10',
    },
    {
      titulo: 'Patas de llama',
      texto: 'En el corral hay 3 llamas y cada una tiene 4 patas. ¿Cuántas patas hay en total?',
      respuesta: '12',
    },
    {
      titulo: 'Repartiendo salteñas',
      texto:
        'Mamá tiene 8 salteñas para 4 personas. Si a todos les toca igual, ¿cuántas recibe cada uno?',
      respuesta: '2 salteñas',
    },
    {
      titulo: 'Manos de la familia',
      texto:
        'Cuenta de 2 en 2 las manos de todas las personas que están ahora en la casa. ¿Cuántas manos hay?',
      ayuda: 'Es el número de personas por 2. Que cuente «2, 4, 6…» señalando a cada uno.',
    },
    {
      titulo: 'Grupos de aplausos',
      texto: 'Aplaude 5 veces y descansa. Haz 3 grupos así. ¿Cuántos aplausos diste en total?',
      respuesta: '15',
    },
  ],
  'mat-2-g-f0': [
    {
      titulo: 'Las esquinas de la puerta',
      texto:
        'Toca con el dedo cada esquina (vértice) de la puerta y recorre sus lados. ¿Cuántos vértices y cuántos lados tiene?',
      respuesta: '4 vértices y 4 lados',
    },
    {
      titulo: '¿Qué cuerpo soy?',
      texto: 'Tengo 6 caras cuadradas iguales, como un dado. ¿Qué cuerpo geométrico soy?',
      respuesta: 'El cubo',
    },
    {
      titulo: '¿Rueda o no rueda?',
      texto:
        'Señala algo de la casa con forma de cilindro, como una lata o un vaso. ¿Puede rodar? ¿Qué forma tienen sus caras de arriba y abajo?',
      respuesta: 'Sí rueda; sus caras son círculos',
    },
    {
      titulo: 'Describe sin decir',
      texto:
        'Piensa en una figura y descríbela sin decir su nombre: cuántos lados, cuántas puntas, si es redonda. ¡Papá adivina!',
      ayuda: 'Escuche si usa las palabras «lados» y «vértices».',
    },
    {
      titulo: 'Tu cuarto es una caja',
      texto:
        'Tu cuarto es como una caja gigante. Cuenta sus caras señalando el piso, el techo y las paredes. ¿Cuántas son?',
      respuesta: '6 caras: piso, techo y 4 paredes',
    },
  ],
  'mat-2-g-f1': [
    {
      titulo: '¿Cuánto mide un metro?',
      texto:
        'Abre los brazos dejando entre tus manos lo que crees que mide 1 metro. ¿Te pasaste o te faltó?',
      ayuda: 'Un metro es casi lo que hay de su nariz a la punta de su mano con el brazo estirado.',
    },
    {
      titulo: '¿Metro o centímetro?',
      texto:
        '¿Con qué medirías el largo de la cancha: metros o centímetros? ¿Y el largo de tu dedo?',
      respuesta: 'La cancha en metros; el dedo en centímetros',
    },
    {
      titulo: 'Lo más chiquitito',
      texto:
        'Junta tu pulgar y tu índice dejando un espacio de 1 milímetro. Mira alrededor: ¿qué cosa es así de delgada?',
      ayuda: 'Valen un cabello, una hoja o el borde de una moneda: cosas muy finitas.',
    },
    {
      titulo: '¡Salto de campeón!',
      texto: 'Un metro tiene 100 centímetros. Si saltas 2 metros, ¿cuántos centímetros saltaste?',
      respuesta: '200 centímetros',
    },
    {
      titulo: '¿Qué mide más?',
      texto: '¿Qué es más largo: 50 centímetros o 1 metro? ¿Y 10 milímetros o 1 centímetro?',
      respuesta: '1 metro; 10 milímetros y 1 centímetro miden igual',
    },
  ],
  'mat-2-e-f0': [
    {
      titulo: '¿Cuál es la regla?',
      texto: 'Escucha: 5, 10, 15, 20… ¿De cuánto en cuánto va? ¿Qué número sigue?',
      respuesta: 'De 5 en 5; sigue 25',
    },
    {
      titulo: 'Bajando de dos en dos',
      texto:
        'Agáchate un poquito con cada número: 30, 28, 26… hasta llegar a 20. ¿De cuánto en cuánto bajaste?',
      respuesta: 'De 2 en 2',
    },
    {
      titulo: 'Arriba, arriba, abajo',
      texto:
        'Haz esta serie: brazos arriba, brazos arriba, sentadilla, y vuelve a empezar. Explica con tus palabras cómo se repite.',
      respuesta: 'Dos veces brazos arriba y una sentadilla, y se repite',
    },
    {
      titulo: '¡Encuentra el error!',
      texto: 'Papá dice: 10, 20, 30, 45, 50. ¿Qué número está mal? ¿Cuál debía ir?',
      respuesta: 'El 45; debía ir el 40',
    },
    {
      titulo: 'La regla secreta',
      texto:
        'Inventa una serie de números con una regla secreta. Dile 4 números a mamá: ella adivina la regla y el que sigue.',
      ayuda: 'Pida que explique su regla al final: «va de … en …».',
    },
  ],
  'mat-2-e-f1': [
    {
      titulo: 'La tabla de las mandarinas',
      texto:
        'Imagina una tabla: el lunes se comieron 3 mandarinas, el martes 5 y el miércoles 2. ¿Qué día se comió más? ¿Cuántos en total?',
      respuesta: 'El martes; 10 mandarinas',
    },
    {
      titulo: 'Barras con el cuerpo',
      texto:
        'Tu brazo es una barra: mano en la cintura son 2 goles, en el hombro 4 y sobre la cabeza 6. Mamá dice goles, ¡tú muestras la barra!',
      ayuda: 'Diga 2, 4 o 6 en desorden y vea si sube la mano a la altura correcta.',
    },
    {
      titulo: 'Pictograma del mercado',
      texto:
        'En un pictograma cada carita vale 2 personas. Si hay 4 caritas, ¿cuántas personas son?',
      respuesta: '8 personas',
    },
    {
      titulo: '¿Quién ganó el torneo?',
      texto:
        'En la tabla del torneo, el equipo Cóndor tiene 7 puntos y el equipo Puma tiene 4. ¿Quién ganó y por cuántos puntos?',
      respuesta: 'Cóndor, por 3 puntos',
    },
    {
      titulo: 'Datos de mi casa',
      texto:
        'Cuenta en voz alta las ventanas y las puertas de tu casa. Luego hazle a mamá una pregunta con tus datos.',
      ayuda: 'Por ejemplo: «¿Hay más ventanas o más puertas? ¿Cuántas más?»',
    },
  ],
  'cyl-2-co-f0': [
    {
      titulo: 'Tres pasos seguidos',
      texto: 'Escucha y hazlo en orden: toca la ventana, da tres aplausos y siéntate en el piso.',
      ayuda: 'Diga la instrucción una sola vez y fíjese que respete el orden.',
    },
    {
      titulo: 'El zorro y las papas',
      texto:
        'Escucha: «Un zorro fue al mercado, compró papas y se le cayeron en el minibús.» ¿Dónde se le cayeron las papas?',
      respuesta: 'En el minibús',
    },
    {
      titulo: '¿Qué pasó después?',
      texto:
        'Escucha: «Juana se despertó, se lavó la cara y fue a la escuela.» ¿Qué hizo justo después de despertarse?',
      respuesta: 'Se lavó la cara',
    },
    {
      titulo: 'Sándwich imaginario',
      texto:
        'Papá dice una receta de 3 pasos para un sándwich imaginario. Escucha todo y luego hazlo con mímica, en orden.',
      ayuda: 'Por ejemplo: corta el pan, pon el queso, tápalo. Dígalo todo antes de que empiece.',
    },
    {
      titulo: 'Cuéntalo otra vez',
      texto:
        'Mamá te cuenta algo cortito que hizo ayer. Escucha bien y vuelve a contarlo con tus palabras.',
      ayuda: 'Que conserve el inicio, lo que pasó y el final.',
    },
  ],
  'cyl-2-eo-f0': [
    {
      titulo: 'Primero, después, al final',
      texto:
        'Cuéntame qué hiciste esta mañana usando las palabras «primero», «después» y «al final».',
      ayuda: 'Que las acciones vayan en el orden en que pasaron.',
    },
    {
      titulo: 'Pasó en la escuela',
      texto:
        'Cuéntame algo divertido que pasó en tu escuela esta semana. ¿Dónde estabas, con quién y qué pasó?',
      ayuda: 'Si se pierde, ayúdele con preguntas: «¿Y luego qué pasó?»',
    },
    {
      titulo: 'El mejor paseo',
      texto:
        'Cuéntame un paseo que recuerdes: a la cancha, al mercado o a la casa de la abuela. Desde que salieron hasta que volvieron.',
      ayuda: 'Que tenga un inicio, lo que pasó y cómo terminó.',
    },
    {
      titulo: '¡Noticia de último momento!',
      texto:
        'Eres periodista de la tele. Cuenta como noticia lo que cenó la familia ayer y quién cocinó, en orden.',
      ayuda: 'Que empiece con un saludo de periodista y cuente los hechos en orden.',
    },
    {
      titulo: 'La llama perdida',
      texto:
        'Yo empiezo: «Una llama se perdió en la ciudad…». Tú cuentas qué pasó después y cómo terminó.',
      ayuda: 'Que la historia tenga un final y que no salte de una idea a otra sin conectar.',
    },
  ],
  'cyl-2-fl-f0': [
    {
      titulo: 'Locutor de radio',
      texto:
        'Lee en voz alta como locutor de radio: «Hoy es un día soleado en La Paz. Los niños juegan en la cancha.»',
      ayuda: 'Que haga una pausa en el punto y no lea sílaba por sílaba.',
    },
    {
      titulo: 'Más rápido sin tropezar',
      texto:
        'Lee: «El abuelo vende choclos en la feria. Los choclos están calientes.» Ahora léelo otra vez más rápido, sin equivocarte.',
      ayuda: 'La segunda lectura debe salir más suelta, sin perder palabras.',
    },
    {
      titulo: '¡Lee con emoción!',
      texto:
        'Lee con mucha alegría: «¡Ganamos el partido! ¡Qué feliz estoy!» Ahora léelo con voz triste.',
      ayuda: 'Los signos de exclamación piden emoción: que la voz cambie.',
    },
    {
      titulo: 'Trabalenguas',
      texto: 'Lee despacio y luego rápido: «Tres tristes tigres tragaban trigo en un trigal.»',
      ayuda: 'Primero que lo lea bien despacio; la velocidad viene después.',
    },
    {
      titulo: 'Lectura a coro',
      texto:
        'Lee junto con mamá, al mismo tiempo: «La luna sale de noche. Las estrellas brillan en el cielo.»',
      ayuda: 'Lea a su ritmo, ni muy rápido ni muy lento, para que su hijo le siga.',
    },
  ],
  'cyl-2-cl-f0': [
    {
      titulo: '¿Dónde jugaron?',
      texto: 'Lee: «Rosa y su hermano jugaron fútbol en la cancha del barrio.» ¿Dónde jugaron?',
      respuesta: 'En la cancha del barrio',
    },
    {
      titulo: '¿Quiénes venden?',
      texto: 'Lee: «Don Pedro y doña Elena venden fruta en el mercado.» ¿Quiénes venden fruta?',
      respuesta: 'Don Pedro y doña Elena',
    },
    {
      titulo: 'La mochila olvidada',
      texto: 'Lee: «Luis subió al minibús y se olvidó su mochila en el asiento.» ¿Qué olvidó Luis?',
      respuesta: 'Su mochila',
    },
    {
      titulo: 'Las tres preguntas',
      texto:
        'Lee: «En el patio, la abuela tejió una chompa para Mateo.» ¿Dónde pasó? ¿Quién la tejió? ¿Qué tejió?',
      respuesta: 'En el patio; la abuela; una chompa',
    },
    {
      titulo: '¡Ahora pregunto yo!',
      texto:
        'Lee: «Por la tarde, Sofía y su perro corrieron en el parque.» Ahora hazle tú a papá una pregunta con «dónde», «quiénes» o «qué».',
      ayuda: 'Responda mal a propósito una vez, a ver si su hijo lo corrige mirando el texto.',
    },
  ],
  'cyl-2-pt-f0': [
    {
      titulo: 'Mi animal favorito',
      texto:
        'Dicta 3 oraciones sobre tu animal favorito, como si las escribieras: cómo es, qué come y dónde vive.',
      ayuda: 'Cuente las oraciones con los dedos: que sean 3 y que hablen del mismo animal.',
    },
    {
      titulo: 'Oración en el aire',
      texto:
        'Escribe en el aire, palabra por palabra, una oración sobre tu comida favorita. ¡No olvides el punto al final!',
      ayuda: 'Que diga cada palabra mientras la escribe y marque el punto con el dedo.',
    },
    {
      titulo: 'Palabras desordenadas',
      texto:
        'Ordena estas palabras para formar una oración con sentido: «come – mi – pan – hermano».',
      respuesta: 'Mi hermano come pan',
    },
    {
      titulo: 'Cartita para la abuela',
      texto:
        'Dicta a mamá una cartita para la abuela: un saludo, una noticia tuya y una despedida.',
      ayuda: 'Que la carta tenga las tres partes y que la noticia sea una oración completa.',
    },
    {
      titulo: '¡Agranda la oración!',
      texto:
        'Empieza con «El perro corre.» Agrega dónde, cómo o cuándo corre para hacer la oración más larga.',
      ayuda: 'Por ejemplo: «El perro corre rápido en el patio por la tarde.»',
    },
  ],
  'cyl-2-go-f0': [
    {
      titulo: 'Pausa en la coma',
      texto:
        'Lee haciendo una pausita en cada coma: «Compré papa, arroz, fideo y queso.» ¿Cuántas comas hay?',
      respuesta: '2 comas',
    },
    {
      titulo: '¿Coma o punto?',
      texto:
        'Lee: «Tengo un gato, un loro y una llama. Los quiero mucho.» ¿Cuántas comas y cuántos puntos hay?',
      respuesta: '1 coma y 2 puntos',
    },
    {
      titulo: 'Ciudades de Bolivia',
      texto:
        'Nombra tres ciudades de Bolivia. Escribe en el aire la primera letra de cada una: ¿mayúscula o minúscula?',
      respuesta: 'Con mayúscula',
    },
    {
      titulo: 'Punto con la nariz',
      texto:
        'Mamá dice una oración larga. En cada pausa haz «coma» con una sentadilla; cuando termine, toca tu nariz: ¡punto!',
      ayuda: 'Diga, por ejemplo: «Fuimos a la feria, compramos fruta y volvimos a casa.»',
    },
    {
      titulo: 'Corrige a papá',
      texto:
        'Papá escribiría: «hoy fui al mercado con mi tía rosa». ¿Qué palabras deben llevar mayúscula?',
      respuesta: 'Hoy y Rosa',
    },
  ],
}
