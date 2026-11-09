import { jsPDF } from 'jspdf'
import autoTable from 'jspdf-autotable'
import {
  actividadesDeEstacion,
  estaciones,
  marcaDe,
  mensajeFamilia,
  nivelDe,
  nivelesDe,
  tituloSecuencia,
} from './rutaRefuerzo.js'
import { AREAS_REFUERZO } from './rutaRefuerzoDatos.js'
import { CABECERA_TABLA, CELDAS_FORMALES, FORMAL, tituloFormal } from './estiloFormalPdf.js'
import { marcaDeAguaEnTodasLasHojas } from './marcaDeAguaPdf.js'

/**
 * La Ruta de refuerzo en papel (ver lib/rutaRefuerzo.js):
 *
 * - `hoja`: la hoja de estaciones del indicador elegido (una columna por grupo,
 *   con su objetivo, su secuencia y los nombres) y, debajo, la planilla del
 *   curso con las casillas del diagnóstico y del cierre.
 * - `familia`: tiras de 4 por página para pegar en el cuaderno del niño, para
 *   las familias sin WhatsApp.
 *
 * Es del maestro: lleva nombres. Helvetica de jsPDF: nada de flechas ni
 * emojis, que no están en WinAnsi.
 */
const M = 12
const AZUL = FORMAL.tinta
const GRIS = FORMAL.suave
const NEGRO = FORMAL.texto
// Las tres estaciones en grises de distinta intensidad: se distinguen igual en
// la fotocopia, donde el rojo, el ámbar y el verde salían del mismo gris.
const COLOR = { N: FORMAL.tinta, P: FORMAL.acento, L: FORMAL.suave }
const FONDO = { N: [236, 236, 236], P: [244, 244, 244], L: [251, 251, 251] }

function encabezado(doc, { titulo, subtitulo, config }) {
  const ancho = doc.internal.pageSize.getWidth()
  const derecha = [config?.institucion, config?.maestro ? `Prof. ${config.maestro}` : '']
    .filter(Boolean)
    .join(' · ')
  const y = tituloFormal(doc, titulo.toUpperCase(), { y: M - 4, x1: M, x2: ancho - M, tam: 13, subtitulo: derecha })
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(9)
  doc.setTextColor(...NEGRO)
  const lineas = doc.splitTextToSize(subtitulo, ancho - 2 * M)
  doc.text(lineas, M, y + 2)
  return y + 2 + lineas.length * 4 + 2
}

export function crearRutaRefuerzoPdf({
  config = {},
  curso,
  periodo,
  areaClave,
  indicador,
  refuerzo,
  claveDe,
  partes = ['hoja'],
}) {
  // La hoja de estaciones va apaisada; las tiras, en vertical. La primera
  // página no cambia de orientación después de creada.
  const doc = new jsPDF({
    orientation: partes.includes('hoja') ? 'landscape' : 'portrait',
    unit: 'mm',
    format: 'letter',
  })
  const ancho = doc.internal.pageSize.getWidth()
  const area = AREAS_REFUERZO[areaClave]
  const niveles = nivelesDe(areaClave)
  let primera = true
  const nuevaPagina = (orientacion = 'landscape') => {
    if (!primera) doc.addPage('letter', orientacion)
    primera = false
  }

  if (partes.includes('hoja')) {
    nuevaPagina()
    const sec = tituloSecuencia(indicador.id)
    let y = encabezado(doc, {
      titulo: `Estaciones de trabajo · ${curso.label}`,
      subtitulo: `${area.nombre} · ${indicador.dominio}${sec ? ` · ${sec}` : ''} · ${periodo?.label ?? ''}${indicador.fundamental ? `\nAprendizaje fundamental a fortalecer: ${indicador.fundamental}` : ''}\nIndicador: ${indicador.texto}`,
      config,
    })
    const { grupos, sinMarca } = estaciones({
      refuerzo,
      curso,
      periodoId: periodo.id,
      indId: indicador.id,
      areaClave,
      claveDe,
    })
    const anchoCol = (ancho - 2 * M - (niveles.length - 1) * 4) / niveles.length
    let alto = 0
    const bloques = niveles.map((n, i) => {
      const act = actividadesDeEstacion({ areaClave, grado: curso.grade, indId: indicador.id, nivel: n })
      const nv = nivelDe(areaClave, n)
      const lineas = []
      if (act.objetivo) lineas.push({ t: `${act.oficial ? 'Objetivo' : 'Enfoque'}: ${act.objetivo}`, b: false })
      lineas.push({ t: act.oficial ? 'Secuencia:' : 'Sugerencias del Ministerio (Anexo 3):', b: true })
      act.pasos.forEach((p, k) => lineas.push({ t: `${k + 1}. ${p}`, b: false }))
      const nombres = grupos[n].map((x) => x.estudiante.name)
      lineas.push({ t: `Estudiantes (${nombres.length}):`, b: true })
      lineas.push({ t: nombres.join(', ') || '—', b: false })
      doc.setFontSize(8.5)
      const partidas = lineas.map((l) => ({ ...l, ls: doc.splitTextToSize(l.t, anchoCol - 6) }))
      const h = 14 + partidas.reduce((s, l) => s + l.ls.length * 3.6 + 0.8, 0)
      alto = Math.max(alto, h)
      return { n, nv, i, partidas }
    })
    for (const { n, nv, i, partidas } of bloques) {
      const x = M + i * (anchoCol + 4)
      doc.setFillColor(...FONDO[n])
      doc.setDrawColor(...COLOR[n])
      doc.roundedRect(x, y, anchoCol, alto, 2, 2, 'FD')
      doc.setFillColor(...COLOR[n])
      doc.rect(x, y + 2, 1.6, 9, 'F')
      doc.setFont('times', 'bold')
      doc.setFontSize(11)
      doc.setTextColor(...FORMAL.tinta)
      doc.text(`Estación ${i + 1} · ${nv.grupo}`, x + 4, y + 6)
      doc.setFont('times', 'italic')
      doc.setFontSize(8.5)
      doc.text(nv.etiqueta, x + 4, y + 10)
      let yy = y + 15
      doc.setTextColor(...NEGRO)
      doc.setFontSize(8.5)
      for (const l of partidas) {
        doc.setFont('helvetica', l.b ? 'bold' : 'normal')
        doc.text(l.ls, x + 3, yy)
        yy += l.ls.length * 3.6 + 0.8
      }
    }
    y += alto + 5
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(8)
    doc.setTextColor(...GRIS)
    const nota = [
      sinMarca.length ? `Sin diagnóstico todavía: ${sinMarca.map((x) => x.estudiante.name).join(', ')}.` : '',
      'Los grupos son temporales y rotatorios. Fuente: Estrategia Nacional de Fortalecimiento de Logro de Aprendizajes, Ministerio de Educación.',
    ]
      .filter(Boolean)
      .join(' ')
    const lns = doc.splitTextToSize(nota, ancho - 2 * M)
    doc.text(lns, M, y)

    // Planilla: diagnóstico y cierre del indicador, para marcar a mano si hace falta.
    nuevaPagina('portrait')
    let yp = encabezado(doc, {
      titulo: `Planilla de la ruta · ${curso.label}`,
      subtitulo: `${area.nombre} · ${periodo?.label ?? ''}\nIndicador: ${indicador.texto}`,
      config,
    })
    const corto = { N: 'NL', P: 'EP', L: 'L' }
    autoTable(doc, {
      startY: yp,
      margin: { left: M, right: M },
      theme: 'grid',
      styles: { fontSize: 8.5, cellPadding: 1.4, ...CELDAS_FORMALES },
      headStyles: CABECERA_TABLA,
      head: [['N°', 'Estudiante', 'Diagnóstico', 'Cierre', 'Observación']],
      body: (curso.students ?? []).map((s, i) => {
        const clave = claveDe(s, curso)
        const base = { cursoId: curso.id, periodoId: periodo.id, clave, indId: indicador.id }
        const d = marcaDe(refuerzo, { ...base, momento: 'd' })
        const c = marcaDe(refuerzo, { ...base, momento: 'c' })
        return [i + 1, s.name, d ? corto[d] : '', c ? corto[c] : '', '']
      }),
      columnStyles: {
        0: { cellWidth: 9, halign: 'center' },
        2: { cellWidth: 24, halign: 'center' },
        3: { cellWidth: 20, halign: 'center' },
        4: { cellWidth: 55 },
      },
    })
    yp = doc.lastAutoTable.finalY + 5
    doc.setFontSize(8)
    doc.setTextColor(...GRIS)
    doc.text(
      niveles.map((n) => `${corto[n]} = ${nivelDe(areaClave, n).etiqueta}`).join(' · '),
      M,
      yp,
    )
  }

  if (partes.includes('familia')) {
    // 4 tiras por página, en vertical.
    const estudiantes = curso.students ?? []
    estudiantes.forEach((s, i) => {
      if (i % 4 === 0) nuevaPagina('portrait')
      const anchoP = doc.internal.pageSize.getWidth()
      const altoP = doc.internal.pageSize.getHeight()
      const h = (altoP - 2 * M) / 4
      const y0 = M + (i % 4) * h
      const clave = claveDe(s, curso)
      const nivel =
        marcaDe(refuerzo, { cursoId: curso.id, periodoId: periodo.id, clave, momento: 'd', indId: indicador.id }) ||
        niveles[0]
      doc.setDrawColor(...GRIS)
      doc.setLineDashPattern([1.5, 1.5], 0)
      doc.rect(M, y0 + 2, anchoP - 2 * M, h - 4)
      doc.setLineDashPattern([], 0)
      doc.setFont('times', 'bold')
      doc.setFontSize(11)
      doc.setTextColor(...AZUL)
      doc.text(`${s.name} · ${curso.label}`, M + 4, y0 + 9)
      doc.setDrawColor(...FORMAL.linea)
      doc.setLineWidth(0.2)
      doc.line(M + 4, y0 + 10.6, anchoP - M - 4, y0 + 10.6)
      doc.setFont('helvetica', 'normal')
      doc.setFontSize(8.8)
      doc.setTextColor(...NEGRO)
      const texto = mensajeFamilia({
        nombre: s.name,
        areaClave,
        indicador,
        nivel,
        maestro: config?.maestro ? `Prof. ${config.maestro}` : '',
      })
      const ls = doc.splitTextToSize(texto.replace(/\n\n/g, '\n'), anchoP - 2 * M - 8)
      doc.text(ls, M + 4, y0 + 15)
      doc.setFontSize(8)
      doc.setTextColor(...GRIS)
      doc.text('Firma de la familia: ____________________   Fecha: ___/___', M + 4, y0 + h - 7)
    })
  }

  marcaDeAguaEnTodasLasHojas(doc, config?.identidad)
  return doc
}
