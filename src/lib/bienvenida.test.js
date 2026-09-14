// @vitest-environment node
import { describe, it, expect } from 'vitest'
import fs from 'node:fs'
import path from 'node:path'
import { COSTO_MAXIMO_PDC, CREDITOS_BIENVENIDA } from './planes.js'

const MIGRACIONES = path.resolve('supabase/migrations')

describe('los créditos de bienvenida', () => {
  it('alcanzan para probar un PDC completo de cualquier nivel (Inicial y Primaria cuestan hasta 4)', () => {
    expect(CREDITOS_BIENVENIDA).toBeGreaterThanOrEqual(COSTO_MAXIMO_PDC)
  })

  it('la base regala lo mismo que anuncia la app', () => {
    // La última migración que redefine handle_new_user es la vigente.
    const ultima = fs
      .readdirSync(MIGRACIONES)
      .filter((f) => f.endsWith('.sql'))
      .sort()
      .filter((f) => /CREATE OR REPLACE FUNCTION public\.handle_new_user\(\)/.test(fs.readFileSync(path.join(MIGRACIONES, f), 'utf8')))
      .at(-1)
    const sql = fs.readFileSync(path.join(MIGRACIONES, ultima), 'utf8')
    expect(sql).toMatch(new RegExp(`v_creditos := ${CREDITOS_BIENVENIDA};`))
  })

  it('ningún texto sigue prometiendo los 2 créditos de antes', () => {
    const raiz = path.resolve('.')
    const archivos = [
      'index.html',
      'src/pages/Landing.jsx',
      'src/pages/Register.jsx',
      'src/pages/Suscripcion.jsx',
      'src/lib/referidosQueries.js',
      ...fs.readdirSync(path.join(raiz, 'public/guias')).map((g) => `public/guias/${g}/index.html`),
    ]
    for (const f of archivos) {
      expect(fs.readFileSync(path.join(raiz, f), 'utf8'), f).not.toMatch(/\b2 créditos (gratis|de regalo)/)
    }
  })
})
