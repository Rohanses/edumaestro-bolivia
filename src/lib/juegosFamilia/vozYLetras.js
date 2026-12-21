/**
 * Juegos de HABLAR, LEER EN VOZ ALTA y ESCRIBIR de 1.° a 3.° de Primaria
 * (cartilla, 19-12-2026). Hasta hoy expresión oral, fluidez y producción de
 * textos no tenían ningún juego: eran sólo la actividad en casa.
 *
 * La regla de siempre se mantiene (RM 0001/2026 Art. 52, escalera.js): esos
 * aprendizajes se trabajan hablando, leyendo y escribiendo CON la familia, así
 * que el celular no los califica. El juego guía al niño (graba su voz, arma el
 * texto, lee la palabra) y al final la mamá o el papá escucha o mira y dice
 * cómo le fue: eso mueve la escalera, igual que «¿Cómo les fue?» en la
 * actividad en casa (cerrarCasa).
 *
 * La voz grabada se queda en el celular, en la memoria de la pantalla: no se
 * sube a ningún lado y se borra al salir.
 *
 * Cuatro moldes, para que cada juego nuevo sea sólo contenido:
 *   grabar     mira la guía (dibujos, preguntas) y se graba hablando
 *   leerVoz    lee una palabra u oración en voz alta y toca su dibujo
 *   ordenar    toca las partes de un texto en orden (invitación, carta, receta)
 *   completar  elige la palabra de cada hueco y copia el texto en su cuaderno
 */
import { mezclar } from './generadores.js'
import { VOZ_Y_LETRAS_456 } from './vozYLetras456.js'

// ── 1.° de Primaria ──────────────────────────────────────────────────────────
const G1 = [
  {
    id: 'saludo-grabado',
    grado: 1,
    aprendizaje: 'cyl-1-eo-f0',
    nombre: 'Mi saludo grabado',
    emoji: '🎙️',
    molde: 'grabar',
    consigna: 'Saluda y cuéntanos quién eres. Graba tu voz.',
    guia: [
      ['👋', '¡Hola! Me llamo…'],
      ['🎂', 'Tengo … años.'],
      ['🏠', 'Vivo en…'],
      ['❤️', 'Lo que más me gusta es…'],
    ],
    escuchar: [
      'Dijo su nombre y su edad con voz clara.',
      'Habló sin apurarse, para que se le entienda.',
      'Dijo algo que le gusta.',
    ],
  },
  {
    id: 'cuentalo-tu',
    grado: 1,
    aprendizaje: 'cyl-1-eo-f0',
    nombre: 'Cuéntalo tú',
    emoji: '📖',
    molde: 'grabar',
    consigna: 'Mira los dibujos en orden y cuenta qué pasa. Graba tu cuento.',
    historias: [
      {
        titulo: 'La semilla de maíz',
        guia: [
          ['🌱', 'Primero: la abuela siembra una semilla.'],
          ['🌧️', 'Después: llueve y la planta crece.'],
          ['🌽', 'Al final: cosechan choclos.'],
        ],
      },
      {
        titulo: 'El perrito perdido',
        guia: [
          ['🐶', 'Primero: un perrito se pierde en la feria.'],
          ['🔎', 'Después: Inti lo busca por todas partes.'],
          ['🏡', 'Al final: lo encuentra y vuelven a casa.'],
        ],
      },
      {
        titulo: 'El pan de la mañana',
        guia: [
          ['🌅', 'Primero: Wara se despierta temprano.'],
          ['🥖', 'Después: va con su mamá a comprar pan.'],
          ['☕', 'Al final: toman api con pan en familia.'],
        ],
      },
      {
        titulo: 'La llama y la lluvia',
        guia: [
          ['🦙', 'Primero: la llama come pasto en el cerro.'],
          ['⛈️', 'Después: empieza a llover fuerte.'],
          ['🛖', 'Al final: el pastor la lleva al corral.'],
        ],
      },
    ],
    escuchar: [
      'Contó las tres partes en orden: primero, después y al final.',
      'Usó palabras como «primero», «después» o «al final».',
      'Se le entendió todo lo que dijo.',
    ],
  },
  {
    id: 'palabras-de-mi-tierra',
    grado: 1,
    aprendizaje: 'cyl-1-fl-f0',
    nombre: 'Palabras de mi tierra',
    emoji: '🌄',
    molde: 'leerVoz',
    consigna: 'Lee la palabra en voz alta. Después toca su dibujo.',
    items: [
      {
        leer: 'wawa',
        dibujo: '👶',
        otros: ['☀️', '💧'],
        dato: 'Wawa es bebé, en quechua y en aymara.',
      },
      { leer: 'inti', dibujo: '☀️', otros: ['🏠', '🌙'], dato: 'Inti es sol, en quechua.' },
      { leer: 'uta', dibujo: '🏠', otros: ['🐶', '💧'], dato: 'Uta es casa, en aymara.' },
      { leer: 'yaku', dibujo: '💧', otros: ['☀️', '🌽'], dato: 'Yaku es agua, en quechua.' },
      { leer: 'phaxsi', dibujo: '🌙', otros: ['☀️', '👶'], dato: 'Phaxsi es luna, en aymara.' },
      { leer: 'misi', dibujo: '🐱', otros: ['🐶', '🦙'], dato: 'Misi es gato, en quechua.' },
      { leer: 'allqu', dibujo: '🐶', otros: ['🐱', '🐦'], dato: 'Allqu es perro, en quechua.' },
      {
        leer: 'tata',
        dibujo: '👨',
        otros: ['👶', '🏠'],
        dato: 'Tata es papá o señor, en quechua y aymara.',
      },
    ],
    escuchar: [
      'Leyó cada palabra en voz alta, sílaba por sílaba si hacía falta.',
      'Eligió el dibujo después de leer, no antes.',
    ],
  },
  {
    id: 'loteria-de-palabras',
    grado: 1,
    aprendizaje: 'cyl-1-fl-f0',
    nombre: 'Lotería de palabras',
    emoji: '🎴',
    molde: 'leerVoz',
    consigna: 'Lee la palabra en voz alta y toca el dibujo que va con ella.',
    items: [
      { leer: 'choclo', dibujo: '🌽', otros: ['🍌', '🥔'] },
      { leer: 'nube', dibujo: '☁️', otros: ['🌳', '🐟'] },
      { leer: 'nido', dibujo: '🪺', otros: ['🌳', '🥚'] },
      { leer: 'luna', dibujo: '🌙', otros: ['☀️', '⭐'] },
      { leer: 'mesa', dibujo: '🪑', otros: ['🛏️', '🚪'] },
      { leer: 'sopa', dibujo: '🍲', otros: ['🍞', '🥛'] },
      { leer: 'papa', dibujo: '🥔', otros: ['🌽', '🍎'] },
      { leer: 'ratón', dibujo: '🐭', otros: ['🐱', '🐰'] },
      { leer: 'piña', dibujo: '🍍', otros: ['🍌', '🍇'] },
      { leer: 'dedo', dibujo: '☝️', otros: ['👂', '👃'] },
    ],
    escuchar: ['Leyó la palabra en voz alta antes de tocar.', 'No adivinó: leyó todas las letras.'],
  },
  {
    id: 'lee-y-elige',
    grado: 1,
    aprendizaje: 'cyl-1-fl-f0',
    nombre: 'Lee y elige el dibujo',
    emoji: '🖼️',
    molde: 'leerVoz',
    consigna: 'Lee la oración en voz alta. Después toca el dibujo que la muestra.',
    items: [
      { leer: 'La llama come pasto.', dibujo: '🦙', otros: ['🐶', '🐟'] },
      { leer: 'Wara toma api caliente.', dibujo: '☕', otros: ['🍦', '🍉'] },
      { leer: 'El sol sale por el cerro.', dibujo: '🌄', otros: ['🌧️', '🌙'] },
      { leer: 'Inti juega con la pelota.', dibujo: '⚽', otros: ['📚', '🛏️'] },
      { leer: 'La abuela teje un aguayo.', dibujo: '🧶', otros: ['🍳', '🚲'] },
      { leer: 'El cóndor vuela alto.', dibujo: '🦅', otros: ['🐢', '🐄'] },
      { leer: 'Mamá vende papas en la feria.', dibujo: '🥔', otros: ['🍕', '🧸'] },
      { leer: 'Llueve mucho hoy.', dibujo: '🌧️', otros: ['☀️', '❄️'] },
    ],
    escuchar: [
      'Leyó la oración entera en voz alta, sin saltarse palabras.',
      'Se detuvo en el punto final.',
    ],
  },
  {
    id: 'lista-del-mercado',
    grado: 1,
    aprendizaje: 'cyl-1-pt-f0',
    nombre: 'La lista del mercado',
    emoji: '🧺',
    molde: 'completar',
    consigna: 'Ayuda a mamá a escribir la lista. Toca la palabra que falta.',
    textos: [
      {
        titulo: 'Lista para el mercado',
        lineas: [
          ['🥔 1 arroba de ', ['papa', 'pala', 'pipa']],
          ['🍅 2 kilos de ', ['tomate', 'tomo', 'tapete']],
          ['🌽 5 ', ['choclos', 'chocolates', 'chicles']],
          ['🍌 1 mano de ', ['plátano', 'plato', 'patio']],
        ],
      },
      {
        titulo: 'Lista para la salteña',
        lineas: [
          ['🥩 carne y ', ['papa', 'pipa', 'pala']],
          ['🧅 una ', ['cebolla', 'ceja', 'cena']],
          ['🥚 seis ', ['huevos', 'huesos', 'uvas']],
          ['🫑 un poco de ', ['ají', 'ajo', 'así']],
        ],
      },
    ],
    escribir: 'Ahora copia la lista en tu cuaderno, con letra clara.',
    escuchar: [
      'Copió las palabras en su cuaderno sin que le falten letras.',
      'Escribió cada cosa en su propia línea, como una lista.',
    ],
  },
  {
    id: 'tarjeta-abuela',
    grado: 1,
    aprendizaje: 'cyl-1-pt-f0',
    nombre: 'Tarjeta para la abuela',
    emoji: '💌',
    molde: 'completar',
    consigna: 'Arma una tarjeta bonita. Toca la palabra que falta.',
    textos: [
      {
        titulo: 'Tarjeta de cumpleaños',
        lineas: [
          ['Querida ', ['abuela', 'abeja', 'oveja'], ':'],
          ['¡Feliz ', ['cumpleaños', 'campana', 'cuchara'], '!'],
          ['Te quiero ', ['mucho', 'mucha', 'muchos'], '.'],
          ['Con todo mi ', ['cariño', 'camino', 'carrito'], '.'],
        ],
      },
      {
        titulo: 'Tarjeta de gracias',
        lineas: [
          ['Querido ', ['abuelo', 'abuela', 'abeja'], ':'],
          ['Gracias por la ', ['sopa', 'sapo', 'sopla'], '.'],
          ['Estaba muy ', ['rica', 'risa', 'roca'], '.'],
          ['Un abrazo ', ['fuerte', 'fuente', 'frente'], '.'],
        ],
      },
    ],
    escribir: 'Copia la tarjeta en una hoja, firma con tu nombre y regálasela.',
    escuchar: [
      'Copió la tarjeta con mayúscula al empezar.',
      'Firmó con su nombre.',
      'Se entiende lo que escribió.',
    ],
  },
]

// ── 2.° de Primaria ──────────────────────────────────────────────────────────
const G2 = [
  {
    id: 'arma-invitacion',
    grado: 2,
    aprendizaje: 'cyl-2-pt-f0',
    nombre: 'Arma la invitación',
    emoji: '🎉',
    molde: 'ordenar',
    consigna: 'Toca las partes de la invitación en orden, de arriba abajo.',
    textos: [
      {
        titulo: 'Invitación al cumpleaños',
        partes: [
          ['Para', 'Para: mis compañeros de 2.° A'],
          ['Qué', 'Te invito a mi cumpleaños.'],
          ['Cuándo', 'Día: sábado 12, a las 15:00.'],
          ['Dónde', 'Lugar: mi casa, calle Junín 45.'],
          ['Quién', 'Te espero. Wara.'],
        ],
      },
      {
        titulo: 'Invitación a la feria de la escuela',
        partes: [
          ['Para', 'Para: las familias de 2.° B'],
          ['Qué', 'Les invitamos a la feria de comidas.'],
          ['Cuándo', 'Día: viernes 20, a las 10:00.'],
          ['Dónde', 'Lugar: el patio de la escuela.'],
          ['Quién', 'Los esperamos. Los niños de 2.° B.'],
        ],
      },
      {
        titulo: 'Invitación al Año Nuevo Andino',
        partes: [
          ['Para', 'Para: mi familia'],
          ['Qué', 'Vamos a recibir el primer sol del Año Nuevo Andino.'],
          ['Cuándo', 'Día: 21 de junio, a las 6:00.'],
          ['Dónde', 'Lugar: el cerro del pueblo.'],
          ['Quién', 'Con cariño, Inti.'],
        ],
      },
    ],
    escribir: 'Ahora escribe tu propia invitación en el cuaderno, con las cinco partes.',
    escuchar: [
      'Su invitación tiene para quién, qué, cuándo, dónde y quién invita.',
      'Empezó cada línea con mayúscula y terminó con punto.',
    ],
  },
  {
    id: 'describe-animal',
    grado: 2,
    aprendizaje: 'cyl-2-pt-f0',
    nombre: 'Describe al animal',
    emoji: '🐻',
    molde: 'completar',
    consigna: 'Completa la descripción. Toca la palabra que va.',
    textos: [
      {
        titulo: 'El jucumari',
        lineas: [
          ['El jucumari es un oso ', ['grande', 'pequeñito', 'verde'], '.'],
          ['Tiene el pelo ', ['negro', 'rosado', 'azul'], '.'],
          ['Alrededor de los ojos tiene manchas ', ['claras', 'rojas', 'moradas'], '.'],
          ['Vive en los bosques de los ', ['Yungas', 'mares', 'desiertos'], '.'],
        ],
      },
      {
        titulo: 'La llama',
        lineas: [
          ['La llama tiene el cuello ', ['largo', 'corto', 'cuadrado'], '.'],
          ['Su lana es ', ['suave', 'dura', 'mojada'], '.'],
          ['Vive en el ', ['altiplano', 'río', 'mar'], '.'],
          ['Come ', ['pasto', 'pescado', 'carne'], '.'],
        ],
      },
      {
        titulo: 'La paraba barba azul',
        lineas: [
          ['La paraba es un ave de muchos ', ['colores', 'dientes', 'pies'], '.'],
          ['Sus alas son azules y su pecho es ', ['amarillo', 'gris', 'negro'], '.'],
          ['Tiene el pico ', ['fuerte', 'blando', 'largo y fino'], '.'],
          ['Vive sólo en ', ['Bolivia', 'el polo', 'la luna'], '.'],
        ],
      },
    ],
    escribir: 'Copia la descripción en tu cuaderno y dibuja al animal al lado.',
    escuchar: [
      'Usó palabras que dicen cómo es: grande, negro, suave…',
      'Copió las oraciones completas, con punto final.',
    ],
  },
  {
    id: 'primero-despues-api',
    grado: 2,
    aprendizaje: 'cyl-2-pt-f0',
    nombre: 'Primero, después, al final',
    emoji: '🥣',
    molde: 'ordenar',
    consigna: 'Ordena los pasos. Toca primero lo que se hace primero.',
    textos: [
      {
        titulo: 'Cómo preparar api',
        partes: [
          ['Primero', 'Primero, remojamos el maíz morado molido en agua fría.'],
          ['Después', 'Después, hervimos agua con canela y clavo de olor.'],
          ['Luego', 'Luego, echamos el maíz y movemos sin parar.'],
          ['Al final', 'Al final, ponemos azúcar y servimos caliente.'],
        ],
      },
      {
        titulo: 'Cómo lavarse las manos',
        partes: [
          ['Primero', 'Primero, nos mojamos las manos con agua.'],
          ['Después', 'Después, nos ponemos jabón y frotamos.'],
          ['Luego', 'Luego, nos enjuagamos bien.'],
          ['Al final', 'Al final, nos secamos con una toalla limpia.'],
        ],
      },
    ],
    escribir:
      'Escribe en tu cuaderno los pasos de algo que sabes hacer, con primero, después y al final.',
    escuchar: ['Escribió los pasos en orden.', 'Usó «primero», «después» y «al final».'],
  },
  {
    id: 'mi-historia',
    grado: 2,
    aprendizaje: 'cyl-2-eo-f0',
    nombre: 'Mi historia',
    emoji: '🧒',
    molde: 'grabar',
    consigna: 'Cuenta tu historia, desde que naciste hasta hoy. Graba tu voz.',
    guia: [
      ['👶', 'Nací en… (¿dónde?)'],
      ['🚼', 'Cuando era wawa me gustaba…'],
      ['🎒', 'Entré a la escuela y conocí a…'],
      ['🧒', 'Ahora tengo … años y me gusta…'],
    ],
    escuchar: [
      'Contó las cosas en orden, de cuando era wawa hasta hoy.',
      'Dijo al menos un recuerdo con detalles.',
      'Habló con voz clara y sin apurarse.',
    ],
  },
  {
    id: 'receta-majadito',
    grado: 2,
    aprendizaje: 'cyl-2-pt-f0',
    nombre: 'Sigue la receta',
    emoji: '🍳',
    molde: 'ordenar',
    consigna: 'Ordena los pasos de la receta.',
    textos: [
      {
        titulo: 'Majadito',
        partes: [
          ['1', 'Freímos la cebolla y el tomate picados.'],
          ['2', 'Agregamos el charque deshilachado.'],
          ['3', 'Echamos el arroz y el agua, con un poco de urucú.'],
          ['4', 'Cocinamos hasta que el arroz esté suave.'],
          ['5', 'Servimos con huevo frito y plátano.'],
        ],
      },
    ],
    escribir: 'Copia la receta en tu cuaderno con los números de cada paso.',
    escuchar: ['Copió los pasos en orden y con su número.', 'Las oraciones se entienden.'],
  },
]

// ── 3.° de Primaria ──────────────────────────────────────────────────────────
const G3 = [
  {
    id: 'exposicion-minuto',
    grado: 3,
    aprendizaje: 'cyl-3-eo-f0',
    nombre: 'Mi exposición de un minuto',
    emoji: '🎤',
    molde: 'grabar',
    consigna: 'Habla un minuto de tu animal favorito. Sigue el guion y grábate.',
    guia: [
      ['1️⃣', 'Inicio: «Hoy les voy a hablar de…»'],
      ['2️⃣', 'Desarrollo: cómo es, dónde vive y qué come.'],
      ['3️⃣', 'Cierre: «Me gusta porque…» y «Gracias por escucharme».'],
    ],
    ideas: ['🦙 la llama', '🦅 el cóndor', '🐬 el bufeo', '🦜 la paraba', '🐆 el jaguar'],
    escuchar: [
      'Tuvo inicio, desarrollo y cierre.',
      'Dio al menos dos datos del animal.',
      'Habló fuerte y claro, mirando como si tuviera público.',
    ],
  },
  {
    id: 'mi-anecdota',
    grado: 3,
    aprendizaje: 'cyl-3-eo-f0',
    nombre: 'Mi anécdota',
    emoji: '😄',
    molde: 'grabar',
    consigna: 'Cuenta algo que te pasó de verdad. Graba tu anécdota.',
    guia: [
      ['🗓️', '¿Cuándo pasó y dónde estabas?'],
      ['👥', '¿Quiénes estaban contigo?'],
      ['❗', '¿Qué pasó? ¿Hubo un problema o una sorpresa?'],
      ['🏁', '¿Cómo terminó y qué sentiste?'],
    ],
    ideas: [
      'Un día en la feria',
      'Una fiesta del pueblo',
      'Algo chistoso con tu mascota',
      'Un viaje en flota',
    ],
    escuchar: [
      'Dijo cuándo, dónde y quiénes estaban.',
      'Contó lo que pasó en orden.',
      'Dijo cómo terminó o qué sintió.',
    ],
  },
  {
    id: 'arma-carta',
    grado: 3,
    aprendizaje: 'cyl-3-pt-f0',
    nombre: 'Arma la carta',
    emoji: '✉️',
    molde: 'ordenar',
    consigna: 'Toca las partes de la carta en orden, de arriba abajo.',
    textos: [
      {
        titulo: 'Carta a la prima',
        partes: [
          ['Lugar y fecha', 'Cochabamba, 15 de mayo de 2027'],
          ['Saludo', 'Querida prima Ana:'],
          ['Mensaje', 'Te cuento que en mi escuela hicimos una feria de ciencias y ganamos.'],
          ['Despedida', 'Te extraño mucho. Un abrazo.'],
          ['Firma', 'Tu prima, Wara'],
        ],
      },
      {
        titulo: 'Carta a la profesora',
        partes: [
          ['Lugar y fecha', 'El Alto, 2 de octubre de 2027'],
          ['Saludo', 'Querida profesora Marta:'],
          ['Mensaje', 'Gracias por enseñarnos a leer cuentos y a cuidar el huerto.'],
          ['Despedida', 'Con cariño, de su estudiante.'],
          ['Firma', 'Inti'],
        ],
      },
      {
        titulo: 'Carta al abuelo',
        partes: [
          ['Lugar y fecha', 'Trinidad, 10 de agosto de 2027'],
          ['Saludo', 'Querido abuelo:'],
          ['Mensaje', 'En las vacaciones quiero ir a pescar contigo al río Mamoré.'],
          ['Despedida', 'Te mando muchos besos.'],
          ['Firma', 'Tu nieto, Juan'],
        ],
      },
    ],
    escribir:
      'Ahora escribe en tu cuaderno tu propia carta a alguien de tu familia, con sus cinco partes.',
    escuchar: [
      'Su carta tiene lugar y fecha, saludo, mensaje, despedida y firma.',
      'El saludo termina con dos puntos (:).',
      'El mensaje cuenta algo con al menos dos oraciones.',
    ],
  },
  {
    id: 'receta-cunape',
    grado: 3,
    aprendizaje: 'cyl-3-pt-f0',
    nombre: 'Sigue la receta',
    emoji: '🧀',
    molde: 'ordenar',
    consigna: 'Ordena los pasos para hacer cuñapés.',
    textos: [
      {
        titulo: 'Cuñapés',
        partes: [
          ['Ingredientes', 'Necesitamos almidón de yuca, queso rallado, un huevo y leche.'],
          ['Paso 1', 'Mezclamos el almidón con el queso.'],
          ['Paso 2', 'Agregamos el huevo y un poco de leche hasta tener una masa suave.'],
          ['Paso 3', 'Hacemos bolitas y las ponemos en una lata.'],
          ['Paso 4', 'Las horneamos hasta que estén doraditas.'],
        ],
      },
      {
        titulo: 'Refresco de mocochinchi',
        partes: [
          ['Ingredientes', 'Necesitamos mocochinchis, agua, canela y azúcar.'],
          ['Paso 1', 'Lavamos los mocochinchis y los remojamos una noche.'],
          ['Paso 2', 'Los hervimos con canela durante media hora.'],
          ['Paso 3', 'Agregamos azúcar y dejamos enfriar.'],
          ['Paso 4', 'Servimos frío con un mocochinchi en cada vaso.'],
        ],
      },
    ],
    escribir:
      'Escribe en tu cuaderno una receta de tu casa: primero los ingredientes, después los pasos.',
    escuchar: [
      'Escribió los ingredientes antes que los pasos.',
      'Los pasos están en orden y cada uno empieza con mayúscula.',
    ],
  },
]

export const VOZ_Y_LETRAS = [...G1, ...G2, ...G3, ...VOZ_Y_LETRAS_456]
export const juegoVoz = (id) => VOZ_Y_LETRAS.find((j) => j.id === id) ?? null

/** El material de una vez: elige una historia o un texto, o mezcla los ítems. */
export function armarVoz(j, azar = Math.random) {
  const uno = (lista) => lista[Math.floor(azar() * lista.length)]
  if (j.molde === 'grabar') {
    const h = j.historias ? uno(j.historias) : null
    return { titulo: h?.titulo ?? null, guia: h?.guia ?? j.guia, ideas: j.ideas ?? [] }
  }
  if (j.molde === 'leerVoz') {
    return {
      items: mezclar(j.items)
        .slice(0, 5)
        .map((it) => ({ ...it, ops: mezclar([it.dibujo, ...it.otros]) })),
    }
  }
  const t = uno(j.textos)
  if (j.molde === 'ordenar') {
    let mezcla = mezclar(t.partes.map((_, i) => i))
    for (let k = 0; k < 5 && mezcla.every((x, i) => x === i); k++) mezcla = mezclar(mezcla)
    return { titulo: t.titulo, partes: t.partes, mezcla }
  }
  // completar: la primera opción de cada línea es la buena.
  return {
    titulo: t.titulo,
    lineas: t.lineas.map(([texto, [ok, ...malas], fin = '']) => ({
      texto,
      fin,
      ok,
      ops: mezclar([ok, ...malas]),
    })),
  }
}

/** Lo que dice la mamá o el papá al final, tal como lo guarda cerrarCasa. */
export const RESPUESTAS = [
  ['si', '✅ Lo hizo bien'],
  ['costo', '🙂 Le costó un poco'],
  ['no', '🔁 Todavía no'],
]
