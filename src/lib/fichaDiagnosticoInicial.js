import { descargarPdf } from './descargarArchivo.js'
import identidad from '../assets/iconos-inicial/identidad.png?inline'
import convivencia from '../assets/iconos-inicial/convivencia.png?inline'
import lenguaje from '../assets/iconos-inicial/lenguaje.png?inline'
import matematico from '../assets/iconos-inicial/matematico.png?inline'
import entorno from '../assets/iconos-inicial/entorno.png?inline'
import artistica from '../assets/iconos-inicial/artistica.png?inline'
import motricidadGruesa from '../assets/iconos-inicial/motricidad-gruesa.png?inline'
import motricidadFina from '../assets/iconos-inicial/motricidad-fina.png?inline'

/**
 * FICHA DE EVALUACIÓN DIAGNÓSTICA de Educación Inicial, en PDF.
 *
 * POR QUÉ EN PDF Y NO EN WORD. Esta hoja se imprime y se llena a mano: nadie la
 * edita. Word no da bordes redondeados ni control de posición, y el resultado
 * era una tabla gris. Con jsPDF —que el proyecto ya usa en el Cuaderno— se
 * dibuja la ficha tal como la maestra la espera.
 *
 * POR QUÉ NO SALE DEL PDC. El PDC de Inicial se organiza en los cuatro campos
 * del MESCP (Cosmos y Pensamiento, Comunidad y Sociedad…), pero el diagnóstico
 * de inicio se mira por ÁMBITOS DE DESARROLLO, que son otra cosa y son los
 * mismos para toda maestra de Inicial. Por eso los ocho ámbitos van fijos aquí
 * y del plan sólo se toman el nombre, la unidad educativa y el año.
 *
 * La valoración es CUALITATIVA (RM 0190/2024): Logrado · En proceso · Requiere
 * apoyo. No hay puntaje ni nota, y el pie lo recuerda expresamente.
 */

const AMBITOS = [
  {
    n: 1,
    titulo: 'IDENTIDAD Y AUTONOMÍA',
    indicadores: [
      'Dice su nombre y el de su familia.',
      'Reconoce y cuida sus pertenencias.',
      'Pide ayuda o expresa lo que necesita.',
    ],
    color: [124, 179, 66],
    icono: identidad,
  },
  {
    n: 2,
    titulo: 'CONVIVENCIA Y EMOCIONES',
    indicadores: [
      'Se integra al grupo y juega con otros.',
      'Comparte materiales y espera su turno.',
      'Nombra cómo se siente.',
    ],
    color: [149, 117, 205],
    icono: convivencia,
  },
  {
    n: 3,
    titulo: 'LENGUAJE Y COMUNICACIÓN',
    indicadores: [
      'Comprende consignas sencillas.',
      'Conversa y responde preguntas.',
      'Escucha cuentos breves y los comenta.',
    ],
    color: [66, 133, 244],
    icono: lenguaje,
  },
  {
    n: 4,
    titulo: 'PENSAMIENTO MATEMÁTICO',
    indicadores: [
      'Clasifica por color, forma o tamaño.',
      'Reconoce cantidades pequeñas.',
      'Ordena secuencias simples.',
    ],
    color: [245, 158, 11],
    icono: matematico,
  },
  {
    n: 5,
    titulo: 'EXPLORACIÓN DEL ENTORNO',
    indicadores: [
      'Observa y pregunta sobre lo que ve.',
      'Reconoce las partes de su cuerpo.',
      'Nombra seres vivos de su entorno.',
    ],
    color: [16, 150, 100],
    icono: entorno,
  },
  {
    n: 6,
    titulo: 'EXPRESIÓN ARTÍSTICA',
    indicadores: [
      'Dibuja y modela con intención.',
      'Canta y sigue el ritmo.',
      'Se expresa con el cuerpo y el movimiento.',
    ],
    color: [236, 72, 153],
    icono: artistica,
  },
  {
    n: 7,
    titulo: 'MOTRICIDAD GRUESA',
    indicadores: [
      'Corre y salta manteniendo el equilibrio.',
      'Lanza y recibe una pelota.',
      'Sube y baja gradas alternando los pies.',
    ],
    color: [59, 130, 246],
    icono: motricidadGruesa,
  },
  {
    n: 8,
    titulo: 'MOTRICIDAD FINA',
    indicadores: [
      'Realiza trazos y garabatos controlados.',
      'Rasga, pega y ensarta.',
      'Toma el lápiz con los dedos en pinza.',
    ],
    color: [20, 184, 166],
    icono: motricidadFina,
  },
]

const AZUL_TITULO = [30, 58, 138]
const GRIS_TEXTO = [71, 85, 105]

/** Aclara un color hacia el blanco: el borde de cada tarjeta y su relleno suave. */
const aclarar = ([r, g, b], f) => [
  Math.round(r + (255 - r) * f),
  Math.round(g + (255 - g) * f),
  Math.round(b + (255 - b) * f),
]

/**
 * Dibuja la ficha completa y devuelve el jsPDF listo para guardar.
 * `datos`: { grado, maestro, unidad_educativa }
 */
export async function construirFichaDiagnostico(datos = {}) {
  const { jsPDF } = await import('jspdf')
  const doc = new jsPDF({ orientation: 'portrait', unit: 'mm', format: 'a4' })
  const W = 210
  const M = 12

  // ── Marco exterior, como en el modelo impreso ────────────────────────────
  doc.setDrawColor(250, 204, 21)
  doc.setLineWidth(1.2)
  doc.roundedRect(M - 4, M - 4, W - (M - 4) * 2, 297 - (M - 4) * 2, 4, 4)

  // ── Cabecera ─────────────────────────────────────────────────────────────
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(24)
  doc.setTextColor(...AZUL_TITULO)
  doc.text('EVALUACIÓN DIAGNÓSTICA', W / 2, M + 8, { align: 'center' })

  const subtitulo = `Inicio de clases  ·  Nivel Inicial  ·  ${datos.grado || '1.er'} año`
  doc.setFontSize(11)
  const anchoCinta = doc.getTextWidth(subtitulo) + 16
  doc.setFillColor(252, 231, 243)
  doc.roundedRect((W - anchoCinta) / 2, M + 11, anchoCinta, 8, 4, 4, 'F')
  doc.text(subtitulo, W / 2, M + 16.5, { align: 'center' })

  // ── Datos de la niña o el niño ───────────────────────────────────────────
  let y = M + 28
  doc.setFontSize(10)
  doc.setTextColor(...AZUL_TITULO)
  const linea = (etiqueta, x, ancho) => {
    doc.setFont('helvetica', 'bold')
    doc.text(etiqueta, x, y)
    const desde = x + doc.getTextWidth(etiqueta) + 2
    doc.setDrawColor(...AZUL_TITULO)
    doc.setLineWidth(0.3)
    doc.line(desde, y + 1, x + ancho, y + 1)
  }
  linea('Nombre:', M, 120)
  y += 9
  linea('Fecha:', M, 70)
  linea('Docente:', M + 80, 106)

  // La leyenda va arriba y una sola vez: repetirla en cada tarjeta llenaba la
  // hoja de texto que la maestra ya conoce.
  y += 9
  doc.setFillColor(254, 249, 195)
  doc.roundedRect(M + 22, y - 4.5, W - (M + 22) * 2, 8, 4, 4, 'F')
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(9)
  doc.setTextColor(120, 53, 15)
  doc.text('Marcar:   L = Logrado      EP = En proceso      RA = Requiere apoyo', W / 2, y, {
    align: 'center',
  })

  // ── Las ocho tarjetas, en dos columnas ───────────────────────────────────
  const anchoT = (W - M * 2 - 6) / 2
  const altoT = 44
  let top = y + 8

  AMBITOS.forEach((a, i) => {
    const col = i % 2
    const fila = Math.floor(i / 2)
    const x = M + col * (anchoT + 6)
    const yT = top + fila * (altoT + 5)

    doc.setDrawColor(...aclarar(a.color, 0.45))
    doc.setFillColor(...aclarar(a.color, 0.94))
    doc.setLineWidth(0.7)
    doc.roundedRect(x, yT, anchoT, altoT, 3, 3, 'FD')

    // Número en círculo, del color del ámbito.
    doc.setFillColor(...a.color)
    doc.circle(x + 7, yT + 7, 4, 'F')
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(10)
    doc.setTextColor(255, 255, 255)
    doc.text(String(a.n), x + 7, yT + 8.4, { align: 'center' })

    doc.setFontSize(8.5)
    doc.setTextColor(...a.color)
    doc.text(a.titulo, x + 13, yT + 8.4)

    // El icono a la izquierda y los indicadores a su derecha. Tres frases
    // observables en vez de una descripción general: es lo que permite decidir
    // si marcar Logrado o En proceso sin quedarse en la impresión.
    doc.addImage(a.icono, 'PNG', x + 4, yT + 12, 13, 13)
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(7.4)
    doc.setTextColor(...GRIS_TEXTO)
    let yi = yT + 14.5
    for (const ind of a.indicadores) {
      const lineas = doc.splitTextToSize('· ' + ind, anchoT - 24)
      doc.text(lineas, x + 20, yi)
      yi += lineas.length * 3.1
    }

    // Casillas de valoración cualitativa, una por ámbito.
    let cx = x + 4
    doc.setFontSize(8)
    for (const etiqueta of ['L', 'EP', 'RA']) {
      doc.setFont('helvetica', 'bold')
      doc.setTextColor(...AZUL_TITULO)
      doc.text(etiqueta, cx, yT + altoT - 7.5)
      const ancho = doc.getTextWidth(etiqueta)
      doc.setDrawColor(...AZUL_TITULO)
      doc.setLineWidth(0.4)
      doc.roundedRect(cx + ancho + 1.5, yT + altoT - 11.5, 4.5, 4.5, 1, 1)
      cx += ancho + 12
    }

    // Una línea para anotar la evidencia concreta de este ámbito: sin ella, la
    // ficha dice qué nivel alcanzó pero no en qué se vio.
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(6.5)
    doc.setTextColor(150, 160, 175)
    doc.text('Observé que:', x + 4, yT + altoT - 2.2)
    doc.setDrawColor(203, 213, 225)
    doc.setLineWidth(0.25)
    doc.line(x + 18, yT + altoT - 2.2, x + anchoT - 4, yT + altoT - 2.2)
  })

  // ── Observaciones generales ──────────────────────────────────────────────
  const yObs = top + 4 * (altoT + 5) + 1
  doc.setDrawColor(250, 204, 21)
  doc.setLineWidth(0.7)
  doc.roundedRect(M, yObs, W - M * 2, 18, 3, 3)
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(9)
  doc.setTextColor(...AZUL_TITULO)
  doc.text('OBSERVACIONES GENERALES Y ACUERDOS CON LA FAMILIA:', M + 5, yObs + 6)
  doc.setDrawColor(203, 213, 225)
  doc.setLineWidth(0.3)
  doc.line(M + 5, yObs + 12, W - M - 5, yObs + 12)
  doc.line(M + 5, yObs + 16.5, W - M - 5, yObs + 16.5)

  // ── Pie: el recordatorio normativo ───────────────────────────────────────
  const yPie = yObs + 25
  doc.setFillColor(219, 234, 254)
  doc.roundedRect(M + 10, yPie - 5, W - (M + 10) * 2, 8, 4, 4, 'F')
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(8.5)
  doc.setTextColor(...AZUL_TITULO)
  doc.text('Evaluar mediante el juego y la observación, sin calificar ni comparar.', W / 2, yPie, {
    align: 'center',
  })

  if (datos.unidad_educativa || datos.maestro) {
    doc.setFontSize(7.5)
    doc.setTextColor(148, 163, 184)
    doc.text(
      [datos.unidad_educativa, datos.maestro].filter(Boolean).join('  ·  '),
      W / 2,
      yPie + 7,
      { align: 'center' },
    )
  }

  hojaPlanApoyo(doc, datos)
  return doc
}

/**
 * Hoja 2: el plan de apoyo de ESA niña o ese niño.
 *
 * POR QUÉ ESTA Y NO UN REGISTRO DEL CURSO. La lista del curso ya existe en el
 * Cuaderno Pedagógico; repetirla aquí sería darle a la maestra dos sitios donde
 * llevar lo mismo. Lo que falta después de observar es la otra mitad: qué se va
 * a hacer con lo observado. Un diagnóstico que no deriva en un plan se archiva
 * y no cambia nada.
 *
 * Tres bloques y no ocho: se priorizan los ámbitos que de verdad se van a
 * trabajar. Una ficha con los ocho llenos es una ficha que nadie cumple.
 */
function hojaPlanApoyo(doc, datos = {}) {
  const W = 210
  const M = 12

  doc.addPage()
  doc.setDrawColor(250, 204, 21)
  doc.setLineWidth(1.2)
  doc.roundedRect(M - 4, M - 4, W - (M - 4) * 2, 297 - (M - 4) * 2, 4, 4)

  doc.setFont('helvetica', 'bold')
  doc.setFontSize(18)
  doc.setTextColor(...AZUL_TITULO)
  doc.text('PLAN DE APOYO', W / 2, M + 7, { align: 'center' })

  doc.setFontSize(9)
  doc.setFont('helvetica', 'normal')
  doc.setTextColor(...GRIS_TEXTO)
  doc.text(
    'A partir de lo observado en la ficha, elige uno a tres ámbitos para reforzar este trimestre.',
    W / 2,
    M + 13,
    { align: 'center' },
  )

  // Datos mínimos: la hoja puede circular separada de la primera.
  let y = M + 22
  doc.setFontSize(9.5)
  doc.setTextColor(...AZUL_TITULO)
  const linea = (etiqueta, x, ancho) => {
    doc.setFont('helvetica', 'bold')
    doc.text(etiqueta, x, y)
    doc.setDrawColor(...AZUL_TITULO)
    doc.setLineWidth(0.3)
    doc.line(x + doc.getTextWidth(etiqueta) + 2, y + 1, x + ancho, y + 1)
  }
  linea('Niña/o:', M, 110)
  linea('Fecha:', M + 120, 74)

  // ── Los tres bloques de apoyo ────────────────────────────────────────────
  const alto = 52
  let top = y + 8

  for (let b = 0; b < 3; b++) {
    const yB = top + b * (alto + 6)
    doc.setDrawColor(...aclarar(AZUL_TITULO, 0.6))
    doc.setFillColor(249, 250, 251)
    doc.setLineWidth(0.7)
    doc.roundedRect(M, yB, W - M * 2, alto, 3, 3, 'FD')

    doc.setFillColor(...AZUL_TITULO)
    doc.circle(M + 8, yB + 8, 4.5, 'F')
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(10)
    doc.setTextColor(255, 255, 255)
    doc.text(String(b + 1), M + 8, yB + 9.5, { align: 'center' })

    // Qué ámbito se refuerza: se marca el número, que es como está en la hoja 1.
    doc.setFontSize(8.5)
    doc.setTextColor(...AZUL_TITULO)
    doc.text('Ámbito a reforzar:', M + 16, yB + 9.5)
    let cx = M + 52
    AMBITOS.forEach((a) => {
      doc.setDrawColor(...a.color)
      doc.setLineWidth(0.5)
      doc.roundedRect(cx, yB + 5.5, 5, 5, 1, 1)
      doc.setFont('helvetica', 'bold')
      doc.setFontSize(7)
      doc.setTextColor(...a.color)
      doc.text(String(a.n), cx + 2.5, yB + 9.2, { align: 'center' })
      cx += 9
    })

    // Qué haremos: dos renglones, que es lo que cabe escribir a mano.
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(8)
    doc.setTextColor(...GRIS_TEXTO)
    doc.text('¿Qué haremos? (juego, material o actividad concreta)', M + 6, yB + 18)
    doc.setDrawColor(203, 213, 225)
    doc.setLineWidth(0.25)
    doc.line(M + 6, yB + 24, W - M - 6, yB + 24)
    doc.line(M + 6, yB + 31, W - M - 6, yB + 31)

    // Quién apoya: casillas, no una línea. Escribir «maestra» cada vez sobra.
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(8)
    doc.setTextColor(...GRIS_TEXTO)
    doc.text('¿Quién apoya?', M + 6, yB + 38.5)
    let ax = M + 32
    for (const quien of ['Maestra', 'Familia', 'Centro de Educación Especial', 'Otro']) {
      doc.setDrawColor(...AZUL_TITULO)
      doc.setLineWidth(0.4)
      doc.roundedRect(ax, yB + 35, 4.5, 4.5, 1, 1)
      doc.setFont('helvetica', 'normal')
      doc.setTextColor(...GRIS_TEXTO)
      doc.text(quien, ax + 6, yB + 38.5)
      ax += doc.getTextWidth(quien) + 13
    }

    // Cuándo se revisa: sin fecha, el apoyo no se retira ni se ajusta nunca.
    doc.setFont('helvetica', 'bold')
    doc.text('Revisamos el:', M + 6, yB + 47)
    doc.setDrawColor(203, 213, 225)
    doc.line(M + 30, yB + 47, M + 70, yB + 47)
    doc.setFont('helvetica', 'bold')
    doc.text('¿Cómo sabremos que avanzó?', M + 76, yB + 47)
    doc.line(M + 122, yB + 47, W - M - 6, yB + 47)
  }

  // ── Acuerdos y firmas ────────────────────────────────────────────────────
  const yAc = top + 3 * (alto + 6) + 2
  doc.setDrawColor(250, 204, 21)
  doc.setLineWidth(0.7)
  doc.roundedRect(M, yAc, W - M * 2, 20, 3, 3)
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(8.5)
  doc.setTextColor(...AZUL_TITULO)
  doc.text('ACUERDOS CON LA FAMILIA:', M + 5, yAc + 6)
  doc.setDrawColor(203, 213, 225)
  doc.setLineWidth(0.25)
  doc.line(M + 5, yAc + 12, W - M - 5, yAc + 12)
  doc.line(M + 5, yAc + 17.5, W - M - 5, yAc + 17.5)

  const yF = yAc + 32
  doc.setDrawColor(...GRIS_TEXTO)
  doc.setLineWidth(0.3)
  doc.line(M + 12, yF, M + 78, yF)
  doc.line(W - M - 78, yF, W - M - 12, yF)
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(8)
  doc.setTextColor(...GRIS_TEXTO)
  doc.text('Maestra o maestro', M + 45, yF + 5, { align: 'center' })
  doc.text('Madre, padre o tutor', W - M - 45, yF + 5, { align: 'center' })

  // El recordatorio que evita que esta hoja se use como etiqueta.
  doc.setFillColor(219, 234, 254)
  doc.roundedRect(M + 6, yF + 12, W - (M + 6) * 2, 8, 4, 4, 'F')
  doc.setFontSize(7.5)
  doc.setTextColor(...AZUL_TITULO)
  doc.text(
    'El apoyo se ajusta o se retira según lo observado. No es un diagnóstico clínico ni una etiqueta.',
    W / 2,
    yF + 17,
    { align: 'center' },
  )

  // La hoja puede circular separada de la primera: lleva su propio pie.
  if (datos.unidad_educativa || datos.maestro) {
    doc.setFontSize(7)
    doc.setTextColor(148, 163, 184)
    doc.text(
      [datos.unidad_educativa, datos.maestro].filter(Boolean).join('  ·  '),
      W / 2,
      yF + 26,
      { align: 'center' },
    )
  }
}

/** Nombre del archivo, sin acentos ni espacios. */
export function nombreFichaDiagnostico(datos = {}) {
  const grado = String(datos.grado || '1')
    .replace(/[^0-9]/g, '')
    .slice(0, 1)
  return `Ficha-diagnostica-Inicial-${grado || '1'}.pdf`
}

/** Genera la ficha y la descarga. */
export async function descargarFichaDiagnostico(datos = {}) {
  const doc = await construirFichaDiagnostico(datos)
  descargarPdf(doc, nombreFichaDiagnostico(datos))
}
