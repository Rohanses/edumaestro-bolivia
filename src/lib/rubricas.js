/**
 * Rúbricas para evaluar el HACER (parte 3c, 08-11-2026).
 *
 * POR QUÉ. Una maqueta o una exposición se califican «a ojo» y la nota cuesta
 * justificarla ante la familia o la dirección. Una rúbrica dice antes qué se
 * mira y cuánto vale cada cosa. Se imprime (la hoja de criterios y una
 * planilla del curso para marcar en el aula) y crea el trabajo de Hacer con
 * puntaje en los cursos, así la nota entra por «Evaluar la clase» como
 * cualquier otra (lib/trabajosCuaderno.js). No hay tabla nueva: la rúbrica
 * viaja dentro del trabajo (`trabajo.rubrica`).
 *
 * Tres niveles, los mismos de la valoración que el maestro ya usa en el
 * cuaderno: Logrado, En proceso, Inicio.
 */
import { agregarTrabajo } from './trabajosCuaderno.js'
import { ponerNota } from './notasDeClase.js'

export const NIVELES = [
  { id: 'L', etiqueta: 'Logrado', parte: 1 },
  { id: 'EP', etiqueta: 'En proceso', parte: 0.6 },
  { id: 'I', etiqueta: 'Inicio', parte: 0.3 },
]
export const MAX_CRITERIOS = 6
export const MAX_PUNTOS_CRITERIO = 20

/**
 * Los puntos de un nivel en un criterio (enteros: en papel se suman a mano).
 * Inicio va hacia abajo para que no empate con En proceso en un criterio de 2.
 */
export function puntosDeNivel(puntos, nivel) {
  const p = Math.max(0, Number(puntos) || 0)
  const parte = NIVELES.find((n) => n.id === nivel)?.parte ?? 0
  return nivel === 'I' ? Math.floor(p * parte) : Math.round(p * parte)
}

export const pts = (n) => `${n} ${n === 1 ? 'pto' : 'ptos'}`

/** Sobre cuánto se califica: la suma de los criterios. */
export const totalRubrica = (rubrica) =>
  (rubrica?.criterios ?? []).reduce((s, c) => s + Math.max(0, Number(c.puntos) || 0), 0)

const c = (texto, puntos, L, EP, I) => ({ texto, puntos, niveles: { L, EP, I } })

/** Rúbricas listas para los productos del Hacer más comunes. Se editan a gusto. */
export const PLANTILLAS_RUBRICA = [
  {
    id: 'maqueta',
    titulo: 'Maqueta',
    criterios: [
      c(
        'Representa el tema',
        3,
        'Muestra todas las partes del tema y bien ubicadas.',
        'Muestra la mayoría de las partes; alguna falta o está mal ubicada.',
        'Muestra pocas partes del tema.',
      ),
      c(
        'Rótulos y explicación',
        3,
        'Cada parte tiene su nombre y explica para qué sirve.',
        'Tiene nombres, pero explica poco.',
        'Sin nombres o con nombres equivocados.',
      ),
      c(
        'Materiales y cuidado',
        2,
        'Usa materiales del entorno o reciclados; firme y prolija.',
        'Se sostiene, pero con descuidos.',
        'Se desarma o está muy descuidada.',
      ),
      c(
        'Presentación oral',
        2,
        'Explica su maqueta con sus palabras y responde preguntas.',
        'Explica leyendo o con ayuda.',
        'No logra explicarla.',
      ),
    ],
  },
  {
    id: 'exposicion',
    titulo: 'Exposición',
    criterios: [
      c(
        'Dominio del tema',
        4,
        'Explica con sus palabras, con ejemplos, y responde preguntas.',
        'Explica lo principal, pero lee gran parte.',
        'Lee todo o se queda en blanco.',
      ),
      c(
        'Organización',
        2,
        'Tiene inicio, desarrollo y cierre claros.',
        'Se entiende, pero salta de una idea a otra.',
        'Ideas sueltas, sin orden.',
      ),
      c(
        'Material de apoyo',
        2,
        'Papelógrafo o lámina clara, legible y útil.',
        'Tiene material, pero con mucho texto o poco legible.',
        'Sin material o no ayuda.',
      ),
      c(
        'Voz y postura',
        2,
        'Habla claro, mira al curso, respeta el tiempo.',
        'Se le escucha poco o se pasa del tiempo.',
        'No se le escucha.',
      ),
    ],
  },
  {
    id: 'experimento',
    titulo: 'Experimento o práctica de laboratorio',
    criterios: [
      c(
        'Pregunta e hipótesis',
        2,
        'Escribe qué quiere averiguar y qué cree que pasará.',
        'Escribe una de las dos.',
        'No las escribe.',
      ),
      c(
        'Procedimiento',
        3,
        'Sigue los pasos con orden y cuida la seguridad.',
        'Sigue los pasos con ayuda.',
        'No sigue los pasos.',
      ),
      c(
        'Registro de datos',
        3,
        'Anota lo que observa en tabla o dibujo, con medidas.',
        'Anota, pero incompleto.',
        'No registra.',
      ),
      c(
        'Conclusión',
        2,
        'Compara lo que pasó con su hipótesis y lo explica.',
        'Dice lo que pasó sin explicarlo.',
        'Sin conclusión.',
      ),
    ],
  },
  {
    id: 'afiche',
    titulo: 'Afiche o cartel',
    criterios: [
      c(
        'Mensaje',
        3,
        'El mensaje se entiende de un vistazo y es correcto.',
        'Se entiende, pero con mucho texto o algún error.',
        'No se entiende el mensaje.',
      ),
      c(
        'Imagen y diseño',
        3,
        'Dibujo o imagen que apoya el mensaje; buen uso del espacio.',
        'Tiene imagen, pero no ayuda mucho.',
        'Sin imagen o desordenado.',
      ),
      c(
        'Ortografía y letra',
        2,
        'Sin errores; letra grande y legible.',
        'Pocos errores o letra pequeña.',
        'Muchos errores o ilegible.',
      ),
      c(
        'Creatividad',
        2,
        'Idea propia y original.',
        'Idea conocida, con algún aporte propio.',
        'Copiado.',
      ),
    ],
  },
  {
    id: 'escrito',
    titulo: 'Producción escrita (texto, informe)',
    criterios: [
      c(
        'Contenido',
        4,
        'Responde a la consigna con ideas completas y propias.',
        'Responde en parte o con ideas incompletas.',
        'No responde a la consigna.',
      ),
      c(
        'Estructura',
        2,
        'Título, introducción, desarrollo y cierre.',
        'Falta alguna parte.',
        'Sin estructura.',
      ),
      c(
        'Ortografía y puntuación',
        2,
        'Casi sin errores.',
        'Algunos errores que no impiden entender.',
        'Muchos errores.',
      ),
      c(
        'Presentación',
        2,
        'Limpio, legible y entregado a tiempo.',
        'Legible, con descuidos.',
        'Ilegible o fuera de tiempo.',
      ),
    ],
  },
]

/** Una rúbrica nueva a partir de una plantilla (copia: editarla no cambia la plantilla). */
export function rubricaDesde(id) {
  const p = PLANTILLAS_RUBRICA.find((x) => x.id === id) ?? PLANTILLAS_RUBRICA[0]
  return {
    plantilla: p.id,
    titulo: p.titulo,
    criterios: p.criterios.map((x) => ({ ...x, niveles: { ...x.niveles } })),
  }
}

/** Un criterio en blanco para agregar. */
export const criterioVacio = () => c('', 2, '', '', '')

/** ¿Se puede usar? Título, al menos un criterio, y cada criterio con nombre y puntos. */
export const rubricaLista = (r) =>
  Boolean(String(r?.titulo ?? '').trim()) &&
  (r?.criterios?.length ?? 0) > 0 &&
  r.criterios.length <= MAX_CRITERIOS &&
  r.criterios.every(
    (x) => String(x.texto ?? '').trim() && x.puntos >= 1 && x.puntos <= MAX_PUNTOS_CRITERIO,
  )

/**
 * Crea el trabajo de Hacer con la rúbrica en cada curso elegido, con puntaje
 * sobre el total de la rúbrica.
 * @param destinos [{ cursoId, fecha }]
 * @returns { trabajos, creados: [{ cursoId, id }] } o null
 */
export function crearTrabajoConRubrica(trabajos, destinos = [], rubrica) {
  if (!rubricaLista(rubrica) || !destinos.length) return null
  let acc = trabajos
  const creados = []
  for (const { cursoId, fecha } of destinos) {
    const r = agregarTrabajo(acc, cursoId, {
      titulo: rubrica.titulo.trim(),
      fecha,
      dimension: 'hacer',
      medicion: 'puntaje',
      sobre: totalRubrica(rubrica),
    })
    if (!r) continue
    acc = {
      ...r.trabajos,
      [cursoId]: r.trabajos[cursoId].map((t) => (t.id === r.id ? { ...t, rubrica } : t)),
    }
    creados.push({ cursoId, id: r.id })
  }
  return creados.length ? { trabajos: acc, creados } : null
}

// ── Calificar con la rúbrica en la app (08-11-2026) ──────────────────────────

/**
 * Lo marcado a un estudiante: un nivel por criterio. Vive dentro del trabajo
 * (`trabajo.marcasRubrica[clave] = ['L', 'EP', null…]`), así viaja con el
 * cuaderno y su copia en la cuenta, sin tabla nueva.
 * @returns { niveles, marcados, total, completa }
 */
export function estadoRubrica(trabajo, clave) {
  const criterios = trabajo?.rubrica?.criterios ?? []
  const niveles = criterios.map((_, i) => trabajo?.marcasRubrica?.[clave]?.[i] ?? null)
  const marcados = niveles.filter(Boolean).length
  const total = criterios.reduce(
    (s, c, i) => s + (niveles[i] ? puntosDeNivel(c.puntos, niveles[i]) : 0),
    0,
  )
  return {
    niveles,
    marcados,
    total,
    completa: criterios.length > 0 && marcados === criterios.length,
  }
}

/**
 * Marca (o desmarca, si se toca el mismo) el nivel de un criterio. Cuando
 * todos los criterios del estudiante están marcados, su nota del trabajo es la
 * suma; mientras falte alguno, no tiene nota (media rúbrica no es una nota).
 * @returns { trabajos, notas }
 */
export function marcarRubrica({ trabajos, notas }, cursoId, trabajoId, clave, criterio, nivel) {
  const lista = trabajos?.[cursoId] ?? []
  const trabajo = lista.find((t) => t.id === trabajoId)
  if (!trabajo?.rubrica || !clave) return { trabajos, notas }
  const antes = trabajo.marcasRubrica?.[clave] ?? []
  const niveles = trabajo.rubrica.criterios.map((_, i) =>
    i === criterio ? (antes[i] === nivel ? null : nivel) : (antes[i] ?? null),
  )
  const marcasRubrica = { ...(trabajo.marcasRubrica ?? {}) }
  if (niveles.some(Boolean)) marcasRubrica[clave] = niveles
  else delete marcasRubrica[clave]
  const nuevo = { ...trabajo, marcasRubrica }
  const { completa, total } = estadoRubrica(nuevo, clave)
  return {
    trabajos: { ...trabajos, [cursoId]: lista.map((t) => (t.id === trabajoId ? nuevo : t)) },
    notas: ponerNota(notas, {
      cursoId,
      fecha: trabajo.fecha,
      clave,
      productoId: `trabajo:${trabajo.id}`,
      valor: completa ? total : null,
    }),
  }
}

/** Los trabajos con rúbrica del cuaderno, el más reciente primero. */
export const trabajosConRubrica = (trabajos = {}, cursos = []) =>
  cursos
    .flatMap((curso) =>
      (trabajos?.[curso.id] ?? []).filter((t) => t.rubrica).map((trabajo) => ({ curso, trabajo })),
    )
    .sort((a, b) => String(b.trabajo.fecha).localeCompare(String(a.trabajo.fecha)))
