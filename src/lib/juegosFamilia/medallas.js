/**
 * Práctica, prueba y medallas del juego de mapas (dueño, 14-12-2026: «que
 * tengan un espacio de práctica, que aprendan, y luego con el examen o la
 * prueba puedan ganar las medallas»).
 *
 * - Práctica: sin reloj ni puntos en contra. Si falla, ve la respuesta y ese
 *   país vuelve a salir más adelante, hasta que lo acierte.
 * - Prueba: 10 preguntas al azar, sin pistas. Bronce con 6, plata con 8, oro
 *   con 10. Se abre después de una práctica completa. Intentos ilimitados:
 *   queda la mejor medalla.
 * - Con oro en banderas se abre la prueba de capitales de esa región (no en
 *   1.° y 2.° de Primaria, que todavía no leen).
 *
 * Todo se guarda en el celular, como lo pintado: no hace falta base de datos.
 */
import { modosRepaso, otrasOpciones } from './pintaContinente.js'

export const PREGUNTAS_PRUEBA = 10
export const MEDALLAS = [
  { k: 'oro', min: 10, nombre: 'oro', ic: '🥇' },
  { k: 'plata', min: 8, nombre: 'plata', ic: '🥈' },
  { k: 'bronce', min: 6, nombre: 'bronce', ic: '🥉' },
]
const RANGO = { bronce: 1, plata: 2, oro: 3 }

/** La medalla que corresponde a los aciertos de una prueba (o null). */
export const medallaPor = (aciertos) => MEDALLAS.find((m) => aciertos >= m.min)?.k ?? null
export const datosMedalla = (k) => MEDALLAS.find((m) => m.k === k) ?? null
/** La mejor de dos medallas: nunca se pierde una medalla ganada. */
export const mejorMedalla = (a, b) => ((RANGO[b] ?? 0) > (RANGO[a] ?? 0) ? b : (a ?? null))

const mezclar = (a) => {
  const b = [...a]
  for (let i = b.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1))
    ;[b[i], b[j]] = [b[j], b[i]]
  }
  return b
}

/** Qué se pregunta en cada prueba: banderas (y ubicarlo) o capitales. */
export const modosDePrueba = (tipo, grado) =>
  tipo === 'capitales' ? ['capital'] : modosRepaso(grado).filter((m) => m !== 'capital')

export const hayCapitales = (grado) => Number(grado) > 2

/**
 * La práctica: cada país de la región una vez, cambiando de pregunta. Los que
 * falla vuelven al final (eso lo hace la pantalla con `repetir`).
 */
export function armarPractica(cont, grado = 3) {
  const modos = mezclar(modosRepaso(grado))
  return mezclar(cont.paises).map((p, i) => ({
    tipo: 'practica',
    pais: p,
    modo: modos[i % modos.length],
    ops: otrasOpciones(p, cont, grado),
  }))
}

/** Otra vez el mismo país, más adelante, con opciones nuevas. */
export const repetir = (item, cont, grado) => ({
  ...item,
  ops: otrasOpciones(item.pais, cont, grado),
  otraVez: true,
})

/**
 * La prueba: 10 preguntas al azar de la región. Si la región tiene menos de
 * 10 países (Norteamérica tiene 3), un país sale otra vez con otra pregunta.
 */
export function armarPrueba(cont, tipo = 'banderas', grado = 3) {
  const modos = modosDePrueba(tipo, grado)
  const lista = []
  while (lista.length < PREGUNTAS_PRUEBA) lista.push(...mezclar(cont.paises))
  return lista.slice(0, PREGUNTAS_PRUEBA).map((p, i) => ({
    tipo: 'prueba',
    pais: p,
    modo: modos[(i + Math.floor(i / cont.paises.length)) % modos.length],
    ops: otrasOpciones(p, cont, grado),
  }))
}

// ---------- lo ganado ----------
// { [región]: { practica: true, banderas: 'oro'|'plata'|'bronce', capitales: … } }
const clave = (hijo) => `familia-medallas:${hijo?.id ?? 'x'}`
export function leerMedallas(hijo) {
  try {
    return JSON.parse(localStorage.getItem(clave(hijo)) || '{}') || {}
  } catch {
    return {}
  }
}
export function guardarMedallas(hijo, m) {
  try {
    localStorage.setItem(clave(hijo), JSON.stringify(m))
  } catch {
    // Sin almacenamiento: vale mientras la pantalla siga abierta.
  }
}

export const conPractica = (m, region) => ({ ...m, [region]: { ...m[region], practica: true } })
export const conMedalla = (m, region, tipo, medalla) => ({
  ...m,
  [region]: { ...m[region], [tipo]: mejorMedalla(m[region]?.[tipo], medalla) },
})

/** ¿Ya puede dar la prueba? Después de una práctica completa. */
export const pruebaAbierta = (m, region) => Boolean(m[region]?.practica)
/** La de capitales, con oro en banderas. */
export const capitalesAbiertas = (m, region, grado) =>
  hayCapitales(grado) && m[region]?.banderas === 'oro'

/** Todas las medallas ganadas, para la vitrina. */
export const listaMedallas = (m, regiones) =>
  regiones.flatMap((c) =>
    ['banderas', 'capitales']
      .filter((t) => m[c.k]?.[t])
      .map((t) => ({ region: c, tipo: t, medalla: m[c.k][t] })),
  )
