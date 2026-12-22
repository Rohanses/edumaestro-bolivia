// Juegos nuevos de la cartilla de 4.° a 6.° de Primaria (dueño, 19-12-2026:
// «continúa hasta tenerlo todo»). Plan: https://claude.ai/artifact/ErTFsgAhUDumAGcpTUWrwM
//
// Igual que variantesCartilla.js: cada juego suma a un aprendizaje del Anexo 1
// del MISMO grado. Cuando el plan reusa un juego de otro grado («del plan de
// 2.°», «hoy en 5.°»), aquí va su copia con el aprendizaje de este grado: el
// contenido se toma prestado (`prestado`), la escalera no se mezcla.
//
// Los préstamos se leen al jugar, no al cargar: variantes.js importa este
// archivo y este lee VARIANTES, así que leerlo antes daría «undefined».
import { mezclar, pick, rnd } from './generadores.js'
import { GEN_456 } from './generadores456.js'
import { VARIANTES } from './variantes.js'
import { VARIANTES_CARTILLA } from './variantesCartilla.js'

const sinHtml = (s) => String(s).replace(/<[^>]+>/g, '')
const igual = (f) => ({ N: f, P: f, L: f })
const niveles = (f) => ({ N: f('N'), P: f('P'), L: f('L') })
const miles = (n) => String(n).replace(/\B(?=(\d{3})+(?!\d))/g, '.')
const mcd = (a, b) => (b ? mcd(b, a % b) : a)

/** Un ejercicio de opciones (sin opciones repetidas). */
const mc = (pregunta, ok, malas, pista, extra = {}) => ({
  pregunta,
  correcta: ok,
  ops: mezclar([...new Set([ok, ...malas.filter((m) => String(m) !== String(ok))].map(String))]),
  pista,
  hablar: sinHtml(pregunta),
  ...extra,
})
/** De un banco [pregunta, ok, malas, pista?]: un ejercicio de opciones. */
const deBanco = (banco, pista, armar = (q) => q) =>
  igual(() => {
    const [q, ok, malas, p] = pick(banco)
    return mc(armar(q), ok, malas, p ?? pista)
  })
/** De un banco [cosa, clase]: «¿qué es?» con las clases como opciones. */
const canastas = (banco, clases, pregunta, pista) =>
  igual(() => {
    const [cosa, clase] = pick(banco)
    return mc(pregunta(cosa), clase, clases, pista)
  })
/** Completa la letra: banco [palabra con _, letra buena]. */
const conLetra = (banco, letras, pista) =>
  igual(() => {
    const [w, ok] = pick(banco)
    return mc(`¿Qué letra va? <b>${w.replace('_', '__')}</b>`, ok, letras, pista, {
      hablar: `¿Qué letra va en ${w.replace('_', ok)}?`,
    })
  })

// Préstamos: el contenido de otro juego, leído al jugar.
const prestado = (fuente, mapa = { N: 'N', P: 'P', L: 'L' }) => ({
  N: () => fuente()[mapa.N](),
  P: () => fuente()[mapa.P](),
  L: () => fuente()[mapa.L](),
})
const deVariante = (id, clave) => () => VARIANTES[id].find((v) => v.clave === clave).gen
const deCartilla13 = (id, clave) => () => VARIANTES_CARTILLA[id].find((v) => v.clave === clave).gen
const deBase = (id) => () => GEN_456[id]
const FACIL = { N: 'N', P: 'N', L: 'P' }
const DIFICIL = { N: 'P', P: 'L', L: 'L' }

// ═════════════════════════ juegos que se repiten por grado ══════════════════
const MODOS = [
  ['Wara come api con pastel.', 'Un hecho (indicativo)'],
  ['Ojalá llueva mañana en el campo.', 'Un deseo (subjuntivo)'],
  ['Cierra la puerta, por favor.', 'Una orden (imperativo)'],
  ['Ayer comimos en la feria.', 'Un hecho (indicativo)'],
  ['Ojalá ganemos el campeonato.', 'Un deseo (subjuntivo)'],
  ['¡Lávate las manos antes de comer!', 'Una orden (imperativo)'],
  ['Quisiera que vengas a mi cumpleaños.', 'Un deseo (subjuntivo)'],
  ['Mañana viajaremos a Sucre.', 'Un hecho (indicativo)'],
  ['Siéntense en su lugar, niños.', 'Una orden (imperativo)'],
  ['Ojalá mi abuela se sane pronto.', 'Un deseo (subjuntivo)'],
  ['El río Mamoré pasa por el Beni.', 'Un hecho (indicativo)'],
  ['Apaga la luz al salir.', 'Una orden (imperativo)'],
]
const modos = (grado) => ({
  clave: `modos${grado}`,
  nombre: '¿Es un hecho, un deseo o una orden?',
  gen: canastas(
    MODOS,
    ['Un hecho (indicativo)', 'Un deseo (subjuntivo)', 'Una orden (imperativo)'],
    (o) => `«${o}» ¿Qué expresa el verbo?`,
    'Hecho: algo que pasa o pasó. Deseo: «ojalá», «quisiera». Orden: le pide a alguien que haga algo.',
  ),
})

const ARGUMENTOS = [
  [
    'Debemos tener un huerto en la escuela porque…',
    'aprendemos de dónde viene la comida y comemos más sano.',
    ['a mí me gusta.', 'todos lo dicen.'],
  ],
  [
    'Hay que reciclar las botellas porque…',
    'el plástico tarda cientos de años en desaparecer y contamina los ríos.',
    ['las botellas son bonitas.', 'mi primo dice que sí.'],
  ],
  [
    'Es bueno leer todos los días porque…',
    'aprendemos palabras nuevas y entendemos mejor lo que estudiamos.',
    ['los libros tienen tapas de colores.', 'es lo que hay.'],
  ],
  [
    'El recreo debería ser más largo porque…',
    'jugar y moverse ayuda a concentrarse mejor en la clase.',
    ['porque sí.', 'quiero jugar más.'],
  ],
  [
    'Hay que cuidar el agua porque…',
    'en muchas zonas del país falta y sin agua no hay cultivos.',
    ['el agua es transparente.', 'lo vi en un dibujo.'],
  ],
  [
    'Conviene usar casco en bicicleta porque…',
    'protege la cabeza si te caes, y así se evitan golpes graves.',
    ['está de moda.', 'mi amigo tiene uno.'],
  ],
  [
    'Debemos respetar los turnos para hablar porque…',
    'así todos pueden escuchar y opinar sin pelear.',
    ['el que grita más gana.', 'hablar es divertido.'],
  ],
  [
    'Es mejor comer fruta en el recreo porque…',
    'da energía y vitaminas sin tanta azúcar como los dulces.',
    ['la fruta es redonda.', 'mi mamá la compra.'],
  ],
]
const argumento = (grado) => ({
  clave: `argumento${grado}`,
  nombre: 'El mejor argumento',
  gen: deBanco(
    ARGUMENTOS,
    'Un buen argumento da una razón que se puede comprobar, no solo un gusto.',
    (q) => `${q} ¿Qué razón convence más?`,
  ),
})

const FORMAL = [
  ['Buenos días, señora directora. ¿Me permite pasar?', 'Formal'],
  ['¡Hola, amigo! ¿Jugamos a la pelota?', 'Informal'],
  ['Señor alcalde, le solicitamos arreglar la plaza.', 'Formal'],
  ['Oye, pásame tu lápiz.', 'Informal'],
  ['Estimado público, gracias por su atención.', 'Formal'],
  ['¡Qué chévere tu dibujo, primo!', 'Informal'],
  ['Profesora, ¿podría repetir la pregunta, por favor?', 'Formal'],
  ['Ya, nos vemos mañana, chau.', 'Informal'],
  ['Distinguidos miembros del jurado: buenas tardes.', 'Formal'],
  ['¿Qué haces, hermanito?', 'Informal'],
]
const formal = (grado) => ({
  clave: `formal${grado}`,
  nombre: '¿Formal o informal?',
  gen: canastas(
    FORMAL,
    ['Formal', 'Informal'],
    (f) => `«${f}» ¿Cómo está hablando?`,
    'Formal: con respeto, a una autoridad o al público. Informal: a la familia o a los amigos.',
  ),
})

const COMAS = {
  4: [
    [
      'Compré papa, oca, chuño y haba.',
      ['Compré papa oca, chuño, y haba.', 'Compré, papa oca chuño y haba.'],
    ],
    ['Wara, ven a comer.', ['Wara ven, a comer.', 'Wara ven a, comer.']],
    [
      'Inti, mi hermano, juega fútbol.',
      ['Inti mi hermano, juega fútbol.', 'Inti, mi hermano juega, fútbol.'],
    ],
    [
      'En la feria hay salteñas, tucumanas y empanadas.',
      [
        'En la feria, hay salteñas tucumanas, y empanadas.',
        'En la feria hay salteñas tucumanas y, empanadas.',
      ],
    ],
    [
      'Mamá, ¿me ayudas con la tarea?',
      ['Mamá ¿me ayudas, con la tarea?', 'Mamá ¿me, ayudas con la tarea?'],
    ],
    [
      'Sucre, la capital, es muy bonita.',
      ['Sucre la capital, es muy bonita.', 'Sucre, la capital es, muy bonita.'],
    ],
    [
      'Necesito un lápiz, una regla y un borrador.',
      [
        'Necesito un lápiz una regla, y un borrador.',
        'Necesito, un lápiz una regla y un borrador.',
      ],
    ],
  ],
  5: [
    [
      'Unos jugaban fútbol; otros, básquet.',
      ['Unos jugaban fútbol, otros; básquet.', 'Unos; jugaban fútbol otros básquet.'],
    ],
    [
      'Llovió toda la noche; por eso, el río creció.',
      [
        'Llovió toda la noche por eso; el río creció.',
        'Llovió; toda la noche por eso el río creció.',
      ],
    ],
    [
      'Wara trajo api; Inti, pasteles.',
      ['Wara trajo api Inti; pasteles.', 'Wara; trajo api, Inti pasteles.'],
    ],
    [
      'Estudié mucho; sin embargo, me costó el examen.',
      [
        'Estudié mucho sin embargo; me costó el examen.',
        'Estudié; mucho sin embargo me costó el examen.',
      ],
    ],
    [
      'Compré papa, oca y chuño; mi hermano, fruta.',
      ['Compré papa oca y chuño mi hermano; fruta.', 'Compré; papa, oca y chuño mi hermano fruta.'],
    ],
    [
      'Mamá, ¿me ayudas con la tarea?',
      ['Mamá ¿me ayudas, con la tarea?', 'Mamá ¿me, ayudas con la tarea?'],
    ],
    [
      'Sucre, la capital, es muy bonita.',
      ['Sucre la capital, es muy bonita.', 'Sucre, la capital es, muy bonita.'],
    ],
  ],
}
const coma = (grado) => ({
  clave: `coma${grado}`,
  nombre: 'Pon la coma',
  gen: igual(() => {
    const [ok, malas] = pick(COMAS[grado])
    return mc(
      '¿Cuál está bien escrita?',
      ok,
      malas,
      grado === 4
        ? 'La coma separa los elementos de una lista, el nombre de a quién le hablas y las aclaraciones.'
        : 'El punto y coma separa dos ideas que van juntas, sobre todo antes de «por eso», «sin embargo».',
      { largas: true, hablar: '¿Cuál oración tiene bien puestas las comas?' },
    )
  }),
})

const receta = (grado) => ({
  clave: `receta${grado}`,
  nombre: 'La receta para más',
  gen: niveles((n) => () => {
    const [una, varias, para] = pick([
      ['taza de maíz para el api', 'tazas de maíz para el api', 'personas'],
      ['kilo de harina para buñuelos', 'kilos de harina para buñuelos', 'familias'],
      ['taza de quinua para la sopa', 'tazas de quinua para la sopa', 'personas'],
      [
        'litro de leche para el arroz con leche',
        'litros de leche para el arroz con leche',
        'platos',
      ],
    ])
    const a = rnd(1, n === 'N' ? 3 : 5)
    const cosa = a === 1 ? una : varias
    const b = rnd(2, 6)
    const k = n === 'N' ? rnd(2, 3) : n === 'P' ? rnd(2, 5) : rnd(3, 8)
    const ok = a * k
    return mc(
      `Si ${a} ${cosa} ${a === 1 ? 'alcanza' : 'alcanzan'} para <b>${b} ${para}</b>, ¿cuántas hacen falta para <b>${b * k} ${para}</b>?`,
      ok,
      [a + k, ok + a, b * k, ok - 1].filter((x) => x > 0),
      `Mira cuántas veces más ${para} son: ${b * k} es ${k} veces ${b}.`,
    )
  }),
})

const resumen = (grado) => ({
  clave: `resumen${grado}`,
  nombre: 'El mejor resumen',
  gen: prestado(deCartilla13('cyl-3-cl-f0', 'resumen')),
})
const quienDijo = (grado) => ({
  clave: `quien-dijo${grado}`,
  nombre: '¿Quién lo dijo?',
  gen: prestado(deCartilla13('cyl-2-cl-f0', 'quien-dijo'), { N: 'L', P: 'L', L: 'L' }),
})

// ═════════════════════════════ 4.° LENGUAJE ════════════════════════════════
const REAL_MAGICO = [
  ['Un cóndor habla con los niños del pueblo.', 'Es mágico'],
  ['Un cóndor vuela sobre los cerros.', 'Podría pasar'],
  ['La luna baja a jugar al Salar de Uyuni.', 'Es mágico'],
  ['De noche, el salar brilla con la luz de la luna.', 'Podría pasar'],
  ['Una llama se vuelve invisible al estornudar.', 'Es mágico'],
  ['Una llama come paja en el altiplano.', 'Podría pasar'],
  ['El lago Titicaca se convierte en chocolate.', 'Es mágico'],
  ['Los pescadores salen al lago en botes de totora.', 'Podría pasar'],
  ['Un lápiz escribe solo las tareas de Inti.', 'Es mágico'],
  ['Inti hace su tarea con un lápiz nuevo.', 'Podría pasar'],
  ['El bufeo canta canciones en el río.', 'Es mágico'],
  ['El bufeo rosado vive en los ríos de la Amazonía.', 'Podría pasar'],
]
const CLASES_NOMBRES = [
  ['tropa', 'Colectivo'],
  ['rebaño', 'Colectivo'],
  ['Potosí', 'Propio'],
  ['quinua', 'Común'],
  ['jauría', 'Colectivo'],
  ['Illimani', 'Propio'],
  ['cardumen', 'Colectivo'],
  ['mesa', 'Común'],
  ['Beni', 'Propio'],
  ['enjambre', 'Colectivo'],
  ['perro', 'Común'],
  ['Pilcomayo', 'Propio'],
  ['arboleda', 'Colectivo'],
  ['ciudad', 'Común'],
]
const PARAGUAS = [
  [['mango', 'achachairú', 'tumbo'], 'frutas', ['verduras', 'animales']],
  [['charango', 'zampoña', 'quena'], 'instrumentos musicales', ['herramientas', 'juguetes']],
  [['cóndor', 'paraba', 'picaflor'], 'aves', ['peces', 'insectos']],
  [['papa', 'oca', 'olluco'], 'tubérculos', ['frutas', 'cereales']],
  [['lunes', 'martes', 'jueves'], 'días de la semana', ['meses', 'estaciones']],
  [['rojo', 'amarillo', 'verde'], 'colores', ['sabores', 'formas']],
  [['Beni', 'Oruro', 'Tarija'], 'departamentos', ['ríos', 'montañas']],
  [['caimán', 'lagarto', 'tortuga'], 'reptiles', ['aves', 'mamíferos']],
  [['quinua', 'trigo', 'maíz'], 'cereales', ['tubérculos', 'frutas']],
  [['pollera', 'aguayo', 'poncho'], 'prendas de vestir', ['comidas', 'muebles']],
]
const PALABRA_NUEVA = [
  ['zapato + ‑ero', 'zapatero', ['zapatería', 'zapatito']],
  ['leche + ‑ero', 'lechero', ['lechería', 'lechuga']],
  ['flor + ‑ista', 'florista', ['florero', 'florcita']],
  ['libro + ‑ería', 'librería', ['librero', 'librito']],
  ['carta + ‑ero', 'cartero', ['cartera', 'cartita']],
  ['des‑ + hacer', 'deshacer', ['rehacer', 'hacedor']],
  ['re‑ + leer', 'releer', ['deleer', 'lector']],
  ['in‑ + feliz', 'infeliz', ['felicidad', 'refeliz']],
  ['des‑ + ordenar', 'desordenar', ['reordenar', 'ordenado']],
  ['pan + ‑adero', 'panadero', ['panera', 'pancito']],
]
const SIGNIFICA = [
  ['releer', 'Volver a leer', ['No leer', 'Leer mucho']],
  ['deshacer', 'Lo contrario de hacer', ['Volver a hacer', 'Hacer rápido']],
  ['panadero', 'La persona que hace pan', ['El lugar donde venden pan', 'Un pan pequeño']],
  ['infeliz', 'No feliz', ['Muy feliz', 'Feliz otra vez']],
  ['rehacer', 'Volver a hacer', ['No hacer', 'Hacer mal']],
  ['florista', 'La persona que vende flores', ['Un florero', 'Una flor pequeña']],
]
const NOTICIAS = [
  {
    t: '«El sábado 12 de abril, los estudiantes de la escuela Bolívar de Sorata plantaron 500 árboles en el cerro.»',
    q: [
      ['¿Qué pasó?', 'Plantaron 500 árboles'],
      ['¿Quiénes lo hicieron?', 'Los estudiantes de la escuela Bolívar'],
      ['¿Cuándo pasó?', 'El sábado 12 de abril'],
      ['¿Dónde pasó?', 'En el cerro de Sorata'],
    ],
  },
  {
    t: '«Ayer por la tarde, los bomberos de Trinidad rescataron a un perezoso atrapado en un poste de luz.»',
    q: [
      ['¿Qué pasó?', 'Rescataron a un perezoso'],
      ['¿Quiénes lo hicieron?', 'Los bomberos de Trinidad'],
      ['¿Cuándo pasó?', 'Ayer por la tarde'],
      ['¿Dónde pasó?', 'En un poste de luz de Trinidad'],
    ],
  },
]
const PALABRAS_CLAVE = [
  [
    'La quinua es un grano andino muy nutritivo. Crece en el altiplano, aguanta el frío y la sequía.',
    'quinua',
    ['muy', 'aguanta'],
  ],
  [
    'El bufeo es un delfín rosado de agua dulce. Vive en los ríos de la Amazonía boliviana.',
    'bufeo',
    ['agua', 'vive'],
  ],
  [
    'Para preparar api hervimos maíz morado con canela y clavo. Se toma caliente con pastel.',
    'api',
    ['con', 'caliente'],
  ],
  [
    'El Salar de Uyuni es el desierto de sal más grande del mundo. En época de lluvias parece un espejo.',
    'salar',
    ['época', 'más'],
  ],
  [
    'La vicuña es pariente de la llama. Su lana es finísima y está protegida por ley.',
    'vicuña',
    ['ley', 'es'],
  ],
  [
    'El charango es un instrumento de cuerdas. Antes se hacía con el caparazón del quirquincho.',
    'charango',
    ['antes', 'hacía'],
  ],
  [
    'Las abejas llevan el polen de flor en flor. Así ayudan a que crezcan frutas y semillas.',
    'abejas',
    ['así', 'llevan'],
  ],
]
const MORALEJAS = [
  [
    'El zorro le pidió al cóndor que lo llevara a una fiesta en el cielo. Allá arriba se portó mal y el cóndor lo dejó solo.',
    'Hay que cumplir lo que se promete.',
    ['Volar es peligroso.', 'Las fiestas son aburridas.'],
  ],
  [
    'La hormiga guardó comida todo el verano. La cigarra solo cantó, y en invierno no tenía qué comer.',
    'Hay que trabajar y prepararse para el futuro.',
    ['Cantar es malo.', 'El invierno es largo.'],
  ],
  [
    'La liebre se burló de la tortuga y se durmió en la carrera. La tortuga siguió despacio y ganó.',
    'Con constancia se llega lejos.',
    ['Las liebres duermen mucho.', 'Correr cansa.'],
  ],
  [
    'Un ratón ayudó a un león atrapado en una red. Antes, el león se había reído de él por ser pequeño.',
    'Nadie es tan pequeño que no pueda ayudar.',
    ['Los leones comen ratones.', 'Las redes son fuertes.'],
  ],
  [
    'El zorro no alcanzó las uvas y dijo: «Total, están verdes».',
    'Algunos desprecian lo que no pueden conseguir.',
    ['Las uvas verdes son ácidas.', 'Los zorros comen uvas.'],
  ],
  [
    'Un pastorcito gritaba «¡viene el lobo!» para reírse. El día que vino de verdad, nadie le creyó.',
    'Al mentiroso no le creen ni cuando dice la verdad.',
    ['Los lobos son malos.', 'Hay que cuidar las ovejas.'],
  ],
]
const GRADOS_ADJ = [
  ['El Sajama (6.542 m) es ___ que el Illimani (6.438 m).', 'más alto', ['menos alto', 'tan alto']],
  [
    'El Huayna Potosí (6.088 m) es ___ que el Illimani (6.438 m).',
    'menos alto',
    ['más alto', 'tan alto'],
  ],
  ['La salteña está muy, muy rica: está ___.', 'riquísima', ['más rica', 'rica']],
  ['Llegaron al mismo tiempo: mi perro es ___ rápido como el tuyo.', 'tan', ['más', 'muy']],
  [
    'El cóndor es grande. El picaflor es ___ que el cóndor.',
    'más pequeño',
    ['más grande', 'tan grande'],
  ],
  ['«Altísimo» está en grado…', 'superlativo', ['comparativo', 'positivo']],
  ['«Más alto que» está en grado…', 'comparativo', ['superlativo', 'positivo']],
  ['«Alto», sin comparar con nada, está en grado…', 'positivo', ['comparativo', 'superlativo']],
]
const PAREJAS = [
  ['El zorro sale de noche a ___ gallinas.', 'cazar', ['casar']],
  ['Mis tíos se van a ___ en la iglesia.', 'casar', ['cazar']],
  ['La ___ da leche a su ternero.', 'vaca', ['baca']],
  ['Subieron las maletas a la ___ del auto.', 'baca', ['vaca']],
  ['Voy a ___ la puerta con llave.', 'cerrar', ['serrar']],
  ['El carpintero va a ___ la madera.', 'serrar', ['cerrar']],
  [
    '«La llama del fogón calienta la olla.» Aquí «llama» es…',
    'el fuego',
    ['el animal del altiplano'],
  ],
  ['«La llama come paja en el cerro.» Aquí «llama» es…', 'el animal del altiplano', ['el fuego']],
  ['Me puse el ___ para la lluvia (abrigo).', 'poncho', ['ponchó']],
  ['El ___ de la casa tiene tejas (la parte de arriba).', 'techo', ['hecho']],
]
const BUSCA_BIEN = [
  [
    'Quieres saber qué come el bufeo. ¿Qué escribes en el buscador?',
    'bufeo alimentación',
    ['hola cómo estás', 'animales bonitos'],
  ],
  [
    'Necesitas datos del lago Titicaca para tu tarea. ¿Qué página es más confiable?',
    'La de un ministerio o una universidad',
    ['Un comentario sin nombre en redes', 'Un anuncio que vende viajes'],
  ],
  ['Quieres la receta del api. ¿Qué escribes?', 'receta api maíz morado', ['api', 'tengo hambre']],
  [
    'Una página dice que la llama vuela. ¿Qué haces?',
    'Comparar con otra página o un libro',
    ['Copiarlo igual', 'Creerlo porque está en internet'],
  ],
  [
    'Buscas la fecha de fundación de Bolivia. ¿Qué escribes?',
    'fecha fundación Bolivia',
    ['Bolivia linda', 'la fecha'],
  ],
  [
    'Encontraste el dato. ¿Qué anotas en tu cuaderno además del dato?',
    'De qué página lo sacaste',
    ['Nada más', 'El color de la página'],
  ],
  [
    'Una página te pide tu dirección para darte la información. ¿Qué haces?',
    'No la doy y busco en otra página',
    ['La escribo rápido', 'Pongo la de mi abuela'],
  ],
]
const NUCLEOS = [
  ['La llama blanca come pasto.', 'llama', 'come'],
  ['El cóndor gigante vuela sobre el cerro.', 'cóndor', 'vuela'],
  ['Mi abuela teje un aguayo.', 'abuela', 'teje'],
  ['Los niños del curso cantan el himno.', 'niños', 'cantan'],
  ['La paraba roja grita en el árbol.', 'paraba', 'grita'],
  ['El río Mamoré cruza el Beni.', 'río', 'cruza'],
  ['Las vicuñas del altiplano corren rápido.', 'vicuñas', 'corren'],
  ['Mi hermano mayor juega fútbol.', 'hermano', 'juega'],
]
const GER_GIR = [
  ['reco_er', 'g'],
  ['ele_ir', 'g'],
  ['diri_ir', 'g'],
  ['prote_er', 'g'],
  ['esco_er', 'g'],
  ['corre_ir', 'g'],
  ['exi_ir', 'g'],
  ['enco_er', 'g'],
  ['te_er (hacer un tejido)', 'j'],
  ['cru_ir (hacer ruido)', 'j'],
]
const LITERAL = [
  ['Se me hizo agua la boca al ver las salteñas.', 'Figurado'],
  ['Tomé agua después de correr.', 'Literal'],
  ['Mi hermano tiene un corazón de oro.', 'Figurado'],
  ['El anillo de mi abuela es de oro.', 'Literal'],
  ['Estoy en las nubes: no escuché la clase.', 'Figurado'],
  ['El avión vuela entre las nubes.', 'Literal'],
  ['Me muero de risa con tus chistes.', 'Figurado'],
  ['Me reí mucho con tus chistes.', 'Literal'],
  ['Inti es un lince para las matemáticas.', 'Figurado'],
  ['Le costó un ojo de la cara la bicicleta.', 'Figurado'],
  ['La bicicleta costó mucho dinero.', 'Literal'],
  ['Hace un frío que pela.', 'Figurado'],
]
const AMPLIA = [
  ['El bufeo nada', { dónde: 'en el río Mamoré', cuándo: 'todas las mañanas', cómo: 'muy rápido' }],
  [
    'La abuela teje',
    { dónde: 'en el patio', cuándo: 'por las tardes', cómo: 'con mucha paciencia' },
  ],
  ['Los niños juegan', { dónde: 'en la cancha', cuándo: 'en el recreo', cómo: 'muy contentos' }],
  [
    'El cóndor vuela',
    { dónde: 'sobre los Andes', cuándo: 'al amanecer', cómo: 'sin mover las alas' },
  ],
]

const CARTILLA_CYL_4 = {
  'cyl-4-cl-f0': [
    {
      clave: 'real-magico4',
      nombre: '¿Real o mágico?',
      gen: canastas(
        REAL_MAGICO,
        ['Podría pasar', 'Es mágico'],
        (f) => `«${f}» ¿Podría pasar de verdad o es mágico?`,
        'En el cuento fantástico pasan cosas que en la vida real no pueden pasar.',
      ),
    },
    {
      clave: 'paraguas4',
      nombre: 'La palabra paraguas',
      gen: igual(() => {
        const [cosas, ok, malas] = pick(PARAGUAS)
        return mc(
          `<b>${cosas.join(', ')}</b>: ¿qué palabra las agrupa a todas?`,
          ok,
          malas,
          'La palabra paraguas (hiperónimo) nombra al grupo entero.',
        )
      }),
    },
    {
      clave: 'que-quien4',
      nombre: 'Qué, quién, cuándo, dónde',
      gen: igual(() => {
        const n = pick(NOTICIAS)
        const [q, ok] = pick(n.q)
        return mc(
          `${n.t}<br>${q}`,
          ok,
          n.q.map(([, r]) => r),
          'Una noticia responde qué pasó, quién, cuándo y dónde.',
          { largas: true, hablar: `${sinHtml(n.t)} ${q}` },
        )
      }),
    },
    {
      clave: 'palabras-clave4',
      nombre: 'Palabras clave',
      gen: igual(() => {
        const [t, ok, malas] = pick(PALABRAS_CLAVE)
        return mc(
          `«${t}» ¿Cuál es la palabra clave?`,
          ok,
          malas,
          'La palabra clave es de quién o de qué habla todo el texto.',
          { largas: true },
        )
      }),
    },
    {
      clave: 'moraleja4',
      nombre: '¿Cuál es la moraleja?',
      gen: igual(() => {
        const [t, ok, malas] = pick(MORALEJAS)
        return mc(
          `«${t}» ¿Cuál es la enseñanza?`,
          ok,
          malas,
          'La moraleja es lo que la fábula nos enseña para la vida.',
          {
            largas: true,
          },
        )
      }),
    },
    {
      clave: 'busca-bien4',
      nombre: 'Busca bien',
      gen: deBanco(BUSCA_BIEN, 'Busca con pocas palabras importantes y en páginas serias.'),
    },
    {
      clave: 'literal4',
      nombre: '¿Literal o figurado?',
      gen: canastas(
        LITERAL,
        ['Literal', 'Figurado'],
        (f) => `«${f}» ¿Se dice en sentido literal o figurado?`,
        'Literal: las palabras dicen exactamente lo que pasa. Figurado: dicen otra cosa, como una imagen.',
      ),
    },
  ],
  'cyl-4-go-f0': [
    {
      clave: 'mayuscula4',
      nombre: '¿Va con mayúscula?',
      gen: prestado(deCartilla13('cyl-2-go-f0', 'mayuscula')),
    },
    {
      clave: 'clases-nombres4',
      nombre: 'Clases de nombres',
      gen: canastas(
        CLASES_NOMBRES,
        ['Común', 'Propio', 'Colectivo'],
        (w) => `<b>${w}</b>: ¿qué clase de nombre es?`,
        'Propio: con mayúscula, nombra a uno solo. Colectivo: nombra a un grupo (rebaño, tropa).',
      ),
    },
    {
      clave: 'palabra-nueva4',
      nombre: 'Arma la palabra nueva',
      gen: igual(() => {
        if (Math.random() < 0.5) {
          const [q, ok, malas] = pick(PALABRA_NUEVA)
          return mc(
            `<b>${q}</b>: ¿qué palabra nueva sale?`,
            ok,
            malas,
            'Los sufijos van al final; los prefijos, al principio.',
          )
        }
        const [w, ok, malas] = pick(SIGNIFICA)
        return mc(
          `¿Qué quiere decir <b>${w}</b>?`,
          ok,
          malas,
          're‑ es «otra vez»; des‑ e in‑ son «lo contrario»; ‑ero e ‑ista, «el que hace».',
        )
      }),
    },
    {
      clave: 'silaba-fuerte4',
      nombre: 'La sílaba fuerte',
      gen: prestado(deCartilla13('cyl-2-go-f0', 'silaba-fuerte')),
    },
    {
      clave: 'agudas4',
      nombre: 'Agudas, graves y esdrújulas',
      gen: prestado(deVariante('cyl-5-go-f0', 'go-acento'), FACIL),
    },
    {
      clave: 'grados4',
      nombre: 'Alto, más alto, altísimo',
      gen: deBanco(GRADOS_ADJ, 'Positivo: alto. Comparativo: más alto que. Superlativo: altísimo.'),
    },
    {
      clave: 'homofono4',
      nombre: 'Suena igual, se escribe distinto',
      gen: prestado(deVariante('cyl-5-go-f0', 'go-homofono'), FACIL),
    },
    {
      clave: 'parejas4',
      nombre: 'Parejas que confunden',
      gen: deBanco(PAREJAS, 'Piensa qué quiere decir la oración y elige la palabra que va.'),
    },
    modos(4),
    coma(4),
    {
      clave: 'nucleos4',
      nombre: '¿Quién hace qué?',
      gen: igual(() => {
        const [o, s, v] = pick(NUCLEOS)
        const otras = o
          .replace(/[.,]/g, '')
          .split(' ')
          .filter((w) => w !== s && w !== v)
        return Math.random() < 0.5
          ? mc(
              `«${o}» ¿Cuál es el núcleo del sujeto?`,
              s,
              [v, ...otras.slice(1, 3)],
              'El núcleo del sujeto es el nombre más importante: quién hace la acción.',
            )
          : mc(
              `«${o}» ¿Cuál es el núcleo del predicado?`,
              v,
              [s, ...otras.slice(1, 3)],
              'El núcleo del predicado es el verbo: lo que se hace.',
            )
      }),
    },
    {
      clave: 'clases-oracion4',
      nombre: '¿Pregunta o exclamación?',
      gen: prestado(deCartilla13('cyl-3-go-f0', 'clases-oracion')),
    },
    {
      clave: 'ger-gir4',
      nombre: '¿G o J?',
      gen: conLetra(
        GER_GIR,
        ['g', 'j'],
        'Los verbos que terminan en ‑ger y ‑gir van con g, menos tejer y crujir.',
      ),
    },
    {
      clave: 'amplia4',
      nombre: 'Amplía la oración',
      gen: igual(() => {
        const [base, d] = pick(AMPLIA)
        const q = pick(['dónde', 'cuándo', 'cómo'])
        return mc(
          `«${base}». Agrégale <b>${q}</b>. ¿Cuál queda bien?`,
          `${base} ${d[q]}.`,
          Object.entries(d)
            .filter(([k]) => k !== q)
            .map(([, v]) => `${base} ${v}.`),
          'Dónde: un lugar. Cuándo: un tiempo. Cómo: la manera.',
        )
      }),
    },
  ],
}

// ═════════════════════════════ 4.° MATEMÁTICA ══════════════════════════════
const ROM = [
  [1000, 'M'],
  [900, 'CM'],
  [500, 'D'],
  [400, 'CD'],
  [100, 'C'],
  [90, 'XC'],
  [50, 'L'],
  [40, 'XL'],
  [10, 'X'],
  [9, 'IX'],
  [5, 'V'],
  [4, 'IV'],
  [1, 'I'],
]
function romano(n) {
  let r = ''
  for (const [v, s] of ROM)
    while (n >= v) {
      r += s
      n -= v
    }
  return r
}
const ANIOS = [
  [1825, 'Bolivia nació como república en'],
  [1809, 'El grito libertario de La Paz fue en'],
  [1548, 'La ciudad de La Paz se fundó en'],
  [1545, 'La Villa Imperial de Potosí nació en'],
  [1538, 'La ciudad de Sucre se fundó en'],
  [1561, 'Santa Cruz de la Sierra se fundó en'],
  [1574, 'La ciudad de Tarija se fundó en'],
  [1606, 'La ciudad de Oruro se fundó en'],
]
const CUERPOS = [
  ['un cubo', '🎲', 6, 12, 8],
  ['una caja (prisma rectangular)', '📦', 6, 12, 8],
  ['un prisma triangular (como una carpa)', '⛺', 5, 9, 6],
  ['una pirámide de base cuadrada', '🔺', 5, 8, 5],
  ['una pirámide de base triangular', '🔻', 4, 6, 4],
  ['un prisma hexagonal (como un lápiz)', '✏️', 8, 18, 12],
]
const MOLDES = [
  ['6 cuadrados iguales', 'Un cubo'],
  ['1 cuadrado y 4 triángulos', 'Una pirámide de base cuadrada'],
  ['2 triángulos y 3 rectángulos', 'Un prisma triangular'],
  ['2 círculos y 1 rectángulo', 'Un cilindro'],
  ['1 círculo y una parte de círculo (como un abanico)', 'Un cono'],
  ['6 rectángulos, iguales de a dos', 'Una caja (paralelepípedo)'],
  ['4 triángulos iguales', 'Una pirámide de base triangular'],
  ['2 hexágonos y 6 rectángulos', 'Un prisma hexagonal'],
]
const TODOS_CUERPOS = MOLDES.map(([, c]) => c)

const CARTILLA_MAT_4 = {
  'mat-4-n-f0': [
    {
      clave: 'mayor4',
      nombre: 'Mayor, menor o igual',
      gen: niveles((n) => () => {
        const cifras = n === 'N' ? 4 : n === 'P' ? 5 : 6
        const a = rnd(10 ** (cifras - 1), 10 ** cifras - 1)
        const r = Math.random()
        // Números parecidos: sólo cambia una cifra, para mirar posición por posición.
        const pos = 10 ** rnd(0, cifras - 2)
        const b = r < 0.15 ? a : r < 0.6 ? a + pos : Math.max(10 ** (cifras - 1), a - pos)
        const ok = a > b ? '>' : a < b ? '<' : '='
        return mc(
          `🐊 <b>${miles(a)}</b> ___ <b>${miles(b)}</b>`,
          ok,
          ['>', '<', '='],
          'Compara cifra por cifra, desde la izquierda.',
          {
            hablar: `¿${a} es mayor, menor o igual que ${b}?`,
          },
        )
      }),
    },
    {
      clave: 'numero-grande4',
      nombre: 'Lee el número grande',
      gen: niveles((n) => () => {
        const cifras = n === 'N' ? 4 : n === 'P' ? 5 : 6
        const x = rnd(10 ** (cifras - 1), 10 ** cifras - 1)
        const forma = pick(['valor', 'antes', 'despues'])
        if (forma === 'antes')
          return mc(
            `¿Qué número va justo <b>antes</b> de ${miles(x)}? (el antecesor)`,
            miles(x - 1),
            [x + 1, x - 10, x - 100].map(miles),
            'El antecesor es uno menos.',
          )
        if (forma === 'despues')
          return mc(
            `¿Qué número va justo <b>después</b> de ${miles(x)}? (el sucesor)`,
            miles(x + 1),
            [x - 1, x + 10, x + 100].map(miles),
            'El sucesor es uno más.',
          )
        const s = String(x)
        const i = rnd(0, cifras - 2)
        const d = Number(s[i])
        if (!d)
          return mc(
            `¿Qué número va justo después de ${miles(x)}?`,
            miles(x + 1),
            [x - 1, x + 10].map(miles),
            'El sucesor es uno más.',
          )
        const valor = d * 10 ** (cifras - 1 - i)
        return mc(
          `En el municipio viven <b>${miles(x)}</b> personas. ¿Cuánto vale el <b>${d}</b> que está en la ${i + 1}.ª cifra?`,
          miles(valor),
          [d, valor / 10, valor * 10].filter((v) => v >= 1 && v !== valor).map(miles),
          'Cada lugar a la izquierda vale diez veces más.',
        )
      }),
    },
    {
      clave: 'suma-columna4',
      nombre: 'Suma en columna',
      gen: prestado(deCartilla13('mat-3-n-f0', 'suma-columna3')),
    },
    {
      clave: 'resta-columna4',
      nombre: 'Resta en columna',
      gen: prestado(deCartilla13('mat-3-n-f0', 'resta-columna3')),
    },
    {
      clave: 'primero4',
      nombre: '¿Qué va primero?',
      gen: niveles((n) => () => {
        const m = n === 'N' ? 100 : n === 'P' ? 1000 : 10000
        const a = rnd(m / 10, m),
          b = rnd(m / 10, m),
          c = rnd(m / 20, Math.min(m / 2, a + b - 1))
        if (Math.random() < 0.5) {
          const ok = a + b - c
          return mc(
            `¿Cuánto es <b>${a} + ${b} − ${c}</b>?`,
            ok,
            [a + b + c, ok + 10, ok - 10].filter((x) => x >= 0),
            'Sin paréntesis, de izquierda a derecha: primero la suma, después la resta.',
          )
        }
        const x = b + c + rnd(1, m)
        const ok = x - (b + c)
        return mc(
          `¿Cuánto es <b>${x} − (${b} + ${c})</b>?`,
          ok,
          [x - b + c, ok + 100, ok + 1],
          'Primero lo que está entre paréntesis.',
        )
      }),
    },
    {
      clave: 'por-partes4',
      nombre: 'Multiplica por partes',
      gen: niveles((n) => () => {
        const a = n === 'L' ? rnd(101, 399) : rnd(12, 49)
        const d = rnd(1, n === 'N' ? 2 : 4),
          u = rnd(1, 9)
        const b = d * 10 + u
        if (Math.random() < 0.5)
          return mc(
            `${a} × ${b} = ${a} × ${d * 10} + ${a} × <b>?</b>`,
            u,
            [d, b, d * 10],
            `Separa ${b} en ${d * 10} y ${u}.`,
            { hablar: `${a} por ${b} es ${a} por ${d * 10} más ${a} por qué número?` },
          )
        const ok = a * b
        return mc(
          `${a} × ${b} = ${a} × ${d * 10} + ${a} × ${u} = <b>?</b>`,
          miles(ok),
          [a * d * 10 + u, ok + a, ok - a * u].map(miles),
          `Suma ${a * d * 10} + ${a * u}.`,
        )
      }),
    },
    {
      clave: 'castana4',
      nombre: 'Reparte la castaña',
      gen: niveles((n) => () => {
        const d = rnd(11, n === 'N' ? 15 : 25)
        const q = rnd(n === 'N' ? 2 : 10, n === 'L' ? 99 : 30)
        return mc(
          `Hay <b>${miles(d * q)}</b> castañas para repartir en partes iguales en <b>${d}</b> bolsas. ¿Cuántas van en cada bolsa?`,
          q,
          [q + 1, q - 1, q + 10, d].filter((x) => x > 0),
          `Busca qué número por ${d} da ${d * q}.`,
        )
      }),
    },
    {
      clave: 'cero-cociente4',
      nombre: 'El cero que no se olvida',
      gen: niveles((n) => () => {
        const d = rnd(2, 9)
        const q =
          n === 'L' ? rnd(1, 9) * 1000 + rnd(1, 9) * 10 + rnd(1, 9) : rnd(1, 9) * 100 + rnd(1, 9)
        const s = String(q)
        const sinCero = Number(s.replace(/0/g, ''))
        return mc(
          `¿Cuánto es <b>${miles(d * q)} ÷ ${d}</b>?`,
          miles(q),
          [sinCero, q * 10, q + 10].map(miles),
          'Si una cifra no alcanza para repartir, en el cociente va un 0. ¡No lo olvides!',
        )
      }),
    },
    {
      clave: 'romanos4',
      nombre: 'Capítulos romanos',
      gen: niveles((n) => () => {
        const x = rnd(n === 'N' ? 11 : 40, n === 'N' ? 100 : n === 'P' ? 500 : 1000)
        const malas = [x + 10, x - 1, x + 100].filter((y) => y > 0 && y <= 1000)
        return Math.random() < 0.5
          ? mc(
              `El libro dice «Capítulo <b>${romano(x)}</b>». ¿Qué número es?`,
              x,
              malas,
              'I=1, V=5, X=10, L=50, C=100, D=500, M=1000. Si uno menor va antes, se resta.',
            )
          : mc(
              `¿Cómo se escribe <b>${x}</b> en números romanos?`,
              romano(x),
              malas.map(romano),
              'I=1, V=5, X=10, L=50, C=100, D=500, M=1000.',
            )
      }),
    },
    {
      clave: 'anio-romano4',
      nombre: 'El año en romano',
      gen: igual(() => {
        const [x, frase] = pick(ANIOS)
        const malas = [x + 10, x - 100, x + 1].map(romano)
        return mc(
          `${frase} <b>${x}</b>. ¿Cómo se escribe en romano?`,
          romano(x),
          malas,
          'Escribe primero los miles (M), después las centenas, las decenas y las unidades.',
          {
            largas: true,
          },
        )
      }),
    },
    {
      clave: 'vuelto4',
      nombre: 'El vuelto exacto',
      gen: prestado(deCartilla13('mat-2-n-f0', 'vuelto'), { N: 'L', P: 'L', L: 'L' }),
    },
  ],
  'mat-4-g-f0': [
    {
      clave: 'que-cuerpo4',
      nombre: '¿Qué cuerpo es?',
      gen: prestado(deVariante('mat-2-g-f0', 'cuerpos2'), DIFICIL),
    },
    {
      clave: 'caras4',
      nombre: 'Caras, aristas y vértices',
      gen: igual(() => {
        const [nom, e, c, a, v] = pick(CUERPOS)
        const [q, ok] = pick([
          ['caras', c],
          ['aristas', a],
          ['vértices', v],
        ])
        return mc(
          `<span class="emoji-grande">${e}</span> ¿Cuántas <b>${q}</b> tiene ${nom}?`,
          ok,
          [c, a, v, ok + 1, ok - 1].filter((x) => x > 0),
          'Caras: las partes planas. Aristas: los bordes. Vértices: las esquinas.',
        )
      }),
    },
    {
      clave: 'arma-cuerpo4',
      nombre: 'Arma el cuerpo',
      gen: igual(() => {
        const [molde, ok] = pick(MOLDES)
        return mc(
          `Un molde de papel con <b>${molde}</b>. Si lo doblas y pegas, ¿qué cuerpo sale?`,
          ok,
          mezclar(TODOS_CUERPOS.filter((c) => c !== ok)).slice(0, 2),
          'Cuenta las caras del molde: cada figura es una cara del cuerpo.',
        )
      }),
    },
  ],
  'mat-4-g-f1': [
    {
      clave: 'arroba4',
      nombre: 'La arroba y el kilo',
      gen: prestado(deCartilla13('mat-3-g-f1', 'arroba'), { N: 'L', P: 'L', L: 'L' }),
    },
  ],
  'mat-4-n-f1': [
    {
      clave: 'ordenadec4',
      nombre: 'Ordena decimales',
      gen: prestado(deVariante('mat-6-n-f0', 'ordenadec6'), FACIL),
    },
    {
      clave: 'decimales4',
      nombre: 'Decimales en la tienda',
      gen: prestado(deVariante('mat-6-n-f0', 'decimales6'), FACIL),
    },
    {
      clave: 'recta-dec4',
      nombre: '¿Dónde va el decimal?',
      gen: niveles((n) => () => {
        const a = n === 'N' ? 0 : rnd(0, 3)
        const k = rnd(1, 9)
        // Recta dibujada: 10 partes iguales, sólo los extremos con número y la flecha
        // arriba de la marca. Antes eran rayitas de texto que en el celular se partían
        // en dos renglones.
        const x = (i) => 20 + i * 30
        let marcas = `<line x1="20" y1="60" x2="320" y2="60" stroke="var(--fam-deep)" stroke-width="4" stroke-linecap="round"/>`
        for (let i = 0; i <= 10; i++)
          marcas += `<line x1="${x(i)}" y1="${i % 10 ? 50 : 44}" x2="${x(i)}" y2="${i % 10 ? 70 : 76}" stroke="var(--fam-deep)" stroke-width="${i % 10 ? 2.5 : 4}"/>`
        marcas += `<text x="20" y="98" text-anchor="middle" font-size="18" font-weight="800" fill="var(--fam-deep)">${a}</text><text x="320" y="98" text-anchor="middle" font-size="18" font-weight="800" fill="var(--fam-deep)">${a + 1}</text>`
        marcas += `<path d="M${x(k) - 10} 22 L${x(k) + 10} 22 L${x(k)} 42 Z" fill="#e0533d" stroke="#9c2a1a" stroke-width="2" stroke-linejoin="round"/>`
        return mc(
          `La recta va de <b>${a}</b> a <b>${a + 1}</b>, partida en 10 partes iguales. ¿Qué número marca la flecha?`,
          `${a},${k}`,
          [`${a},${10 - k}`, `${a + 1},${k}`, `${a},0${k}`, `${k},${a}`],
          `Cada parte vale una décima (0,1). Cuenta las marcas desde ${a}.`,
          {
            visual: `<svg class="recta" viewBox="0 0 340 108" role="img" aria-label="Recta de ${a} a ${a + 1} en 10 partes">${marcas}</svg>`,
          },
        )
      }),
    },
  ],
}

// ═════════════════════════════ 5.° LENGUAJE ════════════════════════════════
const ABREVIATURAS = [
  ['s.', 'sustantivo'],
  ['adj.', 'adjetivo'],
  ['v.', 'verbo'],
  ['adv.', 'adverbio'],
  ['m.', 'masculino'],
  ['f.', 'femenino'],
  ['pl.', 'plural'],
  ['prep.', 'preposición'],
  ['conj.', 'conjunción'],
]
const DIPTONGOS = [
  ['cie-lo', 'Diptongo'],
  ['ma-íz', 'Hiato'],
  ['pa-ís', 'Hiato'],
  ['ai-re', 'Diptongo'],
  ['rí-o', 'Hiato'],
  ['pei-ne', 'Diptongo'],
  ['po-e-ta', 'Hiato'],
  ['a-gua', 'Diptongo'],
  ['le-er', 'Hiato'],
  ['tí-a', 'Hiato'],
  ['nie-ve', 'Diptongo'],
  ['ba-úl', 'Hiato'],
  ['hue-vo', 'Diptongo'],
]
const DETERMINANTES = [
  ['___ libro de aquí, junto a mí, es mío.', 'Este', ['Ese', 'Aquel']],
  ['¿Ves ___ cerro de allá, lejísimos?', 'aquel', ['este', 'ese']],
  ['Pásame ___ cuaderno que tienes tú.', 'ese', ['este', 'aquel']],
  ['Yo traje ___ zapatos nuevos.', 'mis', ['tus', 'sus']],
  ['¿Me prestas ___ lápiz? (el tuyo)', 'tu', ['mi', 'su']],
  ['Compré ___ panes: uno, dos, tres.', 'tres', ['algunos', 'esos']],
  ['Vinieron ___ niños; no sé cuántos.', 'algunos', ['tres', 'mis']],
  ['Llegó en ___ lugar de la carrera, antes que todos.', 'primer', ['algún', 'ese']],
]
const SENTIDOS = [
  [
    '«Me senté en el banco de la plaza.»',
    'banco',
    'un asiento',
    ['un lugar que guarda dinero', 'un grupo de peces'],
  ],
  [
    '«Mamá sacó dinero del banco.»',
    'banco',
    'un lugar que guarda dinero',
    ['un asiento', 'un grupo de peces'],
  ],
  [
    '«Vimos un banco de peces en el lago.»',
    'banco',
    'un grupo de peces',
    ['un asiento', 'un lugar que guarda dinero'],
  ],
  [
    '«El carpintero corta con la sierra.»',
    'sierra',
    'una herramienta',
    ['unas montañas', 'un pez'],
  ],
  [
    '«Viajamos por la sierra de Cochabamba.»',
    'sierra',
    'unas montañas',
    ['una herramienta', 'un pez'],
  ],
  [
    '«Se cayó una hoja del árbol.»',
    'hoja',
    'parte de una planta',
    ['un papel', 'el filo de un cuchillo'],
  ],
  [
    '«Escribe tu nombre en la hoja.»',
    'hoja',
    'un papel',
    ['parte de una planta', 'el filo de un cuchillo'],
  ],
  [
    '«Papá usó el gato para cambiar la llanta.»',
    'gato',
    'una herramienta para levantar el auto',
    ['un animal', 'un juego'],
  ],
  [
    '«El gato duerme en el sofá.»',
    'gato',
    'un animal',
    ['una herramienta para levantar el auto', 'un juego'],
  ],
]
const QUE_TILDE = [
  ['¿___ hora es?', 'Qué', ['Que']],
  ['Dice ___ vendrá mañana.', 'que', ['qué']],
  ['¿___ llegaste a la escuela?', 'Cómo', ['Como']],
  ['Hazlo ___ te enseñé.', 'como', ['cómo']],
  ['¿___ vives?', 'Dónde', ['Donde']],
  ['Esta es la casa ___ nací.', 'donde', ['dónde']],
  ['¿___ es tu cumpleaños?', 'Cuándo', ['Cuando']],
  ['Avísame ___ llegues.', 'cuando', ['cuándo']],
  ['No sé ___ pasó.', 'qué', ['que']],
]
const MENSAJES = [
  ['«¡Compre su pan en la panadería Inti, el más fresco del barrio!»', 'Vender algo'],
  ['«Mañana no habrá clases por el feriado de Carnaval.»', 'Informar un hecho'],
  ['«Cierra la pila: cada gota cuenta.»', 'Pedir que cuidemos algo'],
  ['«Ven a la feria del libro este sábado en la plaza.»', 'Invitar a un evento'],
  ['«Lleve dos jugos y pague uno, solo hoy.»', 'Vender algo'],
  ['«El lunes empieza la campaña de vacunación.»', 'Informar un hecho'],
  ['«No botes basura al río: es la casa de los peces.»', 'Pedir que cuidemos algo'],
  ['«Te esperamos en el festival de danzas del colegio.»', 'Invitar a un evento'],
]
const B_V = [
  ['_íbora', 'v'],
  ['ár_ol', 'b'],
  ['_icuña', 'v'],
  ['ca_allo', 'b'],
  ['nu_e', 'b'],
  ['_aca', 'v'],
  ['lo_o', 'b'],
  ['hier_a', 'b'],
  ['sel_a', 'v'],
  ['jo_en', 'v'],
  ['ha_a', 'b'],
  ['nue_o', 'v'],
]
const REFRANES = [
  ['Al que madruga…', 'Dios lo ayuda.'],
  ['Más vale tarde…', 'que nunca.'],
  ['Camarón que se duerme…', 'se lo lleva la corriente.'],
  ['No hay mal…', 'que por bien no venga.'],
  ['Dime con quién andas…', 'y te diré quién eres.'],
  ['Ojos que no ven…', 'corazón que no siente.'],
  ['Perro que ladra…', 'no muerde.'],
  ['En boca cerrada…', 'no entran moscas.'],
]
const SIMIL = [
  ['Blanco como la nieve.', 'Símil'],
  ['Sus ojos son luceros.', 'Metáfora'],
  ['Corre como el viento.', 'Símil'],
  ['El Illimani es un gigante dormido.', 'Metáfora'],
  ['Es fuerte como un toro.', 'Símil'],
  ['Tu risa es música.', 'Metáfora'],
  ['Duerme como un lirón.', 'Símil'],
  ['El lago es un espejo del cielo.', 'Metáfora'],
  ['Brilla como el sol.', 'Símil'],
  ['Mi abuela es un tesoro.', 'Metáfora'],
]
const HACHE = [
  ['hielo', 'ielo'],
  ['huevo', 'uevo'],
  ['ahora', 'aora'],
  ['oso', 'hoso'],
  ['hormiga', 'ormiga'],
  ['oreja', 'horeja'],
  ['hoja', 'oja'],
  ['almohada', 'almoada'],
  ['hilo', 'ilo'],
  ['uña', 'huña'],
  ['hueso', 'ueso'],
  ['invierno', 'hinvierno'],
]
const ADVERBIOS = [
  ['Wara camina despacio.', 'despacio', 'cómo'],
  ['Mañana vamos a la feria.', 'Mañana', 'cuándo'],
  ['El gato duerme aquí.', 'aquí', 'dónde'],
  ['Inti llegó tarde a clase.', 'tarde', 'cuándo'],
  ['La paraba vuela lejos.', 'lejos', 'dónde'],
  ['Mi tía cocina bien.', 'bien', 'cómo'],
  ['Hoy llueve en Cobija.', 'Hoy', 'cuándo'],
  ['El perro corre rápido.', 'rápido', 'cómo'],
  ['Los niños juegan afuera.', 'afuera', 'dónde'],
  ['Siempre tomo api en invierno.', 'Siempre', 'cuándo'],
]
const INFOGRAFIA = `<div class="visual" style="text-align:left;line-height:1.5">🌳 <b>LA AMAZONÍA BOLIVIANA</b><br>📍 Ocupa casi la mitad de Bolivia: Pando, Beni y el norte de La Paz.<br>🐬 Animales: bufeo, jaguar, parabas, perezosos.<br>🌰 Da castaña: Bolivia es el primer exportador del mundo.<br>🔥 Peligro: los chaqueos e incendios en la época seca.<br>💧 Ríos grandes: Mamoré, Beni y Madre de Dios.</div>`
const INFO_Q = [
  [
    '¿Qué departamentos tienen Amazonía?',
    'Pando, Beni y el norte de La Paz',
    ['Oruro y Potosí', 'Tarija y Chuquisaca'],
  ],
  ['¿Qué fruto da la Amazonía que Bolivia vende al mundo?', 'La castaña', ['La quinua', 'El café']],
  [
    '¿Cuál es un peligro para la Amazonía?',
    'Los chaqueos e incendios',
    ['La nieve', 'Los terremotos'],
  ],
  ['¿Qué animal NO aparece en la infografía?', 'La vicuña', ['El jaguar', 'El bufeo']],
  [
    '¿Cuánto ocupa la Amazonía en Bolivia?',
    'Casi la mitad del país',
    ['Un pedacito', 'Todo el país'],
  ],
  ['¿Qué río NO aparece en la infografía?', 'El Pilcomayo', ['El Mamoré', 'El Madre de Dios']],
]
const GESTOS = [
  ['👍', 'Está bien, de acuerdo'],
  ['🤫', 'Silencio, por favor'],
  ['👋', 'Hola o chau'],
  ['🤷', 'No sé'],
  ['👏', 'Felicitaciones'],
  ['🚸', 'Cuidado: niños cruzando'],
  ['🚭', 'Prohibido fumar'],
  ['♿', 'Lugar para personas con discapacidad'],
  ['🚻', 'Baños'],
  ['✋', 'Alto, espera'],
]

const CARTILLA_CYL_5 = {
  'cyl-5-cl-f0': [
    {
      clave: 'abreviaturas5',
      nombre: 'Abreviaturas del diccionario',
      gen: igual(() => {
        const [a, ok] = pick(ABREVIATURAS)
        return mc(
          `En el diccionario dice <b>${a}</b> ¿Qué quiere decir?`,
          ok,
          mezclar(ABREVIATURAS.filter(([, x]) => x !== ok).map(([, x]) => x)).slice(0, 3),
          'Las abreviaturas dicen qué clase de palabra es: s., adj., v., adv.',
        )
      }),
    },
    {
      clave: 'analogia5',
      nombre: 'Completa la analogía',
      gen: prestado(deCartilla13('cyl-2-cl-f0', 'analogia'), { N: 'L', P: 'L', L: 'L' }),
    },
    {
      clave: 'sentidos5',
      nombre: 'Una palabra, muchos sentidos',
      gen: igual(() => {
        const [o, w, ok, malas] = pick(SENTIDOS)
        return mc(
          `${o} Aquí, <b>${w}</b> es…`,
          ok,
          malas,
          'Una palabra polisémica tiene varios sentidos: la oración dice cuál.',
        )
      }),
    },
    resumen(5),
    {
      clave: 'mapa5',
      nombre: 'Arma el mapa',
      gen: prestado(deCartilla13('cyl-3-cl-f0', 'mapa')),
    },
    {
      clave: 'refran5',
      nombre: 'Completa el refrán',
      gen: igual(() => {
        const [a, ok] = pick(REFRANES)
        return mc(
          `Completa el refrán: <b>${a}</b>`,
          ok,
          mezclar(REFRANES.filter(([, x]) => x !== ok).map(([, x]) => x)).slice(0, 2),
          'Los refranes son dichos de la gente que dan un consejo.',
          { largas: true },
        )
      }),
    },
    {
      clave: 'simil5',
      nombre: '¿Símil o metáfora?',
      gen: canastas(
        SIMIL,
        ['Símil', 'Metáfora'],
        (f) => `«${f}» ¿Es símil o metáfora?`,
        'El símil compara con «como». La metáfora dice que una cosa ES otra.',
      ),
    },
    {
      clave: 'infografia5',
      nombre: 'Lee la infografía',
      gen: igual(() => {
        const [q, ok, malas] = pick(INFO_Q)
        return mc(
          q,
          ok,
          malas,
          'Busca el dato en la infografía: mira los dibujos y las palabras en negrita.',
          { visual: INFOGRAFIA },
        )
      }),
    },
    quienDijo(5),
  ],
  'cyl-5-go-f0': [
    {
      clave: 'diptongo5',
      nombre: '¿Diptongo o hiato?',
      gen: canastas(
        DIPTONGOS,
        ['Diptongo', 'Hiato'],
        (w) =>
          `<b>${w}</b>: ¿las vocales juntas van en la misma sílaba (diptongo) o separadas (hiato)?`,
        'Diptongo: dos vocales en la misma sílaba (cie‑lo). Hiato: en sílabas distintas (pa‑ís).',
      ),
    },
    {
      clave: 'rima5',
      nombre: 'Rima con Kusi',
      gen: prestado(deCartilla13('cyl-2-go-f0', 'rima')),
    },
    {
      clave: 'determinante5',
      nombre: 'El determinante justo',
      gen: deBanco(
        DETERMINANTES,
        'Este: cerca de mí. Ese: cerca de ti. Aquel: lejos. Mi, tu, su: de quién es.',
      ),
    },
    {
      clave: 'arma-oracion5',
      nombre: 'Arma la oración',
      gen: prestado(deVariante('cyl-4-go-f0', 'go-arma'), DIFICIL),
    },
    {
      clave: 'que-tilde5',
      nombre: '¿Qué o que?',
      gen: deBanco(
        QUE_TILDE,
        'Llevan tilde cuando preguntan o exclaman: qué, cómo, dónde, cuándo.',
      ),
    },
    {
      clave: 'sujeto5',
      nombre: '¿Quién hace qué?',
      gen: prestado(deCartilla13('cyl-2-go-f0', 'sujeto-predicado')),
    },
    modos(5),
    {
      clave: 'letra5',
      nombre: '¿Con qué letra?',
      gen: prestado(deVariante('cyl-4-go-f0', 'go-letra'), DIFICIL),
    },
    {
      clave: 'b-v5',
      nombre: 'B o V en la selva',
      gen: conLetra(
        B_V,
        ['b', 'v'],
        'Si dudas, busca una palabra de la misma familia: vaca → vaquero.',
      ),
    },
    {
      clave: 'hache5',
      nombre: '¿Con H o sin H?',
      gen: igual(() => {
        const [ok, mal] = pick(HACHE)
        return mc(
          '¿Cuál está bien escrita?',
          ok,
          [mal],
          'Muchas palabras que empiezan con hie‑, hue‑ y hum‑ llevan h.',
          { hablar: `¿Cómo se escribe ${ok}?` },
        )
      }),
    },
    coma(5),
    {
      clave: 'adverbio5',
      nombre: '¿Cómo, cuándo, dónde?',
      gen: igual(() => {
        const [o, adv, tipo] = pick(ADVERBIOS)
        const otras = o
          .replace(/[.,]/g, '')
          .split(' ')
          .filter((w) => w !== adv)
        return Math.random() < 0.5
          ? mc(
              `«${o}» ¿Cuál es el adverbio?`,
              adv,
              otras.slice(0, 3),
              'El adverbio dice cómo, cuándo o dónde pasa la acción.',
            )
          : mc(
              `«${o}» El adverbio «${adv}» dice…`,
              tipo,
              ['cómo', 'cuándo', 'dónde'],
              'Pregúntale al verbo: ¿cómo?, ¿cuándo?, ¿dónde?',
            )
      }),
    },
  ],
  'cyl-5-co-f0': [
    argumento(5),
    formal(5),
    {
      clave: 'mensaje5',
      nombre: '¿Qué quiere el mensaje?',
      gen: canastas(
        MENSAJES,
        ['Vender algo', 'Informar un hecho', 'Pedir que cuidemos algo', 'Invitar a un evento'],
        (m) => `${m} ¿Qué busca este mensaje de radio?`,
        'Piensa qué quiere que hagas quien lo dice: ¿comprar, saber, cuidar o ir?',
      ),
    },
    {
      clave: 'gesto5',
      nombre: '¿Qué dice el gesto?',
      gen: igual(() => {
        const [e, ok] = pick(GESTOS)
        return mc(
          `<span class="emoji-grande">${e}</span> ¿Qué quiere decir este gesto o señal?`,
          ok,
          mezclar(GESTOS.filter(([, x]) => x !== ok).map(([, x]) => x)).slice(0, 2),
          'El lenguaje no verbal habla sin palabras: con gestos, señales y dibujos.',
          { hablar: '¿Qué quiere decir este gesto o señal?' },
        )
      }),
    },
  ],
}

// ═════════════════════════════ 5.° MATEMÁTICA ══════════════════════════════
const esPrimo = (n) => {
  if (n < 2) return false
  for (let i = 2; i * i <= n; i++) if (n % i === 0) return false
  return true
}
/** Cuadrícula de 0 a m con un dibujo en cada punto (para leer coordenadas). */
function mapaCuadricula(m, pts) {
  const c = 300 / m,
    X = (v) => 30 + v * c,
    Y = (v) => 320 - v * c
  let s = ''
  for (let i = 0; i <= m; i++) {
    s += `<line x1="${X(i)}" y1="${Y(0)}" x2="${X(i)}" y2="${Y(m)}" stroke="#d9cfbb" stroke-width="1.5"/>`
    s += `<line x1="${X(0)}" y1="${Y(i)}" x2="${X(m)}" y2="${Y(i)}" stroke="#d9cfbb" stroke-width="1.5"/>`
    s += `<text x="${X(i)}" y="${Y(0) + 20}" text-anchor="middle" font-size="15" font-weight="800" fill="#1d5a3c">${i}</text>`
    if (i)
      s += `<text x="${X(0) - 12}" y="${Y(i) + 5}" text-anchor="middle" font-size="15" font-weight="800" fill="#1d5a3c">${i}</text>`
  }
  s += `<line x1="${X(0)}" y1="${Y(0)}" x2="${X(m)}" y2="${Y(0)}" stroke="#1d5a3c" stroke-width="3"/><line x1="${X(0)}" y1="${Y(0)}" x2="${X(0)}" y2="${Y(m)}" stroke="#1d5a3c" stroke-width="3"/>`
  for (const [e, [a, b]] of pts)
    s += `<circle cx="${X(a)}" cy="${Y(b)}" r="5" fill="#e0533d"/><text x="${X(a)}" y="${Y(b) - 8}" text-anchor="middle" font-size="24">${e}</text>`
  return `<svg class="recta" viewBox="0 0 350 350" role="img" aria-label="Mapa con cuadrícula">${s}</svg>`
}

const PUNTOS = [
  ['🏫', 'la escuela'],
  ['⛪', 'la iglesia'],
  ['🏥', 'la posta'],
  ['🛒', 'la feria'],
  ['⚽', 'la cancha'],
]

const CARTILLA_MAT_5 = {
  'mat-5-n-f0': [
    {
      clave: 'primo5',
      nombre: '¿Primo o compuesto?',
      gen: niveles((n) => () => {
        const x = rnd(2, n === 'N' ? 30 : n === 'P' ? 60 : 100)
        return mc(
          `¿El <b>${x}</b> es primo o compuesto?`,
          esPrimo(x) ? 'Primo' : 'Compuesto',
          ['Primo', 'Compuesto'],
          'Primo: sólo se divide entre 1 y él mismo. Con fichas, sólo forma una fila.',
        )
      }),
    },
    {
      clave: 'mcm5',
      nombre: '¿Cuándo se juntan las ferias?',
      gen: niveles((n) => () => {
        const a = rnd(2, n === 'N' ? 6 : 10)
        let b = rnd(2, n === 'N' ? 8 : 12)
        if (b === a) b = a + 1
        const ok = (a * b) / mcd(a, b)
        return mc(
          `Hay una feria cada <b>${a}</b> días y otra cada <b>${b}</b> días. Hoy cayeron juntas. ¿En cuántos días vuelven a caer juntas?`,
          ok,
          [a * b, a + b, Math.max(a, b), ok * 2],
          'Busca el primer número que esté en la tabla de los dos: el mínimo común múltiplo.',
        )
      }),
    },
    {
      clave: 'mcd5',
      nombre: 'Bolsas iguales',
      gen: niveles((n) => () => {
        const g = rnd(2, n === 'N' ? 6 : 12)
        let p = rnd(2, 5),
          q = rnd(2, 7)
        while (mcd(p, q) !== 1 || p === q) q = rnd(2, 7)
        return mc(
          `Con <b>${g * p}</b> mangos y <b>${g * q}</b> naranjas armas bolsas iguales, sin que sobre nada. ¿Cuántas bolsas, como máximo?`,
          g,
          [g * p, g * q, g + 1, p + q].filter((x) => x !== g),
          'Busca el número más grande que divide a los dos: el máximo común divisor.',
        )
      }),
    },
    receta(5),
    {
      clave: 'cuanto-cuesta5',
      nombre: '¿Cuánto cuesta?',
      gen: niveles((n) => () => {
        const a = rnd(2, 5)
        const u = rnd(2, n === 'N' ? 6 : 12)
        const b = rnd(2, n === 'L' ? 15 : 9)
        const ok = u * b
        return mc(
          `Si <b>${a}</b> kilos de papa cuestan <b>Bs ${a * u}</b>, ¿cuánto cuestan <b>${b}</b> kilos?`,
          `Bs ${ok}`,
          [ok + u, a * u + b, ok + 1, b * a].filter((x) => x !== ok).map((x) => `Bs ${x}`),
          `Primero busca cuánto cuesta 1 kilo: Bs ${a * u} ÷ ${a}.`,
        )
      }),
    },
  ],
  'mat-5-n-f1': [
    {
      clave: 'por-fraccion5',
      nombre: 'Fracciones por fracciones',
      gen: prestado(deBase('mat-4-n-f1'), DIFICIL),
    },
    {
      clave: 'vasos5',
      nombre: '¿Cuántos vasos salen?',
      gen: niveles((n) => () => {
        const litros = rnd(1, n === 'N' ? 3 : 8)
        const [k, nom] = pick([
          [2, 'medio litro'],
          [4, 'un cuarto de litro'],
          [5, 'un quinto de litro'],
        ])
        const ok = litros * k
        return mc(
          `Con <b>${litros}</b> ${litros === 1 ? 'litro' : 'litros'} de mocochinchi, ¿cuántos vasos de <b>${nom}</b> llenas?`,
          ok,
          [litros + k, ok + k, Math.max(1, ok - 1)],
          `En cada litro caben ${k} vasos de ${nom}.`,
        )
      }),
    },
  ],
  'mat-5-g-f0': [
    {
      clave: 'tesoro5',
      nombre: 'El tesoro del mapa',
      gen: niveles((n) => () => {
        const m = n === 'N' ? 5 : 9
        const x = rnd(1, m),
          y = rnd(1, m)
        if (Math.random() < 0.5)
          return mc(
            `🏴‍☠️ El tesoro está <b>${x}</b> ${x === 1 ? 'paso' : 'pasos'} a la derecha y <b>${y}</b> ${y === 1 ? 'paso' : 'pasos'} hacia arriba del origen (0, 0). ¿En qué punto está?`,
            `(${x}, ${y})`,
            [`(${y}, ${x})`, `(${x}, ${y + 1})`, `(${x + 1}, ${y})`],
            'Primero va el número de la derecha (x) y después el de arriba (y).',
          )
        // Los lugares van dibujados en la cuadrícula y la pregunta sólo nombra el lugar
        // (dueño, 21-12-2026: antes el enunciado ya decía las coordenadas de la cancha).
        const lugares = mezclar(PUNTOS).slice(0, 3)
        const usados = new Set([`${x},${y}`])
        const pts = lugares.map((l, i) => {
          if (i === 0) return [l, [x, y]]
          let q
          do q = [rnd(1, m), rnd(1, m)]
          while (usados.has(`${q}`))
          usados.add(`${q}`)
          return [l, q]
        })
        const [[[e, nom]]] = pts
        const malas = [`(${y}, ${x})`, `(${x + 1}, ${y})`, `(${x}, ${y + 1})`].filter(
          (t) => t !== `(${x}, ${y})`,
        )
        return mc(
          `En el mapa de la comunidad, ¿en qué punto está ${e} ${nom}?`,
          `(${x}, ${y})`,
          malas,
          `Desde el ${e}: baja hasta los números de abajo (x) y después mira a la izquierda (y).`,
          {
            visual: mapaCuadricula(
              m,
              pts.map(([[e2], q]) => [e2, q]),
            ),
          },
        )
      }),
    },
    {
      clave: 'batalla5',
      nombre: 'Batalla de coordenadas',
      gen: niveles((n) => () => {
        const y = rnd(1, 6),
          x0 = rnd(1, 4),
          largo = n === 'N' ? 2 : 3
        const barco = Array.from({ length: largo }, (_, i) => [x0 + i, y])
        const tiro = Math.random() < 0.5 ? pick(barco) : [rnd(1, 7), rnd(1, 7)]
        const dio = barco.some(([a, b]) => a === tiro[0] && b === tiro[1])
        return mc(
          `🚢 El barco del otro jugador ocupa ${barco.map(([a, b]) => `(${a}, ${b})`).join(', ')}. Disparas a <b>(${tiro[0]}, ${tiro[1]})</b>. ¿Le diste?`,
          dio ? '¡Sí, le diste!' : 'No, fue al agua',
          ['¡Sí, le diste!', 'No, fue al agua'],
          'Compara los dos números del disparo con cada punto del barco.',
        )
      }),
    },
  ],
  'mat-5-g-f1': [
    {
      clave: 'litros5',
      nombre: '¿Cuántos litros caben?',
      gen: niveles((n) => () => {
        if (n === 'L' && Math.random() < 0.5) {
          const m = rnd(1, 9)
          return mc(
            `Un tanque de <b>${m} m³</b>. ¿Cuántos litros caben?`,
            miles(m * 1000),
            [m * 100, m * 10, m * 10000].map(miles),
            '1 m³ son 1.000 litros.',
          )
        }
        const a = rnd(1, n === 'N' ? 4 : 10),
          b = rnd(1, 5),
          c = rnd(1, 5)
        return mc(
          `Un cubo de 1 dm de lado es 1 litro. Un tanque mide <b>${a} × ${b} × ${c} dm</b>. ¿Cuántos litros caben?`,
          a * b * c,
          [a + b + c, a * b, a * b * c + a].filter((x) => x !== a * b * c),
          'Multiplica largo × ancho × alto.',
        )
      }),
    },
    {
      clave: 'feria5',
      nombre: 'Medidas de la feria',
      gen: niveles((n) => () => {
        const forma = pick(['arroba', 'quintal', 'docena'])
        const k = rnd(1, n === 'N' ? 3 : 8)
        if (forma === 'arroba')
          return mc(
            `Una arroba son 25 libras. ¿Cuántas libras son <b>${k} ${k === 1 ? 'arroba' : 'arrobas'}</b>?`,
            25 * k,
            [25 + k, 20 * k, 25 * k + 5],
            'Multiplica por 25.',
          )
        if (forma === 'quintal')
          return mc(
            `Un quintal son 4 arrobas. ¿Cuántas arrobas son <b>${k} ${k === 1 ? 'quintal' : 'quintales'}</b>?`,
            4 * k,
            [4 + k, 5 * k, 4 * k + 1],
            'Multiplica por 4.',
          )
        return mc(
          `Una docena son 12. ¿Cuántos huevos son <b>${k} ${k === 1 ? 'docena' : 'docenas'}</b>?`,
          12 * k,
          [10 * k, 12 + k, 12 * k + 2],
          'Multiplica por 12.',
        )
      }),
    },
  ],
  'mat-5-e-f0': [
    {
      clave: 'potencias10-5',
      nombre: 'Potencias de 10',
      gen: niveles((n) => () => {
        const e = rnd(1, n === 'N' ? 3 : 6)
        const v = 10 ** e
        return Math.random() < 0.5
          ? mc(
              `¿Cuánto es <b>10<sup>${e}</sup></b>?`,
              miles(v),
              [10 * e, v * 10, v / 10].filter((x) => x >= 1).map(miles),
              `10 elevado a ${e} es un 1 con ${e} ceros.`,
              { hablar: `¿Cuánto es 10 elevado a ${e}?` },
            )
          : mc(
              `<b>${miles(v)}</b> es 10 elevado a…`,
              e,
              [e + 1, e - 1, v / 10].filter((x) => x >= 0),
              'Cuenta los ceros.',
            )
      }),
    },
    {
      clave: 'cuadrados5',
      nombre: 'Cuadrados y cubos',
      gen: niveles((n) => () => {
        const cubo = n !== 'N' && Math.random() < 0.5
        const b = rnd(2, cubo ? 5 : n === 'N' ? 10 : 12)
        const ok = cubo ? b ** 3 : b ** 2
        return mc(
          `¿Cuánto es <b>${b}<sup>${cubo ? 3 : 2}</sup></b>?`,
          ok,
          [b * (cubo ? 3 : 2), ok + b, cubo ? b ** 2 : b ** 3],
          cubo
            ? `Arma un cubo de ${b} × ${b} × ${b} fichas.`
            : `Arma un cuadrado de ${b} × ${b} fichas.`,
          { hablar: `¿Cuánto es ${b} ${cubo ? 'al cubo' : 'al cuadrado'}?` },
        )
      }),
    },
  ],
}

// ═════════════════════════════ 6.° LENGUAJE ════════════════════════════════
const DOBLE_ACENTO = [
  ['video', 'vídeo', ['vidéo', 'videó']],
  ['chofer', 'chófer', ['chofér', 'chófér']],
  ['período', 'periodo', ['perído', 'períodó']],
  ['fútbol', 'futbol', ['futból', 'fútból']],
  ['olimpiada', 'olimpíada', ['olímpiada', 'olimpiadá']],
  ['cardiaco', 'cardíaco', ['cárdiaco', 'cardiacó']],
  ['cóctel', 'coctel', ['cocteló', 'cóctél']],
  ['reuma', 'reúma', ['réuma', 'reumá']],
]
const CSZ = [
  ['_ielo', 'c'],
  ['_apo', 's'],
  ['_orro', 'z'],
  ['_erro', 'c'],
  ['lápi_', 'z'],
  ['cabe_a', 'z'],
  ['ca_a', 's'],
  ['co_ina', 'c'],
  ['_apato', 'z'],
  ['_opa', 's'],
  ['_ebolla', 'c'],
  ['a_úcar', 'z'],
]
const LL_Y = [
  ['_ama (el animal)', 'll'],
  ['_uca', 'y'],
  ['_uvia', 'll'],
  ['_areta', 'y'],
  ['_ave', 'll'],
  ['a_er', 'y'],
  ['po_o', 'll'],
  ['_ogur', 'y'],
  ['ca_e', 'll'],
  ['pla_a', 'y'],
  ['si_a', 'll'],
  ['ra_o', 'y'],
  ['gali_a', 'll'],
]
const DIARIO = [
  [
    'Sara se perdió en el mercado y una vendedora la ayudó a encontrar a su mamá.',
    '«Hoy me perdí en el mercado. Tuve mucho miedo, pero doña Juana me ayudó.»',
    ['«Sara se perdió en el mercado.»', '«Compré pan y leche.»'],
  ],
  [
    'Mateo ganó la feria de ciencias con su filtro de agua.',
    '«¡Hoy gané la feria de ciencias! Mi filtro de agua funcionó.»',
    ['«Mateo ganó la feria.»', '«Mañana tengo examen de inglés.»'],
  ],
  [
    'Wara se despidió de su abuela, que se fue a vivir al campo.',
    '«Hoy se fue mi abuela al campo. Ya la extraño.»',
    ['«La abuela de Wara se fue al campo.»', '«Hoy jugamos fútbol.»'],
  ],
  [
    'Inti se peleó con su mejor amigo y después le pidió perdón.',
    '«Hoy me peleé con Luis, pero le pedí perdón y volvimos a reír.»',
    ['«Inti y Luis se pelearon.»', '«Hoy llovió mucho.»'],
  ],
  [
    'Rosa vio el Salar de Uyuni por primera vez.',
    '«¡Hoy vi el salar! Parecía que caminaba sobre el cielo.»',
    ['«Rosa fue al salar.»', '«Me compré zapatos.»'],
  ],
  [
    'Juan cuidó a su hermanito toda la tarde mientras su mamá trabajaba.',
    '«Hoy cuidé a mi hermanito. Me cansé, pero me sentí grande.»',
    ['«Juan cuidó a su hermano.»', '«Vi una película.»'],
  ],
]
const HECHO_OPINION = [
  ['El Illimani mide más de 6.000 metros.', 'Hecho'],
  ['El Illimani es la montaña más linda del mundo.', 'Opinión'],
  ['Bolivia tiene nueve departamentos.', 'Hecho'],
  ['La salteña es la mejor comida de Bolivia.', 'Opinión'],
  ['El agua hierve a menos temperatura en El Alto que en Santa Cruz.', 'Hecho'],
  ['Creo que el invierno es aburrido.', 'Opinión'],
  ['La castaña crece en la Amazonía.', 'Hecho'],
  ['Las matemáticas son la materia más difícil.', 'Opinión'],
  ['El 6 de agosto se celebra la independencia de Bolivia.', 'Hecho'],
  ['El fútbol es más divertido que el básquet.', 'Opinión'],
  ['El cóndor es el ave del escudo de Bolivia.', 'Hecho'],
  ['Me parece que el recreo es muy corto.', 'Opinión'],
]
const ONOMATOPEYAS = [
  ['¡Cataplum!', 'El trueno'],
  ['¡Croac, croac!', 'La rana'],
  ['¡Muuu!', 'La vaca'],
  ['¡Tic, tac!', 'El reloj'],
  ['¡Plic, plic!', 'Las gotas de lluvia'],
  ['¡Guau!', 'El perro'],
  ['¡Kikirikí!', 'El gallo'],
  ['¡Achís!', 'Un estornudo'],
  ['¡Ring, ring!', 'El teléfono'],
  ['¡Miau!', 'El gato'],
  ['¡Ay!', 'Alguien que se lastimó'],
  ['¡Bravo!', 'Alguien que felicita'],
]
const PUBLICO = [
  ['Una foto de tu dibujo del cóndor', 'Sí, es seguro'],
  ['La dirección de tu casa', 'No lo publico'],
  ['Tu contraseña', 'No lo publico'],
  ['Una foto con tu uniforme y el nombre de tu colegio', 'No lo publico'],
  ['Un mensaje felicitando a tu equipo', 'Sí, es seguro'],
  ['El número de celular de tu mamá', 'No lo publico'],
  ['Tu receta favorita de api', 'Sí, es seguro'],
  ['Una foto de tu amigo sin pedirle permiso', 'No lo publico'],
  ['Que esta tarde estarás solo en casa', 'No lo publico'],
  ['Un poema que escribiste', 'Sí, es seguro'],
]

const CARTILLA_CYL_6 = {
  'cyl-6-go-f0': [
    {
      clave: 'doble-acento6',
      nombre: 'Doble acento',
      gen: deBanco(
        DOBLE_ACENTO,
        'Algunas palabras se pueden decir y escribir de dos formas, y las dos son correctas.',
        (w) => `<b>${w}</b> está bien escrita. ¿Cuál es la otra forma también correcta?`,
      ),
    },
    {
      clave: 'csz6',
      nombre: '¿C, S o Z?',
      gen: conLetra(
        CSZ,
        ['c', 's', 'z'],
        'Ce y ci van con c; za, zo y zu, con z. Las palabras en ‑z hacen el plural en ‑ces.',
      ),
    },
    {
      clave: 'll-y6',
      nombre: '¿LL o Y?',
      gen: conLetra(
        LL_Y,
        ['ll', 'y'],
        'Si dudas, piensa en la familia de la palabra o búscala en el diccionario.',
      ),
    },
    {
      clave: 'onomatopeya6',
      nombre: '¡Zas! ¡Pum!',
      gen: igual(() => {
        const [s, ok] = pick(ONOMATOPEYAS)
        return mc(
          `<b>${s}</b> ¿Quién o qué hace este sonido?`,
          ok,
          mezclar(ONOMATOPEYAS.filter(([, x]) => x !== ok).map(([, x]) => x)).slice(0, 2),
          'Las onomatopeyas imitan sonidos; las interjecciones (¡ay!, ¡bravo!) dicen lo que sentimos.',
        )
      }),
    },
    modos(6),
  ],
  'cyl-6-co-f0': [
    formal(6),
    argumento(6),
    {
      clave: 'hecho-opinion6',
      nombre: '¿Hecho u opinión?',
      gen: canastas(
        HECHO_OPINION,
        ['Hecho', 'Opinión'],
        (f) => `«${f}» ¿Es un hecho o una opinión?`,
        'Un hecho se puede comprobar. Una opinión es lo que alguien piensa o siente.',
      ),
    },
  ],
  'cyl-6-cl-f0': [
    {
      clave: 'diario6',
      nombre: 'El diario del personaje',
      gen: igual(() => {
        const [t, ok, malas] = pick(DIARIO)
        return mc(
          `${t} ¿Qué escribiría en su diario esa noche?`,
          ok,
          malas,
          'El diario se escribe en primera persona («yo») y cuenta lo que se sintió.',
          { largas: true },
        )
      }),
    },
    quienDijo(6),
    {
      clave: 'publico6',
      nombre: '¿Lo publico o no?',
      gen: canastas(
        PUBLICO,
        ['Sí, es seguro', 'No lo publico'],
        (c) => `<b>${c}</b>. ¿Lo publicas en redes?`,
        'Nunca publiques dónde vives, tus claves, ni fotos de otros sin permiso.',
      ),
    },
    resumen(6),
  ],
}

// ═════════════════════════════ 6.° MATEMÁTICA ══════════════════════════════
const neg = (x) => (x < 0 ? `(−${-x})` : String(x))
const num = (x) => (x < 0 ? `−${-x}` : String(x))

const CARTILLA_MAT_6 = {
  'mat-6-g-f0': [
    {
      clave: 'agudo6',
      nombre: 'Agudo, recto u obtuso',
      gen: prestado(deVariante('mat-5-g-f0', 'angulo5'), DIFICIL),
    },
    {
      clave: 'reloj-angulo6',
      nombre: 'Ángulos del reloj',
      gen: prestado(deCartilla13('mat-3-g-f0', 'angulos')),
    },
    {
      clave: 'transportador6',
      nombre: 'El transportador',
      gen: niveles((n) => () => {
        const forma = n === 'N' ? 'clase' : pick(['clase', 'falta', 'clase'])
        if (forma === 'falta') {
          const d = rnd(1, 17) * 5
          return mc(
            `A un ángulo recto (90°) le quitas <b>${d}°</b>. ¿Cuánto queda?`,
            `${90 - d}°`,
            [`${d}°`, `${90 - d + 10}°`, `${180 - d}°`],
            'Un ángulo recto mide 90°.',
          )
        }
        const d = rnd(1, 35) * 5
        const ok = d < 90 ? 'Agudo' : d === 90 ? 'Recto' : 'Obtuso'
        return mc(
          `📐 El transportador marca <b>${d}°</b>. ¿Qué ángulo es?`,
          ok,
          ['Agudo', 'Recto', 'Obtuso'],
          'Menos de 90°: agudo. 90°: recto. Más de 90° y menos de 180°: obtuso.',
        )
      }),
    },
    {
      clave: 'figuras6',
      nombre: 'Detective de figuras',
      gen: prestado(deBase('mat-4-g-f0'), DIFICIL),
    },
    {
      clave: 'triang6',
      nombre: 'Clasifica triángulos',
      gen: prestado(deVariante('mat-4-g-f0', 'triang4'), DIFICIL),
    },
    {
      clave: 'suman180',
      nombre: 'Siempre suman 180',
      gen: niveles((n) => () => {
        const paso = n === 'N' ? 10 : n === 'P' ? 5 : 1
        const a = rnd(3, 9) * 10 + (n === 'N' ? 0 : rnd(0, 9 / paso) * paso)
        const b = rnd(2, Math.floor((150 - a) / 10)) * 10
        const c = 180 - a - b
        return mc(
          `🔺 Un triángulo tiene ángulos de <b>${a}°</b> y <b>${b}°</b>. ¿Cuánto mide el tercero?`,
          `${c}°`,
          [`${c + 10}°`, `${a + b}°`, `${Math.abs(c - 10)}°`],
          'Los tres ángulos de un triángulo siempre suman 180°.',
        )
      }),
    },
    {
      clave: 'cubos6',
      nombre: '¿Cuántos cubos caben?',
      gen: niveles((n) => () => {
        const a = rnd(2, n === 'N' ? 4 : 9),
          b = rnd(2, n === 'N' ? 4 : 8),
          c = rnd(1, n === 'N' ? 3 : 6)
        const ok = a * b * c
        return mc(
          `📦 Una caja de castaña mide <b>${a} × ${b} × ${c}</b> cubitos. ¿Cuántos cubitos caben? (su volumen)`,
          ok,
          [a + b + c, a * b, 2 * (a * b + b * c + a * c)].filter((x) => x !== ok),
          'Volumen = largo × ancho × alto.',
        )
      }),
    },
  ],
  'mat-6-n-f1': [
    // Aquí sí van negativos: «operaciones con números enteros» es el
    // aprendizaje de 6.° (la excepción de restas.test.js).
    {
      clave: 'signos6',
      nombre: 'La ley de los signos',
      gen: niveles((n) => () => {
        // Siempre con al menos un negativo: «2 × 2» no ejercita la ley de los signos.
        const sa = pick([1, -1]),
          sb = sa > 0 ? -1 : pick([1, -1])
        const [a, b] = mezclar([rnd(2, n === 'N' ? 6 : 12) * sa, rnd(2, n === 'N' ? 6 : 12) * sb])
        const dividir = n === 'L' && Math.random() < 0.5
        const ok = dividir ? a : a * b
        const q = dividir ? `${neg(a * b)} ÷ ${neg(b)}` : `${neg(a)} × ${neg(b)}`
        return mc(
          `¿Cuánto es <b>${q}</b>?`,
          num(ok),
          [num(-ok), num(ok + (ok > 0 ? 1 : -1)), num(dividir ? -b : a + b)],
          'Signos iguales dan más (+). Signos distintos dan menos (−).',
          {
            hablar: `¿Cuánto es ${sinHtml(q)}?`,
          },
        )
      }),
    },
    {
      clave: 'primero6',
      nombre: '¿Qué va primero?',
      gen: niveles((n) => () => {
        const a = rnd(2, 15) * pick([1, -1]),
          b = rnd(2, 6),
          c = rnd(2, n === 'N' ? 5 : 9) * (n === 'N' ? 1 : pick([1, -1]))
        const ok = a + b * c
        return mc(
          `¿Cuánto es <b>${num(a)} + ${b} × ${neg(c)}</b>?`,
          num(ok),
          [num((a + b) * c), num(ok + 2), num(-ok)],
          'Primero la multiplicación, después la suma.',
        )
      }),
    },
  ],
  'mat-6-n-f0': [
    receta(6),
    {
      clave: 'manos6',
      nombre: 'Más manos, menos días',
      gen: niveles((n) => () => {
        const p = rnd(2, 4),
          k = rnd(2, n === 'N' ? 2 : 3)
        const q = p * k
        const d = k * rnd(2, n === 'L' ? 6 : 4)
        const ok = (p * d) / q
        return mc(
          `Si <b>${p}</b> personas cosechan la papa en <b>${d}</b> días, ¿en cuántos días la cosechan <b>${q}</b> personas?`,
          ok,
          [d * k, d + k, d].filter((x) => x !== ok),
          'Es inversa: más personas, menos días. Personas × días se mantiene igual.',
        )
      }),
    },
  ],
  'mat-6-e-f0': [
    {
      clave: 'cuadrados6',
      nombre: 'Cuadrados perfectos',
      gen: niveles((n) => () => {
        const r = rnd(2, n === 'N' ? 9 : 15)
        if (Math.random() < 0.5)
          return mc(
            `¿Cuánto es <b>√${r * r}</b>?`,
            r,
            [r + 1, r - 1, r * 2].filter((x) => x > 0),
            `Busca qué número por sí mismo da ${r * r}.`,
            { hablar: `¿Cuál es la raíz cuadrada de ${r * r}?` },
          )
        const malas = [r * r + 1, r * r - 2, r * (r + 1)]
        return mc(
          '¿Cuál es un cuadrado perfecto (se arma un cuadrado con esas fichas)?',
          r * r,
          malas,
          'Un cuadrado perfecto es un número por sí mismo: 4, 9, 16, 25…',
        )
      }),
    },
    {
      clave: 'chacra6',
      nombre: 'El lado de la chacra',
      gen: niveles((n) => () => {
        const s = rnd(n === 'N' ? 3 : 8, n === 'N' ? 10 : 25)
        return mc(
          `🌾 Una chacra cuadrada tiene <b>${s * s} m²</b>. ¿Cuánto mide cada lado?`,
          `${s} m`,
          [`${s * 2} m`, `${s * 4} m`, `${s + 1} m`],
          `Busca el número que por sí mismo da ${s * s}: la raíz cuadrada.`,
        )
      }),
    },
  ],
}

/** Junta varios mapas aprendizaje → lista de juegos. */
function juntar(...mapas) {
  const r = {}
  for (const m of mapas) for (const [id, l] of Object.entries(m)) r[id] = [...(r[id] ?? []), ...l]
  return r
}

export const VARIANTES_CARTILLA_456 = juntar(
  CARTILLA_CYL_4,
  CARTILLA_MAT_4,
  CARTILLA_CYL_5,
  CARTILLA_MAT_5,
  CARTILLA_CYL_6,
  CARTILLA_MAT_6,
)
