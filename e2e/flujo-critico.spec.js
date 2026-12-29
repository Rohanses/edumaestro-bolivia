import { test, expect } from '@playwright/test'
import { exigirCredenciales } from './credenciales.js'
import { login } from './sesion.js'
import { botonArmar, esperarPlanArmado, irAlEditor, elegirTema } from './editor.js'

// ── Flujo crítico: login → crear PDC → guardar → descargar Word → eliminar ──
//
// Cuenta de pruebas DEDICADA (sin datos reales, email confirmado de fábrica).
// Las credenciales viven en `e2e/credenciales.js` y NO en el repositorio.
exigirCredenciales()

test('el docente inicia sesión y ve su dashboard', async ({ page }) => {
  await login(page)
  // Botón de la barra lateral (21-11-2026: «Crear PDC», arriba de todo).
  await expect(page.getByRole('link', { name: 'Crear PDC', exact: true })).toBeVisible()
})

test('crea un PDC, lo guarda, descarga el Word y lo elimina', async ({ page }) => {
  await login(page)

  // ── Paso 1: datos básicos ──
  await page.goto('/nuevo-pdc')
  await page.getByRole('button', { name: 'Secundaria', exact: true }).click()
  // Área única en Secundaria → <select>. Grado (1°) y trimestre (1) por defecto
  // ya apuntan a un contexto con catálogo completo.
  await page.getByRole('combobox').selectOption('Matemática')
  await irAlEditor(page)

  // ── Paso 2: elegir temas y armar el plan ──
  // Botón de la materia. Hay uno por area, mas el del indice de secciones: .first().
  await page.getByRole('button', { name: 'Elegir temas', exact: true }).first().click()
  // El selector lista los contenidos del catálogo como botones; elegimos 2.
  const dialogo = page.getByRole('dialog')
  await expect(dialogo).toBeVisible()
  const temas = dialogo.locator('button:has(h4)')
  await expect(temas.first()).toBeVisible({ timeout: 20_000 })
  await elegirTema(page, temas.nth(0))
  // El segundo tema también puede estar usado (otra corrida lo dejó guardado):
  // sin aceptar el aviso, «Listo» queda tapado (24-11-2026).
  await elegirTema(page, temas.nth(1))
  await dialogo.getByRole('button', { name: 'Listo', exact: true }).click()

  // Con temas elegidos, el botón autocompleta el plan (objetivo + semanas).
  await botonArmar(page).click()
  // El plan armado se comprueba por su EFECTO —las semanas quedan completas— y
  // no por el toast: un aviso que se cierra solo es una carrera perdida de
  // antemano, y el test fallaba con el plan correctamente armado en pantalla.
  await esperarPlanArmado(page)

  // ── Descargar el Word (capturamos la descarga real) ──
  // Desde 2026-09-23 guardar es GRATIS y el crédito se cobra al descargar: el
  // flujo crítico termina en el botón grande del editor, no en el historial.
  const descarga = page.waitForEvent('download', { timeout: 45_000 })
  await page.getByRole('button', { name: /Descargar mi PDC/i }).click()
  await page
    .getByRole('dialog')
    .getByRole('button', { name: /Sí, descargar/ })
    .click()
  const archivo = await descarga
  expect(archivo.suggestedFilename()).toMatch(/\.docx$/)

  // ── Eliminar del historial (deja la cuenta limpia) ──
  await page.goto('/historial')
  await expect(page.getByRole('button', { name: 'Descargar' }).first()).toBeVisible({
    timeout: 20_000,
  })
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
  await irAlEditor(page)

  // Elegir 3 temas (con el N+1 viejo serían 3 consultas de secuencias).
  await page.getByRole('button', { name: 'Elegir temas', exact: true }).first().click()
  const dialogo = page.getByRole('dialog')
  const temas = dialogo.locator('button:has(h4)')
  await expect(temas.first()).toBeVisible({ timeout: 20_000 })
  for (let i = 0; i < 3; i++) await elegirTema(page, temas.nth(i))
  await dialogo.getByRole('button', { name: 'Listo', exact: true }).click()

  // Contamos SOLO las consultas del autocompletado (desde el clic).
  const consultas = { secuencias: 0, momentos: 0 }
  page.on('request', (req) => {
    const u = req.url()
    if (u.includes('cat_secuencias_didacticas')) consultas.secuencias++
    if (u.includes('cat_momentos_formativos')) consultas.momentos++
  })

  await botonArmar(page).click()
  // El plan armado se comprueba por su EFECTO —las semanas quedan completas— y
  // no por el toast: un aviso que se cierra solo es una carrera perdida de
  // antemano, y el test fallaba con el plan correctamente armado en pantalla.
  await esperarPlanArmado(page)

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
    await irAlEditor(page)

    // EN EL CELULAR SE ARMA POR EL BOTÓN GRANDE, y no por el «Elegir temas» de
    // cada materia. No es capricho de la prueba: ese botón mide 12 px de texto y
    // en 360×640 no se deja tocar —al desplazarlo a la vista cae bajo la tira
    // del saldo (sticky arriba) o bajo la tarjeta de «Se guarda solo mientras
    // trabajas» (sticky abajo), alternando—. Lo cazó este E2E el 23-09-2026, en
    // cuanto volvió a correr. El camino de «elegir temas» uno por uno ya lo
    // cubre la prueba de escritorio, donde ese botón sí se alcanza.
    await page.getByRole('button', { name: /Usar los temas sugeridos/ }).click()
    await esperarPlanArmado(page)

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

// «Nuevo PDC» con preguntas (dueño, 21-11-2026): una por pantalla, tocar una
// respuesta pasa sola a la siguiente. Desde el 29-12-2026 las preguntas siguen
// hasta el Word (temas → ¿sumar algo? → listo) y la tabla de siempre queda a un
// enlace, con el mismo plan.
test('con preguntas, una a la vez, llega hasta descargar', async ({ page }) => {
  await login(page, { conPreguntas: true })
  await page.goto('/nuevo-pdc')
  // La cuenta de pruebas tiene cuaderno: primero pregunta para quién es.
  const nivel = page.getByText('¿En qué nivel das clases?')
  const destino = page.getByText('¿Para quién es este PDC?')
  await expect(nivel.or(destino)).toBeVisible()
  if (await destino.isVisible())
    await page.getByRole('button', { name: /Para otra persona/ }).click()
  await expect(nivel).toBeVisible()
  await page.getByRole('button', { name: /Secundaria/ }).click()
  await expect(page.getByText('¿Qué área vas a planificar?')).toBeVisible()
  await page.getByRole('button', { name: 'Matemática', exact: true }).click()
  await expect(page.getByText('¿Para qué año?')).toBeVisible()
  await page.getByRole('button', { name: '1°', exact: true }).click()
  await expect(page.getByText('¿Qué PDC te toca?')).toBeVisible()
  // Lo que venga después (formato o encabezado, sólo la primera vez) también
  // se pasa con el botón grande.
  const temas = page.getByText('Estos temas te tocan')
  // Si el cuaderno de la cuenta llegó tarde, «para quién es» se pregunta al
  // final en vez de saltar de pregunta (24-11-2026).
  for (let i = 0; i < 5 && !(await temas.isVisible()); i++) {
    if (await destino.isVisible()) {
      await page.getByRole('button', { name: /Para otra persona/ }).click()
      await page.waitForTimeout(400)
      continue
    }
    await page.getByRole('button', { name: /Siguiente|Ver mis temas/ }).click()
    await page.waitForTimeout(800)
  }
  await expect(temas).toBeVisible({ timeout: 20_000 })
  await page.getByRole('button', { name: /Sí, armar con estos/ }).click()
  await expect(page.getByText('¿Quieres sumar algo?')).toBeVisible({ timeout: 45_000 })
  await page.getByRole('button', { name: /ver mi PDC/ }).click()
  await expect(page.getByText('Tu PDC está listo')).toBeVisible()
  await expect(page.getByText(/Semana 1/).first()).toBeVisible()
  await expect(page.getByRole('button', { name: /Descargar mi PDC/ })).toBeVisible()
  // La tabla de siempre, con el plan ya armado.
  await page.getByRole('button', { name: 'Quiero revisar y cambiar la tabla' }).click()
  await expect(
    page.getByRole('button', { name: 'Elegir temas', exact: true }).first(),
  ).toBeVisible()
  await expect(page.getByRole('button', { name: /Volver a armar el plan/ })).toBeVisible()
})
