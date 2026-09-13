/**
 * El calendario escolar del cuaderno pedagógico.
 *
 * POR QUÉ. El cuaderno repartía un número fijo de sesiones seguidas desde el
 * 2 de febrero, sin mirar los trimestres: con lo que venía puesto (18 sesiones,
 * un día por semana) el 1er trimestre terminaba el 1 de junio y el 3ro en
 * febrero del año siguiente. Ahora cada trimestre tiene sus fechas —las de la
 * RM 0001/2026, editables— y las clases son los días elegidos dentro de ellas,
 * sin feriados.
 *
 * Todo trabaja con fechas ISO (AAAA-MM-DD) en hora local: un Date en UTC corre
 * la fecha un día en Bolivia (UTC-4) al formatearla.
 */

/** RM 0001/2026, Art. 4: 200 días en tres trimestres. */
const TRIMESTRES_RM = {
  2026: {
    'trimestre-1': { inicio: '2026-02-02', fin: '2026-05-08' },
    // Incluye los 10 días de descanso pedagógico, cuyas fechas la RM no fija.
    'trimestre-2': { inicio: '2026-05-11', fin: '2026-08-31' },
    'trimestre-3': { inicio: '2026-09-01', fin: '2026-12-02' },
  },
}

export const pad = (n) => String(n).padStart(2, '0')

export const aISO = (d) => `${d.getFullYear()}-${pad(d.getMonth() + 1)}-${pad(d.getDate())}`

export function desdeISO(iso) {
  const m = String(iso ?? '').match(/^(\d{4})-(\d{2})-(\d{2})$/)
  if (!m) return null
  const d = new Date(Number(m[1]), Number(m[2]) - 1, Number(m[3]))
  return d.getMonth() === Number(m[2]) - 1 ? d : null
}

const sumarDias = (d, n) => new Date(d.getFullYear(), d.getMonth(), d.getDate() + n)

/**
 * Las fechas de cada periodo por defecto. Para la gestión 2026 son las de la RM;
 * para otra gestión se proponen los mismos días del año (hay que verificarlos con
 * la RM de esa gestión). EPJA trabaja por semestres con calendario propio del
 * CEA: se dejan vacíos para que el maestro los ponga.
 */
export function rangosPorDefecto(sistema, gestion) {
  if (sistema === 'epja') {
    return { 'semestre-1': { inicio: '', fin: '' }, 'semestre-2': { inicio: '', fin: '' } }
  }
  const anio = Number(gestion) || 2026
  const base = TRIMESTRES_RM[anio] ?? TRIMESTRES_RM[2026]
  const cambiarAnio = (iso) => (TRIMESTRES_RM[anio] ? iso : `${anio}${iso.slice(4)}`)
  return Object.fromEntries(
    Object.entries(base).map(([id, r]) => [id, { inicio: cambiarAnio(r.inicio), fin: cambiarAnio(r.fin) }]),
  )
}

/** ¿Las fechas de esta gestión salen de una RM que la app conoce? */
export const rangosOficiales = (sistema, gestion) =>
  sistema !== 'epja' && Boolean(TRIMESTRES_RM[Number(gestion)])

/** Domingo de Pascua (algoritmo anónimo gregoriano). */
export function pascua(anio) {
  const a = anio % 19
  const b = Math.floor(anio / 100)
  const c = anio % 100
  const d = Math.floor(b / 4)
  const e = b % 4
  const f = Math.floor((b + 8) / 25)
  const g = Math.floor((b - f + 1) / 3)
  const h = (19 * a + b - d - g + 15) % 30
  const i = Math.floor(c / 4)
  const k = c % 4
  const l = (32 + 2 * e + 2 * i - h - k) % 7
  const m = Math.floor((a + 11 * h + 22 * l) / 451)
  const mes = Math.floor((h + l - 7 * m + 114) / 31)
  const dia = ((h + l - 7 * m + 114) % 31) + 1
  return new Date(anio, mes - 1, dia)
}

/**
 * Feriados nacionales de Bolivia. Los departamentales (16 de julio en La Paz,
 * 14 de septiembre en Cochabamba…) y el descanso pedagógico dependen del lugar:
 * el maestro los agrega como fechas sin clase.
 */
export function feriadosNacionales(gestion) {
  const anio = Number(gestion) || new Date().getFullYear()
  const p = pascua(anio)
  const fijo = (mes, dia) => aISO(new Date(anio, mes - 1, dia))
  return [
    { fecha: fijo(1, 1), nombre: 'Año Nuevo' },
    { fecha: fijo(1, 22), nombre: 'Estado Plurinacional' },
    { fecha: aISO(sumarDias(p, -48)), nombre: 'Carnaval (lunes)' },
    { fecha: aISO(sumarDias(p, -47)), nombre: 'Carnaval (martes)' },
    { fecha: aISO(sumarDias(p, -2)), nombre: 'Viernes Santo' },
    { fecha: fijo(5, 1), nombre: 'Día del Trabajo' },
    { fecha: aISO(sumarDias(p, 60)), nombre: 'Corpus Christi' },
    { fecha: fijo(6, 21), nombre: 'Año Nuevo Andino Amazónico' },
    { fecha: fijo(8, 6), nombre: 'Día de la Patria' },
    { fecha: fijo(11, 2), nombre: 'Todos Santos' },
    { fecha: fijo(12, 25), nombre: 'Navidad' },
  ].sort((a, b) => a.fecha.localeCompare(b.fecha))
}

/** Todas las fechas de un rango, ambos extremos incluidos. Vacío si está al revés. */
export function expandirRango(desde, hasta) {
  const a = desdeISO(desde)
  const b = desdeISO(hasta || desde)
  if (!a || !b || b < a) return []
  const fechas = []
  for (let d = a; d <= b && fechas.length < 400; d = sumarDias(d, 1)) fechas.push(aISO(d))
  return fechas
}

/** Los días de clase de un periodo: los días de la semana elegidos, sin las fechas sin clase. */
export function fechasDeClase({ inicio, fin, dias = [], sinClase = new Set() }) {
  const dSet = new Set(dias)
  return expandirRango(inicio, fin).filter(
    (iso) => dSet.has(desdeISO(iso).getDay()) && !sinClase.has(iso),
  )
}

/**
 * Las fechas sin clase de la gestión: los feriados nacionales (menos los que el
 * maestro quitó, si en su unidad sí hay clases) más las que agregó.
 */
export function fechasSinClase({ gestion, quitados = [], agregadas = [] }) {
  const fuera = new Set(quitados)
  return new Set([
    ...feriadosNacionales(gestion)
      .map((f) => f.fecha)
      .filter((f) => !fuera.has(f)),
    ...agregadas,
  ])
}

/** Agrupa fechas sueltas en rangos de días seguidos, para mostrarlas cortas. */
export function agruparRangos(fechas = []) {
  const orden = [...new Set(fechas)].filter((f) => desdeISO(f)).sort()
  const rangos = []
  for (const f of orden) {
    const ultimo = rangos.at(-1)
    if (ultimo && aISO(sumarDias(desdeISO(ultimo.hasta), 1)) === f) ultimo.hasta = f
    else rangos.push({ desde: f, hasta: f })
  }
  return rangos
}

/**
 * El periodo en curso según la fecha: el que la contiene; entre dos periodos, el
 * que viene; antes del primero, el primero; después del último, el último.
 * Decide qué trimestre trae marcado el cuaderno: quien entra a trabajar en el 3er
 * trimestre no necesita los dos anteriores (pedido del usuario, 2026-09-13).
 */
export function periodoActual(periodos = [], rangos = {}, hoy = new Date()) {
  const iso = typeof hoy === 'string' ? hoy : aISO(hoy)
  const conFechas = periodos.filter((p) => desdeISO(rangos[p.id]?.inicio) && desdeISO(rangos[p.id]?.fin))
  if (!conFechas.length) return periodos[0]?.id ?? null
  const dentro = conFechas.find((p) => iso >= rangos[p.id].inicio && iso <= rangos[p.id].fin)
  if (dentro) return dentro.id
  const siguiente = conFechas.find((p) => iso < rangos[p.id].inicio)
  return (siguiente ?? conFechas.at(-1)).id
}
