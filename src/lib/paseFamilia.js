// Pase familia (dueño, 31-10-2026): por tiempo y por cada hijo registrado,
// 3 días de prueba. Desde el 06-11-2026 se paga con CRÉDITOS (dueño): 5 la
// semana, 10 el mes. El padre recarga con el mismo QR que los maestros.
// Sin importar supabase: así lo prueba vitest en Node 20 (ver CLAUDE.md).
//
// LOS PRECIOS VIVEN EN DOS LUGARES que deben coincidir: aquí y
// `pase_familia_dias()` (2026-10-31-pase-familia.sql) y
// `pase_familia_creditos()` (2026-11-06-pase-familia-creditos.sql).

export const PLANES_PASE = {
  semana: { creditos: 5, dias: 7, nombre: '1 semana' },
  mes: { creditos: 10, dias: 30, nombre: '1 mes' },
}
export const DIAS_PRUEBA = 3
// Los hijos que ya estaban registrados empiezan su prueba el día del estreno:
// nadie se encuentra un candado de un día para otro.
export const ESTRENO_PASE = Date.parse('2026-11-01T04:00:00Z') // 00:00 en Bolivia

const DIA = 24 * 60 * 60 * 1000
const diasQueFaltan = (hasta, ahora) => Math.max(1, Math.ceil((hasta - ahora) / DIA))

/**
 * En qué está el pase de un hijo: 'pase' (pagado y vigente), 'prueba',
 * 'cerrado' o 'abierto'.
 *
 * 'abierto' es cuando la base todavía no tiene la columna `pase_hasta` (el
 * frontend sale antes que la migración) o el hijo no tiene fecha de alta: un
 * candado que no podemos comprobar castiga a quien no debe.
 *
 * Con `admin: true` siempre 'abierto': el administrador prueba sin pagar.
 */
export function estadoPaseHijo(hijo, ahora = Date.now(), { admin = false } = {}) {
  if (admin) return { estado: 'abierto' }
  if (!hijo || !('pase_hasta' in hijo) || !hijo.creado) return { estado: 'abierto' }
  const pase = hijo.pase_hasta ? Date.parse(hijo.pase_hasta) : 0
  if (pase > ahora) return { estado: 'pase', dias: diasQueFaltan(pase, ahora), hasta: pase }
  const inicio = Math.max(Date.parse(hijo.creado), ESTRENO_PASE)
  const fin = inicio + DIAS_PRUEBA * DIA
  if (fin > ahora) return { estado: 'prueba', dias: diasQueFaltan(fin, ahora), hasta: fin }
  return { estado: 'cerrado', vencio: pase || null }
}

/**
 * Lo que juega gratis siempre: el primero CON JUEGO de cada materia. Así la
 * familia prueba un juego de verdad en cada una aunque el pase haya vencido.
 */
export function gratisPorMateria(lista) {
  const gratis = new Set()
  const vistas = new Set()
  for (const a of lista) {
    const area = a.area ?? 'todo'
    if (a.modo !== 'juego' || vistas.has(area)) continue
    vistas.add(area)
    gratis.add(a.id)
  }
  return gratis
}

/** ¿Este juego necesita el pase? Lo de casa nunca: eso es la Estrategia misma. */
export function juegoConCandado(estado, a, gratis) {
  return estado === 'cerrado' && a.modo === 'juego' && !gratis.has(a.id)
}
