import { describe, it, expect } from 'vitest'
import {
  fundir,
  plantillaMarcada,
  quitarPlantilla,
  alternarPlantilla,
  plantillaElegida,
} from './adaptacionesPlantillas.js'

/**
 * Las plantillas de adaptaciones generales se eligen de una en una y se ven
 * marcadas, igual que los botones de necesidad educativa. Antes se apilaban:
 * cada clic añadía un párrafo más y nada decía cuál se había puesto.
 *
 * La regla que sostiene todo esto: NUNCA se borra lo que el maestro escribió.
 * Sustituir una plantilla sólo retira el párrafo que esa plantilla puso, y sólo
 * si sigue palabra por palabra como estaba.
 */

const TIEMPO = {
  id: 'g1',
  etiqueta: 'Más tiempo',
  adaptacion: 'Se concede tiempo adicional para terminar las tareas de aula.',
}
const APOYO = {
  id: 'g2',
  etiqueta: 'Apoyo individualizado',
  adaptacion: 'Se acompaña de forma individual durante la práctica.',
}
const TODAS = [TIEMPO, APOYO]
const PROPIO = 'Además reviso con ella al final de cada clase.'

describe('elegir una plantilla', () => {
  it('la pone en un campo vacío y queda marcada', () => {
    const t = alternarPlantilla('', TIEMPO, TODAS)
    expect(t).toBe(TIEMPO.adaptacion)
    expect(plantillaMarcada(t, TIEMPO)).toBe(true)
    expect(plantillaElegida(t, TODAS)).toBe(TIEMPO)
  })

  it('se pueden marcar varias: la segunda se suma a la primera', () => {
    const uno = alternarPlantilla('', TIEMPO, TODAS)
    const dos = alternarPlantilla(uno, APOYO, TODAS)
    expect(dos).toContain(APOYO.adaptacion)
    expect(dos).toContain(TIEMPO.adaptacion)
    expect(plantillaMarcada(dos, TIEMPO)).toBe(true)
    // Quitar una deja la otra.
    const tres = alternarPlantilla(dos, TIEMPO, TODAS)
    expect(tres).toBe(APOYO.adaptacion)
    expect(plantillaElegida(tres, TODAS)).toBe(APOYO)
  })

  it('volver a pulsarla la quita', () => {
    const uno = alternarPlantilla('', TIEMPO, TODAS)
    expect(alternarPlantilla(uno, TIEMPO, TODAS)).toBe('')
    expect(plantillaElegida('', TODAS)).toBeNull()
  })
})

describe('lo que escribió el maestro no se toca', () => {
  it('sumar otra plantilla conserva su texto', () => {
    const uno = fundir(alternarPlantilla('', TIEMPO, TODAS), PROPIO)
    const dos = alternarPlantilla(uno, APOYO, TODAS)
    expect(dos).toContain(PROPIO)
    expect(dos).toContain(APOYO.adaptacion)
    expect(dos).toContain(TIEMPO.adaptacion)
  })

  it('quitar la plantilla deja lo suyo solo, sin líneas en blanco de sobra', () => {
    const uno = fundir(alternarPlantilla('', TIEMPO, TODAS), PROPIO)
    expect(alternarPlantilla(uno, TIEMPO, TODAS)).toBe(PROPIO)
  })

  // Si reescribió el párrafo, ya no es el de la plantilla: retirarlo sería
  // borrarle trabajo. Se queda, y la plantilla deja de figurar como puesta.
  it('una plantilla editada a mano ni se borra ni se sigue dando por puesta', () => {
    const editado = 'Se concede tiempo adicional, sobre todo en la evaluación escrita.'
    expect(plantillaMarcada(editado, TIEMPO)).toBe(false)
    const dos = alternarPlantilla(editado, APOYO, TODAS)
    expect(dos).toContain(editado)
    expect(dos).toContain(APOYO.adaptacion)
  })
})

describe('los bordes', () => {
  it('no se atraganta con vacíos', () => {
    expect(plantillaMarcada('', TIEMPO)).toBe(false)
    expect(plantillaMarcada('texto', { adaptacion: '' })).toBe(false)
    expect(quitarPlantilla('texto', { adaptacion: '' })).toBe('texto')
    expect(quitarPlantilla(undefined, TIEMPO)).toBe('')
    expect(plantillaElegida('', [])).toBeNull()
  })

  it('fundir no duplica lo que ya está', () => {
    expect(fundir(TIEMPO.adaptacion, TIEMPO.adaptacion)).toBe(TIEMPO.adaptacion)
    expect(fundir('', 'algo')).toBe('algo')
    expect(fundir('algo', '')).toBe('algo')
  })
})
