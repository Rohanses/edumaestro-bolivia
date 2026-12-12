import { holisticosDelDocumento } from './holisticoDocumento.js'
import { COMPRIMIR } from './pdfComprimido.js'
import { jsPDF } from 'jspdf'
import autoTable from 'jspdf-autotable'
import { FORMATOS_PDC } from '../constants/formatosPDC.js'
import { encabezadoDeNivel } from '../constants/sep.js'
import { lineasConVineta } from './pdcFormato.js'
import { estudiantesConAdaptacion, etiquetaFila, nombreNecesidad } from './adaptacionesTemas.js'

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
const CABECERA = [227, 227, 227]

export const puedeIrEnPdf = (d) =>
  Boolean(d) && !d.esGlobalizado && !['modulos', 'modular_semestre', 'aula_taller'].includes(d.formato)

const texto = (t) => lineasConVineta(t).join('\n')

/** «2026-09-07» → «07/09/2026»; lo que no es una fecha ISO se deja tal cual. */
const fecha = (iso) => {
  const m = /^(\d{4})-(\d{2})-(\d{2})/.exec(String(iso ?? ''))
  return m ? `${m[3]}/${m[2]}/${m[1]}` : String(iso ?? '')
}

const bloqueCriterios = (titulo, items) =>
  `${titulo}:\n${(items || []).map((x, i) => `${i + 1}. ${x}`).join('\n')}`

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
    { content: `Del: ${fecha(d.fecha_inicio) || '___________'}   Al: ${fecha(d.fecha_fin) || '___________'}`, colSpan: 3 },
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
  // Plantilla oficial 2026: el de nivel arriba, el del área aparte.
  const hol = holisticosDelDocumento({ nivel: d.nivel, objetivoHolistico: d.objetivoHolistico, areas })
  for (const h of [hol.deNivel, hol.delAreaUnico].filter(Boolean)) {
    subtitulo(h.rotulo)
    parrafo(h.texto)
  }

  const conPerfiles = d.formato === 'perfiles'
  const columnas = FORMATOS_PDC[conPerfiles ? 'perfiles' : 'periodos'].columnas
  const totalAncho = columnas.reduce((t, c) => t + c.ancho, 0)
  const anchos = columnas.map((c) => (c.ancho / totalAncho) * util)

  areas.forEach((a, i) => {
    if (areas.length > 1) subtitulo(`Área de saberes y conocimientos: ${a.area || `Área ${i + 1}`}`)
    const holArea = hol.delArea(a)
    if (holArea) {
      subtitulo(holArea.rotulo)
      parrafo(holArea.texto)
    }
    // SIN celdas combinadas (09-10-2026): el objetivo y los criterios iban en
    // celdas de 4 filas, que jsPDF no puede partir entre páginas; si no cabían
    // bajo los datos referenciales, la tabla entera saltaba a la hoja siguiente
    // y dejaba casi una página en blanco. Ahora el objetivo va en la primera
    // fila y los criterios repartidos (Ser, Saber, Hacer), sin las líneas que
    // separan esas filas: se lee como una sola celda y cada fila se puede partir.
    const criterios = [bloqueCriterios('SER', a.criterios?.ser), bloqueCriterios('SABER', a.criterios?.saber), bloqueCriterios('HACER', a.criterios?.hacer), '']
    const cuerpo = []
    for (let k = 0; k < 4; k++) {
      const s = a.semanas?.[k] || {}
      const fila = []
      fila.push({ content: k === 0 ? texto(a.objetivoAprendizaje) : '' })
      fila.push({ content: `Semana ${k + 1}\n${texto(s.contenido)}` })
      fila.push(texto(s.momentos))
      fila.push(texto(s.recursos))
      if (conPerfiles) fila.push({ content: k === 0 ? texto(a.perfilSalida ?? d.perfilSalida) : '' })
      else fila.push({ content: String(s.periodos || ''), styles: { halign: 'center', valign: 'middle' } })
      fila.push({ content: criterios[k] })
      cuerpo.push(fila)
    }
    const colCriterios = columnas.length - 1
    const colPerfil = conPerfiles ? columnas.length - 2 : -1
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
      // Las columnas «de una sola celda» (objetivo, perfil, criterios): sin la
      // línea entre sus filas.
      didParseCell: (h) => {
        if (h.section !== 'body' || h.row.index > 3) return
        const col = h.column.index
        if (col !== 0 && col !== colCriterios && col !== colPerfil) return
        h.cell.styles.lineWidth = { top: h.row.index === 0 ? 0.15 : 0, bottom: h.row.index === 3 ? 0.15 : 0, left: 0.15, right: 0.15 }
      },
    })
  })

  // Las adaptaciones por necesidad, como en el Word (09-10-2026: «al final
  // debería llevar las adaptaciones curriculares de cada PDC»): el PDF sólo
  // traía la nota general y las significativas —las que se agregan desde el
  // cuaderno— no salían.
  const significativas = estudiantesConAdaptacion(d.adaptaciones?.significativas)
  // Una fila sin temas marcados avanza los mismos del curso: se escriben, no se
  // deja la columna en blanco.
  const temasDelPdc = [...new Set(areas.flatMap((a) => (a.semanas ?? []).map((s) => String(s?.contenido ?? '').split('\n')[0].trim())).filter(Boolean))].join('\n')
  if (significativas.length) {
    const linea = (...partes) => partes.filter((t) => String(t ?? '').trim()).join('\n')
    tabla({
      head: [
        [{ content: 'ADAPTACIONES CURRICULARES SIGNIFICATIVAS', colSpan: 4, styles: { fillColor: [31, 78, 121], textColor: [255, 255, 255] } }],
        ['Contenido', 'Discapacidad / talento extraordinario / TDAH / TEA y otros', 'Adaptación', 'Criterio de evaluación'],
      ],
      body: significativas.map((e, i) => [
        texto(e.contenido) || temasDelPdc,
        linea(`${etiquetaFila(e, i)}:`, nombreNecesidad(e), e.barrera && `Barrera: ${e.barrera}`),
        linea(
          texto(e.adaptacion),
          [e.momento && `Momento: ${e.momento}`, e.responsable && `Responsable: ${e.responsable}`].filter(Boolean).join(' · '),
        ),
        linea(texto(e.criterio), e.indicador && `Indicador: ${e.indicador}`),
      ]),
      styles: { font: 'helvetica', fontSize: 7.2, cellPadding: 1, textColor: NEGRO, lineColor: [0, 0, 0], lineWidth: 0.15, valign: 'top' },
      columnStyles: { 0: { cellWidth: util * 0.21 }, 1: { cellWidth: util * 0.23 }, 2: { cellWidth: util * 0.33 }, 3: { cellWidth: util * 0.23 } },
    })
  }
  return pdf
}
