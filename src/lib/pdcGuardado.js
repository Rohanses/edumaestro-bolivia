// Lo que se hace con un PDC ya guardado (fila de `pdcs`): pasarlo al formato
// del generador y volver a descargarlo. Vivía en pages/Dashboard.jsx y por eso
// compartir por WhatsApp o el Historial arrastraban la página de Inicio entera.
import { orientacionDe } from './formatoPreferido.js'
import { formatoGuardadoAlDocumento } from './formatoGuardado.js'

// Convierte un PDC guardado (fila de la tabla `pdcs`) al formato que espera el
// generador de .docx. Reutilizado por la descarga y por el compartir por WhatsApp.
export async function pdcGuardadoAFormato(pdc) {
  // Carga diferida: `docx` (la dependencia más pesada) solo se carga al exportar.
  const { parsePDC } = await import('./docxGenerator.js')
  const parseado =
    pdc.semanas && pdc.criterios
      ? {
          semanas: pdc.semanas,
          criterios: pdc.criterios,
          objetivoAprendizaje: pdc.objetivo_aprendizaje,
        }
      : parsePDC(pdc.texto_generado || '')
  return {
    ...pdc,
    objetivoAprendizaje: parseado.objetivoAprendizaje || pdc.objetivo_aprendizaje,
    objetivoHolistico: parseado.objetivoHolistico,
    semanas: parseado.semanas,
    criterios: parseado.criterios,
    // `pdc_areas` es como se llama la columna, pero el generador lee `areas`:
    // sin este puente, un PDC de varias áreas —los de Inicial traen cuatro
    // campos— se re-descargaba con UNA sola tabla, la de los campos planos.
    ...(Array.isArray(pdc.pdc_areas) && pdc.pdc_areas.length > 0 ? { areas: pdc.pdc_areas } : {}),
    // El formato elegido y lo que sólo él calcula. Va al final para que mande
    // sobre lo de arriba: es lo que el maestro vio en la vista previa.
    ...formatoGuardadoAlDocumento(pdc.formato_salida),
    // El formato de hoja de la cuenta manda sobre el guardado en el PDC: así
    // todos salen iguales (05-10-2026). Sin preferencia, el del PDC.
    orientacion: orientacionDe(pdc),
  }
}

export async function descargarPDCGuardado(pdc) {
  // Los niveles con formato propio guardan su payload completo en `pdc_areas`
  // bajo su clave y usan su propio generador (parrillas A4 apaisado). El resto
  // pasa por el generador estándar.
  if (pdc.nivel === 'Especial' && pdc.pdc_areas?.especial) {
    const { generarYDescargarDocxEspecial } = await import('./docxGeneratorEspecial.js')
    return generarYDescargarDocxEspecial(pdc.pdc_areas.especial)
  }
  if (pdc.nivel === 'Modular' && pdc.pdc_areas?.modular) {
    const { generarYDescargarDocxModular } = await import('./docxGeneratorModular.js')
    return generarYDescargarDocxModular(pdc.pdc_areas.modular)
  }
  if (pdc.nivel === 'CEA' && pdc.pdc_areas?.cea_semestral) {
    const { generarYDescargarDocxCEASemestral } = await import('./docxCEASemestral.js')
    return generarYDescargarDocxCEASemestral(pdc.pdc_areas.cea_semestral)
  }
  if (pdc.nivel === 'Multigrado' && pdc.pdc_areas?.multigrado) {
    const { generarYDescargarDocxMultigrado } = await import('./docxGeneratorMultigrado.js')
    return generarYDescargarDocxMultigrado(pdc.pdc_areas.multigrado)
  }
  const { generarYDescargarDocx } = await import('./docxGenerator.js')
  return generarYDescargarDocx(await pdcGuardadoAFormato(pdc))
}
