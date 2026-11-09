/**
 * El refuerzo en casa (dueño, 08-11-2026): «quiero que trabajes todo el
 * refuerzo desde el apartado familiar y después el reporte llegue al maestro
 * de forma detallada hasta el final del camino».
 *
 * Maqueta aprobada: https://claude.ai/artifact/BQ5X1tWVCjAKbXvYrif4Mz
 *
 * - El maestro elige UN aprendizaje fundamental (Anexo 1, los mismos del
 *   camino de juegos) y manda un solo mensaje al grupo del curso, con el
 *   código de cada estudiante al lado de su nombre.
 * - En casa: prueba de inicio (identificar), juegos y actividades (reforzar),
 *   prueba de cierre (verificar). Todo queda en el avance del hijo.
 * - Al maestro le llega el informe final: el curso de un vistazo y el
 *   recorrido de cada estudiante con fechas.
 *
 * Aquí sólo lógica, sin React ni Supabase (se prueba en Node).
 */
import { APRENDIZAJES } from './familiaAprendizajesIndice.js'
import { enlaceDelCodigo, formatoCodigo, nombreLegible } from './familia.js'
import { AREAS_REFUERZO } from './rutaRefuerzoDatos.js'

/** Un id del Anexo 1 (Primaria) o del Anexo 2 de Inicial: «mat-3-n-f0», «ini-1-mo-i0». */
const ID_APRENDIZAJE = /^(?:(?:mat|cyl)-[1-6]-[a-z]{1,3}-f\d|ini-[12]-[a-z]{2}-i\d|pri-[1-6]-todo)$/
export const esAprendizaje = (id) => ID_APRENDIZAJE.test(String(id ?? ''))

/**
 * «En general» (dueño, 09-11-2026): un solo código para TODO Matemática y
 * Lenguaje del grado. Se guarda como «pri-3-todo» en el mismo `ind_id`: no
 * hace falta tocar la base.
 */
export const esGeneral = (id) => /^pri-[1-6]-todo$/.test(String(id ?? ''))
export const gradoDeGeneral = (id) => Number(String(id).split('-')[1])
export const generalDe = (grado) => ({
  id: `pri-${Number(grado)}-todo`,
  texto: `Matemática y Lenguaje de ${Number(grado)}.° (todos los aprendizajes)`,
  dominio: '',
  juego: true,
  general: true,
})
/** ¿Este aprendizaje entra en lo que mandó el maestro? */
export const entraEnEncargo = (encargoId, aprendizajeId) =>
  esGeneral(encargoId)
    ? new RegExp(`^(mat|cyl)-${gradoDeGeneral(encargoId)}-`).test(String(aprendizajeId))
    : encargoId === aprendizajeId

/**
 * ¿Este aprendizaje se juega gratis por ser lo que mandó el maestro? (dueño,
 * 09-11-2026: créditos y 3 días de prueba para todos). Sólo cuando el maestro
 * mandó UN aprendizaje: ese queda gratis siempre, para que el refuerzo y el
 * informe del maestro no dependan de pagar. «En general» (todo el grado) ya
 * no abre todo gratis: pasada la prueba, el Pase de siempre.
 */
export const encargoGratis = (encargoId, aprendizajeId) =>
  !esGeneral(encargoId) && esAprendizaje(encargoId) && encargoId === aprendizajeId

/**
 * Con juego en el celular (y por eso con prueba de inicio y de cierre): toda
 * Matemática y, en Lenguaje, comprensión oral, comprensión lectora y
 * gramática-ortografía. Lo demás se trabaja en casa hablando o escribiendo a
 * mano (Art. 52). Lo mismo que `modoDe` de los juegos, sin cargar los juegos
 * en el Cuaderno del maestro (lo comprueba refuerzoCasa.test.js).
 */
export const conJuego = (id) => esGeneral(id) || /^mat-/.test(id) || /^cyl-\d-(co|cl|go)-/.test(id)

/** Los aprendizajes que el maestro puede mandar a casa para ese curso y área. */
export function aprendizajesParaEnviar(areaClave, grado) {
  const g = Number(grado)
  // En Primaria, primero la opción de trabajar todo (Matemática y Lenguaje).
  const general = ['mat', 'cyl'].includes(areaClave) && g >= 1 && g <= 6 ? [generalDe(g)] : []
  return general.concat(
    APRENDIZAJES.filter((a) => a.id.startsWith(`${areaClave}-${g}-`)).map((a) => ({
      id: a.id,
      texto: String(a.texto ?? '').replace(/\.$/, ''),
      dominio: a.dominio ?? '',
      juego: conJuego(a.id),
    })),
  )
}

export const aprendizajeDeId = (id) => {
  if (esGeneral(id)) return generalDe(gradoDeGeneral(id))
  const a = APRENDIZAJES.find((x) => x.id === id)
  return a ? { ...a, texto: String(a.texto ?? '').replace(/\.$/, ''), juego: conJuego(id) } : null
}

/** El aprendizaje que tienen ahora los códigos del curso (el más repetido), o ''. */
export function encargoDelCurso(codigos = []) {
  const cuenta = new Map()
  for (const c of codigos)
    if (esAprendizaje(c.ind_id)) cuenta.set(c.ind_id, (cuenta.get(c.ind_id) ?? 0) + 1)
  let mejor = ''
  for (const [id, n] of cuenta) if (!mejor || n > cuenta.get(mejor)) mejor = id
  return mejor
}

/**
 * El mensaje para el grupo del curso: qué se refuerza, cómo entrar y la lista
 * de códigos. No dice el nivel de ningún niño: eso lo ve sólo su familia.
 * `filas`: [{ nombre, codigo }] en el orden de la lista.
 */
export function mensajeGrupo({
  cursoLabel = '',
  areaClave,
  aprendizaje,
  maestro = '',
  filas = [],
  origen = 'https://pdcfaster.com',
}) {
  const area = AREAS_REFUERZO[areaClave]?.nombre ?? ''
  const tema = aprendizaje?.texto ? `«${aprendizaje.texto}»` : 'lo que estamos trabajando'
  const queSeRefuerza = aprendizaje?.general
    ? 'Este trimestre reforzamos Matemática y Lenguaje: todos los aprendizajes fundamentales del grado.'
    : `Este trimestre reforzamos en ${area}: ${tema}.`
  const como = aprendizaje?.general
    ? 'En cada aprendizaje hace primero una prueba cortita (3 minutos) para saber dónde empieza; después juega y hace actividades de casa, 10 minutos al día. Al final, otra prueba cortita muestra cuánto avanzó. Desde la app también pueden descargar su informe en PDF.'
    : aprendizaje?.juego
      ? 'Primero hace una prueba cortita (3 minutos) para saber dónde empieza; después juega y hace actividades de casa, 10 minutos al día. Al final, otra prueba cortita muestra cuánto avanzó.'
      : 'Cada día hay una actividad de 10 minutos para hacer juntos en casa; al final cuéntenme cómo les fue con un toque.'
  // Cada código va con su enlace (09-11-2026): al tocarlo, la familia crea su
  // cuenta y el código ya aparece puesto. Escribirlo letra por letra era el
  // paso donde más se equivocaban.
  const solo = filas.length === 1
  const lista = filas
    .map((f, i) => {
      const linea = `${solo ? '' : `${i + 1}. `}${nombreLegible(f.nombre)}: ${formatoCodigo(f.codigo)}`
      return `${linea}\n${enlaceDelCodigo(f.codigo, origen)}`
    })
    .join('\n\n')
  return [
    `Buen día, queridas familias${cursoLabel ? ` de ${cursoLabel}` : ''}.`,
    `${queSeRefuerza} Lo vamos a trabajar desde la casa, con el celular.`,
    como,
    solo
      ? 'Para entrar: toquen el enlace de abajo y creen su cuenta (papá, mamá o tutor). El código ya aparece puesto.'
      : 'Para entrar: toquen el enlace que está debajo del nombre de su hija o hijo y creen su cuenta (papá, mamá o tutor). El código ya aparece puesto.',
    'Usen sólo el código de su hija o hijo. Yo veré cómo avanza.',
    `Gracias por acompañar su aprendizaje.${maestro ? `\n${maestro}` : ''}`,
    lista,
  ]
    .filter(Boolean)
    .join('\n\n')
}

// ── El recorrido de cada estudiante ────────────────────────────────────────

const ORDEN = { N: 0, P: 1, L: 2, OK: 3 }
export const NOMBRE_NIVEL = {
  N: 'Le cuesta',
  P: 'Va avanzando',
  L: 'Ya lo hace',
  OK: 'Superado en casa',
}
/** Las palabras de la Estrategia para las pruebas (No logrado / En proceso / Logrado). */
export const NIVEL_ESTRATEGIA = { N: 'No logrado', P: 'En proceso', L: 'Logrado' }
const RESULTADO = { si: 'Lo hicimos', costo: 'Le costó', no: 'No pudimos' }

const fechaDe = (x) => String(x ?? '').slice(0, 10)
const cuentaPrueba = (p) =>
  p
    ? ['N', 'P', 'L']
        .filter((n) => p[n]?.[1])
        .map((n) => `${NOMBRE_NIVEL[n]} ${p[n][0]} de ${p[n][1]}`)
        .join(' · ')
    : ''

/**
 * Lo que pasó en casa, en orden de fecha, en palabras para el maestro.
 * `historial`: el del aprendizaje (familia_juego_progreso). `registros`: lo
 * que la familia contó de cada actividad, con su nota.
 */
export function eventosDelRecorrido({ historial = [], registros = [] }) {
  const ev = []
  for (const h of historial) {
    const fecha = fechaDe(h.fecha)
    if (h.tipo === 'inicio')
      ev.push({
        fecha,
        tipo: 'inicio',
        que: h.prueba ? 'Prueba de inicio' : 'Empezó sin la prueba de inicio',
        nivel: h.nivel,
        resultado: h.prueba ? cuentaPrueba(h.prueba) : 'Empieza en Le cuesta',
      })
    else if (h.tipo === 'cierre')
      ev.push({
        fecha,
        tipo: 'cierre',
        que: 'Prueba de cierre',
        nivel: h.nivel,
        resultado: cuentaPrueba(h.prueba),
      })
    else if (h.casa)
      ev.push({
        fecha,
        tipo: 'casa',
        que: 'Actividad en casa',
        nivel: h.nivel,
        resultado: RESULTADO[h.resultado] ?? '',
        sube: ['sube', 'super'].includes(h.tipo),
      })
    else if (typeof h.solo === 'number')
      ev.push({
        fecha,
        tipo: h.nivel === 'R' ? 'repaso' : 'juego',
        que: h.nivel === 'R' ? 'Repaso' : 'Juego',
        nivel: h.nivel === 'R' ? 'OK' : h.nivel,
        resultado: `${h.solo} solo · ${h.ayuda ?? 0} con ayuda · ${h.no ?? 0} no pudo`,
        sube: ['sube', 'super'].includes(h.tipo),
        super: h.tipo === 'super',
      })
  }
  // Las notas de la familia van con la actividad de ese día; si no hay una
  // en el historial (Inicial, o lo de antes del camino), como evento propio.
  for (const r of registros) {
    const fecha = fechaDe(r.creado)
    const igual = ev.find((e) => e.tipo === 'casa' && e.fecha === fecha && !e.nota)
    if (igual) {
      if (r.nota) igual.nota = r.nota
      continue
    }
    ev.push({
      fecha,
      tipo: 'casa',
      que: 'Actividad en casa',
      nivel: r.nivel ?? '',
      resultado: RESULTADO[r.resultado] ?? '',
      nota: r.nota || '',
    })
  }
  return ev.sort((a, b) => a.fecha.localeCompare(b.fecha))
}

/**
 * El recorrido de un estudiante en el aprendizaje que mandó el maestro.
 * `hijos`: las filas de `familia_recorrido_docente` de su código (puede haber
 * más de una si papá y mamá lo agregaron cada uno: se toma la que más hizo).
 * `registrosCodigo`: lo que contaron con el código, antes del camino.
 */
export function recorridoDe({ encargoId, hijos = [], registrosCodigo = [], vinculos = 0 }) {
  if (esGeneral(encargoId)) return recorridoGeneral({ encargoId, hijos, registrosCodigo, vinculos })
  const candidatos = hijos.map((h) => {
    const pr = (h.progreso ?? []).find((p) => p.aprendizaje === encargoId) ?? null
    const regs = (h.registros ?? []).filter((r) => r.ind_id === encargoId)
    return { h, pr, regs, peso: (pr?.historial?.length ?? 0) + regs.length }
  })
  candidatos.sort((a, b) => b.peso - a.peso)
  const elegido = candidatos[0] ?? null
  const historial = elegido?.pr?.historial ?? []
  const registros = [
    ...(elegido?.regs ?? []),
    ...registrosCodigo.filter((r) => !encargoId || r.ind_id === encargoId),
  ]
  const eventos = eventosDelRecorrido({ historial, registros })
  const inicio = historial.find((h) => h.tipo === 'inicio' && h.prueba) ?? null
  const cierre = historial.findLast((h) => h.tipo === 'cierre') ?? null
  const dias = new Set(eventos.map((e) => e.fecha)).size
  const actual = elegido?.pr?.nivel ?? (eventos.length ? 'N' : '')
  const superado = historial.find((h) => h.tipo === 'super')
  let estado = 'sinEntrar'
  if (cierre) estado = 'terminado'
  else if (eventos.length) estado = 'enCamino'
  else if (vinculos > 0 || hijos.length) estado = 'entro'
  return {
    estado,
    inicio: inicio?.nivel ?? '',
    cierre: cierre?.nivel ?? '',
    actual,
    superadoEl: superado ? fechaDe(superado.fecha) : '',
    dias,
    actividades: eventos.filter((e) => e.tipo === 'casa').length,
    rondas: eventos.filter((e) => e.tipo === 'juego' || e.tipo === 'repaso').length,
    notas: eventos.filter((e) => e.nota).map((e) => e.nota),
    eventos,
    cuentas: hijos.length,
  }
}

/** De % de la prueba a las palabras de la Estrategia (No logrado / En proceso / Logrado). */
export const nivelDePct = (p) => (p === null ? '' : p >= 80 ? 'L' : p >= 40 ? 'P' : 'N')
const sumaPrueba = (p) =>
  Object.values(p ?? {}).reduce(([b, t], [x, y]) => [b + (x || 0), t + (y || 0)], [0, 0])
const pctDe = ([b, t]) => (t ? Math.round((b / t) * 100) : null)

/**
 * El recorrido con «En general»: todos los aprendizajes de Matemática y
 * Lenguaje del grado. Inicio y cierre salen del % de las pruebas, comparando
 * sólo los aprendizajes que tienen las dos.
 */
function recorridoGeneral({ encargoId, hijos, registrosCodigo, vinculos }) {
  const g = gradoDeGeneral(encargoId)
  const suyo = (id) => new RegExp(`^(mat|cyl)-${g}-`).test(String(id))
  const peso = (h) =>
    (h.progreso ?? [])
      .filter((p) => suyo(p.aprendizaje))
      .reduce((s, p) => s + (p.historial?.length ?? 0), 0) + (h.registros ?? []).length
  const elegido = [...hijos].sort((a, b) => peso(b) - peso(a))[0] ?? null
  const progreso = (elegido?.progreso ?? []).filter((p) => suyo(p.aprendizaje))
  const textoDe = (id) =>
    String(APRENDIZAJES.find((a) => a.id === id)?.texto ?? '').replace(/\.$/, '')
  const eventos = []
  for (const p of progreso)
    for (const e of eventosDelRecorrido({ historial: p.historial ?? [] }))
      eventos.push({ ...e, que: `${e.que} · ${textoDe(p.aprendizaje)}` })
  for (const e of eventosDelRecorrido({
    registros: [...(elegido?.registros ?? []), ...registrosCodigo],
  }))
    eventos.push(e)
  eventos.sort((a, b) => a.fecha.localeCompare(b.fecha))
  let ini = [0, 0]
  let iniPar = [0, 0]
  let cie = [0, 0]
  let conInicio = 0
  let conCierre = 0
  for (const p of progreso) {
    const h = p.historial ?? []
    const i = h.find((x) => x.tipo === 'inicio' && x.prueba)
    if (!i) continue
    conInicio += 1
    const si = sumaPrueba(i.prueba)
    ini = [ini[0] + si[0], ini[1] + si[1]]
    const c = h.findLast((x) => x.tipo === 'cierre' && x.prueba)
    if (!c) continue
    conCierre += 1
    const sc = sumaPrueba(c.prueba)
    iniPar = [iniPar[0] + si[0], iniPar[1] + si[1]]
    cie = [cie[0] + sc[0], cie[1] + sc[1]]
  }
  const pctInicio = pctDe(conCierre ? iniPar : ini)
  const pctCierre = conCierre ? pctDe(cie) : null
  const superados = progreso.filter((p) => p.nivel === 'OK').length
  const total = APRENDIZAJES.filter((a) => suyo(a.id)).length
  let estado = 'sinEntrar'
  if (conCierre && conCierre >= Math.ceil(conInicio / 2)) estado = 'terminado'
  else if (eventos.length) estado = 'enCamino'
  else if (vinculos > 0 || hijos.length) estado = 'entro'
  return {
    estado,
    general: true,
    inicio: nivelDePct(pctInicio),
    cierre: estado === 'terminado' ? nivelDePct(pctCierre) : '',
    pctInicio,
    pctCierre,
    actual: '',
    llego: progreso.length ? `Superó ${superados} de ${total}` : '',
    superados,
    totalAprendizajes: total,
    superadoEl: '',
    dias: new Set(eventos.map((e) => e.fecha)).size,
    actividades: eventos.filter((e) => e.tipo === 'casa').length,
    rondas: eventos.filter((e) => e.tipo === 'juego' || e.tipo === 'repaso').length,
    notas: eventos.filter((e) => e.nota).map((e) => e.nota),
    eventos,
    cuentas: hijos.length,
  }
}

/** ¿Sigue necesitando apoyo? Terminó en No logrado, o sin subir y sin llegar a Logrado. */
export function sigueNecesitando(r) {
  if (!r.cierre) return false
  if (r.cierre === 'L') return false
  if (!r.inicio) return r.cierre === 'N'
  return ORDEN[r.cierre] <= ORDEN[r.inicio]
}

/** El curso de un vistazo. `filas`: [{ estudiante, recorrido }]. */
export function resumenRefuerzo(filas) {
  const r = filas.map((f) => f.recorrido)
  const conDias = r.filter((x) => x.dias)
  return {
    total: r.length,
    terminaron: r.filter((x) => x.estado === 'terminado').length,
    subieron: r.filter((x) => x.inicio && x.cierre && ORDEN[x.cierre] > ORDEN[x.inicio]).length,
    logrado: r.filter((x) => x.cierre === 'L').length,
    siguen: r.filter(sigueNecesitando).length,
    enCamino: r.filter((x) => x.estado === 'enCamino').length,
    sinEntrar: r.filter((x) => x.estado === 'sinEntrar').length,
    soloEntraron: r.filter((x) => x.estado === 'entro').length,
    promedioDias: conDias.length
      ? Math.round((conDias.reduce((s, x) => s + x.dias, 0) / conDias.length) * 10) / 10
      : 0,
  }
}

/** Lo que se lee en una línea para cada estudiante. */
export function lineaEstado(r) {
  if (r.estado === 'sinEntrar') return 'Su familia todavía no entró'
  if (r.estado === 'entro') return 'Su familia entró, todavía sin actividad'
  const partes = []
  if (r.inicio) partes.push(`Empezó en ${NOMBRE_NIVEL[r.inicio]}`)
  partes.push(`${r.dias} ${r.dias === 1 ? 'día' : 'días'}`)
  if (r.actividades) partes.push(`${r.actividades} en casa`)
  return partes.join(' · ')
}
