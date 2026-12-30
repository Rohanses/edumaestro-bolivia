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
  leer('2026-12-24-direccion-base.sql') +
  leer('2026-12-24-direccion-licencias-conducta.sql') +
  leer('2026-12-30-colegio-sie-invitaciones.sql') +
  leer('2026-12-30-docente-sus-cursos.sql')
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

describe('colegio por SIE e invitaciones (datos por colegio, paso 3)', () => {
  const sie = leer('2026-12-30-colegio-sie-invitaciones.sql')
  it('nadie inserta códigos a mano: sólo la función del director', () => {
    expect(sie).not.toMatch(/CREATE POLICY \w+ ON public\.direccion_invitaciones FOR (INSERT|ALL)/)
    expect(sie).toMatch(/REVOKE INSERT, DELETE ON public\.direccion_invitaciones/)
  })
  it('no se invita a otro director', () => {
    expect(sie).toMatch(/rol IN \('secretaria','regente','portero','docente'\)/)
  })
  it('buscar por SIE no dice quién es el director', () => {
    const f = sie.slice(
      sie.indexOf('FUNCTION public.colegio_por_sie'),
      sie.indexOf('REVOKE ALL ON FUNCTION public.colegio_por_sie'),
    )
    expect(f).not.toMatch(/RETURNS TABLE \([^)]*director_id/)
  })
})

describe('el docente ve sólo sus cursos (datos por colegio, paso 4)', () => {
  const sql4 = leer('2026-12-30-docente-sus-cursos.sql')
  it('no abre la tabla de estudiantes al docente: lee por la función, sin RUDE', () => {
    expect(sql4).not.toMatch(/CREATE POLICY \w+ ON public\.direccion_estudiantes/)
    const f = sql4.slice(sql4.indexOf('FUNCTION public.direccion_mis_estudiantes'))
    expect(f.slice(0, f.indexOf('$$;'))).not.toMatch(/rude/i)
  })
  it('el docente no se asigna cursos: sólo dirección y secretaría', () => {
    const p = sql4.slice(sql4.indexOf('CREATE POLICY asignar'))
    expect(p.slice(0, p.indexOf(';'))).toMatch(/ARRAY\['director','secretaria'\]/)
  })
})
