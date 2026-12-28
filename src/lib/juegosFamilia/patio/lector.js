/**
 * «El cronómetro lector» (Rincón de lectura, 1.° a 6.°). Dueño, 18-11-2026:
 * la fluidez lectora era una parada del camino «sólo en casa», sin nada que
 * tocar en el celular.
 *
 * El niño sigue leyendo EN VOZ ALTA, con su mamá o su papá al lado (RM
 * 0001/2026, Art. 52: la lectura se practica leyendo). El celular sólo pone el
 * texto, toma el tiempo y deja que el adulto toque las palabras donde se trabó.
 * Al final dice cuántas palabras leyó por minuto y cuántas leyó bien.
 *
 * Lo que mueve la escalera es la PRECISIÓN (palabras bien leídas), no la
 * velocidad: leer rápido y mal no es fluidez. No ponemos una meta fija de
 * palabras por minuto: la velocidad se compara sólo con la vez pasada del
 * mismo niño.
 *
 * Textos escritos por pdcfaster para este juego, sin IA.
 */
import { mezclar } from './comun.js'
import { PREGUNTAS } from './lectorPreguntas.js'
import { relatosDe } from '../relatosFamilia.js'

export const APRENDIZAJE_LECTOR = {
  1: 'cyl-1-fl-f0',
  2: 'cyl-2-fl-f0',
  3: 'cyl-3-fl-f0',
  4: 'cyl-4-fl-f0',
  5: 'cyl-5-fl-f0',
  6: 'cyl-6-fl-f0',
}

export const modosLector = (g) =>
  APRENDIZAJE_LECTOR[Number(g)]
    ? [
        {
          k: 'lector',
          nombre: 'Leer en voz alta',
          d: 'Lee el texto en voz alta. Mamá o papá toma el tiempo.',
          ic: '⏱️',
        },
      ]
    : []

// Por grado, textos de tres largos: N corto, P medio, L largo.
export const TEXTOS = {
  1: {
    N: [
      'Mi gato es gris. Se llama Copo. Copo duerme en mi cama.',
      'Ana tiene una llama. La llama es blanca. Come pasto en el cerro.',
      'Papá hace pan. El pan sale del horno. ¡Qué rico huele!',
      'El sapo salta. Salta en el charco. Mi hermano se ríe.',
    ],
    P: [
      'Hoy es domingo. Vamos a la feria con la abuela. Ella compra papas y queso. Yo llevo la bolsa del pan.',
      'Luis tiene un perro café. El perro se llama Toby. Toby corre en el patio y mueve la cola cuando Luis llega.',
      'En el lago hay un pato. El pato nada despacio. Una niña le tira migas de pan y el pato las come.',
    ],
    L: [
      'Wara vive en el campo. Por la mañana ayuda a su mamá a dar de comer a las gallinas. Después se lava la cara y va a la escuela con su mochila roja.',
      'Mi abuela teje una chompa. Usa lana de colores: rojo, verde y amarillo. Dice que la chompa es para mí, para el frío de junio.',
      'El micro está lleno. Mamá y yo vamos paradas. Un señor me da su asiento. Yo le digo gracias y me siento al lado de la ventana.',
    ],
  },
  2: {
    N: [
      'Sara fue a la plaza con su perrita Pelusa. Pelusa corría detrás de las palomas. Cuando empezó a llover, las dos volvieron a casa corriendo.',
      'En el colegio sembramos una semilla de haba. La regamos todos los días. Una semana después salió una plantita verde.',
      'Mi tío maneja un camión. Lleva naranjas de los Yungas a La Paz. El camino tiene muchas curvas y él maneja con cuidado.',
    ],
    P: [
      'El sábado fuimos al zoológico. Vimos un cóndor con sus alas enormes, un jucumari comiendo frutas y una vicuña muy flaquita. Lo que más me gustó fueron los monos, porque saltaban de rama en rama.',
      'Tomás perdió su lápiz nuevo. Lo buscó debajo de la mesa, en su mochila y en el patio. Al final lo encontró detrás de su oreja. Toda la clase se rió con él.',
      'Para hacer api se necesita maíz morado, canela, clavo de olor y azúcar. La abuela lo cocina despacio y lo mueve con una cuchara de palo. En las mañanas frías, el api calienta las manos y la panza.',
    ],
    L: [
      'En un pueblo cerca del lago Titicaca vivía Inti con su familia. Todos los días caminaba hasta la orilla para ver los botes de totora. Un día un pescador le enseñó a remar. Desde entonces, Inti sueña con cruzar el lago hasta la Isla del Sol.',
      'La señora Rosa vende salteñas en la esquina de mi casa. Empieza a hornear muy temprano, cuando todavía está oscuro. A las diez de la mañana ya no le queda ninguna. Dice que el secreto está en el jugo, que debe ser bien caliente.',
    ],
  },
  3: {
    N: [
      'Los colibríes son aves muy pequeñas que mueven sus alas tan rápido que casi no se ven. Pueden volar hacia atrás y quedarse quietos en el aire. Se alimentan del néctar de las flores.',
      'Ayer hubo una tormenta en la ciudad. El cielo se puso oscuro, sonaron los truenos y cayó granizo. Cuando paró, las calles parecían cubiertas de nieve y los niños salieron a jugar.',
    ],
    P: [
      'En el mercado Rodríguez se puede encontrar casi de todo: frutas del oriente, papas de muchos colores, quesos de Paria y hierbas para el mate. Las caseras llaman a los compradores con voz fuerte y siempre dan una yapa a los clientes de confianza.',
      'Daniel quería aprender a andar en bicicleta. El primer día se cayó tres veces y se raspó las rodillas. Su hermana le dijo que mirara hacia adelante y no a los pies. Al tercer día ya daba vueltas por toda la cancha sin caerse.',
    ],
    L: [
      'El salar de Uyuni es el desierto de sal más grande del mundo. Cuando llueve, se cubre de una capa fina de agua y se convierte en un espejo gigante que refleja el cielo. Los turistas llegan de muchos países para tomarse fotos que parecen mágicas. Debajo de la sal hay litio, un metal que se usa para fabricar baterías.',
      'Cada año, en el colegio de Marcela organizan una feria de ciencias. Este año su grupo preparó un volcán con bicarbonato y vinagre. Cuando mezclaron los dos ingredientes, salió una espuma roja que bajaba por los costados. Los jurados preguntaron por qué pasaba eso y Marcela explicó que se forma un gas que empuja la espuma hacia afuera.',
    ],
  },
  4: {
    N: [
      'El jucumari es el único oso que vive en Bolivia. Tiene manchas claras alrededor de los ojos, por eso también lo llaman oso de anteojos. Vive en los bosques de los Yungas y come frutas, hojas y a veces miel.',
      'Para cuidar el agua en casa podemos cerrar el grifo mientras nos lavamos los dientes, regar las plantas en la tarde y reparar las cañerías que gotean. Una gota que cae todo el día puede llenar varios baldes.',
    ],
    P: [
      'La Fiesta del Gran Poder se celebra en La Paz cada año. Miles de bailarines recorren las calles con trajes llenos de brillos y colores. Hay morenadas, caporales, diabladas y muchas otras danzas. Las bandas tocan sin parar y el público aplaude desde las aceras durante todo el día.',
      'Mi hermano mayor quería un celular nuevo. En lugar de pedirlo, decidió ahorrar. Durante seis meses guardó las monedas que le sobraban y ayudó a mi tío en su taller los sábados. Cuando por fin lo compró, lo cuidaba como si fuera un tesoro.',
    ],
    L: [
      'Las abejas son muy importantes para la vida en el planeta. Cuando vuelan de flor en flor para buscar néctar, llevan el polen pegado en su cuerpo. Así ayudan a que las plantas den frutos y semillas. Sin abejas, muchos alimentos como las manzanas, las frutillas y el café serían muy difíciles de conseguir. Por eso es importante no usar venenos que las dañen.',
      'El primer día de clases, Valeria estaba nerviosa porque no conocía a nadie en su nuevo colegio. En el recreo se sentó sola en una banca. Entonces una niña se acercó y le ofreció la mitad de su sándwich. Se llamaba Camila. Desde ese día almorzaron juntas, hicieron las tareas en grupo y se volvieron las mejores amigas.',
    ],
  },
  5: {
    N: [
      'El cerro Rico de Potosí fue durante siglos una de las minas de plata más grandes del mundo. Con esa plata se hicieron monedas que llegaron a Europa y Asia. Hoy todavía trabajan mineros en sus túneles, en condiciones muy difíciles.',
      'Los bomberos voluntarios no reciben sueldo por su trabajo. Apagan incendios, rescatan personas y ayudan cuando hay inundaciones. Lo hacen porque quieren servir a su comunidad, y muchas veces arriesgan su propia vida.',
    ],
    P: [
      'Cada año, durante la época seca, muchos bosques del oriente boliviano se queman. Algunos incendios empiezan por los chaqueos, cuando se quema el monte para preparar la tierra para sembrar. El fuego se sale de control con el viento y destruye el hogar de miles de animales. Cuidar el bosque es responsabilidad de todos.',
      'Antes de que existieran los celulares, las familias se comunicaban por cartas que tardaban días o semanas en llegar. Mi abuela todavía guarda en una caja las cartas que le escribía mi abuelo cuando trabajaba en la mina. Dice que esperaba al cartero con el corazón apurado.',
    ],
    L: [
      'La quinua es un grano que se cultiva desde hace miles de años en el altiplano. Crece donde otras plantas no pueden, con mucho frío y poca lluvia. Es muy nutritiva porque tiene proteínas, hierro y fibra. Hace algunos años se hizo famosa en todo el mundo y su precio subió mucho. Eso ayudó a muchos productores, pero también hizo que algunas familias bolivianas dejaran de comerla porque se volvió cara.',
      'En la reunión de curso se discutía si el paseo de fin de año debía ser a Coroico o a Sorata. Algunos decían que Coroico tenía piscina y clima cálido. Otros preferían Sorata porque se podía caminar hasta una cueva. Al final la maestra propuso votar. Ganó Coroico por tres votos, y los que perdieron aceptaron el resultado con una sonrisa.',
    ],
  },
  6: {
    N: [
      'La Guerra del Agua ocurrió en Cochabamba en el año 2000. Mucha gente salió a las calles porque el precio del agua había subido demasiado. Después de varios días de protesta, el contrato con la empresa se anuló y el agua volvió a ser administrada por el Estado.',
      'Un buen afiche debe tener un mensaje corto, letras grandes y una imagen que llame la atención. Si tiene demasiado texto, nadie lo lee. Lo importante es que quien lo mire entienda en pocos segundos qué se quiere decir.',
    ],
    P: [
      'Los glaciares de los Andes se están derritiendo más rápido que antes por el calentamiento global. El Chacaltaya, que antes tenía una pista de esquí, perdió casi todo su hielo. Esto preocupa a los científicos porque muchas ciudades, como La Paz y El Alto, reciben parte de su agua de los glaciares.',
      'Leer noticias en internet es fácil, pero no todo lo que se publica es verdad. Antes de compartir una noticia conviene revisar quién la escribió, en qué fecha y si otros medios serios dicen lo mismo. Una noticia falsa puede asustar a mucha gente o hacer daño a alguien.',
    ],
    L: [
      'El Parque Nacional Madidi, en el norte de La Paz, es uno de los lugares con más variedad de seres vivos del planeta. Allí viven jaguares, osos de anteojos, cientos de tipos de aves y miles de especies de plantas. El parque va desde las montañas nevadas hasta la selva amazónica. Protegerlo es importante no solo para Bolivia, sino para todo el mundo, porque sus bosques ayudan a limpiar el aire.',
      'Cuando Mateo entró al equipo de debate del colegio, le daba miedo hablar en público. Su profesora le aconsejó preparar bien sus ideas, buscar datos que las respalden y escuchar con respeto a los demás. En el primer debate le temblaba la voz, pero defendió su postura con argumentos claros. Al final, aunque su equipo no ganó, el jurado lo felicitó por su forma de explicar.',
    ],
  },
}

/** Las palabras del texto, con sus signos pegados («casa.» es una palabra). */
export const palabrasDe = (texto) => texto.split(/\s+/).filter(Boolean)

/** Una pregunta lista para el juego: opciones mezcladas una sola vez. */
const preguntaDe = ([p, ok, ...malas], tipo) => ({ tipo, p, ok, ops: mezclar([ok, ...malas]) })

/**
 * Los textos de ese grado y nivel, cada uno con sus 3 preguntas. Además de los
 * del cronómetro, entran los relatos del camino de Lenguaje del mismo grado (ya
 * traen sus preguntas): así no se repiten los mismos dos textos cada semana.
 */
export function textosDe(g, n) {
  const propios = (TEXTOS[g]?.[n] ?? []).map((texto, i) => ({
    texto,
    preguntas: PREGUNTAS[g][n][i].map((q, k) => preguntaDe(q, ['dice', 'porque', 'trata'][k])),
  }))
  const relatos = relatosDe(g, n).map((r) => ({
    texto: r.t,
    preguntas: [
      preguntaDe(r.lit[0], 'dice'),
      preguntaDe(r.inf, 'porque'),
      preguntaDe(['¿De qué trata?', ...r.idea], 'trata'),
    ],
  }))
  return [...propios, ...relatos]
}

export function armarLector(g, nivel = 'N') {
  const n = nivel === 'OK' ? 'L' : nivel
  const grado = TEXTOS[Number(g)] ? Number(g) : 1
  // Dos textos por ronda: uno del nivel y otro del mismo o del de abajo.
  const abajo = { N: 'N', P: 'N', L: 'P' }[n]
  const [a] = mezclar(textosDe(grado, n))
  const [b] = mezclar(textosDe(grado, abajo).filter((x) => x.texto !== a.texto))
  return [a, b ?? a].map((t, k) => ({
    tipo: 'lector',
    k,
    texto: t.texto,
    palabras: palabrasDe(t.texto),
    preguntas: t.preguntas,
  }))
}

/**
 * El valor: { fase: 'antes' | 'leyendo' | 'listo', inicio, segundos, trabas }.
 * `trabas`: las posiciones de las palabras donde se trabó.
 */
export const inicialLector = () => ({
  fase: 'antes',
  inicio: 0,
  segundos: 0,
  trabas: [],
  // Después de leer: el texto se tapa y vienen 3 preguntas.
  // respuestas[k]: lo que eligió (la última); fallos[k]: cuántas veces falló.
  respuestas: [],
  fallos: [],
  // ¿Volvió a mirar el texto? Entonces lo que conteste cuenta «con ayuda».
  miro: false,
  // 🎤 ¿Leyó con el micrófono? Al terminar, el adulto revisa las trabas que
  // propuso el celular antes de las preguntas (revisarVoz).
  escucha: false,
  revisarVoz: false,
})

/** Palabras por minuto y precisión (0 a 100). */
export function medir(r, v) {
  const total = r.palabras.length
  const bien = total - (v.trabas?.length ?? 0)
  const min = Math.max(v.segundos, 1) / 60
  return {
    total,
    bien,
    ppm: Math.round(bien / min),
    precision: Math.round((bien / total) * 100),
  }
}

/**
 * Cómo cuenta en la escalera. Las fronteras son las que usan los registros de
 * lectura oral (lectura independiente desde el 95 %, con apoyo del 90 %).
 */
export const resultadoDe = (precision) =>
  precision >= 95 ? 'solo' : precision >= 90 ? 'ayuda' : 'no'

/** ¿Ya contestó bien las 3 preguntas (aunque sea al segundo intento)? */
export const preguntasListas = (r, v) =>
  (r.preguntas ?? []).every((q, k) => v.respuestas?.[k] === q.ok)

/**
 * Cómo entendió: las 3 a la primera y sin volver a mirar es «solo»; con una
 * equivocada o mirando el texto, «con ayuda»; con dos o más equivocadas, «no».
 */
export function comprensionDe(r, v) {
  const mal = (r.preguntas ?? []).filter((_, k) => (v.fallos?.[k] ?? 0) > 0).length
  if (mal >= 2) return 'no'
  return mal || v.miro ? 'ayuda' : 'solo'
}

const PEOR = { solo: 0, ayuda: 1, no: 2 }
const peor = (a, b) => (PEOR[a] >= PEOR[b] ? a : b)

export function revisarLector(r, v) {
  if (v.fase === 'antes')
    return { ok: false, espera: true, msg: 'Toque «Empezar» cuando esté listo para leer.' }
  if (v.fase === 'leyendo')
    return {
      ok: false,
      espera: true,
      msg: 'Cuando termine de leer, toque «Terminó». Puede marcar las trabas después.',
    }
  if (v.revisarVoz)
    return {
      ok: false,
      espera: true,
      msg: 'Revise las palabras en rojo y toque «Ya revisé».',
    }
  if ((r.preguntas ?? []).length && !preguntasListas(r, v))
    return {
      ok: false,
      espera: true,
      msg: 'Ahora las 3 preguntas sobre el texto. Si no se acuerda, puede volver a mirarlo.',
    }
  const m = medir(r, v)
  const lectura = resultadoDe(m.precision)
  const comprension = (r.preguntas ?? []).length ? comprensionDe(r, v) : 'solo'
  // Leer bien es leer claro Y entender: cuenta lo que más le costó.
  const res = peor(lectura, comprension)
  const entendio =
    comprension === 'solo'
      ? ' Y entendió todo: 3 de 3 preguntas a la primera.'
      : comprension === 'ayuda'
        ? ' Las preguntas le costaron un poco: conversen sobre lo que pasó en el texto.'
        : ' Las preguntas le costaron: lean juntos otra vez y cuéntense qué pasó.'
  const msgLectura =
    lectura === 'solo'
      ? `¡Muy bien! Leyó ${m.bien} de ${m.total} palabras sin trabarse: ${m.ppm} palabras por minuto.`
      : lectura === 'ayuda'
        ? `Leyó bien ${m.bien} de ${m.total} palabras (${m.ppm} por minuto). Lean juntos otra vez las palabras marcadas.`
        : `Leyó bien ${m.bien} de ${m.total} palabras. Lean juntos este texto una vez más, despacio, antes del siguiente.`
  return { ok: true, res, msg: msgLectura + entendio }
}

export const pistaLector = (r, v) =>
  v.fase === 'listo'
    ? 'Piensa en lo que pasó en el texto. Si no te acuerdas, toca «Volver a mirar el texto».'
    : v.fase === 'antes'
      ? 'Lea usted primero el texto en voz alta, despacio. Después que lo lea él o ella.'
      : 'Si se traba, espere 3 segundos y dígale la palabra. Toque esa palabra para marcarla.'

// «Ver cómo es» no aplica: no hay una respuesta que mostrar.
export const respuestaLector = (r) => ({
  ...inicialLector(),
  fase: 'listo',
  segundos: Math.round(r.palabras.length * 1.5),
  respuestas: (r.preguntas ?? []).map((q) => q.ok),
})

/** Elige una opción de la pregunta k: si es mala, suma un fallo. */
export function responderLector(r, v, k, op) {
  const q = r.preguntas[k]
  const respuestas = [...(v.respuestas ?? [])]
  const fallos = [...(v.fallos ?? [])]
  respuestas[k] = op
  if (op !== q.ok) fallos[k] = (fallos[k] ?? 0) + 1
  return { ...v, respuestas, fallos }
}

export const enunciadoLector = (r) => ({
  titulo: r.k === 0 ? 'Primer texto: a leer en voz alta' : 'Segundo texto: a leer en voz alta',
  sub: `${r.palabras.length} palabras. Mamá o papá toca las palabras donde se trabó. Al terminar, el texto se tapa y vienen 3 preguntas.`,
})
