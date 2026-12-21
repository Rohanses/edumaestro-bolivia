const { chromium } = require('playwright'); const fs = require('fs')
const lista = [...[3,4,5,6,7,8,9,10,12].map((n) => [`pol-${n}`, `t=pol&n=${n}`]), ...['cubo','prisma','piramide','cilindro','cono','esfera'].map((k) => [`cuerpo-${k}`, `t=c&k=${k}`])]
;(async () => {
  const b = await chromium.launch({ args: ['--use-gl=angle', '--use-angle=swiftshader', '--enable-unsafe-swiftshader'] })
  const p = await b.newPage(); p.on('pageerror', (e) => console.log('ERR', e.message))
  for (const [f, qs] of lista) {
    await p.goto(`http://localhost:8765/geo.html?${qs}`); await p.waitForFunction(() => window.__png, null, { timeout: 60000 })
    fs.writeFileSync(`/tmp/r3d/${f}.png`, Buffer.from((await p.evaluate(() => window.__png)).split(',')[1], 'base64')); console.log('ok', f)
  }
  await b.close()
})()
