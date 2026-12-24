import { readFileSync } from 'node:fs'
import { describe, expect, it } from 'vitest'

/**
 * Guardia de la migración del módulo Dirección: datos de menores. Cada tabla
 * nueva tiene que llevar ue_id y RLS activado; si alguien suma una tabla y se
 * olvida, este test lo frena antes de llegar a la base.
 * (Las reglas mismas se prueban en Postgres: scripts/probar-sql-direccion.sh.)
 */
const sql = readFileSync(
  new URL('../../../supabase/migrations/2026-12-24-direccion-base.sql', import.meta.url),
  'utf8',
)
const tablas = [
  ...sql.matchAll(/CREATE TABLE IF NOT EXISTS public\.(direccion_\w+) \(([\s\S]*?)\n\);/g),
]

describe('migración del módulo Dirección', () => {
  it('crea las tablas del paso 1', () => {
    expect(tablas.length).toBeGreaterThanOrEqual(12)
  })
  it.each(tablas.map((t) => [t[1], t[2]]))('%s lleva ue_id y RLS', (nombre, cuerpo) => {
    expect(cuerpo).toMatch(/\bue_id\b/)
    expect(sql).toMatch(new RegExp(`ALTER TABLE public\\.${nombre}\\s+ENABLE ROW LEVEL SECURITY`))
  })
  it('el padrón de la puerta nunca devuelve el RUDE', () => {
    const padron = sql.slice(
      sql.indexOf('FUNCTION public.direccion_padron_puerta'),
      sql.indexOf('GRANT EXECUTE ON FUNCTION public.direccion_padron_puerta'),
    )
    expect(padron).not.toMatch(/rude/i)
  })
})
