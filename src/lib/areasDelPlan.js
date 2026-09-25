/**
 * Las áreas de un PDC guardado, venga de donde venga.
 *
 * `pdcs.pdc_areas` tiene dos formas: un arreglo (PDC regular) o un objeto con
 * las áreas bajo `multigrado`, `modular` o `especial`. Y los PDC más viejos
 * guardaban una sola área en columnas sueltas. El cuaderno lee las tres.
 */
export function areasDelPlan(pdc) {
  if (!pdc) return []
  if (Array.isArray(pdc.pdc_areas)) return pdc.pdc_areas
  // Las modalidades conservan su payload bajo una raíz identificada.
  const nested = pdc.pdc_areas?.multigrado || pdc.pdc_areas?.modular || pdc.pdc_areas?.especial
  if (Array.isArray(nested?.areas)) return nested.areas
  return [
    {
      area: pdc.area,
      semanas: pdc.semanas || [],
      objetivoAprendizaje: pdc.objetivo_aprendizaje || '',
      criterios: pdc.criterios || {},
    },
  ]
}
