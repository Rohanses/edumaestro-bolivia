// Muestra: la página del estudiante y la hoja de registro de unas guías.
import { jsPDF } from 'jspdf'
import { guiaPorId } from '../../src/lib/guiasClase/index.js'
import { paginaClase, hojaRegistro } from '../../src/lib/cuadernillo/paginaClase.js'
const [out, ...ids] = process.argv.slice(2)
const doc = new jsPDF({ unit: 'mm', format: 'letter' })
const curso = { label: '4° A', grado: '4', students: ['ALANOCA MAMANI, Ana','CHOQUE QUISPE, Luis','FLORES CONDORI, Sofía','GUTIÉRREZ ROJAS, Mateo','HUANCA TICONA, Valeria'].map((name) => ({ name })) }
ids.forEach((id, i) => {
  const guia = guiaPorId(id)
  if (i) doc.addPage()
  curso.grado = id.match(/\d/)?.[0]
  paginaClase(doc, { clase: { numero: i + 1, fecha: '' }, guia, curso, total: 12, pie: `PDCFast Bolivia · ${guia.familia}` })
  if (process.env.REG) { doc.addPage(); hojaRegistro(doc, { clase: { numero: i + 1 }, guia, curso, config: { area: 'Educación Física' } }) }
})
doc.save(out)
