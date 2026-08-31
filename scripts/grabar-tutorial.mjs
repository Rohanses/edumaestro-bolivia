// Graba el VIDEO TUTORIAL móvil (9:16): desde la búsqueda en Google hasta el
// PDC descargado en Word, usando el sitio REAL (pdcfaster.com) con una cuenta
// demo nueva (los 2 créditos de bienvenida permiten generar sin activación).
//
// Uso:  node scripts/grabar-tutorial.mjs <carpetaSalida>
//   → <carpetaSalida>/tutorial.webm  (convertir a MP4 con ffmpeg)
//   → <carpetaSalida>/descargas/*.docx  (prueba de que el flujo llegó al final)
//   → imprime el correo de la cuenta demo creada (borrarla después).
//
// La escena 1 usa scripts/tutorial-busqueda.html (búsqueda recreada: Google
// real bloquea navegadores automatizados). El resto es la app real.
import puppeteer from 'puppeteer-core'
import { mkdirSync, readdirSync } from 'node:fs'
import { fileURLToPath } from 'node:url'
import path from 'node:path'

const CHROME = 'C:/Program Files/Google/Chrome/Application/chrome.exe'
const AQUI = path.dirname(fileURLToPath(import.meta.url))
const SALIDA = process.argv[2] || AQUI
const DESCARGAS = path.join(SALIDA, 'descargas')
mkdirSync(DESCARGAS, { recursive: true })

// Esta cuenta NO EXISTE hasta que el script la crea, unas líneas más abajo: el
// correo lleva la marca de tiempo y se registra en el momento. La contraseña de
// aquí no abre nada de nadie, es la que se le pone a una cuenta desechable que
// luego se borra. No es un secreto y no hay que sacarla del código —confundirla
// con una credencial real ya hizo perder tiempo una vez—.
const EMAIL = `tutorial-demo-${Date.now()}@pdcfaster.com`
const PASSWORD = 'TutorialDemo2026!'
const TEMAS = ['Números naturales hasta cuatro cifras', 'Adición y sustracción']

const espera = (ms) => new Promise((r) => setTimeout(r, ms))

// ── Overlay: rótulos y "dedo" de tap (se re-inyecta tras cada goto) ────
async function prepararOverlay(page) {
  await page.evaluate(() => {
    if (document.getElementById('tut-rotulo')) return
    const r = document.createElement('div')
    r.id = 'tut-rotulo'
    r.style.cssText =
      'position:fixed;left:50%;bottom:84px;transform:translateX(-50%);z-index:2147483647;' +
      'background:rgba(15,23,42,.93);color:#fff;padding:13px 20px;border-radius:18px;' +
      'font:700 20px/1.35 system-ui,sans-serif;max-width:88%;text-align:center;opacity:0;' +
      'transition:opacity .4s;pointer-events:none;box-shadow:0 10px 30px rgba(0,0,0,.4)'
    document.body.appendChild(r)
    const d = document.createElement('div')
    d.id = 'tut-dedo'
    d.style.cssText =
      'position:fixed;z-index:2147483646;width:46px;height:46px;border-radius:50%;' +
      'background:rgba(37,99,235,.30);border:3px solid rgba(37,99,235,.95);' +
      'transform:translate(-50%,-50%) scale(.4);opacity:0;pointer-events:none;' +
      'transition:transform .25s,opacity .25s'
    document.body.appendChild(d)
  })
}

async function rotulo(page, texto, ms = 2200) {
  await prepararOverlay(page)
  await page.evaluate((t) => {
    const r = document.getElementById('tut-rotulo')
    r.textContent = t
    r.style.opacity = '1'
  }, texto)
  await espera(ms)
}

async function rotuloOff(page) {
  await page
    .evaluate(() => (document.getElementById('tut-rotulo').style.opacity = '0'))
    .catch(() => {})
  await espera(350)
}

/** Muestra el "dedo" en (x,y), pequeña pausa y devuelve tras ocultarlo. */
async function dedo(page, x, y) {
  await prepararOverlay(page)
  await page.evaluate(
    (px, py) => {
      const d = document.getElementById('tut-dedo')
      d.style.left = px + 'px'
      d.style.top = py + 'px'
      d.style.opacity = '1'
      d.style.transform = 'translate(-50%,-50%) scale(1)'
    },
    x,
    y,
  )
  await espera(420)
  await page.evaluate(() => {
    const d = document.getElementById('tut-dedo')
    d.style.opacity = '0'
    d.style.transform = 'translate(-50%,-50%) scale(.4)'
  })
}

/** Primer elemento visible que contenga el texto (botones/enlaces). */
async function buscarPorTexto(page, selector, texto) {
  const h = await page.evaluateHandle(
    (sel, txt) => {
      const els = [...document.querySelectorAll(sel)]
      return (
        els.find((e) => e.textContent.replace(/\s+/g, ' ').includes(txt) && e.offsetParent !== null) ||
        null
      )
    },
    selector,
    texto,
  )
  const el = h.asElement()
  if (!el) throw new Error(`No encontré "${texto}" (${selector})`)
  return el
}

async function tapElemento(page, el) {
  await el.evaluate((e) => e.scrollIntoView({ block: 'center', behavior: 'smooth' }))
  await espera(700)
  const box = await el.boundingBox()
  if (box) await dedo(page, box.x + box.width / 2, box.y + box.height / 2)
  await el.click()
  await espera(500)
}

async function tapTexto(page, selector, texto) {
  const el = await buscarPorTexto(page, selector, texto)
  await tapElemento(page, el)
}

/** Pill dentro de la sección cuyo <p> de etiqueta coincide (Grado/Trimestre). */
async function tapPillSeccion(page, etiqueta, pill) {
  const h = await page.evaluateHandle(
    (lbl, txt) => {
      const p = [...document.querySelectorAll('p')].find((e) => e.textContent.trim() === lbl)
      if (!p) return null
      return (
        [...p.parentElement.querySelectorAll('button')].find(
          (b) => b.textContent.trim() === txt,
        ) || null
      )
    },
    etiqueta,
    pill,
  )
  const el = h.asElement()
  if (!el) throw new Error(`No encontré la pill "${pill}" en "${etiqueta}"`)
  await tapElemento(page, el)
}

async function escribir(page, selector, texto) {
  const el = await page.waitForSelector(selector, { visible: true })
  await el.evaluate((e) => e.scrollIntoView({ block: 'center' }))
  await espera(400)
  const box = await el.boundingBox()
  if (box) await dedo(page, box.x + box.width / 2, box.y + box.height / 2)
  await el.click()
  await page.type(selector, texto, { delay: 85 })
  await espera(300)
}

// ── Navegador ──────────────────────────────────────────────────────────
const browser = await puppeteer.launch({
  executablePath: CHROME,
  headless: true,
  args: ['--window-size=540,960', '--hide-scrollbars', '--lang=es-419'],
  defaultViewport: { width: 540, height: 960, deviceScaleFactor: 2, isMobile: true, hasTouch: true },
})

try {
  const page = await browser.newPage()

  // Descargas permitidas hacia la carpeta de salida.
  const cdp = await browser.target().createCDPSession()
  await cdp.send('Browser.setDownloadBehavior', {
    behavior: 'allowAndName',
    downloadPath: DESCARGAS,
    eventsEnabled: true,
  })
  cdp.on('Browser.downloadWillBegin', (e) => console.log('↓ inicia descarga:', e.suggestedFilename))
  cdp.on('Browser.downloadProgress', (e) => {
    if (e.state !== 'inProgress') console.log('↓ descarga:', e.state)
  })
  page.on('console', (m) => {
    if (m.type() === 'error') console.log('[pagina]', m.text().slice(0, 200))
  })

  // ── ESCENA 1: búsqueda ────────────────────────────────────────────
  const busquedaUrl = 'file:///' + path.join(AQUI, 'tutorial-busqueda.html').replace(/\\/g, '/')
  await page.goto(busquedaUrl, { waitUntil: 'load' })
  const grabacion = await page.screencast({ path: path.join(SALIDA, 'tutorial.webm') })
  console.log('● Grabando…')

  await rotulo(page, 'Paso 1 · Búscala en Google 🔎', 1800)
  await escribir(page, '#q', 'pdcfast bolivia')
  await tapTexto(page, 'button', 'Buscar con Google')
  await espera(900)
  await rotuloOff(page)
  await tapTexto(page, 'a', 'PDCFast Bolivia')
  await page.waitForNavigation({ waitUntil: 'networkidle2', timeout: 60000 }).catch(() => {})

  // ── ESCENA 2: landing + registro ──────────────────────────────────
  await espera(1500)
  await rotulo(page, 'Paso 2 · Crea tu cuenta gratis ✍️', 2000)
  await rotuloOff(page)
  await tapTexto(page, 'a', 'Crear mi cuenta gratis')
  await espera(1800)

  await rotulo(page, 'Al registrarte recibes 2 créditos de regalo ⚡', 2200)
  await rotuloOff(page)
  await escribir(page, 'input[name="nombre_completo"]', 'María Fernández Quispe')
  await escribir(page, 'input[name="email"]', EMAIL)
  await escribir(page, 'input[name="password"]', PASSWORD)
  await tapTexto(page, 'label', 'He leído y acepto')
  await tapTexto(page, 'button', 'Crear cuenta')
  await page.waitForFunction(() => window.location.pathname === '/dashboard', { timeout: 45000 })
  await espera(2200)
  await rotulo(page, '¡Adentro! Sin trámites ni esperas ✅', 2200)
  await rotuloOff(page)

  // ── ESCENA 3: nuevo PDC · paso 1 ──────────────────────────────────
  await tapTexto(page, 'a[href="/nuevo-pdc"]', 'Nuevo')
  await espera(1500)
  await rotulo(page, 'Paso 3 · Los datos de tu clase 📋', 2200)
  await rotuloOff(page)

  await tapPillSeccion(page, 'Nivel', 'Primaria')
  // Primaria es multi-área: las áreas son botones-tarjeta, no un <select>.
  await tapTexto(page, 'button', 'Matemática')
  await espera(700)
  await tapPillSeccion(page, 'Grado', '3°')
  await escribir(page, 'input[name="paralelo"]', 'A')
  await tapPillSeccion(page, 'Trimestre', '1°')
  await espera(600)
  await tapTexto(page, 'button', 'Continuar al editor')
  await espera(1800)

  // ── ESCENA 4: temas + plan sugerido ───────────────────────────────
  await rotulo(page, 'Paso 4 · Elige tus temas del catálogo 📚', 2200)
  await rotuloOff(page)
  await tapTexto(page, 'button', 'Elegir temas')
  await espera(1600)
  for (const t of TEMAS) await tapTexto(page, 'button', t)
  await tapTexto(page, 'button', 'Usar 2 temas')
  await espera(1200)

  // Elegir temas NO genera: hay que pulsar "Generar plan con sugerencias" y
  // esperar a que las 4 semanas dejen de estar vacías.
  await tapTexto(page, 'button', 'Generar plan con sugerencias')
  await page.waitForFunction(() => !document.body.textContent.includes('Vacía'), {
    timeout: 45000,
  })
  await espera(1500)
  await rotulo(page, 'La app arma TODO el plan por ti ⚡', 2400)
  await rotuloOff(page)

  // Paseo por el plan generado.
  await page.evaluate(() => window.scrollBy({ top: 550, behavior: 'smooth' }))
  await espera(1400)
  await page.evaluate(() => window.scrollBy({ top: 550, behavior: 'smooth' }))
  await espera(1400)
  await page.evaluate(() => window.scrollBy({ top: -1100, behavior: 'smooth' }))
  await espera(1200)

  // ── ESCENA 5: vista previa + descarga ─────────────────────────────
  await tapTexto(page, 'button', 'Vista previa')
  await espera(2000)
  await rotulo(page, 'Así se verá tu documento 👀', 2200)
  await rotuloOff(page)
  await page.evaluate(() => {
    const m = [...document.querySelectorAll('div')].find((d) => d.scrollHeight > d.clientHeight + 50 && d.closest('[role="dialog"], .fixed'))
    if (m) m.scrollBy({ top: 500, behavior: 'smooth' })
  })
  await espera(1600)
  await tapTexto(page, 'button', 'Descargar .docx')
  // Si avisa que faltan secuencias, descargar igual.
  await espera(1200)
  await page
    .evaluate(() => {
      const b = [...document.querySelectorAll('button')].find((e) =>
        e.textContent.includes('Descargar igual'),
      )
      if (b) b.click()
    })
    .catch(() => {})

  // Confirmar que el .docx llegó a disco.
  let docx = ''
  for (let i = 0; i < 30 && !docx; i++) {
    await espera(1000)
    docx = readdirSync(DESCARGAS).find((f) => !f.endsWith('.crdownload')) || ''
  }
  if (!docx) throw new Error('La descarga del .docx no se completó')
  console.log('✓ Descargado:', docx)
  await espera(1500)
  await rotulo(page, '¡Tu PDC en Word, descargado! 🎉', 2600)
  await rotuloOff(page)

  // ── ESCENA 6: cierre ──────────────────────────────────────────────
  await page.evaluate(() => {
    const c = document.createElement('div')
    c.style.cssText =
      'position:fixed;inset:0;z-index:2147483647;display:flex;flex-direction:column;' +
      'align-items:center;justify-content:center;gap:14px;text-align:center;' +
      'background:linear-gradient(160deg,#0b2a6b,#1d4ed8 55%,#0ea5e9);color:#fff;' +
      'font-family:system-ui,sans-serif;opacity:0;transition:opacity .8s'
    c.innerHTML =
      '<div style="font-size:64px">⚡</div>' +
      '<div style="font-size:34px;font-weight:800">PDCFast Bolivia</div>' +
      '<div style="font-size:19px;opacity:.92">Tu PDC listo en minutos</div>' +
      '<div style="margin-top:10px;font-size:22px;font-weight:700;background:rgba(255,255,255,.16);padding:10px 22px;border-radius:999px">pdcfaster.com</div>' +
      '<div style="font-size:15px;opacity:.85">Regístrate hoy y recibe 2 créditos gratis</div>'
    document.body.appendChild(c)
    requestAnimationFrame(() => (c.style.opacity = '1'))
  })
  await espera(4200)

  await grabacion.stop()
  console.log('✓ tutorial.webm grabado')
  console.log('CUENTA_DEMO=' + EMAIL)
} finally {
  await browser.close()
}
