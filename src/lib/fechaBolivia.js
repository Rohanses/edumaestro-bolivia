// «Hoy» en Bolivia (UTC-4, sin horario de verano). `toISOString()` da la fecha
// de Greenwich: desde las 20:00 de Bolivia ya es mañana, y un plan que vence el
// 31-12 se cerraba a las 8 de la noche de ese día (revisión del 14-12-2026).
// Sin importar supabase: así lo prueba vitest en Node 20 (ver CLAUDE.md).

const DESFASE_BOLIVIA = 4 * 60 * 60 * 1000

/** La fecha de hoy en Bolivia como 'AAAA-MM-DD'. */
export function hoyEnBolivia(ahora = Date.now()) {
  const ms = ahora instanceof Date ? ahora.getTime() : Number(ahora)
  return new Date(ms - DESFASE_BOLIVIA).toISOString().slice(0, 10)
}
