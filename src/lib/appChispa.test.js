import { describe, expect, it } from 'vitest'
import {
  NOVEDADES_CHISPA,
  esIOS,
  instalarMasTarde,
  marcarNovedadVista,
  novedadPorMostrar,
  ofrecerInstalarAhora,
} from './appChispa.js'

const almacen = (inicial = {}) => {
  const d = { ...inicial }
  return {
    getItem: (k) => (k in d ? d[k] : null),
    setItem: (k, v) => (d[k] = String(v)),
    key: (i) => Object.keys(d)[i] ?? null,
    get length() {
      return Object.keys(d).length
    },
  }
}

describe('aviso «¡CHISPA se actualizó!»', () => {
  const lista = [{ id: '2026-12-20', titulo: 'Nuevo', puntos: ['a'] }, { id: '2026-12-17' }]

  it('quien ya jugaba en este celular ve lo nuevo una sola vez', () => {
    const a = almacen({ 'familia-ultimo-hijo': 'x', 'chispa-novedades-vistas': '2026-12-17' })
    expect(novedadPorMostrar(a, lista)?.id).toBe('2026-12-20')
    marcarNovedadVista('2026-12-20', a)
    expect(novedadPorMostrar(a, lista)).toBeNull()
  })

  it('la familia que ya jugaba antes de que existiera el aviso también se entera', () => {
    expect(novedadPorMostrar(almacen({ 'aldea-casa': '1' }), lista)?.id).toBe('2026-12-20')
  })

  it('quien llega por primera vez no recibe «se actualizó»', () => {
    const a = almacen()
    expect(novedadPorMostrar(a, lista)).toBeNull()
    expect(novedadPorMostrar(a, lista)).toBeNull()
  })

  it('las novedades van de la más nueva a la más vieja, con ids distintos', () => {
    const ids = NOVEDADES_CHISPA.map((n) => n.id)
    expect(new Set(ids).size).toBe(ids.length)
    expect([...ids].sort().reverse()).toEqual(ids)
    for (const n of NOVEDADES_CHISPA) {
      expect(n.titulo).toBeTruthy()
      expect(n.puntos.length).toBeGreaterThan(0)
    }
  })
})

describe('«Instala CHISPA»', () => {
  it('«Ahora no» lo guarda por una semana', () => {
    const a = almacen()
    const hoy = Date.UTC(2026, 11, 17)
    expect(ofrecerInstalarAhora(a, hoy)).toBe(true)
    instalarMasTarde(a, hoy)
    expect(ofrecerInstalarAhora(a, hoy + 3 * 864e5)).toBe(false)
    expect(ofrecerInstalarAhora(a, hoy + 8 * 864e5)).toBe(true)
  })

  it('reconoce iPhone y iPad (no tienen botón de instalar)', () => {
    expect(esIOS({ userAgent: 'Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X)' })).toBe(
      true,
    )
    expect(esIOS({ userAgent: 'Mozilla/5.0 (Macintosh; Intel Mac OS X)', maxTouchPoints: 5 })).toBe(
      true,
    )
    expect(esIOS({ userAgent: 'Mozilla/5.0 (Linux; Android 14)' })).toBe(false)
  })
})
