import { jsPDF } from 'jspdf'
import autoTable from 'jspdf-autotable'
import { fechaLarga, REGIONES, TEXTOS_PRIMARIA } from './informeFamilia.js'
import { fechaCorta } from './juegosFamilia/escalera.js'

/**
 * El informe de la familia en PDF (lib/informeFamilia.js arma los datos):
 * 3 hojas tamaño carta, compactas (dueño, 09-11-2026: «que no deje muchos
 * espacios vacíos»), a color y legibles en fotocopia.
 *
 *   1. Portada con el dibujo de su región, los números grandes, las
 *      capacidades del nivel, antes y después, y cada aprendizaje.
 *   2. Su constancia: calendario, racha, monedas, lo hecho en casa y los
 *      errores que más se repiten.
 *   3. Cómo seguir apoyando, en casa y en el aula, y la parte para la maestra.
 *
 * Helvetica de jsPDF: nada de emojis ni flechas (no están en WinAnsi). Los
 * dibujos 3D llegan ya convertidos a PNG/JPEG en `imagenes`; sin ellos (en
 * las pruebas, o sin señal) el PDF sale igual, sin dibujos.
 */
const M = 12
/** Ancho ÷ alto de la banda de la portada (carta, 40 mm): el dibujo se recorta así. */
export const PROPORCION_BANDA = 215.9 / 40
const VERDE = [47, 143, 95]
const VERDE_OSC = [29, 90, 60]
const VERDE_SUAVE = [231, 244, 236]
const SOL = [243, 178, 42]
const SOL_SUAVE = [253, 243, 217]
const ROJO = [208, 88, 61]
const CIELO = [61, 127, 196]
const CIELO_SUAVE = [230, 240, 250]
const TINTA = [29, 42, 34]
const GRIS = [107, 122, 112]
const LINEA = [223, 231, 226]
const PISTA = [236, 241, 238]
const GRIS_INI = [169, 185, 175]

const COLOR_CAP = {
  log: { fondo: [227, 240, 251], tinta: [36, 96, 156], barra: [61, 127, 196] },
  res: { fondo: [239, 230, 251], tinta: [106, 63, 166], barra: [125, 82, 189] },
  lec: { fondo: [229, 244, 234], tinta: [31, 107, 67], barra: VERDE },
  esc: { fondo: [253, 238, 221], tinta: [154, 85, 18], barra: [217, 138, 43] },
  // Secundaria (informeFamilia.js CAPACIDADES_SEC).
  ide: { fondo: [253, 238, 221], tinta: [154, 85, 18], barra: [217, 138, 43] },
  val: { fondo: [229, 244, 234], tinta: [31, 107, 67], barra: VERDE },
  cri: { fondo: [227, 240, 251], tinta: [36, 96, 156], barra: [61, 127, 196] },
  esp: { fondo: [239, 230, 251], tinta: [106, 63, 166], barra: [125, 82, 189] },
}

// Un informe armado sin `t` (antes de Secundaria) es de Primaria.
const textosDe = (inf) => inf.t ?? TEXTOS_PRIMARIA

function texto(doc, s, x, y, { size = 9, bold = false, color = TINTA, align = 'left', ancho = 0, interlinea = 1.3 } = {}) {
  doc.setFont('helvetica', bold ? 'bold' : 'normal')
  doc.setFontSize(size)
  doc.setTextColor(...color)
  const ls = Array.isArray(s) ? s : ancho ? doc.splitTextToSize(String(s ?? ''), ancho) : [String(s ?? '')]
  const paso = size * 0.3528 * interlinea
  ls.forEach((l, k) => doc.text(l, x, y + k * paso, { align }))
  return ls.length * paso
}
const altoTexto = (doc, s, size, ancho, interlinea = 1.3, bold = false) => {
  doc.setFont('helvetica', bold ? 'bold' : 'normal')
  doc.setFontSize(size)
  return doc.splitTextToSize(String(s ?? ''), ancho).length * size * 0.3528 * interlinea
}

function caja(doc, x, y, w, h, { fondo = null, borde = LINEA, r = 2.5 } = {}) {
  if (fondo) doc.setFillColor(...fondo)
  if (borde) {
    doc.setDrawColor(...borde)
    doc.setLineWidth(0.35)
  }
  doc.roundedRect(x, y, w, h, r, r, fondo && borde ? 'FD' : fondo ? 'F' : 'S')
}

function imagen(doc, img, x, y, w, h) {
  if (!img?.data) return
  try {
    doc.addImage(img.data, img.formato ?? 'PNG', x, y, w, h, undefined, 'FAST')
  } catch {
    // Una imagen que no carga no frena el informe.
  }
}

/** Barra horizontal con su %: la pista gris y el relleno. */
function barra(doc, x, y, w, h, valor, color) {
  doc.setFillColor(...PISTA)
  doc.roundedRect(x, y, w, h, h / 2, h / 2, 'F')
  if (valor) {
    doc.setFillColor(...color)
    doc.roundedRect(x, y, Math.max(h, (w * Math.min(100, valor)) / 100), h, h / 2, h / 2, 'F')
  }
}

function pastilla(doc, s, x, y, cap) {
  const c = COLOR_CAP[cap]
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(6.6)
  const w = doc.getTextWidth(s) + 3
  doc.setFillColor(...c.fondo)
  doc.roundedRect(x, y - 2.6, w, 3.6, 1.8, 1.8, 'F')
  doc.setTextColor(...c.tinta)
  doc.text(s, x + 1.5, y)
  return w
}

/** Los 4 escalones como circulitos: lleno hasta donde llegó. */
function escalon(doc, x, y, nivel) {
  const hasta = { N: 0, P: 1, L: 2, OK: 3 }[nivel] ?? 0
  const colores = [VERDE, VERDE, SOL, VERDE_OSC]
  for (let k = 0; k < 4; k++) {
    doc.setFillColor(...(k <= hasta ? colores[k] : [232, 238, 233]))
    doc.circle(x + k * 4.2 + 1.6, y - 1, 1.6, 'F')
  }
}

function pie(doc, izq, n) {
  const W = doc.internal.pageSize.getWidth()
  const H = doc.internal.pageSize.getHeight()
  doc.setDrawColor(...LINEA)
  doc.setLineWidth(0.3)
  doc.line(M, H - 10, W - M, H - 10)
  texto(doc, izq, M, H - 6, { size: 7, color: GRIS })
  texto(doc, `Hoja ${n} de 3`, W - M, H - 6, { size: 7, color: GRIS, align: 'right' })
}

/** Alto del cuadro «Cómo lo valora la Estrategia» de Secundaria. */
const HV = 27

const COLOR_CORTO = { ide: 'Identidad cult.', val: 'Valores soc.', cri: 'Conciencia crít.', esp: 'Espiritualidad' }

const cuantoPct = (v) => (v === null || v === undefined ? '-' : `${v}%`)

// ── Hoja 1 ──────────────────────────────────────────────────────────────────
function hoja1(doc, inf, img) {
  const T = textosDe(inf)
  const W = doc.internal.pageSize.getWidth()
  const ancho = W - 2 * M
  // Banda con el dibujo de la región.
  const altoBanda = 40
  if (img.escena) imagen(doc, img.escena, 0, 0, W, altoBanda)
  else {
    doc.setFillColor(...VERDE_SUAVE)
    doc.rect(0, 0, W, altoBanda, 'F')
  }
  // Velo blanco a la izquierda para que el nombre se lea sobre el paisaje. La
  // app lo trae pintado en la imagen (sin bandas); si no, se dibuja aquí.
  const pasos = img.escena?.conVelo ? 0 : 40
  for (let k = 0; k < pasos; k++) {
    const op = 0.92 * (1 - k / pasos)
    doc.setGState(new doc.GState({ opacity: op }))
    doc.setFillColor(255, 255, 255)
    doc.rect((W * 0.7 * k) / pasos, 0, (W * 0.7) / pasos, altoBanda, 'F')
  }
  doc.setGState(new doc.GState({ opacity: 1 }))
  texto(doc, 'INFORME DE AVANCE EN CASA  ·  ESTRATEGIA NACIONAL 2026', M, 27, { size: 7.5, bold: true, color: VERDE })
  texto(doc, inf.nombre, M, 35, { size: 21, bold: true })
  if (img.animal) imagen(doc, img.animal, W - M - 26, altoBanda - 22, 26, 26)
  let y = altoBanda + 7
  // Datos en tres columnas.
  const datos = [
    ['Curso', inf.curso],
    ['Maestra/o', inf.maestro || '-'],
    ['U.E.', inf.unidad || '-'],
    ['Lugar', inf.lugar || '-'],
    ['Periodo', inf.dias ? `${fechaCorta(inf.desde)} al ${fechaCorta(inf.hoy)} (${inf.dias} días)` : fechaCorta(inf.hoy)],
    ['Áreas', T.areas],
  ]
  const col = ancho / 3
  datos.forEach(([e, v], k) => {
    const x = M + (k % 3) * col
    const yy = y + Math.floor(k / 3) * 5
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(8.5)
    doc.setTextColor(...GRIS)
    doc.text(e, x, yy)
    const we = doc.getTextWidth(e) + 1.5
    doc.setFont('helvetica', 'normal')
    doc.setTextColor(...TINTA)
    doc.text(doc.splitTextToSize(String(v), col - we - 2)[0], x + we, yy)
  })
  y += 9
  // Números grandes.
  const k4 = inf.kpis
  const kpis = [
    [img.diana, k4.cierre !== null ? `${k4.inicio}% a ${k4.cierre}%` : cuantoPct(k4.inicio), k4.cierre !== null ? 'Prueba de inicio a prueba de cierre' : 'Prueba de inicio'],
    [img.medalla, `${k4.superados} de ${k4.total}`, T.superados],
    [img.racha, String(k4.diasPracticados), 'Días que practicó'],
    [img.mando, `${k4.rondas} + ${k4.actividades}`, 'Rondas de juego + actividades en casa'],
  ]
  const gap = 3
  const wk = (ancho - 3 * gap) / 4
  kpis.forEach(([ic, v, t], k) => {
    const x = M + k * (wk + gap)
    caja(doc, x, y, wk, 20)
    if (ic) imagen(doc, ic, x + wk / 2 - 3.5, y + 1.5, 7, 7)
    texto(doc, v, x + wk / 2, y + 13, { size: 12.5, bold: true, align: 'center' })
    texto(doc, t, x + wk / 2, y + 17, { size: 6.6, color: GRIS, align: 'center' })
  })
  y += 24
  // La frase.
  const fr = `${inf.titular} ${inf.frase}`
  const hf = altoTexto(doc, fr, 9, ancho - 20) + 5
  caja(doc, M, y, ancho, hf, { fondo: SOL_SUAVE, borde: null })
  if (img.estrella) imagen(doc, img.estrella, M + 3, y + hf / 2 - 4, 8, 8)
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(9)
  doc.setTextColor(...TINTA)
  doc.text(inf.titular, M + 14, y + 5)
  const wt = doc.getTextWidth(inf.titular + ' ')
  doc.setFont('helvetica', 'normal')
  const ls = doc.splitTextToSize(fr, ancho - 20)
  // La primera línea ya lleva el titular en negrita: se escribe lo que sigue.
  const primera = ls[0].slice(inf.titular.length + 1)
  doc.text(primera, M + 14 + wt, y + 5)
  ls.slice(1).forEach((l, k) => doc.text(l, M + 14, y + 5 + (k + 1) * 4.2))
  y += hf + 4
  // Capacidades | antes y después.
  const w2 = (ancho - 4) / 2
  const hb = 35
  caja(doc, M, y, w2, hb)
  texto(doc, 'Aporta a las capacidades del nivel', M + 3.5, y + 5.5, { size: 9.5, bold: true, color: VERDE_OSC })
  inf.capacidades.forEach((c, k) => {
    const yy = y + 11 + k * 4.8
    texto(doc, c.nombre, M + 3.5, yy, { size: 7, bold: true, color: COLOR_CAP[c.clave].tinta })
    if (c.sinPct) {
      // Espiritualidad: sin barra ni %, ningún juego la mide (dueño, 09-11-2026).
      texto(doc, 'Sin %: se vive en familia y en la U.E.', M + 45, yy, { size: 6.8, color: GRIS })
      return
    }
    barra(doc, M + 45, yy - 2.3, w2 - 58, 2.8, c.pct, COLOR_CAP[c.clave].barra)
    texto(doc, c.pct === null ? (c.actividades ? 'en casa' : '-') : `${c.pct}%`, M + w2 - 3, yy, { size: 7.5, align: 'right' })
  })
  texto(doc, T.objetivo, M + 3.5, y + 30.2, { size: 6, color: GRIS, ancho: w2 - 7, interlinea: 1.15 })
  const x2 = M + w2 + 4
  caja(doc, x2, y, w2, hb)
  texto(doc, 'Antes y después (sin ayudas)', x2 + 3.5, y + 5.5, { size: 9.5, bold: true, color: VERDE_OSC })
  let yy = y + 11
  // Secundaria: la prueba de inicio de cada capacidad frente a sus dos últimas rondas.
  const filasAD = inf.nivel === 'Secundaria'
    ? inf.antesAhora.flatMap((a) => {
        const corto = /lógico/i.test(a.nombre) ? 'Lógico' : a.nombre.split(/\s+/)[0]
        return [[`${corto} inicio`, a.inicio, GRIS_INI], [`${corto} ahora`, a.ahora, VERDE]]
      })
    : inf.areas.flatMap((a) => {
        const corto = a.corto ?? (a.area === 'mat' ? 'Mat.' : 'Len.')
        return [[`${corto} inicio`, a.inicio, GRIS_INI], [`${corto} cierre`, a.cierre, VERDE]]
      })
  for (const [et, v, color] of filasAD.slice(0, 4)) {
    texto(doc, et, x2 + 3.5, yy, { size: 7.5 })
    barra(doc, x2 + 24, yy - 2.3, w2 - 37, 2.8, v, color)
    texto(doc, cuantoPct(v), x2 + w2 - 3, yy, { size: 7.5, align: 'right' })
    yy += 4.8
  }
  if (!filasAD.length) texto(doc, 'Todavía no hizo la prueba de inicio en la app.', x2 + 3.5, yy, { size: 7.5, color: GRIS })
  const subio = inf.nivel === 'Secundaria'
    ? inf.antesAhora.filter((a) => a.inicio !== null && a.ahora !== null).map((a) => ({ nombre: a.nombre, inicio: a.inicio, cierre: a.ahora }))
    : inf.areas.filter((a) => a.inicio !== null && a.cierre !== null)
  texto(
    doc,
    subio.length
      ? subio.map((a) => `${a.nombre}: ${a.cierre - a.inicio >= 0 ? 'subió' : 'bajó'} ${Math.abs(a.cierre - a.inicio)} puntos`).join('  ·  ')
      : T.sinCierre,
    x2 + 3.5,
    y + 31,
    { size: 6.8, bold: true, color: VERDE, ancho: w2 - 7, interlinea: 1.15 },
  )
  y += hb + 6
  // Cada aprendizaje.
  texto(doc, T.cadaUno, M, y, { size: 10.5, bold: true, color: VERDE_OSC })
  y += 4.5
  // Leyenda.
  let lx = M
  for (const [c, t] of [
    [VERDE, 'Solo'],
    [SOL, 'Con ayuda'],
    [ROJO, 'No le salió'],
  ]) {
    doc.setFillColor(...c)
    doc.rect(lx, y - 2.2, 2.4, 2.4, 'F')
    texto(doc, t, lx + 3.2, y, { size: 7, color: GRIS })
    lx += doc.getTextWidth(t) + 8
  }
  escalon(doc, lx + 4, y, 'OK')
  texto(doc, `Escalón: Le cuesta · Va avanzando · Ya lo hace · ${T.superado}`, lx + 22, y, { size: 7, color: GRIS })
  y += 3.5
  // Secundaria: nombres cortos y hasta dos capacidades del nivel por fila.
  const anchoApr = inf.nivel === 'Secundaria' ? 60 : 92
  const cx = { apr: M + 1, cap: M + anchoApr + 4, esc: M + 122, res: M + 142, pct: W - M - 1 }
  doc.setDrawColor(...LINEA)
  texto(doc, T.unidad, cx.apr, y + 3, { size: 7, bold: true, color: GRIS })
  texto(doc, 'Aporta a', cx.cap, y + 3, { size: 7, bold: true, color: GRIS })
  texto(doc, 'Escalón', cx.esc, y + 3, { size: 7, bold: true, color: GRIS })
  texto(doc, 'Respuestas en los juegos', cx.res, y + 3, { size: 7, bold: true, color: GRIS })
  texto(doc, 'Solo', cx.pct, y + 3, { size: 7, bold: true, color: GRIS, align: 'right' })
  y += 4.5
  doc.line(M, y, W - M, y)
  const H = doc.internal.pageSize.getHeight()
  const libre = H - 13 - y
  const filasArea = inf.areas.length
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(7.6)
  // Cada medida fija su letra: dentro del bucle, las pastillas dejan otra puesta.
  const lineasDe = (f) => {
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(7.6)
    return doc.splitTextToSize(f.texto, anchoApr).slice(0, 2)
  }
  // El criterio de la capacidad, chico y en gris debajo del nombre (Secundaria).
  const detalleDe = (f) => {
    if (!f.detalle) return []
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(6.4)
    return doc.splitTextToSize(f.detalle, anchoApr).slice(0, 3)
  }
  const extra = inf.filas.reduce((s, f) => s + (lineasDe(f).length - 1) * 3 + detalleDe(f).length * 2.6, 0)
  // Secundaria: sus 5 filas crecen hasta llenar la hoja, dejando lugar al
  // cuadro de la valoración (más abajo).
  const reservado = inf.nivel === 'Secundaria' ? HV + 5 : 0
  const altoMax = inf.nivel === 'Secundaria' ? 12 : 7.2
  const alto = Math.min(altoMax, Math.max(4.8, (libre - reservado - extra) / (inf.filas.length + filasArea)))
  for (const area of inf.areas) {
    doc.setFillColor(...VERDE_SUAVE)
    doc.rect(M, y, W - 2 * M, alto, 'F')
    texto(doc, `${area.nombre} ${inf.curso.match(/^\S+/)?.[0] ?? ''}`, cx.apr, y + alto / 2 + 1.2, { size: 7.8, bold: true, color: VERDE_OSC })
    y += alto
    for (const f of inf.filas.filter((x) => x.area === area.area)) {
      const ls = lineasDe(f)
      const dl = detalleDe(f)
      const af = alto + (ls.length - 1) * 3 + dl.length * 2.6
      const my = y + af / 2 + 1.1
      if (dl.length) {
        const y0 = y + (af - (ls.length * 3 + dl.length * 2.6)) / 2 + 2.6
        texto(doc, ls, cx.apr, y0, { size: 7.6, bold: true, interlinea: 1.1 })
        texto(doc, dl, cx.apr, y0 + ls.length * 3 + 0.4, { size: 6.4, color: GRIS, interlinea: 1.1 })
      } else texto(doc, ls, cx.apr, my - (ls.length - 1) * 1.5, { size: 7.6, interlinea: 1.1 })
      if (f.caps?.length > 1) {
        let px = cx.cap
        for (const c of f.caps) px += pastilla(doc, COLOR_CORTO[c] ?? c, px, my, c) + 1.2
      } else pastilla(doc, f.etiqueta, cx.cap, my, f.cap)
      if (f.rondas) {
        escalon(doc, cx.esc, my, f.nivel)
        const t = f.solo + f.ayuda + f.no
        const wr = cx.pct - cx.res - 12
        let rx = cx.res
        for (const [n, c] of [
          [f.solo, VERDE],
          [f.ayuda, SOL],
          [f.no, ROJO],
        ]) {
          const w = (wr * n) / t
          if (w > 0) {
            doc.setFillColor(...c)
            doc.rect(rx, my - 2.6, w, 2.8, 'F')
          }
          rx += w
        }
        texto(doc, `${f.pct}%`, cx.pct, my, { size: 7.6, align: 'right' })
      } else if (f.actividades) {
        escalon(doc, cx.esc, my, f.nivel)
        const det = [['Lo hicimos', f.casa.si], ['Le costó', f.casa.costo], ['No pudimos', f.casa.no]].filter(([, n]) => n).map(([t, n]) => `${t} ${n}`).join(' · ')
        texto(doc, `En casa: ${f.actividades} (${det})`, cx.res, my, { size: 7, bold: true, color: GRIS })
      } else {
        texto(doc, 'Todavía no empezó', cx.esc, my, { size: 7, color: GRIS })
      }
      y += af
      doc.line(M, y, W - M, y)
    }
  }
  // Secundaria tiene 5 filas: abajo queda lugar para decir cómo lo valora la
  // Estrategia, que en Secundaria no lleva nota (Inicial / En proceso / Logrado).
  const hv = HV
  if (inf.nivel === 'Secundaria' && H - 12 - y >= hv + 4) {
    const yv = y + 5
    caja(doc, M, yv, W - 2 * M, hv, { fondo: CIELO_SUAVE, borde: null })
    texto(doc, 'Cómo lo valora la Estrategia Nacional en Secundaria (sin nota)', M + 4, yv + 6, { size: 9.5, bold: true, color: CIELO })
    const w3 = (W - 2 * M - 8) / 3
    ;[
      ['N', 'Le cuesta', 'Inicial'],
      ['P', 'Va avanzando', 'En proceso'],
      ['L', 'Ya lo hace o Superada', 'Logrado'],
    ].forEach(([n, casa, est], k) => {
      const x = M + 4 + k * w3
      escalon(doc, x, yv + 13, n)
      texto(doc, `${casa}:`, x + 18, yv + 13, { size: 7.6, color: GRIS })
      texto(doc, est, x + 19.5 + doc.getTextWidth(`${casa}:`), yv + 13, { size: 7.6, bold: true })
    })
    texto(
      doc,
      'Así se traduce el escalón de casa a la valoración de la Estrategia (DGES 2026). Es una guía para conversar con la maestra o el maestro: la valoración del curso la pone el colegio.',
      M + 4,
      yv + 19,
      { size: 7.2, color: TINTA, ancho: W - 2 * M - 8, interlinea: 1.2 },
    )
  }
  pie(doc, 'pdcfaster.com · Espacio familia', 1)
}

// ── Hoja 2 ──────────────────────────────────────────────────────────────────
function hoja2(doc, inf, img) {
  const T = textosDe(inf)
  const W = doc.internal.pageSize.getWidth()
  const H = doc.internal.pageSize.getHeight()
  const ancho = W - 2 * M
  let y = M + 6
  texto(doc, 'Su constancia', M, y, { size: 16, bold: true, color: VERDE_OSC })
  texto(doc, 'Cada círculo es un día. Practicar un poquito casi todos los días ayuda más que mucho de una sola vez.', M, y + 5.5, { size: 8.5, color: GRIS })
  // Leyenda a la derecha.
  let lx = W - M - 70
  for (const [c, t] of [
    [VERDE, 'Jugó'],
    [SOL, 'Actividad en casa'],
    [CIELO, 'Prueba'],
  ]) {
    doc.setFillColor(...c)
    doc.circle(lx + 1.2, y - 1, 1.2, 'F')
    texto(doc, t, lx + 3.4, y, { size: 7, color: GRIS })
    lx += doc.getTextWidth(t) + 8
  }
  y += 13
  // Calendarios.
  const meses = inf.calendario.length ? inf.calendario : []
  const wm = (ancho - 8) / 2
  const celda = wm / 7
  let altoCal = 0
  meses.forEach((m, k) => {
    const x0 = M + k * (wm + 8)
    texto(doc, m.titulo, x0, y, { size: 9, bold: true })
    ;['L', 'M', 'M', 'J', 'V', 'S', 'D'].forEach((d, i) =>
      texto(doc, d, x0 + i * celda + celda / 2, y + 5.5, { size: 7, bold: true, color: GRIS, align: 'center' }),
    )
    m.dias.forEach((d, i) => {
      const pos = m.empieza + i
      const cx = x0 + (pos % 7) * celda + celda / 2
      const cy = y + 10 + Math.floor(pos / 7) * (celda * 0.86)
      const r = Math.min(celda, celda * 0.78) * 0.42
      if (d.marca === 'j' || d.marca === 'c') {
        doc.setFillColor(...(d.marca === 'j' ? VERDE : SOL))
        doc.circle(cx, cy, r, 'F')
        texto(doc, d.dia, cx, cy + 1.1, { size: 7.5, bold: true, color: [255, 255, 255], align: 'center' })
      } else if (d.marca === 'p') {
        doc.setDrawColor(...CIELO)
        doc.setLineWidth(0.6)
        doc.circle(cx, cy, r, 'S')
        texto(doc, d.dia, cx, cy + 1.1, { size: 7.5, bold: true, color: CIELO, align: 'center' })
      } else texto(doc, d.dia, cx, cy + 1.1, { size: 7.5, color: GRIS, align: 'center' })
    })
    const filas = Math.ceil((m.empieza + m.dias.length) / 7)
    altoCal = Math.max(altoCal, 10 + filas * celda * 0.86)
  })
  if (!meses.length) {
    texto(doc, 'Todavía no hay días con práctica.', M, y + 4, { size: 9, color: GRIS })
    altoCal = 8
  }
  y += altoCal + 2
  // Tres números.
  const w3 = (ancho - 6) / 3
  const minis = [
    [img.racha, `${inf.racha} ${inf.racha === 1 ? 'día' : 'días'}`, 'Su racha más larga', VERDE_SUAVE],
    [img.moneda, String(inf.monedas), 'Chispas ganadas', SOL_SUAVE],
    [img.animal, `${inf.album.ganadas} de ${inf.album.total}`, T.album ?? `Láminas del álbum de ${REGIONES[inf.region].album}`, CIELO_SUAVE],
  ]
  minis.forEach(([ic, v, t, fondo], k) => {
    const x = M + k * (w3 + 3)
    caja(doc, x, y, w3, 14, { fondo, borde: null })
    if (ic) imagen(doc, ic, x + 3, y + 2.5, 9, 9)
    texto(doc, v, x + 15, y + 7, { size: 12, bold: true })
    texto(doc, t, x + 15, y + 11, { size: 6.8, color: GRIS, ancho: w3 - 17, interlinea: 1.1 })
  })
  y += 20
  // Lo de casa | errores.
  const w2 = (ancho - 6) / 2
  const x2 = M + w2 + 6
  texto(doc, 'Lo que hicieron en casa', M, y, { size: 10.5, bold: true, color: VERDE_OSC })
  texto(doc, inf.errores.length ? 'Errores que más se repitieron' : 'Consejos para la casa', x2, y, { size: 10.5, bold: true, color: VERDE_OSC })
  let yi = y + 3
  if (!inf.enCasa.length) {
    yi += texto(doc, 'Todavía no anotaron actividades en casa. Cada parada del camino tiene una: después de jugar, háganla juntos y marquen cómo les fue.', M, yi + 3, { size: 8, color: GRIS, ancho: w2 })
  }
  for (const c of inf.enCasa) {
    const h = altoTexto(doc, c.texto, 8, w2 - 6) + 6
    doc.setFillColor(255, 250, 240)
    doc.rect(M, yi, w2, h, 'F')
    doc.setFillColor(...SOL)
    doc.rect(M, yi, 0.9, h, 'F')
    texto(doc, `${fechaCorta(c.fecha)} · ${c.resultado}`, M + 3, yi + 3.6, { size: 7, bold: true, color: GRIS })
    texto(doc, c.texto, M + 3, yi + 7.2, { size: 8, ancho: w2 - 6 })
    yi += h + 2
  }
  let yd = y + 3
  const errores = inf.errores.length
    ? inf.errores.map((e) => [img.lupa, `${e.que} (${e.veces} ${e.veces === 1 ? 'vez' : 'veces'})`, e.ayuda])
    : inf.pendientes
        .slice(0, 3)
        .map((p) => [img.planta, p.texto, p.enCasa[0] ? `${p.enCasa[0].titulo}: ${p.enCasa[0].paso}` : 'Practiquen un poquito cada día en la app.'])
  for (const [ic, t, d] of errores) {
    const h = altoTexto(doc, t, 8, w2 - 15, 1.25, true) + altoTexto(doc, d, 7.6, w2 - 15) + 5
    caja(doc, x2, yd, w2, h)
    if (ic) imagen(doc, ic, x2 + 2.5, yd + 2.5, 7, 7)
    const ht = texto(doc, t, x2 + 12, yd + 4.2, { size: 8, bold: true, ancho: w2 - 15, interlinea: 1.25 })
    texto(doc, d, x2 + 12, yd + 4.6 + ht, { size: 7.6, color: [51, 67, 58], ancho: w2 - 15 })
    yd += h + 2
  }
  y = Math.max(yi, yd) + 3
  // Lo que más practicó.
  const mp = inf.masPracticado
  if (mp) {
    const t = `${mp.texto}, con ${mp.rondas} ${mp.rondas === 1 ? 'ronda' : 'rondas'}${mp.actividades ? ` y ${mp.actividades} ${mp.actividades === 1 ? 'actividad' : 'actividades'} en casa` : ''}.${
      inf.menosPracticado
        ? ` En «${inf.menosPracticado.texto.toLowerCase()}» lleva ${inf.menosPracticado.rondas + inf.menosPracticado.actividades}: con 2 o 3 rondas más por semana puede subir de escalón.`
        : ''
    }`
    const h = altoTexto(doc, t, 8.5, ancho - 8) + 10
    caja(doc, M, y, ancho, h, { fondo: SOL_SUAVE, borde: null })
    texto(doc, 'Lo que más practicó', M + 4, y + 5.5, { size: 10, bold: true, color: VERDE_OSC })
    texto(doc, t, M + 4, y + 10.5, { size: 8.5, ancho: ancho - 8 })
    y += h + 4
  }
  // Lo superado, para que el niño lo vea.
  if (inf.superados.length && y < H - 40) {
    const t = inf.superados.map((f) => f.texto).join(' · ')
    const h = altoTexto(doc, t, 8.5, ancho - 8) + 10
    caja(doc, M, y, ancho, h, { fondo: VERDE_SUAVE, borde: null })
    texto(doc, `${T.superado} (${inf.superados.length})`, M + 4, y + 5.5, { size: 10, bold: true, color: VERDE_OSC })
    texto(doc, t, M + 4, y + 10.5, { size: 8.5, ancho: ancho - 8 })
  }
  pie(doc, `${inf.nombre} · ${inf.curso}`, 2)
}

// ── Hoja 3 ──────────────────────────────────────────────────────────────────
function hoja3(doc, inf, img) {
  const T = textosDe(inf)
  const W = doc.internal.pageSize.getWidth()
  const H = doc.internal.pageSize.getHeight()
  const ancho = W - 2 * M
  let y = M + 6
  texto(doc, '¿Cómo seguir apoyando?', M, y, { size: 16, bold: true, color: VERDE_OSC })
  y += 5.5
  const n = inf.pendientes.length
  y += texto(
    doc,
    n
      ? `Para ${n === 1 ? `${T.unidades === 'capacidades' ? 'la capacidad' : 'el aprendizaje'} que` : `${T.unidades === 'capacidades' ? 'las' : 'los'} ${n} ${T.unidades} que`} todavía ${n === 1 ? 'necesita' : 'necesitan'} apoyo. En casa son actividades de la app; ${T.aula}. Los textos y dibujos de cada actividad están en la app.`
      : T.todoSuperado,
    M,
    y,
    { size: 8.5, color: GRIS, ancho },
  )
  y += 2
  if (n) {
    autoTable(doc, {
      startY: y,
      margin: { left: M, right: M },
      theme: 'plain',
      styles: { fontSize: 8, cellPadding: { top: 2, bottom: 2, left: 2, right: 2 }, textColor: TINTA, valign: 'top', lineColor: LINEA, lineWidth: { bottom: 0.3 } },
      headStyles: { fillColor: VERDE_SUAVE, textColor: VERDE_OSC, fontStyle: 'bold', fontSize: 8.5 },
      columnStyles: { 0: { cellWidth: 46, fontStyle: 'bold' }, 1: { cellWidth: 78 }, 2: { cellWidth: 'auto' } },
      head: [[T.unidad, 'En casa', 'En el aula']],
      body: inf.pendientes.map((p) => [
        `${p.texto}\n\nAporta a: ${p.etiqueta}`,
        p.enCasa.length
          ? p.enCasa.map((c) => `${c.titulo} (${c.minutos} min)\nMateriales: ${c.materiales}\n${c.paso}`).join('\n\n')
          : 'Hagan la actividad de su parada en el camino de la app y marquen cómo les fue.',
        p.enAula.length ? p.enAula.map((t) => `- ${t}.`).join('\n') : '-',
      ]),
    })
    y = doc.lastAutoTable.finalY + 5
  }
  // Para seguir creciendo.
  if (inf.crecer) {
    const h = altoTexto(doc, inf.crecer, 8.5, ancho - 8) + 10
    caja(doc, M, y, ancho, h, { fondo: CIELO_SUAVE, borde: null })
    texto(doc, 'Para seguir creciendo', M + 4, y + 5.5, { size: 10, bold: true, color: CIELO })
    texto(doc, inf.crecer, M + 4, y + 10.5, { size: 8.5, ancho: ancho - 8 })
    y += h + 5
  }
  // Para la maestra: se imprime y va con el niño.
  const lineas = [
    ['Superó en casa', inf.superados.length ? inf.superados.map((f) => f.texto).join('; ') : 'todavía ninguno.'],
    ['Necesita apoyo en el aula', inf.pendientes.length ? inf.pendientes.map((f) => f.texto).join('; ') : 'nada pendiente.'],
    [
      inf.nivel === 'Secundaria' ? 'Prueba de inicio' : 'Prueba de inicio y cierre',
      inf.nivel === 'Secundaria'
        ? inf.antesAhora.map((a) => `${a.nombre} ${cuantoPct(a.inicio)}${a.ahora !== null ? ` (ahora ${a.ahora}%)` : ''}`).join('; ') || 'todavía no la hizo.'
        : inf.areas
            .map((a) => `${a.nombre} ${cuantoPct(a.inicio)}${a.cierre !== null ? ` a ${a.cierre}%` : ' (cierre pendiente)'}`)
            .join('; '),
    ],
    ['Capacidades del nivel', inf.capacidades.filter((c) => c.pct !== null).map((c) => `${c.nombre} ${c.pct}%`).join('; ') || '-'],
  ]
  const alturas = lineas.map(([e, v]) => altoTexto(doc, `${e}: ${v}`, 8.3, ancho - 10))
  const hm = 12 + alturas.reduce((s, h) => s + h + 1.2, 0) + 26
  const yM = Math.max(y, H - 14 - hm)
  doc.setLineDashPattern([1.5, 1.2], 0)
  caja(doc, M, yM, ancho, hm, { borde: VERDE, r: 3 })
  doc.setLineDashPattern([], 0)
  texto(doc, `Para la maestra${inf.maestro ? ` · ${inf.maestro}` : ''}`, M + 5, yM + 7, { size: 10.5, bold: true, color: VERDE_OSC })
  let ly = yM + 12.5
  lineas.forEach(([e, v], k) => {
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(8.3)
    const ls = doc.splitTextToSize(`${e}: ${v}`, ancho - 10)
    doc.setTextColor(...TINTA)
    ls.forEach((l, i) => {
      if (i === 0) {
        doc.setFont('helvetica', 'bold')
        doc.text(`${e}:`, M + 5, ly)
        const we = doc.getTextWidth(`${e}: `)
        doc.setFont('helvetica', 'normal')
        doc.text(l.slice(e.length + 2), M + 5 + we, ly)
      } else doc.text(l, M + 5, ly + i * 3.9)
    })
    ly += alturas[k] + 1.2
  })
  texto(doc, 'Comentario de la familia:', M + 5, ly + 3, { size: 8.3, bold: true })
  doc.setDrawColor(...GRIS)
  doc.setLineWidth(0.25)
  doc.line(M + 42, ly + 3.3, W - M - 5, ly + 3.3)
  const yf = yM + hm - 6
  const wf = (ancho - 30) / 2
  doc.setDrawColor(...TINTA)
  doc.line(M + 10, yf, M + 10 + wf, yf)
  doc.line(W - M - 10 - wf, yf, W - M - 10, yf)
  texto(doc, 'Firma de la mamá, papá o tutor', M + 10 + wf / 2, yf + 3.5, { size: 7, color: GRIS, align: 'center' })
  texto(doc, 'Firma de la maestra o maestro', W - M - 10 - wf / 2, yf + 3.5, { size: 7, color: GRIS, align: 'center' })
  pie(doc, `Generado el ${fechaLarga(inf.hoy)} con lo que hizo en el Espacio familia. No es una nota oficial del curso.`, 3)
  void img
}

/** El PDF del informe: un jsPDF listo para `save()` o `output('blob')`. */
export function crearInformeFamiliaPdf(inf, imagenes = {}) {
  const doc = new jsPDF({ unit: 'mm', format: 'letter' })
  hoja1(doc, inf, imagenes)
  doc.addPage()
  hoja2(doc, inf, imagenes)
  doc.addPage()
  hoja3(doc, inf, imagenes)
  return doc
}

/** «informe-juan-choque-2026-11-20.pdf» */
export function nombreArchivoInforme(inf) {
  const base = String(inf.nombre || 'hijo')
    .toLowerCase()
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-|-$/g, '')
  return `informe-${base || 'hijo'}-${inf.hoy}.pdf`
}
