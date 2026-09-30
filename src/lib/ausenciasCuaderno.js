import { ponerMarca } from './asistenciaCuaderno.js'
import { ponerNota, tareaId } from './notasDeClase.js'
import { actividadesDeTema } from './actividadesEvaluativas.js'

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
 * La tarea de UNA semana, para hacerla en casa (pedido del usuario, 30-09-2026:
 * «que se mejoren las tareas»). Antes eran tres renglones genéricos —«lee o
 * pide que te expliquen el tema»— y la misma consigna de la clase aunque
 * hiciera falta cancha y compañeros.
 *
 *   · Lo que va a aprender: la descripción del tema en el PDC (el vocabulario
 *     de la norma), para que la familia sepa de qué se trata.
 *   · APRENDO (Saber), PRACTICO (Hacer) y REFLEXIONO (Ser): lo mismo que se
 *     anota después al recibir las fotos, así la foto se califica sola.
 *   · Educación Física con guía de clase: la página del cuadernillo va al final
 *     del PDF y la práctica es la versión «si llueve» de la guía, pensada para
 *     hacerla sin cancha. Sin guía: el banco de actividades del área, eligiendo
 *     las que se hacen en casa («con datos de tu tienda o tu casa»).
 *   · Salud: nada de esfuerzo físico, y con carga reducida, lo esencial.
 *
 * No inventa el contenido: sale del PDC, la guía y el banco de actividades.
 */
/** ¿La página del cuadernillo de esta guía se puede hacer sin el grupo? */
export const paginaSirveEnCasa = (guia) =>
  Boolean(guia?.pagina) && !/torneo|mi equipo|partido/i.test(JSON.stringify(guia.pagina))

export function tareaDeLaSemana(
  clase,
  { reducida = false, salud = false, area = '', nivel = '', grado = '', indice = 0 } = {},
) {
  const tema = String(clase?.tema ?? '').trim() || 'el tema de la semana'
  const guia = clase?.guia ?? null
  const aprender =
    String(clase?.descripcion ?? '').trim() ||
    (guia ? `${guia.titulo}. ${guia.reto}` : '') ||
    `Qué es «${tema}», para qué sirve y cómo se usa en la vida diaria.`

  const banco = actividadesDeTema(tema, { area, nivel, grado }).filter(
    (a) => a.tipo !== 'Criterio del PDC',
  )
  // Cada semana, otras actividades: con el mismo orden todas las semanas la
  // tarea se volvía «lo mismo con otro tema».
  const rotar = (lista) => lista.map((_, k) => lista[(k + indice) % lista.length])
  const de = (dim, tipos) =>
    rotar(tipos)
      .map((t) => banco.find((a) => a.dimension === dim && a.tipo === t))
      .find(Boolean) ?? banco.find((a) => a.dimension === dim)

  const aprendo = []
  const practico = []
  const reflexiono = []
  const foto = []

  // La página del cuadernillo sólo si se hace SIN el grupo: «Informe del
  // torneo» o «¿Cómo salió mi equipo?» no los puede llenar quien no estuvo.
  const paginaEnCasa = paginaSirveEnCasa(guia)
  if (guia) {
    if (paginaEnCasa) {
      aprendo.push(
        `Completa la página «${guia.pagina.titulo}» del cuadernillo (está al final de estas hojas).`,
      )
      foto.push(`la página «${guia.pagina.titulo}» completa`)
    } else {
      const a = de('Saber', ['Pregunta abierta', 'Respuesta corta'])
      if (a) aprendo.push(a.enunciado)
      foto.push('la hoja o el cuaderno con lo que escribiste')
    }
    // La práctica, con la meta de la guía y lo que hay en una casa. Los textos
    // de la guía son para la cancha («al sonar el silbato», «los capitanes…»).
    const meta = guia.evaluacion?.hacer1
    if (salud) {
      practico.push(
        `Sin esfuerzo físico: pide que te muestren cómo se hace «${guia.titulo}» (en un video o un dibujo) y explícalo con tus palabras o con un dibujo.`,
      )
      foto.push('tu explicación o tu dibujo')
    } else {
      practico.push(
        'Calienta 5 minutos: mueve cuello, hombros, brazos, cintura, rodillas y tobillos, y trota 1 minuto en tu lugar.',
      )
      practico.push(
        `Practica «${guia.titulo}» con lo que tengas en casa (un globo, una pelota de papel o de trapo, una pared o un blanco en el suelo)${
          meta?.medicion === 'conteo' && meta.meta
            ? `: intenta ${meta.meta} veces y anota cuántas lograste: ___ de ${meta.meta}.`
            : meta?.que
              ? `. Fíjate en esto: ${meta.que.toLowerCase()}.`
              : '.'
        }`,
      )
      foto.push('una foto o un video corto de tu práctica')
    }
  } else {
    const saber = ['Pregunta abierta', 'Respuesta corta', 'Procedimiento', 'Error frecuente']
    const a1 = de('Saber', saber)
    if (a1) aprendo.push(a1.enunciado)
    if (!reducida) {
      const a2 = rotar(saber)
        .map((t) => banco.find((a) => a.dimension === 'Saber' && a.tipo === t))
        .find((a) => a && a !== a1)
      if (a2) aprendo.push(a2.enunciado)
    }
    const h = de('Hacer', ['Problema del contexto', 'Aplicación', 'Resolución'])
    if (h)
      practico.push(salud ? `${h.enunciado} Hazlo con calma, sin esfuerzo físico.` : h.enunciado)
    foto.push('la hoja o el cuaderno con lo que escribiste', 'lo que hiciste o practicaste')
  }

  const r = de('Decidir', ['Utilidad', 'Compromiso'])
  reflexiono.push(r?.enunciado ?? `Cuenta en qué te sirve lo que aprendiste de «${tema}».`)
  reflexiono.push(
    rotar([
      'Cuéntale a alguien de tu casa lo que aprendiste esta semana.',
      'Escribe una pregunta que le harías a tu maestro(a) sobre este tema.',
      'Escribe qué fue lo más fácil y lo más difícil de esta semana.',
    ])[0],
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
