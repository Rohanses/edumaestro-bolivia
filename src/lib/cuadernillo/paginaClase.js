import { glosarioDe } from '../cartillas/glosario.js'
import { dibujoPaso } from './figuras.js'
import { claseIlustrada } from './clases/index.js'

/**
 * La clase del cuadernillo con el estilo que eligió el dueño (13-10-2026): una
 * hoja por clase con lo que se aprende, el gesto dibujado en tres pasos para
 * mirarlo y pintarlo, lo que se hace en la cancha y en la casa, y el registro
 * del propio estudiante. Del lado del maestro, la hoja de registro de esa
 * clase con la lista del curso y las mismas columnas que «Notas».
 *
 * Sólo para las guías que ya tienen su clase ilustrada (clases/*.js): las
 * demás siguen con la página de antes.
 */

const M = 12
const NEGRO = [20, 24, 32]
const GRIS = [95, 105, 120]
const LINEA = [170, 177, 187]

const txt = (v) => String(v ?? '').trim()
const ddmm = (iso) => {
  const [, m, d] = String(iso ?? '').split('-')
  return d && m ? `${d}/${m}` : '___/___'
}
const fechasDe = (clase) =>
  clase.sesiones?.length > 1 ? clase.sesiones.map((c) => ddmm(c.fecha)).join(' y ') : ddmm(clase.fecha)

/** ¿Esta guía ya tiene su clase ilustrada? */
export const tieneClaseIlustrada = (guia) => Boolean(guia && claseIlustrada(guia.id))

// ── Piezas ──────────────────────────────────────────────────────────────────

function caja(doc, x, y, w, h, color, { discontinua = false, grueso = 0.5 } = {}) {
  doc.setDrawColor(...color)
  doc.setLineWidth(grueso)
  if (discontinua) doc.setLineDashPattern([1.6, 1.2], 0)
  doc.roundedRect(x, y, w, h, 3, 3, 'S')
  doc.setLineDashPattern([], 0)
}

/** El título de una caja, con un círculo de color a la izquierda. */
function tituloCaja(doc, texto, x, y, color, detalle = '') {
  doc.setFillColor(...color)
  doc.circle(x + 1.8, y - 1.3, 1.8, 'F')
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(11.5)
  doc.setTextColor(...color)
  doc.text(texto, x + 5, y)
  if (detalle) {
    const w = doc.getTextWidth(texto)
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(8.5)
    doc.setTextColor(...GRIS)
    doc.text(detalle, x + 6.5 + w, y)
  }
}

/** Texto con trozos en negrita: «el **saque bajo** es…». Devuelve la y final. */
function parrafo(doc, texto, x, y, ancho, { tam = 10, interlinea = 4.6, color = NEGRO } = {}) {
  doc.setFontSize(tam)
  doc.setTextColor(...color)
  doc.setFont('helvetica', 'normal')
  const lineas = doc.splitTextToSize(txt(texto), ancho)
  doc.text(lineas, x, y, { lineHeightFactor: interlinea / (tam * 0.3528) })
  return y + lineas.length * interlinea
}

function numero(doc, n, x, y, color, r = 2.4) {
  doc.setFillColor(...color)
  doc.circle(x, y, r, 'F')
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(r * 3.4)
  doc.setTextColor(255, 255, 255)
  doc.text(String(n), x, y + r * 0.42, { align: 'center' })
}

function casilla(doc, x, y, t = 3.6) {
  doc.setDrawColor(...NEGRO)
  doc.setLineWidth(0.35)
  doc.roundedRect(x, y - t + 0.6, t, t, 0.6, 0.6, 'S')
}

/** Una carita de contorno: feliz, contenta o «me costó». */
function carita(doc, tipo, cx, cy, r) {
  doc.setDrawColor(...NEGRO)
  doc.setFillColor(255, 255, 255)
  doc.setLineWidth(0.45)
  doc.circle(cx, cy, r, 'FD')
  doc.setFillColor(...NEGRO)
  doc.circle(cx - r * 0.35, cy - r * 0.2, r * 0.1, 'F')
  doc.circle(cx + r * 0.35, cy - r * 0.2, r * 0.1, 'F')
  if (tipo === 'neutra') {
    doc.line(cx - r * 0.38, cy + r * 0.38, cx + r * 0.38, cy + r * 0.38)
    return
  }
  const h = tipo === 'feliz' ? 0.55 : 0.35
  doc.lines(
    [[r * 0.25, r * h, r * 0.75, r * h, r * 1.0, 0]],
    cx - r * 0.5,
    cy + r * 0.25,
    [1, 1],
    'S',
  )
}

const nivel = (grado) => {
  const g = String(grado ?? '').match(/\d+/)?.[0]
  return g ? `${g}° de Primaria` : ''
}

// ── La página del estudiante ────────────────────────────────────────────────

/**
 * La página de una clase para el estudiante. `clase` como en el cuadernillo
 * (numero, fecha); `total`, cuántas clases trae el cuadernillo.
 */
export function paginaClase(doc, { clase, guia, curso, total, pie }) {
  const c = claseIlustrada(guia.id)
  const { color } = glosarioDe(guia)
  const ancho = doc.internal.pageSize.getWidth()
  const util = ancho - 2 * M

  // Arriba: de qué es y dónde escribir el nombre.
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(8.5)
  doc.setTextColor(...GRIS)
  const de = ['Educación Física', nivel(guia.id ?? curso?.grado), guia.familia].filter(Boolean).join(' · ')
  doc.text(de, M, M - 2)
  doc.text(`Nombre: ______________________   Fecha: ${fechasDe(clase)}`, ancho - M, M - 2, { align: 'right' })
  doc.setDrawColor(...LINEA)
  doc.setLineWidth(0.25)
  doc.line(M, M, ancho - M, M)

  // La banda de color con el número y el título de la clase.
  let y = M + 3
  doc.setFillColor(...color)
  doc.roundedRect(M, y, util, 17, 3.5, 3.5, 'F')
  doc.setTextColor(255, 255, 255)
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(8.5)
  doc.text(`CLASE ${clase.numero}${total ? ` DE ${total}` : ''}`, M + 5, y + 5.6)
  // Los títulos largos («Iniciación: empuñadura, posición y golpe de derecha»)
  // se achican hasta entrar enteros en la banda, en vez de cortarse.
  let tam = 17
  doc.setFontSize(tam)
  while (tam > 11 && doc.getTextWidth(guia.titulo) > util - 50) doc.setFontSize((tam -= 0.5))
  doc.text(doc.splitTextToSize(guia.titulo, util - 50)[0], M + 5, y + 13)
  if (guia.familia) {
    doc.setFontSize(9)
    const w = doc.getTextWidth(guia.familia) + 8
    doc.setFillColor(255, 255, 255)
    doc.setGState?.(new doc.GState({ opacity: 0.22 }))
    doc.roundedRect(ancho - M - 5 - w, y + 5.5, w, 6.5, 3.2, 3.2, 'F')
    doc.setGState?.(new doc.GState({ opacity: 1 }))
    doc.text(guia.familia, ancho - M - 5 - w / 2, y + 10, { align: 'center' })
  }
  y += 21

  // 1. Lo que aprendo hoy: el concepto en dos frases y sus palabras clave.
  const interior = util - 10
  doc.setFontSize(10)
  const altoConcepto = doc.splitTextToSize(c.concepto, interior).length * 4.6
  const hC = 9 + altoConcepto + (c.claves?.length ? 9 : 2)
  caja(doc, M, y, util, hC, color)
  tituloCaja(doc, 'Lo que aprendo hoy', M + 4, y + 6.5, color)
  let yy = parrafo(doc, c.concepto, M + 5, y + 12, interior)
  if (c.claves?.length) {
    let x = M + 5
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(8.5)
    for (const clave of c.claves) {
      const w = doc.getTextWidth(clave) + 7
      if (x + w > M + util - 4) break
      doc.setDrawColor(...color)
      doc.setLineWidth(0.35)
      doc.setLineDashPattern([1, 0.8], 0)
      doc.roundedRect(x, yy - 2.2, w, 6, 3, 3, 'S')
      doc.setLineDashPattern([], 0)
      doc.setTextColor(...color)
      doc.text(clave, x + w / 2, yy + 1.9, { align: 'center' })
      x += w + 2.5
    }
  }
  y += hC + 3.5

  // 2. Mira cómo se hace: los tres pasos dibujados, para mirar y pintar.
  const hP = 72
  caja(doc, M, y, util, hP, color)
  tituloCaja(doc, 'Mira cómo se hace', M + 4, y + 6.5, color, 'y píntalo')
  const sep = 3.5
  const wP = (util - 8 - sep * 2) / 3
  c.pasos.slice(0, 3).forEach((paso, i) => {
    const x = M + 4 + i * (wP + sep)
    const yP = y + 10
    doc.setDrawColor(...LINEA)
    doc.setLineWidth(0.3)
    doc.roundedRect(x, yP, wP, hP - 13, 2.5, 2.5, 'S')
    dibujoPaso(doc, paso.dibujo, x + 1, yP + 1, wP - 2, 39)
    numero(doc, i + 1, x + 4.5, yP + 44.8, color)
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(9.5)
    doc.setTextColor(...NEGRO)
    doc.text(doc.splitTextToSize(paso.titulo, wP - 10)[0], x + 8.5, yP + 46)
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(8.3)
    doc.setTextColor(...GRIS)
    doc.text(doc.splitTextToSize(paso.texto, wP - 5).slice(0, 3), x + 2.5, yP + 50.6, {
      lineHeightFactor: 1.15,
    })
  })
  y += hP + 3.5

  // 3. En la cancha y en casa, lado a lado.
  const wCancha = util * 0.56
  const wCasa = util - wCancha - 3.5
  const hFila = 73
  caja(doc, M, y, wCancha, hFila, color)
  tituloCaja(doc, 'En la cancha', M + 4, y + 6.5, color)
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(9.5)
  doc.setTextColor(...NEGRO)
  doc.text('Reto del día:', M + 5, y + 12.5)
  const wReto = doc.getTextWidth('Reto del día: ')
  doc.setFont('helvetica', 'normal')
  const reto = doc.splitTextToSize(txt(guia.reto), wCancha - 10 - wReto)
  doc.text(reto[0], M + 5 + wReto, y + 12.5)
  yy = y + 12.5
  if (reto.length > 1) {
    yy = parrafo(doc, reto.slice(1).join(' '), M + 5, yy + 4.4, wCancha - 10, { tam: 9.5, interlinea: 4.3 }) - 4.3
  }
  yy += 6
  const pasosCancha = c.cancha ?? []
  pasosCancha.slice(0, 5).forEach((linea, i) => {
    numero(doc, i + 1, M + 7.5, yy - 1.2, color, 2.2)
    yy = parrafo(doc, linea, M + 12, yy, wCancha - 17, { tam: 9.3, interlinea: 4.2 }) + 1.3
  })
  if (c.juego) {
    doc.setFillColor(...color)
    doc.circle(M + 7.5, yy - 1.2, 2.2, 'S')
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(9.3)
    doc.setTextColor(...NEGRO)
    doc.text('Juego:', M + 12, yy)
    const wJ = doc.getTextWidth('Juego: ')
    doc.setFont('helvetica', 'normal')
    const j = doc.splitTextToSize(c.juego, wCancha - 17 - wJ)
    doc.text(j[0], M + 12 + wJ, yy)
    if (j.length > 1) yy = parrafo(doc, j.slice(1).join(' '), M + 12, yy + 4.2, wCancha - 17, { tam: 9.3, interlinea: 4.2 }) - 4.2
    yy += 5.5
  }
  // Mi marca: un círculo por intento, si lo que se cuenta tiene meta.
  const h1 = guia.evaluacion?.hacer1
  const meta = h1?.medicion === 'conteo' ? Number(h1.meta) || 0 : 0
  if (meta > 0 && meta <= 20 && yy < y + hFila - 10) {
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(8.8)
    doc.setTextColor(...NEGRO)
    const marca = c.marca ?? 'pinto un círculo por cada intento que me sale bien.'
    doc.text('Mi marca:', M + 5, yy)
    const wM = doc.getTextWidth('Mi marca: ')
    doc.setFont('helvetica', 'normal')
    doc.text(doc.splitTextToSize(marca, wCancha - 12 - wM)[0], M + 5 + wM, yy)
    const rr = Math.min(2.3, (wCancha - 12) / (meta * 2.5))
    for (let k = 0; k < meta; k += 1) {
      doc.setDrawColor(...GRIS)
      doc.setLineWidth(0.35)
      doc.circle(M + 5 + rr + k * rr * 2.5, Math.min(yy + 5, y + hFila - 4), rr, 'S')
    }
  }

  // En casa: punteada, porque se hace fuera de la escuela.
  const xC = M + wCancha + 3.5
  caja(doc, xC, y, wCasa, hFila, color, { discontinua: true })
  tituloCaja(doc, 'En casa', xC + 4, y + 6.5, color, '(10 min)')
  yy = parrafo(doc, c.casa.texto, xC + 5, y + 12.5, wCasa - 10, { tam: 9.5, interlinea: 4.3 })
  if (c.casa.registro) {
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(9.5)
    doc.setTextColor(...NEGRO)
    doc.text(c.casa.registro, xC + 5, yy + 2.5)
    yy += 7
  }
  if (c.casa.pregunta) {
    yy = parrafo(doc, c.casa.pregunta, xC + 5, yy + 1.5, wCasa - 10, { tam: 9.5, interlinea: 4.3 })
    doc.setDrawColor(...LINEA)
    doc.setLineWidth(0.3)
    const lineas = Math.max(1, Math.min(3, Math.floor((y + hFila - 12 - yy) / 7)))
    for (let k = 1; k <= lineas; k += 1) doc.line(xC + 5, yy + k * 7 - 1, xC + wCasa - 5, yy + k * 7 - 1)
  }
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(8.5)
  doc.setTextColor(...NEGRO)
  doc.text('Firma de mi familia: ________________', xC + 5, y + hFila - 4)
  y += hFila + 3.5

  // 4. Mi registro: lo que el estudiante marca de sí mismo, con las tres
  // dimensiones que el maestro registra en la app.
  const hR = Math.max(34, doc.internal.pageSize.getHeight() - M - 1 - y)
  caja(doc, M, y, util, hR, NEGRO, { grueso: 0.6 })
  tituloCaja(doc, 'Mi registro', M + 4, y + 6.5, NEGRO)
  const wR = (util - 8 - 6) / 3
  const reg = c.registro ?? {}
  const meta2 = meta ? ` ___ / ${meta}` : ''
  const celdas = [
    ['SER', reg.ser ?? guia.evaluacion?.ser?.que, true],
    ['SABER', reg.saber, true],
    ['HACER', `${reg.hacer ?? h1?.que ?? ''}${meta2 ? ':' : ''}`, !meta2],
  ]
  celdas.forEach(([rot, texto, conCasilla], i) => {
    const x = M + 4 + i * (wR + 3)
    doc.setDrawColor(...LINEA)
    doc.setLineWidth(0.3)
    doc.roundedRect(x, y + 9.5, wR, 13.5, 2, 2, 'S')
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(8)
    doc.setTextColor(...color)
    doc.text(rot, x + 2.5, y + 13.3)
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(8.6)
    doc.setTextColor(...NEGRO)
    const dx = conCasilla ? 6 : 0
    if (conCasilla) casilla(doc, x + 2.5, y + 18)
    const lineas = doc.splitTextToSize(txt(texto), wR - 5 - dx).slice(0, 2)
    doc.text(lineas, x + 2.5 + dx, y + 17.4, { lineHeightFactor: 1.1 })
    if (meta2) {
      if (i === 2) {
        doc.setFont('helvetica', 'bold')
        doc.setTextColor(...color)
        doc.text(meta2.trim(), x + 2.5, y + 21.6)
      }
    }
  })
  const yCaras = y + 9.5 + 13.5 + 7
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(9.5)
  doc.setTextColor(...NEGRO)
  doc.text('¿Cómo me fue hoy?', M + 5, yCaras + 1.2)
  ;[
    ['feliz', 'Muy bien'],
    ['contenta', 'Bien'],
    ['neutra', 'Me costó'],
  ].forEach(([t, rot], i) => {
    const cx = M + 52 + i * 18
    carita(doc, t, cx, yCaras - 0.5, 3.6)
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(7.2)
    doc.setTextColor(...GRIS)
    doc.text(rot, cx, yCaras + 5.6, { align: 'center' })
  })
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(8.8)
  doc.setTextColor(...NEGRO)
  const xProfe = ancho - M - 5
  doc.text('Mi profe marcó:', xProfe - 32, yCaras + 1.2, { align: 'right' })
  ;['3', '2', '1'].forEach((n, i) => {
    const cx = xProfe - 26 + i * 10
    doc.setDrawColor(...NEGRO)
    doc.setLineWidth(0.4)
    doc.circle(cx, yCaras, 3.3, 'S')
    doc.setFont('helvetica', 'bold')
    doc.text(n, cx, yCaras + 1.2, { align: 'center' })
  })
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(7)
  doc.setTextColor(...GRIS)
  doc.text('3 Lo logré · 2 Voy mejorando · 1 Aún no', xProfe, yCaras + 6.6, { align: 'right' })

  // Pie.
  doc.setFontSize(7.5)
  doc.setTextColor(...LINEA)
  const alto = doc.internal.pageSize.getHeight()
  doc.text(txt(pie), M, alto - M + 4)
  doc.text(`Clase ${clase.numero} · página del estudiante`, ancho - M, alto - M + 4, { align: 'right' })
}

// ── La hoja de registro del maestro ────────────────────────────────────────

const AZUL = [30, 91, 184]

/**
 * La hoja de registro de una clase: la lista del curso con las mismas
 * columnas que «Pasar lista» y «Notas» (Hacer 1 y 2, Saber del cuadernillo y
 * Ser), para marcar con lápiz en la cancha y pasarlo a la app después.
 */
export function hojaRegistro(doc, { clase, guia, curso, config = {} }) {
  const ancho = doc.internal.pageSize.getWidth()
  const alto = doc.internal.pageSize.getHeight()
  const util = ancho - 2 * M
  const ev = guia.evaluacion ?? {}
  const estudiantes = curso?.students?.length ? curso.students : Array.from({ length: 30 }, () => null)

  const cabecera = (continua) => {
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(8.5)
    doc.setTextColor(...GRIS)
    doc.text(
      [txt(config.area) || 'Educación Física', txt(curso?.label), guia.familia].filter(Boolean).join(' · '),
      M,
      M - 2,
    )
    doc.text(`Clase ${clase.numero} · Fecha: ${fechasDe(clase)}`, ancho - M, M - 2, { align: 'right' })
    doc.setDrawColor(...LINEA)
    doc.setLineWidth(0.25)
    doc.line(M, M, ancho - M, M)
    let y = M + 3
    doc.setFillColor(...AZUL)
    doc.roundedRect(M, y, util, 15, 3.5, 3.5, 'F')
    doc.setTextColor(255, 255, 255)
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(8.5)
    doc.text(`HOJA DE REGISTRO · CLASE ${clase.numero}${continua ? ' (sigue)' : ''}`, M + 5, y + 5.4)
    doc.setFontSize(14.5)
    doc.text(doc.splitTextToSize(guia.titulo, util - 10)[0], M + 5, y + 12)
    y += 19
    if (!continua) {
      doc.setFont('helvetica', 'normal')
      doc.setFontSize(8.8)
      doc.setTextColor(...NEGRO)
      const leyenda = doc.splitTextToSize(
        'Asistencia: P presente · F falta · L licencia. Sí/En proceso/No: S · P · N. Cuadernillo: 3 lo logró · 2 en proceso · 1 aún no. Se marca con lápiz en la cancha y se pasa a la app: «Pasar lista» y «Notas» tienen las mismas columnas.',
        util,
      )
      doc.text(leyenda, M, y + 1, { lineHeightFactor: 1.2 })
      y += leyenda.length * 4.1 + 3
    }
    return y
  }

  const como = (e) => (e?.medicion === 'conteo' ? `de ${e.meta ?? '__'}` : 'S · P · N')
  const cols = [
    { t: 'N°', w: 9 },
    { t: 'Estudiante', w: 0 },
    { t: 'Asist.', s: 'P · F · L', w: 16 },
    { t: 'HACER', s: `${txt(ev.hacer1?.que)} (${como(ev.hacer1)})`, w: 30 },
    { t: 'HACER', s: `${txt(ev.hacer2?.que)} (${como(ev.hacer2)})`, w: 30 },
    { t: 'SABER', s: 'Cuadernillo (3 · 2 · 1)', w: 22 },
    { t: 'SER', s: `${txt(ev.ser?.que)} (S · P · N)`, w: 30 },
    { t: 'Tarea', s: 'en casa', w: 14 },
  ]
  cols[1].w = util - cols.reduce((s, c) => s + c.w, 0)
  const filaAlto = 5.6
  const encabezado = (y) => {
    doc.setLineWidth(0.25)
    doc.setDrawColor(...LINEA)
    let x = M
    const hE = 11
    for (const c of cols) {
      doc.setFillColor(234, 240, 251)
      doc.rect(x, y, c.w, hE, 'FD')
      doc.setFont('helvetica', 'bold')
      doc.setFontSize(7.6)
      doc.setTextColor(...NEGRO)
      doc.text(c.t, x + c.w / 2, y + 3.6, { align: 'center' })
      if (c.s) {
        doc.setFont('helvetica', 'normal')
        doc.setFontSize(6.3)
        doc.setTextColor(...GRIS)
        doc.text(doc.splitTextToSize(c.s, c.w - 1.5).slice(0, 3), x + c.w / 2, y + 6.6, {
          align: 'center',
          lineHeightFactor: 1.05,
        })
      }
      x += c.w
    }
    return y + hE
  }

  let y = encabezado(cabecera(false))
  estudiantes.forEach((e, i) => {
    if (y + filaAlto > alto - M - 6) {
      doc.addPage('letter', 'portrait')
      y = encabezado(cabecera(true))
    }
    let x = M
    doc.setDrawColor(...LINEA)
    doc.setLineWidth(0.25)
    if (i % 2) {
      doc.setFillColor(248, 250, 253)
      doc.rect(M, y, util, filaAlto, 'F')
    }
    for (const c of cols) {
      doc.rect(x, y, c.w, filaAlto, 'S')
      x += c.w
    }
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(8.3)
    doc.setTextColor(...NEGRO)
    doc.text(String(i + 1), M + cols[0].w / 2, y + 3.9, { align: 'center' })
    if (e?.name) doc.text(doc.splitTextToSize(txt(e.name), cols[1].w - 3)[0], M + cols[0].w + 1.5, y + 3.9)
    y += filaAlto
  })
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(7.5)
  doc.setTextColor(...GRIS)
  doc.text(
    `Lo que se registra sale de la guía de esta clase. Las metas se ajustan por curso en la app.`,
    M,
    Math.min(y + 5, alto - M + 2),
  )
}
