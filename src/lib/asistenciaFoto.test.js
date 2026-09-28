import { describe, expect, it } from 'vitest'
import {
  claveEstudiante,
  codigosDelCurso,
  marcaDeLaTanda,
  marcarDesdeFoto,
  ponerMarca,
  registrarLectura,
  textoQR,
} from './asistenciaCuaderno.js'

const curso = {
  id: 'c5a',
  grade: '5',
  parallel: 'A',
  students: ['APAZA ANA', 'BLANCO LUIS', 'CHOQUE EVA', 'DIAZ JUAN'].map((name) => ({
    name,
    rude: '',
  })),
}

describe('la asistencia con una foto de las credenciales en la mesa', () => {
  it('marca a los que dejaron su tarjeta y dice quiénes faltan', async () => {
    const codigos = await codigosDelCurso(curso)
    const porClave = Object.fromEntries(Object.entries(codigos).map(([cod, clave]) => [clave, cod]))
    const qr = (i) => textoQR(porClave[claveEstudiante(curso.students[i], curso)])
    // Una licencia puesta a mano no se pisa, y una tarjeta de otro curso no cuenta.
    const marcas = ponerMarca(
      {},
      { cursoId: 'c5a', fecha: 'f', clave: claveEstudiante(curso.students[2], curso), marca: 'L' },
    )
    const r = marcarDesdeFoto({
      marcas,
      cursoId: 'c5a',
      fecha: 'f',
      curso,
      codigos,
      textos: [qr(0), qr(1), qr(2), qr(0), 'pdcfaster:est:ffffffffffffffff'],
    })
    expect(r.marcados).toEqual(['APAZA ANA', 'BLANCO LUIS'])
    expect(r.yaEstaban).toEqual(['CHOQUE EVA'])
    expect(r.ajenos).toBe(1)
    expect(r.faltan.map((s) => s.name)).toEqual(['DIAZ JUAN'])
    expect(r.marcas.c5a.f[claveEstudiante(curso.students[2], curso)]).toBe('L')

    // La segunda foto, la de los que llegaron tarde.
    const tarde = marcarDesdeFoto({
      marcas: r.marcas,
      cursoId: 'c5a',
      fecha: 'f',
      curso,
      codigos,
      textos: [qr(3)],
      marca: 'R',
    })
    expect(tarde.marcas.c5a.f[claveEstudiante(curso.students[3], curso)]).toBe('R')
    expect(tarde.faltan).toEqual([])
  })
})

describe('con la cámara, cada lectura registra la asistencia una sola vez', () => {
  // Pedido del usuario (28-09-2026): una vez llenada, no tiene por qué repetir.
  it('la primera lectura marca A; las siguientes no tocan nada, tampoco un retraso', () => {
    const m1 = registrarLectura({}, { cursoId: 'c', fecha: 'f', clave: 'e1' })
    expect(m1.c.f.e1).toBe('A')
    expect(registrarLectura(m1, { cursoId: 'c', fecha: 'f', clave: 'e1' })).toBeNull()
    const conRetraso = ponerMarca({}, { cursoId: 'c', fecha: 'f', clave: 'e2', marca: 'R' })
    expect(registrarLectura(conRetraso, { cursoId: 'c', fecha: 'f', clave: 'e2' })).toBeNull()
  })
})

describe('A o R según la tanda y el horario', () => {
  // Jueves 01-10-2026, clase de 08:00 a 09:20 (día 4 = jueves).
  const horas = { 4: { inicio: '08:00', fin: '09:20' } }
  const a = (h, m) => new Date(2026, 9, 1, h, m)
  const tanda = (yaHayMarcas, ahora, extra = {}) =>
    marcaDeLaTanda({ yaHayMarcas, horas, fecha: '2026-10-01', ahora, ...extra })

  it('la primera tanda del día es asistencia aunque se lea tarde', () => {
    expect(tanda(false, a(8, 20))).toBe('A')
  })

  it('las siguientes son retraso sólo pasados los 5 minutos del inicio', () => {
    expect(tanda(true, a(8, 4))).toBe('A')
    expect(tanda(true, a(8, 5))).toBe('A')
    expect(tanda(true, a(8, 6))).toBe('R')
  })

  it('sin hora en el horario, o de otro día, la segunda tanda queda como retraso', () => {
    expect(
      marcaDeLaTanda({ yaHayMarcas: true, horas: {}, fecha: '2026-10-01', ahora: a(8, 1) }),
    ).toBe('R')
    expect(tanda(true, new Date(2026, 9, 2, 8, 1))).toBe('R')
  })
})

describe('cada curso con su tanda y su horario, el mismo día', () => {
  // Pedido del usuario (28-09-2026): 5° A a las 08:00 y 6° B a las 10:00.
  it('a las 10:03, 6° B abre su primera tanda en A aunque 5° A ya tenga todo', () => {
    const marcas = ponerMarca({}, { cursoId: '5A', fecha: '2026-10-01', clave: 'e1', marca: 'A' })
    const horas = { '5A': { 4: { inicio: '08:00' } }, '6B': { 4: { inicio: '10:00' } } }
    const ahora = new Date(2026, 9, 1, 10, 3)
    const tanda = (curso) =>
      marcaDeLaTanda({
        yaHayMarcas: Object.keys(marcas?.[curso]?.['2026-10-01'] ?? {}).length > 0,
        horas: horas[curso],
        fecha: '2026-10-01',
        ahora,
      })
    expect(tanda('6B')).toBe('A')
    expect(tanda('5A')).toBe('R') // una tanda nueva de 5° A, dos horas después
  })
})
