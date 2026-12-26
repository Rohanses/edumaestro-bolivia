import { supabase, authReady } from './supabase.js'
import { repartirSemanas, construirSemanas } from './planificadorTemas.js'
import { criteriosNeutros, elegirMomento, indexar, momentoNeutro } from './momentosPorTema.js'
import { elegirHermano } from './temaHermano.js'
import { primeroLaInicial } from './secuenciaContinuacion.js'
import { esDeDosSemanas } from './temasSugeridos.js'

/**
 * Queries al catálogo SEP en Supabase.
 * Todas las tablas tienen RLS de lectura para cualquier usuario autenticado.
 */

export async function fetchObjetivosAprendizaje({ nivel, area, grado, trimestre }) {
  await authReady
  const { data, error } = await supabase
    .from('cat_objetivos_aprendizaje')
    .select('id, texto, variante, ejes, num_pdc')
    .eq('nivel', nivel)
    .eq('area', area)
    .eq('grado', grado)
    .eq('trimestre', trimestre)
    .order('variante', { ascending: true })
  if (error) throw error
  return data ?? []
}

/**
 * Objetivo holístico del contexto (nivel, área, grado, trimestre).
 * Hay como mucho 1 fila por contexto (índice único). Devuelve el texto o
 * null si el catálogo todavía no lo tiene — la UI cae al texto de nivel.
 */
export async function fetchObjetivoHolistico({ nivel, area, grado, trimestre }) {
  await authReady
  const { data, error } = await supabase
    .from('cat_objetivos_holisticos')
    .select('id, texto')
    .eq('nivel', nivel)
    .eq('area', area)
    .eq('grado', grado)
    .eq('trimestre', trimestre)
    .maybeSingle()
  // Degradación elegante: es una mejora opcional. Si la tabla aún no existe
  // (migración no aplicada) o falla la consulta, devolvemos null y la UI cae
  // al objetivo holístico de nivel — sin romper el autocompletar.
  if (error) {
    console.warn('Objetivo holístico no disponible (se usará el de nivel):', error.message)
    return null
  }
  return data ?? null
}

/**
 * Perfil de salida del contexto, PREFIRIENDO el del año.
 *
 * La tabla guarda dos cosas: el perfil por área (`grado` nulo), que es el del
 * egresado del nivel, y el de cada año. En el PDC de un curso concreto hay que
 * imprimir el del año: el de área de Matemática de Secundaria menciona
 * trigonometría y matemática financiera, y en 1° se ven números enteros y
 * proporciones — poner ese texto en el documento que el maestro entrega a su
 * dirección es decir algo falso.
 *
 * Se cae al de área cuando el año no está, que no es un fallo sino el caso
 * normal en las áreas que no existen todos los años (Física y Química empiezan
 * en 3°, Técnica Tecnológica General no pasa de 3°). Con `grado=null` se pide
 * directamente el de área.
 */
export async function fetchPerfilSalida({ nivel, area, grado = null }) {
  await authReady
  const pedir = async (g) => {
    let q = supabase.from('cat_perfiles_salida').select('texto').eq('nivel', nivel).eq('area', area)
    q = g == null ? q.is('grado', null) : q.eq('grado', g)
    const { data, error } = await q.maybeSingle()
    if (error) {
      console.warn('Perfil de salida no disponible:', error.message)
      return null
    }
    return data?.texto ?? null
  }
  return (grado != null && (await pedir(grado))) || pedir(null)
}

/**
 * Contenidos del catálogo para un contexto.
 *
 * `trimestre` acepta un número (1, 2, 3) o un arreglo ([1, 2]). Lo segundo
 * existe porque el calendario del Ministerio es uno y el de cada unidad
 * educativa es otro: hay cursos que llegan al 2° trimestre debiendo contenidos
 * del 1°, y otros que van adelantados. Atar la lista a un solo trimestre
 * obligaba al maestro a mentir en su plan o a escribir el tema a mano.
 *
 * Se devuelve también `trimestre` en cada fila para que la interfaz pueda
 * marcar de dónde viene cada tema: el PDC se entrega a la dirección, así que
 * adelantar o recuperar contenido tiene que verse, no colarse.
 */
export async function fetchContenidos({ nivel, area, grado, trimestre }) {
  await authReady
  const trimestres = (Array.isArray(trimestre) ? trimestre : [trimestre])
    .map(Number)
    .filter((t) => Number.isFinite(t))
  if (trimestres.length === 0) return []

  let q = supabase
    .from('cat_contenidos')
    // Se trae UNA secuencia por contenido (`limit: 1`) sólo para saber si la
    // tiene: no interesa cuál. Sin este dato la app no podía distinguir un tema
    // que arma su semana sola de uno que la deja en blanco — ver el filtro de
    // `ventanaDelPdc`.
    .select(
      'id, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, trimestre, ' +
        'cat_secuencias_didacticas(id)',
    )
    .limit(1, { referencedTable: 'cat_secuencias_didacticas' })
    .eq('nivel', nivel)
    .eq('area', area)
    .eq('grado', grado)
  q = trimestres.length === 1 ? q.eq('trimestre', trimestres[0]) : q.in('trimestre', trimestres)

  const { data, error } = await q
    // Con varios trimestres el orden por trimestre va PRIMERO: si no, la
    // semana 1 del 2° trimestre se mezclaría entre las del 1°, y `ventanaDelPdc`
    // —que corta por posición— repartiría los PDC sobre una lista entreverada.
    .order('trimestre', { ascending: true })
    .order('semana_sugerida', { ascending: true, nullsFirst: false })
    // Desempate estable dentro de una misma semana: sin él Postgres puede
    // devolver otro orden en cada consulta, y como cada PDC del trimestre toma
    // una ventana distinta de esta lista (ver `ventanaDelPdc`), el PDC 2 podría
    // repetir un contenido del 1 o saltarse otro según la consulta que tocara.
    .order('titulo', { ascending: true })
  if (error) throw error
  // `tiene_secuencia` se aplana aquí para que nadie aguas abajo tenga que saber
  // cómo viene el embebido de PostgREST.
  const contenidos = (data ?? []).map(({ cat_secuencias_didacticas: secs, ...c }) => ({
    ...c,
    tiene_secuencia: (secs?.length ?? 0) > 0,
  }))
  return sinDuplicados(contenidos)
}

/**
 * Un mismo contenido oficial, cargado dos veces con distinta tipografía.
 *
 * Pasó al ampliar el catálogo: el lote nuevo escribió «La inclusión» donde el
 * viejo tenía «La inclusion», o «El Vivir Bien» donde había «El Vivir bien».
 * Son la misma unidad de la norma, pero el maestro las ve como dos temas y
 * puede gastar DOS de sus cuatro huecos —y dos semanas del PDC— en lo mismo.
 *
 * Se limpia al leer y no en la base: son datos del catálogo oficial y borrar
 * filas no se deshace. Además así queda cubierto cualquier duplicado que entre
 * en la próxima carga.
 *
 * De cada par se conserva el de DESCRIPCIÓN MÁS LARGA: es donde vive el
 * vocabulario de la norma —lo que el maestro busca y lo que alimenta la
 * propuesta—, así que ante dos títulos equivalentes gana el que trae más plan
 * detrás. A igualdad, manda el orden del catálogo, que ya viene resuelto.
 */
export function sinDuplicados(contenidos) {
  const clave = (c) =>
    String(c?.titulo ?? '')
      .normalize('NFD')
      .replace(/[̀-ͯ]/g, '')
      .toLowerCase()
      .replace(/\s+/g, ' ')
      .trim()
  const largo = (c) => String(c?.descripcion ?? '').length

  const mejorPorClave = new Map()
  for (const c of contenidos) {
    const k = clave(c)
    if (!k) continue
    const previo = mejorPorClave.get(k)
    if (!previo || largo(c) > largo(previo)) mejorPorClave.set(k, c)
  }
  // Se devuelve en el orden original —el de `semana_sugerida`, del que depende
  // `ventanaDelPdc`— y no en el de aparición en el mapa.
  const elegidos = new Set(mejorPorClave.values())
  return contenidos.filter((c) => elegidos.has(c))
}

export async function fetchSecuenciasPorContenido(contenidoId) {
  await authReady
  const { data, error } = await supabase
    .from('cat_secuencias_didacticas')
    .select(
      `
      id, titulo, descripcion_corta, enfoque, duracion_periodos,
      materiales_nivel, costo_aprox, requiere_salir_aula, fuera_aula_descripcion,
      estacion_mes_sugerido, origen, estado_comunidad,
      estrellas_promedio, total_votos, total_reportes, uso_count,
      practica_id, teoria_id, produccion_id, valoracion_id,
      recursos_sugeridos, criterios_sugeridos, created_by
    `,
    )
    .eq('contenido_id', contenidoId)
    .order('uso_count', { ascending: false })
  if (error) throw error
  return data ?? []
}

export async function fetchMomentosPorIds(ids) {
  const lista = (ids ?? []).filter(Boolean)
  if (lista.length === 0) return []
  const { data, error } = await supabase
    .from('cat_momentos_formativos')
    .select('id, momento, texto, duracion_aprox, recursos_ids')
    .in('id', lista)
  if (error) throw error
  return data ?? []
}

export async function fetchCriteriosPorIds(ids) {
  const lista = (ids ?? []).filter(Boolean)
  if (lista.length === 0) return []
  const { data, error } = await supabase
    .from('cat_criterios_evaluacion')
    .select('id, dimension, texto, tipo_contenido')
    .in('id', lista)
  if (error) throw error
  return data ?? []
}

/**
 * Todos los recursos del catálogo para un área (incluye los de nivel NULL =
 * válidos para todos los niveles). Para que el docente los asigne a cada momento
 * al crear una secuencia. Solo lectura — no crea recursos (eso es del admin).
 */
export async function fetchRecursosDeArea({ nivel, area }) {
  await authReady
  let q = supabase
    .from('cat_recursos_didacticos')
    .select('id, titulo, autor, anio, tipo, url')
    .eq('area', area)
    .order('titulo', { ascending: true })
  if (nivel) q = q.or(`nivel.eq.${nivel},nivel.is.null`)
  const { data, error } = await q
  if (error) throw error
  return data ?? []
}

export async function fetchRecursosPorIds(ids) {
  const lista = (ids ?? []).filter(Boolean)
  if (lista.length === 0) return []
  const { data, error } = await supabase
    .from('cat_recursos_didacticos')
    .select('id, titulo, descripcion, autor, anio, url, tipo')
    .in('id', lista)
  if (error) throw error
  return data ?? []
}

/**
 * Banco de adaptaciones curriculares precargadas (genérico por tipo de NEE).
 * Sin filtros trae todo el banco (~36 filas); con tipo_nee/ambito filtra.
 * El banco es pequeño, así que la práctica recomendada es traerlo una vez al
 * abrir la sección y filtrar en cliente por tipo de NEE y categoría.
 */
export async function fetchAdaptaciones({ tipo_nee, ambito } = {}) {
  await authReady
  const consulta = (columnas) => {
    let q = supabase.from('cat_adaptaciones').select(columnas).order('orden', { ascending: true })
    if (tipo_nee) q = q.eq('tipo_nee', tipo_nee)
    if (ambito) q = q.eq('ambito', ambito)
    return q
  }
  const BASE =
    'id, tipo_nee, subtipo, ambito, categoria, nivel, area, etiqueta, adaptacion, criterio, orden'
  // `barrera` e `indicador` son lo que convierte una lista genérica en una
  // adaptación evaluable (guía 2026, §5 y §7). Si la migración todavía no está
  // aplicada, el banco sigue sirviendo sin ellas.
  let { data, error } = await consulta(`${BASE}, barrera, indicador`)
  if (error) ({ data, error } = await consulta(BASE))
  if (error) throw error
  return data ?? []
}

/**
 * Trae, en UNA sola consulta, las secuencias de varios contenidos a la vez.
 * Devuelve un Map<contenidoId, secuencias[]> con cada grupo ordenado por
 * uso_count desc (evita el N+1 de una consulta por tema en el autocompletado).
 */
export async function fetchSecuenciasPorContenidos(contenidoIds) {
  // Sólo ids REALES del catálogo. Los temas que se abren de un módulo de BTH o
  // CEA llevan un id compuesto («4321#2») que no existe en la tabla: mandarlo
  // hacía fallar la consulta entera —Postgres no puede comparar ese texto con
  // la columna— y el PDC salía sin ninguna semana.
  const ids = [
    ...new Set((contenidoIds ?? []).filter((id) => id != null && !String(id).includes('#'))),
  ]
  if (ids.length === 0) return new Map()
  await authReady
  const { data, error } = await supabase
    .from('cat_secuencias_didacticas')
    .select(
      `
      id, contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
      materiales_nivel, costo_aprox, requiere_salir_aula, fuera_aula_descripcion,
      estacion_mes_sugerido, origen, estado_comunidad,
      estrellas_promedio, total_votos, total_reportes, uso_count,
      practica_id, teoria_id, produccion_id, valoracion_id,
      recursos_sugeridos, criterios_sugeridos, created_by, notas
    `,
    )
    .in('contenido_id', ids)
    .order('uso_count', { ascending: false })
  if (error) throw error
  const mapa = new Map(ids.map((id) => [id, []]))
  for (const s of data ?? []) {
    if (mapa.has(s.contenido_id)) mapa.get(s.contenido_id).push(s)
  }
  return mapa
}

/**
 * Ensambla una lista de secuencias con sus momentos, criterios y recursos
 * resueltos, usando SOLO 3 consultas en total (momentos, criterios y recursos)
 * sin importar cuántas secuencias sean — en vez de 3 por cada una. Cada
 * resultado tiene la misma forma que devuelve `fetchSecuenciaCompleta`.
 */
export async function fetchSecuenciasCompletas(secuencias) {
  const lista = (secuencias ?? []).filter(Boolean)
  if (lista.length === 0) return []

  const momentosIds = lista.flatMap((s) => [
    s.practica_id,
    s.teoria_id,
    s.produccion_id,
    s.valoracion_id,
  ])
  const criteriosIds = lista.flatMap((s) => s.criterios_sugeridos ?? [])

  // Momentos y criterios de TODAS las secuencias en una consulta cada uno.
  const [momentosRaw, criteriosRaw] = await Promise.all([
    fetchMomentosPorIds(momentosIds),
    fetchCriteriosPorIds(criteriosIds),
  ])
  const mapaMomento = new Map(momentosRaw.map((m) => [m.id, m]))
  const mapaCriterio = new Map(criteriosRaw.map((c) => [c.id, c]))

  // Todos los recursos referenciados (sugeridos de cada secuencia + los de cada
  // momento) en una única consulta.
  const idsRecursos = [
    ...lista.flatMap((s) => s.recursos_sugeridos ?? []),
    ...momentosRaw.flatMap((m) => m.recursos_ids ?? []),
  ]
  const recursos = await fetchRecursosPorIds([...new Set(idsRecursos)])
  const mapaRec = new Map(recursos.map((r) => [r.id, r]))
  const resolver = (ids) => (ids ?? []).map((id) => mapaRec.get(id)).filter(Boolean)

  const momentoDe = (id) => {
    const m = mapaMomento.get(id)
    return m ? { ...m, recursos: resolver(m.recursos_ids) } : undefined
  }

  return lista.map((secuencia) => ({
    ...secuencia,
    practica: momentoDe(secuencia.practica_id),
    teoria: momentoDe(secuencia.teoria_id),
    produccion: momentoDe(secuencia.produccion_id),
    valoracion: momentoDe(secuencia.valoracion_id),
    criterios: (secuencia.criterios_sugeridos ?? [])
      .map((id) => mapaCriterio.get(id))
      .filter(Boolean),
    recursos: resolver(secuencia.recursos_sugeridos),
  }))
}

/**
 * Trae una secuencia completa con sus momentos, criterios y recursos resueltos.
 * Útil cuando el docente elige UNA secuencia manualmente. Delega en la versión
 * en lote para no duplicar la lógica de ensamblado.
 */
export async function fetchSecuenciaCompleta(secuencia) {
  const [completa] = await fetchSecuenciasCompletas([secuencia])
  return completa
}

/** Filtra las mejores secuencias DISTINTAS ya traídas (oficial o comunidad
 * recomendada), hasta `cantidad`. No consulta: recibe las secuencias del grupo. */
function seleccionarMejores(todas, cantidad) {
  if (cantidad <= 0) return []
  const elegibles = (todas ?? []).filter(
    (s) =>
      s.origen === 'oficial' || (s.origen === 'comunidad' && s.estado_comunidad === 'recomendada'),
  )
  return primeroLaInicial(elegibles.length > 0 ? elegibles : (todas ?? [])).slice(0, cantidad)
}

/**
 * Materiales del área (conos, colchonetas, material concreto, etc.) desde el
 * banco `cat_recursos_didacticos`. Se excluyen los de tipo 'texto' (cartillas y
 * libros del Ministerio): la columna Recursos lista lo que se usa en los
 * momentos, no bibliografía. Como los momentos/secuencias no traen materiales
 * enganchados, el autocompletado los toma del banco por (nivel, área) y los
 * reparte entre las semanas.
 */
async function fetchMaterialesArea(nivel, area) {
  const { data, error } = await supabase
    .from('cat_recursos_didacticos')
    .select('titulo, autor, anio, url, tipo, descripcion')
    .eq('nivel', nivel)
    .eq('area', area)
    .neq('tipo', 'texto')
    .limit(24)
  if (error) {
    console.warn('No se pudieron cargar materiales del área:', error.message)
    return []
  }
  return data ?? []
}

/**
 * El id con el que buscar en el catálogo. Un tema abierto de un módulo de BTH o
 * CEA no existe como fila —su id compone el del módulo—, pero su módulo sí.
 */
const idCatalogo = (t) => t?.idModulo ?? t?.id

/** Hasta cuántos momentos genéricos por tipo se consideran «escritos en abstracto» (ver `momento`). */
const MAX_GENERICOS_ABSTRACTOS = 12

/**
 * Fallback para niveles cargados SIN `cat_secuencias_didacticas` (p. ej. Inicial,
 * que usa el formato "4 campos": momentos y criterios por campo, sin secuencias).
 * Trae los momentos y criterios del campo (nivel+area) y construye, para cada
 * tema, `counts[i]` secuencias SINTÉTICAS rotando los momentos disponibles, con
 * la misma forma que `fetchSecuenciaCompleta` (para que `areaAFormato` las lea).
 * Devuelve un array paralelo a `counts` (o null si no hay momentos).
 */
async function secuenciasSinteticasSinCatalogo(ctx, counts, temas = []) {
  const [momRes, critRes] = await Promise.all([
    supabase
      .from('cat_momentos_formativos')
      // `*` y no la lista de columnas: así funciona antes y después de que exista
      // `created_by` (migración 2026-10-20), sin importar el orden del despliegue.
      .select('*')
      .eq('nivel', ctx.nivel)
      .eq('area', ctx.area),
    supabase
      .from('cat_criterios_evaluacion')
      // `*` por lo mismo que los momentos: se lee `contenido_id` si existe.
      .select('*')
      .eq('nivel', ctx.nivel)
      .eq('area', ctx.area),
  ])
  // Sólo los del catálogo oficial (`created_by` nulo). Los que escribe un
  // maestro al guardar su secuencia viven en esta misma tabla; sin este filtro
  // aparecían, sueltos, en el PDC de otro maestro de la misma área.
  const momentos = (momRes.data ?? []).filter((m) => !m.created_by)
  // En Primaria y Secundaria el relleno es el neutro, que no necesita momentos
  // del área: un área sin ninguno dejaba esas semanas en blanco.
  if (momentos.length === 0 && !NIVELES_CON_HERMANO.includes(ctx.nivel)) return null
  const criteriosRaw = critRes.data ?? []

  // Los recursos que enganchan los propios momentos, en una sola consulta.
  const mapaRec = new Map(
    (await fetchRecursosPorIds([...new Set(momentos.flatMap((m) => m.recursos_ids ?? []))])).map(
      (r) => [r.id, r],
    ),
  )

  /**
   * El momento del CONTENIDO manda; el del área respalda.
   *
   * Los momentos del área están escritos para servir a toda la carrera, así que
   * hablan en abstracto («registramos las operaciones del contenido de la
   * semana»). Cuando un módulo tiene los suyos —atados por `contenido_id`—
   * nombran lo que se está viendo esa semana, y son los que deben salir.
   */
  const poolsDe = (contenidoId) => {
    const propios = contenidoId ? momentos.filter((m) => m.contenido_id === contenidoId) : []
    const genericos = momentos.filter((m) => !m.contenido_id)
    const del = (tipo) => {
      const mios = propios.filter((m) => m.momento === tipo)
      return mios.length > 0 ? mios : genericos.filter((m) => m.momento === tipo)
    }
    return {
      Práctica: del('Práctica'),
      Teoría: del('Teoría'),
      Producción: del('Producción'),
      Valoración: del('Valoración'),
    }
  }

  /**
   * Los criterios del CONTENIDO mandan, igual que sus momentos.
   *
   * Los del área no tienen grado y cada uno nombra un tema concreto: tomar los
   * primeros 2·3·3 ponía en el PDC de «Los animales de mi comunidad» el criterio
   * de «Mi nombre y mi familia». Un criterio atado a un contenido tampoco puede
   * entrar al reparto del área, o saldría en el PDC de otro tema.
   */
  const delArea = criteriosRaw.filter((c) => !c.contenido_id)
  const tomar = (dim, max) => delArea.filter((c) => c.dimension === dim).slice(0, max)
  const criteriosArea = [...tomar('SER', 2), ...tomar('SABER', 3), ...tomar('HACER', 3)]
  const soloTexto = (c) => ({ dimension: c.dimension, texto: c.texto })
  const tienePropiosCriterios = (contenidoId) =>
    Boolean(contenidoId) && criteriosRaw.some((c) => c.contenido_id === contenidoId)
  const criteriosDe = (contenidoId) => {
    const propios = contenidoId ? criteriosRaw.filter((c) => c.contenido_id === contenidoId) : []
    return (propios.length > 0 ? propios : criteriosArea).map(soloTexto)
  }
  /**
   * Un módulo de BTH dura varias semanas y cada semana es uno de sus temas
   * (`contenidosModulares.js`). Sus momentos propios se escriben UNA vez por
   * módulo con «{tema}» donde va el de la semana: así cada semana nombra lo que
   * se ve en ella en vez de repetir el mismo texto cuatro veces.
   */
  const conTema = (m, tema) => m && { ...m, texto: ponerTema(m.texto, tema) }
  const conRecursos = (m) =>
    m && {
      texto: m.texto,
      recursos: (m.recursos_ids ?? []).map((id) => mapaRec.get(id)).filter(Boolean),
    }

  // Los genéricos del área, indexados una vez por tipo de momento, para elegir
  // por parecido con el tema (ver momentosPorTema.js). Antes se tomaban por
  // turno y una semana de voleibol recibía la práctica de ajedrez.
  const TIPOS = ['Práctica', 'Teoría', 'Producción', 'Valoración']
  const genericosPor = Object.fromEntries(
    TIPOS.map((tipo) => [
      tipo,
      indexar(momentos.filter((m) => !m.contenido_id && m.momento === tipo)),
    ]),
  )
  const usados = new Set()
  const momento = (pools, tipo, i, tema, propio) => {
    // Los momentos propios del tema ya hablan de él: se usan como siempre.
    if (propio) {
      const arr = pools[tipo]
      if (arr.length) return conTema(conRecursos(arr[i % arr.length]), tema)
    }
    // En Primaria y Secundaria los «genéricos» son momentos de OTROS temas, de
    // cualquier grado: elegidos uno por uno salía una semana con la práctica de
    // un tema y la teoría de otro. Ahí, si no hubo hermano, el neutro.
    if (NIVELES_CON_HERMANO.includes(ctx.nivel))
      return conRecursos(momentoNeutro(tipo, tema, { ...ctx, variante: i }))
    const elegido = elegirMomento(genericosPor[tipo], tema, usados)
    if (elegido) return conRecursos(elegido)
    // Nada se parece. Un área con POCOS genéricos (una carrera de BTH o CEA) los
    // escribió en abstracto para servir a todos sus módulos: por turno, como
    // siempre. Una con MUCHOS (Educación Física: 215 por momento) los tiene de
    // temas concretos, y uno por turno sería de otro tema: ahí, el neutro.
    const genericos = genericosPor[tipo].items
    if (genericos.length && genericos.length <= MAX_GENERICOS_ABSTRACTOS) {
      return conRecursos(genericos[i % genericos.length].m)
    }
    return conRecursos(momentoNeutro(tipo, tema, { ...ctx, variante: i }))
  }

  let idx = 0
  return counts.map((cnt, t) => {
    const idTema = idCatalogo(temas[t] ?? {})
    const pools = poolsDe(idTema)
    const tema = temas[t] ?? {}
    const tienePropios = (tipo) =>
      idTema != null && pools[tipo].some((m) => m.contenido_id === idTema)
    const secs = []
    for (let w = 0; w < (cnt ?? 0); w++) {
      secs.push({
        id: `sintetica-${ctx.area}-${idx}`,
        titulo: 'Actividades sugeridas',
        origen: 'oficial',
        practica: momento(pools, 'Práctica', idx, tema, tienePropios('Práctica')),
        teoria: momento(pools, 'Teoría', idx, tema, tienePropios('Teoría')),
        produccion: momento(pools, 'Producción', idx, tema, tienePropios('Producción')),
        valoracion: momento(pools, 'Valoración', idx, tema, tienePropios('Valoración')),
        // Los criterios propios del contenido (Inicial los trae) mandan. Sin
        // propios, en Primaria y Secundaria los del área son de OTROS temas y de
        // cualquier grado (la tabla no tiene grado): ahí, los que nombran el tema
        // de la semana (momentosPorTema.js). En los demás niveles, los del área.
        criterios: tienePropiosCriterios(idTema)
          ? criteriosDe(idTema)
          : NIVELES_CON_HERMANO.includes(ctx.nivel)
            ? criteriosNeutros(tema, { area: ctx.area, variante: idx })
            : criteriosDe(idTema),
        recursos: [],
        duracion_periodos: null,
      })
      idx++
    }
    return secs
  })
}

/**
 * Niveles cuyos momentos del área son todos de alguna secuencia (Primaria 5.040
 * de 5.044, Secundaria 10.800 de 10.800): ahí no hay momentos «genéricos», sólo
 * los de otros temas. En BTH, CEA e Inicial sí son genéricos de verdad.
 */
const NIVELES_CON_HERMANO = ['Primaria', 'Secundaria']

/**
 * Los temas del mismo grado que pueden ser hermanos. SIN la secuencia embebida:
 * cuál la tiene lo dice la misma consulta de secuencias de los temas elegidos,
 * que así sigue siendo UNA (el E2E vigila que el autocompletado no crezca en
 * consultas a cat_secuencias_didacticas).
 */
async function fetchCandidatosHermano({ nivel, area, grado }) {
  const { data, error } = await supabase
    .from('cat_contenidos')
    .select('id, titulo, descripcion, trimestre')
    .eq('nivel', nivel)
    .eq('area', area)
    .eq('grado', grado)
  if (error) {
    console.warn('No se pudieron cargar los temas hermanos:', error.message)
    return []
  }
  return data ?? []
}

/**
 * Las secuencias del tema hermano de cada tema que se quedó corto (`cortos[i]`
 * semanas sin secuencia). No consulta: trabaja con las ya traídas. Muta `usadas`.
 */
function secuenciasDeHermanos(lista, candidatos, secs, cortos, usadas) {
  const conSecuencia = candidatos.filter((c) => (secs.get(c.id) ?? []).length > 0)
  // Un hermano que el maestro ya eligió como tema daría la misma semana dos veces.
  const tomados = new Set(lista.map(idCatalogo))
  return lista.map((t, i) => {
    if (cortos[i] <= 0) return []
    const hermano = elegirHermano(t, conSecuencia, { usados: tomados })
    if (!hermano) return []
    tomados.add(hermano.id)
    const libres = secs.get(hermano.id).filter((s) => !usadas.has(s.id))
    const sel = seleccionarMejores(libres, cortos[i])
    sel.forEach((s) => usadas.add(s.id))
    return sel
  })
}

/**
 * Auto-completa un área a partir de los TEMAS elegidos por el docente (1–3
 * contenidos del catálogo). Reparte las semanas proporcional a los períodos
 * sugeridos y llena cada una con las mejores secuencias distintas del tema.
 *
 * @param contexto { nivel, area, grado, trimestre }
 * @param temas    [{ id, titulo, descripcion, periodos_sugeridos }]
 * @returns { area, objetivo, objetivoHolistico, semanas } o null si no hay temas
 */
export async function autoCompletarPorTemas({ nivel, area, grado, trimestre }, temas) {
  const lista = (temas ?? []).filter((t) => t?.id)
  if (lista.length === 0) return null
  const ctx = { nivel, area, grado, trimestre }

  const [objetivos, holistico] = await Promise.all([
    fetchObjetivosAprendizaje(ctx),
    fetchObjetivoHolistico(ctx),
  ])

  // Cuántas semanas recibe cada tema (para no traer secuencias de más).
  const counts = repartirSemanas(lista, 4)

  // Una sola consulta trae las secuencias de TODOS los temas (antes: una por
  // tema). Se elige por tema las mejores `counts[i]` y luego se resuelven los
  // momentos/criterios/recursos de todas juntas en lote (antes: 4 consultas por
  // secuencia). Total del autocompletado: pocas consultas, no proporcional a los
  // temas × semanas.
  // Un tema abierto de un módulo no existe en el catálogo, pero su módulo sí:
  // de ahí salen sus secuencias.
  //
  // Los temas sin secuencia propia (los enunciados oficiales del 18-08) toman la
  // secuencia ENTERA de su tema hermano del mismo grado (temaHermano.js). Los
  // candidatos se piden antes para que sus secuencias vengan en la MISMA consulta.
  const buscaHermanos =
    NIVELES_CON_HERMANO.includes(nivel) && lista.some((t) => t.tiene_secuencia !== true)
  const candidatos = buscaHermanos ? await fetchCandidatosHermano(ctx) : []
  const secsPorTema = await fetchSecuenciasPorContenidos([
    ...lista.map(idCatalogo),
    ...candidatos.map((c) => c.id),
  ])

  // El reparto pide semanas ANTES de saber cuántas secuencias hay, y casi todo
  // el catálogo tiene UNA por contenido (Secundaria: 2.700 de 2.700). Pedirle
  // dos a un tema que tiene una dejaba esa semana en blanco, así que el PDC
  // sólo salía completo eligiendo exactamente 4 temas. Aquí se recorta cada
  // cupo a lo que el tema puede dar y el sobrante se ofrece a los que aún
  // tienen secuencias sin usar.
  const disponibles = lista.map((t) => (secsPorTema.get(idCatalogo(t)) ?? []).length)
  const cupos = counts.map((c, i) => Math.min(c, disponibles[i]))
  let sobra = counts.reduce((a, b) => a + b, 0) - cupos.reduce((a, b) => a + b, 0)
  for (let i = 0; sobra > 0 && i < cupos.length; i++) {
    const puede = disponibles[i] - cupos[i]
    const da = Math.min(puede, sobra)
    cupos[i] += da
    sobra -= da
  }

  // `usadas` evita que dos temas salidos del MISMO módulo se lleven la misma
  // secuencia y el PDC repita la semana; al que se queda sin, le entra el
  // relleno sintético de más abajo.
  const usadas = new Set()
  const seleccionPorTema = lista.map((t, i) => {
    const libres = (secsPorTema.get(idCatalogo(t)) ?? []).filter((s) => !usadas.has(s.id))
    const elegidas = seleccionarMejores(libres, cupos[i])
    elegidas.forEach((s) => usadas.add(s.id ?? s))
    return elegidas
  })
  if (buscaHermanos) {
    const cortos = counts.map((c, i) => c - seleccionPorTema[i].length)
    secuenciasDeHermanos(lista, candidatos, secsPorTema, cortos, usadas).forEach((sel, i) =>
      seleccionPorTema[i].push(...sel),
    )
  }
  // Todas —propias y de hermanos— se resuelven juntas: una consulta de momentos.
  const completas = await fetchSecuenciasCompletas(seleccionPorTema.flat())

  // Reparte las secuencias completas de vuelta a cada tema, en el mismo orden.
  let cursor = 0
  const planTemas = lista.map((t, i) => {
    const n = seleccionPorTema[i].length
    const secuencias = completas.slice(cursor, cursor + n)
    cursor += n
    return {
      contenido: { id: t.id, titulo: t.titulo, descripcion: t.descripcion },
      secuencias,
      periodos: t.periodos_sugeridos ?? null,
    }
  })

  // Relleno con secuencias sintéticas de los momentos/criterios del área.
  //
  // Antes esto sólo entraba si NINGÚN tema traía secuencias (niveles sin
  // `cat_secuencias_didacticas`, como Inicial). Pero el caso frecuente es el
  // PARCIAL: casi todo el catálogo tiene UNA secuencia por contenido
  // (Secundaria: 2.700 de 2.700), así que con dos temas se llenaban dos
  // semanas y las otras dos salían en blanco. El PDC sólo salía entero
  // eligiendo exactamente cuatro temas, cosa que nadie podía adivinar.
  //
  // Ahora se rellena lo que falte para llegar a las 4 semanas, repartido entre
  // los temas que se quedaron cortos respecto a su cupo original.
  //
  // Salvo en las áreas de dos semanas por secuencia (Artes, Música, Técnica y
  // Valores de Primaria): ahí un tema con su inicial y su continuación llena las
  // cuatro semanas, y `construirSemanas` las desarrolla en espiral. Rellenar con
  // neutros les quitaba la mitad del PDC.
  const dosSemanas = esDeDosSemanas(area, nivel)
  const faltan = counts.map((c, i) =>
    dosSemanas && planTemas[i].secuencias.length > 0
      ? 0
      : Math.max(0, c - planTemas[i].secuencias.length),
  )
  if (faltan.some((f) => f > 0)) {
    const sinteticas = await secuenciasSinteticasSinCatalogo(ctx, faltan, lista)
    if (sinteticas) {
      planTemas.forEach((p, i) => {
        p.secuencias = [...p.secuencias, ...(sinteticas[i] ?? [])]
      })
    }
  }

  // Materiales concretos del área (los momentos/secuencias no los traen
  // enganchados). Los tomamos del banco por (nivel, área) y los repartimos entre
  // las secuencias para que el apartado de recursos muestre lo que el docente usa.
  const materiales = await fetchMaterialesArea(nivel, area)
  if (materiales.length > 0) {
    const secs = planTemas.flatMap((p) => p.secuencias)
    if (secs.length > 0) {
      // Tope de 4 por semana: la columna Recursos debe listar lo necesario para
      // esa semana, no vaciar el banco del área. Sin tope, Matemática de
      // Primaria (41 materiales) metía ONCE en una sola casilla.
      //
      // Se reparte con el RESTO en las primeras semanas, no en trozos iguales:
      // con seis materiales y cuatro semanas, los trozos de dos dejaban la
      // cuarta vacía y el respaldo le devolvía los de la primera, así que el PDC
      // de Contaduría repetía «facturas, recibos y notas» en la 1 y en la 4.
      const base = Math.floor(materiales.length / secs.length)
      const resto = materiales.length % secs.length
      let cursor = 0
      secs.forEach((s, i) => {
        const cuantos = Math.min(4, base + (i < resto ? 1 : 0))
        let asignados = materiales.slice(cursor, cursor + cuantos)
        cursor += cuantos
        // Con menos materiales que semanas alguna quedaría en blanco: ahí sí se
        // repite, pero desplazando para no dar siempre el mismo.
        if (asignados.length === 0) asignados = [materiales[i % materiales.length]]
        s.recursos = [...(s.recursos ?? []), ...asignados]
      })
    }
  }

  return {
    area,
    objetivo: objetivos[0] ?? null,
    objetivoHolistico: holistico?.texto ?? null,
    semanas: construirSemanas(planTemas, 4),
  }
}

/** Incrementa el contador uso_count cuando el docente confirma una secuencia. */
export async function registrarUsoSecuencia(secuenciaId) {
  const { error } = await supabase.rpc('incrementar_uso_secuencia', {
    secuencia_id: secuenciaId,
  })
  if (error) console.error('No se pudo registrar uso:', error)
}

/**
 * Auto-completa un área del PDC con sugerencias del catálogo:
 *   - Toma el objetivo de aprendizaje variante 1 (o el primero disponible).
 *   - Para cada contenido del trimestre, lo ubica en su semana sugerida (1..4).
 *   - En cada semana, elige la secuencia mejor valorada (uso_count) que tenga
 *     origen 'oficial' o 'comunidad' con estado 'recomendada'.
 *
 * Devuelve { area, objetivo, semanas: [{contenido, secuencia, periodos}] }
 * o null si el catálogo no tiene contenido para ese contexto.
 */
export async function autoCompletarArea({ nivel, area, grado, trimestre }) {
  const ctx = { nivel, area, grado, trimestre }
  const [objetivos, contenidos, holistico] = await Promise.all([
    fetchObjetivosAprendizaje(ctx),
    fetchContenidos(ctx),
    fetchObjetivoHolistico(ctx),
  ])
  if (contenidos.length === 0) return null

  const semanas = [
    { contenido: null, secuencia: null, periodos: null },
    { contenido: null, secuencia: null, periodos: null },
    { contenido: null, secuencia: null, periodos: null },
    { contenido: null, secuencia: null, periodos: null },
  ]

  for (const c of contenidos) {
    const slot = Math.min(Math.max((c.semana_sugerida ?? 1) - 1, 0), 3)
    if (semanas[slot].contenido) continue
    const secuencias = await fetchSecuenciasPorContenido(c.id)
    const elegible =
      secuencias.find(
        (s) =>
          s.origen === 'oficial' ||
          (s.origen === 'comunidad' && s.estado_comunidad === 'recomendada'),
      ) ?? secuencias[0]
    if (!elegible) {
      semanas[slot] = {
        contenido: { id: c.id, titulo: c.titulo, descripcion: c.descripcion },
        secuencia: null,
        periodos: c.periodos_sugeridos ?? null,
      }
      continue
    }
    const completa = await fetchSecuenciaCompleta(elegible)
    semanas[slot] = {
      contenido: { id: c.id, titulo: c.titulo, descripcion: c.descripcion },
      secuencia: completa,
      periodos: completa.duracion_periodos ?? c.periodos_sugeridos ?? null,
    }
  }

  return {
    area,
    objetivo: objetivos[0] ?? null,
    objetivoHolistico: holistico?.texto ?? null,
    semanas,
  }
}

/**
 * Pone el tema de la semana donde el momento dice «{tema}». Sin tema (un PDC
 * viejo, un test) queda «el tema de la semana», que se lee bien en la frase.
 */
export function ponerTema(texto, tema) {
  const t = String(texto ?? '')
  if (!t.includes('{tema}')) return t
  const titulo = String(tema?.titulo ?? '').split('\n')[0].trim()
  return t.replaceAll('{tema}', titulo ? `«${titulo}»` : 'el tema de la semana')
}
