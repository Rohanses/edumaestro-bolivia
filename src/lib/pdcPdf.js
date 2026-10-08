import { COMPRIMIR } from './pdfComprimido.js'
import { jsPDF } from 'jspdf'
import autoTable from 'jspdf-autotable'
import { FORMATOS_PDC } from '../constants/formatosPDC.js'
import { OBJETIVOS_HOLISTICOS, encabezadoDeNivel } from '../constants/sep.js'
import { lineasConVineta } from './pdcFormato.js'

/**
 * El PDC en PDF, para que vaya DENTRO del cuaderno (pedido del usuario,
 * 07-10-2026: «todo debe estar ahí»). El documento oficial sigue siendo el
 * Word; éste dibuja la misma tabla con los mismos datos (los de
 * `pdcGuardadoAFormato`): datos referenciales, objetivo holístico y la tabla de
 * 6 columnas por área con su nota de adaptaciones.
 *
 * Sólo el formato regular de Primaria y Secundaria. Inicial integrado, CEA,
 * multigrado, modular y especial tienen documentos propios: `puedeIrEnPdf`
 * dice cuáles entran.
 *
 * Helvetica de jsPDF: sin flechas ni emojis (no están en WinAnsi).
 */
const M = 12
const NEGRO = [20, 24, 32]
const GRIS_CLARO = [235, 235, 235]
const CABECERA = [217, 226, 243]

export const puedeIrEnPdf = (d) =>
  Boolean(d) && !d.esGlobalizado && !['modulos', 'modular_semestre', 'aula_taller'].includes(d.formato)

const texto = (t) => lineasConVineta(t).join('\n')

function textoCriterios(c) {
  const bloque = (titulo, items) =>
    `${titulo}:\n${(items || []).map((x, i) => `${i + 1}. ${x}`).join('\n')}`
  return [bloque('SER', c?.ser), bloque('SABER', c?.saber), bloque('HACER', c?.hacer)].join('\n\n')
}

/**
 * @param d  los datos del PDC (`pdcGuardadoAFormato`)
 * @param doc un jsPDF donde dibujarlo (para juntarlo con otros); si no, uno nuevo
 */
export function crearPdcPdf(d, doc = null) {
  const horizontal = d.orientacion === 'horizontal'
  const pdf = doc ?? new jsPDF({ compress: COMPRIMIR, orientation: horizontal ? 'landscape' : 'portrait', unit: 'mm', format: 'letter' })
  if (doc) pdf.addPage('letter', horizontal ? 'landscape' : 'portrait')
  const ancho = pdf.internal.pageSize.getWidth()
  const util = ancho - 2 * M
  let y = M + 2

  const titulo = (t, tam) => {
    pdf.setFont('helvetica', 'bold')
    pdf.setFontSize(tam)
    pdf.setTextColor(...NEGRO)
    pdf.text(t, ancho / 2, y, { align: 'center' })
    y += tam * 0.45 + 1.5
  }
  const subtitulo = (t) => {
    pdf.setFont('helvetica', 'bold')
    pdf.setFontSize(10)
    pdf.setTextColor(...NEGRO)
    pdf.text(t, M, y)
    y += 5
  }
  const parrafo = (t) => {
    pdf.setFont('helvetica', 'normal')
    pdf.setFontSize(9)
    const lineas = pdf.splitTextToSize(t, util)
    pdf.text(lineas, M, y)
    y += lineas.length * 3.9 + 2
  }
  const tabla = (opciones) => {
    autoTable(pdf, {
      startY: y,
      margin: { left: M, right: M },
      theme: 'grid',
      styles: { font: 'helvetica', fontSize: 8, cellPadding: 1.2, textColor: NEGRO, lineColor: [0, 0, 0], lineWidth: 0.15, valign: 'top' },
      headStyles: { fillColor: CABECERA, textColor: NEGRO, fontStyle: 'bold', halign: 'center', valign: 'middle' },
      ...opciones,
    })
    y = pdf.lastAutoTable.finalY + 4
  }

  titulo(encabezadoDeNivel(d.nivel, d.grado), 12)
  titulo(`PLAN DE DESARROLLO CURRICULAR Nº ${d.num_pdc || 1}`, 11)
  y += 2

  subtitulo('1. Datos referenciales')
  const carga = d.carga_horaria_texto || d.periodos_semana
  const pares = [
    ['Distrito', d.distrito || ''],
    ['Unidad Educativa', d.unidad_educativa || ''],
    ['Maestra/o', d.maestro || ''],
    ['Director/a', d.director || ''],
    ['Área', d.area || ''],
    ['Grado y paralelo', d.grado || ''],
    ['Trimestre', d.trimestre ? `${d.trimestre}° Trimestre` : ''],
    ['Carga horaria', carga ? `${carga} períodos/semana` : ''],
  ]
  const filas = []
  for (let i = 0; i < pares.length; i += 2) filas.push([...pares[i], ...(pares[i + 1] ?? ['', ''])])
  filas.push([
    'Período',
    { content: `Del: ${d.fecha_inicio || '___________'}   Al: ${d.fecha_fin || '___________'}`, colSpan: 3 },
  ])
  const etiqueta = { fontStyle: 'bold', fillColor: GRIS_CLARO }
  tabla({
    body: filas,
    columnStyles: { 0: { ...etiqueta, cellWidth: util * 0.19 }, 1: { cellWidth: util * 0.31 }, 2: { ...etiqueta, cellWidth: util * 0.19 }, 3: { cellWidth: util * 0.31 } },
  })

  subtitulo('2. Desarrollo')
  const areas =
    Array.isArray(d.areas) && d.areas.length
      ? d.areas
      : [{ area: d.area, objetivoAprendizaje: d.objetivoAprendizaje, objetivoHolistico: d.objetivoHolistico, semanas: d.semanas, criterios: d.criterios }]
  const deNivel = d.objetivoHolistico?.trim() || OBJETIVOS_HOLISTICOS[d.nivel] || ''
  const holisticoDe = (a) => a.objetivoHolistico?.trim() || deNivel
  const distintos = [...new Set(areas.map(holisticoDe).filter(Boolean))]
  if (distintos.length <= 1) {
    subtitulo('Objetivo holístico')
    parrafo(distintos[0] || deNivel)
  }

  const conPerfiles = d.formato === 'perfiles'
  const columnas = FORMATOS_PDC[conPerfiles ? 'perfiles' : 'periodos'].columnas
  const totalAncho = columnas.reduce((t, c) => t + c.ancho, 0)
  const anchos = columnas.map((c) => (c.ancho / totalAncho) * util)

  areas.forEach((a, i) => {
    if (areas.length > 1) subtitulo(`Área de saberes y conocimientos: ${a.area || `Área ${i + 1}`}`)
    if (distintos.length > 1) {
      subtitulo('Objetivo holístico')
      parrafo(holisticoDe(a))
    }
    const cuerpo = []
    for (let k = 0; k < 4; k++) {
      const s = a.semanas?.[k] || {}
      const fila = []
      if (k === 0) fila.push({ content: texto(a.objetivoAprendizaje), rowSpan: 4 })
      fila.push({ content: `Semana ${k + 1}\n${texto(s.contenido)}` })
      fila.push(texto(s.momentos))
      fila.push(texto(s.recursos))
      if (conPerfiles) {
        if (k === 0) fila.push({ content: texto(a.perfilSalida ?? d.perfilSalida), rowSpan: 4 })
      } else fila.push({ content: String(s.periodos || ''), styles: { halign: 'center', valign: 'middle' } })
      fila.push(k === 0 ? textoCriterios(a.criterios) : '')
      cuerpo.push(fila)
    }
    if (i === 0)
      cuerpo.push([
        {
          content: `Adaptaciones curriculares: (Estudiantes con: dificultades en el aprendizaje generales y específicos, o ritmos de aprendizaje distinto y otros)\n${d.adaptaciones?.general || ''}`,
          colSpan: 6,
          styles: { fillColor: GRIS_CLARO },
        },
      ])
    tabla({
      head: [columnas.map((c) => c.etiqueta)],
      body: cuerpo,
      styles: { font: 'helvetica', fontSize: 7.2, cellPadding: 1, textColor: NEGRO, lineColor: [0, 0, 0], lineWidth: 0.15, valign: 'top' },
      columnStyles: Object.fromEntries(anchos.map((w, k) => [k, { cellWidth: w }])),
    })
  })
  return pdf
}
