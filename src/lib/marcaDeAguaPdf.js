import { identidadCargada, llevaMarcaDeAgua } from './identidadInstitucional.js'

/**
 * La marca de agua en cada hoja de un PDF de jsPDF (pedido del usuario,
 * 08-11-2026: «en todas»). El escudo ya viene aclarado (`imagenes.marca`, ver
 * `marcaDeAgua.js`), así que se dibuja encima del contenido sin taparlo: jsPDF no
 * deja meter una imagen DEBAJO de lo que ya se dibujó. Se incrusta una sola vez
 * (mismo alias) aunque el cuaderno tenga cien hojas.
 */
export function marcaDeAguaEnTodasLasHojas(doc, dada) {
  // Sin identidad explícita, la ya cargada (los PDF síncronos no pueden esperarla).
  const identidad = dada ?? identidadCargada()
  if (!llevaMarcaDeAgua(identidad)) return false
  const total = doc.getNumberOfPages()
  try {
    for (let p = 1; p <= total; p += 1) {
      doc.setPage(p)
      const w = doc.internal.pageSize.getWidth()
      const h = doc.internal.pageSize.getHeight()
      const lado = Math.min(w, h) * 0.62
      doc.addImage(identidad.imagenes.marca, 'PNG', (w - lado) / 2, (h - lado) / 2 + 4, lado, lado, 'marca-de-agua', 'FAST')
    }
    return true
  } catch {
    // Una imagen rota no puede impedir la descarga del cuaderno.
    return false
  }
}
