import { CRITERIOS_ESCRITURA, PRUEBAS } from './diagnosticoInicioDatos.js'
import { TIPOS, corregir } from './hojaRespuestas.js'
import { marcaDe, ponerMarca } from './rutaRefuerzo.js'

/**
 * DIAGNÓSTICO DE INICIO 2027 (dueño, 29-12-2026).
 *
 * POR QUÉ. El Ministerio anunció para la gestión 2027 que desde el primer día
 * de clases cada maestro aplica un diagnóstico individual de lectura, escritura
 * y matemática, con uno o dos meses de identificación, y después un plan de
 * recuperación y nivelación. Lo que pide el ministro es saber «en qué nivel
 * están sus estudiantes en lectura, escritura y matemática». El Ministerio no
 * publicó todavía un instrumento: esta prueba es una PROPUESTA de PDCFaster
 * y lo dice en cada hoja.
 *
 * CÓMO.
 *  1. Una prueba corta por año (lib/diagnosticoInicioDatos.js) que mide lo del
 *     año ANTERIOR. Se imprime con la hoja de burbujas de siempre
 *     (hojaRespuestasPdf.js) y se corrige con la cámara (LectorHojas). La
 *     escritura la corrige el maestro con la rúbrica y rellena en la hoja 0, 1
 *     o 2 por criterio: son preguntas «abiertas» de la hoja, así la cámara lee
 *     las tres partes de una vez.
 *  2. Cada parte da un nivel: No logrado / En proceso / Logrado (en Secundaria
 *     Inicial / En proceso / Logrado, como la Estrategia de ese nivel).
 *  3. Con los niveles se arman los grupos y se proponen las actividades de
 *     nivelación para los PDC de febrero y marzo: en Primaria, del banco de
 *     fortalecimiento (el del grado anterior, que es lo que mide la prueba); en
 *     Secundaria, la capacidad de la Estrategia que más lo necesita.
 *
 * NO ES NOTA. El diagnóstico dice a quién nivelar y en qué; no va al registro
 * ni a la Ser · Saber · Hacer de la RM 0001/2026. Por eso NO se monta sobre
 * los trabajos del cuaderno como las pruebas de burbujas, que sí son nota.
 *
 * DÓNDE SE GUARDA. Dentro de `refuerzo`, como un periodo más del curso
 * (`PERIODO_DIAG`): viaja con el cuaderno (respaldo, otro equipo, corregir un
 * nombre con `reclavar`) y sube solo a la cuenta en `estrategia_respaldos`,
 * sin nombres (lib/estrategiaRespaldo.js). No hace falta tocar la base.
 *
 *   refuerzo[cursoId][PERIODO_DIAG][clave] = {
 *     'p:lec': '4',  'p:esc': '6',  'p:mat': '7',     // puntaje de cada parte
 *     'd:lec': 'P',  'd:esc': 'L',  'd:mat': 'P',     // nivel que salió
 *     'r:mat': '1,0,2,…'                              // lo marcado (dominios)
 *   }
 */

export const PERIODO_DIAG = 'diag2027'
/** El id de la prueba en el QR de la hoja: minúsculas y cifras (leerQRHoja). */
export const ID_PRUEBA = 'diag27'
export const GESTION_DIAG = 2027

export const PARTES = [
  { k: 'lec', nombre: 'Lectura', icono: '📖' },
  { k: 'esc', nombre: 'Escritura', icono: '✏️' },
  { k: 'mat', nombre: 'Matemática', icono: '🔢' },
]
export const nombreParte = (k) => PARTES.find((p) => p.k === k)?.nombre ?? k

/**
 * Desde qué porcentaje de la parte se considera cada nivel. No hay escala del
 * Ministerio para este diagnóstico: es el criterio de PDCFaster, y la guía
 * del maestro lo dice así.
 */
export const UMBRALES = { L: 0.7, P: 0.4 }

const NIVELES_TEXTO = {
  primaria: { N: 'No logrado', P: 'En proceso', L: 'Logrado' },
  secundaria: { N: 'Inicial', P: 'En proceso', L: 'Logrado' },
}
export const GRUPOS = { N: 'Apoyo intensivo', P: 'Consolidación', L: 'Profundización' }
export const ORDEN_NIVELES = ['N', 'P', 'L']

export const DOMINIOS_MAT = {
  n: 'Números y operaciones',
  g: 'Geometría y medida',
  e: 'Estadística y patrones',
}

const sinTildes = (s) =>
  String(s ?? '')
    .toLowerCase()
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')

/** 'primaria' | 'secundaria' | null */
export function nivelEscolar(nivel) {
  const n = sinTildes(nivel)
  if (n.includes('primaria')) return 'primaria'
  if (n.includes('secundaria')) return 'secundaria'
  return null
}

export const gradoDe = (grado) => Number(String(grado ?? '').match(/\d{1,2}/)?.[0] ?? 0)

export const etiquetaNivel = (escolar, v) => NIVELES_TEXTO[escolar]?.[v] ?? ''

/** «3.° de Primaria» (regla del dueño: el nivel siempre con el curso). */
export const cursoConNivel = (escolar, grado) =>
  grado && escolar ? `${grado}.° de ${escolar === 'primaria' ? 'Primaria' : 'Secundaria'}` : ''

/** ¿Este curso tiene diagnóstico? Primaria y Secundaria, 1.° a 6.°. */
export function conDiagnostico(curso) {
  const escolar = nivelEscolar(curso?.level)
  return Boolean(escolar && PRUEBAS[escolar]?.[gradoDe(curso?.grade)])
}

const abierta = (texto, valor, parte, extra = {}) => ({
  texto,
  tipo: TIPOS.ABIERTA,
  opciones: Array(valor + 1).fill(''),
  correcta: null,
  parte,
  ...extra,
})

/**
 * La prueba del curso con la forma de las pruebas de burbujas
 * (`{ opciones, preguntas }`), para usar sin cambios la hoja, el lector y la
 * corrección. Cada pregunta lleva su `parte`.
 */
export function pruebaDelCurso(curso) {
  const escolar = nivelEscolar(curso?.level)
  const grado = gradoDe(curso?.grade)
  const datos = PRUEBAS[escolar]?.[grado]
  if (!datos) return null
  const preguntas = []
  if (datos.individual) {
    // 1.° de Primaria: tareas que el maestro da de uno en uno y anota 0 o 1.
    for (const t of datos.lectura.tareas) preguntas.push(abierta(t, 1, 'lec'))
    for (const t of datos.escritura.tareas) preguntas.push(abierta(t, 1, 'esc'))
    for (const m of datos.matematica) preguntas.push(abierta(m.texto, 1, 'mat', { dominio: m.dominio }))
  } else {
    for (const p of datos.lectura.preguntas) preguntas.push({ ...p, parte: 'lec' })
    for (const c of CRITERIOS_ESCRITURA[escolar]) preguntas.push(abierta(c, 2, 'esc'))
    for (const p of datos.matematica) preguntas.push({ ...p, parte: 'mat' })
  }
  return {
    escolar,
    grado,
    datos,
    titulo: `Diagnóstico de inicio ${GESTION_DIAG} · ${cursoConNivel(escolar, grado)}`,
    prueba: { opciones: 4, preguntas },
  }
}

/** Los índices de las preguntas de cada parte. */
export function indicesDe(prueba) {
  const salida = { lec: [], esc: [], mat: [] }
  ;(prueba?.preguntas ?? []).forEach((p, i) => salida[p.parte]?.push(i))
  return salida
}

/** Puntaje de cada parte de una hoja leída: { lec: { aciertos, total }, … }. */
export function puntajesDeHoja(prueba, respuestas = []) {
  const idx = indicesDe(prueba)
  return Object.fromEntries(
    PARTES.map(({ k }) => {
      const r = corregir(
        idx[k].map((i) => prueba.preguntas[i]),
        idx[k].map((i) => respuestas[i] ?? null),
      )
      return [k, { aciertos: r.aciertos, total: r.total, detalle: r.detalle }]
    }),
  )
}

/** Sobre cuánto es cada parte. */
export function totalesDe(prueba) {
  const p = puntajesDeHoja(prueba, [])
  return Object.fromEntries(PARTES.map(({ k }) => [k, p[k].total]))
}

/** El nivel de un puntaje. */
export function nivelDePuntaje(puntos, total) {
  if (!(total > 0) || puntos === null || puntos === undefined || puntos === '') return ''
  const x = Number(puntos) / total
  if (x >= UMBRALES.L) return 'L'
  if (x >= UMBRALES.P) return 'P'
  return 'N'
}

const lugar = (curso, clave) => ({ cursoId: curso.id, periodoId: PERIODO_DIAG, clave })

/** Lo guardado de un estudiante: { lec: { puntos, nivel }, …, r: { mat: [...] } } */
export function resultadoDe(refuerzo, curso, clave) {
  const base = lugar(curso, clave)
  const salida = {}
  for (const { k } of PARTES) {
    const p = marcaDe(refuerzo, { ...base, momento: 'p', indId: k })
    salida[k] = {
      puntos: p === '' ? null : Number(p),
      nivel: marcaDe(refuerzo, { ...base, momento: 'd', indId: k }),
    }
  }
  return salida
}

/** Pone (o borra, con `null` o '') el puntaje de una parte y su nivel. */
export function ponerPuntaje(refuerzo, { curso, clave, parte, puntos, total }) {
  const base = lugar(curso, clave)
  const vacio = puntos === null || puntos === undefined || puntos === '' || Number.isNaN(Number(puntos))
  const p = vacio ? '' : String(Math.max(0, Math.min(total, Math.round(Number(puntos)))))
  let r = ponerMarca(refuerzo, { ...base, momento: 'p', indId: parte, valor: p })
  r = ponerMarca(r, { ...base, momento: 'd', indId: parte, valor: p === '' ? '' : nivelDePuntaje(p, total) })
  if (parte === 'mat' && vacio) r = ponerMarca(r, { ...base, momento: 'r', indId: 'mat', valor: '' })
  return r
}

/** Guarda lo leído de una hoja: las tres partes y lo marcado en Matemática. */
export function guardarHoja(refuerzo, { curso, clave, prueba, respuestas }) {
  const puntajes = puntajesDeHoja(prueba, respuestas)
  let r = refuerzo
  for (const { k } of PARTES)
    r = ponerPuntaje(r, { curso, clave, parte: k, puntos: puntajes[k].aciertos, total: puntajes[k].total })
  // Qué acertó en cada pregunta de Matemática: dice en qué dominio nivelar.
  const aciertos = puntajes.mat.detalle.map((d) => (d === true ? '1' : '0')).join('')
  r = ponerMarca(r, { ...lugar(curso, clave), momento: 'r', indId: 'mat', valor: aciertos })
  return { refuerzo: r, puntajes }
}

/**
 * El curso entero: cuántos en cada nivel por parte, quiénes, y el dominio de
 * Matemática más flojo (de las hojas leídas con la cámara).
 */
export function resumenDelCurso(refuerzo, curso, claveDe) {
  const armado = pruebaDelCurso(curso)
  const escolar = armado?.escolar ?? nivelEscolar(curso?.level)
  const partes = Object.fromEntries(
    PARTES.map(({ k }) => [k, { N: [], P: [], L: [], sin: [] }]),
  )
  const porDominio = {}
  let evaluados = 0
  const idxMat = armado ? indicesDe(armado.prueba).mat : []
  for (const s of curso?.students ?? []) {
    const clave = claveDe(s, curso)
    const res = resultadoDe(refuerzo, curso, clave)
    let alguno = false
    for (const { k } of PARTES) {
      const n = res[k].nivel
      if (n) {
        partes[k][n].push(s.name)
        alguno = true
      } else partes[k].sin.push(s.name)
    }
    if (alguno) evaluados += 1
    const marcado = marcaDe(refuerzo, { ...lugar(curso, clave), momento: 'r', indId: 'mat' })
    if (marcado && armado) {
      ;[...marcado].forEach((c, j) => {
        const d = armado.prueba.preguntas[idxMat[j]]?.dominio
        if (!d) return
        porDominio[d] ??= { bien: 0, total: 0 }
        porDominio[d].total += 1
        if (c === '1') porDominio[d].bien += 1
      })
    }
  }
  const dominioDebil =
    Object.entries(porDominio)
      .filter(([, v]) => v.total > 0)
      .sort((a, b) => a[1].bien / a[1].total - b[1].bien / b[1].total)[0]?.[0] ?? 'n'
  return {
    escolar,
    grado: gradoDe(curso?.grade),
    estudiantes: curso?.students?.length ?? 0,
    evaluados,
    partes,
    dominioDebil,
  }
}

/** Junta los resúmenes de varios paralelos (un PDC para todos los 3.°). */
export function juntarResumenes(lista = []) {
  if (!lista.length) return null
  const partes = Object.fromEntries(
    PARTES.map(({ k }) => [
      k,
      Object.fromEntries(['N', 'P', 'L', 'sin'].map((n) => [n, lista.flatMap((r) => r.partes[k][n])])),
    ]),
  )
  const conteo = {}
  for (const r of lista) conteo[r.dominioDebil] = (conteo[r.dominioDebil] ?? 0) + 1
  return {
    escolar: lista[0].escolar,
    grado: lista[0].grado,
    estudiantes: lista.reduce((s, r) => s + r.estudiantes, 0),
    evaluados: lista.reduce((s, r) => s + r.evaluados, 0),
    partes,
    dominioDebil: Object.entries(conteo).sort((a, b) => b[1] - a[1])[0][0],
  }
}

/** Cuántos de una parte necesitan nivelación (No logrado + En proceso). */
export function necesitan(resumen, parte) {
  const p = resumen?.partes?.[parte]
  if (!p) return { n: 0, de: 0, proporcion: 0 }
  const de = p.N.length + p.P.length + p.L.length
  const n = p.N.length + p.P.length
  return { n, de, proporcion: de ? n / de : 0 }
}

/**
 * Lo que se lee en el PDC, sin nombres (el PDC se entrega a la dirección):
 * «Diagnóstico de inicio 2027, Lectura: 6 de 28 en No logrado y 9 en En proceso».
 */
export function textoDiagnostico(resumen, parte) {
  const p = resumen?.partes?.[parte]
  if (!p) return ''
  const de = p.N.length + p.P.length + p.L.length
  if (!de) return ''
  const e = (v) => etiquetaNivel(resumen.escolar, v)
  return `Diagnóstico de inicio ${GESTION_DIAG}, ${nombreParte(parte)}: ${p.N.length} de ${de} estudiantes en ${e('N')} y ${p.P.length} en ${e('P')}.`
}

/** Desde qué proporción de No logrado + En proceso se propone nivelar una parte. */
export const MINIMO_PARA_NIVELAR = 0.25

// Las partes del diagnóstico, en el banco de fortalecimiento de Primaria.
const DOMINIOS_BANCO = {
  lec: { clave: 'cyl', dominios: ['Comprensión lectora', 'Fluidez lectora'] },
  esc: { clave: 'cyl', dominios: ['Producción de textos', 'Gramática y ortografía'] },
}
// Y en las capacidades de la Estrategia de Secundaria (estrategiaSecundariaDatos.js).
export const CAPACIDAD_DE_PARTE = { lec: 'lec', esc: 'esc', mat: 'log' }

/**
 * Qué nivelar, de la parte más floja a la menos. Sólo las que pasan
 * `MINIMO_PARA_NIVELAR`: si casi todo el curso logró una parte, nivelarla le
 * quita horas al tema nuevo sin necesidad (Art. 50: «sin dejar de avanzar»).
 *
 * Primaria → { parte, clave, grado, dominios } para buscar en el banco. El
 * grado es el ANTERIOR, porque es lo que midió la prueba; en 1.°, el mismo.
 * Secundaria → { parte, capacidad }.
 */
export function nivelacionSugerida(resumen) {
  if (!resumen?.escolar) return []
  const orden = PARTES.map(({ k }) => ({ parte: k, ...necesitan(resumen, k) }))
    .filter((x) => x.de && x.proporcion >= MINIMO_PARA_NIVELAR)
    .sort((a, b) => b.proporcion - a.proporcion)
  if (resumen.escolar === 'secundaria')
    return orden.map((x) => ({ ...x, capacidad: CAPACIDAD_DE_PARTE[x.parte] }))
  const grado = Math.max(1, (resumen.grado || 1) - 1)
  return orden.map((x) =>
    x.parte === 'mat'
      ? { ...x, clave: 'mat', grado, dominios: [DOMINIOS_MAT[resumen.dominioDebil] ?? DOMINIOS_MAT.n] }
      : { ...x, ...DOMINIOS_BANCO[x.parte], grado },
  )
}

/**
 * Del banco de fortalecimiento ya cargado, el objetivo que corresponde a cada
 * sugerencia (el primero del dominio; en Matemática hay dos por dominio).
 */
export function objetivosDeNivelacion(banco, sugeridas = []) {
  const salida = []
  for (const s of sugeridas) {
    if (!s.clave) continue
    // Los dominios van en orden de prioridad: la prueba de lectura mide comprensión.
    const lista = banco?.[s.clave] ?? []
    const o = s.dominios
      .map((d) => lista.find((x) => x.grado === s.grado && x.dominio === d))
      .find(Boolean)
    if (o && !salida.some((x) => x.objetivo.id === o.id)) salida.push({ ...s, objetivo: o })
  }
  return salida
}

/**
 * Los cursos del cuaderno guardado (también los de otras unidades educativas)
 * con su `refuerzo`, para que el PDC encuentre el diagnóstico de su curso.
 */
export function cursosConRefuerzo(estado) {
  const salida = []
  const sumar = (e) => {
    for (const curso of e?.data?.groups ?? []) salida.push({ curso, refuerzo: e?.refuerzo ?? {} })
  }
  sumar(estado)
  for (const u of Object.values(estado?.unidades?.otras ?? {})) sumar(u?.estado)
  return salida
}
