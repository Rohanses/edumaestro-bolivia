import { areasDePDC, puntosDe } from './evaluacion.js'

/**
 * ACTIVIDADES EVALUATIVAS por tema (10–15), derivadas del PDC con plantillas
 * (sin IA) y con su PUNTAJE según la RM 0001/2026. Funciones puras.
 *
 * POR QUÉ SE REESCRIBIÓ. La primera versión tenía trece plantillas iguales para
 * todo: producían el mismo texto para «Multiplicación» que para «La Guerra del
 * Pacífico» —sólo cambiaba la palabra entre comillas— y le pedían a un niño de
 * 1° de primaria «un mapa conceptual con cinco conceptos». Un documento así se
 * nota de plantilla en cuanto se leen dos temas seguidos.
 *
 * Ahora la batería depende de TRES cosas:
 *   · el ÁREA, por familia (contar y medir no se evalúa como leer y escribir,
 *     ni como un taller);
 *   · el CICLO, que fija cuánto se exige y si se responde dibujando, hablando o
 *     escribiendo;
 *   · los CRITERIOS del propio PDC, que entran tal cual porque ya están
 *     redactados como acciones evaluables.
 *
 * Y cada actividad lleva sus PUNTOS: Ser 10 · Saber 45 · Hacer 40 (RM 0001/2026),
 * repartidos dentro de cada dimensión. Los 5 de Decidir se rotulan como
 * autoevaluación, que es donde el Reglamento los pone en Educación Regular
 * (Art. 29 II): así el instrumento suma 100 sin duplicar nada.
 */

export const ACTIVIDADES_MIN = 10
export const ACTIVIDADES_MAX = 15

const ORDEN_DIMENSION = { Saber: 0, Hacer: 1, Ser: 2, Decidir: 3 }

// ── Qué se le puede pedir a cada ciclo ──────────────────────────────────────
// En Inicial y en los primeros años de Primaria la respuesta escrita larga mide
// la escritura, no el aprendizaje: por eso cambian el verbo, la cantidad y el
// canal de respuesta.
const EXIGENCIA = {
  inicial: {
    cantidad: 2,
    explicar: 'Cuéntale a tu maestra o maestro',
    producir: 'Dibuja',
    extension: 'con un dibujo',
    canal: 'dibujo',
  },
  primaria_baja: {
    cantidad: 3,
    explicar: 'Explica con tus palabras',
    producir: 'Dibuja y escribe',
    extension: 'en dos o tres líneas',
    canal: 'mixto',
  },
  primaria_alta: {
    cantidad: 4,
    explicar: 'Explica con tus palabras',
    producir: 'Elabora',
    extension: 'en un párrafo',
    canal: 'escrito',
  },
  secundaria: {
    cantidad: 5,
    explicar: 'Explica y fundamenta',
    producir: 'Elabora',
    extension: 'en un texto breve',
    canal: 'escrito',
  },
}

/**
 * En Educación Inicial la evaluación es CUALITATIVA —observación, registro y
 * producciones, sin ponderación numérica (RM 0190/2024)—, así que sus
 * actividades no llevan puntos: ponerlos contradiría el aviso que la propia
 * pantalla muestra.
 */
export function esCualitativo(nivel) {
  return nivel === 'Inicial'
}

/** El ciclo decide la exigencia. CEA y BTH se tratan como Secundaria (son jóvenes y adultos). */
export function cicloDe(nivel, grado) {
  if (nivel === 'Inicial') return 'inicial'
  if (nivel === 'Primaria') {
    const n = Number(String(grado ?? '').match(/\d/)?.[0]) || 1
    return n <= 3 ? 'primaria_baja' : 'primaria_alta'
  }
  return 'secundaria'
}

// ── La familia del área decide QUÉ se pide ──────────────────────────────────
// Se agrupa por cómo se evalúa el área, no por el campo curricular: Física y
// Matemática comparten «resolver problemas» aunque estén en campos distintos.
const FAMILIAS = [
  // Educación Física va PRIMERO: el patrón de Matemática incluye «física» por la
  // materia, y sin este orden un plan de Educación Física salía pidiendo
  // ejercicios con procedimiento escrito.
  ['fisica', /educaci[oó]n f[ií]sica|deport|recreaci/i],
  ['matematica', /matem|c[aá]lculo|f[ií]sica|qu[ií]mica|estad[ií]stic|contabil|contadur/i],
  ['comunicacion', /comunicaci|lenguaje|literatura|lengua|idioma|ingl[eé]s|castellano/i],
  ['naturales', /natural|biolog|geograf|ciencia de la vida|salud|agropecuar|frutic|vitic/i],
  ['sociales', /social|historia|c[ií]vica|valores|espiritualidad|religion|cosmovis|filosof|psicolog|sociolog/i],
  ['artes', /art[eí]stic|artes|m[uú]sic|danza|teatro|plástic|dibujo/i],
  ['tecnica', /t[eé]cnic|tecnol[oó]g|inform[aá]tic|computaci|sistemas|electr|mec[aá]nic|construcc|gastronom|textil|belleza|parvular|turismo/i],
]

export function familiaDeArea(area) {
  const texto = String(area ?? '')
  for (const [clave, patron] of FAMILIAS) if (patron.test(texto)) return clave
  return 'general'
}

// ── Plantillas ──────────────────────────────────────────────────────────────
// Comunes: sirven en cualquier área y sostienen el mínimo de 10.
const COMUNES = [
  {
    dimension: 'Saber',
    tipo: 'Pregunta abierta',
    enunciado: (t, x) => `${x.explicar} qué es «${t}» ${x.extension}.`,
  },
  {
    dimension: 'Saber',
    tipo: 'Respuesta corta',
    enunciado: (t, x) => `Menciona ${x.cantidad} elementos o características de «${t}».`,
  },
  {
    dimension: 'Hacer',
    tipo: 'Aplicación',
    enunciado: (t) => `Muestra un ejemplo de «${t}» en tu casa, tu escuela o tu comunidad.`,
  },
  {
    dimension: 'Ser',
    tipo: 'Valoración',
    enunciado: (t) =>
      `Comenta cómo trabajaste con tus compañeras y compañeros al estudiar «${t}»: ¿qué valores practicaste?`,
  },
  {
    dimension: 'Decidir',
    tipo: 'Compromiso',
    enunciado: (t) => `Propón una acción concreta para usar lo aprendido en «${t}» en tu comunidad.`,
  },
]

// Específicas por familia: son las que hacen que el documento hable del área.
const POR_FAMILIA = {
  matematica: [
    {
      dimension: 'Saber',
      tipo: 'Procedimiento',
      enunciado: (t) => `Escribe los pasos que sigues para resolver un ejercicio de «${t}».`,
    },
    {
      dimension: 'Saber',
      tipo: 'Error frecuente',
      enunciado: (t) => `Encuentra el error en un ejercicio mal resuelto de «${t}» y corrígelo.`,
    },
    {
      dimension: 'Hacer',
      tipo: 'Resolución',
      enunciado: (t, x) =>
        `Resuelve ${x.cantidad} ejercicios de «${t}» mostrando todo el procedimiento.`,
    },
    {
      dimension: 'Hacer',
      tipo: 'Problema del contexto',
      enunciado: (t) =>
        `Inventa y resuelve un problema de «${t}» con datos de tu feria, tu tienda o tu casa.`,
    },
    {
      dimension: 'Ser',
      tipo: 'Trabajo comunitario',
      enunciado: (t) => `Ayuda a un compañero a resolver «${t}» y explica cómo lo orientaste.`,
    },
    {
      dimension: 'Decidir',
      tipo: 'Utilidad',
      enunciado: (t) => `Explica en qué situación de tu vida te sirve saber «${t}».`,
    },
  ],
  comunicacion: [
    {
      dimension: 'Saber',
      tipo: 'Comprensión',
      enunciado: (t, x) =>
        `Lee o escucha un texto sobre «${t}» y responde ${x.cantidad} preguntas sobre lo que dice.`,
    },
    {
      dimension: 'Saber',
      tipo: 'Vocabulario',
      enunciado: (t, x) =>
        `Anota ${x.cantidad} palabras nuevas de «${t}» y escribe qué significan con tus palabras.`,
    },
    {
      dimension: 'Hacer',
      tipo: 'Producción',
      enunciado: (t, x) => `${x.producir} un texto sobre «${t}» ${x.extension}.`,
    },
    {
      dimension: 'Hacer',
      tipo: 'Oralidad',
      enunciado: (t) => `Cuenta a tu grupo lo que aprendiste de «${t}», mirando a quien te escucha.`,
    },
    {
      dimension: 'Ser',
      tipo: 'Escucha',
      enunciado: (t) =>
        `Escucha la exposición de un compañero sobre «${t}» y dile una cosa que te gustó y una que puede mejorar.`,
    },
    {
      dimension: 'Decidir',
      tipo: 'Uso en la comunidad',
      enunciado: (t) =>
        `Elige a quién de tu familia o comunidad le contarías lo aprendido en «${t}» y por qué.`,
    },
  ],
  naturales: [
    {
      dimension: 'Saber',
      tipo: 'Descripción',
      enunciado: (t, x) => `Describe cómo ocurre «${t}» ${x.extension}.`,
    },
    {
      dimension: 'Saber',
      tipo: 'Clasificación',
      enunciado: (t, x) => `Clasifica ${x.cantidad} ejemplos relacionados con «${t}» y justifica tu criterio.`,
    },
    {
      dimension: 'Hacer',
      tipo: 'Observación',
      enunciado: (t) => `Observa «${t}» en tu entorno durante una semana y registra lo que veas.`,
    },
    {
      dimension: 'Hacer',
      tipo: 'Experiencia',
      enunciado: (t) =>
        `Realiza una experiencia sencilla sobre «${t}» con materiales de tu casa y anota qué pasó.`,
    },
    {
      dimension: 'Ser',
      tipo: 'Cuidado de la Madre Tierra',
      enunciado: (t) => `Explica cómo lo aprendido en «${t}» ayuda a cuidar la Madre Tierra.`,
    },
    {
      dimension: 'Decidir',
      tipo: 'Acción',
      enunciado: (t) => `Propón una medida concreta para tu escuela relacionada con «${t}».`,
    },
  ],
  sociales: [
    {
      dimension: 'Saber',
      tipo: 'Ubicación',
      enunciado: (t) => `Sitúa «${t}»: cuándo ocurrió o dónde ocurre, y quiénes participan.`,
    },
    {
      dimension: 'Saber',
      tipo: 'Causa y efecto',
      enunciado: (t, x) => `Explica ${x.cantidad === 2 ? 'una causa' : 'dos causas'} y una consecuencia de «${t}».`,
    },
    {
      dimension: 'Hacer',
      tipo: 'Entrevista',
      enunciado: (t) =>
        `Pregunta a una persona mayor de tu familia o comunidad qué sabe sobre «${t}» y anota su respuesta.`,
    },
    {
      dimension: 'Hacer',
      tipo: 'Línea de tiempo o mapa',
      enunciado: (t) => `Elabora una línea de tiempo o un mapa que muestre «${t}».`,
    },
    {
      dimension: 'Ser',
      tipo: 'Identidad',
      enunciado: (t) => `Explica qué significa «${t}» para tu pueblo o tu comunidad.`,
    },
    {
      dimension: 'Decidir',
      tipo: 'Postura',
      enunciado: (t) => `Toma una posición sobre «${t}» y defiéndela con dos razones.`,
    },
  ],
  artes: [
    {
      dimension: 'Saber',
      tipo: 'Reconocimiento',
      enunciado: (t, x) => `Reconoce ${x.cantidad} elementos propios de «${t}» en una obra o pieza.`,
    },
    {
      dimension: 'Saber',
      tipo: 'Lenguaje del arte',
      enunciado: (t) => `Explica qué se necesita para realizar «${t}»: materiales, técnica o instrumentos.`,
    },
    {
      dimension: 'Hacer',
      tipo: 'Creación',
      enunciado: (t) => `Crea tu propia obra o interpretación de «${t}» y ponle título.`,
    },
    {
      dimension: 'Hacer',
      tipo: 'Presentación',
      enunciado: (t) => `Presenta tu trabajo de «${t}» al curso y explica cómo lo hiciste.`,
    },
    {
      dimension: 'Ser',
      tipo: 'Aprecio',
      enunciado: (t) => `Comenta con respeto el trabajo de un compañero sobre «${t}».`,
    },
    {
      dimension: 'Decidir',
      tipo: 'Difusión',
      enunciado: (t) => `Propón dónde y para quién presentarías lo creado en «${t}».`,
    },
  ],
  fisica: [
    {
      dimension: 'Saber',
      tipo: 'Reglas y técnica',
      enunciado: (t, x) => `Explica ${x.cantidad} reglas o normas técnicas de «${t}».`,
    },
    {
      dimension: 'Saber',
      tipo: 'Cuidado del cuerpo',
      enunciado: (t) => `Explica cómo preparar el cuerpo antes de practicar «${t}» y por qué.`,
    },
    {
      dimension: 'Hacer',
      tipo: 'Ejecución',
      enunciado: (t) => `Ejecuta «${t}» aplicando la técnica trabajada en clase.`,
    },
    {
      dimension: 'Hacer',
      tipo: 'Juego o rutina',
      enunciado: (t) => `Organiza con tu grupo una rutina o un juego que use «${t}».`,
    },
    {
      dimension: 'Ser',
      tipo: 'Juego limpio',
      enunciado: (t) => `Explica cómo practicaste el respeto y el juego limpio durante «${t}».`,
    },
    {
      dimension: 'Decidir',
      tipo: 'Vida saludable',
      enunciado: (t) => `Propón cómo incorporar «${t}» a tu vida diaria o a la de tu familia.`,
    },
  ],
  tecnica: [
    {
      dimension: 'Saber',
      tipo: 'Proceso',
      enunciado: (t) => `Describe el proceso completo de «${t}», paso a paso y en orden.`,
    },
    {
      dimension: 'Saber',
      tipo: 'Herramientas e insumos',
      enunciado: (t, x) => `Nombra ${x.cantidad} herramientas o insumos que exige «${t}» y para qué sirve cada uno.`,
    },
    {
      dimension: 'Hacer',
      tipo: 'Práctica del oficio',
      enunciado: (t) => `Realiza «${t}» en el taller y presenta el trabajo terminado.`,
    },
    {
      dimension: 'Hacer',
      tipo: 'Control de calidad',
      enunciado: (t) => `Revisa tu trabajo de «${t}» y señala qué salió bien y qué corregirías.`,
    },
    {
      dimension: 'Ser',
      tipo: 'Seguridad y responsabilidad',
      enunciado: (t) => `Explica qué medidas de seguridad e higiene aplicaste al trabajar «${t}».`,
    },
    {
      dimension: 'Decidir',
      tipo: 'Emprendimiento',
      enunciado: (t) => `Explica cómo «${t}» puede convertirse en un servicio o producto para tu comunidad.`,
    },
  ],
  general: [
    {
      dimension: 'Saber',
      tipo: 'Organizador gráfico',
      enunciado: (t, x) =>
        `Elabora un esquema o mapa de «${t}» con al menos ${x.cantidad} ideas relacionadas.`,
    },
    {
      dimension: 'Saber',
      tipo: 'Verdadero / falso',
      enunciado: (t) =>
        `Escribe dos afirmaciones sobre «${t}», una verdadera y una falsa, e intercámbialas con un compañero.`,
    },
    {
      dimension: 'Hacer',
      tipo: 'Producto',
      enunciado: (t, x) =>
        `${x.producir} un afiche, maqueta o resumen que muestre lo aprendido sobre «${t}».`,
    },
    {
      dimension: 'Hacer',
      tipo: 'Relacionar',
      enunciado: (t) => `Relaciona los conceptos de «${t}» con sus definiciones uniendo las dos columnas.`,
    },
    {
      dimension: 'Ser',
      tipo: 'Reflexión',
      enunciado: (t) => `Escribe por qué «${t}» es importante para tu vida diaria y tu comunidad.`,
    },
    {
      dimension: 'Decidir',
      tipo: 'Investigación',
      enunciado: (t) => `Escribe dos preguntas que aún tengas sobre «${t}» y dónde buscarías la respuesta.`,
    },
  ],
}

/**
 * Reparte los puntos de la RM 0001/2026 DENTRO de cada dimensión.
 *
 * Ser 10 · Saber 45 · Hacer 40 y los 5 de Decidir marcados como autoevaluación,
 * que es donde el Reglamento pone esa dimensión en Educación Regular (Art.
 * 31.4). El resto de la división se le suma a la primera actividad de cada
 * dimensión para que el instrumento sume exactamente 100 y el maestro no tenga
 * que cuadrar decimales a mano.
 */
export function repartirPuntos(items) {
  const porDim = { Ser: 'ser', Saber: 'saber', Hacer: 'hacer', Decidir: 'autoevaluacion' }
  const cuenta = {}
  for (const it of items) cuenta[it.dimension] = (cuenta[it.dimension] ?? 0) + 1

  const asignados = {}
  return items.map((it) => {
    const total = puntosDe(porDim[it.dimension]) ?? 0
    const n = cuenta[it.dimension] || 1
    const base = Math.floor(total / n)
    const usados = asignados[it.dimension] ?? 0
    const esPrimera = usados === 0
    // El sobrante entero va a la primera de la dimensión.
    const puntos = esPrimera ? base + (total - base * n) : base
    asignados[it.dimension] = usados + 1
    return { ...it, puntos, enAutoevaluacion: it.dimension === 'Decidir' }
  })
}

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
 * Las actividades de UN tema: las específicas de su área, las comunes y hasta
 * dos ancladas a los criterios del PDC, con su puntaje.
 */
export function actividadesDeTema(tema, { criterios, indiceTema = 0, area, nivel, grado } = {}) {
  const titulo = typeof tema === 'string' ? tema : tema?.titulo || ''
  const x = EXIGENCIA[cicloDe(nivel, grado)] ?? EXIGENCIA.primaria_alta
  const familia = familiaDeArea(area)

  // Primero las del área —son las que se reconocen como propias— y después las
  // comunes, que completan el mínimo de diez.
  const plantillas = [...(POR_FAMILIA[familia] ?? []), ...COMUNES]
  const items = plantillas.map((p) => ({
    dimension: p.dimension,
    tipo: p.tipo,
    enunciado: p.enunciado(titulo, x),
  }))

  // Los criterios del PDC ya están redactados como acciones evaluables: entran
  // tal cual, uno de Saber y uno de Hacer por tema, rotando entre temas.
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

  const ordenadas = items
    .sort((a, b) => ORDEN_DIMENSION[a.dimension] - ORDEN_DIMENSION[b.dimension])
    .slice(0, ACTIVIDADES_MAX)
  // En Inicial no se reparte nada: la valoración es cualitativa.
  if (esCualitativo(nivel)) {
    return ordenadas.map((it, i) => ({ n: i + 1, ...rotular(it, nivel), puntos: null }))
  }
  // El puntaje se reparte DESPUÉS del recorte: si no, las actividades que se
  // quedan fuera se llevarían su parte y el instrumento no sumaría 100.
  return repartirPuntos(ordenadas).map((it, i) => ({ n: i + 1, ...rotular(it, nivel) }))
}

// Educación Regular 2026 no trabaja el Decidir (RM 0001/2026 Art. 29 II): sus
// 5 puntos son la autoevaluación, y rotularlos «Decidir» le pedía al maestro una
// dimensión que ya no existe. CEA (también el modular) y Especial la conservan
// por su propia norma.
const CONSERVAN_DECIDIR = new Set(['CEA', 'Modular', 'Especial'])
function rotular(it, nivel) {
  if (it.dimension !== 'Decidir' || CONSERVAN_DECIDIR.has(nivel)) return it
  return { ...it, dimension: 'Autoevaluación' }
}

/** Actividades de todas las áreas del PDC → [{ area, temas: [{ tema, items }] }]. */
export function actividadesDePDC(pdc) {
  return areasDePDC(pdc)
    .map((a) => ({
      area: a.area,
      temas: temasDeArea(a).map((tema, i) => ({
        tema: tema.titulo,
        items: actividadesDeTema(tema, {
          criterios: a.criterios,
          indiceTema: i,
          area: a.area,
          nivel: pdc?.nivel,
          grado: pdc?.grado,
        }),
      })),
    }))
    .filter((a) => a.temas.length > 0)
}

/** ¿El PDC tiene al menos un tema del que derivar actividades? */
export function tieneTemas(pdc) {
  return areasDePDC(pdc).some((a) => temasDeArea(a).length > 0)
}
