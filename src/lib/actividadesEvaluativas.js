import { areasDePDC } from './evaluacion.js'

/**
 * ACTIVIDADES EVALUATIVAS por tema (10–15 por tema), derivadas del PDC con
 * plantillas (sin IA): combinan el tema (título de los contenidos puestos en
 * las semanas) con los criterios Saber/Hacer del plan. Cubren las cuatro
 * dimensiones del MESCP (Ser · Saber · Hacer · Decidir). Funciones puras.
 *
 * Se usan en dos documentos:
 *  - Guía del maestro: tabla con dimensión y tipo de cada actividad.
 *  - Cuadernillo del estudiante: numerado, imprimible, con espacio para responder.
 */

export const ACTIVIDADES_MIN = 10
export const ACTIVIDADES_MAX = 15

const ORDEN_DIMENSION = { Saber: 0, Hacer: 1, Ser: 2, Decidir: 3 }

// Plantillas base (13): ya vienen ordenadas Saber → Hacer → Ser → Decidir.
const PLANTILLAS = [
  {
    dimension: 'Saber',
    tipo: 'Pregunta abierta',
    enunciado: (t) => `Explica con tus propias palabras qué entiendes por «${t}».`,
  },
  {
    dimension: 'Saber',
    tipo: 'Completar',
    enunciado: (t) => `Completa la frase: «${t} es ____________________________».`,
  },
  {
    dimension: 'Saber',
    tipo: 'Respuesta corta',
    enunciado: (t) => `Escribe tres características o elementos principales de «${t}».`,
  },
  {
    dimension: 'Saber',
    tipo: 'Organizador gráfico',
    enunciado: (t) => `Elabora un mapa conceptual o esquema sobre «${t}» con al menos cinco conceptos.`,
  },
  {
    dimension: 'Saber',
    tipo: 'Verdadero / falso',
    enunciado: (t) =>
      `Escribe dos afirmaciones sobre «${t}»: una verdadera y una falsa. Intercámbialas con un compañero o compañera para identificarlas.`,
  },
  {
    dimension: 'Hacer',
    tipo: 'Ejercicio',
    enunciado: (t) =>
      `Resuelve un ejercicio o ejemplo práctico de «${t}» mostrando el procedimiento paso a paso.`,
  },
  {
    dimension: 'Hacer',
    tipo: 'Relacionar',
    enunciado: (t) =>
      `Relaciona los conceptos de «${t}» con sus definiciones: une con flechas las dos columnas que prepare tu maestra o maestro.`,
  },
  {
    dimension: 'Hacer',
    tipo: 'Producto',
    enunciado: (t) =>
      `Elabora un producto sencillo (afiche, maqueta, resumen o dibujo) que muestre lo que aprendiste sobre «${t}».`,
  },
  {
    dimension: 'Hacer',
    tipo: 'Aplicación',
    enunciado: (t) => `Muestra un ejemplo de «${t}» presente en tu casa, tu escuela o tu comunidad.`,
  },
  {
    dimension: 'Ser',
    tipo: 'Reflexión',
    enunciado: (t) => `Escribe por qué «${t}» es importante para tu vida diaria y para tu comunidad.`,
  },
  {
    dimension: 'Ser',
    tipo: 'Valoración',
    enunciado: (t) =>
      `Comenta cómo trabajaste con tus compañeras y compañeros en las actividades de «${t}»: ¿qué valores practicaste?`,
  },
  {
    dimension: 'Decidir',
    tipo: 'Compromiso',
    enunciado: (t) => `Propón una acción concreta para aplicar «${t}» en tu familia o comunidad.`,
  },
  {
    dimension: 'Decidir',
    tipo: 'Investigación',
    enunciado: (t) =>
      `Escribe dos preguntas que todavía tengas sobre «${t}» y dónde podrías investigar sus respuestas.`,
  },
]

/**
 * Extrae los temas del área en formato documento: cada semana lleva
 * "Título\nDescripción" en `contenido`. Se deduplica por título.
 * → [{ titulo, descripcion }]
 */
export function temasDeArea(area) {
  const vistos = new Set()
  const temas = []
  for (const s of area?.semanas ?? []) {
    const [primera, ...resto] = String(s?.contenido ?? '').split('\n')
    const titulo = primera?.trim()
    if (titulo && !vistos.has(titulo)) {
      vistos.add(titulo)
      temas.push({ titulo, descripcion: resto.join(' ').trim() })
    }
  }
  return temas
}

/**
 * Genera las actividades de UN tema (13 de plantilla + hasta 2 ancladas a los
 * criterios Saber/Hacer del PDC, rotando por tema para no repetirlas).
 * Siempre devuelve entre ACTIVIDADES_MIN y ACTIVIDADES_MAX ítems, numerados.
 */
export function actividadesDeTema(tema, { criterios, indiceTema = 0 } = {}) {
  const titulo = typeof tema === 'string' ? tema : tema?.titulo || ''
  const items = PLANTILLAS.map((p) => ({
    dimension: p.dimension,
    tipo: p.tipo,
    enunciado: p.enunciado(titulo),
  }))

  // Los criterios del PDC ya están redactados como acciones evaluables:
  // se incorporan tal cual, uno de Saber y uno de Hacer por tema (rotando).
  const saber = (criterios?.saber ?? []).filter(Boolean)
  const hacer = (criterios?.hacer ?? []).filter(Boolean)
  if (saber.length > 0) {
    items.push({
      dimension: 'Saber',
      tipo: 'Criterio del PDC',
      enunciado: saber[indiceTema % saber.length],
    })
  }
  if (hacer.length > 0) {
    items.push({
      dimension: 'Hacer',
      tipo: 'Criterio del PDC',
      enunciado: hacer[indiceTema % hacer.length],
    })
  }

  return items
    .sort((a, b) => ORDEN_DIMENSION[a.dimension] - ORDEN_DIMENSION[b.dimension])
    .slice(0, ACTIVIDADES_MAX)
    .map((it, i) => ({ n: i + 1, ...it }))
}

/** Actividades de todas las áreas del PDC → [{ area, temas: [{ tema, items }] }]. */
export function actividadesDePDC(pdc) {
  return areasDePDC(pdc)
    .map((a) => ({
      area: a.area,
      temas: temasDeArea(a).map((tema, i) => ({
        tema: tema.titulo,
        items: actividadesDeTema(tema, { criterios: a.criterios, indiceTema: i }),
      })),
    }))
    .filter((a) => a.temas.length > 0)
}

/** ¿El PDC tiene al menos un tema del que derivar actividades? */
export function tieneTemas(pdc) {
  return areasDePDC(pdc).some((a) => temasDeArea(a).length > 0)
}
