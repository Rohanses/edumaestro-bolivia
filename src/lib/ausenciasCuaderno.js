import { claveEstudiante, ponerMarca } from './asistenciaCuaderno.js'
import { ponerNota, tareaId } from './notasDeClase.js'
import { CALENTAR, practicaEnCasa } from './efEnCasa.js'

/**
 * Estudiantes que faltan por semanas: de viaje, en el hospital, con reposo.
 *
 * POR QUÉ. El maestro les manda la tarea del mes por WhatsApp, la familia le
 * devuelve fotos y esa entrega tiene que terminar en la nota del trimestre
 * (pedido del usuario, 30-09-2026). Sin esto el estudiante salía con faltas y
 * con el trimestre en blanco, o el maestro inventaba notas de clases que no vio.
 *
 *   · Los días de la ausencia son LICENCIA (L): no descuentan en el Ser.
 *   · Cada clase de esos días lleva su tarea; la entrega se marca por dimensión
 *     (tareaId, en notasDeClase.js) y entra al criterio que evaluaba la clase.
 *
 * ausencias = { [cursoId]: { [claveEstudiante]: { motivo, desde, hasta, reducida } } }
 * Una por estudiante: la del próximo viaje reemplaza a la anterior, y lo que
 * entregó en la anterior ya quedó en sus notas.
 */

export const MOTIVOS = [
  { valor: 'viaje', etiqueta: 'Viaje' },
  { valor: 'salud', etiqueta: 'Salud u hospital' },
  { valor: 'otro', etiqueta: 'Otro motivo' },
]
export const nombreMotivo = (m) => MOTIVOS.find((x) => x.valor === m)?.etiqueta ?? 'Ausencia'

/** Cómo se marca cada entrega. Ser: la responsabilidad con la entrega. */
export const ENTREGAS = [
  { valor: 'S', etiqueta: 'Completa', corta: '✓' },
  { valor: 'P', etiqueta: 'Incompleta', corta: '~' },
  { valor: 'N', etiqueta: 'No entregó', corta: '✗' },
]
export const DIMENSIONES_TAREA = [
  { dimension: 'saber', etiqueta: 'Saber', que: 'Lo que aprendió (cuaderno, ficha)' },
  { dimension: 'hacer', etiqueta: 'Hacer', que: 'Lo que produjo o practicó' },
  { dimension: 'ser', etiqueta: 'Ser', que: 'Entregó a tiempo y con cuidado' },
]

export function ponerAusencia(ausencias, { cursoId, clave, datos }) {
  if (!cursoId || !clave) return ausencias ?? {}
  const actual = ausencias?.[cursoId]?.[clave] ?? {}
  return {
    ...ausencias,
    [cursoId]: { ...(ausencias?.[cursoId] ?? {}), [clave]: { ...actual, ...datos } },
  }
}

export function quitarAusencia(ausencias, { cursoId, clave }) {
  if (!ausencias?.[cursoId]?.[clave]) return ausencias ?? {}
  const { [clave]: _fuera, ...resto } = ausencias[cursoId]
  return { ...ausencias, [cursoId]: resto }
}

/** El domingo de la semana de una fecha (la misma, si ya es domingo). */
export function domingoDe(iso) {
  const d = new Date(`${iso}T12:00:00`)
  d.setDate(d.getDate() + ((7 - d.getDay()) % 7))
  return d.toISOString().slice(0, 10)
}

/** Si la fecha cae dentro de la ausencia (con las dos puntas). */
export const dentro = (a, fecha) =>
  Boolean(a?.desde && fecha && fecha >= a.desde && (!a.hasta || fecha <= a.hasta))

/** La ausencia del estudiante si la fecha cae en ella, o null. */
export function ausenciaEn(ausencias, cursoId, clave, fecha) {
  const a = ausencias?.[cursoId]?.[clave]
  return dentro(a, fecha) ? a : null
}

/**
 * Las clases de la ausencia quedan como licencia. Se respeta lo que diga que
 * vino (A o R); una falta puesta antes de avisar pasa a licencia, porque la
 * ausencia la justifica.
 */
export function licenciasDeLaAusencia(marcas, { cursoId, clave, fechas = [], ausencia }) {
  let salida = marcas
  for (const fecha of fechas) {
    if (!dentro(ausencia, fecha)) continue
    const actual = marcas?.[cursoId]?.[fecha]?.[clave]
    if (actual === 'A' || actual === 'R' || actual === 'L') continue
    salida = ponerMarca(salida, { cursoId, fecha, clave, marca: 'L' })
  }
  return salida
}

/** Marca (o borra, con '') la entrega de una dimensión de la tarea de una clase. */
export const ponerEntrega = (notas, { cursoId, fecha, clave, dimension, valor }) =>
  ponerNota(notas, { cursoId, fecha, clave, productoId: tareaId(dimension), valor })

/** Cuántas tareas entregó, de las clases de la ausencia. */
export function resumenEntregas({ notasCurso, clave, clases = [] }) {
  let completas = 0
  let incompletas = 0
  let sinEntregar = 0
  let pendientes = 0
  for (const clase of clases) {
    const delDia = notasCurso?.[clase.fecha]?.[clave] ?? {}
    const marcas = DIMENSIONES_TAREA.map((d) => delDia[tareaId(d.dimension)]).filter(Boolean)
    if (!marcas.length) pendientes++
    else if (marcas.every((m) => m === 'S')) completas++
    else if (marcas.every((m) => m === 'N')) sinEntregar++
    else incompletas++
  }
  return { clases: clases.length, completas, incompletas, sinEntregar, pendientes }
}

/**
 * La tarea de UNA semana, para hacerla en casa (pedidos del usuario, 30-09-2026:
 * «que se mejoren las tareas» y luego «consignas más sencillas de hacer y
 * claras»). Las del banco de actividades eran preguntas de examen —«Menciona 4
 * elementos o características de…», «Propón una acción concreta…»— y un niño
 * solo en casa no sabe por dónde empezar.
 *
 * Cada consigna es UNA acción: empieza con el verbo, dice cuánto («3 cosas»,
 * «5 oraciones») y dónde («en tu cuaderno»), y cuando hay que escribir trae la
 * frase empezada para completar. A los más pequeños (Inicial y Primaria 1°-3°)
 * se les pide dibujar y contar más que escribir.
 *
 *   · Lo que va a aprender: la descripción del tema en el PDC (el vocabulario
 *     de la norma), para que la familia sepa de qué se trata.
 *   · APRENDO (Saber), PRACTICO (Hacer) y REFLEXIONO (Ser): lo mismo que se
 *     anota después al recibir las fotos, así la foto se califica sola.
 *   · Educación Física con guía de clase: la página del cuadernillo va al final
 *     del PDF y la práctica usa la meta de la guía con lo que hay en una casa.
 *   · Salud: nada de esfuerzo físico, y con carga reducida, lo esencial.
 */
/** ¿La página del cuadernillo de esta guía se puede hacer sin el grupo? */
export const paginaSirveEnCasa = (guia) =>
  Boolean(guia?.pagina) && !/torneo|mi equipo|partido/i.test(JSON.stringify(guia.pagina))

/** El área, en la familia de consignas que le queda. */
function familiaDeArea(area) {
  const a = String(area ?? '')
  if (/educaci[oó]n f[ií]sica|deport/i.test(a)) return 'fisica'
  if (/matem/i.test(a)) return 'matematica'
  if (/extranjera|ingl[eé]s/i.test(a)) return 'idioma'
  if (/comunicaci|lenguaje|lengua|literatura/i.test(a)) return 'lengua'
  if (/naturales|biolog|qu[ií]mica|f[ií]sica|geograf|vida tierra/i.test(a)) return 'naturales'
  if (/m[uú]sic/i.test(a)) return 'musica'
  if (/arte|pl[aá]stic|visual/i.test(a)) return 'artes'
  if (/t[eé]cnic|tecnol/i.test(a)) return 'tecnica'
  if (/social|historia|cosmovisi|valores|espiritual|religi|filosof/i.test(a)) return 'sociales'
  return 'general'
}

const esPequeno = (nivel, grado) =>
  /inicial/i.test(String(nivel ?? '')) ||
  (/primaria/i.test(String(nivel ?? '')) && Number(String(grado ?? '').match(/\d/)?.[0]) <= 3)

/**
 * PRACTICO por área: algo que se hace en casa y deja algo que fotografiar.
 * `t` es el tema ya entre comillas; `p`, si es de los pequeños.
 */
const PRACTICA = {
  matematica: (t, p) =>
    p
      ? [
          `Con piedritas, porotos o tapas, arma 5 ejemplos de ${t}. Dibújalos en tu cuaderno.`,
          'Busca en tu casa cosas para contar o medir. Dibuja 3 y escribe su número.',
        ]
      : [
          `Inventa 3 ejercicios de ${t} y resuélvelos en tu cuaderno. Encierra cada respuesta.`,
          `Escribe un problema de ${t} con precios de tu tienda o tu casa, y resuélvelo.`,
        ],
  lengua: (t, p) =>
    p
      ? [
          `Dibuja algo de ${t} y díctale a alguien de tu casa una oración para escribir debajo.`,
          'Lee en voz alta a alguien de tu casa un cuento corto y cuéntale de qué trataba.',
        ]
      : [
          `Escribe 5 oraciones usando lo que aprendiste de ${t}. Subraya lo más importante.`,
          `Escribe un texto de 5 renglones sobre ${t} y léelo en voz alta a alguien de tu casa.`,
        ],
  idioma: (t) => [
    `Escribe 5 palabras o frases de ${t} en el idioma, con su dibujo al lado.`,
    `Di en voz alta 5 frases de ${t} a alguien de tu casa y enséñale a decir una.`,
  ],
  naturales: (t, p) => [
    `Haz un dibujo grande de ${t} y escribe el nombre de 3 partes.`,
    p
      ? `Busca en tu casa o tu patio un ejemplo de ${t}. Dibújalo y cuéntale a alguien qué es.`
      : `Busca en tu casa o tu patio un ejemplo de ${t}. Dibújalo y escribe 2 cosas que observaste.`,
  ],
  sociales: (t) => [
    `Pregunta a un familiar mayor qué sabe de ${t}. Escribe 3 cosas que te contó.`,
    `Haz un dibujo de ${t} y escribe debajo 2 datos importantes.`,
  ],
  artes: (t) => [
    `Haz un dibujo o un trabajo de ${t} con lo que tengas en casa (lápices, papel, hojas, tela).`,
    `Haz un trabajo de ${t} y escribe debajo qué materiales usaste.`,
  ],
  musica: (t) => [
    `Escucha una canción y practica ${t} con ella 3 veces.`,
    `Muestra a alguien de tu casa lo que practicaste de ${t}. Que te grabe un video corto.`,
  ],
  tecnica: (t) => [
    `Dibuja los pasos de ${t}: paso 1, paso 2 y paso 3, con una oración en cada uno.`,
    `Busca en tu casa un objeto o una herramienta de ${t}. Dibújalo y escribe para qué sirve.`,
  ],
  general: (t) => [
    `Haz un dibujo de ${t} y escribe debajo 2 oraciones sobre lo que dibujaste.`,
    `Busca en tu casa o tu barrio un ejemplo de ${t}. Dibújalo y escribe qué es.`,
  ],
}

export function tareaDeLaSemana(
  clase,
  { reducida = false, salud = false, area = '', nivel = '', grado = '', indice = 0 } = {},
) {
  const tema = String(clase?.tema ?? '').trim() || 'el tema de la semana'
  const guia = clase?.guia ?? null
  const aprender =
    String(clase?.descripcion ?? '').trim() ||
    (guia ? `${guia.titulo}. ${guia.reto}` : '') ||
    (familiaDeArea(area) === 'fisica'
      ? `Practicar «${tema}» en casa: moverte, divertirte y mejorar cada semana.`
      : `Qué es «${tema}», para qué sirve y cómo se usa en la vida diaria.`)
  // Un título largo dentro de cada consigna la vuelve un párrafo.
  const t = tema.length > 45 ? 'el tema de esta semana' : `«${tema}»`
  const p = esPequeno(nivel, grado)
  const familia = familiaDeArea(area)
  // Cada semana, otras actividades: con el mismo orden todas las semanas la
  // tarea se volvía «lo mismo con otro tema».
  const toca = (lista, k = 0) => lista[(indice + k) % lista.length]

  const aprendo = []
  const practico = []
  const reflexiono = []
  const foto = []

  // La página del cuadernillo sólo si se hace SIN el grupo: «Informe del
  // torneo» o «¿Cómo salió mi equipo?» no los puede llenar quien no estuvo.
  const paginaEnCasa = paginaSirveEnCasa(guia)
  if (familia === 'fisica') {
    // La práctica de casa de su deporte o juego (efEnCasa.js): con una sola
    // fórmula salía «Practica «El enroque» con un globo».
    const casa = practicaEnCasa({ tema, familia: guia?.familia, titulo: guia?.titulo, pequeno: p })
    const titulo = guia?.titulo ?? tema
    const nombre = titulo.length > 45 ? 'lo de esta semana' : `«${titulo}»`
    if (paginaEnCasa) {
      aprendo.push(
        `Completa la página «${guia.pagina.titulo}» del cuadernillo (está al final de estas hojas).`,
      )
      foto.push(`la página «${guia.pagina.titulo}»`)
    } else {
      aprendo.push(
        p
          ? `Dibújate practicando ${nombre}.`
          : `En tu cuaderno, dibuja cómo se hace ${nombre} y escribe 2 consejos.`,
      )
      if (!reducida)
        aprendo.push(
          p
            ? 'Cuéntale a alguien de tu casa qué dibujaste y cómo se hace.'
            : 'Escribe 2 cuidados para practicar sin lastimarte.',
        )
      foto.push('tu dibujo')
    }
    if (salud && !casa.quieto) {
      practico.push(
        `Sin esfuerzo físico: mira cómo se hace ${nombre} en un video o pide que te lo muestren.`,
        'Cuéntale a alguien de tu casa cómo se hace, paso a paso.',
      )
    } else {
      if (!casa.quieto) practico.push(CALENTAR)
      practico.push(...(reducida ? casa.pasos.slice(0, 1) : casa.pasos), casa.anotar)
      foto.push(casa.quieto ? 'una foto de lo que anotaste' : 'un video corto de tu práctica')
    }
    reflexiono.push(
      p
        ? 'Cuéntale a alguien de tu casa cómo te sentiste al practicar.'
        : 'Completa: «Al practicar me sentí ______ porque ______.»',
    )
    if (!reducida)
      reflexiono.push(
        toca([
          'Practica con alguien de tu casa y pídele que firme aquí: ____________',
          // La carita ya está al pie de la tarjeta: aquí, en palabras.
          p
            ? 'Dile a alguien de tu casa qué te salió mejor.'
            : 'Escribe qué te salió mejor y qué quieres mejorar.',
        ]),
      )
    return { tema, aprender, aprendo, practico, reflexiono, foto, conCuadernillo: paginaEnCasa }
  }

  aprendo.push(
    toca([
      `Lee «Lo que vas a aprender» con alguien de tu casa. ${
        p ? 'Dibuja lo que entendiste.' : 'En tu cuaderno, escribe 3 cosas que aprendiste.'
      }`,
      p
        ? `Pide a alguien de tu casa que te cuente sobre ${t}. Dibuja lo que te contó.`
        : 'En tu cuaderno, completa: «Aprendí que ______. Un ejemplo es ______.»',
    ]),
  )
  if (!reducida)
    aprendo.push(
      p
        ? `Dile a alguien de tu casa 2 cosas que aprendiste de ${t}.`
        : toca(
            [
              `Escribe 2 preguntas sobre ${t} y respóndelas con ayuda de tu familia.`,
              `Escribe con tus palabras qué es ${t}, en 3 oraciones.`,
            ],
            1,
          ),
    )
  // Fuera de Educación Física todo se hace quieto: sirve igual a quien está enfermo.
  practico.push(toca(PRACTICA[familia](t, p)))
  foto.push(p ? 'tus dibujos de esta semana' : 'las hojas de tu cuaderno de esta semana')

  reflexiono.push(
    p
      ? 'Dile a alguien de tu casa para qué te sirve lo que aprendiste.'
      : 'Completa: «Esto me sirve para ______.»',
  )
  if (!reducida)
    reflexiono.push(
      toca([
        'Cuéntale a alguien de tu casa lo que aprendiste y pídele que firme aquí: ____________',
        'Escribe qué fue lo más fácil y qué fue lo más difícil de esta semana.',
        'Escribe una pregunta que quieras hacerle a tu maestro(a).',
      ]),
    )

  return {
    tema,
    aprender,
    aprendo,
    practico,
    reflexiono,
    foto,
    conCuadernillo: Boolean(paginaEnCasa),
  }
}

/**
 * Las clases de la ausencia agrupadas por semana del PDC: la tarea se manda y
 * se recibe por semana (una foto por semana), aunque haya dos clases en ella.
 * La entrega de la semana se anota en TODAS sus clases.
 */
export function semanasDeLaAusencia(clases = [], ausencia) {
  const semanas = []
  for (const clase of clases) {
    if (!dentro(ausencia, clase.fecha)) continue
    const k = clase.num && clase.semana ? `${clase.num}-${clase.semana}` : `f-${clase.fecha}`
    let s = semanas.find((x) => x.clave === k)
    if (!s) {
      s = { clave: k, num: clase.num, semana: clase.semana, tema: clase.tema, clases: [] }
      semanas.push(s)
    }
    s.clases.push(clase)
  }
  // Las fotos, hasta el DOMINGO de esa semana: con la fecha de la última clase,
  // la primera semana vencía el mismo día en que empezaba la ausencia.
  return semanas.map((s, i) => ({ ...s, numero: i + 1, entrega: domingoDe(s.clases.at(-1).fecha) }))
}

/** Cuántas tareas, como mucho (pedido del usuario, 22-11-2026). */
export const MAX_TAREAS = 6
const normal = (t) =>
  String(t ?? '')
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, ' ')
    .trim()

/**
 * Las tareas de la ausencia: UNA cada dos clases y como mucho seis, sin repetir
 * tema (pedido del usuario, 22-11-2026: «que los temas no se repitan y que
 * sean solo 6, como si cada dos clases diera una tarea»). Antes salía una por
 * semana: doce tarjetas, muchas con el mismo tema y las mismas consignas.
 *
 * Las clases se reparten en tramos seguidos y cada tramo toma una clase con un
 * tema que aún no salió; si ya salieron todos, una con otra guía (otra
 * actividad del mismo tema). Si no queda nada nuevo, el tramo se suma al
 * anterior: menos tareas, pero ninguna repetida. Cada tarea lleva TODAS las
 * clases de su tramo, así su entrega se anota en todas (ponerEntregaSemana) y
 * ninguna clase queda sin nota.
 *
 * Misma forma que semanasDeLaAusencia (clave, numero, tema, clases, entrega)
 * y además `principal`: la clase de la que sale la consigna.
 */
export function tareasDeLaAusencia(clases = [], ausencia, { maximo = MAX_TAREAS } = {}) {
  const todas = clases
    .filter((c) => dentro(ausencia, c.fecha))
    .sort((a, b) => String(a.fecha).localeCompare(String(b.fecha)))
  if (!todas.length) return []
  const n = Math.min(maximo, Math.ceil(todas.length / 2))
  const tramos = Array.from({ length: n }, (_, i) =>
    todas.slice(Math.round((i * todas.length) / n), Math.round(((i + 1) * todas.length) / n)),
  )
  const temas = new Set()
  const guias = new Set()
  const tareas = []
  for (const tramo of tramos) {
    const nueva =
      tramo.find((c) => !temas.has(normal(c.tema))) ??
      tramo.find((c) => c.guia?.titulo && !guias.has(normal(c.guia.titulo)))
    if (!nueva) {
      // Nada nuevo: sus clases se suman a la tarea anterior (o a la siguiente).
      if (tareas.length) tareas.at(-1).clases.push(...tramo)
      else tareas.pendientes = [...(tareas.pendientes ?? []), ...tramo]
      continue
    }
    temas.add(normal(nueva.tema))
    if (nueva.guia?.titulo) guias.add(normal(nueva.guia.titulo))
    tareas.push({ principal: nueva, clases: [...(tareas.pendientes ?? []), ...tramo] })
    tareas.pendientes = null
  }
  return tareas.map((t, i) => ({
    clave: `t-${t.clases[0].fecha}`,
    numero: i + 1,
    tema: t.principal.tema,
    titulo: t.principal.guia?.titulo || t.principal.tema,
    principal: t.principal,
    clases: t.clases,
    // Las fotos, hasta el domingo de su última clase.
    entrega: domingoDe(t.clases.at(-1).fecha),
  }))
}

/** La entrega anotada de una semana y dimensión (la de su primera clase). */
export const entregaDe = (notasCurso, clave, semana, dimension) =>
  notasCurso?.[semana.clases[0]?.fecha]?.[clave]?.[tareaId(dimension)] ?? ''

/** Anota la entrega de una semana en todas sus clases. */
export function ponerEntregaSemana(notas, { cursoId, clave, semana, dimension, valor }) {
  let salida = notas
  for (const c of semana.clases)
    salida = ponerEntrega(salida, { cursoId, fecha: c.fecha, clave, dimension, valor })
  return salida
}

/**
 * Quita las licencias que la ausencia puso desde `desde` en adelante: al volver
 * antes, o al acortarla, esos días ya no son de licencia. Las pasadas se
 * quedan (sí faltó) y sólo se tocan las L: lo que el maestro marcó, no.
 */
export function quitarLicenciasDesde(marcas, { cursoId, clave, fechas = [], ausencia, desde }) {
  let salida = marcas
  for (const fecha of fechas) {
    if (fecha < desde || !dentro(ausencia, fecha)) continue
    if (salida?.[cursoId]?.[fecha]?.[clave] === 'L')
      salida = ponerMarca(salida, { cursoId, fecha, clave, marca: '' })
  }
  return salida
}

/**
 * Todos los que tienen permiso, de todos los cursos (pedido del usuario,
 * 01-10-2026: «visualizar una lista de los que están con ese permiso»). Por
 * curso había que ir abriendo uno por uno para saber quién faltaba.
 * Primero los que están fuera ahora, después los que ya debían volver (para
 * marcar «Volvió») y al final los que se van más adelante.
 */
export function listaDeAusentes({ cursos = [], ausencias = {}, hoy }) {
  const orden = { ahora: 0, vencida: 1, proxima: 2 }
  return cursos
    .flatMap((curso) =>
      (curso.students ?? [])
        .map((s) => ({ s, curso, clave: claveEstudiante(s, curso) }))
        .filter(({ clave }) => ausencias?.[curso.id]?.[clave])
        .map((x) => {
          const a = ausencias[x.curso.id][x.clave]
          const estado = hoy < a.desde ? 'proxima' : a.hasta && hoy > a.hasta ? 'vencida' : 'ahora'
          return { ...x, a, estado }
        }),
    )
    .sort(
      (x, y) =>
        orden[x.estado] - orden[y.estado] ||
        String(x.a.hasta).localeCompare(String(y.a.hasta)) ||
        x.s.name.localeCompare(y.s.name),
    )
}
