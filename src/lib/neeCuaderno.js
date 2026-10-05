import { paralelosDe } from './cuadernoPDC.js'
import { elegirNecesidad } from './adaptacionesBanco.js'
import { nombreNecesidad as necesidadEnDocumento } from './adaptacionesTemas.js'

/**
 * Los estudiantes con necesidades educativas, en el cuaderno.
 *
 * POR QUÉ. El usuario pidió (25-09-2026) una lista de sus estudiantes por
 * curso con las condiciones con las que debe trabajar adaptaciones
 * curriculares. Hasta ahora eso vivía sólo dentro de cada PDC, escrito a mano
 * y sin nombre: el maestro volvía a acordarse, PDC tras PDC, de quién tenía
 * baja visión en 5° A. Aquí se anota una vez, junto a la lista, y el PDC del
 * mismo curso lo trae con las adaptaciones sugeridas del banco.
 *
 * QUÉ SE GUARDA, Y QUÉ NO. La necesidad por categoría (las de la RM 0001/2026)
 * y los apoyos que le sirven, nunca un diagnóstico clínico: el maestro no lo
 * necesita para adaptar y es un dato de salud de un menor. El nombre se queda
 * en el cuaderno del maestro; al PDC —que se entrega— pasa sólo la necesidad.
 *
 * nee = { [cursoId]: { [claveEstudiante]: { tipo, subtipo, tipoOtro, apoyo, alcance } } }
 *
 * `alcance` separa dos cosas que la tabla del PDC confundía (30-09-2026):
 *   · 'acceso': aprende lo mismo que el curso y sólo cambia el cómo (ubicación,
 *     letra grande, más tiempo). Va a la adaptación GENERAL del curso.
 *   · 'significativa': cambia qué aprende o cómo se le evalúa. Va a la tabla de
 *     adaptaciones curriculares SIGNIFICATIVAS, que se llama así en el formato.
 * Sin elegir cuenta como significativa: así se trataba antes y un PDC hecho con
 * esa lista no cambia al volver a traerla.
 */

export const ALCANCES = [
  {
    valor: 'acceso',
    etiqueta: 'Sólo apoyos de acceso',
    ayuda: 'Aprende lo mismo que el curso; cambia el cómo (ubicación, material, tiempo).',
  },
  {
    valor: 'significativa',
    etiqueta: 'Adaptación significativa',
    ayuda: 'Se ajusta qué aprende o cómo se le evalúa.',
  },
]

export const esDeAcceso = (n) => n?.alcance === 'acceso'

/** Anotar (o corregir) la necesidad de un estudiante. */
export function ponerNee(nee, { cursoId, clave, datos }) {
  if (!cursoId || !clave) return nee ?? {}
  const actual = nee?.[cursoId]?.[clave] ?? {}
  return {
    ...nee,
    [cursoId]: { ...(nee?.[cursoId] ?? {}), [clave]: { ...actual, ...datos } },
  }
}

/** Quitarle la marca a un estudiante. */
export function quitarNee(nee, { cursoId, clave }) {
  if (!nee?.[cursoId]?.[clave]) return nee ?? {}
  const { [clave]: _fuera, ...resto } = nee[cursoId]
  return { ...nee, [cursoId]: resto }
}

/** Cómo se nombra la necesidad: «Discapacidad · visual», o lo que escribió en «Otro». */
export function nombreNecesidad(n) {
  if (!n) return ''
  const tipo =
    n.tipo === 'Otro' ? String(n.tipoOtro ?? '').trim() || 'Otra necesidad' : n.tipo || ''
  return [tipo, String(n.subtipo ?? '').trim()].filter(Boolean).join(' · ')
}

/**
 * Los estudiantes marcados, curso por curso y en el orden de la lista.
 * @param claveDe (estudiante, curso) → clave del cuaderno
 */
export function listaConNee({ grupos = [], nee = {}, claveDe }) {
  return grupos
    .map((curso) => ({
      curso,
      estudiantes: (curso.students ?? [])
        .map((s, i) => ({
          numero: i + 1,
          nombre: s.name,
          clave: claveDe(s, curso),
          ...(nee?.[curso.id]?.[claveDe(s, curso)] ?? {}),
        }))
        .filter((e) => e.tipo),
    }))
    .filter((x) => x.estudiantes.length)
}

const soloNumero = (g) => String(g ?? '').match(/\d+/)?.[0] ?? ''
const limpio = (v) =>
  String(v ?? '')
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .trim()
    .toUpperCase()

/**
 * Los cursos del cuaderno que corresponden a un PDC: mismo nivel y grado y, si
 * el PDC dice paralelo, el mismo paralelo. Un PDC de 5° sin paralelo trae
 * todos los 5°: suele hacerse uno para todos.
 */
export function cursosDelPdc(grupos = [], { nivel, grado, paralelo } = {}) {
  const g = soloNumero(grado)
  if (!g) return []
  // Uno o varios paralelos: «A», o «A, B y C» si el PDC es para todos ellos.
  const lista = paralelosDe(`1° ${paralelo ?? ''}`)
  const p = limpio(paralelo)
  return grupos.filter(
    (c) =>
      soloNumero(c.grade) === g &&
      (!nivel || !c.level || limpio(c.level).startsWith(limpio(nivel).slice(0, 4))) &&
      (!p || (lista.length ? lista.includes(limpio(c.parallel)) : limpio(c.parallel) === p)),
  )
}

/**
 * Las necesidades que el PDC debería atender: una por estudiante marcado en
 * esos cursos, SIN el nombre (el PDC se entrega a la dirección).
 *
 * También los que tienen permiso largo (viaje, salud) en las fechas del PDC
 * (pedido del usuario, 01-10-2026): su trabajo a distancia es una adaptación
 * de «Situación temporal» —la Guía de adaptaciones 2026 la trae: continuidad a
 * distancia, plazos y reincorporación— y antes no quedaba escrita en ningún
 * PDC. Van con `ausencia: true`; de la ausencia sólo pasa si es de carga
 * reducida, nunca el motivo ni las fechas.
 *
 * @param cursos  los de `cursosDeTodasLasUnidades`: [{ curso, nee, ausencias, unidad }]
 * @param ventana { desde, hasta } ISO: las fechas del PDC. Sin ella no entra
 *                ninguna ausencia (no se sabe si cae en este PDC).
 */
export function necesidadesParaPdc({ cursos = [], claveDe, pdc, ventana }) {
  const delPdc = new Set(
    cursosDelPdc(
      cursos.map((x) => x.curso),
      pdc,
    ),
  )
  return cursos
    .filter((x) => delPdc.has(x.curso))
    .flatMap(({ curso, nee, unidad }) =>
      (curso.students ?? [])
        .map((s) => nee?.[claveDe(s, curso)])
        .filter((n) => n?.tipo)
        .map((n) => ({
          curso: unidad ? `${curso.label} · ${unidad}` : curso.label,
          tipo: n.tipo,
          subtipo: n.subtipo ?? '',
          tipoOtro: n.tipoOtro ?? '',
          apoyo: n.apoyo ?? '',
          alcance: esDeAcceso(n) ? 'acceso' : 'significativa',
        })),
    )
    .concat(
      ventana?.desde && ventana?.hasta
        ? cursos
            .filter((x) => delPdc.has(x.curso))
            .flatMap(({ curso, ausencias, unidad }) =>
              (curso.students ?? [])
                .map((s) => ausencias?.[claveDe(s, curso)])
                .filter(
                  (a) =>
                    a?.desde && a.desde <= ventana.hasta && (a.hasta || a.desde) >= ventana.desde,
                )
                .map((a) => ({
                  curso: unidad ? `${curso.label} · ${unidad}` : curso.label,
                  tipo: 'Situación temporal',
                  subtipo: '',
                  tipoOtro: '',
                  apoyo: '',
                  alcance: 'significativa',
                  ausencia: true,
                  reducida: Boolean(a.reducida) || a.motivo === 'salud',
                })),
            )
        : [],
    )
}

/**
 * Todos los cursos de todas las unidades del cuaderno, cada uno con SU lista de
 * necesidades: dos unidades pueden tener un «5° A» con el mismo id.
 */
export function cursosDeTodasLasUnidades(estado) {
  const salida = []
  const sumar = (e, unidad) => {
    for (const curso of e?.data?.groups ?? [])
      salida.push({
        curso,
        nee: e?.nee?.[curso.id] ?? {},
        ausencias: e?.ausencias?.[curso.id] ?? {},
        unidad,
      })
  }
  const hayOtras = Object.keys(estado?.unidades?.otras ?? {}).length > 0
  sumar(estado, hayOtras ? String(estado?.config?.institucion ?? '').trim() : '')
  for (const u of Object.values(estado?.unidades?.otras ?? {})) sumar(u?.estado, u?.nombre ?? '')
  return salida
}

/**
 * Lo que el PDC arma con lo del cuaderno, pensado para un curso con VARIOS
 * estudiantes con necesidades (pedido del usuario, 30-09-2026):
 *
 *   · los de sólo acceso se juntan en la adaptación GENERAL del curso, una
 *     línea por necesidad con sus apoyos, sin nombres;
 *   · los significativos van en UNA fila por necesidad («3 estudiantes»), no
 *     una por estudiante: tres TDAH eran tres filas casi iguales. Cada fila
 *     toma la necesidad como si el maestro la hubiera tocado (mismas barreras
 *     del banco), los apoyos de todos al frente y todos los temas del plan.
 *
 * Lo particular de cada uno se queda en el cuaderno, con su nombre y su
 * seguimiento; el 🧩 de la clase encuentra la fila por la necesidad.
 *
 * @returns { significativas: [...filas], general: 'texto para sumar' }
 */
// El orden de los grupos en la RM 0001/2026 (arts. 34 a 38) y luego lo
// temporal: la tabla sale en ese orden y no en el que se anotó cada estudiante.
const ORDEN_NEE = [
  'Discapacidad',
  'Dificultad de aprendizaje',
  'TEA',
  'TDAH',
  'Talento extraordinario',
  'Vulnerabilidad',
  'Situación temporal',
  'Otro',
]
const ordenDe = (tipo) => {
  const i = ORDEN_NEE.findIndex((t) => limpio(t) === limpio(tipo))
  return i < 0 ? ORDEN_NEE.length : i
}

/**
 * La fila de los que trabajan a distancia: lo que de verdad se hace con ellos
 * en el cuaderno (tareas semanales, fotos, licencia), dicho como adaptación.
 */
function filaDeAusentes(ausentes, { banco, temas, vacio, areas }) {
  const e = elegirNecesidad(vacio(), banco, { tipo: 'Situación temporal', subtipo: '', areas })
  const reducida = ausentes.some((a) => a.reducida)
  return {
    ...e,
    tipo: 'Situación temporal',
    subtipo: 'Ausencia prolongada, trabajo a distancia',
    barrera: 'No asiste a clases por un tiempo: la ausencia física corta el contacto con la clase.',
    adaptacion: [
      'Continuidad a distancia: cada semana se envía a la familia la tarea del tema (Aprendo, Practico y Reflexiono) y la devuelve en fotos hasta el domingo.',
      'Sus días de ausencia quedan con licencia: no descuentan en la asistencia del Ser.',
      reducida
        ? 'Para quien está en reposo: carga reducida a lo esencial y sin esfuerzo físico.'
        : '',
      'Al volver, plan de reincorporación sin acumular tareas atrasadas.',
    ]
      .filter(Boolean)
      .join('\n'),
    criterio:
      'Se evalúa con las entregas semanales, por dimensión (Ser, Saber y Hacer): completa, incompleta o no entregó, con los mismos criterios del PDC.',
    indicador: 'Entrega al menos una tarea por semana durante la ausencia.',
    responsable: 'Maestro(a) de área, con la familia',
    momento: '',
    contenido: temas || e.contenido,
    cantidad: ausentes.length,
    origen: 'cuaderno',
  }
}

export function adaptacionesDelCuaderno(
  necesidades = [],
  { banco = [], temas = '', vacio, areas = [] },
) {
  const ausentes = necesidades.filter((n) => n.ausencia)
  necesidades = necesidades.filter((n) => !n.ausencia)
  const grupos = new Map()
  for (const n of necesidades) {
    const k = [
      esDeAcceso(n) ? 'a' : 's',
      limpio(n.tipo),
      limpio(n.subtipo),
      limpio(n.tipoOtro),
    ].join('|')
    if (!grupos.has(k)) grupos.set(k, { n, cantidad: 0, apoyos: [] })
    const g = grupos.get(k)
    g.cantidad++
    const apoyo = String(n.apoyo ?? '').trim()
    if (apoyo && !g.apoyos.some((x) => limpio(x) === limpio(apoyo))) g.apoyos.push(apoyo)
  }
  const todos = [...grupos.values()]

  const significativas = todos
    .filter((g) => !esDeAcceso(g.n))
    .map(({ n, cantidad, apoyos }) => {
      const e = elegirNecesidad(vacio(), banco, { tipo: n.tipo, subtipo: n.subtipo ?? '', areas })
      if (n.tipoOtro) e.tipoOtro = n.tipoOtro
      if (apoyos.length)
        e.adaptacion = [apoyos.join('; '), e.adaptacion]
          .filter((t) => String(t ?? '').trim())
          .join('\n')
      if (temas) e.contenido = temas
      return { ...e, cantidad, origen: 'cuaderno' }
    })
    .concat(ausentes.length ? [filaDeAusentes(ausentes, { banco, temas, vacio, areas })] : [])
    .sort((x, y) => ordenDe(x.tipo) - ordenDe(y.tipo))

  const general = todos
    .filter((g) => esDeAcceso(g.n))
    .sort((x, y) => ordenDe(x.n.tipo) - ordenDe(y.n.tipo))
    .map(({ n, cantidad, apoyos }) => {
      const quien = `${necesidadEnDocumento(n)} (${cantidad} ${cantidad === 1 ? 'estudiante' : 'estudiantes'})`
      return apoyos.length ? `${quien}: ${apoyos.join('; ')}.` : `${quien}: apoyos de acceso.`
    })
    .join('\n')

  return { significativas, general: general ? `Apoyos de acceso —\n${general}` : '' }
}

/**
 * La adaptación que el PDC de esa clase trae para la necesidad del estudiante.
 *
 * POR QUÉ. La adaptación se escribe en el PDC, que se entrega sin nombres, y
 * el maestro la necesita en la clase, frente a SU estudiante (pedido del
 * usuario, 30-09-2026). El puente es la necesidad: la del cuaderno contra las
 * del PDC que cubre esa fecha. Si el PDC no trae una para esa necesidad, queda
 * la adaptación general del curso, si la hay.
 *
 * @param plan  lo de `planDelTrimestre` del curso y el periodo de la fecha
 * @returns { adaptacion, criterio, momento, general } o null
 */
export function adaptacionDelDia({ plan, fecha, necesidad }) {
  if (!plan || !necesidad?.tipo) return null
  const tramo = (plan.avance ?? []).find((x) =>
    x.fechas ? x.fechas.includes(fecha) : fecha >= x.desde && fecha <= x.hasta,
  )
  return adaptacionDelPdc(tramo ? plan.porNumero?.[tramo.num] : null, necesidad)
}

/** Lo que un PDC trae para una necesidad (ver `adaptacionDelDia`). */
export function adaptacionDelPdc(pdc, necesidad) {
  const a = pdc?.adaptaciones
  if (!a || !necesidad?.tipo) return null
  const igual = (x, y) => limpio(x) === limpio(y)
  // Quien sólo necesita apoyos de acceso está en la adaptación general del
  // curso, no en la tabla: buscarle una fila le mostraría la de otro.
  const delTipo = esDeAcceso(necesidad)
    ? []
    : (a.significativas ?? []).filter((e) => e?.tipo && igual(e.tipo, necesidad.tipo))
  // Con subtipo en los dos lados, que coincida: la adaptación de baja visión no
  // le sirve a quien tiene discapacidad auditiva.
  const e =
    delTipo.find((x) => necesidad.subtipo && igual(x.subtipo, necesidad.subtipo)) ??
    delTipo.find((x) => !necesidad.subtipo || !x.subtipo)
  const general = String(a.general ?? '').trim()
  const texto = (v) => String(v ?? '').trim()
  if (!e && !general) return null
  return {
    adaptacion: texto(e?.adaptacion),
    criterio: texto(e?.criterio),
    momento: texto(e?.momento),
    general,
  }
}

/**
 * Cómo le fue con la adaptación en una clase: «bien», «medias» o «no», y una
 * línea opcional. Vive dentro de la necesidad del estudiante, así que viaja y
 * se mueve con ella (respaldo, cambio de lista) y NUNCA pasa al PDC:
 * `necesidadesParaPdc` copia sólo la necesidad y los apoyos.
 */
export const RESULTADOS = [
  { valor: 'bien', etiqueta: 'Funcionó', icono: '✓' },
  { valor: 'medias', etiqueta: 'A medias', icono: '~' },
  { valor: 'no', etiqueta: 'No funcionó', icono: '✗' },
]

export function ponerSeguimiento(nee, { cursoId, clave, fecha, resultado, nota }) {
  const n = nee?.[cursoId]?.[clave]
  if (!n?.tipo || !fecha) return nee ?? {}
  const previo = n.seguimiento?.[fecha] ?? {}
  const nuevo = {
    ...previo,
    ...(resultado !== undefined ? { resultado } : {}),
    ...(nota !== undefined ? { nota } : {}),
  }
  const { [fecha]: _fuera, ...resto } = n.seguimiento ?? {}
  const vacio = !nuevo.resultado && !String(nuevo.nota ?? '').trim()
  return ponerNee(nee, {
    cursoId,
    clave,
    datos: { seguimiento: vacio ? resto : { ...resto, [fecha]: nuevo } },
  })
}

/** Cuántas clases funcionó, a medias y no, y la última anotación. */
export function resumenSeguimiento(n) {
  const cuenta = { bien: 0, medias: 0, no: 0 }
  const fechas = Object.keys(n?.seguimiento ?? {}).sort()
  for (const f of fechas) {
    const r = n.seguimiento[f]?.resultado
    if (r in cuenta) cuenta[r]++
  }
  const ultima = fechas.length ? { fecha: fechas.at(-1), ...n.seguimiento[fechas.at(-1)] } : null
  return { ...cuenta, clases: fechas.length, ultima }
}

/**
 * La marca del registro para quien se evalúa con adaptación significativa.
 *
 * POR QUÉ. Su nota se pone con el criterio adaptado del PDC, no con el del
 * curso. Sin marca, quien revisa el registro ve un 70 igual que cualquier otro
 * y no sabe que responde a otro criterio. Los de sólo acceso no se marcan: se
 * evalúan con el mismo criterio que el curso.
 *
 * @returns (estudiante, curso) → ' *' o ''
 */
export const MARCA_ADAPTADA = ' *'
export const LEYENDA_ADAPTADA =
  '* Evaluado con adaptación curricular significativa: su nota responde al criterio adaptado de su PDC.'

export function marcaAdaptada(nee, claveDe) {
  return (s, curso) => {
    const n = nee?.[curso?.id]?.[claveDe(s, curso)]
    return n?.tipo && !esDeAcceso(n) ? MARCA_ADAPTADA : ''
  }
}

/**
 * Los paralelos que el maestro tiene de un grado en su cuaderno: [A, B, C].
 * Con dos o más, el PDC se propone para todos ellos (05-10-2026: «que de forma
 * automática sólo se elabore un PDC para todos los paralelos de un mismo
 * curso»; se puede pasar a uno por paralelo).
 */
export function paralelosDelGrado(estado, { nivel, grado } = {}) {
  if (!estado) return []
  const cursos = cursosDelPdc(
    cursosDeTodasLasUnidades(estado).map((x) => x.curso),
    { nivel, grado, paralelo: '' },
  )
  return [...new Set(cursos.map((c) => limpio(c.parallel)).filter((x) => /^[A-Z]$/.test(x)))].sort()
}

/**
 * ¿El PDC trae algo escrito para esta necesidad? Las significativas, una fila de
 * su tipo con la adaptación; las de acceso, la adaptación general del curso (o
 * una fila de su tipo). Es lo mismo que busca `adaptacionDelPdc`.
 */
export function pdcCubre(pdc, necesidad) {
  const a = pdc?.adaptaciones
  if (!necesidad?.tipo) return true
  if (!a) return false
  const igual = (x, y) => limpio(x) === limpio(y)
  const filas = (a.significativas ?? []).filter(
    (e) => e?.tipo && igual(e.tipo, necesidad.tipo) && String(e.adaptacion ?? '').trim(),
  )
  const fila =
    filas.find((x) => necesidad.subtipo && igual(x.subtipo, necesidad.subtipo)) ??
    filas.find((x) => !necesidad.subtipo || !x.subtipo)
  if (fila) return true
  return esDeAcceso(necesidad) && Boolean(String(a.general ?? '').trim())
}

/**
 * Con «un mismo PDC para los paralelos» (05-10-2026), lo que el PDC compartido
 * no cubre: el de 4° A se hizo pensando en los estudiantes de 4° A, y si 4° B
 * tiene a alguien con otra necesidad, ni la guía encuentra su adaptación ni el
 * PDC que se entrega a la dirección la menciona. Sin nombres: el aviso dice el
 * curso, la necesidad y cuántos.
 *
 * @returns [{ periodoId, num, pdc, faltan: [{ curso, necesidad, cuantos }] }]
 */
export function adaptacionesQueFaltan({ grupo, planes = {}, periodos = [], nee = {}, claveDe }) {
  const primero = grupo?.cursos?.[0]
  if (!primero) return []
  const salida = []
  for (const periodo of periodos) {
    for (const num of [1, 2, 3]) {
      const pdc = planes[primero.id]?.[periodo.id]?.elegidos?.[num]
      if (!pdc) continue
      const cuenta = new Map()
      for (const curso of grupo.cursos)
        for (const s of curso.students ?? []) {
          const n = nee?.[curso.id]?.[claveDe(s, curso)]
          if (!n?.tipo || pdcCubre(pdc, n)) continue
          const k = `${curso.label}|${nombreNecesidad(n)}`
          const x = cuenta.get(k) ?? {
            curso: curso.label,
            necesidad: nombreNecesidad(n),
            cuantos: 0,
          }
          x.cuantos += 1
          cuenta.set(k, x)
        }
      if (cuenta.size)
        salida.push({ periodoId: periodo.id, num, pdc, faltan: [...cuenta.values()] })
    }
  }
  return salida
}
