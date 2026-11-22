import { aMinutos, bloquesDeCurso } from './horarioCuaderno.js'

/**
 * Los pendientes del Cuaderno, para mostrarlos en Inicio (dueño, 21-11-2026:
 * «que se note el horario del maestro, cuándo pasar lista y sus pendientes»).
 *
 * POR QUÉ ASÍ. Los avisos ya los calcula el Cuaderno (lib/avisosCuaderno.js);
 * Inicio no los recalcula —eso duplicaría el calendario—, sólo lee lo que el
 * Cuaderno deja al guardarse, como con el resumen de hoy (lib/resumenHoy.js).
 * Y como ese resumen, NO lleva nombres de estudiantes: el aviso de tareas de un
 * ausente se junta por curso.
 */
export const PREFIJO_PENDIENTES = 'cuaderno_pendientes_v1:'
export const MAX_PENDIENTES_INICIO = 3

export function armarPendientes(avisos = [], grupos = []) {
  const etiqueta = Object.fromEntries(grupos.map((g) => [g.id, g.label]))
  const salida = []
  const tareasPorCurso = {}
  for (const a of avisos) {
    if (a.tipo === 'tareas') {
      tareasPorCurso[a.cursoId] = (tareasPorCurso[a.cursoId] ?? 0) + 1
      continue
    }
    const { tipo, cursoId, periodoId, num, fecha, texto } = a
    salida.push({ tipo, cursoId, periodoId, num, fecha, texto })
  }
  for (const [cursoId, n] of Object.entries(tareasPorCurso)) {
    salida.push({
      tipo: 'tareas',
      cursoId,
      texto: `${etiqueta[cursoId] ?? 'Un curso'}: ${n} ${
        n === 1 ? 'estudiante ausente' : 'estudiantes ausentes'
      } con tareas sin anotar.`,
    })
  }
  // El mismo orden de urgencia que el Cuaderno.
  const orden = { calendario: 0, pdc: 1, lista: 2, tareas: 3, confirmar: 4 }
  return salida.sort((a, b) => (orden[a.tipo] ?? 9) - (orden[b.tipo] ?? 9))
}

export function leerPendientes(userId) {
  if (!userId) return []
  try {
    const guardado = JSON.parse(localStorage.getItem(PREFIJO_PENDIENTES + userId) ?? 'null')
    return Array.isArray(guardado?.pendientes) ? guardado.pendientes : []
  } catch {
    return []
  }
}

/** Qué dice el botón de cada pendiente en Inicio. */
export const BOTON_PENDIENTE = {
  pdc: 'Crear',
  lista: 'Pasar',
  tareas: 'Anotar',
  confirmar: 'Cerrar',
  calendario: 'Poner',
}

const DIAS = { 1: 'Lun', 2: 'Mar', 3: 'Mié', 4: 'Jue', 5: 'Vie', 6: 'Sáb', 0: 'Dom' }

/**
 * El horario de la semana a partir del resumen del Cuaderno: por día, sus
 * clases ordenadas por hora. Sólo los días que tienen alguna clase, de lunes
 * a domingo.
 */
export function semanaDelResumen(resumen) {
  const porDia = {}
  for (const c of resumen?.cursos ?? []) {
    for (const b of bloquesDeCurso({ dias: c.dias, horas: c.horas, turno: c.shift })) {
      ;(porDia[b.dia] ??= []).push({ cursoId: c.id, label: c.label, inicio: b.inicio, fin: b.fin })
    }
  }
  return [1, 2, 3, 4, 5, 6, 0]
    .filter((d) => porDia[d]?.length)
    .map((d) => ({
      dia: d,
      nombre: DIAS[d],
      clases: porDia[d].sort((a, b) => (a.inicio || '99').localeCompare(b.inicio || '99')),
    }))
}

/**
 * Cuánto falta, para la línea de tiempo de Inicio. A diferencia de
 * `cuantoFalta` (hoyEnClase.js), aquí también se dice lo que falta para una
 * clase de la tarde («En 4 h 10 min»): en Inicio no está la hora al lado del
 * botón, y es lo que el maestro quiere saber al ver su día.
 */
export function esperaEnPalabras(estado, bloque, minutos) {
  const inicio = aMinutos(bloque?.inicio)
  const fin = aMinutos(bloque?.fin)
  if (estado === 'en-curso') {
    if (fin === null) return 'En clase ahora'
    const quedan = fin - minutos
    return quedan <= 0 ? 'Está terminando' : `Faltan ${quedan} min para que termine`
  }
  if (estado === 'siguiente' && inicio !== null) {
    const faltan = inicio - minutos
    if (faltan < 60) return `Empieza en ${faltan} min`
    const h = Math.floor(faltan / 60)
    const m = faltan % 60
    return `En ${h} h${m ? ` ${m} min` : ''}`
  }
  return ''
}
