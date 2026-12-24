/**
 * Las reglas de la puerta del módulo Dirección, sin pantalla ni base.
 *
 * POR QUÉ APARTE. La puerta trabaja sin señal: cada marca se decide en el
 * celular con estas funciones y se sube después. Si la regla viviera en la
 * base, el portero no sabría si el estudiante llegó tarde hasta que vuelva el
 * internet. Y aquí se prueban sin celular ni Supabase.
 *
 * HORA DE BOLIVIA FIJA (UTC−4, sin horario de verano). Con la hora del
 * navegador, un celular configurado en otra zona marcaría «atraso» a todo el
 * curso; ya pasó algo parecido con los planes que vencían a las 20:00
 * (PR #188).
 */

export const DESFASE_BOLIVIA_MIN = -4 * 60

/** Una segunda pasada de la misma tarjeta en menos de esto se ignora. */
export const REPETIDA_MS = 2 * 60 * 1000

/** Si la hora del celular y la de llegada difieren más que esto, se revisa. */
export const DESFASE_REVISAR_MS = 10 * 60 * 1000

/** Lo que va delante del código en el QR: sin esto, un QR de otra cosa
 *  (el de la credencial del Cuaderno, un enlace) se tomaría por un estudiante. */
export const PREFIJO_QR = 'EDUD1:'

const ALFABETO = 'ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz23456789'

/**
 * Un código al azar para el QR del carnet. No lleva nombre, RUDE ni curso:
 * quien encuentre un carnet perdido no lee nada, y se anula dando otro.
 * 20 caracteres de 57 posibles ≈ 116 bits: no se adivina.
 */
export function nuevoToken(azar = globalThis.crypto) {
  const bytes = new Uint8Array(20)
  azar.getRandomValues(bytes)
  let t = ''
  for (const b of bytes) t += ALFABETO[b % ALFABETO.length]
  return t
}

export const textoQRDireccion = (token) => `${PREFIJO_QR}${token}`

/** El token de un QR leído, o null si el QR no es un carnet del módulo. */
export function tokenDeQR(texto) {
  const t = String(texto ?? '').trim()
  if (!t.startsWith(PREFIJO_QR)) return null
  const token = t.slice(PREFIJO_QR.length)
  return /^[A-Za-z0-9]{12,64}$/.test(token) ? token : null
}

/** Fecha (AAAA-MM-DD) y minutos desde medianoche, en hora de Bolivia. */
export function enBolivia(fecha) {
  const d = new Date(new Date(fecha).getTime() + DESFASE_BOLIVIA_MIN * 60 * 1000)
  return {
    fecha: d.toISOString().slice(0, 10),
    minutos: d.getUTCHours() * 60 + d.getUTCMinutes(),
  }
}

/** «07:45» o «07:45:00» → 465. */
export function minutosDeHora(hora) {
  const m = /^(\d{1,2}):(\d{2})/.exec(String(hora ?? ''))
  if (!m) return null
  return Number(m[1]) * 60 + Number(m[2])
}

/**
 * Presente o atraso para una entrada. La tolerancia es del turno: hasta la
 * hora de entrada + tolerancia es «presente»; después, atraso con los minutos
 * contados DESDE LA HORA DE ENTRADA, que es lo que el regente anota.
 */
export function estadoDeEntrada(hora, turno) {
  const entrada = minutosDeHora(turno?.hora_entrada)
  if (entrada == null) return { estado: 'presente', minutos: 0 }
  const { minutos } = enBolivia(hora)
  const tolerancia = Number(turno?.tolerancia_min ?? 0)
  if (minutos <= entrada + tolerancia) return { estado: 'presente', minutos: 0 }
  return { estado: 'atraso', minutos: minutos - entrada }
}

/** ¿Esta pasada repite otra de la misma tarjeta hace menos de 2 minutos? */
export function esRepetida(marcas, estudianteId, hora, tipo = 'entrada') {
  const t = new Date(hora).getTime()
  return marcas.some(
    (m) =>
      m.estudiante_id === estudianteId &&
      (m.tipo ?? 'entrada') === tipo &&
      Math.abs(t - new Date(m.hora_celular).getTime()) < REPETIDA_MS,
  )
}

/** Marca para revisar si el reloj del celular no coincide con el del servidor. */
export function paraRevisar(marca) {
  if (!marca?.hora_llegada) return false
  const d = new Date(marca.hora_llegada) - new Date(marca.hora_celular)
  return Math.abs(d) > DESFASE_REVISAR_MS
}

/**
 * La asistencia del día de cada estudiante, a partir de las marcas.
 *
 * Las marcas nunca se borran ni se cambian: el resultado se CALCULA. Una
 * corrección de secretaría (tabla direccion_asistencia_diaria) siempre gana,
 * así que corregir nunca borra lo que pasó en la puerta.
 * Vale la PRIMERA entrada del día: si sale y vuelve a entrar, no se vuelve
 * atraso.
 */
export function asistenciaDelDia({
  estudiantes = [],
  marcas = [],
  correcciones = [],
  licencias = [],
  turnoDe,
  fecha,
}) {
  const primera = new Map()
  for (const m of marcas) {
    if ((m.tipo ?? 'entrada') !== 'entrada') continue
    if (enBolivia(m.hora_celular).fecha !== fecha) continue
    const previa = primera.get(m.estudiante_id)
    if (!previa || new Date(m.hora_celular) < new Date(previa.hora_celular))
      primera.set(m.estudiante_id, m)
  }
  const corregida = new Map(
    correcciones.filter((c) => c.fecha === fecha).map((c) => [c.estudiante_id, c]),
  )
  // Una licencia APROBADA que cubre el día convierte la falta en licencia
  // (diseño: «al aprobarla, las faltas de esos días pasan a justificadas»).
  // Si el estudiante igual vino, vale la marca: estuvo.
  const conLicencia = new Set(
    licencias
      .filter((l) => l.estado === 'aprobada' && l.desde <= fecha && fecha <= l.hasta)
      .map((l) => l.estudiante_id),
  )
  return estudiantes.map((e) => {
    const c = corregida.get(e.id)
    if (c) {
      return {
        estudiante: e,
        estado: c.estado,
        minutos: c.minutos_atraso ?? 0,
        corregida: true,
        motivo: c.motivo,
      }
    }
    const m = primera.get(e.id)
    if (!m)
      return { estudiante: e, estado: conLicencia.has(e.id) ? 'licencia' : 'falta', minutos: 0 }
    const { estado, minutos } = estadoDeEntrada(m.hora_celular, turnoDe?.(e))
    return { estudiante: e, estado, minutos, hora: m.hora_celular, metodo: m.metodo }
  })
}

const VACIO = () => ({ presente: 0, atraso: 0, falta: 0, licencia: 0, total: 0 })

/** Totales por curso y la lista de ausentes sin licencia, para llamar a la familia. */
export function panelDelDia(filas, cursoDe) {
  const porCurso = new Map()
  const ausentes = []
  for (const f of filas) {
    const curso = cursoDe(f.estudiante) ?? 'Sin curso'
    if (!porCurso.has(curso)) porCurso.set(curso, VACIO())
    const t = porCurso.get(curso)
    t[f.estado] = (t[f.estado] ?? 0) + 1
    t.total += 1
    if (f.estado === 'falta') ausentes.push({ ...f, curso })
  }
  const cursos = [...porCurso.entries()]
    .map(([curso, t]) => ({ curso, ...t }))
    .sort((a, b) => a.curso.localeCompare(b.curso, 'es', { numeric: true }))
  ausentes.sort(
    (a, b) =>
      a.curso.localeCompare(b.curso, 'es', { numeric: true }) ||
      nombreCompleto(a.estudiante).localeCompare(nombreCompleto(b.estudiante), 'es'),
  )
  return { cursos, ausentes }
}

export const nombreCompleto = (e) => `${e?.apellidos ?? ''} ${e?.nombres ?? ''}`.trim()

/**
 * El nombre del curso siempre con el nivel (regla del dueño, 24-11-2026):
 * «3.° A de Primaria», nunca «3A».
 */
export function nombreCurso(c) {
  if (!c) return ''
  const paralelo = c.paralelo ? ` ${c.paralelo}` : ''
  return `${c.grado}.°${paralelo} de ${c.nivel}`
}

/**
 * La lista pegada desde Excel: una fila por estudiante.
 * Acepta «Apellidos, Nombres», «Apellidos;Nombres;RUDE» o columnas con
 * tabulador (lo que llega al copiar celdas de Excel). Un número al principio
 * (el N.° de la lista) se quita. Las filas que no se entienden vuelven en
 * `dudosas` para que la secretaría las mire: nunca se inventa un nombre.
 */
export function parsearLista(texto) {
  const filas = []
  const dudosas = []
  for (const cruda of String(texto ?? '').split(/\r?\n/)) {
    const linea = cruda.replace(/^\s*\d+[.)-]?\s+/, '').trim()
    if (!linea) continue
    const partes = linea.split(/\t|;|,/).map((p) => p.trim().replace(/\s+/g, ' '))
    const [apellidos, nombres, rude] = partes
    if (!apellidos || !nombres || partes.length > 3 || /\d/.test(apellidos + nombres)) {
      dudosas.push(cruda.trim())
      continue
    }
    const r = (rude ?? '').replace(/\s/g, '')
    filas.push({ apellidos, nombres, rude: /^[0-9A-Za-z]{6,20}$/.test(r) ? r : null })
  }
  return { filas, dudosas }
}

/** Las licencias que se cruzan con un día, para avisar al registrar otra. */
export function licenciasQueSeCruzan(licencias, estudianteId, desde, hasta) {
  return licencias.filter(
    (l) =>
      l.estudiante_id === estudianteId &&
      l.estado !== 'rechazada' &&
      l.desde <= hasta &&
      desde <= l.hasta,
  )
}

/** Días de una licencia, contados de calendario (lo que el padre entiende). */
export function diasDeLicencia(l) {
  return (
    Math.round((new Date(`${l.hasta}T12:00:00Z`) - new Date(`${l.desde}T12:00:00Z`)) / 86400000) + 1
  )
}

/**
 * Categorías de conducta para empezar: cada colegio las cambia. Se escriben
 * en positivo donde se puede, y los méritos van primero: el diseño pide que el
 * padre vea sobre todo lo bueno.
 */
export const CATEGORIAS_SUGERIDAS = [
  { nombre: 'Ayudó a un compañero', tipo: 'merito', gravedad: null },
  { nombre: 'Participación destacada', tipo: 'merito', gravedad: null },
  { nombre: 'Responsabilidad con sus tareas', tipo: 'merito', gravedad: null },
  { nombre: 'Atrasos repetidos', tipo: 'incidente', gravedad: 'leve' },
  { nombre: 'Uso del celular en clase', tipo: 'incidente', gravedad: 'leve' },
  { nombre: 'Falta de respeto', tipo: 'incidente', gravedad: 'grave' },
  { nombre: 'Daño a bienes de la unidad educativa', tipo: 'incidente', gravedad: 'grave' },
  { nombre: 'Agresión física', tipo: 'incidente', gravedad: 'muy_grave' },
]

/** Resumen de conducta de un estudiante: méritos, incidentes y abiertos. */
export function resumenConducta(registros, categorias) {
  const tipo = new Map(categorias.map((c) => [c.id, c.tipo]))
  let meritos = 0
  let incidentes = 0
  let abiertos = 0
  for (const r of registros) {
    if (tipo.get(r.categoria_id) === 'merito') meritos++
    else incidentes++
    if (r.estado !== 'cerrado') abiertos++
  }
  return { meritos, incidentes, abiertos }
}
