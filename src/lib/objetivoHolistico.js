/**
 * Validación de redacción del OBJETIVO HOLÍSTICO según el marco SEP/MESCP.
 *
 * Reglas oficiales (documentos y talleres del Sistema Educativo Plurinacional):
 *  - Primera persona del plural ("nosotros"): Fortalecemos, Formamos, Desarrollamos…
 *  - Tiempo presente y modo indicativo.
 *  - Claro, específico, concreto y EVALUABLE (suele cerrar con una finalidad: "…para …").
 *  - Integra las dimensiones que se evalúan: Ser · Saber · Hacer. En la gestión
 *    2026 Educación Regular no trabaja el Decidir (RM 0001/2026, Art. 29 II); sí
 *    lo hace EPJA (CEA), que tiene su propia norma: ahí se pide con `conDecidir`.
 *
 * Es una GUÍA, no un bloqueo: devuelve estados (ok/aviso/falta) y pistas para que
 * el docente mejore la redacción. Heurística en español, tolerante a acentos.
 */

const sinAcentos = (s) => (s ?? '').normalize('NFD').replace(/[̀-ͯ]/g, '').toLowerCase()

/** Lista de palabras escrita como texto: más fácil de leer y de ampliar. */
const palabras = (texto) => texto.trim().split(/\s+/)

// Pistas léxicas por dimensión (marco SEP). No son exhaustivas: orientan al docente.
const PISTAS_DIMENSIONES = {
  ser: [
    'valor',
    'valores',
    'principio',
    'etico',
    'moral',
    'espiritualidad',
    'respeto',
    'identidad',
    'convivencia',
    'reciprocidad',
    'comunitario',
  ],
  saber: [
    'comprend',
    'conoc',
    'analiz',
    'saber',
    'saberes',
    'teoria',
    'teorias',
    'conocimiento',
    'pensamiento',
    'reflexion',
    'cognitiv',
    'reconoc',
    'identific',
    'estudi',
    'investig',
  ],
  hacer: [
    'practic',
    'aplica',
    'produc',
    'elabora',
    'destreza',
    'habilidad',
    'tecnica',
    'experiment',
    'construy',
    'desarroll',
    // Verbos de hacer propios de Música, Artes, Ed. Física y Matemática: sin
    // ellos el checklist marcaba «falta Hacer» a holísticos que sí lo tienen.
    'resolv',
    'cantand',
    'entona',
    'dibuj',
    'crea',
    'interpret',
    'ejecut',
  ],
  decidir: [
    'decision',
    'decid',
    'autodeterminacion',
    'autonomia',
    'critic',
    'transform',
    'voluntad',
    'compromiso',
    'comunidad',
    'social',
  ],
}

export const ETIQUETAS_DIMENSION = {
  ser: 'Ser',
  saber: 'Saber',
  hacer: 'Hacer',
  decidir: 'Decidir',
}

// Palabras vacías: no aportan al "tema" del plan, se descartan al extraer claves.
const STOPWORDS = new Set(
  palabras(`
  de del la las el los un una unos unas en y o a al con para por su sus se que lo le les
  como desde entre sobre sin mas muy sus este esta estos estas
`),
)

// Términos pedagógicos genéricos que aparecen en CASI TODO holístico (las pistas de
// dimensión y similares). No sirven para decidir si el TEMA concreto está nombrado:
// si el tema sólo coincide en estas, no cuenta como mencionado.
const GENERICO_TEMA = new Set(
  palabras(`
  comprension comprensiva comprensivo comprende practica produccion desarrollo desarrollar
  conocimiento conocimientos saber saberes teoria teorias valor valores principio
  principios comunidad comunitario comunitarios comunitaria pensamiento critico critica
  decision decisiones habilidad habilidades destreza destrezas aplicacion integral
  espiritualidad respeto identidad convivencia reciprocidad etico moral cognitivo
  reflexion voluntad compromiso social transformar autodeterminacion autonomia cualidades
  capacidades
`),
)

/** Palabras significativas (≥4 letras, sin stopwords) de un título de contenido. */
function clavesDeTema(titulo) {
  return sinAcentos(titulo)
    .split(/[^a-zñ]+/i)
    .filter((w) => w.length >= 4 && !STOPWORDS.has(w))
}

/** Palabras DISTINTIVAS del tema (descarta términos pedagógicos genéricos). */
function clavesDistintivas(titulo) {
  return clavesDeTema(titulo).filter((w) => !GENERICO_TEMA.has(w))
}

/**
 * ¿El texto del holístico menciona el tema? Coincide por una palabra distintiva
 * (completa, o raíz de 6 letras para palabras ≥7 → tolera plural/género). Si el
 * título no tiene palabras distintivas, busca la frase completa del título.
 */
function temaMencionado(textoNorm, titulo) {
  const distintivas = clavesDistintivas(titulo)
  if (distintivas.length === 0) {
    const frase = sinAcentos(titulo).trim()
    return frase ? textoNorm.includes(frase) : false
  }
  return distintivas.some(
    (c) =>
      textoNorm.includes(c) ||
      (c.length >= 7 && textoNorm.includes(c.slice(0, 6))) ||
      // «Sumamos y restamos» va al holístico como «sumando y restando».
      (VERBO_NOSOTROS.test(c) && textoNorm.includes(sinAcentos(aGerundio(c)))),
  )
}

/**
 * Detecta si el texto arranca con un verbo en 1ª persona del plural del presente
 * de indicativo (terminación -amos/-emos/-imos), evitando falsos del futuro
 * (-remos: "formaremos") y del pasado (-bamos/-iamos: "formábamos").
 */
function analizarPersona(texto) {
  const limpio = sinAcentos(texto).trim()
  if (!limpio)
    return { estado: 'falta', ayuda: 'Empieza con un verbo: "Fortalecemos…", "Formamos…".' }
  const primera = limpio.split(/\s+/)[0] ?? ''
  const esFuturo = /remos$/.test(primera) // formaremos, fortaleceremos
  const esPasado = /(bamos|iamos)$/.test(primera) // formábamos, fortalecíamos
  const esPlural = /(amos|emos|imos)$/.test(primera)
  if (esFuturo)
    return {
      estado: 'aviso',
      ayuda: 'Parece futuro ("…remos"). Usa presente: "Formamos", no "Formaremos".',
    }
  if (esPasado) return { estado: 'aviso', ayuda: 'Parece pasado. Usa presente de indicativo.' }
  if (esPlural) return { estado: 'ok', ayuda: '' }
  return {
    estado: 'falta',
    ayuda: 'Redacta en 1ª persona del plural y presente: "Fortalecemos…", "Desarrollamos…".',
  }
}

function analizarEvaluable(texto) {
  const t = (texto ?? '').trim()
  const tieneFinalidad = /\bpara\b/i.test(t) // los holísticos cierran con "…para [finalidad]"
  const suficiente = t.length >= 60
  if (suficiente && tieneFinalidad) return { estado: 'ok', ayuda: '' }
  if (!suficiente)
    return {
      estado: 'falta',
      ayuda: 'Demasiado breve para ser evaluable. Detalla qué se desarrolla y para qué.',
    }
  return {
    estado: 'aviso',
    ayuda: 'Cierra con la finalidad transformadora ("…para …") para hacerlo evaluable.',
  }
}

/** Las dimensiones que se piden: Regular 2026 sin Decidir; CEA (EPJA) con él. */
export function dimensionesDe({ conDecidir = false } = {}) {
  return Object.keys(ETIQUETAS_DIMENSION).filter((d) => conDecidir || d !== 'decidir')
}

/** Marca qué dimensiones aparecen según pistas léxicas. */
export function dimensionesPresentes(texto, { conDecidir = false } = {}) {
  const limpio = sinAcentos(texto)
  return Object.fromEntries(
    dimensionesDe({ conDecidir }).map((dim) => [
      dim,
      PISTAS_DIMENSIONES[dim].some((p) => limpio.includes(p)),
    ]),
  )
}

/**
 * Analiza si el/los tema(s) del plan (títulos de los contenidos elegidos) están
 * inmersos en el objetivo holístico. En el SEP, el holístico nombra el contenido
 * que se desarrolla y de él se desprende el objetivo de aprendizaje.
 */
function analizarTema(texto, temas) {
  const lista = (temas ?? []).filter((t) => (t ?? '').trim())
  if (lista.length === 0)
    return {
      estado: 'falta',
      ayuda: 'Elige los contenidos del plan: el tema debe nombrarse en el objetivo holístico.',
      temasMencionados: [],
      temasFaltantes: [],
    }
  const textoNorm = sinAcentos(texto)
  const temasMencionados = lista.filter((t) => temaMencionado(textoNorm, t))
  const temasFaltantes = lista.filter((t) => !temaMencionado(textoNorm, t))
  if (temasMencionados.length === lista.length)
    return { estado: 'ok', ayuda: '', temasMencionados, temasFaltantes }
  if (temasMencionados.length > 0)
    return {
      estado: 'aviso',
      ayuda: `Falta nombrar: ${temasFaltantes.map((t) => `"${t}"`).join(', ')}.`,
      temasMencionados,
      temasFaltantes,
    }
  return {
    estado: 'falta',
    ayuda: `Menciona el tema del plan en el objetivo: ${lista.map((t) => `"${t}"`).join(', ')}.`,
    temasMencionados,
    temasFaltantes,
  }
}

/**
 * Inserta el/los tema(s) del plan dentro de un objetivo holístico base, si aún no
 * aparecen. Se usa al "Generar borrador automático": el holístico del catálogo (o
 * el de nivel) se especializa nombrando el contenido que se desarrolla.
 *  - Si no hay base o no hay temas faltantes, devuelve la base tal cual.
 *  - Inserta la cláusula antes de la finalidad ("…para …"); si no hay, la añade al final.
 */
export function componerHolisticoConTema(base, temas) {
  const texto = (base ?? '').trim()
  if (!texto) return texto
  const lista = (temas ?? []).map((t) => (t ?? '').trim()).filter(Boolean)
  const norm = sinAcentos(texto)
  const faltantes = lista.filter((t) => !temaMencionado(norm, t))
  if (faltantes.length === 0) return texto

  const citados = faltantes.map((t) => `«${t}»`)
  const fragmento =
    citados.length === 1
      ? `a partir del contenido ${citados[0]}`
      : `a partir de los contenidos ${unirSerie(citados)}`
  const idx = norm.lastIndexOf(' para ')
  if (idx > 0) {
    const izq = texto.slice(0, idx).replace(/[,\s]+$/, '')
    const resto = texto.slice(idx) // " para …"
    return `${izq}, ${fragmento},${resto}`
  }
  return `${texto.replace(/[.\s]+$/, '')}, ${fragmento}.`
}

// Gerundios con los que los holísticos del catálogo abren la enumeración de
// temas ("…, comprendiendo X, Y y Z, mediante …"). Sirven de ancla para
// recortar esa enumeración a los temas realmente elegidos en el plan.
const GERUNDIO_ENUMERACION =
  /,\s*(comprendiendo|conociendo|analizando|practicando|valorando|reconociendo|estudiando|leyendo|cantando|disfrutando|explorando|resolviendo|dibujando|trazando|entonando|creando|elaborando)\s+/i

// Dónde termina la enumeración: el conector de la dimensión Hacer o la finalidad.
const FIN_ENUMERACION = /,\s*(mediante\s|aplicándol\w*\s|aplicandol\w*\s|para\s)/i

// ── Cómo entra cada título del catálogo en la oración del holístico ──────────
// Los títulos se escribieron para una lista, no para una oración: traen dos
// puntos («Voleibol: sistemas de juego»), comas propias, verbos conjugados
// («Formamos oraciones…») y la 1.ª persona del singular («mi comunidad»).
// Pegados tal cual, el holístico salía como una ristra difícil de leer y a
// veces agramatical («…, leyendo formamos oraciones…»).

// Nombres propios que abren títulos del catálogo: van con mayúscula y sin artículo.
const PROPIOS = new Set(
  palabras(`
  bolivia dios jesus jesucristo america sudamerica latinoamerica europa asia africa
  oceania abya pachamama tawantinsuyu tiwanaku grecia mesopotamia uyuni platon aristoteles
  socrates kant hegel nietzsche kusch tamayo lakatos ivanovic marx descartes san bartolome
  genoveva juancito adela rodolfo enrique hannah simon avelino antonio jerusalen internet
  excel
`),
)
// Sustantivos comunes que el catálogo escribe con mayúscula (épocas, instituciones):
// conservan la mayúscula y SÍ llevan artículo («el Estado Plurinacional», «la Edad Media»).
const MAYUS_CON_ARTICULO = new Set(
  palabras(`
  estado himno edad ley ilustracion oriente clasicismo biblia revolucion guerra
  independencia constitucion colonia republica renacimiento barroco romanticismo imperio
`),
)
// Primeras palabras que no admiten artículo delante (adjetivos, numerales, verbos,
// preguntas, palabras en inglés de Lengua Extranjera…).
const SIN_ARTICULO = new Set(
  palabras(`
  mini dos tres cuatro cinco grandes diferentes diversas diversos distintos distintas
  algunos algunas otros otras varios varias nuevas nuevos principales del de que como
  cuando donde por para con en desde entre hacia sobre sin ser somos construyo escribo
  cuido leo botar repaso there someone for used my the what how i we you present past
  future simple daily
`),
)
const ARTICULOS = new Set(
  palabras(`
  el la los las un una unos unas lo nuestro nuestra nuestros nuestras su sus este esta
  estos estas ese esa cada todo toda todos todas
`),
)

// Verbo en 1.ª persona del plural del presente («cuidamos», «leemos», «escribimos»).
const VERBO_NOSOTROS = /^[a-záéíóúñü]{2,}(amos|emos|imos)$/i
const GERUNDIO_IRREGULAR = {
  leemos: 'leyendo',
  creemos: 'creyendo',
  seguimos: 'siguiendo',
  conseguimos: 'consiguiendo',
  medimos: 'midiendo',
  pedimos: 'pidiendo',
  decimos: 'diciendo',
  servimos: 'sirviendo',
  repetimos: 'repitiendo',
  vestimos: 'vistiendo',
  sentimos: 'sintiendo',
  dormimos: 'durmiendo',
  elegimos: 'eligiendo',
  corregimos: 'corrigiendo',
  competimos: 'compitiendo',
  construimos: 'construyendo',
  distribuimos: 'distribuyendo',
  contribuimos: 'contribuyendo',
  incluimos: 'incluyendo',
  destruimos: 'destruyendo',
  oimos: 'oyendo',
  reimos: 'riendo',
  sonreimos: 'sonriendo',
  vamos: 'yendo',
  somos: 'siendo',
  hacemos: 'haciendo',
}

/** «Cuidamos» → «cuidando», «leemos» → «leyendo», «escribimos» → «escribiendo». */
function aGerundio(verbo) {
  const v = verbo.toLowerCase()
  const irregular = GERUNDIO_IRREGULAR[sinAcentos(v)]
  if (irregular) return irregular
  if (v.endsWith('amos')) return v.slice(0, -4) + 'ando'
  return v.slice(0, -4) + 'iendo'
}

// Género de un sustantivo español por su terminación, con las excepciones que
// aparecen en el catálogo. Se usa para «mi» → «nuestro/a» y para el artículo.
const MASCULINOS_EN_A = new Set(
  palabras(`
  dia mapa planeta problema sistema idioma clima programa tema poema esquema teorema
  dilema drama panorama diagrama crucigrama pictograma histograma organigrama fonema
  morfema lexema emblema enigma dogma paradigma prisma axioma sintoma cronograma
  ecosistema aroma trabalenguas
`),
)
const FEMENINOS_SUELTOS = new Set(
  palabras(`
  mano radio foto moto fuente gente mente noche nieve clase parte muerte leche suerte
  sangre tarde calle carne frase base llave fe luz paz voz raiz cruz nariz red pared sed
  ley imagen piel miel sal flor labor cancion hipotesis sintesis tesis crisis dosis
  genesis catarsis metamorfosis fotosintesis dieresis higiene razon corriente constante
  matriz clave moral serpiente variable tilde
`),
)
const MASCULINOS_SUELTOS = new Set(
  palabras(`
  avion camion analisis enfasis parentesis ajedrez lapiz maiz tenis atlas virus arroz pez
`),
)
// Femeninos que empiezan con «a» tónica: en singular llevan «el» (el agua, el área).
const A_TONICA = new Set(
  palabras(`
  agua aula area algebra aguila alma arma hambre habla ave asa
`),
)

function esFemenino(sustantivo) {
  const s = sinAcentos(sustantivo)
  if (FEMENINOS_SUELTOS.has(s)) return true
  if (MASCULINOS_SUELTOS.has(s) || MASCULINOS_EN_A.has(s)) return false
  return /(a|dad|tad|ud|ion|umbre|ie|itis|ez)$/.test(s)
}

/** { singular, plural } de la palabra que abre el título (heurística). */
function numeroDe(palabra) {
  const p = sinAcentos(palabra)
  const singularEnS =
    /(sis|itis)$/.test(p) ||
    MASCULINOS_SUELTOS.has(p) ||
    MASCULINOS_EN_A.has(p) ||
    /[áéíóú]s$/i.test(palabra) // compás, país, interés
  if (!p.endsWith('s') || singularEnS) return { singular: p, plural: false }
  if (/ces$/.test(p)) return { singular: p.slice(0, -3) + 'z', plural: true }
  // «valores» → «valor», pero «costumbres» → «costumbre» (no termina en dos consonantes).
  if (/[^aeiou]es$/.test(p) && !/[^aeiou]{2}es$/.test(p))
    return { singular: p.slice(0, -2), plural: true }
  return { singular: p.slice(0, -1), plural: true }
}

/** Artículo determinado para la palabra que abre el título, o '' si no corresponde. */
function articuloPara(palabra) {
  const p = sinAcentos(palabra)
  if (!/^[a-zñ]{3,}$/.test(p) || SIN_ARTICULO.has(p) || ARTICULOS.has(p)) return ''
  if (/(ndo|mente)$/.test(p)) return '' // gerundios y adverbios
  if (
    /(ar|er|ir)$/.test(p) &&
    !/(lugar|hogar|mujer|taller|poder|placer|altar|collar|telar|militar)$/.test(p)
  )
    return '' // infinitivos
  const { singular, plural } = numeroDe(palabra)
  const fem = esFemenino(singular)
  if (plural) return fem ? 'las' : 'los'
  if (fem) return A_TONICA.has(singular) ? 'el' : 'la'
  return 'el'
}

/**
 * El holístico va en «nosotros»: «mi comunidad» → «nuestra comunidad»,
 * «mis derechos» → «nuestros derechos». Sólo el posesivo; el resto no se toca.
 */
function aNosotros(texto) {
  return texto.replace(/\b(mi|mis)\s+([a-záéíóúñü]+)/gi, (todo, pos, sust) => {
    const plural = pos.toLowerCase() === 'mis'
    const fem = esFemenino(sust)
    const nuestro = `nuestr${fem ? 'a' : 'o'}${plural ? 's' : ''}`
    return `${pos[0] === 'M' ? nuestro[0].toUpperCase() + nuestro.slice(1) : nuestro} ${sust}`
  })
}

/**
 * Prepara el título para ir dentro de la oración: baja la inicial salvo siglas
 * y nombres propios (GeoGebra, APA, Bolivia, Genoveva Ríos…) y antepone el
 * artículo que le falta («Adición de números…» → «la adición de números…»).
 */
function enMinusculaConArticulo(t) {
  const partes = t.split(' ')
  const [primeraCruda, segunda = ''] = partes
  // «Voleibol: sistemas…», «Platón, Aristóteles…»: la puntuación no es parte de la palabra.
  const primera = primeraCruda.replace(/[:;,.]+$/, '')
  const clave = sinAcentos(primera)
  const esSigla = primera.length > 1 && primera.slice(1) !== primera.slice(1).toLowerCase()
  if (esSigla || PROPIOS.has(clave)) return t
  if (MAYUS_CON_ARTICULO.has(clave)) {
    const art = articuloPara(primera)
    return art ? `${art} ${t}` : t
  }
  // «Genoveva Ríos y Juancito Pinto…»: dos mayúsculas seguidas fuera de un artículo = nombre.
  // «Del Bicentenario…» no es un nombre: la preposición baja igual.
  if (!ARTICULOS.has(clave) && !SIN_ARTICULO.has(clave) && /^[A-ZÁÉÍÓÚÑ]/.test(segunda)) return t
  const minuscula = [primeraCruda.toLowerCase(), ...partes.slice(1)].join(' ')
  const art = articuloPara(primera)
  return art ? `${art} ${minuscula}` : minuscula
}

/**
 * Un título como pieza de la oración: { cabeza, detalle, verbal }.
 *  - «Voleibol: sistemas de juego» → cabeza «voleibol», detalle «sistemas de juego».
 *  - «Formamos oraciones…» → «formando oraciones…», verbal (no puede ir tras otro gerundio).
 */
function piezaDeTema(titulo) {
  let t = aNosotros((titulo ?? '').trim().replace(/\.\s*$/, ''))
  const palabras = t.split(' ')
  const verbal = VERBO_NOSOTROS.test(palabras[0] ?? '')
  if (verbal) {
    // El verbo que abre y los que se coordinan con él: «Escuchamos y seguimos…».
    palabras[0] = aGerundio(palabras[0])
    for (let i = 1; i < palabras.length - 1; i++) {
      if (palabras[i] === 'y' && VERBO_NOSOTROS.test(palabras[i + 1]))
        palabras[i + 1] = aGerundio(palabras[i + 1])
    }
    t = palabras.join(' ')
  } else {
    t = enMinusculaConArticulo(t)
  }
  const dosPuntos = t.indexOf(': ')
  if (dosPuntos > 0)
    return { cabeza: t.slice(0, dosPuntos), detalle: t.slice(dosPuntos + 2), verbal }
  return { cabeza: t, detalle: '', verbal }
}

/** ¿Tiene una coma fuera de paréntesis? Entonces la serie se separa con punto y coma. */
const comaSuelta = (s) => /,/.test(s.replace(/\([^)]*\)/g, ''))

/** «a, b y c»; si alguna pieza ya trae comas: «a; b; y c» (RAE, serie compleja). */
function unirSerie(partes) {
  if (partes.length <= 1) return partes[0] ?? ''
  if (partes.some(comaSuelta)) return `${partes.slice(0, -1).join('; ')}; y ${partes.at(-1)}`
  return `${partes.slice(0, -1).join(', ')} y ${partes.at(-1)}`
}

/**
 * Las piezas de la misma cabeza se juntan: «voleibol: rotación…», «voleibol:
 * sistemas de juego» → «voleibol (rotación…; sistemas de juego)».
 */
function enFrase(piezas) {
  const grupos = []
  for (const p of piezas) {
    const previo = grupos.find((g) => sinAcentos(g.cabeza) === sinAcentos(p.cabeza))
    if (previo && p.detalle) previo.detalles.push(p.detalle)
    else grupos.push({ cabeza: p.cabeza, detalles: p.detalle ? [p.detalle] : [] })
  }
  return unirSerie(
    grupos.map((g) => (g.detalles.length ? `${g.cabeza} (${g.detalles.join('; ')})` : g.cabeza)),
  )
}

// Gerundios de la enumeración según la dimensión que aportan.
const ANCLA_HACER =
  /^(practicando|resolviendo|cantando|entonando|dibujando|trazando|creando|elaborando|disfrutando|explorando|leyendo)$/i
const ANCLA_SABER = /^(comprendiendo|conociendo|analizando|reconociendo|estudiando|valorando)$/i

/**
 * Reemplaza la enumeración trimestral por los temas del plan. Si al recortar el
 * texto queda sin Saber o sin Hacer (p. ej. el Saber de Ed. Física vivía en los
 * títulos que se quitaron), el gerundio lo recupera: «practicando…» →
 * «comprendiendo y practicando…». RM 0001/2026 Art. 29 II evalúa las tres.
 */
function recortarEnumeracion(texto, inicio, desde, hasta, temas) {
  const piezas = temas.map(piezaDeTema)
  const nominales = piezas.filter((p) => !p.verbal)
  const verbales = piezas.filter((p) => p.verbal)
  const resto = texto.slice(hasta)
  const antes = texto.slice(0, inicio.index)
  let ancla = inicio[1]

  const armar = (a) => {
    const tramos = []
    if (nominales.length) tramos.push(`${a} ${enFrase(nominales)}`)
    if (verbales.length) tramos.push(enFrase(verbales))
    return `${antes}, ${tramos.join(', ')}${resto}`
  }

  let recortado = armar(ancla)
  if (!nominales.length) return recortado
  const queda = dimensionesPresentes(recortado)
  const minus = ancla.toLowerCase()
  if (!queda.saber && ANCLA_HACER.test(minus)) ancla = `comprendiendo y ${minus}`
  else if (!queda.hacer && ANCLA_SABER.test(minus)) ancla = `${minus} y aplicando`
  if (ancla !== inicio[1]) recortado = armar(ancla)
  return recortado
}

/**
 * Genera el BORRADOR del holístico para el plan: toma el holístico del contexto
 * (trimestral, que enumera todos los temas del trimestre) y RECORTA esa
 * enumeración a los temas elegidos por el docente, para que el objetivo hable
 * solo de lo que este plan desarrolla. Si el texto no tiene la estructura
 * esperada (p. ej. fue editado por el admin o es el de nivel), cae al
 * comportamiento clásico: anexar los temas faltantes con componerHolisticoConTema.
 * Es solo un borrador: el docente siempre puede editarlo.
 */
export function holisticoParaTemas(base, temas) {
  const texto = (base ?? '').trim()
  const lista = (temas ?? []).map((t) => (t ?? '').trim()).filter(Boolean)
  if (!texto || lista.length === 0) return componerHolisticoConTema(texto, lista)

  const inicio = texto.match(GERUNDIO_ENUMERACION)
  if (!inicio) return componerHolisticoConTema(texto, lista)
  const desde = inicio.index + inicio[0].length
  const finRel = texto.slice(desde).match(FIN_ENUMERACION)
  if (!finRel) return componerHolisticoConTema(texto, lista)
  const hasta = desde + finRel.index

  const recortado = recortarEnumeracion(texto, inicio, desde, hasta, lista)
  // Red de seguridad: el recorte debe seguir nombrando todos los temas.
  const norm = sinAcentos(recortado)
  if (lista.some((t) => !temaMencionado(norm, t))) return componerHolisticoConTema(texto, lista)
  return recortado
}

/**
 * Evalúa un objetivo holístico. `opciones.temas` = títulos de los contenidos del
 * plan (para verificar que el tema quede inmerso). Devuelve:
 *  - reglas: [{ id, etiqueta, estado, ayuda }]
 *  - dimensiones: { ser, saber, hacer[, decidir] } (boolean presente)
 *  - dimensionesCount: cuántas de las pedidas aparecen
 *  - tema: { temasMencionados, temasFaltantes }
 */
export function evaluarObjetivoHolistico(texto, opciones = {}) {
  const { temas = [], conDecidir = false } = opciones
  const persona = analizarPersona(texto)
  const evaluable = analizarEvaluable(texto)
  const tema = analizarTema(texto, temas)
  const dimensiones = dimensionesPresentes(texto, { conDecidir })
  const dimensionesCount = Object.values(dimensiones).filter(Boolean).length
  const total = Object.keys(dimensiones).length
  const nombres = dimensionesDe({ conDecidir }).map((d) => ETIQUETAS_DIMENSION[d])

  const reglas = [
    { id: 'persona', etiqueta: '1ª persona plural · presente', ...persona },
    { id: 'evaluable', etiqueta: 'Concreto y evaluable', ...evaluable },
    { id: 'tema', etiqueta: 'Incluye el tema del plan', estado: tema.estado, ayuda: tema.ayuda },
    {
      id: 'dimensiones',
      etiqueta: `Integra las ${total} dimensiones (${dimensionesCount}/${total})`,
      estado: dimensionesCount === total ? 'ok' : dimensionesCount >= 2 ? 'aviso' : 'falta',
      ayuda:
        dimensionesCount === total
          ? ''
          : `Integra ${nombres.slice(0, -1).join(', ')} y ${nombres.at(-1)} en un solo enunciado articulado.`,
    },
  ]

  return {
    reglas,
    dimensiones,
    dimensionesCount,
    tema: { temasMencionados: tema.temasMencionados, temasFaltantes: tema.temasFaltantes },
  }
}
