import { NORMA } from './normaVigente.js'
/**
 * Clases extra fuera de horario: un sábado, una tarde, la demostración final.
 *
 * POR QUÉ. El dueño lo pidió (08-11-2026): muchos maestros citan a sus
 * estudiantes fuera de su horario —él, para la demostración final de
 * Educación Física— y necesitan pasar lista para valorar el esfuerzo de quien
 * vino, y dejar escrito qué pasó ese día y cómo salió. «Pasar lista» sólo
 * ofrece las fechas del horario: un sábado no existía en el cuaderno.
 *
 * LA REGLA (decisión del dueño, 08-11-2026: «Solo suma, no hay falta»). La RM
 * 0001/2026 no autoriza actividades extracurriculares fuera del POA (Art. 53),
 * pide el reforzamiento dentro de la carga horaria (Art. 50) y dice que la
 * asistencia a actos fuera del calendario no es obligatoria (Art. 11 II). Por
 * eso esta lista vive APARTE de `marcas`: no entra en el porcentaje de
 * asistencia ni en la nota de asistencia del Ser, y «No vino» no es falta.
 * Quien vino recibe «⭐ Vino a la clase extra» en sus observaciones del Ser,
 * que suben la Participación sugerida; la nota la pone el maestro.
 *
 * Tampoco mueve los PDC: la clase extra no ocupa el lugar de ninguna clase.
 *
 * clasesExtra = { [id]: {
 *   id, fecha, desde, hasta, cursos: [cursoId], motivo, detalle, lugar, poa,
 *   marcas: { [cursoId]: { [clave]: 'A' | 'R' | 'L' | 'N' } },
 *   comoFue: { salio, hecho: [], texto, proxima },
 * } }
 */

export const MOTIVOS_EXTRA = [
  { valor: 'demostracion', etiqueta: 'Demostración final' },
  { valor: 'ensayo', etiqueta: 'Ensayo' },
  { valor: 'reforzamiento', etiqueta: 'Reforzamiento' },
  { valor: 'recuperar', etiqueta: 'Recuperar una clase' },
  { valor: 'evento', etiqueta: 'Evento del POA' },
  // Actividades que no son clase (dueño, 08-11-2026): también llevan lista y
  // tampoco son falta para quien no venga.
  { valor: 'reunion', etiqueta: 'Reunión', actividad: true },
  { valor: 'limpieza', etiqueta: 'Limpieza', actividad: true },
  { valor: 'comunal', etiqueta: 'Trabajo comunal', actividad: true },
  { valor: 'otro', etiqueta: 'Otro' },
]

/** ¿Es una actividad (reunión, limpieza, trabajo comunal) y no una clase? */
export const esActividadExtra = (motivo) => Boolean(MOTIVOS_EXTRA.find((m) => m.valor === motivo)?.actividad)

/** Las marcas de la lista de una clase extra. «N» (no vino) no es falta. */
export const MARCAS_EXTRA = [
  { clave: 'A', nombre: 'Vino', corto: 'Vino' },
  { clave: 'R', nombre: 'Llegó tarde', corto: 'R' },
  { clave: 'L', nombre: 'Con permiso', corto: 'L' },
  { clave: 'N', nombre: 'No vino (no es falta)', corto: 'No vino' },
]
const CLAVES_MARCA = new Set(MARCAS_EXTRA.map((m) => m.clave))
/** Las que cuentan como «vino»: el retraso también vino. */
const VINO = new Set(['A', 'R'])

export const COMO_SALIO = [
  { valor: 'muy-bien', icono: '😀', texto: 'Muy bien' },
  { valor: 'bien', icono: '🙂', texto: 'Bien' },
  { valor: 'dificil', icono: '😐', texto: 'Con dificultades' },
]

export const QUE_SE_HIZO = [
  'Ensayo general',
  'Presentación a padres',
  'Calificación',
  'Práctica por grupos',
  'Repaso del tema',
  'Recuperación de evaluaciones',
  'Limpieza del aula o del patio',
  'Trabajo comunal',
  'Reunión con el curso',
]

const FECHA = /^\d{4}-\d{2}-\d{2}$/
const HORA = /^\d{2}:\d{2}$/
const corto = (v, n) =>
  String(v ?? '')
    .trim()
    .slice(0, n)

export const nombreMotivoExtra = (m) => MOTIVOS_EXTRA.find((x) => x.valor === m)?.etiqueta ?? 'Clase extra'

/** «Demostración final · Gimnasia rítmica»: lo que se lee en la lista y el PDF. */
export function textoMotivoExtra(clase) {
  if (!clase) return ''
  const detalle = String(clase.detalle ?? '').trim()
  if (clase.motivo === 'otro' && detalle) return detalle
  return [nombreMotivoExtra(clase.motivo), detalle].filter(Boolean).join(' · ')
}

/** «09:00 – 11:00», «desde las 09:00» o nada. */
export function textoHora(clase) {
  const d = HORA.test(clase?.desde ?? '') ? clase.desde : ''
  const h = HORA.test(clase?.hasta ?? '') ? clase.hasta : ''
  if (d && h) return `${d} – ${h}`
  return d ? `desde las ${d}` : ''
}

const DIAS = ['domingo', 'lunes', 'martes', 'miércoles', 'jueves', 'viernes', 'sábado']
/** «sábado 21/11». */
export function fechaLargaExtra(iso) {
  if (!FECHA.test(iso ?? '')) return ''
  const d = new Date(`${iso}T12:00:00`)
  return `${DIAS[d.getDay()]} ${iso.slice(8, 10)}/${iso.slice(5, 7)}`
}

/**
 * Lo que falta para poder guardar, o '' si está completo. El mensaje es lo
 * que ve el maestro: dice qué hacer.
 */
export function faltaParaGuardar(datos) {
  if (!FECHA.test(datos?.fecha ?? '')) return 'Elige la fecha de la clase extra.'
  if (!(datos?.cursos ?? []).length) return 'Elige al menos un curso.'
  if (!MOTIVOS_EXTRA.some((m) => m.valor === datos?.motivo)) return 'Elige para qué es la clase extra.'
  if (datos.motivo === 'otro' && !String(datos.detalle ?? '').trim()) return 'Escribe para qué es la clase extra.'
  if (HORA.test(datos.desde ?? '') && HORA.test(datos.hasta ?? '') && datos.hasta <= datos.desde)
    return 'La hora de salida tiene que ser después de la de entrada.'
  return ''
}

let contador = 0
const nuevoId = (fecha) => `ce-${fecha}-${Date.now().toString(36)}${(contador++).toString(36)}`

/**
 * Guarda una clase extra nueva o corrige una que ya estaba (por su id). Lo que
 * ya se marcó se conserva; si se quita un curso, su lista se va con él.
 * Devuelve { clasesExtra, id } o, si falta algo, las mismas clases e id null.
 */
export function guardarClaseExtra(todas, datos) {
  const base = todas ?? {}
  if (faltaParaGuardar(datos)) return { clasesExtra: base, id: null }
  const antes = datos.id ? base[datos.id] : null
  const id = antes?.id ?? nuevoId(datos.fecha)
  const cursos = [...new Set(datos.cursos)]
  const marcas = Object.fromEntries(Object.entries(antes?.marcas ?? {}).filter(([c]) => cursos.includes(c)))
  const clase = {
    id,
    fecha: datos.fecha,
    desde: HORA.test(datos.desde ?? '') ? datos.desde : '',
    hasta: HORA.test(datos.hasta ?? '') ? datos.hasta : '',
    cursos,
    motivo: datos.motivo,
    detalle: corto(datos.detalle, 140),
    lugar: corto(datos.lugar, 80),
    poa: Boolean(datos.poa),
    marcas,
    comoFue: antes?.comoFue ?? null,
  }
  return { clasesExtra: { ...base, [id]: clase }, id }
}

export function quitarClaseExtra(todas, id) {
  if (!todas?.[id]) return todas ?? {}
  const { [id]: _fuera, ...resto } = todas
  return resto
}

/** Todas, de la más nueva a la más vieja (y por hora dentro del día). */
export const clasesExtraOrdenadas = (todas) =>
  Object.values(todas ?? {}).sort(
    (a, b) => b.fecha.localeCompare(a.fecha) || String(b.desde).localeCompare(String(a.desde)),
  )

/** Las clases extra de una fecha, por hora. */
export const clasesExtraDelDia = (todas, fecha) =>
  Object.values(todas ?? {})
    .filter((c) => c.fecha === fecha)
    .sort((a, b) => String(a.desde).localeCompare(String(b.desde)))

/** Las de un curso entre dos fechas (incluidas), de la más vieja a la más nueva. */
export const clasesExtraDelCurso = (todas, cursoId, { desde, hasta } = {}) =>
  Object.values(todas ?? {})
    .filter((c) => c.cursos.includes(cursoId) && (!desde || c.fecha >= desde) && (!hasta || c.fecha <= hasta))
    .sort((a, b) => a.fecha.localeCompare(b.fecha) || String(a.desde).localeCompare(String(b.desde)))

function conClase(todas, id, cambio) {
  const clase = todas?.[id]
  if (!clase) return todas ?? {}
  return { ...todas, [id]: cambio(clase) }
}

/** Pone una marca; tocar la misma otra vez la quita (un toque equivocado se deshace igual). */
export function ponerMarcaExtra(todas, { id, cursoId, clave, marca }) {
  if (!clave || !CLAVES_MARCA.has(marca)) return todas ?? {}
  return conClase(todas, id, (c) => {
    if (!c.cursos.includes(cursoId)) return c
    const delCurso = { ...(c.marcas?.[cursoId] ?? {}) }
    if (delCurso[clave] === marca) delete delCurso[clave]
    else delCurso[clave] = marca
    return { ...c, marcas: { ...(c.marcas ?? {}), [cursoId]: delCurso } }
  })
}

/** «Los demás no vinieron» / «Los demás vinieron»: llena sólo los que están en blanco. */
export function completarClaseExtra(todas, { id, curso, claveDe, marca = 'N' }) {
  if (!CLAVES_MARCA.has(marca)) return todas ?? {}
  return conClase(todas, id, (c) => {
    if (!c.cursos.includes(curso?.id)) return c
    const delCurso = { ...(c.marcas?.[curso.id] ?? {}) }
    for (const s of curso.students ?? []) {
      const k = claveDe(s, curso)
      if (!delCurso[k]) delCurso[k] = marca
    }
    return { ...c, marcas: { ...(c.marcas ?? {}), [curso.id]: delCurso } }
  })
}

/** Cuántos vinieron de cuántos, por curso y en total. */
export function resumenClaseExtra(clase, cursos = [], claveDe) {
  const porCurso = (clase?.cursos ?? []).map((cursoId) => {
    const curso = cursos.find((g) => g.id === cursoId)
    const marcas = clase.marcas?.[cursoId] ?? {}
    const claves = (curso?.students ?? []).map((s) => claveDe(s, curso))
    const vinieron = claves.filter((k) => VINO.has(marcas[k])).length
    const marcados = claves.filter((k) => CLAVES_MARCA.has(marcas[k])).length
    return { cursoId, label: curso?.label ?? '', vinieron, marcados, total: claves.length }
  })
  return {
    porCurso,
    vinieron: porCurso.reduce((t, x) => t + x.vinieron, 0),
    marcados: porCurso.reduce((t, x) => t + x.marcados, 0),
    total: porCurso.reduce((t, x) => t + x.total, 0),
  }
}

/** Guarda «¿Cómo fue?». */
export function ponerComoFue(todas, id, { salio = '', hecho = [], texto = '', proxima = '' } = {}) {
  return conClase(todas, id, (c) => ({
    ...c,
    comoFue: {
      salio: COMO_SALIO.some((s) => s.valor === salio) ? salio : '',
      hecho: [...new Set((hecho ?? []).map((h) => corto(h, 60)).filter(Boolean))],
      texto: corto(texto, 600),
      proxima: corto(proxima, 300),
    },
  }))
}

export const comoSalio = (valor) => COMO_SALIO.find((s) => s.valor === valor) ?? null

/** «Muy bien. Ensayo general, Presentación a padres. Presentaron…»: lo que va al PDF (sin «para la próxima»). */
export function textoComoFue(comoFue) {
  if (!comoFue) return ''
  const partes = []
  const s = comoSalio(comoFue.salio)
  if (s) partes.push(`${s.texto}.`)
  if (comoFue.hecho?.length) partes.push(`${comoFue.hecho.join(', ')}.`)
  if (comoFue.texto) partes.push(comoFue.texto)
  return partes.join(' ')
}

/** ¿Ya pasó y todavía no se contó cómo fue? Para recordarlo en Hoy. */
export const faltaComoFue = (clase, hoy) =>
  Boolean(clase && clase.fecha <= hoy && !(clase.comoFue && (clase.comoFue.salio || clase.comoFue.texto)))

/**
 * Las observaciones del Ser que dejan las clases extra: «⭐ Vino a la clase
 * extra» para cada estudiante que vino (A o R). Se deducen, no se guardan:
 * corregir la lista corrige la observación.
 * Devuelve { [cursoId]: { [clave]: [{ f, t: 'extra' }] } }.
 */
export function observacionesDeClasesExtra(todas) {
  const salida = {}
  for (const c of Object.values(todas ?? {})) {
    for (const [cursoId, porClave] of Object.entries(c.marcas ?? {})) {
      for (const [clave, m] of Object.entries(porClave ?? {})) {
        if (!VINO.has(m)) continue
        salida[cursoId] ??= {}
        ;(salida[cursoId][clave] ??= []).push({ f: c.fecha, t: 'extra' })
      }
    }
  }
  return salida
}

/** Junta dos mapas de observaciones { cursoId: { clave: [...] } } sin tocar ninguno. */
export function unirObservaciones(a = {}, b = {}) {
  const salida = { ...a }
  for (const [cursoId, porClave] of Object.entries(b ?? {})) {
    const delCurso = { ...(salida[cursoId] ?? {}) }
    for (const [clave, lista] of Object.entries(porClave ?? {})) {
      delCurso[clave] = [...(delCurso[clave] ?? []), ...lista]
    }
    salida[cursoId] = delCurso
  }
  return salida
}

/**
 * El mensaje para avisar a las familias. Lo manda el maestro desde su
 * WhatsApp: la app no envía nada sola.
 */
export function textoConvocatoria(clase, { cursos = [], maestro = '', area = '', traer = '' } = {}) {
  if (!clase) return ''
  const nombres = clase.cursos.map((id) => cursos.find((g) => g.id === id)?.label).filter(Boolean)
  const hora = textoHora(clase)
  const lineas = [
    'Estimadas familias:',
    esActividadExtra(clase.motivo)
      ? `Les comunico que ${nombres.length > 1 ? 'los cursos' : 'el curso'} ${nombres.join(', ')} ${nombres.length > 1 ? 'tienen' : 'tiene'} una actividad fuera de horario: ${textoMotivoExtra(clase)}.`
      : `Les comunico que ${nombres.length > 1 ? 'los cursos' : 'el curso'} ${nombres.join(', ')} ${nombres.length > 1 ? 'tienen' : 'tiene'} una clase extra de ${area || 'mi área'}: ${textoMotivoExtra(clase)}.`,
    `📅 ${fechaLargaExtra(clase.fecha)}${hora ? ` · ${hora}` : ''}`,
  ]
  if (clase.lugar) lineas.push(`📍 ${clase.lugar}`)
  if (String(traer).trim()) lineas.push(`🎒 Traer: ${String(traer).trim()}`)
  lineas.push('La asistencia es voluntaria y no se registra como falta. Se valora el esfuerzo de quien asista.')
  if (maestro) lineas.push(`Atentamente, ${maestro}`)
  return lineas.join('\n')
}

/** La marca como se imprime: «-» para «no vino», que no es falta. */
export const marcaImpresaExtra = (m) => (m === 'N' ? '-' : CLAVES_MARCA.has(m) ? m : '')

export const LEYENDA_EXTRA =
  `A vino · R llegó tarde · L con permiso · - no vino (no es falta: fuera de horario la asistencia es voluntaria, ${NORMA.rm} Art. 53)`
