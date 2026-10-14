/**
 * Actividades para la casa del Espacio familia (Fase 1, 14-10-2026).
 *
 * Una por indicador CON secuencia del Ministerio y por grupo: la secuencia dice
 * qué hace cada estación en el aula (objetivo y pasos) y aquí está lo mismo
 * bajado a 10-15 minutos en casa, con cosas que hay en cualquier casa y en
 * palabras de padre, no de maestro. Borrador del equipo, no del Ministerio.
 *
 * Los demás indicadores usan la actividad corta de lib/familia.js
 * (actividadDeCasa), armada con la sugerencia «En casa» de la Ruta.
 *
 * Sin IA: «No tengo esos materiales» y «Se frustró» son respuestas escritas
 * para cada actividad.
 *
 * `comprobar` es de dos clases:
 *   - 'preguntas': el padre pregunta y el niño elige (la app dice si está bien
 *     y da una pista, nunca la respuesta).
 *   - 'observar': lo que el padre mira mientras juegan (Inicial no lleva
 *     preguntas de examen).
 */

// El mismo cuento para los tres grupos de Lectura fluida: cambia lo que se
// hace con él, no el texto (así la familia con dos hijos no lee dos cuentos).
export const CUENTO_TITO =
  'Rosa tiene un perro. El perro se llama Tito. Un día, Tito encontró una pelota roja en el patio. Rosa y Tito jugaron hasta la noche.'

export const ACTIVIDADES_CASA = {
  // ── Matemática 3.° · Resolución de problemas, adición ──────────────────────
  'mat-3-n0': {
    N: {
      titulo: 'Juntamos y contamos',
      minutos: 10,
      materiales: ['30 granos, tapitas o piedritas', 'Dos platos o recipientes', 'Papel y lápiz'],
      preparar: 'Pongan los granos sobre la mesa y los dos platos vacíos al lado.',
      decir: 'Vamos a jugar a juntar cosas. Tú cuentas y me dices cuántas hay.',
      explicar: [
        'Ponga algunos granos en un plato (por ejemplo, 8) y pídale que los cuente tocando cada uno.',
        'Ponga otros en el segundo plato (por ejemplo, 5) y que los cuente igual.',
        'Pregúntele: «Si juntamos los dos platos, ¿cuántos habrá?». Que los junte y los cuente.',
      ],
      practicar: [
        'Repitan 3 veces con otras cantidades, sin pasar de 20 en total.',
        'Después de contar, que dibuje los dos grupos con bolitas en el papel.',
        'Al final, que escriba la suma con números debajo del dibujo: 8 + 5 = 13.',
      ],
      ayuda: [
        'Deje que cuente con los dedos o tocando: es parte del aprendizaje.',
        'Si se pierde contando, que separe los que ya contó.',
        'No le diga el resultado: pídale que vuelva a contar.',
      ],
      comprobar: {
        tipo: 'preguntas',
        preguntas: [
          {
            q: 'En un plato hay 12 tapitas y en otro hay 7. ¿Cuántas hay en total?',
            o: ['18', '19', '20'],
            ok: 1,
            pista: 'Pongan 12 tapitas, agreguen 7 más y cuenten todas.',
          },
          {
            q: 'Tenías 15 granos y te dieron 6 más. ¿Cuántos tienes ahora?',
            o: ['9', '20', '21'],
            ok: 2,
            pista: 'Empiecen en 15 y sigan contando 6 más con los dedos: 16, 17…',
          },
        ],
      },
      sinMateriales:
        'Sirve cualquier cosa pequeña: frijoles, botones, fideos, lápices o rayitas en el cuaderno. En vez de platos, dos hojas de papel.',
      seFrustro:
        'Paren un momento. Vuelvan a cantidades más chicas, hasta 10. Terminen con una suma que sí le salga, para que se quede con algo logrado.',
    },
    P: {
      titulo: 'La tienda de la casa',
      minutos: 12,
      materiales: [
        '5 productos de la cocina (arroz, aceite, fideo…)',
        'Papelitos para poner precios',
        'Cuaderno y lápiz',
        'Tapitas o semillas, por si necesita contar',
      ],
      preparar: 'Pongan juntos un precio a cada producto, entre 10 y 150 Bs. Escriban el precio en un papelito.',
      decir: 'Vamos a jugar a la tienda. Tú eres el vendedor y yo voy a comprar. Tienes que cobrarme bien.',
      explicar: [
        'Compre dos productos, por ejemplo arroz de 125 Bs. y aceite de 48 Bs.',
        'Pídale que escriba la suma en su cuaderno, un número debajo del otro.',
        'Que sume primero las unidades, luego las decenas y al final las centenas.',
      ],
      practicar: [
        'Hagan 3 compras distintas. Cada vez, él o ella escribe y resuelve la suma.',
        'En la tercera compra pague con un billete de 200 Bs. y pídale el cambio.',
        'Si se equivoca, que lo compruebe dibujando o contando con tapitas.',
      ],
      ayuda: [
        'Pregunte «¿cómo lo pensaste?» antes de decir si está bien.',
        'No le dé el resultado. Si se traba, use números más chicos.',
        'Felicite el esfuerzo, no solo la respuesta correcta.',
      ],
      comprobar: {
        tipo: 'preguntas',
        preguntas: [
          {
            q: 'Compras arroz de 125 Bs. y aceite de 48 Bs. ¿Cuánto pagas?',
            o: ['163', '173', '183'],
            ok: 1,
            pista: 'Sumen primero 5 + 8. Son 13: se escribe 3 y se lleva 1.',
          },
          {
            q: 'Pagas con 200 Bs. una compra de 173 Bs. ¿Cuánto te devuelven?',
            o: ['27', '37', '127'],
            ok: 0,
            pista: 'Cuenten desde 173 hasta 200: 7 hasta llegar a 180 y 20 más.',
          },
        ],
      },
      sinMateriales:
        'Dibujen los productos en un papel o usen los precios de un folleto. Las tapitas se pueden cambiar por piedritas, botones o rayitas.',
      seFrustro:
        'Paren dos minutos y tomen agua. Vuelvan con sumas hasta 50, con tapitas. Terminen con una suma que sí le salga.',
    },
    L: {
      titulo: 'El problema del mercado',
      minutos: 15,
      materiales: ['Cuaderno y lápiz', 'Una lista de precios del mercado (real o inventada)'],
      preparar: 'Escriban juntos 5 precios del mercado, entre 20 y 300 Bs.',
      decir: 'Hoy tú vas a inventar un problema y me lo vas a explicar como si fueras el profe.',
      explicar: [
        'Pídale que invente un problema de compras con dos o tres productos de la lista.',
        'Que lo resuelva en el cuaderno.',
        'Que le explique en voz alta cómo lo resolvió y por qué está bien.',
      ],
      practicar: [
        'Usted resuelve el problema que él o ella inventó, y comparan resultados.',
        'Agreguen un paso más: «Si pago con 500 Bs., ¿cuánto me devuelven?».',
        'Si hay hermanos menores, que les explique un problema sencillo.',
      ],
      ayuda: [
        'Pídale que justifique: «¿cómo sabes que está bien?».',
        'Si se equivoca, no lo corrija: pregúntele qué pasaría si lo revisa de otra forma.',
        'Valore las explicaciones, no solo el número final.',
      ],
      comprobar: {
        tipo: 'preguntas',
        preguntas: [
          {
            q: 'Compras papa a 135 Bs. y cebolla a 48 Bs. Pagas con 200 Bs. ¿Cuánto te devuelven?',
            o: ['17', '27', '183'],
            ok: 0,
            pista: 'Primero sumen lo que costó todo (183) y después cuenten hasta 200.',
          },
          {
            q: 'Juan ahorró 256 Bs. en marzo y 178 Bs. en abril. ¿Cuánto ahorró en total?',
            o: ['334', '424', '434'],
            ok: 2,
            pista: 'Sumen por partes: 200 + 100, luego 50 + 70, luego 6 + 8.',
          },
        ],
      },
      sinMateriales: 'Basta con papel y lápiz. Si no hay folleto, inventen los precios juntos.',
      seFrustro:
        'Vuelvan a un problema de dos productos con números redondos (50, 100). Que lo explique primero con dibujos y después con números.',
    },
  },

  // ── Comunicación y Lenguajes 2.° · Lectura fluida ─────────────────────────
  'cyl-2-fl': {
    N: {
      titulo: 'Jugamos con las sílabas',
      minutos: 10,
      materiales: ['El cuento de abajo (o cualquier cuento de la casa)', 'Papel y lápiz para escribir 5 palabras'],
      texto: CUENTO_TITO,
      preparar: 'Escriban en papelitos 5 palabras del cuento: perro, Tito, Rosa, pelota, patio.',
      decir: 'Vamos a jugar con los sonidos de las palabras. Primero las aplaudimos.',
      explicar: [
        'Diga una palabra aplaudiendo cada sílaba: pe-lo-ta (3 aplausos).',
        'Que repita la palabra aplaudiendo igual.',
        'Muéstrele el papelito y lean juntos sílaba por sílaba, señalando con el dedo.',
      ],
      practicar: [
        'Hagan lo mismo con las 5 palabras.',
        'Juego del bingo: usted dice una palabra y ella o él busca el papelito.',
        'Al final lean juntos el cuento: usted lee y ella o él dice las palabras que ya conoce.',
      ],
      ayuda: [
        'Vaya despacio: una palabra bien leída vale más que muchas apuradas.',
        'Si no reconoce una sílaba, dígala usted y que la repita.',
        'Celebre cada palabra que lea solo o sola.',
      ],
      comprobar: {
        tipo: 'preguntas',
        preguntas: [
          {
            q: '¿Cuántas sílabas tiene «pe-lo-ta»?',
            o: ['2', '3', '4'],
            ok: 1,
            pista: 'Aplaudan juntos la palabra y cuenten los aplausos.',
          },
          {
            q: '¿Con qué sílaba empieza «perro»?',
            o: ['pe', 'rro', 'to'],
            ok: 0,
            pista: 'Díganla despacio: pe… rro. ¿Cuál suena primero?',
          },
        ],
      },
      sinMateriales:
        'Usen cualquier texto de la casa: una etiqueta, un calendario o el libro de la escuela. Las palabras se pueden escribir en el cuaderno.',
      seFrustro:
        'Bajen a 2 palabras cortas, como «Tito» y «Rosa». Mañana suman una más. Terminen leyendo su propio nombre.',
    },
    P: {
      titulo: 'Leemos juntos',
      minutos: 10,
      materiales: ['El cuento de abajo (o cualquier cuento de la casa)', 'Un lápiz para señalar'],
      texto: CUENTO_TITO,
      preparar: 'Siéntense juntos con buena luz. Tengan el cuento a la vista de los dos.',
      decir: 'Hoy vamos a leer juntos. Primero leo yo y tú me sigues con el dedo.',
      explicar: [
        'Lea usted la primera oración despacio, señalando cada palabra.',
        'Que repita la misma oración, señalando con el dedo.',
        'Cuando llegan a un punto, los dos hacen una pausa y respiran.',
      ],
      practicar: [
        'Lean el cuento completo así, oración por oración.',
        'Luego léanlo juntos, en voz alta, al mismo tiempo.',
        'Al final lo lee solo o sola. Si se traba, lean la palabra por sílabas: Ti-to, pe-lo-ta.',
      ],
      ayuda: [
        'No le apure. Leer lento y bien es mejor que rápido.',
        'Si se equivoca, señale la palabra y deje que lo intente otra vez.',
        'Lean el mismo cuento 2 o 3 días seguidos: repetir ayuda.',
      ],
      comprobar: {
        tipo: 'preguntas',
        preguntas: [
          { q: '¿Cómo se llama el perro?', o: ['Rosa', 'Tito', 'Pelota'], ok: 1, pista: 'Busquen juntos la respuesta en la segunda oración.' },
          { q: '¿De qué color era la pelota?', o: ['Azul', 'Verde', 'Roja'], ok: 2, pista: 'Vuelvan a leer la tercera oración.' },
        ],
      },
      sinMateriales:
        'Usen cualquier texto corto de la casa: una etiqueta, un calendario o el libro de la escuela. Bastan 3 o 4 oraciones.',
      seFrustro:
        'Cambien de turno: que señale mientras usted lee. Mañana intenten solo con 2 oraciones. Terminen con algo que ya sabe leer.',
    },
    L: {
      titulo: 'Leo, cuento y dibujo',
      minutos: 15,
      materiales: ['El cuento de abajo (o cualquier cuento de la casa)', 'Hoja y colores'],
      texto: CUENTO_TITO,
      preparar: 'Tengan el cuento y una hoja para dibujar.',
      decir: 'Hoy lees tú y después me cuentas qué pasó, como si yo no lo supiera.',
      explicar: [
        'Que lea el cuento en voz alta, solo o sola.',
        'Pídale que le cuente con sus palabras qué pasó al principio, en el medio y al final.',
        'Hágale las preguntas de «Comprobar».',
      ],
      practicar: [
        'Que dibuje la parte que más le gustó.',
        'Debajo del dibujo, que escriba una oración sobre lo que pasó.',
        'Si quiere, que invente qué pasó al día siguiente.',
      ],
      ayuda: [
        'Escuche hasta el final antes de corregir.',
        'Pregunte «¿cómo lo sabes?» para que vuelva al texto.',
        'Valore sus ideas: no hay un solo dibujo correcto.',
      ],
      comprobar: {
        tipo: 'preguntas',
        preguntas: [
          { q: '¿Qué encontró Tito en el patio?', o: ['Un hueso', 'Una pelota roja', 'Un gato'], ok: 1, pista: 'Busquen la oración que dice «encontró».' },
          { q: '¿Qué pasó al final del cuento?', o: ['Tito se perdió', 'Rosa se fue a dormir', 'Rosa y Tito jugaron hasta la noche'], ok: 2, pista: 'Lean juntos la última oración.' },
        ],
      },
      sinMateriales: 'Si no hay colores, basta con lápiz. Sirve cualquier cuento corto de la casa.',
      seFrustro:
        'Que le cuente el cuento con dibujos en vez de palabras, o que lo actúen juntos. Escribir puede quedar para otro día.',
    },
  },

  // ── Inicial 1.er año · Coordina movimientos ───────────────────────────────
  'ini-1-mo0': {
    P: {
      titulo: 'Saltamos las líneas',
      minutos: 10,
      materiales: ['Tiza, cinta o palitos para marcar 5 líneas en el piso', 'Un espacio libre en el patio o el cuarto'],
      preparar: 'Marquen 5 líneas en el piso, separadas un paso grande entre sí.',
      decir: '¡Vamos a jugar a saltar como conejos! Mira cómo lo hago yo.',
      explicar: [
        'Salte usted primero con los dos pies juntos sobre cada línea.',
        'Tómele de la mano y salten juntos.',
        'Luego que lo intente con menos ayuda, solo mirándole.',
      ],
      practicar: [
        'Que salte las 5 líneas con los dos pies juntos.',
        'Que camine sobre una línea recta sin salirse, como en un puente.',
        'Jueguen a «¡alto!»: corre y se detiene cuando usted lo dice.',
      ],
      ayuda: [
        'Muestre primero y deje que copie: aprende mirando.',
        'Dé la mano al inicio y suéltela poco a poco.',
        'Aplauda cada intento, salga perfecto o no.',
      ],
      comprobar: {
        tipo: 'observar',
        items: [
          'Saltó con los dos pies juntos',
          'Caminó sobre la línea sin salirse',
          'Se detuvo cuando dijimos «¡alto!»',
        ],
      },
      sinMateriales: 'Usen cordones, ropa doblada o las uniones del piso como líneas.',
      seFrustro:
        'Bajen a 2 líneas y salten tomados de la mano. Mañana prueban con una más. Terminen con algo que ya hace bien, como correr.',
    },
    L: {
      titulo: 'El circuito de la casa',
      minutos: 15,
      materiales: ['Almohadas, sillas o cajas para armar obstáculos', 'Un espacio libre'],
      preparar: 'Armen un circuito: saltar una almohada, pasar debajo de una silla, rodear una caja.',
      decir: '¡Armamos una carrera de obstáculos! ¿Puedes hacerla tú solo?',
      explicar: [
        'Recorran juntos el circuito despacio una vez.',
        'Dígale las indicaciones una por una: «salta, ahora pasa por abajo…».',
        'Luego que lo haga sin ayuda.',
      ],
      practicar: [
        'Que repita el circuito 3 veces.',
        'Cambien el orden de los obstáculos y que lo vuelva a intentar.',
        'Que invente un obstáculo nuevo y le enseñe cómo pasarlo.',
      ],
      ayuda: [
        'Deje que lo resuelva solo antes de ayudar.',
        'Cuide que el espacio sea seguro, sin esquinas duras cerca.',
        'Celebre cuando lo logre sin ayuda.',
      ],
      comprobar: {
        tipo: 'observar',
        items: [
          'Hizo el circuito completo sin ayuda',
          'Siguió las indicaciones en orden',
          'Se movió con control, sin caerse',
        ],
      },
      sinMateriales: 'Sirven cojines, ropa enrollada, una escoba en el piso o cualquier cosa blanda.',
      seFrustro:
        'Acorten el circuito a 2 obstáculos y háganlo juntos. Terminen con su obstáculo favorito.',
    },
  },
}
