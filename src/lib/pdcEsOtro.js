/**
 * La base rechaza «corregir» un PDC que cambió tanto que ya es otro
 * (trigger `pdcs_frenar_cambio_grande`, 04-11-2026): otro curso, otro N°, otra
 * materia, otro maestro o casi todos los contenidos nuevos. La app ya lo
 * decide antes (lib/identidadPDC.js) y en ese caso guarda aparte y cobra; si
 * igual llega aquí —un borrador viejo, sin la identidad completa— el editor
 * olvida la fila pagada y el siguiente intento lo guarda como PDC nuevo.
 */
export const MENSAJE_PDC_OTRO =
  'Cambiaste tanto este PDC que ya cuenta como otro. Vuelve a descargarlo: se guardará aparte en «Mis PDC» y usará sus créditos. El anterior queda como estaba.'

export const esPdcOtro = (e) =>
  e?.code === 'pdc_es_otro' || /pdc_es_otro/.test(String(e?.message ?? ''))

export function errorPdcOtro(original) {
  const e = new Error(MENSAJE_PDC_OTRO)
  e.code = 'pdc_es_otro'
  e.motivo = original?.details ?? null
  return e
}
