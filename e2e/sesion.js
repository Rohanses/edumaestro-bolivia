import { expect } from '@playwright/test'
import { EMAIL, PASSWORD } from './credenciales.js'

/**
 * Iniciar sesión con la cuenta de pruebas.
 *
 * Vive aquí porque lo necesitan varios specs y estaba copiado en cada uno: al
 * cambiar el campo de la contraseña habría que tocarlos todos.
 */
export async function login(page, { conPreguntas = false } = {}) {
  // «Nuevo PDC» abre con preguntas, una por pantalla (lib/asistentePDC.js). Los
  // specs de siempre recorren el formulario de una sola pantalla; el asistente
  // tiene su propia prueba en flujo-critico.spec.js.
  await formularioDeSiempre(page, !conPreguntas)
  await page.goto('/login')
  await page.getByPlaceholder('docente@ejemplo.com').fill(EMAIL)
  await page.getByPlaceholder('••••••••').fill(PASSWORD)
  await page.getByRole('button', { name: 'Ingresar', exact: true }).click()
  // La ruta protegida redirige al dashboard tras autenticar.
  await expect(page).toHaveURL(/\/dashboard/, { timeout: 30_000 })
}

/** El formulario de una sola pantalla en «Nuevo PDC» (o, con `false`, las preguntas). */
export async function formularioDeSiempre(page, si = true) {
  await page.addInitScript((formulario) => {
    if (formulario) localStorage.setItem('edumaestro:pdc-formulario', '1')
    else localStorage.removeItem('edumaestro:pdc-formulario')
  }, si)
}
