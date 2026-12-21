const { chromium } = require('playwright'); const fs = require('fs')
;(async () => {
  const b = await chromium.launch({ args: ['--use-gl=angle', '--use-angle=swiftshader', '--enable-unsafe-swiftshader'] })
  const p = await b.newPage(); p.on('console', (m) => console.log(m.text())); p.on('pageerror', (e) => console.log('ERR', e.message))
  for (const c of [10, 20, 50, 100, 200]) {
    await p.goto(`http://localhost:8765/bill2.html?b=${c}`); await p.waitForFunction(() => window.__png, null, { timeout: 60000 })
    const d = await p.evaluate(() => window.__png); fs.writeFileSync(`/tmp/r3d/out/nb${c}.png`, Buffer.from(d.split(',')[1], 'base64')); console.log('ok', c)
  }
  await b.close()
})()
