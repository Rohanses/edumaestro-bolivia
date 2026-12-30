import { tienePlan } from './editorPlan.js'
import { cortoFrecuencia } from './frecuenciaPruebas.js'

/**
 * Lo que sigue a «¿Qué PDC te toca?» cuando el PDC se hace con preguntas
 * (dueño, 29-12-2026: «PDCFaster más sencillo», el PDC paso a paso hasta el Word).
 *
 * Antes, al contestar la última pregunta aparecía el editor entero de golpe:
 * temas, «Armar mi plan», la tabla, la Estrategia, el fortalecimiento, las
 * adaptaciones, el encabezado, Evaluar, Vista previa y Descargar. Ahora siguen
 * las preguntas, una por pantalla:
 *
 *   1. `temas`  «Estos temas te tocan»: los sugeridos, con «Sí» o «Cambiar».
 *   2. `sumar`  «¿Quieres sumar algo?»: sólo lo que va con ese curso.
 *   3. `listo`  «Tu PDC está listo»: un botón, descargar el Word.
 *
 * El editor de siempre no se toca: queda a un enlace («Quiero revisar y
 * cambiar la tabla») y sigue abriendo directo para un PDC ya guardado, un
 * borrador o la guía en vivo. Los datos son los mismos `pdc`, así que el
 * documento, los créditos y el historial no cambian en nada.
 */
export const PASOS_TERMINAR = ['temas', 'sumar', 'listo']

/**
 * ¿Se termina el PDC con preguntas? Sólo si se empezó con preguntas y es un
 * PDC nuevo: un PDC ya guardado se corrige en la tabla («Cambiar un PDC ya
 * hecho → abre directo la tabla, como hoy»), y la guía en vivo señala botones
 * del editor que aquí no están.
 */
export function terminarConPreguntas({ modoPreguntas, guiaActiva, pdcGuardado }) {
  return Boolean(modoPreguntas) && !guiaActiva && !pdcGuardado
}

/** El paso al que se vuelve con «Atrás» (`null` = a las preguntas del principio). */
export function pasoAnterior(paso) {
  const i = PASOS_TERMINAR.indexOf(paso)
  return i > 0 ? PASOS_TERMINAR[i - 1] : null
}

/** «Paso 2 de 3», para la barra de arriba. */
export function numeroDePaso(paso) {
  return PASOS_TERMINAR.indexOf(paso) + 1
}

/**
 * Si la pantalla de temas arma el plan o sólo sigue.
 *
 * POR QUÉ. Quien vuelve con «Atrás» desde «¿Sumar algo?» ya tiene su plan: si el
 * botón lo volviera a armar se perderían las semanas sin que nada cambiara. Los
 * temas que cambie ahí se rearman materia por materia desde «Cambiar».
 */
export const debeArmar = (areas = []) => !areas.some(tienePlan)

/**
 * Lo que se suma, para el resumen de «Tu PDC está listo». Cuenta lo que el
 * maestro agregó en «¿Quieres sumar algo?», sin mirar cómo se guarda en el Word.
 */
export function extrasDelPDC(pdc = {}) {
  const areas = pdc.areas ?? []
  const extras = []
  const conEstrategia = areas.filter((a) => a?.estrategia).length
  if (conEstrategia)
    extras.push(
      `Estrategia Nacional en ${conEstrategia} ${conEstrategia === 1 ? 'materia' : 'materias'}`,
    )
  const fort = (pdc.fortalecimiento ?? []).length
  if (fort) extras.push(`${fort} ${fort === 1 ? 'actividad' : 'actividades'} de fortalecimiento`)
  const nee = (pdc.adaptaciones?.significativas ?? []).length
  if (nee) extras.push(`adaptaciones para ${nee} ${nee === 1 ? 'estudiante' : 'estudiantes'}`)
  else if (String(pdc.adaptaciones?.general ?? '').trim()) extras.push('adaptaciones curriculares')
  const pruebas = cortoFrecuencia(pdc.pruebas)
  if (pruebas) extras.push(`una prueba escrita ${pruebas}`)
  return extras
}

/**
 * Las semanas de cada materia en una línea por semana, como las ve el maestro:
 * «Semana 1 · Números naturales». Una semana sin tema queda dicha, no escondida:
 * saldría en blanco en el Word.
 */
export function resumenDelPlan(pdc = {}) {
  return (pdc.areas ?? []).map((a) => ({
    area: a.area,
    completa: tienePlan(a) && Boolean(a.objetivo),
    semanas: (a.semanas ?? []).map((s, i) => ({
      n: i + 1,
      tema: s?.contenido?.titulo?.trim() || s?.secuencia?.titulo?.trim() || '',
      armada: Boolean(s?.secuencia),
    })),
  }))
}
