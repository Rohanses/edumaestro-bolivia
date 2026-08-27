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
  // Botón de la materia. Hay uno por area, mas el del indice de secciones: .first().
  await page.getByRole('button', { name: 'Elegir temas', exact: true }).first().click()
  // El selector lista los contenidos del catálogo como botones; elegimos 2.
  const dialogo = page.getByRole('dialog')
  await expect(dialogo).toBeVisible()
  const temas = dialogo.locator('button:has(h4)')
  await expect(temas.first()).toBeVisible({ timeout: 20_000 })
  await temas.nth(0).click()
  await temas.nth(1).click()
  await dialogo.getByRole('button', { name: 'Listo', exact: true }).click()

  // Con temas elegidos, el botón autocompleta el plan (objetivo + semanas).
  await page.getByRole('button', { name: /Armar mi plan|Volver a armar el plan/ }).click()
  // El plan armado se comprueba por su EFECTO —las semanas quedan completas— y
  // no por el toast: un aviso que se cierra solo es una carrera perdida de
  // antemano, y el test fallaba con el plan correctamente armado en pantalla.
  await expect(page.getByRole('button', { name: /Semana 1.*Completa/ })).toBeVisible({
    timeout: 30_000,
  })

  // ── Guardar ──
  await page.getByRole('button', { name: /Guardar en historial/ }).click()
  // Guardar gasta créditos, así que pregunta antes (ver
  // e2e/creditos-y-actualizacion.spec.js).
  await page.getByRole('dialog').getByRole('button', { name: /Sí, guardar/ }).click()
  await expect(page).toHaveURL(/\/historial/, { timeout: 30_000 })

  // El PDC recién guardado aparece: su acción "Descargar" está disponible
  // (verificar por la acción evita falsos positivos con el <option> del filtro).
  const btnDescargar = page.getByRole('button', { name: 'Descargar' }).first()
  await expect(btnDescargar).toBeVisible({ timeout: 20_000 })

  // ── Descargar el Word (capturamos la descarga real) ──
  const descarga = page.waitForEvent('download', { timeout: 45_000 })
  await btnDescargar.click()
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

// Guard contra la regresión del N+1: al autocompletar con VARIOS temas, el
// número de consultas al catálogo NO debe crecer con la cantidad de temas ni de
// semanas. Antes: 1 consulta de secuencias por tema + 4 por cada secuencia
// resuelta. Ahora: 1 consulta de secuencias en total + ensamblado en lote.
test('el autocompletado no dispara un N+1 de consultas al catálogo', async ({ page }) => {
  await login(page)
  await page.goto('/nuevo-pdc')
  await page.getByRole('button', { name: 'Secundaria', exact: true }).click()
  await page.getByRole('combobox').selectOption('Matemática')
  await page.getByRole('button', { name: 'Continuar al editor' }).click()

  // Elegir 3 temas (con el N+1 viejo serían 3 consultas de secuencias).
  await page.getByRole('button', { name: 'Elegir temas', exact: true }).first().click()
  const dialogo = page.getByRole('dialog')
  const temas = dialogo.locator('button:has(h4)')
  await expect(temas.first()).toBeVisible({ timeout: 20_000 })
  for (let i = 0; i < 3; i++) await temas.nth(i).click()
  await dialogo.getByRole('button', { name: 'Listo', exact: true }).click()

  // Contamos SOLO las consultas del autocompletado (desde el clic).
  const consultas = { secuencias: 0, momentos: 0 }
  page.on('request', (req) => {
    const u = req.url()
    if (u.includes('cat_secuencias_didacticas')) consultas.secuencias++
    if (u.includes('cat_momentos_formativos')) consultas.momentos++
  })

  await page.getByRole('button', { name: /Armar mi plan|Volver a armar el plan/ }).click()
  // El plan armado se comprueba por su EFECTO —las semanas quedan completas— y
  // no por el toast: un aviso que se cierra solo es una carrera perdida de
  // antemano, y el test fallaba con el plan correctamente armado en pantalla.
  await expect(page.getByRole('button', { name: /Semana 1.*Completa/ })).toBeVisible({
    timeout: 30_000,
  })

  // Lo que se vigila es que NO CREZCAN con los temas, no un numero exacto.
  // Medido con 1 tema y con 3: dos consultas de momentos en ambos casos —el lote
  // de fetchMomentosPorIds y la del fallback de secuencias sinteticas—. El N+1
  // viejo hacia 1 consulta por tema mas 4 por secuencia resuelta: con 3 temas
  // serian 15, no 2. El umbral estaba en 1 y hacia fallar el guard con el
  // rendimiento correcto.
  expect(consultas.secuencias, 'consultas a cat_secuencias_didacticas').toBeLessThanOrEqual(1)
  expect(consultas.momentos, 'consultas a cat_momentos_formativos').toBeLessThanOrEqual(2)
})

// ── En el celular, la vista previa tiene que dejar DESCARGAR ──
//
// Lo que se reventó y este test fija: el panel del modal no tenía alto máximo
// ni desplazamiento propio, y como el modal deja el body en `overflow:hidden`,
// en una pantalla de celular la barra de acciones quedaba fuera de la pantalla
// y no había manera de llegar a ella. La maestra veía sólo «Volver al editor»
// —y al arrastrar para revisar la hoja, perdía también ese— así que entraba a
// la vista previa y ya no podía ni descargar ni salir.
test.describe('vista previa en celular', () => {
  // 360x640: el Android de gama baja que usa la mayoria, y con la barra de
  // direcciones a la vista. Es donde el panel desbordaba: en una pantalla
  // alta el modal entra entero y el fallo no se ve.
  test.use({ viewport: { width: 360, height: 640 } })

  test('el botón de descargar se alcanza y sigue ahí al desplazarse', async ({ page }) => {
    await login(page)

    await page.goto('/nuevo-pdc')
    await page.getByRole('button', { name: 'Secundaria', exact: true }).click()
    await page.getByRole('combobox').selectOption('Matemática')
    await page.getByRole('button', { name: 'Continuar al editor' }).click()

    await page.getByRole('button', { name: 'Elegir temas', exact: true }).first().click()
    const dialogo = page.getByRole('dialog')
    const temas = dialogo.locator('button:has(h4)')
    await expect(temas.first()).toBeVisible({ timeout: 20_000 })
    await temas.nth(0).click()
    await temas.nth(1).click()
    await temas.nth(2).click()
    await dialogo.getByRole('button', { name: 'Listo', exact: true }).click()

    await page.getByRole('button', { name: /Armar mi plan|Volver a armar el plan/ }).click()
    await expect(page.getByRole('button', { name: /Semana 1.*Completa/ })).toBeVisible({
      timeout: 30_000,
    })

    await page.getByRole('button', { name: /Vista previa/ }).click()

    const previa = page.getByRole('dialog')
    await expect(previa).toBeVisible()
    const descargar = previa.getByRole('button', { name: /Descargar \.docx/ })
    const volver = previa.getByRole('button', { name: /Volver al editor/ })

    // Visible NO basta: Playwright lo da por visible aunque caiga fuera de la
    // pantalla. Lo que importa es que la maestra pueda tocarlo.
    await expect(descargar).toBeInViewport()
    await expect(volver).toBeInViewport()

    // Y al revisar la hoja —que es a lo que se viene— los botones se quedan.
    await page.mouse.wheel(0, 600)
    await previa.locator('.overflow-auto').first().hover()
    await page.mouse.wheel(0, 600)
    await expect(descargar).toBeInViewport()
    await expect(volver).toBeInViewport()
  })
})
