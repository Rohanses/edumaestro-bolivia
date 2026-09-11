import { test, expect } from '@playwright/test'
test('muestra porcentajes verificables y guías visuales para los 18 ejercicios', async ({
  page,
}, testInfo) => {
  await page.goto('/e2e/seguimiento-harness.html')
  await page.getByRole('button', { name: 'Incorporar estudiantes', exact: true }).click()
  await page
    .getByLabel('Cargar Excel, CSV, PDF o Word (.docx)')
    .setInputFiles({
      name: 'lista.csv',
      mimeType: 'text/csv',
      buffer: Buffer.from('Nombre completo,Curso\nAna Ejemplo,4 A'),
    })
  await page.getByRole('button', { name: 'Confirmar e incorporar 1 estudiantes' }).click()
  await page.getByRole('button', { name: 'Hoy', exact: true }).click()
  await page.getByRole('button', { name: /Conocer el punto de partida/ }).click()
  const chart = page.getByRole('region', { name: 'Avance y distribución de esta evaluación' })
  await expect(chart.getByText('0 de 6', { exact: true })).toBeVisible()
  await page
    .locator('fieldset')
    .first()
    .getByRole('radio', { name: /Realiza lo acordado/ })
    .check()
  await expect(chart.getByText('1 de 6', { exact: true })).toBeVisible()
  await expect(chart.getByText('17%', { exact: true }).first()).toBeVisible()
  await page
    .locator('fieldset')
    .nth(1)
    .getByRole('radio', { name: /No observado/ })
    .check()
  await expect(chart.getByText('2 de 6', { exact: true })).toBeVisible()
  await chart.screenshot({ path: testInfo.outputPath('distribucion.png') })
  await page.getByRole('button', { name: 'Descartar cambios sin guardar' }).click()
  for (const [motor, count] of [
    ['gruesa', 6],
    ['fina', 3],
    ['equilibrio', 3],
    ['espacio', 3],
    ['bilateral', 3],
  ]) {
    await page.getByLabel('Prueba educativa').selectOption(motor)
    await expect(page.getByRole('img', { name: /Esquema de/ })).toHaveCount(count)
    for (let i = 0; i < count; i++) {
      await page
        .locator('.aula-exercise-guide')
        .nth(i)
        .screenshot({ path: testInfo.outputPath(motor + '-' + i + '.png') })
    }
  }
  await page.setViewportSize({ width: 390, height: 844 })
  await page.getByLabel('Prueba educativa').selectOption('gruesa')
  await page
    .locator('.aula-exercise-guide')
    .first()
    .screenshot({ path: testInfo.outputPath('guia-movil.png') })
  await chart.screenshot({ path: testInfo.outputPath('grafico-movil.png') })
  expect(await page.evaluate(() => document.documentElement.scrollWidth <= innerWidth)).toBe(true)
})
