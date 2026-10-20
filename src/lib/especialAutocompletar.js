import { supabase, authReady } from './supabase.js'
import { fetchContenidos, fetchObjetivoHolistico } from './catalogoQueries.js'

/**
 * Autocompletado del PDC de EDUCACIÓN ESPECIAL para un área curricular.
 *
 * El catálogo del currículo específico se carga con nivel='Especial':
 *  - cat_contenidos: titulo = contenido · descripcion = orientación metodológica
 *    (de la Guía Curricular 2023), por área/grado/trimestre.
 *  - cat_recursos_didacticos (nivel='Especial', área): materiales educativos.
 *  - cat_criterios_evaluacion (nivel='Especial', área): criterios Ser/Saber/Hacer.
 *
 * Devuelve las celdas del formato de la Guía 2026 como TEXTO editable:
 * { contenidos, estrategias, materiales, criterios } o null si no hay catálogo.
 */
export async function autoCompletarAreaEspecial({ area, grado, trimestre, eje = '', semestre = null }) {
  await authReady
  let q = supabase
    .from('cat_contenidos')
    .select('titulo, descripcion, semana_sugerida')
    .eq('nivel', 'Especial')
    .eq('area', area)
    .eq('grado', grado)
    // Los bancos de DI/Dificultades se cargaron con eje_articulador='' (el
    // default). Otras atenciones reutilizan nombres de área (p. ej. Física
    // Motora guarda por eje = programa): sin este filtro sus filas se mezclarían
    // entre programas o contaminarían la parrilla de Independencia Social.
    .eq('eje_articulador', eje)
    .order('semana_sugerida', { ascending: true, nullsFirst: false })
  // Los programas SIN periodos (grado='Único', p. ej. el Plan Semestral de
  // Dificultades en el Aprendizaje) usan el mismo banco todo el año.
  if (grado !== 'Único') q = q.eq('trimestre', trimestre)
  const { data, error } = await q
  if (error) throw error
  let temas = data ?? []
  // Cuando el banco es semestral (semana 1-2 = 1er semestre, 3-4 = 2°), se
  // filtran las filas del semestre pedido (patrón de Discapacidad Visual).
  if (semestre) {
    const delSemestre = temas.filter((t) =>
      Number(semestre) === 2 ? t.semana_sugerida >= 3 : t.semana_sugerida <= 2,
    )
    if (delSemestre.length > 0) temas = delSemestre
  }
  if (temas.length === 0) return null

  const contenidos = temas.map((t) => t.titulo).filter(Boolean).join('\n')
  // Las orientaciones metodológicas del currículo específico son la base de
  // las estrategias; se listan en el mismo orden que los contenidos.
  const estrategias = temas
    .map((t) => t.descripcion?.trim())
    .filter(Boolean)
    .join('\n')

  const [recRes, critRes] = await Promise.all([
    supabase
      .from('cat_recursos_didacticos')
      .select('titulo')
      .eq('nivel', 'Especial')
      .eq('area', area)
      .neq('tipo', 'texto')
      .limit(10),
    supabase
      .from('cat_criterios_evaluacion')
      .select('dimension, texto')
      .eq('nivel', 'Especial')
      .eq('area', area),
  ])
  const materiales = (recRes.data ?? []).map((r) => r.titulo).join('\n')
  const criteriosRaw = critRes.data ?? []
  const porDim = (dim, max) =>
    criteriosRaw
      .filter((c) => c.dimension === dim)
      .slice(0, max)
      .map((c) => c.texto)
  const criterios = [...porDim('SER', 1), ...porDim('SABER', 2), ...porDim('HACER', 2)].join('\n')

  return { contenidos, estrategias, materiales, criterios }
}

/**
 * Etapas sugeridas para el PLAN PEDAGÓGICO INDIVIDUAL POR ETAPA de
 * Discapacidad Visual (Guía 2026, 1.3). El banco se guarda con grado='Único'
 * y eje_articulador = programa (varias áreas se repiten entre programas):
 *  - titulo → contenido de la etapa
 *  - descripcion (orientaciones) → actividades
 *  - notas → objetivo por producto (verbo infinitivo)
 *  - semana_sugerida 1-2 → banco del 1er semestre · 3-4 → del 2°
 * Devuelve { etapas: [{ objetivoProducto, contenido, tiempo, actividades,
 * resultados }] } o null si no hay catálogo.
 */
/**
 * Área del PLAN ANUAL TRIMESTRALIZADO de Discapacidad Auditiva (Guía 2026,
 * 1.4). Doble fuente:
 *  - Comunicación y Lenguajes → banco específico de personas sordas
 *    (nivel='Especial', eje_articulador = etapa educativa; titulo con prefijo
 *    LSB / Castellano escrito (L2); descripcion = orientación metodológica) +
 *    objetivo holístico del trimestre en cat_objetivos_aprendizaje.
 *  - Demás áreas → catálogo REGULAR del Currículo Base (nivelCatalogo =
 *    'Primaria' | 'Inicial'), con actividades tomadas de los momentos
 *    formativos y la adecuación bilingüe-bicultural.
 * Devuelve { contenidos, objetivoHolistico, actividades } o null.
 */
export async function autoCompletarAreaAuditiva({ area, etapa, nivelCatalogo, grado, trimestre }) {
  await authReady
  if (area === 'Comunicación y Lenguajes') {
    const [contRes, objRes] = await Promise.all([
      supabase
        .from('cat_contenidos')
        .select('titulo, descripcion, semana_sugerida')
        .eq('nivel', 'Especial')
        .eq('area', area)
        .eq('grado', grado)
        .eq('trimestre', trimestre)
        .eq('eje_articulador', etapa)
        .order('semana_sugerida', { ascending: true, nullsFirst: false }),
      supabase
        .from('cat_objetivos_aprendizaje')
        .select('texto')
        .eq('nivel', 'Especial')
        .eq('area', area)
        .eq('grado', grado)
        .eq('trimestre', trimestre)
        // notas = etapa educativa (Inicial y Primaria comparten grados 1°-2°)
        .eq('notas', etapa)
        .limit(1),
    ])
    if (contRes.error) throw contRes.error
    const temas = contRes.data ?? []
    if (temas.length === 0) return null
    return {
      contenidos: temas.map((t) => t.titulo).filter(Boolean).join('\n'),
      objetivoHolistico: objRes.data?.[0]?.texto ?? '',
      actividades: temas
        .map((t) => t.descripcion?.trim())
        .filter(Boolean)
        .join('\n'),
    }
  }

  const ctx = { nivel: nivelCatalogo, area, grado, trimestre }
  const [contenidos, holistico] = await Promise.all([
    fetchContenidos(ctx),
    fetchObjetivoHolistico(ctx),
  ])
  if (contenidos.length === 0) return null
  const ejes = [...new Set(contenidos.map((c) => c.eje_articulador).filter(Boolean))]
  const textoContenidos =
    contenidos.map((c) => c.titulo).join('\n') +
    (ejes.length ? `\nEjes articuladores: ${ejes.join(' · ')}` : '')
  const { data: momentos } = await supabase
    .from('cat_momentos_formativos')
    // `*` para no depender de que ya exista `created_by` (migración 2026-10-20).
    .select('*')
    .in('contenido_id', contenidos.map((c) => c.id))
    .limit(30)
  const actividades = [
    // Sólo los oficiales: los de la secuencia de un maestro no son del catálogo.
    ...(momentos ?? [])
      .filter((m) => !m.created_by)
      .slice(0, 6)
      .map((m) => m.texto),
    'Adecuación bilingüe-bicultural: todas las actividades se desarrollan con apoyos visuales, LSB y textuado del aula (imagen-seña-palabra).',
  ].join('\n')
  return {
    contenidos: textoContenidos,
    objetivoHolistico: holistico?.texto ?? '',
    actividades,
  }
}

export async function autoCompletarEtapasVisual({ area, programa, semestre }) {
  await authReady
  const { data, error } = await supabase
    .from('cat_contenidos')
    .select('titulo, descripcion, notas, semana_sugerida')
    .eq('nivel', 'Especial')
    .eq('area', area)
    .eq('grado', 'Único')
    .eq('eje_articulador', programa)
    .order('semana_sugerida', { ascending: true, nullsFirst: false })
  if (error) throw error
  let temas = data ?? []
  if (temas.length === 0) return null
  const delSemestre = temas.filter((t) =>
    Number(semestre) === 2 ? t.semana_sugerida >= 3 : t.semana_sugerida <= 2,
  )
  if (delSemestre.length > 0) temas = delSemestre
  return {
    etapas: temas.map((t) => ({
      objetivoProducto: t.notas?.trim() ?? '',
      contenido: t.titulo,
      tiempo: '', // el maestro anota inicio y fin (la etapa no excede 60 días)
      actividades: t.descripcion?.trim() ?? '',
      resultados: '',
    })),
  }
}
