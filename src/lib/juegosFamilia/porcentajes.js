/**
 * Ayuda de porcentajes para 6.° (dueño, 19-11-2026: «dar un apoyo coherente
 * para solucionar porcentajes»). Antes sólo había una frase («25 % es 25 de
 * cada 100») y ningún «¿No te sale?».
 *
 * La ayuda es la CUADRÍCULA DE 100: el total se reparte en 100 cuadritos,
 * agrupados en partes que el niño pinta.
 * - Porcentajes de 10 en 10 (10, 20, 30…): 10 columnas, cada una es el 10 %.
 *   Es «el camino del 10 %»: el 10 % es dividir entre 10, y el 30 % son tres.
 * - 25 % y 75 %: 4 cuadrados de 25 cuadritos (la cuarta parte).
 * - 5 %, 15 %, 35 %…: 20 medias columnas de 5 % (la mitad del 10 %).
 * En un descuento, lo que queda SIN pintar es lo que se paga.
 *
 * Cada respuesta equivocada típica trae su propia explicación (`errores`), que
 * pistasError.js usa antes que sus reglas generales.
 */

const coma = (x) => String(Math.round(x * 100) / 100).replace('.', ',')

/** En cuántas partes iguales se agrupan los 100 cuadritos. */
export const partesPara = (pc) => (pc % 10 === 0 ? 10 : pc % 25 === 0 ? 4 : 20)

/** ¿A qué parte pertenece el cuadrito (fila, columna) de la cuadrícula 10 × 10? */
export function grupoDe(fila, col, partes) {
  if (partes === 10) return col
  if (partes === 4) return (fila < 5 ? 0 : 2) + (col < 5 ? 0 : 1)
  return col * 2 + (fila < 5 ? 0 : 1)
}

/**
 * El camino corto para cada porcentaje, dicho como en el cuaderno. Dice QUÉ
 * cuenta hacer, no el resultado: es la pista que lee después de equivocarse y
 * no debe regalarle la respuesta.
 */
export function caminoDe(pc, total) {
  const t = coma(total)
  if (pc === 50) return `El 50 % es la mitad: divide ${t} entre 2.`
  if (pc === 25) return `El 25 % es la cuarta parte: divide ${t} entre 4 (la mitad de la mitad).`
  if (pc === 75) return `El 75 % son 3 cuartas partes: divide ${t} entre 4 y multiplica por 3.`
  if (pc === 10) return `El 10 % es dividir entre 10: ${t} ÷ 10.`
  if (pc % 10 === 0) return `Primero el 10 %: ${t} ÷ 10. El ${pc} % son ${pc / 10} veces eso.`
  if (pc === 5) return `Primero el 10 % (${t} ÷ 10). El 5 % es la mitad de eso.`
  return `Primero el 10 % (${t} ÷ 10) y el 5 %, que es su mitad. Junta los que hagan ${pc} %.`
}

/**
 * Los datos que necesita la ayuda. `modo` 'parte' (el 20 % de 80) o
 * 'descuento' (80 Bs. con 20 % de descuento: se paga lo que queda).
 */
export function ayudaPorcentaje(pc, total, modo = 'parte') {
  const partes = partesPara(pc)
  return {
    ayudaTipo: 'porcentaje',
    pc,
    total,
    modoPorc: modo,
    partes,
    objetivo: (pc * partes) / 100,
    pintadas: [],
  }
}

/** Ya pintó justo el porcentaje que se pide. */
export const porcentajeListo = (e) => e.pintadas.length === e.objetivo

/**
 * Explicación por respuesta equivocada. `fmt` da el texto de cada opción tal
 * como aparece en el botón (número suelto o «Bs. 12,00»).
 */
export function erroresPorcentaje(pc, total, modo, fmt = (x) => x) {
  const parte = (pc * total) / 100
  const e = {}
  const poner = (valor, texto) => {
    const k = String(fmt(valor))
    if (valor !== (modo === 'descuento' ? total - parte : parte) && !e[k])
      e[k] = { tipo: 'porcentaje', texto }
  }
  if (modo === 'descuento') {
    poner(
      parte,
      `${fmt(parte)} es el descuento, lo que te rebajan. Falta restarlo: ${coma(total)} − ${coma(parte)}.`,
    )
    poner(
      total - pc,
      `Restaste ${pc} directo, pero ${pc} % no son ${pc} bolivianos. Primero calcula cuánto es el ${pc} % de ${coma(total)}.`,
    )
    poner(total, 'Ese es el precio sin descuento. Con descuento se paga menos.')
  } else {
    poner(
      pc,
      `${pc} es el número del porcentaje, no la respuesta: el ${pc} % de ${coma(total)} es ${pc} de cada 100. ${caminoDe(pc, total)}`,
    )
    poner(
      pc + total,
      `Sumaste ${pc} + ${coma(total)}. El ${pc} % es una parte de ${coma(total)}: tiene que salir menos.`,
    )
    poner(total - pc, `Restaste ${pc}. El ${pc} % no es quitar ${pc}: es tomar ${pc} de cada 100.`)
    poner(
      (pc * total) / 10,
      `Te pasaste: dividiste entre 10 en vez de entre 100. ${caminoDe(pc, total)}`,
    )
  }
  return e
}

/** Lo que dice la cuadrícula mientras el niño pinta. */
export function mensajePorcentaje(e) {
  const valor = e.total / e.partes
  const pcParte = 100 / e.partes
  const n = e.pintadas.length
  const base = `Cada parte es el ${coma(pcParte)} % = ${coma(valor)}.`
  if (n < e.objetivo)
    return {
      ok: false,
      texto: n
        ? `${base} Pintaste ${n} (${coma(n * pcParte)} %). Pinta hasta llegar al ${e.pc} %.`
        : `${base} Pinta partes hasta llegar al ${e.pc} %.`,
    }
  if (n > e.objetivo)
    return {
      ok: false,
      texto: `Te pasaste: pintaste el ${coma(n * pcParte)} %. Quita ${n - e.objetivo}.`,
    }
  const partes = `${n} ${n === 1 ? 'parte' : 'partes'} de ${coma(valor)}`
  // No dice el resultado: lo cuenta el niño, como con el maple.
  return e.modoPorc === 'descuento'
    ? {
        ok: true,
        texto: `¡Listo, pintaste el ${e.pc} %! Lo pintado es el descuento: ${partes}. Lo que pagas es lo que quedó sin pintar: ${coma(e.total)} menos el descuento.`,
      }
    : {
        ok: true,
        texto: `¡Listo, pintaste el ${e.pc} %! Son ${partes}: júntalas y elige la respuesta.`,
      }
}
