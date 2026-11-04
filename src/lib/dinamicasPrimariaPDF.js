import { descargarPdf } from './descargarArchivo.js'
import { sufijoPDC } from './temasPdc.js'
import { dinamicasDePDC, FIGURAS } from './dinamicasPrimaria.js'
import { dibujarFigura, dibujarPuntos, dibujarFraccion } from './dinamicasPrimariaFiguras.js'
import {
  dibujarDiagrama,
  altoDiagrama,
  anchoDiagrama,
  puntosDiagrama,
} from './dinamicasDiagramas.js'

/**
 * HOJAS DE TRABAJO DE PRIMARIA, en PDF, a partir de los temas del PDC.
 *
 * POR QUÉ EN PDF Y NO EN WORD. Igual que la ficha de diagnóstico de Inicial:
 * esto se imprime y se resuelve a mano. Word no dibuja un pez, ni una fracción
 * pintada, ni deja el espacio exacto para trazar una flecha; jsPDF sí, y el
 * proyecto ya lo usa.
 *
 * QUÉ TRAE CADA TEMA. Las cinco dinámicas de siempre —unir con flechas,
 * encerrar, marcar el intruso, colorear según una clave y ordenar—, que es lo
 * que un niño de Primaria puede resolver solo. El contenido no es el título del
 * tema repetido: sale de `dinamicasPrimaria.js`, que genera operaciones,
 * fracciones, sílabas o pares según el asunto del tema y el año.
 *
 * Y AL FINAL, LA CLAVE. Una hoja para el maestro con todas las respuestas: con
 * treinta niños, lo que no se puede corregir de un vistazo no se corrige.
 */

const AZUL = [30, 58, 138]
const GRIS = [71, 85, 105]
const GRIS_SUAVE = [148, 163, 184]

// Un color por tipo de dinámica: la maestra reconoce la actividad antes de leer
// la consigna, y el niño también.
const COLOR_TIPO = {
  senalar: [13, 148, 136],
  opcion: [99, 102, 241],
  unir: [59, 130, 246],
  encerrar: [16, 150, 100],
  marcar: [239, 68, 68],
  colorear: [168, 85, 247],
  ordenar: [245, 158, 11],
}

const ROTULO_TIPO = {
  senalar: 'SEÑALA EN EL DIBUJO',
  opcion: 'ENCIERRA LA CORRECTA',
  unir: 'UNE CON UNA FLECHA',
  encerrar: 'ENCIERRA',
  marcar: 'MARCA CON UNA X',
  colorear: 'COLOREA',
  ordenar: 'ORDENA',
}

// Los cuatro colores de las claves de coloreado: los que hay en cualquier caja
// de lápices, y con nombre en castellano porque el niño lee la clave.
const COLORES = {
  rojo: [239, 68, 68],
  azul: [59, 130, 246],
  verde: [34, 160, 90],
  amarillo: [234, 179, 8],
}

const W = 210
const H = 297
const M = 12
const PIE = 272

const aclarar = ([r, g, b], f) => [
  Math.round(r + (255 - r) * f),
  Math.round(g + (255 - g) * f),
  Math.round(b + (255 - b) * f),
]

// Los dibujos necesitan alto; el texto solo, no. Medir cada dinámica por lo que
// lleva dentro es lo que permite meter tres en la primera hoja en vez de dos.
const conFiguras = (items) => items.some((i) => i?.figura)

const conFracciones = (items) => items.some((i) => i?.figura === 'fraccion')

const FILA = {
  unir: (d) => {
    const izq = d.pares.map((p) => p.izq)
    return conFracciones(izq) ? 20 : conFiguras(izq) ? 17 : 13
  },
  encerrar: (d) => (conFiguras(d.items) ? 23 : 18),
  marcar: (d) => (conFiguras(d.filas.flatMap((f) => f.items)) ? 21 : 17),
  colorear: (d) => (conFiguras(d.celdas ?? []) ? 21 : 17),
}

/** Alto que ocupará la dinámica, para saber si cabe en lo que queda de hoja. */
function altoDe(d) {
  const cab = 12
  if (d.tipo === 'unir') return cab + d.pares.length * FILA.unir(d)
  if (d.tipo === 'encerrar') return cab + Math.ceil(d.items.length / 5) * FILA.encerrar(d)
  if (d.tipo === 'marcar') return cab + d.filas.length * FILA.marcar(d)
  if (d.tipo === 'colorear') {
    if (d.modo === 'diagrama') {
      const ancho = anchoDiagrama(d.diagrama, W - M * 2)
      return cab + d.clave.length * 5 + altoDiagrama(d.diagrama, ancho) + 10
    }
    if (d.modo === 'fraccion') return cab + 36
    return cab + 6 + d.clave.length * 5 + Math.ceil(d.celdas.length / 3) * FILA.colorear(d)
  }
  if (d.tipo === 'ordenar') return cab + (esVertical(d) ? d.elementos.length * 11 + 4 : 30)
  // El diagrama manda: se dibuja a la mitad del ancho útil y su alto sale de su
  // propia proporción, que no es la misma en una cancha que en un pentagrama.
  if (d.tipo === 'senalar') {
    const ancho = anchoDiagrama(d.diagrama, W - M * 2, 0.5)
    return cab + Math.max(altoDiagrama(d.diagrama, ancho) + 6, 34)
  }
  if (d.tipo === 'opcion') return cab + d.preguntas.length * 12 + 2
  return 40
}

// Con textos largos, cinco cajas en fila salen ilegibles: se pasa a lista.
const esVertical = (d) => d.elementos.some((e) => String(e.texto ?? '').length > 14)

export async function construirDinamicas(pdc, areas, datos = {}) {
  const { jsPDF } = await import('jspdf')
  const doc = new jsPDF({ orientation: 'portrait', unit: 'mm', format: 'a4' })

  const todas = dinamicasDePDC(pdc, areas)
  const hojas = datos.area ? todas.filter((a) => a.area === datos.area) : todas
  if (hojas.length === 0 || hojas.every((a) => a.temas.length === 0)) {
    throw new Error('Este PDC todavía no tiene temas de los que sacar las dinámicas.')
  }

  const contexto = { ...datos, grado: pdc?.grado }
  // La numeración corre a lo largo de todo el cuadernillo y la clave la usa para
  // referirse a cada actividad; por eso vive aquí y no en una global del módulo.
  const estado = { numero: 0, usada: false }

  for (const area of hojas) {
    for (const { tema, dinamicas } of area.temas) {
      let y = nuevaHoja(doc, { tema, area: area.area, ...contexto }, estado, true)

      for (const d of dinamicas) {
        if (y + altoDe(d) > PIE) {
          y = nuevaHoja(doc, { tema, area: area.area, ...contexto }, estado, false)
        }
        y = dibujarDinamica(doc, d, y, estado)
      }
      // El hueco que sobra al final del tema es media hoja de papel pagada por
      // la maestra: se cierra con lo que ninguna dinámica cubre, el dibujo
      // propio y para qué le sirve lo aprendido.
      if (PIE - y > 46) cierreDeTema(doc, y)
    }
  }

  hojaDeClaves(doc, hojas, contexto)
  return doc
}

/** Marco, cabecera y datos del niño. Devuelve la `y` donde empieza el contenido. */
function nuevaHoja(doc, datos, estado, completa) {
  // jsPDF ya abre el documento con una página: la primera hoja se dibuja sobre
  // ella y sólo a partir de la segunda se añade.
  if (estado.usada) doc.addPage()
  estado.usada = true

  doc.setDrawColor(250, 204, 21)
  doc.setLineWidth(1.2)
  doc.roundedRect(M - 5, M - 5, W - (M - 5) * 2, H - (M - 5) * 2, 4, 4)

  doc.setFont('helvetica', 'bold')
  doc.setTextColor(...AZUL)

  if (!completa) {
    // Hoja de continuación: el tema arriba y a seguir, que el espacio es para
    // las actividades y no para repetir la cabecera.
    doc.setFontSize(10)
    doc.text(recortar(doc, datos.tema, 120), M, M + 3)
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(8)
    doc.setTextColor(...GRIS_SUAVE)
    doc.text('(continuación)', W - M, M + 3, { align: 'right' })
    pie(doc, datos)
    return M + 9
  }

  doc.setFontSize(19)
  doc.text('HOJA DE TRABAJO', W / 2, M + 4, { align: 'center' })

  const cinta = `${datos.area || 'Área'}  ·  ${datos.grado || ''} de Primaria`.replace(
    /\s+·\s+$/,
    '',
  )
  doc.setFontSize(9.5)
  const ancho = doc.getTextWidth(cinta) + 16
  doc.setFillColor(219, 234, 254)
  doc.roundedRect((W - ancho) / 2, M + 7, ancho, 7.5, 3.75, 3.75, 'F')
  doc.text(cinta, W / 2, M + 12, { align: 'center' })

  // El tema, que es de dónde salieron las actividades de esta hoja.
  doc.setFontSize(12)
  doc.setTextColor(...AZUL)
  const tema = doc.splitTextToSize(String(datos.tema ?? ''), W - M * 2 - 10)
  doc.text(tema.slice(0, 2), W / 2, M + 20, { align: 'center' })

  let y = M + 20 + Math.min(tema.length, 2) * 5 + 3
  doc.setFontSize(9.5)
  const linea = (etiqueta, x, hasta) => {
    doc.setFont('helvetica', 'bold')
    doc.setTextColor(...AZUL)
    doc.text(etiqueta, x, y)
    doc.setDrawColor(...AZUL)
    doc.setLineWidth(0.3)
    doc.line(x + doc.getTextWidth(etiqueta) + 2, y + 1, hasta, y + 1)
  }
  linea('Nombre:', M, M + 108)
  linea('Fecha:', M + 118, W - M)

  pie(doc, datos)
  return y + 7
}

function pie(doc, datos) {
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(7)
  doc.setTextColor(...GRIS_SUAVE)
  const texto = [datos.unidad_educativa, datos.maestro].filter(Boolean).join('  ·  ')
  if (texto) doc.text(texto, W / 2, H - M + 1, { align: 'center' })
}

const recortar = (doc, texto, ancho) => doc.splitTextToSize(String(texto ?? ''), ancho)[0]

/** Cabecera de la actividad: número de color, rótulo y consigna. */
function cabecera(doc, d, y) {
  const color = COLOR_TIPO[d.tipo] ?? AZUL
  doc.setFillColor(...aclarar(color, 0.9))
  doc.setDrawColor(...aclarar(color, 0.5))
  doc.setLineWidth(0.5)
  doc.roundedRect(M, y - 5, W - M * 2, 11, 2.5, 2.5, 'FD')

  doc.setFillColor(...color)
  doc.circle(M + 6, y, 3.6, 'F')
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(9)
  doc.setTextColor(255, 255, 255)
  doc.text(String(d.numero ?? ''), M + 6, y + 1.3, { align: 'center' })

  doc.setFontSize(7)
  doc.setTextColor(...color)
  doc.text(ROTULO_TIPO[d.tipo] ?? '', M + 12, y - 1.2)

  doc.setFont('helvetica', 'normal')
  doc.setFontSize(8.6)
  doc.setTextColor(...GRIS)
  doc.text(recortar(doc, d.consigna, W - M * 2 - 18), M + 12, y + 3.2)
  return y + 10
}

function dibujarDinamica(doc, d, y, estado) {
  d.numero = ++estado.numero
  const yc = cabecera(doc, d, y + 5)
  const fin =
    d.tipo === 'senalar'
      ? pintarSenalar(doc, d, yc)
      : d.tipo === 'opcion'
        ? pintarOpcion(doc, d, yc)
        : d.tipo === 'unir'
          ? pintarUnir(doc, d, yc)
          : d.tipo === 'encerrar'
            ? pintarEncerrar(doc, d, yc)
            : d.tipo === 'marcar'
              ? pintarMarcar(doc, d, yc)
              : d.tipo === 'colorear'
                ? pintarColorear(doc, d, yc)
                : pintarOrdenar(doc, d, yc)
  return fin + 3
}

/**
 * El tamaño de letra más grande con el que el texto entra COMPLETO.
 *
 * Antes se fijaba la letra por el número de caracteres y se cortaba a dos
 * líneas: «el lanzamiento» salía partido a mitad de palabra («el lanzami /
 * ento») y «la potencia de las piernas» perdía la última palabra. En una hoja
 * que el niño tiene que leer solo, eso no es un detalle estético: es un
 * ejercicio sin enunciado. Ahora se prueba de 10 a 6 pt y se exige que quepa la
 * palabra más larga —no sólo la línea— antes de dar por bueno un tamaño.
 */
function ajustarTexto(doc, texto, ancho, maxLineas = 3) {
  const palabras = String(texto ?? '')
    .split(/\s+/)
    .filter(Boolean)
  for (let fs = 10; fs >= 6; fs -= 0.5) {
    doc.setFontSize(fs)
    const cabeLaMasLarga = palabras.every((p) => doc.getTextWidth(p) <= ancho)
    const lineas = doc.splitTextToSize(String(texto ?? ''), ancho)
    if (cabeLaMasLarga && lineas.length <= maxLineas) return lineas
  }
  doc.setFontSize(6)
  return doc.splitTextToSize(String(texto ?? ''), ancho)
}

/** Dibuja lo que lleve el ítem: figura, puntos, fracción o su texto. */
function elemento(doc, item, cx, cy, tam, color, ancho) {
  if (item.figura === 'puntos') {
    dibujarPuntos(doc, item.cantidad, cx, cy, tam, color ?? GRIS)
    return
  }
  if (item.figura === 'fraccion') {
    // La fracción se dibuja MÁS GRANDE que el resto de figuras: es el ejercicio
    // en sí, y partida en sextos a tamaño de icono no se distingue de un círculo.
    dibujarFraccion(doc, item, cx, cy, tam * 1.15)
    return
  }
  if (item.figura) {
    dibujarFigura(doc, item.figura, cx, cy, tam, { color })
    return
  }
  doc.setFont('helvetica', 'bold')
  doc.setTextColor(...(color ?? GRIS))
  const lineas = ajustarTexto(doc, item.texto, ancho ?? tam * 2.3)
  const alto = doc.getFontSize() * 0.352 * 1.15
  doc.text(lineas, cx, cy + 1 - ((lineas.length - 1) * alto) / 2, { align: 'center' })
}

/**
 * «Señala en el dibujo»: el diagrama a la izquierda con casillas vacías y, a la
 * derecha, la lista numerada. El niño escribe el número en su casilla.
 *
 * Las casillas van VACÍAS y la lista numerada, no al revés: si el número
 * estuviera ya en el dibujo no quedaría nada que resolver.
 */
function pintarSenalar(doc, d, y) {
  const color = COLOR_TIPO.senalar
  const anchoD = anchoDiagrama(d.diagrama, W - M * 2, 0.5)
  const x0 = M + 4
  const alto = dibujarDiagrama(doc, d.diagrama, x0, y + 2, anchoD, d.opcionesDiagrama ?? {})
  const puntos = puntosDiagrama(d.diagrama)

  // Casilla en cada punto de anclaje del diagrama.
  puntos.forEach((p) => {
    const cx = x0 + anchoD * p.x
    const cy = y + 2 + alto * p.y
    doc.setDrawColor(...color)
    doc.setLineWidth(0.6)
    doc.setFillColor(255, 255, 255)
    doc.roundedRect(cx - 3, cy - 3, 6, 6, 1.2, 1.2, 'FD')
  })

  // La lista, a la derecha.
  const xl = x0 + anchoD + 8
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(9)
  puntos.forEach((p, i) => {
    const cy = y + 8 + i * 8
    doc.setFont('helvetica', 'bold')
    doc.setTextColor(...color)
    doc.text(`${i + 1}.`, xl, cy)
    doc.setFont('helvetica', 'normal')
    doc.setTextColor(...GRIS)
    doc.text(recortar(doc, p.nombre, W - M - xl - 10), xl + 6, cy)
  })
  return y + Math.max(alto + 4, puntos.length * 8 + 4)
}

/** Opción múltiple: el tipo más usado en los diagnósticos oficiales (7 de 38). */
function pintarOpcion(doc, d, y) {
  const color = COLOR_TIPO.opcion
  d.preguntas.forEach((p, i) => {
    const cy = y + i * 12 + 4
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(8.6)
    doc.setTextColor(...GRIS)
    doc.text(`${i + 1}) ${recortar(doc, p.texto, W - M * 2 - 14)}`, M + 4, cy)

    const ancho = (W - M * 2 - 12) / p.opciones.length
    p.opciones.forEach((o, j) => {
      const x = M + 8 + j * ancho
      doc.setFont('helvetica', 'bold')
      doc.setFontSize(8)
      doc.setTextColor(...color)
      doc.text(`${'abc'[j]})`, x, cy + 5.5)
      doc.setFont('helvetica', 'normal')
      doc.setTextColor(...GRIS)
      doc.text(recortar(doc, o, ancho - 12), x + 6, cy + 5.5)
    })
  })
  return y + d.preguntas.length * 12
}

function pintarUnir(doc, d, y) {
  const alto = FILA.unir(d)
  const caja = alto - 3
  const anchoCaja = 62
  const xIzq = M + 8
  const xDer = W - M - 8 - anchoCaja
  const color = COLOR_TIPO.unir

  d.pares.forEach((p, i) => {
    const cy = y + i * alto + alto / 2

    doc.setDrawColor(...aclarar(color, 0.55))
    doc.setLineWidth(0.5)
    doc.setFillColor(255, 255, 255)
    doc.roundedRect(xIzq, cy - caja / 2, anchoCaja, caja, 2, 2, 'FD')
    elemento(doc, p.izq, xIzq + anchoCaja / 2, cy, caja - 2, GRIS, anchoCaja - 6)

    // El punto de salida y el de llegada: entre ellos va la flecha del niño.
    doc.setFillColor(...color)
    doc.circle(xIzq + anchoCaja + 2.5, cy, 1.2, 'F')

    const j = d.ordenDerecha[i]
    const par = d.pares[j]
    doc.setFillColor(...color)
    doc.circle(xDer - 2.5, cy, 1.2, 'F')
    doc.setDrawColor(...aclarar(color, 0.55))
    doc.setFillColor(255, 255, 255)
    doc.roundedRect(xDer, cy - caja / 2, anchoCaja, caja, 2, 2, 'FD')
    elemento(doc, par.der, xDer + anchoCaja / 2, cy, caja - 2, GRIS, anchoCaja - 6)
  })

  return y + d.pares.length * alto
}

function pintarEncerrar(doc, d, y) {
  const cols = 5
  const anchoC = (W - M * 2 - 8) / cols
  const altoC = FILA.encerrar(d)
  d.items.forEach((it, i) => {
    const cx = M + 4 + (i % cols) * anchoC + anchoC / 2
    const cy = y + Math.floor(i / cols) * altoC + altoC / 2 - 1
    elemento(doc, it, cx, cy, altoC - 9, GRIS, anchoC - 4)
  })
  return y + Math.ceil(d.items.length / cols) * altoC
}

function pintarMarcar(doc, d, y) {
  const alto = FILA.marcar(d)
  const color = COLOR_TIPO.marcar
  d.filas.forEach((fila, f) => {
    const cy = y + f * alto + alto / 2 - 2
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(8)
    doc.setTextColor(...aclarar(color, 0.3))
    doc.text(`${f + 1})`, M + 2, cy + 1)

    const ancho = (W - M * 2 - 18) / fila.items.length
    fila.items.forEach((it, i) => {
      const x = M + 14 + i * ancho
      doc.setDrawColor(...aclarar(color, 0.7))
      doc.setLineWidth(0.4)
      doc.setFillColor(255, 255, 255)
      doc.roundedRect(x + 2, cy - (alto - 5) / 2, ancho - 4, alto - 5, 2, 2, 'FD')
      elemento(doc, it, x + ancho / 2, cy, alto - 8, GRIS, ancho - 8)
    })
  })
  return y + d.filas.length * alto
}

function pintarColorear(doc, d, y) {
  // Sobre un diagrama: la clave arriba y el dibujo grande debajo, hueco para
  // que se pueda pintar dentro.
  if (d.modo === 'diagrama') {
    let yc = y
    d.clave.forEach((c) => {
      const rgb = COLORES[c.color] ?? GRIS
      doc.setFillColor(...rgb)
      doc.setDrawColor(...rgb)
      doc.roundedRect(M + 4, yc - 2.6, 4, 4, 1, 1, 'FD')
      doc.setFont('helvetica', 'normal')
      doc.setFontSize(8)
      doc.setTextColor(...GRIS)
      doc.text(`${c.color.toUpperCase()}: ${c.regla}`, M + 11, yc + 0.7)
      yc += 5
    })
    const anchoD = anchoDiagrama(d.diagrama, W - M * 2)
    const alto = dibujarDiagrama(
      doc,
      d.diagrama,
      M + (W - M * 2 - anchoD) / 2,
      yc + 3,
      anchoD,
      d.opcionesDiagrama ?? {},
    )
    return yc + alto + 6
  }
  if (d.modo === 'fraccion') {
    const ancho = (W - M * 2) / d.figuras.length
    d.figuras.forEach((f, i) => {
      const cx = M + i * ancho + ancho / 2
      dibujarFraccion(doc, f, cx, y + 14, 26, { vacia: true })
      doc.setFont('helvetica', 'bold')
      doc.setFontSize(11)
      doc.setTextColor(...COLOR_TIPO.colorear)
      doc.text(f.etiqueta, cx, y + 32, { align: 'center' })
    })
    return y + 36
  }

  // La clave, arriba: sin ella la rejilla no se puede resolver.
  let yc = y
  d.clave.forEach((c) => {
    const rgb = COLORES[c.color] ?? GRIS
    doc.setFillColor(...rgb)
    doc.setDrawColor(...rgb)
    doc.roundedRect(M + 4, yc - 2.6, 4, 4, 1, 1, 'FD')
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(8)
    doc.setTextColor(...GRIS)
    doc.text(`${c.color.toUpperCase()}: ${c.regla}`, M + 11, yc + 0.7)
    yc += 5
  })
  yc += 3

  const cols = 3
  const anchoC = (W - M * 2 - 10) / cols
  const altoC = FILA.colorear(d)
  d.celdas.forEach((c, i) => {
    const x = M + 5 + (i % cols) * anchoC
    const yy = yc + Math.floor(i / cols) * altoC
    doc.setDrawColor(...aclarar(COLOR_TIPO.colorear, 0.5))
    doc.setLineWidth(0.6)
    doc.setFillColor(255, 255, 255)
    doc.roundedRect(x + 2, yy, anchoC - 4, altoC - 3, 2, 2, 'FD')
    elemento(doc, c, x + anchoC / 2, yy + (altoC - 3) / 2, altoC - 7, GRIS, anchoC - 8)
  })
  return yc + Math.ceil(d.celdas.length / cols) * altoC
}

function pintarOrdenar(doc, d, y) {
  const color = COLOR_TIPO.ordenar
  const casilla = (x, cy) => {
    doc.setDrawColor(...color)
    doc.setLineWidth(0.6)
    doc.setFillColor(255, 255, 255)
    doc.roundedRect(x, cy - 3.5, 7, 7, 1.5, 1.5, 'FD')
  }

  if (esVertical(d)) {
    d.elementos.forEach((e, i) => {
      const cy = y + i * 11 + 5
      casilla(M + 6, cy)
      doc.setFont('helvetica', 'normal')
      doc.setFontSize(9.5)
      doc.setTextColor(...GRIS)
      doc.text(recortar(doc, e.texto, W - M * 2 - 30), M + 18, cy + 1.5)
      doc.setDrawColor(226, 232, 240)
      doc.setLineWidth(0.25)
      doc.line(M + 18, cy + 4.5, W - M - 6, cy + 4.5)
    })
    if (d.pista) {
      doc.setFontSize(7.5)
      doc.setTextColor(...GRIS_SUAVE)
      doc.text(d.pista, M + 18, y + d.elementos.length * 11 + 4)
    }
    return y + d.elementos.length * 11 + (d.pista ? 6 : 2)
  }

  const ancho = (W - M * 2) / d.elementos.length
  d.elementos.forEach((e, i) => {
    const cx = M + i * ancho + ancho / 2
    casilla(cx - 3.5, y + 4)
    doc.setDrawColor(...aclarar(color, 0.6))
    doc.setLineWidth(0.5)
    doc.setFillColor(255, 255, 255)
    doc.roundedRect(cx - ancho / 2 + 3, y + 10, ancho - 6, 14, 2, 2, 'FD')
    elemento(doc, e, cx, y + 17, 10, GRIS, ancho - 10)
  })
  if (d.pista) {
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(7.5)
    doc.setTextColor(...GRIS_SUAVE)
    doc.text(d.pista, M + 4, y + 29)
  }
  return y + 28
}

/** Cierre del tema: espacio para dibujar y una línea de para qué le sirve. */
function cierreDeTema(doc, y) {
  const alto = PIE - y - 2
  doc.setDrawColor(250, 204, 21)
  doc.setLineWidth(0.7)
  doc.setLineDashPattern([1.5, 1.5], 0)
  doc.roundedRect(M, y + 2, W - M * 2, alto, 3, 3)
  doc.setLineDashPattern([], 0)

  doc.setFont('helvetica', 'bold')
  doc.setFontSize(9)
  doc.setTextColor(...AZUL)
  doc.text('DIBUJA LO QUE MÁS TE GUSTÓ DE ESTE TEMA', M + 6, y + 9)

  doc.setFont('helvetica', 'normal')
  doc.setFontSize(8.5)
  doc.setTextColor(...GRIS)
  doc.text('Lo que aprendí me sirve para:', M + 6, y + alto - 8)
  doc.setDrawColor(203, 213, 225)
  doc.setLineWidth(0.3)
  doc.line(M + 56, y + alto - 8, W - M - 6, y + alto - 8)
  doc.line(M + 6, y + alto - 2.5, W - M - 6, y + alto - 2.5)
}

/**
 * La clave, sólo para el maestro. Va al final y lo dice en grande: es la hoja
 * que no se fotocopia con las demás.
 */
function hojaDeClaves(doc, hojas, datos) {
  doc.addPage()
  doc.setDrawColor(250, 204, 21)
  doc.setLineWidth(1.2)
  doc.roundedRect(M - 5, M - 5, W - (M - 5) * 2, H - (M - 5) * 2, 4, 4)

  doc.setFont('helvetica', 'bold')
  doc.setFontSize(16)
  doc.setTextColor(...AZUL)
  doc.text('CLAVE DE RESPUESTAS', W / 2, M + 4, { align: 'center' })
  doc.setFontSize(8.5)
  doc.setFont('helvetica', 'normal')
  doc.setTextColor(180, 83, 9)
  doc.setFillColor(254, 249, 195)
  doc.roundedRect(M + 20, M + 7, W - (M + 20) * 2, 7, 3.5, 3.5, 'F')
  doc.text('Esta hoja es para el maestro: no se entrega al estudiante.', W / 2, M + 11.7, {
    align: 'center',
  })

  let y = M + 22
  let n = 0
  for (const area of hojas) {
    for (const { tema, dinamicas } of area.temas) {
      if (y > PIE - 12) {
        doc.addPage()
        doc.setDrawColor(250, 204, 21)
        doc.setLineWidth(1.2)
        doc.roundedRect(M - 5, M - 5, W - (M - 5) * 2, H - (M - 5) * 2, 4, 4)
        y = M + 6
      }
      doc.setFont('helvetica', 'bold')
      doc.setFontSize(9)
      doc.setTextColor(...AZUL)
      doc.text(recortar(doc, `${area.area} · ${tema}`, W - M * 2 - 4), M + 2, y)
      y += 4.5

      for (const d of dinamicas) {
        n += 1
        doc.setFont('helvetica', 'bold')
        doc.setFontSize(7.5)
        doc.setTextColor(...(COLOR_TIPO[d.tipo] ?? GRIS))
        doc.text(`${d.numero ?? n}. ${ROTULO_TIPO[d.tipo]}`, M + 4, y)
        doc.setFont('helvetica', 'normal')
        doc.setTextColor(...GRIS)
        const lineas = doc.splitTextToSize(d.respuesta || '—', W - M * 2 - 46)
        doc.text(lineas.slice(0, 3), M + 42, y)
        y += Math.max(4, Math.min(lineas.length, 3) * 3.4) + 1.5

        if (y > PIE) {
          doc.addPage()
          doc.setDrawColor(250, 204, 21)
          doc.setLineWidth(1.2)
          doc.roundedRect(M - 5, M - 5, W - (M - 5) * 2, H - (M - 5) * 2, 4, 4)
          y = M + 6
        }
      }
      y += 3
    }
  }
  pie(doc, datos)
}

/** Nombre del archivo, sin acentos ni espacios. */
export function nombreDinamicas({ area, grado, pdc } = {}) {
  const limpio = (t) =>
    String(t ?? '')
      .normalize('NFD')
      .replace(/[̀-ͯ]/g, '')
      .replace(/[^A-Za-z0-9]+/g, '-')
      .replace(/^-|-$/g, '')
  const partes = ['Dinamicas-Primaria', limpio(area), limpio(grado)].filter(Boolean)
  // El trimestre, el N° y los temas: las hojas de cada PDC ya no se llaman igual.
  const t = pdc?.trimestre ? `-T${pdc.trimestre}` : ''
  return `${partes.join('-')}${t}${sufijoPDC(pdc).replace(/_/g, '-')}.pdf`
}

/** Genera las hojas y las descarga. */
export async function descargarDinamicas(pdc, areas, datos = {}) {
  const doc = await construirDinamicas(pdc, areas, datos)
  descargarPdf(doc, nombreDinamicas({ area: datos.area, grado: pdc?.grado, pdc }))
}

// Se reexporta para que el modal pinte la vista previa sin importar dos módulos.
export { dinamicasDePDC, FIGURAS }
