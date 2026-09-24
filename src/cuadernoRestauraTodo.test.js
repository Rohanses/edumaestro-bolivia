import { readFileSync } from 'node:fs'
import { describe, expect, it } from 'vitest'
import { CAMPOS } from './lib/cuadernoPaquete.js'

/**
 * TODO LO QUE SUBE A LA CUENTA TIENE QUE VOLVER.
 *
 * POR QUÉ ESTA PRUEBA. Hasta el 24-09-2026 las notas se subían a la cuenta pero
 * `aplicarCuaderno` no las restauraba: en el otro equipo el cuaderno quedaba
 * sin notas y, al guardarse, las borraba también de la cuenta. Nadie lo notó
 * porque cada pieza, por separado, funcionaba. Esta prueba lee la página y
 * exige que cada campo del paquete se use al aplicar un cuaderno que vuelve.
 */
describe('el cuaderno que vuelve de la cuenta', () => {
  const fuente = readFileSync(new URL('./pages/CuadernoPedagogico.jsx', import.meta.url), 'utf8')
  const inicio = fuente.indexOf('const aplicarCuaderno = useCallback(')
  const bloque = fuente.slice(inicio, fuente.indexOf('[toast]', inicio))

  it('existe aplicarCuaderno', () => {
    expect(inicio).toBeGreaterThan(-1)
  })

  for (const campo of CAMPOS) {
    it(`restaura «${campo}»`, () => {
      expect(bloque).toContain(`estado.${campo}`)
    })
  }
})
