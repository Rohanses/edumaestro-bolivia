import { jsPDF } from 'jspdf'
import { POSES, dibujoPaso } from '../../src/lib/cuadernillo/figuras.js'
const out = process.argv[2]
const doc = new jsPDF({ unit: 'mm', format: 'letter' })
const nombres = Object.keys(POSES)
const cols = 5, w = 38, h = 46
nombres.forEach((n, i) => {
  const k = i % 30
  if (i && k === 0) doc.addPage()
  const x = 8 + (k % cols) * (w + 2), y = 8 + Math.floor(k / cols) * (h + 0)
  doc.setDrawColor(200); doc.setLineWidth(0.2); doc.rect(x, y, w, h - 4)
  dibujoPaso(doc, { pose: n, x: 0.5 }, x, y, w, h - 10)
  doc.setFontSize(7); doc.setTextColor(0); doc.text(n, x + 1, y + h - 5.5)
})
doc.save(out)
