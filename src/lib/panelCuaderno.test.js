import { describe, expect, it } from 'vitest'
import { filtrarHerramientas } from './panelCuaderno.js'

const h = [
  { id: 'lista', grupo: 'clase', titulo: 'Pasar lista', que: 'Asistencia de un día', claves: 'faltas' },
  { id: 'notas', grupo: 'notas', titulo: 'Notas del trimestre', que: 'Ser 10 · Saber 45', destacada: true },
  { id: 'ruta', grupo: 'estudiantes', titulo: 'Ruta de refuerzo', que: 'Estaciones', oculta: true },
  { id: 'nee', grupo: 'estudiantes', titulo: 'Necesidades educativas', que: 'Adaptaciones' },
]
const ids = (xs) => xs.map((x) => x.id)

describe('el tablero del cuaderno', () => {
  it('pone primero lo destacado y esconde lo que no aplica al curso', () => {
    expect(ids(filtrarHerramientas(h))).toEqual(['notas', 'lista', 'nee'])
  })
  it('filtra por para qué sirve', () => {
    expect(ids(filtrarHerramientas(h, { grupo: 'estudiantes' }))).toEqual(['nee'])
  })
  it('busca sin importar tildes ni mayúsculas, también en las palabras clave', () => {
    expect(ids(filtrarHerramientas(h, { busqueda: 'NECESIDADES' }))).toEqual(['nee'])
    expect(ids(filtrarHerramientas(h, { busqueda: 'dia' }))).toEqual(['lista'])
    expect(ids(filtrarHerramientas(h, { busqueda: 'faltas' }))).toEqual(['lista'])
    expect(filtrarHerramientas(h, { busqueda: 'xyz' })).toEqual([])
  })
})
