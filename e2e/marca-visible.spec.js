import { test, expect } from '@playwright/test'
import { exigirCredenciales } from './credenciales.js'
import { login } from './sesion.js'

/**
 * LA MARCA SE VE UNA VEZ DENTRO, TAMBIÉN EN EL CELULAR.
 *
 * POR QUÉ ESTA PRUEBA. El usuario lo dijo el 23-09-2026: «sigue solamente en el
 * área de registro y pantalla de bienvenida, pero una vez accedes no hay nada».
 * Tenía razón: el logo vivía en la barra lateral, que es `hidden md:flex`, así
 * que en el celular —donde entra la mayoría de sus maestros— no aparecía en
 * NINGUNA pantalla de la app. Se arregló poniéndolo en la tira de arriba, la
 * única que se ve siempre.
 *
 * Un fallo así no lo caza ninguna prueba de las de antes: la app funciona
 * perfectamente sin logo. Por eso va una propia, y toma captura para poder
 * MIRARLO, que es como se descubrió el problema.
 */
exigirCredenciales()

test.describe('la marca dentro de la app', () => {
  test('se ve en el celular, en la tira de arriba', async ({ page }, testInfo) => {
    await page.setViewportSize({ width: 360, height: 640 })
    await login(page)

    // El logo va dentro de la tira pegada arriba, la que también lleva el saldo.
    const tira = page.locator('div.sticky.top-0').first()
    await expect(tira).toBeVisible()
    const marca = tira.getByText('PDCFast', { exact: false })
    await expect(marca).toBeVisible()
    await expect(marca).toBeInViewport()

    await page.screenshot({ path: testInfo.outputPath('celular-dentro.png') })
  })

  test('se ve en la computadora, en la barra lateral', async ({ page }, testInfo) => {
    await page.setViewportSize({ width: 1280, height: 800 })
    await login(page)

    const lateral = page.locator('aside')
    await expect(lateral).toBeVisible()
    await expect(lateral.getByText('PDCFast', { exact: false })).toBeVisible()

    await page.screenshot({ path: testInfo.outputPath('computadora-dentro.png') })
  })
})
