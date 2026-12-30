/**
 * Suma tarjetas a los juegos de la cartilla sin reescribir cada archivo.
 *
 * Revisión de calidad (dueño, 30-12-2026): 426 juegos tenían menos piezas que
 * las que pide su molde (tamanoJuegos.js) y 22 bancos eran el MISMO en dos o
 * más grados. Lo nuevo de cada grado vive en su archivo `masN.js`, al lado del
 * grado, para que una maestra lo revise de una sola vez.
 *
 * Formato de `mas`: { idDelJuego: { campo: lo que se suma } }
 *   grupos   { 'Grupo': 'a|b' }     canastas y mapa (el grupo ya debe existir)
 *   pares    'a=b|c=d'              parejas y escucha
 *   partes   'pista=nombre|…'       dibujo
 *   casos    [[situación, buena, ...malas]]   quehacer
 *   lineas   [{ titulo, pasos }]    linea
 *   patrones, mapas, lienzos, ejercicios, preguntas: se suman al final
 *   pasos    'a|b'                  reto
 * `cambiar`: { campo: valor } reemplaza el campo entero (bancos copiados entre
 * grados, opciones demasiado largas para 1.° y 2.°).
 *
 * Nunca toca el objeto `data` original: muchos bancos se comparten entre
 * grados (bancosCiencia.js) y sumar en uno los cambiaría en todos.
 */
const unir = (a, b) => [a, b].filter((x) => x && String(x).trim()).join('|')
const comoTexto = (x) => (Array.isArray(x) ? x.join('|') : (x ?? ''))

function sumar(data, extra) {
  const d = { ...data }
  for (const [campo, v] of Object.entries(extra)) {
    if (campo === 'cambiar') continue
    if (campo === 'grupos') {
      const gs = { ...d.grupos }
      for (const [g, ts] of Object.entries(v)) {
        if (!(g in gs)) throw new Error(`ampliar: el grupo «${g}» no existe`)
        gs[g] = unir(comoTexto(gs[g]), comoTexto(ts))
      }
      d.grupos = gs
    } else if (typeof v === 'string') {
      d[campo] = unir(comoTexto(d[campo]), v)
    } else if (Array.isArray(v)) {
      d[campo] = [...(d[campo] ?? []), ...v]
    } else {
      throw new Error(`ampliar: no sé sumar «${campo}»`)
    }
  }
  return { ...d, ...(extra.cambiar ?? {}) }
}

/** Aplica `mas` sobre la lista de juegos (en su lugar) y la devuelve. */
export function ampliar(juegos, mas) {
  const porId = new Map(juegos.map((j) => [j.id, j]))
  for (const [id, extra] of Object.entries(mas)) {
    const j = porId.get(id)
    if (!j) throw new Error(`ampliar: no hay juego «${id}»`)
    j.data = sumar(j.data, extra)
  }
  return juegos
}
