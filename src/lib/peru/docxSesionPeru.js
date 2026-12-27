import {
  AlignmentType,
  BorderStyle,
  Document,
  Packer,
  PageBreak,
  Paragraph,
  ShadingType,
  Table,
  TableCell,
  TableRow,
  TextRun,
  VerticalAlign,
  WidthType,
} from 'docx'
import { competencia } from './cneb.js'
import { criteriosDeLaSesion, gradoConCiclo, nombreArchivo } from './sesionPeru.js'
import { LENGUAS, REVISADO_POR_HABLANTE, palabrasDe } from './contextoAndino.js'

/**
 * Word de la sesión de aprendizaje peruana (prueba piloto, 27-12-2026).
 * Hoja A4 vertical, como la que se entrega en las II.EE. del Perú, en blanco y
 * negro con encabezados grises para que se imprima bien en cualquier
 * fotocopiadora. El orden de las partes es el de `sesionPeru.js`.
 */

const GRIS = 'E3E3E3'
const FUENTE = 'Arial'
const ANCHO = 11906 - 2 * 1000 // A4 menos márgenes, en twips
const FILAS_COTEJO = 25

const t = (text, o = {}) => new TextRun({ text: String(text ?? ''), font: FUENTE, size: 20, ...o })
const p = (hijos, o = {}) =>
  new Paragraph({ children: Array.isArray(hijos) ? hijos : [hijos], spacing: { after: 60 }, ...o })

/** Varias líneas del docente (separadas por salto) → un párrafo por línea. */
function lineas(texto, { vinetas = false } = {}) {
  const ls = String(texto ?? '')
    .split('\n')
    .map((l) => l.trim())
    .filter(Boolean)
  if (!ls.length) return [p(t(''))]
  return ls.map((l) => p(t(vinetas ? `• ${l}` : l)))
}

function celda(hijos, { ancho, gris = false, negrita = false, span } = {}) {
  const children = (Array.isArray(hijos) ? hijos : [hijos]).map((h) =>
    typeof h === 'string' ? p(t(h, { bold: negrita })) : h,
  )
  return new TableCell({
    children,
    width: ancho ? { size: ancho, type: WidthType.DXA } : undefined,
    columnSpan: span,
    verticalAlign: VerticalAlign.TOP,
    shading: gris ? { type: ShadingType.CLEAR, color: 'auto', fill: GRIS } : undefined,
    margins: { top: 60, bottom: 60, left: 90, right: 90 },
  })
}

function tabla(filas, anchos) {
  return new Table({
    rows: filas,
    width: { size: ANCHO, type: WidthType.DXA },
    columnWidths: anchos,
  })
}

const titulo = (texto) =>
  new Paragraph({
    children: [t(texto, { bold: true, size: 22 })],
    spacing: { before: 200, after: 80 },
  })

function datosInformativos(d) {
  const filas = [
    ['Institución educativa', d.institucion],
    ['UGEL', d.ugel],
    [
      'Grado y sección',
      [gradoConCiclo(d.grado), d.seccion && `sección «${d.seccion}»`].filter(Boolean).join(', '),
    ],
    ['Área', d.area],
    ['Docente', d.docente],
    ['Fecha', d.fecha],
    ['Duración', d.duracion],
  ]
  const a = [Math.round(ANCHO * 0.3), ANCHO - Math.round(ANCHO * 0.3)]
  return tabla(
    filas.map(
      ([k, v]) =>
        new TableRow({
          children: [
            celda(k, { ancho: a[0], gris: true, negrita: true }),
            celda(v || '', { ancho: a[1] }),
          ],
        }),
    ),
    a,
  )
}

function propositos(s) {
  const a = [0.25, 0.23, 0.24, 0.14, 0.14].map((x) => Math.round(ANCHO * x))
  const cab = [
    'Competencia y capacidades',
    'Desempeño precisado',
    'Criterios de evaluación',
    'Evidencia',
    'Instrumento',
  ]
  const filas = [
    new TableRow({
      tableHeader: true,
      children: cab.map((c, i) => celda(c, { ancho: a[i], gris: true, negrita: true })),
    }),
  ]
  for (const x of s.propositos ?? []) {
    const comp = competencia(s.datos?.area, x.competencia)
    const nombre = comp?.nombre ?? x.competencia
    if (!nombre) continue
    filas.push(
      new TableRow({
        children: [
          celda(
            [p(t(nombre, { bold: true })), ...(x.capacidades ?? []).map((c) => p(t(`• ${c}`)))],
            { ancho: a[0] },
          ),
          celda(lineas(x.desempeno), { ancho: a[1] }),
          celda(
            (x.criterios ?? []).filter((c) => String(c).trim()).map((c) => p(t(`• ${c.trim()}`))),
            { ancho: a[2] },
          ),
          celda(lineas(x.evidencia), { ancho: a[3] }),
          celda(x.instrumento || '', { ancho: a[4] }),
        ],
      }),
    )
  }
  return tabla(filas, a)
}

function enfoque(e = {}) {
  const a = [0.3, 0.25, 0.45].map((x) => Math.round(ANCHO * x))
  return tabla(
    [
      new TableRow({
        children: ['Enfoque transversal', 'Valor', 'Actitud observable'].map((c, i) =>
          celda(c, { ancho: a[i], gris: true, negrita: true }),
        ),
      }),
      new TableRow({
        children: [
          celda(e.enfoque || '', { ancho: a[0] }),
          celda(e.valor || '', { ancho: a[1] }),
          celda(lineas(e.actitud), { ancho: a[2] }),
        ],
      }),
    ],
    a,
  )
}

function preparacion(pr = {}) {
  const a = [Math.round(ANCHO / 2), ANCHO - Math.round(ANCHO / 2)]
  return tabla(
    [
      new TableRow({
        children: ['¿Qué hacer antes de la sesión?', 'Recursos y materiales'].map((c, i) =>
          celda(c, { ancho: a[i], gris: true, negrita: true }),
        ),
      }),
      new TableRow({
        children: [
          celda(lineas(pr.antes, { vinetas: true }), { ancho: a[0] }),
          celda(lineas(pr.materiales, { vinetas: true }), { ancho: a[1] }),
        ],
      }),
    ],
    a,
  )
}

const MOMENTOS = [
  ['inicio', 'Inicio'],
  ['desarrollo', 'Desarrollo'],
  ['cierre', 'Cierre'],
]

function momentos(m = {}) {
  const a = [0.16, 0.72, 0.12].map((x) => Math.round(ANCHO * x))
  return tabla(
    [
      new TableRow({
        tableHeader: true,
        children: ['Momento', 'Estrategias y actividades', 'Tiempo'].map((c, i) =>
          celda(c, { ancho: a[i], gris: true, negrita: true }),
        ),
      }),
      ...MOMENTOS.map(
        ([k, nombre]) =>
          new TableRow({
            children: [
              celda(nombre, { ancho: a[0], negrita: true }),
              celda(lineas(m[k]?.actividades, { vinetas: true }), { ancho: a[1] }),
              celda(m[k]?.minutos ? `${m[k].minutos} min` : '', { ancho: a[2] }),
            ],
          }),
      ),
    ],
    a,
  )
}

function reflexion(preguntas = []) {
  return preguntas
    .filter((q) => String(q).trim())
    .flatMap((q) => [p(t(q, { bold: true })), p(t('_'.repeat(90), { color: '999999' }))])
}

function firmas() {
  const sinBorde = { style: BorderStyle.NONE, size: 0, color: 'FFFFFF' }
  const bordes = { top: sinBorde, bottom: sinBorde, left: sinBorde, right: sinBorde }
  const mitad = Math.round(ANCHO / 2)
  const f = (rol) =>
    new TableCell({
      borders: bordes,
      width: { size: mitad, type: WidthType.DXA },
      children: [
        new Paragraph({
          spacing: { before: 700 },
          alignment: AlignmentType.CENTER,
          children: [t('______________________________')],
        }),
        new Paragraph({ alignment: AlignmentType.CENTER, children: [t(rol, { bold: true })] }),
      ],
    })
  return new Table({
    rows: [new TableRow({ children: [f('Docente'), f('V.° B.° Dirección')] })],
    width: { size: ANCHO, type: WidthType.DXA },
    columnWidths: [mitad, mitad],
    borders: { ...bordes, insideHorizontal: sinBorde, insideVertical: sinBorde },
  })
}

/** Anexo: una columna por criterio, para marcar ✓ (logrado) o ✗ (aún no). */
function listaDeCotejo(s) {
  const crit = criteriosDeLaSesion(s)
  const nro = 500
  const nombre = Math.round(ANCHO * 0.34)
  const resto = ANCHO - nro - nombre
  const cada = crit.length ? Math.floor(resto / crit.length) : resto
  const a = [nro, nombre, ...(crit.length ? crit.map(() => cada) : [resto])]
  const cab = new TableRow({
    tableHeader: true,
    children: [
      celda('N.º', { ancho: a[0], gris: true, negrita: true }),
      celda('Apellidos y nombres', { ancho: a[1], gris: true, negrita: true }),
      ...(crit.length
        ? crit.map((c, i) =>
            celda(p(t(c, { bold: true, size: 16 })), { ancho: a[i + 2], gris: true }),
          )
        : [celda('Criterios', { ancho: resto, gris: true, negrita: true })]),
    ],
  })
  const filas = Array.from(
    { length: FILAS_COTEJO },
    (_, i) =>
      new TableRow({
        children: [
          celda(String(i + 1), { ancho: a[0] }),
          celda('', { ancho: a[1] }),
          ...a.slice(2).map((w) => celda('', { ancho: w })),
        ],
      }),
  )
  return tabla([cab, ...filas], a)
}

/** Apoyo EIB: saludo y palabras castellano → lengua originaria. */
function apoyoEib(eib = {}) {
  const lengua = LENGUAS[eib.lengua]
  if (!lengua) return []
  const filas = palabrasDe(eib.lengua, eib.grupos)
  const a = [Math.round(ANCHO / 2), ANCHO - Math.round(ANCHO / 2)]
  const out = [
    p([t('Saludo para el inicio: ', { bold: true }), t(lengua.saludo, { italics: true })]),
  ]
  if (filas.length)
    out.push(
      tabla(
        [
          new TableRow({
            tableHeader: true,
            children: [
              celda('Castellano', { ancho: a[0], gris: true, negrita: true }),
              celda(lengua.nombre, { ancho: a[1], gris: true, negrita: true }),
            ],
          }),
          ...filas.map(
            (f) =>
              new TableRow({
                children: [celda(f.es, { ancho: a[0] }), celda(f.lo, { ancho: a[1] })],
              }),
          ),
        ],
        a,
      ),
    )
  if (!REVISADO_POR_HABLANTE)
    out.push(
      p(
        t(
          'Palabras de apoyo: la escritura y el uso cambian según la zona. Ajústalas con los sabios y las familias de tu comunidad.',
          { italics: true, size: 16 },
        ),
      ),
    )
  return out
}

const ROMANOS = ['I', 'II', 'III', 'IV', 'V', 'VI', 'VII', 'VIII', 'IX', 'X']

export function documentoSesionPeru(s) {
  const d = s?.datos ?? {}
  // Las partes opcionales (situación, EIB) corren la numeración: se numera al armar.
  const partes = [
    ['DATOS INFORMATIVOS', [datosInformativos(d)]],
    s?.contexto?.situacion?.trim() && ['SITUACIÓN SIGNIFICATIVA', lineas(s.contexto.situacion)],
    ['PROPÓSITOS DE APRENDIZAJE', [propositos(s)]],
    ['ENFOQUE TRANSVERSAL', [enfoque(s?.enfoque)]],
    ['PREPARACIÓN DE LA SESIÓN', [preparacion(s?.preparacion)]],
    ['MOMENTOS DE LA SESIÓN', [momentos(s?.momentos)]],
    LENGUAS[s?.eib?.lengua] && ['APOYO EN LENGUA ORIGINARIA (EIB)', apoyoEib(s.eib)],
    ['REFLEXIÓN DEL DOCENTE', reflexion(s?.reflexion)],
  ].filter(Boolean)
  const hijos = [
    new Paragraph({
      alignment: AlignmentType.CENTER,
      spacing: { after: 60 },
      children: [t('SESIÓN DE APRENDIZAJE', { bold: true, size: 28 })],
    }),
    new Paragraph({
      alignment: AlignmentType.CENTER,
      spacing: { after: 160 },
      children: [t(`«${s?.titulo || ''}»`, { bold: true, size: 24 })],
    }),
    ...partes.flatMap(([nombre, cuerpo], i) => [titulo(`${ROMANOS[i]}. ${nombre}`), ...cuerpo]),
    firmas(),
    new Paragraph({ children: [new PageBreak()] }),
    titulo('ANEXO: LISTA DE COTEJO'),
    p(t(`${s?.titulo || ''} · ${d.area || ''} · ${d.grado || ''} grado`, { italics: true })),
    p(t('Marca ✓ si el estudiante lo logra y ✗ si aún no lo logra.', { size: 18 })),
    listaDeCotejo(s),
  ]
  return new Document({
    creator: 'PDCFaster',
    title: `Sesión de aprendizaje: ${s?.titulo || ''}`,
    sections: [
      {
        properties: {
          page: {
            size: { width: 11906, height: 16838 },
            margin: { top: 1000, bottom: 1000, left: 1000, right: 1000 },
          },
        },
        children: hijos,
      },
    ],
  })
}

export async function generarDocxSesionPeruBlob(s) {
  const blob = await Packer.toBlob(documentoSesionPeru(s))
  return { blob, nombre: nombreArchivo(s) }
}
