import { test, expect } from '@playwright/test'
import { readFile } from 'node:fs/promises'
import JSZip from 'jszip'
import { EMAIL, PASSWORD, exigirCredenciales } from './credenciales.js'
import { botonArmar, esperarPlanArmado, irAlEditor, elegirTema } from './editor.js'
import { formularioDeSiempre } from './sesion.js'

// ── La hoja horizontal ────────────────────────────────────────────────────────
//
// Muchas direcciones distritales reciben el PDC apaisado y la app sólo sabía
// hacerlo vertical. Es EL MISMO documento en hoja girada: mismas columnas, misma
// proporción, más ancho para que el texto entre.
//
// Se comprueba sobre el .docx de verdad —el `pgSz` del XML— y en los DOS sitios
// de los que el maestro lo baja: la vista previa y el historial. Lo segundo es
// lo que se rompió antes con el formato de Inicial.
// Credenciales: `e2e/credenciales.js`. NO se escriben aquí (ver ese archivo).
exigirCredenciales()

const A4_HORIZONTAL = { w: '16838', h: '11906' }

async function pgSz(ruta) {
  const zip = await JSZip.loadAsync(await readFile(ruta))
  const xml = await zip.file('word/document.xml').async('string')
  const m = xml.match(/<w:pgSz w:w="(\d+)" w:h="(\d+)"/)
  return m && { w: m[1], h: m[2] }
}

test('el PDC se puede descargar con la hoja horizontal', async ({ page }) => {
  await formularioDeSiempre(page)
  await page.goto('/login')
  await page.getByPlaceholder('docente@ejemplo.com').fill(EMAIL)
  await page.getByPlaceholder('••••••••').fill(PASSWORD)
  await page.getByRole('button', { name: 'Ingresar', exact: true }).click()
  await expect(page).toHaveURL(/\/dashboard/, { timeout: 30_000 })

  // La hoja elegida vale para TODOS los PDC y se guarda en la cuenta: la corrida
  // anterior la dejó en horizontal. Se arranca desde vertical, a mano, igual
  // que lo haría el maestro en «Mis PDC».
  await page.goto('/historial')
  // Va plegada al final de la lista: se abre como lo haría el maestro.
  await page.getByText('Hoja de todos tus PDC:').click()
  await page
    .getByRole('group', { name: 'Hoja de todos tus PDC' })
    .getByRole('button', { name: 'Vertical' })
    .click()
  await expect(page.getByText(/todos tus PDC se descargan en hoja vertical/)).toBeVisible()

  await page.goto('/nuevo-pdc')
  await page.getByRole('button', { name: 'Secundaria', exact: true }).click()
  await page.getByRole('combobox').selectOption('Matemática')
  await irAlEditor(page)
  await page.getByRole('button', { name: 'Elegir temas', exact: true }).first().click()
  const selector = page.getByRole('dialog')
  const temas = selector.locator('button:has(h4)')
  await expect(temas.first()).toBeVisible({ timeout: 20_000 })
  await elegirTema(page, temas.nth(0))
  await selector.getByRole('button', { name: 'Listo', exact: true }).click()
  await botonArmar(page).click()
  await esperarPlanArmado(page)

  // ── Se elige en la vista previa, que es donde se ve girar la hoja ──
  await page.getByRole('button', { name: /Vista previa/ }).click()
  const previa = page.getByRole('dialog')
  const horizontal = previa.getByRole('button', { name: 'Horizontal' })
  await expect(horizontal).toBeVisible()
  await expect(previa.getByRole('button', { name: 'Vertical' })).toHaveAttribute(
    'aria-pressed',
    'true',
  )
  await horizontal.click()
  await expect(horizontal).toHaveAttribute('aria-pressed', 'true')

  const [descarga] = await Promise.all([
    page.waitForEvent('download', { timeout: 60_000 }),
    previa
      .getByRole('button', { name: /Descargar \.docx/ })
      .click()
      .then(() =>
        page
          .getByRole('dialog')
          .filter({ hasText: /crédito/ })
          .getByRole('button', { name: /Sí, descargar/ })
          .click(),
      ),
  ])
  await descarga.saveAs('test-results/pdc-horizontal.docx')
  expect(await pgSz('test-results/pdc-horizontal.docx')).toEqual(A4_HORIZONTAL)

  // ── Y del HISTORIAL baja igual de horizontal ──
  await page.goto('/historial')
  const btn = page.getByRole('button', { name: 'Descargar' }).first()
  await expect(btn).toBeVisible({ timeout: 20_000 })
  const [delHistorial] = await Promise.all([
    page.waitForEvent('download', { timeout: 60_000 }),
    btn.click(),
  ])
  await delHistorial.saveAs('test-results/pdc-horizontal-historial.docx')
  expect(await pgSz('test-results/pdc-horizontal-historial.docx')).toEqual(A4_HORIZONTAL)

  await page.getByRole('button', { name: 'Eliminar' }).first().click()
  const borrar = page.getByRole('dialog')
  await expect(borrar.getByText('Eliminar PDC')).toBeVisible()
  await borrar.getByRole('button', { name: 'Eliminar', exact: true }).click()
  await expect(page.getByRole('dialog')).toBeHidden({ timeout: 15_000 })
})
