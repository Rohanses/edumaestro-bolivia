// Convierte html-familia/*.html (y html-familia-color/) en PDF con el tamaño de página de su CSS.
// Espera a las fuentes: sin Andika la hoja sale con otra letra y otro largo.
const { chromium } = require('playwright')
const fs = require('fs')
const path = require('path')
;(async () => {
  const b = await chromium.launch(process.env.CHROMIUM_PATH ? { executablePath: process.env.CHROMIUM_PATH } : {})
  const p = await b.newPage()
  for (const suf of ['', '-color']) {
    const dir = path.join(__dirname, 'html-familia' + suf)
    const out = path.join(__dirname, 'pdf-familia' + suf)
    fs.mkdirSync(out, { recursive: true })
    for (const f of fs.readdirSync(dir).filter((f) => f.endsWith('.html')).sort()) {
      await p.goto('file://' + path.join(dir, f), { waitUntil: 'networkidle' })
      await p.evaluate(() => document.fonts.ready)
      await p.pdf({ path: path.join(out, f.replace('.html', '.pdf')), preferCSSPageSize: true, printBackground: true })
    }
  }
  await b.close()
})()
