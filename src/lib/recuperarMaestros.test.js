import { describe, expect, it } from 'vitest'
import {
  MOTIVOS,
  agruparPorMotivo,
  enlaceRecuperar,
  mensajeRecuperar,
  primerNombre,
} from './recuperarMaestros.js'

describe('recuperar maestros', () => {
  it('saluda por el primer nombre y nunca con un nombre vacío', () => {
    expect(primerNombre('María Elena Quispe')).toBe('María')
    expect(primerNombre('   ')).toBe('colega')
    expect(primerNombre(null)).toBe('colega')
  })

  it('cada motivo tiene su propio mensaje, con una sola cosa que hacer', () => {
    const textos = MOTIVOS.map((m) =>
      mensajeRecuperar({ motivo: m.clave, nombre_completo: 'Ana Mamani', pdcs_total: 5 }),
    )
    expect(new Set(textos).size).toBe(MOTIVOS.length)
    for (const t of textos) {
      expect(t).toMatch(/^¡Hola, profe Ana!/)
      expect(t).toContain('pdcfaster.com')
    }
    expect(textos[1]).toMatch(/cargó a sus estudiantes/)
    expect(textos[2]).toMatch(/primer PDC/)
  })

  it('a quien compró le recuerda sus créditos sólo si le quedan', () => {
    const con = mensajeRecuperar({ motivo: 'compro_se_fue', nombre_completo: 'Luis', creditos: 7 })
    const sin = mensajeRecuperar({ motivo: 'compro_se_fue', nombre_completo: 'Luis', creditos: 0 })
    expect(con).toContain('⚡ 7 créditos')
    expect(sin).not.toContain('créditos guardados')
  })

  it('con número local abre el chat del maestro con el 591 delante', () => {
    const wa = enlaceRecuperar({ motivo: 'sin_primer_pdc', telefono: '7123 4567' })
    expect(wa.conNumero).toBe(true)
    expect(wa.href.startsWith('https://wa.me/59171234567?text=')).toBe(true)
  })

  it('sin número abre WhatsApp para elegir el chat, nunca un enlace roto', () => {
    const wa = enlaceRecuperar({ motivo: 'sin_primer_pdc', telefono: '' })
    expect(wa.conNumero).toBe(false)
    expect(wa.href.startsWith('https://wa.me/?text=')).toBe(true)
  })

  it('agrupa en el orden de prioridad y no muestra grupos vacíos', () => {
    const g = agruparPorMotivo([
      { id: 1, motivo: 'dejo_los_pdc' },
      { id: 2, motivo: 'compro_se_fue' },
      { id: 3, motivo: 'compro_se_fue' },
    ])
    expect(g.map((x) => x.clave)).toEqual(['compro_se_fue', 'dejo_los_pdc'])
    expect(g[0].filas).toHaveLength(2)
    expect(agruparPorMotivo(undefined)).toEqual([])
  })
})
