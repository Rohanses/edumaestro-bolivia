/**
 * Proponer los momentos de la sesión (inicio, desarrollo, cierre) a partir de
 * lo que el docente ya llenó: situación significativa, propósito (competencia,
 * criterios, evidencia) y lengua originaria. Sin IA, como el resto de la app.
 *
 * POR QUÉ por competencia: cada una tiene su secuencia didáctica propia en las
 * orientaciones del Minedu. Matemática sigue las fases de la resolución de
 * problemas (comprender, buscar estrategias, representar, formalizar, transferir);
 * «Lee» va antes/durante/después de la lectura; «Escribe», planificar → escribir
 * → revisar; «Oral», preparar → intercambiar → evaluar lo dicho.
 *
 * Es un BORRADOR para el docente: nunca pisa un momento que ya tiene texto.
 */

import { LENGUAS, PALABRAS, situacionPorId } from './contextoAndino.js'

const limpio = (t) => String(t ?? '').trim()
const sinPunto = (t) => limpio(t).replace(/[.;:]+$/, '')
const minus = (t) => (t ? t[0].toLowerCase() + t.slice(1) : t)

/** La pregunta retadora de la situación, si la trae («¿…?»). */
export function preguntaRetadora(situacion) {
  return limpio(situacion).match(/¿[^?]+\?/)?.[0] ?? ''
}

const despedida = (lengua) => PALABRAS.saludos.find((p) => p.es === 'Hasta luego')?.[lengua] ?? ''

const DESARROLLO = {
  matematica: (c) => [
    `Comprenden el problema: leen o escuchan la situación, dicen con sus palabras qué se pide y qué datos tienen${c.situacion ? '' : ' (el docente presenta un problema del entorno)'}.`,
    'En grupos, proponen cómo resolverlo y lo intentan con material concreto (chapas, semillas, regletas o lo que haya en el aula).',
    `Representan lo que hicieron con dibujos, tablas, gráficos o números${c.evidencia ? ` (producto: ${minus(sinPunto(c.evidencia))})` : ''}.`,
    'Cada grupo explica su estrategia; el docente pregunta «¿cómo lo hicieron?, ¿hay otra forma?» y retroalimenta.',
    'Formalizan juntos la idea matemática de la sesión y la anotan en el cuaderno.',
    'Resuelven un problema parecido de forma individual para comprobar lo aprendido.',
  ],
  lee: (c) => [
    'Antes de la lectura: observan el título, las imágenes y el tipo de texto; dicen de qué creen que tratará y para qué lo leerán.',
    'Durante la lectura: leen en voz alta por turnos o en silencio; el docente se detiene para preguntar por lo que dice el texto y por lo que se deduce.',
    'Ubican información explícita y la subrayan; conversan sobre las palabras nuevas por el contexto.',
    `Después de la lectura: responden preguntas literales, inferenciales y críticas${c.evidencia ? ` y elaboran su producto (${minus(sinPunto(c.evidencia))})` : ''}.`,
    'El docente retroalimenta volviendo al texto: «¿en qué parte lo dice?».',
  ],
  escribe: (c) => [
    'Planifican: acuerdan qué van a escribir, para quién y para qué; ordenan las ideas en un organizador.',
    `Escriben un primer borrador${c.evidencia ? ` (${minus(sinPunto(c.evidencia))})` : ''} con apoyo del docente en los grupos.`,
    'Revisan con una ficha sencilla (¿se entiende?, ¿usé mayúsculas y punto?, ¿dije lo que quería?) y corrigen en pares.',
    'Pasan en limpio la versión final.',
  ],
  oral: (c) => [
    'Preparan su participación: acuerdan el tema, piensan qué dirán y practican en grupos pequeños.',
    `Participan del intercambio oral (conversación, exposición o diálogo) respetando turnos${c.evidencia ? ` (producto: ${minus(sinPunto(c.evidencia))})` : ''}.`,
    'Los compañeros escuchan y hacen preguntas; el docente anota lo que observa en la lista de cotejo.',
    'Comentan qué ayudó a entender mejor lo que se dijo (volumen, gestos, orden de las ideas).',
  ],
}

function tipoDesarrollo(area, competencia) {
  if (area === 'Matemática') return 'matematica'
  return DESARROLLO[competencia] ? competencia : 'lee'
}

/**
 * Propone actividades para los momentos vacíos. Devuelve { momentos, propuestos }
 * donde `propuestos` lista qué momentos se llenaron.
 */
export function proponerMomentos(s) {
  const p = s.propositos?.[0] ?? {}
  const situacion =
    limpio(s.contexto?.situacion) || limpio(situacionPorId(s.contexto?.situacionId)?.situacion)
  const pregunta = preguntaRetadora(situacion)
  const criterios = (s.propositos ?? [])
    .flatMap((x) => x.criterios ?? [])
    .map(limpio)
    .filter(Boolean)
  const lengua = s.eib?.lengua
  const c = { situacion, evidencia: limpio(p.evidencia) }

  const inicio = [
    lengua && LENGUAS[lengua]
      ? `Saludo en ${lengua} («${LENGUAS[lengua].saludo}») y acuerdos de convivencia.`
      : 'Saludo y recuerdo de los acuerdos de convivencia.',
    situacion
      ? `Se presenta la situación: ${situacion}`
      : 'Conversan sobre una experiencia cercana relacionada con el tema de la sesión.',
    'Recojo de saberes previos: ¿qué sabemos de esto?, ¿dónde lo hemos visto en casa o en la comunidad?',
    pregunta ? `Pregunta retadora: ${pregunta}` : '',
    `Se comunica el propósito${limpio(s.titulo) ? ` («${limpio(s.titulo)}»)` : ''} y los criterios con los que se evaluará.`,
  ].filter(Boolean)

  const desarrollo = [
    ...DESARROLLO[tipoDesarrollo(s.datos?.area, p.competencia)](c),
    criterios.length
      ? `Durante el trabajo, el docente observa y registra en la lista de cotejo: ${criterios.map(sinPunto).map(minus).join('; ')}.`
      : '',
  ].filter(Boolean)

  const cierre = [
    c.evidencia
      ? `Presentan su producto (${minus(sinPunto(c.evidencia))}) y lo revisan con los criterios.`
      : 'Presentan lo que hicieron y lo revisan con los criterios.',
    'Metacognición: ¿qué aprendimos hoy?, ¿cómo lo aprendimos?, ¿qué fue lo más difícil y cómo lo resolvimos?, ¿para qué nos sirve en casa o en la comunidad?',
    pregunta
      ? `Vuelven a la pregunta del inicio (${pregunta}) y la responden con lo aprendido.`
      : '',
    lengua && despedida(lengua) ? `Despedida en ${lengua}: «${despedida(lengua)}».` : '',
  ].filter(Boolean)

  const nuevo = { inicio, desarrollo, cierre }
  const momentos = { ...s.momentos }
  const propuestos = []
  for (const k of ['inicio', 'desarrollo', 'cierre']) {
    if (limpio(momentos[k]?.actividades)) continue
    momentos[k] = { ...momentos[k], actividades: nuevo[k].join('\n') }
    propuestos.push(k)
  }
  return { momentos, propuestos }
}
