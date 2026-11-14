/**
 * «La radio de Kusi» (patio de juegos, 1.° a 4.°): cuentos cortos que lee la
 * voz del celular y preguntas para responder. Trabaja la comprensión oral
 * (Anexo 1, Lenguaje). En 🌱 el cuento también se ve escrito; desde 🌿 sólo se
 * escucha y la pista muestra la oración donde está la respuesta.
 * Los cuentos son de pdcfaster, escritos para este juego.
 */
import { mezclar } from './comun.js'

export const APRENDIZAJE_RADIO = {
  1: 'cyl-1-co-f0',
  2: 'cyl-2-co-f0',
  3: 'cyl-3-co-f0',
  4: 'cyl-4-co-f0',
}

export const modosRadio = () => [
  {
    k: 'radio',
    nombre: 'Escuchar cuentos',
    d: 'Escucha el cuento y responde tres preguntas.',
    ic: '📻',
  },
]

// p: [pregunta, correcta, [otras dos], oración donde está la respuesta]
export const CUENTOS = [
  {
    id: 'llama',
    titulo: 'La llama Lulú',
    texto:
      'En un pueblo del altiplano vivía Lulú, una llama blanca con una cinta roja en la oreja. Cada mañana iba con Juanita a buscar pasto cerca del lago. Un día empezó a nevar y Lulú no quiso caminar. Juanita la abrigó con su aguayo y juntas volvieron a casa despacito.',
    p: [
      [
        '¿De qué color era Lulú?',
        'Blanca',
        ['Café', 'Negra'],
        'Lulú, una llama blanca con una cinta roja en la oreja.',
      ],
      [
        '¿Qué pasó un día?',
        'Empezó a nevar',
        ['Llovió mucho', 'Hizo mucho calor'],
        'Un día empezó a nevar y Lulú no quiso caminar.',
      ],
      [
        '¿Cómo ayudó Juanita a Lulú?',
        'La abrigó con su aguayo',
        ['Le dio agua', 'La dejó en el lago'],
        'Juanita la abrigó con su aguayo.',
      ],
    ],
  },
  {
    id: 'feria',
    titulo: 'La feria del domingo',
    texto:
      'El domingo, Mateo fue a la feria con su abuela. Compraron papas, habas y un queso grande. Mateo llevó la bolsa de las habas porque era la más liviana. Al volver, la abuela le invitó una api caliente y un pastel. Mateo dijo que el domingo era su día favorito.',
    p: [
      [
        '¿Con quién fue Mateo a la feria?',
        'Con su abuela',
        ['Con su papá', 'Con su maestra'],
        'Mateo fue a la feria con su abuela.',
      ],
      [
        '¿Por qué Mateo llevó la bolsa de habas?',
        'Porque era la más liviana',
        ['Porque le gustan las habas', 'Porque era la más grande'],
        'Mateo llevó la bolsa de las habas porque era la más liviana.',
      ],
      [
        '¿Qué tomaron al volver?',
        'Api caliente',
        ['Jugo de naranja', 'Leche fría'],
        'la abuela le invitó una api caliente y un pastel.',
      ],
    ],
  },
  {
    id: 'condor',
    titulo: 'El cóndor y el colibrí',
    texto:
      'El cóndor volaba alto sobre las montañas y decía que nadie era tan fuerte como él. Un colibrí pequeño le contestó que él podía volar hacia atrás. El cóndor lo intentó, pero no pudo. Desde ese día entendió que cada ave tiene algo especial.',
    p: [
      [
        '¿Qué decía el cóndor?',
        'Que nadie era tan fuerte como él',
        ['Que tenía hambre', 'Que quería bajar'],
        'decía que nadie era tan fuerte como él.',
      ],
      [
        '¿Qué podía hacer el colibrí?',
        'Volar hacia atrás',
        ['Nadar en el lago', 'Cantar muy fuerte'],
        'él podía volar hacia atrás.',
      ],
      [
        '¿Qué aprendió el cóndor?',
        'Que cada ave tiene algo especial',
        ['Que el colibrí era malo', 'Que no debía volar'],
        'entendió que cada ave tiene algo especial.',
      ],
    ],
  },
  {
    id: 'semilla',
    titulo: 'La semilla de Sofía',
    texto:
      'Sofía plantó una semilla de maíz en una lata. Primero le puso tierra, después la semilla y al final un poco de agua. Cada tarde la ponía al sol en la ventana. A los cinco días salió una hojita verde y Sofía corrió a mostrársela a su hermano.',
    p: [
      [
        '¿Qué plantó Sofía?',
        'Una semilla de maíz',
        ['Una semilla de papa', 'Una flor'],
        'Sofía plantó una semilla de maíz en una lata.',
      ],
      [
        '¿Qué puso primero en la lata?',
        'Tierra',
        ['Agua', 'La semilla'],
        'Primero le puso tierra, después la semilla',
      ],
      [
        '¿Cuándo salió la hojita?',
        'A los cinco días',
        ['Al otro día', 'Después de un mes'],
        'A los cinco días salió una hojita verde',
      ],
    ],
  },
  {
    id: 'teleferico',
    titulo: 'El primer viaje en teleférico',
    texto:
      'Daniel subió por primera vez al teleférico rojo con su mamá. Al principio tenía miedo y se agarró fuerte del asiento. Cuando miró por la ventana vio las casas pequeñitas y el Illimani blanco. Al bajar, le pidió a su mamá volver a subir mañana.',
    p: [
      [
        '¿De qué color era el teleférico?',
        'Rojo',
        ['Azul', 'Amarillo'],
        'subió por primera vez al teleférico rojo',
      ],
      [
        '¿Cómo se sentía Daniel al principio?',
        'Tenía miedo',
        ['Estaba contento', 'Tenía sueño'],
        'Al principio tenía miedo y se agarró fuerte del asiento.',
      ],
      [
        '¿Por qué quería volver a subir?',
        'Porque le gustó lo que vio',
        ['Porque olvidó su mochila', 'Porque tenía frío'],
        'vio las casas pequeñitas y el Illimani blanco. Al bajar, le pidió a su mamá volver a subir',
      ],
    ],
  },
  {
    id: 'tortuga',
    titulo: 'La tortuga del río',
    texto:
      'En la Amazonía, una tortuga encontró una bolsa de plástico en el río. Pensó que era una medusa y casi se la come. Un bufeo rosado le avisó a tiempo. Juntos llevaron la bolsa a la orilla para que nadie más se lastimara.',
    p: [
      [
        '¿Dónde vivía la tortuga?',
        'En la Amazonía',
        ['En el altiplano', 'En la ciudad'],
        'En la Amazonía, una tortuga encontró una bolsa',
      ],
      [
        '¿Qué encontró la tortuga?',
        'Una bolsa de plástico',
        ['Una piedra', 'Un pez'],
        'encontró una bolsa de plástico en el río.',
      ],
      [
        '¿Quién la ayudó?',
        'Un bufeo rosado',
        ['Un jaguar', 'Un pescador'],
        'Un bufeo rosado le avisó a tiempo.',
      ],
    ],
  },
  {
    id: 'carnaval',
    titulo: 'Los ensayos de Ana',
    texto:
      'Ana quería bailar caporales en la entrada del colegio. Ensayaba todas las tardes después de hacer sus tareas. Una vez se cayó y se raspó la rodilla, pero siguió practicando. El día de la entrada, su familia la aplaudió más fuerte que nadie.',
    p: [
      [
        '¿Qué quería bailar Ana?',
        'Caporales',
        ['Morenada', 'Cueca'],
        'Ana quería bailar caporales',
      ],
      [
        '¿Cuándo ensayaba?',
        'Después de hacer sus tareas',
        ['Antes del desayuno', 'Los domingos en la noche'],
        'Ensayaba todas las tardes después de hacer sus tareas.',
      ],
      [
        '¿Qué nos enseña el cuento?',
        'Que hay que seguir aunque cueste',
        ['Que bailar es peligroso', 'Que no hay que ensayar'],
        'se raspó la rodilla, pero siguió practicando.',
      ],
    ],
  },
  {
    id: 'pan',
    titulo: 'El pan de don Pedro',
    texto:
      'Don Pedro hace marraquetas desde las cuatro de la mañana. Su nieta Rosita lo ayuda los sábados a contar los panes en canastas de diez. Un sábado faltaron panes para la última canasta. Rosita propuso hornear una tanda más y todos los vecinos tuvieron su pan.',
    p: [
      [
        '¿Qué pan hace don Pedro?',
        'Marraquetas',
        ['Tortas', 'Galletas'],
        'Don Pedro hace marraquetas',
      ],
      [
        '¿Cuántos panes van en cada canasta?',
        'Diez',
        ['Cinco', 'Veinte'],
        'contar los panes en canastas de diez.',
      ],
      [
        '¿Qué propuso Rosita?',
        'Hornear una tanda más',
        ['Cerrar la panadería', 'Vender menos pan'],
        'Rosita propuso hornear una tanda más',
      ],
    ],
  },
]

export const armarRadio = () =>
  mezclar(CUENTOS)
    .slice(0, 2)
    .flatMap((c) =>
      c.p.map(([q, ok, otras, pista], k) => ({
        cuento: c,
        k,
        q,
        ok,
        pista,
        opciones: mezclar([ok, ...otras]),
      })),
    )
export const inicialRadio = () => null

export const enunciadoRadio = (r) => ({
  titulo: r.q,
  sub: `${r.cuento.titulo} · pregunta ${r.k + 1} de 3`,
})
export const revisarRadio = (r, v) =>
  v == null
    ? { ok: false, msg: 'Elige una respuesta.' }
    : v === r.ok
      ? { ok: true, msg: `¡Sí! «${r.pista}»` }
      : { ok: false, msg: 'Esa no. Escucha otra vez el cuento.' }
export const pistaRadio = (r) => `El cuento dice: «${r.pista}»`
export const respuestaRadio = (r) => r.ok
