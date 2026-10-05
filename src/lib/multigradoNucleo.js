/**
 * EL NÚCLEO COMÚN del PDC multigrado: sugerirlo y revisarlo. Funciones puras.
 *
 * POR QUÉ HACE FALTA. El núcleo es la decisión que convierte tres planes
 * monogrado en un plan multigrado, y es la que más cuesta: de cuatro PDC
 * multigrado reales revisados, TRES tenían un núcleo que no cumple —uno era un
 * tema de materia y dos eran valores abstractos—. Pedirle al maestro que lo
 * invente delante de un campo vacío es pedirle justo lo difícil.
 *
 * DE DÓNDE SE SACA. La app ya sabe qué contenidos tienen sus años en ese
 * trimestre, así que puede leerlos y ver qué asunto se repite entre años: si 1°
 * ve los seres vivos, 2° las plantas y 3° los pisos ecológicos, el núcleo está
 * ahí. Eso es lo que hace `sugerirNucleos`, y por eso cada sugerencia dice EN
 * QUÉ AÑOS Y ÁREAS se apoya: una propuesta que no explica de dónde sale es tan
 * ciega como el campo vacío.
 *
 * QUÉ SE REVISA. `evaluarNucleo` avisa —sin bloquear nunca— cuando lo escrito
 * parece un tema de materia, un valor abstracto o le faltan las acciones. Son
 * los errores frecuentes de la bibliografía de multigrado
 * (`docs/referencias/plan-clase-multigrado-2026.md`, «Errores que deben
 * evitarse») y los que se vieron en los PDC reales.
 */

const normalizar = (t) =>
  String(t ?? '')
    .toLowerCase()
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')

/**
 * Los ganchos: asuntos de la vida de la comunidad que sirven de núcleo, con las
 * palabras del catálogo que los delatan y su redacción ya hecha.
 *
 * La redacción sigue la fórmula que hace posible diferenciar por año: una cosa
 * CONCRETA del contexto y tres acciones de distinta exigencia —reconocer, medir,
 * proponer—, que es la escalera de `DEMANDA_POR_ANIO`.
 */
const GANCHOS = [
  {
    clave: 'agua',
    patron: /\bagua|rio\b|rios\b|lluvia|riego|vertiente|pozo|hidr/,
    nucleo: 'El agua que usamos: conocerla, medirla y cuidarla',
    producto: 'Un mural con nuestros compromisos para cuidar el agua',
  },
  {
    clave: 'plantas',
    patron: /planta|semilla|siembra|cultivo|huerto|hoja|raiz|flor|arbol|forestal|quinua|papa\b|maiz/,
    nucleo: 'El huerto de la escuela: lo sembramos, lo medimos y lo cuidamos entre todos',
    producto: 'El huerto sembrado, con su cartel de cuidados',
  },
  {
    clave: 'animales',
    patron: /animal|ganado|oveja|llama|vaca|gallina|cuy|pez|insecto|fauna|cria/,
    nucleo: 'Los animales de la comunidad: los conocemos, los cuidamos y explicamos para qué sirven',
    producto: 'Un álbum del aula con los animales de la comunidad',
  },
  {
    clave: 'alimentacion',
    patron: /aliment|nutric|comida|desayuno|dieta|salud|higiene|cuerpo|enfermedad/,
    nucleo: 'Lo que comemos cada día: lo reconocemos, lo comparamos y proponemos mejorarlo',
    producto: 'Un menú saludable de la semana, hecho por el curso',
  },
  {
    clave: 'residuos',
    patron: /basura|residuo|reciclaj|contamina|limpieza|desecho/,
    nucleo: 'La basura de nuestra escuela: de dónde viene, cuánta es y a dónde va',
    producto: 'Los basureros separadores del aula, con su letrero',
  },
  {
    clave: 'familia',
    patron: /familia|comunidad|barrio|vecino|autoridad|oficio|trabajo|convivencia|norma/,
    nucleo: 'La vida de nuestra comunidad: quiénes la hacen, cómo se organiza y cómo la cuidamos',
    producto: 'Un mapa parlante de la comunidad',
  },
  {
    clave: 'fiesta',
    patron: /fiesta|costumbre|tradicion|danza|musica|ritual|calendario|ancestral|saber propio|abuelo/,
    nucleo: 'La fiesta de nuestra comunidad: su historia, sus números y sus colores',
    producto: 'Un periódico mural de la fiesta',
  },
  {
    clave: 'mercado',
    patron: /mercado|feria|comercio|dinero|moneda|compra|venta|precio|intercambio/,
    nucleo: 'La feria de la comunidad: qué se vende, a cuánto y para quién',
    producto: 'La feria del aula, con sus precios y sus cuentas',
  },
  {
    clave: 'territorio',
    patron: /territorio|paisaje|piso ecologic|region|mapa|espacio geografic|altiplano|valle|llano|departamento/,
    nucleo: 'El lugar donde vivimos: lo recorremos, lo dibujamos y explicamos cómo cuidarlo',
    producto: 'La maqueta o el croquis de nuestro lugar',
  },
  {
    clave: 'tecnologia',
    patron: /herramienta|artefacto|tecnolog|maquina|construcc|artesan|origami|tejido/,
    nucleo: 'Las herramientas de nuestra casa: para qué sirven, cómo se usan y cómo se cuidan',
    producto: 'La exposición de herramientas con sus tarjetas de uso seguro',
  },
  {
    clave: 'lengua',
    patron: /lengua originaria|aymara|quechua|guarani|bilingue|idioma originario/,
    nucleo: 'Nuestra lengua originaria en la escuela: la hablamos, la escribimos y la enseñamos',
    producto: 'Los carteles del aula en las dos lenguas',
  },
  {
    clave: 'escuela',
    patron: /escuela|aula|recreo|companero|juego|deporte|respeto|acuerdo/,
    nucleo: 'El recreo que queremos: acuerdos para jugar y cuidarnos entre grandes y pequeños',
    producto: 'El cartel de acuerdos del recreo, firmado por el curso',
  },
]

// Palabras que aparecen en casi cualquier título y no distinguen nada.
const VACIAS = new Set([
  'de', 'del', 'la', 'las', 'el', 'los', 'un', 'una', 'unos', 'unas', 'y', 'e', 'o', 'u',
  'en', 'con', 'para', 'por', 'al', 'a', 'su', 'sus', 'que', 'se', 'lo', 'como', 'sobre',
  'nuestro', 'nuestra', 'nuestros', 'nuestras', 'mi', 'mis', 'tipos', 'clases', 'partes',
])

/** Los títulos de los temas de un año, en todas las áreas. */
function titulosPorAnio(areas = []) {
  const porAnio = {}
  for (const a of areas) {
    for (const [anio, temas] of Object.entries(a?.temasPorAnio ?? {})) {
      porAnio[anio] ??= []
      for (const t of temas ?? []) {
        if (t?.titulo) porAnio[anio].push({ titulo: t.titulo, area: a.area })
      }
    }
  }
  return porAnio
}

/**
 * Hasta tres núcleos sacados de los contenidos que el maestro YA tiene, con la
 * razón por la que se proponen. Vacío si el plan aún no tiene temas: entonces la
 * ventana enseña los ejemplos generales, que es lo que había.
 * → [{ nucleo, porque, anios, areas }]
 */
export function sugerirNucleos(areas = [], anios = []) {
  const porAnio = titulosPorAnio(areas)
  const conTemas = Object.keys(porAnio).filter((a) => porAnio[a].length > 0)
  if (conTemas.length === 0) return []

  const encontrados = new Map()
  for (const [anio, temas] of Object.entries(porAnio)) {
    for (const { titulo, area } of temas) {
      const texto = normalizar(titulo)
      for (const g of GANCHOS) {
        if (!g.patron.test(texto)) continue
        const acc = encontrados.get(g.clave) ?? { gancho: g, anios: new Set(), areas: new Set() }
        acc.anios.add(anio)
        if (area) acc.areas.add(area)
        encontrados.set(g.clave, acc)
      }
    }
  }

  // Un núcleo vale por cuántos AÑOS abarca —es lo que lo hace común— y luego
  // por cuántas áreas, que es lo que permite colgar tarea de todas.
  const porAlcance = [...encontrados.values()].sort(
    (a, b) => b.anios.size - a.anios.size || b.areas.size - a.areas.size,
  )
  const minimo = Math.min(2, conTemas.length)
  const fuertes = porAlcance.filter((x) => x.anios.size >= minimo)
  // Si los que abarcan varios años no llegan a tres, se completan con los de un
  // solo año: el «porque» dice en cuáles, y el maestro juzga.
  const orden = [...fuertes, ...porAlcance.filter((x) => !fuertes.includes(x))]

  return orden.slice(0, 3).map((x) => {
    const listaAnios = ordenar([...x.anios], anios)
    const listaAreas = [...x.areas]
    return {
      nucleo: x.gancho.nucleo,
      // El producto común es lo que amarra la diferenciación: cada año aporta
      // algo distinto AL MISMO resultado, y por eso el plan no se parte en tres
      // (§7 de docs/referencias/pdc-multigrado-2026.md).
      producto: x.gancho.producto ?? '',
      anios: listaAnios,
      areas: listaAreas,
      porque:
        `aparece en ${listaAnios.join(', ')}` +
        (listaAreas.length ? ` · ${listaAreas.slice(0, 3).join(', ')}` : ''),
    }
  })
}

/** Los años en el orden en que el maestro los eligió, no alfabético. */
const ordenar = (lista, referencia = []) =>
  referencia.length ? referencia.filter((a) => lista.includes(a)) : [...lista].sort()

// Vocabulario de MATERIA: si el núcleo es esto, es un contenido, no una
// experiencia de la que puedan colgar todas las áreas.
const DE_MATERIA =
  /multiplicacion|division|sustraccion|adicion|fraccion|decimal|potenciacion|geometr|sustantivo|adjetivo|verbo\b|silaba|abecedario|ortograf|gramatic|conjugacion|numeros? natural|valor posicional|recta numerica|tabla de multiplicar|sinonimo|antonimo|oracion\b/

// Valores sueltos: no se pueden ver, medir ni visitar, así que no sostienen la
// diferenciación por año.
const VALOR_SUELTO =
  /^(la|el|los|las)?\s*(responsabilidad|solidaridad|respeto|honestidad|puntualidad|amistad|paz|tolerancia|amor|union|companerismo|justicia|libertad|equidad|valores)\s*$/

// Un núcleo lleva acciones: son las que se reparten por año.
const CON_ACCIONES = /\b\w+(ar|er|ir|arla|erla|irla|arlo|amos|emos|imos)\b|:\s*\w+/

/**
 * Revisa el núcleo escrito. Siempre son AVISOS: la app no puede decidir por el
 * maestro que su comunidad no vive eso, sólo advertirle de los errores que se
 * repiten en los PDC reales.
 * → [{ tipo:'aviso', mensaje, campo:'mg-nucleo' }]
 */
export function evaluarNucleo(nucleo = '', temas = []) {
  const texto = String(nucleo).trim()
  if (!texto) return []
  const plano = normalizar(texto)
  const palabras = plano.split(/\s+/).filter((p) => p.length > 2 && !VACIAS.has(p))
  const avisos = []
  const aviso = (mensaje) => avisos.push({ tipo: 'aviso', mensaje, campo: 'mg-nucleo' })
  // Copiado de un tema del plan (05-10-2026): es el error que más se vio en los
  // PDC reales, y la lista de palabras de materia no lo atrapa siempre.
  const sinSignos = (t) => normalizar(t).replace(/[^a-z0-9ñ ]+/g, ' ').replace(/\s+/g, ' ').trim()
  const temaIgual = temas.find((t) => {
    const x = sinSignos(t)
    return x.length > 3 && x === sinSignos(texto)
  })

  if (temaIgual) {
    aviso(
      `«${texto}» es uno de los temas del plan («${temaIgual}»). El núcleo es la experiencia de la comunidad de la que cuelgan TODOS los temas, no uno de ellos.`,
    )
  } else if (DE_MATERIA.test(plano)) {
    aviso(
      `«${texto}» parece un tema de materia. El núcleo es la experiencia de la que cuelgan TODAS las áreas: de un tema de una sola materia salen otra vez planes monogrado.`,
    )
  } else if (VALOR_SUELTO.test(plano)) {
    aviso(
      `«${texto}» es un valor, y un valor no se puede visitar ni medir. Ánclalo a algo concreto de la comunidad donde ese valor se vea.`,
    )
  }

  if (palabras.length < 3) {
    aviso(
      'El núcleo queda muy corto. Nómbralo con algo concreto del contexto y dos o tres acciones: «El agua que usamos: conocerla, medirla y cuidarla».',
    )
  } else if (!CON_ACCIONES.test(plano)) {
    aviso(
      'Añade dos o tres acciones al núcleo (conocer, medir, proponer…): son las que después se reparten por año, cada una con su nivel de exigencia.',
    )
  }

  return avisos
}
