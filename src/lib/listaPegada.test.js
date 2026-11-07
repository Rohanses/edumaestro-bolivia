import { describe, it, expect } from 'vitest'
import { agregarCurso, cursoDelPdc, cursoDesdeTexto, leerLinea } from './listaPegada.js'

describe('una línea pegada', () => {
  it('sólo el nombre, como viene de WhatsApp', () => {
    expect(leerLinea('Mamani Quispe Juan Carlos')).toEqual({
      rude: '',
      ci: '',
      nombre: 'MAMANI QUISPE JUAN CARLOS',
    })
  })

  it('con N° de fila, RUDE y carnet, como viene de un Excel', () => {
    expect(leerLinea('3\t8098123456789012\t7654321-LP\tChoque Flores, Ana María')).toEqual({
      rude: '8098123456789012',
      ci: '7654321-LP',
      nombre: 'CHOQUE FLORES ANA MARÍA',
    })
  })

  it('la fila de títulos y las líneas sin nombre no son estudiantes', () => {
    expect(leerLinea('N°\tApellidos y nombres\tRUDE')).toBeNull()
    expect(leerLinea('12')).toBeNull()
  })

  // \b de JavaScript no ve la «Í» como letra: «MARTÍN» terminaba en una «N»
  // suelta que parecía la «N°» de los títulos y el estudiante se perdía.
  it('no pierde nombres que terminan en vocal con tilde y n', () => {
    const nombres = [
      'Quispe Mamani Martín',
      'Flores Choque Belén',
      'Rojas Adrián',
      'Condori Germán',
      'Vargas Benjamín',
      'Mamani Ramón',
      'Colque Joaquín Andrés',
    ]
    for (const n of nombres) expect(leerLinea(n)?.nombre).toBe(n.toUpperCase())
    expect(leerLinea('4\t8098123456789013\tTicona Luna, Martín')?.nombre).toBe(
      'TICONA LUNA MARTÍN',
    )
  })

  it('las palabras de título dentro de un nombre no lo borran', () => {
    expect(leerLinea('Prudencio Nina Ana')?.nombre).toBe('PRUDENCIO NINA ANA')
    expect(leerLinea('Ciprian Ríos Luz')?.nombre).toBe('CIPRIAN RÍOS LUZ')
  })
})

describe('un curso pegado', () => {
  const texto = `N°\tApellidos y nombres
1. Mamani Quispe Juan
2. Choque Flores Ana
2. Choque Flores Ana

3. Condori Luna Pedro`

  it('arma el curso con la misma forma que la nómina del SIE', () => {
    const { grupo, descartadas } = cursoDesdeTexto(texto, {
      nivel: 'Secundaria',
      grado: '3°',
      paralelo: 'a',
      turno: 'Mañana',
    })
    expect(grupo.label).toBe('Secundaria · 3° A')
    expect(grupo.students.map((s) => s.name)).toEqual([
      'MAMANI QUISPE JUAN',
      'CHOQUE FLORES ANA',
      'CONDORI LUNA PEDRO',
    ])
    // La fila de títulos no cuenta como estudiante y el repetido se pega una vez.
    expect(descartadas).toBe(1)
    expect(grupo.students[0]).toMatchObject({ groupId: grupo.id, grade: '3', parallel: 'A', shift: 'MAÑANA' })
  })

  it('pegar otro curso lo suma; volver a pegar el mismo lo reemplaza', () => {
    const a = cursoDesdeTexto('Mamani Juan\nChoque Ana', { grado: '3', paralelo: 'A' }).grupo
    const b = cursoDesdeTexto('Condori Pedro', { grado: '4', paralelo: 'B' }).grupo
    let data = agregarCurso(null, a)
    data = agregarCurso(data, b)
    expect(data.groups).toHaveLength(2)
    expect(data.students).toHaveLength(3)
    const a2 = cursoDesdeTexto('Mamani Juan', { grado: '3', paralelo: 'A' }).grupo
    data = agregarCurso(data, a2)
    expect(data.groups).toHaveLength(2)
    expect(data.students).toHaveLength(2)
  })
})

describe('cursoDelPdc', () => {
  it('saca nivel, grado y el primer paralelo del grado guardado', () => {
    expect(cursoDelPdc({ nivel: 'Primaria', grado: '4° A y B' })).toEqual({ nivel: 'Primaria', grado: '4', paralelo: 'A' })
  })

  it('prefiere el paralelo propio cuando el PDC lo trae aparte', () => {
    expect(cursoDelPdc({ nivel: 'Secundaria Comunitaria Productiva', grado: '2', paralelo: 'c' })).toEqual({
      nivel: 'Secundaria',
      grado: '2',
      paralelo: 'C',
    })
  })

  it('no inventa lo que el PDC no dice', () => {
    expect(cursoDelPdc({ nivel: 'Otro', grado: 'Segundo' })).toEqual({ nivel: '', grado: '', paralelo: '' })
    expect(cursoDelPdc(null)).toEqual({ nivel: '', grado: '', paralelo: '' })
  })
})
