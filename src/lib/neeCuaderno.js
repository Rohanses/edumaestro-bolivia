import { elegirNecesidad } from './adaptacionesBanco.js'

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
 * nee = { [cursoId]: { [claveEstudiante]: { tipo, subtipo, tipoOtro, apoyo } } }
 */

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
  const p = limpio(paralelo)
  return grupos.filter(
    (c) =>
      soloNumero(c.grade) === g &&
      (!nivel || !c.level || limpio(c.level).startsWith(limpio(nivel).slice(0, 4))) &&
      (!p || limpio(c.parallel) === p),
  )
}

/**
 * Las necesidades que el PDC debería atender: una por estudiante marcado en
 * esos cursos, SIN el nombre (el PDC se entrega a la dirección).
 * @param cursos los de `cursosDeTodasLasUnidades`: [{ curso, nee, unidad }]
 */
export function necesidadesParaPdc({ cursos = [], claveDe, pdc }) {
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
        })),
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
      salida.push({ curso, nee: e?.nee?.[curso.id] ?? {}, unidad })
  }
  const hayOtras = Object.keys(estado?.unidades?.otras ?? {}).length > 0
  sumar(estado, hayOtras ? String(estado?.config?.institucion ?? '').trim() : '')
  for (const u of Object.values(estado?.unidades?.otras ?? {})) sumar(u?.estado, u?.nombre ?? '')
  return salida
}

/**
 * Las adaptaciones por estudiante que el PDC arma con lo del cuaderno: la
 * necesidad elegida como si el maestro la hubiera tocado (mismas barreras
 * sugeridas del banco), sus apoyos al frente de la adaptación y todos los temas
 * del plan marcados. `origen` deja saber que ya se trajeron, sin guardar nombres.
 */
export function adaptacionesDelCuaderno(necesidades = [], { banco = [], temas = '', vacio }) {
  return necesidades.map((n) => {
    const e = elegirNecesidad(vacio(), banco, { tipo: n.tipo, subtipo: n.subtipo ?? '' })
    if (n.tipoOtro) e.tipoOtro = n.tipoOtro
    const apoyo = String(n.apoyo ?? '').trim()
    if (apoyo) e.adaptacion = [apoyo, e.adaptacion].filter((t) => String(t ?? '').trim()).join('\n')
    if (temas) e.contenido = temas
    return { ...e, origen: 'cuaderno' }
  })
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
  const pdc = tramo ? plan.porNumero?.[tramo.num] : null
  const a = pdc?.adaptaciones
  if (!a) return null
  const igual = (x, y) => limpio(x) === limpio(y)
  const delTipo = (a.significativas ?? []).filter((e) => e?.tipo && igual(e.tipo, necesidad.tipo))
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
