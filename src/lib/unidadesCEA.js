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

/** «Unidad temática N° 3. Carnes pescados y mariscos» → «carnes pescados y mariscos» */
export function temaDeUnidad(titulo) {
  const limpio = String(titulo || '')
    .replace(/^\s*Unidad\s+tem[áa]tica\s*N°\s*\d+\.?\s*/i, '')
    .trim()
  if (!limpio) return ''
  // En minúscula para que encaje dentro de una frase («…sobre carnes y mariscos»).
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
 * Las unidades temáticas del plan, ya listas para una fila cada una.
 *
 * Se leen de los contenidos elegidos: el catálogo guarda las unidades del módulo
 * en su `descripcion`, una por línea. Si un módulo no las trae —hay módulos sin
 * guía publicada—, se usa el propio módulo como única fila, que es mejor que
 * dejar la tabla vacía.
 */
export function unidadesDelPlan(area) {
  const carrera = area?.area
  const filas = []
  for (const s of area?.semanas ?? []) {
    const lineas = String(s?.contenido || '')
      .split('\n')
      .map((x) => x.trim())
      .filter(Boolean)
    const unidades = lineas.filter((x) => /^Unidad tem[áa]tica/i.test(x))
    for (const linea of unidades.length ? unidades : lineas.slice(0, 1)) {
      // El catálogo guarda «Unidad temática N° 1. Título :: subtema | subtema»:
      // a la izquierda la unidad, a la derecha sus contenidos mínimos, que son
      // los subtítulos de la Guía de Trabajo. Hay unidades sin desglose —la guía
      // no se lo da—, y ahí la columna queda para que la complete el facilitador.
      const [u, desglose = ''] = linea.split(' :: ')
      filas.push({
        titulo: u.trim(),
        contenidosMinimos: desglose
          .split('|')
          .map((x) => x.trim())
          .filter(Boolean)
          .join('\n'),
        momentos: momentosDeUnidad(u, carrera),
        recursos: recursosDeUnidad(carrera),
        criterios: criteriosDeUnidad(u),
      })
    }
  }
  return filas
}
