/**
 * Desarrollo por UNIDAD TEMÁTICA para las planificaciones de CEA.
 *
 * POR QUÉ EXISTE: en la planificación de un CEA cada unidad temática ocupa su
 * propia fila, con SU metodología, SUS recursos y SU evaluación. El catálogo, en
 * cambio, guarda esas cosas por MÓDULO: si se usan tal cual, las nueve unidades
 * caen juntas en una celda y las demás columnas quedan repetidas o vacías.
 *
 * QUÉ NO ES: no es catálogo. Se deriva al armar el documento, a partir del
 * título de la unidad, y por eso menciona el tema concreto de cada una en vez de
 * repetir un texto genérico. La Guía de Trabajo no trae metodología por unidad
 * —sólo 2 de sus 35 unidades tienen actividades numeradas—, así que no había de
 * dónde extraerla.
 *
 * El facilitador edita lo que quiera en Word: esto es un punto de partida que
 * llena la tabla, no una prescripción.
 */

/**
 * «Unidad temática N° 3. Carnes pescados y mariscos» → «carnes pescados y
 * mariscos»; «• 1. DESARROLLO PRENATAL» → «desarrollo prenatal».
 *
 * El título va DENTRO de una frase («…lo que ya sabemos sobre X»), así que se
 * baja a minúscula. Los títulos del PDF oficial vienen enteros en mayúsculas y
 * bajar sólo la inicial dejaba «sobre dESARROLLO PRENATAL» gritando en mitad de
 * la oración.
 */
export function temaDeUnidad(titulo) {
  const limpio = String(titulo || '')
    .replace(/^\s*[•·*-]\s*/, '')
    .replace(/^\s*Unidad\s+tem[áa]tica\s*N°\s*\d+\.?\s*/i, '')
    .replace(/^\s*\d+(?:\.\d+)*\.?\s+/, '')
    .trim()
  if (!limpio) return ''
  return enFrase(limpio)
}

// El título va en mitad de una oración: sin el punto con que lo cierra el PDF
// («LABRANZA SECUNDARIA.») ni el que sigue a un número («LEY 1606. Y SUS…»), y
// con «Ley» en mayúscula cuando nombra una ley concreta.
function enFrase(texto) {
  const limpio = texto.replace(/[.;:,\s]+$/, '').replace(/(\d)\.\s+(?=\D)/g, '$1 ')
  const bajado = bajar(limpio)
  return bajado
    .replace(/^ley(?= (?:n[°º.]|\d))/, 'la Ley')
    .replace(/ ley(?= (?:n[°º.]|\d))/g, ' Ley')
}

function bajar(limpio) {
  const soloMayusculas = limpio === limpio.toLocaleUpperCase('es') && /[A-ZÁÉÍÓÚÑ]/.test(limpio)
  if (soloMayusculas) return limpio.toLocaleLowerCase('es')
  return limpio.charAt(0).toLowerCase() + limpio.slice(1)
}

// Cada carrera aporta su vocabulario: el aula de Gastronomía es un taller de
// cocina y el de Mecánica un taller mecánico, y la práctica no se parece.
const PERFIL_CARRERA = {
  Gastronomía: {
    lugar: 'el taller de cocina',
    verbo: 'preparamos',
    evidencia: 'la preparación',
    recursos: 'Utensilios y equipos de cocina, insumos del mercado local, fichas técnicas',
  },
  'Mecánica Automotriz': {
    lugar: 'el taller mecánico',
    verbo: 'intervenimos',
    evidencia: 'el trabajo realizado',
    recursos: 'Herramientas de mano, instrumentos de medición, manual del fabricante',
  },
  'Contaduría General': {
    lugar: 'el aula taller',
    verbo: 'registramos',
    evidencia: 'el registro elaborado',
    recursos: 'Documentos mercantiles, libros contables, plan de cuentas, calculadora',
  },
  // Las 17 carreras que llegaron con el catálogo oficial de Técnica EPJA 2023.
  // Sin su entrada caían todas en POR_DEFECTO y el documento hablaba de «el
  // aula taller» a una parvularia, a un guía de turismo y a un fruticultor por
  // igual: el texto se notaba de plantilla, que es justo lo que un facilitador
  // no quiere entregar firmado.
  Parvularia: {
    lugar: 'el centro infantil',
    verbo: 'aplicamos',
    evidencia: 'el material didáctico elaborado',
    recursos:
      'Material didáctico, cuentos y juegos, rincones de aprendizaje, fichas de observación',
  },
  'Medicina Tradicional': {
    lugar: 'el huerto de plantas medicinales',
    verbo: 'preparamos',
    evidencia: 'el preparado obtenido',
    recursos: 'Plantas medicinales, mortero y utensilios, envases, cuaderno de registro',
  },
  'Entrenador de Prácticas Deportivas': {
    lugar: 'la cancha',
    verbo: 'entrenamos',
    evidencia: 'la sesión ejecutada',
    recursos: 'Balones y conos, cronómetro, planillas de sesión, botiquín',
  },
  Turismo: {
    lugar: 'la ruta turística',
    verbo: 'guiamos',
    evidencia: 'el circuito presentado',
    recursos: 'Mapas y guías, material de promoción, equipo de guiado, libreta de campo',
  },
  Fruticultura: {
    lugar: 'el huerto',
    verbo: 'cultivamos',
    evidencia: 'la planta trabajada',
    recursos: 'Herramientas de poda e injerto, insumos del vivero, registro de campo',
  },
  Agropecuaria: {
    lugar: 'la parcela',
    verbo: 'producimos',
    evidencia: 'el producto obtenido',
    recursos: 'Herramientas de campo, insumos agropecuarios, registros de producción',
  },
  'Belleza Integral': {
    lugar: 'el gabinete de belleza',
    verbo: 'aplicamos',
    evidencia: 'el servicio realizado',
    recursos: 'Implementos de bioseguridad, cosméticos e insumos, herramientas de peinado',
  },
  'Construcción Civil': {
    lugar: 'la obra',
    verbo: 'construimos',
    evidencia: 'el elemento construido',
    recursos: 'Herramientas de obra, materiales de construcción, planos e instrumentos de medición',
  },
  'Electricidad Industrial': {
    lugar: 'el taller eléctrico',
    verbo: 'instalamos',
    evidencia: 'la instalación realizada',
    recursos: 'Herramientas de electricista, multímetro, materiales de instalación, planos',
  },
  Electromecánica: {
    lugar: 'el taller electromecánico',
    verbo: 'intervenimos',
    evidencia: 'el equipo intervenido',
    recursos: 'Herramientas de mano, instrumentos de medición, manuales técnicos',
  },
  Electrónica: {
    lugar: 'el laboratorio de electrónica',
    verbo: 'armamos',
    evidencia: 'el circuito armado',
    recursos: 'Componentes electrónicos, protoboard, cautín y estaño, multímetro',
  },
  'Mecánica Industrial': {
    lugar: 'el taller de máquinas',
    verbo: 'mecanizamos',
    evidencia: 'la pieza mecanizada',
    recursos: 'Torno y fresadora, instrumentos de medición, planos de taller, equipo de protección',
  },
  'Secretariado Ejecutivo': {
    lugar: 'la oficina de práctica',
    verbo: 'redactamos',
    evidencia: 'el documento elaborado',
    recursos: 'Equipo de computación, formatos de documentos, archivadores, agenda',
  },
  'Sistemas Informáticos': {
    lugar: 'el laboratorio de cómputo',
    verbo: 'desarrollamos',
    evidencia: 'la solución desarrollada',
    recursos: 'Equipos de computación, software de desarrollo, manuales técnicos',
  },
  'Tecnología de la Información Digital': {
    lugar: 'el laboratorio de cómputo',
    verbo: 'producimos',
    evidencia: 'el producto digital',
    recursos: 'Equipos de computación, software de edición, conexión a internet',
  },
  'Textil y Confección': {
    lugar: 'el taller de confección',
    verbo: 'confeccionamos',
    evidencia: 'la prenda confeccionada',
    recursos: 'Máquinas de coser, telas e insumos, moldes y patrones, instrumentos de medida',
  },
  'Viticultura y Enología': {
    lugar: 'el viñedo y la bodega',
    verbo: 'elaboramos',
    evidencia: 'el producto elaborado',
    recursos: 'Herramientas de poda, insumos de bodega, instrumentos de control de calidad',
  },
  // Rama humanística de EPJA: no hay taller ni oficio, y el registro es otro.
  'Comunicación y Lenguajes': {
    lugar: 'el aula',
    verbo: 'producimos',
    evidencia: 'el texto producido',
    recursos: 'Textos de apoyo, diccionario, cuadernos, material de lectura',
  },
  Matemática: {
    lugar: 'el aula',
    verbo: 'resolvemos',
    evidencia: 'la resolución presentada',
    recursos: 'Textos de apoyo, calculadora, instrumentos de medición, cuadernos',
  },
  'Ciencias Naturales': {
    lugar: 'el aula y la comunidad',
    verbo: 'experimentamos',
    evidencia: 'el informe de la experiencia',
    recursos: 'Textos de apoyo, material de laboratorio sencillo, fichas de observación',
  },
  'Ciencias Sociales': {
    lugar: 'el aula y la comunidad',
    verbo: 'analizamos',
    evidencia: 'el trabajo elaborado',
    recursos: 'Textos de apoyo, mapas y documentos, fichas de entrevista',
  },
}

const POR_DEFECTO = {
  lugar: 'el aula taller',
  verbo: 'desarrollamos',
  evidencia: 'el trabajo realizado',
  recursos: 'Material del taller, textos de apoyo, cuadernos',
}

/**
 * QUÉ CLASE DE UNIDAD ES, por las palabras de su título.
 *
 * POR QUÉ: con una sola plantilla, «Ley 2492 Código Tributario», «Cálculo de un
 * devanado» y «Confección del bléiser» salían con la MISMA metodología —contar
 * lo que sabemos, estudiar el texto, presentar el trabajo— cambiando sólo el
 * nombre. Un facilitador lo nota en la segunda fila. Una ley se trabaja con
 * casos y artículos; un cálculo, con un problema del oficio y su verificación;
 * un patrón, trazándolo. La familia decide el tipo de actividad; el título y los
 * contenidos mínimos, de qué trata.
 *
 * El orden importa: «Seguridad en la industria vitivinícola» es seguridad antes
 * que industria, y «Normas de dibujo técnico» es dibujo, no normativa.
 */
const FAMILIAS = [
  [
    'idioma',
    /^(?:AT THE|TRAVEL|MATERIALS|MEASUREMENT|INDUSTRIAL SECURITY|THE |GREETINGS|VOCABULARY)|\b(?:AND|THE|OF|UNITS|TYPES)\b/i,
  ],
  [
    'seguridad',
    /SEGURIDAD|PROTECCI[ÓO]N(?! DE DATOS)|HIGIENE|INOCUIDAD|RIESGO|PRIMEROS AUXILIOS|BIOSEGURIDAD|SALUD OCUPACIONAL/i,
  ],
  [
    'dibujo',
    /DIBUJO|PROYECCI[ÓO]N|VISTAS|ESCALAS|AXONOM|TRAZ(?:O|ADO)|PATRON|CROQUIS|PLANOS?\b|ACOTADO|PERSPECTIVA|MAQUETER/i,
  ],
  [
    'normativa',
    /\bLEY\b|LEYES SOCIALES|NORMATIV|REGLAMENT|LEGISLACI|C[ÓO]DIGO|DECRETO|MARCO LEGAL|OBLIGACIONES|DERECHOS/i,
  ],
  [
    'calculo',
    /C[ÁA]LCULO|TEOREMA|AN[ÁA]LISIS EN|[ÁA]LGEBRA|VECTOR|ESTEQUIOMETR|CINEM[ÁA]TICA|DIN[ÁA]MICA|REGLA DE TRES|POTENCIA|TRANSFORMADA|CORRIENTES|TENSIONES|ECUACI|RELACIONES Y FUNCIONES|FUNCI[ÓO]N(?:ES)? (?:LINEAL|CUADR|EXPONENC|TRIGONOM)|LOGARITM|TRIGONOMETR|GEOMETR|ESTAD[ÍI]STICA|DIMENSIONAMIENTO|MEDICI[ÓO]N|AFORAMIENTO|GASES IDEALES|FLUIDOS/i,
  ],
  [
    'digital',
    /PROGRAMACI|JAVASCRIPT|PYTHON|EXCEL|\bWORD\b|POWER ?POINT|WINDOWS|LINUX|SISTEMAS? OPERATIVOS?|BARRA DE|FILTROS|CAPAS|EDICI[ÓO]N DE (?:VIDEO|IM[ÁA]GENES)|BASE DE DATOS|SOFTWARE|APLICACI[ÓO]N|INTERNET|REDES|DIRECCIONAMIENTO|VECTORIAL|PROCESADOR DE TEXTO|HOJA (?:DE )?C[ÁA]LCULO|CADENAS/i,
  ],
  [
    'mantenimiento',
    /MANTENIMIENTO|DIAGN[ÓO]STICO|REPARACI|CONTROL DE CALIDAD|FALLAS|AVER[ÍI]AS|ENSAYOS?/i,
  ],
  [
    'gestion',
    /COSTOS?|EMPRENDIMIENTO|PYME|MERCADO|GESTI[ÓO]N DE NEGOCIOS|ECON[ÓO]MIC|OFERTA|DEMANDA|INVENTARIO|PRESUPUESTO|COMERCIALIZACI|MARKETING|IMPUESTOS|TRIBUT|SUELDOS|SALARIOS|CR[ÉE]DITO|ESTADOS FINANCIEROS|BALANCE|CUENTAS|ACTIVOS|PRECIOS/i,
  ],
  [
    'relaciones',
    /RELACIONES|COMUNICACI[ÓO]N|LIDERAZGO|IMAGEN PERSONAL|TALENTO HUMANO|EMPLEABILIDAD|PRIMER TRABAJO|[ÉE]TICA|ATENCI[ÓO]N AL CLIENTE|TRABAJO EN EQUIPO|PROTOCOLO/i,
  ],
  [
    'historia',
    /HISTORIA|INTRODUCCI[ÓO]N|EVOLUCI[ÓO]N|GENERALIDADES|DEFINICI[ÓO]N|FUNDAMENTOS|CONCEPTOS|ORIGEN|ANTECEDENTES|REPRESENTANTES|SABERES ANCESTRALES/i,
  ],
]

/** La familia de una unidad; `'oficio'` —hacer el trabajo del taller— si ninguna calza. */
export function familiaDeUnidad(tituloUnidad) {
  const t = String(tituloUnidad || '')
  for (const [familia, re] of FAMILIAS) if (re.test(t)) return familia
  return 'oficio'
}

// Una variante por unidad, fija para el mismo título: dos unidades seguidas de
// la misma familia no salen con la misma frase, y el documento no cambia cada
// vez que se abre.
function variante(texto, n) {
  let h = 0
  for (const ch of String(texto)) h = (h * 31 + ch.codePointAt(0)) >>> 0
  return h % n
}

const mayus = (x) => x.charAt(0).toUpperCase() + x.slice(1)

/**
 * «La fecundación, etapas del embarazo.» → «la fecundación, etapas del
 * embarazo». Los contenidos mínimos van dentro de una frase: sin punto final y,
 * si llegan en mayúsculas, en minúscula, igual que el título (`temaDeUnidad`).
 */
function minimoEnFrase(m) {
  return temaDeUnidad(String(m))
}

/** Hasta `n` contenidos mínimos, unidos como se dicen: «a, b y c». */
function enumerar(minimos, n = 3) {
  const lista = String(minimos || '')
    .split('\n')
    .map(minimoEnFrase)
    .filter((x) => x && x.length <= 90)
    .slice(0, n)
  if (lista.length === 0) return ''
  if (lista.length === 1) return lista[0]
  return `${lista.slice(0, -1).join(', ')} y ${lista[lista.length - 1]}`
}

/**
 * Práctica y Producción por familia. Cada una recibe el tema (`t`) y el perfil
 * de la carrera (`c`); Teoría y Valoración son comunes porque ahí lo que cambia
 * es el contenido (los mínimos), no el tipo de trabajo.
 */
const PLANTILLAS = {
  normativa: {
    practica: [
      (t, c) =>
        `Analizamos un caso real de ${c.lugar} en el que se aplica ${t}: qué pasó, quién tenía la obligación y qué dice la norma.`,
      (t) =>
        `Recogemos situaciones de nuestro trabajo o de la comunidad donde se cumple —o no— ${t}, y las comentamos en grupo.`,
    ],
    produccion: [
      (t) =>
        `Elaboramos un cuadro con los artículos de ${t} que más se aplican en nuestro oficio, con un ejemplo de cada uno.`,
      (t) =>
        `Resolvemos, en equipos, un caso práctico aplicando ${t} y explicamos qué artículo sostiene nuestra respuesta.`,
    ],
    hacer: (t) => `Aplica ${t} a un caso de su oficio, citando el artículo que corresponde.`,
  },
  seguridad: {
    practica: [
      (t, c) =>
        `Recorremos ${c.lugar} identificando los riesgos y lo que exige ${t}; anotamos lo que está bien y lo que hay que corregir.`,
      (t) =>
        `Partimos de un accidente o incidente conocido en el trabajo y analizamos qué medidas de ${t} lo habrían evitado.`,
    ],
    produccion: [
      (t, c) =>
        `Elaboramos el mapa de riesgos de ${c.lugar} y la señalética que pide ${t}, y lo dejamos a la vista.`,
      (t) =>
        `Preparamos una lista de verificación de ${t} y la usamos para revisar el área de trabajo antes de empezar.`,
    ],
    hacer: (t) =>
      `Trabaja aplicando las medidas de ${t} y usando el equipo de protección que corresponde.`,
  },
  dibujo: {
    practica: [
      (t) =>
        `Observamos planos, patrones o dibujos reales del oficio e identificamos en ellos ${t}.`,
      (t) =>
        `Medimos una pieza, prenda u objeto del taller y hacemos a mano alzada un primer croquis de ${t}.`,
    ],
    produccion: [
      (t) =>
        `Trazamos ${t} con los instrumentos y las normas de representación, y revisamos medidas y escalas entre pares.`,
      (t) =>
        `Elaboramos una lámina de ${t} con su rotulado completo, lista para usarse en el taller.`,
    ],
    hacer: (t) => `Representa ${t} con precisión, respetando medidas, escalas y normas de dibujo.`,
  },
  digital: {
    practica: [
      (t) =>
        `En la computadora, seguimos paso a paso una demostración de ${t} y la repetimos con un ejemplo propio.`,
      (t, c) =>
        `Partimos de una tarea real de ${c.lugar} y vemos cómo ${t} la resuelve más rápido y con menos errores.`,
    ],
    produccion: [
      (t) =>
        `Realizamos un ejercicio práctico de ${t} en la computadora y guardamos el archivo como evidencia.`,
      (t) =>
        `Elaboramos un pequeño trabajo aplicado con ${t} —un documento, una hoja, un programa o una imagen— y lo presentamos.`,
    ],
    hacer: (t) =>
      `Utiliza ${t} en la computadora para resolver una tarea concreta, con orden en sus archivos.`,
  },
  calculo: {
    practica: [
      (t, c) =>
        `Planteamos un problema real de ${c.lugar} que se resuelve con ${t} y medimos los datos que necesitamos.`,
      (t) =>
        `Partimos de una situación de trabajo donde un error de cálculo cuesta caro y vemos qué parte de ${t} lo evita.`,
    ],
    produccion: [
      (t) =>
        `Resolvemos ejercicios de ${t} con datos del oficio y verificamos el resultado midiendo o comprobando en la práctica.`,
      (t) =>
        `Elaboramos una hoja de cálculo o una tabla con el procedimiento de ${t}, para usarla en el taller.`,
    ],
    hacer: (t) =>
      `Resuelve problemas de ${t} con datos reales y comprueba que su resultado tiene sentido.`,
  },
  mantenimiento: {
    practica: [
      (t, c) =>
        `Revisamos en ${c.lugar} un equipo o trabajo con fallas y describimos lo que observamos antes de intervenir.`,
      (t) => `Comparamos un trabajo bien hecho con uno defectuoso e identificamos qué revisa ${t}.`,
    ],
    produccion: [
      (t) =>
        `Aplicamos ${t} siguiendo una secuencia de pasos y llenamos una ficha con lo revisado, lo corregido y lo pendiente.`,
      (t) =>
        `Elaboramos un registro de ${t} para el taller, con frecuencia, responsable y observaciones.`,
    ],
    hacer: (t) => `Realiza ${t} siguiendo el procedimiento y registrando lo que encuentra.`,
  },
  gestion: {
    practica: [
      (t) =>
        `Partimos de un emprendimiento o negocio de nuestra zona y averiguamos cómo maneja ${t}.`,
      (t, c) =>
        `Reunimos precios, documentos o datos reales de ${c.lugar} para trabajar ${t} con números verdaderos.`,
    ],
    produccion: [
      (t) =>
        `Elaboramos, con datos reales, un ejercicio completo de ${t} y lo presentamos con sus cálculos.`,
      (t) =>
        `Aplicamos ${t} a un emprendimiento propio o del grupo y discutimos qué decisiones nos ayuda a tomar.`,
    ],
    hacer: (t) => `Aplica ${t} a un caso real con datos y cálculos ordenados.`,
  },
  relaciones: {
    practica: [
      (t) =>
        `Representamos en parejas una situación de trabajo donde se pone en juego ${t}, y la comentamos entre todos.`,
      (t) =>
        `Contamos experiencias propias en el trabajo o la familia relacionadas con ${t}: qué funcionó y qué no.`,
    ],
    produccion: [
      (t) =>
        `Preparamos y presentamos un juego de roles que muestre ${t} bien aplicado en el trabajo.`,
      (t) =>
        `Elaboramos, en grupo, una guía breve de ${t} con consejos prácticos para el trabajo diario.`,
    ],
    hacer: (t) => `Pone en práctica ${t} en situaciones simuladas de trabajo.`,
  },
  historia: {
    practica: [
      (t) =>
        `Conversamos con una persona de experiencia en el oficio sobre ${t} y anotamos lo que nos cuenta.`,
      (t) =>
        `Partimos de lo que ya sabemos sobre ${t}: cada participante cuenta lo que conoce por su trabajo o su familia.`,
    ],
    produccion: [
      (t) =>
        `Elaboramos una línea de tiempo o un organizador gráfico de ${t} y lo explicamos al grupo.`,
      (t) => `Preparamos un glosario ilustrado de ${t} para consultarlo durante el módulo.`,
    ],
    hacer: (t) => `Organiza en un esquema propio lo esencial de ${t}.`,
  },
  idioma: {
    practica: [
      (t) =>
        `Escuchamos y repetimos frases y vocabulario de ${t} en situaciones reales del oficio.`,
      (t) => `Representamos en parejas un diálogo corto de ${t}, como el que se da en el trabajo.`,
    ],
    produccion: [
      (t) => `Preparamos y presentamos un diálogo o una ficha bilingüe de ${t} útil en el trabajo.`,
      (t) => `Elaboramos tarjetas de vocabulario de ${t} con su uso en una frase del oficio.`,
    ],
    hacer: (t) => `Usa el vocabulario y las expresiones de ${t} en un diálogo de trabajo.`,
  },
  oficio: {
    practica: [
      (t, c) =>
        `Partimos de lo que ya sabemos sobre ${t}: cada participante cuenta cómo lo resuelve en su trabajo o en su casa, y lo comparamos en ${c.lugar}.`,
      (t, c) =>
        `Observamos en ${c.lugar} una demostración de ${t} y anotamos los pasos, las herramientas y los cuidados.`,
    ],
    produccion: [
      (t, c) =>
        `${mayus(c.verbo)} lo trabajado en ${t} y presentamos ${c.evidencia}, registrando el procedimiento seguido.`,
      (t, c) =>
        `${mayus(c.verbo)} ${t} en ${c.lugar} paso a paso y evaluamos ${c.evidencia} con una lista de cotejo.`,
    ],
    hacer: (t) => `Aplica ${t} en la práctica, con la técnica y el cuidado que exige.`,
  },
}

/**
 * Los cuatro momentos de UNA unidad temática, en el orden del documento del
 * centro: Práctica · Teoría · Valoración · Producción.
 *
 * La Teoría nombra los contenidos mínimos de la unidad cuando los hay: son lo
 * que el Plan y Programa manda estudiar, y decir «los conceptos que exige» con
 * la lista al lado era dejar la columna hablando sola.
 *
 * La Valoración pregunta siempre qué se aprendió: `validarCoherenciaArea` lo
 * exige como criterio metacognitivo y lo marca en rojo si falta.
 */
export function momentosDeUnidad(tituloUnidad, carrera, minimos = '') {
  const t = temaDeUnidad(tituloUnidad)
  const c = PERFIL_CARRERA[carrera] ?? POR_DEFECTO
  if (!t) return { practica: '', teoria: '', valoracion: '', produccion: '' }
  const p = PLANTILLAS[familiaDeUnidad(tituloUnidad)]
  const v = variante(tituloUnidad, 2)
  const lista = enumerar(minimos)
  return contraer({
    practica: p.practica[v](t, c),
    teoria: lista
      ? `Estudiamos ${t} —${lista}— con el texto de apoyo y las orientaciones del facilitador, precisando conceptos y procedimientos.`
      : `Estudiamos ${t} con el texto de apoyo y las orientaciones del facilitador, precisando los conceptos y los procedimientos que exige.`,
    valoracion: `Reflexionamos sobre la utilidad de ${t} en nuestro trabajo y en la comunidad, y nos preguntamos qué aprendimos en esta unidad y cómo lo aprendimos.`,
    produccion: p.produccion[v](t, c),
  })
}

// El lugar de la carrera llega con su artículo («el taller eléctrico») y cae
// detrás de «de» o «a»: «un caso real de el taller» no se escribe.
function contraer(momentos) {
  const out = {}
  for (const [k, v] of Object.entries(momentos))
    out[k] = v.replace(/\bde el\b/g, 'del').replace(/\ba el\b/g, 'al')
  return out
}

/** Los materiales que pide una unidad: los del taller de su carrera. */
export function recursosDeUnidad(carrera) {
  return (PERFIL_CARRERA[carrera] ?? POR_DEFECTO).recursos
}

/**
 * Los criterios de UNA unidad, por dimensión. En EPJA son cuatro: DECIDIR tiene
 * sus propios 10 puntos (RM 0183/2024, art. 13), a diferencia del PDC de
 * Educación Regular.
 *
 * SABER nombra los contenidos mínimos y HACER sale de la familia de la unidad:
 * «Aplica la Ley 2492 en la práctica, con la técnica que exige» no se puede
 * evaluar; «Aplica la Ley 2492 a un caso de su oficio, citando el artículo», sí.
 */
export function criteriosDeUnidad(tituloUnidad, minimos = '') {
  const t = temaDeUnidad(tituloUnidad)
  if (!t) return ''
  const lista = enumerar(minimos)
  const hacer = PLANTILLAS[familiaDeUnidad(tituloUnidad)].hacer(t)
  return [
    `SER: Participa con responsabilidad y respeto en el trabajo sobre ${t}.`,
    lista
      ? `SABER: Explica los contenidos de ${t}: ${lista}.`
      : `SABER: Explica los conceptos y procedimientos de ${t}.`,
    `HACER: ${hacer}`,
    `DECIDIR: Decide cómo emplear ${t} en su trabajo o emprendimiento, asumiendo las consecuencias de su decisión.`,
  ].join('\n')
}

/**
 * Una línea del desglose, ya clasificada por su numeración.
 *
 * El catálogo guarda el desglose oficial como viñetas jerárquicas, tal como las
 * imprime el PDF de Planes y Programas:
 *
 *   • 1. DESARROLLO PRENATAL          ← unidad temática (nivel 1)
 *   • 1.1. La fecundación…            ← contenido mínimo  (nivel 2)
 *   • 1.3.1. Socio-ambientales.       ← contenido mínimo  (nivel 3)
 *
 * `nivel 0` es una línea sin numerar: el título del módulo, que encabeza el
 * contenido de cada semana.
 */
function analizarLinea(linea) {
  const sinVineta = String(linea)
    .replace(/^[•·*•-]\s*/, '')
    .trim()
  const m = sinVineta.match(/^(\d+(?:\.\d+)*)\.?\s+(.+)$/)
  if (!m) return { nivel: 0, texto: sinVineta }
  return { nivel: m[1].split('.').length, texto: m[2].trim() }
}

/**
 * Las unidades temáticas del plan, ya listas para una fila cada una.
 *
 * EL CATÁLOGO GUARDA EL DESGLOSE EN DOS FORMATOS, y hay que entender los dos:
 *
 *   · «Unidad temática N° 1. Título :: subtema | subtema» — como lo dan las
 *     Guías de Trabajo. Sólo cuatro módulos de Gastronomía llegaron así.
 *   · Viñetas numeradas — como lo imprime el PDF de Planes y Programas, que es
 *     de donde salieron las 20 carreras técnicas y las 4 humanísticas.
 *
 * Entender sólo el primero costaba caro y en silencio: **23 de las 24 áreas de
 * CEA** caían al respaldo de una fila por módulo, con la columna «Contenidos
 * mínimos» EN BLANCO, aunque el desglose estuviera entero en la base. Se vio en
 * una demostración de Parvularia: pocos temas y un hueco vacío en el documento.
 *
 * Si un módulo no trae desglose —EMERGENTE y MODALIDADES DE GRADUACIÓN no lo
 * llevan: los define el centro— se usa el propio módulo como única fila, que es
 * mejor que dejar la tabla vacía.
 */
export function unidadesDelPlan(area) {
  const carrera = area?.area
  const filas = []
  const agregar = (titulo, contenidosMinimos) =>
    filas.push({
      titulo: titulo.trim(),
      contenidosMinimos,
      momentos: momentosDeUnidad(titulo, carrera, contenidosMinimos),
      recursos: recursosDeUnidad(carrera),
      criterios: criteriosDeUnidad(titulo, contenidosMinimos),
    })

  for (const s of area?.semanas ?? []) {
    const lineas = String(s?.contenido || '')
      .split('\n')
      .map((x) => x.trim())
      .filter(Boolean)
    if (lineas.length === 0) continue

    // 1) Formato de la Guía de Trabajo: la unidad a la izquierda del `::` y sus
    //    contenidos mínimos a la derecha, separados por `|`.
    const deGuia = lineas.filter((x) => /^Unidad tem[áa]tica/i.test(x))
    if (deGuia.length > 0) {
      for (const linea of deGuia) {
        const [u, desglose = ''] = linea.split(' :: ')
        agregar(
          u,
          desglose
            .split('|')
            .map((x) => x.trim())
            .filter(Boolean)
            .join('\n'),
        )
      }
      continue
    }

    // 2) Formato oficial en viñetas: cada línea de primer nivel abre una unidad
    //    y las de nivel inferior son SUS contenidos mínimos. La primera línea
    //    —el título del módulo— no se numera y por eso no abre unidad.
    const analizadas = lineas.map(analizarLinea)
    const unidades = []
    for (const l of analizadas) {
      if (l.nivel === 1) {
        // Algunas unidades llegaron del PDF con su desglose pegado en la misma
        // línea («BOBINADOS… 3.1 Definición - Tipos de devanados - Cálculo…»):
        // sin separarlo, el título ocupaba tres renglones y los mínimos, ninguno.
        const [titulo, ...resto] = l.texto.split(/\s+(?=\d+\.\d+\.?\s)/)
        const minimos = resto
          .map((x) => x.replace(/^\d+\.\d+\.?\s+/, ''))
          .flatMap((x) => x.split(/\s+-\s+/))
          .map((x) => x.trim())
          .filter(Boolean)
        unidades.push({ titulo, minimos })
      } else if (l.nivel >= 2 && unidades.length > 0)
        unidades[unidades.length - 1].minimos.push(l.texto)
    }
    if (unidades.length > 0) {
      for (const u of unidades) agregar(u.titulo, u.minimos.join('\n'))
      continue
    }

    // 3) Sin desglose: el módulo entero es la fila y la columna de contenidos
    //    mínimos queda para que la complete el facilitador.
    agregar(lineas[0], '')
  }
  return filas
}
