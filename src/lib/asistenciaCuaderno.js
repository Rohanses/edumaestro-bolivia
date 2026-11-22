/**
 * Pasar lista en el cuaderno: credenciales con QR, marcas del día y qué clase
 * toca ahora.
 *
 * POR QUÉ. El cuaderno imprimía la asistencia en blanco y el maestro la llenaba
 * a mano, hoja por hoja, y después volvía a copiarla al Excel. Aquí se pasa
 * lista con la cámara (o con el dedo) y las marcas viajan solas al registro y a
 * la nota de asistencia del SER.
 *
 * Nada de esto sale del equipo por sí solo: el guardado en la cuenta es un
 * interruptor aparte (decisión del usuario, 22-09-2026).
 *
 * Este archivo no toca la pantalla ni la base: son las reglas, para poder
 * probarlas.
 */

import { bloquesDeCurso, aMinutos } from './horarioCuaderno.js'

/** Las marcas del registro, en el orden en que se ofrecen. */
export const MARCAS = [
  { clave: 'A', nombre: 'Asistió', color: 'success' },
  { clave: 'R', nombre: 'Retraso', color: 'amber' },
  { clave: 'L', nombre: 'Licencia', color: 'slate' },
  { clave: 'F', nombre: 'Falta', color: 'danger' },
]

export const esMarca = (m) => MARCAS.some((x) => x.clave === m)

/**
 * Lo que lleva escrito el QR de la credencial.
 *
 * DOS FORMAS. Hasta noviembre de 2026 se imprimía `pdcfaster:est:<código>`. Desde
 * el 10-11-2026 va `PDCF:E:<CÓDIGO>`, todo en mayúsculas: con sólo mayúsculas,
 * cifras y «:» el QR usa el modo alfanumérico y sale con MENOS cuadritos (25 en
 * vez de 29 por lado), cada uno más grande en el papel y más fácil de leer de
 * lejos con la cámara en vivo. Las credenciales ya impresas siguen sirviendo:
 * `leerQR` acepta las dos.
 */
export const PREFIJO_QR = 'pdcfaster:est:'
export const PREFIJO_QR_CORTO = 'PDCF:E:'

const limpio = (v) =>
  String(v ?? '')
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .replace(/\s+/g, ' ')
    .trim()
    .toUpperCase()

/**
 * La identidad del estudiante dentro del cuaderno: su RUDE si lo tiene y, si no,
 * su nombre con el curso. No es un dato nuevo, es lo que ya está en la lista.
 */
export const claveEstudiante = (student, curso) =>
  limpio(student?.rude) && limpio(student.rude) !== 'PENDIENTE'
    ? `R:${limpio(student.rude)}`
    : `N:${limpio(student?.name)}|${limpio(curso?.grade)}${limpio(curso?.parallel)}`

/** El resumen (SHA-256, 8 bytes en hexadecimal) de una clave. */
async function resumir(clave) {
  const resumen = await crypto.subtle.digest('SHA-256', new TextEncoder().encode(clave))
  return [...new Uint8Array(resumen)]
    .slice(0, 8)
    .map((b) => b.toString(16).padStart(2, '0'))
    .join('')
}

/**
 * El código que va impreso en el QR. Es un resumen (SHA-256) de la clave, no la
 * clave: la credencial se puede perder y no debe llevar escrito el RUDE ni el
 * nombre del estudiante. Es estable: volver a subir la misma lista da el mismo
 * código, así que las credenciales impresas siguen sirviendo.
 */
export async function codigoDeEstudiante(student, curso) {
  return resumir(claveEstudiante(student, curso))
}

/** El texto completo del QR de un estudiante (la forma corta, ver PREFIJO_QR_CORTO). */
export const textoQR = (codigo) => `${PREFIJO_QR_CORTO}${String(codigo).toUpperCase()}`

/**
 * Los códigos de todos los estudiantes de un curso: código → clave.
 *
 * También los de sus claves ANTERIORES (`clavesAntes`, ver editarEstudiante):
 * corregir un nombre o ponerle el RUDE cambia el código, y las credenciales y
 * hojas que ya estaban impresas decían «no es de este curso» (10-11-2026).
 */
export async function codigosDelCurso(curso) {
  const pares = []
  for (const s of curso?.students ?? []) {
    const clave = claveEstudiante(s, curso)
    for (const vieja of s.clavesAntes ?? []) pares.push([await resumir(vieja), clave])
    pares.push([await resumir(clave), clave])
  }
  // La clave de hoy gana si algún código antiguo coincidiera con uno vigente.
  return Object.fromEntries(pares)
}

/**
 * Una firma de la lista que cambia cuando cambia un nombre o un RUDE: sirve de
 * clave para recalcular los códigos. Antes sólo contaba estudiantes y, tras
 * corregir un nombre, la cámara seguía con los códigos viejos hasta recargar.
 */
export const firmaDeLista = (curso) =>
  (curso?.students ?? []).map((s) => `${s.name}|${s.rude ?? ''}|${(s.clavesAntes ?? []).length}`).join('~')

/** El código de una credencial, en minúsculas, o null si el QR no es una credencial. */
export function codigoDeCredencial(texto) {
  const crudo = String(texto ?? '').trim()
  if (crudo.startsWith(PREFIJO_QR)) return crudo.slice(PREFIJO_QR.length).toLowerCase()
  if (crudo.toUpperCase().startsWith(PREFIJO_QR_CORTO)) return crudo.slice(PREFIJO_QR_CORTO.length).toLowerCase()
  return null
}

/** El error que avisa que la lista del curso todavía se está preparando. */
export const PREPARANDO = 'Preparando la lista del curso…'

/**
 * Lee lo que devolvió la cámara. Devuelve la clave del estudiante o lanza un
 * error con un mensaje que el maestro entienda: en la cancha no sirve un
 * «undefined».
 */
export function leerQR(texto, codigos) {
  const codigo = codigoDeCredencial(texto)
  if (!codigo) {
    if (String(texto ?? '').includes('hoja:') || /^PDCF:H:/i.test(String(texto ?? '').trim()))
      throw new Error('Esa es una hoja de respuestas: léela desde la prueba, en Evaluaciones.')
    throw new Error('Ese QR no es una credencial de PDCFast.')
  }
  if (!codigos) throw new Error(PREPARANDO)
  const clave = codigos[codigo]
  if (!clave)
    throw new Error(
      'Esa credencial no es de este curso, o se imprimió antes de corregir la lista. Si es de este curso, vuelve a imprimir su credencial.',
    )
  return clave
}

/** Pone una marca sin tocar lo anterior (estado inmutable de React). */
export function ponerMarca(marcas, { cursoId, fecha, clave, marca }) {
  if (!cursoId || !fecha || !clave) return marcas
  const dia = { ...(marcas?.[cursoId]?.[fecha] ?? {}) }
  if (marca) dia[clave] = marca
  else delete dia[clave]
  return { ...marcas, [cursoId]: { ...(marcas?.[cursoId] ?? {}), [fecha]: dia } }
}

/** Marca a todos los que no tienen nada puesto (el botón «los demás asistieron»). */
export function completarDia(marcas, { cursoId, fecha, curso, marca = 'A' }) {
  let salida = marcas
  for (const s of curso?.students ?? []) {
    const clave = claveEstudiante(s, curso)
    if (!marcas?.[cursoId]?.[fecha]?.[clave]) salida = ponerMarca(salida, { cursoId, fecha, clave, marca })
  }
  return salida
}

/** Cuántas A, F, R y L lleva cada estudiante del curso en las fechas dadas. */
export function resumenDelCurso(marcas, { cursoId, curso, fechas = [] }) {
  const porEstudiante = {}
  for (const s of curso?.students ?? []) {
    const clave = claveEstudiante(s, curso)
    const cuenta = { A: 0, F: 0, R: 0, L: 0, dias: 0 }
    for (const f of fechas) {
      const m = marcas?.[cursoId]?.[f]?.[clave]
      if (!esMarca(m)) continue
      cuenta[m] += 1
      cuenta.dias += 1
    }
    porEstudiante[clave] = cuenta
  }
  return porEstudiante
}

/** Cuántas fechas de este curso ya tienen alguna marca puesta. */
export const fechasPasadas = (marcas, cursoId, fechas = []) =>
  fechas.filter((f) => Object.keys(marcas?.[cursoId]?.[f] ?? {}).length > 0)

/**
 * Qué clase toca. Con el horario escrito, el curso cuya hora contiene este
 * momento; si ninguna, la siguiente de hoy; si ya terminaron, la última de hoy.
 * Sin horario, el primer curso que tenga clase hoy. null si hoy no hay clase.
 */
export function claseAhora({ grupos = [], diasPorCurso = {}, horasPorCurso = {}, ahora = new Date() }) {
  const dia = ahora.getDay()
  const minutos = ahora.getHours() * 60 + ahora.getMinutes()
  const deHoy = []
  for (const g of grupos) {
    const bloques = bloquesDeCurso({ dias: diasPorCurso[g.id] ?? [], horas: horasPorCurso[g.id] ?? {}, turno: g.shift })
    for (const b of bloques) {
      if (b.dia !== dia) continue
      deHoy.push({ grupo: g, bloque: b, inicio: aMinutos(b.inicio), fin: aMinutos(b.fin) })
    }
  }
  if (!deHoy.length) return null
  const conHora = deHoy.filter((x) => x.inicio !== null).sort((a, b) => a.inicio - b.inicio)
  if (!conHora.length) return { grupo: deHoy[0].grupo, bloque: deHoy[0].bloque, estado: 'sin-hora' }
  const ahoraMismo = conHora.find((x) => minutos >= x.inicio && (x.fin === null || minutos <= x.fin))
  if (ahoraMismo) return { grupo: ahoraMismo.grupo, bloque: ahoraMismo.bloque, estado: 'en-curso' }
  const siguiente = conHora.find((x) => minutos < x.inicio)
  if (siguiente) return { grupo: siguiente.grupo, bloque: siguiente.bloque, estado: 'siguiente' }
  const ultima = conHora.at(-1)
  return { grupo: ultima.grupo, bloque: ultima.bloque, estado: 'terminada' }
}

/**
 * La asistencia de una foto de la mesa: los que dejaron su credencial.
 *
 * Sólo se marca a quien no tiene nada puesto ese día: si el maestro ya le puso
 * una licencia a mano, la foto no la pisa. Con `marca: 'R'` sirve para la
 * segunda foto, la de los que llegaron tarde.
 * @returns { marcas, marcados, yaEstaban, ajenos, faltan }
 */
export function marcarDesdeFoto({ marcas, cursoId, fecha, curso, textos = [], codigos = {}, marca = 'A', pisarLicencia = () => false }) {
  let salida = marcas
  const marcados = []
  const yaEstaban = []
  let ajenos = 0
  const vistos = new Set()
  for (const texto of textos) {
    let clave
    try {
      clave = leerQR(texto, codigos)
    } catch {
      ajenos += 1
      continue
    }
    if (vistos.has(clave)) continue
    vistos.add(clave)
    const estudiante = (curso?.students ?? []).find((s) => claveEstudiante(s, curso) === clave)
    // La licencia de una ausencia larga sí se pisa (`pisarLicencia`): si su
    // tarjeta está en la mesa, volvió. La puesta a mano por un día, no.
    const antes = salida?.[cursoId]?.[fecha]?.[clave]
    if (antes && !(antes === 'L' && pisarLicencia(clave))) yaEstaban.push(estudiante?.name ?? clave)
    else {
      salida = ponerMarca(salida, { cursoId, fecha, clave, marca })
      marcados.push(estudiante?.name ?? clave)
    }
  }
  const faltan = (curso?.students ?? []).filter((s) => !salida?.[cursoId]?.[fecha]?.[claveEstudiante(s, curso)])
  return { marcas: salida, marcados, yaEstaban, ajenos, faltan }
}

/**
 * Una lectura de credencial registra la asistencia UNA vez: si el estudiante ya
 * tiene su marca de ese día (A, R, L o F), no se toca. Devuelve `null` en ese
 * caso, para que quien llama no guarde nada.
 */
export function registrarLectura(marcas, { cursoId, fecha, clave, marca = 'A', pisarLicencia = false }) {
  const antes = marcas?.[cursoId]?.[fecha]?.[clave]
  if (antes && !(antes === 'L' && pisarLicencia)) return null
  return ponerMarca(marcas, { cursoId, fecha, clave, marca })
}

/**
 * ¿Ya hubo una tanda de lecturas hoy? Las licencias NO cuentan: se ponen de
 * antemano (un estudiante de viaje tiene L en todas sus clases) y, contadas
 * como tanda, la primera foto del día marcaba retraso a todo el curso.
 */
export const hayLecturasDelDia = (delDia) => Object.values(delDia ?? {}).some((m) => m && m !== 'L')

/** Minutos después del inicio de la clase en que una llegada ya es retraso. */
export const TOLERANCIA_RETRASO = 5

/**
 * Qué marca una tanda de lecturas (una foto, o una vez que se abre la cámara).
 *
 * La regla del usuario (28-09-2026): la PRIMERA tanda del día es asistencia,
 * sin retrasos, aunque se lea tarde; las SIGUIENTES son retraso si ya pasaron
 * los 5 minutos desde el inicio de esa clase según su horario. Se decide por
 * tanda y no por lectura: si no, en la primera foto todos menos el primero
 * saldrían con retraso.
 *
 * Sin hora en el horario o pasando lista de otro día no se puede saber: la
 * segunda tanda queda como retraso (`sinHora`), que es lo que el maestro
 * cambia a mano si no corresponde.
 */
export function marcaDeLaTanda({ yaHayMarcas, horas, fecha, ahora = new Date(), sinHora = 'R' }) {
  if (!yaHayMarcas) return 'A'
  const [a, m, d] = String(fecha ?? '').split('-').map(Number)
  const dia = new Date(a, (m || 1) - 1, d || 1)
  const esHoy =
    dia.getFullYear() === ahora.getFullYear() && dia.getMonth() === ahora.getMonth() && dia.getDate() === ahora.getDate()
  const inicio = aMinutos(horas?.[dia.getDay()]?.inicio)
  if (!esHoy || inicio === null) return sinHora
  const minutosAhora = ahora.getHours() * 60 + ahora.getMinutes()
  return minutosAhora > inicio + TOLERANCIA_RETRASO ? 'R' : 'A'
}

/**
 * La fecha con que abre la lista de un curso: la clase de hoy; si hoy no toca,
 * la última clase que ya pasó (nunca una futura si hay alguna pasada).
 */
export function fechaPorDefecto(fechas = [], hoy) {
  if (fechas.includes(hoy)) return hoy
  return [...fechas].reverse().find((f) => f <= hoy) || fechas[0] || hoy
}

/**
 * La fecha al cambiar de curso en «Pasar lista». Si el curso nuevo también
 * tiene clase ese día (dos cursos del viernes) se queda; si no, vuelve a la de
 * ese curso. ANTES SE QUEDABA SIEMPRE: el selector mostraba otra fecha y las
 * marcas se guardaban en un día que no era de clase de ese curso, donde no se
 * veían, y la clase verdadera seguía «pendiente» (5.° B, 20-11-2026).
 */
export function fechaAlCambiarCurso({ fecha, fechasNuevas = [], hoy }) {
  return fechasNuevas.includes(fecha) ? fecha : fechaPorDefecto(fechasNuevas, hoy)
}

/**
 * Por qué avisar antes de pasar lista en esta fecha: 'futura' (todavía no
 * llega), 'sin-clase' (ese curso no tiene clase ese día) o null. Las licencias
 * sí se anotan antes o después a propósito (dueño, 22-11-2026), así que esto
 * avisa, no bloquea.
 */
export function avisoDeFecha({ fecha, fechas = [], hoy }) {
  if (!fecha) return null
  if (fecha > hoy) return 'futura'
  if (fechas.length && !fechas.includes(fecha)) return 'sin-clase'
  return null
}
