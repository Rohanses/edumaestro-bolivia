import { test, expect } from '@playwright/test'

test('preparar, observar y cerrar una clase conserva el avance sin inventar notas', async ({
  page,
}, testInfo) => {
  await page.goto('/e2e/seguimiento-harness.html')
  await page.getByRole('button', { name: 'Incorporar estudiantes', exact: true }).click()
  await page
    .getByLabel('Cargar Excel, CSV, PDF o Word (.docx)')
    .setInputFiles({
      name: 'lista.csv',
      mimeType: 'text/csv',
      buffer: Buffer.from(
        'Nombre completo,Curso\nAna Ejemplo,4 A\nLuis Ejemplo,4 A\nEva Ejemplo,5 B',
      ),
    })
  await page.getByRole('button', { name: 'Confirmar e incorporar 3 estudiantes' }).click()
  await page.getByRole('button', { name: 'Hoy', exact: true }).click()
  await expect(page.getByRole('heading', { name: '¿Con qué curso trabajamos?' })).toBeVisible()
  await page.screenshot({ path: testInfo.outputPath('inicio-desktop.png'), fullPage: true })
  await page.setViewportSize({ width: 390, height: 844 })
  await page.screenshot({ path: testInfo.outputPath('inicio-movil.png'), fullPage: true })
  expect(await page.evaluate(() => document.documentElement.scrollWidth <= innerWidth)).toBe(true)
  await page.getByRole('button', { name: 'Empezar mi clase' }).click()
  await page.getByRole('button', { name: 'Ana Ejemplo: A', exact: true }).click()
  await page.getByRole('button', { name: 'Continuar: actividad →' }).click()
  await page.getByLabel('Qué aprenderá el grupo').fill('Controlar el equilibrio en desplazamientos')
  await page
    .getByLabel('Qué actividad haremos')
    .fill('Caminar sobre una línea y detenerse a la señal')
  await page.getByLabel('En qué me fijaré').fill('Mantener el control al detenerse')
  await page.getByRole('button', { name: 'Guardar actividad de hoy' }).click()
  await expect(
    page.getByRole('heading', { name: 'Controlar el equilibrio en desplazamientos' }),
  ).toBeVisible()
  await page.getByRole('button', { name: 'Continuar: observar al grupo →' }).click()
  await page.getByRole('button', { name: /Ana Ejemplo.*Sin observación hoy/ }).click()
  await page
    .getByLabel('Qué logró y qué apoyo necesitó')
    .fill('Se detuvo con control después de una demostración')
  await page.getByRole('button', { name: 'Guardar observación', exact: true }).click()
  await expect(page.getByRole('button', { name: /Ana Ejemplo.*1 evidencias hoy/ })).toBeVisible()
  await page.getByRole('button', { name: 'Continuar: cerrar clase →' }).click()
  await expect(page.getByText(/Quedan 1 asistencias sin registrar/)).toBeVisible()
  await page
    .getByLabel('Lo que funcionó y lo que debo ajustar')
    .fill('La demostración ayudó al grupo')
  await page.getByLabel('Próximo paso para este curso').fill('Practicar con distintas señales')
  await page.getByRole('button', { name: 'Guardar cierre de clase' }).click()
  await expect(page.getByRole('button', { name: 'Revisar el cierre' })).toBeVisible()
  await page.reload()
  await page.getByRole('button', { name: 'Revisar el cierre' }).click()
  await expect(page.getByLabel('Próximo paso para este curso')).toHaveValue(
    'Practicar con distintas señales',
  )
  await page.getByRole('button', { name: 'Cuaderno', exact: true }).click()
  await expect(page.getByRole('row', { name: /Ana Ejemplo/ })).toContainText('Pendiente')
})
