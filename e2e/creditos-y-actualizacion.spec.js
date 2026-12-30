import { test, expect } from '@playwright/test'
import { readFile } from 'node:fs/promises'
import JSZip from 'jszip'
import { EMAIL, PASSWORD, exigirCredenciales } from './credenciales.js'
import { botonArmar, esperarPlanArmado, irAlEditor, elegirTema } from './editor.js'
import { formularioDeSiempre } from './sesion.js'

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

  await formularioDeSiempre(page)
  await page.goto('/login')
  await page.getByPlaceholder('docente@ejemplo.com').fill(EMAIL)
  await page.getByPlaceholder('••••••••').fill(PASSWORD)
  await page.getByRole('button', { name: 'Ingresar', exact: true }).click()
  await expect(page).toHaveURL(/\/dashboard/, { timeout: 30_000 })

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
  const [primera, guardado] = await Promise.all([
    page.waitForEvent('download', { timeout: 60_000 }),
    page.waitForResponse(
      (r) => r.request().method() === 'POST' && /\/rest\/v1\/pdcs\b/.test(r.url()) && r.ok(),
      { timeout: 60_000 },
    ),
    page.getByRole('dialog').filter({ hasText: /crédito/ }).getByRole('button', { name: /Sí, descargar/ }).click(),
  ])
  const fila = await guardado.json()
  const idGuardado = (Array.isArray(fila) ? fila[0] : fila)?.id
  expect(idGuardado).toBeTruthy()
  expect(primera.suggestedFilename()).toMatch(/\.docx$/)

  // ── 3. Corrige un dato y vuelve a descargar: ya no cobra ──
  await page.getByRole('button', { name: '← Datos básicos' }).click()
  // Los datos del establecimiento viven en un acordeón, cerrado por defecto.
  await page.getByRole('button', { name: /Datos del documento/ }).click()
  await page.getByLabel('Director/a').fill(marca)
  await irAlEditor(page)
  await page.getByRole('button', { name: /Vista previa/ }).click()
  const [segunda] = await Promise.all([
    page.waitForEvent('download', { timeout: 60_000 }),
    page.getByRole('dialog').getByRole('button', { name: /Descargar \.docx/ }).click(),
  ])
  expect(segunda.suggestedFilename()).toMatch(/\.docx$/)

  // ── 4. Lo que baja del HISTORIAL trae la corrección ──
  // La cuenta de pruebas es compartida y acumula cientos de PDC parecidos (de
  // otras corridas y de las que fallaron antes de limpiar): «el primer
  // Descargar» a veces era otro PDC 3 de 1.° de Secundaria. El historial sólo
  // ve aquí el PDC que guardó ESTA prueba, y la limpieza borra ese y no otro.
  // Sólo se filtra la respuesta en el navegador: la base no se toca.
  await page.route(/\/rest\/v1\/pdcs\b/, async (route) => {
    if (route.request().method() !== 'GET') return route.continue()
    const resp = await route.fetch()
    const datos = await resp.json().catch(() => null)
    if (!Array.isArray(datos)) return route.fulfill({ response: resp })
    return route.fulfill({ response: resp, json: datos.filter((p) => p.id === idGuardado) })
  })
  await page.goto('/historial')
  // El respaldo del equipo se pinta al instante con todos; hay que esperar a que
  // la lista del servidor (ya filtrada) lo reemplace.
  await expect(page.getByText(/^1 PDC guardado ·/)).toBeVisible({ timeout: 20_000 })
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
