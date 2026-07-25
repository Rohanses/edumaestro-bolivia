import { test, expect } from '@playwright/test'

// ── Flujo crítico: login → crear PDC → guardar → descargar Word → eliminar ──
//
// Cuenta de pruebas DEDICADA (plan pro, sin datos reales; email confirmado de
// fábrica). Las credenciales pueden venir por env para el CI; el default deja
// correr el test localmente sin configuración. Ver e2e/README.md.
const EMAIL = process.env.E2E_EMAIL || 'e2e.playwright@pdcfaster.com'
const PASSWORD = process.env.E2E_PASSWORD || 'E2e!PdcFast-2026-kX9m'

async function login(page) {
  await page.goto('/login')
  await page.getByPlaceholder('docente@ejemplo.com').fill(EMAIL)
  await page.getByPlaceholder('••••••••').fill(PASSWORD)
  await page.getByRole('button', { name: 'Ingresar', exact: true }).click()
  // La ruta protegida redirige al dashboard tras autenticar.
  await expect(page).toHaveURL(/\/dashboard/, { timeout: 30_000 })
}

test('el docente inicia sesión y ve su dashboard', async ({ page }) => {
  await login(page)
  await expect(page.getByRole('link', { name: 'Nuevo', exact: true })).toBeVisible()
})

test('crea un PDC, lo guarda, descarga el Word y lo elimina', async ({ page }) => {
  await login(page)

  // ── Paso 1: datos básicos ──
  await page.goto('/nuevo-pdc')
  await page.getByRole('button', { name: 'Secundaria', exact: true }).click()
  // Área única en Secundaria → <select>. Grado (1°) y trimestre (1) por defecto
  // ya apuntan a un contexto con catálogo completo.
  await page.getByRole('combobox').selectOption('Matemática')
  await page.getByRole('button', { name: 'Continuar al editor' }).click()

  // ── Paso 2: elegir temas y armar el plan ──
  // Botón grande del área vacía (hay otro "Elegir temas" en el índice de secciones).
  await page.getByRole('button', { name: 'Elegir temas y generar' }).click()
  // El selector lista los contenidos del catálogo como botones; elegimos 2.
  const dialogo = page.getByRole('dialog')
  await expect(dialogo).toBeVisible()
  const temas = dialogo.locator('button:has(h3)')
  await expect(temas.first()).toBeVisible({ timeout: 20_000 })
  await temas.nth(0).click()
  await temas.nth(1).click()
  await dialogo.getByRole('button', { name: /Usar \d* tema/ }).click()

  // Con temas elegidos, el botón autocompleta el plan (objetivo + semanas).
  await page.getByRole('button', { name: /Generar plan con sugerencias/ }).click()
  await expect(page.getByText(/Plan armado en/)).toBeVisible({ timeout: 30_000 })

  // ── Guardar ──
  await page.getByRole('button', { name: /Guardar en historial/ }).click()
  await expect(page).toHaveURL(/\/historial/, { timeout: 30_000 })

  // El PDC recién guardado aparece con su área.
  const tarjeta = page.locator('text=Matemática').first()
  await expect(tarjeta).toBeVisible({ timeout: 20_000 })

  // ── Descargar el Word (capturamos la descarga real) ──
  const descarga = page.waitForEvent('download', { timeout: 45_000 })
  await page.getByRole('button', { name: 'Descargar' }).first().click()
  const archivo = await descarga
  expect(archivo.suggestedFilename()).toMatch(/\.docx$/)

  // ── Eliminar del historial (deja la cuenta limpia) ──
  await page.getByRole('button', { name: 'Eliminar' }).first().click()
  const modal = page.getByRole('dialog')
  await expect(modal.getByText('Eliminar PDC')).toBeVisible()
  // Dentro del modal: "Cancelar" y "Eliminar"; confirmamos con este último.
  await modal.getByRole('button', { name: 'Eliminar', exact: true }).click()
  // Eliminación correcta = el modal se cierra (no hay toast en este flujo).
  await expect(page.getByRole('dialog')).toBeHidden({ timeout: 15_000 })
})
