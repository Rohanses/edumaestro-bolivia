// Mini retos de 2 minutos para la familia: cinco por aprendizaje fundamental
// de Primaria (Anexo 1, Matemática y Comunicación y Lenguajes). Escritos a mano,
// sin IA en la app: el papá los lee en voz alta y el niño los resuelve con el
// cuerpo o con cosas de la casa, para que no todo sea pantalla. `respuesta` y
// `ayuda` son opcionales: los retos abiertos no tienen una sola respuesta.
// Los de 4.° de Primaria: se bajan con el grado (porGrado.js).
export const RETOS = {
  'mat-4-n-f0': [
    {
      titulo: '¡Minibuses llenos!',
      texto:
        'Un minibús lleva 14 pasajeros. Salen 3 minibuses llenos. ¿Cuántos pasajeros viajan en total?',
      respuesta: '42 pasajeros (3 × 14)',
    },
    {
      titulo: 'Bolsas de marraquetas',
      texto: 'Hay 72 marraquetas y se ponen 8 en cada bolsa. ¿Cuántas bolsas se llenan?',
      respuesta: '9 bolsas (72 ÷ 8)',
    },
    {
      titulo: 'Saltos del siete',
      texto: 'Salta y di la tabla del 7 en voz alta, un salto por número, hasta llegar a 70.',
      respuesta: '7, 14, 21, 28, 35, 42, 49, 56, 63, 70',
    },
    {
      titulo: 'El pasaje de la familia',
      texto:
        'El pasaje cuesta 2 bolivianos. Si vamos 6 de la familia, ida y vuelta, ¿cuánto pagamos en total?',
      respuesta: '24 bolivianos (6 × 2 × 2)',
    },
    {
      titulo: 'Vidrios de la casa',
      texto:
        'Cuenta los vidrios de una ventana. Si las ventanas de la casa fueran todas iguales, ¿cuántos vidrios habría en total?',
      ayuda: 'Que multiplique vidrios de una ventana × número de ventanas.',
    },
  ],
  'mat-4-n-f1': [
    {
      titulo: 'La mitad de la mitad',
      texto:
        'Tienes media marraqueta y le das la mitad a tu hermanito. ¿Qué parte de la marraqueta entera le diste?',
      respuesta: '1/4 (1/2 × 1/2)',
    },
    {
      titulo: 'Multiplica de memoria',
      texto: '¿Cuánto es 2/3 × 1/5? Multiplica los de arriba entre sí y los de abajo entre sí.',
      respuesta: '2/15',
    },
    {
      titulo: '¡Dos veces tres cuartos!',
      texto:
        'Camina 3/4 del pasillo, vuelve al inicio y camina otros 3/4. Sin contar el regreso, ¿cuánto del pasillo recorriste?',
      respuesta: '6/4 = 3/2: un pasillo y medio',
      ayuda: '2 × 3/4 = 6/4, que es lo mismo que 1 y 1/2.',
    },
    {
      titulo: 'La torta de la abuela',
      texto:
        'La abuela guardó 3/4 de una torta y tú te comiste la mitad de eso. ¿Qué parte de la torta entera comiste?',
      respuesta: '3/8 (1/2 × 3/4)',
    },
    {
      titulo: '¿Cuál da más?',
      texto: 'Adivina primero y luego calcula: ¿qué da más, 1/2 × 1/2 o 1/3 × 1/3?',
      respuesta: '1/2 × 1/2 = 1/4, que es más que 1/3 × 1/3 = 1/9',
    },
  ],
  'mat-4-g-f0': [
    {
      titulo: '¿Qué cuerpo soy?',
      texto:
        'Tengo una base cuadrada y 4 caras triangulares que se juntan en una punta. ¿Qué cuerpo soy? ¿Cuántas caras tengo?',
      respuesta: 'Una pirámide de base cuadrada, con 5 caras',
    },
    {
      titulo: 'Ruedan o no ruedan',
      texto:
        'Mira alrededor: nombra 2 cosas que podrían rodar y 2 que no. ¿Qué tienen en común las que ruedan?',
      ayuda: 'Las que ruedan tienen partes curvas: cilindros (lata, vaso) o esferas (pelota).',
    },
    {
      titulo: '¡Ángulos con los brazos!',
      texto: 'Con tus dos brazos forma un ángulo recto, luego uno agudo y después uno obtuso.',
      ayuda: 'Recto: como la esquina de la puerta. Agudo: más cerrado. Obtuso: más abierto.',
    },
    {
      titulo: '¿El cuadrado es rectángulo?',
      texto: 'Piensa bien: ¿un cuadrado también es un rectángulo? Explica por qué.',
      respuesta: 'Sí: tiene 4 ángulos rectos y sus lados opuestos son iguales',
    },
    {
      titulo: 'Preguntas de sí o no',
      texto:
        'Piensa en un cuerpo geométrico en secreto. Papá te hará preguntas de sí o no (¿tiene caras curvas?, ¿tiene punta?) hasta adivinarlo.',
      ayuda: 'Pregunte por caras, aristas, vértices y si rueda.',
    },
  ],
  'mat-4-g-f1': [
    {
      titulo: '¿Cuánto dura un minuto?',
      texto:
        'Cierra los ojos y avisa cuando creas que pasó un minuto. Papá mira el reloj de este celular. ¿Te acercaste?',
      ayuda: 'Repítanlo: la segunda vez suele salir más cerca.',
    },
    {
      titulo: '¿Qué pesa más?',
      texto: '¿Qué pesa más: un litro de leche o una marraqueta? ¿Cuál se acerca más a un kilo?',
      respuesta: 'El litro de leche, que pesa cerca de 1 kilo',
    },
    {
      titulo: 'Vasos en una jarra',
      texto: 'Estima: ¿cuántos vasos de api crees que llenan una jarra de 1 litro?',
      ayuda: 'Un vaso común tiene unos 250 ml, así que entran más o menos 4.',
    },
    {
      titulo: '¡Mide con tus pies!',
      texto:
        'Estima cuántos pies mide el largo de la cama o del sofá. Luego mídelo poniendo un pie delante del otro.',
      ayuda: 'Que diga su estimación antes de medir y compare al final.',
    },
    {
      titulo: '¿Con qué se mide?',
      texto:
        '¿En qué unidad medirías la distancia de La Paz a El Alto, tu estatura y el agua de un balde?',
      respuesta: 'Kilómetros; centímetros o metros; litros',
    },
  ],
  'mat-4-e-f0': [
    {
      titulo: 'La regla secreta',
      texto: 'Mira la serie: 3, 7, 11, 15… ¿Cuál es la regla? ¿Qué dos números siguen?',
      respuesta: 'Suma 4: siguen 19 y 23',
    },
    {
      titulo: '¡El doble, el doble!',
      texto: 'Empieza en 1 y di siempre el doble: 1, 2, 4… Sigue hasta pasar el 100.',
      respuesta: '1, 2, 4, 8, 16, 32, 64, 128',
    },
    {
      titulo: 'Saltos impares',
      texto:
        'Primer turno: 1 salto. Segundo: 3 saltos. Tercero: 5 saltos. ¿Cuántos saltos toca en el quinto turno? ¡Dalos!',
      respuesta: '9 saltos (1, 3, 5, 7, 9)',
    },
    {
      titulo: 'Mamá adivina tu regla',
      texto:
        'Inventa una regla, por ejemplo «sumar 6», y dile a mamá los primeros 4 números. Ella debe adivinar tu regla.',
      ayuda: 'Que compruebe que todos sus números cumplen la misma regla.',
    },
    {
      titulo: 'El pasaje de cada día',
      texto:
        'Tienes 50 bolivianos y cada día gastas 6 en pasaje. ¿Cuánto te queda después del día 1, 2, 3 y 4?',
      respuesta: '44, 38, 32 y 26 bolivianos',
    },
  ],
  'mat-4-e-f1': [
    {
      titulo: 'Tabla de salteñas',
      texto:
        'Escucha la tabla: lunes 12 salteñas, martes 9, miércoles 15. ¿Cuántas se vendieron en total? ¿Qué día se vendió menos?',
      respuesta: '36 salteñas; el martes',
      ayuda: 'Lea los datos despacio; puede repetirlos una vez.',
    },
    {
      titulo: '¡Tabla de edades!',
      texto:
        'Cada persona de la casa dice su edad. ¿Quién es el mayor? ¿Cuántos años de diferencia hay con el menor?',
      ayuda: 'Que ordene las edades en voz alta antes de restar.',
    },
    {
      titulo: 'Barras de lluvia',
      texto:
        'En un gráfico de días con lluvia, la barra de enero llega a 8 y la de junio a 1. ¿Cuántos días más llovió en enero?',
      respuesta: '7 días más (8 − 1)',
    },
    {
      titulo: '¿Qué curso es más grande?',
      texto:
        'En 4.° A hay 10 niñas y 12 niños. En 4.° B hay 14 niñas y 9 niños. ¿Qué curso tiene más estudiantes?',
      respuesta: '4.° B, con 23 (4.° A tiene 22)',
    },
    {
      titulo: 'Pelotas que valen 4',
      texto:
        'En un pictograma, cada pelota vale 4 niños. El fútbol tiene 5 pelotas y media. ¿Cuántos niños eligieron fútbol?',
      respuesta: '22 niños (5 × 4 + 2)',
      ayuda: 'Media pelota vale la mitad de 4, o sea 2.',
    },
  ],
  'cyl-4-co-f0': [
    {
      titulo: 'Qué pasó y cómo se sintió',
      texto: 'Papá te cuenta un recuerdo. Escucha y dime: ¿qué pasó? ¿Y cómo se sintió él?',
      ayuda: 'Que separe los hechos (lo que pasó) de la emoción (lo que sintió).',
    },
    {
      titulo: '¿Dato u opinión?',
      texto: 'Escucha: «La salteña es la comida más rica del mundo.» ¿Es un dato o una opinión?',
      respuesta: 'Una opinión',
    },
    {
      titulo: 'Escucha y recuerda',
      texto:
        'Mamá dice: «El minibús 212 pasa a las siete y cuesta un boliviano con cincuenta.» ¿Qué línea es y cuánto cuesta?',
      respuesta: 'La línea 212; cuesta Bs 1,50',
      ayuda: 'Léalo una sola vez, sin repetir.',
    },
    {
      titulo: '¡Hecho o sentimiento!',
      texto:
        'Papá dirá frases. Si es un hecho, levanta los brazos. Si es un sentimiento, pon la mano en el pecho.',
      ayuda: 'Ej.: «Hoy llovió» (brazos); «Me dio pena irme» (mano en el pecho).',
    },
    {
      titulo: '«Está bien» de tres formas',
      texto: 'Mamá dice «está bien» tres veces, de forma distinta. ¿Qué siente en cada una?',
      ayuda: 'Dígalo alegre, molesta y cansada; que lo note por la voz.',
    },
  ],
  'cyl-4-eo-f0': [
    {
      titulo: '¡Profe por un minuto!',
      texto: 'Explica en un minuto cómo se juega tu juego favorito, como si fueras el profe.',
      ayuda: 'Que diga de qué se trata, las reglas y cómo se gana.',
    },
    {
      titulo: '¿A pie o en minibús?',
      texto: '¿Es mejor ir a la escuela a pie o en minibús? Da tu opinión con dos razones.',
      ayuda: 'Que diga «yo pienso que… porque…» y dé razones, no sólo «me gusta».',
    },
    {
      titulo: 'Expón un animal',
      texto:
        'Habla sobre un animal de Bolivia (la llama, el cóndor o el jucumari): dónde vive, qué come y algo curioso.',
      ayuda: 'Que organice la información en partes, como una exposición.',
    },
    {
      titulo: 'Una regla de la casa',
      texto:
        '¿Qué regla de la casa cambiarías? Dila y explica por qué sería mejor para toda la familia.',
      ayuda: 'Escuche sus razones; puede responderle con otra opinión fundamentada.',
    },
    {
      titulo: '¡Noticiero familiar!',
      texto:
        'Eres presentador de noticias: saluda, cuenta la noticia más importante de tu semana y despídete.',
      ayuda: 'Que hable claro, mirando a la familia, y diga qué, cuándo y dónde.',
    },
  ],
  'cyl-4-fl-f0': [
    {
      titulo: 'Poema del altiplano',
      texto:
        'Lee con ritmo: «Sube el cóndor por el cielo, / baja el viento al altiplano, / y la luna con su velo / juega en la palma de mi mano.»',
      ayuda: 'Que haga una pausa al final de cada verso (cada /).',
    },
    {
      titulo: '¡Atención, vecinos!',
      texto:
        'Lee como un anuncio: «¡Atención, vecinos! El domingo hay limpieza en la cancha a las nueve. ¡No falten!»',
      ayuda: 'Un anuncio se lee fuerte, claro y con energía.',
    },
    {
      titulo: 'Lee la receta',
      texto:
        'Lee despacio y claro, como instrucciones: «Hierve el agua, agrega la canela y el clavo, deja cinco minutos y sirve.»',
      ayuda: 'Cada coma marca un paso: que haga pausa en cada una.',
    },
    {
      titulo: 'Diálogo del mercado',
      texto:
        'Tú eres el vendedor y mamá la compradora. Lean: «—¿A cómo el queso, caserito? —A veinte, caserita, está fresquito.»',
      ayuda: 'Que cambie la voz al hablar como personaje.',
    },
    {
      titulo: 'Adivinanza de corrido',
      texto:
        'Lee de corrido y luego adivina: «Blanca por dentro, verde por fuera; si quieres que te lo diga, espera.»',
      respuesta: 'La pera',
    },
  ],
  'cyl-4-cl-f0': [
    {
      titulo: 'El tren de Uyuni',
      texto:
        'Lee: «El tren salió de Oruro a las ocho y llegó a Uyuni a las cuatro de la tarde.» ¿De dónde salió y a qué hora llegó?',
      respuesta: 'Salió de Oruro y llegó a las cuatro de la tarde',
    },
    {
      titulo: 'Botas con barro',
      texto:
        'Lee: «Lucía entró con el paraguas mojado y las botas llenas de barro.» ¿Qué tiempo hacía afuera? ¿Cómo lo sabes?',
      respuesta: 'Estaba lloviendo: el paraguas mojado y el barro lo muestran',
    },
    {
      titulo: '¿Será verdad?',
      texto:
        'Lee el anuncio: «¡Este jugo te hace el más fuerte del curso!» ¿Crees que es verdad? Explica por qué.',
      ayuda: 'Lo importante es que dude del anuncio y dé una razón.',
    },
    {
      titulo: 'La alcancía vacía',
      texto:
        'Lee: «Pedro miró su alcancía vacía y suspiró frente a la vitrina de juguetes.» ¿Cómo se siente Pedro y por qué?',
      ayuda:
        'Triste o desanimado: quiere un juguete y no tiene dinero. Eso no está escrito, se deduce.',
    },
    {
      titulo: 'Pregunta difícil para papá',
      texto:
        'Lee: «La escuela del barrio plantó 50 árboles en la plaza.» Hazle a papá una pregunta cuya respuesta no esté escrita.',
      ayuda: 'Ej.: «¿Para qué plantaron árboles?». No vale preguntar cuántos árboles.',
    },
  ],
  'cyl-4-pt-f0': [
    {
      titulo: '¡Invitación de cumpleaños!',
      texto:
        'Inventa una invitación para tu cumpleaños: qué se celebra, cuándo, dónde y quién invita. Dísela a papá como si la leyeras.',
      ayuda: 'Que no falte ninguno de los cuatro datos.',
    },
    {
      titulo: 'Instrucciones para lavarse',
      texto:
        'Dicta las instrucciones para lavarse las manos: primero qué se necesita y después los pasos numerados.',
      ayuda: 'Un instructivo tiene materiales y pasos en orden.',
    },
    {
      titulo: 'El minibús mágico',
      texto:
        'Inventa un cuento en tres partes sobre un minibús mágico: inicio, nudo (el problema) y desenlace. Cuéntalo en voz alta.',
      ayuda: 'Que el problema del nudo se resuelva en el desenlace.',
    },
    {
      titulo: 'Noticia en la palma',
      texto:
        'Escribe con tu dedo, en la palma de papá, la primera oración de una noticia de tu casa. ¿Él la entiende?',
      ayuda: 'Una noticia empieza diciendo qué pasó y a quién.',
    },
    {
      titulo: 'Afiche para el agua',
      texto:
        'Inventa un afiche para cuidar el agua: un título llamativo y dos consejos. Díselo a la familia.',
      ayuda: 'Que el título sea corto y los consejos claros.',
    },
  ],
  'cyl-4-go-f0': [
    {
      titulo: '¿Suena bien?',
      texto: 'Corrige esta oración: «Las llamas come pasto en el cerro.»',
      respuesta: 'Las llamas comen pasto en el cerro',
    },
    {
      titulo: '¡Aplaude la sílaba fuerte!',
      texto:
        'Di «canción» aplaudiendo cada sílaba, y aplaude más fuerte la que suena más fuerte. ¿Lleva tilde?',
      respuesta: 'can-CIÓN; sí lleva tilde (aguda terminada en n)',
    },
    {
      titulo: 'La coma salvadora',
      texto: 'Lee las dos y di la diferencia: «Vamos a comer, abuela.» y «Vamos a comer abuela.»',
      ayuda: 'Con coma se habla con la abuela; sin coma parece que se la van a comer.',
    },
    {
      titulo: 'Uno o dos saltos',
      texto: 'Da 1 salto si la palabra es aguda y 2 si es grave: papá, mesa, sofá, cama, salteña.',
      respuesta: 'papá 1, mesa 2, sofá 1, cama 2, salteña 2',
    },
    {
      titulo: 'Signos al inicio y al final',
      texto:
        'Escribe en el aire una pregunta corta con sus signos ¿ ?. Recuerda: en castellano van al inicio y al final.',
      ayuda: 'Fíjese en que dibuje el signo de apertura ¿ antes de la primera palabra.',
    },
  ],
}
