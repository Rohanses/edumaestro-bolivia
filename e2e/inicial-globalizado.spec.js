import { test, expect } from '@playwright/test'
import { readFile } from 'node:fs/promises'
import JSZip from 'jszip'
import { EMAIL, PASSWORD, exigirCredenciales } from './credenciales.js'
import { botonArmar, esperarPlanArmado, irAlEditor, elegirTema } from './editor.js'
import { formularioDeSiempre } from './sesion.js'

// ── Inicial: lo que se descarga DEL HISTORIAL es el documento globalizado ──
//
// El fallo que fija este test: la fila de `pdcs` no guardaba el formato
// elegido, así que al re-descargar el generador caía en la tabla de siempre.
// La maestra de Inicial revisaba el globalizado en la vista previa y a su
// dirección le llevaba la parrilla de 6 columnas, que nunca vio.
//
// Se comprueba sobre el .docx REAL: el documento se descomprime y se busca el
// encabezado que sólo existe en la tabla globalizada.
// Credenciales: `e2e/credenciales.js`. NO se escriben aquí (ver ese archivo).
exigirCredenciales()

const DESTINO = process.env.E2E_DESCARGA || 'test-results/inicial-historial.docx'

test('el PDC de Inicial baja del historial en formato globalizado', async ({ page }) => {
  await formularioDeSiempre(page)
  await page.goto('/login')
  await page.getByPlaceholder('docente@ejemplo.com').fill(EMAIL)
  await page.getByPlaceholder('••••••••').fill(PASSWORD)
  await page.getByRole('button', { name: 'Ingresar', exact: true }).click()
  await expect(page).toHaveURL(/\/dashboard/, { timeout: 30_000 })

  await page.goto('/nuevo-pdc')
  await page.getByRole('button', { name: 'Inicial', exact: true }).click()
  // Un solo campo: la regla del globalizado da 4 semanas con sus temas.
  await page.getByRole('button', { name: /Comunidad y Sociedad/ }).click()
  await irAlEditor(page)

  await page.getByRole('button', { name: 'Elegir temas', exact: true }).first().click()
  const dialogo = page.getByRole('dialog')
  const temas = dialogo.locator('button:has(h4)')
  await expect(temas.first()).toBeVisible({ timeout: 20_000 })
  await elegirTema(page, temas.nth(0))
  await dialogo.getByRole('button', { name: 'Listo', exact: true }).click()

  await botonArmar(page).click()
  await esperarPlanArmado(page)

  // Guardar es gratis desde 2026-09-23; el crédito se cobra al descargar, así
  // que el PDC llega al historial descargándolo desde el editor.
  await page.getByRole('button', { name: /Descargar mi PDC/i }).click()
  await page.getByRole('dialog').getByRole('button', { name: /Sí, descargar/ }).click()
  await page.waitForEvent('download', { timeout: 60_000 })
  await page.goto('/historial')
  // Lo hecho en «Elaborar PDC» queda en «Colegas y pruebas», nunca en el
  // Cuaderno (dueño, 30-12-2026). Si la cuenta también tiene PDC del Cuaderno,
  // Mis PDC abre en esa otra pestaña.
  await expect(page.getByRole('button', { name: 'Descargar' }).first()).toBeVisible({ timeout: 20_000 })
  const otros = page.getByRole('button', { name: /Colegas y pruebas/ })
  if (await otros.isVisible()) await otros.click()

  // ── La descarga del historial, que es donde estaba el fallo ──
  const btnDescargar = page.getByRole('button', { name: 'Descargar' }).first()
  await expect(btnDescargar).toBeVisible({ timeout: 20_000 })
  const [descarga] = await Promise.all([
    page.waitForEvent('download', { timeout: 60_000 }),
    btnDescargar.click(),
  ])
  await descarga.saveAs(DESTINO)

  // El .docx es un zip: se abre y se lee el texto del documento. Se comprueba
  // sobre el papel de verdad y no sobre la pantalla, porque el fallo estaba
  // justo en el paso que ya no se ve.
  const zip = await JSZip.loadAsync(await readFile(DESTINO))
  const xml = await zip.file('word/document.xml').async('string')
  const texto = xml.replace(/<[^>]+>/g, ' ').replace(/\s+/g, ' ')

  // La primera columna de la tabla oficial de Inicial.
  expect(texto).toContain('Campos y sus áreas de saberes')
  expect(texto).toContain('Objetivo holístico de nivel')
  // Y NADA de la parrilla de 6 columnas, que es la que salía antes.
  expect(texto).not.toContain('Períodos')

  // ── Eliminar del historial (deja la cuenta de pruebas limpia) ──
  await page.getByRole('button', { name: 'Eliminar' }).first().click()
  const modal = page.getByRole('dialog')
  await expect(modal.getByText('Eliminar PDC')).toBeVisible()
  await modal.getByRole('button', { name: 'Eliminar', exact: true }).click()
  await expect(page.getByRole('dialog')).toBeHidden({ timeout: 15_000 })
})
