import { expect } from '@playwright/test'
import { EMAIL, PASSWORD } from './credenciales.js'

/**
 * Iniciar sesión con la cuenta de pruebas.
 *
 * Vive aquí porque lo necesitan varios specs y estaba copiado en cada uno: al
 * cambiar el campo de la contraseña habría que tocarlos todos.
 */
export async function login(page) {
  await page.goto('/login')
  await page.getByPlaceholder('docente@ejemplo.com').fill(EMAIL)
  await page.getByPlaceholder('••••••••').fill(PASSWORD)
  await page.getByRole('button', { name: 'Ingresar', exact: true }).click()
  // La ruta protegida redirige al dashboard tras autenticar.
  await expect(page).toHaveURL(/\/dashboard/, { timeout: 30_000 })
}
