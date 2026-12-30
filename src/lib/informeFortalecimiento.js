import { jsPDF } from 'jspdf'
import autoTable from 'jspdf-autotable'
import { conteo, indicadoresDe, marcaDe, nivelesDe, verificacion } from './rutaRefuerzo.js'
import { AREAS_REFUERZO } from './rutaRefuerzoDatos.js'
import { PREGUNTAS_EXPERIENCIA, experienciaDe, fraseDelCambio } from './estrategiaRespaldo.js'
import { NORMA } from './normaVigente.js'

/**
 * El informe del trimestre de la Ruta de refuerzo, por curso (pedido del
 * usuario, 15-10-2026): qué se trabajó, cómo empezó y cómo terminó cada
 * estudiante, quién sigue necesitando apoyo y qué respondieron las familias.
 *
 * POR QUÉ. La RM 0001/2026, Art. 50, pide desarrollar «periódicamente»
 * actividades de recuperación y reforzamiento a partir de las evaluaciones; el
 * maestro no tenía cómo mostrar a su dirección que lo hizo. Este papel es esa
 * evidencia. No suma a la nota, igual que la Ruta.
 */

const CORTO = { N: 'NL', P: 'EP', L: 'L' }

/**
 * Los datos del informe, sin PDF (para probarlos).
 * @param familias lo de `familiasDelCurso`, o null si no se pudo leer
 */
export function datosDelInforme({
  refuerzo,
  curso,
  periodoId,
  areaClave,
  claveDe,
  familias = null,
}) {
  const base = { refuerzo, curso, periodoId, claveDe }
  const total = curso?.students?.length ?? 0
  const filas = indicadoresDe(areaClave, curso?.grade)
    .map((ind) => {
      const inicio = conteo({ ...base, momento: 'd', indId: ind.id })
      const cierre = conteo({ ...base, momento: 'c', indId: ind.id })
      const v = verificacion({ ...base, indId: ind.id })
      return { indicador: ind, inicio, cierre, subieron: v.subieron, siguen: v.siguen }
    })
    // Sólo lo que se trabajó: un indicador sin marcas llenaría el informe de
    // filas vacías.
    .filter((f) => f.inicio.sin < total || f.cierre.sin < total)

  let familia = null
  if (familias) {
    const codigos = new Set((familias.codigos ?? []).map((c) => c.codigo))
    const vinculadas = new Set(
      (familias.vinculos ?? []).filter((v) => codigos.has(v.codigo)).map((v) => v.codigo),
    )
    const respuestas = { si: 0, costo: 0, no: 0 }
    // Semanas distintas con algo hecho en casa, por familia: «practicó dos
    // semanas» dice más que un total que puede ser de un solo día.
    const semanas = new Map()
    for (const r of familias.registros ?? []) {
      if (r.resultado in respuestas) respuestas[r.resultado] += 1
      if (!r.codigo || !r.creado) continue
      const lunes = new Date(r.creado)
      lunes.setUTCDate(lunes.getUTCDate() - ((lunes.getUTCDay() + 6) % 7))
      const set = semanas.get(r.codigo) ?? new Set()
      set.add(lunes.toISOString().slice(0, 10))
      semanas.set(r.codigo, set)
    }
    const constantes = [...semanas.values()].filter((w) => w.size >= 2).length
    familia = { codigos: codigos.size, vinculadas: vinculadas.size, respuestas, constantes }
  }
  const experiencia = PREGUNTAS_EXPERIENCIA.map((q) => ({
    ...q,
    texto: experienciaDe(refuerzo, curso?.id, periodoId)[q.id]?.trim() ?? '',
  })).filter((q) => q.texto)
  return { filas, familia, total, experiencia }
}

const cuenta = (c, niveles) => niveles.map((n) => `${CORTO[n]} ${c[n]}`).join(' · ')

export function crearInformeFortalecimientoPdf({
  config = {},
  curso,
  periodo,
  areaClave,
  ...resto
}) {
  const doc = new jsPDF({ orientation: 'portrait', unit: 'mm', format: 'letter' })
  const ancho = doc.internal.pageSize.getWidth()
  const M = 14
  const niveles = nivelesDe(areaClave)
  const area = AREAS_REFUERZO[areaClave]
  const { filas, familia, total, experiencia } = datosDelInforme({
    curso,
    periodoId: periodo.id,
    areaClave,
    ...resto,
  })

  doc.setFont('helvetica', 'bold')
  doc.setFontSize(14)
  doc.setTextColor(30, 64, 120)
  doc.text('INFORME DE FORTALECIMIENTO DE LOS APRENDIZAJES', ancho / 2, M + 2, { align: 'center' })
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(9.5)
  doc.setTextColor(20, 24, 32)
  const datos = [
    config.institucion,
    `Curso: ${curso.label}`,
    periodo?.label,
    config.maestro ? `Maestra/o: ${config.maestro}` : '',
  ].filter(Boolean)
  doc.text(datos.join(' · '), ancho / 2, M + 8, { align: 'center' })
  doc.text(`${area.nombre} · ${total} estudiantes`, ancho / 2, M + 13, { align: 'center' })
  let y = M + 19

  if (!filas.length) {
    doc.text('Todavía no hay marcas de diagnóstico ni de cierre en este trimestre.', M, y)
  } else {
    autoTable(doc, {
      startY: y,
      margin: { left: M, right: M },
      theme: 'grid',
      styles: {
        fontSize: 8.5,
        cellPadding: 1.6,
        lineWidth: 0.1,
        textColor: [20, 24, 32],
        valign: 'middle',
      },
      headStyles: { fillColor: [30, 64, 120], textColor: 255, fontStyle: 'bold' },
      head: [
        [
          'Aprendizaje fundamental (Anexo 1) e indicador (Anexo 2)',
          'Al inicio',
          'Al cierre',
          'Subieron',
        ],
      ],
      body: filas.map((f) => [
        `${f.indicador.fundamental || f.indicador.dominio}\nIndicador: ${f.indicador.texto}` +
          (f.cierre.sin === total ? '' : `\n${fraseDelCambio(f.inicio, f.cierre, niveles)}`),
        cuenta(f.inicio, niveles),
        f.cierre.sin === total ? 'Sin cierre' : cuenta(f.cierre, niveles),
        f.subieron,
      ]),
      columnStyles: { 3: { halign: 'center' } },
    })
    y = doc.lastAutoTable.finalY + 6

    // Estudiante por estudiante: «inicio / cierre» en cada indicador.
    const marca = (s, momento, indId) =>
      CORTO[
        marcaDe(resto.refuerzo, {
          cursoId: curso.id,
          periodoId: periodo.id,
          clave: resto.claveDe(s, curso),
          momento,
          indId,
        })
      ] ?? '-'
    autoTable(doc, {
      startY: y,
      margin: { left: M, right: M },
      theme: 'grid',
      styles: {
        fontSize: 8,
        cellPadding: 1.2,
        lineWidth: 0.1,
        textColor: [20, 24, 32],
        halign: 'center',
      },
      headStyles: { fillColor: [226, 232, 240], textColor: [20, 24, 32], fontStyle: 'bold' },
      head: [
        [
          'N°',
          'Estudiante',
          ...filas.map((f) => f.indicador.dominio ?? f.indicador.texto.slice(0, 18)),
        ],
      ],
      body: (curso.students ?? []).map((s, i) => [
        i + 1,
        s.name,
        ...filas.map((f) => `${marca(s, 'd', f.indicador.id)} / ${marca(s, 'c', f.indicador.id)}`),
      ]),
      columnStyles: { 0: { cellWidth: 8 }, 1: { halign: 'left' } },
    })
    y = doc.lastAutoTable.finalY + 3
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(7.5)
    doc.setTextColor(100, 108, 120)
    doc.text('Cada casilla: inicio / cierre. «-» = sin marcar.', M, y)
    doc.setTextColor(20, 24, 32)
    y += 7
    if (y > doc.internal.pageSize.getHeight() - 60) {
      doc.addPage('letter', 'portrait')
      y = M + 4
    }

    doc.setFont('helvetica', 'bold')
    doc.setFontSize(11)
    doc.text('Necesitan apoyo el próximo trimestre', M, y)
    y += 5
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(9)
    const conApoyo = filas.filter((f) => f.siguen.length)
    const lineas = conApoyo.length
      ? conApoyo.map(
          (f) =>
            `${f.indicador.dominio ?? f.indicador.texto}: ${f.siguen.map((s) => s.name).join(', ')}.`,
        )
      : ['Nadie, según las marcas de cierre registradas.']
    for (const l of lineas) {
      const ls = doc.splitTextToSize(`• ${l}`, ancho - 2 * M)
      doc.text(ls, M, y)
      y += ls.length * 4 + 1
    }
  }

  // Lo cualitativo que pide el Ministerio para el reporte de diciembre.
  if (experiencia.length) {
    y += 4
    if (y > doc.internal.pageSize.getHeight() - 50) {
      doc.addPage('letter', 'portrait')
      y = M + 4
    }
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(11)
    doc.text('La experiencia', M, y)
    y += 5
    for (const q of experiencia) {
      const ls = doc.splitTextToSize(q.texto, ancho - 2 * M)
      if (y + 5 + ls.length * 4 > doc.internal.pageSize.getHeight() - M) {
        doc.addPage('letter', 'portrait')
        y = M + 4
      }
      doc.setFont('helvetica', 'bold')
      doc.setFontSize(9)
      doc.text(q.titulo, M, y)
      y += 4.5
      doc.setFont('helvetica', 'normal')
      doc.text(ls, M, y)
      y += ls.length * 4 + 2
    }
  }

  y += 4
  // Familias, nota y firmas van juntas: que no queden las firmas solas en otra hoja.
  if (y > doc.internal.pageSize.getHeight() - 70) {
    doc.addPage('letter', 'portrait')
    y = M + 4
  }
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(11)
  doc.text('Familias', M, y)
  y += 5
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(9)
  const textoFamilia = !familia
    ? 'No se pudo leer el Espacio familia al generar este informe.'
    : !familia.codigos
      ? 'Este curso todavía no tiene códigos para familias.'
      : `${familia.vinculadas} de ${familia.codigos} familias se vincularon. Respuestas de la casa: ` +
        `Lo hicimos ${familia.respuestas.si} · Le costó ${familia.respuestas.costo} · No pudimos ${familia.respuestas.no}. ` +
        `${familia.constantes} practicaron en casa al menos dos semanas distintas.`
  doc.text(doc.splitTextToSize(textoFamilia, ancho - 2 * M), M, y)
  y += 12

  doc.setFontSize(8)
  doc.setTextColor(100, 108, 120)
  doc.text(
    doc.splitTextToSize(
      'NL = No logrado · EP = En proceso · L = Logrado. «Subieron»: estudiantes que pasaron a un nivel mayor entre el diagnóstico y el cierre. ' +
        `Este informe no suma a la nota del trimestre. Respaldo: ${NORMA.rm}, Art. 50 (fortalecimiento de los aprendizajes) y Art. 51 (iniciativas didáctico-pedagógicas); ` +
        'Estrategia Nacional de Fortalecimiento de Logro de Aprendizajes 2026.',
      ancho - 2 * M,
    ),
    M,
    y,
  )
  y += 20
  doc.setTextColor(20, 24, 32)
  doc.setFontSize(9)
  doc.text('________________________', M + 10, y)
  doc.text('________________________', ancho - M - 60, y)
  doc.text('Maestra/o', M + 25, y + 5)
  doc.text('Dirección', ancho - M - 45, y + 5)
  return doc
}
