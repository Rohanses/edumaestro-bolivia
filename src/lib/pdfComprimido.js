/**
 * Comprimir los PDF que se descargan (08-10-2026): sin compresión, el cuaderno
 * con PDC, guías, cuadernillo y evaluaciones de UN trimestre pesaba 35 MB, y
 * los maestros lo bajan con datos del celular. Comprimido: menos de 2 MB.
 *
 * En los tests no se comprime: varios leen el texto del PDF para comprobar lo
 * que imprime, y comprimido no se puede leer.
 */
export const COMPRIMIR = import.meta.env?.MODE !== 'test'
