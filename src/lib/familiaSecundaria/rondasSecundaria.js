/**
 * Las rondas de los juegos de Secundaria (Lectura y Lógico) con todas sus
 * lecturas y problemas. Separadas de capacidades.js (22-12-2026) para que el
 * inicio de CHISPA y los niños de Primaria no las descarguen.
 */
import { TOTAL_RONDA, capacidadFamilia, tramoDe } from './capacidades.js'
import { JUEGOS_LECTURA } from './juegosLectura.js'
import { JUEGOS_LOGICA } from './juegosLogica.js'
import { LECTURAS } from './lecturas.js'
import { PROBLEMAS } from './problemas.js'
import { POR_QUE_NO } from './porQueNo.js'

function mezclar(lista, azar) {
  const a = [...lista]
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(azar() * (i + 1))
    ;[a[i], a[j]] = [a[j], a[i]]
  }
  return a
}

// Más juegos por capacidad (dueño, 31-10-2026: «20 juegos por área y curso»).
// La Estrategia de Secundaria no trae contenidos por año: los juegos nuevos
// cambian de dificultad por tramo, 1.° a 3.° ('a') y 4.° a 6.° ('b').
const MAS_JUEGOS = { lec: JUEGOS_LECTURA, log: JUEGOS_LOGICA }

/** Los juegos de una capacidad: el de siempre (clave null) y los nuevos. */
export function juegosCap(id) {
  const c = capacidadFamilia(id)
  if (!c?.juego) return []
  return [
    { clave: null, nombre: c.juego },
    ...(MAS_JUEGOS[c.k] ?? []).map((v) => ({ clave: v.clave, nombre: v.nombre })),
  ]
}

/** Seis ejercicios distintos de un juego nuevo. */
function rondaDeJuego(v, n, tramo) {
  const vistos = new Set()
  const r = []
  for (let i = 0; r.length < TOTAL_RONDA && i < 300; i++) {
    const e = v.gen[n](tramo)
    const clave = `${e.texto ?? ''}|${e.pregunta}|${e.correcta}`
    if (vistos.has(clave)) continue
    vistos.add(clave)
    r.push({
      ...e,
      id: `${v.clave}.${r.length}`,
      origen: clave,
      tipo: e.texto ? 'lectura' : 'problema',
      clase: e.clase ?? (e.texto ? 'infiere' : 'problema'),
    })
  }
  return r
}

/**
 * Seis preguntas de un nivel. En Lectura, dos textos con sus tres preguntas
 * (en orden: localiza, infiere, evalúa); en Lógico, seis problemas distintos.
 * Las opciones salen mezcladas y `correcta` es el texto de la buena.
 * `evitar` son los textos o problemas de la ronda anterior, para no repetir.
 */
export function armarRonda(
  id,
  nivel,
  { azar = Math.random, evitar = [], variante = null, grado = 1 } = {},
) {
  const c = capacidadFamilia(id)
  const n = nivel === 'OK' ? 'L' : nivel
  const v = variante ? MAS_JUEGOS[c?.k]?.find((x) => x.clave === variante) : null
  if (v) return rondaDeJuego(v, n, tramoDe(grado))
  const elegir = (lista, cuantos) => {
    const frescos = lista.filter((x) => !evitar.includes(x.id))
    const base = frescos.length >= cuantos ? frescos : lista
    return mezclar(base, azar).slice(0, cuantos)
  }
  if (c?.k === 'lec') {
    return elegir(
      LECTURAS.filter((l) => l.nivel === n),
      2,
    ).flatMap((l) =>
      l.preguntas.map((p, k) => ({
        id: `${l.id}.${k}`,
        origen: l.id,
        tipo: 'lectura',
        clase: p.tipo,
        titulo: l.titulo,
        texto: l.texto,
        pregunta: p.q,
        ops: mezclar(p.ops, azar),
        correcta: p.ops[p.ok],
        pista: p.pista,
        errores: POR_QUE_NO[`${l.id}.${k}`],
        como: `La respuesta es «${p.ops[p.ok]}». ${p.pista}`,
      })),
    )
  }
  if (c?.k === 'log') {
    return elegir(
      PROBLEMAS.filter((p) => p.nivel === n),
      TOTAL_RONDA,
    ).map((p) => ({
      id: p.id,
      origen: p.id,
      tipo: 'problema',
      pregunta: p.q,
      ops: mezclar(p.ops, azar),
      correcta: p.ops[0],
      pista: p.pista,
      errores: POR_QUE_NO[p.id],
      como: p.como,
    }))
  }
  return []
}
