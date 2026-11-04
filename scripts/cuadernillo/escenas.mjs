import { jsPDF } from 'jspdf'
import { dibujoPaso } from '../../src/lib/cuadernillo/figuras.js'
const [out, archivo] = process.argv.slice(2)
const lista = archivo ? (await import(archivo)).default : [
  { pose: 'saquePrepara', x: 0.4, balon: { tipo: 'voley', en: 'manoA', dy: -0.02 } },
  { pose: 'saqueAtras', x: 0.4, balon: { tipo: 'voley', en: 'manoA' }, flecha: { desde: 'manoD', hasta: [0.2, 0.75], comba: 0.3 } },
  { pose: 'saqueGolpe', x: 0.35, balon: { tipo: 'voley', en: 'manoD', dx: 0.08, dy: -0.12 }, flecha: { desde: [0.55, 0.5], hasta: [0.92, 0.12], comba: -0.2 } },
  { pose: 'voleo', x: 0.4, balon: { tipo: 'voley', en: 'cabeza', dx: 0.08, dy: -0.22 }, objetos: [{ tipo: 'red', x: 0.7 }] },
  { pose: 'botar', x: 0.4, balon: { tipo: 'basquet', en: 'manoD', dy: 0.2 }, objetos: [{ tipo: 'cono', x: 0.85 }] },
  { pose: 'tiroSoltar', x: 0.35, balon: { tipo: 'basquet', x: 0.62, y: 0.12 }, objetos: [{ tipo: 'canasta', x: 0.72 }] },
  { pose: 'patear', x: 0.35, balon: { tipo: 'futbol', en: 'pieD', dx: 0.1, dy: -0.04 }, objetos: [{ tipo: 'arco', x: 0.6 }] },
  { pose: 'pasePecho', x: 0.3, balon: { tipo: 'balon', en: 'manos', dx: 0.05 }, personas: [{ pose: 'pasePecho', x: 0.25 }, { pose: 'recibir', x: 0.78, espejo: true, pelo: 'largo' }] },
  { pose: 'saltarCuerda', x: 0.5, extras: [{ tipo: 'cuerdaSaltar' }] },
  { pose: 'golpeDerecha', x: 0.25, extras: [{ tipo: 'paleta' }], objetos: [{ tipo: 'mesa', x: 0.45 }], balon: { tipo: 'pelota', x: 0.6, y: 0.4 } },
  { pose: 'beber', x: 0.4, objetos: [{ tipo: 'vaso', x: 0.75 }, { tipo: 'manzana', x: 0.9 }] },
  { tablero: { n: 5, desde: 'b2', piezas: [{ t: 'torre', c: 'c3' }, { t: 'caballo', c: 'e5', negra: true }], marcas: ['c4', 'c5', 'c6'], flechas: [['c3', 'c6']] } },
]
const doc = new jsPDF({ unit: 'mm', format: 'letter' })
lista.forEach((spec, i) => {
  const k = i % 12
  if (i && k === 0) doc.addPage()
  const w = 58, h = 46, x = 12 + (k % 3) * (w + 6), y = 10 + Math.floor(k / 3) * (h + 18)
  doc.setDrawColor(200); doc.setLineWidth(0.2); doc.rect(x, y, w, h)
  dibujoPaso(doc, spec, x, y, w, h)
  doc.setFontSize(8); doc.setTextColor(0); doc.text(String(spec.nombre ?? spec.pose ?? 'tablero'), x + 1, y + h + 5)
})
doc.save(out)
