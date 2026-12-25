import { readFileSync } from 'node:fs'
import { describe, expect, it } from 'vitest'

/**
 * Guardia de la migración del módulo Dirección: datos de menores. Cada tabla
 * nueva tiene que llevar ue_id y RLS activado; si alguien suma una tabla y se
 * olvida, este test lo frena antes de llegar a la base.
 * (Las reglas mismas se prueban en Postgres: scripts/probar-sql-direccion.sh.)
 */
const leer = (n) =>
  readFileSync(new URL(`../../../supabase/migrations/${n}`, import.meta.url), 'utf8')
const sql =
  leer('2026-12-24-direccion-base.sql') + leer('2026-12-24-direccion-licencias-conducta.sql')
const tablas = [
  ...sql.matchAll(/CREATE TABLE IF NOT EXISTS public\.(direccion_\w+) \(([\s\S]*?)\n\);/g),
]

describe('migración del módulo Dirección', () => {
  it('crea las tablas de las partes 1 y 2', () => {
    expect(tablas.length).toBeGreaterThanOrEqual(17)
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

describe('salud y conducta reservadas', () => {
  it('la secretaría y el portero no aparecen en la lectura de conducta', () => {
    const ver = sql.slice(sql.indexOf('CREATE POLICY ver ON public.direccion_conducta_registros'))
    const politica = ver.slice(0, ver.indexOf(';'))
    expect(politica).not.toMatch(/secretaria|portero/)
  })
  it('los certificados los ve sólo el director', () => {
    const adj = sql.slice(
      sql.indexOf('CREATE POLICY director ON public.direccion_licencia_adjuntos'),
    )
    expect(adj.slice(0, adj.indexOf(';'))).toMatch(/ARRAY\['director'\]\)/)
  })
})
