import { jsPDF } from 'jspdf'
import autoTable from 'jspdf-autotable'
import { paginaSirveEnCasa, semanasDeLaAusencia, tareaDeLaSemana } from './ausenciasCuaderno.js'
import { paginaActividad } from './cuadernilloPdf.js'
import { altoDiagrama, dibujarDiagrama, puntosDiagrama } from './dinamicasDiagramas.js'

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

// ── Gráficos (pedido del usuario, 30-09-2026: «hasta gráficos podrías usar») ──
// Dibujados con líneas: la fuente del PDF no trae emojis ni símbolos.

/** Un libro abierto: APRENDO. */
function iconoLibro(doc, x, y) {
  doc.setDrawColor(...COLOR.semana)
  doc.setLineWidth(0.35)
  doc.lines(
    [
      [2.2, -0.7],
      [2.2, 0.7],
      [0, 3],
      [-2.2, -0.7],
      [-2.2, 0.7],
      [0, -3],
    ],
    x,
    y - 2.6,
    [1, 1],
    'S',
    true,
  )
  doc.line(x + 2.2, y - 3.3, x + 2.2, y + 0.4)
}
/** Una pelota (Educación Física) o un lápiz: PRACTICO. */
function iconoPractico(doc, x, y, esFisica) {
  doc.setDrawColor(...COLOR.semana)
  doc.setLineWidth(0.35)
  if (esFisica) {
    doc.circle(x + 2, y - 1.4, 1.9, 'S')
    doc.line(x + 0.1, y - 1.4, x + 3.9, y - 1.4)
    doc.line(x + 2, y - 3.3, x + 2, y + 0.5)
  } else {
    doc.lines(
      [
        [3.2, -3.2],
        [0.8, 0.8],
        [-3.2, 3.2],
        [-1.2, 0.4],
        [0.4, -1.2],
      ],
      x + 0.4,
      y + 0.2,
      [1, 1],
      'S',
      true,
    )
  }
}
/** Un foco: REFLEXIONO. */
function iconoFoco(doc, x, y) {
  doc.setDrawColor(...COLOR.semana)
  doc.setLineWidth(0.35)
  doc.circle(x + 2, y - 2, 1.7, 'S')
  doc.line(x + 1.3, y - 0.3, x + 1.3, y + 0.6)
  doc.line(x + 2.7, y - 0.3, x + 2.7, y + 0.6)
  doc.line(x + 1.3, y + 0.6, x + 2.7, y + 0.6)
}
/** Una carita para «¿Cómo me fue?»: feliz (1), seria (0) o triste (-1). */
function carita(doc, cx, cy, animo) {
  doc.setDrawColor(...COLOR.texto)
  doc.setLineWidth(0.3)
  doc.circle(cx, cy, 3, 'S')
  doc.setFillColor(...COLOR.texto)
  doc.circle(cx - 1, cy - 0.8, 0.35, 'F')
  doc.circle(cx + 1, cy - 0.8, 0.35, 'F')
  if (animo === 0) doc.line(cx - 1.2, cy + 1.1, cx + 1.2, cy + 1.1)
  else {
    // Una curva de Bézier: hacia abajo es sonrisa, hacia arriba, tristeza.
    const c = animo > 0 ? 1.1 : -1.1
    doc.lines([[0.8, c, 1.6, c, 2.4, 0]], cx - 1.2, cy + (animo > 0 ? 0.8 : 1.6), [1, 1], 'S')
  }
}

/**
 * Un dibujo del tema, cuando la app tiene uno: la cancha de básquet, el mapa de
 * Bolivia, el pentagrama, la quena o el círculo de colores (los mismos de las
 * dinámicas de Primaria). Con él va una actividad de señalar en el dibujo.
 */
const DIBUJOS = [
  [/b[aá]squet|baloncesto/i, 'canchaBasquet'],
  [/bolivia|departament|geograf|pisos ecol|regiones de|mapa/i, 'mapaBolivia'],
  [
    /pentagrama|notas musicales|clave de sol|lectura musical|figuras musicales|escritura musical/i,
    'pentagrama',
  ],
  [/quena|zampo|sikus?|instrumentos? de viento/i, 'quena'],
  [/colores?\b|c[ií]rculo crom[aá]tico/i, 'circuloCromatico'],
]
export const dibujoDelTema = (tema) =>
  DIBUJOS.find(([re]) => re.test(String(tema ?? '')))?.[1] ?? null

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
  const esFisica = /educaci[oó]n f[ií]sica|deport/i.test(String(config.area ?? ''))
  // Cuánto ocupa la tarjeta de una semana, para no partirla entre dos hojas.
  const lineasDe = (texto, ancho, tam) => {
    doc.setFontSize(tam)
    return doc.splitTextToSize(texto, ancho).length
  }
  const altoTarjeta = (t, dibujo) => {
    let h = 6 + lineasDe(`Lo que vas a aprender: ${t.aprender}`, util, 9) * 3.8 + 2.4
    if (dibujo) h += Math.max(altoDiagrama(dibujo, 48), 14) + 11 + (dibujo === 'pentagrama' ? 5 : 0)
    for (const lista of [t.aprendo, t.practico, t.reflexiono])
      if (lista.length)
        h += 5.6 + lista.reduce((a, x) => a + lineasDe(x, util - 12, 9.5) * 4 + 1.6, 0)
    return h + lineasDe(`Foto: ${t.foto.join(', ')}`, util, 9) * 3.8 + 1.4 + 11.5
  }
  const seccion = (titulo, items, icono) => {
    if (!items.length) return
    asegurar(12)
    doc.setFillColor(...COLOR.seccion)
    doc.rect(M, y - 3.6, util, 5.2, 'F')
    icono?.(M + 1.5, y + 0.2)
    escribir(titulo, { negrita: true, tam: 9, sangria: 8 })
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
    // Practica solo en casa: lo que en la cancha cuida el maestro.
    ...(esFisica
      ? [
          'Para la práctica: un lugar despejado, sin muebles ni vidrios cerca, ropa cómoda y agua. Si algo le duele, que pare.',
        ]
      : []),
    'Al terminar cada semana, manden por WhatsApp las fotos que pide la tarjeta. Pongan en cada hoja el nombre y la fecha.',
    'Si no tienen impresora, copien las actividades en el cuaderno: vale igual.',
    'Si algo no se entiende o no se puede hacer en casa, avísenme por mensaje: lo adaptamos.',
  ]
  for (const g of guiaFamilia) escribir(`•  ${g}`, { sangria: 2 })
  if (txt(apoyos)) escribir(`Lo que le ayuda: ${txt(apoyos)}`, { sangria: 2, cursiva: true })
  y += 3

  // Las tareas de cada semana, antes de dibujar: la nota del cuadernillo y el
  // «cuando vuelvas» van arriba (al final dejaban una hoja casi vacía).
  const tareas = semanas.map((s) =>
    tareaDeLaSemana(s.clases[0], { ...opciones, indice: s.numero - 1 }),
  )
  const conCuadernillo = []
  semanas.forEach((s, i) => {
    if (!tareas[i].conCuadernillo) return
    for (const c of reducida ? s.clases.slice(0, 1) : s.clases)
      if (paginaSirveEnCasa(c.guia)) conCuadernillo.push(c)
  })

  // ── Para el estudiante ──
  escribir(`Para ti, ${nombre}`, { negrita: true, tam: 11 })
  escribir(
    `Te extrañamos en clase. Estas son tus tareas, semana por semana. Hazlas con calma, marca cada casilla al terminar y manda tus fotos al final de cada semana.${
      conCuadernillo.length
        ? ` Al final de estas hojas ${conCuadernillo.length === 1 ? 'está la página' : `están las ${conCuadernillo.length} páginas`} del cuadernillo para completar.`
        : ''
    } Cuando vuelvas, trae tu cuaderno con todo lo que hiciste.`,
  )
  // «Mi avance»: un círculo por semana para pintar al mandar las fotos.
  if (semanas.length) {
    asegurar(18)
    y += 4
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(9)
    doc.setTextColor(...COLOR.texto)
    doc.text('Mi avance:', M, y + 1)
    const paso = Math.min(24, (util - 30) / semanas.length)
    semanas.forEach((s, i) => {
      const cx = M + 30 + i * paso
      doc.setDrawColor(...COLOR.semana)
      doc.setLineWidth(0.5)
      doc.circle(cx, y, 4, 'S')
      doc.setFont('helvetica', 'bold')
      doc.setFontSize(8)
      doc.setTextColor(...COLOR.semana)
      doc.text(`S${s.numero}`, cx, y + 1.1, { align: 'center' })
      doc.setFont('helvetica', 'normal')
      doc.setFontSize(6.5)
      doc.setTextColor(...COLOR.suave)
      doc.text(ddmm(s.entrega), cx, y + 7.5, { align: 'center' })
    })
    y += 12
    escribir('Pinta el círculo de la semana cuando mandes tus fotos.', {
      cursiva: true,
      tam: 8.5,
      color: COLOR.suave,
    })
  }
  y += 3

  if (!semanas.length)
    escribir('No hay clases en esas fechas según el calendario del cuaderno.', { sangria: 2 })

  semanas.forEach((s, i) => {
    const t = tareas[i]

    // La tarjeta entera en una hoja, si cabe: partida, el «¿Cómo me fue?»
    // quedaba solo arriba de la hoja siguiente.
    asegurar(Math.min(altoTarjeta(t, dibujoDelTema(t.tema)), alto - 16 - (M + 4)))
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
    // Un dibujo del tema, si hay: a la izquierda el dibujo, a la derecha qué
    // señalar en él. Suma una actividad de APRENDO.
    const dibujo = dibujoDelTema(t.tema)
    const aprendo = [...t.aprendo]
    if (dibujo) {
      const anchoDibujo = 48
      const altoDibujo = altoDiagrama(dibujo, anchoDibujo)
      asegurar(altoDibujo + 10)
      y += 3
      dibujarDiagrama(doc, dibujo, M + 4, y, anchoDibujo, {
        nombresVisibles: dibujo !== 'mapaBolivia',
      })
      const puntos = puntosDiagrama(dibujo).map((p) => p.nombre)
      doc.setFont('helvetica', 'bold')
      doc.setFontSize(9)
      doc.setTextColor(...COLOR.texto)
      doc.text('Mira el dibujo:', M + anchoDibujo + 10, y + 4)
      doc.setFont('helvetica', 'normal')
      // En el mapa los nombres no están: se escriben. En los demás se ven, y
      // basta con encontrarlos.
      const sinNombres = dibujo === 'mapaBolivia'
      doc.text(
        doc.splitTextToSize(
          `${sinNombres ? 'escribe en su lugar el nombre de' : 'encierra en un círculo'}: ${puntos.join(', ')}.`,
          util - anchoDibujo - 12,
        ),
        M + anchoDibujo + 10,
        y + 9,
      )
      // La clave de sol sobresale por debajo del pentagrama: más aire.
      y += Math.max(altoDibujo, 14) + (dibujo === 'pentagrama' ? 13 : 8)
      if (puntos.length)
        aprendo.push(
          sinNombres
            ? 'En el mapa de arriba, escribe cada nombre en su lugar.'
            : 'En el dibujo de arriba, encierra cada parte de la lista.',
        )
    }
    seccion('APRENDO', aprendo, (x, yy) => iconoLibro(doc, x, yy))
    seccion('PRACTICO', t.practico, (x, yy) => iconoPractico(doc, x, yy, esFisica))
    seccion('REFLEXIONO', t.reflexiono, (x, yy) => iconoFoco(doc, x, yy))
    // La foto y las caritas, siempre juntas.
    asegurar(20)
    escribir(`Foto para tu maestro(a): ${t.foto.join(', ')}.`, { negrita: true, tam: 9 })

    // ¿Cómo me fue? Tres caritas para encerrar: se entienden sin leer.
    asegurar(10)
    y += 1.5
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(9)
    doc.setTextColor(...COLOR.texto)
    doc.text('¿Cómo me fue? Encierra una carita:', M, y + 1)
    let x = M + 62
    doc.setFont('helvetica', 'normal')
    for (const [animo, opcion] of [
      [1, 'Lo hice solo(a)'],
      [0, 'Con ayuda'],
      [-1, 'Me faltó'],
    ]) {
      carita(doc, x, y, animo)
      doc.text(opcion, x + 4.5, y + 1)
      x += doc.getTextWidth(opcion) + 16
    }
    y += 10
  })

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
