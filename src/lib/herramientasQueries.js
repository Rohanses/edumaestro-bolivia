import { supabase } from './supabase.js'

/**
 * Cobra `cantidad` créditos al usuario autenticado de forma atómica en el
 * servidor. El descuento lo hace la función `gastar_creditos` (SECURITY
 * DEFINER), que fija `app.gasto_credito` para saltar el trigger que protege
 * los créditos y descuenta solo si hay saldo suficiente.
 *
 * Lanza un Error con mensaje 'sin_creditos' si el saldo no alcanza, para que
 * la UI lo distinga de un fallo de red.
 *
 * @param {number} cantidad  Créditos a descontar (p. ej. 5).
 * @param {string} concepto  Etiqueta para métricas (p. ej. 'cuaderno').
 * @returns {Promise<number>} Créditos restantes tras el cobro.
 */
export async function gastarCreditos(cantidad, concepto) {
  const { data, error } = await supabase.rpc('gastar_creditos', {
    p_cantidad: cantidad,
    p_concepto: concepto,
  })
  if (error) throw new Error(error.message)
  return data
}
