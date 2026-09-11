import { test, expect } from '@playwright/test'
test('el docente aprueba un apoyo y conserva su revisión vinculada a la clase', async ({
  page,
}, testInfo) => {
  await page.goto('/e2e/seguimiento-harness.html')
  await page.getByRole('button', { name: 'Incorporar estudiantes', exact: true }).click()
  await page.getByLabel('Cargar Excel, CSV, PDF o Word (.docx)').setInputFiles({
    name: 'lista.csv',
    mimeType: 'text/csv',
    buffer: Buffer.from('Nombre completo,Curso\nAna Ejemplo,4 A'),
  })
  await page.getByRole('button', { name: 'Confirmar e incorporar 1 estudiantes' }).click()
  await page.getByRole('button', { name: 'Clase', exact: true }).click()
  await page.getByLabel('Fecha de clase', { exact: true }).fill('2026-09-18')
  await page.getByRole('button', { name: 'Continuar: actividad →' }).click()
  await page.getByLabel('Qué aprenderá el grupo').fill('Desplazarse con control')
  await page.getByLabel('Qué actividad haremos').fill('Recorrido de conos')
  await page.getByLabel('En qué me fijaré').fill('Cómo se detiene')
  await page.getByRole('button', { name: 'Guardar actividad de hoy' }).click()
  await page.getByRole('button', { name: 'Hoy', exact: true }).click()
  await page.getByRole('button', { name: /Conocer el punto de partida/ }).click()
  await page.getByLabel('Fecha de evaluación', { exact: true }).fill('2026-09-11')
  await page.getByLabel('Condiciones de aplicación').fill('Patio; demostración')
  const items = page.locator('fieldset')
  for (let i = 0; i < (await items.count()); i++)
    await items
      .nth(i)
      .getByRole('radio', { name: /Realiza parte de la tarea/ })
      .check()
  await page.getByRole('button', { name: 'Finalizar evaluación inicial' }).click()
  await page
    .getByRole('button', { name: /Revisar propuesta:/ })
    .first()
    .click()
  await page.getByLabel('Apoyo que probaré').fill('Marcas visuales azules y demostración')
  await page
    .getByLabel('Clase donde probaré el apoyo')
    .selectOption({ label: '2026-09-18 · Recorrido de conos' })
  await page.getByLabel('Fecha para revisar este apoyo').fill('2026-09-25')
  await page.getByRole('button', { name: 'Aprobar y añadir a la clase' }).click()
  await expect(
    page.getByText('Apoyo añadido. Lo encontrarás en la actividad de esa clase.'),
  ).toBeVisible()
  await page.getByRole('button', { name: 'Clase', exact: true }).click()
  await page.getByRole('button', { name: 'Continuar: actividad →' }).click()
  await expect(
    page.getByText('Marcas visuales azules y demostración', { exact: false }),
  ).toBeVisible()
  await page.getByText('Registrar cómo resultó el apoyo', { exact: true }).click()
  await page.getByLabel('Resultado del apoyo para Ana Ejemplo').selectOption('Ayudó en parte')
  await page
    .getByLabel('Condiciones y ayudas utilizadas para Ana Ejemplo')
    .fill('Mismo recorrido; marcas azules; dos demostraciones')
  await page
    .getByLabel('Qué observé y qué ajustaré para Ana Ejemplo')
    .fill('Se detuvo en dos marcas; ampliaré la última zona')
  await page.getByRole('button', { name: 'Guardar revisión del apoyo' }).click()
  await expect(page.getByText(/Se detuvo en dos marcas; ampliaré/)).toBeVisible()
  await page.reload()
  await page.getByRole('button', { name: 'Clase', exact: true }).click()
  await page.getByLabel('Fecha de clase', { exact: true }).fill('2026-09-18')
  await page.getByRole('button', { name: 'Continuar: actividad →' }).click()
  await expect(page.getByText(/Se detuvo en dos marcas; ampliaré/)).toBeVisible()
  await expect(page.getByText('Recorrido de conos', { exact: true }).first()).toBeVisible()
  await page.setViewportSize({ width: 390, height: 844 })
  expect(await page.evaluate(() => document.documentElement.scrollWidth <= innerWidth)).toBe(true)
  await page.getByRole('heading', { name: 'Apoyos individuales de esta clase' }).scrollIntoViewIfNeeded()
  await page.screenshot({ path: testInfo.outputPath('apoyos-movil.png') })
})
