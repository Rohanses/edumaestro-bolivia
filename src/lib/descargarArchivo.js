/**
 * Entrega un archivo generado en la app como descarga.
 *
 * POR QUÉ (08-10-2026): «no puedo descargar los documentos» desde el celular.
 * La app armaba el documento y registraba la descarga, pero el archivo no
 * llegaba. Los PDC en Word liberaban el archivo (revokeObjectURL) en el mismo
 * instante del clic, y el cuaderno unido al segundo: Android, sobre todo con la
 * app instalada, lee el archivo DESPUÉS del clic y lo encontraba ya liberado.
 * jsPDF y la librería del Excel esperan 40-60 s; aquí, lo mismo.
 */
export function descargarArchivo(blob, nombre) {
  const url = URL.createObjectURL(blob)
  const a = document.createElement('a')
  a.href = url
  a.download = nombre
  a.rel = 'noopener'
  a.style.display = 'none'
  document.body.appendChild(a)
  a.click()
  a.remove()
  setTimeout(() => URL.revokeObjectURL(url), 60_000)
}
