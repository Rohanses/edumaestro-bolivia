import { expect, it } from 'vitest'
import { estudiantesDeTexto, tablaEstudiantes } from './importar.js'

it('lee registros trimestrales con curso en la hoja y omite filas vacías', () => {
  const rows = [
    ['REGISTRO DE EVALUACIÓN'],
    [],
    ['N°', 'APELLIDOS Y NOMBRES', 'SEM 1'],
    [1, 'Estudiante de prueba'],
    [2, ''],
    [],
  ]
  expect(tablaEstudiantes(rows, '4B')).toEqual([
    { name: 'Estudiante de prueba', group: '4 B', birthDate: '', rude: '' },
  ])
})
it('prioriza el curso explícito de cada estudiante y luego el encabezado', () => {
  const rows = [
    ['Unidad Educativa | Curso: 6A'],
    ['Nombre completo', 'Curso'],
    ['Ejemplo Uno', '5 B'],
    ['Ejemplo Dos', ''],
  ]
  expect(tablaEstudiantes(rows, 'Hoja1').map((s) => s.group)).toEqual(['5 B', '6 A'])
})

it('el texto sin estructura requiere selección explícita antes de crear filas', () => {
  const rows = estudiantesDeTexto('UNIDAD EDUCATIVA\nLISTA GENERAL\nAna Pérez\nFirma del director')
  expect(rows.length).toBeGreaterThan(0)
  expect(rows.every((r) => r.requiresSelection)).toBe(true)
})
it('mantiene los nombres de una tabla con encabezados reconocidos', () => {
  const rows = estudiantesDeTexto('Nombre completo;Curso\nAna Pérez;4 A')
  expect(rows).toEqual([{ name: 'Ana Pérez', group: '4 A', rude: '', birthDate: '' }])
})
