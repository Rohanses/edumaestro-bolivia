import { readFileSync } from 'node:fs'
import { describe, it, expect } from 'vitest'

/**
 * EL SERVICE WORKER NUEVO TIENE QUE ACTIVARSE SOLO. Esta prueba fija la lección
 * del 23-09-2026, que costó diez días de maestros viendo la app vieja.
 *
 * Con `registerType: 'prompt'` a secas, la versión nueva se instala y queda EN
 * ESPERA hasta que la app le manda la orden de tomar el mando. Pero esa orden la
 * manda código que viaja en la versión nueva: un equipo que no abrió la app desde
 * que se puso 'prompt' (13-09-2026) corre el código anterior, que espera otra
 * señal y nunca la manda. Ese equipo baja la versión nueva en cada visita, la
 * deja en la sala de espera y no la estrena NUNCA.
 *
 * `skipWaiting` lo arregla en el único lugar al que un equipo trabado llega: el
 * propio sw.js, que se vuelve a bajar siempre. Y `clientsClaim` tiene que seguir
 * apagado, o el service worker nuevo le arrebata el control a una pestaña abierta
 * y el maestro pierde el cuaderno o el PDC a medias.
 */
describe('el service worker se activa solo y no arrebata el control', () => {
  const config = readFileSync(new URL('../vite.config.js', import.meta.url), 'utf-8')

  it('lleva skipWaiting encendido: sin él, un equipo con la versión anterior no se actualiza jamás', () => {
    expect(config).toMatch(/skipWaiting:\s*true/)
  })

  it('lleva clientsClaim apagado: recargar a mitad del cuaderno cuesta trabajo y créditos', () => {
    expect(config).toMatch(/clientsClaim:\s*false/)
  })

  it('sigue en «prompt»: quién recarga y cuándo lo decide la app, no el navegador', () => {
    expect(config).toMatch(/registerType:\s*'prompt'/)
  })

  it('la versión se inyecta al compilar, para que el maestro pueda verla', () => {
    expect(config).toMatch(/__VERSION_APP__/)
  })

  it('los PDF de la aldea y de los packs no se contestan con la app (navigateFallbackDenylist)', () => {
    expect(config).toMatch(/navigateFallbackDenylist:[^\n]*aldea\|packs/)
  })
})
