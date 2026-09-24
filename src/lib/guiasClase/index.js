import { clasesDelPeriodo } from '../clasesDelMes.js'
import { FAMILIA_VOLEIBOL, GUIAS_VOLEIBOL } from './voleibol.js'
import { FAMILIA_FUTBOL, GUIAS_FUTBOL } from './futbol.js'
import { FAMILIA_AJEDREZ, GUIAS_AJEDREZ } from './ajedrez.js'
import { FAMILIA_TENIS_MESA, GUIAS_TENIS_MESA } from './tenisMesa.js'
import { FAMILIA_ATLETISMO, GUIAS_ATLETISMO } from './atletismo.js'
import { FAMILIA_BALONCESTO, GUIAS_BALONCESTO } from './baloncesto.js'
import { FAMILIA_GIMNASIA, GUIAS_GIMNASIA } from './gimnasia.js'
import { FAMILIA_SALUD, GUIAS_SALUD } from './salud.js'
import {
  FAMILIA_CAPACIDADES,
  FAMILIA_JUEGOS,
  GUIAS_CAPACIDADES,
  GUIAS_JUEGOS,
} from './capacidadesJuegos.js'
import { FAMILIA_BALONMANO, FAMILIA_FERIA, GUIAS_BALONMANO, GUIAS_FERIA } from './balonmanoFeria.js'

/**
 * Qué guía de clase le toca a cada clase de un mes.
 *
 * POR QUÉ ASÍ. La guía no se elige a mano: sale del tema que el maestro puso en
 * su PDC para esa semana. Pero los temas del catálogo se pisan entre sí —«voleo
 * alto, bajo y saques» habla del saque y de los fundamentos— así que no basta
 * con la primera que case. Entre las que casan y aún no se usaron en el mes,
 * gana la que ocupa en la progresión el mismo lugar que la clase en el mes: la
 * 1.ª clase, la 1.ª guía. Así las cuatro clases avanzan y ninguna se repite.
 *
 * Una familia por archivo (voleibol.js, futbol.js…), todas de Ed. Física 4°-6°;
 * se suman a FAMILIAS con la misma forma.
 */
// El orden importa cuando un tema casa con dos: la feria nombra deportes en su
// descripción, pero su TÍTULO sólo dice «feria», así que va primero sin riesgo.
export const FAMILIAS = [
  { ...FAMILIA_FERIA, guias: GUIAS_FERIA },
  { ...FAMILIA_AJEDREZ, guias: GUIAS_AJEDREZ },
  { ...FAMILIA_TENIS_MESA, guias: GUIAS_TENIS_MESA },
  { ...FAMILIA_VOLEIBOL, guias: GUIAS_VOLEIBOL },
  { ...FAMILIA_BALONCESTO, guias: GUIAS_BALONCESTO },
  { ...FAMILIA_ATLETISMO, guias: GUIAS_ATLETISMO },
  { ...FAMILIA_BALONMANO, guias: GUIAS_BALONMANO },
  { ...FAMILIA_FUTBOL, guias: GUIAS_FUTBOL },
  // Gimnasia antes que capacidades: «Ejercicios de orden, posiciones…» es de
  // gimnasia aunque diga «ejercicios». Capacidades antes que salud: «Equilibrio
  // estático… hidratación del cuerpo» es de equilibrio aunque nombre el agua.
  { ...FAMILIA_GIMNASIA, guias: GUIAS_GIMNASIA },
  { ...FAMILIA_CAPACIDADES, guias: GUIAS_CAPACIDADES },
  { ...FAMILIA_JUEGOS, guias: GUIAS_JUEGOS },
  { ...FAMILIA_SALUD, guias: GUIAS_SALUD },
]

const gradoNum = (grado) => Number(String(grado ?? '').match(/\d+/)?.[0]) || 0

/** La familia de un tema, o null si todavía no hay guías para él. */
export function familiaDeTema({ area, grado, tema } = {}) {
  const g = gradoNum(grado)
  return (
    FAMILIAS.find(
      (f) => f.area.test(area ?? '') && f.grados.includes(g) && f.temas.test(tema ?? ''),
    ) ?? null
  )
}

/**
 * Las guías de las clases de un mes, en orden.
 *
 * @param clases las de `clasesDelPeriodo`, de UN mismo PDC
 * @returns una guía (o null) por clase, en el mismo orden
 */
export function guiasDelMes({ clases = [], area, grado } = {}) {
  const g = gradoNum(grado)
  const usadas = new Set()
  return clases.map((clase, posicion) => {
    const familia = familiaDeTema({ area, grado: g, tema: clase.tema })
    const lista = familia?.guias?.[g] ?? []
    if (!lista.length) return null
    const libres = lista.map((guia, i) => ({ guia, i })).filter(({ guia }) => !usadas.has(guia.id))
    const casan = libres.filter(({ guia }) => guia.tema.test(clase.tema ?? ''))
    // Sin ninguna que case, sigue la progresión: la primera libre.
    const pool = casan.length ? casan : libres
    if (!pool.length) return null
    const elegida = pool.reduce((mejor, x) =>
      Math.abs(x.i - posicion) < Math.abs(mejor.i - posicion) ? x : mejor,
    )
    usadas.add(elegida.guia.id)
    return { ...elegida.guia, familia: familia.nombre, molde: familia.molde }
  })
}

/** ¿Hay guías para al menos una clase de este mes? */
export const hayGuiasEnElMes = (args) => guiasDelMes(args).some(Boolean)

const MESES = [
  'enero',
  'febrero',
  'marzo',
  'abril',
  'mayo',
  'junio',
  'julio',
  'agosto',
  'septiembre',
  'octubre',
  'noviembre',
  'diciembre',
]
const nombreMes = (iso) => {
  const m = Number(String(iso ?? '').split('-')[1])
  return m ? MESES[m - 1][0].toUpperCase() + MESES[m - 1].slice(1) : ''
}

/**
 * Los meses de un curso que ya tienen guías: uno por PDC, porque un PDC es un
 * mes de clases. Cada mes trae sus clases renumeradas desde 1 —en el
 * cuadernillo, «Clase 1» es la primera del mes, no la del trimestre— y la guía
 * de cada una.
 *
 * @param periodos [{ id, label, plan, fechas }] del curso, como los arma el cuaderno
 */
export function mesesConGuias({ periodos = [], curso, area } = {}) {
  const meses = []
  for (const periodo of periodos) {
    if (!periodo.plan || !periodo.fechas?.length) continue
    const todas = clasesDelPeriodo({ plan: periodo.plan, fechas: periodo.fechas, curso, area })
    const porPdc = new Map()
    for (const clase of todas) {
      if (!clase.num) continue
      if (!porPdc.has(clase.num)) porPdc.set(clase.num, [])
      porPdc.get(clase.num).push(clase)
    }
    for (const [num, lista] of porPdc) {
      const clases = lista.map((clase, i) => ({ ...clase, numero: i + 1 }))
      const guias = guiasDelMes({ clases, area, grado: curso?.grade })
      if (!guias.some(Boolean)) continue
      const mes = nombreMes(clases[0].fecha)
      meses.push({
        id: `${periodo.id}-${num}`,
        etiqueta: `PDC ${num}${mes ? ` · ${mes}` : ''}`,
        clases,
        guias,
      })
    }
  }
  return meses
}
