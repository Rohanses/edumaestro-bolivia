import autoTable from 'jspdf-autotable'
import { COMPRIMIR } from './pdfComprimido.js'
import {
  ANULADA,
  TIPOS,
  analisisPorPregunta,
  corregir,
  etiquetasDe,
  numeroDe,
  ordenDeVersion,
  puntajeDePrueba,
  textoNumero,
  tipoDe,
} from './hojaRespuestas.js'
import { claveEstudiante } from './asistenciaCuaderno.js'
import { crearCuestionarioPdf, crearHojasPdf } from './hojaRespuestasPdf.js'
import { cursosDeEvaluacion } from './evaluacionesCuaderno.js'

/**
 * «Imprimir varias» de la sección Evaluaciones: arma lo elegido de varias
 * pruebas y varios cursos (lib/evaluacionesCuaderno.js → planDeImpresion).
 *
 * Un solo PDF, en el orden en que el maestro lo usa: primero los cuestionarios
 * (para fotocopiar), después cada curso con una hoja que lo anuncia (sus hojas
 * de respuestas y sus resultados) y al final las claves, que no deben quedar
 * entre las hojas que se reparten. Si pasa de PAGINAS_UN_PDF, un .zip con un
 * PDF por curso: un PDF de cien páginas no se llega a armar en el celular.
 *
 * Todo el texto pasa por Helvetica de jsPDF (WinAnsi): nada de emojis.
 */

const COLOR = { texto: [31, 41, 55], suave: [110, 118, 130], primario: [30, 91, 184] }
const txt = (v) => String(v ?? '').trim()
const ddmmaaaa = (iso) => (iso ? `${iso.slice(8, 10)}/${iso.slice(5, 7)}/${iso.slice(0, 4)}` : '')
const M = 18

async function nuevoDoc() {
  const { jsPDF } = await import('jspdf')
  // jsPDF nace con una página en blanco; todo se agrega con addPage y al
  // final se quita esa primera (terminar()).
  return new jsPDF({ compress: COMPRIMIR, orientation: 'portrait', unit: 'mm', format: 'letter' })
}

function terminar(doc) {
  if (doc.getNumberOfPages() > 1) doc.deletePage(1)
  return doc
}

function encabezado(doc, titulo, linea) {
  doc.setTextColor(...COLOR.texto)
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(13)
  doc.text(txt(titulo), M, M)
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(9)
  doc.setTextColor(...COLOR.suave)
  doc.text(linea.filter(Boolean).join(' · '), M, M + 6)
}

/** La hoja que anuncia un curso entre las hojas de varios cursos. */
function paginaSeparadora(doc, { curso, items, trimestre, config }) {
  doc.addPage('letter', 'portrait')
  const ancho = doc.internal.pageSize.getWidth()
  doc.setDrawColor(...COLOR.primario)
  doc.setLineWidth(1.2)
  doc.line(M, 70, ancho - M, 70)
  doc.setTextColor(...COLOR.primario)
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(30)
  doc.text(txt(curso.label), ancho / 2, 95, { align: 'center' })
  doc.setTextColor(...COLOR.texto)
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(12)
  const lineas = items.map((i) => `${txt(i.trabajo.titulo)} · ${ddmmaaaa(i.trabajo.fecha)}`)
  doc.text(lineas, ancho / 2, 110, { align: 'center' })
  doc.setFontSize(9)
  doc.setTextColor(...COLOR.suave)
  doc.text(
    [`${(curso.students ?? []).length} estudiantes`, trimestre, txt(config.institucion)]
      .filter(Boolean)
      .join(' · '),
    ancho / 2,
    110 + lineas.length * 6 + 6,
    { align: 'center' },
  )
}

/** La clave del maestro: las respuestas correctas en columnas. */
function paginaClave(doc, { evaluacion, config }) {
  doc.addPage('letter', 'portrait')
  const t = evaluacion.items[0].trabajo
  encabezado(doc, `CLAVE · ${t.titulo}`, [
    cursosDeEvaluacion(evaluacion),
    `${t.prueba.preguntas.length} preguntas, sobre ${puntajeDePrueba(t.prueba.preguntas)}`,
    txt(config.institucion),
    'Sólo para el maestro',
  ])
  // Con dos versiones, una columna de claves por versión: la B en su orden.
  const versiones = t.prueba.versiones ? ['A', 'B'] : ['A']
  const filas = 20
  const colAncho = 34
  let x0 = M
  for (const v of versiones) {
    const orden = ordenDeVersion(t.prueba, v)
    if (versiones.length > 1) {
      doc.setFont('helvetica', 'bold')
      doc.setFontSize(11)
      doc.setTextColor(...COLOR.primario)
      doc.text(`VERSIÓN ${v}`, x0, M + 15)
    }
    doc.setFontSize(10)
    orden.forEach((original, i) => {
      const p = t.prueba.preguntas[original]
      const x = x0 + Math.floor(i / filas) * colAncho
      const y = M + 22 + (i % filas) * 7
      doc.setFont('helvetica', 'normal')
      doc.setTextColor(...COLOR.suave)
      doc.text(`${i + 1}.`, x + 8, y, { align: 'right' })
      doc.setFont('helvetica', 'bold')
      doc.setTextColor(...COLOR.texto)
      const marca =
        p.anulada === ANULADA.QUITAR
          ? 'anulada'
          : p.anulada === ANULADA.TODOS
            ? 'buena a todos'
            : tipoDe(p) === TIPOS.ABIERTA
              ? `abierta (0-${p.opciones.length - 1})`
              : tipoDe(p) === TIPOS.NUMERICA
                ? textoNumero(numeroDe(p.correcta), p.decimales ?? 0)
                : Number.isInteger(p.correcta)
                  ? etiquetasDe(p)[p.correcta]
                  : '_'
      doc.text(marca, x + 11, y)
    })
    x0 += Math.ceil(orden.length / filas) * colAncho + 8
  }
}

/** Los resultados de una prueba en un curso: aciertos por estudiante. */
function paginaResultados(doc, { item, lecturas, config }) {
  doc.addPage('letter', 'portrait')
  const { curso, trabajo } = item
  const leidas = lecturas?.[curso.id]?.[trabajo.id] ?? {}
  const total = puntajeDePrueba(trabajo.prueba.preguntas)
  encabezado(doc, `RESULTADOS · ${trabajo.titulo}`, [
    txt(curso.label),
    ddmmaaaa(trabajo.fecha),
    `sobre ${total}`,
    txt(config.institucion),
  ])
  const filas = (curso.students ?? []).map((s, i) => {
    const l = leidas[claveEstudiante(s, curso)]
    const n = l ? corregir(trabajo.prueba.preguntas, l.r) : null
    return [
      i + 1,
      txt(s.name),
      n ? `${n.aciertos} de ${total}` : 'sin hoja',
      n ? `${Math.round((n.aciertos / total) * 100)}%` : '',
    ]
  })
  autoTable(doc, {
    startY: M + 11,
    head: [['N°', 'APELLIDOS Y NOMBRES', 'ACIERTOS', '%']],
    body: filas,
    theme: 'grid',
    styles: { fontSize: 8.5, cellPadding: 1.4, textColor: COLOR.texto },
    headStyles: { fillColor: [234, 241, 251], textColor: COLOR.texto, fontStyle: 'bold' },
    columnStyles: {
      0: { cellWidth: 10, halign: 'center' },
      2: { cellWidth: 26 },
      3: { cellWidth: 16 },
    },
    margin: { left: M, right: M },
  })
  const analisis = analisisPorPregunta(trabajo.prueba.preguntas, leidas).filter(
    (a) => a.porcentaje !== null && !a.anulada,
  )
  if (analisis.length) {
    const dificiles = [...analisis].sort((a, b) => a.porcentaje - b.porcentaje).slice(0, 5)
    const y = (doc.lastAutoTable?.finalY ?? M + 20) + 7
    doc.setFontSize(9)
    doc.setTextColor(...COLOR.suave)
    doc.text(
      doc.splitTextToSize(
        `Preguntas con menos aciertos: ${dificiles
          .map(
            (a) =>
              `P${a.numero} (${a.porcentaje}%${a.masElegidaMal ? `, marcaron ${a.masElegidaMal.letra}` : ''})`,
          )
          .join(' · ')}`,
        doc.internal.pageSize.getWidth() - 2 * M,
      ),
      M,
      y,
    )
  }
}

/**
 * Las notas de todas las pruebas del curso que se imprimen, en una tabla:
 * una fila por estudiante, una columna por prueba y el promedio en %.
 */
function paginaNotas(doc, { curso, items, lecturas, config, trimestre }) {
  doc.addPage('letter', 'portrait')
  const pruebas = [...items]
    .sort((a, b) => a.trabajo.fecha.localeCompare(b.trabajo.fecha))
    .map((i) => i.trabajo)
  encabezado(doc, `NOTAS DE LAS PRUEBAS · ${txt(curso.label)}`, [
    trimestre,
    `${pruebas.length} ${pruebas.length === 1 ? 'prueba' : 'pruebas'}`,
    txt(config.institucion),
  ])
  const filas = (curso.students ?? []).map((s, n) => {
    const clave = claveEstudiante(s, curso)
    const pct = []
    const celdas = pruebas.map((t) => {
      const l = lecturas?.[curso.id]?.[t.id]?.[clave]
      if (!l) return '-'
      const r = corregir(t.prueba.preguntas, l.r)
      pct.push(r.aciertos / Math.max(1, r.total))
      return `${r.aciertos}/${r.total}`
    })
    const prom = pct.length
      ? `${Math.round((pct.reduce((a, b) => a + b, 0) / pct.length) * 100)}%`
      : ''
    return [n + 1, txt(s.name), ...celdas, prom]
  })
  autoTable(doc, {
    startY: M + 11,
    head: [
      [
        'N°',
        'APELLIDOS Y NOMBRES',
        ...pruebas.map((t) => `${txt(t.titulo).slice(0, 18)}\n${ddmmaaaa(t.fecha).slice(0, 5)}`),
        'PROM.',
      ],
    ],
    body: filas,
    theme: 'grid',
    styles: {
      fontSize: pruebas.length > 5 ? 7 : 8.5,
      cellPadding: 1.2,
      textColor: COLOR.texto,
      halign: 'center',
    },
    headStyles: { fillColor: [234, 241, 251], textColor: COLOR.texto, fontStyle: 'bold' },
    columnStyles: { 0: { cellWidth: 9 }, 1: { halign: 'left' } },
    margin: { left: M, right: M },
  })
}

async function agregarCurso(doc, { bloque, que, lecturas, config, conSeparador, trimestreDe }) {
  if (conSeparador) {
    paginaSeparadora(doc, {
      curso: bloque.curso,
      items: bloque.items,
      trimestre: trimestreDe?.(bloque.items[0]?.trimestreId),
      config,
    })
  }
  for (const item of bloque.items) {
    if (que.hojas) await crearHojasPdf({ trabajo: item.trabajo, curso: item.curso, config, doc })
  }
  if (que.resultados) {
    for (const item of bloque.items) paginaResultados(doc, { item, lecturas, config })
  }
  if (que.notas) {
    paginaNotas(doc, {
      curso: bloque.curso,
      items: bloque.items,
      lecturas,
      config,
      trimestre: trimestreDe?.(bloque.items[0]?.trimestreId),
    })
  }
}

async function agregarPruebas(
  doc,
  { porPrueba, config, soloCuestionarios = false, soloClaves = false },
) {
  if (!soloClaves) {
    for (const p of porPrueba.filter((x) => x.cuestionario)) {
      const item = p.evaluacion.items[0]
      for (const version of item.trabajo.prueba.versiones ? ['A', 'B'] : ['A']) {
        await crearCuestionarioPdf({
          trabajo: item.trabajo,
          curso: item.curso,
          config,
          doc,
          cursoTexto: cursosDeEvaluacion(p.evaluacion),
          version,
        })
      }
    }
  }
  if (!soloCuestionarios) {
    for (const p of porPrueba.filter((x) => x.clave))
      paginaClave(doc, { evaluacion: p.evaluacion, config })
  }
}

const seguro = (s) =>
  txt(s)
    .replace(/[\\/:*?"<>|]+/g, '-')
    .slice(0, 60)

/**
 * @param plan  lo de planDeImpresion()
 * @param que   { hojas, cuestionario, clave, resultados }
 * @param trimestreDe (id) => 'Tercer trimestre'
 * @returns { tipo: 'pdf', blob, nombre } o { tipo: 'zip', archivos: [{ nombre, datos }], nombre }
 */
export async function armarImpresion({
  plan,
  que,
  lecturas = {},
  config = {},
  titulo = 'Evaluaciones',
  trimestreDe,
}) {
  if (!plan.enZip) {
    const doc = await nuevoDoc()
    await agregarPruebas(doc, { porPrueba: plan.porPrueba, config, soloCuestionarios: true })
    for (const bloque of plan.porCurso) {
      await agregarCurso(doc, {
        bloque,
        que,
        lecturas,
        config,
        conSeparador: plan.porCurso.length > 1,
        trimestreDe,
      })
    }
    await agregarPruebas(doc, { porPrueba: plan.porPrueba, config, soloClaves: true })
    return { tipo: 'pdf', blob: terminar(doc).output('blob'), nombre: `${seguro(titulo)}.pdf` }
  }
  const archivos = []
  if (plan.porPrueba.length) {
    const doc = await nuevoDoc()
    await agregarPruebas(doc, { porPrueba: plan.porPrueba, config })
    archivos.push({
      nombre: '0 - Cuestionarios y claves.pdf',
      datos: new Uint8Array(terminar(doc).output('arraybuffer')),
    })
  }
  for (const bloque of plan.porCurso) {
    const doc = await nuevoDoc()
    await agregarCurso(doc, { bloque, que, lecturas, config, conSeparador: false, trimestreDe })
    archivos.push({
      nombre: `${seguro(bloque.curso.label)}.pdf`,
      datos: new Uint8Array(terminar(doc).output('arraybuffer')),
    })
  }
  return { tipo: 'zip', archivos, nombre: `${seguro(titulo)}.zip` }
}
