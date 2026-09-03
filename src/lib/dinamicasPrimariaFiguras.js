/**
 * Los dibujos de las hojas de trabajo, trazados con vectores.
 *
 * POR QUÉ VECTORES Y NO IMÁGENES. Una hoja de Primaria con veinte dibujos en PNG
 * pesaría varios megas, y estas hojas se mandan por WhatsApp con datos móviles.
 * Trazadas con las primitivas de jsPDF pesan bytes, salen nítidas a cualquier
 * tamaño de impresión y no dependen de ningún archivo que pueda faltar.
 *
 * Son dibujos de contorno, a propósito: la mitad de las dinámicas se colorean.
 */

/** Polígono regular de `lados`, con la punta arriba. */
function poligono(doc, cx, cy, r, lados, estilo = 'S') {
  const puntos = []
  for (let i = 0; i < lados; i++) {
    const a = -Math.PI / 2 + (i * 2 * Math.PI) / lados
    puntos.push([cx + r * Math.cos(a), cy + r * Math.sin(a)])
  }
  const relativos = puntos.slice(1).map((p, i) => [p[0] - puntos[i][0], p[1] - puntos[i][1]])
  doc.lines(relativos, puntos[0][0], puntos[0][1], [1, 1], estilo, true)
}

/** Estrella de cinco puntas: radios alternos, que es lo que la hace estrella. */
function estrella(doc, cx, cy, r, estilo = 'S') {
  const puntos = []
  for (let i = 0; i < 10; i++) {
    const rr = i % 2 === 0 ? r : r * 0.42
    const a = -Math.PI / 2 + (i * Math.PI) / 5
    puntos.push([cx + rr * Math.cos(a), cy + rr * Math.sin(a)])
  }
  const relativos = puntos.slice(1).map((p, i) => [p[0] - puntos[i][0], p[1] - puntos[i][1]])
  doc.lines(relativos, puntos[0][0], puntos[0][1], [1, 1], estilo, true)
}

/**
 * Dibuja una figura del repertorio centrada en (cx, cy), dentro de un cuadro de
 * lado `t`. `color` es el trazo; el relleno siempre queda vacío para colorear.
 */
export function dibujarFigura(doc, nombre, cx, cy, t, opciones = {}) {
  const r = t / 2
  const trazo = opciones.color ?? [51, 65, 85]
  doc.setDrawColor(...trazo)
  doc.setLineWidth(opciones.grosor ?? 0.6)
  doc.setFillColor(255, 255, 255)

  switch (nombre) {
    case 'circulo':
      doc.circle(cx, cy, r, 'S')
      break
    case 'cuadrado':
      doc.rect(cx - r, cy - r, t, t, 'S')
      break
    case 'rectangulo':
      doc.rect(cx - r, cy - r * 0.6, t, t * 0.6, 'S')
      break
    case 'triangulo':
      doc.triangle(cx, cy - r, cx + r, cy + r * 0.8, cx - r, cy + r * 0.8, 'S')
      break
    case 'rombo':
      doc.lines(
        [
          [r, r],
          [-r, r],
          [-r, -r],
        ],
        cx,
        cy - r,
        [1, 1],
        'S',
        true,
      )
      break
    case 'pentagono':
      poligono(doc, cx, cy, r, 5)
      break
    case 'hexagono':
      poligono(doc, cx, cy, r, 6)
      break
    case 'estrella':
      estrella(doc, cx, cy, r)
      break
    case 'sol':
      doc.circle(cx, cy, r * 0.55, 'S')
      for (let i = 0; i < 8; i++) {
        const a = (i * Math.PI) / 4
        doc.line(
          cx + r * 0.72 * Math.cos(a),
          cy + r * 0.72 * Math.sin(a),
          cx + r * Math.cos(a),
          cy + r * Math.sin(a),
        )
      }
      break
    case 'luna':
      // El creciente sale de tapar un círculo con otro del color del papel.
      doc.circle(cx, cy, r * 0.85, 'S')
      doc.setDrawColor(255, 255, 255)
      doc.circle(cx + r * 0.45, cy - r * 0.15, r * 0.8, 'FD')
      break
    case 'nube':
      doc.circle(cx - r * 0.45, cy + r * 0.1, r * 0.4, 'S')
      doc.circle(cx, cy - r * 0.15, r * 0.5, 'S')
      doc.circle(cx + r * 0.5, cy + r * 0.1, r * 0.38, 'S')
      doc.line(cx - r * 0.85, cy + r * 0.5, cx + r * 0.85, cy + r * 0.5)
      break
    case 'gota':
      doc.circle(cx, cy + r * 0.25, r * 0.6, 'S')
      doc.triangle(cx, cy - r, cx + r * 0.5, cy + r * 0.3, cx - r * 0.5, cy + r * 0.3, 'S')
      break
    case 'arbol':
      doc.rect(cx - r * 0.15, cy + r * 0.2, r * 0.3, r * 0.8, 'S')
      doc.circle(cx, cy - r * 0.25, r * 0.65, 'S')
      break
    case 'flor':
      for (let i = 0; i < 5; i++) {
        const a = -Math.PI / 2 + (i * 2 * Math.PI) / 5
        doc.circle(cx + r * 0.5 * Math.cos(a), cy - r * 0.2 + r * 0.5 * Math.sin(a), r * 0.32, 'S')
      }
      doc.circle(cx, cy - r * 0.2, r * 0.22, 'S')
      doc.line(cx, cy + r * 0.3, cx, cy + r)
      break
    case 'hoja':
      doc.ellipse(cx, cy - r * 0.15, r * 0.5, r * 0.7, 'S')
      doc.line(cx, cy + r * 0.5, cx, cy + r)
      break
    case 'pez':
      doc.ellipse(cx + r * 0.15, cy, r * 0.65, r * 0.42, 'S')
      doc.triangle(cx - r * 0.5, cy, cx - r, cy - r * 0.45, cx - r, cy + r * 0.45, 'S')
      doc.circle(cx + r * 0.5, cy - r * 0.1, r * 0.07, 'F')
      break
    case 'mariposa':
      doc.ellipse(cx - r * 0.45, cy - r * 0.3, r * 0.4, r * 0.35, 'S')
      doc.ellipse(cx + r * 0.45, cy - r * 0.3, r * 0.4, r * 0.35, 'S')
      doc.ellipse(cx - r * 0.4, cy + r * 0.35, r * 0.32, r * 0.3, 'S')
      doc.ellipse(cx + r * 0.4, cy + r * 0.35, r * 0.32, r * 0.3, 'S')
      doc.line(cx, cy - r * 0.7, cx, cy + r * 0.7)
      break
    case 'casa':
      doc.rect(cx - r * 0.7, cy - r * 0.1, r * 1.4, r, 'S')
      doc.triangle(cx, cy - r, cx + r * 0.85, cy - r * 0.1, cx - r * 0.85, cy - r * 0.1, 'S')
      doc.rect(cx - r * 0.2, cy + r * 0.35, r * 0.4, r * 0.55, 'S')
      break
    case 'pelota':
      doc.circle(cx, cy, r * 0.8, 'S')
      doc.line(cx - r * 0.8, cy, cx + r * 0.8, cy)
      doc.ellipse(cx, cy, r * 0.3, r * 0.8, 'S')
      break
    case 'llave':
      doc.circle(cx - r * 0.5, cy, r * 0.35, 'S')
      doc.line(cx - r * 0.15, cy, cx + r * 0.85, cy)
      doc.line(cx + r * 0.5, cy, cx + r * 0.5, cy + r * 0.35)
      doc.line(cx + r * 0.8, cy, cx + r * 0.8, cy + r * 0.35)
      break
    case 'taza':
      doc.roundedRect(cx - r * 0.6, cy - r * 0.5, r * 1.1, r * 1.1, 1, 1, 'S')
      doc.circle(cx + r * 0.72, cy, r * 0.28, 'S')
      break
    case 'corazon':
      doc.circle(cx - r * 0.35, cy - r * 0.25, r * 0.4, 'S')
      doc.circle(cx + r * 0.35, cy - r * 0.25, r * 0.4, 'S')
      doc.triangle(cx - r * 0.72, cy - r * 0.05, cx + r * 0.72, cy - r * 0.05, cx, cy + r * 0.85, 'S')
      break
    case 'mano':
      doc.roundedRect(cx - r * 0.5, cy - r * 0.1, r, r * 0.9, 1.2, 1.2, 'S')
      for (let i = 0; i < 4; i++) {
        const x = cx - r * 0.42 + i * r * 0.28
        doc.roundedRect(x, cy - r * 0.75, r * 0.18, r * 0.7, 1, 1, 'S')
      }
      doc.roundedRect(cx - r * 0.85, cy + r * 0.1, r * 0.4, r * 0.18, 1, 1, 'S')
      break
    case 'montana':
      doc.triangle(cx - r * 0.2, cy - r * 0.9, cx + r * 0.9, cy + r * 0.7, cx - r * 1, cy + r * 0.7, 'S')
      doc.triangle(cx + r * 0.5, cy - r * 0.35, cx + r, cy + r * 0.7, cx, cy + r * 0.7, 'S')
      break
    default:
      // Nunca debería llegar aquí: si llegara, un cuadro vacío es preferible a
      // una hoja rota, y en la impresión se nota que falta un dibujo.
      doc.setLineDashPattern([1, 1], 0)
      doc.rect(cx - r, cy - r, t, t, 'S')
      doc.setLineDashPattern([], 0)
  }
  doc.setLineDashPattern([], 0)
}

/** Los puntos que se cuentan: hasta 9, en filas de tres. */
export function dibujarPuntos(doc, cantidad, cx, cy, t, color = [51, 65, 85]) {
  const n = Math.max(1, Math.min(9, cantidad))
  const filas = Math.ceil(n / 3)
  const paso = t / 3.2
  doc.setFillColor(...color)
  for (let i = 0; i < n; i++) {
    const f = Math.floor(i / 3)
    const c = i % 3
    const anchoFila = (Math.min(3, n - f * 3) - 1) * paso
    doc.circle(cx - anchoFila / 2 + c * paso, cy - ((filas - 1) * paso) / 2 + f * paso, paso * 0.26, 'F')
  }
}

/**
 * Una figura partida en `partes`, con `pintar` de ellas sombreadas. Es la
 * dinámica de fracciones: lo que se ve es lo que se nombra.
 */
export function dibujarFraccion(doc, { partes, pintar, forma }, cx, cy, t, opciones = {}) {
  const r = t / 2
  const relleno = opciones.relleno ?? [147, 197, 253]
  const trazo = opciones.color ?? [51, 65, 85]
  const pintadas = opciones.vacia ? 0 : pintar
  doc.setDrawColor(...trazo)
  doc.setLineWidth(0.6)

  if (forma === 'circulo') {
    // Los sectores se aproximan con triángulos finos: jsPDF no traza arcos
    // rellenos, y a este tamaño la diferencia no se ve impresa.
    for (let i = 0; i < partes; i++) {
      const a0 = -Math.PI / 2 + (i * 2 * Math.PI) / partes
      const a1 = -Math.PI / 2 + ((i + 1) * 2 * Math.PI) / partes
      if (i < pintadas) {
        doc.setFillColor(...relleno)
        const pasos = 8
        for (let k = 0; k < pasos; k++) {
          const b0 = a0 + ((a1 - a0) * k) / pasos
          const b1 = a0 + ((a1 - a0) * (k + 1)) / pasos
          doc.triangle(
            cx,
            cy,
            cx + r * Math.cos(b0),
            cy + r * Math.sin(b0),
            cx + r * Math.cos(b1),
            cy + r * Math.sin(b1),
            'F',
          )
        }
      }
      doc.line(cx, cy, cx + r * Math.cos(a0), cy + r * Math.sin(a0))
    }
    doc.circle(cx, cy, r, 'S')
    return
  }

  const ancho = t * 1.4
  const alto = t * 0.55
  const paso = ancho / partes
  for (let i = 0; i < partes; i++) {
    const x = cx - ancho / 2 + i * paso
    if (i < pintadas) {
      doc.setFillColor(...relleno)
      doc.rect(x, cy - alto / 2, paso, alto, 'F')
    }
    doc.rect(x, cy - alto / 2, paso, alto, 'S')
  }
}
