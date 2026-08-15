import {
  fetchContenidos,
  fetchObjetivosAprendizaje,
  fetchSecuenciasPorContenido,
  fetchSecuenciaCompleta,
} from './catalogoQueries.js'
import { supabase } from './supabase.js'
import { primeraOracion, triadaSemanal } from './modularContenidos.js'

/**
 * Autocompletado del PDC MODULAR MULTIGRADO para UN área del campo.
 *
 * El catálogo se reúsa desde Secundaria (nivel='Secundaria'): por cada año de
 * escolaridad elegido se toman los temas del trimestre y su mejor secuencia, y
 * de ahí se derivan las piezas del formato modular (Módulo 4 del Diplomado):
 *   - Actividades de INICIO por semana → comunes a todos los años (Práctica).
 *   - Actividad de APRENDIZAJE por semana y año → específica (Producción/Teoría).
 *   - Contenidos por año repartidos en las semanas del rote.
 *   - Criterios: Ser común · Saber/Hacer por año (lineamientos 2026, sin Decidir).
 *   - Recursos del área compartidos por todas las semanas (como el formato real).
 */

const NIVEL_CATALOGO = 'Secundaria'

const mejorSecuencia = async (contenidoId) => {
  const todas = await fetchSecuenciasPorContenido(contenidoId)
  const elegible =
    todas.find(
      (s) =>
        s.origen === 'oficial' ||
        (s.origen === 'comunidad' && s.estado_comunidad === 'recomendada'),
    ) ?? todas[0]
  return elegible ? fetchSecuenciaCompleta(elegible) : null
}

// Materiales del área para el bloque de recursos (mismo criterio que el PDC
// regular: banco por nivel+área, sin los de tipo 'texto' y sin citar al autor —
// la columna lista materiales de la clase, no bibliografía).
async function materialesArea(area) {
  const { data, error } = await supabase
    .from('cat_recursos_didacticos')
    .select('titulo')
    .eq('nivel', NIVEL_CATALOGO)
    .eq('area', area)
    .neq('tipo', 'texto')
    .limit(10)
  if (error) return []
  return (data ?? []).map((r) => r.titulo)
}

/**
 * @param area          nombre EXACTO del área (catálogo Secundaria)
 * @param anios         años de escolaridad elegidos, p. ej. ['1°','2°','4°']
 * @param trimestre     trimestre del catálogo (deducido del rote/fechas)
 * @param semanasCount  semanas lectivas del rote (4-6)
 * @returns { porAnio, semanas, ser } listo para fusionar en el área del editor
 */
export async function autoCompletarAreaModular({ area, anios, trimestre, semanasCount }) {
  const recursos = await materialesArea(area)
  const recursosTexto = recursos.join('\n')

  // Por año: objetivo + temas del trimestre (uno por semana) + su secuencia.
  const porAnioEntries = await Promise.all(
    anios.map(async (anio, anioIdx) => {
      const ctx = { nivel: NIVEL_CATALOGO, area, grado: anio, trimestre }
      const [objetivos, contenidos] = await Promise.all([
        fetchObjetivosAprendizaje(ctx),
        fetchContenidos(ctx),
      ])
      let temas = contenidos.slice(0, semanasCount)
      // Las áreas complementarias traen 4 temas/trimestre (las troncales 12):
      // si el rote pide más semanas, se completa con el trimestre vecino — el
      // rote es bimestral y de todos modos suele cruzar trimestres.
      if (temas.length < semanasCount) {
        const tVecino = trimestre === 3 ? 2 : trimestre + 1
        const extra = await fetchContenidos({ ...ctx, trimestre: tVecino })
        temas = [...temas, ...extra.slice(0, semanasCount - temas.length)]
      }
      const secuencias = await Promise.all(temas.map((t) => mejorSecuencia(t.id)))

      // Contenidos de la parrilla: tríada Ser/Saber/Hacer del tema de cada
      // semana en infinitivo (estilo del formato modular real), no solo el
      // título. La rotación semana+año varía el verbo actitudinal para que no
      // todas las semanas (ni todos los años) empiecen con «Valorar…».
      const contenidosSemana = Array.from({ length: semanasCount }, (_, i) =>
        temas[i] ? triadaSemanal(secuencias[i], temas[i].titulo, i + anioIdx) : '',
      )
      // Actividad de aprendizaje por semana: la Producción del tema (es la que
      // es específica por año según el Módulo 4); respaldo: Teoría.
      const actividades = Array.from({ length: semanasCount }, (_, i) => {
        const s = secuencias[i]
        return primeraOracion(s?.produccion?.texto || s?.teoria?.texto || '')
      })
      // Prácticas por semana (candidatas a actividad de inicio común).
      const practicas = Array.from({ length: semanasCount }, (_, i) =>
        primeraOracion(secuencias[i]?.practica?.texto || ''),
      )
      // Criterios del año desde las secuencias (Saber/Hacer específicos; el Ser
      // se decide común a nivel de área).
      const criterios = secuencias.flatMap((s) => s?.criterios ?? [])
      const unicos = (dim, max) => [
        ...new Set(
          criterios
            .filter((c) => c.dimension === dim)
            .map((c) => c.texto)
            .filter(Boolean),
        ),
      ].slice(0, max)

      return [
        anio,
        {
          objetivo: objetivos[0]?.texto ?? '',
          contenidos: contenidosSemana,
          actividades,
          practicas,
          saber: unicos('SABER', 3).join('\n'),
          hacer: unicos('HACER', 3).join('\n'),
          ser: unicos('SER', 1)[0] ?? '',
        },
      ]
    }),
  )
  const porAnioAuto = Object.fromEntries(porAnioEntries)

  // Semanas: inicio común (Práctica del primer año que la tenga), actividad de
  // aprendizaje por año, recursos compartidos, 2 períodos (formato real).
  const semanas = Array.from({ length: semanasCount }, (_, i) => {
    const inicio =
      anios.map((a) => porAnioAuto[a]?.practicas?.[i]).find((p) => p?.trim()) ?? ''
    const porAnio = Object.fromEntries(
      anios.map((a) => [a, porAnioAuto[a]?.actividades?.[i] ?? '']),
    )
    return { inicio, porAnio, recursos: recursosTexto, periodos: 2 }
  })

  // Criterio Ser común del área (actitudinal transversal, como el formato real).
  const ser =
    anios.map((a) => porAnioAuto[a]?.ser).find((s) => s?.trim()) ??
    'Respeto y responsabilidad en las actividades realizadas dentro y fuera del aula.'

  const porAnio = Object.fromEntries(
    anios.map((a) => {
      const d = porAnioAuto[a] ?? {}
      return [
        a,
        {
          objetivo: d.objetivo ?? '',
          contenidos: d.contenidos ?? Array(semanasCount).fill(''),
          saber: d.saber ?? '',
          hacer: d.hacer ?? '',
        },
      ]
    }),
  )

  const hayAlgo = anios.some((a) => porAnio[a].objetivo || porAnio[a].contenidos.some(Boolean))
  return hayAlgo ? { porAnio, semanas, ser } : null
}
