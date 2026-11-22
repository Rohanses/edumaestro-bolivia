import { glosarioDe } from './glosario.js'
import {
  armarCrucigrama,
  armarLaberinto,
  armarSopa,
  conHuecos,
  mezclar,
  pasatiempoDeLaClase,
  puntosDeFigura,
} from './pasatiempos.js'
import {
  arco,
  balon,
  balonBasquet,
  balonFutbol,
  balonVoley,
  escena,
  medalla,
  SIN_PERSONA,
  tijeras,
  trofeo,
} from './dibujos.js'

/**
 * La página «¡Juego y aprendo!» de cada clase (pedido del usuario, 05-10-2026):
 * arriba un dibujo grande del deporte para colorear y abajo un pasatiempo con
 * las palabras de ese deporte —crucigrama, laberinto, une con flechas, recorta
 * la medalla, completa la palabra, une los puntos o sopa de letras—, que rota
 * de clase en clase para que el mes no repita.
 *
 * Va al REVERSO de la página de la clase: impreso a doble cara, cada clase
 * sigue siendo una sola hoja.
 */

export const M = 16
const NEGRO = [20, 24, 32]
const GRIS = [95, 105, 120]
const LINEA = [150, 158, 168]

/** Un tono más claro del color del deporte, para fondos. */
export const claro = (c, t = 0.86) => c.map((v) => Math.round(v + (255 - v) * t))

/** El rótulo de una actividad: un círculo con el número y el nombre en color. */
export function rotuloActividad(doc, n, texto, x, y, color) {
  doc.setFillColor(...color)
  doc.circle(x + 3.6, y - 1.3, 3.6, 'F')
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(10)
  doc.setTextColor(255, 255, 255)
  doc.text(String(n), x + 3.6, y, { align: 'center' })
  doc.setFontSize(12.5)
  doc.setTextColor(...color)
  doc.text(texto, x + 9.5, y)
}

function consigna(doc, texto, x, y, w) {
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(10.5)
  doc.setTextColor(...NEGRO)
  const lineas = doc.splitTextToSize(texto, w)
  doc.text(lineas, x, y)
  return y + lineas.length * 5
}

/** Las palabras de una clase: el glosario rota para que cada clase traiga otras. */
export function palabrasDeLaClase(glosario, numero = 1, cuantas = 7) {
  const lista = glosario.palabras
  const desde = ((Math.max(1, Number(numero) || 1) - 1) * 3) % lista.length
  return Array.from(
    { length: Math.min(cuantas, lista.length) },
    (_, i) => lista[(desde + i) % lista.length],
  )
}

const semillaDe = (guia, clase) => `${guia?.id ?? 'guia'}-${clase?.numero ?? 1}`

// ── Los pasatiempos ─────────────────────────────────────────────────────────

export const PASATIEMPOS = {
  crucigrama: {
    nombre: 'Crucigrama',
    consigna: 'Lee las pistas y escribe una letra en cada casilla.',
    armar: (glosario, clase, guia) =>
      armarCrucigrama(
        palabrasDeLaClase(glosario, clase?.numero, 8).map((p) => ({
          palabra: p.palabra,
          pista: p.pista,
        })),
        { maximo: 6, tope: 12, semilla: semillaDe(guia, clase) },
      ),
    dibujar(doc, { glosario, clase, guia, color }, x, y, w, h) {
      const c = this.armar(glosario, clase, guia)
      const anchoGrilla = w * 0.5
      const celda = Math.min(9, anchoGrilla / c.columnas, h / c.filas)
      const gx = x + (anchoGrilla - c.columnas * celda) / 2
      const gy = y + (h - c.filas * celda) / 2
      doc.setDrawColor(...NEGRO)
      doc.setLineWidth(0.4)
      for (const clave of c.celdas.keys()) {
        const [f, col] = clave.split(',').map(Number)
        doc.setFillColor(255, 255, 255)
        doc.rect(gx + col * celda, gy + f * celda, celda, celda, 'FD')
      }
      doc.setFont('helvetica', 'bold')
      doc.setFontSize(6.5)
      doc.setTextColor(...color)
      const numerados = new Set()
      for (const e of c.entradas) {
        const k = `${e.fila},${e.col}`
        if (numerados.has(k)) continue
        numerados.add(k)
        doc.text(String(e.numero), gx + e.col * celda + 0.8, gy + e.fila * celda + 2.6)
      }
      // Las pistas, en dos grupos: así se encuentra rápido la que toca.
      let yy = y + 3
      const xp = x + anchoGrilla + 6
      const wp = w - anchoGrilla - 6
      for (const [dir, rotulo] of [
        ['h', 'Horizontales  →'],
        ['v', 'Verticales  ↓'],
      ]) {
        const lista = c.entradas.filter((e) => e.dir === dir)
        if (!lista.length) continue
        doc.setFont('helvetica', 'bold')
        doc.setFontSize(10)
        doc.setTextColor(...color)
        doc.text(rotulo.replace('→', '').replace('↓', ''), xp, yy)
        yy += 5.5
        doc.setFontSize(9.5)
        doc.setTextColor(...NEGRO)
        for (const e of lista) {
          const lineas = doc.splitTextToSize(`${e.numero}. ${e.pista}`, wp)
          doc.setFont('helvetica', 'normal')
          doc.text(lineas, xp, yy)
          yy += lineas.length * 4.6 + 1
        }
        yy += 3
      }
    },
    respuestas(glosario, clase, guia) {
      const c = this.armar(glosario, clase, guia)
      // En una línea: la guía se lee de pie y seis renglones para seis palabras sobran.
      return [
        c.entradas
          .map((e) => `${e.numero} ${e.dir === 'h' ? 'horiz.' : 'vert.'} ${e.palabra}`)
          .join(' · '),
      ]
    },
  },

  laberinto: {
    nombre: 'Laberinto',
    consigna: 'Lleva el balón desde la salida hasta la llegada sin cruzar ninguna pared.',
    dibujar(doc, { guia, clase, color, glosario }, x, y, w, h) {
      const cols = 15
      const filas = 9
      const celda = Math.min((w - 36) / cols, (h - 12) / filas)
      const lx = x + (w - cols * celda) / 2
      const ly = y + 10
      const muros = armarLaberinto(cols, filas, semillaDe(guia, clase))
      doc.setFillColor(...claro(color, 0.9))
      doc.rect(lx, ly, cols * celda, filas * celda, 'F')
      doc.setDrawColor(...NEGRO)
      doc.setLineWidth(0.8)
      muros.forEach((fila, f) =>
        fila.forEach((m, c) => {
          const x0 = lx + c * celda
          const y0 = ly + f * celda
          // La entrada (arriba a la izquierda) y la salida (abajo a la derecha) quedan abiertas.
          if (m.n && !(f === 0 && c === 0)) doc.line(x0, y0, x0 + celda, y0)
          if (m.o) doc.line(x0, y0, x0, y0 + celda)
          if (f === filas - 1 && m.s) doc.line(x0, y0 + celda, x0 + celda, y0 + celda)
          if (c === cols - 1 && m.e && f !== filas - 1)
            doc.line(x0 + celda, y0, x0 + celda, y0 + celda)
        }),
      )
      const icono =
        {
          futbol: balonFutbol,
          voleibol: balonVoley,
          baloncesto: balonBasquet,
        }[glosario.dibujo] ?? balon
      icono(doc, lx + celda / 2, ly - 6, 4.2)
      doc.setFont('helvetica', 'bold')
      doc.setFontSize(9)
      doc.setTextColor(...color)
      doc.text('Salida', lx + celda + 3, ly - 4.5)
      const fx = lx + cols * celda + 3
      const fy = ly + (filas - 1) * celda
      if (glosario.dibujo === 'futbol' || glosario.dibujo === 'balonmano') arco(doc, fx, fy, 14, 9)
      else trofeo(doc, fx + 7, fy + celda, 12)
      doc.setTextColor(...color)
      doc.text('Llegada', fx + 7, fy - 6, { align: 'center' })
    },
  },

  unir: {
    nombre: 'Une con flechas',
    consigna:
      'Une cada palabra con lo que significa. Usa una regla y un color distinto para cada una.',
    armar(glosario, clase, guia, cuantas = 5) {
      const pares = palabrasDeLaClase(glosario, clase?.numero, cuantas)
      const derecha = mezclar(pares, semillaDe(guia, clase))
      return { pares, derecha }
    },
    dibujar(doc, { glosario, clase, guia, color }, x, y, w, h, cuantas = 5) {
      const { pares, derecha } = this.armar(glosario, clase, guia, cuantas)
      const paso = Math.min(20, h / pares.length)
      const anchoIzq = 44
      const xd = x + w * 0.5
      pares.forEach((par, i) => {
        const yy = y + i * paso + 4
        doc.setFillColor(...claro(color))
        doc.setDrawColor(...color)
        doc.setLineWidth(0.5)
        doc.roundedRect(x, yy - 5, anchoIzq, 9, 2, 2, 'FD')
        doc.setFont('helvetica', 'bold')
        doc.setFontSize(11)
        doc.setTextColor(...NEGRO)
        doc.text(`${i + 1}. ${par.muestra}`, x + 3, yy + 1)
        doc.setFillColor(...NEGRO)
        doc.circle(x + anchoIzq + 4, yy - 0.5, 1.3, 'F')
        const d = derecha[i]
        doc.circle(xd, yy - 0.5, 1.3, 'F')
        doc.setFont('helvetica', 'normal')
        doc.setFontSize(10)
        doc.text(
          doc.splitTextToSize(`${String.fromCharCode(97 + i)}) ${d.pista}`, w * 0.5 - 6),
          xd + 4,
          yy,
        )
      })
    },
    respuestas(glosario, clase, guia, cuantas = 5) {
      const { pares, derecha } = this.armar(glosario, clase, guia, cuantas)
      return [
        pares.map((p, i) => `${i + 1}-${String.fromCharCode(97 + derecha.indexOf(p))}`).join(' · '),
      ]
    },
  },

  recortar: {
    nombre: 'Recorta tu medalla',
    consigna:
      'Escribe lo que lograste hoy, colorea tu medalla y tu banderín, recórtalos por la línea punteada y pégalos en tu cuaderno.',
    dibujar(doc, { guia, color, glosario }, x, y, w, h) {
      const corte = (x0, y0, ww, hh) => {
        doc.setDrawColor(...NEGRO)
        doc.setLineWidth(0.5)
        doc.setLineDashPattern([2.2, 1.6], 0)
        doc.roundedRect(x0, y0, ww, hh, 3, 3, 'S')
        doc.setLineDashPattern([], 0)
        tijeras(doc, x0 - 1, y0 + 8)
      }
      // La medalla.
      const mw = w * 0.55
      corte(x + 4, y, mw, h)
      const r = Math.min(mw * 0.25, (h * 0.55 - 6) / 2.4)
      medalla(doc, x + 4 + mw / 2, y + h * 0.55, r)
      doc.setFont('helvetica', 'bold')
      doc.setFontSize(10)
      doc.setTextColor(...color)
      doc.text('¡LO LOGRÉ!', x + 4 + mw / 2, y + h * 0.55 + r + 6, { align: 'center' })
      doc.setDrawColor(...LINEA)
      doc.setLineWidth(0.3)
      doc.line(x + 12, y + h - 6, x + mw - 4, y + h - 6)
      // El banderín del deporte.
      const bx = x + mw + 12
      const bw = w - mw - 14
      corte(bx, y, bw, h)
      doc.setDrawColor(...NEGRO)
      doc.setLineWidth(0.6)
      doc.setFillColor(255, 255, 255)
      doc.rect(bx + 6, y + 8, 1.6, h - 14, 'FD')
      doc.triangle(
        bx + 7.6,
        y + 8,
        bx + bw - 5,
        y + 8 + (h - 30) / 2,
        bx + 7.6,
        y + 8 + (h - 30),
        'FD',
      )
      doc.setFont('helvetica', 'bold')
      doc.setFontSize(11)
      doc.setTextColor(...NEGRO)
      doc.text(
        doc.splitTextToSize(
          (guia?.familia ?? glosario.palabras[0].muestra).toUpperCase(),
          bw * 0.45,
        ),
        bx + 10,
        y + 8 + (h - 30) / 2 + 1.5,
      )
    },
  },

  completar: {
    nombre: 'Completa la palabra',
    consigna: 'Lee la pista y escribe las letras que faltan.',
    armar: (glosario, clase, guia, cuantas = 6) =>
      palabrasDeLaClase(glosario, (clase?.numero ?? 1) + 1, cuantas).map((p) => ({
        ...p,
        letras: conHuecos(p.palabra, semillaDe(guia, clase)),
      })),
    dibujar(doc, { glosario, clase, guia, color }, x, y, w, h, cuantas = 6) {
      const lista = this.armar(glosario, clase, guia, cuantas)
      const colAncho = w / 2
      const paso = Math.min(26, h / Math.ceil(lista.length / 2))
      lista.forEach((p, i) => {
        const cx = x + (i % 2) * colAncho
        const cy = y + Math.floor(i / 2) * paso
        doc.setFont('helvetica', 'normal')
        doc.setFontSize(9)
        doc.setTextColor(...GRIS)
        doc.text(doc.splitTextToSize(p.pista, colAncho - 6), cx, cy + 3)
        const lado = Math.min(7.5, (colAncho - 6) / p.letras.length)
        p.letras.forEach((l, k) => {
          const lx = cx + k * lado
          const ly = cy + 9
          doc.setDrawColor(...(l.oculta ? color : LINEA))
          doc.setLineWidth(l.oculta ? 0.6 : 0.3)
          doc.setFillColor(...(l.oculta ? [255, 255, 255] : claro(color, 0.9)))
          doc.rect(lx, ly, lado, lado, 'FD')
          if (!l.oculta) {
            doc.setFont('helvetica', 'bold')
            doc.setFontSize(11)
            doc.setTextColor(...NEGRO)
            doc.text(l.letra, lx + lado / 2, ly + lado / 2 + 1.6, { align: 'center' })
          }
        })
      })
    },
    respuestas(glosario, clase, guia, cuantas = 6) {
      return [
        this.armar(glosario, clase, guia, cuantas)
          .map((p) => p.palabra)
          .join(' · '),
      ]
    },
  },

  puntos: {
    nombre: 'Une los puntos',
    consigna:
      'Une los puntos en orden, del 1 al último, y vuelve al 1. Después colorea lo que apareció.',
    dibujar(doc, { glosario, color }, x, y, w, h) {
      const lado = Math.min(w * 0.7, h)
      const ox = x + (w - lado) / 2
      // Con pocos puntos la figura se adivina sin unirlos: uno más en medio de cada lado.
      const base = puntosDeFigura(glosario.puntos)
      const puntos =
        base.length >= 14
          ? base
          : base.flatMap((pt, i) => {
              const sig = base[(i + 1) % base.length]
              return [pt, [(pt[0] + sig[0]) / 2, (pt[1] + sig[1]) / 2]]
            })
      puntos.forEach(([px, py], i) => {
        const cx = ox + px * lado
        const cy = y + py * lado
        doc.setFillColor(...(i === 0 ? color : NEGRO))
        doc.circle(cx, cy, i === 0 ? 1.5 : 1.05, 'F')
        doc.setFont('helvetica', i === 0 ? 'bold' : 'normal')
        doc.setFontSize(i === 0 ? 10 : 8.5)
        doc.setTextColor(...(i === 0 ? color : NEGRO))
        // El número afuera de la figura, para que no tape la línea.
        const dx = px - 0.5
        const dy = py - 0.5
        const n = Math.hypot(dx, dy) || 1
        doc.text(String(i + 1), cx + (dx / n) * 4, cy + (dy / n) * 4 + 1.2, { align: 'center' })
      })
    },
  },

  sopa: {
    nombre: 'Sopa de letras',
    consigna: 'Busca las palabras y enciérralas con un color.',
    dibujar(doc, { glosario, clase, guia, color }, x, y, w, h) {
      const lado = 12
      const celda = Math.min(8, h / lado)
      const palabras = palabrasDeLaClase(glosario, clase?.numero, 8).map((p) => p.palabra)
      const { grilla, colocadas } = armarSopa(palabras, lado, semillaDe(guia, clase))
      doc.setFillColor(...claro(color, 0.92))
      doc.setDrawColor(...color)
      doc.setLineWidth(0.6)
      doc.roundedRect(x, y, lado * celda, lado * celda, 2, 2, 'FD')
      doc.setFont('courier', 'bold')
      doc.setFontSize(12)
      doc.setTextColor(...NEGRO)
      grilla.forEach((fila, i) =>
        fila.forEach((letra, j) =>
          doc.text(letra, x + j * celda + celda / 2, y + i * celda + celda / 2 + 1.6, {
            align: 'center',
          }),
        ),
      )
      const xl = x + lado * celda + 10
      doc.setFont('helvetica', 'bold')
      doc.setFontSize(10)
      doc.setTextColor(...color)
      doc.text('Palabras:', xl, y + 5)
      doc.setFont('helvetica', 'normal')
      doc.setTextColor(...NEGRO)
      colocadas.forEach((p, k) => {
        doc.setDrawColor(...NEGRO)
        doc.setLineWidth(0.3)
        doc.rect(xl, y + 10 + k * 8, 4, 4)
        doc.text(p, xl + 7, y + 13.3 + k * 8)
      })
    },
  },
}

export const NOMBRES_PASATIEMPO = Object.fromEntries(
  Object.entries(PASATIEMPOS).map(([k, v]) => [k, v.nombre]),
)

/** El pasatiempo que acompaña la página de la clase: uno que no sea el del reverso. */
export const complementoDeLaClase = (guia, clase) =>
  pasatiempoDeLaClase(guia, clase?.numero) === 'completar' ? 'unir' : 'completar'

/**
 * Dibuja un pasatiempo compacto en el espacio libre de la página de la clase.
 * Devuelve false si no entra.
 */
export function complementoEnPagina(doc, { guia, clase, color }, y, hasta) {
  const tipo = complementoDeLaClase(guia, clase)
  const alto = tipo === 'unir' ? 4 * 15 + 18 : 2 * 24 + 18
  if (hasta - y < alto) return false
  const ancho = doc.internal.pageSize.getWidth() - 2 * M
  rotuloActividad(doc, '+', `¡Y algo más! ${PASATIEMPOS[tipo].nombre}`, M, y + 6, color)
  const yy = consigna(doc, PASATIEMPOS[tipo].consigna, M, y + 13, ancho)
  const ctx = {
    glosario: glosarioDe(guia),
    guia,
    clase: { ...clase, numero: (clase?.numero ?? 1) + 5 },
    color,
  }
  if (tipo === 'unir') PASATIEMPOS.unir.dibujar(doc, ctx, M, yy + 2, ancho, 4 * 15, 4)
  else PASATIEMPOS.completar.dibujar(doc, ctx, M, yy + 2, ancho, 2 * 24, 4)
  return true
}

/** Las respuestas del complemento de la página de la clase, para la guía. */
export function respuestasComplemento(guia, clase) {
  const tipo = complementoDeLaClase(guia, clase)
  const ctx = [glosarioDe(guia), { ...clase, numero: (clase?.numero ?? 1) + 5 }, guia]
  return PASATIEMPOS[tipo].respuestas(...ctx, 4)
}

/** Las respuestas de la página «¡Juego y aprendo!» de una clase (para la guía del maestro). */
export function respuestasDeJuegos(guia, clase) {
  const tipo = pasatiempoDeLaClase(guia, clase?.numero)
  const p = PASATIEMPOS[tipo]
  const lineas = p.respuestas ? p.respuestas(glosarioDe(guia), clase, guia) : []
  return { tipo, nombre: p.nombre, lineas }
}

/** La página entera, en un PDF ya abierto (con la página nueva ya agregada). */
export function paginaJuegos(doc, { clase, guia, pie, cabecera, revisado }) {
  const glosario = glosarioDe(guia)
  const color = glosario.color
  const ancho = doc.internal.pageSize.getWidth()
  const alto = doc.internal.pageSize.getHeight()
  const util = ancho - 2 * M
  cabecera(doc, { izquierda: pie, derecha: `Clase ${clase.numero} · reverso` })

  // La franja del título, en el color del deporte.
  doc.setFillColor(...color)
  doc.roundedRect(M, M - 1, util, 12, 3, 3, 'F')
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(16)
  doc.setTextColor(255, 255, 255)
  doc.text('¡Juego y aprendo!', M + 5, M + 7)
  doc.setFontSize(10)
  doc.text(`${guia?.familia ?? ''} · Clase ${clase.numero}`, M + util - 5, M + 7, {
    align: 'right',
  })

  // 1. Colorear.
  let y = M + 21
  rotuloActividad(doc, 1, 'Colorea el dibujo', M, y, color)
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(9.5)
  doc.setTextColor(...GRIS)
  doc.text(
    SIN_PERSONA.has(glosario.dibujo)
      ? 'Pinta todo lo que ves, con muchos colores.'
      : 'Escribe tu número en la camiseta y pinta todo lo que ves.',
    M + util,
    y,
    { align: 'right' },
  )
  y += 4
  const altoDibujo = 92
  doc.setDrawColor(...color)
  doc.setLineWidth(0.8)
  doc.setLineDashPattern([3, 2], 0)
  doc.roundedRect(M, y, util, altoDibujo, 4, 4, 'S')
  doc.setLineDashPattern([], 0)
  escena(doc, glosario.dibujo, M + 4, y + 3, util - 8, altoDibujo - 5)

  // 2. El pasatiempo de la clase.
  y += altoDibujo + 10
  const tipo = pasatiempoDeLaClase(guia, clase.numero)
  const p = PASATIEMPOS[tipo]
  rotuloActividad(doc, 2, p.nombre, M, y, color)
  y = consigna(doc, p.consigna, M, y + 7, util) + 3
  const limite = alto - M - 14
  p.dibujar(doc, { glosario, clase, guia, color }, M, y, util, limite - y)
  revisado(doc, color)
}
