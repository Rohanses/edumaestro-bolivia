import { supabase, authReady } from './supabase.js'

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
export async function autoCompletarAreaEspecial({ area, grado, trimestre }) {
  await authReady
  let q = supabase
    .from('cat_contenidos')
    .select('titulo, descripcion, semana_sugerida')
    .eq('nivel', 'Especial')
    .eq('area', area)
    .eq('grado', grado)
    .order('semana_sugerida', { ascending: true, nullsFirst: false })
  // Los programas SIN periodos (grado='Único', p. ej. el Plan Semestral de
  // Dificultades en el Aprendizaje) usan el mismo banco todo el año.
  if (grado !== 'Único') q = q.eq('trimestre', trimestre)
  const { data, error } = await q
  if (error) throw error
  const temas = data ?? []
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
      .select('titulo, autor')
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
  const materiales = (recRes.data ?? [])
    .map((r) => (r.autor ? `${r.titulo} (${r.autor})` : r.titulo))
    .join('\n')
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
