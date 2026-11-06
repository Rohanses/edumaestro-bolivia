import { esMarca } from './asistenciaCuaderno.js'
import { diaSinClases } from './diasSinClases.js'
import { APROBACION } from './notasDelTrimestre.js'

/**
 * «¿Quién necesita ayuda?» (pedido del dueño, 06-11-2026): en UNA lista por
 * curso, los estudiantes que hoy necesitan algo del maestro, cada uno con el
 * PORQUÉ en palabras y qué hacer.
 *
 * POR QUÉ. Las señales ya estaban en el cuaderno, pero repartidas: las faltas en
 * Pasar lista, las tareas «NP» en Tareas y fotos, la nota baja en Notas del
 * trimestre. Para ver a quién llamar había que abrir tres pantallas y cruzarlas
 * de memoria. La idea viene de la vista del maestro de Kolibri (plataforma
 * libre para escuelas sin internet); aquí va con el porqué escrito, el aviso a
 * la familia por WhatsApp y «Ya lo atendí», que Kolibri no tiene.
 *
 * Las señales (sólo del trimestre en curso y de lo que ya pasó):
 *   · Faltas seguidas: faltó las últimas 2 clases o más (L y SC no cuentan; un
 *     día sin su marca se salta, no corta la racha). 3 o más es fuerte.
 *   · Muchas faltas: 3 o más faltas en el trimestre y asistencia bajo 85 %.
 *   · Tareas sin presentar: 2 o más tareas marcadas «NP» o «No». 3 o más es fuerte.
 *   · Nota baja: un PDC con menos de 51 (Art. 50: reforzamiento). Siempre fuerte.
 *
 * Nivel: «urgente» con una señal fuerte o con dos señales; si no, «atención».
 * Quien no tiene ninguna señal no aparece: la lista es corta a propósito.
 */

export const DIAS_ATENDIDO = 14
const ASISTENCIA_MINIMA = 85

const pct = (parte, total) => (total ? Math.round((parte / total) * 100) : null)
const ddmm = (iso) => `${iso.slice(8, 10)}/${iso.slice(5, 7)}`
const dias = (desde, hasta) => Math.round((Date.parse(hasta) - Date.parse(desde)) / 86400000)

/** ¿Lo atendió hace menos de DIAS_ATENDIDO días? */
export function estaAtendido(fecha, hoy) {
  return Boolean(fecha) && dias(fecha, hoy) >= 0 && dias(fecha, hoy) < DIAS_ATENDIDO
}

/**
 * @param curso          { id, label, students }
 * @param fechas         las fechas de clase del curso en el trimestre
 * @param hoy            AAAA-MM-DD
 * @param marcasCurso    marcas[curso.id]  ({ [fecha]: { [clave]: 'A'|'F'|'L'|'R' } })
 * @param notasCurso     notas[curso.id]   ({ [fecha]: { [clave]: { 'trabajo:id': marca } } })
 * @param trabajosCurso  trabajos[curso.id]
 * @param filasNotas     las `filas` de notasDelTrimestre (con porPdc), o []
 * @param atendidos      { [clave]: AAAA-MM-DD } del curso
 * @returns [{ nombre, clave, nivel, senales: [{ tipo, texto, fuerte }], atendido }]
 */
export function quienNecesitaAyuda({
  curso,
  fechas = [],
  hoy,
  marcasCurso = {},
  diasSinClases = {},
  notasCurso = {},
  trabajosCurso = [],
  filasNotas = [],
  atendidos = {},
  claveDe,
}) {
  const ordenadas = [...new Set(fechas)].sort()
  // Sólo las clases que ya pasaron, que no fueron «día sin clases» y en las que
  // se pasó lista (si nadie tiene marca, ese día no cuenta para nadie).
  const pasadas = ordenadas.filter(
    (f) => f <= hoy && !diaSinClases(diasSinClases, f) && Object.values(marcasCurso?.[f] ?? {}).some(esMarca),
  )
  const desde = ordenadas[0]
  const hasta = ordenadas.at(-1)
  const tareas = (trabajosCurso ?? [])
    .filter((t) => t.fecha <= hoy && (!desde || t.fecha >= desde) && (!hasta || t.fecha <= hasta))
    .sort((a, b) => a.fecha.localeCompare(b.fecha))
  const notasPorClave = new Map((filasNotas ?? []).map((f) => [f.clave, f]))

  const salida = []
  for (const s of curso?.students ?? []) {
    const clave = claveDe(s, curso)
    const senales = []

    // Asistencia
    const propias = pasadas.map((f) => ({ f, m: marcasCurso?.[f]?.[clave] })).filter((x) => esMarca(x.m))
    let seguidas = 0
    for (let i = propias.length - 1; i >= 0; i--) {
      const m = propias[i].m
      if (m === 'L') continue
      if (m !== 'F') break
      seguidas += 1
    }
    const faltas = propias.filter((x) => x.m === 'F').length
    const cuentan = propias.filter((x) => x.m !== 'L').length
    const asistencia = pct(cuentan - faltas, cuentan)
    if (seguidas >= 2) {
      senales.push({
        tipo: 'faltas',
        fuerte: seguidas >= 3,
        texto: `Faltó las ${seguidas} últimas clases`,
      })
    } else if (faltas >= 3 && asistencia !== null && asistencia < ASISTENCIA_MINIMA) {
      senales.push({
        tipo: 'faltas',
        fuerte: false,
        texto: `${faltas} faltas en el trimestre (asistencia ${asistencia}\u00a0%)`,
      })
    }

    // Tareas sin presentar
    const sinPresentar = tareas.filter((t) =>
      ['N', 'NP'].includes(String(notasCurso?.[t.fecha]?.[clave]?.[`trabajo:${t.id}`] ?? '').toUpperCase()),
    )
    if (sinPresentar.length >= 2) {
      const nombres = sinPresentar
        .slice(-2)
        .map((t) => `${t.titulo} (${ddmm(t.fecha)})`)
        .join(', ')
      senales.push({
        tipo: 'tareas',
        fuerte: sinPresentar.length >= 3,
        texto: `${sinPresentar.length} tareas sin presentar: ${nombres}${sinPresentar.length > 2 ? '…' : ''}`,
      })
    }

    // Nota baja en algún PDC
    const bajos = (notasPorClave.get(clave)?.porPdc ?? []).filter(
      (p) => p.nota !== null && p.nota !== undefined && p.nota < APROBACION,
    )
    if (bajos.length) {
      senales.push({
        tipo: 'notas',
        fuerte: true,
        texto: `${bajos.map((p) => `PDC ${p.num}: ${p.nota}/100`).join(' · ')} (menos de ${APROBACION})`,
      })
    }

    if (!senales.length) continue
    const nivel = senales.some((x) => x.fuerte) || senales.length >= 2 ? 'urgente' : 'atencion'
    salida.push({
      nombre: s.name,
      clave,
      nivel,
      senales,
      atendido: estaAtendido(atendidos?.[clave], hoy) ? atendidos[clave] : null,
    })
  }

  const peso = (e) => (e.nivel === 'urgente' ? 0 : 1)
  return salida.sort(
    (a, b) => peso(a) - peso(b) || b.senales.length - a.senales.length || a.nombre.localeCompare(b.nombre),
  )
}

/** Cuántos urgentes sin atender: el número del botón en el tablero. */
export const urgentesSinAtender = (lista) => lista.filter((e) => e.nivel === 'urgente' && !e.atendido).length

const QUE_HACER = {
  faltas: 'llamar a la familia para saber qué pasa',
  tareas: 'darle una fecha nueva para entregar',
  notas: 'reforzar en el próximo PDC (Art. 50)',
}

/** Una sugerencia corta de qué hacer, según la señal más importante. */
export function queHacer(estudiante) {
  const primera = estudiante?.senales?.find((x) => x.fuerte) ?? estudiante?.senales?.[0]
  return primera ? QUE_HACER[primera.tipo] : ''
}

/**
 * El mensaje a la familia por WhatsApp: con respeto, sin notas exactas (el
 * mensaje se reenvía) y pidiendo conversar, no reclamando.
 */
export function mensajeParaFamilia({ estudiante, curso, maestro = '', area = '' }) {
  const motivos = (estudiante?.senales ?? []).map((x) =>
    x.tipo === 'faltas'
      ? 'ha faltado a varias clases'
      : x.tipo === 'tareas'
        ? 'tiene tareas sin presentar'
        : 'necesita reforzar algunos temas',
  )
  const lista =
    motivos.length > 1 ? `${motivos.slice(0, -1).join(', ')} y ${motivos.at(-1)}` : (motivos[0] ?? '')
  const quien = [maestro && `${maestro.trim()},`, 'docente', area && `de ${area.trim()}`, curso?.label && `(${curso.label})`]
    .filter(Boolean)
    .join(' ')
  return (
    `Buen día. Le saluda ${quien}. ` +
    `Le escribo porque ${estudiante?.nombre ?? 'su hijo o hija'} ${lista}. ` +
    'Me gustaría conversar con usted para apoyarle juntos. ¿Cuándo podríamos hablar? Gracias.'
  )
}
