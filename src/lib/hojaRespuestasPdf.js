import { COMPRIMIR } from './pdfComprimido.js'
import { codigoDeEstudiante } from './asistenciaCuaderno.js'
import { LETRAS, MARCA, disenoHoja, textoQRHoja } from './hojaRespuestas.js'

/**
 * Lo que se imprime de una prueba: las hojas de respuestas (una por estudiante,
 * con su nombre y su QR) y, si el maestro escribió las preguntas, el
 * cuestionario.
 *
 * La geometría NO se decide aquí: sale de disenoHoja(), la misma que usa el
 * lector. Aquí sólo se dibuja.
 */

const COLOR = {
  tinta: [0, 0, 0],
  texto: [31, 41, 55],
  suave: [110, 118, 130],
  letra: [175, 180, 188],
}
const txt = (v) => String(v ?? '').trim()
const ddmmaaaa = (iso) => (iso ? `${iso.slice(8, 10)}/${iso.slice(5, 7)}/${iso.slice(0, 4)}` : '')

/** El diseño de ESTA prueba: cuántas burbujas lleva cada pregunta. */
export const disenoDePrueba = (prueba) =>
  disenoHoja(
    prueba.preguntas.length,
    prueba.opciones,
    prueba.preguntas.map((p) => p.opciones.length),
  )

function dibujarHoja(doc, { diseno, dy, titulo, nombre, curso, fecha, institucion, qr }) {
  const { lado } = MARCA
  doc.setFillColor(...COLOR.tinta)
  for (const m of diseno.marcas) doc.rect(m.x - lado / 2, dy + m.y - lado / 2, lado, lado, 'F')

  doc.addImage(
    qr,
    'PNG',
    diseno.qr.x,
    dy + diseno.qr.y,
    diseno.qr.lado,
    diseno.qr.lado,
    undefined,
    'FAST',
  )

  const x = 22
  const ancho = diseno.qr.x - x - 4
  doc.setTextColor(...COLOR.texto)
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(10)
  doc.text(doc.splitTextToSize(`HOJA DE RESPUESTAS · ${titulo}`, ancho).slice(0, 2), x, dy + 11)
  doc.setFontSize(11)
  doc.text(
    doc.splitTextToSize(nombre || 'Nombre: ______________________________', ancho)[0],
    x,
    dy + 21,
  )
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(8)
  doc.setTextColor(...COLOR.suave)
  doc.text([curso, fecha, institucion].filter(Boolean).join(' · ').slice(0, 90), x, dy + 27)
  doc.text(
    'Rellena por completo UNA burbuja por pregunta, con lápiz oscuro o bolígrafo. No dobles la hoja.',
    x,
    dy + 33,
  )

  for (const p of diseno.preguntas) {
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(9)
    doc.setTextColor(...COLOR.texto)
    doc.text(String(p.numero), p.xNumero + 6, dy + p.y + 1.2, { align: 'right' })
    for (const b of p.burbujas) {
      doc.setDrawColor(...COLOR.texto)
      doc.setLineWidth(0.3)
      doc.circle(b.x, dy + b.y, b.r, 'S')
      // La letra va clara: si la burbuja queda en blanco, su gris no debe
      // confundirse con una marca (el lector exige mucho más oscuro).
      doc.setFont('helvetica', 'normal')
      doc.setFontSize(6)
      doc.setTextColor(...COLOR.letra)
      doc.text(b.letra, b.x, dy + b.y + 0.8, { align: 'center' })
    }
  }
}

/**
 * Las hojas de respuestas de un curso. Media carta cuando entra: dos por
 * página, con una línea para cortar.
 */
export async function crearHojasPdf({ trabajo, curso, config = {}, enBlanco = 0, doc: previo = null }) {
  const [{ jsPDF }, { default: QRCode }] = await Promise.all([import('jspdf'), import('qrcode')])
  // Con `doc`, las hojas se agregan al final de un PDF que ya existe
  // (imprimir varias pruebas juntas, lib/evaluacionesPdf.js).
  const doc =
    previo ??
    new jsPDF({
      compress: COMPRIMIR,
      orientation: 'portrait',
      unit: 'mm',
      format: 'letter',
    })
  const diseno = disenoDePrueba(trabajo.prueba)
  const porPagina = diseno.media ? 2 : 1

  const hojas = []
  for (const estudiante of curso.students ?? []) {
    hojas.push({
      nombre: txt(estudiante.name),
      codigo: await codigoDeEstudiante(estudiante, curso),
    })
  }
  // Hojas sin nombre para quien llegó nuevo: su QR dice sólo la prueba, y al
  // leerla el maestro elige de la lista a quién pertenece.
  for (let i = 0; i < enBlanco; i++) hojas.push({ nombre: '', codigo: 'libre' })

  for (const [i, hoja] of hojas.entries()) {
    const k = i % porPagina
    if ((i > 0 || previo) && k === 0) doc.addPage('letter', 'portrait')
    const dy = k * diseno.alto
    if (porPagina === 2 && k === 1) {
      doc.setDrawColor(...COLOR.suave)
      doc.setLineDashPattern([1.5, 1.5], 0)
      doc.setLineWidth(0.2)
      doc.line(5, dy, diseno.ancho - 5, dy)
      doc.setLineDashPattern([], 0)
    }
    const qr = await QRCode.toDataURL(textoQRHoja(trabajo.id, hoja.codigo), {
      margin: 0,
      width: 220,
    })
    dibujarHoja(doc, {
      diseno,
      dy,
      titulo: txt(trabajo.titulo),
      nombre: hoja.nombre,
      curso: txt(curso.label),
      fecha: ddmmaaaa(trabajo.fecha),
      institucion: txt(config.institucion),
      qr,
    })
  }
  return doc
}

/** El cuestionario, para imprimir o copiar en la pizarra. */
export async function crearCuestionarioPdf({ trabajo, curso, config = {}, doc: previo = null, cursoTexto = null }) {
  const { jsPDF } = await import('jspdf')
  const doc =
    previo ??
    new jsPDF({
      compress: COMPRIMIR,
      orientation: 'portrait',
      unit: 'mm',
      format: 'letter',
    })
  if (previo) doc.addPage('letter', 'portrait')
  const ancho = doc.internal.pageSize.getWidth()
  const alto = doc.internal.pageSize.getHeight()
  const M = 18
  let y = M

  doc.setTextColor(...COLOR.texto)
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(13)
  doc.text(txt(trabajo.titulo), M, y)
  y += 6
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(9)
  doc.setTextColor(...COLOR.suave)
  doc.text(
    [txt(cursoTexto ?? curso?.label), ddmmaaaa(trabajo.fecha), txt(config.institucion)]
      .filter(Boolean)
      .join(' · '),
    M,
    y,
  )
  y += 5
  doc.text('Marca tus respuestas en la HOJA DE RESPUESTAS, no en este cuestionario.', M, y)
  y += 8

  for (const [i, p] of trabajo.prueba.preguntas.entries()) {
    const enunciado = doc.splitTextToSize(
      `${i + 1}. ${txt(p.texto) || '______________________'}`,
      ancho - 2 * M,
    )
    const opciones = p.opciones.flatMap((o, k) =>
      doc.splitTextToSize(`${LETRAS[k]}) ${txt(o) || '__________'}`, ancho - 2 * M - 6),
    )
    const necesita = (enunciado.length + opciones.length) * 4.6 + 4
    if (y + necesita > alto - M) {
      doc.addPage('letter', 'portrait')
      y = M
    }
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(10)
    doc.setTextColor(...COLOR.texto)
    doc.text(enunciado, M, y)
    y += enunciado.length * 4.6
    doc.setFont('helvetica', 'normal')
    doc.text(opciones, M + 6, y)
    y += opciones.length * 4.6 + 4
  }
  return doc
}
