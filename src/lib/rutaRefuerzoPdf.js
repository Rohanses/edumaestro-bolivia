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
import { hojaDeCapacidad } from './capacidades.js'

/**
 * La Ruta de refuerzo en papel (ver lib/rutaRefuerzo.js):
 *
 * - `hoja`: la hoja de estaciones del indicador elegido (una columna por grupo,
 *   con su objetivo, su secuencia y los nombres) y, debajo, la planilla del
 *   curso con las casillas del diagnóstico y del cierre.
 * - `familia`: tiras de 4 por página para pegar en el cuaderno del niño, para
 *   las familias sin WhatsApp.
 * - `estudiantes` (sólo capacidades): una hoja por estudiante, dos por página,
 *   con su nombre y la consigna de SU estación, para resolver a mano
 *   (RM 0001/2026, Art. 52). El estudiante no necesita cuenta.
 *
 * Es del maestro: lleva nombres. Helvetica de jsPDF: nada de flechas ni
 * emojis, que no están en WinAnsi.
 */
const M = 12
const AZUL = [30, 64, 120]
const GRIS = [100, 108, 120]
const NEGRO = [20, 24, 32]
const COLOR = { N: [192, 57, 47], P: [176, 122, 6], L: [47, 125, 85] }
const FONDO = { N: [251, 230, 228], P: [255, 244, 214], L: [227, 242, 234] }

function encabezado(doc, { titulo, subtitulo, config }) {
  const ancho = doc.internal.pageSize.getWidth()
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(14)
  doc.setTextColor(...AZUL)
  doc.text(titulo, M, M + 4)
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(9)
  doc.setTextColor(...GRIS)
  const derecha = [config?.institucion, config?.maestro ? `Prof. ${config.maestro}` : '']
    .filter(Boolean)
    .join(' · ')
  if (derecha) doc.text(derecha, ancho - M, M + 4, { align: 'right' })
  doc.setTextColor(...NEGRO)
  const lineas = doc.splitTextToSize(subtitulo, ancho - 2 * M)
  doc.text(lineas, M, M + 10)
  return M + 10 + lineas.length * 4 + 2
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
  // La hoja de estaciones va apaisada; las tiras y las hojas de estudiantes, en
  // vertical. La primera página no cambia de orientación después de creada.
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
      subtitulo: `${area.nombre} · ${indicador.dominio}${sec ? ` · ${sec}` : ''} · ${periodo?.label ?? ''}\nIndicador: ${indicador.texto}`,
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
      doc.setFont('helvetica', 'bold')
      doc.setFontSize(10.5)
      doc.setTextColor(...COLOR[n])
      doc.text(`Estación ${i + 1} · ${nv.grupo}`, x + 3, y + 6)
      doc.setFont('helvetica', 'normal')
      doc.setFontSize(8)
      doc.text(nv.etiqueta, x + 3, y + 10)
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
      styles: { fontSize: 8.5, cellPadding: 1.4, textColor: NEGRO, lineWidth: 0.1 },
      headStyles: { fillColor: AZUL, textColor: 255, fontStyle: 'bold' },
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
      doc.setFont('helvetica', 'bold')
      doc.setFontSize(10)
      doc.setTextColor(...AZUL)
      doc.text(`${s.name} · ${curso.label}`, M + 4, y0 + 9)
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

  if (partes.includes('estudiantes')) {
    const { grupos, sinMarca } = estaciones({
      refuerzo,
      curso,
      periodoId: periodo.id,
      indId: indicador.id,
      areaClave,
      claveDe,
    })
    // Sin diagnóstico, la consigna del medio: ni la más guiada ni la más abierta.
    const lista = [
      ...niveles.flatMap((n) => grupos[n].map((x) => ({ ...x, nivel: n }))),
      ...sinMarca.map((x) => ({ ...x, nivel: 'P' })),
    ]
    lista.forEach((x, i) => {
      if (i % 2 === 0) nuevaPagina('portrait')
      const anchoP = doc.internal.pageSize.getWidth()
      const mitad = doc.internal.pageSize.getHeight() / 2
      const y0 = i % 2 === 0 ? M : mitad + 4
      const nv = nivelDe(areaClave, x.nivel)
      doc.setFont('helvetica', 'bold')
      doc.setFontSize(11)
      doc.setTextColor(...AZUL)
      doc.text(`${indicador.dominio} · Mi hoja de trabajo`, M, y0 + 4)
      doc.setFont('helvetica', 'normal')
      doc.setFontSize(8.5)
      doc.setTextColor(...GRIS)
      doc.text(`${curso.label} · ${periodo?.label ?? ''} · Estación: ${nv.grupo}`, anchoP - M, y0 + 4, { align: 'right' })
      doc.setTextColor(...NEGRO)
      doc.setFont('helvetica', 'bold')
      doc.setFontSize(10.5)
      doc.text(`Nombre: ${x.estudiante.name}`, M, y0 + 11)
      doc.setFont('helvetica', 'normal')
      doc.text('Fecha: ___/___     Tema: ____________________________________', anchoP - M, y0 + 11, { align: 'right' })
      doc.setFontSize(10)
      const consigna = doc.splitTextToSize(hojaDeCapacidad(indicador.id, x.nivel), anchoP - 2 * M)
      doc.text(consigna, M, y0 + 18)
      let yl = y0 + 18 + consigna.length * 4.5 + 4
      const fin = y0 + (mitad - M) - 18
      doc.setDrawColor(190, 196, 204)
      for (; yl < fin; yl += 8) doc.line(M, yl, anchoP - M, yl)
      doc.setFontSize(9)
      doc.text('¿Cómo me fue?   ( ) Empezando    ( ) En proceso    ( ) Logrado', M, fin + 5)
      doc.setTextColor(...GRIS)
      doc.setFontSize(7.5)
      doc.text('Lectura en papel y escritura a mano: RM 0001/2026, Art. 52.', anchoP - M, fin + 5, { align: 'right' })
      doc.setTextColor(...NEGRO)
      if (i % 2 === 0) {
        doc.setDrawColor(190, 190, 190)
        doc.setLineDashPattern([1.5, 1.5], 0)
        doc.line(M, mitad, anchoP - M, mitad)
        doc.setLineDashPattern([], 0)
      }
    })
  }

  return doc
}
