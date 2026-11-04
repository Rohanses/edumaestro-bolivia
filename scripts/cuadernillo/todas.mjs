// Todas las clases ilustradas en un PDF, en el orden de las familias y grados.
import { jsPDF } from 'jspdf'
import { FAMILIAS, guiaPorId } from '../../src/lib/guiasClase/index.js'
import { paginaClase } from '../../src/lib/cuadernillo/paginaClase.js'
const [out, grado] = process.argv.slice(2)
const doc = new jsPDF({ unit: 'mm', format: 'letter', compress: true })
let n = 0
for (const g of grado ? [Number(grado)] : [4, 5, 6])
  for (const f of FAMILIAS.filter((f) => f.id !== 'matematica'))
    (f.guias[g] ?? []).forEach((guia, i) => {
      if (n++) doc.addPage()
      paginaClase(doc, { clase: { numero: i + 1, fecha: '' }, guia: guiaPorId(guia.id), curso: {}, total: 0, pie: `PDCFast Bolivia · ${f.nombre} · ${g}° de Primaria` })
    })
doc.save(out)
console.log(n, 'hojas')
