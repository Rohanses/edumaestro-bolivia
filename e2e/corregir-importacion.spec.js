import { test, expect } from '@playwright/test'

test('revisar texto libre, retirar un registro y restaurarlo tras recargar', async ({ page }) => {
  await page.goto('/e2e/seguimiento-harness.html')
  await page.getByRole('button', { name: 'Incorporar estudiantes', exact: true }).click()
  await page
    .getByLabel('Cargar Excel, CSV, PDF o Word (.docx)')
    .setInputFiles({
      name: 'escaneo.txt',
      mimeType: 'text/plain',
      buffer: Buffer.from('UNIDAD EDUCATIVA\nAna Ejemplo\nFirma del director'),
    })
  await expect(page.getByLabel('Nombres para revisar')).toBeVisible()
  await expect(page.getByRole('button', { name: /Confirmar e incorporar/ })).toHaveCount(0)
  await page.getByLabel('Nombres para revisar').fill('Ana Ejemplo')
  await page.getByRole('button', { name: 'Crear filas para revisar' }).click()
  await page.getByLabel('Curso y paralelo para esta lista').fill('4 A')
  await page.getByRole('button', { name: 'Aplicar curso a las filas' }).click()
  await page.getByRole('button', { name: 'Confirmar e incorporar 1 estudiantes' }).click()
  await page.getByText('Corregir registros o abrir la papelera', { exact: true }).click()
  await page.getByLabel('Seleccionar todos los resultados').check()
  await page.getByRole('button', { name: 'Mover a la papelera (1)' }).click()
  await expect(page.getByText('Registros activos · 0')).toBeVisible()
  await page.reload()
  await page.getByRole('button', { name: 'Estudiantes', exact: true }).click()
  await page.getByText('Corregir registros o abrir la papelera', { exact: true }).click()
  await page.getByRole('button', { name: 'Abrir papelera' }).click()
  await page.getByLabel('Seleccionar todos los resultados').check()
  await page.getByRole('button', { name: 'Restaurar (1)' }).click()
  await page.getByRole('button', { name: 'Volver a registros activos' }).click()
  await expect(page.getByText('Registros activos · 1')).toBeVisible()
})
