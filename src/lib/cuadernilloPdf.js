import { COMPRIMIR } from './pdfComprimido.js'
import { codigoDeEstudiante, textoQR } from './asistenciaCuaderno.js'
import { anchoDiagrama, dibujarDiagrama } from './dinamicasDiagramas.js'
import { hojaRegistro, paginaClase, tieneClaseIlustrada } from './cuadernillo/paginaClase.js'
import { enCanchaDe, momentoDelTramo, preguntasDeCierre } from './guiasClase/enCancha.js'
import { glosarioDe } from './cartillas/glosario.js'
import { armarSopa } from './cartillas/pasatiempos.js'
import {
  complementoEnPagina,
  paginaJuegos,
  respuestasComplemento,
  respuestasDeJuegos,
} from './cartillas/paginaJuegos.js'

export { armarSopa }

/**
 * El cuadernillo de actividades del estudiante y la guía del maestro de un mes.
 *
 * POR QUÉ. La idea es del usuario (24-09-2026): que la parte «de aula» de cada
 * clase no dependa de lo que el estudiante copie en su cuaderno, sino que
 * venga impresa, igual para todos, y se revise una vez al mes. Todos hacen la
 * misma actividad en el mismo formato, así que revisar 40 es rápido y la nota
 * es pareja; y el padre ve qué trabajó su hijo.
 *
 * EL QR SÓLO VA EN LA PORTADA. Es la única página distinta por estudiante: el
 * interior es igual para todos y se FOTOCOPIA, que es lo barato. Con un QR en
 * cada página habría que imprimir 40 × 6 hojas distintas. El maestro escanea la
 * portada y la app abre a ese estudiante con sus páginas.
 *
 * Las clases de Ed. Física con su clase ilustrada (cuadernillo/clases) salen
 * con la hoja nueva: concepto, el gesto en tres pasos para pintar, cancha,
 * casa y «Mi registro». Las demás, con la página de antes.
 *
 * Dibujos de línea, para colorear. Desde el 05-10-2026 cada deporte tiene su
 * color (franja del título, números, recuadros) y cada clase suma al reverso la
 * página «¡Juego y aprendo!» (cartillas/paginaJuegos.js). Los colores son tonos
 * medios: en una fotocopia en blanco y negro quedan en gris y todo se lee.
 * Las consignas van en frases cortas y numeradas, de tú (pedido del usuario).
 */

const M = 16 // margen
const NEGRO = [20, 24, 32]
const GRIS = [95, 105, 120]
const LINEA = [150, 158, 168]
// jsPDF ancla el texto en la base: esto lo baja para centrarlo en una casilla.
const BASE = 1.2

const txt = (v) => String(v ?? '').trim()
const ddmm = (iso) => {
  const [, m, d] = String(iso ?? '').split('-')
  return d && m ? `${d}/${m}` : '____'
}

// ── Piezas ──────────────────────────────────────────────────────────────────

function cabeceraPagina(doc, { izquierda, derecha }) {
  const ancho = doc.internal.pageSize.getWidth()
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(8)
  doc.setTextColor(...GRIS)
  doc.text(izquierda, M, M - 6)
  doc.text(derecha, ancho - M, M - 6, { align: 'right' })
  doc.setDrawColor(...LINEA)
  doc.setLineWidth(0.2)
  doc.line(M, M - 4, ancho - M, M - 4)
}

function titulo(doc, texto, y, tam = 16) {
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(tam)
  doc.setTextColor(...NEGRO)
  doc.text(texto, M, y)
  return y + tam * 0.45
}

/** Las consignas: numeradas, grandes, una por línea. Con color, el número va en un círculo. */
function consignas(doc, lista, y, color = null) {
  const ancho = doc.internal.pageSize.getWidth() - 2 * M
  doc.setFontSize(11)
  doc.setTextColor(...NEGRO)
  let yy = y
  lista.forEach((linea, i) => {
    doc.setFont('helvetica', 'bold')
    if (color) {
      doc.setFillColor(...color)
      doc.circle(M + 2.2, yy - 1.3, 2.6, 'F')
      doc.setFontSize(9)
      doc.setTextColor(255, 255, 255)
      doc.text(String(i + 1), M + 2.2, yy - 0.2, { align: 'center' })
      doc.setFontSize(11)
      doc.setTextColor(...NEGRO)
    } else doc.text(`${i + 1}.`, M, yy)
    doc.setFont('helvetica', 'normal')
    const partes = doc.splitTextToSize(linea, ancho - 7)
    doc.text(partes, M + 7, yy)
    yy += partes.length * 5.2
  })
  return yy + 2
}

function lineasParaEscribir(doc, x, y, ancho, n, sep = 9) {
  doc.setDrawColor(...LINEA)
  doc.setLineWidth(0.25)
  for (let i = 1; i <= n; i += 1) doc.line(x, y + i * sep, x + ancho, y + i * sep)
  return y + n * sep + 3
}

// ── Bloques de una página del cuadernillo ──────────────────────────────────

function bloqueCuadros(doc, bloque, y) {
  const anchoUtil = doc.internal.pageSize.getWidth() - 2 * M
  const n = bloque.cuadros.length
  const sep = 5
  const ancho = n === 1 ? Math.min(90, anchoUtil) : (anchoUtil - sep * (n - 1)) / n
  const alto = n === 1 ? 55 : 62
  bloque.cuadros.forEach((rotulo, i) => {
    const x = M + i * (ancho + sep)
    doc.setDrawColor(...NEGRO)
    doc.setLineWidth(0.4)
    doc.roundedRect(x, y, ancho, alto, 2, 2)
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(9.5)
    doc.setTextColor(...NEGRO)
    doc.text(doc.splitTextToSize(rotulo, ancho), x + ancho / 2, y + alto + 5, { align: 'center' })
  })
  return y + alto + 12
}

function bloqueLineas(doc, bloque, y) {
  const anchoUtil = doc.internal.pageSize.getWidth() - 2 * M
  if (!bloque.rotulos?.length)
    return lineasParaEscribir(doc, M, y - 3, anchoUtil, bloque.lineas ?? 2)
  let yy = y
  doc.setFontSize(10.5)
  for (const rotulo of bloque.rotulos) {
    doc.setFont('helvetica', 'bold')
    doc.setTextColor(...NEGRO)
    doc.text(rotulo, M, yy + 2)
    yy = lineasParaEscribir(doc, M, yy + 1, anchoUtil, 1, 8) + 3
  }
  return yy
}

function bloqueTabla(doc, bloque, y) {
  const anchoUtil = doc.internal.pageSize.getWidth() - 2 * M
  const cols = bloque.columnas.length
  const anchoCol = anchoUtil / cols
  const altoCab = 9
  const altoFila = 14
  doc.setDrawColor(...NEGRO)
  doc.setLineWidth(0.3)
  doc.setFontSize(10)
  bloque.columnas.forEach((c, j) => {
    doc.setFillColor(235, 238, 242)
    doc.rect(M + j * anchoCol, y, anchoCol, altoCab, 'FD')
    doc.setFont('helvetica', 'bold')
    doc.setTextColor(...NEGRO)
    doc.text(c, M + j * anchoCol + 2, y + altoCab / 2 + BASE)
  })
  bloque.filas.forEach((fila, i) => {
    const yf = y + altoCab + i * altoFila
    fila.forEach((celda, j) => {
      doc.rect(M + j * anchoCol, yf, anchoCol, altoFila)
      if (celda) {
        doc.setFont('helvetica', j === 0 ? 'bold' : 'normal')
        doc.text(doc.splitTextToSize(celda, anchoCol - 4), M + j * anchoCol + 2, yf + 5.5)
      }
    })
  })
  return y + altoCab + bloque.filas.length * altoFila + 6
}

function bloqueVF(doc, bloque, y) {
  const ancho = doc.internal.pageSize.getWidth()
  let yy = y
  doc.setFontSize(10.5)
  bloque.frases.forEach((frase, i) => {
    doc.setFont('helvetica', 'normal')
    doc.setTextColor(...NEGRO)
    const partes = doc.splitTextToSize(
      `${String.fromCharCode(97 + i)}) ${frase}`,
      ancho - 2 * M - 30,
    )
    doc.text(partes, M, yy + 4)
    for (const [k, letra] of ['V', 'F'].entries()) {
      const x = ancho - M - 24 + k * 13
      doc.setDrawColor(...NEGRO)
      doc.setLineWidth(0.35)
      doc.rect(x, yy, 7, 7)
      doc.setFont('helvetica', 'bold')
      doc.setFontSize(8)
      doc.setTextColor(...GRIS)
      doc.text(letra, x + 8.5, yy + 5)
      doc.setFontSize(10.5)
    }
    yy += Math.max(10, partes.length * 5 + 4)
  })
  return yy + 2
}

/** Media cancha vista desde arriba, con las 6 zonas vacías para completar. */
function bloqueCancha(doc, bloque, y) {
  const ancho = doc.internal.pageSize.getWidth()
  const w = 110
  const h = 80
  const x = (ancho - w) / 2
  // La cuerda arriba: es lo que el niño ve de frente en la cancha.
  doc.setDrawColor(...NEGRO)
  doc.setLineWidth(1.2)
  doc.line(x - 6, y + 6, x + w + 6, y + 6)
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(8)
  doc.setTextColor(...GRIS)
  doc.text('RED o CUERDA', ancho / 2, y + 3.5, { align: 'center' })
  const y0 = y + 8
  doc.setLineWidth(0.5)
  doc.rect(x, y0, w, h)
  // La línea de ataque separa la fila de adelante de la de atrás.
  doc.setLineDashPattern([2, 1.5], 0)
  doc.line(x, y0 + h / 3, x + w, y0 + h / 3)
  doc.line(x + w / 3, y0, x + w / 3, y0 + h)
  doc.line(x + (2 * w) / 3, y0, x + (2 * w) / 3, y0 + h)
  doc.setLineDashPattern([], 0)
  // Una casilla por zona para escribir el número o el nombre.
  for (let f = 0; f < 2; f += 1) {
    for (let c = 0; c < 3; c += 1) {
      const cx = x + (c + 0.5) * (w / 3)
      const cy = f === 0 ? y0 + h / 6 : y0 + h / 3 + h / 3
      doc.setLineWidth(0.3)
      doc.circle(cx, cy, 5)
    }
  }
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(8)
  doc.text('adelante', x - 2, y0 + h / 6, { align: 'right' })
  doc.text('atrás', x - 2, y0 + (2 * h) / 3, { align: 'right' })
  doc.text('línea de fondo · aquí se saca', ancho / 2, y0 + h + 5, { align: 'center' })
  return y0 + h + 12
}

function bloqueSopa(doc, bloque, y) {
  const lado = 12
  const celda = 8
  const { grilla, colocadas } = armarSopa(bloque.palabras, lado)
  doc.setDrawColor(...NEGRO)
  doc.setLineWidth(0.4)
  doc.rect(M, y, lado * celda, lado * celda)
  doc.setFont('courier', 'bold')
  doc.setFontSize(13)
  doc.setTextColor(...NEGRO)
  grilla.forEach((fila, i) =>
    fila.forEach((letra, j) =>
      doc.text(letra, M + j * celda + celda / 2, y + i * celda + celda / 2 + 1.8, {
        align: 'center',
      }),
    ),
  )
  const xl = M + lado * celda + 10
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(10)
  doc.text('Palabras:', xl, y + 5)
  doc.setFont('helvetica', 'normal')
  colocadas.forEach((p, k) => {
    doc.rect(xl, y + 10 + k * 8, 4, 4)
    doc.text(p, xl + 7, y + 13.3 + k * 8)
  })
  return y + lado * celda + 8
}

/**
 * Tablero de ajedrez con coordenadas. Las piezas van como LETRA en un círculo
 * (R rey, D dama, T torre, A alfil, C caballo, P peón): Helvetica no trae los
 * símbolos de ajedrez y la letra se lee igual en una fotocopia. Blancas en
 * círculo vacío, negras en círculo relleno.
 *
 * piezas: [['e1', 'R', 'b'], ['e8', 'R', 'n']] · marcas: ['e4'] (una X suave)
 */
function bloqueTablero(doc, bloque, y) {
  const ancho = doc.internal.pageSize.getWidth()
  const c = 8.5
  const lado = 8 * c
  const x = (ancho - lado) / 2
  const casilla = (coord) => {
    const col = coord.charCodeAt(0) - 97
    const fila = Number(coord[1]) - 1
    return { cx: x + col * c + c / 2, cy: y + (7 - fila) * c + c / 2 }
  }
  for (let f = 0; f < 8; f += 1) {
    for (let k = 0; k < 8; k += 1) {
      // a1 es oscura: (col + fila) par desde abajo.
      const oscura = (k + (7 - f)) % 2 === 0
      if (oscura) {
        doc.setFillColor(205, 210, 216)
        doc.rect(x + k * c, y + f * c, c, c, 'F')
      }
    }
  }
  doc.setDrawColor(...NEGRO)
  doc.setLineWidth(0.5)
  doc.rect(x, y, lado, lado)
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(8)
  doc.setTextColor(...GRIS)
  for (let k = 0; k < 8; k += 1) {
    doc.text(String.fromCharCode(97 + k), x + k * c + c / 2, y + lado + 4, { align: 'center' })
    doc.text(String(8 - k), x - 3, y + k * c + c / 2 + BASE, { align: 'center' })
  }
  for (const coord of bloque.marcas ?? []) {
    const { cx, cy } = casilla(coord)
    doc.setDrawColor(...GRIS)
    doc.setLineWidth(0.4)
    doc.line(cx - 2, cy - 2, cx + 2, cy + 2)
    doc.line(cx - 2, cy + 2, cx + 2, cy - 2)
  }
  for (const [coord, letra, color] of bloque.piezas ?? []) {
    const { cx, cy } = casilla(coord)
    doc.setDrawColor(...NEGRO)
    doc.setLineWidth(0.4)
    if (color === 'n') {
      doc.setFillColor(...NEGRO)
      doc.circle(cx, cy, 3.3, 'FD')
      doc.setTextColor(255, 255, 255)
    } else {
      doc.setFillColor(255, 255, 255)
      doc.circle(cx, cy, 3.3, 'FD')
      doc.setTextColor(...NEGRO)
    }
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(8.5)
    doc.text(letra, cx, cy + 1.1, { align: 'center' })
  }
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(7.5)
  doc.setTextColor(...GRIS)
  doc.text('R rey · D dama · T torre · A alfil · C caballo · P peón', ancho / 2, y + lado + 9, {
    align: 'center',
  })
  return y + lado + 14
}

/** El arco visto de frente, en 6 zonas con su casilla: para apuntar el remate. */
function bloqueArco(doc, bloque, y) {
  const ancho = doc.internal.pageSize.getWidth()
  const w = 120
  const h = 50
  const x = (ancho - w) / 2
  doc.setDrawColor(...NEGRO)
  doc.setLineWidth(1.4)
  doc.line(x, y + h, x, y)
  doc.line(x, y, x + w, y)
  doc.line(x + w, y, x + w, y + h)
  doc.setLineWidth(0.3)
  doc.setLineDashPattern([2, 1.5], 0)
  doc.line(x + w / 3, y, x + w / 3, y + h)
  doc.line(x + (2 * w) / 3, y, x + (2 * w) / 3, y + h)
  doc.line(x, y + h / 2, x + w, y + h / 2)
  doc.setLineDashPattern([], 0)
  for (let f = 0; f < 2; f += 1) {
    for (let k = 0; k < 3; k += 1) doc.circle(x + (k + 0.5) * (w / 3), y + (f + 0.5) * (h / 2), 4.5)
  }
  doc.setLineWidth(0.6)
  doc.line(x - 12, y + h, x + w + 12, y + h)
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(8)
  doc.setTextColor(...GRIS)
  doc.text('el arco visto de frente', ancho / 2, y + h + 5, { align: 'center' })
  return y + h + 11
}

/** Una cancha entera vista desde arriba, con sus áreas: para dibujar jugadas. */
function bloqueCampo(doc, bloque, y0) {
  const y = y0 + 5
  const ancho = doc.internal.pageSize.getWidth()
  const w = 150
  const h = 80
  const x = (ancho - w) / 2
  doc.setDrawColor(...NEGRO)
  doc.setLineWidth(0.5)
  doc.rect(x, y, w, h)
  doc.line(x + w / 2, y, x + w / 2, y + h)
  doc.circle(x + w / 2, y + h / 2, 10)
  // Las áreas del arquero, en semicírculo como en fútbol de salón.
  doc.rect(x, y + h / 2 - 20, 18, 40)
  doc.rect(x + w - 18, y + h / 2 - 20, 18, 40)
  doc.setLineWidth(1.2)
  doc.line(x, y + h / 2 - 7, x, y + h / 2 + 7)
  doc.line(x + w, y + h / 2 - 7, x + w, y + h / 2 + 7)
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(8)
  doc.setTextColor(...GRIS)
  // La flecha va dibujada: Helvetica no tiene «→».
  doc.text('mi equipo ataca hacia este lado', x + w - 14, y - 2, { align: 'right' })
  doc.setLineWidth(0.4)
  doc.line(x + w - 12, y - 3, x + w - 2, y - 3)
  doc.line(x + w - 4.5, y - 4.5, x + w - 2, y - 3)
  doc.line(x + w - 4.5, y - 1.5, x + w - 2, y - 3)
  return y + h + 8
}

/** La mesa de tenis vista desde arriba: la red al medio y la línea central. */
function bloqueMesa(doc, bloque, y) {
  const ancho = doc.internal.pageSize.getWidth()
  const w = 130
  const h = 72
  const x = (ancho - w) / 2
  doc.setDrawColor(...NEGRO)
  doc.setLineWidth(0.6)
  doc.rect(x, y, w, h)
  doc.setLineWidth(0.25)
  doc.line(x, y + h / 2, x + w, y + h / 2)
  doc.setLineWidth(1.4)
  doc.line(x + w / 2, y - 4, x + w / 2, y + h + 4)
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(8)
  doc.setTextColor(...GRIS)
  doc.text('red', x + w / 2 + 2, y - 2)
  doc.text('mi lado', x + w / 4, y + h + 5, { align: 'center' })
  doc.text('lado del rival', x + (3 * w) / 4, y + h + 5, { align: 'center' })
  return y + h + 11
}

/** Un dibujo de las dinámicas de Primaria (la cancha de básquet…), centrado. */
function bloqueDiagrama(doc, bloque, y) {
  const util = doc.internal.pageSize.getWidth() - 2 * M
  const ancho = anchoDiagrama(bloque.nombre, util, 0.7)
  const alto = dibujarDiagrama(doc, bloque.nombre, M + (util - ancho) / 2, y, ancho)
  return y + alto + 8
}

const BLOQUES = {
  cuadros: bloqueCuadros,
  lineas: bloqueLineas,
  tabla: bloqueTabla,
  vf: bloqueVF,
  cancha: bloqueCancha,
  sopa: bloqueSopa,
  tablero: bloqueTablero,
  arco: bloqueArco,
  campo: bloqueCampo,
  mesa: bloqueMesa,
  diagrama: bloqueDiagrama,
}

/** El recuadro del maestro al pie: es la nota de Saber de esa página. */
function revisado(doc, color = NEGRO) {
  const ancho = doc.internal.pageSize.getWidth()
  const alto = doc.internal.pageSize.getHeight()
  const y = alto - M - 10
  doc.setDrawColor(...color)
  doc.setLineWidth(0.5)
  doc.roundedRect(ancho - M - 88, y, 88, 12, 1.5, 1.5)
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(8.5)
  doc.setTextColor(...NEGRO)
  doc.text('Revisado por mi maestro/a:', ancho - M - 85, y + 7.5)
  ;['1', '2', '3'].forEach((n, i) => {
    const x = ancho - M - 38 + i * 11
    doc.circle(x + 3, y + 6, 3.4)
    doc.text(n, x + 3, y + 7.2, { align: 'center' })
  })
}

// ── Páginas ─────────────────────────────────────────────────────────────────

/** La página del cuadernillo de una clase, en un PDF ya abierto (la usan también las tareas a distancia). */
export function paginaActividad(doc, { clase, guia, pie }) {
  cabeceraPagina(doc, {
    izquierda: pie,
    derecha: `Clase ${clase.numero} · Fecha: ${fechasDe(clase)}`,
  })
  const { color } = glosarioDe(guia)
  const util = doc.internal.pageSize.getWidth() - 2 * M
  doc.setFillColor(...color)
  doc.roundedRect(M, M - 1, util, 12, 3, 3, 'F')
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(15)
  doc.setTextColor(255, 255, 255)
  doc.text(
    doc.splitTextToSize(`Clase ${clase.numero} · ${guia.pagina.titulo}`, util - 10)[0],
    M + 5,
    M + 7,
  )
  let y = M + 17
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(9.5)
  doc.setTextColor(...color)
  doc.text(doc.splitTextToSize(`Hoy aprendemos: ${guia.titulo}`, util), M, y)
  y += 8
  for (const bloque of guia.pagina.bloques) {
    y = consignas(doc, bloque.instrucciones ?? [], y, color)
    y = BLOQUES[bloque.tipo](doc, bloque, y + 2)
  }
  // Lo que sobra de hoja, con un pasatiempo más: antes quedaba media página en blanco.
  const conComplemento = complementoEnPagina(
    doc,
    { guia, clase, color },
    y + 2,
    doc.internal.pageSize.getHeight() - M - 14,
  )
  revisado(doc, color)
  return conComplemento
}

/** La hoja de la clase: la ilustrada si la guía ya la tiene, si no la de antes. */
function paginaDeLaClase(doc, { clase, guia, curso, total, pie }) {
  if (tieneClaseIlustrada(guia)) return paginaClase(doc, { clase, guia, curso, total, pie })
  return paginaActividad(doc, { clase, guia, pie })
}

/** La página de juegos de una clase, en el reverso. */
function reversoDeJuegos(doc, { clase, guia, pie }) {
  doc.addPage('letter', 'portrait')
  paginaJuegos(doc, { clase, guia, pie, cabecera: cabeceraPagina, revisado })
}

function paginaBitacora(doc, { clases, guias, pie }) {
  const ancho = doc.internal.pageSize.getWidth()
  cabeceraPagina(doc, { izquierda: pie, derecha: 'Bitácora' })
  let y = titulo(doc, 'Mi bitácora deportiva', M + 6)
  y = consignas(
    doc,
    [
      'Al terminar cada clase, anota tu marca.',
      'Tómate el pulso 15 segundos y multiplícalo por 4.',
    ],
    y + 4,
  )
  const cols = [
    { t: 'Clase', w: 16 },
    { t: 'Fecha', w: 20 },
    { t: 'Mi marca de hoy', w: ancho - 2 * M - 16 - 20 - 30 },
    { t: 'Mi pulso', w: 30 },
  ]
  const altoFila = 20
  let x = M
  doc.setFontSize(10)
  doc.setDrawColor(...NEGRO)
  doc.setLineWidth(0.3)
  for (const c of cols) {
    doc.setFillColor(235, 238, 242)
    doc.rect(x, y, c.w, 9, 'FD')
    doc.setFont('helvetica', 'bold')
    doc.setTextColor(...NEGRO)
    doc.text(c.t, x + 2, y + 5.7)
    x += c.w
  }
  clases.forEach((clase, i) => {
    const yf = y + 9 + i * altoFila
    let xx = M
    cols.forEach((c) => {
      doc.rect(xx, yf, c.w, altoFila)
      xx += c.w
    })
    doc.setFont('helvetica', 'bold')
    doc.text(String(clase.numero).replace(' y ', '-'), M + 8, yf + 11, { align: 'center' })
    doc.setFont('helvetica', 'normal')
    doc.text(ddmm(clase.fecha), M + 18, yf + 11)
    doc.setFontSize(9)
    doc.setTextColor(...GRIS)
    const pista = guias[i]?.pagina?.bitacora ?? ''
    doc.text(doc.splitTextToSize(pista, cols[2].w - 4), M + 38, yf + 8)
    doc.setFontSize(10)
    doc.setTextColor(...NEGRO)
  })
  revisado(doc)
}

async function paginaPortada(doc, { estudiante, curso, config, mes, familia, QRCode }) {
  const ancho = doc.internal.pageSize.getWidth()
  doc.setDrawColor(...NEGRO)
  doc.setLineWidth(0.8)
  doc.roundedRect(
    M - 4,
    M - 4,
    ancho - 2 * (M - 4),
    doc.internal.pageSize.getHeight() - 2 * (M - 4),
    4,
    4,
  )
  let y = titulo(doc, 'Mi cuadernillo de', M + 20, 22)
  y = titulo(doc, 'Educación Física', y + 4, 28)
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(14)
  doc.setTextColor(...GRIS)
  doc.text(`${familia} · ${mes}`, M, y + 6)

  const codigo = await codigoDeEstudiante(estudiante, curso)
  const qr = await QRCode.toDataURL(textoQR(codigo), { margin: 0, width: 360 })
  const lado = 50
  // 'FAST': sin compresión, cada QR pesaba ~380 KB y un curso de 28 hacía un
  // cuadernillo de 11 MB (08-10-2026). Un QR es blanco y negro: comprime casi todo.
  doc.addImage(qr, 'PNG', (ancho - lado) / 2, y + 22, lado, lado, undefined, 'FAST')
  doc.setFontSize(9)
  doc.text(
    'Tu maestro/a escanea este código para revisar tu trabajo.',
    ancho / 2,
    y + 22 + lado + 6,
    { align: 'center' },
  )

  let yy = y + 22 + lado + 22
  const filas = [
    ['Nombre', txt(estudiante.name)],
    ['Curso', txt(curso.label)],
    ['Unidad educativa', txt(config.institucion)],
    ['Maestro/a', txt(config.maestro)],
    ['Gestión', txt(config.gestion)],
  ]
  for (const [rotulo, valor] of filas) {
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(11)
    doc.setTextColor(...NEGRO)
    doc.text(`${rotulo}:`, M + 6, yy)
    doc.setFont('helvetica', 'normal')
    doc.text(
      doc.splitTextToSize(valor || '______________________________', ancho - 2 * M - 52),
      M + 48,
      yy,
    )
    yy += 10
  }
  yy += 6
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(11)
  doc.text('Para cuidar tu cuadernillo', M + 6, yy)
  consignas(
    doc,
    ['Tráelo a cada clase.', 'Escribe y pinta con lápiz y colores.', 'No arranques hojas.'],
    yy + 7,
  )
}

function paginaInstrucciones(doc, { curso, n, paginasInterior, mes }) {
  cabeceraPagina(doc, { izquierda: `${curso.label} · ${mes}`, derecha: 'Para el maestro/a' })
  let y = titulo(doc, 'Cómo imprimir este cuadernillo', M + 8)
  y = consignas(
    doc,
    [
      `Imprime este interior una sola vez: páginas 2 a ${paginasInterior + 1}.`,
      `Fotocopia el interior ${n ? `${n} veces (una por estudiante)` : 'una vez por estudiante'}, A DOBLE CARA: cada clase lleva atrás su página «¡Juego y aprendo!». Sale bien en blanco y negro; a color, mejor.`,
      'Las portadas, una por estudiante con su QR, se bajan aparte y curso por curso: «Portadas con QR» en tu cuaderno.',
      'Engrapa cada portada con su interior y reparte. Los dibujos de «Mira cómo se hace» son para pintar.',
      'A fin de mes, escanea la portada y califica cada página: 1, 2 o 3 en el recuadro de abajo.',
    ],
    y + 4,
  )
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(9)
  doc.setTextColor(...GRIS)
  doc.text(
    doc.splitTextToSize(
      'El código QR no lleva el RUDE ni datos del estudiante: sólo un código que tu cuaderno reconoce.',
      doc.internal.pageSize.getWidth() - 2 * M,
    ),
    M,
    y + 4,
  )
}

// ── Guía del maestro ───────────────────────────────────────────────────────

const MEDICION = {
  conteo: 'cuántas logra',
  cotejo: 'Sí · En proceso · No',
  niveles: 'nivel 1, 2 o 3',
}

/** Los tramos del molde con su horario: «0–3», «3–13»… */
function horario(molde) {
  let t = 0
  return molde.map((tramo) => {
    const fila = { ...tramo, rango: `${t}–${t + tramo.min}` }
    t += tramo.min
    return fila
  })
}

/**
 * La guía de UNA clase. Puede ocupar más de una hoja: con el material, las
 * claves, los errores y los estudiantes con adaptación ya no entra en una, y
 * partirla a la fuerza en letra chica no se lee de pie en la cancha.
 *
 * @param nee   los estudiantes del curso con necesidades, con la adaptación
 *              del PDC para esa fecha (ver CuadernoPedagogico)
 * @param ausentes los que tienen permiso ese día (hacen la tarea a distancia)
 */
function paginaGuia(doc, { clase, guia, curso, config, nee = [], ausentes = [], conComplemento, escala = 1 }) {
  const e = escala
  const ancho = doc.internal.pageSize.getWidth()
  const alto = doc.internal.pageSize.getHeight()
  const util = ancho - 2 * M
  const cabecera = () =>
    cabeceraPagina(doc, {
      izquierda: `Guía del maestro/a · ${txt(config.area)} · ${txt(curso.label)}`,
      derecha: `Clase ${clase.numero} · ${fechasDe(clase)}`,
    })
  cabecera()
  let y = titulo(doc, `Clase ${clase.numero} · ${guia.titulo}`, M + 6, 14)
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(8.5)
  doc.setTextColor(...GRIS)
  doc.text(doc.splitTextToSize(`Tema del PDC: ${txt(clase.tema)}`, util), M, y + 1)
  y += 8
  // Varias sesiones en la semana (08-10-2026): la guía es de 80 minutos y se
  // reparte; abajo, «Qué se registra hoy» dice qué va en cada sesión.
  if (clase.sesiones?.length > 1) {
    const linea = doc.splitTextToSize(
      `Esta clase de 80 min se reparte en tus ${clase.sesiones.length} sesiones de la semana: la 1.ª, del saludo a los ejercicios; la 2.ª, el juego aplicado y el cierre. Lo que se registra en cada una está al final.`,
      util,
    )
    doc.setTextColor(...NEGRO)
    doc.text(linea, M, y - 2)
    doc.setTextColor(...GRIS)
    y += linea.length * 4
  }

  const asegurar = (necesario) => {
    if (y + necesario <= alto - M) return
    doc.addPage('letter', 'portrait')
    cabecera()
    y = M + 6
  }

  // El reparto de los 80 minutos, con el momento del PDC al que corresponde
  // cada parte. Letra grande: la guía se lee de pie, en la cancha.
  doc.setFontSize(10 * e)
  const tramos = horario(guia.molde)
  for (const tramo of tramos) {
    const momento = momentoDelTramo(tramo)
    doc.setTextColor(...NEGRO)
    doc.setFont('helvetica', 'bold')
    doc.text(tramo.rango, M, y)
    doc.setFont('helvetica', 'normal')
    doc.text(tramo.parte, M + 16, y)
    doc.setTextColor(...GRIS)
    doc.text(`${momento ? `${momento} · ` : ''}${tramo.donde}`, M + util, y, { align: 'right' })
    y += 5.4 * e
  }
  y += 3 * e

  const seccion = (rotulo, cuerpo, { vinetas = false } = {}) => {
    const lineas = (Array.isArray(cuerpo) ? cuerpo : [cuerpo]).filter((l) => txt(l))
    if (!lineas.length) return
    asegurar(14 * e)
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(11.5 * e)
    doc.setTextColor(...NEGRO)
    doc.text(rotulo, M, y)
    y += 5.6 * e
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(10.5 * e)
    for (const linea of lineas) {
      const partes = doc.splitTextToSize(`${vinetas ? '•  ' : ''}${linea}`, util - 4)
      asegurar(partes.length * 5 * e + 1)
      // Tras un salto de hoja la cabecera deja su letra gris y chica: la línea
      // que seguía salía así (09-10-2026).
      doc.setFont('helvetica', 'normal')
      doc.setFontSize(10.5 * e)
      doc.setTextColor(...NEGRO)
      doc.text(partes, M + 3, y, { lineHeightFactor: 1.15 })
      y += partes.length * 5 * e + 1
    }
    y += 3.5 * e
  }

  const cancha = enCanchaDe(guia, curso?.students?.length)
  // Lo primero que se lee: qué llevar. Se prepara ANTES de salir a la cancha.
  if (cancha) seccion('Antes de la clase: material', cancha.material, { vinetas: true })
  seccion('Reto del día', guia.reto)
  // Una sección por tramo con contenido propio, con los minutos del molde.
  for (const tramo of tramos) {
    const cuerpo = tramo.campo && guia[tramo.campo]
    if (!cuerpo) continue
    seccion(
      `${tramo.parte} (${tramo.min} min)`,
      Array.isArray(cuerpo) ? cuerpo.map((e, i) => `${i + 1}. ${e}`) : cuerpo,
    )
  }
  if (cancha) {
    seccion('Puntos clave para enseñar', cancha.claves, { vinetas: true })
    seccion('Errores frecuentes y cómo corregirlos', cancha.errores, { vinetas: true })
    seccion('Para que nadie se quede fuera', [
      `Más fácil: ${cancha.facil}`,
      `Más difícil: ${cancha.dificil}`,
    ])
  }
  // Con nombre: la guía es del maestro, como la lista. Al PDC no pasa ninguno.
  seccion(
    'Estudiantes con adaptación en esta clase',
    nee.map(
      (e) =>
        `${e.nombre} (${e.necesidad}): ${e.adaptacion || e.apoyo || e.general || 'revisa su adaptación en el PDC.'}`,
    ),
    { vinetas: true },
  )
  seccion(
    'Con permiso hoy (hacen la tarea a distancia)',
    ausentes.length ? [ausentes.join(', ')] : [],
  )
  if (cancha) seccion('Seguridad', cancha.seguridad, { vinetas: true })
  seccion('Preguntas para el cierre', preguntasDeCierre(guia), { vinetas: true })
  const juegos = respuestasDeJuegos(guia, clase)
  seccion(
    'Cuadernillo',
    `${tieneClaseIlustrada(guia) ? `Hoja «Clase ${clase.numero} · ${guia.titulo}»: lo que aprende, el gesto en tres pasos para pintar, cancha, casa y su registro` : `Página «${guia.pagina.titulo}»`} y, al reverso, «¡Juego y aprendo!»: dibujo para colorear y ${juegos.nombre.toLowerCase()}. ${
      (clase?.productos ?? []).some((p) => p.items)
        ? 'Es tarea para la casa: se revisa en la clase siguiente, al pasar lista (Saber).'
        : 'Se trabaja en el aula y se revisa a fin de mes (Saber).'
    }`,
  )
  // Matemática trae la clave de su página: la de Ed. Física se mira en la cancha.
  seccion('Clave de la página del cuadernillo', guia.clave ?? [], { vinetas: true })
  seccion('Respuestas del cuadernillo', [
    ...(conComplemento
      ? respuestasComplemento(guia, clase).map((r) => `«¡Y algo más!»: ${r}`)
      : []),
    ...juegos.lineas.map((r) => `${juegos.nombre}: ${r}`),
  ])

  // Con evidencias (07-10-2026): lo que se registra hoy sale de la clase —su
  // cotejo o su clave—, no de la guía, y la tarea se revisa la clase siguiente.
  const evidencias = (clase?.productos ?? []).filter((p) => p.items)
  if (evidencias.length) {
    seccion(
      'Qué se registra hoy (en la hoja de clase)',
      (clase.productos ?? []).map((p) => {
        const clave = p.casilla === 'lecciones' || p.casilla === 'fichas'
        const como = p.items
          ? `${clave ? 'aciertos' : 'puntos que cumple'} de ${p.meta}: ${p.items.join('; ')}`
          : p.medicion === 'conteo' && p.meta
            ? `cuántos logra de ${p.meta}`
            : MEDICION[p.medicion] ?? ''
        return `${p.cuando ? `${p.cuando} · ` : ''}${p.titulo} — ${como}`
      }),
      { vinetas: true },
    )
  } else {
    const ev = guia.evaluacion
    const fila = (dim, e) =>
      `${dim}: ${e.que} — ${MEDICION[e.medicion]}${e.meta ? `, meta ${e.meta} (ajústala a tu curso)` : ''}`
    seccion('Qué se registra hoy', [fila('Hacer 1', ev.hacer1), fila('Hacer 2', ev.hacer2), fila('Ser', ev.ser)])
  }
  if (clase?.ensayo)
    seccion(`Últimos 20 min: ensayo ${clase.ensayo.numero} del proyecto (${clase.ensayo.objetivo})`, clase.ensayo.pasos, {
      vinetas: true,
    })
  if (clase?.evaluacionFinal)
    seccion('Evaluación final del trimestre', [
      `${clase.evaluacionFinal.preguntas.length} preguntas de las lecciones del trimestre, con su clave. Suma a la nota (Saber) y arma la lista de nivelación de quien no llegue a 51.`,
    ])
  if (clase?.demostracion)
    seccion('Hoy es la demostración', [
      `${clase.demostracion.nombre || 'Proyecto de fin de trimestre'}: se califica con su lista de cotejo (Hacer).`,
    ])
  seccion(guia.rotulos?.planB ?? 'Si llueve o no hay cancha', guia.lluvia)
}

// ── Lo que se exporta ─────────────────────────────────────────────────────

/**
 * Las clases con su guía. Con 2 o más sesiones por semana, las sesiones de la
 * misma semana comparten la guía (clasesDelMes.js, 08-10-2026): van en UNA
 * página, con lo que se registra en cada sesión, para no fotocopiar dos veces
 * la misma hoja.
 */
const conGuia = (clases, guias) => {
  const pares = []
  clases.forEach((clase, i) => {
    const guia = guias[i]
    if (!guia) return
    const previa = pares.at(-1)
    const enSesion = (c) =>
      (c.productos ?? []).map((p) => ({ ...p, cuando: `Sesión ${c.sesion.k + 1}${p.cuando ? ` · ${p.cuando}` : ''}` }))
    if (previa && previa.guia.id === guia.id && clase.sesion?.k > 0) {
      const sesiones = [...previa.clase.sesiones, clase]
      previa.clase = {
        ...previa.clase,
        sesiones,
        numero: `${sesiones[0].numero} y ${clase.numero}`,
        productos: [...previa.clase.productos, ...enSesion(clase)],
        ensayo: previa.clase.ensayo ?? clase.ensayo,
        evaluacionFinal: previa.clase.evaluacionFinal ?? clase.evaluacionFinal,
        demostracion: previa.clase.demostracion ?? clase.demostracion,
      }
      return
    }
    pares.push({ clase: clase.sesion ? { ...clase, sesiones: [clase], productos: enSesion(clase) } : clase, guia })
  })
  return pares
}

/** «01/09» o, si la semana tiene varias sesiones, «01/09 y 03/09». */
const fechasDe = (clase) =>
  clase.sesiones?.length > 1 ? clase.sesiones.map((c) => ddmm(c.fecha)).join(' y ') : ddmm(clase.fecha)

/**
 * El cuadernillo de un curso para un mes: instrucciones de impresión y el
 * interior (una página por clase + la bitácora), que es igual para todos. Las
 * portadas con QR van en otro PDF (crearPortadasQrPdf).
 */
export async function crearCuadernilloPdf({
  curso,
  cursos,
  etiqueta,
  clases = [],
  guias = [],
  mes = '',
}) {
  const { jsPDF } = await import('jspdf')
  const doc = new jsPDF({ compress: COMPRIMIR, orientation: 'portrait', unit: 'mm', format: 'letter' })
  // Varios paralelos del grado (05-10-2026): el interior UNA vez, igual para
  // todos. Las fechas de las clases cambian de un paralelo a otro: se dejan
  // para escribirlas.
  const lista = (cursos?.length ? cursos : [curso]).filter(Boolean)
  const varios = lista.length > 1
  const nombre = etiqueta || curso?.label || lista[0]?.label
  const pares = conGuia(varios ? clases.map((c) => ({ ...c, fecha: '' })) : clases, guias)
  const n = lista.reduce((t, c) => t + (c.students?.length ?? 0), 0)
  const pie = `${txt(nombre)} · ${familiaDe(pares)} · ${mes}`

  // Sin las portadas (30-10-2026): con una portada con QR por estudiante, el
  // PDF de un grado eran cientos de páginas y no se llegaba a bajar en el
  // celular. Las portadas se bajan aparte, curso por curso (crearPortadasQrPdf).
  paginaInstrucciones(doc, {
    curso: { ...(lista[0] ?? {}), label: nombre },
    n,
    paginasInterior: pares.length * 2 + 1,
    mes,
  })
  for (const { clase, guia } of pares) {
    doc.addPage('letter', 'portrait')
    paginaDeLaClase(doc, { clase, guia, curso: lista[0], total: pares.length, pie })
    reversoDeJuegos(doc, { clase, guia, pie })
  }
  doc.addPage('letter', 'portrait')
  paginaBitacora(doc, {
    clases: pares.map((p) => p.clase),
    guias: pares.map((p) => p.guia),
    pie,
  })
  return doc
}

/**
 * Las portadas del cuadernillo de UN curso: una por estudiante, con su QR,
 * para engraparlas al interior fotocopiado (usuario, 30-10-2026: «que se pueda
 * descargar aparte los códigos QR, igual por curso»).
 */
export async function crearPortadasQrPdf({ config = {}, curso, clases = [], guias = [], mes = '' }) {
  const [{ jsPDF }, { default: QRCode }] = await Promise.all([import('jspdf'), import('qrcode')])
  const doc = new jsPDF({ compress: COMPRIMIR, orientation: 'portrait', unit: 'mm', format: 'letter' })
  const familia = familiaDe(conGuia(clases, guias))
  let primera = true
  for (const estudiante of curso?.students ?? []) {
    if (!primera) doc.addPage('letter', 'portrait')
    primera = false
    await paginaPortada(doc, { estudiante, curso, config, mes, familia, QRCode })
  }
  return doc
}

// Un mes puede mezclar deportes (fútbol una semana, ajedrez la otra): se
// nombran todos, en el orden en que aparecen.
const familiaDe = (pares) => [...new Set(pares.map((p) => p.guia.familia))].join(' · ')

/** La guía del maestro: una página por clase del mes. */
// Lo más chica que se imprime la letra de la guía para que entre en una hoja.
const ESCALA_COMPACTA = 0.86

export async function crearGuiaMaestroPdf({
  config = {},
  curso,
  etiqueta,
  clases = [],
  guias = [],
  neeDe = () => [],
  ausentesDe = () => [],
}) {
  const { jsPDF } = await import('jspdf')
  const doc = new jsPDF({ compress: COMPRIMIR, orientation: 'portrait', unit: 'mm', format: 'letter' })
  // Si el «¡Y algo más!» entra en la página de la clase depende de lo que trae
  // la página: se arma en una hoja de prueba para saber si dar su respuesta.
  const entra = (clase, guia) =>
    !tieneClaseIlustrada(guia) &&
    paginaActividad(new jsPDF({ compress: COMPRIMIR, orientation: 'portrait', unit: 'mm', format: 'letter' }), {
      clase,
      guia,
      pie: '',
    })
  // Cuántas hojas ocupa una clase con esa escala de letra (en una hoja de prueba).
  const hojas = (args, escala) => {
    const prueba = new jsPDF({ compress: false, orientation: 'portrait', unit: 'mm', format: 'letter' })
    paginaGuia(prueba, { ...args, escala })
    return prueba.getNumberOfPages()
  }
  conGuia(clases, guias).forEach(({ clase, guia }, i) => {
    if (i > 0) doc.addPage('letter', 'portrait')
    // Con la clase ilustrada, primero la hoja de registro con la lista del
    // curso (13-10-2026): se lleva a la cancha y se marca con lápiz.
    if (tieneClaseIlustrada(guia)) {
      hojaRegistro(doc, {
        clase: etiqueta ? { ...clase, fecha: '' } : clase,
        guia,
        curso: etiqueta ? { ...curso, label: etiqueta } : curso,
        config,
      })
      doc.addPage('letter', 'portrait')
    }
    // Una guía para los paralelos del grado (05-10-2026): con su nombre y sin
    // la fecha, que cambia de un paralelo a otro. El material va por clase:
    // se cuenta con el primer paralelo (cada uno tiene la suya).
    const args = {
      clase: etiqueta ? { ...clase, fecha: '' } : clase,
      guia,
      curso: etiqueta ? { ...curso, label: etiqueta } : curso,
      config,
      nee: neeDe(clase),
      ausentes: ausentesDe(clase),
      conComplemento: entra(clase, guia),
    }
    // Si se pasa de hoja por unas líneas («Si llueve o no hay cancha» sola en
    // una hoja: 09-10-2026), un poco más compacta ahorra esa hoja. Sólo si la
    // ahorra: la guía se lee de pie en la cancha, no se achica de más.
    const normal = hojas(args, 1)
    const escala = normal > 1 && hojas(args, ESCALA_COMPACTA) < normal ? ESCALA_COMPACTA : 1
    paginaGuia(doc, { ...args, escala })
  })
  return doc
}

/**
 * Sólo la página del cuadernillo de UNA clase, para el día: el maestro que no
 * imprimió el cuadernillo del mes fotocopia la de hoy y la reparte.
 */
export async function crearPaginaDelDiaPdf({ curso, clase, guia, mes = '' }) {
  const { jsPDF } = await import('jspdf')
  const doc = new jsPDF({ compress: COMPRIMIR, orientation: 'portrait', unit: 'mm', format: 'letter' })
  const pie = `${txt(curso?.label)} · ${guia?.familia ?? ''} · ${mes}`
  paginaDeLaClase(doc, { clase, guia, curso, pie })
  reversoDeJuegos(doc, { clase, guia, pie })
  return doc
}
