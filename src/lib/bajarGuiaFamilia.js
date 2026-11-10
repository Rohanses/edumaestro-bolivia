import { APRENDIZAJES } from './familiaAprendizajesIndice.js'
import { actividadDeAprendizaje, cargarActividadesAprendizaje } from './familiaHijos.js'
import { guiaPrimaria, nombreArchivoGuia } from './guiaFamilia.js'

/**
 * Baja la guía del grado en PDF sin abrir la pantalla de la guía: la usa el
 * regalo del final del recorrido (dueño, 10-11-2026). Carga antes las
 * actividades del curso porque guiaPrimaria las lee del caché.
 */
export async function bajarGuiaPrimaria(hijo) {
  const primero = APRENDIZAJES.find((a) => a.nivel === 'Primaria' && a.grado === Number(hijo.grado))
  await cargarActividadesAprendizaje(primero?.id).catch(() => {})
  const guia = guiaPrimaria(hijo.grado, actividadDeAprendizaje)
  const [{ guiaFamiliaPdf }, { descargarPdf }] = await Promise.all([
    import('./guiaFamiliaPdf.js'),
    import('./descargarArchivo.js'),
  ])
  descargarPdf(guiaFamiliaPdf(guia, { apodo: hijo.apodo }), nombreArchivoGuia(guia, hijo.apodo))
}
