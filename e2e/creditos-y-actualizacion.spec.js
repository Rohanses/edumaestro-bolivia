import { test, expect } from '@playwright/test'
import { readFile } from 'node:fs/promises'
import JSZip from 'jszip'
import { EMAIL, PASSWORD, exigirCredenciales } from './credenciales.js'

// ── Avisar ANTES de cobrar, y que el historial siga al maestro ──
//
// Dos reglas que este test fija:
//
//  1. Descargar cobra créditos, así que pregunta antes. Si el maestro dice que
//     no, no se cobra y no se guarda nada.
//  2. Corregir el plan y volver a descargar ACTUALIZA la fila del historial, sin
//     cobrar de nuevo. Antes se guardaba una sola vez y para siempre: el maestro
//     corregía, re-descargaba el .docx corregido, y en su historial seguía la
//     primera versión —que es la que podía volver a bajar y llevar firmada—.
// Credenciales: `e2e/credenciales.js`. NO se escriben aquí (ver ese archivo).
exigirCredenciales()
const DESTINO = 'test-results/historial-actualizado.docx'

test('avisa antes de cobrar y el historial recoge las correcciones', async ({ page }) => {
  const marca = `DIRECTORA-CORREGIDA-${Date.now()}`

  await page.goto('/login')
  await page.getByPlaceholder('docente@ejemplo.com').fill(EMAIL)
  await page.getByPlaceholder('••••••••').fill(PASSWORD)
  await page.getByRole('button', { name: 'Ingresar', exact: true }).click()
  await expect(page).toHaveURL(/\/dashboard/, { timeout: 30_000 })

  await page.goto('/nuevo-pdc')
  await page.getByRole('button', { name: 'Secundaria', exact: true }).click()
  await page.getByRole('combobox').selectOption('Matemática')
  await page.getByRole('button', { name: 'Continuar al editor' }).click()

  await page.getByRole('button', { name: 'Elegir temas', exact: true }).first().click()
  const selector = page.getByRole('dialog')
  const temas = selector.locator('button:has(h4)')
  await expect(temas.first()).toBeVisible({ timeout: 20_000 })
  await temas.nth(0).click()
  await selector.getByRole('button', { name: 'Listo', exact: true }).click()
  await page.getByRole('button', { name: /Armar mi plan|Volver a armar el plan/ }).click()
  await expect(page.getByRole('button', { name: /Semana 1.*Completa/ })).toBeVisible({
    timeout: 30_000,
  })

  // ── 1. Pregunta antes de cobrar, y NO cobra si se dice que no ──
  await page.getByRole('button', { name: /Vista previa/ }).click()
  await page.getByRole('dialog').getByRole('button', { name: /Descargar \.docx/ }).click()
  const aviso = page.getByRole('dialog').filter({ hasText: /crédito/ })
  await expect(aviso).toBeVisible()
  await expect(aviso).toContainText(/Se usarán/)
  await aviso.getByRole('button', { name: 'Cancelar' }).click()
  // Cancelar deja al maestro donde estaba, con su vista previa abierta.
  await expect(page.getByRole('dialog').getByRole('button', { name: /Descargar \.docx/ })).toBeVisible()

  // ── 2. Ahora sí: confirma, se descarga y queda guardado ──
  await page.getByRole('dialog').getByRole('button', { name: /Descargar \.docx/ }).click()
  const [primera] = await Promise.all([
    page.waitForEvent('download', { timeout: 60_000 }),
    page.getByRole('dialog').filter({ hasText: /crédito/ }).getByRole('button', { name: /Sí, descargar/ }).click(),
  ])
  expect(primera.suggestedFilename()).toMatch(/\.docx$/)

  // ── 3. Corrige un dato y vuelve a descargar: ya no cobra ──
  await page.getByRole('button', { name: '← Datos básicos' }).click()
  // Los datos del establecimiento viven en un acordeón, cerrado por defecto.
  await page.getByRole('button', { name: /Establecimiento y otras opciones/ }).click()
  await page.getByLabel('Director/a').fill(marca)
  await page.getByRole('button', { name: 'Continuar al editor' }).click()
  await page.getByRole('button', { name: /Vista previa/ }).click()
  const [segunda] = await Promise.all([
    page.waitForEvent('download', { timeout: 60_000 }),
    page.getByRole('dialog').getByRole('button', { name: /Descargar \.docx/ }).click(),
  ])
  expect(segunda.suggestedFilename()).toMatch(/\.docx$/)

  // ── 4. Lo que baja del HISTORIAL trae la corrección ──
  await page.goto('/historial')
  const btn = page.getByRole('button', { name: 'Descargar' }).first()
  await expect(btn).toBeVisible({ timeout: 20_000 })
  const [delHistorial] = await Promise.all([
    page.waitForEvent('download', { timeout: 60_000 }),
    btn.click(),
  ])
  await delHistorial.saveAs(DESTINO)

  const zip = await JSZip.loadAsync(await readFile(DESTINO))
  const xml = await zip.file('word/document.xml').async('string')
  expect(xml.replace(/<[^>]+>/g, ' ')).toContain(marca)

  // ── Limpieza ──
  await page.getByRole('button', { name: 'Eliminar' }).first().click()
  const borrar = page.getByRole('dialog')
  await expect(borrar.getByText('Eliminar PDC')).toBeVisible()
  await borrar.getByRole('button', { name: 'Eliminar', exact: true }).click()
  await expect(page.getByRole('dialog')).toBeHidden({ timeout: 15_000 })
})
