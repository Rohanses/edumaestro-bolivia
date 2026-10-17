import { describe, it, expect, beforeAll } from 'vitest'
import {
  erroresHijo,
  filaHijo,
  cursoDelHijo,
  aprendizajesDelHijo,
  cargarActividadesAprendizaje,
  actividadDeAprendizaje,
  HIJO_VACIO,
} from './familiaHijos.js'
import { APRENDIZAJES } from './familiaAprendizajesIndice.js'

const bien = {
  ...HIJO_VACIO,
  apodo: '  Juanito ',
  grado: '3',
  paralelo: 'b',
  departamento: 'La Paz',
  municipio: 'El Alto',
  unidad_educativa: 'U.E. Bolivia Mar',
  acepto: true,
}

describe('formulario del hijo', () => {
  it('sin permiso del padre no se guarda', () => {
    expect(erroresHijo({ ...bien, acepto: false }).acepto).toBeTruthy()
    expect(erroresHijo(bien)).toEqual({})
  })

  it('Inicial sólo tiene dos años de escolaridad', () => {
    expect(erroresHijo({ ...bien, nivel: 'Inicial', grado: '3' }).grado).toBeTruthy()
    expect(erroresHijo({ ...bien, nivel: 'Inicial', grado: '2' }).grado).toBeUndefined()
  })

  it('el departamento sale de la lista, no de texto libre', () => {
    expect(erroresHijo({ ...bien, departamento: 'lapaz' }).departamento).toBeTruthy()
  })

  it('del menor guarda lo mínimo: nada de apellidos, RUDE ni fecha', () => {
    const fila = filaHijo({ ...bien, rude: '123', apellidos: 'Mamani', fecha_nacimiento: '2017-01-01' })
    expect(Object.keys(fila).sort()).toEqual(
      ['apodo', 'departamento', 'grado', 'municipio', 'nivel', 'paralelo', 'unidad_educativa'].sort(),
    )
    expect(fila).toMatchObject({ apodo: 'Juanito', grado: 3, paralelo: 'B' })
  })

  it('el curso se lee como lo dice una familia', () => {
    expect(cursoDelHijo({ nivel: 'Primaria', grado: 3, paralelo: 'B' })).toBe('3.° B de Primaria')
    expect(cursoDelHijo({ nivel: 'Inicial', grado: 1 })).toBe('1.er año de Inicial')
  })
})

describe('aprendizajes fundamentales por curso', () => {
  it('Primaria tiene los 12 del Anexo 1 por grado (6 de Matemática y 6 de Comunicación)', () => {
    for (let g = 1; g <= 6; g++) {
      const areas = aprendizajesDelHijo({ nivel: 'Primaria', grado: g })
      expect(areas.map((a) => a.area)).toEqual(['mat', 'cyl'])
      for (const a of areas) expect(a.aprendizajes).toHaveLength(6)
    }
  })

  it('3.° de Primaria ya tiene actividades en los 12', () => {
    const todos = aprendizajesDelHijo({ nivel: 'Primaria', grado: 3 }).flatMap((a) => a.aprendizajes)
    expect(todos).toHaveLength(12)
    expect(todos.every((a) => a.listo)).toBe(true)
  })

  it('Inicial también tiene sus aprendizajes, aunque falten actividades', () => {
    const ini = aprendizajesDelHijo({ nivel: 'Inicial', grado: 1 }).flatMap((a) => a.aprendizajes)
    expect(ini.length).toBeGreaterThan(0)
  })
})

describe('actividades en escalera', () => {
  let datos
  beforeAll(async () => {
    datos = await cargarActividadesAprendizaje()
  })

  it('cada aprendizaje con actividades tiene los tres peldaños', () => {
    for (const id of Object.keys(datos)) {
      expect(APRENDIZAJES.some((a) => a.id === id)).toBe(true)
      for (const n of ['N', 'P', 'L']) {
        const act = actividadDeAprendizaje(id, n)
        expect(act, `${id} ${n}`).toBeTruthy()
        expect(act.titulo).toBeTruthy()
        expect(act.fuente, `${id} ${n} sin fuente`).toBeTruthy()
      }
    }
  })

  it('las respuestas correctas existen entre las opciones', () => {
    for (const id of Object.keys(datos)) {
      for (const n of ['N', 'P', 'L']) {
        const c = datos[id][n].comprobar
        if (c?.tipo !== 'preguntas') continue
        for (const p of c.preguntas) {
          expect(p.ok, `${id} ${n}: ${p.q}`).toBeGreaterThanOrEqual(0)
          expect(p.ok, `${id} ${n}: ${p.q}`).toBeLessThan(p.o.length)
        }
      }
    }
  })

  it('los dibujos no traen colores fijos ni scripts', () => {
    for (const id of Object.keys(datos)) {
      for (const n of ['N', 'P', 'L']) {
        const svg = datos[id][n].imagen?.svg
        if (!svg) continue
        expect(svg).not.toMatch(/<script|on\w+=/i)
        expect(svg).not.toMatch(/#[0-9a-f]{3,6}\b|rgb\(/i)
        expect(datos[id][n].imagen.alt, `${id} ${n} sin texto alternativo`).toBeTruthy()
      }
    }
  })
})
