import { jsPDF } from 'jspdf'
import autoTable from 'jspdf-autotable'
import { formatoCodigo, nombreLegible } from './familia.js'
import { AREAS_REFUERZO } from './rutaRefuerzoDatos.js'
import { NIVEL_ESTRATEGIA, NOMBRE_NIVEL, sigueNecesitando } from './refuerzoCasa.js'

/**
 * Los papeles del refuerzo en casa (lib/refuerzoCasa.js):
 *
 * - `crearHojaCodigosPdf`: el mensaje para todas las familias y, debajo, el
 *   código de cada estudiante al lado de su nombre (dueño, 08-11-2026: antes
 *   eran tiras sueltas y no llevaban el código).
 * - `crearInformeCasaPdf`: el informe final para el maestro. Primero el curso
 *   de un vistazo; después una página por estudiante con su recorrido.
 *
 * Helvetica de jsPDF: nada de flechas ni emojis, que no están en WinAnsi.
 */
const M = 14
const AZUL = [30, 64, 120]
const GRIS = [100, 108, 120]
const NEGRO = [20, 24, 32]
const VERDE = [40, 107, 72]
const FONDO_VERDE = [232, 244, 236]

function encabezado(doc, { titulo, derecha, subtitulo }) {
  const ancho = doc.internal.pageSize.getWidth()
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(14)
  doc.setTextColor(...AZUL)
  doc.text(titulo, M, M + 4)
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(9)
  doc.setTextColor(...GRIS)
  if (derecha) doc.text(derecha, ancho - M, M + 4, { align: 'right' })
  let y = M + 10
  if (subtitulo) {
    doc.setTextColor(...NEGRO)
    const ls = doc.splitTextToSize(subtitulo, ancho - 2 * M)
    doc.text(ls, M, y)
    y += ls.length * 4.2 + 2
  }
  return y
}

const derechaDe = (config, curso) =>
  [config?.institucion, config?.maestro ? `Prof. ${config.maestro}` : '', curso?.label]
    .filter(Boolean)
    .join(' · ')

/** El mensaje del grupo (sin la lista, que va en la tabla) y la tabla de códigos. */
export function crearHojaCodigosPdf({ config = {}, curso, mensaje, filas }) {
  const doc = new jsPDF({ unit: 'mm', format: 'letter' })
  const ancho = doc.internal.pageSize.getWidth()
  let y = encabezado(doc, {
    titulo: 'Refuerzo en casa · Códigos del curso',
    derecha: derechaDe(config, curso),
  })
  // El mensaje sin la lista del final: aquí la lista es la tabla.
  const texto = String(mensaje ?? '').split(/\n\n(?=1\. )/)[0]
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(9.5)
  const ls = doc.splitTextToSize(texto, ancho - 2 * M - 8)
  const alto = ls.length * 4.1 + 6
  doc.setFillColor(...FONDO_VERDE)
  doc.setDrawColor(...VERDE)
  doc.roundedRect(M, y, ancho - 2 * M, alto, 2, 2, 'FD')
  doc.setTextColor(...NEGRO)
  doc.text(ls, M + 4, y + 5.5)
  y += alto + 6
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(10.5)
  doc.setTextColor(...AZUL)
  doc.text('El código de cada estudiante', M, y)
  autoTable(doc, {
    startY: y + 2,
    margin: { left: M, right: M },
    theme: 'grid',
    styles: { fontSize: 10, cellPadding: 1.8, textColor: NEGRO, lineWidth: 0.1 },
    headStyles: { fillColor: AZUL, textColor: 255 },
    head: [['N°', 'Estudiante', 'Código']],
    body: filas.map((f, i) => [i + 1, nombreLegible(f.nombre), formatoCodigo(f.codigo)]),
    columnStyles: {
      0: { cellWidth: 10, halign: 'center' },
      2: { cellWidth: 40, halign: 'center', font: 'courier', fontStyle: 'bold', fontSize: 11.5 },
    },
  })
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(8)
  doc.setTextColor(...GRIS)
  doc.text(
    'Cada código es de un solo estudiante. Se puede mandar al grupo del curso o recortar y pegar en el cuaderno.',
    M,
    doc.lastAutoTable.finalY + 6,
  )
  return doc
}

const nivelCorto = (n) => (n ? NIVEL_ESTRATEGIA[n] ?? NOMBRE_NIVEL[n] ?? '' : '-')
/** Con «En general», la prueba lleva su % (sale de todos los aprendizajes). */
const conPct = (n, p) => (n && p !== null && p !== undefined ? `${nivelCorto(n)} (${p}%)` : nivelCorto(n))
const llegoA = (r) => r.llego || (r.actual ? NOMBRE_NIVEL[r.actual] : '-')
const ESTADO = {
  terminado: 'Terminó',
  enCamino: 'En camino',
  entro: 'Entró, sin actividad',
  sinEntrar: 'No entró',
}

/**
 * El informe final. `filas`: [{ estudiante, recorrido, clase: { d, c } }],
 * donde `clase` son las marcas de «Marcar en clase» (para los niños sin
 * celular en casa) o null.
 */
export function crearInformeCasaPdf({
  config = {},
  curso,
  periodo,
  areaClave,
  aprendizaje,
  filas,
  resumen,
  experiencia = [],
  soloApoyo = false,
}) {
  const doc = new jsPDF({ unit: 'mm', format: 'letter' })
  const ancho = doc.internal.pageSize.getWidth()
  const area = AREAS_REFUERZO[areaClave]?.nombre ?? ''
  let y = encabezado(doc, {
    titulo: 'Informe final del refuerzo en casa',
    derecha: derechaDe(config, curso),
    subtitulo: `${area} · ${periodo?.label ?? ''}\nAprendizaje fundamental: ${aprendizaje?.texto ?? ''}`,
  })

  // El curso de un vistazo.
  const cifras = [
    [resumen.terminaron, 'hicieron la prueba de cierre'],
    [resumen.subieron, 'subieron de nivel'],
    [resumen.logrado, 'terminaron en Logrado'],
    [resumen.siguen, 'siguen necesitando apoyo'],
    [resumen.sinEntrar, 'familias no entraron'],
  ]
  const anchoC = (ancho - 2 * M - 4 * 3) / 5
  cifras.forEach(([n, t], i) => {
    const x = M + i * (anchoC + 3)
    doc.setDrawColor(220, 214, 204)
    doc.roundedRect(x, y, anchoC, 16, 2, 2, 'S')
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(15)
    doc.setTextColor(...AZUL)
    doc.text(String(n), x + 3, y + 7.5)
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(7.2)
    doc.setTextColor(...GRIS)
    doc.text(doc.splitTextToSize(t, anchoC - 5), x + 3, y + 11.5)
  })
  y += 21
  doc.setFontSize(8.5)
  doc.setTextColor(...NEGRO)
  doc.text(
    `${resumen.total} estudiantes · ${resumen.promedioDias} días de práctica en promedio (de los que practicaron).`,
    M,
    y,
  )

  autoTable(doc, {
    startY: y + 3,
    margin: { left: M, right: M },
    theme: 'grid',
    styles: { fontSize: 8.5, cellPadding: 1.3, textColor: NEGRO, lineWidth: 0.1 },
    headStyles: { fillColor: AZUL, textColor: 255, fontStyle: 'bold' },
    head: [['N°', 'Estudiante', 'Inicio', 'Cierre', 'En casa llegó a', 'Días', 'Estado']],
    body: filas.map((f, i) => {
      const r = f.recorrido
      const enClase = !r.dias && (f.clase?.d || f.clase?.c)
      return [
        i + 1,
        nombreLegible(f.estudiante.name),
        enClase ? `${nivelCorto(f.clase.d)} (clase)` : conPct(r.inicio, r.pctInicio),
        enClase ? `${nivelCorto(f.clase.c)} (clase)` : conPct(r.cierre, r.pctCierre),
        llegoA(r),
        r.dias || '-',
        ESTADO[r.estado] ?? '',
      ]
    }),
    columnStyles: {
      0: { cellWidth: 8, halign: 'center' },
      2: { cellWidth: 24 },
      3: { cellWidth: 24 },
      4: { cellWidth: 28 },
      5: { cellWidth: 11, halign: 'center' },
      6: { cellWidth: 28 },
    },
  })
  y = doc.lastAutoTable.finalY + 6

  const bloque = (titulo, texto) => {
    if (!texto) return
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(8.8)
    const ls = doc.splitTextToSize(texto, ancho - 2 * M)
    if (y + 6 + ls.length * 4 > doc.internal.pageSize.getHeight() - M) {
      doc.addPage()
      y = M + 4
    }
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(10)
    doc.setTextColor(...AZUL)
    doc.text(titulo, M, y)
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(8.8)
    doc.setTextColor(...NEGRO)
    doc.text(ls, M, y + 5)
    y += 7 + ls.length * 4
  }
  const siguen = filas.filter((f) => sigueNecesitando(f.recorrido))
  bloque(
    'Necesitan apoyo el próximo trimestre',
    siguen.map((f) => nombreLegible(f.estudiante.name)).join(', '),
  )
  const sinEntrar = filas.filter((f) => f.recorrido.estado === 'sinEntrar')
  bloque(
    'Familias que no entraron',
    sinEntrar.length
      ? `${sinEntrar.map((f) => nombreLegible(f.estudiante.name)).join(', ')}. Conviene llamarlas o darles el código en papel.`
      : '',
  )
  for (const q of experiencia) bloque(q.titulo, q.texto)

  // Firmas al pie del resumen, para presentarlo a la dirección.
  if (y + 22 > doc.internal.pageSize.getHeight() - M) {
    doc.addPage()
    y = M + 4
  }
  doc.setFontSize(9)
  doc.setTextColor(...NEGRO)
  doc.text('________________________', M + 10, y + 14)
  doc.text('________________________', ancho - M - 60, y + 14)
  doc.text('Maestra/o', M + 25, y + 19)
  doc.text('Dirección', ancho - M - 45, y + 19)

  // Una página por estudiante con su recorrido.
  const conRecorrido = filas.filter(
    (f) => f.recorrido.eventos.length && (!soloApoyo || sigueNecesitando(f.recorrido) || !f.recorrido.cierre),
  )
  for (const f of conRecorrido) {
    doc.addPage()
    const r = f.recorrido
    let yy = encabezado(doc, {
      titulo: `Recorrido en casa · ${nombreLegible(f.estudiante.name)}`,
      derecha: derechaDe(config, curso),
      subtitulo: `${area} · ${periodo?.label ?? ''}\nAprendizaje: ${aprendizaje?.texto ?? ''}`,
    })
    doc.setFontSize(9)
    doc.setTextColor(...NEGRO)
    const datos = [
      `Prueba de inicio: ${conPct(r.inicio, r.pctInicio)}`,
      `Prueba de cierre: ${r.cierre ? conPct(r.cierre, r.pctCierre) : 'todavía no'}`,
      `En casa llegó a: ${llegoA(r)}${r.superadoEl ? ` (superado el ${r.superadoEl.split('-').reverse().join('/')})` : ''}`,
      `Días que practicó: ${r.dias} · Juegos: ${r.rondas} · Actividades en casa: ${r.actividades}`,
    ]
    doc.text(datos, M, yy)
    yy += datos.length * 4.4 + 1
    autoTable(doc, {
      startY: yy,
      margin: { left: M, right: M },
      theme: 'grid',
      styles: { fontSize: 8.5, cellPadding: 1.3, textColor: NEGRO, lineWidth: 0.1 },
      headStyles: { fillColor: AZUL, textColor: 255, fontStyle: 'bold' },
      head: [['Fecha', 'Qué hizo', 'Escalón', 'Resultado']],
      body: r.eventos.map((e) => [
        e.fecha.split('-').reverse().join('/'),
        e.que,
        `${e.nivel ? (NOMBRE_NIVEL[e.nivel] ?? '') : ''}${e.sube ? (e.super ? ' (superado)' : ' (subió)') : ''}`,
        `${e.resultado}${e.nota ? ` · «${e.nota}»` : ''}`,
      ]),
      columnStyles: { 0: { cellWidth: 20 }, 1: { cellWidth: 40 }, 2: { cellWidth: 36 } },
    })
    doc.setFontSize(7.8)
    doc.setTextColor(...GRIS)
    doc.text(
      'Datos registrados por la familia en el Espacio familia de pdcfaster (pruebas sin ayudas, hechas en casa). No suma a la nota.',
      M,
      doc.lastAutoTable.finalY + 5,
    )
  }

  return doc
}
