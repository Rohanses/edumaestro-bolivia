import { expect, it } from 'vitest'
import { estudiantesDeTexto } from './importar.js'

it('el texto sin estructura requiere selección explícita antes de crear filas', () => {
  const rows = estudiantesDeTexto('UNIDAD EDUCATIVA\nLISTA GENERAL\nAna Pérez\nFirma del director')
  expect(rows.length).toBeGreaterThan(0)
  expect(rows.every((r) => r.requiresSelection)).toBe(true)
})
it('mantiene los nombres de una tabla con encabezados reconocidos', () => {
  const rows = estudiantesDeTexto('Nombre completo;Curso\nAna Pérez;4 A')
  expect(rows).toEqual([{ name: 'Ana Pérez', group: '4 A', rude: '', birthDate: '' }])
})
