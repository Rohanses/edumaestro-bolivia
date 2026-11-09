import { COMPRIMIR } from './pdfComprimido.js'
import { dibujarDePregunta } from './dibujoPregunta.js'
import { codigoDeEstudiante } from './asistenciaCuaderno.js'
import {
  MARCA,
  TIPOS,
  disenoDePrueba as disenoConVersion,
  etiquetasDe,
  ordenDeVersion,
  textoQRHoja,
  tipoDe,
  valorDe,
} from './hojaRespuestas.js'
import { tituloFormal } from './estiloFormalPdf.js'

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
// La caja del dibujo de una pregunta (mm): a la derecha del enunciado.
const DIBUJO = { ancho: 44, alto: 36 }
const ddmmaaaa = (iso) => (iso ? `${iso.slice(8, 10)}/${iso.slice(5, 7)}/${iso.slice(0, 4)}` : '')

/** El diseño de ESTA prueba (vive en hojaRespuestas.js; se reexporta por compatibilidad). */
export const disenoDePrueba = (prueba, version = 'A') => disenoConVersion(prueba, version)

/** Qué versión le toca a cada hoja: A, B, A, B… por el orden de la lista. */
export const versionDeHoja = (prueba, i) => (prueba?.versiones && i % 2 === 1 ? 'B' : 'A')

function dibujarHoja(
  doc,
  { diseno, dy, titulo, nombre, curso, fecha, institucion, qr, version = null },
) {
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
  doc.text(
    doc
      .splitTextToSize(
        `HOJA DE RESPUESTAS${version ? ` · VERSIÓN ${version}` : ''} · ${titulo}`,
        ancho,
      )
      .slice(0, 2),
    x,
    dy + 11,
  )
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
    diseno.recuadros?.length
      ? 'Rellena UNA burbuja por pregunta (en los recuadros, una por cifra), con lápiz oscuro. No dobles la hoja.'
      : 'Rellena por completo UNA burbuja por pregunta, con lápiz oscuro o bolígrafo. No dobles la hoja.',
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
    // La abierta la rellena el maestro: los puntos que sacó.
    if (p.tipo === TIPOS.ABIERTA && p.burbujas.length) {
      const ultima = p.burbujas[p.burbujas.length - 1]
      doc.setFontSize(5.5)
      doc.setTextColor(...COLOR.suave)
      doc.text('pts', ultima.x + ultima.r + 0.8, dy + p.y + 0.8)
    }
    if (p.numerica) {
      doc.setFont('helvetica', 'normal')
      doc.setFontSize(7)
      doc.setTextColor(...COLOR.suave)
      doc.text('número: ver recuadro', p.xNumero + 9, dy + p.y + 0.9)
    }
  }

  // Respuesta numérica: casillas para escribir la cifra y, debajo, sus burbujas 0-9.
  for (const r of diseno.recuadros ?? []) {
    doc.setDrawColor(...COLOR.letra)
    doc.setLineWidth(0.25)
    doc.rect(r.x, dy + r.y, r.ancho, r.alto, 'S')
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(8)
    doc.setTextColor(...COLOR.texto)
    doc.text(String(r.numero), r.x + 2, dy + r.y + 4.2)
    doc.setDrawColor(...COLOR.texto)
    doc.setLineWidth(0.2)
    // Casillas angostas: entre ellas queda lugar para la coma impresa.
    for (const c of r.casillas) doc.rect(c.x - 2.4, dy + c.y, 4.8, 6.5, 'S')
    if (r.coma) {
      doc.setFont('helvetica', 'bold')
      doc.setFontSize(16)
      doc.text(',', r.coma.x, dy + r.coma.y + 6, { align: 'center' })
    }
  }
  for (const c of diseno.cifras ?? []) {
    for (const b of c.burbujas) {
      doc.setDrawColor(...COLOR.texto)
      doc.setLineWidth(0.3)
      doc.circle(b.x, dy + b.y, b.r, 'S')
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
export async function crearHojasPdf({
  trabajo,
  curso,
  config = {},
  enBlanco = 0,
  doc: previo = null,
}) {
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
  // Las dos versiones tienen la misma geometría (ordenDeVersion): cambian
  // los rótulos y el QR, no dónde están las burbujas.
  const disenos = { A: disenoDePrueba(trabajo.prueba, 'A'), B: disenoDePrueba(trabajo.prueba, 'B') }
  const diseno = disenos.A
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
    const version = versionDeHoja(trabajo.prueba, i)
    const qr = await QRCode.toDataURL(textoQRHoja(trabajo.id, hoja.codigo, version), {
      margin: 0,
      width: 220,
    })
    dibujarHoja(doc, {
      diseno: disenos[version],
      version: trabajo.prueba.versiones ? version : null,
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
export async function crearCuestionarioPdf({
  trabajo,
  curso,
  config = {},
  doc: previo = null,
  cursoTexto = null,
  version = 'A',
  cargarImagen,
}) {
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

  // El cuestionario lleva el título formal; la HOJA de respuestas no se toca:
  // su geometría es la que lee la cámara.
  const conVersion = Boolean(trabajo.prueba.versiones)
  y = tituloFormal(doc, `${txt(trabajo.titulo)}${conVersion ? ` · VERSIÓN ${version}` : ''}`, {
    y: y - 6,
    x1: M,
    x2: ancho - M,
    tam: 13,
    subtitulo: [txt(cursoTexto ?? curso?.label), ddmmaaaa(trabajo.fecha), txt(config.institucion)]
      .filter(Boolean)
      .join(' · '),
  })
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(9)
  doc.setTextColor(...COLOR.suave)
  y += 2
  const hayAbiertas = trabajo.prueba.preguntas.some((p) => tipoDe(p) === TIPOS.ABIERTA)
  doc.text(
    hayAbiertas
      ? 'Marca tus respuestas en la HOJA DE RESPUESTAS. Las preguntas abiertas se responden aquí.'
      : 'Marca tus respuestas en la HOJA DE RESPUESTAS, no en este cuestionario.',
    M,
    y,
  )
  y += 8

  // En la versión B las preguntas van en otro orden (el de su hoja).
  const orden = ordenDeVersion(trabajo.prueba, version)
  for (const [i, original] of orden.entries()) {
    const p = trabajo.prueba.preguntas[original]
    const tipo = tipoDe(p)
    const valor = valorDe(p)
    const puntos =
      valor > 1 || tipo === TIPOS.ABIERTA ? ` (${valor} ${valor === 1 ? 'punto' : 'puntos'})` : ''
    // Con dibujo (banco de EF), el dibujo va a la derecha y el texto se angosta.
    const conDibujo = Boolean(p.dibujo)
    const anchoTexto = ancho - 2 * M - (conDibujo ? DIBUJO.ancho + 6 : 0)
    const enunciado = doc.splitTextToSize(
      `${i + 1}. ${txt(p.texto) || '______________________'}${puntos}`,
      anchoTexto,
    )
    const etiquetas = etiquetasDe(p)
    const opciones =
      tipo === TIPOS.ABIERTA
        ? []
        : tipo === TIPOS.NUMERICA
          ? [
              `Respuesta: un número${p.decimales ? ` con ${p.decimales} ${p.decimales === 1 ? 'decimal' : 'decimales'}` : ''}. Escríbelo en el recuadro ${i + 1} de tu hoja y rellena sus burbujas.`,
            ]
          : tipo === TIPOS.VF
            ? ['V) Verdadero      F) Falso']
            : p.opciones.flatMap((o, k) =>
                doc.splitTextToSize(`${etiquetas[k]}) ${txt(o) || '__________'}`, anchoTexto - 6),
              )
    // La abierta deja renglones para escribir: más puntos, más espacio.
    const renglones = tipo === TIPOS.ABIERTA ? 2 + valor : 0
    const altoTexto = (enunciado.length + opciones.length) * 4.6 + renglones * 7
    const necesita = Math.max(altoTexto, conDibujo ? DIBUJO.alto : 0) + 4
    if (y + necesita > alto - M) {
      doc.addPage('letter', 'portrait')
      y = M
    }
    const arriba = y
    if (conDibujo) {
      await dibujarDePregunta(
        doc,
        p.dibujo,
        ancho - M - DIBUJO.ancho,
        y - 3.5,
        DIBUJO.ancho,
        DIBUJO.alto,
        { cargarImagen },
      )
      doc.setTextColor(...COLOR.texto)
    }
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(10)
    doc.setTextColor(...COLOR.texto)
    doc.text(enunciado, M, y)
    y += enunciado.length * 4.6
    doc.setFont('helvetica', 'normal')
    if (opciones.length) doc.text(opciones, M + 6, y)
    y += opciones.length * 4.6
    if (renglones) {
      doc.setDrawColor(...COLOR.letra)
      doc.setLineWidth(0.2)
      for (let k = 0; k < renglones; k++) {
        y += 7
        doc.line(M + 6, y, ancho - M, y)
      }
      y += 2
    }
    if (conDibujo) y = Math.max(y, arriba + DIBUJO.alto - 3.5)
    y += 4
  }
  return doc
}
