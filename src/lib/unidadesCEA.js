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
    recursos: 'Material didáctico, cuentos y juegos, rincones de aprendizaje, fichas de observación',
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
 * Los cuatro momentos de UNA unidad temática, en el orden del documento del
 * centro: Práctica · Teoría · Valoración · Producción.
 *
 * La Valoración pregunta siempre qué se aprendió: `validarCoherenciaArea` lo
 * exige como criterio metacognitivo y lo marca en rojo si falta.
 */
export function momentosDeUnidad(tituloUnidad, carrera) {
  const t = temaDeUnidad(tituloUnidad)
  const c = PERFIL_CARRERA[carrera] ?? POR_DEFECTO
  if (!t) return { practica: '', teoria: '', valoracion: '', produccion: '' }
  return {
    practica: `Partimos de lo que ya sabemos sobre ${t}: cada participante cuenta cómo lo resuelve en su trabajo o en su casa, y lo comparamos en ${c.lugar}.`,
    teoria: `Estudiamos ${t} con el texto de apoyo y las orientaciones del facilitador, precisando los conceptos y los procedimientos que exige.`,
    valoracion: `Reflexionamos sobre la utilidad de ${t} en nuestro trabajo y en la comunidad, y nos preguntamos qué aprendimos en esta unidad y cómo lo aprendimos.`,
    produccion: `${c.verbo.charAt(0).toUpperCase() + c.verbo.slice(1)} lo trabajado en ${t} y presentamos ${c.evidencia}, registrando el procedimiento seguido.`,
  }
}

/** Los materiales que pide una unidad: los del taller de su carrera. */
export function recursosDeUnidad(carrera) {
  return (PERFIL_CARRERA[carrera] ?? POR_DEFECTO).recursos
}

/**
 * Los criterios de UNA unidad, por dimensión. En EPJA son cuatro: DECIDIR tiene
 * sus propios 10 puntos (RM 0183/2024, art. 13), a diferencia del PDC de
 * Educación Regular.
 */
export function criteriosDeUnidad(tituloUnidad) {
  const t = temaDeUnidad(tituloUnidad)
  if (!t) return ''
  return [
    `SER: Participa con responsabilidad y respeto en el trabajo sobre ${t}.`,
    `SABER: Explica los conceptos y procedimientos de ${t}.`,
    `HACER: Aplica ${t} en la práctica, con la técnica y el cuidado que exige.`,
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
  const sinVineta = String(linea).replace(/^[•·*•-]\s*/, '').trim()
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
      momentos: momentosDeUnidad(titulo, carrera),
      recursos: recursosDeUnidad(carrera),
      criterios: criteriosDeUnidad(titulo),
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
      if (l.nivel === 1) unidades.push({ titulo: l.texto, minimos: [] })
      else if (l.nivel >= 2 && unidades.length > 0) unidades[unidades.length - 1].minimos.push(l.texto)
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
