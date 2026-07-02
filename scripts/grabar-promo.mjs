// Graba la animación promocional (public/promo.html) como video usando el
// Chrome instalado (headless) + screencast de Puppeteer → promo.webm.
// Luego se convierte a MP4 con ffmpeg (ver comando en la conversación).
import puppeteer from 'puppeteer-core'

const CHROME = 'C:/Program Files/Google/Chrome/Application/chrome.exe'
const URL = 'https://pdcfaster.com/promo.html'
const WEBM = 'promo.webm'
const DURACION_MS = 24800 // un ciclo completo de las 5 escenas (3.8+4.2+6.2+5.2+5s)

const browser = await puppeteer.launch({
  executablePath: CHROME,
  headless: true,
  args: ['--window-size=1080,1920', '--hide-scrollbars', '--force-device-scale-factor=1'],
  defaultViewport: { width: 1080, height: 1920 },
})

try {
  const page = await browser.newPage()
  await page.goto(URL, { waitUntil: 'networkidle2', timeout: 60000 })

  // Reiniciar el reproductor para grabar desde la escena 1 exacta.
  await page.evaluate(() => document.getElementById('btnReiniciar')?.click())

  const grabacion = await page.screencast({ path: WEBM })
  await new Promise((r) => setTimeout(r, DURACION_MS))
  await grabacion.stop()
  console.log('✓ promo.webm grabado (' + DURACION_MS / 1000 + 's)')
} finally {
  await browser.close()
}
