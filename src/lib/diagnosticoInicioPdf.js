import { COMPRIMIR } from './pdfComprimido.js'
import { CABECERA_TABLA, CELDAS_FORMALES, FORMAL, cajaFormal, pieFormal, seccionFormal, tituloFormal } from './estiloFormalPdf.js'
import { marcaDeAguaEnTodasLasHojas } from './marcaDeAguaPdf.js'
import { CRITERIOS_ESCRITURA } from './diagnosticoInicioDatos.js'
import {
  GESTION_DIAG,
  GRUPOS,
  ID_PRUEBA,
  ORDEN_NIVELES,
  PARTES,
  UMBRALES,
  cursoConNivel,
  etiquetaNivel,
  indicesDe,
  nombreParte,
  totalesDe,
} from './diagnosticoInicio.js'
import { CAPACIDADES } from './estrategiaSecundariaDatos.js'
import { NORMA } from './normaVigente.js'

/**
 * El diagnóstico de inicio en papel (ver lib/diagnosticoInicio.js):
 *
 * - `crearPruebaPdf`: el cuadernillo del estudiante (texto, preguntas, espacio
 *   para escribir). En 1.° de Primaria, la lámina que el maestro le muestra.
 * - `crearHojasDiagnosticoPdf`: las hojas de burbujas de siempre, una por
 *   estudiante con su QR.
 * - `crearGuiaPdf`: para el maestro, cómo aplicarla, la clave, la rúbrica y los
 *   niveles.
 * - `crearInformePdf`: el resultado del curso, los grupos y el plan de
 *   nivelación, con firmas, para la dirección.
 *
 * Helvetica y Times de jsPDF: sólo WinAnsi, nada de emojis.
 */

const M = 18
const LETRAS = ['A', 'B', 'C', 'D']
const AVISO_PROPUESTA =
  'Propuesta de PDCFaster para el diagnóstico individual de lectura, escritura y matemática que el Ministerio de Educación anunció para el inicio de la gestión 2027. No es una prueba oficial del Ministerio y no es nota: sirve para saber a quién nivelar y en qué.'

const hoyIso = () => new Date().toISOString().slice(0, 10)

async function nuevoDoc() {
  const { jsPDF } = await import('jspdf')
  return new jsPDF({ compress: COMPRIMIR, orientation: 'portrait', unit: 'mm', format: 'letter' })
}

/** Un cursor que salta de hoja cuando no entra lo que sigue. */
function cursor(doc, inicio = M) {
  const alto = doc.internal.pageSize.getHeight()
  const c = {
    y: inicio,
    cabe(h) {
      if (c.y + h > alto - 16) {
        doc.addPage('letter', 'portrait')
        c.y = M
      }
    },
  }
  return c
}

function encabezado(doc, { titulo, curso, config, armado }) {
  const ancho = doc.internal.pageSize.getWidth()
  const sub = [cursoConNivel(armado.escolar, armado.grado), curso?.parallel ? `Paralelo ${curso.parallel}` : '', config?.institucion]
    .filter(Boolean)
    .join(' · ')
  return tituloFormal(doc, titulo, { y: M - 6, x1: M, x2: ancho - M, tam: 14, subtitulo: sub })
}

function parrafo(doc, c, texto, { tam = 10.5, fuente = 'times', estilo = 'normal', sangria = 0, despues = 1.5, color = FORMAL.texto } = {}) {
  const ancho = doc.internal.pageSize.getWidth() - 2 * M - sangria
  doc.setFont(fuente, estilo)
  doc.setFontSize(tam)
  doc.setTextColor(...color)
  const lineas = doc.splitTextToSize(String(texto ?? ''), ancho)
  const alto = tam * 0.42
  for (const l of lineas) {
    c.cabe(alto)
    doc.text(l, M + sangria, c.y + alto * 0.8)
    c.y += alto
  }
  c.y += despues
}

function seccion(doc, c, texto) {
  c.cabe(14)
  c.y += 3
  seccionFormal(doc, texto, { x: M, y: c.y + 4.6, ancho: doc.internal.pageSize.getWidth() - 2 * M })
  c.y += 9
}

/** Una pregunta de opción múltiple: enunciado y cuatro opciones en dos columnas. */
function preguntaOpcion(doc, c, n, p) {
  const ancho = doc.internal.pageSize.getWidth() - 2 * M
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(10)
  const enunciado = doc.splitTextToSize(`${n}. ${p.texto}`, ancho)
  doc.setFont('helvetica', 'normal')
  const col = (ancho - 6) / 2
  const opciones = p.opciones.map((o, i) => doc.splitTextToSize(`${LETRAS[i]}) ${o}`, col))
  const filas = [Math.max(opciones[0].length, opciones[1].length), Math.max(opciones[2].length, opciones[3].length)]
  const alto = enunciado.length * 4.4 + (filas[0] + filas[1]) * 4.2 + 3
  c.cabe(alto)
  doc.setFont('helvetica', 'bold')
  doc.setTextColor(...FORMAL.texto)
  doc.text(enunciado, M, c.y + 3.6)
  c.y += enunciado.length * 4.4
  doc.setFont('helvetica', 'normal')
  for (const [f, [a, b]] of [
    [0, [0, 1]],
    [1, [2, 3]],
  ]) {
    doc.text(opciones[a], M + 4, c.y + 3.4)
    doc.text(opciones[b], M + 6 + col, c.y + 3.4)
    c.y += filas[f] * 4.2
  }
  c.y += 3
}

function renglones(doc, c, n) {
  const ancho = doc.internal.pageSize.getWidth()
  doc.setDrawColor(...FORMAL.linea)
  doc.setLineWidth(0.2)
  for (let i = 0; i < n; i += 1) {
    c.cabe(8)
    c.y += 8
    doc.line(M, c.y, ancho - M, c.y)
  }
  c.y += 3
}

// ── La lámina de 1.° de Primaria ─────────────────────────────────────────────

function sol(doc, x, y, r) {
  doc.setLineWidth(0.6)
  doc.circle(x, y, r)
  for (let k = 0; k < 8; k += 1) {
    const a = (k * Math.PI) / 4
    doc.line(x + Math.cos(a) * (r + 1.5), y + Math.sin(a) * (r + 1.5), x + Math.cos(a) * (r + 5), y + Math.sin(a) * (r + 5))
  }
}
function casa(doc, x, y, l) {
  doc.setLineWidth(0.6)
  doc.rect(x, y, l, l * 0.8)
  doc.triangle(x - 2, y, x + l + 2, y, x + l / 2, y - l * 0.55)
  doc.rect(x + l * 0.4, y + l * 0.4, l * 0.22, l * 0.4)
}
function cara(doc, x, y, r) {
  doc.setLineWidth(0.6)
  doc.circle(x, y, r)
  doc.circle(x - r * 0.35, y - r * 0.2, 0.8, 'F')
  doc.circle(x + r * 0.35, y - r * 0.2, 0.8, 'F')
  doc.lines([[r * 0.35, r * 0.25], [r * 0.35, -r * 0.25]], x - r * 0.35, y + r * 0.3)
}

function lamina(doc, c) {
  const ancho = doc.internal.pageSize.getWidth()
  const centro = ancho / 2
  doc.setTextColor(...FORMAL.texto)
  doc.setDrawColor(...FORMAL.texto)
  // Cada signo en su lugar, repartidos a lo ancho: con charSpace, jsPDF centra
  // mal y el último número se salía de la hoja.
  const fila = (texto, tam, y) => {
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(tam)
    const signos = texto.split(/\s+/).filter(Boolean)
    const paso = (ancho - 2 * M - 20) / signos.length
    signos.forEach((s, i) => doc.text(s, M + 10 + paso * (i + 0.5), y, { align: 'center' }))
  }
  const rotulo = (texto, y) => {
    doc.setFont('times', 'italic')
    doc.setFontSize(9)
    doc.setTextColor(...FORMAL.suave)
    doc.text(texto, M, y)
    doc.setTextColor(...FORMAL.texto)
  }
  let y = c.y + 4
  rotulo('Vocales', y)
  fila('a e i o u', 40, y + 16)
  y += 26
  rotulo('Letras', y)
  fila('m p s l', 36, y + 15)
  y += 24
  rotulo('Palabras', y)
  const xs = [M + 25, centro, ancho - M - 25]
  sol(doc, xs[0], y + 14, 7)
  cara(doc, xs[1], y + 14, 8)
  casa(doc, xs[2] - 9, y + 12, 18)
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(22)
  ;['sol', 'mamá', 'casa'].forEach((w, i) => doc.text(w, xs[i], y + 38, { align: 'center' }))
  y += 46
  rotulo('Números', y)
  fila('1 2 3 4 5 6 7 8 9', 30, y + 14)
  y += 22
  rotulo('Figuras', y)
  doc.setLineWidth(0.8)
  doc.circle(xs[0], y + 14, 9)
  doc.rect(xs[1] - 9, y + 5, 18, 18)
  doc.triangle(xs[2] - 10, y + 23, xs[2] + 10, y + 23, xs[2], y + 4)
  y += 30
  rotulo('Sigue la serie', y)
  const paso = 22
  for (let k = 0; k < 5; k += 1) {
    const x = M + 25 + k * paso
    if (k % 2 === 0) doc.circle(x, y + 12, 6)
    else doc.rect(x - 6, y + 6, 12, 12)
  }
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(26)
  doc.text('?', M + 25 + 5 * paso, y + 15, { align: 'center' })
  y += 26
  rotulo('Dibujo y escritura', y)
  casa(doc, M + 18, y + 12, 16)
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(20)
  doc.text('La casa es grande.', M + 55, y + 18)
  c.y = y + 30
}

// ── El cuadernillo del estudiante ────────────────────────────────────────────

export async function crearPruebaPdf({ curso, config = {}, armado }) {
  const doc = await nuevoDoc()
  const c = cursor(doc)
  c.y = encabezado(doc, { titulo: `DIAGNÓSTICO DE INICIO ${GESTION_DIAG}`, curso, config, armado })
  const { datos, prueba, escolar } = armado
  const idx = indicesDe(prueba)

  if (datos.individual) {
    parrafo(doc, c, 'Lámina para el estudiante. La maestra o el maestro la muestra durante la prueba individual (ver la guía).', {
      tam: 9.5,
      estilo: 'italic',
      color: FORMAL.suave,
    })
    lamina(doc, c)
    pieFormal(doc, `Diagnóstico de inicio ${GESTION_DIAG} · ${cursoConNivel(escolar, armado.grado)}`)
    return doc
  }

  doc.setFont('helvetica', 'normal')
  doc.setFontSize(10)
  doc.setTextColor(...FORMAL.texto)
  const ancho = doc.internal.pageSize.getWidth()
  doc.text('Nombre: ____________________________________________', M, c.y + 4)
  doc.text('Fecha: ______________', ancho - M, c.y + 4, { align: 'right' })
  c.y += 9
  parrafo(
    doc,
    c,
    `Lee con atención. Marca tus respuestas en la HOJA DE RESPUESTAS, rellenando bien el círculo. En Escritura, escribe en esta hoja. Las preguntas ${idx.esc[0] + 1} a ${idx.esc.at(-1) + 1} de la hoja de respuestas las llena tu maestra o maestro: déjalas en blanco.`,
    { tam: 9.5, estilo: 'italic' },
  )

  seccion(doc, c, 'PARTE 1 · LECTURA')
  parrafo(doc, c, datos.lectura.titulo, { tam: 12, estilo: 'bold', despues: 2 })
  for (const p of datos.lectura.texto.split('\n')) parrafo(doc, c, p, { tam: 11, despues: 2.5 })
  c.y += 2
  idx.lec.forEach((i) => preguntaOpcion(doc, c, i + 1, prueba.preguntas[i]))

  seccion(doc, c, 'PARTE 2 · ESCRITURA')
  parrafo(doc, c, datos.escritura.consigna, { tam: 11, estilo: 'bold', despues: 1 })
  parrafo(doc, c, 'Antes de escribir, piensa qué vas a decir. Al terminar, lee tu texto y corrige lo que haga falta.', {
    tam: 9.5,
    estilo: 'italic',
    color: FORMAL.suave,
  })
  renglones(doc, c, escolar === 'secundaria' ? 22 : armado.grado <= 3 ? 10 : 16)

  seccion(doc, c, 'PARTE 3 · MATEMÁTICA')
  parrafo(doc, c, 'Puedes hacer tus cálculos en esta hoja. Marca en la hoja de respuestas la opción correcta.', {
    tam: 9.5,
    estilo: 'italic',
    color: FORMAL.suave,
  })
  idx.mat.forEach((i) => preguntaOpcion(doc, c, i + 1, prueba.preguntas[i]))

  pieFormal(doc, `Diagnóstico de inicio ${GESTION_DIAG} · ${cursoConNivel(escolar, armado.grado)}`)
  return doc
}

/** Las hojas de respuestas: las de las pruebas de burbujas, con el QR del diagnóstico. */
export async function crearHojasDiagnosticoPdf({ curso, config = {}, armado, enBlanco = 2 }) {
  const { crearHojasPdf } = await import('./hojaRespuestasPdf.js')
  return crearHojasPdf({
    trabajo: {
      id: ID_PRUEBA,
      titulo: `Diagnóstico de inicio ${GESTION_DIAG}`,
      fecha: hoyIso(),
      prueba: armado.prueba,
    },
    curso,
    config,
    enBlanco,
  })
}

// ── La guía del maestro ──────────────────────────────────────────────────────

export async function crearGuiaPdf({ curso, config = {}, armado }) {
  const { default: autoTable } = await import('jspdf-autotable')
  const doc = await nuevoDoc()
  const c = cursor(doc)
  const { datos, prueba, escolar, grado } = armado
  const idx = indicesDe(prueba)
  const totales = totalesDe(prueba)
  const rango = (k) => `${idx[k][0] + 1} a ${idx[k].at(-1) + 1}`
  const ancho = doc.internal.pageSize.getWidth()
  c.y = encabezado(doc, { titulo: `GUÍA DEL MAESTRO · DIAGNÓSTICO ${GESTION_DIAG}`, curso, config, armado })

  const aviso = doc.splitTextToSize(AVISO_PROPUESTA, ancho - 2 * M - 8)
  cajaFormal(doc, M, c.y, ancho - 2 * M, aviso.length * 4 + 6)
  doc.setFont('times', 'italic')
  doc.setFontSize(9.5)
  doc.setTextColor(...FORMAL.texto)
  doc.text(aviso, M + 4, c.y + 5)
  c.y += aviso.length * 4 + 10

  parrafo(doc, c, `Qué mide: ${datos.mide}, que es lo que el estudiante debería traer al empezar ${cursoConNivel(escolar, grado)}. Se da el primer día o en la primera semana, antes de avanzar temas nuevos.`)

  seccion(doc, c, 'CÓMO APLICARLA')
  const pasos = datos.individual
    ? [
        'Es INDIVIDUAL: un estudiante a la vez, de 8 a 10 minutos cada uno, mientras el resto del curso trabaja en una actividad tranquila (dibujar, armar rompecabezas). Puede repartirla en la primera y la segunda semana.',
        'Tenga a mano la lámina impresa, diez objetos para contar (tapas, piedritas) y tres objetos de distinto tamaño. Para la primera tarea, escriba el nombre del estudiante y otros tres en una hoja.',
        `Use una hoja de respuestas por estudiante. En cada tarea rellene 1 si la hizo solo y 0 si no la hizo o necesitó mucha ayuda. Lectura son las preguntas ${rango('lec')}, Escritura ${rango('esc')} y Matemática ${rango('mat')}.`,
        'Hable con calma y en el idioma del niño. Si se pone nervioso, deje la tarea y vuelva a ella al final: el diagnóstico es para saber cómo ayudarlo, no para calificarlo.',
      ]
    : [
        `Dos momentos: el primero, Lectura y Escritura (${escolar === 'secundaria' ? '30 y 35' : '25 y 30'} minutos); otro día, Matemática (${escolar === 'secundaria' ? 35 : 30} minutos).`,
        'Reparta el cuadernillo y una hoja de respuestas con el nombre de cada estudiante (vienen con su QR). Lea en voz alta las instrucciones y haga un ejemplo de cómo rellenar un círculo.',
        grado === 2 && escolar === 'primaria'
          ? 'En 2.° de Primaria puede leer en voz alta las PREGUNTAS, pero no el texto: si un estudiante no logra leer el texto solo, eso ya es un dato del diagnóstico. Anótelo.'
          : 'No lea el texto en voz alta ni explique las preguntas: lo que se mide es lo que el estudiante logra solo.',
        `Las preguntas ${rango('esc')} de la hoja son los criterios de Escritura: las rellena usted después, con la rúbrica de esta guía (0, 1 o 2 en cada criterio).`,
      ]
  pasos.forEach((p, i) => parrafo(doc, c, `${i + 1}. ${p}`, { sangria: 2 }))

  seccion(doc, c, 'CÓMO CORREGIRLA')
  ;[
    'Corrija la escritura con la rúbrica y rellene en la hoja de cada estudiante el 0, 1 o 2 de cada criterio.',
    'En PDCFaster abra Cuaderno, Diagnóstico de inicio, Registrar, y pase las hojas por la cámara: suma sola las tres partes. Si prefiere, escriba los puntajes a mano en la misma pantalla.',
    'La app separa al curso por nivel en cada parte, arma los grupos y le propone las actividades de nivelación para sus PDC de febrero y marzo.',
  ].forEach((p, i) => parrafo(doc, c, `${i + 1}. ${p}`, { sangria: 2 }))

  if (datos.individual) {
    seccion(doc, c, 'LAS TAREAS')
    autoTable(doc, {
      startY: c.y,
      margin: { left: M, right: M },
      rowPageBreak: 'avoid',
      head: [['N.°', 'Parte', 'Tarea', 'Puntos']],
      body: prueba.preguntas.map((p, i) => [String(i + 1), nombreParte(p.parte), p.texto, '0 o 1']),
      headStyles: CABECERA_TABLA,
      styles: { ...CELDAS_FORMALES, fontSize: 8.5, cellPadding: 1.6 },
      columnStyles: { 0: { cellWidth: 10 }, 1: { cellWidth: 24 }, 3: { cellWidth: 16 } },
    })
    c.y = doc.lastAutoTable.finalY + 4
  } else {
    seccion(doc, c, 'CLAVE DE RESPUESTAS')
    const clave = [...idx.lec, ...idx.mat].map((i) => [String(i + 1), nombreParte(prueba.preguntas[i].parte), LETRAS[prueba.preguntas[i].correcta]])
    const mitad = Math.ceil(clave.length / 2)
    autoTable(doc, {
      startY: c.y,
      margin: { left: M, right: M },
      rowPageBreak: 'avoid',
      head: [['N.°', 'Parte', 'Resp.', 'N.°', 'Parte', 'Resp.']],
      body: clave.slice(0, mitad).map((f, k) => [...f, ...(clave[mitad + k] ?? ['', '', ''])]),
      headStyles: CABECERA_TABLA,
      styles: { ...CELDAS_FORMALES, fontSize: 9, cellPadding: 1.4, halign: 'center' },
    })
    c.y = doc.lastAutoTable.finalY + 4

    seccion(doc, c, `RÚBRICA DE ESCRITURA (PREGUNTAS ${rango('esc')})`)
    autoTable(doc, {
      startY: c.y,
      margin: { left: M, right: M },
      rowPageBreak: 'avoid',
      head: [['N.°', 'Criterio', '0', '1', '2']],
      body: CRITERIOS_ESCRITURA[escolar].map((cr, k) => [String(idx.esc[k] + 1), cr, 'No lo logra', 'Lo logra en parte', 'Lo logra']),
      headStyles: CABECERA_TABLA,
      styles: { ...CELDAS_FORMALES, fontSize: 8.5, cellPadding: 1.6 },
      columnStyles: { 0: { cellWidth: 10 }, 2: { cellWidth: 20 }, 3: { cellWidth: 22 }, 4: { cellWidth: 16 } },
    })
    c.y = doc.lastAutoTable.finalY + 4
  }

  seccion(doc, c, 'NIVELES')
  const e = (v) => etiquetaNivel(escolar, v)
  const corte = (total, x) => Math.ceil(total * x - 1e-9)
  autoTable(doc, {
    startY: c.y,
    margin: { left: M, right: M },
    head: [['Parte', 'Sobre', e('N'), e('P'), e('L')]],
    body: PARTES.map(({ k, nombre }) => {
      const t = totales[k]
      const p = corte(t, UMBRALES.P)
      const l = corte(t, UMBRALES.L)
      return [nombre, String(t), `0 a ${p - 1}`, `${p} a ${l - 1}`, `${l} a ${t}`]
    }),
    headStyles: CABECERA_TABLA,
    styles: { ...CELDAS_FORMALES, fontSize: 9, cellPadding: 1.6, halign: 'center' },
  })
  c.y = doc.lastAutoTable.finalY + 3
  parrafo(
    doc,
    c,
    `${e('L')}: 70 % o más de la parte. ${e('P')}: de 40 % a 69 %. ${e('N')}: menos de 40 %. Es el criterio de PDCFaster: el Ministerio todavía no publicó una escala para este diagnóstico.`,
    { tam: 9, estilo: 'italic', color: FORMAL.suave },
  )

  pieFormal(doc, `Guía del diagnóstico de inicio ${GESTION_DIAG} · ${cursoConNivel(escolar, grado)}`)
  return doc
}

// ── El informe para la dirección ─────────────────────────────────────────────

export async function crearInformePdf({ curso, config = {}, armado, resumen, nivelacion = [] }) {
  const { default: autoTable } = await import('jspdf-autotable')
  const doc = await nuevoDoc()
  const c = cursor(doc)
  const { escolar, grado } = armado
  const e = (v) => etiquetaNivel(escolar, v)
  const ancho = doc.internal.pageSize.getWidth()
  c.y = encabezado(doc, { titulo: `INFORME DEL DIAGNÓSTICO DE INICIO ${GESTION_DIAG}`, curso, config, armado })
  parrafo(
    doc,
    c,
    `Maestra/o: ${config?.maestro || '______________________'}    ·    Estudiantes en la lista: ${resumen.estudiantes}    ·    Con diagnóstico: ${resumen.evaluados}    ·    Fecha: ${hoyIso().split('-').reverse().join('/')}`,
    { tam: 9.5 },
  )

  seccion(doc, c, '1. RESULTADOS POR PARTE')
  const pct = (n, de) => (de ? `${n} (${Math.round((n / de) * 100)} %)` : '0')
  autoTable(doc, {
    startY: c.y,
    margin: { left: M, right: M },
    head: [['Parte', e('N'), e('P'), e('L'), 'Sin dato']],
    body: PARTES.map(({ k, nombre }) => {
      const p = resumen.partes[k]
      const de = p.N.length + p.P.length + p.L.length
      return [nombre, pct(p.N.length, de), pct(p.P.length, de), pct(p.L.length, de), String(p.sin.length)]
    }),
    headStyles: CABECERA_TABLA,
    styles: { ...CELDAS_FORMALES, fontSize: 9.5, cellPadding: 1.8, halign: 'center' },
    columnStyles: { 0: { halign: 'left' } },
  })
  c.y = doc.lastAutoTable.finalY + 4

  seccion(doc, c, '2. GRUPOS DE NIVELACIÓN')
  parrafo(doc, c, `Por parte, cada estudiante en el grupo de su nivel. Los grupos rotan por estaciones en las horas de clase (${NORMA.rm}, Art. 50).`, {
    tam: 9,
    estilo: 'italic',
    color: FORMAL.suave,
  })
  for (const { k, nombre } of PARTES) {
    const p = resumen.partes[k]
    if (!p.N.length && !p.P.length && !p.L.length) continue
    const filas = Math.max(p.N.length, p.P.length, p.L.length)
    autoTable(doc, {
      startY: c.y,
      margin: { left: M, right: M },
      rowPageBreak: 'avoid',
      head: [
        [{ content: nombre.toUpperCase(), colSpan: 3, styles: { halign: 'left' } }],
        ORDEN_NIVELES.map((v) => `${e(v)} · ${GRUPOS[v]}`),
      ],
      body: Array.from({ length: filas }, (_, i) => ORDEN_NIVELES.map((v) => p[v][i] ?? '')),
      headStyles: CABECERA_TABLA,
      styles: { ...CELDAS_FORMALES, fontSize: 8.5, cellPadding: 1.2 },
    })
    c.y = doc.lastAutoTable.finalY + 3
  }

  seccion(doc, c, '3. PLAN DE NIVELACIÓN (FEBRERO Y MARZO)')
  if (!nivelacion.length)
    parrafo(doc, c, 'El curso logró las tres partes en su mayoría: se avanza con el plan del año y se acompaña a los pocos estudiantes en En proceso dentro de cada clase.')
  nivelacion.forEach((s, i) => {
    const cuantos = `${s.n} de ${s.de} estudiantes en ${e('N')} o ${e('P')}`
    if (escolar === 'secundaria') {
      const cap = CAPACIDADES.find((x) => x.k === s.capacidad)
      parrafo(doc, c, `${i + 1}. ${nombreParte(s.parte)} (${cuantos}). Capacidad de la Estrategia Nacional: ${cap?.nombre ?? s.capacidad}.`, { estilo: 'bold', despues: 0.5 })
      if (cap) parrafo(doc, c, cap.descripcion, { tam: 9.5, sangria: 4 })
    } else {
      parrafo(doc, c, `${i + 1}. ${nombreParte(s.parte)} (${cuantos}).`, { estilo: 'bold', despues: 0.5 })
      if (s.objetivo)
        parrafo(doc, c, `Objetivo: ${s.objetivo.objetivo} (${s.objetivo.dominio}, aprendizaje fundamental de ${s.grado}.° de Primaria, Anexo 1 de la Estrategia 2026).`, {
          tam: 9.5,
          sangria: 4,
        })
    }
  })
  parrafo(doc, c, 'Las actividades por estaciones de cada objetivo van en el apartado de fortalecimiento de los PDC de febrero y marzo. Al cierre del primer trimestre se vuelve a verificar con la misma prueba o con la Ruta de refuerzo.', {
    tam: 9.5,
  })

  c.cabe(34)
  c.y += 20
  doc.setDrawColor(...FORMAL.texto)
  doc.setLineWidth(0.3)
  const w = 62
  doc.line(M + 8, c.y, M + 8 + w, c.y)
  doc.line(ancho - M - 8 - w, c.y, ancho - M - 8, c.y)
  doc.setFont('times', 'normal')
  doc.setFontSize(9.5)
  doc.setTextColor(...FORMAL.texto)
  doc.text('Maestra/o', M + 8 + w / 2, c.y + 4.5, { align: 'center' })
  doc.text('Directora/Director', ancho - M - 8 - w / 2, c.y + 4.5, { align: 'center' })

  marcaDeAguaEnTodasLasHojas(doc, config?.identidad)
  pieFormal(doc, `Diagnóstico de inicio ${GESTION_DIAG} · ${cursoConNivel(escolar, grado)} · propuesta PDCFaster, no es nota`)
  return doc
}
