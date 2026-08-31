import { test, expect } from '@playwright/test'
import { readFile } from 'node:fs/promises'
import JSZip from 'jszip'
import { EMAIL, PASSWORD, exigirCredenciales } from './credenciales.js'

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
  await page.goto('/login')
  await page.getByPlaceholder('docente@ejemplo.com').fill(EMAIL)
  await page.getByPlaceholder('••••••••').fill(PASSWORD)
  await page.getByRole('button', { name: 'Ingresar', exact: true }).click()
  await expect(page).toHaveURL(/\/dashboard/, { timeout: 30_000 })

  await page.goto('/nuevo-pdc')
  await page.getByRole('button', { name: 'Inicial', exact: true }).click()
  // Un solo campo: la regla del globalizado da 4 semanas con sus temas.
  await page.getByRole('button', { name: /Comunidad y Sociedad/ }).click()
  await page.getByRole('button', { name: 'Continuar al editor' }).click()

  await page.getByRole('button', { name: 'Elegir temas', exact: true }).first().click()
  const dialogo = page.getByRole('dialog')
  const temas = dialogo.locator('button:has(h4)')
  await expect(temas.first()).toBeVisible({ timeout: 20_000 })
  await temas.nth(0).click()
  await dialogo.getByRole('button', { name: 'Listo', exact: true }).click()

  await page.getByRole('button', { name: /Armar mi plan|Volver a armar el plan/ }).click()
  await expect(page.getByRole('button', { name: /Semana 1.*Completa/ })).toBeVisible({
    timeout: 30_000,
  })

  await page.getByRole('button', { name: /Guardar en historial/ }).click()
  // Guardar gasta créditos y pregunta antes.
  await page.getByRole('dialog').getByRole('button', { name: /Sí, guardar/ }).click()
  await expect(page).toHaveURL(/\/historial/, { timeout: 30_000 })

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
