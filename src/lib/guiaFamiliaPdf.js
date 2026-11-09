import { jsPDF } from 'jspdf'
import {
  ESCALONES_GUIA,
  HABLAR_MAESTRA,
  IDEAS,
  PIE,
  QUE_ES,
  QUE_ES_SECUNDARIA,
  REGLAS,
} from './guiaFamilia.js'
import { FORMAL, seccionFormal } from './estiloFormalPdf.js'

/**
 * La guía para la familia en papel (lib/guiaFamilia.js): la hoja general y una
 * hoja por área (Primaria) o la de las capacidades (Secundaria).
 *
 * En blanco y negro a propósito: muchas familias imprimen en una fotocopiadora
 * del barrio y el color sale caro o gris. Helvetica de jsPDF: sin emojis ni
 * flechas, que no están en WinAnsi y salen como cuadritos.
 */
const M = 14
const NEGRO = [30, 30, 30]
const GRIS = [95, 95, 95]
const LINEA = [190, 190, 190]

const limpio = (t) =>
  String(t ?? '')
    // Emojis y símbolos fuera de WinAnsi: se quitan, el texto se entiende sin ellos.
    .replace(/[\u{1F000}-\u{1FFFF}\u{2600}-\u{27BF}]|\u{FE0F}|\u{200D}/gu, '')
    .replace(/[→›]/g, '>')
    .replace(/−/g, '-')
    .replace(/\s+/g, ' ')
    .trim()

function crearEscritor(doc) {
  const ancho = doc.internal.pageSize.getWidth()
  const alto = doc.internal.pageSize.getHeight()
  const util = ancho - 2 * M
  let y = M
  const salto = (h) => {
    if (y + h > alto - M - 8) {
      doc.addPage()
      y = M
    }
  }
  const parrafo = (
    texto,
    { tam = 10, negrita = false, color = NEGRO, sangria = 0, antes = 0 } = {},
  ) => {
    // Los subtítulos (negrita y grandes) con serifa, como el resto de documentos.
    doc.setFont(negrita && tam >= 11 ? 'times' : 'helvetica', negrita ? 'bold' : 'normal')
    doc.setFontSize(negrita && tam >= 11 ? tam + 1 : tam)
    doc.setTextColor(...color)
    const lineas = doc.splitTextToSize(limpio(texto), util - sangria)
    const h = lineas.length * tam * 0.42 + 1.2
    salto(h + antes)
    y += antes
    doc.text(lineas, M + sangria, y + tam * 0.35)
    y += h
  }
  const banda = (texto) => {
    salto(12)
    seccionFormal(doc, limpio(texto), { x: M, y: y + 6.2, ancho: util, alto: 9, tam: 12.5 })
    y += 12
  }
  const raya = () => {
    doc.setDrawColor(...LINEA)
    doc.line(M, y + 1, M + util, y + 1)
    y += 3
  }
  const casilla = (texto) => {
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(9.5)
    const lineas = doc.splitTextToSize(limpio(texto), util - 9)
    const h = lineas.length * 4 + 1.5
    salto(h)
    doc.setDrawColor(...NEGRO)
    doc.rect(M + 1, y + 0.6, 3.6, 3.6)
    doc.setTextColor(...NEGRO)
    doc.text(lineas, M + 7, y + 3.5)
    y += h
  }
  const pie = () => {
    const n = doc.getNumberOfPages()
    for (let i = 1; i <= n; i++) {
      doc.setPage(i)
      doc.setDrawColor(...FORMAL.linea)
      doc.setLineWidth(0.15)
      doc.line(M, alto - M - 2, M + util, alto - M - 2)
      doc.setFont('times', 'italic')
      doc.setFontSize(7.5)
      doc.setTextColor(...GRIS)
      doc.text(doc.splitTextToSize(PIE, util - 16), M, alto - M + 2)
      doc.text(`${i} / ${n}`, M + util, alto - M + 2, { align: 'right' })
    }
  }
  const nuevaHoja = () => {
    doc.addPage()
    y = M
  }
  return { parrafo, banda, raya, casilla, pie, nuevaHoja }
}

/** Arma el PDF y devuelve el documento de jsPDF (para descargarPdf). */
export function guiaFamiliaPdf(guia, { apodo = '' } = {}) {
  const doc = new jsPDF({ unit: 'mm', format: 'a4' })
  const w = crearEscritor(doc)
  const sec = guia.nivel === 'Secundaria'

  w.banda('Guía para la familia · Estrategia Nacional')
  w.parrafo(`${apodo ? `${apodo} · ` : ''}${guia.titulo}`, { tam: 11, negrita: true })
  w.parrafo('¿Qué es y cómo ayudo en casa?', { tam: 14, negrita: true, antes: 2 })
  w.parrafo(sec ? QUE_ES_SECUNDARIA : QUE_ES, { antes: 1 })
  w.parrafo('5 reglas de oro', { tam: 12, negrita: true, antes: 4 })
  REGLAS.forEach((r, i) => w.parrafo(`${i + 1}. ${r}`, { sangria: 2 }))
  w.parrafo('¿En qué escalón está?', { tam: 12, negrita: true, antes: 4 })
  for (const e of ESCALONES_GUIA)
    w.parrafo(`${e.nombre} (${e.estrategia}): ${e.que}`, { sangria: 2 })
  if (!sec) {
    w.parrafo('Sin celular, todos los días', { tam: 12, negrita: true, antes: 4 })
    for (const i of IDEAS)
      w.parrafo(`${i.area === 'mat' ? 'Matemática' : 'Lenguaje'}: ${i.texto}`, { sangria: 2 })
  }
  w.parrafo(HABLAR_MAESTRA, { negrita: true, antes: 4 })

  for (const area of guia.areas) {
    w.nuevaHoja()
    w.banda(`${guia.titulo} · ${area.nombre}`)
    w.parrafo(
      sec
        ? 'Una actividad en casa por capacidad. Marque la casilla cuando ya lo haga solo.'
        : `Los ${area.aprendizajes.length} aprendizajes que no pueden faltar este año. Marque la casilla cuando ya lo haga solo.`,
      { color: GRIS },
    )
    for (const a of area.aprendizajes) {
      w.raya()
      w.parrafo(`${a.n}. ${a.texto}`, { tam: 11, negrita: true })
      if (a.enCasa) {
        const mat = a.enCasa.materiales.length
          ? ` Necesitan: ${a.enCasa.materiales.join('; ')}.`
          : ''
        w.parrafo(`En casa: «${a.enCasa.titulo}» · ${a.enCasa.minutos} min.${mat}`, { tam: 9.5 })
      }
      if (a.logro) w.casilla(`Ya lo logra cuando: ${a.logro}`)
    }
    w.parrafo(guia.base, { negrita: true, antes: 4 })
    w.parrafo('Las actividades completas, paso a paso, están en el Espacio familia de pdcfaster.', {
      color: GRIS,
      tam: 9,
    })
  }
  w.pie()
  return doc
}
