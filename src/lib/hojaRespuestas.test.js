import { describe, expect, it } from 'vitest'
import {
  DOBLE,
  EN_BLANCO,
  MAX_PREGUNTAS,
  analisisPorPregunta,
  corregir,
  disenoHoja,
  homografia,
  leerQRHoja,
  mismaPrueba,
  textoQRHoja,
} from './hojaRespuestas.js'
import jsQR from 'jsqr'
import QRCode from 'qrcode'
import { UMBRAL_RELLENA, leerHoja, leerHojaCompleta, umbralDeLaHoja } from './leerHojaRespuestas.js'

// ── Una «foto» sintética de la hoja ──────────────────────────────────────────
//
// Se dibuja la hoja como la imprime el PDF (marcas macizas, burbujas con su
// contorno y las rellenas) y se la «fotografía»: inclinada, en perspectiva,
// sobre una mesa, con luz despareja y ruido. Si el lector la lee así, lee lo
// que el maestro le muestra en el aula.

function fotografiar(
  diseno,
  rellenas,
  { ancho = 900, alto = 700, esquinas, luz = 0, ruido = 0, gris = {}, qr = null, relleno = 45 } = {},
) {
  const enFoto =
    esquinas ??
    (diseno.media
      ? [
          { x: 90, y: 70 },
          { x: 820, y: 95 },
          { x: 70, y: 560 },
          { x: 840, y: 590 },
        ]
      : [
          { x: 160, y: 40 },
          { x: 740, y: 60 },
          { x: 140, y: 660 },
          { x: 760, y: 650 },
        ])
  // Lo que se calcula es lo inverso: de cada píxel de la foto, a qué punto de la hoja cae.
  const aHoja = homografia(enFoto, diseno.marcas)
  const tinta = (x, y) => {
    const { borde, lado } = { borde: 13, lado: 8 }
    for (const m of diseno.marcas) {
      if (Math.abs(x - m.x) <= lado / 2 && Math.abs(y - m.y) <= lado / 2) return 20
    }
    void borde
    if (qr) {
      const { x: qx, y: qy, lado: ql } = diseno.qr
      if (x >= qx && y >= qy && x < qx + ql && y < qy + ql) {
        const n = qr.size
        return qr.get(Math.floor(((y - qy) / ql) * n), Math.floor(((x - qx) / ql) * n)) ? 20 : null
      }
    }
    for (const [i, p] of diseno.preguntas.entries()) {
      for (const [k, b] of p.burbujas.entries()) {
        const d = Math.hypot(x - b.x, y - b.y)
        if (rellenas[i] === k || (Array.isArray(rellenas[i]) && rellenas[i].includes(k))) {
          if (d <= b.r * 0.95) return relleno
        }
        if (gris[i] === k && d <= b.r * 0.9) return 170 // un borrón
        if (Math.abs(d - b.r) < 0.18) return 90 // el contorno impreso
      }
    }
    return null
  }
  const data = new Uint8ClampedArray(ancho * alto * 4)
  let semilla = 7
  const azar = () => ((semilla = (semilla * 16807) % 2147483647) / 2147483647 - 0.5) * 2
  for (let y = 0; y < alto; y++) {
    for (let x = 0; x < ancho; x++) {
      const h = aHoja(x + 0.5, y + 0.5)
      const dentro = h.x >= 0 && h.y >= 0 && h.x <= diseno.ancho && h.y <= diseno.alto
      let v = dentro ? (tinta(h.x, h.y) ?? 235) : 110 // la mesa
      v = v * (1 - luz * (x / ancho)) + ruido * azar()
      const i = (y * ancho + x) * 4
      data[i] = data[i + 1] = data[i + 2] = v
      data[i + 3] = 255
    }
  }
  return { data, width: ancho, height: alto }
}

describe('el diseño de la hoja', () => {
  it('hasta 40 preguntas de 4 alternativas entra en media carta', () => {
    expect(disenoHoja(40, 4).media).toBe(true)
    expect(disenoHoja(41, 4).media).toBe(false)
    expect(disenoHoja(MAX_PREGUNTAS + 20, 4).preguntas).toHaveLength(MAX_PREGUNTAS)
  })

  it('ninguna burbuja se sale de la hoja ni pisa las marcas o el QR', () => {
    for (const [n, o] of [
      [10, 4],
      [30, 5],
      [40, 4],
      [60, 5],
    ]) {
      const d = disenoHoja(n, o)
      for (const p of d.preguntas) {
        for (const b of p.burbujas) {
          expect(b.x - b.r).toBeGreaterThan(17)
          expect(b.x + b.r).toBeLessThan(d.ancho - 17)
          expect(b.y + b.r).toBeLessThan(d.alto - 17)
          expect(b.y - b.r).toBeGreaterThan(d.qr.y + d.qr.lado)
        }
      }
    }
  })

  it('una pregunta de verdadero o falso trae sólo dos burbujas', () => {
    const d = disenoHoja(3, 4, [4, 2, 4])
    expect(d.preguntas.map((p) => p.burbujas.length)).toEqual([4, 2, 4])
  })
})

describe('corregir', () => {
  const preguntas = [{ correcta: 0 }, { correcta: 2 }, { correcta: 1 }, { correcta: 3 }]

  it('cuenta los aciertos; en blanco y doble no suman', () => {
    const r = corregir(preguntas, [0, 2, EN_BLANCO, DOBLE])
    expect(r).toEqual({ aciertos: 2, total: 4, detalle: [true, true, null, null] })
  })

  it('el análisis muestra el porcentaje y la equivocada más elegida', () => {
    const lecturas = { a: { r: [0, 1, 1, 3] }, b: { r: [0, 1, 1, 0] }, c: { r: [1, 2, 1, 3] } }
    const a = analisisPorPregunta(preguntas, lecturas)
    expect(a[0].porcentaje).toBe(67)
    expect(a[1]).toMatchObject({ porcentaje: 33, masElegidaMal: { letra: 'B', veces: 2 } })
  })
})

describe('el QR de la hoja', () => {
  it('lleva la prueba y el código del estudiante, no su nombre', () => {
    const t = textoQRHoja('p123', 'abcd0123')
    expect(t).toBe('PDCF:H:P123:ABCD0123')
    expect(leerQRHoja(t)).toEqual({ pruebaId: 'p123', codigo: 'abcd0123', version: 'A' })
    expect(leerQRHoja('pdcfaster:est:abcd')).toBeNull()
    expect(leerQRHoja('PDCF:E:ABCD')).toBeNull()
  })

  it('las hojas ya impresas con la forma anterior se siguen leyendo', () => {
    expect(leerQRHoja('pdcfaster:hoja:p123:abcd0123')).toEqual({ pruebaId: 'p123', codigo: 'abcd0123', version: 'A' })
    expect(leerQRHoja('pdcfaster:hoja:p1:c1:B')).toEqual({ pruebaId: 'p1', codigo: 'c1', version: 'B' })
    expect(mismaPrueba('mh8x2k1qab3f', 'mh8x2k1qab3f')).toBe(true)
    expect(mismaPrueba(leerQRHoja(textoQRHoja('mh8x2k1qab3f', 'c1')).pruebaId, 'mh8x2k1qab3f')).toBe(true)
    expect(mismaPrueba('otra', 'mh8x2k1qab3f')).toBe(false)
  })

  it('en mayúsculas el QR sale con menos cuadritos (más grandes en el papel)', () => {
    const id = 'mh8x2k1qab3f'
    const codigo = 'c0ffee1234567890'
    const antes = QRCode.create(`pdcfaster:hoja:${id}:${codigo}`, { errorCorrectionLevel: 'M' })
    const ahora = QRCode.create(textoQRHoja(id, codigo), { errorCorrectionLevel: 'M' })
    expect(ahora.modules.size).toBeLessThan(antes.modules.size)
  })
})

describe('leer la hoja en una foto', () => {
  it('lee una hoja de 10 preguntas tomada en perspectiva', () => {
    const d = disenoHoja(10, 4)
    const marcadas = [0, 1, 2, 3, 0, 1, 2, 3, 0, 1]
    const lectura = leerHoja(fotografiar(d, marcadas), d)
    expect(lectura?.respuestas).toEqual(marcadas)
  })

  it('con luz despareja y ruido, distingue en blanco, doble y borrón', () => {
    const d = disenoHoja(20, 5)
    const marcadas = Array.from({ length: 20 }, (_, i) => i % 5)
    marcadas[3] = undefined // en blanco
    marcadas[7] = [1, 3] // dos rellenas
    const lectura = leerHoja(fotografiar(d, marcadas, { luz: 0.35, ruido: 12, gris: { 12: 4 } }), d)
    const esperado = marcadas.map((m) =>
      m === undefined ? EN_BLANCO : Array.isArray(m) ? DOBLE : m,
    )
    expect(lectura?.respuestas).toEqual(esperado)
  })

  it('lee una hoja de carta entera con 50 preguntas', () => {
    const d = disenoHoja(50, 4)
    expect(d.media).toBe(false)
    const marcadas = Array.from({ length: 50 }, (_, i) => (i * 3) % 4)
    const lectura = leerHoja(fotografiar(d, marcadas, { ancho: 900, alto: 700 }), d)
    expect(lectura?.respuestas).toEqual(marcadas)
  })

  it('lee también el QR: de qué prueba es la hoja y de quién', () => {
    const d = disenoHoja(12, 4)
    const { modules } = QRCode.create(textoQRHoja('p9', 'c0ffee12'), {})
    const marcadas = Array.from({ length: 12 }, (_, i) => i % 4)
    const foto = fotografiar(d, marcadas, {
      ancho: 1400,
      alto: 1000,
      qr: modules,
      esquinas: [
        { x: 120, y: 90 },
        { x: 1290, y: 120 },
        { x: 100, y: 860 },
        { x: 1310, y: 900 },
      ],
    })
    const lectura = leerHojaCompleta(foto, d, jsQR)
    expect(lectura?.respuestas).toEqual(marcadas)
    expect(leerQRHoja(lectura?.texto)).toEqual({ pruebaId: 'p9', codigo: 'c0ffee12', version: 'A' })
  })

  it('si no se ven las cuatro marcas, no inventa respuestas', () => {
    const d = disenoHoja(10, 4)
    // Sólo la mitad de arriba de la hoja dentro de la foto.
    const foto = fotografiar(d, [0, 1, 2, 3, 0, 1, 2, 3, 0, 1], {
      esquinas: [
        { x: 90, y: 70 },
        { x: 820, y: 95 },
        { x: 70, y: 1260 },
        { x: 840, y: 1290 },
      ],
    })
    expect(leerHoja(foto, d)).toBeNull()
  })

  it('lee una hoja rellenada con lápiz suave: el umbral sale de la misma hoja', () => {
    const d = disenoHoja(15, 4)
    const marcadas = Array.from({ length: 15 }, (_, i) => (i * 3) % 4)
    marcadas[5] = undefined
    const lectura = leerHoja(fotografiar(d, marcadas, { relleno: 172, luz: 0.2, ruido: 6 }), d)
    // Con el umbral fijo de antes esta hoja salía casi toda «en blanco».
    expect(lectura.umbral).toBeLessThan(UMBRAL_RELLENA)
    expect(lectura.respuestas).toEqual(marcadas.map((m) => (m === undefined ? EN_BLANCO : m)))
  })

  it('una marca dudosa se lee pero se pide revisarla', () => {
    const d = disenoHoja(10, 4)
    const marcadas = [0, 1, 2, 3, 0, 1, 2, 3, 0, 1]
    // La 4 (índice 3) tiene además un borrón fuerte en la A: queda en duda.
    const lectura = leerHoja(fotografiar(d, marcadas, { gris: { 3: 0 } }), d)
    expect(lectura.respuestas[3]).toBe(3)
    expect(lectura.dudosas).toEqual([3])
    // Una hoja limpia no pide revisar nada.
    expect(leerHoja(fotografiar(d, marcadas), d).dudosas).toEqual([])
  })
})

describe('dos medias hojas en la misma foto', () => {
  it('no lee: pide cortar la hoja (si no, las esquinas se mezclan y la nota sale mal)', () => {
    const ancho = 600
    const alto = 900
    const data = new Uint8ClampedArray(ancho * alto * 4).fill(235)
    const cuadro = (cx, cy, l = 24) => {
      for (let y = cy - l / 2; y < cy + l / 2; y++)
        for (let x = cx - l / 2; x < cx + l / 2; x++) {
          const i = (y * ancho + x) * 4
          data[i] = data[i + 1] = data[i + 2] = 20
        }
    }
    for (const y of [60, 400, 500, 840]) for (const x of [60, 540]) cuadro(x, y)
    expect(leerHoja({ data, width: ancho, height: alto }, disenoHoja(10, 4))).toEqual({ varias: true })
  })
})

describe('el umbral de cada hoja', () => {
  it('corta en el salto entre vacías y rellenas; sin salto claro, el de siempre', () => {
    // Lápiz suave: vacías ~0.05, rellenas ~0.3 → corta en el medio.
    expect(umbralDeLaHoja([[0.05, 0.06, 0.3, 0.04], [0.31, 0.05, 0.07, 0.06]])).toBeCloseTo(0.185, 2)
    // Hoja en blanco: no hay salto, queda el de siempre.
    expect(umbralDeLaHoja([[0.05, 0.06, 0.07, 0.05]])).toBe(UMBRAL_RELLENA)
    // Lapicero: el corte cae lejos de las dos y nunca pasa de 0.45.
    expect(umbralDeLaHoja([[0.04, 0.8, 0.05, 0.06]])).toBeLessThanOrEqual(0.45)
  })
})

// ── Parte 3 (08-11-2026): tipos de pregunta, puntos y versiones A/B ─────────

describe('tipos de pregunta, puntos y versiones', async () => {
  const { TIPOS, aOrdenOriginal, disenoDePrueba, ordenDeVersion } = await import('./hojaRespuestas.js')
  const op = (correcta, extra = {}) => ({ opciones: ['', '', '', ''], correcta, texto: '', ...extra })
  const vf = (correcta) => ({ tipo: TIPOS.VF, opciones: ['Verdadero', 'Falso'], correcta, texto: '' })
  const abierta = (valor) => ({ tipo: TIPOS.ABIERTA, opciones: Array(valor + 1).fill(''), correcta: null, texto: '' })

  it('una pregunta que vale 3 suma 3; la abierta suma los puntos que marcó el maestro', () => {
    const preguntas = [op(0, { valor: 3 }), vf(1), abierta(3)]
    expect(corregir(preguntas, [0, 1, 2])).toMatchObject({ aciertos: 6, total: 7 })
    expect(corregir(preguntas, [1, 0, 3])).toMatchObject({ aciertos: 3, total: 7 })
    // Abierta en blanco: el maestro no la marcó, no suma.
    expect(corregir(preguntas, [0, 1, null]).aciertos).toBe(4)
  })

  it('las burbujas llevan sus rótulos: V y F, y 0 a 3 en la abierta', () => {
    const d = disenoDePrueba({ opciones: 4, preguntas: [op(0), vf(0), abierta(3)] })
    expect(d.preguntas.map((p) => p.burbujas.map((b) => b.letra).join(''))).toEqual(['ABCD', 'VF', '0123'])
    expect(d.preguntas[2].tipo).toBe(TIPOS.ABIERTA)
  })

  it('la abierta en el análisis cuenta cuántos puntos sacaron en promedio', () => {
    const a = analisisPorPregunta([abierta(4)], { 1: { r: [4] }, 2: { r: [2] } })
    expect(a[0].porcentaje).toBe(75)
    expect(a[0].masElegidaMal).toBe(null)
  })

  it('la versión B cambia el orden sólo entre preguntas de la misma forma, y siempre igual', () => {
    const prueba = {
      opciones: 4,
      versiones: 2,
      semilla: 'abc',
      preguntas: [op(0), op(1), vf(0), op(2), op(3), vf(1), abierta(2), op(0)],
    }
    const orden = ordenDeVersion(prueba, 'B')
    expect(orden).toEqual(ordenDeVersion(prueba, 'B'))
    expect(orden).not.toEqual(prueba.preguntas.map((_, i) => i))
    expect([...orden].sort()).toEqual(prueba.preguntas.map((_, i) => i))
    // Misma forma en cada posición: la geometría de A y B es idéntica.
    const a = disenoDePrueba(prueba, 'A')
    const b = disenoDePrueba(prueba, 'B')
    expect(b.preguntas.map((p) => p.burbujas.map((x) => [x.x, x.y]))).toEqual(
      a.preguntas.map((p) => p.burbujas.map((x) => [x.x, x.y])),
    )
    expect(ordenDeVersion({ ...prueba, versiones: undefined }, 'B')).toEqual(prueba.preguntas.map((_, i) => i))
  })

  it('una hoja B leída con la cámara se corrige con la clave de la prueba', () => {
    const prueba = { opciones: 4, versiones: 2, semilla: 'xyz', preguntas: [0, 1, 2, 3, 0, 1, 2, 3].map((c) => op(c)) }
    const d = disenoDePrueba(prueba, 'B')
    // El estudiante responde bien todo en SU hoja: en cada posición, la correcta de la pregunta que ve ahí.
    const marcadas = d.orden.map((original) => prueba.preguntas[original].correcta)
    const lectura = leerHoja(fotografiar(d, marcadas), d)
    const enOrden = aOrdenOriginal(lectura.respuestas, d.orden)
    expect(corregir(prueba.preguntas, enOrden)).toMatchObject({ aciertos: 8, total: 8 })
    // Sin pasar al orden original, la nota habría salido mal.
    expect(corregir(prueba.preguntas, lectura.respuestas).aciertos).toBeLessThan(8)
  })

  it('el QR dice la versión', () => {
    expect(leerQRHoja(textoQRHoja('p1', 'c1', 'B'))).toEqual({ pruebaId: 'p1', codigo: 'c1', version: 'B' })
    expect(textoQRHoja('p1', 'c1')).toBe('PDCF:H:P1:C1')
  })
})

describe('respuesta numérica (Matemática)', async () => {
  const { TIPOS, cifrasDe, disenoDePrueba, juntarCifras, valorMarcado, numeroDe, cabeEnCifras } =
    await import('./hojaRespuestas.js')
  const op = (correcta) => ({ opciones: ['', '', '', ''], correcta, texto: '' })
  const num = (correcta, digitos = 3, decimales = 0) => ({
    tipo: TIPOS.NUMERICA,
    opciones: [],
    digitos,
    decimales,
    correcta,
    texto: '',
  })

  it('el número se escribe con coma o punto; tiene que entrar en sus cifras', () => {
    expect(numeroDe('12,5')).toBe(12.5)
    expect(numeroDe(' 7 ')).toBe(7)
    expect(numeroDe('1/2')).toBe(null)
    expect(cabeEnCifras(12.5, { digitos: 3, decimales: 1 })).toBe(true)
    expect(cabeEnCifras(12.55, { digitos: 3, decimales: 1 })).toBe(false)
    expect(cabeEnCifras(1250, { digitos: 3, decimales: 0 })).toBe(false)
  })

  it('las cifras en blanco no cuentan: «_5» y «5_» son 5; la coma va en su lugar', () => {
    const p = num('5')
    expect(valorMarcado(p, '__5')).toBe(5)
    expect(valorMarcado(p, '5__')).toBe(5)
    expect(valorMarcado(p, '1_5')).toBe(15)
    const d = num('12,5', 3, 1)
    expect(valorMarcado(d, '125')).toBe(12.5)
    expect(valorMarcado(d, '_75')).toBe(7.5)
    expect(cifrasDe(d, 7.5)).toBe('_75')
    expect(valorMarcado(d, cifrasDe(d, 0.5))).toBe(0.5)
  })

  it('se corrige comparando el número, y suma sus puntos', () => {
    const preguntas = [op(1), { ...num('12,5', 3, 1), valor: 2 }]
    expect(corregir(preguntas, [1, '125'])).toMatchObject({ aciertos: 3, total: 3 })
    expect(corregir(preguntas, [1, '521'])).toMatchObject({ aciertos: 1 })
    expect(corregir(preguntas, [1, DOBLE]).aciertos).toBe(1)
  })

  it('el análisis muestra el número equivocado que más se repite', () => {
    const a = analisisPorPregunta([num('21')], { 1: { r: ['_12'] }, 2: { r: ['12_'] }, 3: { r: ['_21'] } })
    expect(a[0].porcentaje).toBe(33)
    expect(a[0].masElegidaMal).toEqual({ letra: '12', veces: 2 })
  })

  it('va en recuadros al pie de una carta entera: una columna de 0 a 9 por cifra', () => {
    const d = disenoDePrueba({ opciones: 4, preguntas: [op(0), num('12', 2), op(1), num('3,5', 3, 1)] })
    expect(d.media).toBe(false)
    expect(d.preguntas[1].burbujas).toEqual([])
    expect(d.recuadros.map((r) => [r.numero, r.digitos, Boolean(r.coma)])).toEqual([
      [2, 2, false],
      [4, 3, true],
    ])
    expect(d.cifras).toHaveLength(5)
    expect(d.cifras[0].burbujas.map((b) => b.letra).join('')).toBe('0123456789')
    // Todo dentro de la hoja, sobre el pie.
    const abajo = Math.max(...d.cifras.flatMap((c) => c.burbujas.map((b) => b.y + b.r)))
    expect(abajo).toBeLessThan(d.alto - 13)
    expect(d.noEntra).toBe(false)
  })

  it('juntarCifras arma el número de cada pregunta y lleva las dudosas a su pregunta', () => {
    const d = disenoDePrueba({ opciones: 4, preguntas: [op(0), num('12', 2)] })
    expect(juntarCifras(d, [0, null, 1, 2], [3])).toEqual({ respuestas: [0, '12'], dudosas: [1] })
    expect(juntarCifras(d, [0, null, null, 2], []).respuestas).toEqual([0, '_2'])
    expect(juntarCifras(d, [0, null, DOBLE, 2], []).respuestas).toEqual([0, DOBLE])
    expect(juntarCifras(d, [0, null, null, null], []).respuestas).toEqual([0, null])
  })

  it('demasiados recuadros: avisa que no entra', () => {
    const preguntas = [...Array(30).fill(0).map(() => op(0)), ...Array(9).fill(0).map(() => num('1'))]
    expect(disenoDePrueba({ opciones: 4, preguntas }).noEntra).toBe(true)
  })

  it('la cámara lee las cifras de una hoja fotografiada', () => {
    const prueba = { opciones: 4, preguntas: [op(2), num('47', 2), op(1), num('3,5', 3, 1)] }
    const d = disenoDePrueba(prueba)
    // Para la foto, las cifras son filas más (como las lee el lector).
    const comoFilas = { ...d, preguntas: [...d.preguntas, ...d.cifras] }
    const marcadas = [2, null, 1, null, 4, 7, null, 3, 5]
    const foto = fotografiar(comoFilas, marcadas, {
      ancho: 1000,
      alto: 1300,
      esquinas: [
        { x: 120, y: 80 },
        { x: 880, y: 100 },
        { x: 100, y: 1220 },
        { x: 900, y: 1200 },
      ],
    })
    const lectura = leerHoja(foto, d)
    expect(lectura.respuestas).toEqual([2, '47', 1, '_35'])
    expect(corregir(prueba.preguntas, lectura.respuestas)).toMatchObject({ aciertos: 4, total: 4 })
  })
})

describe('discriminación con pocas hojas', () => {
  it('con menos de 8 hojas no se calcula (no dice «no distingue»)', () => {
    const preguntas = [{ opciones: ['', '', '', ''], correcta: 0 }]
    const a = analisisPorPregunta(preguntas, { 1: { r: [0] }, 2: { r: [1] } })
    expect(a[0].discriminacion).toBe(null)
  })
})
