/**
 * Junta varios PDF de jsPDF en uno solo, en orden: el cuaderno con sus anexos
 * (PDC, guías, evaluaciones, proyecto) en UNA descarga (pedido del usuario,
 * 07-10-2026: «todo debe estar ahí»). pdf-lib se carga sólo al exportar.
 *
 * @param docs jsPDF (o ArrayBuffer) en el orden en que deben salir
 * @returns Uint8Array del PDF unido
 */
export async function unirPdfs(docs = []) {
  const { PDFDocument } = await import('pdf-lib')
  const unido = await PDFDocument.create()
  for (const d of docs.filter(Boolean)) {
    const bytes = d instanceof ArrayBuffer || ArrayBuffer.isView(d) ? d : d.output('arraybuffer')
    const pdf = await PDFDocument.load(bytes)
    const paginas = await unido.copyPages(pdf, pdf.getPageIndices())
    for (const p of paginas) unido.addPage(p)
  }
  return unido.save()
}
