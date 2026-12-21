const { chromium } = require('playwright'); const fs = require('fs')
;(async () => {
  const b = await chromium.launch({ args: ['--use-gl=angle', '--use-angle=swiftshader', '--enable-unsafe-swiftshader'] })
  const p = await b.newPage(); p.on('pageerror', (e) => console.log('ERR', e.message))
  for (const k of ['mercurio','venus','tierra','marte','jupiter','saturno','urano','neptuno']) {
    await p.goto(`http://localhost:8765/planeta.html?p=${k}`); await p.waitForFunction(() => window.__png, null, { timeout: 60000 })
    fs.writeFileSync(`/tmp/r3d/pl-${k}.png`, Buffer.from((await p.evaluate(() => window.__png)).split(',')[1], 'base64'))
  }
  await b.close()
})()
