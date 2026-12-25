// Mini retos de 2 minutos para la familia: cinco por aprendizaje fundamental
// de Primaria (Anexo 1, Matemática y Comunicación y Lenguajes). Escritos a mano,
// sin IA en la app: el papá los lee en voz alta y el niño los resuelve con el
// cuerpo o con cosas de la casa, para que no todo sea pantalla. `respuesta` y
// `ayuda` son opcionales: los retos abiertos no tienen una sola respuesta.
// Los de 5.° de Primaria: se bajan con el grado (porGrado.js).
export const RETOS = {
  'mat-5-n-f0': [
    {
      titulo: '¡Salta la cuenta!',
      texto: 'Resuelve 3 + 4 × 2 y da tantos saltos como el resultado. ¡Cuéntalos en voz alta!',
      respuesta: '11 saltos',
      ayuda:
        'Primero va la multiplicación (4 × 2 = 8) y después la suma. Si salta 14, sumó primero.',
    },
    {
      titulo: 'Salteñas para la familia',
      texto:
        'En la mesa hay 4 platos con 3 salteñas cada uno, y la abuela trae 5 más. ¿Cuántas salteñas hay en total?',
      respuesta: '17 salteñas (4 × 3 + 5)',
    },
    {
      titulo: 'Cuenta con la casa',
      texto:
        'Cuenta las ventanas de esta habitación, multiplica ese número por 5 y réstale 2. ¿Qué te da?',
      ayuda:
        'Verifica que primero multiplique y después reste. Ejemplo: 2 ventanas → 2 × 5 − 2 = 8.',
    },
    {
      titulo: '¡Adivina mi número!',
      texto: 'Pensé un número: lo multipliqué por 3, le sumé 4 y me dio 19. ¿Qué número pensé?',
      respuesta: '5',
      ayuda: 'Se resuelve al revés: 19 − 4 = 15 y 15 ÷ 3 = 5.',
    },
    {
      titulo: 'Tú me pones la cuenta',
      texto:
        'Invéntame una cuenta con paréntesis, una suma y una multiplicación. Yo la resuelvo y tú revisas si acerté.',
      ayuda:
        'Equivóquese a propósito alguna vez (ignore el paréntesis) para ver si su hijo lo detecta.',
    },
  ],
  'mat-5-n-f1': [
    {
      titulo: 'Media y un cuarto',
      texto:
        'Comiste media marraqueta y después un cuarto de otra igual. ¿Qué fracción de marraqueta comiste en total?',
      respuesta: '3/4',
      ayuda: '1/2 es lo mismo que 2/4; 2/4 + 1/4 = 3/4.',
    },
    {
      titulo: 'La torta de mamá',
      texto:
        'Quedaban 2/3 de una torta y mamá regaló 1/2 de la torta entera a la vecina. ¿Qué fracción de la torta queda?',
      respuesta: '1/6',
      ayuda: 'Con denominador 6: 4/6 − 3/6 = 1/6.',
    },
    {
      titulo: '¡Camina fracciones!',
      texto:
        'Imagina que el largo de la habitación es 1 entero. Camina 1/3 y luego 1/6 más. ¿Qué fracción caminaste?',
      respuesta: '1/2 (la mitad del largo)',
      ayuda: '1/3 = 2/6; 2/6 + 1/6 = 3/6 = 1/2. Que camine hasta más o menos la mitad.',
    },
    {
      titulo: '¿Qué fracción quité?',
      texto: 'A 1/2 le resté una fracción y me quedó 1/6. ¿Qué fracción resté?',
      respuesta: '1/3',
      ayuda: '1/2 = 3/6; 3/6 − 1/6 = 2/6 = 1/3.',
    },
    {
      titulo: 'Ahora pregúntame tú',
      texto:
        'Pregúntame una suma de fracciones con distinto denominador, como 1/3 + 1/4. Yo respondo y tú me corriges.',
      ayuda: 'Ejemplo: 1/3 + 1/4 = 4/12 + 3/12 = 7/12. Pídale que explique cómo lo comprobó.',
    },
  ],
  'mat-5-g-f0': [
    {
      titulo: '¡Ángulos con los brazos!',
      texto:
        'Con tus dos brazos forma un ángulo recto, después uno agudo y al final uno obtuso. ¡Rápido!',
      ayuda:
        'Recto: como una L. Agudo: más cerrado que la L. Obtuso: más abierto que la L, pero sin llegar a línea recta.',
    },
    {
      titulo: 'Cazador de líneas',
      texto:
        'Busca en esta habitación dos líneas paralelas y dos perpendiculares. Muéstramelas con el dedo.',
      ayuda:
        'Paralelas: los dos lados de la puerta. Perpendiculares: dos bordes de la ventana que forman esquina.',
    },
    {
      titulo: 'El reloj de las tres',
      texto:
        'A las 3 en punto, ¿qué ángulo forman las manecillas del reloj? ¿Cómo se llama ese ángulo?',
      respuesta: '90°, ángulo recto',
    },
    {
      titulo: 'El ángulo escondido',
      texto: 'Un triángulo tiene un ángulo de 90° y otro de 30°. ¿Cuánto mide el tercer ángulo?',
      respuesta: '60°',
      ayuda: 'Los tres ángulos de un triángulo suman 180°: 180 − 90 − 30 = 60.',
    },
    {
      titulo: '¡Gira y calcula!',
      texto:
        'Párate y gira un cuarto de vuelta; ahora gira media vuelta más. ¿Cuántos grados giraste en total?',
      respuesta: '270°',
      ayuda: 'Un cuarto de vuelta = 90°, media vuelta = 180°.',
    },
  ],
  'mat-5-g-f1': [
    {
      titulo: 'Viaje en minibús',
      texto: 'El minibús te lleva 3 kilómetros hasta la casa de tu tía. ¿Cuántos metros son?',
      respuesta: '3000 metros',
    },
    {
      titulo: '¡Salta un cuarto de minuto!',
      texto:
        'Salta sin parar mientras yo cuento un cuarto de minuto. Antes de empezar, dime: ¿cuántos segundos son?',
      respuesta: '15 segundos',
    },
    {
      titulo: 'Papas del mercado',
      texto: 'La casera te vende 2 kilos y medio de papa. ¿Cuántos gramos son?',
      respuesta: '2500 gramos',
    },
    {
      titulo: 'Medir con pasos',
      texto:
        'Mide el largo de esta habitación con pasos de unos 50 cm. ¿Cuántos metros mide más o menos?',
      ayuda:
        'Cada 2 pasos es 1 metro: 8 pasos son unos 4 metros. Lo importante es que divida entre 2.',
    },
    {
      titulo: 'Vasos de api',
      texto:
        'Una jarra tiene 1 litro y medio de api. Si cada vaso lleva 250 mililitros, ¿cuántos vasos llenas?',
      respuesta: '6 vasos',
      ayuda: '1 litro y medio = 1500 mL; 1500 ÷ 250 = 6.',
    },
  ],
  'mat-5-e-f0': [
    {
      titulo: '¡Salta la serie!',
      texto: 'Escucha: 3, 7, 11, 15… Di los dos números que siguen y da un salto por cada uno.',
      respuesta: '19 y 23',
      ayuda: 'La regla es sumar 4.',
    },
    {
      titulo: 'El número que se duplica',
      texto: 'Escucha: 2, 4, 8, 16… ¿Qué número sigue y cuál es la regla?',
      respuesta: '32; se multiplica por 2',
    },
    {
      titulo: 'Adivina mi regla',
      texto:
        'Te digo una serie: 50, 45, 40, 35. ¿Cuál es mi regla secreta? ¿Qué número llega después de 35?',
      respuesta: 'Restar 5; sigue 30',
    },
    {
      titulo: 'Tú me desafías',
      texto:
        'Invéntame una serie de 4 números con una regla secreta. Yo intento adivinar la regla.',
      ayuda: 'Revise que la regla se cumpla en todos los números. Si no, pídale que la corrija.',
    },
    {
      titulo: 'Aplauso, salto, salto',
      texto:
        'Haz este patrón: aplauso, salto, salto, aplauso, salto, salto… ¿Qué movimiento toca en el lugar 10?',
      respuesta: 'Aplauso',
      ayuda: 'El patrón se repite cada 3: aplausos en los lugares 1, 4, 7 y 10.',
    },
  ],
  'mat-5-e-f1': [
    {
      titulo: 'Gráfico de salteñas',
      texto:
        'Imagina un gráfico de barras: el lunes comimos 3 salteñas, el martes 5 y el miércoles 2. ¿Qué día se comió más y cuántos más que el miércoles?',
      respuesta: 'El martes; 3 salteñas más',
    },
    {
      titulo: '¡Barras con el cuerpo!',
      texto:
        'Sé una barra de gráfico: agáchate si es poco, párate si es regular y estira los brazos si es mucho. ¿Cuánto te gusta la fruta, la tarea y el fútbol?',
      ayuda: 'Pídale que diga qué barra quedó más alta y cuál más baja.',
    },
    {
      titulo: 'Tabla de la habitación',
      texto:
        'Cuenta en esta habitación las sillas, las ventanas y las puertas. Si fuera un gráfico de barras, ¿cuál sería la barra más alta?',
      ayuda: 'Que diga los tres números como una tabla antes de decidir la barra más alta.',
    },
    {
      titulo: 'La tienda de la esquina',
      texto:
        'En una tabla de la tienda dice: refrescos 12, jugos 8, aguas 5. ¿Cuántas bebidas se vendieron en total?',
      respuesta: '25 bebidas',
    },
    {
      titulo: 'Encuesta familiar',
      texto:
        'Pregunta a quienes estén en casa cuál es su comida favorita. Dime qué barra ganaría en un gráfico y por cuánto.',
      ayuda: 'Valore que ordene los datos y compare: «salteña tiene 2 votos más que…».',
    },
  ],
  'cyl-5-co-f0': [
    {
      titulo: '¿Hecho u opinión?',
      texto:
        'Escucha bien: «La llama vive en el altiplano». ¿Es un hecho o una opinión? ¿Cómo lo sabes?',
      respuesta: 'Hecho: se puede comprobar',
    },
    {
      titulo: '¡Salta o aplaude!',
      texto:
        'Si es hecho, salta; si es opinión, aplaude: «Bolivia tiene nueve departamentos». «Las salteñas son la mejor comida». «El Salar es aburrido».',
      respuesta: 'Salta, aplaude, aplaude',
    },
    {
      titulo: 'Tú me pruebas',
      texto: 'Dime un hecho y una opinión sobre tu escuela, en desorden. Yo adivino cuál es cuál.',
      ayuda: 'Si duda, pregúntele: «¿Eso se puede comprobar o es lo que alguien piensa?».',
    },
    {
      titulo: 'Mira por la ventana',
      texto: 'Mira por la ventana y dime un hecho y una opinión sobre lo que ves.',
      ayuda:
        'Hecho: «hay un árbol». Opinión: «el árbol es feo». Que use palabras como «creo» o «me parece» para la opinión.',
    },
    {
      titulo: 'Lo que dijo el primo',
      texto:
        'Escucha: «Las nubes están grises y seguro que hoy llueve todo el día». ¿Qué parte es un hecho y qué parte una opinión?',
      respuesta: 'Hecho: las nubes están grises. Opinión: que seguro lloverá todo el día',
    },
  ],
  'cyl-5-eo-f0': [
    {
      titulo: '¡Mini exposición!',
      texto:
        'Explícame en un minuto cómo se juega tu juego favorito: di de qué se trata, los pasos y un cierre.',
      ayuda:
        'Observe que tenga orden (inicio, desarrollo, cierre) y que use palabras como «primero», «luego», «finalmente».',
    },
    {
      titulo: 'Elige y defiende',
      texto:
        '¿Qué es mejor para la familia: un perro o un gato? Elige uno y dame dos razones con la palabra «porque».',
      ayuda: 'Valore que las razones sean claras y no se repitan.',
    },
    {
      titulo: 'Convénceme',
      texto:
        'Convénceme de ir a la cancha el domingo. Yo te pondré pegas y tú respondes con buenas razones.',
      ayuda:
        'Ponga dos objeciones (frío, tarea). Fíjese en que responda con calma y argumentos, no con insistencia.',
    },
    {
      titulo: 'Guía de museo',
      texto:
        'Elige un objeto que veas aquí y preséntalo como guía de museo: qué es, para qué sirve y por qué es importante.',
      ayuda: 'Que hable mirando a su público, con voz clara y en orden.',
    },
    {
      titulo: 'Diálogo con turnos',
      texto:
        'Conversemos sobre cuál es el mejor desayuno. Tú hablas, yo respondo, y nadie interrumpe. ¡Tres turnos cada uno!',
      ayuda:
        'Observe que espere su turno y que responda a lo que usted dijo, no solo repita su idea.',
    },
  ],
  'cyl-5-fl-f0': [
    {
      titulo: '¡Locutor de radio!',
      texto:
        'Toma el celular y lee como noticia de radio: «Hoy en el Salar de Uyuni el cielo amaneció despejado y los turistas sacaron muchas fotos».',
      ayuda: 'Una noticia se lee con voz firme y clara, sin cantar.',
    },
    {
      titulo: 'Receta en voz alta',
      texto:
        'Lee como quien da una receta, despacio y claro: «Primero lava las papas, después pélalas y por último cocínalas veinte minutos».',
      ayuda: 'Que marque bien las pausas en las comas para que se entiendan los pasos.',
    },
    {
      titulo: 'Poema con ritmo',
      texto:
        'Lee con ritmo y emoción: «Llamita del altiplano, caminas sin apuro; el viento te despeina y el sol te pinta oscuro».',
      ayuda: 'Un poema se lee con musicalidad. Que no lo lea como lista ni de corrido.',
    },
    {
      titulo: 'Aviso importante',
      texto:
        'Lee como aviso del colegio, con voz fuerte: «Atención: mañana la entrada es a las siete y media. ¡No olviden el uniforme!».',
      ayuda: 'Fíjese en que la exclamación suene a exclamación.',
    },
    {
      titulo: 'Lectura en eco',
      texto:
        'Yo leo esta frase y tú la repites leyendo con la misma velocidad y emoción: «El minibús frenó de golpe y todos gritamos: ¡ay!».',
      ayuda: 'Léala primero usted con buena entonación; después él o ella lee del celular.',
    },
  ],
  'cyl-5-cl-f0': [
    {
      titulo: 'Las plantas de doña Rosa',
      texto:
        'Escucha: «Doña Rosa riega sus plantas temprano para que el sol no seque el agua». ¿Por qué lo hace? ¿Alguien en casa hace algo parecido?',
      ayuda:
        'Primero la razón del texto (el sol seca el agua); luego que lo relacione con su casa.',
    },
    {
      titulo: '¿Qué dice el refrán?',
      texto:
        '¿Qué quiere decir «Al que madruga, Dios lo ayuda»? Dame un ejemplo de tu propia vida.',
      ayuda:
        'Significa que quien empieza temprano y se esfuerza logra más. El ejemplo debe ser suyo, no inventado de otro.',
    },
    {
      titulo: 'Detective de la luz',
      texto:
        'Escucha: «En casa ahorramos luz apagando lo que no usamos». Mira la habitación: ¿hay algo que podríamos apagar ahora?',
      ayuda: 'Que conecte la idea con lo que ve: un foco, la tele, un cargador.',
    },
    {
      titulo: '¿Qué harías tú?',
      texto:
        'Escucha: «Juan olvidó su merienda y su amiga compartió su marraqueta». ¿Qué harías tú en lugar de la amiga, y por qué?',
      ayuda: 'Valore que primero cuente qué pasó y después dé su respuesta con una razón.',
    },
    {
      titulo: 'Tú me preguntas',
      texto:
        'Cuéntame de qué trataba lo último que leíste en la escuela y hazme una pregunta sobre eso. Yo respondo.',
      ayuda: 'Si no recuerda bien, ayúdele con: «¿quién?, ¿qué pasó?, ¿para qué sirve saberlo?».',
    },
  ],
  'cyl-5-pt-f0': [
    {
      titulo: 'La llama viajera',
      texto:
        'Inventa en voz alta un cuento de una llama viajera que tenga inicio, problema y final.',
      ayuda:
        'Al final pregúntele: «¿Cuál fue el problema y cómo se resolvió?». Así revisa la estructura.',
    },
    {
      titulo: 'Dicta tu receta',
      texto: 'Dícteme la receta de tu sándwich favorito: título, ingredientes y pasos en orden.',
      ayuda:
        'Fíjese en que no mezcle ingredientes con pasos y use «primero», «después», «al final».',
    },
    {
      titulo: 'Carta para la abuela',
      texto:
        'Dime en voz alta una carta para la abuela: con saludo, lo que le quieres contar y una despedida.',
      ayuda: 'Las tres partes deben notarse. Si falta la despedida, pídasela.',
    },
    {
      titulo: '¡Título en el aire!',
      texto:
        'Inventa un título para un cuento y escríbelo con el dedo en el aire, letra por letra. Yo adivino qué escribiste.',
      ayuda: 'Que use mayúscula al inicio. Si no lo adivina, pídale que lo escriba más despacio.',
    },
    {
      titulo: 'Noticia de casa',
      texto:
        'Cuéntame una noticia de hoy en la casa respondiendo: qué pasó, a quién, cuándo y dónde.',
      ayuda: 'Revise que estén las cuatro respuestas, como en una noticia de verdad.',
    },
  ],
  'cyl-5-go-f0': [
    {
      titulo: 'Tilde en la palma',
      texto:
        'Escribe con tu dedo la palabra «árbol» en la palma de mamá. ¿Dónde lleva tilde y por qué?',
      respuesta: 'En la á: es grave y no termina en n, s ni vocal',
    },
    {
      titulo: '¡Aguda o grave!',
      texto: 'Si la palabra es aguda, salta; si es grave, aplaude: canción, mesa, café, lápiz.',
      respuesta: 'Salta, aplaude, salta, aplaude',
      ayuda: 'Aguda: la fuerza va en la última sílaba (can-CIÓN). Grave: en la penúltima (ME-sa).',
    },
    {
      titulo: 'La coma que cambia todo',
      texto:
        'Di estas dos frases con la pausa donde va la coma: «No, quiero salteñas» y «No quiero salteñas». ¿Qué cambia?',
      respuesta: 'La primera dice que sí quiere salteñas; la segunda que no las quiere',
    },
    {
      titulo: 'Palabras de la habitación',
      texto:
        'Mira la habitación y arma una oración con un sustantivo que veas, un adjetivo que lo describa y un verbo.',
      ayuda: 'Ejemplo: «La ventana grande brilla». Pídale que diga cuál palabra es cada una.',
    },
    {
      titulo: '¿Pregunta o grito?',
      texto:
        'Di con tu voz «¿Llegó el minibús?» y «¡Llegó el minibús!». Después escribe en el aire los signos que usaste.',
      ayuda: 'Que dibuje el signo de apertura (¿ ¡) y el de cierre (? !): en español van los dos.',
    },
  ],
}
