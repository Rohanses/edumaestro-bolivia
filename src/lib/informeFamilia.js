/**
 * Informe en PDF para la familia (dueño, 09-11-2026): lo que el niño hizo en
 * el Espacio familia, con números que el papá entiende y qué hacer ahora, en
 * casa y en el aula. Se descarga cuando quiera, con lo que lleve hasta ese día,
 * y es gratis.
 *
 * Todo sale del `historial` que ya guarda cada aprendizaje (escalera.js): las
 * rondas (solo / con ayuda / no le salió), las actividades en casa, la prueba
 * de inicio y la de cierre. No hace falta nada nuevo en la base.
 *
 * Capacidades del nivel: el objetivo holístico de Primaria (Planes y
 * Programas) nombra «la lectura comprensiva, escritura creativa; el
 * pensamiento lógico matemático, resolución de problemas». Cada aprendizaje
 * del Anexo 1 APORTA a una de ellas; el informe nunca dice que las evalúa,
 * porque la nota la pone el maestro.
 *
 * Esto es lógica pura (sin React ni jsPDF) para poder probarla con fechas fijas.
 */
import { APRENDIZAJES } from './familiaAprendizajesIndice.js'
import { dominiosDe } from './rutaRefuerzo.js'
import { ALBUM, ERRORES, POR_FIGURITA, claveDe, totalMonedas } from './juegosFamilia/escalera.js'
import { GENERALES } from './estrategiaSecundariaDatos.js'
import { CAPACIDADES_FAMILIA, ERRORES_SEC, LUGARES } from './familiaSecundaria/capacidades.js'
import { CASA } from './familiaSecundaria/casa.js'

export const CAPACIDADES = {
  log: { nombre: 'Pensamiento lógico matemático', corto: 'Lógico mat.' },
  res: { nombre: 'Resolución de problemas', corto: 'Resolución' },
  lec: { nombre: 'Lectura comprensiva', corto: 'Lectura comp.' },
  esc: { nombre: 'Escritura creativa', corto: 'Escritura creat.' },
}

/**
 * A qué capacidad del nivel aporta. Matemática: lo que pide resolver
 * problemas o interpretar información de gráficos va a «resolución de
 * problemas»; el resto, a «lógico matemático». Lenguaje: producir textos y la
 * gramática van a «escritura creativa»; escuchar, hablar y leer, a «lectura
 * comprensiva» (la expresión oral no tiene capacidad propia en el objetivo).
 */
export function capacidadDe(a) {
  const c = claveDe(a.id)
  if (a.area === 'mat') return /problema/i.test(a.texto) || c === 'e-f1' ? 'res' : 'log'
  return c.startsWith('pt') || c.startsWith('go') ? 'esc' : 'lec'
}
/** La etiqueta corta de la tabla; la oral dice que es oral. */
export const etiquetaCapacidad = (a) =>
  claveDe(a.id).startsWith('eo') ? 'Lectura y oral' : CAPACIDADES[capacidadDe(a)].corto

/**
 * Secundaria (dueño, 09-11-2026): el objetivo holístico del nivel nombra
 * «identidad cultural, valores sociocomunitarios, espiritualidad y conciencia
 * crítica». Son del Ser más que del Saber, y en el Espacio familia se trabajan
 * las cinco capacidades de la Estrategia Nacional; cada una APORTA a una o
 * dos del nivel:
 * - Lectura: las lecturas son de Bolivia (identidad cultural) y piden juzgar
 *   la intención del autor y las fuentes (conciencia crítica).
 * - Lógico-matemático: decidir con datos qué conviene (conciencia crítica).
 * - Escritura y oral: escribir para la comunidad, conversar con razones y
 *   escuchar al otro (valores sociocomunitarios).
 * - Indagación: la prueba justa (conciencia crítica) y el cuidado de la casa y
 *   la Madre Tierra (valores sociocomunitarios).
 * Espiritualidad va SIN % (lo pidió el dueño): ningún juego la trabaja de
 * verdad, se vive en la familia y en la unidad educativa.
 */
export const CAPACIDADES_SEC = {
  ide: { nombre: 'Identidad cultural', corto: 'Identidad cult.' },
  val: { nombre: 'Valores sociocomunitarios', corto: 'Valores soc.' },
  cri: { nombre: 'Conciencia crítica', corto: 'Conciencia crít.' },
  esp: { nombre: 'Espiritualidad', corto: 'Espiritualidad', sinPct: true },
}
export const APORTA_SEC = {
  lec: ['ide', 'cri'],
  log: ['cri'],
  esc: ['val'],
  ora: ['val'],
  ind: ['cri', 'val'],
}

/** Lo que cambia entre el informe de Primaria y el de Secundaria. */
const NIVELES = {
  Primaria: {
    capacidades: CAPACIDADES,
    caps: (a) => [capacidadDe(a)],
    etiqueta: etiquetaCapacidad,
    areas: [
      ['mat', 'Matemática', 'Mat.'],
      ['cyl', 'Lenguaje', 'Len.'],
    ],
    errores: ERRORES,
    album: ALBUM.length,
    textos: {
      areas: 'Matemática y Lenguaje',
      unidad: 'Aprendizaje',
      unidades: 'aprendizajes',
      superados: 'Aprendizajes superados',
      superado: 'Superado en casa',
      cadaUno: 'Cada aprendizaje, paso a paso',
      objetivo: 'Del objetivo holístico de Primaria. % de preguntas que resolvió solo en los juegos. Aporta, no es una nota.',
      album: null,
      aula: 'en el aula, las de la Estrategia Nacional (Anexo 3)',
      sinCierre: 'La prueba de cierre aparece en la app al llegar a «Ya lo hace» o a las dos semanas.',
      todoSuperado: '¡Superó todos los aprendizajes de su grado en casa! Sigan con los repasos que la app les va pidiendo.',
    },
  },
  Secundaria: {
    capacidades: CAPACIDADES_SEC,
    caps: (a) => APORTA_SEC[a.k] ?? [],
    etiqueta: (a) => (APORTA_SEC[a.k] ?? []).map((c) => CAPACIDADES_SEC[c].corto).join(' y '),
    areas: [['sec', 'Capacidades de la Estrategia Nacional', 'Prueba']],
    errores: ERRORES_SEC,
    album: LUGARES.length,
    textos: {
      areas: 'Las 5 capacidades de la Estrategia',
      unidad: 'Capacidad',
      unidades: 'capacidades',
      superados: 'Capacidades superadas',
      superado: 'Superada en casa',
      cadaUno: 'Cada capacidad, paso a paso',
      objetivo: 'Del objetivo holístico de Secundaria. % de preguntas que resolvió solo en los juegos. Aporta, no es una nota.',
      album: 'Tarjetas de Lugares de Bolivia',
      aula: 'en el aula, las que propone la Estrategia Nacional para Secundaria (DGES 2026)',
      sinCierre: '«Ahora» son sus dos últimas rondas: aparece cuando juega después de la prueba de inicio.',
      todoSuperado: '¡Superó en casa las cinco capacidades! Sigan con los repasos que la app les va pidiendo.',
    },
  },
}

export const TEXTOS_PRIMARIA = NIVELES.Primaria.textos

/** Las cinco capacidades de Secundaria con la forma que espera el informe. */
export const capacidadesComoAprendizajes = () =>
  CAPACIDADES_FAMILIA.map((c) => ({
    id: c.id,
    k: c.k,
    texto: c.nombre,
    // Qué mira la Estrategia en esa capacidad: su primer criterio (DGES 2026, 5.1).
    detalle: c.criterios?.[0] ?? '',
    modo: c.modo,
    area: 'sec',
    nivel: 'Secundaria',
  }))

/** Las actividades en casa de Secundaria, con la forma de las de Primaria. */
export const datosCasaSecundaria = () =>
  Object.fromEntries(CAPACIDADES_FAMILIA.map((c) => [c.id, CASA[c.k]]))

/** El departamento decide el dibujo: el niño tiene que sentir que es suyo. */
export const REGIONES = {
  altiplano: { escena: 'esc-altiplano', banda: 'altiplano', animal: 'llama', album: 'animales de los Andes' },
  valles: { escena: 'esc-valle', banda: 'valle', animal: 'jucumari', album: 'animales de los valles' },
  oriente: { escena: 'esc-amazonia', banda: 'amazonia', animal: 'paraba', album: 'animales de la Amazonía' },
  bolivia: { escena: 'esc-escuela-rural', banda: 'escuela-rural', animal: 'llama', album: 'animales de Bolivia' },
}
const DE_DEPARTAMENTO = {
  'La Paz': 'altiplano',
  Oruro: 'altiplano',
  Potosí: 'altiplano',
  Cochabamba: 'valles',
  Chuquisaca: 'valles',
  Tarija: 'valles',
  'Santa Cruz': 'oriente',
  Beni: 'oriente',
  Pando: 'oriente',
}
export const regionDe = (departamento) => DE_DEPARTAMENTO[departamento] ?? 'bolivia'

const MESES = [
  'enero', 'febrero', 'marzo', 'abril', 'mayo', 'junio',
  'julio', 'agosto', 'septiembre', 'octubre', 'noviembre', 'diciembre',
]
/** «2 de octubre de 2026» */
export function fechaLarga(f) {
  const [a, m, d] = String(f).split('-').map(Number)
  return m ? `${d} de ${MESES[m - 1]} de ${a}` : ''
}
const nombreMes = (m) => MESES[m - 1][0].toUpperCase() + MESES[m - 1].slice(1)
const diasEntre = (a, b) => Math.round((Date.parse(b) - Date.parse(a)) / 864e5)
const pct = (n, t) => (t ? Math.round((n / t) * 100) : null)
const sinPunto = (t) => String(t).replace(/\.$/, '')

const RESULTADO = { si: 'Lo hicimos', costo: 'Le costó', no: 'No pudimos' }

/** Suma de una prueba ({N:[bien,total],…}) en [bien, total]. */
function sumaPrueba(p) {
  return Object.values(p ?? {}).reduce(([b, t], [x, y]) => [b + (x || 0), t + (y || 0)], [0, 0])
}

/** La racha más larga de días seguidos con algo hecho. */
export function rachaMasLarga(fechas) {
  const orden = [...new Set(fechas)].sort()
  let mejor = 0
  let actual = 0
  orden.forEach((f, k) => {
    actual = k && diasEntre(orden[k - 1], f) === 1 ? actual + 1 : 1
    mejor = Math.max(mejor, actual)
  })
  return mejor
}

/** Los meses del periodo (los dos últimos como mucho), con lo hecho cada día. */
export function calendario(marcas, hasta) {
  const fechas = Object.keys(marcas).sort()
  if (!fechas.length) return []
  const [ah, mh] = hasta.split('-').map(Number)
  const [ad, md] = fechas[0].split('-').map(Number)
  const meses = []
  let a = ah
  let m = mh
  while (meses.length < 2 && (a > ad || (a === ad && m >= md))) {
    meses.unshift({ anio: a, mes: m })
    m -= 1
    if (!m) {
      m = 12
      a -= 1
    }
  }
  return meses.map(({ anio, mes }) => {
    const total = new Date(anio, mes, 0).getDate()
    // Lunes = 0: así se ve el calendario de pared.
    const empieza = (new Date(anio, mes - 1, 1).getDay() + 6) % 7
    const dias = Array.from({ length: total }, (_, k) => {
      const f = `${anio}-${String(mes).padStart(2, '0')}-${String(k + 1).padStart(2, '0')}`
      return { dia: k + 1, marca: marcas[f] ?? null }
    })
    return { titulo: `${nombreMes(mes)} ${anio}`, empieza, dias }
  })
}

/**
 * Cada aprendizaje con lo que hizo: escalón, respuestas de los juegos y
 * actividades en casa.
 */
function filaDe(a, pr, conf) {
  const h = pr?.historial ?? []
  const rondas = h.filter((x) => !x.casa && typeof x.solo === 'number')
  const casa = h.filter((x) => x.casa)
  const solo = rondas.reduce((s, x) => s + x.solo, 0)
  const ayuda = rondas.reduce((s, x) => s + (x.ayuda || 0), 0)
  const no = rondas.reduce((s, x) => s + (x.no || 0), 0)
  const cuentaCasa = { si: 0, costo: 0, no: 0 }
  for (const x of casa) if (cuentaCasa[x.resultado] !== undefined) cuentaCasa[x.resultado] += 1
  return {
    a,
    id: a.id,
    area: a.area,
    texto: sinPunto(a.texto),
    detalle: a.detalle ? sinPunto(a.detalle) : '',
    caps: conf.caps(a),
    cap: conf.caps(a)[0],
    etiqueta: conf.etiqueta(a),
    nivel: pr?.nivel ?? 'N',
    empezado: h.length > 0,
    rondas: rondas.length,
    solo,
    ayuda,
    no,
    pct: pct(solo, solo + ayuda + no),
    casa: cuentaCasa,
    actividades: casa.length,
  }
}

/**
 * Las pruebas de inicio y cierre de un grupo de aprendizajes, en %. Se
 * comparan sólo los aprendizajes que tienen las DOS: si no, el cierre de 3
 * aprendizajes se mediría contra el inicio de 7 y el número mentiría.
 */
function pruebasDe(lista, prog) {
  const pares = []
  for (const a of lista) {
    const h = prog[a.id]?.historial ?? []
    const i = h.find((x) => x.tipo === 'inicio' && x.prueba)
    if (i) pares.push([i, h.findLast((x) => x.tipo === 'cierre' && x.prueba) ?? null])
  }
  const conCierre = pares.filter(([, c]) => c)
  const base = conCierre.length ? conCierre : pares
  const suma = (l, k) => l.reduce(([b, t], p) => {
    const [x, y] = sumaPrueba(p[k].prueba)
    return [b + x, t + y]
  }, [0, 0])
  const ini = suma(base, 0)
  const cie = conCierre.length ? suma(conCierre, 1) : [0, 0]
  return {
    inicio: pct(...ini),
    cierre: pct(...cie),
    bienInicio: ini,
    bienCierre: cie,
    comparados: conCierre.length,
  }
}

/** Las actividades del aula para ese aprendizaje: las del Anexo de la Estrategia. */
export function actividadesAula(a) {
  // Secundaria: lo que el documento de la Estrategia propone hacer en clase.
  if (a.area === 'sec') return (GENERALES[a.k] ?? []).slice(0, 2).map(([que]) => sinPunto(que))
  const letra = claveDe(a.id).replace(/-f\d+$/, '')
  const dom = dominiosDe(a.area, a.grado).find((d) =>
    d.indicadores.some((i) => i.id.startsWith(`${a.area}-${a.grado}-${letra}`)),
  )
  const act = dom?.actividades
  return (Array.isArray(act) ? act : []).map(sinPunto)
}

/** Dos actividades para la casa: la de su escalón y la que sigue. */
export function actividadesCasa(id, nivel, datos) {
  const d = datos?.[id]
  if (!d) return []
  const orden = ['N', 'P', 'L']
  const desde = Math.max(0, orden.indexOf(nivel === 'OK' ? 'L' : nivel))
  return orden
    .slice(desde)
    .map((n) => d[n])
    .filter(Boolean)
    .slice(0, 2)
    .map((x) => ({
      titulo: x.titulo,
      minutos: x.minutos,
      // El texto y los dibujos de la actividad están en la app, no en el PDF.
      materiales: (x.materiales ?? []).join(', ').replace(/el texto de abajo/gi, 'el texto que está en la app'),
      paso: String(x.explicar?.[0] ?? x.preparar ?? '').replace(/el texto de abajo/gi, 'el texto de la app'),
    }))
}

const nombreDePila = (n) => {
  const p = String(n ?? '').trim().split(/\s+/).filter(Boolean)
  return p.length >= 3 ? p[2] : (p[0] ?? '')
}

/**
 * Todo lo que va en el PDF. `datosCasa` son las actividades del curso
 * (familiaHijos.cargarActividadesAprendizaje); sin ellas, la columna «En casa»
 * queda con el consejo corto.
 */
export function armarInformeFamilia({
  hijo,
  aprendizajes,
  prog = {},
  hoy,
  maestro = '',
  datosCasa = null,
  nivel = 'Primaria',
}) {
  const conf = NIVELES[nivel] ?? NIVELES.Primaria
  const sec = conf === NIVELES.Secundaria
  const filas = aprendizajes.map((a) => filaDe(a, prog[a.id], conf))
  const nombre = String(hijo.apodo || hijo.nombre || '').trim()
  const pila = hijo.apodo ? String(hijo.apodo).split(/\s+/)[0] : nombreDePila(nombre)
  // ── Fechas: desde lo primero que hizo hasta hoy ──
  const marcas = {}
  for (const a of aprendizajes)
    for (const h of prog[a.id]?.historial ?? []) {
      if (!h.fecha) continue
      const m = h.tipo === 'inicio' || h.tipo === 'cierre' ? 'p' : h.casa ? 'c' : 'j'
      // Una prueba se ve sobre todo lo demás; lo de casa, sobre el juego.
      const ant = marcas[h.fecha]
      if (!ant || m === 'p' || (m === 'c' && ant === 'j')) marcas[h.fecha] = m
    }
  const fechas = Object.keys(marcas).sort()
  const desde = fechas[0] ?? hoy
  // ── Áreas y pruebas ──
  const areas = conf.areas
    .map(([area, nombre, corto]) => {
      const lista = aprendizajes.filter((a) => a.area === area)
      if (!lista.length) return null
      return { area, nombre, corto, ...pruebasDe(lista, prog) }
    })
    .filter(Boolean)
  const total = pruebasDe(aprendizajes, prog)
  // Secundaria no tiene prueba de cierre: el «después» son sus dos últimas
  // rondas, contando sólo lo que resolvió solo (la prueba tampoco da ayudas).
  const antesAhora = sec
    ? filas
        .map((f) => {
          const h = prog[f.id]?.historial ?? []
          const i = h.find((x) => x.tipo === 'inicio' && x.prueba)
          const ult = h.filter((x) => !x.casa && typeof x.solo === 'number').slice(-2)
          if (!i) return null
          const s = ult.reduce((n, x) => n + x.solo, 0)
          const t = ult.reduce((n, x) => n + x.solo + (x.ayuda || 0) + (x.no || 0), 0)
          return { nombre: f.texto, inicio: pct(...sumaPrueba(i.prueba)), ahora: pct(s, t) }
        })
        .filter(Boolean)
    : []
  // ── Capacidades del nivel ──
  const capacidades = Object.entries(conf.capacidades).map(([clave, c]) => {
    const suyas = filas.filter((f) => f.caps.includes(clave))
    const s = suyas.reduce((x, f) => x + f.solo, 0)
    const t = suyas.reduce((x, f) => x + f.solo + f.ayuda + f.no, 0)
    return {
      clave,
      nombre: c.nombre,
      sinPct: Boolean(c.sinPct),
      pct: c.sinPct ? null : pct(s, t),
      actividades: suyas.reduce((x, f) => x + f.actividades, 0),
    }
  })
  // ── Errores que más se repitieron (rondas con `err`, desde 09-11-2026) ──
  const veces = {}
  for (const a of aprendizajes)
    for (const h of prog[a.id]?.historial ?? [])
      for (const [t, n] of Object.entries(h.err ?? {})) if (conf.errores[t]) veces[t] = (veces[t] ?? 0) + n
  const errores = Object.entries(veces)
    .sort((x, y) => y[1] - x[1])
    .slice(0, 3)
    .map(([tipo, n]) => ({ tipo, veces: n, que: conf.errores[tipo].que, ayuda: conf.errores[tipo].ayuda }))
  // ── Lo que hizo en casa ──
  const enCasa = []
  for (const a of aprendizajes)
    for (const h of prog[a.id]?.historial ?? [])
      if (h.casa) enCasa.push({ fecha: h.fecha, texto: sinPunto(a.texto), resultado: RESULTADO[h.resultado] ?? '' })
  enCasa.sort((x, y) => (x.fecha < y.fecha ? 1 : -1))
  // ── Superados y pendientes ──
  const superados = filas.filter((f) => f.nivel === 'OK')
  const empezados = filas.filter((f) => f.empezado)
  const orden = { N: 0, P: 1, L: 2, OK: 3 }
  const pendientes = (empezados.length ? empezados : filas)
    .filter((f) => f.nivel !== 'OK')
    .sort((x, y) => orden[x.nivel] - orden[y.nivel] || (x.pct ?? 101) - (y.pct ?? 101))
    // Secundaria tiene sólo 5 capacidades: entran hasta 4 en la hoja de apoyo.
    .slice(0, sec ? 4 : 3)
    .map((f) => ({
      ...f,
      enCasa: actividadesCasa(f.id, f.nivel, datosCasa ?? (sec ? datosCasaSecundaria() : null)),
      enAula: actividadesAula(f.a),
    }))
  const masPracticado = [...filas].sort((x, y) => y.rondas + y.actividades - (x.rondas + x.actividades))[0]
  const menosPracticado = empezados
    .filter((f) => f.nivel !== 'OK')
    .sort((x, y) => x.rondas + x.actividades - (y.rondas + y.actividades))[0]
  // ── Para seguir creciendo: lo mismo, un grado más arriba ──
  let crecer = null
  if (superados.length && sec) {
    crecer = `Ya superó «${superados[0].texto}». Ahora pídale que le enseñe a usted o a un hermano cómo lo hace: explicarlo es la mejor forma de aprenderlo.`
  } else if (superados.length) {
    const f = superados[0]
    const sig = APRENDIZAJES.find(
      (a) => a.nivel === 'Primaria' && a.grado === Number(hijo.grado) + 1 && claveDe(a.id) === claveDe(f.id),
    )
    crecer = sig && sinPunto(sig.texto) !== f.texto
      ? `Ya superó «${f.texto}». Lo que viene en ${Number(hijo.grado) + 1}.°: «${sinPunto(sig.texto)}». Pueden mirarlo en la app cuando quieran, sin apuro.`
      : `Ya superó «${f.texto}». Para seguir creciendo, pídale que invente un problema de la vida diaria con eso y se lo explique a usted.`
  }
  // ── La frase de arriba ──
  const crecio = capacidades.filter((c) => c.pct !== null).sort((x, y) => y.pct - x.pct)[0]
  const partes = []
  if (total.cierre !== null)
    partes.push(
      `En ${total.comparados === 1 ? 'el aprendizaje que ya tiene' : `los ${total.comparados} aprendizajes que ya tienen`} prueba de cierre, pasó de resolver ${total.bienInicio[0]} de ${total.bienInicio[1]} en la de inicio a ${total.bienCierre[0]} de ${total.bienCierre[1]}.`,
    )
  else if (total.inicio !== null)
    partes.push(
      `En la prueba de inicio resolvió ${total.bienInicio[0]} de ${total.bienInicio[1]}.${sec ? '' : ' La de cierre aparece cuando llega a «Ya lo hace» o a las dos semanas.'}`,
    )
  if (crecio) partes.push(`Donde mejor le va es en ${crecio.nombre.toLowerCase()}.`)
  if (pendientes.length && empezados.length)
    partes.push(`Todavía necesita apoyo en ${pendientes.slice(0, 2).map((p) => `«${p.texto.toLowerCase()}»`).join(' y ')}.`)
  const titular = !fechas.length
    ? `${pila} todavía no empezó.`
    : total.cierre !== null && total.cierre > total.inicio
      ? `${pila} avanzó mucho.`
      : superados.length
        ? `${pila} va muy bien.`
        : `${pila} está avanzando.`
  const monedas = totalMonedas(prog)
  return {
    nombre,
    pila,
    curso: hijo.curso ?? '',
    unidad: hijo.unidad_educativa ?? '',
    lugar: [hijo.municipio, hijo.departamento].filter(Boolean).join(', '),
    maestro,
    region: regionDe(hijo.departamento),
    hoy,
    desde,
    dias: fechas.length ? diasEntre(desde, hoy) + 1 : 0,
    kpis: {
      inicio: total.inicio,
      cierre: total.cierre,
      superados: superados.length,
      total: filas.length,
      diasPracticados: fechas.length,
      rondas: filas.reduce((s, f) => s + f.rondas, 0),
      actividades: filas.reduce((s, f) => s + f.actividades, 0),
    },
    titular,
    frase: fechas.length
      ? partes.join(' ')
      : 'Cuando juegue y hagan las actividades en casa, aquí va a aparecer su avance. Con 5 a 10 minutos al día alcanza.',
    areas,
    capacidades,
    filas,
    calendario: calendario(marcas, hoy),
    racha: rachaMasLarga(fechas),
    monedas,
    album: { ganadas: Math.min(conf.album, Math.floor(monedas / POR_FIGURITA)), total: conf.album },
    nivel: sec ? 'Secundaria' : 'Primaria',
    antesAhora,
    t: conf.textos,
    enCasa: enCasa.slice(0, 4),
    errores,
    pendientes,
    masPracticado: masPracticado && masPracticado.rondas + masPracticado.actividades ? masPracticado : null,
    menosPracticado: menosPracticado && menosPracticado !== masPracticado ? menosPracticado : null,
    superados,
    crecer,
  }
}

