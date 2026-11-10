import { describe, it, expect } from 'vitest'
import {
  claseAhora,
  claveEstudiante,
  codigoDeEstudiante,
  codigosDelCurso,
  completarDia,
  fechasPasadas,
  firmaDeLista,
  leerQR,
  PREPARANDO,
  ponerMarca,
  resumenDelCurso,
  textoQR,
} from './asistenciaCuaderno.js'
import { editarEstudiante } from './editarLista.js'

const curso = {
  id: 'c1',
  grade: '4',
  parallel: 'A',
  shift: 'MAÑANA',
  students: [
    { name: 'CRUZ MARCELO SEBASTIAN', rude: '80540224001' },
    { name: 'APAZA CHOQUE YHAEL', rude: 'PENDIENTE' },
  ],
}

describe('la credencial con QR', () => {
  it('el código no lleva escrito el RUDE ni el nombre, y no cambia al volver a subir la lista', async () => {
    const codigo = await codigoDeEstudiante(curso.students[0], curso)
    expect(codigo).toMatch(/^[0-9a-f]{16}$/)
    expect(codigo).not.toContain('80540224001')
    const otraVez = await codigoDeEstudiante({ ...curso.students[0] }, { ...curso })
    expect(otraVez).toBe(codigo)
  })

  it('sin RUDE se identifica por nombre y curso, para no confundir dos homónimos de cursos distintos', async () => {
    const enA = claveEstudiante(curso.students[1], curso)
    const enB = claveEstudiante(curso.students[1], { ...curso, parallel: 'B' })
    expect(enA).not.toBe(enB)
    expect(enA).toContain('APAZA CHOQUE YHAEL')
  })

  it('reconoce la credencial de su curso y rechaza lo demás con un mensaje claro', async () => {
    const codigos = await codigosDelCurso(curso)
    const codigo = await codigoDeEstudiante(curso.students[0], curso)
    expect(leerQR(textoQR(codigo), codigos)).toBe(claveEstudiante(curso.students[0], curso))
    expect(() => leerQR('https://otra-cosa.com', codigos)).toThrow(/no es una credencial/i)
    expect(() => leerQR(textoQR('0000000000000000'), codigos)).toThrow(/no es de este curso/i)
  })

  it('lee las credenciales impresas con la forma anterior y con la nueva', async () => {
    const codigos = await codigosDelCurso(curso)
    const codigo = await codigoDeEstudiante(curso.students[0], curso)
    const clave = claveEstudiante(curso.students[0], curso)
    expect(textoQR(codigo)).toBe(`PDCF:E:${codigo.toUpperCase()}`)
    expect(leerQR(`pdcfaster:est:${codigo}`, codigos)).toBe(clave)
    expect(leerQR(`pdcf:e:${codigo}`, codigos)).toBe(clave)
    expect(() => leerQR(`PDCF:H:P1:${codigo.toUpperCase()}`, codigos)).toThrow(/hoja de respuestas/i)
  })

  it('mientras la lista se prepara, avisa que se está preparando (y la cámara reintenta)', () => {
    expect(() => leerQR('PDCF:E:ABCD', null)).toThrow(PREPARANDO)
  })

  it('una credencial impresa ANTES de corregir el nombre sigue sirviendo', async () => {
    const antes = { ...curso.students[1] }
    const r = editarEstudiante(
      { data: { groups: [curso], students: curso.students }, marcas: {}, notas: {} },
      { cursoId: curso.id, indice: 1, cambios: { nombre: 'APAZA CHOQUE YHAEL ANDRES' } },
    )
    const corregido = r.data.groups[0]
    const codigoViejo = await codigoDeEstudiante(antes, curso)
    const codigos = await codigosDelCurso(corregido)
    expect(leerQR(textoQR(codigoViejo), codigos)).toBe(claveEstudiante(corregido.students[1], corregido))
    expect(firmaDeLista(corregido)).not.toBe(firmaDeLista(curso))
  })
})

describe('las marcas del día', () => {
  const base = { cursoId: 'c1', fecha: '2026-09-03' }

  it('se ponen, se cambian y se quitan sin tocar los otros días', () => {
    let m = ponerMarca({}, { ...base, clave: 'R:1', marca: 'A' })
    m = ponerMarca(m, { ...base, fecha: '2026-09-10', clave: 'R:1', marca: 'F' })
    m = ponerMarca(m, { ...base, clave: 'R:1', marca: 'R' })
    expect(m.c1['2026-09-03']['R:1']).toBe('R')
    expect(m.c1['2026-09-10']['R:1']).toBe('F')
    m = ponerMarca(m, { ...base, clave: 'R:1', marca: '' })
    expect(m.c1['2026-09-03']['R:1']).toBeUndefined()
    expect(m.c1['2026-09-10']['R:1']).toBe('F')
  })

  it('«los demás asistieron» no pisa lo que el maestro ya marcó', () => {
    const clave0 = claveEstudiante(curso.students[0], curso)
    const clave1 = claveEstudiante(curso.students[1], curso)
    let m = ponerMarca({}, { ...base, clave: clave1, marca: 'F' })
    m = completarDia(m, { ...base, curso })
    expect(m.c1[base.fecha][clave0]).toBe('A')
    expect(m.c1[base.fecha][clave1]).toBe('F')
  })

  it('cuenta A, F, R y L por estudiante y sabe qué fechas ya se pasaron', () => {
    const clave0 = claveEstudiante(curso.students[0], curso)
    let m = ponerMarca({}, { ...base, clave: clave0, marca: 'A' })
    m = ponerMarca(m, { cursoId: 'c1', fecha: '2026-09-10', clave: clave0, marca: 'R' })
    const fechas = ['2026-09-03', '2026-09-10', '2026-09-17']
    expect(resumenDelCurso(m, { cursoId: 'c1', curso, fechas })[clave0]).toMatchObject({ A: 1, R: 1, F: 0, dias: 2 })
    expect(fechasPasadas(m, 'c1', fechas)).toEqual(['2026-09-03', '2026-09-10'])
  })
})

describe('qué clase toca ahora', () => {
  const grupos = [
    { id: 'a', shift: 'MAÑANA' },
    { id: 'b', shift: 'MAÑANA' },
  ]
  const diasPorCurso = { a: [4], b: [4] }
  const horasPorCurso = { a: { 4: { inicio: '08:00', fin: '08:40' } }, b: { 4: { inicio: '09:20', fin: '10:00' } } }
  const jueves = (h, m) => new Date(2026, 8, 3, h, m) // 2026-09-03 es jueves

  it('el curso cuya hora contiene este momento', () => {
    expect(claseAhora({ grupos, diasPorCurso, horasPorCurso, ahora: jueves(8, 20) })).toMatchObject({
      estado: 'en-curso',
    })
    expect(claseAhora({ grupos, diasPorCurso, horasPorCurso, ahora: jueves(8, 20) }).grupo.id).toBe('a')
  })

  it('entre clases ofrece la siguiente; al final del día, la última', () => {
    expect(claseAhora({ grupos, diasPorCurso, horasPorCurso, ahora: jueves(9, 0) })).toMatchObject({
      estado: 'siguiente',
    })
    expect(claseAhora({ grupos, diasPorCurso, horasPorCurso, ahora: jueves(9, 0) }).grupo.id).toBe('b')
    expect(claseAhora({ grupos, diasPorCurso, horasPorCurso, ahora: jueves(18, 0) })).toMatchObject({
      estado: 'terminada',
    })
  })

  it('sin horario escrito, el primer curso de hoy; y nada si hoy no hay clase', () => {
    expect(claseAhora({ grupos, diasPorCurso, horasPorCurso: {}, ahora: jueves(8, 20) })).toMatchObject({
      estado: 'sin-hora',
    })
    expect(claseAhora({ grupos, diasPorCurso: { a: [1], b: [1] }, horasPorCurso, ahora: jueves(8, 20) })).toBeNull()
  })
})
