import { describe, expect, it } from 'vitest'
import { existsSync, readdirSync } from 'node:fs'
import { join } from 'node:path'
import { fileURLToPath } from 'node:url'
import {
  COSTO_PACK,
  GUIAS,
  PACKS,
  accionDescarga,
  hojasDe,
  miniaturaDe,
  motivoPack,
  packComprado,
  pdfDe,
} from './packsDidacticos.js'

const PUBLIC = fileURLToPath(new URL('../../public', import.meta.url))
const tiendita = PACKS.find((p) => p.id === 'tiendita')
const gratis = PACKS.find((p) => p.gratis && p.listo)
const pronto = { ...PACKS[0], listo: false }

describe('Packs didácticos: datos', () => {
  it('cada pack tiene su guía, con los cuatro momentos de los Planes 2023 en orden', () => {
    for (const p of PACKS) {
      const g = GUIAS[p.id]
      expect(g, p.id).toBeTruthy()
      expect(
        g.momentos.map((m) => m[0]),
        p.id,
      ).toEqual(['Práctica', 'Teoría', 'Valoración', 'Producción'])
      expect(g.pdc.length, p.id).toBeGreaterThan(20)
    }
  })

  // PR #31: lo del Art. 51 se rotuló como «Fortalecimiento». Un pack es una estrategia
  // metodológica del PDC, no la Estrategia Nacional de Fortalecimiento.
  it('ningún pack se presenta como fortalecimiento ni como adaptación curricular', () => {
    for (const p of PACKS) {
      const texto = JSON.stringify([p, GUIAS[p.id]]).toLowerCase()
      expect(texto, p.id).not.toMatch(/fortalec|adaptaci[oó]n curricular/)
    }
  })

  it('el pack de la llamita lleva el nombre que eligió el dueño', () => {
    expect(PACKS.find((p) => p.id === 'llama').titulo).toBe('La carrera de la llamita')
  })

  // El dueño pidió que la maestra elija: blanco y negro para colorear, o a colores.
  it('cada pack listo tiene sus dos PDF y una miniatura por hoja en cada versión', () => {
    for (const p of PACKS.filter((x) => x.listo)) {
      const hojas = hojasDe(p)
      expect(hojas[0]).toBe('Guía para la maestra')
      for (const color of [false, true]) {
        expect(existsSync(join(PUBLIC, pdfDe(p, color))), `${p.id} ${color}`).toBe(true)
        const carpeta = color ? 'hojas-color' : 'hojas'
        const minis = readdirSync(join(PUBLIC, 'packs', carpeta)).filter((f) =>
          new RegExp(`^${p.id}-\\d+\\.jpg$`).test(f),
        )
        expect(minis.length, `${p.id} ${carpeta}`).toBe(hojas.length)
        expect(existsSync(join(PUBLIC, miniaturaDe(p, hojas.length, color)))).toBe(true)
      }
      // La tarjeta del catálogo necesita su ilustración.
      expect(existsSync(join(PUBLIC, 'packs', `${p.dibujo}.jpg`)), p.id).toBe(true)
    }
  })

  it('las 20 estrategias del plan ya tienen su pack listo', () => {
    expect(PACKS).toHaveLength(20)
    expect(PACKS.every((p) => p.listo)).toBe(true)
    expect(new Set(PACKS.map((p) => p.id)).size).toBe(20)
  })

  it('el PDF a colores es otro archivo; el de colorear sigue en la ruta de siempre', () => {
    expect(pdfDe(tiendita)).toBe('/packs/pdf/tiendita.pdf')
    expect(pdfDe(tiendita, true)).toBe('/packs/pdf/tiendita-color.pdf')
  })
})

describe('Packs didácticos: descarga y cobro', () => {
  it('un pack gratis se baja sin cobrar, aunque no haya créditos', () => {
    expect(accionDescarga(gratis, { creditos: 0 })).toBe('bajar')
  })

  it('un pack de pago cobra si alcanza y manda a recargar si no', () => {
    expect(accionDescarga(tiendita, { creditos: COSTO_PACK })).toBe('cobrar')
    expect(accionDescarga(tiendita, { creditos: COSTO_PACK - 1 })).toBe('recargar')
  })

  it('volver a bajar un pack ya pagado no cobra otra vez', () => {
    expect(accionDescarga(tiendita, { creditos: 0, comprado: true })).toBe('bajar')
  })

  it('los planes ilimitados no pagan packs', () => {
    expect(accionDescarga(tiendita, { creditos: 0, ilimitado: true })).toBe('bajar')
  })

  it('un pack sin PDF todavía no se puede bajar', () => {
    expect(accionDescarga(pronto, { creditos: 99, ilimitado: true })).toBe('pronto')
  })

  it('reconoce la compra por el motivo del libro de créditos, solo si fue un cobro', () => {
    const motivo = motivoPack(tiendita)
    expect(packComprado(tiendita, [{ motivo, cantidad: -COSTO_PACK }])).toBe(true)
    expect(packComprado(tiendita, [{ motivo, cantidad: 4 }])).toBe(false)
    expect(packComprado(tiendita, [{ motivo: 'cuaderno', cantidad: -5 }])).toBe(false)
    expect(packComprado(tiendita, [])).toBe(false)
  })
})
