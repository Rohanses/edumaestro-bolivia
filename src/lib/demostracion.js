/**
 * El proyecto de demostración de fin de trimestre (pedido del usuario,
 * 02-10-2026).
 *
 * POR QUÉ. La demostración de Educación Física —como el concierto de Música o
 * la feria de otras áreas— se prepara durante unas 8 clases en los dos meses
 * previos, y esos ensayos no figuraban en ningún plan: «comen» clases. Aquí se
 * planifican como lo que son: el PRODUCTO del último PDC del trimestre, armado
 * con los fundamentos que el curso ya aprendió (bote, pase, voleo, giros) al
 * ritmo de la música. No es una sección del PDC —el Art. 5 de la RM 0001/2026
 * quitó el proyecto socioproductivo del PDC; las actividades de la escuela van
 * al POA—: es la forma de que el PDC del aula absorba esa actividad.
 *
 * Pensado para niños y para estudiantes con necesidades educativas: poco
 * material nuevo, mucha repetición (los bloques se repiten), una versión fácil
 * de cada movimiento y roles para que todos estén en escena.
 *
 * proyecto = { id, nombre, fecha, cursoIds, estilo, minutos, ensayos, cancion }
 */

/** Cada movimiento dura una «frase» de 8 tiempos. */
const f = (texto, facil) => ({ texto, facil })

/**
 * Los estilos, con sus bloques. Cada bloque son 4 movimientos de 8 tiempos y
 * cada movimiento se hace DOS veces seguidas (8 + 8): 64 tiempos, unos 32
 * segundos a 120 por minuto. Repetir es lo que permite a un niño —y a uno con
 * discapacidad intelectual— alcanzar al grupo en la segunda vuelta.
 */
export const ESTILOS = [
  {
    id: 'basquet',
    nombre: 'Rítmica con balón de básquet',
    material: 'Un balón de básquet por estudiante (o uno cada dos, alternando)',
    bpm: '110 a 120',
    bloques: {
      A: {
        nombre: 'Bote en el lugar',
        formacion: 'filas',
        frases: [
          f(
            '8 botes con la mano derecha, uno por tiempo',
            'Sostener el balón y bajarlo y subirlo al ritmo',
          ),
          f('8 botes con la mano izquierda', 'Pasar el balón de una mano a la otra al ritmo'),
          f('Bote alternando manos: derecha, izquierda', 'Balón al pecho y arriba, alternando'),
          f('4 botes bajos agachados y 4 de pie', 'Agacharse y pararse con el balón en las manos'),
        ],
      },
      B: {
        nombre: 'Pases en parejas',
        formacion: 'columnas',
        frases: [
          f('Pase de pecho cada 2 tiempos (4 pases)', 'Pase rodado por el suelo cada 2 tiempos'),
          f('Pase con bote cada 2 tiempos', 'Pase de pecho corto, a un paso'),
          f(
            'Pase por encima de la cabeza cada 4 tiempos y aplauso',
            'Mostrar el balón arriba y aplaudir',
          ),
          f('Cambio de lugar con la pareja en 8 tiempos', 'Girar en el lugar con el balón'),
        ],
      },
      C: {
        nombre: 'Bote con desplazamiento y giros',
        formacion: 'circulo',
        frases: [
          f(
            '8 botes caminando hacia el centro del círculo',
            'Caminar al centro con el balón en las manos',
          ),
          f('8 botes caminando hacia atrás', 'Volver caminando con el balón'),
          f(
            'Giro completo en 4 tiempos botando y 4 botes en el lugar',
            'Giro con el balón en el pecho',
          ),
          f(
            'Ola: el balón arriba uno tras otro alrededor del círculo',
            'Igual: balón arriba cuando le toca',
          ),
        ],
      },
    },
    final: 'Todos con el balón arriba en la formación en V y saludo al público.',
  },
  {
    id: 'voley',
    nombre: 'Rítmica con balón de vóley',
    material: 'Un balón de vóley o liviano por estudiante',
    bpm: '100 a 115',
    bloques: {
      A: {
        nombre: 'El balón y el cuerpo',
        formacion: 'filas',
        frases: [
          f('Balón arriba (voleo simulado) en 4 y abajo en 4', 'Igual, más lento: arriba en 8'),
          f(
            'Círculos con el balón alrededor de la cintura',
            'Balón de una mano a la otra adelante',
          ),
          f(
            'Antebrazos: posición y golpe simulado cada 2 tiempos',
            'Posición de antebrazos y aplauso',
          ),
          f(
            'Autopase de voleo y atrapar, cada 4 tiempos',
            'Lanzar suave y atrapar, cada 4 tiempos',
          ),
        ],
      },
      B: {
        nombre: 'Voleo en parejas',
        formacion: 'columnas',
        frases: [
          f(
            'Lanzar a la pareja y que devuelva con voleo, cada 4 tiempos',
            'Lanzar y atrapar en parejas',
          ),
          f('Pase de antebrazo a la pareja, cada 4 tiempos', 'Pase rodado por el suelo'),
          f('Cambio de lugar con la pareja en 8 tiempos', 'Girar en el lugar con el balón'),
          f('Balón arriba con la pareja, manos juntas, en 8 tiempos', 'Igual'),
        ],
      },
      C: {
        nombre: 'Rotación por zonas',
        formacion: 'damero',
        frases: [
          f('Rotar una zona en 8 tiempos, con el balón en las manos', 'Igual, caminando'),
          f('Saque bajo simulado en 4 y pose en 4', 'Pose con el balón arriba'),
          f('Rotar otra zona y voleo simulado', 'Rotar caminando'),
          f('Todos al centro en 8 tiempos', 'Igual'),
        ],
      },
    },
    final: 'Balones arriba en círculo y saludo al público.',
  },
  {
    id: 'aerobicos',
    nombre: 'Aeróbicos y gimnasia rítmica',
    material: 'Sólo música; si hay, pompones o pañuelos de colores',
    bpm: '120 a 128',
    bloques: {
      A: {
        nombre: 'Paso básico y brazos',
        formacion: 'filas',
        frases: [
          f('Marcha en el lugar con brazos arriba y abajo', 'Marcha con aplausos'),
          f('Paso lateral (paso y junto) con brazos al frente', 'Paso lateral sin brazos'),
          f('Rodilla arriba alternando, con palmada bajo la rodilla', 'Marcha alta'),
          f('Paso cruzado a la derecha 4 tiempos y a la izquierda 4', 'Paso lateral'),
        ],
      },
      B: {
        nombre: 'Saltos y figuras',
        formacion: 'damero',
        frases: [
          f('Saltos abriendo y cerrando piernas y brazos', 'Abrir y cerrar brazos sin saltar'),
          f('Media vuelta en 4 tiempos y 4 de marcha', 'Media vuelta caminando'),
          f('Patada al frente alternando', 'Toque del pie al frente'),
          f('Figura: brazos en V en el 8 y quietos', 'Igual'),
        ],
      },
      C: {
        nombre: 'Desplazamientos',
        formacion: 'circulo',
        frases: [
          f('Todos al centro en 8 tiempos levantando los brazos', 'Igual, caminando'),
          f('Volver al círculo en 8 tiempos', 'Igual'),
          f('Círculo girando a la derecha tomados de las manos', 'Igual'),
          f('Ola de brazos alrededor del círculo', 'Igual: brazos arriba cuando le toca'),
        ],
      },
    },
    final: 'Formación en V, brazos arriba en el último tiempo y saludo.',
  },
  {
    id: 'aros-cintas',
    nombre: 'Con aros o cintas',
    material: 'Un aro o una cinta (de papel crepé en un palito) por estudiante',
    bpm: '100 a 115',
    bloques: {
      A: {
        nombre: 'Movimientos con el elemento',
        formacion: 'filas',
        frases: [
          f(
            'Cinta: círculos grandes al frente / Aro: girar en la mano',
            'Mover el elemento de lado a lado',
          ),
          f(
            'Cinta: serpiente en el suelo / Aro: pasar el cuerpo por dentro',
            'Elemento arriba y abajo',
          ),
          f('Cinta: espiral arriba / Aro: rodarlo y atraparlo', 'Mover el elemento arriba'),
          f('Pose con el elemento en el 8', 'Igual'),
        ],
      },
      B: {
        nombre: 'Parejas y figuras',
        formacion: 'columnas',
        frases: [
          f('Espejo con la pareja: uno guía y el otro copia', 'Igual, más lento'),
          f('Cambiar de lugar con la pareja sin chocar los elementos', 'Girar en el lugar'),
          f('Formar un arco juntando los elementos con la pareja', 'Igual'),
          f('Pose en parejas en el 8', 'Igual'),
        ],
      },
      C: {
        nombre: 'Rueda',
        formacion: 'circulo',
        frases: [
          f('Caminar en círculo moviendo el elemento', 'Igual'),
          f('Todos al centro con el elemento arriba', 'Igual'),
          f('Volver abriendo el círculo', 'Igual'),
          f('Ola con el elemento alrededor del círculo', 'Igual'),
        ],
      },
    },
    final: 'Todos con el elemento arriba formando una flor (círculo) y saludo.',
  },
]

export const estiloPorId = (id) => ESTILOS.find((e) => e.id === id) ?? ESTILOS[0]

/**
 * El orden de los bloques según cuánto dura la presentación. Se REPITE mucho a
 * propósito: un niño aprende un bloque y lo usa dos veces; tres bloques nuevos
 * bastan para tres minutos.
 */
const ORDEN = {
  2: ['entrada', 'A', 'B', 'A', 'final'],
  3: ['entrada', 'A', 'B', 'C', 'A', 'B', 'final'],
  4: ['entrada', 'A', 'B', 'C', 'A', 'B', 'C', 'A', 'final'],
}

/** La coreografía: sección por sección, con sus frases y su formación. */
export function armarCoreografia({ estilo, minutos = 3 }) {
  const e = estiloPorId(estilo)
  const orden = ORDEN[minutos] ?? ORDEN[3]
  let tiempo = 0
  const vistos = new Set()
  return orden.map((parte) => {
    const desde = tiempo
    if (parte === 'entrada') {
      tiempo += 16
      return {
        parte: 'Entrada',
        nombre: 'Entrada',
        formacion: 'filas',
        frases: [
          f(
            'Entrar caminando al ritmo hasta su lugar (16 tiempos)',
            'Entrar de la mano de su pareja guía',
          ),
        ],
        desde,
        repite: false,
      }
    }
    if (parte === 'final') {
      tiempo += 16
      return {
        parte: 'Final',
        nombre: 'Figura final y saludo',
        formacion: 'v',
        frases: [f(e.final, 'Igual, en su lugar de siempre')],
        desde,
        repite: false,
      }
    }
    const b = e.bloques[parte]
    const repite = vistos.has(parte)
    vistos.add(parte)
    tiempo += 64
    return { parte, nombre: b.nombre, formacion: b.formacion, frases: b.frases, desde, repite }
  })
}

/** Segundos de una coreografía al tempo dado: un tiempo = 60/bpm segundos. */
export const segundosDe = (coreografia, bpm = 120) =>
  Math.round(
    (coreografia.reduce((s, x) => s + (x.parte === 'Entrada' || x.parte === 'Final' ? 16 : 64), 0) *
      60) /
      bpm,
  )

/**
 * Qué se hace en cada ensayo. Pensado para 8: los bloques se aprenden de a
 * uno, cada ensayo repasa lo anterior, y los dos últimos son generales. Con
 * menos clases se juntan; con más, se repasa.
 */
const PLAN_ENSAYOS = [
  {
    objetivo: 'La música y el conteo',
    pasos: [
      'Escuchar la canción y marcar el pulso con palmas.',
      'Contar en voz alta de 1 a 8 con la música; el 1 se marca con una palmada fuerte.',
      'Aprender la entrada y el lugar de cada uno en las filas.',
    ],
  },
  {
    objetivo: 'Bloque A',
    pasos: [
      'Repasar la entrada.',
      'Aprender las 4 frases del bloque A, de a una, sin música y luego con música.',
    ],
  },
  {
    objetivo: 'Bloque B',
    pasos: ['Repasar entrada y bloque A.', 'Aprender el bloque B y su formación.'],
  },
  {
    objetivo: 'Bloque C',
    pasos: ['Repasar A y B.', 'Aprender el bloque C y su formación.'],
  },
  {
    objetivo: 'Cambios de formación',
    pasos: [
      'Practicar los traslados entre formaciones en 8 tiempos, sin balón.',
      'Marcar en el piso (tiza) el lugar de cada uno en cada formación.',
    ],
  },
  {
    objetivo: 'Todo de corrido',
    pasos: [
      'La coreografía completa con música, dos veces.',
      'Corregir los dos momentos que más fallan.',
    ],
  },
  {
    objetivo: 'Ensayo general',
    pasos: [
      'Con el material, el vestuario y la entrada como será el día.',
      'Ensayar también qué hacer si se cae un balón: se recoge y se sigue.',
    ],
  },
  {
    objetivo: 'Ensayo en el lugar de la demostración',
    pasos: [
      'En el patio o escenario real, con el orden de salida.',
      'Una pasada completa y despedida: no se cambia nada nuevo.',
    ],
  },
]

/**
 * Las clases de ensayo: las últimas `cuantos` clases del curso antes de la
 * demostración, dentro de los dos meses previos.
 *
 * @param fechas las clases del curso (ISO), en cualquier orden
 */
export function ensayosDelProyecto({ fechas = [], fecha, cuantos = 8, dias = 63 }) {
  if (!fecha) return []
  const desde = new Date(`${fecha}T12:00:00`)
  desde.setDate(desde.getDate() - dias)
  const inicio = desde.toISOString().slice(0, 10)
  const elegidas = [...new Set(fechas)]
    .filter((x) => x < fecha && x >= inicio)
    .sort()
    .slice(-cuantos)
  // Con menos clases, el plan se comprime: se reparten los 8 pasos en las que haya.
  return elegidas.map((f2, i) => {
    const a = Math.floor((i * PLAN_ENSAYOS.length) / elegidas.length)
    const b = Math.max(a + 1, Math.floor(((i + 1) * PLAN_ENSAYOS.length) / elegidas.length))
    const tramo = PLAN_ENSAYOS.slice(a, b)
    return {
      numero: i + 1,
      fecha: f2,
      objetivo: tramo.map((t) => t.objetivo).join(' + '),
      pasos: tramo.flatMap((t) => t.pasos),
    }
  })
}

/**
 * Cómo participa cada estudiante con necesidades: todos en escena, con su
 * lugar fijo, su pareja guía y la versión fácil cuando hace falta.
 */
const INCLUSION = [
  [
    /intelectual/i,
    'Pareja guía a su lado, versión fácil de cada movimiento y un ensayo extra de su bloque.',
  ],
  [
    /mental|psiqu/i,
    'Lugar fijo en todas las formaciones, salida tranquila acordada si se siente mal y ensayo en el lugar real antes del día.',
  ],
  [
    /multiple|múltiple/i,
    'Lugar fijo, pareja guía y versión fácil; el grupo se mueve a su alrededor en los traslados.',
  ],
  [
    /fisica|física|motor/i,
    'Lugar fijo al frente o al centro; hace los movimientos de brazos y del balón, y el grupo se desplaza a su alrededor.',
  ],
  [/visual/i, 'Lugar fijo con una referencia que pueda tocar, pareja guía y conteo en voz alta.'],
  [/auditiva/i, 'Al frente, donde vea al maestro marcar el conteo con los dedos o un pañuelo.'],
  [
    /\bTEA\b|autis/i,
    'Mismo lugar y misma pareja en todos los ensayos, aviso antes de cada cambio y ensayo previo en el lugar real; volumen moderado.',
  ],
  [/TDAH/i, 'Rol activo: marca el conteo o abre la entrada; frases cortas y pausas de movimiento.'],
  [
    /dificultad|aprendizaje|dislex|discalcul|lenguaje/i,
    'Cartel con dibujos de la secuencia a la vista y pareja guía en los cambios.',
  ],
  [/talento/i, 'Rol de líder de su fila o una parte de solista.'],
]

export function apoyoEnLaDemostracion(necesidad) {
  const t = String(necesidad ?? '')
  return (
    INCLUSION.find(([re]) => re.test(t))?.[1] ??
    'Lugar fijo, pareja guía y versión fácil cuando la necesite.'
  )
}

/** La rúbrica de la demostración, en las dimensiones del PDC. */
export const RUBRICA = [
  {
    dimension: 'Ser',
    criterio: 'Coopera con su grupo y respeta los acuerdos de los ensayos',
    niveles: ['Necesita que se lo recuerden', 'Coopera casi siempre', 'Coopera y ayuda a otros'],
  },
  {
    dimension: 'Saber',
    criterio: 'Cuenta los tiempos y conoce el orden de la coreografía',
    niveles: [
      'Se pierde sin ayuda',
      'Sigue el orden con alguna ayuda',
      'Sabe el orden y lo explica',
    ],
  },
  {
    dimension: 'Hacer',
    criterio: 'Ejecuta los movimientos al ritmo, coordinado con su grupo',
    niveles: ['Fuera de ritmo la mayor parte', 'Al ritmo en la mayoría', 'Al ritmo y sincronizado'],
  },
  {
    dimension: 'Hacer',
    criterio: 'Usa el material y cambia de formación a tiempo',
    niveles: ['Necesita ayuda', 'Casi siempre a tiempo', 'Siempre a tiempo'],
  },
]

/** Lo que se lleva el día de la demostración. */
export function listaDelDia(estilo) {
  const e = estiloPorId(estilo)
  return [
    `Material: ${e.material}, más 2 de repuesto.`,
    'La música en dos equipos (celular y memoria) y un parlante con batería cargada.',
    'Vestuario acordado con las familias una semana antes.',
    'Orden de salida de los cursos y quién avisa a cada uno.',
    'Agua para todos y un lugar a la sombra para esperar.',
    'Un adulto responsable por curso.',
  ]
}

/** Para escribir en el PDC del mes de la demostración. */
export function paraElPdc({ estilo, nombre, fecha }) {
  const e = estiloPorId(estilo)
  const dd = String(fecha ?? '')
    .split('-')
    .reverse()
    .slice(0, 2)
    .join('/')
  return {
    producto: `${nombre || `Demostración: ${e.nombre.toLowerCase()}`}, presentada el ${dd}.`,
    criterios: RUBRICA.map((r) => `${r.dimension}: ${r.criterio}.`),
  }
}

export const FORMACIONES = {
  filas: 'Filas',
  columnas: 'Dos columnas enfrentadas (parejas)',
  circulo: 'Círculo',
  damero: 'Damero (en zigzag)',
  v: 'En V',
}
