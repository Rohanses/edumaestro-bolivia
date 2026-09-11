import { parseSieLines } from '../sieParser.js'
import { normalizar, fechaValida } from './domain.js'

export const FORMATOS = '.xlsx,.xls,.csv,.pdf,.docx,.txt,.md,.jpg,.jpeg,.png,.webp'
const MAX_BYTES = 20 * 1024 * 1024
function fecha(raw) {
  const s = String(raw ?? '').trim()
  if (fechaValida(s)) return s
  const match = s.match(/^(\d{1,2})[/-](\d{1,2})[/-](\d{4})$/)
  return match ? `${match[3]}-${match[2].padStart(2, '0')}-${match[1].padStart(2, '0')}` : s
}
const ALIAS = {
  name: ['nombre completo', 'apellidos y nombres', 'estudiante', 'nombre', 'nombres'],
  surname: ['apellidos', 'apellido'],
  group: ['curso', 'grupo', 'grado'],
  parallel: ['paralelo'],
  birthDate: ['fecha de nacimiento', 'fecha nacimiento', 'nacimiento'],
  rude: ['rude', 'codigo rude'],
}
export function tablaEstudiantes(rows, sheetName = '') {
  const headerIndex = rows.findIndex((r) => r.some((c) => ALIAS.name.includes(normalizar(c))))
  if (headerIndex < 0) return []
  const header = rows[headerIndex].map(normalizar)
  const coursePattern = /^([1-6])\s*[.º°]*\s*([A-Z])$/i
  const headingCourse = rows
    .slice(0, headerIndex)
    .flat()
    .map(String)
    .map((cell) => cell.match(/\bcurso\s*:\s*([1-6]\s*[.º°]*\s*[A-Z])\b/i)?.[1])
    .find(Boolean)
  const course = (headingCourse || sheetName.trim()).match(coursePattern)
  const fallbackGroup = course ? `${course[1]} ${course[2].toUpperCase()}` : ''
  const index = Object.fromEntries(
    Object.entries(ALIAS).map(([k, aliases]) => [k, header.findIndex((c) => aliases.includes(c))]),
  )
  return rows
    .slice(headerIndex + 1)
    .filter((r) => r[index.name] != null && String(r[index.name]).trim())
    .map((r) => ({
      name: [r[index.surname], r[index.name]].filter(Boolean).join(' ').trim(),
      group:
        [r[index.group], r[index.parallel]]
          .filter((v) => v != null && v !== '')
          .join(' ')
          .trim() || fallbackGroup,
      birthDate: fecha(r[index.birthDate]),
      rude: String(r[index.rude] ?? '').trim(),
    }))
}
export function estudiantesDeTexto(text, filename = '') {
  const parsed = parseSieLines(text.split(/\r?\n/), filename)
  if (parsed.students.length)
    return parsed.students.map((s) => ({
      name: s.name,
      rude: s.rude,
      birthDate: fecha(s.birthDate),
      group: `${s.grade} ${s.parallel}`.trim(),
    }))
  // Se muestran como borradores. Nunca se inventa RUDE, fecha ni curso.
  const table = tablaEstudiantes(text.split(/\r?\n/).map((l) => l.split(/\t|\||;/)))
  if (table.length) return table
  return text
    .split(/\r?\n/)
    .map((s) => s.trim())
    .filter(Boolean)
    .map((name) => ({ name, group: '', rude: '', birthDate: '', requiresSelection: true }))
}
async function reconocer(image, onProgress) {
  const { createWorker } = await import('tesseract.js')
  const worker = await createWorker('spa', 1, {
    workerPath: `${import.meta.env.BASE_URL}ocr/worker.min.js`,
    corePath: `${import.meta.env.BASE_URL}ocr/core`,
    langPath: `${import.meta.env.BASE_URL}ocr/lang`,
    logger: (m) =>
      onProgress?.(
        `${m.status === 'recognizing text' ? 'Reconociendo texto' : 'Preparando lector'} ${Math.round((m.progress || 0) * 100)}%`,
      ),
  })
  try {
    return (await worker.recognize(image)).data.text
  } finally {
    await worker.terminate()
  }
}
export async function leerDocumento(file, onProgress) {
  if (file.size > MAX_BYTES)
    throw new Error('El archivo supera 20 MB. Divide el documento en partes.')
  const ext = file.name.split('.').at(-1).toLowerCase()
  const bytes = await file.arrayBuffer()
  if (['xlsx', 'xls', 'csv'].includes(ext)) {
    const XLSX = await import('xlsx-js-style')
    const book = XLSX.read(bytes, { type: 'array', cellDates: false, cellNF: true, raw: true })
    const sheets = book.SheetNames.map((name) => {
      const sheet = book.Sheets[name]
      // Las fechas de Excel son números con formato; convertirlas antes de leer
      // evita confundir dd/mm con mm/dd y perder el siglo. CSV conserva texto.
      for (const key of Object.keys(sheet)) {
        const cell = sheet[key]
        if (!key.startsWith('!') && cell.t === 'n' && cell.z && XLSX.SSF.is_date(cell.z)) {
          const d = XLSX.SSF.parse_date_code(cell.v)
          if (d)
            sheet[key] = {
              t: 's',
              v: `${String(d.y).padStart(4, '0')}-${String(d.m).padStart(2, '0')}-${String(d.d).padStart(2, '0')}`,
            }
        }
      }
      return { name, rows: XLSX.utils.sheet_to_json(sheet, { header: 1, raw: false, defval: '' }) }
    })
    return {
      text: sheets.map((s) => s.rows.map((r) => r.join('\t')).join('\n')).join('\n'),
      students: sheets.flatMap((s) => tablaEstudiantes(s.rows, s.name)),
      sheets: sheets.map((s) => s.name),
    }
  }
  if (ext === 'docx') {
    const mammoth = await import('mammoth/mammoth.browser')
    // Solo texto: no se inyecta HTML procedente del documento en la interfaz.
    const { value } = await mammoth.extractRawText({ arrayBuffer: bytes })
    const { value: html } = await mammoth.convertToHtml({ arrayBuffer: bytes })
    const document = new DOMParser().parseFromString(html, 'text/html')
    const students = [...document.querySelectorAll('table')].flatMap((table) =>
      tablaEstudiantes(
        [...table.querySelectorAll('tr')].map((tr) =>
          [...tr.querySelectorAll('td,th')].map((cell) => cell.textContent),
        ),
      ),
    )
    return {
      text: value,
      students: students.length ? students : estudiantesDeTexto(value, file.name),
    }
  }
  if (ext === 'pdf') {
    const pdfjs = await import('pdfjs-dist')
    const { default: workerSrc } = await import('pdfjs-dist/build/pdf.worker.min.mjs?url')
    pdfjs.GlobalWorkerOptions.workerSrc = workerSrc
    const pdf = await pdfjs.getDocument({ data: bytes }).promise
    try {
      if (pdf.numPages > 50) throw new Error('Divide el PDF en documentos de hasta 50 páginas.')
      const pages = []
      for (let i = 1; i <= pdf.numPages; i++) {
        onProgress?.(`Leyendo página ${i} de ${pdf.numPages}`)
        const page = await pdf.getPage(i)
        const content = await page.getTextContent()
        const rows = new Map()
        for (const item of content.items) {
          const y = Math.round(item.transform?.[5] || 0)
          if (!rows.has(y)) rows.set(y, [])
          rows.get(y).push(item)
        }
        let text = [...rows.entries()]
          .sort((a, b) => b[0] - a[0])
          .map(([, items]) =>
            items
              .sort((a, b) => a.transform[4] - b.transform[4])
              .map((v) => v.str)
              .join(' '),
          )
          .join('\n')
        if (text.replace(/\s/g, '').length < 15) {
          const viewport = page.getViewport({ scale: 1.7 })
          const canvas = document.createElement('canvas')
          canvas.width = viewport.width
          canvas.height = viewport.height
          await page.render({ canvasContext: canvas.getContext('2d'), viewport }).promise
          text = await reconocer(canvas, onProgress)
          canvas.width = 0
          canvas.height = 0
        }
        pages.push(text)
      }
      const text = pages.join('\n')
      return { text, students: estudiantesDeTexto(text, file.name) }
    } finally {
      await pdf.destroy()
    }
  }
  if (['jpg', 'jpeg', 'png', 'webp'].includes(ext)) {
    const text = await reconocer(file, onProgress)
    return { text, students: estudiantesDeTexto(text, file.name) }
  }
  if (['txt', 'md'].includes(ext)) {
    const text = await file.text()
    return { text, students: estudiantesDeTexto(text, file.name) }
  }
  throw new Error('Formato no compatible. Para Word antiguo (.doc), guarda una copia .docx.')
}
export function proponerDocumento(text) {
  const type =
    ['citación', 'informe', 'memorándum', 'solicitud'].find((s) =>
      normalizar(text).includes(normalizar(s)),
    ) || 'otro'
  const dates = [...text.matchAll(/\b\d{1,2}[/-]\d{1,2}[/-]\d{4}\b/g)]
    .map((m) => fecha(m[0]))
    .filter(fechaValida)
  return {
    type,
    title:
      text
        .split(/\r?\n/)
        .find((v) => v.trim())
        ?.slice(0, 160) || '',
    suggestedDates: [...new Set(dates)],
    dueDate: '',
    text,
  }
}
