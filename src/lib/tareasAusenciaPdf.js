import { jsPDF } from 'jspdf'
import autoTable from 'jspdf-autotable'
import { paginaSirveEnCasa, tareasDeLaAusencia, tareaDeLaSemana } from './ausenciasCuaderno.js'
import { glosarioDe } from './cartillas/glosario.js'
import { escena } from './cartillas/dibujos.js'
import { PASATIEMPOS } from './cartillas/paginaJuegos.js'
import { sinTildes } from './cartillas/pasatiempos.js'
import { paginaActividad } from './cuadernilloPdf.js'
import { dibujarDiagrama, puntosDiagrama } from './dinamicasDiagramas.js'
import { cajaFormal, FORMAL, seccionFormal, tituloFormal } from './estiloFormalPdf.js'
import { marcaDeAguaEnTodasLasHojas } from './marcaDeAguaPdf.js'

/**
 * Las tareas para un estudiante que no está viniendo, para mandar por WhatsApp.
 *
 * Va a la FAMILIA, con una parte para el estudiante (decisión del usuario,
 * 30-09-2026): quien está de viaje o enfermo hace la tarea con alguien de la
 * casa, y ese alguien necesita saber cuánto tiempo, cómo ayudar sin hacerla por
 * él y qué mandar de vuelta. No dice el motivo de la ausencia: la familia ya lo
 * sabe y el documento se reenvía.
 *
 * Rediseño del 22-11-2026 (pedido del usuario: «más simple, la primera parte
 * más que todo; que los temas no se repitan; solo 6, como si cada dos clases
 * diera una tarea; añade dibujos para colorear y cosas así»):
 *
 *   · La primera hoja: los datos, cuatro líneas para la familia, una para el
 *     estudiante y «Mi camino»: las tareas con su fecha y una estrella para
 *     pintar. Antes eran siete viñetas, un párrafo y doce círculos.
 *   · Una tarea por hoja, como mucho seis y sin tema repetido
 *     (tareasDeLaAusencia): APRENDO · PRACTICO · REFLEXIONO con una o pocas
 *     consignas, un dibujo grande para colorear y un pasatiempo (sopa de
 *     letras, une con flechas, laberinto…), los mismos del cuadernillo.
 *   · En Educación Física con guía, la página del cuadernillo de cada tarea va
 *     al final, para imprimir y completar.
 */
const M = 14
const COLOR = {
  texto: FORMAL.texto,
  suave: FORMAL.suave,
  banda: FORMAL.fondo,
  semana: FORMAL.tinta,
  cabecera: FORMAL.cabecera,
  linea: FORMAL.linea,
  seccion: [244, 244, 244],
}
const txt = (v) => String(v ?? '').trim()
const ddmm = (iso) => (iso ? `${iso.slice(8, 10)}/${iso.slice(5, 7)}` : '')
const normal = (t) =>
  String(t ?? '')
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .toLowerCase()
    .trim()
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

/** Los pasatiempos de las tareas, uno distinto por tarea (los más fáciles primero). */
const ROTACION_JUEGOS = ['sopa', 'unir', 'laberinto', 'completar', 'puntos', 'recortar']

// Palabras que no sirven para una sopa de letras.
const VACIAS = new Set(
  'PARA COMO ESTA ESTE ESTOS ESTAS ENTRE SOBRE CADA CON DESDE HASTA DONDE CUANDO QUE LAS LOS DEL UNA UNO UNOS UNAS SUS MAS NUESTRO NUESTRA NUESTROS TODO TODOS TODAS PORQUE SEGUN TAMBIEN APRENDEMOS TRABAJAMOS VIDA DIARIA USAMOS SIRVE ACORDE'.split(
    ' ',
  ),
)

/**
 * Fuera de Educación Física no hay glosario del deporte: la sopa de letras se
 * arma con las palabras del tema. null si no hay al menos tres.
 */
function glosarioDelTema(tarea, color) {
  const texto = `${tarea.tema} ${tarea.aprender}`
  const vistas = new Set()
  const palabras = []
  for (const cruda of texto.split(/[^A-Za-zÁÉÍÓÚÜÑáéíóúüñ]+/)) {
    const w = sinTildes(cruda)
    if (w.length < 4 || w.length > 10 || VACIAS.has(w) || vistas.has(w)) continue
    vistas.add(w)
    palabras.push({ palabra: w, pista: '', muestra: cruda })
    if (palabras.length === 6) break
  }
  return palabras.length >= 3 ? { color, dibujo: 'feria', palabras } : null
}

/** La escena para colorear de un área que no es Educación Física. */
const escenaDelArea = (area) => (/matem/i.test(String(area ?? '')) ? 'matematica' : 'juegos')

/** Una estrella de cinco puntas, para pintar en «Mi camino». */
function estrella(doc, cx, cy, r, { relleno = false } = {}) {
  const puntos = Array.from({ length: 10 }, (_, i) => {
    const a = -Math.PI / 2 + (i * Math.PI) / 5
    const rr = i % 2 ? r * 0.45 : r
    return [cx + rr * Math.cos(a), cy + rr * Math.sin(a)]
  })
  const rel = puntos.slice(1).map((p, i) => [p[0] - puntos[i][0], p[1] - puntos[i][1]])
  doc.lines(rel, puntos[0][0], puntos[0][1], [1, 1], relleno ? 'FD' : 'S', true)
}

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
  const bloques = tareasDeLaAusencia(clases, ausencia)
  const salud = ausencia?.motivo === 'salud'
  const reducida = Boolean(ausencia?.reducida) || salud
  const nombre = txt(estudiante?.name)
  const opciones = { reducida, salud, area: config.area, nivel: curso?.level, grado: curso?.grade }
  const esFisica = /educaci[oó]n f[ií]sica|deport/i.test(String(config.area ?? ''))
  let y = M

  const escribir = (
    texto,
    {
      negrita = false,
      cursiva = false,
      tam = 9.5,
      sangria = 0,
      color = COLOR.texto,
      x0 = M,
      w = util,
    } = {},
  ) => {
    doc.setFont('helvetica', negrita ? 'bold' : cursiva ? 'italic' : 'normal')
    doc.setFontSize(tam)
    doc.setTextColor(...color)
    const lineas = doc.splitTextToSize(texto, w - sangria)
    doc.text(lineas, x0 + sangria, y)
    y += lineas.length * tam * 0.42 + 1.4
  }
  // Una actividad con su casilla dibujada para tachar al terminarla.
  const tarea = (texto) => {
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(10)
    const lineas = doc.splitTextToSize(texto, util - 12)
    doc.setDrawColor(...COLOR.linea)
    doc.setLineWidth(0.3)
    doc.rect(M + 4, y - 3, 3.4, 3.4)
    doc.setTextColor(...COLOR.texto)
    doc.text(lineas, M + 10, y)
    y += lineas.length * 4.2 + 1.8
  }
  const seccion = (titulo, items, icono) => {
    if (!items.length) return
    doc.setFillColor(...COLOR.seccion)
    doc.rect(M, y - 3.6, util, 5.2, 'F')
    icono?.(M + 1.5, y + 0.2)
    escribir(titulo, { negrita: true, tam: 9, sangria: 8 })
    y += 0.4
    for (const t of items) tarea(t)
    y += 0.6
  }
  // El rótulo de una actividad con dibujo: número en círculo y nombre.
  const rotulo = (n, texto, ayuda = '') => {
    doc.setFillColor(...COLOR.semana)
    doc.circle(M + 3, y - 1.2, 3, 'F')
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(9)
    doc.setTextColor(255, 255, 255)
    doc.text(String(n), M + 3, y + 0.1, { align: 'center' })
    doc.setFontSize(11)
    doc.setTextColor(...COLOR.semana)
    doc.text(texto, M + 8, y)
    if (ayuda) {
      doc.setFont('helvetica', 'normal')
      doc.setFontSize(9)
      doc.setTextColor(...COLOR.suave)
      doc.text(doc.splitTextToSize(ayuda, util - 70)[0], ancho - M, y, { align: 'right' })
    }
    y += 3
  }

  // Lo de cada tarea, antes de dibujar: la primera hoja ya dice cuántas hay.
  const tareas = bloques.map((b, i) => ({
    ...tareaDeLaSemana(b.principal, { ...opciones, indice: i }),
    bloque: b,
  }))
  const conCuadernillo = tareas
    .filter((t) => t.conCuadernillo && paginaSirveEnCasa(t.bloque.principal.guia))
    .map((t) => t.bloque.principal)
  const cuantas = `${tareas.length} ${tareas.length === 1 ? 'tarea' : 'tareas'}`

  // ── Hoja 1: datos, familia, estudiante y «Mi camino» ──
  const yDatos = tituloFormal(doc, 'TAREAS PARA HACER EN CASA', {
    y,
    x1: M,
    x2: ancho - M,
    tam: 13.5,
    subtitulo: `${txt(config.area)} · del ${ddmm(ausencia?.desde)} al ${ddmm(ausencia?.hasta)} · ${cuantas}`,
  })
  autoTable(doc, {
    startY: yDatos,
    margin: { left: M, right: M },
    theme: 'grid',
    styles: {
      fontSize: 9,
      cellPadding: 1.5,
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
  y = doc.lastAutoTable.finalY + 8

  // Para la familia: cuatro líneas cortas, en un recuadro.
  const guiaFamilia = [
    tareas.length > 1
      ? `Son ${cuantas}, una cada dos clases. ${reducida ? 'Poco y seguido: 15 minutos al día está bien.' : 'Cada una toma unos 30 minutos.'}`
      : reducida
        ? 'Poco y seguido: 15 minutos al día está bien.'
        : 'La tarea toma unos 30 minutos.',
    'Acompañen sin hacerla por él o ella. Sin impresora, vale copiarla en el cuaderno.',
    `Al terminar cada tarea, manden su foto por WhatsApp hasta la fecha que dice.${
      esFisica && !salud ? ' Para moverse: lugar despejado y agua; si algo duele, que pare.' : ''
    }`,
    'Si algo no se puede hacer en casa, escríbanme y lo adaptamos.',
  ]
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(10)
  const lineasFamilia = guiaFamilia.map((g) => doc.splitTextToSize(g, util - 14))
  const apoyo = txt(apoyos) ? doc.splitTextToSize(`Lo que le ayuda: ${txt(apoyos)}`, util - 14) : []
  const altoFamilia =
    12 + lineasFamilia.reduce((a, l) => a + l.length * 4.3 + 1.6, 0) + apoyo.length * 4.3
  cajaFormal(doc, M, y - 5, util, altoFamilia)
  y += 1
  escribir('Para la familia', { negrita: true, tam: 11, sangria: 4 })
  y += 0.6
  for (const l of lineasFamilia) {
    doc.setFillColor(...COLOR.semana)
    doc.circle(M + 6, y - 1.2, 0.8, 'F')
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(10)
    doc.setTextColor(...COLOR.texto)
    doc.text(l, M + 9, y)
    y += l.length * 4.3 + 1.6
  }
  if (apoyo.length) {
    doc.setFont('helvetica', 'italic')
    doc.text(apoyo, M + 9, y)
    y += apoyo.length * 4.3
  }
  y = Math.max(y, doc.lastAutoTable.finalY + 8 - 5 + altoFamilia) + 8

  // Para ti: una sola frase.
  escribir(`Para ti, ${nombre}`, { negrita: true, tam: 12 })
  escribir(
    tareas.length
      ? `¡Te extrañamos! Haz una tarea cada dos clases. Hay dibujos para colorear y juegos. Cuando mandes la foto, pinta la estrella de esa tarea.`
      : 'No hay clases en esas fechas según el calendario del cuaderno.',
    { tam: 10.5 },
  )
  y += 4

  // Mi camino: una estrella por tarea, con su número, su nombre y su fecha.
  if (tareas.length) {
    seccionFormal(doc, 'Mi camino de tareas', { x: M, y, ancho: util, tam: 11 })
    y += 10
    const paso = util / tareas.length
    const yEstrella = y + 5
    doc.setDrawColor(...COLOR.linea)
    doc.setLineWidth(0.4)
    doc.setLineDashPattern([1.5, 1.5], 0)
    doc.line(M + paso / 2, yEstrella, M + util - paso / 2, yEstrella)
    doc.setLineDashPattern([], 0)
    tareas.forEach((t, i) => {
      const cx = M + paso * (i + 0.5)
      doc.setDrawColor(...COLOR.semana)
      doc.setFillColor(255, 255, 255)
      doc.setLineWidth(0.6)
      estrella(doc, cx, yEstrella, 7.5, { relleno: true })
      doc.setFont('helvetica', 'bold')
      doc.setFontSize(10)
      doc.setTextColor(...COLOR.semana)
      doc.text(String(i + 1), cx, yEstrella + 1.6, { align: 'center' })
      doc.setFontSize(8.5)
      doc.setTextColor(...COLOR.texto)
      const titulo = doc.splitTextToSize(recortar(t.bloque.titulo, 60), paso - 3).slice(0, 3)
      doc.text(titulo, cx, yEstrella + 13, { align: 'center' })
      doc.setFont('helvetica', 'normal')
      doc.setFontSize(8)
      doc.setTextColor(...COLOR.suave)
      doc.text(
        `foto hasta el ${ddmm(t.bloque.entrega)}`,
        cx,
        yEstrella + 13 + titulo.length * 3.6 + 0.6,
        {
          align: 'center',
        },
      )
    })
    y = yEstrella + 30
    if (conCuadernillo.length) {
      escribir(
        `Al final están ${conCuadernillo.length === 1 ? 'la página' : `las ${conCuadernillo.length} páginas`} del cuadernillo que piden las tareas.`,
        { cursiva: true, tam: 9, color: COLOR.suave },
      )
    }
    escribir('Cuando vuelvas, trae tu cuaderno con todo lo que hiciste.', {
      cursiva: true,
      tam: 9,
      color: COLOR.suave,
    })
  }

  // ── Una hoja por tarea ──
  tareas.forEach((t, i) => {
    const b = t.bloque
    doc.addPage('letter', 'portrait')
    y = M + 4
    seccionFormal(doc, recortar(`TAREA ${b.numero} · ${b.titulo}`, 70), {
      x: M,
      y,
      ancho: util,
      tam: 11.5,
    })
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(9.5)
    doc.text(`Foto hasta el ${ddmm(b.entrega)}`, ancho - M - 2, y, { align: 'right' })
    y += 6.5
    // Corto: la familia necesita saber de qué se trata, no el párrafo del PDC.
    escribir(`Lo que vas a aprender: ${recortar(t.aprender, 170)}`, {
      cursiva: true,
      tam: 9,
      color: COLOR.suave,
    })
    y += 1.5

    // Pocas consignas: la primera de APRENDO y de REFLEXIONO, toda la práctica.
    const practico = t.practico.slice(0, 4)
    seccion('APRENDO', t.aprendo.slice(0, 1), (x, yy) => iconoLibro(doc, x, yy))
    seccion('PRACTICO', practico, (x, yy) => iconoPractico(doc, x, yy, esFisica))
    seccion('REFLEXIONO', t.reflexiono.slice(0, 1), (x, yy) => iconoFoco(doc, x, yy))

    // Lo de abajo se reparte el espacio que queda: dibujo y pasatiempo.
    const pie = alto - 30
    const libre = pie - y - 8
    const guia = b.principal.guia
    const glosarioEf = esFisica && guia ? glosarioDe(guia) : null
    const color = glosarioEf?.color ?? [...COLOR.semana]
    const glosario = glosarioEf ?? glosarioDelTema(t, color)
    const diagrama = !esFisica ? dibujoDelTema(t.tema) : null
    const tipo = glosarioEf ? ROTACION_JUEGOS[i % ROTACION_JUEGOS.length] : 'sopa'
    // Lo que pide cada juego, para que no se meta en la foto y las caritas.
    const altoJuego = diagrama
      ? 70
      : glosario
        ? { sopa: 84, unir: 70, laberinto: 76, completar: 66, puntos: 78, recortar: 78 }[tipo]
        : 70
    const altoColor = altoJuego
      ? Math.max(55, Math.min(85, libre - altoJuego - 12))
      : Math.min(110, libre - 4)

    // 1. Colorear.
    y += 3
    rotulo(
      1,
      'Colorea el dibujo',
      glosarioEf ? 'Escribe tu número en la camiseta y pinta todo.' : 'Píntalo con muchos colores.',
    )
    doc.setDrawColor(...COLOR.linea)
    doc.setLineWidth(0.5)
    doc.setLineDashPattern([2.5, 1.8], 0)
    doc.roundedRect(M, y, util, altoColor, 3, 3, 'S')
    doc.setLineDashPattern([], 0)
    escena(
      doc,
      glosarioEf?.dibujo ?? escenaDelArea(config.area),
      M + 4,
      y + 3,
      util - 8,
      altoColor - 5,
    )
    y += altoColor + 9

    // 2. Un juego: el pasatiempo del deporte, el dibujo del tema o la sopa del tema.
    if (diagrama) {
      rotulo(2, 'Mira el dibujo')
      y += 3
      const anchoDibujo = 60
      dibujarDiagrama(doc, diagrama, M + 4, y, anchoDibujo, {
        nombresVisibles: diagrama !== 'mapaBolivia',
      })
      const puntos = puntosDiagrama(diagrama).map((p) => p.nombre)
      const sinNombres = diagrama === 'mapaBolivia'
      doc.setFont('helvetica', 'normal')
      doc.setFontSize(10)
      doc.setTextColor(...COLOR.texto)
      doc.text(
        doc.splitTextToSize(
          `${sinNombres ? 'Escribe en su lugar el nombre de' : 'Encierra en un círculo'}: ${puntos.join(', ')}.`,
          util - anchoDibujo - 14,
        ),
        M + anchoDibujo + 12,
        y + 6,
      )
    } else if (glosario) {
      const juego = PASATIEMPOS[tipo]
      rotulo(2, juego.nombre)
      y += 2
      escribir(juego.consigna, { tam: 9.5 })
      const espacio = pie - y - 2
      const clase = { numero: b.numero * 2 }
      const ctx = { glosario, clase, guia: guia ?? { id: normal(t.tema) }, color }
      if (tipo === 'unir') juego.dibujar(doc, ctx, M, y + 2, util, espacio, 4)
      else if (tipo === 'completar') juego.dibujar(doc, ctx, M, y + 2, util, espacio, 4)
      else juego.dibujar(doc, ctx, M, y + 1, util, espacio)
    } else {
      // Sin juego del tema: un recuadro para dibujarlo y pintarlo.
      rotulo(2, 'Dibuja y colorea')
      y += 2
      const tema = b.titulo.length > 45 ? 'lo que aprendiste' : `«${b.titulo}»`
      escribir(`Dibuja aquí ${tema} y píntalo con muchos colores.`, { tam: 9.5 })
      doc.setDrawColor(...COLOR.linea)
      doc.setLineWidth(0.5)
      doc.setLineDashPattern([2.5, 1.8], 0)
      doc.roundedRect(M, y + 1, util, pie - y - 9, 3, 3, 'S')
      doc.setLineDashPattern([], 0)
    }

    // Abajo de todo: la foto y las caritas.
    y = pie + 4
    doc.setDrawColor(...COLOR.linea)
    doc.setLineWidth(0.2)
    doc.line(M, y - 5, ancho - M, y - 5)
    escribir(`Foto para tu maestro(a): ${t.foto.join(', ')}.`, { negrita: true, tam: 9 })
    y += 2.5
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
  marcaDeAguaEnTodasLasHojas(doc, config.identidad)
  return doc
}
