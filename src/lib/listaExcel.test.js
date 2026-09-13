import { describe, it, expect } from 'vitest'
import { cursosDesdeHojas, reconocerCurso, reconocerInstitucion, textoCelda } from './listaExcel.js'

const resumen = (grupos) => grupos.map((g) => [g.label, g.students.map((s) => s.name)])

describe('reconocer el curso en un texto', () => {
  it('las formas en que se escribe un curso', () => {
    expect(reconocerCurso('3° A')).toMatchObject({ grado: '3', paralelo: 'A' })
    expect(reconocerCurso('3ro "B"')).toMatchObject({ grado: '3', paralelo: 'B' })
    expect(reconocerCurso('TERCERO DE SECUNDARIA "A"')).toMatchObject({ grado: '3', paralelo: 'A', nivel: 'Secundaria' })
    expect(reconocerCurso('Curso: 5to B')).toMatchObject({ grado: '5', paralelo: 'B' })
    expect(reconocerCurso('Año de escolaridad: 2 Paralelo: C')).toMatchObject({ grado: '2', paralelo: 'C' })
    expect(reconocerCurso('Primero de Primaria - Turno Tarde')).toMatchObject({ grado: '1', nivel: 'Primaria', turno: 'TARDE' })
  })

  it('una fila de estudiante no es un curso', () => {
    expect(reconocerCurso('1 MAMANI QUISPE ANA')).toBeNull()
    expect(reconocerCurso('LISTA DE ESTUDIANTES')).toBeNull()
  })

  it('el nombre de una hoja se lee sin exigir marca', () => {
    expect(reconocerCurso('3A', { estricto: false })).toMatchObject({ grado: '3', paralelo: 'A' })
    expect(reconocerCurso('Hoja1', { estricto: false })).toBeNull()
  })
})

describe('las cuatro formas de lista', () => {
  it('1. una hoja por curso, con el curso en el nombre de la hoja', () => {
    const { grupos } = cursosDesdeHojas(
      [
        { nombre: '1ro A', filas: [['N°', 'Apellidos y nombres'], [1, 'Mamani Quispe Juan'], [2, 'Choque Flores Ana']] },
        { nombre: '2do B', filas: [['N°', 'Apellidos y nombres'], [1, 'Condori Luna Pedro']] },
      ],
      { nivelPorDefecto: 'Secundaria' },
    )
    expect(resumen(grupos)).toEqual([
      ['Secundaria · 1° A', ['MAMANI QUISPE JUAN', 'CHOQUE FLORES ANA']],
      ['Secundaria · 2° B', ['CONDORI LUNA PEDRO']],
    ])
    expect(grupos.every((g) => !g.porConfirmar)).toBe(true)
  })

  it('2. una sola hoja con columnas de curso y paralelo', () => {
    const { grupos } = cursosDesdeHojas([
      {
        nombre: 'Lista',
        filas: [
          ['Nivel', 'Curso', 'Paralelo', 'Apellido paterno', 'Apellido materno', 'Nombres', 'RUDE'],
          ['Primaria', '4°', 'A', 'Mamani', 'Quispe', 'Juan', '80981234567890'],
          ['Primaria', '4°', 'B', 'Choque', 'Flores', 'Ana', ''],
          ['Primaria', '4°', 'A', 'Condori', 'Luna', 'Pedro', ''],
        ],
      },
    ])
    expect(resumen(grupos)).toEqual([
      ['Primaria · 4° A', ['MAMANI QUISPE JUAN', 'CONDORI LUNA PEDRO']],
      ['Primaria · 4° B', ['CHOQUE FLORES ANA']],
    ])
    expect(grupos[0].students[0].rude).toBe('80981234567890')
  })

  it('3. una hoja con títulos entre bloques', () => {
    const { grupos } = cursosDesdeHojas([
      {
        nombre: 'Hoja1',
        filas: [
          ['UNIDAD EDUCATIVA 25 DE MAYO'],
          ['TERCERO DE SECUNDARIA "A"'],
          ['N°', 'NOMBRE COMPLETO', 'GÉNERO'],
          [1, 'MAMANI QUISPE JUAN', 'M'],
          [2, 'CHOQUE FLORES ANA', 'F'],
          [],
          ['TERCERO DE SECUNDARIA "B"'],
          [1, 'CONDORI LUNA PEDRO', 'M'],
          ['TOTAL', 3],
        ],
      },
    ])
    expect(resumen(grupos)).toEqual([
      ['Secundaria · 3° A', ['MAMANI QUISPE JUAN', 'CHOQUE FLORES ANA']],
      ['Secundaria · 3° B', ['CONDORI LUNA PEDRO']],
    ])
    expect(grupos[0].students[1].gender).toBe('F')
  })

  it('4. el curso escrito arriba de la tabla', () => {
    const { grupos } = cursosDesdeHojas(
      [{ nombre: 'Hoja1', filas: [['Curso: 5to B'], ['Nro', 'Estudiante'], [1, 'Mamani Quispe Juan'], [2, 'Choque Flores Ana']] }],
      { nivelPorDefecto: 'Primaria' },
    )
    expect(resumen(grupos)).toEqual([['Primaria · 5° B', ['MAMANI QUISPE JUAN', 'CHOQUE FLORES ANA']]])
  })
})

describe('lo que no se inventa', () => {
  it('sin curso en ninguna parte quedan juntos, por confirmar, y se avisa', () => {
    const { grupos, avisos } = cursosDesdeHojas([
      { nombre: 'Hoja1', filas: [['Apellidos y nombres'], ['Mamani Quispe Juan'], ['Choque Flores Ana']] },
    ])
    expect(grupos).toHaveLength(1)
    expect(grupos[0].porConfirmar).toBe(true)
    expect(grupos[0].label).toContain('curso sin grado')
    expect(avisos.join(' ')).toMatch(/sin curso reconocible/)
  })

  it('sin fila de títulos encuentra la columna que tiene nombres', () => {
    const { grupos } = cursosDesdeHojas(
      [{ nombre: '6to A', filas: [[1, 'Mamani Quispe Juan', 12], [2, 'Choque Flores Ana', 11]] }],
      { nivelPorDefecto: 'Secundaria' },
    )
    expect(resumen(grupos)).toEqual([['Secundaria · 6° A', ['MAMANI QUISPE JUAN', 'CHOQUE FLORES ANA']]])
  })

  it('un estudiante repetido en la misma lista cuenta una vez', () => {
    const { grupos } = cursosDesdeHojas(
      [{ nombre: '1ro A', filas: [['Estudiante'], ['Mamani Quispe Juan'], ['MAMANI QUISPE JUAN']] }],
      { nivelPorDefecto: 'Primaria' },
    )
    expect(grupos[0].students).toHaveLength(1)
  })

  it('lee la unidad educativa escrita arriba', () => {
    expect(
      reconocerInstitucion([{ nombre: 'H', filas: [['UNIDAD EDUCATIVA: 25 DE MAYO   SIE 62440019'], ['Curso: 1ro A']] }]),
    ).toEqual({ name: '25 DE MAYO', code: '62440019' })
  })
})

describe('las celdas numéricas y de fecha', () => {
  it('un RUDE guardado como número sale entero, no «8.09812E+13»', () => {
    expect(textoCelda(80981234567890)).toBe('80981234567890')
    expect(textoCelda(new Date(2012, 4, 9))).toBe('09/05/2012')
    expect(textoCelda(null)).toBe('')
  })
})

describe('un registro con el curso en la cabecera (caso real, 2026-09-13)', () => {
  // Siete hojas «6A»…«4C». Arriba de cada una: el título del trimestre y un renglón
  // «Unidad Educativa: … A | Nivel: Primario | … | Curso: 6A». Se juntaban los 229
  // estudiantes en un falso «3°» por el «TERCER TRIMESTRE».
  const hoja = (curso, n) => ({
    nombre: curso,
    filas: [
      ['REGISTRO DE EVALUACIÓN — TERCER TRIMESTRE'],
      [],
      [`Unidad Educativa: Juan Herschel A | Nivel: Primario | Turno: Mañana | Gestión: 2026 | Área: Educación Física y Deportes | Curso: ${curso}`],
      [],
      ['N°', 'APELLIDOS Y NOMBRES', 'SEM 1', 'PRESENTES', 'SER 1', 'PROM. SER', 'NOTA FINAL'],
      ...Array.from({ length: n }, (_, i) => [i + 1, `Mamani Prueba ${['Ana', 'Luis', 'Rosa', 'Juan'][i]}`, '', 0, '', '', '']),
    ],
  })

  it('cada hoja es su curso, con su paralelo y el nivel «Primario» reconocido', () => {
    const { grupos, avisos } = cursosDesdeHojas([hoja('6A', 3), hoja('6B', 2), hoja('4C', 4)])
    expect(grupos.map((g) => [g.label, g.students.length])).toEqual([
      ['Primaria · 4° C', 4],
      ['Primaria · 6° A', 3],
      ['Primaria · 6° B', 2],
    ])
    expect(grupos.every((g) => !g.porConfirmar)).toBe(true)
    expect(avisos).toEqual([])
  })

  it('el trimestre no es un curso, y la «A» del nombre de la unidad no es el paralelo', () => {
    expect(reconocerCurso('REGISTRO DE EVALUACIÓN — TERCER TRIMESTRE')).toBeNull()
    expect(reconocerCurso('3er trimestre')).toBeNull()
    expect(reconocerCurso('Unidad Educativa: Juan Herschel A | Nivel: Primario | Curso: 6B')).toMatchObject({
      grado: '6',
      paralelo: 'B',
      nivel: 'Primaria',
      fuerte: true,
    })
  })
})
