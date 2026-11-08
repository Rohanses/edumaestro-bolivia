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
import { formatoCodigo, nombreLegible } from './familia.js'
import { AREAS_REFUERZO } from './rutaRefuerzoDatos.js'

/** Un id del Anexo 1 (Primaria) o del Anexo 2 de Inicial: «mat-3-n-f0», «ini-1-mo-i0». */
const ID_APRENDIZAJE = /^(?:(?:mat|cyl)-[1-6]-[a-z]{1,3}-f\d|ini-[12]-[a-z]{2}-i\d)$/
export const esAprendizaje = (id) => ID_APRENDIZAJE.test(String(id ?? ''))

/**
 * Con juego en el celular (y por eso con prueba de inicio y de cierre): toda
 * Matemática y, en Lenguaje, comprensión oral, comprensión lectora y
 * gramática-ortografía. Lo demás se trabaja en casa hablando o escribiendo a
 * mano (Art. 52). Lo mismo que `modoDe` de los juegos, sin cargar los juegos
 * en el Cuaderno del maestro (lo comprueba refuerzoCasa.test.js).
 */
export const conJuego = (id) => /^mat-/.test(id) || /^cyl-\d-(co|cl|go)-/.test(id)

/** Los aprendizajes que el maestro puede mandar a casa para ese curso y área. */
export function aprendizajesParaEnviar(areaClave, grado) {
  const g = Number(grado)
  return APRENDIZAJES.filter((a) => a.id.startsWith(`${areaClave}-${g}-`)).map((a) => ({
    id: a.id,
    texto: String(a.texto ?? '').replace(/\.$/, ''),
    dominio: a.dominio ?? '',
    juego: conJuego(a.id),
  }))
}

export const aprendizajeDeId = (id) => {
  const a = APRENDIZAJES.find((x) => x.id === id)
  return a ? { ...a, texto: String(a.texto ?? '').replace(/\.$/, ''), juego: conJuego(id) } : null
}

/** El aprendizaje que tienen ahora los códigos del curso (el más repetido), o ''. */
export function encargoDelCurso(codigos = []) {
  const cuenta = new Map()
  for (const c of codigos) if (esAprendizaje(c.ind_id)) cuenta.set(c.ind_id, (cuenta.get(c.ind_id) ?? 0) + 1)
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
  const como = aprendizaje?.juego
    ? 'Primero hace una prueba cortita (3 minutos) para saber dónde empieza; después juega y hace actividades de casa, 10 minutos al día. Al final, otra prueba cortita muestra cuánto avanzó.'
    : 'Cada día hay una actividad de 10 minutos para hacer juntos en casa; al final cuéntenme cómo les fue con un toque.'
  const lista = filas
    .map((f, i) => `${i + 1}. ${nombreLegible(f.nombre)}: ${formatoCodigo(f.codigo)}`)
    .join('\n')
  return [
    `Buen día, queridas familias${cursoLabel ? ` de ${cursoLabel}` : ''}.`,
    `Este trimestre reforzamos en ${area}: ${tema}. Lo vamos a trabajar desde la casa, con el celular.`,
    como,
    `Para entrar:\n1. Abran ${origen}/familia y creen su cuenta (papá, mamá o tutor).\n2. Toquen «Tengo un código del maestro» y escriban el código que está al lado del nombre de su hija o hijo.`,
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
