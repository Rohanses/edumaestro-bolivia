import { mkdir, copyFile, readdir } from 'node:fs/promises'
const target = new URL('../public/ocr/', import.meta.url)
await mkdir(new URL('core/', target), { recursive: true })
await mkdir(new URL('lang/', target), { recursive: true })
await copyFile(
  new URL('../node_modules/tesseract.js/dist/worker.min.js', import.meta.url),
  new URL('worker.min.js', target),
)
const core = new URL('../node_modules/tesseract.js-core/', import.meta.url)
for (const name of await readdir(core))
  if (/^tesseract-core.*\.(js|wasm)$/.test(name))
    await copyFile(new URL(name, core), new URL(`core/${name}`, target))
await copyFile(
  new URL('../node_modules/@tesseract.js-data/spa/4.0.0/spa.traineddata.gz', import.meta.url),
  new URL('lang/spa.traineddata.gz', target),
)
console.log('OCR español preparado para procesamiento local.')
