import { existsSync } from 'node:fs'
import { describe, it, expect } from 'vitest'
import { ICONOS_3D, icono3d } from './iconos3d.js'

describe('íconos 3D en lugar de emojis', () => {
  it('cada dibujo de la tabla existe en public/', () => {
    for (const [emoji, ruta] of Object.entries(ICONOS_3D)) {
      expect(existsSync(new URL(`../../public${ruta}`, import.meta.url)), `${emoji} → ${ruta}`).toBe(true)
    }
  })

  it('reconoce el emoji con o sin el selector de variante', () => {
    expect(icono3d('🖨️')).toBe('/buho/ic-impresora.webp')
    expect(icono3d('🖨')).toBe('/buho/ic-impresora.webp')
  })

  it('lo que no está en la tabla se queda como emoji', () => {
    expect(icono3d('🦄')).toBeNull()
    expect(icono3d(undefined)).toBeNull()
  })
})
