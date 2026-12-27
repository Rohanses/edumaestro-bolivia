/**
 * Las tres metas de la prueba en Perú (pieza 8 del plan, 27-12-2026), medidas
 * durante 6 semanas: 300 docentes que crean al menos una sesión, 40 % que
 * vuelven a crear otra, y 30 que pagan.
 *
 * POR QUÉ con `eventos_uso` y no con una tabla nueva: la tabla de eventos ya
 * existe, acepta cualquier nombre de evento y sólo el administrador la lee. Así
 * la medición no necesita migración. «Crear una sesión» = descargar su Word,
 * porque la sesión no se guarda en la cuenta: el Word es lo que el docente se
 * lleva.
 */

export const EVENTO_SESION = 'peru_docx_descargado'
export const EVENTO_PAGO = 'peru_pago_aprobado'

export const METAS = { crean: 300, vuelven: 0.4, pagan: 30 }

const DIA = 86_400_000
// «Vuelve» = descarga otra sesión otro día, dentro de las 2 semanas siguientes a
// la primera. Una segunda descarga el mismo día es corregir, no volver.
const VENTANA_VUELTA_DIAS = 14

const diaDe = (iso) => new Date(iso).toISOString().slice(0, 10)

export function calcularMetas(eventos = []) {
  const porDocente = new Map()
  const pagaron = new Set()
  for (const e of eventos) {
    if (!e?.user_id) continue
    if (e.evento === EVENTO_PAGO) pagaron.add(e.user_id)
    if (e.evento !== EVENTO_SESION) continue
    const lista = porDocente.get(e.user_id) ?? []
    lista.push(e.created_at)
    porDocente.set(e.user_id, lista)
  }
  let vuelven = 0
  let sesiones = 0
  for (const fechas of porDocente.values()) {
    sesiones += fechas.length
    const orden = fechas.map((f) => new Date(f).getTime()).sort((a, b) => a - b)
    const primero = orden[0]
    const diaPrimero = diaDe(primero)
    if (orden.some((t) => diaDe(t) !== diaPrimero && t - primero <= VENTANA_VUELTA_DIAS * DIA))
      vuelven++
  }
  const crean = porDocente.size
  return {
    crean,
    sesiones,
    vuelven,
    tasaVuelven: crean ? vuelven / crean : 0,
    pagan: pagaron.size,
    cumple: {
      crean: crean >= METAS.crean,
      vuelven: crean > 0 && vuelven / crean >= METAS.vuelven,
      pagan: pagaron.size >= METAS.pagan,
    },
  }
}
