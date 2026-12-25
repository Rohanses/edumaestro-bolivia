// Mini retos de 2 minutos para la familia: cinco por aprendizaje fundamental
// de Primaria (Anexo 1, Matemática y Comunicación y Lenguajes). Escritos a mano,
// sin IA en la app: el papá los lee en voz alta y el niño los resuelve con el
// cuerpo o con cosas de la casa, para que no todo sea pantalla. `respuesta` y
// `ayuda` son opcionales: los retos abiertos no tienen una sola respuesta.
// Los de 3.° de Primaria: se bajan con el grado (porGrado.js).
export const RETOS = {
  'mat-3-n-f0': [
    {
      titulo: '¡Aplausos que multiplican!',
      texto:
        'Aplaude 3 veces, y repite eso 4 veces seguidas. ¿Cuántos aplausos diste en total? Dilo como multiplicación.',
      respuesta: '4 × 3 = 12 aplausos',
      ayuda: 'Que no cuente uno por uno: que diga «4 veces 3».',
    },
    {
      titulo: 'Salteñas para todos',
      texto:
        'En la mesa hay 6 platos y en cada plato van 3 salteñas. ¿Cuántas salteñas necesitamos?',
      respuesta: '18 salteñas (6 × 3)',
    },
    {
      titulo: 'Repartimos bolivianos',
      texto:
        'Mamá tiene 20 bolivianos y los reparte por igual entre 4 hijos. ¿Cuánto recibe cada uno?',
      respuesta: '5 bolivianos (20 ÷ 4)',
      ayuda: 'Puede comprobarlo al revés: 4 × 5 = 20.',
    },
    {
      titulo: 'Patas a la vista',
      texto:
        'Mira las sillas de esta habitación. Si cada silla tiene 4 patas, ¿cuántas patas hay en total? Calcúlalo sin contarlas una por una.',
      ayuda: 'Que multiplique: número de sillas × 4.',
    },
    {
      titulo: '¡Tú eres el profe!',
      texto:
        'Ahora tú le preguntas a papá una multiplicación de la tabla del 5. ¿Respondió bien? Revísalo tú.',
      ayuda: 'Equivóquese a propósito una vez y vea si su hijo lo corrige.',
    },
  ],
  'mat-3-n-f1': [
    {
      titulo: 'La marraqueta partida',
      texto:
        'Una marraqueta se parte en 4 pedazos iguales. Tú comes 1/4 y tu hermano 2/4. ¿Qué parte se comieron entre los dos?',
      respuesta: '3/4 de la marraqueta',
    },
    {
      titulo: 'Fracciones en tu mano',
      texto:
        'Levanta 3 de los 5 dedos de una mano. ¿Qué fracción levantaste? Ahora baja un dedo: ¿qué fracción queda arriba?',
      respuesta: '3/5; al bajar uno quedan 2/5 (3/5 − 1/5)',
    },
    {
      titulo: '¿Cuánta torta queda?',
      texto:
        'Una torta de cumpleaños tiene 8 porciones iguales. La familia se comió 5/8. ¿Qué parte de la torta queda?',
      respuesta: '3/8 de la torta',
    },
    {
      titulo: '¡Camino a la puerta!',
      texto:
        'Imagina que de aquí a la puerta hay 6 pasos. Camina 2/6 del camino y después 3/6 más. ¿Qué parte caminaste? ¿Cuánto falta?',
      respuesta: 'Caminó 5/6; falta 1/6',
      ayuda: 'Que dé los pasos de verdad: 2 pasos, luego 3 pasos.',
    },
    {
      titulo: 'Inventa tu problema',
      texto:
        'Piensa en una torta cortada en partes iguales y hazle a mamá una suma o resta de fracciones con esa torta. Luego revisa su respuesta.',
      ayuda: 'Las dos fracciones deben tener el mismo número abajo (denominador).',
    },
  ],
  'mat-3-g-f0': [
    {
      titulo: 'La puerta es una figura',
      texto:
        'Mira la puerta de esta habitación. ¿Qué figura tiene? ¿Cuántos lados y cuántas esquinas (vértices) tiene?',
      respuesta: 'Un rectángulo: 4 lados y 4 vértices',
    },
    {
      titulo: 'Triángulo con los dedos',
      texto:
        'Junta tus pulgares y tus índices para formar un triángulo. ¿Cuántos lados tiene? ¿Y cuántas puntas o vértices?',
      respuesta: '3 lados y 3 vértices',
    },
    {
      titulo: '¡Adivina quién soy!',
      texto: 'Soy un cuerpo con 6 caras cuadradas, todas iguales, como un dado. ¿Quién soy?',
      respuesta: 'El cubo',
    },
    {
      titulo: 'Dibuja en el aire',
      texto:
        'Dibuja en el aire con tu dedo un círculo y después un cuadrado. ¿Cuál de los dos no tiene esquinas? ¿Cuál tiene lados rectos?',
      respuesta: 'El círculo no tiene esquinas; el cuadrado tiene lados rectos',
    },
    {
      titulo: 'Pistas de figuras',
      texto:
        'Piensa en una figura en secreto. Dale pistas a papá (cuántos lados, cuántas esquinas) hasta que adivine cuál es.',
      ayuda: 'Fíjese en que use las palabras «lado» y «vértice» o «esquina».',
    },
  ],
  'mat-3-g-f1': [
    {
      titulo: '¿Cuántos pasos a la puerta?',
      texto:
        'Primero adivina cuántos pasos hay de aquí hasta la puerta. Luego camínalos contando. ¿Te acercaste?',
      ayuda: 'Lo importante es que estime antes de medir y compare después.',
    },
    {
      titulo: 'Brazo contra pierna',
      texto:
        '¿Qué es más largo: tu brazo o tu pierna? Primero piensa, luego mídelos con cuartas de tu mano.',
      ayuda: 'Que use siempre la misma cuarta (la mano abierta) para comparar.',
    },
    {
      titulo: 'Ventana o puerta',
      texto:
        'Mira una ventana y la puerta. ¿Cuál es más alta? ¿Cuál es más ancha? Explica cómo lo sabes.',
      ayuda: 'Puede comparar con su propio cuerpo: «la ventana me llega a…».',
    },
    {
      titulo: '¿Centímetros o metros?',
      texto: '¿Qué medirías en centímetros y qué en metros: tu dedo meñique o la cancha de fútbol?',
      respuesta: 'El dedo en centímetros; la cancha en metros',
    },
    {
      titulo: '¡Fila de la familia!',
      texto: 'Ordena a las personas de la casa del más alto al más bajito. ¿Quién está al medio?',
      ayuda: 'Si están juntos, que los ponga espalda con espalda para comprobar.',
    },
  ],
  'mat-3-e-f0': [
    {
      titulo: '¡Aplauso, aplauso, salto!',
      texto:
        'Haz esta serie: aplauso, aplauso, salto. Repítela 3 veces. Si siguiéramos, ¿qué viene después del último salto?',
      respuesta: 'Un aplauso',
    },
    {
      titulo: 'De cinco en cinco',
      texto: 'Continúa la serie: 5, 10, 15, 20… ¿Cuáles son los tres números que siguen?',
      respuesta: '25, 30, 35',
    },
    {
      titulo: 'Pasos de dos en dos',
      texto: 'Camina diciendo un número en cada paso, de 2 en 2, desde el 2 hasta el 20.',
      respuesta: '2, 4, 6, 8, 10, 12, 14, 16, 18, 20',
    },
    {
      titulo: 'La serie que baja',
      texto: 'Mira esta serie: 30, 27, 24, 21… ¿Qué número sigue? ¿Cuál es el truco?',
      respuesta: '18; cada vez resta 3',
    },
    {
      titulo: 'Tu serie de gestos',
      texto:
        'Inventa una serie con gestos, por ejemplo cabeza, hombros, cabeza, hombros. Hazla 2 veces y mamá debe continuarla.',
      ayuda: 'La serie debe repetirse siempre igual para que sea un patrón.',
    },
  ],
  'mat-3-e-f1': [
    {
      titulo: 'Barras de salteñas',
      texto:
        'Imagina un gráfico de barras: el lunes se vendieron 3 salteñas, el martes 5 y el miércoles 2. ¿Qué día se vendió más? ¿Y menos?',
      respuesta: 'Más el martes; menos el miércoles',
    },
    {
      titulo: '¿Fútbol o básquet?',
      texto:
        'En un gráfico, la barra del fútbol llega hasta 6 niños y la del básquet hasta 4. ¿Cuántos niños más eligieron fútbol?',
      respuesta: '2 niños más (6 − 4)',
    },
    {
      titulo: '¡Votación familiar!',
      texto:
        'Que cada persona de la casa levante la mano: primero los que prefieren té, luego los que prefieren café. ¿Qué ganó y por cuántos?',
      ayuda: 'Que cuente cada grupo y reste para decir la diferencia.',
    },
    {
      titulo: 'Pictograma de llamas',
      texto:
        'En un pictograma, cada dibujo de llama vale 2 llamas. Don Juan tiene 4 dibujos. ¿Cuántas llamas tiene de verdad?',
      respuesta: '8 llamas (4 × 2)',
    },
    {
      titulo: 'Barras en el aire',
      texto:
        'Papá marca con la mano tres alturas distintas, como barras. Dile cuál es la más alta, cuál la más baja y cuál está al medio.',
      ayuda: 'Ponga las manos a alturas claramente distintas; luego cambien de papel.',
    },
  ],
  'cyl-3-co-f0': [
    {
      titulo: '¿De qué se trató?',
      texto:
        'Papá te cuenta en 4 frases qué hizo hoy. Tú dile en una sola frase de qué se trató todo.',
      ayuda: 'Que no repita todo: que diga lo más importante.',
    },
    {
      titulo: 'La llama Lucha',
      texto:
        'Escucha: «La llama Lucha se perdió en el cerro. Sus amigas la llamaron toda la tarde y al fin volvió al corral.» ¿De qué trata?',
      ayuda:
        'Idea central: una llama que se perdió y volvió. Los detalles (el cerro, la tarde) no son lo principal.',
    },
    {
      titulo: 'Ponle un título',
      texto:
        'Mamá te cuenta un recuerdo de cuando era niña. Escucha bien y ponle un título que diga lo más importante.',
      ayuda: 'Un buen título resume la historia en pocas palabras.',
    },
    {
      titulo: '¡Salta o aplaude!',
      texto:
        'Papá dirá frases. Si la frase habla de comida, salta. Si habla de animales, aplaude. ¡Escucha bien!',
      ayuda: 'Ej.: «En el mercado compramos papa» (salto); «El cóndor vuela alto» (aplauso).',
    },
    {
      titulo: '¿Cuál no va?',
      texto:
        'Papá dirá cuatro frases sobre un mismo tema, pero una no tiene nada que ver. Descubre cuál sobra.',
      ayuda: 'Ej.: tres frases sobre la cancha y una sobre la lluvia.',
    },
  ],
  'cyl-3-eo-f0': [
    {
      titulo: 'Fruta misteriosa',
      texto:
        'Describe una fruta del mercado: su color, su forma y su sabor, pero sin decir su nombre. ¿Mamá adivina cuál es?',
      ayuda: 'Pídale palabras precisas: «redonda», «ácida», «jugosa».',
    },
    {
      titulo: 'Tu día de ayer',
      texto:
        'Cuenta lo que hiciste ayer, desde que te levantaste hasta que te dormiste. Di por lo menos 4 cosas en orden.',
      ayuda: 'Que las acciones vayan en el orden en que pasaron.',
    },
    {
      titulo: 'Tres palabras para algo',
      texto: 'Elige algo que veas en esta habitación y dilo con 3 palabras que cuenten cómo es.',
      ayuda: 'Busque palabras que describan: tamaño, color, textura, uso.',
    },
    {
      titulo: '¡Aventura en el mercado!',
      texto:
        'Narra una aventura en el mercado como si te hubiera pasado a ti, con muchos detalles: qué viste, qué oíste, qué pasó.',
      ayuda: 'Que cuente quién estaba, dónde y qué pasó al final.',
    },
    {
      titulo: '¿Cómo es la abuela?',
      texto:
        'Describe a la abuela o a otra persona de la familia: cómo es por fuera y cómo es su forma de ser.',
      ayuda: 'Que diga algo de su aspecto y algo de su carácter.',
    },
  ],
  'cyl-3-fl-f0': [
    {
      titulo: '¡Lee como en la radio!',
      texto:
        'Lee en voz alta, como locutor: «Hoy en el mercado hay papa, chuño, habas y queso fresco.»',
      ayuda: 'Que no se salte palabras y haga una pequeña pausa en cada coma.',
    },
    {
      titulo: 'Pregunta y exclamación',
      texto: 'Lee con la voz correcta: «¿Quién se comió mi salteña?» y luego «¡Qué rica estaba!»',
      ayuda: 'La pregunta sube al final; la exclamación va con emoción.',
    },
    {
      titulo: 'Tres lecturas',
      texto:
        'Lee esta frase tres veces, cada vez más suelta: «El minibús rojo sube despacio por la calle empinada.»',
      ayuda: 'La tercera lectura debe salir sin trabarse.',
    },
    {
      titulo: '¡Trabalenguas!',
      texto:
        'Lee sin trabarte: «Pablito clavó un clavito en la calva de un calvito.» ¿Puedes un poco más rápido?',
      ayuda: 'Primero despacio y bien pronunciado; la rapidez viene después.',
    },
    {
      titulo: 'Una frase, tres caras',
      texto:
        'Lee «Mañana vamos a la cancha» tres veces: primero feliz, luego triste y al final asustado.',
      ayuda: 'Fíjese en que cambie el tono de voz, no sólo la cara.',
    },
  ],
  'cyl-3-cl-f0': [
    {
      titulo: 'Título para las llamas',
      texto:
        'Lee: «Las llamas viven en el altiplano. Su lana abriga mucho y con ella se tejen chompas.» Ponle un título que lo resuma.',
      ayuda: 'Un buen título habla de las llamas, no sólo de las chompas.',
    },
    {
      titulo: 'El detalle escondido',
      texto:
        'Lee: «Rosa compró dos marraquetas y un queso para el té de la abuela.» ¿Cuántas marraquetas compró y para quién?',
      respuesta: 'Dos marraquetas, para el té de la abuela',
    },
    {
      titulo: '¿Principal o detalle?',
      texto:
        'Lee: «Los perros ayudan a las personas. Algunos cuidan la casa y otros guían a personas ciegas.» ¿Cuál es la idea principal?',
      respuesta: 'Los perros ayudan a las personas',
      ayuda: 'Cuidar la casa y guiar a ciegos son los detalles.',
    },
    {
      titulo: '¡Salta si es verdad!',
      texto:
        'Lee: «Juan llegó tarde porque el minibús se quedó sin gasolina.» Salta si es verdad: «Juan llegó temprano». Aplaude si es verdad: «El minibús tuvo un problema».',
      respuesta: 'No salta (llegó tarde); sí aplaude',
    },
    {
      titulo: 'Tú preguntas a papá',
      texto:
        'Lee en voz alta: «En la feria de Alasitas, Ana compró una casita pequeña para la suerte.» Ahora hazle a papá una pregunta sobre lo que leíste.',
      ayuda: 'Responda; si la pregunta es muy fácil, anímelo a preguntar el porqué.',
    },
  ],
  'cyl-3-pt-f0': [
    {
      titulo: 'Mensaje en la palma',
      texto:
        'Escribe con tu dedo en la palma de mamá una oración de 3 palabras sobre tu animal favorito. ¿Ella puede leerla?',
      ayuda: 'Que escriba despacio, letra por letra, y deje espacio entre palabras.',
    },
    {
      titulo: 'Recado para la abuela',
      texto: 'Dicta a papá un recado para la abuela que tenga saludo, mensaje y despedida.',
      ayuda: 'Que estén las tres partes y en ese orden.',
    },
    {
      titulo: 'Planea tu cuento',
      texto:
        'Antes de escribir un cuento hay que organizarlo. Di en voz alta: ¿quién es el personaje, qué le pasa y cómo termina?',
      ayuda: 'Inicio, problema y final: así se organiza un texto breve.',
    },
    {
      titulo: '¡Lista en el aire!',
      texto:
        'Escribe en el aire, letra por letra, tres cosas para comprar en el mercado. Mamá las lee en voz alta.',
      ayuda: 'Si mamá no entiende una palabra, que la vuelva a escribir más grande.',
    },
    {
      titulo: 'Aviso de la tienda',
      texto:
        'Inventa un aviso para la puerta de una tienda: qué se vende, el precio y el horario. Díctaselo a papá en orden.',
      ayuda: 'Que el aviso sea corto y tenga la información más importante.',
    },
  ],
  'cyl-3-go-f0': [
    {
      titulo: '¿«Y» o «pero»?',
      texto:
        'Une estas dos ideas con una palabra: «Quería jugar fútbol… estaba lloviendo.» ¿Qué palabra va?',
      respuesta: 'pero',
    },
    {
      titulo: '¿Mayúscula o minúscula?',
      texto:
        'Escribe en el aire el nombre de tu ciudad. ¿Con qué letra empieza: mayúscula o minúscula? ¿Por qué?',
      respuesta: 'Con mayúscula, porque es un nombre propio',
    },
    {
      titulo: 'Termina con «porque»',
      texto: 'Termina esta frase con una buena razón: «Me gusta ir a la cancha porque…»',
      ayuda: 'Después de «porque» debe venir una razón, no otra idea suelta.',
    },
    {
      titulo: '¡El salto es el punto!',
      texto:
        'Di una oración completa y, cuando termines, salta: ese salto es el punto final. Luego papá dice otra y salta él.',
      ayuda: 'Una oración empieza con mayúscula y termina con punto.',
    },
    {
      titulo: 'Primero, luego, finalmente',
      texto: 'Cuéntale a mamá cómo se prepara un té usando «primero», «luego» y «finalmente».',
      ayuda: 'Que use los tres conectores y que el orden tenga sentido.',
    },
  ],
}
