import { test, expect } from '@playwright/test'

test('registro, asistencia, evaluación y exportación sin conexión', async ({ page }, testInfo) => {
  await page.goto('/e2e/seguimiento-harness.html')
  await page.getByRole('button', { name: 'Incorporar estudiantes', exact: true }).click()
  const csv =
    'Nombre completo,Curso,Paralelo,Fecha de nacimiento,RUDE\nAna Ejemplo,4,A,09/08/2017,00123456789123\nLuis Ejemplo,4,A,10/07/2017,00123456789124'
  await page
    .getByLabel('Cargar Excel, CSV, PDF o Word (.docx)')
    .setInputFiles({ name: 'lista.csv', mimeType: 'text/csv', buffer: Buffer.from(csv) })
  await page.getByRole('button', { name: 'Confirmar e incorporar 2 estudiantes' }).click()
  await expect(page.getByText('Registro confirmado.', { exact: false })).toBeVisible()
  await page.getByRole('button', { name: 'Clase', exact: true }).click()
  await page.getByRole('button', { name: 'Ana Ejemplo: A', exact: true }).click()
  await expect(page.getByText('Estado: A', { exact: true })).toBeVisible()
  await page.reload()
  await page.getByRole('button', { name: 'Clase', exact: true }).click()
  await expect(page.getByText('Estado: A', { exact: true })).toBeVisible()
  await page.getByText('Más herramientas', { exact: true }).click()
  await page.getByRole('button', { name: 'Evaluaciones', exact: true }).click()
  await page.getByLabel('Actividad y criterio observado').fill('Recorrer una línea con control')
  await page.getByLabel('Ámbito', { exact: true }).selectOption('Equilibrio')
  await page.getByLabel('Medida (opcional)').fill('12')
  await page.getByLabel('Unidad (cm, s, aciertos…)').fill('s')
  await page.getByRole('button', { name: 'Guardar evidencia', exact: true }).click()
  await expect(page.getByText('Recorrer una línea con control · observado')).toBeVisible()
  await page.getByRole('button', { name: 'Cuaderno', exact: true }).click()
  await expect(page.getByText('Pendiente', { exact: true }).first()).toBeVisible()
  const download = page.waitForEvent('download')
  await page.getByRole('button', { name: 'Descargar cuaderno Excel' }).click()
  const workbook = await download
  expect(workbook.suggestedFilename()).toBe('cuaderno-seguimiento-trimestre-1.xlsx')
  await workbook.saveAs(testInfo.outputPath('cuaderno.xlsx'))
  await page.getByRole('button', { name: 'Preparar informe para revisión' }).click()
  const pdf = page.waitForEvent('download')
  await page.getByRole('button', { name: 'Descargar informe PDF' }).click()
  const report = await pdf
  expect(report.suggestedFilename()).toContain('informe-Ana Ejemplo')
  await report.saveAs(testInfo.outputPath('informe.pdf'))
  await page.screenshot({ path: testInfo.outputPath('cuaderno-desktop.png'), fullPage: true })
  await page.setViewportSize({ width: 390, height: 844 })
  await page.screenshot({ path: testInfo.outputPath('cuaderno-movil.png'), fullPage: true })
  await page.getByRole('button', { name: /Sincronizar/ }).click()
  await expect(page.getByRole('alert')).toContainText('este equipo')
})

test('escáner OCR local propone texto y mantiene la fecha de agenda pendiente', async ({
  page,
}) => {
  const { default: sharp } = await import('sharp')
  const buffer = await sharp(
    Buffer.from(
      '<svg width="1100" height="450" xmlns="http://www.w3.org/2000/svg"><rect width="100%" height="100%" fill="white"/><g font-family="Arial" font-size="42" fill="black"><text x="40" y="90">CITACION</text><text x="40" y="170">Reunion de familias</text><text x="40" y="250">Fecha: 15/09/2026</text><text x="40" y="330">Asunto: seguimiento educativo</text></g></svg>',
    ),
  )
    .png()
    .toBuffer()
  await page.goto('/e2e/seguimiento-harness.html')
  await page.getByText('Más herramientas', { exact: true }).click()
  await page.getByRole('button', { name: 'Documentos', exact: true }).click()
  await page
    .getByLabel('Cargar documento', { exact: true })
    .setInputFiles({ name: 'citacion.png', mimeType: 'image/png', buffer })
  await expect(page.getByLabel('Texto extraído, editable')).toHaveValue(/Reunion de familias/i, {
    timeout: 60000,
  })
  await expect(page.getByLabel('Fecha confirmada para agenda (opcional)')).toHaveValue('')
  await page.getByLabel('Fecha confirmada para agenda (opcional)').fill('2026-09-15')
  await page.getByLabel('Acción pendiente / motivo de la fecha').fill('Reunión de seguimiento')
  await page.getByRole('button', { name: 'Confirmar documento y agenda' }).click()
  await expect(page.getByText('Documento registrado.', { exact: false })).toBeVisible()
})

test('Word tabulado conserva las columnas de la lista', async ({ page }) => {
  const { Document, Packer, Table, TableRow, TableCell, Paragraph } = await import('docx')
  const rows = [
    ['Nombre completo', 'Curso', 'Paralelo'],
    ['Ejemplo Word', '5', 'B'],
  ]
  const file = await Packer.toBuffer(
    new Document({
      sections: [
        {
          children: [
            new Table({
              rows: rows.map(
                (r) =>
                  new TableRow({
                    children: r.map((s) => new TableCell({ children: [new Paragraph(s)] })),
                  }),
              ),
            }),
          ],
        },
      ],
    }),
  )
  await page.goto('/e2e/seguimiento-harness.html')
  await page.getByRole('button', { name: 'Incorporar estudiantes', exact: true }).click()
  await page.getByLabel('Cargar Excel, CSV, PDF o Word (.docx)').setInputFiles({
    name: 'lista.docx',
    mimeType: 'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
    buffer: file,
  })
  await expect(
    page.getByRole('button', { name: 'Confirmar e incorporar 1 estudiantes' }),
  ).toBeVisible()
  await expect(page.getByLabel('name Ejemplo Word', { exact: true })).toHaveValue('Ejemplo Word')
})
