import { jsPDF } from 'jspdf'
import autoTable from 'jspdf-autotable'
import { actividadesDeTarea, semanasDeLaAusencia } from './ausenciasCuaderno.js'

/**
 * Las tareas para un estudiante que no está viniendo, para mandar por WhatsApp.
 *
 * Va a la FAMILIA, con una parte para el estudiante (decisión del usuario,
 * 30-09-2026): quien está de viaje o en el hospital hace la tarea con alguien
 * de la casa, y ese alguien necesita saber cuánto tiempo, cómo ayudar sin
 * hacerla por él y qué mandar de vuelta. No dice el motivo de la ausencia: la
 * familia ya lo sabe y el documento se reenvía.
 */
const M = 14
const COLOR = {
  texto: [31, 41, 55],
  suave: [100, 110, 125],
  banda: [219, 234, 254],
  cabecera: [226, 232, 240],
  linea: [150, 160, 170],
}
const txt = (v) => String(v ?? '').trim()
const ddmm = (iso) => (iso ? `${iso.slice(8, 10)}/${iso.slice(5, 7)}` : '')

export function crearTareasPdf({
  config = {},
  curso,
  estudiante,
  ausencia,
  clases = [],
  apoyos = '',
}) {
  const doc = new jsPDF({ orientation: 'portrait', unit: 'mm', format: 'letter' })
  const ancho = doc.internal.pageSize.getWidth()
  const alto = doc.internal.pageSize.getHeight()
  const semanas = semanasDeLaAusencia(clases, ausencia)
  const reducida = Boolean(ausencia?.reducida)
  const nombre = txt(estudiante?.name)

  doc.setFillColor(...COLOR.banda)
  doc.rect(M, M, ancho - 2 * M, 13, 'F')
  doc.setTextColor(...COLOR.texto)
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(13)
  doc.text('TAREAS PARA HACER EN CASA', ancho / 2, M + 5.5, { align: 'center' })
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(9)
  doc.text(
    `${txt(config.area)} · del ${ddmm(ausencia?.desde)} al ${ddmm(ausencia?.hasta)}`,
    ancho / 2,
    M + 10.5,
    { align: 'center' },
  )

  let y = M + 16
  autoTable(doc, {
    startY: y,
    margin: { left: M, right: M },
    theme: 'grid',
    styles: {
      fontSize: 8.5,
      cellPadding: 1.3,
      lineColor: COLOR.linea,
      lineWidth: 0.1,
      textColor: COLOR.texto,
    },
    body: [
      ['Estudiante', nombre, 'Curso', txt(curso?.label)],
      ['Maestro(a)', txt(config.maestro), 'Unidad educativa', txt(config.institucion)],
    ],
    columnStyles: {
      0: { fontStyle: 'bold', cellWidth: 26, fillColor: COLOR.cabecera },
      2: { fontStyle: 'bold', cellWidth: 30, fillColor: COLOR.cabecera },
    },
  })
  y = doc.lastAutoTable.finalY + 6

  const parrafo = (texto, { negrita = false, tam = 9, sangria = 0 } = {}) => {
    doc.setFont('helvetica', negrita ? 'bold' : 'normal')
    doc.setFontSize(tam)
    const lineas = doc.splitTextToSize(texto, ancho - 2 * M - sangria)
    if (y + lineas.length * tam * 0.42 > alto - 16) {
      doc.addPage('letter', 'portrait')
      y = M + 4
    }
    doc.text(lineas, M + sangria, y)
    y += lineas.length * tam * 0.42 + 1.6
  }

  parrafo('Para la familia', { negrita: true, tam: 10.5 })
  const guia = [
    reducida
      ? 'Poco y seguido: 15 minutos al día con descansos es suficiente. Si un día no se puede, no pasa nada; lo importante es no perder el hilo.'
      : 'Organicen 20 a 30 minutos al día, siempre a la misma hora si se puede.',
    'Acompañen sin hacer la tarea por él o ella: lean juntos, pregunten «¿qué entendiste?» y dejen que lo escriba con sus palabras.',
    `Al terminar cada semana, manden por WhatsApp una foto clara de lo que hizo. Pongan en la hoja el nombre y la fecha.`,
    'Si algo no se entiende o no se puede hacer en casa, avísenme por mensaje: lo adaptamos.',
  ]
  for (const g of guia) parrafo(`•  ${g}`, { sangria: 2 })
  if (txt(apoyos)) parrafo(`Lo que le ayuda: ${txt(apoyos)}`, { sangria: 2 })
  y += 3

  parrafo(`Para ti, ${nombre}`, { negrita: true, tam: 10.5 })
  parrafo(
    'Te extrañamos en clase. Estas son tus tareas, semana por semana. Hazlas con calma y manda tu foto al final de cada semana.',
  )
  y += 2

  if (!semanas.length) {
    parrafo('No hay clases en esas fechas según el calendario del cuaderno.', { sangria: 2 })
  }
  for (const s of semanas) {
    if (y > alto - 50) {
      doc.addPage('letter', 'portrait')
      y = M + 4
    }
    doc.setFillColor(...COLOR.cabecera)
    doc.rect(M, y - 4, ancho - 2 * M, 6.5, 'F')
    parrafo(
      `Semana ${s.numero}: ${txt(s.tema) || 'el tema que avisará tu maestro(a)'}   ·   foto hasta el ${ddmm(s.entrega)}`,
      { negrita: true, tam: 9.5 },
    )
    y += 1
    for (const a of actividadesDeTarea(s.clases[0], { reducida })) {
      parrafo(`[   ]  ${a.texto}`, { sangria: 3 })
    }
    y += 3
  }

  parrafo('Cuando vuelvas, trae tu cuaderno con todo lo que hiciste.', { negrita: true })

  const paginas = doc.getNumberOfPages()
  for (let p = 1; p <= paginas; p++) {
    doc.setPage(p)
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(7)
    doc.setTextColor(...COLOR.suave)
    doc.text(
      `${txt(config.institucion)} · ${txt(curso?.label)} · Página ${p} de ${paginas}`,
      ancho / 2,
      alto - 8,
      { align: 'center' },
    )
  }
  return doc
}
