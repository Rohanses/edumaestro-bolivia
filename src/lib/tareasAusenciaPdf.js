import { jsPDF } from 'jspdf'
import autoTable from 'jspdf-autotable'
import { paginaSirveEnCasa, semanasDeLaAusencia, tareaDeLaSemana } from './ausenciasCuaderno.js'
import { paginaActividad } from './cuadernilloPdf.js'

/**
 * Las tareas para un estudiante que no está viniendo, para mandar por WhatsApp.
 *
 * Va a la FAMILIA, con una parte para el estudiante (decisión del usuario,
 * 30-09-2026): quien está de viaje o enfermo hace la tarea con alguien de la
 * casa, y ese alguien necesita saber cuánto tiempo, cómo ayudar sin hacerla por
 * él y qué mandar de vuelta. No dice el motivo de la ausencia: la familia ya lo
 * sabe y el documento se reenvía.
 *
 * Cada semana es una tarjeta: lo que va a aprender, APRENDO · PRACTICO ·
 * REFLEXIONO con casillas para marcar, qué fotografiar y «¿cómo me fue?».
 * En Educación Física con guía, las páginas del cuadernillo van al final, para
 * imprimir y completar (ver tareaDeLaSemana en ausenciasCuaderno.js).
 */
const M = 14
const COLOR = {
  texto: [31, 41, 55],
  suave: [100, 110, 125],
  banda: [219, 234, 254],
  semana: [30, 91, 184],
  cabecera: [226, 232, 240],
  linea: [150, 160, 170],
  seccion: [243, 237, 228],
}
const txt = (v) => String(v ?? '').trim()
const ddmm = (iso) => (iso ? `${iso.slice(8, 10)}/${iso.slice(5, 7)}` : '')
const recortar = (t, max) => (t.length > max ? `${t.slice(0, max - 1).trimEnd()}…` : t)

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
  const util = ancho - 2 * M
  const semanas = semanasDeLaAusencia(clases, ausencia)
  const salud = ausencia?.motivo === 'salud'
  const reducida = Boolean(ausencia?.reducida) || salud
  const nombre = txt(estudiante?.name)
  const opciones = { reducida, salud, area: config.area, nivel: curso?.level, grado: curso?.grade }
  let y = M

  const nuevaHoja = () => {
    doc.addPage('letter', 'portrait')
    y = M + 4
  }
  const asegurar = (necesario) => {
    if (y + necesario > alto - 16) nuevaHoja()
  }
  const escribir = (
    texto,
    { negrita = false, cursiva = false, tam = 9.5, sangria = 0, color = COLOR.texto } = {},
  ) => {
    doc.setFont('helvetica', negrita ? 'bold' : cursiva ? 'italic' : 'normal')
    doc.setFontSize(tam)
    doc.setTextColor(...color)
    const lineas = doc.splitTextToSize(texto, util - sangria)
    asegurar(lineas.length * tam * 0.42 + 1)
    doc.text(lineas, M + sangria, y)
    y += lineas.length * tam * 0.42 + 1.4
  }
  // Una actividad con su casilla dibujada para tachar al terminarla.
  const tarea = (texto) => {
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(9.5)
    const lineas = doc.splitTextToSize(texto, util - 12)
    asegurar(lineas.length * 4 + 1.5)
    doc.setDrawColor(...COLOR.linea)
    doc.setLineWidth(0.3)
    doc.rect(M + 4, y - 3, 3.4, 3.4)
    doc.setTextColor(...COLOR.texto)
    doc.text(lineas, M + 10, y)
    y += lineas.length * 4 + 1.6
  }
  const seccion = (titulo, items) => {
    if (!items.length) return
    asegurar(12)
    doc.setFillColor(...COLOR.seccion)
    doc.rect(M, y - 3.6, util, 5.2, 'F')
    escribir(titulo, { negrita: true, tam: 9, sangria: 2 })
    y += 0.4
    for (const t of items) tarea(t)
  }

  // ── Encabezado ──
  doc.setFillColor(...COLOR.banda)
  doc.rect(M, y, util, 13, 'F')
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(13)
  doc.setTextColor(...COLOR.texto)
  doc.text('TAREAS PARA HACER EN CASA', ancho / 2, y + 5.5, { align: 'center' })
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(9)
  doc.text(
    `${txt(config.area)} · del ${ddmm(ausencia?.desde)} al ${ddmm(ausencia?.hasta)} · ${semanas.length} ${semanas.length === 1 ? 'semana' : 'semanas'}`,
    ancho / 2,
    y + 10.5,
    { align: 'center' },
  )
  autoTable(doc, {
    startY: y + 16,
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
  y = doc.lastAutoTable.finalY + 7

  // ── Para la familia ──
  escribir('Para la familia', { negrita: true, tam: 11 })
  const guiaFamilia = [
    reducida
      ? 'Poco y seguido: 15 minutos al día con descansos es suficiente. Primero, que esté bien: si un día no se puede, no pasa nada.'
      : 'Organicen 20 a 30 minutos al día, siempre a la misma hora si se puede.',
    'Acompañen sin hacer la tarea por él o ella: lean juntos, pregunten «¿qué entendiste?» y dejen que lo escriba con sus palabras.',
    'Cada semana tiene casillas: que las marque al terminar cada actividad.',
    'Al terminar cada semana, manden por WhatsApp las fotos que pide la tarjeta. Pongan en cada hoja el nombre y la fecha.',
    'Si no tienen impresora, copien las actividades en el cuaderno: vale igual.',
    'Si algo no se entiende o no se puede hacer en casa, avísenme por mensaje: lo adaptamos.',
  ]
  for (const g of guiaFamilia) escribir(`•  ${g}`, { sangria: 2 })
  if (txt(apoyos)) escribir(`Lo que le ayuda: ${txt(apoyos)}`, { sangria: 2, cursiva: true })
  y += 3

  // ── Para el estudiante ──
  escribir(`Para ti, ${nombre}`, { negrita: true, tam: 11 })
  escribir(
    'Te extrañamos en clase. Estas son tus tareas, semana por semana. Hazlas con calma, marca cada casilla al terminar y manda tus fotos al final de cada semana.',
  )
  y += 3

  if (!semanas.length)
    escribir('No hay clases en esas fechas según el calendario del cuaderno.', { sangria: 2 })

  const conCuadernillo = []
  for (const s of semanas) {
    const t = tareaDeLaSemana(s.clases[0], { ...opciones, indice: s.numero - 1 })
    if (t.conCuadernillo)
      for (const c of reducida ? s.clases.slice(0, 1) : s.clases)
        if (paginaSirveEnCasa(c.guia)) conCuadernillo.push(c)

    // Cabecera de la semana: una tarjeta que no empiece al pie de la hoja.
    asegurar(40)
    doc.setFillColor(...COLOR.semana)
    doc.rect(M, y - 4.5, util, 7, 'F')
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(10)
    doc.setTextColor(255, 255, 255)
    doc.text(recortar(`SEMANA ${s.numero} · ${t.tema}`, 80), M + 2, y)
    doc.text(`Fotos hasta el ${ddmm(s.entrega)}`, ancho - M - 2, y, { align: 'right' })
    y += 6
    escribir(`Lo que vas a aprender: ${recortar(t.aprender, 320)}`, {
      cursiva: true,
      tam: 9,
      color: COLOR.suave,
    })
    y += 1
    seccion('APRENDO', t.aprendo)
    seccion('PRACTICO', t.practico)
    seccion('REFLEXIONO', t.reflexiono)
    escribir(`Foto para tu maestro(a): ${t.foto.join(', ')}.`, { negrita: true, tam: 9 })

    // ¿Cómo me fue? Tres casillas para que el estudiante se evalúe.
    asegurar(7)
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(9)
    doc.setTextColor(...COLOR.texto)
    doc.text('¿Cómo me fue?', M, y)
    let x = M + 26
    for (const opcion of ['Lo hice solo(a)', 'Con ayuda', 'Me faltó']) {
      doc.rect(x, y - 3, 3.4, 3.4)
      doc.text(opcion, x + 5, y)
      x += doc.getTextWidth(opcion) + 14
    }
    y += 9
  }

  escribir('Cuando vuelvas, trae tu cuaderno con todo lo que hiciste.', { negrita: true })
  if (conCuadernillo.length)
    escribir(
      `Al final de estas hojas están ${conCuadernillo.length === 1 ? 'la página' : `las ${conCuadernillo.length} páginas`} del cuadernillo para completar.`,
      { cursiva: true, tam: 9 },
    )

  // Pie de las hojas de la tarea (las del cuadernillo llevan el suyo).
  const hojasTarea = doc.getNumberOfPages()
  for (let p = 1; p <= hojasTarea; p++) {
    doc.setPage(p)
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(7)
    doc.setTextColor(...COLOR.suave)
    doc.text(
      `${txt(config.institucion)} · ${txt(curso?.label)} · Tareas de ${nombre} · Hoja ${p} de ${hojasTarea}`,
      ancho / 2,
      alto - 8,
      { align: 'center' },
    )
  }

  // ── Las páginas del cuadernillo (Educación Física con guía) ──
  for (const clase of conCuadernillo) {
    doc.addPage('letter', 'portrait')
    paginaActividad(doc, { clase, guia: clase.guia, pie: `${nombre} · ${txt(curso?.label)}` })
  }
  return doc
}
