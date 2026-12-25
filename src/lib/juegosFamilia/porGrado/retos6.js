// Mini retos de 2 minutos para la familia: cinco por aprendizaje fundamental
// de Primaria (Anexo 1, Matemática y Comunicación y Lenguajes). Escritos a mano,
// sin IA en la app: el papá los lee en voz alta y el niño los resuelve con el
// cuerpo o con cosas de la casa, para que no todo sea pantalla. `respuesta` y
// `ayuda` son opcionales: los retos abiertos no tienen una sola respuesta.
// Los de 6.° de Primaria: se bajan con el grado (porGrado.js).
export const RETOS = {
  'mat-6-n-f0': [
    {
      titulo: 'Marraquetas para el té',
      texto: 'Una marraqueta cuesta Bs 0,50. ¿Cuánto pagas por 7 marraquetas?',
      respuesta: 'Bs 3,50',
    },
    {
      titulo: 'Queso del mercado',
      texto: 'Tienes Bs 20 y compras 3/4 de kilo de queso a Bs 16 el kilo. ¿Cuánto te sobra?',
      respuesta: 'Bs 8',
      ayuda: '3/4 de 16 = 12; 20 − 12 = 8.',
    },
    {
      titulo: '¡Saltos decimales!',
      texto: 'Resuelve 2,5 × 4 y da tantos saltos como el resultado.',
      respuesta: '10 saltos',
    },
    {
      titulo: 'Adivina mi número',
      texto: 'Pensé un número: su mitad más 3,5 da 8. ¿Qué número pensé?',
      respuesta: '9',
      ayuda: '8 − 3,5 = 4,5 y el doble de 4,5 es 9.',
    },
    {
      titulo: 'Llamas del altiplano',
      texto:
        'Un pastor tiene 60 llamas y 2/5 de ellas son blancas. ¿Cuántas llamas no son blancas?',
      respuesta: '36 llamas',
      ayuda: '2/5 de 60 = 24 blancas; 60 − 24 = 36.',
    },
  ],
  'mat-6-n-f1': [
    {
      titulo: '¡Recta de pasos!',
      texto:
        'Donde estás parado es el cero. Da 3 pasos adelante (+3) y luego 5 pasos atrás (−5). ¿En qué número quedaste?',
      respuesta: '−2',
    },
    {
      titulo: 'Frío en Uyuni',
      texto:
        'En el Salar de Uyuni, de noche hace −8 °C y al mediodía 12 °C. ¿Cuántos grados subió la temperatura?',
      respuesta: '20 grados',
    },
    {
      titulo: 'Dos cuentas rápidas',
      texto: 'Resuelve en tu cabeza: −7 + 10. Ahora: −3 − 4.',
      respuesta: '3 y −7',
    },
    {
      titulo: '¿Qué entero pensé?',
      texto: 'Pensé un número entero: si le sumo 5, me da −2. ¿Cuál es?',
      respuesta: '−7',
    },
    {
      titulo: 'La alcancía que baja',
      texto: 'Cada mes sacas Bs 15 de tu alcancía, o sea −15. ¿Cuánto cambió tu ahorro en 4 meses?',
      respuesta: '−60 (bajó Bs 60)',
      ayuda: '4 × (−15) = −60: positivo por negativo da negativo.',
    },
  ],
  'mat-6-g-f0': [
    {
      titulo: '¡Camina el borde!',
      texto:
        'Camina el borde de una alfombra imaginaria de 3 pasos de largo y 2 de ancho, hasta volver al inicio. ¿Cuántos pasos diste?',
      respuesta: '10 pasos (es el perímetro)',
    },
    {
      titulo: 'La cancha del barrio',
      texto: 'Una cancha mide 20 m de largo y 10 m de ancho. ¿Cuál es su perímetro y cuál su área?',
      respuesta: 'Perímetro 60 m; área 200 m²',
    },
    {
      titulo: 'La puerta en palmas',
      texto:
        'Mide con tus palmas el alto y el ancho de la puerta. Con esas medidas, calcula su perímetro en palmas.',
      ayuda: 'Perímetro = 2 × alto + 2 × ancho. Revise que no sume solo dos lados.',
    },
    {
      titulo: 'Triángulo misterioso',
      texto: 'Un triángulo tiene 6 cm de base y 4 cm de altura. ¿Cuál es su área?',
      respuesta: '12 cm²',
      ayuda: 'Base por altura, dividido entre 2: 6 × 4 ÷ 2 = 12.',
    },
    {
      titulo: 'Del perímetro al área',
      texto: 'Un terreno cuadrado tiene 24 metros de perímetro. ¿Cuánto mide su área?',
      respuesta: '36 m²',
      ayuda: 'Cada lado mide 24 ÷ 4 = 6 m; 6 × 6 = 36.',
    },
  ],
  'mat-6-g-f1': [
    {
      titulo: 'Película larga',
      texto: 'Una película dura 2 horas y media. ¿Cuántos minutos son?',
      respuesta: '150 minutos',
    },
    {
      titulo: '¿Cuánto mides?',
      texto: 'Si una persona mide 1,45 metros, ¿cuántos centímetros mide?',
      respuesta: '145 centímetros',
    },
    {
      titulo: 'Camión de quinua',
      texto: 'Un camión lleva 3,5 toneladas de quinua a La Paz. ¿Cuántos kilogramos son?',
      respuesta: '3500 kg',
    },
    {
      titulo: '¡Pasos hasta la puerta!',
      texto:
        'Camina hasta la puerta con pasos de unos 50 cm. Dime la distancia en metros y también en centímetros.',
      ayuda:
        'Ejemplo: 6 pasos = 3 m = 300 cm. Fíjese en que convierta bien de metros a centímetros.',
    },
    {
      titulo: '¿Más, menos o igual?',
      texto: 'Adivina: 750 mililitros, ¿es más, menos o igual que 3/4 de litro? Explica por qué.',
      respuesta: 'Igual: 3/4 de litro = 0,75 L = 750 mL',
    },
  ],
  'mat-6-e-f0': [
    {
      titulo: 'Números cuadrados',
      texto: 'Escucha: 1, 4, 9, 16… ¿Qué número sigue y cuál es la regla?',
      respuesta: '25; son los cuadrados (1×1, 2×2, 3×3…)',
    },
    {
      titulo: '¡Doble menos uno!',
      texto:
        'Empieza en 2 y aplica la regla «el doble menos 1» cuatro veces. Da un salto por cada número que digas.',
      respuesta: '3, 5, 9, 17',
    },
    {
      titulo: 'El lugar diez',
      texto:
        'Una serie sigue la regla «el número del lugar por 3, más 1»: 4, 7, 10… ¿Qué número va en el lugar 10?',
      respuesta: '31',
    },
    {
      titulo: 'Mesas en fila',
      texto:
        'Con 1 mesa se sientan 4 personas; con 2 mesas juntas, 6; con 3 mesas, 8. ¿Cuántas se sientan con 10 mesas?',
      respuesta: '22 personas',
      ayuda: 'Cada mesa nueva suma 2 lugares: 10 × 2 + 2 = 22.',
    },
    {
      titulo: 'Tú pones la regla',
      texto:
        'Dame una regla (por ejemplo «por 2 más 1») y un número para empezar. Yo digo la serie y tú me corriges.',
      ayuda: 'Equivóquese a propósito en el tercer número y vea si lo detecta.',
    },
  ],
  'mat-6-e-f1': [
    {
      titulo: 'El círculo del día',
      texto:
        'En un gráfico circular de tu día, dormir ocupa 1/3 del círculo. ¿Cuántas horas duermes?',
      respuesta: '8 horas',
    },
    {
      titulo: '¡Pizza con los brazos!',
      texto:
        'Haz con tus brazos el sector de un gráfico circular que sea 1/4, luego la mitad y al final casi todo el círculo.',
      ayuda: '1/4 es un ángulo recto (90°) y la mitad es una línea recta (180°).',
    },
    {
      titulo: 'Fútbol en el curso',
      texto:
        'En un gráfico circular de 40 estudiantes, el 25 % prefiere fútbol. ¿Cuántos estudiantes son?',
      respuesta: '10 estudiantes',
    },
    {
      titulo: 'Grados a porcentaje',
      texto: 'Un sector de un gráfico circular mide 90°. ¿Qué porcentaje del total representa?',
      respuesta: '25 %',
      ayuda: 'El círculo completo son 360°: 90 es la cuarta parte.',
    },
    {
      titulo: 'Salteñas contra empanadas',
      texto:
        'En un gráfico de barras de ventas, la barra de salteñas llega a 60 y la de empanadas a 45. ¿Cuántas salteñas más se vendieron?',
      respuesta: '15 más',
    },
  ],
  'cyl-6-co-f0': [
    {
      titulo: '¿Te quieren vender?',
      texto:
        'Escucha esta propaganda: «¡Compra esta mochila y serás el más popular del curso!». ¿Qué quiere lograr? ¿Es verdad lo que promete?',
      ayuda: 'Valore que descubra que busca vender y que la promesa no se puede cumplir.',
    },
    {
      titulo: 'Lo que quiso decir',
      texto:
        'Si la abuela dice: «Se nota que alguien no lavó los platos», ¿qué quiere decir de verdad?',
      respuesta: 'Que alguien debe lavar los platos: es un reclamo indirecto',
    },
    {
      titulo: 'Adivina mi tono',
      texto:
        'Voy a decir «qué bonito» de tres maneras distintas. Adivina cada vez qué estoy sintiendo.',
      ayuda:
        'Dígalo alegre, enojado y burlón. Pregúntele en qué notó la diferencia (voz, cara, velocidad).',
    },
    {
      titulo: 'La noticia de la semana',
      texto:
        'Recuerda algo que escuchaste esta semana en la radio o contado por la familia. ¿Cuál era la idea principal y qué opinas tú?',
      ayuda: 'Fíjese en que separe lo que dijeron de lo que él o ella opina.',
    },
    {
      titulo: 'Tú me das el recado',
      texto:
        'Dame un recado para la tía con tres datos: día, hora y lugar. Yo lo repito y tú evalúas si lo entendí bien.',
      ayuda: 'Olvide un dato a propósito y vea si lo reclama.',
    },
  ],
  'cyl-6-eo-f0': [
    {
      titulo: '¡Debate exprés!',
      texto: '¿Uniforme en el colegio, sí o no? Dime tu postura, dos argumentos y una conclusión.',
      ayuda: 'La conclusión debe repetir la postura con otras palabras, no solo «y ya».',
    },
    {
      titulo: 'Ante la directora',
      texto:
        'Yo soy la directora. Preséntame con respeto tu propuesta: diez minutos más de recreo. ¡Convénceme!',
      ayuda:
        'Valore que use un trato formal («señora directora») y razones que beneficien a todos.',
    },
    {
      titulo: 'Responde con respeto',
      texto:
        'Yo digo: «Los videojuegos solo hacen daño». Respóndeme con un argumento en contra, sin pelear.',
      ayuda: 'Un buen contraargumento reconoce algo de la otra idea y luego da su razón.',
    },
    {
      titulo: 'Dos públicos',
      texto:
        'Explica por qué hay que cuidar el agua: primero a un niño de cinco años y luego al alcalde.',
      ayuda: 'Observe que cambie las palabras y el tono según quién escucha.',
    },
    {
      titulo: 'El objeto más útil',
      texto:
        'Elige algo de esta habitación y defiende que es lo más útil de la casa con tres razones.',
      ayuda: 'Que ordene sus razones: «en primer lugar», «además», «por último».',
    },
  ],
  'cyl-6-fl-f0': [
    {
      titulo: '¡Trabalenguas!',
      texto: 'Lee rápido y claro, sin trabarte: «Tres tristes tigres tragaban trigo en un trigal».',
      ayuda:
        'Primero despacio, después más rápido. Lo importante es que se entiendan todas las palabras.',
    },
    {
      titulo: 'Dato del Titicaca',
      texto:
        'Lee con buen ritmo: «El lago Titicaca está a más de 3800 metros sobre el nivel del mar y lo comparten Bolivia y Perú».',
      ayuda: 'Fíjese en que lea bien la cifra («tres mil ochocientos») sin detenerse.',
    },
    {
      titulo: '¡Contra reloj!',
      texto:
        'Lee en menos de 15 segundos: «Los domingos la feria se llena de colores: frutas, verduras, ropa y música. Todos regatean y ríen».',
      ayuda: 'Cuente los segundos en voz baja. Rápido sí, pero sin saltarse palabras.',
    },
    {
      titulo: 'Diálogo a dos voces',
      texto:
        'Lee haciendo dos voces: «—¿A cuánto la papa, casera? —A diez el kilo, caserito. —¿Me da su yapita?».',
      ayuda: 'Que cambie de voz en cada raya y que las preguntas suenen a pregunta.',
    },
    {
      titulo: 'Pausas que importan',
      texto:
        'Lee respetando comas y puntos: «Cuando llegó el tren, la gente bajó, saludó, cargó sus bultos y se fue. Nadie miró atrás».',
      ayuda: 'Pausa corta en cada coma y más larga en el punto.',
    },
  ],
  'cyl-6-cl-f0': [
    {
      titulo: '¿Qué texto es?',
      texto:
        'Escucha: «Mezcla dos tazas de harina con una de agua y amasa bien». ¿Es una receta, una noticia o un cuento? ¿Cómo lo sabes?',
      respuesta: 'Una receta (texto instructivo): da órdenes en pasos',
    },
    {
      titulo: 'La idea principal',
      texto:
        'Escucha: «La quinua es un grano andino muy nutritivo. Se cultiva en el altiplano y hoy se vende a muchos países». Di la idea principal en una frase.',
      ayuda:
        'Algo como: «La quinua es un grano andino nutritivo que se vende al mundo». No debe repetir todo.',
    },
    {
      titulo: 'Leer entre líneas',
      texto:
        'Escucha: «Lucía miró el cielo, tomó su chamarra y suspiró». ¿Cómo estaba el clima? ¿Qué pista te lo dice?',
      respuesta: 'Hacía frío o iba a llover; la pista es la chamarra (y que mira el cielo)',
    },
    {
      titulo: 'Causa y efecto',
      texto:
        'Escucha: «Como no llovió en meses, los campesinos perdieron la cosecha». ¿Cuál es la causa y cuál el efecto?',
      respuesta: 'Causa: no llovió en meses. Efecto: perdieron la cosecha',
    },
    {
      titulo: 'Tú me examinas',
      texto:
        'Piensa en un cuento que conozcas y hazme dos preguntas: una sobre lo que pasó y otra sobre por qué pasó.',
      ayuda: 'La segunda pregunta es la más importante: obliga a analizar, no solo a recordar.',
    },
  ],
  'cyl-6-pt-f0': [
    {
      titulo: 'Mi opinión en 3 pasos',
      texto:
        'Dime un texto oral sobre el reciclaje: tu opinión, dos razones que la sostengan y un cierre.',
      ayuda: 'Las razones deben apoyar la opinión con datos o ejemplos, no solo «porque sí».',
    },
    {
      titulo: 'Instructivo de camino',
      texto:
        'Explícame cómo llegar de la casa a la tienda más cercana, con pasos en orden y referencias que se vean.',
      ayuda:
        'Fíjese en que use referencias concretas (la esquina, el poste, la cancha) y no se salte pasos.',
    },
    {
      titulo: 'Carta al alcalde',
      texto:
        'Dícteme una carta al alcalde pidiendo un parque: saludo formal, el problema, tu propuesta y la despedida.',
      ayuda: 'Que la propuesta esté fundamentada: por qué hace falta y a quién beneficia.',
    },
    {
      titulo: 'Conector en la espalda',
      texto:
        'Escribe con el dedo en mi espalda un conector: «además», «por eso» o «sin embargo». Lo adivino y tú armas una oración con él.',
      ayuda:
        'Revise que el conector se use bien: «por eso» une causa y consecuencia; «sin embargo», ideas que se oponen.',
    },
    {
      titulo: 'Reportaje de revista',
      texto:
        'Describe esta habitación como para una revista: primero cómo es en general y después los detalles más importantes.',
      ayuda: 'Valore el orden: de lo general a lo particular, sin saltar de un lado a otro.',
    },
  ],
  'cyl-6-go-f0': [
    {
      titulo: '¿Con b o con v?',
      texto: 'Escribe en el aire «llevaba» y después «iba». ¿Qué letras usaste: b o v?',
      respuesta: 'Llevaba: v y b (lle-V-a-B-a); iba: con b',
      ayuda: '«Llevar» se escribe con v; la terminación -aba y la palabra «iba» siempre van con b.',
    },
    {
      titulo: 'Tú y tu',
      texto: 'En la frase «Tú tienes tu chompa», ¿cuál de los dos «tu» lleva tilde y por qué?',
      respuesta: 'El primero: «tú» es pronombre (persona); «tu» sin tilde es de posesión',
    },
    {
      titulo: '¡Cazador de mayúsculas!',
      texto:
        'Escucha: «el lunes viajamos a cochabamba con mi tía rosa». ¿Qué palabras van con mayúscula?',
      respuesta: 'El, Cochabamba y Rosa',
      ayuda: 'Los días de la semana van con minúscula, así que «lunes» no lleva mayúscula.',
    },
    {
      titulo: '¿Lleva tilde?',
      texto: '¿Llevan tilde estas palabras: maiz, raiz y dia? ¿En qué letra?',
      respuesta: 'Sí, las tres en la i: maíz, raíz, día',
      ayuda: 'La tilde separa la i de la otra vocal para que suene fuerte.',
    },
    {
      titulo: 'Plural en la palma',
      texto: 'Escribe con el dedo en la palma de papá el plural de «lápiz» y de «nariz».',
      respuesta: 'Lápices y narices (la z cambia a c)',
    },
  ],
}
