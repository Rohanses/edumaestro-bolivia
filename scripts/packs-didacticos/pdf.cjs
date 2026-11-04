// Convierte cada html/*.html en pdf/*.pdf con el tamaño de página que fija su CSS.
// Espera a las fuentes: sin Andika la hoja sale con otra letra y otro largo.
const { chromium } = require('playwright')
const fs = require('fs')
const path = require('path')
;(async () => {
  // En algunos equipos el navegador de Playwright está en otra ruta: CHROMIUM_PATH=/ruta.
  const b = await chromium.launch(process.env.CHROMIUM_PATH ? { executablePath: process.env.CHROMIUM_PATH } : {})
  const p = await b.newPage()
  // PACK_COLOR=1: la versión a colores (html-color → pdf-color).
  const suf = process.env.PACK_COLOR === '1' ? '-color' : ''
  const dir = path.join(__dirname, 'html' + suf)
  fs.mkdirSync(path.join(__dirname, 'pdf' + suf), { recursive: true })
  for (const f of fs.readdirSync(dir).filter((f) => f.endsWith('.html') && f.startsWith(process.env.SOLO || '')).sort()) {
    await p.goto('file://' + path.join(dir, f), { waitUntil: 'networkidle' })
    await p.evaluate(() => document.fonts.ready)
    await p.pdf({ path: path.join(__dirname, 'pdf' + suf, f.replace('.html', '.pdf')), preferCSSPageSize: true, printBackground: true })
  }
  await b.close()
})()
