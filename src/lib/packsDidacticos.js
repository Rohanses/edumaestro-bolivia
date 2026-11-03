/**
 * Packs didácticos: estrategias listas para el aula de Inicial y Primaria.
 *
 * Se ven gratis; el PDF completo (guía + hojas) se descarga gratis o con
 * COSTO_PACK créditos. Los datos viven aquí y no en la página porque también
 * los usan el generador de las hojas y las pruebas.
 *
 * Las hojas impresas van en blanco y negro con dibujos para colorear: casi
 * todas las maestras fotocopian. El color (aguayo) queda para la pantalla.
 */

export const COSTO_PACK = 4

export const PACKS = [
  {
    id: 'tiendita',
    listo: true,
    titulo: 'La tiendita del curso',
    nivel: 'Primaria',
    grado: '3.°',
    area: 'Matemática',
    mejora: 'calculo',
    aprendizaje: 'Adición y sustracción en problemas',
    duracion: '2 periodos',
    tono: 'from-[#ffe6cc] to-[#fcc896]',
    chip: 'bg-accent/15 text-accent-strong',
    dibujo: 'tiendita',
    gratis: false,
    nuevo: true,
    etapa: 1,
  },
  {
    id: 'lectura',
    listo: true,
    titulo: 'Leo, repito y actúo',
    subt: 'Lectura repetida y teatro de lectores',
    nivel: 'Primaria',
    grado: '1.° a 4.°',
    area: 'Comunicación y Lenguajes',
    mejora: 'lectura',
    aprendizaje: 'Lectura fluida',
    duracion: '15 min diarios',
    tono: 'from-[#fbe0ea] to-[#f4b6cd]',
    chip: 'bg-primary/10 text-primary',
    dibujo: 'teatro',
    gratis: true,
    nuevo: true,
    etapa: 1,
  },
  {
    id: 'rincones',
    listo: true,
    titulo: 'Rincones de juego-trabajo',
    nivel: 'Inicial',
    grado: '1.° y 2.°',
    area: 'Las 3 dimensiones',
    mejora: 'inicial',
    aprendizaje: 'Motriz, pensamiento y lenguaje, socioafectiva',
    duracion: '40 min',
    tono: 'from-[#d9f0e3] to-[#a8dcc0]',
    chip: 'bg-success/15 text-success',
    dibujo: 'rincones',
    gratis: true,
    nuevo: true,
    etapa: 1,
  },
  {
    id: 'sonidos',
    listo: true,
    titulo: 'Juegos de sonidos',
    nivel: 'Inicial',
    grado: '2.° y Primaria 1.°',
    area: 'Comunicación y Lenguajes',
    mejora: 'lectura',
    aprendizaje: 'Conciencia fonológica',
    duracion: '20 min',
    tono: 'from-[#dde4f6] to-[#b3c2ea]',
    chip: 'bg-[#8e44ad]/12 text-[#7a3b95]',
    dibujo: 'sonidos',
    gratis: false,
    nuevo: true,
    etapa: 1,
  },
  {
    id: 'llama',
    listo: true,
    titulo: 'La carrera de la llamita',
    nivel: 'Inicial',
    grado: '2.° y Primaria 1.°',
    area: 'Matemática',
    mejora: 'calculo',
    aprendizaje: 'Contar y comparar números',
    duracion: '20 min',
    tono: 'from-[#fff1c9] to-[#fbdc85]',
    chip: 'bg-[#c99a1a]/15 text-[#8a6a10]',
    dibujo: 'llama',
    gratis: false,
    etapa: 2,
  },
  {
    id: 'charla',
    listo: true,
    titulo: 'Charla de números',
    nivel: 'Primaria',
    grado: '1.° a 6.°',
    area: 'Matemática',
    mejora: 'calculo',
    aprendizaje: 'Cálculo mental',
    duracion: '15 min diarios',
    tono: 'from-[#ffe6cc] to-[#fcc896]',
    chip: 'bg-[#087e87]/12 text-[#087e87]',
    dibujo: 'charla',
    gratis: true,
    etapa: 2,
  },
  {
    id: 'feria',
    titulo: 'Problemas de la feria',
    nivel: 'Primaria',
    grado: '2.° a 4.°',
    area: 'Matemática',
    mejora: 'calculo',
    aprendizaje: 'Resolución de problemas',
    duracion: '2 periodos',
    tono: 'from-[#fbe0ea] to-[#f4b6cd]',
    chip: 'bg-accent/15 text-accent-strong',
    dibujo: 'feria',
    gratis: false,
    etapa: 2,
  },
  {
    id: 'semaforo',
    titulo: 'Mi semáforo',
    nivel: 'Primaria',
    grado: '2.° a 6.°',
    area: 'Todas las áreas',
    mejora: 'auto',
    aprendizaje: 'Autoevaluación (5 puntos)',
    duracion: '10 min al cierre',
    tono: 'from-[#d9f0e3] to-[#a8dcc0]',
    chip: 'bg-success/15 text-success',
    dibujo: 'semaforo',
    gratis: true,
    etapa: 2,
  },
]

/*
 * Guía de cada pack. Los momentos siguen la Práctica-Teoría-Valoración-Producción de los
 * Planes 2023; los grupos salen de la Ruta de refuerzo del Cuaderno. El texto «Para tu PDC»
 * es la línea que el botón «+ A mi PDC» copia para estrategias metodológicas.
 */
export const GUIAS = {
  tiendita: {
    para: 'resuelva sumas y restas de hasta tres cifras comprando y vendiendo',
    momentos: [
      ['Práctica', 15, 'Arman la tiendita y compran con billetes de papel.'],
      ['Teoría', 20, 'Dibujan la compra y la escriben en columnas.'],
      ['Valoración', 10, '¿Por qué revisar el cambio? Honestidad y cuidado.'],
      ['Producción', 35, 'Estaciones por nivel e inventan su problema.'],
    ],
    grupos: [
      ['Apoyo', 'Compras sin canje (hoja 3), siempre con billetes.'],
      ['Consolidación', 'Compras de 3 cifras con canje (hoja 4); billetes solo para comprobar.'],
      ['Profundización', 'Presupuesto de Bs 300 (hoja 5) y problemas de 2 pasos.'],
    ],
    pdc: '«La tiendita del curso», resolución de problemas de adición y sustracción de compras con billetes, representación gráfica y escritura simbólica, en estaciones por nivel.',
  },
  lectura: {
    para: 'lea con fluidez: más palabras por minuto, respetando los signos y con expresión',
    momentos: [
      ['Práctica', 4, 'La maestra lee el texto y el curso lo repite en coro.'],
      ['Teoría', 3, 'Los signos ¡ ! y ¿ ? y el punto cambian la voz.'],
      ['Valoración', 2, 'Escuchar al compañero con respeto, sin reírse.'],
      ['Producción', 6, 'Leen en pareja con reloj y pintan su gráfico.'],
    ],
    grupos: [
      ['Apoyo', '«La llama Lulu» leída en eco: la maestra lee una línea y el niño la repite.'],
      ['Consolidación', 'Guion «El zorro y el cóndor» con su pareja lectora.'],
      ['Profundización', 'El personaje con más líneas y leer el guion a un curso menor.'],
    ],
    pdc: 'lectura repetida y teatro de lectores «El zorro y el cóndor»: lectura modelada, en coro y en pareja, con registro de palabras por minuto.',
  },
  rincones: {
    para: 'elija, juegue y cuente lo que hizo en cuatro rincones, trabajando las tres dimensiones',
    momentos: [
      ['Práctica', 25, 'Eligen su rincón en la ronda y juegan.'],
      ['Teoría', 5, 'La maestra nombra lo que hacen: ¿cuántos bloques?, ¿de qué color?'],
      ['Valoración', 5, 'Guardan juntos y cumplen las normas.'],
      ['Producción', 5, 'Cuentan o dibujan lo que hicieron.'],
    ],
    titulo: 'Cuatro rincones, máximo 6 niños en cada uno',
    sinAnexo: true,
    grupos: [
      ['Construcción', 'Bloques, cajas y botellas: torres, puentes y casas.'],
      ['Arte', 'Crayones, masa y papel reciclado.'],
      ['Biblioteca', 'Cuentos con imágenes en una alfombra.'],
      ['Casita', 'Juego de roles: cocinar, vender, cuidar.'],
    ],
    pdc: 'rincones de juego-trabajo (construcción, arte, biblioteca y casita) con elección en la ronda, juego libre orientado y socialización de lo realizado.',
  },
  sonidos: {
    para: 'escuche y juegue con los sonidos de las palabras (sílabas, rimas y sonido inicial) antes de leer',
    momentos: [
      ['Práctica', 8, 'Aplauden las sílabas de las tarjetas.'],
      ['Teoría', 4, 'Descubren palabras que suenan igual al final.'],
      ['Valoración', 3, 'Esperar el turno y escuchar al compañero.'],
      ['Producción', 5, 'Juegan memoria de rimas o el dado de sonidos.'],
    ],
    grupos: [
      ['Apoyo', 'Palabras de 1 y 2 sílabas con aplausos.'],
      ['Consolidación', 'Memoria de rimas: gato y pato.'],
      ['Profundización', 'Sonido inicial y su letra (1.º de Primaria).'],
    ],
    pdc: 'juegos de conciencia fonológica: segmentación silábica con aplausos, rimas y sonido inicial, con tarjetas ilustradas.',
  },
  llama: {
    para: 'cuente, compare y ubique números en una recta jugando en un tablero',
    momentos: [
      ['Práctica', 10, 'En grupos de 4 tiran el dado y avanzan diciendo cada número.'],
      ['Teoría', 4, '¿Quién va más adelante? 7 es más que 5.'],
      ['Valoración', 2, 'Respetar los turnos y saber perder.'],
      ['Producción', 4, 'Marcan en su hoja hasta dónde llegó cada uno.'],
    ],
    grupos: [
      ['Apoyo', 'Tablero del 1 al 10 y dado de 1 o 2 puntos.'],
      ['Consolidación', 'Tablero del 1 al 20 y dado de 1 a 3.'],
      ['Profundización', 'Tablero del 1 al 20 con dos dados: suman antes de avanzar.'],
    ],
    pdc: 'juego de tablero lineal «La carrera de la llamita»: conteo, comparación y ubicación de números en la recta, en grupos por nivel.',
  },
  charla: {
    para: 'calcule de memoria y explique cómo lo pensó',
    momentos: [
      ['Práctica', 3, 'Muestro una imagen de puntos o una operación por 3 segundos.'],
      ['Teoría', 6, 'Cada uno explica cómo lo pensó y lo anoto en la pizarra.'],
      ['Valoración', 2, 'Todas las maneras valen; escuchamos sin burlarnos.'],
      ['Producción', 4, 'Resuelven otra parecida con la manera de un compañero.'],
    ],
    grupos: [
      ['Apoyo', 'Puntos y dedos hasta 10.'],
      ['Consolidación', 'Dobles y casi dobles; sumas y restas de 2 cifras.'],
      ['Profundización', 'Descomponer números de 3 cifras; en 6.º, decimales.'],
    ],
    pdc: 'charla de números diaria: cálculo mental, explicación oral de estrategias y registro en la pizarra.',
  },
  feria: {
    para: 'resuelva problemas de compra y venta con cuatro pasos: entiendo, planeo, resuelvo y reviso',
    momentos: [
      ['Práctica', 20, 'Visitan una feria armada en el aula con precios reales.'],
      ['Teoría', 25, 'Los 4 pasos con un problema hecho en la pizarra.'],
      ['Valoración', 10, 'Comprar con cuidado y no desperdiciar.'],
      ['Producción', 25, 'Cada grupo inventa un problema para otro grupo.'],
    ],
    grupos: [
      ['Apoyo', 'Problemas de un paso, con el dibujo de la compra.'],
      ['Consolidación', 'Problemas de dos pasos.'],
      ['Profundización', 'Presupuesto y vuelto: «tienes Bs 50, ¿qué compras?».'],
    ],
    pdc: '«Problemas de la feria»: resolución de problemas de compra y venta en cuatro pasos (comprender, planificar, resolver, revisar), por niveles.',
  },
  semaforo: {
    para: 'piense cómo aprende y se autoevalúe con honestidad al cierre de cada clase',
    momentos: [
      ['Práctica', 2, 'Al inicio leen juntos la meta de la clase.'],
      ['Teoría', 2, 'La maestra muestra cómo se ve «lo logré».'],
      ['Valoración', 3, 'Cada uno pone su color con honestidad.'],
      ['Producción', 3, 'Escriben qué harán para avanzar.'],
    ],
    titulo: 'Tres colores, y la maestra reagrupa',
    emojis: ['🟢', '🟡', '🔴'],
    tonos: [
      'border-success/40 bg-success/5',
      'border-accent/50 bg-accent-soft',
      'border-danger/40 bg-danger/5',
    ],
    sinAnexo: true,
    grupos: [
      ['Verde', '«Ya lo hago solo»: ayuda a un compañero.'],
      ['Amarillo', '«Lo hago con ayuda»: practica con una pista.'],
      ['Rojo', '«Todavía no me sale»: trabaja con la maestra.'],
    ],
    pdc: 'autoevaluación con el semáforo de aprendizaje al cierre de cada clase y registro trimestral (5 puntos, RM 0001/2026).',
  },
}

export const HOJAS = {
  tiendita: [
    'Mi dinero para jugar',
    'Construyo números',
    'Toco, dibujo y escribo',
    'Hago canjes y resuelvo',
    'Mi compra con Bs 300',
    'Tres estaciones',
    'Lista de cotejo',
    'La tiendita llega a casa',
  ],
  lectura: [
    'La llama Lulu',
    'Guion zorro y cóndor',
    'Mi gráfico de lectura',
    'Tarjeta de pareja',
    'Máscaras',
    'Registro',
  ],
  rincones: [
    'Carteles',
    '¿Dónde juego hoy?',
    'Fichas con mi nombre',
    'Normas',
    'Lo que hice hoy',
    'Registro',
  ],
  sonidos: [
    'Tarjetas para aplaudir',
    'Memoria de rimas',
    'Dado de sonidos',
    '¿Cuántos aplausos?',
    'Une los que empiezan igual',
    'Registro',
  ],
  llama: [
    'Tablero 1 al 10',
    'Tablero 1 al 20',
    'Dado para armar',
    'Fichas de llamas',
    '¿Hasta dónde llegué?',
    'Registro',
  ],
  charla: [
    'Tarjetas de puntos',
    'Operaciones por grado',
    '¿Cómo lo pensaste?',
    'Mis maneras',
    'Tabla del 100',
    'Registro',
  ],
  feria: [
    'Carteles de precios',
    'Los 4 pasos',
    'Problemas nivel 1',
    'Problemas nivel 2',
    'Problemas nivel 3',
    'Inventa tu problema',
    'Registro',
  ],
  semaforo: [
    'Semáforo para recortar',
    'Mi meta de hoy',
    'Tarjeta de salida',
    'Mi autoevaluación',
    'Registro',
  ],
}

export const PRONTO = [
  ['Estaciones por nivel', '🧭'],
  ['Lectura en 4 roles', '📖'],
  ['Escribo a mano en 4 pasos', '✍️'],
  ['Leemos conversando', '💬'],
  ['Yo lo hago, lo hacemos, lo haces', '🙌'],
  ['Predigo, observo, explico', '🔬'],
  ['Profe por un día', '🧑‍🏫'],
  ['Sale y vale: 3 preguntas', '🎟️'],
  ['Detectives de la naturaleza', '🔍'],
  ['Cuento en 4 cuadros', '🖼️'],
  ['El tejo y la rayuela', '🎯'],
  ['Mi tarjeta de mejora', '⭐'],
]

export const MEJORAS = [
  ['', 'Todo'],
  ['calculo', '🔢 Cálculo'],
  ['lectura', '📖 Lectura'],
  ['inicial', '🧸 Inicial'],
  ['auto', '🚦 Autoevaluación'],
]

export const FOTOS = {
  tiendita: 'Niños comprando en la tiendita del curso',
  teatro: 'Niños leen un guion con máscaras de zorro y cóndor',
  rincones: 'Rincones de juego-trabajo de Inicial',
  sonidos: 'Niños aplaudiendo sílabas',
  llama: 'La llama del tablero',
  charla: 'Niña levanta la mano para explicar',
  feria: 'Puesto de feria con papas, choclo y frutas',
  semaforo: 'Niños trabajando juntos',
}

export const ESCENAS = {
  tiendita: [
    ['Toco', 'Pagan con billetes'],
    ['Dibujo', 'Lo representan'],
    ['Escribo', 'La operación a mano'],
  ],
  teatro: [
    ['Escucho', 'La maestra lee primero'],
    ['Leo con mi pareja', 'Repiten y se corrigen'],
    ['Actúo', 'Leen con voz de personaje'],
  ],
  rincones: [
    ['Elijo', 'Pego mi ficha en un rincón'],
    ['Juego', 'Construyo con mi grupo'],
    ['Ordeno y cuento', 'Muestro lo que hice'],
  ],
  sonidos: [
    ['Aplaudo', 'Una palmada por sílaba'],
    ['Rimas', 'Busco la pareja que suena igual'],
    ['¿Con qué suena?', 'Saco algo de la bolsa'],
  ],
}

/** La guía va como primera página del PDF, antes de las hojas. */
export const hojasDe = (pack) => ['Guía para la maestra', ...(HOJAS[pack.id] ?? [])]

/** Ruta del PDF completo de un pack (public/packs/pdf). */
export const pdfDe = (pack) => `/packs/pdf/${pack.id}.pdf`

/*
 * El cobro queda asentado en el libro de créditos con este motivo. Es lo que
 * permite saber, sin una tabla nueva, si el maestro ya pagó el pack: volver a
 * bajarlo no cobra de nuevo.
 */
export const motivoPack = (pack) => `Pack didáctico: ${pack.titulo}`

/** ¿Hay en los movimientos del maestro un cobro por este pack? */
export function packComprado(pack, movimientos = []) {
  const motivo = motivoPack(pack)
  return movimientos.some((m) => m?.motivo === motivo && Number(m?.cantidad) < 0)
}

/**
 * Qué tiene que pasar al tocar «Descargar»: 'bajar' sin cobro, 'cobrar' o
 * 'recargar' si no alcanza el saldo. Los planes ilimitados no pagan.
 */
export function accionDescarga(pack, { creditos = 0, ilimitado = false, comprado = false } = {}) {
  if (!pack?.listo) return 'pronto'
  if (pack.gratis || ilimitado || comprado) return 'bajar'
  return creditos >= COSTO_PACK ? 'cobrar' : 'recargar'
}
