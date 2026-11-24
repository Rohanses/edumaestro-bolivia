// Importar familias desde una hoja de cálculo (dueño, 15-11-2026).
//
// El dueño vende el Espacio familia fuera de la plataforma (un formulario de
// Google: curso, paralelo, estudiante, tutor y celular) y cobra en mano. Aquí
// se lee esa hoja pegada en /admin y se arma UNA invitación por celular: los
// hermanos van juntos, con la promo por estudiante (Bs 30 el primero, Bs 20
// cada hermano) ya pagada hasta el 31-12. El papá recibe por WhatsApp un
// enlace /familia?codigo=…, crea SU cuenta (los niños no tienen) y encuentra a
// sus hijos ya registrados y abiertos.
//
// Sólo reglas puras; la base vive en 2026-11-15-invitaciones-familia.sql y las
// consultas en familiaQueries.js.
// Sin importar supabase: así lo prueba vitest en Node 20 (ver CLAUDE.md).

import { nombreLegible } from './familia.js'
import { precioFamiliaPara, MAX_HIJOS_PROMO_FAMILIA } from './promoIlimitado.js'

/**
 * Si la hoja no trae colegio ni municipio, van estos (dueño, 15-11-2026). El
 * admin los puede cambiar antes de importar.
 */
export const LUGAR_POR_DEFECTO = {
  departamento: 'La Paz',
  municipio: 'La Paz',
  unidad_educativa: 'Juan Herschel',
}

/** Último día con acceso de lo importado (inclusive), como la promo. */
export const PAGADO_HASTA_TEXTO = '31 de diciembre'

const sinTildes = (s) =>
  String(s ?? '')
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .toLowerCase()
    .trim()

/** Junta espacios y quita el punto suelto del final («HUALLPA. »). */
export const limpiarNombre = (s) =>
  String(s ?? '')
    .replace(/\s+/g, ' ')
    .replace(/[.,;]+\s*$/, '')
    .trim()

/**
 * «2do de primaria» → { nivel: 'Primaria', grado: 2 }. Acepta «2°», «segundo»,
 * «2do. Primaria», «1ro de Secundaria», «Inicial 2». null si no se entiende.
 */
const ORDINALES = ['primer', 'segund', 'tercer', 'cuart', 'quint', 'sext']
export function leerCurso(texto) {
  const t = sinTildes(texto)
  if (!t) return null
  let grado = Number(t.match(/[1-6]/)?.[0] ?? 0)
  if (!grado) {
    const i = ORDINALES.findIndex((o) => t.includes(o))
    grado = i >= 0 ? i + 1 : 0
  }
  if (!grado) return null
  const nivel = /secund/.test(t)
    ? 'Secundaria'
    : /inicial|kinder|pre-?kinder/.test(t)
      ? 'Inicial'
      : 'Primaria'
  if (nivel === 'Inicial' && grado > 2) return null
  return { nivel, grado }
}

/** «a» / «B » / «Paralelo C» → «A»; vacío si no hay. */
export function leerParalelo(texto) {
  const t = String(texto ?? '')
    .replace(/paralelo/i, '')
    .trim()
    .toUpperCase()
  return t.slice(0, 3)
}

/**
 * Celular de Bolivia: 8 dígitos que empiezan con 6 o 7. Acepta «+591 7…»,
 * espacios y guiones. Devuelve { numero, ok }.
 */
export function leerCelular(texto) {
  let d = String(texto ?? '').replace(/\D/g, '')
  if (d.length === 11 && d.startsWith('591')) d = d.slice(3)
  return { numero: d, ok: /^[67]\d{7}$/.test(d) }
}

/**
 * Lo que la familia y los juegos muestran del niño: su nombre de pila, sin
 * apellidos (datos mínimos del menor, migración 2026-10-17). En Bolivia casi
 * siempre son nombres + dos apellidos: con 4 palabras o más, las 2 primeras;
 * con 3 o menos, la primera. El admin lo puede corregir antes de importar.
 */
export function apodoDe(nombreCompleto) {
  const p = limpiarNombre(nombreCompleto).split(' ').filter(Boolean)
  if (!p.length) return ''
  const n = p.length >= 4 ? 2 : 1
  return nombreLegible(p.slice(0, n).join(' ')).slice(0, 40)
}

// ── Leer la hoja ─────────────────────────────────────────────────────────────

const COLUMNAS = {
  curso: /curso|grado|ano de escolaridad/,
  paralelo: /paralelo/,
  estudiante: /estudiante|alumn|hij/,
  tutor: /padre|madre|tutor|apoderad/,
  celular: /celular|telefono|whats|numero/,
  colegio: /colegio|unidad educativa|escuela/,
  municipio: /municipio|ciudad/,
}

function partirFila(linea) {
  // Copiado de Google Sheets / Excel llega con tabuladores; un .csv, con comas.
  if (linea.includes('\t')) return linea.split('\t')
  const out = []
  let cur = ''
  let comillas = false
  for (const ch of linea) {
    if (ch === '"') comillas = !comillas
    else if (ch === ',' && !comillas) {
      out.push(cur)
      cur = ''
    } else cur += ch
  }
  out.push(cur)
  return out
}

/** Qué columna es cada dato, por los títulos. null si la fila no es de títulos. */
function columnasDe(celdas) {
  const t = celdas.map(sinTildes)
  const idx = {}
  for (const [clave, re] of Object.entries(COLUMNAS)) {
    // «Nombre completo del estudiante» no debe tomarse como tutor y al revés:
    // el primero que encaja gana, y una columna no se usa dos veces.
    const i = t.findIndex((c, j) => re.test(c) && !Object.values(idx).includes(j))
    if (i >= 0) idx[clave] = i
  }
  return idx.curso != null && idx.estudiante != null ? idx : null
}

// Sin títulos: el orden del formulario de Google (con o sin «Marca temporal»).
const POR_ORDEN_5 = { curso: 0, paralelo: 1, estudiante: 2, tutor: 3, celular: 4 }
const POR_ORDEN_6 = { curso: 1, paralelo: 2, estudiante: 3, tutor: 4, celular: 5 }

/**
 * Lee lo pegado y devuelve una fila por estudiante, con sus problemas:
 * `{ linea, estudiante, apodo, nivel, grado, paralelo, tutor, celular, celularOk, errores[] }`.
 * Las filas repetidas (mismo celular y mismo nombre: el formulario enviado dos
 * veces) salen una sola vez, con `repetidas` > 0.
 */
export function leerHoja(texto) {
  const lineas = String(texto ?? '')
    .replace(/\r/g, '')
    .split('\n')
    .map((l, i) => ({ l, i: i + 1 }))
    .filter(({ l }) => l.trim())
  if (!lineas.length) return []
  let cols = columnasDe(partirFila(lineas[0].l))
  let datos = lineas
  if (cols) datos = lineas.slice(1)
  else {
    const n = partirFila(lineas[0].l).length
    cols = n >= 6 ? POR_ORDEN_6 : POR_ORDEN_5
  }

  const filas = []
  const vistas = new Map()
  for (const { l, i } of datos) {
    const c = partirFila(l)
    const get = (k) => (cols[k] == null ? '' : String(c[cols[k]] ?? '').trim())
    const estudiante = nombreLegible(limpiarNombre(get('estudiante')))
    const curso = leerCurso(get('curso'))
    const cel = leerCelular(get('celular'))
    const errores = []
    if (!estudiante) errores.push('Falta el nombre del estudiante')
    if (!curso) errores.push(`No entiendo el curso «${get('curso')}»`)
    if (!cel.numero) errores.push('Falta el celular')
    else if (!cel.ok) errores.push(`Celular raro: ${cel.numero} (${cel.numero.length} dígitos)`)
    const clave = `${cel.numero}|${sinTildes(estudiante)}`
    if (estudiante && vistas.has(clave)) {
      vistas.get(clave).repetidas += 1
      continue
    }
    const fila = {
      linea: i,
      estudiante,
      apodo: apodoDe(estudiante),
      nivel: curso?.nivel ?? '',
      grado: curso?.grado ?? 0,
      paralelo: leerParalelo(get('paralelo')),
      tutor: nombreLegible(limpiarNombre(get('tutor'))),
      celular: cel.numero,
      celularOk: cel.ok,
      // Vacíos si la hoja no los trae: entonces va el lugar por defecto.
      colegio: limpiarNombre(get('colegio')),
      municipio: limpiarNombre(get('municipio')),
      errores,
      repetidas: 0,
    }
    vistas.set(clave, fila)
    filas.push(fila)
  }
  return filas
}

/**
 * Una invitación por celular: los hermanos juntos. Con más de 5 hijos en un
 * celular (más que la promo) se avisa: casi siempre es un número mal copiado.
 */
export function agruparFamilias(filas) {
  const porCelular = new Map()
  for (const f of filas) {
    const k = f.celular || `sin-celular-${f.linea}`
    if (!porCelular.has(k)) porCelular.set(k, [])
    porCelular.get(k).push(f)
  }
  return [...porCelular.values()].map((hijos) => {
    const tutor = hijos.find((h) => h.tutor)?.tutor ?? ''
    const errores = [...new Set(hijos.flatMap((h) => h.errores))]
    if (hijos.length > MAX_HIJOS_PROMO_FAMILIA)
      errores.push(`${hijos.length} estudiantes con el mismo celular: revisa el número`)
    return {
      celular: hijos[0].celular,
      celularOk: hijos[0].celularOk,
      tutor,
      hijos,
      monto: precioFamiliaPara(hijos.length),
      errores,
    }
  })
}

/**
 * Lo que va a la base: sólo familias sin errores. El colegio y el municipio
 * salen de la hoja si los trae; si no, del `lugar` (por defecto el del dueño).
 */
export function paraImportar(familias, lugar = LUGAR_POR_DEFECTO) {
  return familias
    .filter((f) => !f.errores.length)
    .map((f) => ({
      tutor: f.tutor,
      celular: f.celular,
      monto: f.monto,
      departamento: lugar.departamento,
      municipio: (f.hijos.find((h) => h.municipio)?.municipio || lugar.municipio).trim(),
      unidad_educativa: (f.hijos.find((h) => h.colegio)?.colegio || lugar.unidad_educativa).trim(),
      hijos: f.hijos.map((h) => ({
        estudiante: h.estudiante,
        apodo: h.apodo,
        nivel: h.nivel,
        grado: h.grado,
        paralelo: h.paralelo,
      })),
    }))
}

// ── El mensaje de WhatsApp ───────────────────────────────────────────────────

const ORD = ['', '1.°', '2.°', '3.°', '4.°', '5.°', '6.°']
export const cursoTexto = (h) => `${ORD[h.grado] ?? h.grado} ${h.paralelo ?? ''}`.trim()

function listaNombres(nombres) {
  if (nombres.length <= 1) return nombres[0] ?? ''
  return `${nombres.slice(0, -1).join(', ')} y ${nombres.at(-1)}`
}

/** El enlace que pone el código solo, aunque tenga que crear la cuenta. */
export function enlaceInvitacion(codigo, origen = 'https://pdcfaster.com') {
  return `${origen}/familia?codigo=${codigo}`
}

/** Clave en app_config del enlace del grupo de WhatsApp de las familias. */
export const CLAVE_GRUPO_WHATSAPP = 'familia_grupo_whatsapp'

/**
 * Deja sólo un enlace de invitación a grupo de WhatsApp
 * (https://chat.whatsapp.com/…). Cualquier otra cosa → ''.
 */
export function enlaceGrupoValido(texto) {
  const m = String(texto ?? '').match(/(?:https?:\/\/)?chat\.whatsapp\.com\/[A-Za-z0-9_-]+/i)
  if (!m) return ''
  return m[0].replace(/^(?:https?:\/\/)?/i, 'https://')
}

/**
 * El mensaje para el papá o la mamá, listo para mandar. No dice que ya pagó:
 * la mayoría paga después de probarlo (dueño, 22-11-2026). El grupo de
 * WhatsApp va en un mensaje aparte (`mensajeGrupo`).
 */
export function mensajeInvitacion({ tutor, hijos, codigo }, origen) {
  const pila = String(tutor ?? '').split(' ')[0]
  const nombres = hijos.map((h) => `${h.apodo || apodoDe(h.estudiante)} (${cursoTexto(h)})`)
  const varios = hijos.length > 1
  return [
    `Hola${pila ? ` ${pila}` : ''} 👋`,
    `Ya está listo el Espacio familia de PDCFast para ${listaNombres(nombres)}.`,
    `${varios ? 'Ya tienen' : 'Ya tiene'} todos los juegos abiertos para que los prueben juntos en casa.`,
    '',
    'Para entrar:',
    `1. Toque este enlace: ${enlaceInvitacion(codigo, origen)}`,
    '2. Cree su cuenta con su correo (o con Google).',
    `3. ${varios ? 'Sus hijos ya aparecen' : 'Su hijo ya aparece'} adentro, no tiene que escribir nada más.`,
    '',
    `Si le pide un código, es este: ${codigo.slice(0, 4)}-${codigo.slice(4)}`,
  ].join('\n')
}

/** El mensaje aparte con el enlace del grupo. '' si el enlace no sirve. */
export function mensajeGrupo({ tutor, hijos }, grupo) {
  const enlace = enlaceGrupoValido(grupo)
  if (!enlace) return ''
  const pila = String(tutor ?? '').split(' ')[0]
  const nombres = (hijos ?? []).map((h) => h.apodo || apodoDe(h.estudiante)).filter(Boolean)
  return [
    `Hola${pila ? ` ${pila}` : ''} 👋`,
    `Lo invitamos al grupo de WhatsApp de las familias de PDCFast${nombres.length ? `, para acompañar a ${listaNombres(nombres)}` : ''}.`,
    'Ahí avisamos las novedades y resolvemos dudas.',
    '',
    `👥 Únase aquí: ${enlace}`,
  ].join('\n')
}

/**
 * Quiénes faltan, en el orden de la lista. `que`: 'invitacion' (no se les
 * mandó y no entraron) o 'grupo' (no se les mandó el grupo y no están).
 */
export function faltan(invitaciones, que) {
  return (invitaciones ?? []).filter((i) =>
    que === 'grupo' ? !i.grupo_enviado && i.en_grupo !== true : !i.enviado && !i.canjeado,
  )
}

// ── Cuándo se agregó cada familia ───────────────────────────────────────────
// Siempre en hora de Bolivia, aunque el admin abra la página desde otro huso.
const ZONA = 'America/La_Paz'

/** «22-11-2026 · 17:05» */
export function fechaHoraBolivia(iso) {
  if (!iso) return ''
  const d = new Date(iso)
  if (Number.isNaN(d.getTime())) return ''
  const p = Object.fromEntries(
    new Intl.DateTimeFormat('es-BO', {
      timeZone: ZONA,
      day: '2-digit',
      month: '2-digit',
      year: 'numeric',
      hour: '2-digit',
      minute: '2-digit',
      hourCycle: 'h23',
    })
      .formatToParts(d)
      .map((x) => [x.type, x.value]),
  )
  return `${p.day}-${p.month}-${p.year} · ${p.hour}:${p.minute}`
}

/** «Domingo, 22 de noviembre de 2026», para el título de cada día. */
export function diaBolivia(iso) {
  if (!iso) return 'Sin fecha'
  const d = new Date(iso)
  if (Number.isNaN(d.getTime())) return 'Sin fecha'
  const t = new Intl.DateTimeFormat('es-BO', {
    timeZone: ZONA,
    weekday: 'long',
    day: 'numeric',
    month: 'long',
    year: 'numeric',
  }).format(d)
  return t.charAt(0).toUpperCase() + t.slice(1)
}

/** Ordena por cuándo se agregó; empate (misma importación) por nombre. */
export function ordenarPorFecha(invitaciones, recientesPrimero = true) {
  return [...(invitaciones ?? [])].sort((a, b) => {
    const ta = new Date(a.creado ?? 0).getTime() || 0
    const tb = new Date(b.creado ?? 0).getTime() || 0
    if (ta !== tb) return recientesPrimero ? tb - ta : ta - tb
    return String(a.tutor ?? '').localeCompare(String(b.tutor ?? ''), 'es')
  })
}

/** wa.me con el número de Bolivia (591) y el mensaje. */
export function enlaceWhatsApp(celular, mensaje) {
  return `https://wa.me/591${celular}?text=${encodeURIComponent(mensaje)}`
}
