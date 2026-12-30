import { jsPDF } from 'jspdf'
import autoTable from 'jspdf-autotable'
import { marcaDe } from './rutaRefuerzo.js'
import { experienciaDe } from './estrategiaRespaldo.js'
import { CRITERIOS, FUENTE_SEC, NIVELES_SEC } from './estrategiaSecundariaDatos.js'
import {
  NIVELES_ORDEN,
  PREGUNTAS_SECUNDARIA,
  cambioDelCurso,
  capacidad,
  capacidadesElegidas,
  fraseSecundaria,
  indSec,
  sesionesHechas,
} from './estrategiaSecundaria.js'
import { NORMA } from './normaVigente.js'

/**
 * El informe de la Estrategia Nacional en Secundaria, por curso (dueño,
 * 19-10-2026): para el «registro, sistematización y reporte cualitativo» que
 * el Ministerio pide del 1 al 4 de diciembre. No hay formato oficial; esto
 * junta lo que el documento pide valorar (punto 5): cada capacidad trabajada
 * con su inicio y su cierre en Inicial / En proceso / Logrado, cuántas
 * sesiones se hicieron, las evidencias y la experiencia. No suma a la nota.
 */

const CORTO = Object.fromEntries(Object.entries(NIVELES_SEC).map(([k, v]) => [k, v.corto]))

/** Los datos del informe, sin PDF (para probarlos). */
export function datosInformeSecundaria({ refuerzo, curso, periodoId, claveDe }) {
  const exp = experienciaDe(refuerzo, curso?.id, periodoId)
  const total = curso?.students?.length ?? 0
  const marca = (cap) => (s, momento) =>
    marcaDe(refuerzo, {
      cursoId: curso.id,
      periodoId,
      clave: claveDe(s, curso),
      momento,
      indId: indSec(cap),
    })
  const filas = capacidadesElegidas(exp).map((k) => ({
    cap: capacidad(k),
    ...cambioDelCurso(curso?.students ?? [], marca(k)),
    marca: marca(k),
  }))
  const experiencia = PREGUNTAS_SECUNDARIA.map((q) => ({
    ...q,
    texto: exp[q.id]?.trim() ?? '',
  })).filter((q) => q.texto)
  return { filas, total, sesiones: sesionesHechas(exp), experiencia }
}

const cuenta = (c) => NIVELES_ORDEN.map((n) => `${CORTO[n]} ${c[n]}`).join(' · ')

export function crearInformeSecundariaPdf({ config = {}, curso, periodo, refuerzo, claveDe }) {
  const doc = new jsPDF({ orientation: 'portrait', unit: 'mm', format: 'letter' })
  const ancho = doc.internal.pageSize.getWidth()
  const alto = doc.internal.pageSize.getHeight()
  const M = 14
  const { filas, total, sesiones, experiencia } = datosInformeSecundaria({
    refuerzo,
    curso,
    periodoId: periodo.id,
    claveDe,
  })
  const saltoSi = (y, falta) => {
    if (y + falta <= alto - M) return y
    doc.addPage('letter', 'portrait')
    return M + 4
  }

  doc.setFont('helvetica', 'bold')
  doc.setFontSize(13)
  doc.setTextColor(30, 64, 120)
  doc.text('INFORME DE LA ESTRATEGIA NACIONAL DE FORTALECIMIENTO', ancho / 2, M + 2, {
    align: 'center',
  })
  doc.setFontSize(10)
  doc.text('Educación Secundaria Comunitaria Productiva', ancho / 2, M + 7, { align: 'center' })
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(9.5)
  doc.setTextColor(20, 24, 32)
  const datos = [
    config.institucion,
    `Curso: ${curso.label}`,
    periodo?.label,
    config.maestro ? `Maestra/o: ${config.maestro}` : '',
  ].filter(Boolean)
  doc.text(datos.join(' · '), ancho / 2, M + 13, { align: 'center' })
  doc.text(
    `${config.area || 'Área'} · ${total} estudiantes · ${sesiones} sesiones en el trimestre (mínimo 4)`,
    ancho / 2,
    M + 18,
    { align: 'center' },
  )
  let y = M + 24

  if (!filas.length) {
    doc.text('Todavía no se eligió qué capacidad trabaja este curso.', M, y)
    y += 8
  } else {
    autoTable(doc, {
      startY: y,
      margin: { left: M, right: M },
      theme: 'grid',
      styles: { fontSize: 8.5, cellPadding: 1.6, lineWidth: 0.1, textColor: [20, 24, 32] },
      headStyles: { fillColor: [30, 64, 120], textColor: 255, fontStyle: 'bold' },
      head: [['Capacidad y criterios (punto 5.1)', 'Al inicio', 'Al cierre', 'Subieron']],
      body: filas.map((f) => [
        `${f.cap.nombre}\n${(CRITERIOS[f.cap.k] ?? []).map((c) => `• ${c}`).join('\n')}\n${fraseSecundaria(f.inicio, f.cierre)}`,
        cuenta(f.inicio),
        f.cierre.sin === total ? 'Sin cierre' : cuenta(f.cierre),
        f.subieron,
      ]),
      columnStyles: { 1: { cellWidth: 30 }, 2: { cellWidth: 30 }, 3: { halign: 'center' } },
    })
    y = doc.lastAutoTable.finalY + 6

    const marca = (f, s, m) => CORTO[f.marca(s, m)] ?? '-'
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
      head: [['N°', 'Estudiante', ...filas.map((f) => f.cap.nombre)]],
      body: (curso.students ?? []).map((s, i) => [
        i + 1,
        s.name,
        ...filas.map((f) => `${marca(f, s, 'd')} / ${marca(f, s, 'c')}`),
      ]),
      columnStyles: { 0: { cellWidth: 8 }, 1: { halign: 'left' } },
    })
    y = doc.lastAutoTable.finalY + 3
    doc.setFontSize(7.5)
    doc.setTextColor(100, 108, 120)
    doc.text('Cada casilla: diagnóstico / cierre. «-» = sin marcar.', M, y)
    doc.setTextColor(20, 24, 32)
    y = saltoSi(y + 7, 30)

    doc.setFont('helvetica', 'bold')
    doc.setFontSize(11)
    doc.text('Necesitan apoyo el próximo trimestre', M, y)
    y += 5
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(9)
    const conApoyo = filas.filter((f) => f.siguen.length)
    const lineas = conApoyo.length
      ? conApoyo.map((f) => `${f.cap.nombre}: ${f.siguen.map((s) => s.name).join(', ')}.`)
      : ['Nadie, según las marcas de cierre registradas.']
    for (const l of lineas) {
      const ls = doc.splitTextToSize(`• ${l}`, ancho - 2 * M)
      y = saltoSi(y, ls.length * 4)
      doc.text(ls, M, y)
      y += ls.length * 4 + 1
    }
  }

  if (experiencia.length) {
    y = saltoSi(y + 4, 20)
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(11)
    doc.text('La experiencia (reporte cualitativo)', M, y)
    y += 5
    for (const q of experiencia) {
      const ls = doc.splitTextToSize(q.texto, ancho - 2 * M)
      y = saltoSi(y, 5 + ls.length * 4)
      doc.setFont('helvetica', 'bold')
      doc.setFontSize(9)
      doc.text(q.titulo, M, y)
      y += 4.5
      doc.setFont('helvetica', 'normal')
      doc.text(ls, M, y)
      y += ls.length * 4 + 2
    }
  }

  // Nota y firmas juntas: que las firmas no queden solas en otra hoja.
  y = saltoSi(y + 4, 55)
  doc.setFontSize(8)
  doc.setTextColor(100, 108, 120)
  const niveles = NIVELES_ORDEN.map(
    (n) => `${NIVELES_SEC[n].corto} = ${NIVELES_SEC[n].etiqueta}: ${NIVELES_SEC[n].descriptor}`,
  ).join(' ')
  const nota = doc.splitTextToSize(
    `${niveles} «Subieron»: pasaron a un nivel mayor entre el diagnóstico y el cierre. ` +
      'El documento pide al menos cuatro sesiones de 15 a 30 minutos por área y año de escolaridad en el trimestre. ' +
      `Este informe no suma a la nota. Respaldo: ${NORMA.rm}, Art. 50; ${FUENTE_SEC}, puntos 5.1 y 5.2.`,
    ancho - 2 * M,
  )
  doc.text(nota, M, y)
  y += nota.length * 3.4 + 16
  doc.setTextColor(20, 24, 32)
  doc.setFontSize(9)
  doc.text('________________________', M + 10, y)
  doc.text('________________________', ancho - M - 60, y)
  doc.text('Maestra/o', M + 25, y + 5)
  doc.text('Dirección', ancho - M - 45, y + 5)
  return doc
}
