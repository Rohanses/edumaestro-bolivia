import { expect } from '@playwright/test'

// ── Pasos del editor de PDC que comparten varias pruebas ──
//
// Viven juntos porque la pantalla cambió una vez y hubo que tocar cinco specs:
// el botón del paso 1 pasó de «Continuar al editor» a «Armar mi plan →», el
// plan (objetivo y semanas) quedó plegado bajo «Tu plan · objetivos y semanas»
// y, antes de armar, se pregunta «Elegir mis temas» o «Usar los temas sugeridos».

/** Del paso 1 (datos básicos) al editor. */
export async function irAlEditor(page) {
  // Con cuaderno, antes se pregunta para quién es el PDC (05-11-2026). La
  // cuenta de pruebas arma los suyos: «Para mis cursos».
  const paraMis = page.getByRole('button', { name: /Para mis cursos/ })
  // El cuaderno puede llegar de la cuenta un momento después: se le da aire.
  const hay = await paraMis
    .waitFor({ state: 'visible', timeout: 5_000 })
    .then(() => true)
    .catch(() => false)
  if (hay) await paraMis.click()
  await page.getByRole('button', { name: /^Armar mi plan →$/ }).click()
}

/**
 * Espera a que las semanas queden completas, abriendo la sección del plan si
 * está plegada. Se reintenta porque la sección puede plegarse sola al terminar
 * de armar: abrirla una vez durante el armado no garantiza verla después.
 */
export async function esperarPlanArmado(page) {
  const seccion = page.getByRole('button', { name: /Tu plan · objetivos y semanas/ })
  const semana1 = page.getByRole('button', { name: /Semana 1.*Completa/ })
  await expect(async () => {
    if ((await seccion.getAttribute('aria-expanded')) === 'false') await seccion.click()
    await expect(semana1).toBeVisible({ timeout: 3_000 })
  }).toPass({ timeout: 45_000 })
}

/** El botón que arma (o vuelve a armar) el plan una vez elegidos los temas. */
export const botonArmar = (page) =>
  page.getByRole('button', { name: /^Armar mi plan$|Volver a armar el plan/ })

/**
 * Elige un tema en la ventana de temas. Si la cuenta de pruebas ya lo usó en
 * otro PDC, la app pregunta «Este tema ya lo usaste… ¿volver a usarlo?» (desde
 * el 28-09-2026 avisa en vez de bloquear) y se responde que sí: sin esto, el
 * aviso tapaba «Listo» y el flujo crítico quedaba en rojo cada vez que un
 * PDC de una corrida anterior había quedado guardado.
 */
export async function elegirTema(page, tema) {
  await tema.click()
  const otraVez = page.getByRole('button', { name: 'Sí, usarlo otra vez' })
  if (await otraVez.isVisible({ timeout: 1_500 }).catch(() => false)) await otraVez.click()
}

// Espera la descarga que dispara `accion`. Si armar el Word tardó más de lo que
// el navegador cuenta como un toque (la primera vez que el servidor de prueba
// arma la librería, o un runner lento), la app no la lanza sola: muestra
// «Tu archivo está listo» con un botón (lib/descargarArchivo.js). Ahí la prueba
// toca «Descargar», igual que lo haría el maestro. Antes eso dejaba la prueba
// esperando una descarga que la app, a propósito, no iba a lanzar.
export async function esperarDescarga(page, accion, timeout = 60_000) {
  const descarga = page.waitForEvent('download', { timeout })
  await accion()
  const aviso = page.getByRole('dialog', { name: 'Tu archivo está listo' })
  const tocar = aviso
    .getByRole('button', { name: /Descargar/ })
    .click({ timeout })
    .catch(() => {})
  const archivo = await descarga
  void tocar
  return archivo
}
