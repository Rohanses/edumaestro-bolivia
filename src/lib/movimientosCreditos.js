// Sin importar supabase: así lo prueba vitest en Node 20 (ver CLAUDE.md).

const TITULOS = {
  consumo_pdc: 'Descargaste un PDC',
  consumo_cuaderno: 'Cuaderno pedagógico',
  consumo_pase: 'Pase familia',
  aprobacion_comprobante: 'Recarga aprobada',
  recarga_manual: 'Recarga de créditos',
  // Lo que entra al subir el comprobante, antes de que se confirme el pago.
  anticipo_comprobante: 'Recarga con QR',
  // Compra cargada a mano por el equipo después de un pago por WhatsApp.
  venta_directa: 'Compra de créditos',
  anulacion_comprobante: 'Recarga anulada',
  reverso: 'Movimiento corregido',
  ajuste: 'Ajuste de créditos',
  apertura: 'Saldo inicial',
}

/**
 * Cómo se lee un movimiento en la lista: qué fue y de qué.
 *
 * En los consumos de PDC el motivo ya dice qué documento fue
 * («PDC · Matemática · 4° · T3») y es lo que el maestro reconoce, así que va
 * de título. En el resto el motivo es una nota del admin: va debajo.
 */
export function describirMovimiento(m) {
  const motivo = (m?.motivo ?? '').trim()
  if (m?.tipo === 'consumo_pdc' && motivo) {
    return { titulo: motivo.replace(/\bT(\d)\b/, 'trimestre $1'), entra: false }
  }
  return {
    titulo: TITULOS[m?.tipo] ?? 'Movimiento de créditos',
    detalle: m?.tipo === 'apertura' ? '' : motivo,
    entra: Number(m?.cantidad) > 0,
  }
}
