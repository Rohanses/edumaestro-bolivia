// Mini retos de 2 minutos para la familia: cinco por aprendizaje fundamental
// de Primaria (Anexo 1, Matemática y Comunicación y Lenguajes). Escritos a mano,
// sin IA en la app: el papá los lee en voz alta y el niño los resuelve con el
// cuerpo o con cosas de la casa, para que no todo sea pantalla. `respuesta` y
// `ayuda` son opcionales: los retos abiertos no tienen una sola respuesta.
// Los de 1.° de Primaria: se bajan con el grado (porGrado.js).
export const RETOS = {
  'mat-1-n-f0': [
    {
      titulo: '¡Número en el aire!',
      texto:
        'Escribe el número 47 en el aire con tu dedo, bien grande. ¿Cuántas decenas y cuántas unidades tiene?',
      respuesta: '4 decenas y 7 unidades',
      ayuda: 'Fíjese que escriba primero el 4 y después el 7, no al revés.',
    },
    {
      titulo: 'Decenas con las manos',
      texto:
        'Cada vez que abres tus dos manos muestras 10 dedos. ¿Cuántas veces tienes que abrirlas para mostrar 30?',
      respuesta: '3 veces',
    },
    {
      titulo: '¿Qué número soy?',
      texto: 'Adivina: tengo 2 decenas y 5 unidades. ¿Qué número soy?',
      respuesta: '25',
    },
    {
      titulo: '¡Saltos de diez!',
      texto: 'Salta y cuenta de 10 en 10 hasta llegar a 50, diciendo cada número en voz alta.',
      respuesta: '10, 20, 30, 40 y 50 (5 saltos)',
    },
    {
      titulo: 'Número en la espalda',
      texto:
        'Piensa un número de dos cifras y escríbelo con tu dedo en la espalda de papá. ¿Lo adivinó? ¡Ahora te toca a ti adivinar!',
      ayuda: 'Escriba alguna vez 52 cuando su hijo dijo 25, a ver si nota la diferencia.',
    },
  ],
  'mat-1-n-f1': [
    {
      titulo: '¡Sumas con aplausos!',
      texto: 'Aplaude 4 veces y después 3 veces más. ¿Cuántos aplausos diste en total?',
      respuesta: '7',
    },
    {
      titulo: 'Las salteñas de la abuela',
      texto: 'La abuela hizo 8 salteñas y la familia se comió 5. ¿Cuántas salteñas quedan?',
      respuesta: '3',
    },
    {
      titulo: 'Dedos que se esconden',
      texto: 'Muestra 9 dedos. Ahora esconde 4. ¿Cuántos dedos se ven todavía?',
      respuesta: '5',
    },
    {
      titulo: 'Pasos para adelante y atrás',
      texto:
        'Da 6 pasos hacia la puerta y luego 2 pasos hacia atrás. ¿A cuántos pasos de donde empezaste estás?',
      respuesta: '4 pasos',
    },
    {
      titulo: '¡Pregúntale a papá!',
      texto:
        'Inventa una suma con números hasta el 10 y pregúntasela a papá. ¡Tú revisas si su respuesta está bien!',
      ayuda: 'Equivóquese a propósito una vez para que su hijo lo corrija con los dedos.',
    },
  ],
  'mat-1-g-f0': [
    {
      titulo: 'Cazadores de rectángulos',
      texto: 'Mira a tu alrededor y nombra 3 cosas de la casa que tengan forma de rectángulo.',
      ayuda: 'Valen la puerta, la ventana, la mesa, la cama o la tele.',
    },
    {
      titulo: 'Figuras gigantes',
      texto:
        'Con el brazo estirado dibuja en el aire un círculo, un triángulo y un cuadrado. ¿Cuál de ellos tiene 3 lados?',
      respuesta: 'El triángulo',
    },
    {
      titulo: 'Adivina la figura',
      texto: 'Pienso en una figura que no tiene esquinas y es redonda como un plato. ¿Cuál es?',
      respuesta: 'El círculo',
    },
    {
      titulo: 'Triángulo con los brazos',
      texto:
        'Junta tus brazos con los de mamá para formar un triángulo entre los dos. ¿Cuántas esquinas tiene?',
      respuesta: '3 esquinas',
    },
    {
      titulo: 'Yo veo, veo una forma',
      texto:
        'Mamá elige algo de la casa y solo te dice su forma: «Yo veo, veo algo redondo». ¡Adivina qué es!',
      ayuda: 'Diga solo la forma (redondo, cuadrado, triangular) y deje que mire alrededor.',
    },
  ],
  'mat-1-g-f1': [
    {
      titulo: '¿Quién es más alto?',
      texto:
        'Ponte espalda con espalda con papá o mamá. ¿Quién es más alto? ¿Y quién es el más bajito de la familia?',
      ayuda: 'Pida que use las palabras «más alto» y «más bajo».',
    },
    {
      titulo: '¡Medimos con los pies!',
      texto:
        'Mide el ancho de la puerta poniendo un pie delante del otro. Luego mide mamá. ¿Quién necesitó más pies?',
      respuesta: 'Tú, porque tu pie es más corto',
    },
    {
      titulo: 'Pesado o liviano',
      texto: '¿Qué pesa más: una sandía o una mandarina? ¿Y una llama o un gato?',
      respuesta: 'La sandía y la llama',
    },
    {
      titulo: 'La fila de la familia',
      texto: 'Ordena a las personas de la casa de la más alta a la más baja, diciendo sus nombres.',
      ayuda: 'Si duda entre dos, que los ponga lado a lado para comparar.',
    },
    {
      titulo: 'Brazos largos y cortos',
      texto: 'Estira tu brazo junto al brazo de papá. ¿Cuál es más largo? ¿Cuál es más corto?',
      ayuda: 'Que compare tocando las puntas de los dedos al mismo punto de partida.',
    },
  ],
  'mat-1-e-f0': [
    {
      titulo: 'Aplauso, salto, aplauso',
      texto:
        'Sigue la serie: aplauso, salto, aplauso, salto… ¿Qué viene después del salto? Hazla 3 veces más.',
      respuesta: 'Un aplauso',
    },
    {
      titulo: '¿Qué número sigue?',
      texto: 'Escucha bien: 2, 4, 6, 8… ¿Qué número sigue?',
      respuesta: '10',
    },
    {
      titulo: 'Pum, pum, chas',
      texto:
        'Mamá hace «pum, pum, chas»: pum con los pies, chas con las manos. Repite el patrón dos veces seguidas.',
      ayuda: 'Fíjese que repita el patrón completo, sin cambiar el orden.',
    },
    {
      titulo: '¡Cuenta regresiva!',
      texto:
        'Haz una sentadilla por cada número mientras cuentas para atrás del 10 al 1. ¡Al llegar al 1, despega como cohete!',
      ayuda: 'Que no se salte ningún número al bajar.',
    },
    {
      titulo: 'Del más chico al más grande',
      texto: 'Ordena estos animales del más pequeño al más grande: llama, ratón, gato.',
      respuesta: 'Ratón, gato, llama',
    },
  ],
  'mat-1-e-f1': [
    {
      titulo: '¿Con lentes o sin lentes?',
      texto:
        'Cuenta cuántas personas de tu familia usan lentes y cuántas no. ¿Qué grupo tiene más?',
      ayuda: 'Que diga los dos números y luego cuál es mayor.',
    },
    {
      titulo: 'El cuadro de caritas',
      texto:
        'Imagina un cuadro: 3 caritas votaron por fútbol y 6 por saltar la cuerda. ¿Cuál ganó? ¿Cuántos votaron en total?',
      respuesta: 'Saltar la cuerda; 9 votaron',
    },
    {
      titulo: '¡Votación en casa!',
      texto:
        'Pregunta a cada persona de la casa: ¿plátano o manzana? Lleva la cuenta con tus dedos. ¿Cuál ganó?',
      ayuda: 'Que use una mano para cada fruta y compare al final.',
    },
    {
      titulo: 'La torre de puños',
      texto:
        'Cada persona a la que le gusta el api pone un puño encima del otro. ¿Cuántos puños tiene la torre?',
      ayuda: 'La torre es como una barra de un gráfico: que cuente desde abajo.',
    },
    {
      titulo: 'Soles de la semana',
      texto:
        'En un dibujo hay 4 soles el lunes y 1 sol el martes. ¿Qué día hubo más sol? ¿Cuántos soles menos tuvo el martes?',
      respuesta: 'El lunes; 3 soles menos',
    },
  ],
  'cyl-1-co-f0': [
    {
      titulo: '¡Mamá dice!',
      texto:
        'Haz solo lo que empiece con «Mamá dice». Mamá dice: tócate la nariz. Salta. Mamá dice: siéntate.',
      ayuda: 'Si salta sin oír «Mamá dice», ¡se empieza otra vez!',
    },
    {
      titulo: 'Dos cosas en orden',
      texto: 'Escucha bien y hazlo: toca la puerta y después vuelve a darme un abrazo.',
      ayuda: 'Fíjese que haga las dos cosas y en ese orden.',
    },
    {
      titulo: 'Escucha y señala',
      texto: 'Señala algo que sea de color verde y que esté cerca de la ventana.',
      ayuda: 'Lea la instrucción una sola vez, sin repetir.',
    },
    {
      titulo: 'Te lo digo bajito',
      texto:
        'Mamá dice bajito y una sola vez: «Pon tus manos en la cabeza y cuenta hasta 5». Hazlo y luego repite qué te pidió.',
      ayuda: 'Que repita la instrucción con sus palabras, aunque no sean las mismas.',
    },
    {
      titulo: 'El robot obediente',
      texto:
        '¡Eres un robot! Papá te da órdenes cortas: dos pasos adelante, gira, aplaude. Cumple cada una.',
      ayuda: 'Dé las órdenes de una en una y con voz de mando divertida.',
    },
  ],
  'cyl-1-eo-f0': [
    {
      titulo: '¿Qué desayunaste?',
      texto: 'Dime con una oración completa qué desayunaste hoy. ¡Habla fuerte y claro!',
      ayuda: 'Una oración entera, como «Hoy desayuné api con pastel», no solo «api».',
    },
    {
      titulo: 'La tiendita',
      texto:
        'Jugamos a la tienda: pídeme dos marraquetas con buena voz y sin olvidar el «por favor» y el «gracias».',
      ayuda: 'Que mire a la persona y no hable entre dientes.',
    },
    {
      titulo: '¡Preséntate como estrella!',
      texto: 'Párate derecho y preséntate: di tu nombre, cuántos años tienes y qué te gusta jugar.',
      ayuda: 'Que diga las tres cosas, despacio y con voz clara.',
    },
    {
      titulo: '¿Quién es?',
      texto:
        'Elige a alguien de la familia y dime cómo es: su cabello, su ropa y qué le gusta. ¡Yo adivino quién es!',
      ayuda: 'Si solo dice una palabra, pregunte: «¿Y qué más?»',
    },
    {
      titulo: 'Llamada a la abuela',
      texto:
        'Imagina que llamas a la abuela por teléfono. Salúdala y cuéntale algo bonito que te pasó hoy.',
      ayuda: 'Que salude, cuente y se despida, como en una llamada de verdad.',
    },
  ],
  'cyl-1-fl-f0': [
    {
      titulo: 'Lee conmigo',
      texto: 'Lee en voz alta: «Mi mamá me ama». ¡Ahora léela otra vez, un poquito más rápido!',
      ayuda: 'Que lea cada palabra completa, sin adivinar.',
    },
    {
      titulo: 'Palabras con m',
      texto: 'Lee estas palabras: mesa, mano, mapa, mula. ¿Con qué letra empiezan todas?',
      respuesta: 'Con la m',
    },
    {
      titulo: 'Aplaude las sílabas',
      texto: 'Lee la palabra «pelota» y aplaude una vez por cada sílaba. ¿Cuántos aplausos diste?',
      respuesta: '3 aplausos: pe-lo-ta',
    },
    {
      titulo: 'Voz de ratón, voz de oso',
      texto: 'Lee «El sol sale» con voz de ratoncito. Ahora léelo con voz de oso grandote.',
      ayuda: 'Lo importante es que lea bien las tres palabras las dos veces.',
    },
    {
      titulo: 'Lee y señala',
      texto: 'Lee estas palabras y señala cada cosa en la casa: puerta, piso, silla.',
      ayuda: 'Si no lee una palabra, ayúdele a juntar las sílabas: si-lla.',
    },
  ],
  'cyl-1-cl-f0': [
    {
      titulo: 'El perro de Pepe',
      texto: 'Lee: «Pepe tiene un perro. El perro se llama Toto.» ¿Cómo se llama el perro?',
      respuesta: 'Toto',
    },
    {
      titulo: 'Lee la adivinanza',
      texto: 'Lee: «Es blanca y nos la da la vaca.» ¿Qué es?',
      respuesta: 'La leche',
    },
    {
      titulo: '¿Sí o no?',
      texto: 'Lee: «Ana come una salteña en el patio.» ¿Ana come pan? Responde sí o no.',
      respuesta: 'No, come una salteña',
    },
    {
      titulo: '¡Haz como el gato!',
      texto:
        'Lee: «El gato duerme. Luego se despierta y se estira.» Ahora haz lo mismo que el gato.',
      ayuda: 'Fíjese que primero «duerma» y después se estire.',
    },
    {
      titulo: 'El gorro perdido',
      texto:
        'Lee: «Lía perdió su gorro. Su abuelo lo encontró.» ¿Cómo crees que se sintió Lía al final? ¿Por qué?',
      ayuda: 'Vale «feliz» o «contenta» si lo explica: porque el abuelo encontró su gorro.',
    },
  ],
  'cyl-1-pt-f0': [
    {
      titulo: 'Tu nombre en el aire',
      texto:
        'Escribe tu nombre en el aire con el dedo, letra por letra, diciendo cada una en voz alta.',
      ayuda: 'Fíjese que no se salte letras y que vayan en orden.',
    },
    {
      titulo: 'Palabra en la palma',
      texto: 'Escribe la palabra «sol» con tu dedo en la palma de mamá. ¿Adivinó qué escribiste?',
      ayuda: 'Si no se entiende, pida que lo escriba más despacio, letra por letra.',
    },
    {
      titulo: 'Oración en la espalda',
      texto:
        'Inventa una oración cortita sobre una llama, como «La llama salta». Escríbela con tu dedo en la espalda de papá.',
      ayuda: 'Que la oración tenga sentido y deje un espacio entre palabras.',
    },
    {
      titulo: '¡Escribe con el pie!',
      texto: 'Escribe la palabra «papá» en el piso con la punta de tu pie, bien grande.',
      ayuda: 'No olvide la tilde: pregunte dónde va.',
    },
    {
      titulo: 'La letra que falta',
      texto:
        'Completa la palabra: «sap…». Di la palabra entera y escribe en el aire la letra que faltaba.',
      respuesta: 'o (sapo)',
    },
  ],
  'cyl-1-go-f0': [
    {
      titulo: '¿Grande o chiquita?',
      texto:
        'Tu nombre empieza con una letra especial. ¿Va con mayúscula o con minúscula? Escríbela en el aire.',
      respuesta: 'Con mayúscula',
    },
    {
      titulo: '¡Salta en cada punto!',
      texto:
        'Lee: «Me gusta el api. Está calentito.» Da un salto cada vez que llegues a un punto. ¿Cuántos saltos diste?',
      respuesta: '2 saltos',
    },
    {
      titulo: 'Nombres importantes',
      texto: '¿Cuál de estas palabras se escribe con mayúscula: «bolivia» o «mesa»?',
      respuesta: 'Bolivia',
    },
    {
      titulo: 'M grande, m chica',
      texto:
        'Escribe en el aire una M mayúscula con todo tu brazo y luego una m minúscula con un solo dedito.',
      ayuda:
        'Que note la diferencia: la M mayúscula es alta y con puntas; la m minúscula tiene dos montañitas.',
    },
    {
      titulo: 'Después del punto',
      texto:
        'Después de un punto, ¿la siguiente palabra empieza con mayúscula o con minúscula? Si es mayúscula, ¡estira los brazos bien alto!',
      respuesta: 'Con mayúscula',
    },
  ],
}
