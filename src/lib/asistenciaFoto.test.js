import { describe, expect, it } from 'vitest'
import {
  claveEstudiante,
  codigosDelCurso,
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
