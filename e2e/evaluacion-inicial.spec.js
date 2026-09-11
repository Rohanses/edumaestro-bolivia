import { test, expect } from '@playwright/test'
async function estudiante(page) {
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
}
test('retoma una evaluación inicial y exporta resultados sin convertirlos en notas', async ({
  page,
}, testInfo) => {
  await estudiante(page)
  await page.getByRole('button', { name: /Conocer el punto de partida/ }).click()
  await page
    .getByLabel('Condiciones de aplicación')
    .fill('Patio despejado; demostración previa; señal visual')
  await page
    .locator('fieldset')
    .first()
    .getByRole('radio', { name: /Realiza lo acordado/ })
    .check()
  await page.getByRole('button', { name: 'Guardar borrador inicial' }).click()
  await expect(page.getByText('Borrador guardado. Puedes continuarlo después.')).toBeVisible()
  await page.reload()
  await page.getByRole('button', { name: /Conocer el punto de partida/ }).click()
  await page.getByText(/Retomar o consultar evaluaciones guardadas/).click()
  await page.getByRole('button', { name: /· Borrador/ }).click()
  await expect(
    page
      .locator('fieldset')
      .first()
      .getByRole('radio', { name: /Realiza lo acordado/ }),
  ).toBeChecked()
  await page.getByRole('button', { name: 'Finalizar evaluación inicial' }).click()
  await expect(page.getByRole('alert')).toContainText('cada ítem')
  const fields = page.locator('fieldset')
  for (let i = 1; i < (await fields.count()); i++)
    await fields
      .nth(i)
      .getByRole('radio', { name: /Realiza parte de la tarea/ })
      .check()
  await page.getByRole('button', { name: 'Finalizar evaluación inicial' }).click()
  await expect(
    page.getByText('Registro finalizado. Revisa el informe antes de compartirlo.'),
  ).toBeVisible()
  const downloading = page.waitForEvent('download')
  await page.getByRole('button', { name: 'Descargar informe inicial PDF' }).click()
  const download = await downloading
  expect(download.suggestedFilename()).toMatch(/^evaluacion-inicial-gruesa.*\.pdf$/)
  await download.saveAs(testInfo.outputPath('informe-inicial.pdf'))
  await page.setViewportSize({ width: 390, height: 844 })
  await page.screenshot({ path: testInfo.outputPath('evaluacion-movil.png'), fullPage: true })
  expect(await page.evaluate(() => document.documentElement.scrollWidth <= innerWidth)).toBe(true)
  await page.getByRole('button', { name: 'Cuaderno', exact: true }).click()
  await expect(page.getByRole('row', { name: /Ana Ejemplo/ })).toContainText('Pendiente')
})
test('programa tres PDC y muestra la actividad original de cada semana', async ({ page }) => {
  await estudiante(page)
  await page.getByRole('button', { name: /Organizar el trimestre/ }).click()
  for (let n = 1; n <= 3; n++) {
    const pdc = {
      area: 'Educación Física',
      semanas: Array.from({ length: 4 }, (_, i) => ({
        contenido: `Contenido plan ${n} semana ${i + 1}`,
        momentos: `Actividad plan ${n} semana ${i + 1}`,
      })),
    }
    await page
      .getByLabel('Importar PDC estructurado (.json)')
      .setInputFiles({
        name: `plan-${n}.json`,
        mimeType: 'application/json',
        buffer: Buffer.from(JSON.stringify(pdc)),
      })
    await page
      .getByLabel(`Plan ${n} del trimestre`, { exact: true })
      .selectOption({ label: `plan-${n}.json` })
  }
  await page.getByLabel('Fecha de la primera clase del trimestre').fill('2026-09-11')
  await page.getByRole('button', { name: 'Proponer calendario semanal' }).click()
  await expect(
    page.getByRole('heading', { name: 'Revisar 12 sesiones antes de guardar' }),
  ).toBeVisible()
  await page.getByRole('button', { name: 'Guardar calendario revisado' }).click()
  await expect(page.getByText(/Calendario guardado/)).toBeVisible()
  await page.getByLabel('Fecha de clase', { exact: true }).fill('2026-09-18')
  await page.getByRole('button', { name: 'Clase', exact: true }).click()
  await page.getByRole('button', { name: 'Continuar: actividad →' }).click()
  await expect(page.getByText('Actividad plan 1 semana 2', { exact: true })).toBeVisible()
  await page.getByLabel('Fecha de clase', { exact: true }).fill('2026-10-09')
  await expect(page.getByText('Actividad plan 2 semana 1', { exact: true })).toBeVisible()
})
