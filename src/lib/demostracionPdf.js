import { COMPRIMIR } from './pdfComprimido.js'
import { jsPDF } from 'jspdf'
import autoTable from 'jspdf-autotable'
import {
  FORMACIONES,
  RUBRICA,
  apoyoEnLaDemostracion,
  armarCoreografia,
  estiloPorId,
  listaDelDia,
  paraElPdc,
  segundosDe,
} from './demostracion.js'

/**
 * El plan de la demostración en PDF (ver lib/demostracion.js): para el
 * maestro, con nombres de sus estudiantes, como el resto del cuaderno.
 *
 * Helvetica de jsPDF: nada de flechas ni emojis, que no están en WinAnsi.
 */
const M = 14
const AZUL = [30, 64, 120]
const GRIS = [100, 108, 120]
const NEGRO = [20, 24, 32]
const FONDO = [234, 240, 248]

const ddmm = (iso) => {
  const [, m, d] = String(iso ?? '').split('-')
  return d && m ? `${d}/${m}` : ''
}

/** Dibuja una formación con puntos (12 niños de ejemplo) en un recuadro. */
function dibujarFormacion(doc, tipo, x, y, w, h) {
  doc.setDrawColor(...GRIS)
  doc.setLineWidth(0.2)
  doc.rect(x, y, w, h)
  doc.setFontSize(6)
  doc.setTextColor(...GRIS)
  doc.text('público', x + w / 2, y + h - 1.2, { align: 'center' })
  const puntos = []
  const cx = x + w / 2
  const cy = y + h / 2 - 2
  if (tipo === 'circulo') {
    const r = Math.min(w, h) / 2 - 5
    for (let i = 0; i < 12; i++) {
      const a = (i / 12) * 2 * Math.PI
      puntos.push([cx + r * Math.cos(a), cy + r * Math.sin(a)])
    }
  } else if (tipo === 'columnas') {
    for (let i = 0; i < 6; i++) {
      const py = y + 5 + i * ((h - 12) / 5)
      puntos.push([x + w * 0.3, py], [x + w * 0.7, py])
    }
  } else if (tipo === 'damero') {
    for (let f = 0; f < 3; f++)
      for (let c = 0; c < 4; c++)
        puntos.push([x + 6 + c * ((w - 12) / 3) + (f % 2 ? 4 : 0), y + 6 + f * ((h - 14) / 2)])
  } else if (tipo === 'v') {
    for (let i = 0; i < 6; i++) {
      const py = y + 5 + i * ((h - 12) / 5)
      puntos.push(
        [cx - 3 - (5 - i) * ((w / 2 - 8) / 5), py],
        [cx + 3 + (5 - i) * ((w / 2 - 8) / 5), py],
      )
    }
  } else {
    for (let f = 0; f < 3; f++)
      for (let c = 0; c < 4; c++)
        puntos.push([x + 7 + c * ((w - 14) / 3), y + 6 + f * ((h - 14) / 2)])
  }
  doc.setFillColor(...AZUL)
  for (const [px, py] of puntos) doc.circle(px, py, 1.3, 'F')
}

export function crearDemostracionPdf({
  proyecto,
  config = {},
  cursos = [],
  ensayosDe = () => [],
  neeDe = () => [],
}) {
  const doc = new jsPDF({ compress: COMPRIMIR, orientation: 'portrait', unit: 'mm', format: 'letter' })
  const ancho = doc.internal.pageSize.getWidth()
  const alto = doc.internal.pageSize.getHeight()
  const util = ancho - 2 * M
  const estilo = estiloPorId(proyecto.estilo)
  const coreografia = armarCoreografia({ estilo: proyecto.estilo, minutos: proyecto.minutos })
  let y = M

  const asegurar = (n) => {
    if (y + n > alto - M) {
      doc.addPage('letter', 'portrait')
      y = M + 2
    }
  }
  const titulo = (texto) => {
    asegurar(16)
    y += 3
    doc.setFillColor(...AZUL)
    doc.rect(M, y - 4.6, util, 7, 'F')
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(11)
    doc.setTextColor(255, 255, 255)
    doc.text(texto, M + 2, y)
    y += 7
  }
  const parrafo = (texto, { negrita = false, tam = 9.5, color = NEGRO, sangria = 0 } = {}) => {
    doc.setFont('helvetica', negrita ? 'bold' : 'normal')
    doc.setFontSize(tam)
    doc.setTextColor(...color)
    const lineas = doc.splitTextToSize(texto, util - sangria)
    asegurar(lineas.length * tam * 0.42 + 1)
    doc.text(lineas, M + sangria, y)
    y += lineas.length * tam * 0.42 + 1.4
  }
  const tabla = (opciones) => {
    autoTable(doc, {
      startY: y,
      margin: { left: M, right: M },
      theme: 'grid',
      styles: { fontSize: 8.5, cellPadding: 1.4, textColor: NEGRO, lineWidth: 0.1 },
      headStyles: { fillColor: FONDO, textColor: NEGRO, fontStyle: 'bold' },
      ...opciones,
    })
    y = doc.lastAutoTable.finalY + 4
  }

  // ── Encabezado ──
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(15)
  doc.setTextColor(...AZUL)
  doc.text('PROYECTO DE DEMOSTRACIÓN', ancho / 2, y + 4, { align: 'center' })
  y += 10
  doc.setFontSize(12)
  doc.setTextColor(...NEGRO)
  doc.text(proyecto.nombre || estilo.nombre, ancho / 2, y, { align: 'center' })
  y += 5
  tabla({
    body: [
      ['Fecha de la demostración', ddmm(proyecto.fecha), 'Área', config.area || 'Educación Física'],
      ['Estilo', estilo.nombre, 'Cursos', cursos.map((c) => c.label).join(', ')],
      [
        'Duración por curso',
        `${proyecto.minutos} min (unos ${(segundosDe(coreografia) / 60).toFixed(1).replace('.', ',')} min a 120 por minuto)`,
        'Música',
        `${proyecto.cancion ? `${proyecto.cancion} · ` : ''}ritmo de ${estilo.bpm} por minuto`,
      ],
      ['Material', { content: estilo.material, colSpan: 3 }],
      ['Maestro/a', config.maestro || '', 'Unidad educativa', config.institucion || ''],
    ],
    columnStyles: {
      0: { fontStyle: 'bold', cellWidth: 36 },
      2: { fontStyle: 'bold', cellWidth: 26 },
    },
  })

  parrafo(
    'La demostración es el producto del último PDC del trimestre: se arma con lo que el curso ya aprendió y se ensaya en las clases, que siguen teniendo su calentamiento, su vuelta a la calma y su evaluación.',
    { tam: 9, color: GRIS },
  )

  // ── Para el PDC ──
  const pdc = paraElPdc(proyecto)
  titulo('Para tu PDC del mes de la demostración')
  parrafo(`Producto: ${pdc.producto}`, { negrita: true })
  parrafo('Criterios de evaluación sugeridos:', { tam: 9 })
  for (const c of pdc.criterios) parrafo(`•  ${c}`, { tam: 9, sangria: 3 })

  // ── Cronograma de ensayos ──
  titulo('Los ensayos (en las clases de los dos meses previos)')
  const porCurso = cursos.map((c) => ensayosDe(c))
  const filas = Math.max(0, ...porCurso.map((e) => e.length))
  if (!filas) {
    parrafo(
      'No hay clases marcadas en los dos meses antes de la fecha: elige los días de clase en «Mis clases».',
      { color: [180, 40, 40] },
    )
  } else {
    const base = porCurso.find((e) => e.length === filas)
    tabla({
      head: [['Ensayo', ...cursos.map((c) => c.label), 'Qué se trabaja']],
      body: base.map((e, i) => [
        String(e.numero),
        ...porCurso.map((lista) => ddmm(lista[i]?.fecha) || '-'),
        e.objetivo,
      ]),
      columnStyles: { 0: { cellWidth: 14, halign: 'center' } },
    })
    if (porCurso.some((e) => e.length < 8))
      parrafo(
        `Hay menos de 8 clases antes de la fecha en algún curso: el plan se reparte en las que hay.`,
        { tam: 8.5, color: GRIS },
      )
  }

  // ── La coreografía ──
  titulo('La coreografía (cada movimiento: 8 tiempos, dos veces)')
  parrafo(
    'Se cuenta en voz alta de 1 a 8. Cada movimiento se hace dos veces seguidas (8 + 8) y cada bloque son 4 movimientos; se aprende un bloque por ensayo. Los bloques se repiten: tres bloques nuevos alcanzan para toda la presentación.',
    { tam: 9, color: GRIS },
  )
  for (const s of coreografia) {
    asegurar(30)
    parrafo(
      `${s.parte === 'Entrada' || s.parte === 'Final' ? s.nombre : `Bloque ${s.parte} · ${s.nombre}`}${s.repite ? ' (se repite)' : ''}  —  formación: ${FORMACIONES[s.formacion]}`,
      { negrita: true, tam: 10 },
    )
    if (s.repite) {
      parrafo('Igual que la primera vez.', { tam: 9, color: GRIS, sangria: 3 })
      continue
    }
    tabla({
      head: [['Tiempos', 'Movimiento', 'Versión fácil']],
      body: s.frases.map((fr, i) => [
        s.parte === 'Entrada' || s.parte === 'Final' ? '16' : `${i * 16 + 1}-${i * 16 + 16}`,
        fr.texto,
        fr.facil,
      ]),
      columnStyles: { 0: { cellWidth: 18, halign: 'center' } },
    })
  }

  // ── Formaciones ──
  titulo('Las formaciones')
  const usadas = [...new Set(coreografia.map((s) => s.formacion))]
  asegurar(48)
  const w = (util - (usadas.length - 1) * 4) / usadas.length
  usadas.forEach((tipo, i) => {
    const x = M + i * (w + 4)
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(8.5)
    doc.setTextColor(...NEGRO)
    doc.text(FORMACIONES[tipo], x, y, { maxWidth: w })
    dibujarFormacion(doc, tipo, x, y + 5, w, 36)
  })
  y += 46
  parrafo(
    'Marca con tiza el lugar de cada uno en cada formación desde el ensayo 5: así cada niño sabe adónde ir.',
    { tam: 9, color: GRIS },
  )

  // ── Guía de cada ensayo ──
  titulo('Cómo es cada clase de ensayo (80 min)')
  tabla({
    head: [['Minutos', 'Qué se hace']],
    body: [
      [
        '0-10',
        'Calentamiento con la música de la demostración: marcha, movilidad y conteo en voz alta.',
      ],
      ['10-25', 'Repaso de lo aprendido en los ensayos anteriores.'],
      ['25-55', 'Lo nuevo del día, frase por frase: primero sin música y lento, luego con música.'],
      ['55-65', 'Una pasada con música de todo lo que ya se sabe.'],
      ['65-75', 'Vuelta a la calma y cierre: ¿qué salió bien?, ¿qué practicamos la próxima?'],
      ['75-80', 'Registro: asistencia y una observación por estudiante si hace falta.'],
    ],
    columnStyles: { 0: { cellWidth: 18, halign: 'center' } },
  })
  const plan = porCurso.find((e) => e.length === filas) ?? []
  for (const e of plan) {
    asegurar(18)
    parrafo(`Ensayo ${e.numero} · ${e.objetivo}`, { negrita: true, tam: 10 })
    for (const p of e.pasos) parrafo(`•  ${p}`, { tam: 9, sangria: 3 })
  }

  // ── Inclusión ──
  titulo('Que todos estén en escena')
  for (const regla of [
    'Nadie queda fuera: quien no puede un movimiento hace la versión fácil, en su mismo lugar.',
    'Cada estudiante con necesidades tiene una pareja guía fija y el mismo lugar en todas las formaciones.',
    'El maestro marca el conteo también con los dedos, a la vista de todos.',
  ])
    parrafo(`•  ${regla}`, { tam: 9, sangria: 3 })
  const conNee = cursos.flatMap((c) => neeDe(c).map((e) => ({ ...e, curso: c.label })))
  if (conNee.length) {
    tabla({
      head: [['Estudiante', 'Curso', 'Necesidad', 'Cómo participa']],
      body: conNee.map((e) => [e.nombre, e.curso, e.necesidad, apoyoEnLaDemostracion(e.necesidad)]),
      columnStyles: { 0: { cellWidth: 38 }, 1: { cellWidth: 20 }, 2: { cellWidth: 34 } },
    })
  }

  // ── Evaluación ──
  titulo('Cómo se evalúa')
  tabla({
    head: [['Dimensión', 'Criterio', 'En inicio', 'En proceso', 'Logrado']],
    body: RUBRICA.map((r) => [r.dimension, r.criterio, ...r.niveles]),
    columnStyles: { 0: { cellWidth: 18, fontStyle: 'bold' }, 1: { cellWidth: 52 } },
  })
  parrafo(
    'Se evalúa el avance de cada uno desde su punto de partida, no el espectáculo: un niño que aprendió a contar los tiempos logró el Saber aunque el día de la demostración se haya equivocado.',
    { tam: 9, color: GRIS },
  )

  // ── El día ──
  titulo('El día de la demostración')
  for (const l of listaDelDia(proyecto.estilo)) parrafo(`[  ]  ${l}`, { tam: 9.5, sangria: 2 })

  const total = doc.getNumberOfPages()
  for (let i = 1; i <= total; i++) {
    doc.setPage(i)
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(7.5)
    doc.setTextColor(...GRIS)
    doc.text(`${proyecto.nombre || estilo.nombre} · Hoja ${i} de ${total}`, ancho / 2, alto - 6, {
      align: 'center',
    })
  }
  return doc
}
