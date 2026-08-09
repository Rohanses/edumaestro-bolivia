import { describe, it, expect } from 'vitest'
import { parseSieLines, normalizeText, slug } from './sieParser.js'

// Nómina SIE sintética (datos ficticios) que reproduce el formato real: nivel,
// «Año de Escolaridad», «Paralelo» y turno en LÍNEAS SEPARADAS, más un resumen
// final tipo página 6 que NO debe generar cursos.
const lines = [
  'SISTEMA DE INFORMACIÓN EDUCATIVA',
  'UNIDAD EDUCATIVA: 62440019 - 25 DE MAYO',
  'ESTUDIANTES INSCRITOS - GESTIÓN 2026',
  'No Código Rude Carnet Nombre Completo Género Fecha Nacimiento Matrícula',
  'Inicial en Familia Comunitaria',
  'MAÑANA',
  'Año de Escolaridad : 1',
  'Paralelo : A',
  '1 6244001920263974 17280017 ARCE ASTORGA RAIMY ZAED M 15 de nov. de 2021 BOLIVIA Beni VACA DIEZ RIBERALTA EFECTIVO',
  '2 624400192026247A 17099344 PARDO CRUZ LETI DANIELA F 6 de mar. de 2022 BOLIVIA Pando NICOLÁS SUÁREZ COBIJA EFECTIVO',
  'Año de Escolaridad : 2',
  'Paralelo : A',
  '3 6244001920267162 16489939 LIMPIAS MAYO YARELI F 9 de set. de 2020 BOLIVIA Beni VACA DIEZ RIBERALTA EFECTIVO',
  'Secundaria Comunitaria Productiva',
  'MAÑANA',
  'Año de Escolaridad : 4',
  'Paralelo : A',
  '4 624400192017001 FRANCO SEKIMOTO GARY SAIR M 17 de oct. de 2012 BOLIVIA Beni VACA DIEZ RIBERALTA EFECTIVO',
  // Resumen final (tipo página 6): no debe crear cursos ni estudiantes.
  'TURNO NIVEL AÑO DE ESCOLARIDAD PARALELO',
  '1 A 4 2 1',
  'Total Nivel Inicial en Familia Comunitaria 5 2 1',
]

const r = parseSieLines(lines, 'test.pdf')

describe('parseSieLines', () => {
  it('detecta la institución (código y nombre limpio)', () => {
    expect(r.institution.code).toBe('62440019')
    expect(r.institution.name).toBe('25 DE MAYO')
  })

  it('separa los cursos por nivel · año · paralelo', () => {
    expect(r.groups).toHaveLength(3)
    const labels = r.groups.map((g) => g.label)
    expect(labels).toContain('Inicial en Familia Comunitaria · 1° A')
    expect(labels).toContain('Inicial en Familia Comunitaria · 2° A')
    expect(labels).toContain('Secundaria Comunitaria Productiva · 4° A')
  })

  it('cuenta estudiantes por curso', () => {
    const inicial1 = r.groups.find((g) => g.grade === '1' && g.level.includes('Inicial'))
    expect(inicial1.students).toHaveLength(2)
  })

  it('acepta RUDE con letra final', () => {
    const s = r.students.find((x) => x.rude === '624400192026247A')
    expect(s).toBeTruthy()
    expect(s.name).toBe('PARDO CRUZ LETI DANIELA')
  })

  it('acepta una fila sin carnet (no la descarta)', () => {
    const s = r.students.find((x) => x.name === 'FRANCO SEKIMOTO GARY SAIR')
    expect(s).toBeTruthy()
    expect(s.ci).toBe('')
  })

  it('no crea cursos ni estudiantes desde el resumen final', () => {
    expect(r.students).toHaveLength(4)
    expect(r.warnings).toHaveLength(0)
  })
})

describe('helpers', () => {
  it('normalizeText colapsa espacios y quita invisibles', () => {
    expect(normalizeText('  hola​   mundo  ')).toBe('hola mundo')
  })
  it('slug genera identificadores estables', () => {
    expect(slug('Inicial en Familia Comunitaria · 1° A')).toBe('inicial-en-familia-comunitaria-1-a')
  })
})
