// Genera public/og-imagen.png (1200×630) para Open Graph / WhatsApp.
import puppeteer from 'puppeteer-core'
import { join, dirname } from 'node:path'
import { fileURLToPath } from 'node:url'

const CHROME = 'C:/Program Files/Google/Chrome/Application/chrome.exe'
const DESTINO = join(dirname(fileURLToPath(import.meta.url)), '..', 'public', 'og-imagen.png')

const html = `<!doctype html><html><head><meta charset="utf-8"><style>
  * { margin: 0; box-sizing: border-box; }
  body { width: 1200px; height: 630px; display: flex; flex-direction: column;
         align-items: center; justify-content: center; gap: 22px;
         background: linear-gradient(160deg, #0b2a6b, #1d4ed8 55%, #0ea5e9);
         font-family: 'Segoe UI', system-ui, sans-serif; color: #fff; text-align: center; }
  .rayo { font-size: 110px; filter: drop-shadow(0 6px 18px rgba(0,0,0,.35)); }
  h1 { font-size: 84px; font-weight: 800; letter-spacing: -1px; }
  h1 span { color: #fbbf24; }
  p.claim { font-size: 40px; opacity: .95; font-weight: 500; }
  .url { margin-top: 10px; font-size: 34px; font-weight: 700;
         background: rgba(255,255,255,.16); padding: 14px 40px; border-radius: 999px; }
  p.regalo { font-size: 26px; opacity: .85; }
</style></head><body>
  <div class="rayo">⚡</div>
  <h1>PDCFast <span>Bolivia</span></h1>
  <p class="claim">Tu Plan de Desarrollo Curricular, listo en minutos</p>
  <div class="url">pdcfaster.com</div>
  <p class="regalo">Regístrate gratis y recibe 2 créditos de regalo · RM N° 0001/2026</p>
</body></html>`

const browser = await puppeteer.launch({
  executablePath: CHROME,
  headless: true,
  defaultViewport: { width: 1200, height: 630, deviceScaleFactor: 1 },
})
try {
  const page = await browser.newPage()
  await page.setContent(html, { waitUntil: 'networkidle0' })
  await new Promise((r) => setTimeout(r, 400))
  await page.screenshot({ path: DESTINO })
  console.log('✓', DESTINO)
} finally {
  await browser.close()
}
