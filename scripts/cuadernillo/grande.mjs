import { jsPDF } from 'jspdf'
import { POSES, dibujoPaso } from '../../src/lib/cuadernillo/figuras.js'
const [out, ...lista] = process.argv.slice(2)
const doc = new jsPDF({ unit: 'mm', format: 'letter' })
const nombres = lista.length ? lista : Object.keys(POSES)
nombres.forEach((n, i) => {
  const k = i % 12
  if (i && k === 0) doc.addPage()
  const w = 58, h = 46, x = 12 + (k % 3) * (w + 6), y = 10 + Math.floor(k / 3) * (h + 18)
  doc.setDrawColor(200); doc.setLineWidth(0.2); doc.rect(x, y, w, h)
  dibujoPaso(doc, { pose: n, x: 0.5 }, x, y, w, h)
  doc.setFontSize(9); doc.setTextColor(0); doc.text(n, x + 1, y + h + 5)
})
doc.save(out)
